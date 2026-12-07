-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips
-- Debug sources: @PlayerGetBuffTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerGetBuffTips = {}

-- Original source @PlayerGetBuffTips.lua, lines 16-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:Ctor]
PlayerGetBuffTips.Ctor = function(self)
  self._wtBuffItem = self.WBP_CharacterBuffer
  self._wtRootCanvas = self.wtRootCanvas
  self._wtRootPos = self.wtRootPos
  self._animInTime = 1.2
  self._displayTime = 1.1
  self._bValid = false
  self._isPlayingAnim = false
  self._watingBuffList = {}
  self._orginPosition = self._wtRootPos.Slot:GetPosition()
  self:_InitInVisibleGameHudState()
end

-- Original source @PlayerGetBuffTips.lua, lines 31-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:_InitInVisibleGameHudState]
PlayerGetBuffTips.InitInVisibleGameHudState = function(self)
  local invisibleStates = {
    EGameHUDSate.GHS_Operating3DUI,
    EGameHUDSate.GHS_Settlement,
    EGameHUDSate.GHS_PrepareTime,
    EGameHUDSate.GHS_Dead,
    EGameHUDSate.GHS_Dying,
    EGameHUDSate.GHS_RescueSomeOne,
    EGameHUDSate.GHS_BeingRescue,
    EGameHUDSate.GHS_DriveVehicle,
    EGameHUDSate.GHS_CutScene,
    EGameHUDSate.GHS_UseHeavyMachineGun,
    EGameHUDSate.GHS_UseTelescope,
    EGameHUDSate.GHS_PVEQuestPanelOnly,
    EGameHUDSate.GHS_Monitor,
    EGameHUDSate.GHS_ObserverMode,
    EGameHUDSate.GHS_GlobalHideAllHUD
  }
  for Key = 1, #invisibleStates do
    self:AddStateToInVisibleGameHudState(invisibleStates[Key])
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:OnOpen]
PlayerGetBuffTips.OnOpen = function(self)
  self:UpdateCustomLayoutPos()
  self._wtRootCanvas:SetVisibility(ESlateVisibility.Collapsed)
  local character = UGameplayBlueprintHelper.GetLocalFocusCharacterBase(self)
  self:Imp_OnStartLocalFocus(character)
end

-- Original source @PlayerGetBuffTips.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:OnClose]
PlayerGetBuffTips.OnClose = function(self)
  self:RemoveDelegate(self._cacheCharacter)
end

-- Original source @PlayerGetBuffTips.lua, lines 58-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:Imp_OnStartLocalFocus]
PlayerGetBuffTips.Imp_OnStartLocalFocus = function(self, character)
  if not isvalid(character) then
    logerror("PlayerGetBuffTips Imp_OnStartLocalFocus character == nullptr")
    return
  end
  local targetActor = character
  if self._cacheCharacter then
    self:RemoveDelegate(self._cacheCharacter)
  end
  if ULAI.IsSubClassOf(targetActor, ADFMCharacter) then
    self._cacheCharacter = targetActor
    self:RegisterDelegate(self._cacheCharacter)
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 74-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:RegisterDelegate]
PlayerGetBuffTips.RegisterDelegate = function(self, character)
  if isvalid(character) then
    self._OnClientNotifyAddBuffHandle = character.OnClientNotifyAddBuff:Add(CreateCPlusCallBack(self.OnCharacterBuffAdd, self))
    self._OnClientNotifyRemoveBuffHandle = character.OnClientNotifyRemoveBuff:Add(CreateCPlusCallBack(self.OnCharacterBuffRemove, self))
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 82-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:RemoveDelegate]
PlayerGetBuffTips.RemoveDelegate = function(self, character)
  if isvalid(character) then
    if self._OnClientNotifyAddBuffHandle then
      character.OnClientNotifyAddBuff:Remove(self._OnClientNotifyAddBuffHandle)
      self._OnClientNotifyAddBuffHandle = nil
    end
    if self._OnClientNotifyRemoveBuffHandle then
      character.OnClientNotifyRemoveBuff:Remove(self._OnClientNotifyRemoveBuffHandle)
      self._OnClientNotifyRemoveBuffHandle = nil
    end
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 101-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:SetBuffViewFun]
PlayerGetBuffTips.SetBuffViewFun = function(self, buffRow)
  if not isvalid(self._cacheCharacter) then
    return
  end
  local buffArray = self._cacheCharacter:GetCharacterBuffArray()
  if not buffRow.NeedRemoveSucess then
    local bExist = false
    for key, buffData in pairs(buffArray) do
      if buffData.BuffID == buffRow.BuffId then
        bExist = true
        break
      end
    end
    if not bExist then
      return
    end
  end
  self._wtRootCanvas:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local buffDebuffType = buffRow.BuffDebuffType
  local nameTxt = buffRow.DisplayName
  self._wtBuffItem:BindDataForTableRow(buffRow, nil)
  self:BPSetType(nameTxt, buffDebuffType)
  self:OnBuffDisplayStart()
  if buffDebuffType == ECharacterBuffDebuffType.Unknow then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.InGameGetBuffTip_Unknow)
  elseif buffDebuffType == ECharacterBuffDebuffType.Buff then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.InGameGetBuffTip_Buff)
  else
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.InGameGetBuffTip_Debuff)
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 139-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:UpdateCustomLayoutPos]
PlayerGetBuffTips.UpdateCustomLayoutPos = function(self)
  local CustomInfo = UMobileCustomLayoutDataCenter.Get():GetCustomLayoutInfoByName("CharacterStatus", false, "")
  self._wtRootPos.Slot:SetPosition(self._orginPosition + CustomInfo.Offset)
