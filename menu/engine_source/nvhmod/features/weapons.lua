-- Không giật, gom đạn, chống rung: áp dụng đồng thời lên vũ khí local, component chức năng, GAS attributes và bảng dữ liệu.
local Weapons={}
Weapons.__index=Weapons
local GROUPS={
    no_recoil={paths={"WeaponBase/WeaponRecoilTable","weaponBase/weaponrecoiltable","/Game/DataTables/WeaponBase/WeaponRecoilTable"},fields={
        FireRecoilVerticalScale=0,FireRecoilHorizontalScale=0,RecoilScale=0,
        RecoilPitch=0,RecoilYaw=0,VerticalRecoil=0,HorizontalRecoil=0,
        VerticalRecoilSpeed=0,HorizontalRecoilSpeed=0,VerticalRecoilSpeedForZoomIn=0,HorizontalRecoilSpeedForZoomIn=0,
        RecoilShakePitch=0,RecoilShakeYaw=0,bEnableRecoil=false,
        CameraRecoilScale=0,GunRecoilScale=0,RecoilUp=0,RecoilSide=0}},
    no_spread={paths={"WeaponBase/WeaponSpreadTable","weaponBase/weaponspreadtable","/Game/DataTables/WeaponBase/WeaponSpreadTable"},fields={
        Spread=0,SpreadMax=0,SpreadMaxFinal=0,ExtraSpread=0,
        FireSpreadFactor=0,LuaDisplaySpreadFactor=0,LuaDisplaySpreadUIFactor=0,
        BaseSpread=0,AimSpread=0,HipSpread=0,MoveSpread=0,JumpSpread=0}},
    anti_shake={paths={"WeaponBase/WeaponRecoilTable","weaponBase/weaponrecoiltable","/Game/DataTables/WeaponBase/WeaponRecoilTable"},fields={
        EnableSpringGunKick=false,RecoilShakePitch=0,RecoilShakeYaw=0,
        SideAimingRecoilShakeFactor=0,SpringGunKick=0,CameraShakeScale=0,
        GunSwayScale=0,SwayScale=0,BreathSwayScale=0,bEnableCameraShake=false}},
}
function Weapons.new(engine,patches)
    return setmetatable({engine=engine,patches=patches,states={},retryAt={},clock=0,status="Đã tắt",direct={}},Weapons)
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
    "SideAimingRecoilShakeFactor","SpringGunKick",
    "WeaponDataSpringGunKick","WeaponRecoilShake","WeaponRecoilShakeElementConfig",
    "WeaponRecoilShakeManualCurveConfigs","WeaponRecoilShakeWithCurve",
    "HorizontalRecoilSpeed","VerticalRecoilSpeed","HorizontalRecoilSpeedForZoomIn","VerticalRecoilSpeedForZoomIn",
    "FireRecoilVerticalScale","FireRecoilHorizontalScale","RecoilScale","CameraShakeScale",
    "Spread","SpreadMax","SpreadMaxFinal","ExtraSpread","FireSpreadFactor","FireSpreadItems",
    "X","Y","Z","W","Min","Max",
}
function Weapons:extendObject(obj,parent,key)
    if type(obj)~="userdata" then return obj end
    local ext=self.engine:methodValue(obj,"TableExtend")
    if type(ext)=="table" then
        if type(parent)=="table" and key~=nil then
            pcall(function() parent[key]=ext end)
        end
        return ext
    end
    return obj
