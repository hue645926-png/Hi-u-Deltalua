-- CameraMode is a Blackboard object in DFVN; FPS also works without a pawn.
local Camera={};Camera.__index=Camera
function Camera.new(engine)return setmetatable({engine=engine,status="Sẵn sàng",elapsed=1,hands={},hiddenSmokes={},smokeElapsed=.6,clock=0},Camera)end
function Camera:system()return self.engine:resolve("KismetSystemLibrary")end
function Camera:fpsCap()
    local value=self.engine:staticValue(self:system(),"GetConsoleVariableFloatValue","t.maxFPS")
    if type(value)~="number"then value=self.engine:staticValue(self:system(),"GetConsoleVariableFloatValue","t.MaxFPS")end
    return tonumber(value)
end
function Camera:fpsLevelFor(fps)
    local enum=self.engine:resolve("EPerfGearQualityLevel")
    if not enum then return nil end
    local key
    if fps>=165 then key="EQuality_Custom165"
    elseif fps>=144 then key="EQuality_Custom144"
    elseif fps>=120 then key="EQuality_Custom120"
    elseif fps>=90 then key="EQuality_Custom90"
    elseif fps>=60 then key="EQuality_VeryHigh"
    else key="EQuality_Low" end
    return self.engine:read(enum,key) or self.engine:read(enum,"EQuality_Custom144") or self.engine:read(enum,"EQuality_Custom120")
end
function Camera:applyEngineFps(snapshot,fps)
    local e=self.engine
    -- 1. Nâng mức FPS trong PerfGearPipeline / DisplaySettingLogic để game không tự kéo t.maxFPS về 60.
    local level=self:fpsLevelFor(fps)
    if level~=nil then
        local pipeline=e:read(e.environment,"PerfGearPipelineInst") or e:read(e.environment,"perfGearPipeline")
        if pipeline then
            if self.originalFpsLevel==nil then self.originalFpsLevel=e:methodValue(pipeline,"GetFPSLevel") end
            e:method(pipeline,"SetFPSLevel",level)
        end
        local displayLogic=e:module("DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic")
        if displayLogic and type(e:read(displayLogic,"ProcessFrameQuity"))=="function" then
            e:static(displayLogic,"ProcessFrameQuity",level)
        end
    end
    -- 2. Cập nhật UGameUserSettings:SetFrameRateLimit (dùng khi engine khóa khung hình theo user settings).
    local gusClass=e:resolve("UGameUserSettings") or e:resolve("GameUserSettings")
    local gus=gusClass and e:staticValue(gusClass,"GetGameUserSettings")
    if gus then
        if self.originalUserFps==nil then self.originalUserFps=tonumber(e:methodValue(gus,"GetFrameRateLimit")) end
        e:method(gus,"SetFrameRateLimit",fps)
        local ok=e:method(gus,"ApplyNonResolutionSettings")
        if not ok then e:method(gus,"ApplySettings",false) end
    end
    -- 3. Ghi CVar t.maxFPS / t.MaxFPS (luôn chạy cuối cùng để thắng mức trần 165 của PerfGear khi chọn 180/240).
    return self:command(snapshot,fps)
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
local function isSmokeKeyword(low)
    return low:find("smoke",1,true) or low:find("yanwu",1,true) or low:find("fog",1,true)
        or low:find("gas",1,true) or low:find("smog",1,true) or low:find("mist",1,true)
end
function Camera:restoreSmoke()
    local e=self.engine
    for obj,info in pairs(self.hiddenSmokes or {})do
        if e:isValid(obj)then
            if info.kind=="actor"then
                e:method(obj,"SetActorHiddenInGame",false)
                if info.scale then e:method(obj,"SetActorScale3D",info.scale) end
                local root=e:methodValue(obj,"K2_GetRootComponent") or e:read(obj,"RootComponent")
                if e:isValid(root) then
                    e:method(root,"SetHiddenInGame",false,true)
                    e:method(root,"SetVisibility",true,true)
                end
            else
                e:method(obj,"SetHiddenInGame",false,true)
                e:method(obj,"SetVisibility",true,true)
                e:method(obj,"Activate",false)
            end
        end
        self.hiddenSmokes[obj]=nil
    end
    self.smokeChecked=setmetatable({},{__mode="k"})
end
function Camera:hideSmokeActor(actor)
    local e=self.engine
    local origScale=e:methodValue(actor,"GetActorScale3D")
    local hid=e:method(actor,"SetActorHiddenInGame",true)
    e:method(actor,"SetActorScale3D",e:vector(0.001,0.001,0.001))
    local root=e:methodValue(actor,"K2_GetRootComponent") or e:read(actor,"RootComponent")
    if e:isValid(root) then
        e:method(root,"SetHiddenInGame",true,true)
        e:method(root,"SetVisibility",false,true)
        e:method(root,"Deactivate")
    end
    for _,cls in ipairs({"ParticleSystemComponent","NiagaraComponent","StaticMeshComponent"})do
        local comp=e:component(actor,cls)
        if e:isValid(comp) then
            e:method(comp,"SetHiddenInGame",true,true)
            e:method(comp,"SetVisibility",false,true)
            e:method(comp,"DeactivateSystem")
            e:method(comp,"DeactivateImmediate")
            e:method(comp,"Deactivate")
            self.hiddenSmokes[comp]={kind="comp"}
        end
    end
    if hid or e:isValid(root) then
        self.hiddenSmokes[actor]={kind="actor",scale=origScale}
    end
