-- CameraMode is a Blackboard object in DFVN; FPS also works without a pawn.
local Camera={};Camera.__index=Camera
function Camera.new(engine)return setmetatable({engine=engine,status="Sẵn sàng",elapsed=1,hands={},clock=0},Camera)end
function Camera:system()return self.engine:resolve("KismetSystemLibrary")end
function Camera:fpsCap()
    local value=self.engine:staticValue(self:system(),"GetConsoleVariableFloatValue","t.maxFPS")
    if type(value)~="number"then value=self.engine:staticValue(self:system(),"GetConsoleVariableFloatValue","t.MaxFPS")end
    return tonumber(value)
end
function Camera:command(snapshot,fps)
    local e=self.engine;local context=e:staticValue(e.environment,"GetGameInstance")
    local ok,result=e:static(self:system(),"ExecuteConsoleCommand",context or snapshot.world,"t.maxFPS "..fps,nil)
    if not ok or result==false then ok,result=e:static(self:system(),"ExecuteConsoleCommand",snapshot.world,"t.MaxFPS "..fps,snapshot.controller)end
    return ok and result~=false
end
function Camera:modeObject(actor)
    local e=self.engine
    local object=e:read(e:read(actor,"Blackboard"),"CameraMode")or e:read(actor,"GPCameraMode")
    if type(object)=="table"or type(object)=="userdata"then return object end
    return actor
end
function Camera:readMode(object)
    local e=self.engine;local fpp=e:methodValue(object,"GetbUnderFPPMode",true)
    if type(fpp)~="boolean"then fpp=e:read(object,"bUnderFPPMode")end
    local modes=e:resolve("EGPCharacterCameraModeType")
    if type(fpp)=="boolean"then return e:read(modes,fpp and "ECameraMode_FPP"or "ECameraMode_TPP")or(fpp and 1 or 2)end
    return e:methodValue(object,"GetGPCameraMode")
end
function Camera:setMode(object,mode)
    local reason=self.engine:read(self.engine:resolve("EGPCharacterCameraModeReason"),"ECameraModeReason_UserXppChange")or 8
    local ok,result=self.engine:method(object,"SetGPCameraMode",reason,mode,false,0.0)
    return ok and result~=false
end
function Camera:restoreView()
    local e=self.engine;local good=true
    if self.camera and self.originalFov then
        local ok,result=true,nil
        if e:isValid(self.camera)then
            if self.originalLocked and self.originalLocked>0 then ok,result=e:method(self.camera,"SetFOV",self.originalLocked)
            elseif self.usedLock then ok,result=e:method(self.camera,"UnlockFOV")
            else ok,result=e:method(self.camera,"SetFOV",self.originalFov)end
        end
        if ok and result~=false then self.camera,self.originalFov,self.originalLocked,self.usedLock,self.fov=nil,nil,nil,nil,nil
        else good=false end
    end
    if self.modeOwner and self.originalMode~=nil then
        local restored=not e:isValid(self.modeOwner)or self:readMode(self.modeOwner)==self.originalMode or self:setMode(self.modeOwner,self.originalMode)
        if restored then self.modeOwner,self.originalMode,self.thirdPerson=nil,nil,nil else good=false end
    end
    if not good then self.status="Chưa khôi phục được camera; giữ giá trị gốc để thử lại"end
    return good
end
function Camera:restoreHands()
    local e=self.engine
    for mesh,original in pairs(self.hands)do
        local ok,result=true,nil
        if e:isValid(mesh)then ok,result=e:method(mesh,"SetOwnerNoSee",original)end
        if ok and result~=false then self.hands[mesh]=nil;e:release(mesh)end
    end
end
function Camera:update(snapshot,settings,delta)
    local e=self.engine;self.clock=self.clock+delta;self.elapsed=self.elapsed+delta
    if self.elapsed>=.5 or self.wantedFps~=settings.fps then
        self.elapsed=0;self.wantedFps=settings.fps
        local actual=self:fpsCap();if self.originalFps==nil then self.originalFps=actual end
        if actual and math.abs(actual-settings.fps)<.1 then self.appliedFps=settings.fps;self.status="Giới hạn FPS: "..actual
        else self:command(snapshot,settings.fps);self.actualFps=self:fpsCap()
            if self.actualFps and math.abs(self.actualFps-settings.fps)<.1 then self.appliedFps=settings.fps;self.status="Giới hạn FPS: "..self.actualFps
            else self.appliedFps=nil;self.status="Đang chờ xác nhận giới hạn FPS"end
        end
    end
    if self.world~=snapshot.world or self.character~=snapshot.character then
        if not self:restoreView()then return end
        self:restoreHands();self.world,self.character=snapshot.world,snapshot.character
    end
    self.snapshot=snapshot
    if not snapshot.character then return end
    local owner=self:modeObject(snapshot.character)
    if self.modeOwner and self.modeOwner~=owner and not self:restoreView()then return end
    if settings.third_person then
        local actual=self:readMode(owner)
        local target=e:read(e:resolve("EGPCharacterCameraModeType"),"ECameraMode_TPP")or 2
        if actual==nil then self.status="Chưa đọc được trạng thái camera"
        else
            if not self.modeOwner then self.modeOwner=owner;self.originalMode=actual end
            if actual~=target and self.clock>=(self.nextModeAt or 0)then
                self:setMode(owner,target);self.nextModeAt=self.clock+.5;actual=self:readMode(owner)
            end
            self.thirdPerson=actual==target;self.status=self.thirdPerson and "Góc nhìn thứ ba đã xác nhận"or "Đang chờ camera đổi góc nhìn"
        end
    elseif self.modeOwner or self.camera then self:restoreView()end
    local camera=e:read(snapshot.controller,"PlayerCameraManager")
    if settings.third_person and self.thirdPerson and camera then
        if self.camera~=camera then
            self.camera=camera;self.originalFov=tonumber(e:methodValue(camera,"GetFOVAngle"));self.originalLocked=tonumber(e:methodValue(camera,"GetLockedFOV"))
        end
        local actual=tonumber(e:methodValue(camera,"GetFOVAngle"))
        if actual and self.originalFov and math.abs(actual-settings.fov)>.15 and self.clock>=(self.nextFovAt or 0)then
            local ok,result=e:method(camera,"SetFOV",settings.fov)
            if not ok or result==false then e:method(snapshot.controller,"FOV",settings.fov)end
            self.usedLock=type(e:read(camera,"UnlockFOV"))=="function";self.nextFovAt=self.clock+.25
        end
        self.fov=tonumber(e:methodValue(camera,"GetFOVAngle"))
    end
    if settings.hand_mode and snapshot.weapon then
        local mesh=e:methodValue(snapshot.weapon,"GetWeaponMesh")or e:read(snapshot.weapon,"Mesh")
        local original=e:read(mesh,"bOwnerNoSee")
        if type(original)=="boolean"and self.hands[mesh]==nil then local ok=e:method(mesh,"SetOwnerNoSee",false);if ok then self.engine:retain(mesh);self.hands[mesh]=original end end
    elseif next(self.hands)then self:restoreHands()end
end
function Camera:stop()
    if self.snapshot and self.originalFps then self:command(self.snapshot,self.originalFps)end
    self:restoreView();self:restoreHands();self.appliedFps=nil
end
return Camera
