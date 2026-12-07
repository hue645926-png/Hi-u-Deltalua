-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil
-- Debug sources: @CharacterCaptureUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CharacterCaptureUtil = {}

-- Original source @CharacterCaptureUtil.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_UpdateCameraParams].<upvalue:log>
CharacterCaptureUtil.UpdateCameraParams = function(...)
  loginfo("[CharacterCaptureUtil]", ...)
end

-- Original source @CharacterCaptureUtil.lua, lines 42-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:Ctor]
CharacterCaptureUtil.Ctor = function(self)
  self.bIgnorePrisonerState = false
  self._captureCharacter = nil
  self.state = state.stop
  self.slotGroup = ESlotGroup.Player
  if Module.Looting:IsCreatingUIForCollectionRoom() then
    self.slotGroup = ESlotGroup.CollectionRoom
  end
  self.x = 0
  self.y = 0
  self.fov = 0
  if ItemOperaTool.CheckRunWarehouseLogic() then
    self.fov = DEFAULT_FOV_WAREHOUSE
  else
    self.fov = DEFAULT_FOV_GAME
  end
  self.captureEnvPath = ""
  if ItemOperaTool.CheckRunWarehouseLogic() then
    self.captureEnvPath = Module.CommonWidget.Config.DEFAULT_CAPTURE_ENV_PATH_WAREHOUSE
  else
    self.captureEnvPath = Module.CommonWidget.Config.DEFAULT_CAPTURE_ENV_PATH_GAME
  end
  self.rotateSpeed = 1
  self._captureEnv = nil
  self.bMouseCaptured = false
  self.cacheEquipments = {}
  self._taskId = 0
  self._wtCaptureImg = self:Wnd("wtCaptureImg", UIImage)
  log(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil: softpath ", Module.CommonWidget.Config.DEFAULT_CAPTURE_MAT_PATH)
  self._bUseSimpleFaceAnim = false
  self:InjectLua()
end

-- Original source @CharacterCaptureUtil.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:OnOpen]
CharacterCaptureUtil.OnOpen = function(self)
  logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:OnOpen", self, self._captureEnv)
  if not self._captureEnv then
    self:_InitCaptureEnv()
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 93-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:OnClose]
CharacterCaptureUtil.OnClose = function(self)
  logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:OnClose", self)
  self:_CancelDelayCapture()
  if isvalid(self._captureEnv) then
  end
  self._captureEnv = nil
end

-- Original source @CharacterCaptureUtil.lua, lines 106-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:OnShowBegin]
CharacterCaptureUtil.OnShowBegin = function(self)
  logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:OnShowBegin")
  LuaTickController:Get():RegisterTick(self)
  self:_CheckCaptureSize()
  self:StartCapture()
end

