-- Tự động nhận diện vũ khí + phụ kiện (qua WeaponHelperTool / WeaponDesc), tính hệ số bù giật dọc/ngang theo viên bắn & ADS/Hipfire,
-- kèm vòng tự cân chỉnh (closed-loop) lưu riêng trong phiên theo khóa (weaponId|partHash).
local Math=require("nvhmod.engine.math3d")
local RecoilProfile={}
RecoilProfile.__index=RecoilProfile

local function clamp(v,lo,hi)
    if v<lo then return lo end
    if v>hi then return hi end
    return v
end

local function finite(v)
    local n=tonumber(v)
    if n and n==n and math.abs(n)<math.huge then return n end
end

local function shotCurve(index)
    if index<=1 then return .78 end
    if index==2 then return .95 end
    if index==3 then return 1.08 end
    if index<=8 then return 1.15 end
    if index<=14 then return 1.08 end
    return 1.00
end

function RecoilProfile.new(engine)
    return setmetatable({
        engine=engine,
        profiles={},
        currentKey=nil,
        weaponId=nil,
        partCount=0,
        partHash="",
        shotIndex=0,
        lastAmmo=nil,
        lastFireClock=-10,
        lastShotClock=-10,
        lastTargetPitch=nil,
        lastTargetYaw=nil,
        lastWeaponKey=nil,
        clock=0,
        status="Chưa có dữ liệu súng",
        attrSource="none",
        control=nil,
        stability=nil,
    },RecoilProfile)
end

function RecoilProfile:resetShot()
    self.shotIndex=0
    self.lastTargetPitch=nil
    self.lastTargetYaw=nil
end

function RecoilProfile:reset()
    self:resetShot()
    self.lastAmmo=nil
    self.lastWeaponKey=nil
    self.currentKey=nil
    self.weaponId=nil
    self.partCount=0
    self.partHash=""
    self.attrSource="none"
    self.control=nil
    self.stability=nil
    self.status="Chưa có dữ liệu súng"
end

