local Math=require("nvhmod.engine.math3d")
local Aim={}
Aim.__index=Aim
function Aim.new(engine,entities,projection,renderer)
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,
        status="Đã tắt",homingStatus="Đã tắt",projectiles=setmetatable({}, {__mode="k"}),
        aimCircleColor=engine:color(1,.16,.24,.78),homingCircleColor=engine:color(1,.74,.14,.78),
        lastAmmo=nil,lastFireTime=0,baseFov=nil,clock=0},Aim)
end
function Aim:targetPoint(record,part)
    local point=self.entities:part(record.actor,part)
    if point then return point end
    local p=record.position
    if not p then return nil end
    local half=record.halfHeight or 90
    if part=="head" then return {X=p.X,Y=p.Y,Z=p.Z+half*.72}
    elseif part=="abdomen" then return {X=p.X,Y=p.Y,Z=p.Z-half*.05}
    else return {X=p.X,Y=p.Y,Z=p.Z+half*.28} end
end
function Aim:select(snapshot,records,settings)
    local radius=settings.aim_radius
    local part=settings.aim_part
    local ignoreBots=settings.aim_ignore_bots
    local best,score
    for _,record in ipairs(records) do
        if not record.teammate and (not ignoreBots or record.bot~=true) and record.distance<=settings.aim_distance then
            local point=self:targetPoint(record,part)
            local screen=point and self.projection:world(self.engine:vector(point.X,point.Y,point.Z))
            if screen then
                local centerDistance=math.sqrt((screen.x-self.projection.centerX)^2+(screen.y-self.projection.centerY)^2)
                if centerDistance<=radius then
                    local vis=true
                    if settings.aim_visible then
                        local v=self.entities:visible(snapshot,record.actor,point)
                        if v==false then vis=false end
                    end
                    if vis then
                        local rank=centerDistance
                        if settings.aim_priority=="distance" then rank=record.distance
                        elseif settings.aim_priority=="health" then rank=record.health or math.huge end
                        if record.knocked then rank=rank+10000 end
                        if not score or rank<score then best={record=record,point=point};score=rank end
                    end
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
    local e=self.engine
    local weapon,character=snapshot.weapon,snapshot.character
    local bb=e:read(character,"Blackboard")
    -- Đọc trạng thái bắn từ nhiều ABI có thể có trên DFVN
    local firing=e:methodValue(weapon,"IsFiring")
    if type(firing)~="boolean" then firing=e:read(weapon,"bIsFiring") end
    if type(firing)~="boolean" then firing=e:methodValue(weapon,"GetIsFiring") end
    if type(firing)~="boolean" then firing=e:methodValue(weapon,"IsShooting") end
    if type(firing)~="boolean" then firing=e:methodValue(character,"IsFiring") end
    if type(firing)~="boolean" then firing=e:read(character,"bIsFiring") end
    if type(firing)~="boolean" then firing=e:read(bb,"bIsFiring") end
    -- Dự phòng phát hiện bắn qua lượng đạn trong băng giảm
    if type(firing)~="boolean" and weapon then
        local ammo=tonumber(e:methodValue(weapon,"GetCurrentAmmo") or e:methodValue(weapon,"GetCurAmmoCount") or e:read(weapon,"CurrentAmmo"))
        if ammo then
            if self.lastWeapon==weapon and self.lastAmmo and ammo<self.lastAmmo then self.lastFireTime=self.clock end
            self.lastWeapon=weapon;self.lastAmmo=ammo
            firing=(self.clock-self.lastFireTime)<=.22
        end
    end
    -- Đọc trạng thái mở kính (ADS / Zoom) từ nhiều ABI có thể có trên DFVN
    local aiming=e:methodValue(character,"IsAiming")
    if type(aiming)~="boolean" then aiming=e:methodValue(character,"IsZooming") end
    if type(aiming)~="boolean" then aiming=e:methodValue(character,"GetIsZooming") end
    if type(aiming)~="boolean" then aiming=e:methodValue(character,"IsInADS") end
    if type(aiming)~="boolean" then aiming=e:read(character,"bIsAiming") end
    if type(aiming)~="boolean" then aiming=e:read(character,"bIsZooming") end
    if type(aiming)~="boolean" then aiming=e:methodValue(weapon,"IsADS") end
    if type(aiming)~="boolean" then aiming=e:read(weapon,"bIsADS") end
    if type(aiming)~="boolean" then aiming=e:methodValue(weapon,"IsAiming") end
    if type(aiming)~="boolean" then aiming=e:read(bb,"bIsAiming") end
    if type(aiming)~="boolean" then aiming=e:read(bb,"bIsZooming") end
    -- Dự phòng phát hiện mở kính qua góc FOV camera giảm đột ngột
    if type(aiming)~="boolean" then
        local cam=e:read(snapshot.controller,"PlayerCameraManager")
        local fov=tonumber(e:methodValue(cam,"GetFOVAngle"))
        if fov and fov>10 then
            if not self.baseFov or fov>self.baseFov then self.baseFov=fov end
            if self.baseFov and fov<self.baseFov-6 then aiming=true end
        end
    end
    self.fireSource=type(firing)=="boolean"and "native_or_field"or "unavailable"
    self.adsSource=type(aiming)=="boolean"and "native_or_field"or "unavailable"
    self.firing,self.aiming=firing,aiming
    -- Nếu không bật điều kiện giới hạn (tắt cả Ngắm khi bắn & Ngắm khi mở kính)
    -- hoặc bản game không mở API bắn/ADS, Hỗ trợ ngắm vẫn chủ động khóa mục tiêu trong FOV.
    if not settings.aim_fire and not settings.aim_ads then return true,firing,aiming end
    if firing==nil and aiming==nil then return true,firing,aiming end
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
    pitch=math.max(-85,math.min(85,pitch))
    local rawPitch,rawYaw=self.engine:read(rotation,"Pitch"),self.engine:read(rotation,"Yaw")
    if type(rawPitch)~="number" or type(rawYaw)~="number" then return false,"Không đọc được hướng camera" end
    -- QUAN TRỌNG: UE4 lưu Pitch trong [0..360] (vd: nhìn xuống -5° là 355°). Phải chuẩn hóa về [-180..180] trước khi smooth/clamp để không chổng lên +85°!
    local previousPitch,previousYaw=Math.angle(rawPitch),Math.angle(rawYaw)
    local speed=math.max(1,math.min(100,tonumber(settings.aim_speed)or 50))
    local amount=speed>=100 and 1 or (1-math.exp(-speed*math.max(.004,delta or .016)*.25))
    local nextPitch=math.max(-85,math.min(85,Math.smooth(previousPitch,pitch,amount)))
    local nextYaw=Math.angle(Math.smooth(previousYaw,yaw,amount))
    local desired,errorMessage=self.engine:construct("Rotator",nextPitch,nextYaw,0)
    if not desired then return false,errorMessage end
    local ok,result=self.engine:method(snapshot.controller,"SetControlRotation",desired)
    if ok and result~=false then return true,nil end
    -- Dự phòng khi SetControlRotation bị chặn: xoay trực tiếp qua AddYawInput / AddPitchInput
    local dy=Math.angle(nextYaw-previousYaw)
    local dp=Math.angle(nextPitch-previousPitch)
    local okY=self.engine:method(snapshot.controller,"AddYawInput",dy)
    local okP=self.engine:method(snapshot.controller,"AddPitchInput",-dp)
    if okY or okP then return true,nil end
    return false,tostring(result)