-- Original source @CharacterCaptureUtil.lua, lines 115-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:OnHide]
CharacterCaptureUtil.OnHide = function(self)
  logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:OnHide")
  LuaTickController:Get():RemoveTick(self)
  self:_UnRegisterSizeCheckTimer()
  self:StopCapture()
  local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if currentGameFlow == EGameFlowStageType.Game and self._refreshLighParam1 ~= nil and self._refreshLighParam2 ~= nil then
    self._captureEnv:SetCharartorRefreshLighParam(0, self._refreshLighParam1)
    self._captureEnv:SetCharartorRefreshLighParam(1, self._refreshLighParam2)
    self._refreshLighParam1 = 0
    self._refreshLighParam2 = 0
    logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:OnHide GetCharartorRefreshLighParam", self._refreshLighParam1, self._refreshLighParam2, self._captureEnv:GetCharartorRefreshLighParam(0), self._captureEnv:GetCharartorRefreshLighParam(1))
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 142-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:BindSlotGroup]
CharacterCaptureUtil.BindSlotGroup = function(self, slotGroup)
  if self.slotGroup ~= slotGroup then
    self.slotGroup = slotGroup
    self:_InitCharacterAppearance()
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 150-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:Init]
CharacterCaptureUtil.Init = function(self, x, y, fov)
  if x then
    self.x = math.floor(x)
  end
  if y then
    self.y = math.floor(y)
  end
  if fov then
    self.fov = math.floor(fov)
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:StartCapture]
CharacterCaptureUtil.StartCapture = function(self)
  logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:StartCapture", self._taskId)
  if self._taskId == 0 then
    self._taskId = Facade.LuaFramingManager:RegisterFrameTask(self._InternalStartCapture, self, {}, nil, EFrameTaskPriority.Medium)
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 163-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:StopCapture]
CharacterCaptureUtil.StopCapture = function(self)
  logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:StopCapture", self._taskId, self.state, self._cacheDefaultRT)
  if self._taskId > 0 then
    Facade.LuaFramingManager:CancelFrameTask(self._taskId)
    self._taskId = 0
  end
  if self.state == state.stop then
    return
  end
  if self.state == state.start then
    self:_CancelDelayCapture()
    if isvalid(self._captureEnv) then
      self._captureEnv:StopCapture()
    end
    if isvalid(self._captureCharacter) then
      self._captureCharacter:SetSkeletalMeshTickEnabled(false)
      self._captureCharacter:SetActorTickEnabled(false)
    end
    self:RemoveAllLuaEvent()
  end
  self.state = state.stop
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    local playerState = Facade.GameFlowManager:GetPlayerState()
    if isvalid(playerState) then
      if playerState.OnJailBreakPlayerStateChanged then
        loginfo("CharacterCaptureUtil:StopCapture playerState.OnJailBreakPlayerStateChanged Remove self._OnJailBreakPlayerStateChanged")
        playerState.OnJailBreakPlayerStateChanged:Remove(self._OnJailBreakPlayerStateChanged, self)
      else
        logerror("CharacterCaptureUtil:StopCapture OnJailBreakPlayerStateChanged is nil")
      end
    end
  end
  self:SelfHitTestInvisible()
  local material = self._wtCaptureImg:GetDynamicMaterial()
  if material then
    material:SetTextureParameterValue("CharacterRT", self._cacheDefaultRT)
    self._wtCaptureImg:SetRenderOpacity(0)
  end
  log(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:StopCapture reset mat ")
  local SoftPath = FSoftObjectPath()
  SoftPath:SetPath(Module.CommonWidget.Config.DEFAULT_CAPTURE_MAT_PATH)
  self._wtCaptureImg:AsyncSetImageBySoftObjectPath(SoftPath, false, false)
end

-- Original source @CharacterCaptureUtil.lua, lines 215-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:SetUseSimpleFaceAnim]
CharacterCaptureUtil.SetUseSimpleFaceAnim = function(self, bUseSimpleFaceAnim)
  bUseSimpleFaceAnim = setdefault(bUseSimpleFaceAnim, false)
  self._bUseSimpleFaceAnim = bUseSimpleFaceAnim
end

