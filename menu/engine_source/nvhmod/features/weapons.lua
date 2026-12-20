-- Không giật, gom đạn, chống rung: áp dụng đồng thời lên vũ khí local, component chức năng, GAS attributes và bảng dữ liệu.
local Weapons={}
Weapons.__index=Weapons
local GROUPS={
    no_recoil={paths={"WeaponBase/WeaponRecoilTable","weaponBase/weaponrecoiltable","WeaponRecoilTable","/Game/DataTables/WeaponBase/WeaponRecoilTable"},fields={
        FireRecoilVerticalScale=0,FireRecoilHorizontalScale=0,RecoilScale=0,
        RecoilPitch=0,RecoilYaw=0,VerticalRecoil=0,HorizontalRecoil=0,
        VerticalRecoilSpeed=0,HorizontalRecoilSpeed=0,VerticalRecoilSpeedForZoomIn=0,HorizontalRecoilSpeedForZoomIn=0,
        RecoilShakePitch=0,RecoilShakeYaw=0,bEnableRecoil=false,
        CameraRecoilScale=0,GunRecoilScale=0,RecoilUp=0,RecoilSide=0}},
    no_spread={paths={"WeaponBase/WeaponSpreadTable","weaponBase/weaponspreadtable","WeaponSpreadTable","/Game/DataTables/WeaponBase/WeaponSpreadTable"},fields={
        Spread=0,SpreadMax=0,SpreadMaxFinal=0,ExtraSpread=0,
        FireSpreadFactor=0,LuaDisplaySpreadFactor=0,LuaDisplaySpreadUIFactor=0,
        BaseSpread=0,AimSpread=0,HipSpread=0,MoveSpread=0,JumpSpread=0}},
    anti_shake={paths={"WeaponBase/WeaponRecoilTable","weaponBase/weaponrecoiltable","WeaponRecoilTable","/Game/DataTables/WeaponBase/WeaponRecoilTable"},fields={
        EnableSpringGunKick=false,RecoilShakePitch=0,RecoilShakeYaw=0,
        SideAimingRecoilShakeFactor=0,SpringGunKick=0,CameraShakeScale=0,
        GunSwayScale=0,SwayScale=0,BreathSwayScale=0,bEnableCameraShake=false}},
}
function Weapons.new(engine,patches)
    return setmetatable({engine=engine,patches=patches,states={},retryAt={},clock=0,status="Đã tắt",direct={},
        extended={},writebacks={},directProbe={},diagnostics={}},Weapons)
end
function Weapons:bindWriteback(owner,key,value,depth)
    local fields=self.writebacks[owner]
    if not fields then fields={};self.writebacks[owner]=fields;self.engine:retain(owner)end
    fields[key]={value=value,depth=depth or 0}
