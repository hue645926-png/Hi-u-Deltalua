-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow
-- Debug sources: @SystemSettingCrosshairSaveWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCrosshairSaveWindow = {}

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 14-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:Ctor]
SystemSettingCrosshairSaveWindow.Ctor = function(self)
  self._wtCommonPopWin = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  self._wtCommonPopWin:BindCloseCallBack(CreateCallBack(self._OnCloseBtnClicked, self))
  local dfCommonButtons = self._wtCommonPopWin:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.SystemSetting.Config.Loc.Save,
      fClickCallback = self._OnSaveBtnClicked,
      caller = self
    }
  })
  local OnInputChanges = CreateCallBack(self._OnMicrosoftInput, self)
  local OnInputComplete = CreateCallBack(self._OnInputComplete, self)
  self._wtNewNameInput = UIUtil.WndInputBoxWithBtn(self, "WBP_InputBoxWithBtn_1", 56, nil, OnInputChanges, OnInputComplete)
  self._wtName = self._wtNewNameInput.wtEditableTextBox
  self._wtCrosshairSlots = {
    {
      wt = self:Wnd("WBP_SetUpComponent_CrosshairScheme_2", UIWidgetBase)
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_CrosshairScheme_3", UIWidgetBase)
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_CrosshairScheme_4", UIWidgetBase)
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_CrosshairScheme_5", UIWidgetBase)
    },
    {
      wt = self:Wnd("WBP_SetUpComponent_CrosshairScheme_6", UIWidgetBase)
    }
  }
  self._wtLocalSaveSlot = {
    wt = self:Wnd("WBP_SetUpComponent_CrosshairScheme_1", UIWidgetBase)
  }
  self._wtLocalSaveSlot.wt.DFBorder_119:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  table.insert(self._wtCrosshairSlots, self._wtLocalSaveSlot)
  self._checkOnSubmit = false
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnSelectSlot]
SystemSettingCrosshairSaveWindow.OnSelectSlot = function(self, index)
  if index then
    self._currentSelectSlot = index
    self._wtName:SetText(self._wtCrosshairSlots[index].wt.name)
    for i, v in pairs(self._wtCrosshairSlots) do
      v.wt:SetSelected(i == index)
    end
  end
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnSaveBtnClicked]
SystemSettingCrosshairSaveWindow.OnSaveBtnClicked = function(self)
  local setting = self._wtCrosshairSlots[self._currentSelectSlot].wt.setting
  self:_OnConfirmBtnClicked()
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 63-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:OnShowBegin]
SystemSettingCrosshairSaveWindow.OnShowBegin = function(self)
  local meta = setdefault(CrosshairSettingDefine.GetMeta(), {})
  meta.Slots = setdefault(meta.Slots, {})
  local usedIndexs = {}
  for _, v in ipairs(meta.Slots) do
    table.insert(usedIndexs, v.index)
  end
  local freeIndexs = {}
  for i = 1, CrosshairSettingDefine.MaxSlotCount do
    if not table.contains(usedIndexs, i) then
      table.insert(freeIndexs, i)
    end
  end
  self._currentSelectSlot = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine) or freeIndexs[1] or 1
  local avaliableFreeIndex = 1
  for i, v in pairs(self._wtCrosshairSlots) do
    local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, i)
    local name = ""
    if setting then
      name = CloudSettingCoreLogic.GetDisplayNameFromIndex(CrosshairSettingDefine, i)
      v.cloudName = setting.name
    elseif 0 < i and i <= CrosshairSettingDefine.CloudSlotCount then
      v.cloudName = CloudSettingCoreLogic.AutoCloudNamePrefix .. tostring(freeIndexs[avaliableFreeIndex])
      name = CrosshairSettingDefine.AutoNamePrefixText .. tostring(freeIndexs[avaliableFreeIndex])
      avaliableFreeIndex = avaliableFreeIndex + 1
    elseif i == CrosshairSettingDefine.LocalSlotIndex then
      v.cloudName = CloudSettingCoreLogic.AutoCloudNamePrefix .. tostring(CrosshairSettingDefine.LocalSlotIndex)
      name = CrosshairSettingDefine.LocalNameDefaultText
    end
    local OnSelectedSlot = CreateCallBack(self._OnSelectSlot, self)
    v.wt:InitData(name, i, self._currentSelectSlot, OnSelectedSlot)
  end
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 100-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:OnHideBegin]
SystemSettingCrosshairSaveWindow.OnHideBegin = function(self)
  CrosshairSettingDefine.ClearPendingSetting()
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 108-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnMicrosoftInput]
SystemSettingCrosshairSaveWindow.OnMicrosoftInput = function(self)
  if IsHD() and not IsConsole() then
    local InputMethod = import("CustomInputMethodTipBPLib")
    if InputMethod and InputMethod.IsCanddateListVisible() then
      self._checkOnSubmit = true
      return
    end
  end
  self:_OnNameTBChange()
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 121-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnInputComplete]
SystemSettingCrosshairSaveWindow.OnInputComplete = function(self)
  Timer.DelayCall(0, function()
    if self._wtCommonPopWin then
      self._wtCommonPopWin:SetPopIsOnClose(true)
    end
  end, self)
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 129-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnNameTBChange]
SystemSettingCrosshairSaveWindow.OnNameTBChange = function(self)
  self._checkOnSubmit = false
  local newName = ""
  if self._name then
    newName = self._name
    self._name = nil
  elseif self._wtName then
    newName = self._wtName:GetText()
  end
  local result, validName = NameValidationLogic.CheckPlayerNameValid(tostring(newName))
  validName = validName or ""
  self._wtName:SetText(validName)
  self._newName = validName
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnCloseBtnClicked]
SystemSettingCrosshairSaveWindow.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 155-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnConfirmBtnClicked]
SystemSettingCrosshairSaveWindow.OnConfirmBtnClicked = function(self)
  if self._uploadCount and self._uploadCount > 0 then
    return
  end
  if self._wtName then
    self._newName = tostring(self._wtName:GetText())
  end
  if self._checkOnSubmit then
    local result, validName = NameValidationLogic.CheckPlayerNameValid(tostring(self._newName))
    if not validName then
      Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.HDSetting.CloudSettingTxt.NameFail)
      self:_OnNameConfirmed()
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
        self:_OnNameConfirmed(self._crosshairName)
      else
        self:_OnNameConfirmed(self._newName)
      end
      if not self._bCreate and self._oldName == self._newName then
        Facade.UIManager:CloseUI(self)
      end
      return
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.SchemeNameCannotBeEmpty)
  end
  self:_OnNameConfirmed()
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 195-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnNameConfirmed]
SystemSettingCrosshairSaveWindow.OnNameConfirmed = function(self, name)
  loginfo("[SystemSettingCrosshairManageWindow._OnNameConfirmed] newName", newName)
  if name then
    if name ~= self._wtCrosshairSlots[self._currentSelectSlot].cloudName then
      CloudSettingCoreLogic.SetName(CrosshairSettingDefine, self._currentSelectSlot, name, false, true)
      CloudSettingCoreLogic.UpdateSaveTime(CrosshairSettingDefine, self._currentSelectSlot)
      CrosshairSettingDefine.OnSlotChanged()
    else
      CloudSettingCoreLogic.OverWrite(CrosshairSettingDefine, self._currentSelectSlot)
      CloudSettingCoreLogic.UpdateSaveTime(CrosshairSettingDefine, self._currentSelectSlot)
      CrosshairSettingDefine.OnSlotChanged()
    end
  end
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:OnNavBack]
SystemSettingCrosshairSaveWindow.OnNavBack = function(self)
  return false
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:OnClose]
SystemSettingCrosshairSaveWindow.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 219-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_OnUploadStateChanged]
SystemSettingCrosshairSaveWindow.OnUploadStateChanged = function(self, state)
  if not self._bChecking then
    return
  end
  if state == "start" then
    if not self._uploadCount then
      self._uploadCount = 0
    end
    self._uploadCount = self._uploadCount + 1
    loginfo("[SystemSettingCrosshairSaveWindow]Start _uploadCount", self._uploadCount)
  elseif state == "success" and self._uploadCount > 0 then
    self._uploadCount = self._uploadCount - 1
    if self._uploadCount == 0 then
      if self._bCreate then
        CrosshairSettingLogicHD.OnNewSlotCreated()
      end
      Facade.UIManager:CloseUI(self)
    end
    loginfo("[SystemSettingCrosshairSaveWindow]Success _uploadCount", self._uploadCount)
  elseif state == "fail" then
    self._bChecking = false
    self._uploadCount = 0
    loginfo("[SystemSettingCrosshairSaveWindow]Fail _uploadCount", self._uploadCount)
  end
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 247-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_InitGamepadInputs]
SystemSettingCrosshairSaveWindow.InitGamepadInputs = function(self)
  if not self._navGroup then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self, self, "Hittest")
    if self._navGroup then
      self._navGroup:AddNavWidgetToArray(self._wtNewNameInput)
      self._navGroup:MarkIsStackControlGroup()
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroup)
  end
end

-- Original source @SystemSettingCrosshairSaveWindow.lua, lines 258-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingCrosshairSaveWindow][string:_DisableGamepadInputs]
SystemSettingCrosshairSaveWindow.DisableGamepadInputs = function(self)
  if self._navGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
end

return SystemSettingCrosshairSaveWindow