end

-- Original source @PlayerGetBuffTips.lua, lines 143-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:OnGetNewBuff]
PlayerGetBuffTips.OnGetNewBuff = function(self, buffId)
  local buffRow = ItemConfigTool.GetBuffById(buffId)
  if buffRow and buffRow.IsDisplay then
    if self._isPlayingAnim then
      table.insert(self._watingBuffList, buffRow)
    else
      self:SetBuffViewFun(buffRow)
    end
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 155-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:PopNextBuff]
PlayerGetBuffTips.PopNextBuff = function(self)
  if #self._watingBuffList > 0 then
    local buffRow = self._watingBuffList[1]
    self:SetBuffViewFun(buffRow)
    table.remove(self._watingBuffList, 1)
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 163-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:OnBuffDisplayStart]
PlayerGetBuffTips.OnBuffDisplayStart = function(self)
  self._bValid = true
  if DFHD_LUA == 1 then
    self:PlayWidgetAnim(self.WBP_TipsNonres_Buffer_in, 1, EUMGSequencePlayMode.Forward)
  else
    self:PlayWidgetAnim(self.Anim_In, 1, EUMGSequencePlayMode.Forward)
  end
  Timer.DelayCall(self._animInTime, self.OnBuffDisplayTimeEnd, self)
  self._isPlayingAnim = true
  self._wtRootCanvas:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @PlayerGetBuffTips.lua, lines 177-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:OnBuffDisplayTimeEnd]
PlayerGetBuffTips.OnBuffDisplayTimeEnd = function(self)
  self._bValid = false
  if DFHD_LUA == 1 then
    self:PlayWidgetAnim(self.WBP_TipsNonres_Buffer_out, 1, EUMGSequencePlayMode.Forward, 2.3)
  else
    self:PlayWidgetAnim(self.Anim_Out, 1, EUMGSequencePlayMode.Forward, 2.3)
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 187-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:OnAnimFinished]
PlayerGetBuffTips.OnAnimFinished = function(self, Animation)
  if DFHD_LUA == 1 then
    if Animation == self.WBP_TipsNonres_Buffer_out then
      self._wtRootCanvas:SetVisibility(ESlateVisibility.Collapsed)
      self._isPlayingAnim = false
      self:PopNextBuff()
    end
  elseif Animation == self.Anim_Out then
    self._wtRootCanvas:SetVisibility(ESlateVisibility.Collapsed)
    self._isPlayingAnim = false
    self:PopNextBuff()
  end
end

-- Original source @PlayerGetBuffTips.lua, lines 206-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:OnCharacterBuffAdd]
PlayerGetBuffTips.OnCharacterBuffAdd = function(self, clientBuff)
  local buffId = clientBuff.BuffID
  if not self:IsVisible() then
    return
  end
  self:OnGetNewBuff(buffId)
end

-- Original source @PlayerGetBuffTips.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.CharacterStatus.BuffTips.PlayerGetBuffTips][string:OnCharacterBuffRemove]
PlayerGetBuffTips.OnCharacterBuffRemove = function(self, buffId, bPause, characterPart)
end

return PlayerGetBuffTips
