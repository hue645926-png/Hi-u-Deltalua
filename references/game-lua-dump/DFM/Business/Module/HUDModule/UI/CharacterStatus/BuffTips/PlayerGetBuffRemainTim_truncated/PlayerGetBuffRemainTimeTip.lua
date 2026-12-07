-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>
-- Debug sources: @PlayerGetBuffRemainTimeTip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerGetBuffRemainTim_truncated = {}

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 21-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:Ctor]
PlayerGetBuffRemainTim_truncated.Ctor = function(self)
  self._wtRootCanvas = self.DFCanvasPanel_22
  self._wtRootPos = self.DFCanvasPanel_22
  self._bValid = false
  self._currBuffTimeRemain = 0.0
  self._currBuffIncreaseStartTime = 9999.0
  self._currProgressPercent = 1.0
  self._showBuffIDs = self.ShowBuffIDs
  self._memID = tostring(#self._showBuffIDs)
  self._cacheCharacter = nil
  self._OnClientNotifyBuffRefreshHandle = nil
  self._OnClientNotifyAddBuffHandle = nil
  self._OnClientNotifyRemoveBuffHandle = nil
  self._TimerDelta = 0.5
  self:_InitInVisibleGameHudState()
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 38-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:_InitInVisibleGameHudState]
PlayerGetBuffRemainTim_truncated.InitInVisibleGameHudState = function(self)
  local invisibleStates = {
    EGameHUDState.GHS_Operating3DUI,
    EGameHUDState.GHS_Settlement,
    EGameHUDState.GHS_PrepareTime,
    EGameHUDState.GHS_RescueSomeOne,
    EGameHUDState.GHS_DriveVehicle,
    EGameHUDState.GHS_RideVehicle,
    EGameHUDState.GHS_CutScene,
    EGameHUDState.GHS_UseHeavyMachineGun,
    EGameHUDState.GHS_Reloading,
    EGameHUDState.GHS_ForbidFire,
    EGameHUDState.GHS_UseTelescope,
    EGameHUDState.GHS_Monitor,
    EGameHUDState.GHS_PVEQuestPanelOnly,
    EGameHUDState.GHS_SOLQuestOperation,
    EGameHUDState.GHS_Dying,
    EGameHUDState.GHS_OpenMap,
    EGameHUDState.GHS_RedeployView,
    EGameHUDState.GHS_BreakthroughPreMatchChooseArm,
    EGameHUDState.GHS_BreakthroughPreMatchFirstDeploy,
    EGameHUDState.GHS_KillerMark,
    EGameHUDState.GHS_VehicleMode_Skill,
    EGameHUDState.GHS_RealOpenBag,
    EGameHUDState.GHS_BreakthroughSectorAnchorCapView
  }
  for Key = 1, #invisibleStates do
    self:AddStateToInVisibleGameHudState(invisibleStates[Key])
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 72-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:OnOpen]
PlayerGetBuffRemainTim_truncated.OnOpen = function(self)
  self:UpdateCustomLayoutPos()
  self:Hide(true, true)
  loginfo("[garrettli][hudlua_bufftime ", self._memID, "]onopen Set collapsed ")
  if #self._showBuffIDs == 0 then
    self:OnClose()
    self:Destroy()
    return
  end
  local character = UGameplayBlueprintHelper.GetLocalFocusPlayerPawn(self)
  self:_Imp_OnStartLocalFocus(character)
  self._OnHDEventTipsMutexChangedHandle = UHUDMutexManager.Get(self).OnMutexChanged:Add(CreateCPlusCallBack(self.HDOnMutexChanged, self))
  self._bGotMutex = false
  self._MutexRegName = "OverloadRemainTime"
  if isvalid(self._cacheCharacter) and ULAI.IsSubClassOf(self._cacheCharacter, ADFMCharacter) then
    self:TryToGetBuffData_Lua()
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 96-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:OnShow]
PlayerGetBuffRemainTim_truncated.OnShow = function(self)
  if not self._bValid then
    self:Hide(true, true)
    return
  end
  if not self._bGotMutex then
    self:Hide(true, true)
    return
  end
  self:SetAimStateOnShow()
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 109-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:OnClose]
PlayerGetBuffRemainTim_truncated.OnClose = function(self)
  self:RemoveTimer()
  self:_OnBuffDisplayTimeEnd()
  self:RemoveDelegate(self._cacheCharacter)
  self._cacheCharacter = nil
  self._currBuffIncreaseStartTime = 9999.0
  self._currBuffTimeRemain = 0.0
  self._currProgressPercent = 1.0
  loginfo("[garrettli][hudlua_bufftime ", self._memID, "]onclose rmvDele")
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 123-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:_Imp_OnStartLocalFocus]
PlayerGetBuffRemainTim_truncated.Imp_OnStartLocalFocus = function(self, character)
  if #self._showBuffIDs == 0 then
    self:Hide(true, true)
    return
  end
  local targetActor = character
  if ULAI.IsSubClassOf(targetActor, ADFMPlayerController) then
    targetActor = targetActor:GetPawn()
    if not isvalid(targetActor) then
      targetActor = UGameplayStatics.GetPlayerCharacter(GetWorld(), 0)
    end
    loginfo("[garrettli][hudlua_bufftime ", self._memID, "]LocalFocus From PC To Chara ", ULuautils.GetName(targetActor))
  end
  if not isvalid(targetActor) then
    loginfo("[garrettli][hudlua_bufftime ", self._memID, "]LocalFocs Nil Failed ")
    self:AddTimer(0.5)
    return
  end
  if ULAI.IsSubClassOf(targetActor, ADFMCharacter) then
    if isvalid(self._cacheCharacter) and self._cacheCharacter ~= targetActor then
      self:RemoveDelegate(self._cacheCharacter)
    end
    self._memID = self._memID .. "_" .. tostring(targetActor:GetUin())
    self._cacheCharacter = targetActor
    self:RegisterDelegate(self._cacheCharacter)
    self:AddTimer(1.0)
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 156-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:RegisterDelegate]
PlayerGetBuffRemainTim_truncated.RegisterDelegate = function(self, character)
  if #self._showBuffIDs == 0 then
    return
  end
  if isvalid(character) and self._OnClientNotifyRemoveBuffHandle == nil then
    self._OnClientNotifyAddBuffHandle = character.OnClientNotifyAddOverloadBuff:Add(CreateCPlusCallBack(self.OnCharacterBuffAdd, self))
    self._OnClientNotifyRemoveBuffHandle = character.OnClientNotifyRemoveOverloadBuff:Add(CreateCPlusCallBack(self.OnCharacterBuffRemove, self))
    loginfo("[garrettli][hudlua_bufftime ", self._memID, "]RegDele ")
  else
    loginfo("[garrettli][hudlua_bufftime ", self._memID, "]RegDeleFailed NoChara ")
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 170-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:RemoveDelegate]
PlayerGetBuffRemainTim_truncated.RemoveDelegate = function(self, character)
  if isvalid(character) then
    if self._OnClientNotifyAddBuffHandle then
      character.OnClientNotifyAddBuff:Remove(self._OnClientNotifyAddBuffHandle)
      self._OnClientNotifyAddBuffHandle = nil
    end
    if self._OnClientNotifyBuffRefreshHandle then
      character.OnClientBuffAccurateRefresh:Remove(self._OnClientNotifyBuffRefreshHandle)
      self._OnClientNotifyBuffRefreshHandle = nil
    end
    if self._OnClientNotifyRemoveBuffHandle then
      character.OnClientNotifyRemoveBuff:Remove(self._OnClientNotifyRemoveBuffHandle)
      self._OnClientNotifyRemoveBuffHandle = nil
    end
    loginfo("[garrettli][hudlua_bufftime ", self._memID, "]RmvDele")
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 189-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:TryToGetBuffData_Lua]
PlayerGetBuffRemainTim_truncated.TryToGetBuffData_Lua = function(self)
  if isvalid(self._cacheCharacter) and self._cacheCharacter.BuffSystemComponent then
    for _, BuffId in pairs(self._showBuffIDs) do
      local BuffData = self._cacheCharacter.BuffSystemComponent:ClientTryGetBuffData(BuffId)
      if BuffData and BuffData.bValid then
        self:OnCharacterBuffAdd(BuffData)
        return
      end
    end
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 201-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:AddTimer]
PlayerGetBuffRemainTim_truncated.AddTimer = function(self, interval)
  if not self.timer then
    self.timer = Timer:NewIns(interval, 0)
    self.timer:AddListener(self.Update, self)
    self.timer:Start()
  else
    self:SetTimerInterval(interval)
  end
  self._TimerDelta = interval
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 212-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:SetTimerInterval]
PlayerGetBuffRemainTim_truncated.SetTimerInterval = function(self, interval)
  if self.timer then
    self.timer:SetIntervalValue(interval)
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 218-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:RemoveTimer]
PlayerGetBuffRemainTim_truncated.RemoveTimer = function(self)
  if self.timer then
    self.timer:Release()
    self.timer = nil
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 225-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:Update]
PlayerGetBuffRemainTim_truncated.Update = function(self, delta)
  local TimeDelta = 0.5
  if delta ~= nil then
    TimeDelta = delta
  elseif self._TimerDelta ~= nil then
    TimeDelta = self._TimerDelta
  end
  if not isvalid(self._cacheCharacter) then
    self:OnOpen()
    loginfo("[garrettli][hudlua_bufftime ", self._memID, "]OnNoCharUpd  SetOnOpen ", TimeDelta)
    return
  end
  if not self._bGotMutex then
    return
  end
  if self._bValid then
    if not self._cacheBuff then
      return
    end
    self._currBuffTime = TimeUtil.GetCurrentTimeMillis()
    local gameState = UGameplayStatics.GetGameState(GetWorld())
    if gameState ~= nil then
      self._currBuffTime = gameState:GetServerWorldTimeSeconds()
    end
    local durationTime = self._cacheDuration
    if durationTime <= 0.0 then
      return
    end
    if durationTime < self._currBuffTime - self._currBuffStartTime then
      self:_OnBuffDisplayTimeEnd()
    else
      if UE.HUDStateManager.Get(GetWorld()):IsVisible_Lua(self) and self._bGotMutex == true and self:GetVisibility() ~= ESlateVisibility.SelfHitTestInvisible then
        self:Show(false, true)
        self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      end
      local nameTxt = self._buffRow.DisplayName
      local timeRemain = durationTime - (self._currBuffTime - self._currBuffStartTime)
      if timeRemain > self._currBuffTimeRemain and self._currBuffTimeRemain ~= 0.0 then
        self._currBuffIncreaseStartTime = timeRemain
        loginfo("[garrettli][hudlua_bufftime ", self._memID, "]refresh", self._currBuffIncreaseStartTime, self._currBuffTimeRemain, durationTime)
      end
      local barPercent = math.max(0.0, timeRemain / durationTime)
      self._currProgressPercent = barPercent
      self:OverLoadSetProcess(self._currProgressPercent, math.floor(timeRemain + 0.5))
      if math.floor(self._currBuffTimeRemain) ~= math.floor(timeRemain) then
        local str = string.format("%0.4f %0.4f (%0.4f - %0.4f)", self._currProgressPercent, timeRemain, self._currBuffTime, self._currBuffStartTime)
        loginfo("[garrettli][hudlua_bufftime ", self._memID, "]upd ", math.floor(timeRemain + 0.5), str)
      end
      self._currBuffTimeRemain = timeRemain
    end
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 306-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:_OnBuffDisplayStart]
PlayerGetBuffRemainTim_truncated.OnBuffDisplayStart = function(self, refresh)
  if not self._bGotMutex then
    local HDEventTipsMutex = UHUDMutexManager.Get(self).HUDScreenMutex_HDEventTips
    HDEventTipsMutex:RequestMutex(self._MutexRegName, self.__cppinst)
    return
  end
  self._bValid = true
  self:AddTimer(0.017)
  loginfo("[garrettli][hudlua_bufftime ", self._memID, "]ShowTick0.017")
  self._currBuffTime = TimeUtil.GetCurrentTimeMillis()
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if gameState ~= nil then
    self._currBuffTime = gameState:GetServerWorldTimeSeconds()
  end
  if UE.HUDStateManager.Get(GetWorld()):IsVisible_Lua(self) then
    self:Show(false, true)
    self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  if refresh == false then
    self:PlayInOutAnim(true)
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 334-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:OnCharacterBuffAdd]
PlayerGetBuffRemainTim_truncated.OnCharacterBuffAdd = function(self, clientBuff)
  local bShowNew = false
  for i, v in ipairs(self._showBuffIDs) do
    if v == clientBuff.BuffID then
      bShowNew = true
    end
  end
  if not bShowNew then
    return
  end
  self._cacheBuff = clientBuff
  self._cacheDuration = self._cacheBuff.EndTime - self._cacheBuff.StartTime
  local buffId = clientBuff.BuffID
  self._currBuffStartTime = TimeUtil.GetCurrentTimeMillis()
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if gameState ~= nil then
    self._currBuffStartTime = self._cacheBuff.StartTime
  end
  self._buffRow = ItemConfigTool.GetBuffById(buffId)
  self._bValid = true
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.InGameBuff_C301_Overload_Loop)
  self:OverLoadSetProcess(1, math.floor(self._cacheDuration + 0.5))
  self:_OnBuffDisplayStart(false)
  if isvalid(self._cacheCharacter) then
    self._OnClientNotifyBuffRefreshHandle = self._cacheCharacter.OnClientBuffAccurateRefresh:Add(CreateCPlusCallBack(self.OnCharacterBuffRefresh, self))
    loginfo("[garrettli][hudlua_bufftime ", self._memID, "] reg kill ")
  end
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 377-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:OnCharacterBuffRefresh]
PlayerGetBuffRemainTim_truncated.OnCharacterBuffRefresh = function(self, clientBuff)
  if not self._bValid then
    return
  end
  if not self._cacheBuff then
    return
  end
  if self._cacheBuff.BuffID ~= clientBuff.BuffID then
    return
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.InGameBuff_C301_Overload_Extend)
  self:_OnBuffDisplayStart(true)
  local duration = self._cacheBuff.EndTime - self._cacheBuff.StartTime
  local new_duration = clientBuff.EndTime - clientBuff.StartTime
  loginfo("[garrettli][hudlua_bufftime ", self._memID, "] Refresh Award kill", new_duration - duration)
  self._cacheBuff = clientBuff
  self._cacheDuration = self._cacheBuff.EndTime - self._cacheBuff.StartTime
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 405-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:OnCharacterBuffRemove]
PlayerGetBuffRemainTim_truncated.OnCharacterBuffRemove = function(self, buffId, bPause, characterPart)
  if not self._cacheBuff or self._cacheBuff.BuffID ~= buffId then
    return
  end
  loginfo("[garrettli][hudlua_bufftime ", self._memID, "] OnBuffRmv ", buffId)
  self:_OnBuffDisplayTimeEnd()
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 413-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:_OnBuffDisplayTimeEnd]
PlayerGetBuffRemainTim_truncated.OnBuffDisplayTimeEnd = function(self)
  loginfo("[garrettli][hudlua_bufftime ", self._memID, "] OnBuffDispEnd ", self._bValid)
  loginfo("[garrettli][hudlua_bufftime ", self._memID, "]ShowTick01.0")
  local HDEventTipsMutex = UHUDMutexManager.Get(self).HUDScreenMutex_HDEventTips
  HDEventTipsMutex:ReleaseMutex(self._MutexRegName, self.__cppinst)
  if self._bValid == true then
    Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.InGameBuff_C301_Overload_Loop)
  end
  self._bValid = false
  self:PlayInOutAnim(false)
  self:SetTimerInterval(1.0)
  if self._OnClientNotifyBuffRefreshHandle ~= nil and isvalid(self._cacheCharacter) then
    self._cacheCharacter.OnClientBuffAccurateRefresh:Remove(self._OnClientNotifyBuffRefreshHandle)
    self._OnClientNotifyBuffRefreshHandle = nil
  end
  self._currBuffIncreaseStartTime = 9999.0
  self._currBuffTimeRemain = 0.0
  self._currProgressPercent = 1.0
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 437-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:Destroy]
PlayerGetBuffRemainTim_truncated.Destroy = function(self)
end

