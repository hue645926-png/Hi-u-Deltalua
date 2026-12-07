-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>
-- Debug sources: @DisplayInputPreset_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplayInputPreset_Gamep_truncated = {}

-- Original source @DisplayInputPreset_Gamepad.lua, lines 21-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:Ctor]
DisplayInputPreset_Gamep_truncated.Ctor = function(self)
  self.DisplayItems = {}
  self.BottomTabIndexToGrouping = {}
  self.BottomTabIndexToGrouping[0] = EDFMInputSceneType.Foot
  self.BottomTabIndexToGrouping[1] = EDFMInputSceneType.Vehicle
  self.BottomTabIndexToGrouping[2] = EDFMInputSceneType.Helicopter
  self.BottomTabIndexToGrouping[3] = EDFMInputSceneType.Jet
  self.TitleListTxt = {}
  self.TitleListTxt[0] = SettingConfig.Loc.HDSetting.GamepadIMCBaseInputTxt
  self.TitleListTxt[1] = SettingConfig.Loc.HDSetting.GamepadIMCVehicleInputTxt
  self.TitleListTxt[2] = SettingConfig.Loc.HDSetting.GamepadIMCHelicopterInputTxt
  self.TitleListTxt[3] = SettingConfig.Loc.HDSetting.GamepadIMCJetInputTxt
  self.ActivatedBottomTabIndex = 0
  self:_BindWidget()
  self._TabRange = {0, 0}
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 43-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:_BindWidget]
DisplayInputPreset_Gamep_truncated.BindWidget = function(self)
  self._wtTitleText = self:Wnd("_wtTitleText", UIWidgetBase)
  self._wtDescText = self:Wnd("_wtDescText", UIWidgetBase)
  self._wtPrevTabBtn = self:Wnd("_wtPrevTabBtn", UIWidgetBase)
  self._wtNextTabBtn = self:Wnd("_wtNextTabBtn", UIWidgetBase)
  self._wtTabKeyIcon = self:Wnd("_wtTabKeyIcon", UIWidgetBase)
  self._wtTabKeyIcon:InitByKeyNames({
    "Gamepad_RightX"
  }, 0)
  self._wtTabPanel = self:Wnd("_wtTabPanel", UIWidgetBase)
  self._wtTabName = self:Wnd("_wtTabName", UIWidgetBase)
  self._wtKeyPanel = self:Wnd("_wtKeyPanel", UIWidgetBase)
  self._wtHighlightPanel = self:Wnd("_wtHighlightPanel", UIWidgetBase)
  local staticChild = self._wtHighlightPanel:GetChildAt(0)
  if staticChild then
    staticChild:RemoveFromParent()
  end
  self._wtCombKeyItemContainer = self:Wnd("_wtCombKeyItemContainer", UIWidgetBase)
  local displayItemNames = self:GetAllDisplayItemNames()
  for index, itemName in ipairs(displayItemNames) do
    local item = self:Wnd(itemName, DisplayInputPresetItem)
    if item then
      table.insert(self.DisplayItems, item)
    end
  end
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 74-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:OnOpen]
DisplayInputPreset_Gamep_truncated.OnOpen = function(self)
  local gameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
  local InputPresetRows = gameplayInputManager:GetAllInputPresetRows()
  self.DropDownLocs = {}
  for PresetType, PresetData in pairs(InputPresetRows) do
    table.insert(self.DropDownLocs, PresetData.DisplayName)
  end
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 83-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:OnShow]
DisplayInputPreset_Gamep_truncated.OnShow = function(self)
  self:ActivateBottomTabByIndex(self.ActivatedBottomTabIndex)
  self:TryCreateHighlightUI()
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:OnHide]
DisplayInputPreset_Gamep_truncated.OnHide = function(self)
  self:RemoveInputBindings()
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:_SwitchBottomTabToPrevious]
DisplayInputPreset_Gamep_truncated.SwitchBottomTabToPrevious = function(self)
  self:ActivateBottomTabByIndex(self.ActivatedBottomTabIndex - 1)
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:_SwitchBottomTabToNext]
DisplayInputPreset_Gamep_truncated.SwitchBottomTabToNext = function(self)
  self:ActivateBottomTabByIndex(self.ActivatedBottomTabIndex + 1)
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 105-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:SetTabRange]
DisplayInputPreset_Gamep_truncated.SetTabRange = function(self, min, max)
  self._TabRange = {min, max}
  if self._TabRange[2] > self._TabRange[1] then
    self._wtTabPanel:SelfHitTestInvisible()
    if not self._BottomTabPreviousHandle then
      self._BottomTabPreviousHandle = self:AddInputActionBinding("SetUp_DisplayInputPreset_Previous", EInputEvent.IE_Pressed, self._SwitchBottomTabToPrevious, self, EDisplayInputActionPriority.UI_Stack)
    end
    if not self._BottomTabNextHandle then
      self._BottomTabNextHandle = self:AddInputActionBinding("SetUp_DisplayInputPreset_Next", EInputEvent.IE_Pressed, self._SwitchBottomTabToNext, self, EDisplayInputActionPriority.UI_Stack)
    end
    self._wtPrevTabBtn:RemoveEvent("OnClicked")
    self._wtNextTabBtn:RemoveEvent("OnClicked")
    self._wtPrevTabBtn:Event("OnClicked", self._SwitchBottomTabToPrevious, self)
    self._wtNextTabBtn:Event("OnClicked", self._SwitchBottomTabToNext, self)
  else
    self._wtTabPanel:Collapsed()
  end
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 130-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:TryCreateHighlightUI]
DisplayInputPreset_Gamep_truncated.TryCreateHighlightUI = function(self)
  local curGamepadType = UGPInputHelper.GetCurrentGamepadInputTypeOrDefault(GetGameInstance())
  if self._LastGamepadType ~= curGamepadType then
    if self._LastGamepadType then
      Facade.UIManager:RemoveSubUIByParent(self, self._wtHighlightPanel)
      self._hightlightUI = nil
    end
    self._LastGamepadType = curGamepadType
    local typeToCreate
    if curGamepadType == EGPGamepadInputType.XBox360 then
      typeToCreate = UIName2ID.DiplayInputPresetHighlight_XBox
    else
      typeToCreate = UIName2ID.DiplayInputPresetHighlight_Sony
    end
    local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, typeToCreate, self._wtHighlightPanel)
    self._hightlightUI = getfromweak(weakUIIns)
    self._hightlightUI:HideAllHighlights()
  end
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 151-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:ShowHighlights]
DisplayInputPreset_Gamep_truncated.ShowHighlights = function(self, inputTrigger)
  if self._hightlightUI then
    self._hightlightUI:ShowHighlights(inputTrigger)
  end
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:GetLastActivetedBottomTabIndex]
DisplayInputPreset_Gamep_truncated.GetLastActivetedBottomTabIndex = function(self)
  return self.ActivatedBottomTabIndex
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 161-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:ActivateBottomTabByIndex]
DisplayInputPreset_Gamep_truncated.ActivateBottomTabByIndex = function(self, bottomTabIndex, presetType)
  bottomTabIndex = math.clamp(bottomTabIndex, self._TabRange[1], self._TabRange[2])
  local funcGrouping = self.BottomTabIndexToGrouping[bottomTabIndex]
  if not funcGrouping then
    return
  end
  self.ActivatedBottomTabIndex = bottomTabIndex
  for index, item in ipairs(self.DisplayItems) do
    item:InitItem(self)
  end
  if self._wtCombKeyItemContainer then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtCombKeyItemContainer)
  end
  local gameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
  if presetType then
    self._wtDescText:SetText(Module.SystemSetting.Config.Loc.HDSetting.GamepadPresetHighlightDesc)
    local rows = gameplayInputManager:GetDefaultInputMappingRowsBySceneAndPresetType(funcGrouping, presetType, self.inputPanel.__cppinst.KeyFunctionTypeListInThisPanel)
    local diff = gameplayInputManager:DiffCurKeyBindingsAgainstPreset(funcGrouping, presetType, self.inputPanel.__cppinst.KeyFunctionTypeListInThisPanel, {
      "Gamepad_Reload"
    })
    for index, row in ipairs(rows) do
      self:InitItemByDefaultRow(row, diff)
    end
  else
    self._wtDescText:SetText("")
    local inputTriggerList = gameplayInputManager:GetInputTriggersBySceneType(funcGrouping, self.inputPanel.__cppinst.KeyFunctionTypeListInThisPanel)
    for index, inputTrigger in ipairs(inputTriggerList) do
      self:InitItemByInputTrigger(inputTrigger)
    end
  end
  local titleTxt
  if not presetType then
    presetType = gameplayInputManager.KeyRebindingSaveGame.MapSceneType2SelectedInputPresetType:Get(funcGrouping)
    if gameplayInputManager:HasKeyRebindings(funcGrouping) and gameplayInputManager:IsEnableForKeyRebindings(funcGrouping) then
      presetType = EDFMGamepadPresetType.Custom
      titleTxt = Module.SystemSetting.Config.Loc.HDSettingTab.InputSettingControl_CustomInputPresetTxt_Gamepad
    end
  end
  if presetType and not titleTxt then
    titleTxt = self.DropDownLocs[presetType]
  end
  if self._wtTitleText and titleTxt then
    self._wtTitleText:SetText(titleTxt)
  end
  local tabTxt = self.TitleListTxt[bottomTabIndex]
  if self._wtTabName and tabTxt then
    self._wtTabName:SetText(tabTxt)
  end
  self:UpdateBottomTabStyleByIndex(bottomTabIndex)
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 230-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:SetTextOnly]
DisplayInputPreset_Gamep_truncated.SetTextOnly = function(self, bOnly, title, desc)
  if bOnly then
    self._wtTitleText:SetText(title)
    self._wtDescText:SetText(desc)
    self._wtKeyPanel:Collapsed()
    self._wtTabPanel:Collapsed()
  else
    self._wtKeyPanel:SelfHitTestInvisible()
    self._wtTabPanel:SelfHitTestInvisible()
  end
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 245-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:InitItemByInputTrigger]
DisplayInputPreset_Gamep_truncated.InitItemByInputTrigger = function(self, inputTrigger)
  local key1 = inputTrigger:GetKey1()
  local key2 = inputTrigger:GetKey2()
  if key2.KeyName == "None" then
    for index, item in ipairs(self.DisplayItems) do
      if item:IsDisplayKeyNameMatch(key1.KeyName) then
        item:DisplayInput(inputTrigger)
        break
      end
    end
  elseif self._wtCombKeyItemContainer then
    local inputMappingRow = inputTrigger:GetDefaultInputMappingData()
    local actionOrAxisName = inputMappingRow.ActionOrAxisName
    if table.contains(_comboDisplayList, actionOrAxisName) then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.DisplayInputPresetItem_Gamepad, self._wtCombKeyItemContainer)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:DisplayInput(inputTrigger)
      end
    end
  end
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 272-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:InitItemByDefaultRow]
DisplayInputPreset_Gamep_truncated.InitItemByDefaultRow = function(self, defaultRow, diff)
  local key1 = defaultRow.Key1
  local key2 = defaultRow.Key2
  if key2.KeyName == "None" then
    for index, item in ipairs(self.DisplayItems) do
      if item:IsDisplayKeyNameMatch(key1.KeyName) then
        item:DisplayInputByMappingRow(defaultRow, diff:Get(key1.KeyName))
        break
      end
    end
  elseif self._wtCombKeyItemContainer then
    local actionOrAxisName = defaultRow.ActionOrAxisName
    if table.contains(_comboDisplayList, actionOrAxisName) then
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.DisplayInputPresetItem_Gamepad, self._wtCombKeyItemContainer)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:DisplayInputByMappingRow(defaultRow)
      end
    end
  end
end

-- Original source @DisplayInputPreset_Gamepad.lua, lines 297-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.DisplayInputPreset_Gamep<truncated>][string:RemoveInputBindings]
DisplayInputPreset_Gamep_truncated.RemoveInputBindings = function(self)
  if self._BottomTabPreviousHandle then
    self:RemoveInputActionBinding(self._BottomTabPreviousHandle)
    self._BottomTabPreviousHandle = nil
  end
  if self._BottomTabNextHandle then
    self:RemoveInputActionBinding(self._BottomTabNextHandle)
    self._BottomTabNextHandle = nil
  end
end

return DisplayInputPreset_Gamep_truncated