end
function Weapons:flushWritebacks()
    local queue={}
    for owner,fields in pairs(self.writebacks)do
        for key,entry in pairs(fields)do queue[#queue+1]={owner=owner,key=key,value=entry.value,depth=entry.depth}end
    end
    table.sort(queue,function(a,b)return a.depth>b.depth end)
    local failed=0
    for _,entry in ipairs(queue)do
        if self.engine:isValid(entry.owner) then
            local wrote=self.engine:write(entry.owner,entry.key,entry.value)
            if not wrote or not self:verifyWriteback(entry)then failed=failed+1 end
        end
    end
    self.writebackFailed=failed;return failed==0
end
function Weapons:restoreScope(scope)
    local ok=self.patches:restore(scope)
    return self:flushWritebacks() and ok
end
function Weapons:zeroStruct(scope,object)
    local changed=0
    for _,axis in ipairs({"X","Y","Z","W","Min","Max"})do
        if type(self.engine:read(object,axis))=="number"then
            if self.patches:set(scope,object,axis,0)then changed=changed+1 end
        end
    end
    return changed
end
local RECOIL_CHANNEL={
    RecoilShakePitch=true,RecoilShakeYaw=true,RecoilShakePitchWithCurve=true,RecoilShakeYawWithCurve=true,
    SideAimingRecoilShakeFactor=true,SpringGunKick=true,
    HorizontalRecoilSpeed=true,VerticalRecoilSpeed=true,
    HorizontalRecoilSpeedForZoomIn=true,VerticalRecoilSpeedForZoomIn=true,
    FireRecoilVerticalScale=true,FireRecoilHorizontalScale=true,RecoilScale=true,
    RecoilPitch=true,RecoilYaw=true,VerticalRecoil=true,HorizontalRecoil=true,
    CameraRecoilScale=true,GunRecoilScale=true,RecoilUp=true,RecoilSide=true,
    WeaponDataSpringGunKick=true,WeaponRecoilShake=true,WeaponRecoilShakeElementConfig=true,
    WeaponRecoilShakeManualCurveConfigs=true,WeaponRecoilShakeWithCurve=true,
}
local SPREAD_CHANNEL={
    Spread=true,SpreadMax=true,SpreadMaxFinal=true,ExtraSpread=true,FireSpreadFactor=true,
    LuaDisplaySpreadFactor=true,LuaDisplaySpreadUIFactor=true,
    BaseSpread=true,AimSpread=true,HipSpread=true,MoveSpread=true,JumpSpread=true,
}
local USERDATA_KEYS={
    "EnableSpringGunKick","bEnableRecoil","bEnableCameraShake",
    "RecoilShakePitch","RecoilShakeYaw","RecoilShakePitchWithCurve","RecoilShakeYawWithCurve",
    "RecoilShakeScale","SideAimingRecoilShakeFactor","SpringGunKick",
    "WeaponDataSpringGunKick","WeaponRecoilShake","WeaponRecoilShakeElementConfig",
    "WeaponRecoilShakeManualCurveConfigs","WeaponRecoilShakeWithCurve",
    "RecoilPitch","RecoilYaw","VerticalRecoil","HorizontalRecoil",
    "CameraRecoilScale","GunRecoilScale","RecoilUp","RecoilSide",
    "GunSwayScale","SwayScale","BreathSwayScale",
    "HorizontalRecoilSpeed","VerticalRecoilSpeed","HorizontalRecoilSpeedForZoomIn","VerticalRecoilSpeedForZoomIn",
    "FireRecoilVerticalScale","FireRecoilHorizontalScale","RecoilScale","CameraShakeScale",
    "Spread","SpreadMax","SpreadMaxFinal","ExtraSpread","FireSpreadFactor","FireSpreadItems",
    "X","Y","Z","W","Min","Max",
}
function Weapons:verifyWriteback(entry)
    local e=self.engine;local keys=self.verifyKeys
    if not keys then
        keys={};local seen={}
        local function add(key)if not seen[key]then seen[key]=true;keys[#keys+1]=key end end
        for _,key in ipairs(USERDATA_KEYS)do add(key)end
        for _,spec in pairs(GROUPS)do for key in pairs(spec.fields)do add(key)end end
        self.verifyKeys=keys
    end
    local budget=180
    local function matches(actual,expected,depth)
        if actual==expected then return true end
        if actual==nil or depth>3 then return false end
        local kind=type(expected)
        if kind~="table" and kind~="userdata" then return actual==expected end
        local checked=0
        for _,key in ipairs(keys)do
            if budget<=0 then break end;budget=budget-1
            local value=e:read(expected,key)
            if type(value)=="number" or type(value)=="boolean" then
                checked=checked+1;if e:read(actual,key)~=value then return false end
            elseif type(value)=="table" or type(value)=="userdata" then
                checked=checked+1;if not matches(e:read(actual,key),value,depth+1)then return false end
            end
        end
        return checked>0
    end
    return matches(e:read(entry.owner,entry.key),entry.value,0)
end
function Weapons:extendObject(obj,parent,key,depth)
    if type(obj)~="userdata" and type(self.engine:read(obj,"TableExtend"))~="function" then return obj end
    local ext=self.extended[obj] or self.engine:methodValue(obj,"TableExtend")
    if type(ext)=="table" then
        self.extended[obj]=ext
        if parent~=nil and key~=nil then
            self:bindWriteback(parent,key,ext,depth)
        end
        return ext
    end
    return obj
end
function Weapons:applyTable(scope,specification,weaponId)
    local data
    for _,path in ipairs(specification.paths or {})do
        data=self.engine:gameTable(path,true)
        if type(data)=="table" or type(data)=="userdata" then break end
    end
    local native=data
    data=self:extendObject(data)
    if type(data)~="table" then return 0,"Chưa đọc được bảng vũ khí" end
    local channelMap=(scope=="no_spread") and SPREAD_CHANNEL or RECOIL_CHANNEL
    local updated=0
    local seen={}
    local budget=12000
    local function walk(obj,depth,inChannel)
        if budget<=0 or depth>8 or obj==nil or seen[obj] then return end
        local t=type(obj)
        if t~="table" and t~="userdata" then return end
        seen[obj]=true
        if t=="table" then
            local ok,iter,st,k=pcall(pairs,obj)
            if not ok then return end
            for key,val in iter,st,k do
                local before=updated
                budget=budget-1
                if budget<=0 then return end
                local targetVal
                if (scope=="no_recoil" or scope=="anti_shake") and (key=="EnableSpringGunKick" or key=="bEnableRecoil" or key=="bEnableCameraShake") and type(val)=="boolean" then
                    targetVal=false
                elseif (channelMap[key] or specification.fields[key]==0) and type(val)=="number" then
                    targetVal=0
                elseif inChannel and (key=="X" or key=="Y" or key=="Z" or key=="W" or key=="Min" or key=="Max") and type(val)=="number" then
                    targetVal=0
                end
                if targetVal~=nil then
                    if self.patches:set(scope,obj,key,targetVal) then updated=updated+1 end
                elseif type(val)=="table" or type(val)=="userdata" then
                    local child=self:extendObject(val,obj,key,depth)
                    walk(child,depth+1,inChannel or channelMap[key]==true)
                end
                if depth==0 and native~=data and updated>before then
                    local bound=self.writebacks[obj] and self.writebacks[obj][key]
                    self:bindWriteback(native,key,bound and bound.value or val,-1)
                end
            end
        else
            for _,key in ipairs(USERDATA_KEYS) do
                budget=budget-1
                if budget<=0 then return end
                local val=self.engine:read(obj,key)
                if val~=nil then
                    local targetVal
                    if (scope=="no_recoil" or scope=="anti_shake") and (key=="EnableSpringGunKick" or key=="bEnableRecoil" or key=="bEnableCameraShake") and type(val)=="boolean" then
                        targetVal=false
                    elseif (channelMap[key] or specification.fields[key]==0) and type(val)=="number" then
                        targetVal=0
                    elseif inChannel and (key=="X" or key=="Y" or key=="Z" or key=="W" or key=="Min" or key=="Max") and type(val)=="number" then
                        targetVal=0
                    end
                    if targetVal~=nil then
                        if self.patches:set(scope,obj,key,targetVal) then updated=updated+1 end
                    elseif type(val)=="table" or type(val)=="userdata" then
                        local child=self:extendObject(val,obj,key,depth)
                        walk(child,depth+1,inChannel or channelMap[key]==true)
                    end
                end
            end
        end
    end
    -- Ưu tiên dòng của vũ khí đang cầm trước khi duyệt phần còn lại của bảng.
    if weaponId~=nil then
        for _,idKey in ipairs({weaponId,tostring(weaponId)}) do
            local row=data[idKey]
            if type(row)=="table" or type(row)=="userdata" then
                local before=updated
                local child=self:extendObject(row,data,idKey,0)
                walk(child,1,false)
                if native~=data and updated>before then
                    local bound=self.writebacks[data] and self.writebacks[data][idKey]
                    self:bindWriteback(native,idKey,bound and bound.value or row,-1)
                end
            end
        end
    end
    walk(data,0,false)
    self:flushWritebacks()
    return updated
end
function Weapons:restoreDirect()
    local pending={}
    for object,values in pairs(self.direct)do
        local failed=false
        if self.engine:isValid(object)then
            for _,entry in ipairs(values)do
                local ok,result
                if entry.setter then ok,result=self.engine:method(object,entry.setter,entry.value)
                else
                    local value=self.engine:read(object,entry.field)
                    ok=value and self.engine:write(value,"BaseValue",entry.base)
                    if ok then ok=self.engine:write(value,"CurrentValue",entry.current)end
                    if ok then ok=self.engine:write(object,entry.field,value)end
                end
                if not ok or result==false then failed=true end
            end
        end
        if failed then pending[object]=values else self.engine:release(object)end
    end
    self.direct=pending
end
function Weapons:applyLocal(scope,specification)
    local seen,count,nodes={},0,0
    local function visit(object,depth)
        if not object or seen[object]or depth>4 or nodes>=96 then return end
        if type(object)~="table"and type(object)~="userdata"then return end
        seen[object]=true;nodes=nodes+1
        for field,value in pairs(specification.fields)do
            local orig=self.engine:read(object,field)
            if type(orig)==type(value)then
                if self.patches:set(scope,object,field,value)then count=count+1 end
            elseif value==0 and (type(orig)=="table"or type(orig)=="userdata")then
                local bound=self.writebacks[object] and self.writebacks[object][field]
                orig=bound and bound.value or orig
                local changed=self:zeroStruct(scope,orig)
                if changed>0 then self:bindWriteback(object,field,orig,depth)end
                count=count+changed
            end
        end
        for _,field in ipairs({"WeaponData","WeaponRecoil","WeaponSpread","WeaponDataSpringGunKick",
            "WeaponRecoilShake","WeaponRecoilShakeElementConfig","WeaponRecoilShakeWithCurve",
            "CurWaistDataRecoil","CurAimDataRecoil","RecoilModifierConfig",
            "RecoilModifierConfigForAiming","WeaponCameraShake","RecoilConfig","SpreadConfig","RecoilBase"})do
            visit(self.engine:read(object,field),depth+1)
        end
    end
    visit(self.nativeWeapon,0)
    visit(self.proxy,0)
    visit(self.dataCore,0)
    visit(self.dataFiring,0)
    visit(self.recoilComp,0)
    visit(self.fireShakeComp,0)
    visit(self.gunKickComp,0)
    visit(self.spread,0)
    visit(self.cameraComp,0)
    self:flushWritebacks()
    return count
end
function Weapons:nativeContext(snapshot)
    if self.nativeWeapon==snapshot.weapon and self.nativeActor==snapshot.character and self.clock<(self.nativeAt or 0)then return end
    self.nativeWeapon=snapshot.weapon;self.nativeActor=snapshot.character;self.nativeAt=self.clock+.5
    local e=self.engine;local board=e:read(snapshot.character,"Blackboard")
    local asc=e:read(board,"GPASC")or e:methodValue(snapshot.character,"GetGPASC")
    local center=e:read(board,"AttributesCenter")or e:methodValue(snapshot.character,"GetAttributeCenter")
    local class=e:resolve("GPAttributeSetOther")
    self.attributes=e:methodValue(asc,"FindAttributeSetByClass",class)or e:methodValue(asc,"GP_FindAttributeSetByClass",class)
        or e:methodValue(center,"FindAttributeSetByClass",class)
    self.spread=e:methodValue(snapshot.weapon,"GetWeaponFuncComponentFireSpreadCache")
        or e:component(snapshot.weapon,"WeaponFuncComponentSpread")
    self.proxy=e:component(snapshot.weapon,"WeaponDataComponentProxy")
    self.dataCore=e:methodValue(snapshot.weapon,"GetWeaponDataComponentCoreCache")
        or e:methodValue(snapshot.weapon,"GetGPWeaponDataComponentCoreCache")
        or e:component(snapshot.weapon,"WeaponDataComponentCore")
    self.dataFiring=e:component(snapshot.weapon,"WeaponDataComponentFiring")
        or e:component(snapshot.weapon,"WeaponFuncComponentFiring")
    self.recoilComp=e:component(snapshot.weapon,"WeaponFuncComponentRecoil")
        or e:component(snapshot.weapon,"WeaponDataComponentRecoil")
    self.fireShakeComp=e:methodValue(snapshot.weapon,"GetWeaponFuncComponentFireShakeCache")
        or e:component(snapshot.weapon,"WeaponFuncComponentFireShake")
    self.gunKickComp=e:component(snapshot.weapon,"WeaponFuncComponentGunKick")
    self.cameraComp=e:component(snapshot.weapon,"WeaponFuncComponentCamera")
        or e:component(snapshot.weapon,"WeaponFuncComponentShake")
    self.nativeSummary="attributes="..tostring(self.attributes~=nil)..",recoil="..tostring(self.recoilComp~=nil)
        ..",fire_shake="..tostring(self.fireShakeComp~=nil)..",gun_kick="..tostring(self.gunKickComp~=nil)
end
function Weapons:probe(snapshot,settings)
    local active=settings.no_recoil or settings.anti_shake
    if not active then
        self.probeActive=false;self.nativeProbe="disabled";return
    end
    self.probeActive=true
    local changed=self.probeWeapon~=snapshot.weapon or self.probeWeaponId~=snapshot.weaponId
    if not changed and self.clock<(self.probeAt or 0)then return end
    self.probeAt=self.clock+1;self.probeWeapon=snapshot.weapon;self.probeWeaponId=snapshot.weaponId
    local e=self.engine;local parts={}
    local function className(object)
        local class=e:methodValue(object,"GetClass")
        local name=e:name(e:methodValue(class,"GetName"))
        return name~="" and name:gsub("[\r\n;]"," "):sub(1,80) or "unknown"
    end
    local function scalar(value)
        if type(value)=="number"then return string.format("%.6g",value)
        elseif type(value)=="boolean"then return tostring(value)end
        return type(value)
    end
    local function target(label,object)
        if not e:isValid(object)then parts[#parts+1]=label.."=missing";return end
        local values={label.."="..className(object)}
        for _,axis in ipairs({"Vertical","Horizontal"})do
            local getter="GetFireRecoil"..axis.."Scale"
            local setter="SetFireRecoil"..axis.."ScaleSimple"
            local get=type(e:read(object,getter))=="function"
            local set=type(e:read(object,setter))=="function"
            local ok,value=false,nil;if get then ok,value=e:method(object,getter)end
            values[#values+1]=axis.."(get="..tostring(get)..",set="..tostring(set)..",value="..(ok and scalar(value) or "unreadable")..")"
        end
        for _,field in ipairs({"FireRecoilVerticalScale","FireRecoilHorizontalScale","RecoilShakeScale","CameraShakeScale","RecoilShakePitch","RecoilShakeYaw","EnableSpringGunKick"})do
            local value=e:read(object,field)
            if value~=nil then
                local base,current=e:read(value,"BaseValue"),e:read(value,"CurrentValue")
                values[#values+1]=field.."="..((base~=nil or current~=nil)and("Base:"..scalar(base)..",Current:"..scalar(current))or scalar(value))
            end
        end
        parts[#parts+1]=table.concat(values,",")
    end
    target("weapon",snapshot.weapon);target("attributes",self.attributes)
    target("recoil",self.recoilComp);target("fire_shake",self.fireShakeComp)
    target("gun_kick",self.gunKickComp);target("data_core",self.dataCore)
    target("data_firing",self.dataFiring);target("camera",self.cameraComp)
    self.nativeProbe=table.concat(parts,"; ")
    if changed or self.clock>=(self.componentProbeAt or 0)then
        self.componentProbeAt=self.clock+5
        local components={}
        for _,component in ipairs(e:components(snapshot.weapon,"ActorComponent",16))do
            components[#components+1]=className(component)
        end
        self.componentInventory=#components>0 and table.concat(components,",") or "enumeration unavailable"
    end
    self.probeClock=self.clock;self.probeSerial=(self.probeSerial or 0)+1
end
function Weapons:restoreSpread()
    local pending={}
    for component,method in pairs(self.spreadOriginal or{})do
        local ok=true
        if self.engine:isValid(component)and self.engine:read(component,"FireSpreadMethod")==nil then
            ok=self.engine:write(component,"FireSpreadMethod",method)
        end
        if ok then self.engine:release(method)else pending[component]=method end
    end
    self.spreadOriginal=pending
end
function Weapons:enforceDirectRecoil(object)
    if not object or not self.engine:isValid(object) then return 0 end
    local applied=0
    local saved=self.direct[object]
    if not saved then
        if self.clock<(self.directProbe[object] or 0)then return 0 end
        self.directProbe[object]=self.clock+.25
        saved={}
        for _,axis in ipairs({"Vertical","Horizontal"}) do
            local getter="GetFireRecoil"..axis.."Scale"
            local setter="SetFireRecoil"..axis.."ScaleSimple"
            local value=self.engine:methodValue(object,getter)
            if type(value)=="number" then
                local ok,result=self.engine:method(object,setter,0)
                local actual=self.engine:methodValue(object,getter)
                if (ok and result~=false) or (type(actual)=="number" and actual~=value) then
                    saved[#saved+1]={setter=setter,getter=getter,value=value}
                    if ok and result~=false and actual==0 then applied=applied+1 end
                end
            end
        end
        for _,field in ipairs({"FireRecoilVerticalScale","FireRecoilHorizontalScale","RecoilShakeScale","CameraShakeScale"})do
            local value=self.engine:read(object,field)
            if type(value)=="table"or type(value)=="userdata"then
                if type(self.engine:read(value,"BaseValue"))=="number"and type(self.engine:read(value,"CurrentValue"))=="number"then
                    local originalBase,originalCurrent=value.BaseValue,value.CurrentValue
                    local ok=self.engine:write(value,"BaseValue",0)
                    if ok then ok=self.engine:write(value,"CurrentValue",0)end
                    if ok then ok=self.engine:write(object,field,value)end
                    if ok then
                        local actual=self.engine:read(object,field)
                        ok=self.engine:read(actual,"BaseValue")==0 and self.engine:read(actual,"CurrentValue")==0
                    end
                    if ok then saved[#saved+1]={field=field,base=originalBase,current=originalCurrent};applied=applied+1
                    else
                        self.engine:write(value,"BaseValue",originalBase);self.engine:write(value,"CurrentValue",originalCurrent)
                        self.engine:write(object,field,value)
                    end
                end
            end
        end
        if #saved>0 then self.engine:retain(object);self.direct[object]=saved end
        return applied
    end
    -- Giữ chặt giá trị 0 mỗi frame phòng trường hợp GAS/ADS/bắn tự reset CurrentValue về 1.
    for _,entry in ipairs(saved)do
        if entry.setter then
            local ok,result=self.engine:method(object,entry.setter,0)
            if ok and result~=false and self.engine:methodValue(object,entry.getter)==0 then applied=applied+1 end
        elseif entry.field then
            local value=self.engine:read(object,entry.field)
            local ok=value~=nil
            if value and (self.engine:read(value,"CurrentValue")~=0 or self.engine:read(value,"BaseValue")~=0) then
                ok=self.engine:write(value,"BaseValue",0)
                if ok then ok=self.engine:write(value,"CurrentValue",0)end
                if ok then ok=self.engine:write(object,entry.field,value)end
            end
            local actual=self.engine:read(object,entry.field)
            if ok and self.engine:read(actual,"BaseValue")==0 and self.engine:read(actual,"CurrentValue")==0 then applied=applied+1 end
        end
    end
    return applied
end
function Weapons:update(snapshot,settings,delta)
    if self.world~=snapshot.world then self:stop();self.world=snapshot.world end
    self.clock=self.clock+delta
    if self.nativeWeapon and(self.nativeWeapon~=snapshot.weapon or self.nativeActor~=snapshot.character)then
        self:restoreDirect();self:restoreSpread()
        for scope in pairs(GROUPS)do self:restoreScope(scope);self.retryAt[scope]=nil end
    end
    self:nativeContext(snapshot)
    self.spreadOriginal=self.spreadOriginal or{}
    if settings.no_spread and self.spread then
        local method=self.engine:read(self.spread,"FireSpreadMethod")
        if method and not self.spreadOriginal[self.spread]then self.engine:retain(method);self.spreadOriginal[self.spread]=method end
        if self.spreadOriginal[self.spread]then self.engine:write(self.spread,"FireSpreadMethod",nil)end
    elseif next(self.spreadOriginal)then self:restoreSpread()end
    local count=0
    for scope,specification in pairs(GROUPS) do
        if not settings[scope] and self.retryAt[scope] then
            if self:restoreScope(scope)then self.states[scope]=nil;self.retryAt[scope]=nil
            else self.status="Chưa ghi ngược được giá trị gốc; đang thử lại"end
        end
        if settings[scope] and (not self.retryAt[scope] or self.clock>=self.retryAt[scope]) then
            -- Áp dụng CẢ local component lẫn DataTable (không bỏ qua DataTable khi local > 0).
            local localChanged=self:applyLocal(scope,specification)
            local tableChanged,message=self:applyTable(scope,specification,snapshot.weaponId)
            local totalChanged=localChanged+(tableChanged or 0)
            self.retryAt[scope]=self.clock+1.5
            self.states[scope]=totalChanged>0 and (self.writebackFailed or 0)==0
            self.diagnostics[scope]="local="..localChanged..",table="..(tableChanged or 0)..",writeback_failed="..(self.writebackFailed or 0)
            if (self.writebackFailed or 0)>0 then self.status="Ghi ngược struct/bảng vũ khí chưa được xác nhận"
            else self.status=totalChanged>0 and ("Đã áp dụng "..totalChanged.." thuộc tính vũ khí") or (message or "Chưa có thuộc tính vũ khí phù hợp")end
        end
        if settings[scope] then count=count+1 end
    end
    if (settings.no_recoil or settings.anti_shake) and snapshot.weapon then
        local directApplied=0
        -- Không dùng ipairs trên danh sách có nil: thiếu attributes không được bỏ component phía sau.
        local function enforce(target)if target then directApplied=directApplied+self:enforceDirectRecoil(target)end end
        enforce(snapshot.weapon);enforce(self.attributes);enforce(self.recoilComp)
        enforce(self.fireShakeComp);enforce(self.gunKickComp);enforce(self.dataCore)
        self.directApplied=directApplied
        self.recoilEffective=directApplied>0
        if settings.no_recoil and self.recoilComp then self.engine:method(self.recoilComp,"ResetRecoilValues") end
        if settings.anti_shake and self.fireShakeComp then self.engine:method(self.fireShakeComp,"ResetRecoilValues") end
        if directApplied>0 then self.status="Hệ số giật/rung: "..directApplied.." mục đọc về 0" end
    else self.directApplied=0;self.recoilEffective=false;if next(self.direct) then self:restoreDirect()end end
    if count==0 then self.status=(next(self.direct)or next(self.spreadOriginal))and "Đang chờ khôi phục vũ khí"or "Đã tắt"end
    self:probe(snapshot,settings)
end
function Weapons:stop()
    self:restoreDirect();self:restoreSpread()
    self.nativeWeapon=nil;self.nativeActor=nil;self.recoilComp=nil;self.fireShakeComp=nil;self.gunKickComp=nil
    self.dataCore=nil;self.dataFiring=nil;self.cameraComp=nil
    local restored=true
    for scope in pairs(GROUPS) do if not self:restoreScope(scope)then restored=false end end
    if restored then
        for owner in pairs(self.writebacks)do self.engine:release(owner)end
        self.writebacks={};self.extended={}
    end
    self.directProbe={}
    self.states={};self.retryAt={}
end
return Weapons