end
function Camera:isSmokeEffectActor(actor)
    local e=self.engine
    local cname=e:name(e:methodValue(actor,"GetName"))
    local clsObj=e:methodValue(actor,"GetClass")
    local clsName=clsObj and e:name(e:methodValue(clsObj,"GetName")) or ""
    local low=(cname.." "..clsName):lower()
    if low:find("pickup",1,true) or low:find("character",1,true) or low:find("pawn",1,true) or low:find("controller",1,true) then
        return false,true
    end
    if isSmokeKeyword(low) then return true,false end
    -- Kiểm tra tên asset bên trong ParticleSystemComponent / NiagaraComponent / StaticMeshComponent
    -- vì nhiều smoke trong UE4 dùng class Emitter/NiagaraActor chung không chứa chữ "smoke" ở tên Actor.
    local pComp=e:component(actor,"ParticleSystemComponent")
    if e:isValid(pComp) then
        local tpl=e:read(pComp,"Template")
        local tname=tpl and e:name(e:methodValue(tpl,"GetName")):lower() or ""
        if tname~="" and isSmokeKeyword(tname) then return true,false end
    end
    local nComp=e:component(actor,"NiagaraComponent")
    if e:isValid(nComp) then
        local asset=e:read(nComp,"Asset")
        local aname=asset and e:name(e:methodValue(asset,"GetName")):lower() or ""
        if aname~="" and isSmokeKeyword(aname) then return true,false end
    end
    return false,false
end
function Camera:updateSmoke(snapshot,settings,delta)
    if not settings.no_smoke then
        if next(self.hiddenSmokes or {})then self:restoreSmoke()end
        return
    end
    self.smokeElapsed=(self.smokeElapsed or 0)+delta
    if self.smokeElapsed<.30 then return end
    self.smokeElapsed=0
    local e=self.engine;local world=snapshot and snapshot.world
    if not world then return end
    if self.smokeWorld~=world then
        self.smokeWorld=world;self.smokeChecked=setmetatable({},{__mode="k"});self.smokeCursor=0
    end
    local actors=e:actors(world,{"Emitter","NiagaraActor","SmokeGrenade","SmokeArea","SmokeActor"},192)
    local seen={}
    for _,a in ipairs(actors or {})do seen[a]=true end
    if e.actorSlice then
        local slice,nextCur=e:actorSlice(world,"Actor",self.smokeCursor or 0,180,150)
        self.smokeCursor=nextCur
        for _,a in ipairs(slice)do if not seen[a]then seen[a]=true;actors[#actors+1]=a end end
    elseif e.recentActors then
        for _,a in ipairs(e:recentActors(world,"Actor",250)or{})do if not seen[a]then seen[a]=true;actors[#actors+1]=a end end
    end
    local checked=self.smokeChecked
    for _,actor in ipairs(actors or {})do
        if not self.hiddenSmokes[actor] and checked[actor]~=false then
            if e:isValid(actor) and actor~=snapshot.character then
                local hidden=e:methodValue(actor,"IsHidden") or e:read(actor,"bHidden")
                if not hidden then
                    local isSmoke,permanentSkip=self:isSmokeEffectActor(actor)
                    if isSmoke then
                        self:hideSmokeActor(actor)
                    elseif permanentSkip then
                        checked[actor]=false
                    end
                end
            else
                checked[actor]=false
            end
        end
    end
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
        else self:applyEngineFps(snapshot,settings.fps);self.actualFps=self:fpsCap()
            if self.actualFps and math.abs(self.actualFps-settings.fps)<.1 then self.appliedFps=settings.fps;self.status="Giới hạn FPS: "..self.actualFps
            else self.appliedFps=nil;self.status="Đang chờ xác nhận giới hạn FPS"end
        end
    end
    if self.world~=snapshot.world or self.character~=snapshot.character then
        if not self:restoreView()then return end
        self:restoreHands();self:restoreSmoke();self.world,self.character=snapshot.world,snapshot.character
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
    self:updateSmoke(snapshot,settings,delta)
end
function Camera:stop()
    if self.originalFpsLevel~=nil then
        local pipeline=self.engine:read(self.engine.environment,"PerfGearPipelineInst") or self.engine:read(self.engine.environment,"perfGearPipeline")
        if pipeline then self.engine:method(pipeline,"SetFPSLevel",self.originalFpsLevel) end
    end
    if self.originalUserFps~=nil then
        local gusClass=self.engine:resolve("UGameUserSettings") or self.engine:resolve("GameUserSettings")
        local gus=gusClass and self.engine:staticValue(gusClass,"GetGameUserSettings")
        if gus then self.engine:method(gus,"SetFrameRateLimit",self.originalUserFps);self.engine:method(gus,"ApplyNonResolutionSettings") end
    end
    if self.snapshot and self.originalFps then self:command(self.snapshot,self.originalFps)end
    self:restoreView();self:restoreHands();self:restoreSmoke();self.appliedFps=nil
end
return Camera