-- Original source @CharacterCaptureUtil.lua, lines 220-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_InternalStartCapture]
CharacterCaptureUtil.InternalStartCapture = function(self)
  logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:_InternalStartCapture", self._taskId, self.state)
  if self._taskId > 0 then
    self._taskId = 0
  end
  if self.state == state.start then
    return
  end
  if not self._wtCaptureImg then
    return
  end
  self:_CheckCaptureEnvLatest()
  if not isvalid(self._captureEnv) then
    if self.state == state.stop then
      self.state = state.waiting
      self:_InitCaptureEnv()
    end
    return
  end
  if self.x == 0 or self.y == 0 then
    return
  end
  self.state = state.start
  self:Visible()
  self:_UpdateCameraParams()
  if not isvalid(self._captureCharacter) and isvalid(self._captureEnv) then
    self._captureCharacter = self._captureEnv:SpawnCharacter()
    self._captureCharacter:SetUseSimpleFaceAnim(self._bUseSimpleFaceAnim)
  end
  self._captureCharacter:SetSkeletalMeshTickEnabled(true)
  self._captureCharacter:SetActorTickEnabled(true)
  self:_InitCharacterAppearance()
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnLootingItemMove, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnLootingItemMove, self)
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    local playerState = Facade.GameFlowManager:GetPlayerState()
    if isvalid(playerState) then
      loginfo("CharacterCaptureUtil:_InternalStartCapture playerState.OnJailBreakPlayerStateChanged Add self._OnJailBreakPlayerStateChanged")
      playerState.OnJailBreakPlayerStateChanged:Add(self._OnJailBreakPlayerStateChanged, self)
    end
  end

  local function fDelayCapture()
    if isvalid(self._captureEnv) then
      local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
      self._captureEnv:ShowSkylight(currentGameFlow ~= EGameFlowStageType.Game)
      if currentGameFlow == EGameFlowStageType.Game then
        self._refreshLighParam1 = self._captureEnv:GetCharartorRefreshLighParam(0)
        self._refreshLighParam2 = self._captureEnv:GetCharartorRefreshLighParam(1)
        local _materialParam1 = self._captureEnv:GetCharacterMaterialParameter(0)
        local _materialParam2 = self._captureEnv:GetCharacterMaterialParameter(1)
        self._captureEnv:SetCharartorRefreshLighParam(0, -_materialParam1)
        self._captureEnv:SetCharartorRefreshLighParam(1, -_materialParam2)
        logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:_InternalStartCapture GetCharartorRefreshLighParam", self._refreshLighParam1, self._refreshLighParam2, self._captureEnv:GetCharartorRefreshLighParam(0), self._captureEnv:GetCharartorRefreshLighParam(1))
      end
      local renderTarget = self._captureEnv:Capture(true)
      local material = self._wtCaptureImg:GetDynamicMaterial()
      if material and isvalid(material) and renderTarget and isvalid(renderTarget) then
        self._cacheDefaultRT = material:K2_GetTextureParameterValue("CharacterRT")
        material:SetTextureParameterValue("CharacterRT", renderTarget)
        self._wtCaptureImg:SetRenderOpacity(1.0)
        logerror(">>>> xhz >>>>>>>>>>>>>> CharacterCaptureUtil:fDelayCapture", renderTarget, material, self._cacheDefaultRT)
      end
    end
  end

  self:_CancelDelayCapture()
  self.delayHandle = Timer.DelayCall(0.1, fDelayCapture)
end

