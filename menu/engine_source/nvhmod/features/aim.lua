local Math=require("nvhmod.engine.math3d")
local Aim={}
Aim.__index=Aim
function Aim.new(engine,entities,projection,renderer)
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,status="Đã tắt",projectiles=setmetatable({}, {__mode="k"})},Aim)
end
function Aim:select(snapshot,records,settings,homing)
    local radius=homing and settings.homing_radius or settings.aim_radius
    local part=homing and settings.homing_part or settings.aim_part
    local ignoreBots=settings.aim_ignore_bots
    if homing then ignoreBots=settings.homing_ignore_bots end
    local best,score
    for _,record in ipairs(records) do
        if not record.teammate and (not ignoreBots or record.bot~=true) and record.distance<=settings.aim_distance then
            local point=self.entities:part(record.actor,part)
            local screen=point and self.projection:world(self.engine:vector(point.X,point.Y,point.Z))
            if screen then
                local centerDistance=math.sqrt((screen.x-self.projection.centerX)^2+(screen.y-self.projection.centerY)^2)
                if centerDistance<=radius and (not settings.aim_visible or self.entities:visible(snapshot,record.actor,point)==true) then
                    local rank=centerDistance
                    if settings.aim_priority=="distance" then rank=record.distance
                    elseif settings.aim_priority=="health" then rank=record.health or math.huge end
                    if not score or rank<score then best={record=record,point=point};score=rank end
                end
            end
        end
    end
    return best
end
function Aim:camera(snapshot)
    local camera=self.engine:read(snapshot.controller,"PlayerCameraManager")
    return Math.point(self.engine:methodValue(camera,"GetCameraLocation"))
        or Math.point(self.engine:methodValue(snapshot.controller,"GetFocalLocation"))
end
function Aim:trigger(snapshot,settings)
    local weapon=snapshot.weapon
    local firing=self.engine:methodValue(weapon,"IsFiring")
    if type(firing)~="boolean" then firing=self.engine:read(weapon,"bIsFiring") end
    local aiming=self.engine:methodValue(snapshot.character,"IsAiming")
    if type(aiming)~="boolean" then aiming=self.engine:methodValue(weapon,"IsADS") end
    if type(aiming)~="boolean" then aiming=self.engine:read(weapon,"bIsADS") end
    self.fireSource=type(firing)=="boolean"and "native_or_field"or "unavailable"
    self.adsSource=type(aiming)=="boolean"and "native_or_field"or "unavailable"
    self.firing,self.aiming=firing,aiming
    return (settings.aim_fire and firing==true) or (settings.aim_ads and aiming==true),firing,aiming
end
function Aim:steer(snapshot,target,settings,delta)
    local origin=self:camera(snapshot)
    local rotation=self.engine:methodValue(snapshot.controller,"GetControlRotation")
    if not origin or not rotation then return false,"Chưa đọc được camera local" end
    local point={X=target.point.X,Y=target.point.Y,Z=target.point.Z}
    if settings.prediction then
        local velocity=Math.point(self.engine:methodValue(target.record.actor,"GetVelocity"))
        local speed=tonumber(self.engine:methodValue(snapshot.weapon,"GetBulletSpeed"))
        if velocity and speed and speed>1 then
            local travel=math.min(2,Math.distance(origin,point)/speed)
            point.X=point.X+velocity.X*travel;point.Y=point.Y+velocity.Y*travel;point.Z=point.Z+velocity.Z*travel
        end
    end
    local pitch,yaw=Math.lookAt(origin,point)
    local previousPitch,previousYaw=self.engine:read(rotation,"Pitch"),self.engine:read(rotation,"Yaw")
    if type(previousPitch)~="number" or type(previousYaw)~="number" then return false,"Không đọc được hướng camera" end
    local amount=1-math.exp(-settings.aim_speed*delta/5)
    local desired,errorMessage=self.engine:construct("Rotator",Math.smooth(previousPitch,pitch,amount),Math.smooth(previousYaw,yaw,amount),0)
    if not desired then return false,errorMessage end
    local ok,result=self.engine:method(snapshot.controller,"SetControlRotation",desired)
    return ok and result~=false,ok and nil or tostring(result)
end
function Aim:homing(snapshot,records,settings)
    local target=self:select(snapshot,records,settings,true)
    if not target then self.homingStatus="Chưa có mục tiêu hợp lệ";return end
    local bullets,supported=self.engine:actors(snapshot.world,{"GPWeaponBulletProjectile"},192)
    if not supported then self.homingStatus="API danh sách đạn chưa khả dụng";return end
    local redirected=0
    for _,bullet in ipairs(bullets) do
        local owner=self.engine:methodValue(bullet,"GetCharacterOwner") or self.engine:read(bullet,"CharacterOwner")
            or self.engine:methodValue(bullet,"GetInstigator")
        if owner==snapshot.character then
            local accepted=self.projectiles[bullet]
            if accepted==nil then accepted=math.random(1,100)<=settings.homing_probability;self.projectiles[bullet]=accepted end
            if accepted then
                local movement=self.engine:read(bullet,"BulletMovementComp") or self.engine:methodValue(bullet,"GetProjectileMovementComponent")
                    or self.engine:component(bullet,"GPWeaponProjectileMovementComponent")
                local velocity=Math.point(self.engine:read(movement,"Velocity"))
                local origin=self.entities:position(bullet)
                if velocity and origin then
                    local speed=math.sqrt(velocity.X^2+velocity.Y^2+velocity.Z^2)
                    local distance=Math.distance(origin,target.point)
                    if speed>1 and distance>1 then
                        local desired=self.engine:vector((target.point.X-origin.X)/distance*speed,
                            (target.point.Y-origin.Y)/distance*speed,(target.point.Z-origin.Z)/distance*speed)
                        if desired and self.engine:write(movement,"Velocity",desired) then redirected=redirected+1 end
                    end
                end
            end
        end
    end
    self.homingStatus="Đã cập nhật "..redirected.." viên đạn local"
end
function Aim:update(snapshot,records,settings,delta)
    if self.world~=snapshot.world then self.world=snapshot.world;self.projectiles=setmetatable({}, {__mode="k"}) end
    if settings.aim_fire or settings.aim_ads then
        self.renderer:circle(self.projection.centerX,self.projection.centerY,settings.aim_radius,self.engine:color(1,.2,.3,.7))
        local triggered,firing,aiming=self:trigger(snapshot,settings)
        if triggered then
            local target=self:select(snapshot,records,settings,false)
            if target then local ok,message=self:steer(snapshot,target,settings,delta);self.status=ok and "Đang hỗ trợ ngắm" or message
            else self.status="Chưa có mục tiêu hợp lệ" end
        elseif firing==nil and aiming==nil then self.status="Chưa có API trạng thái bắn/mở kính"
        else self.status="Đang chờ thao tác bắn/mở kính" end
    else self.status="Đã tắt" end
    if settings.homing then
        self.renderer:circle(self.projection.centerX,self.projection.centerY,settings.homing_radius,self.engine:color(1,.7,.1,.6))
        self:homing(snapshot,records,settings)
    else self.homingStatus="Đã tắt" end
end
return Aim