function RecoilProfile:collectParts(weapon,desc)
    local e=self.engine
    local ids={}
    local function pushId(raw)
        local id=e:id(raw)
        if not id and (type(raw)=="table" or type(raw)=="userdata") then
            id=e:id(e:read(raw,"ItemId")) or e:id(e:read(raw,"ItemID")) or e:id(e:read(raw,"PartId"))
                or e:id(e:read(raw,"PartID")) or e:id(e:read(raw,"ID")) or e:id(e:read(raw,"id"))
        end
        if id then ids[#ids+1]=tostring(id) end
    end
    local function scanList(list)
        if not list then return end
        local vals=e:arrayValues(list,24)
        if #vals>0 then
            for _,item in ipairs(vals) do pushId(item) end
        elseif type(list)=="table" then
            local count=0
            for _,item in pairs(list) do
                pushId(item)
                count=count+1
                if count>=24 then break end
            end
        end
    end
    if desc then
        scanList(e:methodValue(desc,"GetPartIds"))
        if #ids==0 then scanList(e:read(desc,"PartIds")) end
        if #ids==0 then scanList(e:read(desc,"PartNodes")) end
        if #ids==0 then scanList(e:read(desc,"WeaponParts")) end
        if #ids==0 then scanList(e:read(desc,"Parts")) end
    end
    if #ids==0 and weapon then
        scanList(e:methodValue(weapon,"GetWeaponParts"))
        if #ids==0 then scanList(e:read(weapon,"WeaponParts")) end
        if #ids==0 then scanList(e:read(weapon,"AttachmentList")) end
        if #ids==0 then scanList(e:read(weapon,"Parts")) end
    end
    table.sort(ids)
    -- Loại bỏ trùng lặp liền kề nhưng giữ thứ tự cố định để tạo partHash ổn định.
    local unique={}
    for _,id in ipairs(ids) do
        if unique[#unique]~=id then unique[#unique+1]=id end
    end
    return unique,table.concat(unique,",")
end

function RecoilProfile:readAttributes(weaponId,desc)
    local e=self.engine
    local tool=e:module("WeaponHelperTool") or e:resolve("WeaponHelperTool")
    local attr,source=nil,"adaptive"
    if tool and desc then
        local struct=e:construct("WeaponDataAttribute") or e:construct("FWeaponDataAttribute")
        local out=e:staticValue(tool,"GetWeaponDataAttribute",struct,desc)
        if not out and struct then out=e:methodValue(tool,"GetWeaponDataAttribute",struct,desc) end
        if out then attr=out;source="final_attr" end
    end
    if not attr and tool and weaponId then
        local cfg=e:staticValue(tool,"GetWeaponAttributeConfig",weaponId)
        if not cfg then cfg=e:methodValue(tool,"GetWeaponAttributeConfig",weaponId) end
        if cfg then attr=cfg;source="base_cfg" end
    end
    local control,stability
    if attr then
        control=finite(e:read(attr,"RecoilControl")) or finite(e:read(attr,"VerticalRecoilControl"))
            or finite(e:read(attr,"Control"))
        stability=finite(e:read(attr,"WeaponStability")) or finite(e:read(attr,"Stability"))
            or finite(e:read(attr,"HorizontalRecoilControl"))
    end
    -- Chuẩn hóa chỉ số DFM (thang 0..100; giá trị lớn hơn = súng càng đầm, ít giật hơn).
    local basePitch=.55
    local baseYaw=0
    if control then
        local c=clamp(control,0,100)
        basePitch=clamp(1.05*(1-c/135),.22,1.05)
    end
    if stability then
        local s=clamp(stability,0,100)
        -- Khi súng kém ổn định, dùng biên nhỏ an toàn; phần lệch hướng chính do vòng tự học cân chỉnh.
        baseYaw=clamp(.08*(1-s/100),0,.08)
    end
    return {
        source=source,
        control=control,
        stability=stability,
        basePitch=basePitch,
        baseYaw=baseYaw,
        learnedPitch=nil,
        learnedYaw=nil,
        samples=0,
    }
end

function RecoilProfile:ensureProfile(snapshot)
    local e=self.engine
    local weapon=snapshot and snapshot.weapon
    local weaponId=(snapshot and snapshot.weaponId)
        or (weapon and (e:id(e:methodValue(weapon,"GetWeaponID")) or e:id(e:read(weapon,"WeaponId")) or e:id(e:read(weapon,"ItemID"))))
    local desc=weapon and (e:read(weapon,"WeaponDesc") or e:methodValue(weapon,"GetWeaponDesc")
        or e:read(weapon,"ModularWeaponDesc") or e:read(weapon,"_weaponDesc"))
    local parts,partHash=self:collectParts(weapon,desc)
    local key=tostring(weaponId or "unknown").."|"..partHash
    local changed=(self.currentKey~=key)
    local entry=self.profiles[key]
    if not entry then
        entry=self:readAttributes(weaponId,desc)
        entry.weaponId=weaponId
        entry.partCount=#parts
        entry.partHash=partHash
        self.profiles[key]=entry
    end
    if changed then
        self.currentKey=key
        self.weaponId=weaponId
        self.partCount=#parts
        self.partHash=partHash
        self.attrSource=entry.source
        self.control=entry.control
        self.stability=entry.stability
        self.lastAmmo=nil
        self:resetShot()
    end
    return entry,key,changed
end

function RecoilProfile:observeKick(entry,key,rawPitch,rawYaw,firing,ammoDelta)
    if not firing or ammoDelta<=0 or not rawPitch or not rawYaw then return end
    if self.lastWeaponKey~=key or self.lastTargetPitch==nil or self.lastTargetYaw==nil then return end
    local kickP=Math.angle(rawPitch-self.lastTargetPitch)
    local kickY=Math.angle(rawYaw-self.lastTargetYaw)
    -- Bỏ qua các bước xoay tay/flick lớn để không học sai độ giật.
    if math.abs(kickP)>3.5 or math.abs(kickY)>2.0 then return end
    if kickP>=-.05 then
        local targetP=clamp((entry.learnedPitch or entry.basePitch)+kickP*.65,0,2.0)
        if entry.learnedPitch then entry.learnedPitch=entry.learnedPitch*.82+targetP*.18
        else entry.learnedPitch=entry.basePitch*.55+targetP*.45 end
    end
    local targetY=clamp((entry.learnedYaw or 0)+kickY*.5,-.6,.6)
    if entry.learnedYaw then entry.learnedYaw=entry.learnedYaw*.85+targetY*.15
    else entry.learnedYaw=targetY*.35 end
    entry.samples=entry.samples+1
end

function RecoilProfile:recordApplied(key,pitch,yaw)
    self.lastWeaponKey=key
    self.lastTargetPitch=pitch
    self.lastTargetYaw=yaw
end

function RecoilProfile:compute(snapshot,settings,firing,aiming,ammo,delta,rawPitch,rawYaw)
    self.clock=self.clock+(delta or .016)
    local entry,key=self:ensureProfile(snapshot)
    local ammoDelta,reloaded=0,false
    local numAmmo=finite(ammo)
    if numAmmo and numAmmo>=0 then
        if self.lastAmmo~=nil then
            if numAmmo<self.lastAmmo then ammoDelta=math.floor(self.lastAmmo-numAmmo+.5)
            elseif numAmmo>self.lastAmmo then self:resetShot();reloaded=true end
        end
        self.lastAmmo=numAmmo
    end
    if reloaded then
        self.status="Đang nạp đạn • "..self:describe(entry)
        return 0,0,self.status
    end
    if not firing then
        if self.clock-self.lastFireClock>=.25 then self:resetShot() end
        self.status="Chờ bắn • "..self:describe(entry)
        return 0,0,self.status
    end
    self.lastFireClock=self.clock
    if ammoDelta>0 then
        self.shotIndex=self.shotIndex+ammoDelta
        self.lastShotClock=self.clock
    elseif self.shotIndex==0 or self.clock-self.lastShotClock>=.10 then
        self.shotIndex=self.shotIndex+1
        self.lastShotClock=self.clock
    end
    self:observeKick(entry,key,rawPitch,rawYaw,firing,ammoDelta)

    local strength=finite(settings.aim_recoil_strength)
    if strength==nil then strength=70 end
    strength=clamp(strength,0,100)
    if strength<=0 then
        self.status="Mức giảm giật 0% • "..self:describe(entry)
        return 0,0,self.status
    end
    local cap=finite(settings.aim_recoil_degrees)
    if not cap or cap<=0 then cap=1.5 end
    local maxPitch=clamp(cap*1.4,.5,2.1)
    local curve=shotCurve(self.shotIndex)
    local adsScale=aiming and .85 or 1.15
    local pitchBase=(entry.samples>=2 and entry.learnedPitch) or entry.basePitch
    local yawBase=(entry.samples>=2 and entry.learnedYaw) or 0
    local pitchDeg=clamp(pitchBase*curve*adsScale*(strength/100),0,maxPitch)
    local yawDeg=clamp(yawBase*adsScale*(strength/100),-.6,.6)
    local stance=aiming and "ADS" or "HIP"
    local modeTag=entry.samples>=2 and ("auto+"..entry.samples) or entry.source
    self.status=string.format("%s • %s • viên %d • %s • bù %.2f°/%.2f°",
        self:describe(entry),modeTag,self.shotIndex,stance,pitchDeg,yawDeg)
    return pitchDeg,yawDeg,self.status
end

function RecoilProfile:describe(entry)
    local idText=entry.weaponId and tostring(entry.weaponId) or "?"
    local ctrlText=entry.control and ("Ctrl "..math.floor(entry.control+.5)) or "Ctrl ?"
    return "Súng "..idText.." ("..entry.partCount.." PK, "..ctrlText..")"
end

return RecoilProfile