-- Original source @CharacterCaptureUtil.lua, lines 302-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_CancelDelayCapture]
CharacterCaptureUtil.CancelDelayCapture = function(self)
  if self.delayHandle then
    Timer.CancelDelay(self.delayHandle)
    self.delayHandle = nil
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 309-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_CheckCaptureSize]
CharacterCaptureUtil.CheckCaptureSize = function(self)
  local geometry = self._wtCaptureImg:GetCachedGeometry()
  local localSize = geometry:GetLocalSize()
  local size = geometry:GetAbsoluteSize()
  local tolerance = 1.0E-4
  if size:IsNearlyZero(tolerance) then
    self.state = state.waiting
    self:_RegisterSizeCheckTimer()
  else
    self:_UnRegisterSizeCheckTimer()
    local dpi = UWidgetLayoutLibrary.GetViewportScale(GetWorld())
    dpi = math.clamp(dpi, 0, 0.67)
    local scale = self._wtCaptureImg.RenderTransform.Scale
    local finalX = localSize.X * dpi * scale.X
    local finalY = localSize.Y * dpi * scale.Y
    log("_CheckCaptureSize local size :", localSize.X, localSize.Y, " dpi :", dpi, " scale :", scale.X, scale.Y)
    log("_CheckCaptureSize [3] final RT size:", finalX, finalY)
    self:Init(finalX, finalY)
    if self.state == state.waiting then
      self:StartCapture()
    end
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 354-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_UpdateCameraParams]
CharacterCaptureUtil.UpdateCameraParams__L354_361 = function(self)
  if isvalid(self._captureEnv) then
    log(self.x, self.y)
    self._captureEnv.RenderTargetSizeX = self.x
    self._captureEnv.RenderTargetSizeY = self.y
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 363-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_RegisterSizeCheckTimer]
CharacterCaptureUtil.RegisterSizeCheckTimer = function(self)
  if not self._timerHandle then
    self._timerHandle = Timer:NewIns(0.01, 0)
    self._timerHandle:AddListener(self._CheckCaptureSize, self)
    self._timerHandle:Start()
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 371-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_UnRegisterSizeCheckTimer]
CharacterCaptureUtil.UnRegisterSizeCheckTimer = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 378-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_CheckCaptureEnvLatest]
CharacterCaptureUtil.CheckCaptureEnvLatest = function(self)
  local captureStudioManager = UCaptureStudioManager.Get(GetWorld())
  local currentCaptureEnv = captureStudioManager:GetCaptureEnv()
  if self._captureEnv ~= currentCaptureEnv then
    logwarning("CharacterCaptureUtil:_CheckCaptureEnvLatest not latest", currentCaptureEnv, self._captureEnv)
    self._captureEnv = currentCaptureEnv
    self._captureCharacter = nil
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 388-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_InitCaptureEnv]
CharacterCaptureUtil.InitCaptureEnv = function(self)
  local captureStudioManager = UCaptureStudioManager.Get(GetWorld())
  self._captureEnv = captureStudioManager:GetCaptureEnv()
  if not self._captureEnv then
    self:_LoadCaptureEnv()
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 396-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_LoadCaptureEnv]
CharacterCaptureUtil.LoadCaptureEnv = function(self)
  local captureStudioManager = UCaptureStudioManager.Get(GetWorld())
  captureStudioManager:LoadCaptureEnv(self.captureEnvPath)
  captureStudioManager.OnCaptureEnvLoaded:Add(self._OnCaptureEnvLoaded, self)
end

-- Original source @CharacterCaptureUtil.lua, lines 403-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_OnCaptureEnvLoaded]
CharacterCaptureUtil.OnCaptureEnvLoaded = function(self)
  local captureStudioManager = UCaptureStudioManager.Get(GetWorld())
  self._captureEnv = captureStudioManager:GetCaptureEnv()
  captureStudioManager.OnCaptureEnvLoaded:Remove(self._OnCaptureEnvLoaded, self)
  if self.state == state.waiting then
    self:StartCapture()
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 429-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_OnLootingItemMove]
CharacterCaptureUtil.OnLootingItemMove = function(self, itemMoveInfo)
  if not itemMoveInfo or not itemMoveInfo.item then
    return
  end
  if itemMoveInfo == nil then
    return
  end
  local item = itemMoveInfo.item
  local newLoc = itemMoveInfo.NewLoc
  local oldLoc = itemMoveInfo.OldLoc
  local newSlotGroup = newLoc and newLoc.ItemSlot:GetSlotGroup()
  local oldSlotGroup = oldLoc and oldLoc.ItemSlot:GetSlotGroup()
  local newSlotType = newLoc and newLoc.ItemSlot.SlotType
  local oldSlotType = oldLoc and oldLoc.ItemSlot.SlotType
  if newSlotType and targetSlot2Appear[newSlotType] and newSlotGroup == self.slotGroup then
    self:_InitCharacterEquipAppearance()
  elseif newSlotType and targetWeaponSlot2Apprer[newSlotType] and newSlotGroup == self.slotGroup then
    local lastModifyReason = item:GetLastModifyReason()
    if ItemOperaTool.CheckRunWarehouseLogic() or itemMoveInfo.Reason ~= PropChangeType.Modify or lastModifyReason ~= EItemInfoUpdatedReason.ItemState and lastModifyReason ~= EItemInfoUpdatedReason.WeaponDesc or lastModifyReason == EItemInfoUpdatedReason.WeaponDesc and item.modifyTimeStamp >= Module.Looting:GetOpenBagTime() + 0.2 then
      self:_DelayCheckWeapon()
    end
  elseif oldSlotType and targetSlot2Appear[oldSlotType] and oldSlotGroup == self.slotGroup then
    self:_InitCharacterEquipAppearance()
  elseif oldSlotType and targetWeaponSlot2Apprer[oldSlotType] and oldSlotGroup == self.slotGroup then
    local lastModifyReason = item:GetLastModifyReason()
    if ItemOperaTool.CheckRunWarehouseLogic() or itemMoveInfo.Reason ~= PropChangeType.Modify or lastModifyReason ~= EItemInfoUpdatedReason.ItemState and lastModifyReason ~= EItemInfoUpdatedReason.WeaponDesc or lastModifyReason == EItemInfoUpdatedReason.WeaponDesc and item.modifyTimeStamp >= Module.Looting:GetOpenBagTime() + 0.2 then
      self:_DelayCheckWeapon()
    end
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 468-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_OnJailBreakPlayerStateChanged]
CharacterCaptureUtil.OnJailBreakPlayerStateChanged = function(self)
  loginfo("CharacterCaptureUtil:_OnJailBreakPlayerStateChanged")
  self:_InitCharacterAvatar()
