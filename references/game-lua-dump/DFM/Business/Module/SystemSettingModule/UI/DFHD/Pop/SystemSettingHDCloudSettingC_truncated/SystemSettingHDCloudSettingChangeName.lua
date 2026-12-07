-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>
-- Debug sources: @SystemSettingHDCloudSettingChangeName.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDCloudSettingC_truncated = {}

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 13-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:Ctor]
SystemSettingHDCloudSettingC_truncated.Ctor = function(self)
  self._wtCommonPopWin = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  self._wtCommonPopWin:BindCloseCallBack(CreateCallBack(self._OnCloseBtnClicked, self))
  local OnInputChanges = CreateCallBack(self._OnMicrosoftInput, self)
  local OnInputComplete = CreateCallBack(self._OnInputComplete, self)
  self._wtNewNameInput = UIUtil.WndInputBoxWithBtn(self, "WBP_InputBoxWithBtn", 56, nil, OnInputChanges, OnInputComplete)
  self._wtCommonPopWin:OverrideGamepadSetting("Common_ButtonLeft_Gamepad", nil, WidgetUtil.EUINavDynamicType.Default)
  self._checkOnSubmit = false
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 28-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:OnInitExtraData]
SystemSettingHDCloudSettingC_truncated.OnInitExtraData = function(self, fOnNameConfirmed, cloudName, bCreate)
  self._cloudName = cloudName
  local displayName = CloudSettingLogicHD.GetDisplayNameFromCloudName(cloudName)
  local result, validName = NameValidationLogic.CheckPlayerNameValid(tostring(displayName))
  validName = validName or ""
  self._oldName = validName
  self._bCreate = bCreate
  self._fOnNameConfirmed = fOnNameConfirmed
  local list = {
    {
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self,
      bNeedClose = false
    }
  }
  self._btnList = self._wtCommonPopWin:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, list, false)
  if displayName then
    self._name = displayName
    self._wtNewNameInput.wtEditableTextBox:SetText(displayName)
  end
  self._newName = ""
  self:_OnNameTBChange()
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:OnShowBegin]
SystemSettingHDCloudSettingC_truncated.OnShowBegin = function(self)
  self:_InitGamepadInputs()
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged, self._OnUploadStateChanged, self)
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:OnHideBegin]
SystemSettingHDCloudSettingC_truncated.OnHideBegin = function(self)
  self:_DisableGamepadInputs()
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingUploadStateChanged, self)
  self._fOnNameConfirmed()
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 66-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:_OnMicrosoftInput]
SystemSettingHDCloudSettingC_truncated.OnMicrosoftInput = function(self)
  if not IsConsole() then
    local InputMethod = import("CustomInputMethodTipBPLib")
    if InputMethod and InputMethod.IsCanddateListVisible() then
      self._checkOnSubmit = true
      return
    end
  end
  self:_OnNameTBChange()
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 79-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:_OnInputComplete]
SystemSettingHDCloudSettingC_truncated.OnInputComplete = function(self)
  Timer.DelayCall(0, function()
    if self._wtCommonPopWin then
      self._wtCommonPopWin:SetPopIsOnClose(true)
    end
  end, self)
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 87-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:_OnNameTBChange]
SystemSettingHDCloudSettingC_truncated.OnNameTBChange = function(self)
  self._checkOnSubmit = false
  local newName = ""
  if self._name then
    newName = self._name
    self._name = nil
  elseif self._wtNewNameInput and self._wtNewNameInput.wtEditableTextBox then
    newName = self._wtNewNameInput.wtEditableTextBox:GetText()
  end
  local result, validName = NameValidationLogic.CheckPlayerNameValid(tostring(newName))
  validName = validName or ""
  self._wtNewNameInput.SetText(validName)
  self._newName = validName
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:_OnCloseBtnClicked]
SystemSettingHDCloudSettingC_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 113-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:_OnConfirmBtnClicked]
SystemSettingHDCloudSettingC_truncated.OnConfirmBtnClicked = function(self)
  if self._uploadCount and self._uploadCount > 0 then
    return
  end
  if self._wtNewNameInput and self._wtNewNameInput.wtEditableTextBox then
    self._newName = tostring(self._wtNewNameInput.wtEditableTextBox:GetText())
  end
  if self._checkOnSubmit then
    local result, validName = NameValidationLogic.CheckPlayerNameValid(tostring(self._newName))
    if not validName then
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.NameFail)
      self._fOnNameConfirmed()
      Facade.UIManager:CloseUI(self)
      return
    end
  end
  if 0 < string.len(self._newName) then
    if Module.LocalizeFont:CharacterIsExistInFont(self._newName) == false then
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.NameHasInvalidChar)
    else
      self._bChecking = true
      self._uploadCount = 0
      if self._oldName == self._newName then
        self._fOnNameConfirmed(self._cloudName)
      else
        self._fOnNameConfirmed(self._newName)
      end
      if not self._bCreate and self._oldName == self._newName then
        Facade.UIManager:CloseUI(self)
      end
      return
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SchemeNameCannotBeEmpty)
  end
  self._fOnNameConfirmed()
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:OnNavBack]
SystemSettingHDCloudSettingC_truncated.OnNavBack = function(self)
  return false
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:OnClose]
SystemSettingHDCloudSettingC_truncated.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 162-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:_OnUploadStateChanged]
SystemSettingHDCloudSettingC_truncated.OnUploadStateChanged = function(self, state)
  if not self._bChecking then
    return
  end
  if state == "start" then
    if not self._uploadCount then
      self._uploadCount = 0
    end
    self._uploadCount = self._uploadCount + 1
    loginfo("[SystemSettingHDCloudSettingChangeName]Start _uploadCount", self._uploadCount)
  elseif state == "success" and self._uploadCount > 0 then
    self._uploadCount = self._uploadCount - 1
    if self._uploadCount == 0 then
      if self._bCreate then
        CloudSettingLogicHD.OnNewSlotCreated()
      end
      Facade.UIManager:CloseUI(self)
    end
    loginfo("[SystemSettingHDCloudSettingChangeName]Success _uploadCount", self._uploadCount)
  elseif state == "fail" then
    self._bChecking = false
    self._uploadCount = 0
    loginfo("[SystemSettingHDCloudSettingChangeName]Fail _uploadCount", self._uploadCount)
  end
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 190-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:_InitGamepadInputs]
SystemSettingHDCloudSettingC_truncated.InitGamepadInputs = function(self)
  if not self._navGroup then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self, self, "Hittest")
    if self._navGroup then
      self._navGroup:AddNavWidgetToArray(self._wtNewNameInput)
      self._navGroup:MarkIsStackControlGroup()
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroup)
  end
end

-- Original source @SystemSettingHDCloudSettingChangeName.lua, lines 201-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDCloudSettingC<truncated>][string:_DisableGamepadInputs]
SystemSettingHDCloudSettingC_truncated.DisableGamepadInputs = function(self)
  if self._navGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
end

return SystemSettingHDCloudSettingC_truncated
