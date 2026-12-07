-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModeSubItem
-- Debug sources: @SystemSettingModeSubItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingModeSubItem = {}

-- Original source @SystemSettingModeSubItem.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModeSubItem][string:Ctor]
SystemSettingModeSubItem.Ctor = function(self)
  self._eSwitchMode = ESwitchMode.SOL
  self._wtBtnItem = self:Wnd("DFButton_0", UIButton)
  self._wtBtnItem:Event("OnClicked", self._OnSwitchModeItemClicked, self)
  self._wtLockState = self:Wnd("LockStatus", UIWidgetBase)
  self._wtLockState:SetVisibility(ESlateVisibility.Collapsed)
  self._wtModeText = self:Wnd("DFTextBlock_Title", UITextBlock)
  self._wtModeDesText = self:Wnd("DFTextBlock_Des", UITextBlock)
  self:AddLuaEvent(Module.GameMode.Config.evtGameModeUnlockChanged, self._RefreshModeBtnStatus, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSettingSwitchModeChanged, self._RefreshModeBtnStatus, self)
end

-- Original source @SystemSettingModeSubItem.lua, lines 26-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModeSubItem][string:InitMode]
SystemSettingModeSubItem.InitMode = function(self, eSwitchMode)
  self._eSwitchMode = eSwitchMode
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    Module.SystemSetting.Field:SetTrySwitchMode(ESwitchMode.MP)
  else
    Module.SystemSetting.Field:SetTrySwitchMode(ESwitchMode.SOL)
  end
  if self._eSwitchMode == ESwitchMode.SOL then
    self._wtModeText:SetText(Module.CommonBar.Config.Loc.ModeSOLText)
  elseif self._eSwitchMode == ESwitchMode.MP then
    self._wtModeText:SetText(Module.CommonBar.Config.Loc.ModeMPText)
  end
end

-- Original source @SystemSettingModeSubItem.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModeSubItem][string:OnShowBegin]
SystemSettingModeSubItem.OnShowBegin = function(self)
  self:_RefreshModeBtnStatus()
end

-- Original source @SystemSettingModeSubItem.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModeSubItem][string:_OnSwitchModeItemClicked]
SystemSettingModeSubItem.OnSwitchModeItemClicked = function(self)
  Module.SystemSetting.Field:SetTrySwitchMode(self._eSwitchMode)
end

-- Original source @SystemSettingModeSubItem.lua, lines 55-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingModeSubItem][string:_RefreshModeBtnStatus]
SystemSettingModeSubItem.RefreshModeBtnStatus = function(self)
  local bIsIrisWorldUnlocked = Module.GameMode:IsModeUnlocked(EArmedForceMode.SOL)
  local bIsBattleFieldUnlocked = Module.GameMode:IsModeUnlocked(EArmedForceMode.MP)
  if self._eSwitchMode == ESwitchMode.SOL then
    if bIsIrisWorldUnlocked then
      self._wtLockState:SetVisibility(ESlateVisibility.Collapsed)
    else
      self._wtLockState:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  elseif self._eSwitchMode == ESwitchMode.MP then
    if bIsBattleFieldUnlocked then
      self._wtLockState:SetVisibility(ESlateVisibility.Collapsed)
    else
      self._wtLockState:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  elseif bIsIrisWorldUnlocked then
    self._wtLockState:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtLockState:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  local curSelectedMode = Module.SystemSetting.Field:GetTrySwitchMode()
  if curSelectedMode == self._eSwitchMode then
    self:BP_SetType(1)
  else
    self:BP_SetType(0)
  end
end

return SystemSettingModeSubItem