end

-- Original source @CharacterCaptureUtil.lua, lines 473-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_DelayCheckWeapon]
CharacterCaptureUtil.DelayCheckWeapon = function(self)
  if self._delayCheckWeaponHandle then
    Timer.CancelDelay(self._delayCheckWeaponHandle)
    self._delayCheckWeaponHandle = nil
  end
  self._delayCheckWeaponHandle = Timer.DelayCall(0.1, self._InitCharacterWeaponAppearance, self)
end

-- Original source @CharacterCaptureUtil.lua, lines 481-483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_OnActiveWeaponChanged]
CharacterCaptureUtil.OnActiveWeaponChanged = function(self)
  self:_InitCharacterWeaponAppearance()
end

-- Original source @CharacterCaptureUtil.lua, lines 485-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_InitCharacterAppearance]
CharacterCaptureUtil.InitCharacterAppearance = function(self)
  if not isvalid(self._captureCharacter) then
    return
  end
  self.cacheEquipments = {}
  self._captureCharacter:ResetAppearance()
  self:_InitCharacterAvatar()
  self:_InitCharacterEquipAppearance()
  self:_InitCharacterWeaponAppearance()
end

-- Original source @CharacterCaptureUtil.lua, lines 497-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:SetIgnorePrisonerState]
CharacterCaptureUtil.SetIgnorePrisonerState = function(self, bIgnore)
  self.bIgnorePrisonerState = setdefault(bIgnore, false)
end

