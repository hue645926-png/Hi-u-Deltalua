-- Những trường được sửa đều xuất hiện trong lõi V11; không thêm trường C++ giả.
local Weapons={}
Weapons.__index=Weapons
local GROUPS={
    no_recoil={path="WeaponBase/WeaponRecoilTable",fields={
        FireRecoilVerticalScale=0,FireRecoilHorizontalScale=0,RecoilPitch=0,RecoilYaw=0,
        VerticalRecoil=0,HorizontalRecoil=0,RecoilShakePitch=0,RecoilShakeYaw=0}},
    no_spread={path="WeaponBase/WeaponSpreadTable",fields={
        Spread=0,SpreadMax=0,SpreadMaxFinal=0,ExtraSpread=0,FireSpreadFactor=0,LuaDisplaySpreadFactor=0,LuaDisplaySpreadUIFactor=0}},
    anti_shake={path="WeaponBase/WeaponRecoilTable",fields={
        EnableSpringGunKick=false,RecoilShakePitch=0,RecoilShakeYaw=0,SideAimingRecoilShakeFactor=0,SpringGunKick=0}},
}
function Weapons.new(engine,patches)
    return setmetatable({engine=engine,patches=patches,states={},retryAt={},clock=0,status="Đã tắt",direct={}},Weapons)
end
function Weapons:applyTable(scope,specification)
    local data=self.engine:gameTable(specification.path)
    if type(data)~="table" then return 0,"Chưa đọc được "..specification.path end
    local updated=0
    for _,row in pairs(data) do
        for field,value in pairs(specification.fields) do
            local original=self.engine:read(row,field)
            if type(original)==type(value) then
                if self.patches:set(scope,row,field,value) then updated=updated+1 end
            end
        end
    end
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
        if not object or seen[object]or depth>4 or nodes>=48 then return end
        if type(object)~="table"and type(object)~="userdata"then return end
        seen[object]=true;nodes=nodes+1
        for field,value in pairs(specification.fields)do
            if type(self.engine:read(object,field))==type(value)then
                if self.patches:set(scope,object,field,value)then count=count+1 end
            end
        end
        for _,field in ipairs({"WeaponData","WeaponRecoil","WeaponSpread","WeaponDataSpringGunKick","WeaponRecoilShake","CurWaistDataRecoil","CurAimDataRecoil","RecoilModifierConfig","RecoilModifierConfigForAiming"})do
            visit(self.engine:read(object,field),depth+1)
        end
    end
    visit(self.nativeWeapon,0);visit(self.proxy,0)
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
    self.spread=e:component(snapshot.weapon,"WeaponFuncComponentSpread")
    self.proxy=e:component(snapshot.weapon,"WeaponDataComponentProxy")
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
            local changed=self:applyLocal(scope,specification)
            local message
            if changed==0 then changed,message=self:applyTable(scope,specification)end
            self.retryAt[scope]=self.clock+2
            self.states[scope]=changed>0
            self.status=message or (changed>0 and ("Đã áp dụng "..changed.." thuộc tính vũ khí") or "Chưa có thuộc tính vũ khí phù hợp")
        end
        if settings[scope] then count=count+1 end
    end
    if settings.no_recoil and snapshot.weapon then
        for _,weapon in ipairs({snapshot.weapon,self.attributes})do
        if not self.direct[weapon] then
            local values={}
            for _,axis in ipairs({"Vertical","Horizontal"}) do
                local getter="GetFireRecoil"..axis.."Scale"
                local setter="SetFireRecoil"..axis.."ScaleSimple"
                local value=self.engine:methodValue(weapon,getter)
                if type(value)=="number" then
                    local ok,result=self.engine:method(weapon,setter,0)
                    if ok and result~=false then values[#values+1]={setter=setter,value=value} end
                end
            end
            for _,field in ipairs({"FireRecoilVerticalScale","FireRecoilHorizontalScale"})do
                local value=self.engine:read(weapon,field)
                if type(value)=="table"or type(value)=="userdata"then
                    if type(self.engine:read(value,"BaseValue"))=="number"and type(self.engine:read(value,"CurrentValue"))=="number"then
                        local originalBase,originalCurrent=value.BaseValue,value.CurrentValue
                        local ok=self.engine:write(value,"BaseValue",0)
                        if ok then ok=self.engine:write(value,"CurrentValue",0)end
                        if ok then ok=self.engine:write(weapon,field,value)end
                        if ok then values[#values+1]={field=field,base=originalBase,current=originalCurrent}
                        else
                            self.engine:write(value,"BaseValue",originalBase);self.engine:write(value,"CurrentValue",originalCurrent)
                            self.engine:write(weapon,field,value)
                        end
                    end
                end
            end
            self.engine:retain(weapon);self.direct[weapon]=values
        end
        end
    elseif next(self.direct) then self:restoreDirect() end
    if count==0 then self.status=(next(self.direct)or next(self.spreadOriginal))and "Đang chờ khôi phục vũ khí"or "Đã tắt"end
end
function Weapons:stop()
    self:restoreDirect();self:restoreSpread()
    self.nativeWeapon=nil;self.nativeActor=nil
    for scope in pairs(GROUPS) do self.patches:restore(scope) end
    self.states={};self.retryAt={}
end
return Weapons
