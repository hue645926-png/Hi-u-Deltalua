-- CameraMode is a Blackboard object in DFVN; FPS also works without a pawn.
local Camera={};Camera.__index=Camera
local Graphics=require("nvhmod.features.graphics")
function Camera.new(engine)return setmetatable({engine=engine,graphics=Graphics.new(engine),status="Sẵn sàng",elapsed=1,hands={},hiddenSmokes={},smokeElapsed=.6,clock=0},Camera)end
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
    return low:find("smoke",1,true) or low:find("yanwu",1,true)
        or low:find("烟",1,true) or low:find("煙",1,true)
end
function Camera:effectName(object)
    if not object then return "" end
    return (self.engine:name(self.engine:methodValue(object,"GetName")).." "..
        self.engine:name(self.engine:methodValue(object,"GetPathName"))):lower()
end
function Camera:restoreSmoke()
    local e=self.engine
    for object,info in pairs(self.hiddenSmokes)do
        local restored=true
        if e:isValid(object)then
            if info.hidden~=nil then
                local ok,result
                if info.kind=="actor" then ok,result=e:method(object,"SetActorHiddenInGame",info.hidden)
                else ok,result=e:method(object,"SetHiddenInGame",info.hidden,false)end
                if not ok or result==false then restored=false end
            end
            if info.visible~=nil then
                local ok,result=e:method(object,"SetVisibility",info.visible,false)
                if not ok or result==false then restored=false end
            end
        end
        if restored then self.hiddenSmokes[object]=nil;e:release(object)end
    end
    self.smokeChecked=setmetatable({},{__mode="k"})
end
function Camera:hideSmokeObject(object,kind)
    local e=self.engine
    local info=self.hiddenSmokes[object]
    if not info then
        local hidden
        if kind=="actor" then hidden=e:methodValue(object,"IsHidden")else hidden=e:read(object,"bHiddenInGame")end
        if type(hidden)~="boolean" and kind=="actor" then hidden=e:read(object,"bHidden")end
        local visible
        if kind~="actor" then visible=e:methodValue(object,"IsVisible")end
        if type(visible)~="boolean" and kind~="actor" then visible=e:read(object,"bVisible")end
        info={kind=kind,hidden=type(hidden)=="boolean" and hidden or nil,visible=type(visible)=="boolean" and visible or nil}
        -- false phải được giữ nguyên, không dùng and/or cho giá trị boolean gốc.
        if type(hidden)=="boolean"then info.hidden=hidden end
        if type(visible)=="boolean"then info.visible=visible end
        if info.hidden==nil and info.visible==nil then return false end
    end
    local applied=false
    if info.hidden~=nil then
        local ok,result
        if kind=="actor" then ok,result=e:method(object,"SetActorHiddenInGame",true)
        else ok,result=e:method(object,"SetHiddenInGame",true,false)end
        if ok and result~=false then applied=true end
    end
    if info.visible~=nil then
        local ok,result=e:method(object,"SetVisibility",false,false)
        if ok and result~=false then applied=true end
    end
    if applied and not self.hiddenSmokes[object] then self.hiddenSmokes[object]=info;e:retain(object)end
    return applied
end
function Camera:smokeComponents(actor)
    local result,seen={},{}
    for _,name in ipairs({"ParticleSystemComponent","NiagaraComponent"})do
        for _,component in ipairs(self.engine:components(actor,name,32))do
            if not seen[component] then seen[component]=true;result[#result+1]=component end
        end
    end
    return result
end
function Camera:isSmokeEffectActor(actor)
    local e=self.engine
    local class=e:methodValue(actor,"GetClass")
    local low=self:effectName(actor).." "..self:effectName(class)
    local protected=low:find("pickup",1,true) or low:find("character",1,true) or low:find("pawn",1,true)
        or low:find("controller",1,true) or low:find("heightfog",1,true)
    return not protected and isSmokeKeyword(low)~=nil,protected~=nil
end
function Camera:hideSmokeActor(actor)
    local e=self.engine;local named,protected=self:isSmokeEffectActor(actor)
    local applied=0
    for _,component in ipairs(self:smokeComponents(actor))do
        local asset=e:read(component,"Template") or e:read(component,"Asset")
        if (named and not protected) or isSmokeKeyword(self:effectName(component).." "..self:effectName(asset)) then
            if self:hideSmokeObject(component,"component")then applied=applied+1 end
        end
    end
    -- Actor nhân vật chỉ được ẩn component khói đã nhận diện, không ẩn/scale cả pawn.
    if named and not protected and applied==0 then
        if self:hideSmokeObject(actor,"actor")then applied=applied+1 end
    end
    return applied
end
function Camera:updateSmoke(snapshot,settings,delta)
    if not settings.no_smoke then
        if next(self.hiddenSmokes)then self:restoreSmoke()end
        self.smokeStatus=next(self.hiddenSmokes) and "Đang chờ khôi phục khói" or "Đã tắt"
        return
    end
    self.smokeElapsed=(self.smokeElapsed or 0)+delta
    if self.smokeElapsed<.2 then return end
    self.smokeElapsed=0
    local e=self.engine;local world=snapshot and snapshot.world
    if not world then self.smokeStatus="Đang chờ world";return end
    if self.smokeWorld~=world then self.smokeWorld=world;self.smokeCursor=0;self.smokeInspectCursor=0 end
    for object,info in pairs(self.hiddenSmokes)do
        if e:isValid(object)then self:hideSmokeObject(object,info.kind)
        else self.hiddenSmokes[object]=nil;e:release(object)end
    end
    local actors,seen={},{}
    local function add(list)
        for _,actor in ipairs(list or {})do if not seen[actor]then seen[actor]=true;actors[#actors+1]=actor end end
    end
    -- Ưu tiên hiệu ứng vừa spawn, rồi quét xoay vòng actor cũ/pooled.
    add(e:recentActors(world,"Actor",48))
    add(e:actors(world,{"Emitter","NiagaraActor","SmokeGrenade","SmokeArea","SmokeActor"},192))
    local slice,nextCursor=e:actorSlice(world,"Actor",self.smokeCursor or 0,120,120)
    self.smokeCursor=nextCursor;add(slice)
    local inspected=0;local selected={}
    local function inspect(index)
        local actor=actors[index]
        if actor and not selected[actor] and e:isValid(actor)then
            selected[actor]=true;inspected=inspected+1
            self:hideSmokeActor(actor)
        end
    end
    for i=1,math.min(48,#actors)do inspect(i)end
    for i=1,math.min(48,#actors)do inspect(((self.smokeInspectCursor or 0)+i-1)%#actors+1)end
    if #actors>0 then self.smokeInspectCursor=((self.smokeInspectCursor or 0)+48)%#actors end
    local hidden=0;for _ in pairs(self.hiddenSmokes)do hidden=hidden+1 end
    self.smokeScanned=inspected;self.smokeHidden=hidden
    self.smokeStatus=hidden>0 and ("Đã ẩn "..hidden.." hiệu ứng khói") or "Chưa thấy component khói có API hiển thị"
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
    self.graphics:update(snapshot,settings,delta)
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
    self.graphics:stop()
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