-- Original source @CharacterCaptureUtil.lua, lines 501-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_InitCharacterAvatar]
CharacterCaptureUtil.InitCharacterAvatar = function(self)
  if not isvalid(self._captureCharacter) then
    return
  end
  if Facade.UIManager:GetCurrentStackUIId() == UIName2ID.WarehouseMain then
    if self:IsShowFashion() then
      local heroFashionSuitIdStr = tostring(Server.HeroServer:GetCurUsedHeroFashionId())
      self._captureCharacter:SetAvatarByFString(heroFashionSuitIdStr, "0")
      self._captureCharacter:ResetBodyShapeShiftType()
    else
      local heroIdStr = Server.HeroServer:GetCurUsedHeroId()
      self._captureCharacter:SetAvatarByFString(heroIdStr, "0")
      self._captureCharacter:SetBodyShapeShiftTypeByFashionId(tostring(Server.HeroServer:GetCurUsedHeroFashionId()))
    end
  else
    local avatarId, fashionId = self:_GetAvatarIDFromAppearanceFPP()
    if avatarId == "0" and IsInEditor() then
      avatarId = BACK_UP_AVATAR_ID
    end
    local bInJailState = false
    local playerState = Facade.GameFlowManager:GetPlayerState()
    if isvalid(playerState) and playerState.bJailBreak then
      bInJailState = true
      loginfo("CharacterCaptureUtil:_InitCharacterAvatar bInJailState=true")
    end
    if avatarId ~= "" then
      if bInJailState then
        avatarId = self:_GenCharacterPureAvatarId(avatarId)
        avatarId = tostring(avatarId)
      end
      self._captureCharacter:SetAvatar(avatarId, "")
      if self:IsShowFashion() then
        self._captureCharacter:ResetBodyShapeShiftType()
      else
        self._captureCharacter:SetBodyShapeShiftTypeByFashionId(fashionId)
      end
    end
    if bInJailState and not self.bIgnorePrisonerState then
      self._captureCharacter:SetNotUseFaceAnim(true)
      self._captureCharacter:SetPrisonerState(true)
    else
      self._captureCharacter:SetNotUseFaceAnim(false)
      self._captureCharacter:SetPrisonerState(false)
    end
    if IsHD() and self._captureCharacter.AppearanceProxyComponent and self._captureCharacter.AppearanceProxyComponent.SetCharacterMeshForceLOD then
      self._captureCharacter.AppearanceProxyComponent:SetCharacterMeshForceLOD(1)
    end
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 557-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_GenCharacterPureAvatarId]
CharacterCaptureUtil.GenCharacterPureAvatarId = function(self, inAvatarId)
  local result = inAvatarId
  local heroFashionData = HeroFashionDataTable[tostring(inAvatarId)]
  if heroFashionData then
    result = heroFashionData.BelongedHeroID
  end
  return result
end

-- Original source @CharacterCaptureUtil.lua, lines 566-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_CheckAvatarIDValid]
CharacterCaptureUtil.CheckAvatarIDValid = function(self, avatarId)
  local avatarTable = Facade.TableManager:GetTable("CharacterAvatarData")
  local avatarCfg = avatarTable[tostring(avatarId)]
  if not avatarCfg then
    return BACK_UP_AVATAR_ID
  end
  if #avatarCfg.UI.CoreParts == 0 then
    return BACK_UP_AVATAR_ID
  end
  return avatarId
end

-- Original source @CharacterCaptureUtil.lua, lines 580-608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_InitCharacterEquipAppearance]
CharacterCaptureUtil.InitCharacterEquipAppearance = function(self)
  if not isvalid(self._captureCharacter) then
    return
  end
  local currentEquipments = {}
  for slotType, _ in pairs(targetSlot2Appear) do
    local slot = Server.InventoryServer:GetSlot(slotType, self.slotGroup)
    local item = slot:GetEquipItem()
    if item then
      currentEquipments[item.id] = true
    end
  end
  for id, _ in pairs(self.cacheEquipments) do
    if not currentEquipments[id] then
      self._captureCharacter:Unequip(id)
    end
  end
  if self:IsShowFashion() then
    self.cacheEquipments = {}
    return
  end
  for id, _ in pairs(currentEquipments) do
    if not self.cacheEquipments[id] then
      self._captureCharacter:Equip(id)
    end
  end
  self.cacheEquipments = currentEquipments
end

-- Original source @CharacterCaptureUtil.lua, lines 610-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_InitCharacterWeaponAppearance]
CharacterCaptureUtil.InitCharacterWeaponAppearance = function(self)
  self._delayCheckWeaponHandle = nil
  if not isvalid(self._captureCharacter) then
    return
  end
  local slot1 = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, self.slotGroup)
  local slot2 = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight, self.slotGroup)
  local desc
  local weapon = slot1:GetEquipItem()
  weapon = weapon or slot2:GetEquipItem()
  if weapon then
    desc = weapon:GetRawDescObj()
  end
  if desc then
    self._captureCharacter:EquipWeapon(desc)
  else
    self._captureCharacter:UnequipWeapon()
  end