end
function Aim:homing(snapshot,records,settings)
    local target=self:select(snapshot,records,settings)
    if not target then self.homingStatus="Chưa có mục tiêu hợp lệ";return end
    local bullets,supported=self.engine:actors(snapshot.world,{"GPWeaponBulletProjectile"},192)
    if not supported then self.homingStatus="API danh sách đạn chưa khả dụng";return end
    local redirected=0
    local aimPoint={X=target.point.X,Y=target.point.Y,Z=target.point.Z}
    if settings.prediction then
        local velocity=Math.point(self.engine:methodValue(target.record.actor,"GetVelocity"))
        if velocity then
            aimPoint.X=aimPoint.X+velocity.X*.04;aimPoint.Y=aimPoint.Y+velocity.Y*.04;aimPoint.Z=aimPoint.Z+velocity.Z*.04
        end
    end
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
                    local distance=Math.distance(origin,aimPoint)
                    if speed>1 and distance>1 then
                        local desired=self.engine:vector((aimPoint.X-origin.X)/distance*speed,
                            (aimPoint.Y-origin.Y)/distance*speed,(aimPoint.Z-origin.Z)/distance*speed)
                        if desired and self.engine:write(movement,"Velocity",desired) then redirected=redirected+1 end
                    end
                end
            end
        end
    end
    self.homingStatus="Đã cập nhật "..redirected.." viên đạn local"
end
function Aim:update(snapshot,records,settings,delta)
    self.clock=self.clock+(delta or 0)
    if self.world~=snapshot.world then
        self.world=snapshot.world;self.projectiles=setmetatable({}, {__mode="k"})
        self.baseFov=nil;self.lastAmmo=nil;self.lastWeapon=nil
    end
    -- Đảm bảo loại trừ lẫn nhau: chỉ chạy 1 trong 2 chế độ (Hỗ trợ ngắm HOẶC Theo dõi đạn)
    if settings.aim and not settings.homing then
        self.homingStatus="Đã tắt"
        self.renderer:circle(self.projection.centerX,self.projection.centerY,settings.aim_radius,self.aimCircleColor)
        local triggered=self:trigger(snapshot,settings)
        if triggered then
            local target=self:select(snapshot,records,settings)
            if target then
                local ok,message=self:steer(snapshot,target,settings,delta)
                self.status=ok and "Đang hỗ trợ ngắm" or message
            else
                self.status="Chưa có mục tiêu trong FOV"
            end
        else
            self.status="Đang chờ thao tác bắn/mở kính"
        end
    elseif settings.homing then
        self.status="Đã tắt"
        self.renderer:circle(self.projection.centerX,self.projection.centerY,settings.aim_radius,self.homingCircleColor)
        self:homing(snapshot,records,settings)
    else
        self.status="Đã tắt";self.homingStatus="Đã tắt"
    end
end
return Aim
