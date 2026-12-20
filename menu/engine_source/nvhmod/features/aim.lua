local Math=require("nvhmod.engine.math3d")
local RecoilProfile=require("nvhmod.features.recoil_profile")
local Aim={}
Aim.__index=Aim
local REGIONS={
    legs={"leftCalf","rightCalf","leftThigh","rightThigh","leftFoot","rightFoot"},
    exposed={"head","neck","chest","abdomen","pelvis","leftUpperArm","rightUpperArm",
        "leftForearm","rightForearm","leftHand","rightHand","leftThigh","rightThigh",
        "leftCalf","rightCalf","leftFoot","rightFoot"},
}
local PART_LABELS={head="Đầu",neck="Cổ",chest="Ngực",abdomen="Bụng",pelvis="Hông",
    leftUpperArm="Cánh tay trái",rightUpperArm="Cánh tay phải",leftForearm="Cẳng tay trái",rightForearm="Cẳng tay phải",
    leftHand="Bàn tay trái",rightHand="Bàn tay phải",leftThigh="Đùi trái",rightThigh="Đùi phải",
    leftCalf="Cẳng chân trái",rightCalf="Cẳng chân phải",leftFoot="Bàn chân trái",rightFoot="Bàn chân phải"}
function Aim.new(engine,entities,projection,renderer)
    return setmetatable({engine=engine,entities=entities,projection=projection,renderer=renderer,
        recoilProfile=RecoilProfile.new(engine),
        status="Đã tắt",homingStatus="Đã tắt",projectiles=setmetatable({}, {__mode="k"}),
        aimCircleColor=engine:color(1,.16,.24,.78),homingCircleColor=engine:color(1,.74,.14,.78),
        lastAmmo=nil,lastAmmoValue=nil,lastFireTime=nil,baseFov=nil,clock=0,recoilStatus="Đã tắt",predictionStatus="Đã tắt",
        regionStatus="Chưa chọn vùng",regionCursor=0,regionQueries=0,regionProjects=0},Aim)
end
function Aim:targetPoint(record,part)
    local point=self.entities:part(record.actor,part)
    if point then return point end
    -- Cổ/chân/vùng tự động phải có xương thật, không đoán bằng chiều cao capsule.
    if part~="head"then return nil end
    local p=record.position
    if not p then return nil end
    local half=record.halfHeight or 90
    return {X=p.X,Y=p.Y,Z=p.Z+half*.72}
end
function Aim:candidate(record,part,settings,exact)
    if record.teammate or (settings.aim_ignore_bots and record.bot==true)or record.distance>settings.aim_distance then return nil end
    local point=exact and self.entities:part(record.actor,part)or nil
    if not exact then point=self:targetPoint(record,part)end
    if not point then return nil end
    local screen=self.projection:world(self.engine:vector(point.X,point.Y,point.Z))
    self.regionProjects=self.regionProjects+1
    if not screen then return nil end
    local distance=math.sqrt((screen.x-self.projection.centerX)^2+(screen.y-self.projection.centerY)^2)
    if distance>settings.aim_radius then return nil end
    local rank=distance
    if settings.aim_priority=="distance"then rank=record.distance
    elseif settings.aim_priority=="health"then rank=record.health or math.huge end
    if record.knocked then rank=rank+10000 end
    return{record=record,point=point,part=part,screenDistance=distance,rank=rank}
end
function Aim:regionVisible(snapshot,target,settings,strict,origin)
    if strict then
        if not origin or self.regionQueries>=8 then return false end
        self.regionQueries=self.regionQueries+1
        -- Không dùng LineOfSightTo(actor) để kết luận một xương cụ thể đang hở.
        local seen=self.entities:traceLine(snapshot,target.record.actor,origin,target.point)
        if seen==nil then self.regionTraceMissing=true end
        return seen==true
    end
    if not settings.aim_visible then return true end
    if self.regionQueries>=8 then return false end
    self.regionQueries=self.regionQueries+1
    return self.entities:visible(snapshot,target.record.actor,target.point)~=false
end
local function better(a,b)
    return not b or a.rank<b.rank or (a.rank==b.rank and a.screenDistance<b.screenDistance)