end

-- Original source @CharacterCaptureUtil.lua, lines 635-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:_GetAvatarIDFromAppearanceFPP]
CharacterCaptureUtil.GetAvatarIDFromAppearanceFPP = function(self)
  local avatarId, fashionId
  local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
  if isvalid(obInvMgr) then
    avatarId = obInvMgr.CharacterAvatarId
    fashionId = obInvMgr.CharacterFashionId
  end
  if avatarId == nil then
    local playerCharacter = InGameController:Get():GetGPCharacter()
    local cmp = playerCharacter and playerCharacter:GetComponentByClass(UDFMCharacterFashionComponent)
    if cmp then
      fashionId = cmp:GetCurrentFashionSuitId()
      if self:IsShowFashion() then
        avatarId = cmp:GetCurrentFashionSuitId()
      else
        avatarId = cmp:GetCurrentHeroId()
      end
    end
  end
  if avatarId ~= nil then
    log(string.format("_InitCharacterAvatar Use Character AvatarId = %s", avatarId))
    return avatarId, fashionId
  end
  return "", ""
end

-- Original source @CharacterCaptureUtil.lua, lines 661-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:IsShowFashion]
CharacterCaptureUtil.IsShowFashion = function(self)
  return FOLLOW_FASHION_MODE and not Module.LobbyDisplay:GetCharacterDisplayEquipment() and not Facade.GameFlowManager:IsInOBMode()
end

-- Original source @CharacterCaptureUtil.lua, lines 671-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:Imp_OnMouseButtonDown]
CharacterCaptureUtil.Imp_OnMouseButtonDown = function(self, inGeometry, inGestureEvent)
  log("Imp_OnMouseButtonDown")
  self.bMouseCaptured = true
  local reply = UWidgetBlueprintLibrary.Handled()
  return UWidgetBlueprintLibrary.CaptureMouse(reply, self)
end

-- Original source @CharacterCaptureUtil.lua, lines 680-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:Imp_OnMouseMove]
CharacterCaptureUtil.Imp_OnMouseMove = function(self, inGeometry, inGestureEvent)
  if not self.bMouseCaptured then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  log("Imp_OnMouseMove")
  local delta = UKismetInputLibrary.PointerEvent_GetCursorDelta(inGestureEvent)
  local deltaYaw = delta.X
  if isvalid(self._captureEnv) then
    local root = self._captureEnv:GetRootPoint()
    if root then
      local relativeRotation = root:GetRelativeRotation()
      relativeRotation.Yaw = relativeRotation.Yaw - deltaYaw
      root:K2_SetRelativeRotation(relativeRotation, false, FHitResult(), false)
    end
  end
  local reply = UWidgetBlueprintLibrary.Handled()
  return UWidgetBlueprintLibrary.CaptureMouse(reply, self)
end

-- Original source @CharacterCaptureUtil.lua, lines 702-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:Imp_OnMouseButtonUp]
CharacterCaptureUtil.Imp_OnMouseButtonUp = function(self, inGeometry, inGestureEvent)
  log("Imp_OnMouseButtonUp")
  self.bMouseCaptured = false
  local reply = UWidgetBlueprintLibrary.Handled()
  reply = UWidgetBlueprintLibrary.ReleaseMouseCapture(reply)
  return reply
end

-- Original source @CharacterCaptureUtil.lua, lines 712-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CharacterCaptureUtil][string:RefreshCharacterAppearance]
CharacterCaptureUtil.RefreshCharacterAppearance = function(self)
  self:_InitCharacterAppearance()
end

return CharacterCaptureUtil