end
function Weapons:applyTable(scope,specification)
    local data
    for _,path in ipairs(specification.paths or {})do
        data=self.engine:gameTable(path)
        if type(data)=="table" or type(data)=="userdata" then break end
    end
    data=self:extendObject(data)
    if type(data)~="table" then return 0,"Chưa đọc được bảng vũ khí" end
    local channelMap=(scope=="no_spread") and SPREAD_CHANNEL or RECOIL_CHANNEL
    local updated=0
    local seen={}
    local budget=6000
    local function walk(obj,depth,inChannel)
        if budget<=0 or depth>8 or obj==nil or seen[obj] then return end
        local t=type(obj)
        if t~="table" and t~="userdata" then return end
        seen[obj]=true
        if t=="table" then
            local ok,iter,st,k=pcall(pairs,obj)
            if not ok then return end
            for key,val in iter,st,k do
                budget=budget-1
                if budget<=0 then return end
                local targetVal
                if (scope=="no_recoil" or scope=="anti_shake") and (key=="EnableSpringGunKick" or key=="bEnableRecoil" or key=="bEnableCameraShake") and type(val)=="boolean" then
                    targetVal=false
                elseif channelMap[key] and type(val)=="number" then
                    targetVal=0
                elseif inChannel and (key=="X" or key=="Y" or key=="Z" or key=="W" or key=="Min" or key=="Max") and type(val)=="number" then
                    targetVal=0
                end
                if targetVal~=nil then
                    if self.patches:set(scope,obj,key,targetVal) then updated=updated+1 end
                elseif type(val)=="table" or type(val)=="userdata" then
                    local child=self:extendObject(val,obj,key)
                    walk(child,depth+1,inChannel or channelMap[key]==true)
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
                    elseif channelMap[key] and type(val)=="number" then
                        targetVal=0
                    elseif inChannel and (key=="X" or key=="Y" or key=="Z" or key=="W" or key=="Min" or key=="Max") and type(val)=="number" then
                        targetVal=0
                    end
                    if targetVal~=nil then
                        if self.patches:set(scope,obj,key,targetVal) then updated=updated+1 end
                    elseif type(val)=="table" or type(val)=="userdata" then
                        local child=self:extendObject(val)
                        walk(child,depth+1,inChannel or channelMap[key]==true)
                    end
                end
            end
        end
    end
    walk(data,0,false)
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
                count=count+self:zeroStruct(scope,orig)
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
        saved={}
        for _,axis in ipairs({"Vertical","Horizontal"}) do
            local getter="GetFireRecoil"..axis.."Scale"
            local setter="SetFireRecoil"..axis.."ScaleSimple"
            local value=self.engine:methodValue(object,getter)
            if type(value)=="number" then
                local ok,result=self.engine:method(object,setter,0)
                if ok and result~=false then saved[#saved+1]={setter=setter,value=value};applied=applied+1 end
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
                    if ok then saved[#saved+1]={field=field,base=originalBase,current=originalCurrent};applied=applied+1
                    else
                        self.engine:write(value,"BaseValue",originalBase);self.engine:write(value,"CurrentValue",originalCurrent)
                        self.engine:write(object,field,value)
                    end
                end
            end
        end
        self.engine:retain(object);self.direct[object]=saved
        return applied
    end
    -- Giữ chặt giá trị 0 mỗi frame phòng trường hợp GAS/ADS/bắn tự reset CurrentValue về 1.
    for _,entry in ipairs(saved)do
        if entry.setter then
            local ok,result=self.engine:method(object,entry.setter,0)
            if ok and result~=false then applied=applied+1 end
        elseif entry.field then
            local value=self.engine:read(object,entry.field)
            if value and (self.engine:read(value,"CurrentValue")~=0 or self.engine:read(value,"BaseValue")~=0) then
                self.engine:write(value,"BaseValue",0)
                self.engine:write(value,"CurrentValue",0)
                self.engine:write(object,entry.field,value)
                applied=applied+1
            end
        end
    end
    return applied
end
function Weapons:update(snapshot,settings,delta)
    if self.world~=snapshot.world then self:stop();self.world=snapshot.world end
    self.clock=self.clock+delta
    if self.nativeWeapon and(self.nativeWeapon~=snapshot.weapon or self.nativeActor~=snapshot.character)then
        self:restoreDirect();self:restoreSpread()
        for scope in pairs(GROUPS)do self.patches:restore(scope);self.retryAt[scope]=nil end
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
        if not settings[scope] and self.retryAt[scope] then self.patches:restore(scope);self.states[scope]=nil;self.retryAt[scope]=nil end
        if settings[scope] and (not self.retryAt[scope] or self.clock>=self.retryAt[scope]) then
            -- Áp dụng CẢ local component lẫn DataTable (không bỏ qua DataTable khi local > 0).
            local localChanged=self:applyLocal(scope,specification)
            local tableChanged,message=self:applyTable(scope,specification)
            local totalChanged=localChanged+(tableChanged or 0)
            self.retryAt[scope]=self.clock+1.5
            self.states[scope]=totalChanged>0
            self.status=totalChanged>0 and ("Đã áp dụng "..totalChanged.." thuộc tính vũ khí") or (message or "Chưa có thuộc tính vũ khí phù hợp")
        end
        if settings[scope] then count=count+1 end
    end
    if (settings.no_recoil or settings.anti_shake) and snapshot.weapon then
        local directApplied=0
        for _,target in ipairs({snapshot.weapon,self.attributes,self.recoilComp,self.fireShakeComp,self.gunKickComp,self.dataCore})do
            if target then directApplied=directApplied+self:enforceDirectRecoil(target) end
        end
        if settings.no_recoil and self.recoilComp then self.engine:method(self.recoilComp,"ResetRecoilValues") end
        if settings.anti_shake and self.fireShakeComp then self.engine:method(self.fireShakeComp,"ResetRecoilValues") end
        if directApplied>0 then self.status="Đã áp dụng chống giật/rung vũ khí" end
    elseif next(self.direct) then self:restoreDirect() end
    if count==0 then self.status=(next(self.direct)or next(self.spreadOriginal))and "Đang chờ khôi phục vũ khí"or "Đã tắt"end
end
function Weapons:stop()
    self:restoreDirect();self:restoreSpread()
    self.nativeWeapon=nil;self.nativeActor=nil;self.recoilComp=nil;self.fireShakeComp=nil;self.gunKickComp=nil
    self.dataCore=nil;self.dataFiring=nil;self.cameraComp=nil
    for scope in pairs(GROUPS) do self.patches:restore(scope) end
    self.states={};self.retryAt={}
end
return Weapons