-- Original source @PlayerGetBuffRemainTimeTip.lua, lines 440-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffRemainTim<truncated>][string:HDOnMutexChanged]
PlayerGetBuffRemainTim_truncated.HDOnMutexChanged = function(self, preHolder, curHolder, changeReason, MutexObj)
  self._MutexRegName = "OverloadRemainTime"
  local IsValid = false
  local RegisterMutexViewNameArrayNum = MutexObj.RegisterMutexViewNameArray:Num()
  for i = 1, RegisterMutexViewNameArrayNum do
    if MutexObj.RegisterMutexViewNameArray:Get(i - 1) == self._MutexRegName then
      IsValid = true
      break
    end
  end
  if IsValid then
    if curHolder.WidgetInstance == self then
      loginfo("[garrettli][hudlua_bufftime HDOnMutexChanged curHolder == self")
      self._bGotMutex = true
      if self._bValid then
        loginfo("[garrettli][hudlua_bufftime HDOnMutexChanged _OnBuffDisplayStart")
        self:_OnBuffDisplayStart(false)
      else
        local HDEventTipsMutex = UHUDMutexManager.Get(self).HUDScreenMutex_HDEventTips
        HDEventTipsMutex:ReleaseMutex(self._MutexRegName, self.__cppinst)
        loginfo("[garrettli][hudlua_bufftime HDOnMutexChanged ReleaseMutex")
      end
    elseif preHolder.WidgetInstance == self then
      loginfo("[garrettli][hudlua_bufftime HDOnMutexChanged preHolder == self")
      self._bGotMutex = false
      if changeReason > EMutexChangeReason.ReleaseActive then
        loginfo("[garrettli][hudlua_bufftime HDOnMutexChanged PlayOutAnim")
        self:PlayInOutAnim(false)
      end
    end
  end
end

return PlayerGetBuffRemainTim_truncated