end
function Aim:selectRegions(snapshot,records,settings,parts)
    local strict=settings.aim_part=="exposed"
    local origin=strict and self.entities:cameraOrigin(snapshot)or nil
    local saved=self.regionTarget;local best
    -- Giữ vùng 0,12 giây để tránh đổi liên tục, nhưng kiểm tra tia lại mỗi tick.
    if saved then
        for _,record in ipairs(records)do if record.actor==saved.actor then
            local candidate=self:candidate(record,saved.part,settings,true)
            if candidate and self:regionVisible(snapshot,candidate,settings,strict,origin)then
                best=candidate
                if self.clock<saved.untilAt then return best end
            end
            break
        end end
    end
    local total=#records*#parts
    -- Quét xoay vòng, tối đa 64 cặp actor/xương, 32 phép chiếu và 8 check tường.
    -- Vùng chân/tay ở cuối danh sách vẫn được xét ở các tick tiếp theo.
    local walked=0
    while total>0 and walked<math.min(total,64)and self.regionProjects<32 and self.regionQueries<8 do
        local index=self.regionCursor%total
        self.regionCursor=index+1;walked=walked+1
        local record=records[math.floor(index/#parts)+1];local part=parts[index%#parts+1]
        if not(saved and record.actor==saved.actor and part==saved.part)then
            local candidate=self:candidate(record,part,settings,true)
            if candidate and self:regionVisible(snapshot,candidate,settings,strict,origin)and better(candidate,best)then best=candidate end
        end
    end
    if best then self.regionTarget={actor=best.record.actor,part=best.part,untilAt=self.clock+.12}
    else self.regionTarget=nil end
    return best
end
function Aim:select(snapshot,records,settings)
    self.regionQueries=0;self.regionProjects=0;self.regionTraceMissing=false
    -- Không giữ vùng đã chọn qua đổi chế độ/bộ lọc hoặc đổi native context.
    local key=table.concat({tostring(settings.aim_part),tostring(settings.aim_priority),tostring(settings.aim_visible),
        tostring(settings.aim_ignore_bots),tostring(settings.aim_radius),tostring(settings.aim_distance)},":")
    if self.regionKey~=key or self.regionWorld~=snapshot.world or self.regionPawn~=snapshot.character or self.regionController~=snapshot.controller or self.regionWeapon~=snapshot.weapon then
        self.regionKey=key;self.regionWorld=snapshot.world;self.regionPawn=snapshot.character
        self.regionController=snapshot.controller;self.regionWeapon=snapshot.weapon
        self.regionTarget=nil;self.regionCursor=0
    end
    local best
    local parts=REGIONS[settings.aim_part]
    if parts then best=self:selectRegions(snapshot,records,settings,parts)
    else
        for _,record in ipairs(records)do
            local candidate=self:candidate(record,settings.aim_part,settings,false)
            if candidate and (not settings.aim_visible or self.entities:visible(snapshot,record.actor,candidate.point)~=false)and better(candidate,best)then best=candidate end
        end
    end
    self.regionStatus=best and ("Đang chọn: "..(PART_LABELS[best.part]or best.part))or
        (settings.aim_part=="exposed" and (self.regionTraceMissing and "Chưa có API check tường từng vùng"or "Chưa xác nhận vùng nào không bị che")or "Chưa có vùng hợp lệ trong FOV")
    return best
end
function Aim:stop()
    self.regionTarget=nil;self.regionKey=nil;self.regionCursor=0
    self.regionWorld=nil;self.regionPawn=nil;self.regionController=nil;self.regionWeapon=nil
    self.regionStatus="Đã tắt";self.regionQueries=0;self.regionProjects=0
    self.world=nil;self.character=nil;self.controller=nil
    self.lastWeapon=nil;self.lastAmmo=nil;self.lastAmmoValue=nil;self.lastFireTime=nil;self.baseFov=nil;self.firing=nil
    if self.recoilProfile then self.recoilProfile:reset() end
    self.projectiles=setmetatable({}, {__mode="k"})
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
    self.fireSource=type(firing)=="boolean" and "native_or_field" or "unavailable"
    -- GetCurAmmoCount có lời gọi trong dump WeaponHelperTool. Mẫu đầu tiên
    -- chỉ làm mốc; nạp đạn/đổi súng không được coi là một phát bắn.
    if self.lastWeapon~=weapon then self.lastAmmo=nil;self.lastAmmoValue=nil;self.lastFireTime=nil end
    self.lastWeapon=weapon
    local ammoNow
    if weapon then
        local ammo=tonumber(e:methodValue(weapon,"GetCurAmmoCount") or e:methodValue(weapon,"GetCurrentAmmo") or e:read(weapon,"CurrentAmmo"))
        if ammo and ammo==ammo and ammo>=0 and ammo<math.huge then ammoNow=ammo end
    end
    self.lastAmmoValue=ammoNow
    if type(firing)~="boolean" then
        if ammoNow~=nil then
            if self.lastAmmo and ammoNow<self.lastAmmo then self.lastFireTime=self.clock
            elseif self.lastAmmo and ammoNow>self.lastAmmo then self.lastFireTime=nil end
            self.lastAmmo=ammoNow
            firing=self.lastFireTime~=nil and self.clock-self.lastFireTime<=.22
            self.fireSource="ammo_delta"
        else self.lastAmmo=nil;self.lastFireTime=nil end
    else self.lastAmmo=nil;self.lastFireTime=nil end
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
    self.adsSource=type(aiming)=="boolean"and "native_or_field"or "unavailable"
    self.firing,self.aiming=firing,aiming
    -- Nếu không bật điều kiện giới hạn (tắt cả Ngắm khi bắn & Ngắm khi mở kính)
    -- hoặc bản game không mở API bắn/ADS, Hỗ trợ ngắm vẫn chủ động khóa mục tiêu trong FOV.
    if not settings.aim_fire and not settings.aim_ads then return true,firing,aiming end
    if firing==nil and aiming==nil then return true,firing,aiming end
    return (settings.aim_fire and firing==true) or (settings.aim_ads and aiming==true),firing,aiming
end
function Aim:recoilOffset(settings,snapshot,delta,rawPitch,rawYaw)
    if not settings.aim_recoil then self.recoilStatus="Đã tắt";return 0,0 end
    -- Chỉ tạm ngưng khi no_recoil thực sự ghi được hệ số native về 0 (hoặc chưa gắn Weapons trong test đơn lẻ).
    if (settings.no_recoil or settings.anti_shake) and (not self.weapons or self.weapons.recoilEffective) then
        self.recoilStatus="Tạm ngưng: Không giật native đang ăn";return 0,0
    end
    if self.firing~=true then
        if settings.aim_recoil_auto and self.recoilProfile and snapshot then
            self.recoilProfile:compute(snapshot,settings,false,self.aiming==true,self.lastAmmoValue,delta,rawPitch,rawYaw)
        end
        self.recoilStatus=self.fireSource=="unavailable" and "Chưa xác định được trạng thái bắn" or "Chờ bắn";return 0,0
    end
    if settings.aim_recoil_auto and self.recoilProfile and snapshot then
        local p,y,status=self.recoilProfile:compute(snapshot,settings,true,self.aiming==true,self.lastAmmoValue,delta,rawPitch,rawYaw)
        self.recoilStatus=status
        return p,y
    end
    local degrees=tonumber(settings.aim_recoil_degrees)
    if not degrees or degrees~=degrees or degrees==math.huge or degrees==-math.huge then
        self.recoilStatus="Góc bù không hợp lệ";return 0,0
    end
    degrees=math.max(0,math.min(1.5,degrees))
    self.recoilStatus="Đang bù "..string.format("%.1f",degrees).." độ ("..tostring(self.fireSource)..")"
    return degrees,0
end
function Aim:predictPoint(snapshot,target,settings,origin,bulletSpeed)
    local point={X=target.point.X,Y=target.point.Y,Z=target.point.Z}
    if not settings.prediction then self.predictionStatus="Đã tắt";return point end
    local strength=tonumber(settings.prediction_strength)
    if strength==nil then strength=100 end
    if strength~=strength or math.abs(strength)==math.huge then
        self.predictionStatus="Mức dự đoán không hợp lệ";return point
    end
    strength=math.max(0,math.min(200,strength))
    if strength==0 then self.predictionStatus="Mức dự đoán 0%";return point end
    local velocity=Math.point(self.engine:methodValue(target.record.actor,"GetVelocity"))
    if not velocity then self.predictionStatus="Chưa đọc được vận tốc mục tiêu";return point end
    local speed=tonumber(bulletSpeed or self.engine:methodValue(snapshot.weapon,"GetBulletSpeed"))
    if not speed or speed~=speed or speed<=1 or speed==math.huge then
        self.predictionStatus="Chưa đọc được tốc độ đạn";return point
    end
    -- Dùng cùng đơn vị world cho khoảng cách, vận tốc và tốc độ đạn;
    -- không lấy hệ số tốc độ dự phòng từ game khác. Giới hạn thời gian 2 giây.
    local travel=math.min(2,Math.distance(origin,point)/speed*strength/100)
    point.X=point.X+velocity.X*travel;point.Y=point.Y+velocity.Y*travel;point.Z=point.Z+velocity.Z*travel
    self.predictionStatus="Đang dự đoán "..string.format("%.0f%% / %.3fs",strength,travel)
    return point
end
function Aim:steer(snapshot,target,settings,delta)
    local origin=self:camera(snapshot)
    local rotation=self.engine:methodValue(snapshot.controller,"GetControlRotation")
    if not origin or not rotation then return false,"Chưa đọc được camera local" end
    local point=self:predictPoint(snapshot,target,settings,origin)
    local pitch,yaw=Math.lookAt(origin,point)
    local rawPitch,rawYaw=self.engine:read(rotation,"Pitch"),self.engine:read(rotation,"Yaw")
    if type(rawPitch)~="number" or type(rawYaw)~="number" then return false,"Không đọc được hướng camera" end
    -- QUAN TRỌNG: UE4 lưu Pitch trong [0..360] (vd: nhìn xuống -5° là 355°). Phải chuẩn hóa về [-180..180] trước khi smooth/clamp để không chổng lên +85°!
    local previousPitch,previousYaw=Math.angle(rawPitch),Math.angle(rawYaw)
    -- Bù vào góc đích theo profile súng + phụ kiện (và vòng tự cân chỉnh), không cộng dồn mù theo frame.
    local pitchComp,yawComp=self:recoilOffset(settings,snapshot,delta,previousPitch,previousYaw)
    pitch=math.max(-85,math.min(85,pitch-pitchComp))
    yaw=Math.angle(yaw-yawComp)
    local speed=math.max(1,math.min(100,tonumber(settings.aim_speed)or 50))
    local amount=speed>=100 and 1 or (1-math.exp(-speed*math.max(.004,delta or .016)*.25))
    local nextPitch=math.max(-85,math.min(85,Math.smooth(previousPitch,pitch,amount)))
    local nextYaw=Math.angle(Math.smooth(previousYaw,yaw,amount))
    local desired,errorMessage=self.engine:construct("Rotator",nextPitch,nextYaw,0)
    if not desired then return false,errorMessage end
    local ok,result=self.engine:method(snapshot.controller,"SetControlRotation",desired)
    if ok and result~=false then
        if self.recoilProfile and self.firing==true and self.recoilProfile.currentKey then
            self.recoilProfile:recordApplied(self.recoilProfile.currentKey,nextPitch,nextYaw)
        end
        return true,nil
    end
    -- Dự phòng khi SetControlRotation bị chặn: xoay trực tiếp qua AddYawInput / AddPitchInput
    local dy=Math.angle(nextYaw-previousYaw)
    local dp=Math.angle(nextPitch-previousPitch)
    local okY=self.engine:method(snapshot.controller,"AddYawInput",dy)
    local okP=self.engine:method(snapshot.controller,"AddPitchInput",-dp)
    if okY or okP then
        if self.recoilProfile and self.firing==true and self.recoilProfile.currentKey then
            self.recoilProfile:recordApplied(self.recoilProfile.currentKey,nextPitch,nextYaw)
        end
        return true,nil
    end
    return false,tostring(result)
end
function Aim:homing(snapshot,records,settings)
    local target=self:select(snapshot,records,settings)
    if not target then self.homingStatus=self.regionStatus or "Chưa có mục tiêu hợp lệ";return end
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
                    local aimPoint=self:predictPoint(snapshot,target,settings,origin,speed)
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
    if self.world~=snapshot.world or self.character~=snapshot.character or self.controller~=snapshot.controller then
        self.world=snapshot.world;self.projectiles=setmetatable({}, {__mode="k"})
        self.character=snapshot.character;self.controller=snapshot.controller
        self.baseFov=nil;self.lastAmmo=nil;self.lastWeapon=nil;self.lastFireTime=nil;self.firing=nil
        self.regionTarget=nil;self.regionCursor=0
    end
    self.recoilStatus=settings.aim_recoil and "Chờ AIM và mục tiêu hợp lệ" or "Đã tắt"
    self.predictionStatus=settings.prediction and "Chờ AIM/đạn local và mục tiêu hợp lệ" or "Đã tắt"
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
                if not ok and settings.aim_recoil then self.recoilStatus="Không áp dụng: "..tostring(message) end
            else
                self.status=self.regionStatus or "Chưa có mục tiêu trong FOV"
            end
        else
            self.status="Đang chờ thao tác bắn/mở kính"
        end
    elseif settings.homing then
        self.lastAmmo=nil;self.lastFireTime=nil;self.firing=nil
        self.recoilStatus="Không áp dụng cho Theo dõi đạn"
        self.status="Đã tắt"
        self.renderer:circle(self.projection.centerX,self.projection.centerY,settings.aim_radius,self.homingCircleColor)
        self:homing(snapshot,records,settings)
    else
        self.lastAmmo=nil;self.lastFireTime=nil;self.firing=nil
        self.regionTarget=nil;self.regionStatus="Đã tắt"
        self.status="Đã tắt";self.homingStatus="Đã tắt"
    end
end
return Aim

