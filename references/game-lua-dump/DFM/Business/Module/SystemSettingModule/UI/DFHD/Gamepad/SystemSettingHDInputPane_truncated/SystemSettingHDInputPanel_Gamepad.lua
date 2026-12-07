-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>
-- Debug sources: @SystemSettingHDInputPanel_Gamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDInputPane_truncated = {}

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 32-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:Ctor]
SystemSettingHDInputPane_truncated.Ctor = function(self)
  loginfo("[george]<InputPanel_Gamepad> Ctor()")
  self:_BindWidget()
  self.BottomBarState = {
    Common = 1,
    Hovering = 2,
    Selecting = 3,
    Quit = 4
  }
  self._SubUIIDlist = {}
  self._NavGroups = {}
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 48-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_BindWidget]
SystemSettingHDInputPane_truncated.BindWidget = function(self)
  self._wtPresetTitle = self:Wnd("_wtPresetTitle", UIWidgetBase)
  self._wtScrollBox = self:Wnd("InputPanelScrollBox", UIWidgetBase)
  self._wtFunctionGroupList = self:Wnd("FunctionGroupList", UIWidgetBase)
  self._wtFunctionKeyPoolList = self:Wnd("FunctionKeyPoolList", UIWidgetBase)
  self._wtTipsBar = self:Wnd("_wtKeyRebindingTips", KeyRebindingTips_Gamepad)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtDisplayInputPreset = self:Wnd("_wtDisplayInputPreset", UIWidgetBase)
  self._wtDisplayInputPreset.inputPanel = self
  self._wtItemForFootInputPreset = self:Wnd("_wtItemForFootInputPreset", DisplayInputPresetDropDownItem_Gamepad)
  self._wtItemForVehicleInputPreset = self:Wnd("_wtItemForVehicleInputPreset", DisplayInputPresetDropDownItem_Gamepad)
  self._wtItemForHelicopterInputPreset = self:Wnd("_wtItemForHelicopterInputPreset", DisplayInputPresetDropDownItem_Gamepad)
  self._wtItemForJetInputPreset = self:Wnd("_wtItemForJetInputPreset", DisplayInputPresetDropDownItem_Gamepad)
  self._wtImage_Gamepad_PS5 = self._wtDisplayInputPreset:Wnd("Image_Gamepad_PS5", UIImage)
  self._wtImage_Gamepad_Xbox = self._wtDisplayInputPreset:Wnd("Image_Gamepad", UIImage)
  self._wtItem_SpecialLeft = self._wtDisplayInputPreset:Wnd("_wtItem_SpecialLeft", UIWidgetBase)
  self._wtItem_LeftTrigger = self._wtDisplayInputPreset:Wnd("_wtItem_LeftTrigger", UIWidgetBase)
  self._wtItem_LeftShoulder = self._wtDisplayInputPreset:Wnd("_wtItem_LeftShoulder", UIWidgetBase)
  self._wtItem_LS = self._wtDisplayInputPreset:Wnd("_wtItem_LS", UIWidgetBase)
  self._wtItem_LeftThumbstickBtn = self._wtDisplayInputPreset:Wnd("_wtItem_LeftThumbstickBtn", UIWidgetBase)
  self._wtItem_DpadLeft = self._wtDisplayInputPreset:Wnd("_wtItem_DpadLeft", UIWidgetBase)
  self._wtItem_DpadUp = self._wtDisplayInputPreset:Wnd("_wtItem_DpadUp", UIWidgetBase)
  self._wtItem_DpadRight = self._wtDisplayInputPreset:Wnd("_wtItem_DpadRight", UIWidgetBase)
  self._wtItem_DpadDown = self._wtDisplayInputPreset:Wnd("_wtItem_DpadDown", UIWidgetBase)
  self._wtItem_SpecialRight = self._wtDisplayInputPreset:Wnd("_wtItem_SpecialRight", UIWidgetBase)
  self._wtItem_RightTrigger = self._wtDisplayInputPreset:Wnd("_wtItem_RightTrigger", UIWidgetBase)
  self._wtItem_RightShoulder = self._wtDisplayInputPreset:Wnd("_wtItem_RightShoulder", UIWidgetBase)
  self._wtItem_FaceBtnLeft = self._wtDisplayInputPreset:Wnd("_wtItem_FaceBtnLeft", UIWidgetBase)
  self._wtItem_FaceBtnTop = self._wtDisplayInputPreset:Wnd("_wtItem_FaceBtnTop", UIWidgetBase)
  self._wtItem_FaceBtnRight = self._wtDisplayInputPreset:Wnd("_wtItem_FaceBtnRight", UIWidgetBase)
  self._wtItem_FaceBtnBottom = self._wtDisplayInputPreset:Wnd("_wtItem_FaceBtnBottom", UIWidgetBase)
  self._wtItem_RightThumbstickBtn = self._wtDisplayInputPreset:Wnd("_wtItem_RightThumbstickBtn", UIWidgetBase)
  self._wtItem_RS = self._wtDisplayInputPreset:Wnd("_wtItem_RS", UIWidgetBase)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 90-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_BindEvent]
SystemSettingHDInputPane_truncated.BindEvent = function(self)
  self._wtItemForFootInputPreset:BindEventOnOptionChanged(self, self._OnClickDropDownItemBox)
  self._wtItemForVehicleInputPreset:BindEventOnOptionChanged(self, self._OnClickDropDownItemBox)
  self._wtItemForHelicopterInputPreset:BindEventOnOptionChanged(self, self._OnClickDropDownItemBox)
  self._wtItemForJetInputPreset:BindEventOnOptionChanged(self, self._OnClickDropDownItemBox)
  self._wtItemForFootInputPreset:BindEventOnMenuOpenChanged(self, self._OnDropDownMenuOpenChanged)
  self._wtItemForVehicleInputPreset:BindEventOnMenuOpenChanged(self, self._OnDropDownMenuOpenChanged)
  self._wtItemForHelicopterInputPreset:BindEventOnMenuOpenChanged(self, self._OnDropDownMenuOpenChanged)
  self._wtItemForJetInputPreset:BindEventOnMenuOpenChanged(self, self._OnDropDownMenuOpenChanged)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 102-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:OnOpen]
SystemSettingHDInputPane_truncated.OnOpen = function(self)
  self.GameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
  self:_BindEvent()
  GameplayInputManager.NotifyKeyRebindingApplied:Add(self._OnKeyRebindingApplied, self)
  self.NotifyKeySelectingState:Bind(self._HandleKeySelectingState, self)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 111-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:OnShow]
SystemSettingHDInputPane_truncated.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
  self:HideTipsBar()
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.InputSetting_Gamepad then
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
    self:SwitchBottomBarState(self.BottomBarState.Common)
  end
  self:InitDropDownItemForInputPreset()
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtHoveringDropDownChangedHD, self.OnHoveringDropDownChangedHD, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingPanelClosed, self._OnCloudWindowClosed, self)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 132-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:OnHideBegin]
SystemSettingHDInputPane_truncated.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtHoveringDropDownChangedHD, self)
  self:RemoveLuaEvent(Module.SystemSetting.Config.Event.evtCloudSettingPanelClosed, self)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 138-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:OnHide]
SystemSettingHDInputPane_truncated.OnHide = function(self)
  self:SwitchBottomBarState(self.BottomBarState.Quit)
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
  self:SaveAppliedKeyRebindings()
  self:_RemoveNavGroup()
  self._SubUIIDlist = {}
  Facade.UIManager:RemoveSubUIByParent(self.SettingMainView, self._wtFunctionGroupList)
  Module.SystemSetting.Config.Event.evtCloudSettingGamepadKeySettingChanged:Invoke()
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 154-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:OnClose]
SystemSettingHDInputPane_truncated.OnClose = function(self)
  GameplayInputManager.NotifyKeyRebindingApplied:Remove(self._OnKeyRebindingApplied, self)
  self:SaveAppliedKeyRebindings()
  self:_RemoveNavGroup()
  self._SubUIIDlist = {}
  Facade.UIManager:RemoveSubUIByParent(self.SettingMainView, self._wtFunctionGroupList)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 163-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:InitFunctionGroupList]
SystemSettingHDInputPane_truncated.InitFunctionGroupList = function(self)
  loginfo("[george]<InputPanel_Gamepad> InitFunctionGroupList()")
  self.KeyFunctionTypeDataTable = setdefault(self.KeyFunctionTypeDataTable, Facade.TableManager:GetTable("KeyMappings/Gamepad/KeyFunctionType_Gamepad"))
  for i = 1, #self.__cppinst.KeyFunctionTypeListInThisPanel do
    for k, v in pairs(self.KeyFunctionTypeDataTable) do
      if not v.bHide and self.__cppinst.KeyFunctionTypeListInThisPanel[i] == v.keyFunctionType then
        local functionType = v.keyFunctionType
        local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self.SettingMainView, UIName2ID.InputKeyFunctionGroup_Gamepad, self._wtFunctionGroupList)
        local uiIns = getfromweak(weakUIIns)
        if uiIns then
          uiIns:InitFunctionGroup(functionType, i, self)
        end
        self._SubUIIDlist[functionType] = instanceID
        break
      end
    end
  end
  self:_RemoveNavGroup()
  self:_RegisterNavGroup()
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 191-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:UpdateFunctionGroupList]
SystemSettingHDInputPane_truncated.UpdateFunctionGroupList = function(self)
  loginfo("SystemSettingHDInputPanel_Gamepad:UpdateFunctionGroupList()")
  for functionType, groupInsID in pairs(self._SubUIIDlist) do
    local weakUIIns, instanceID = Facade.UIManager:GetSubUI(self.SettingMainView, UIName2ID.InputKeyFunctionGroup_Gamepad, groupInsID)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:UpdateFunctionGroup()
    end
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 202-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnClickAnyKeyButton]
SystemSettingHDInputPane_truncated.OnClickAnyKeyButton = function(self, functionKeyItem, keyBtn)
  if self.__cppinst.bJustPressedCursurMouseButtonInSelectingKey then
    return false
  end
  self.SelectingRowKeyBtn = keyBtn
  self:CancelKeySelecting()
  self:StartKeySelecting(functionKeyItem._inputTrigger)
  self._wtScrollBox:SetConsumeMouseWheel(EConsumeMouseWheel.Never)
  self._wtScrollBox:SetWheelScrollMultiplier(0)
  self:SwitchBottomBarState(self.BottomBarState.Selecting)
  self:HideTipsBar()
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoNav_KeyRebinding, self)
  return true
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 223-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_HandleKeySelectingState]
SystemSettingHDInputPane_truncated.HandleKeySelectingState = function(self, state)
  logerror("SystemSettingHDInputPanel_Gamepad:_HandleKeySelectingState, state: " .. state)

  local function FuncClear()
    self._wtScrollBox:SetConsumeMouseWheel(EConsumeMouseWheel.WhenScrollingPossible)
    Timer.DelayCall(2, function()
      self._wtScrollBox:SetWheelScrollMultiplier(1)
    end)
    self:SwitchBottomBarState(self.BottomBarState.Common)
    self:UpdateFunctionGroupList()
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self:InitDropDownItemForInputPreset()
    self._wtDisplayInputPreset:ActivateBottomTabByIndex(self._wtDisplayInputPreset.ActivatedBottomTabIndex)
  end

  if state == -3 then
    local KeyIconRichTxt = ""
    local Keys = self.__cppinst.SelectingDownKeys
    if Keys ~= nil then
      for index, value in ipairs(Keys) do
        local KeyName = Keys[index]:GetFName()
        local Postfix = ""
        if IsPS5Family() or WidgetUtil.GetCurrentGamepadInputType() == EGPGamepadInputType.Sony then
          Postfix = "_Sony"
        end
        KeyIconRichTxt = KeyIconRichTxt .. "<dfmrichtext type=\"img\" id=\"KeyIcon_" .. KeyName .. Postfix .. "\"/>"
        if index < #Keys then
          KeyIconRichTxt = KeyIconRichTxt .. "<dfmrichtext type=\"img\" id=\"KeyIcon_Padding\"/>"
        end
      end
      local ConfirmWindowTxt = string.format(Module.SystemSetting.Config.Loc.HDSetting.ToggleAimingBoundTxt, KeyIconRichTxt)
      Module.CommonTips:ShowConfirmWindowWithSingleBtnAlwaysCallback(ConfirmWindowTxt, FuncClear, Module.SystemSetting.Config.Loc.HDSetting.ReturnTxt)
    else
      logerror("SystemSettingHDInputPanel_Gamepad:_HandleKeySelectingState, SelectingDownKeys nil")
      FuncClear()
    end
  else
    FuncClear()
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 272-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnHoverAnyKeyButton]
SystemSettingHDInputPane_truncated.OnHoverAnyKeyButton = function(self, functionKeyItem, keyBtn)
  if self:IsSelectingKey() then
    return
  end
  self:SetCppValue("bIsHoveringKey", true)
  self:SetCppValue("HoveringInputTrigger", functionKeyItem._inputTrigger)
  self.HoveringRowFunctionKeyItem = functionKeyItem
  self.HoveringRowKeyBtn = keyBtn
  if self.HoveringRowKeyBtn.KeyName ~= "None" then
    self:SwitchBottomBarState(self.BottomBarState.Hovering)
  end
  self._wtDisplayInputPreset:ShowHighlights(functionKeyItem._inputTrigger)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 290-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnUnhoverAnyKeyButton]
SystemSettingHDInputPane_truncated.OnUnhoverAnyKeyButton = function(self, functionKeyItem, keyBtn)
  if self:IsSelectingKey() then
    return
  end
  self:SetCppValue("bIsHoveringKey", false)
  self:SetCppValue("HoveringInputTrigger", nil)
  self:SwitchBottomBarState(self.BottomBarState.Common)
  self._wtDisplayInputPreset:ShowHighlights(nil)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 304-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnKeyRebindingApplied]
SystemSettingHDInputPane_truncated.OnKeyRebindingApplied = function(self, RebindInputTriggers, SwapInputTriggers)
  if RebindInputTriggers:Num() > 0 and SwapInputTriggers:Num() > 0 and self.SelectingInputTrigger then
    local selectingItemFunctionName = GameplayInputManager:GetInputMappingRowDisplayName(self.SelectingInputTrigger:GetDefaultInputMappingData())
    local RebindInputTrigger = RebindInputTriggers:Get(RebindInputTriggers:Num() - 1)
    local SwapInputTrigger = SwapInputTriggers:Get(SwapInputTriggers:Num() - 1)
    local SwapSettingTableRow = SwapInputTrigger:GetDefaultInputMappingData()
    local SwapSettingTableRowFunctionName = GameplayInputManager:GetInputMappingRowDisplayName(SwapSettingTableRow)
    local tipsContent = string.format(Module.SystemSetting.Config.Loc.HDSetting.KeyBindChangeTxt, SwapSettingTableRowFunctionName, selectingItemFunctionName)
    self:ShowTipsBar(RebindInputTrigger, tipsContent)
  end
  self:UpdateFunctionGroupList()
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 321-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:SwitchBottomBarState]
SystemSettingHDInputPane_truncated.SwitchBottomBarState = function(self, state)
  if self.curBottomBarState == state then
    return
  end
  self.curBottomBarState = state
  if state == self.BottomBarState.Common or state == self.BottomBarState.Hovering then
    local globalList = Module.SystemSetting.Field:GetGlobalSummaryList()
    local list = {
      {
        actionName = "Bind",
        func = nil,
        caller = self
      },
      {
        actionName = "Unbind",
        func = self._OnUnbindHoveringKey,
        caller = self
      },
      {
        actionName = "Reset",
        func = self._OnClickResetBtn,
        caller = self
      }
    }
    for _, v in ipairs(globalList) do
      table.insert(list, v)
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(list, false)
  elseif state == self.BottomBarState.Selecting then
    Module.CommonBar:SetBottomBarTempInputSummaryList({
      {
        actionName = "CancelBind",
        func = self._OnCancelBind,
        caller = self
      }
    }, true, true)
  end
  if state == self.BottomBarState.Quit then
    Module.CommonBar:RecoverBottomBarInputSummaryList()
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 349-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnUnbindHoveringKey]
SystemSettingHDInputPane_truncated.OnUnbindHoveringKey = function(self)
  self.__cppinst:UnbindHoveringKey()
  self:HideTipsBar()
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 355-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnClickResetBtn]
SystemSettingHDInputPane_truncated.OnClickResetBtn = function(self)
  local function fReset()
    self:HideTipsBar()
    
    self:ResetKeyRebindings()
    if self._curPanelType == ESystemSettingHDInputPanel_Gamepad.CCC then
      self.GameplayInputManager:SetInputPreset(EDFMInputSceneType.Foot, EDFMGamepadPresetType.Default)
    elseif self._curPanelType == ESystemSettingHDInputPanel_Gamepad.Vehicle then
      self.GameplayInputManager:SetInputPreset(EDFMInputSceneType.Vehicle, EDFMGamepadPresetType.Default)
      self.GameplayInputManager:SetInputPreset(EDFMInputSceneType.Helicopter, EDFMGamepadPresetType.Default)
      self.GameplayInputManager:SetInputPreset(EDFMInputSceneType.Jet, EDFMGamepadPresetType.Default)
    end
    self:InitDropDownItemForInputPreset()
    self.GameplayInputManager:ApplyInputSettings()
    Facade.UIManager:RemoveSubUIByParent(self.SettingMainView, self._wtFunctionGroupList)
    self:InitFunctionGroupList()
    Module.SystemSetting.Config.Event.evtCloudSettingGamepadKeySettingChanged:Invoke()
  end

  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(self.resetContentTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 386-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnCancelBind]
SystemSettingHDInputPane_truncated.OnCancelBind = function(self)
  self:CancelKeySelecting()
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 390-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:ShowTipsBar]
SystemSettingHDInputPane_truncated.ShowTipsBar = function(self, RebindInputTrigger, tipsContent)
  self._wtTipsBar:InitTips(RebindInputTrigger, tipsContent)
  self._wtTipsBar:Show(true, true)
  local tipsShowSeconds = 5
  self._TipsTimerHandle = Timer.DelayCall(tipsShowSeconds, self._OnTipsBarTimeUp, self)
  self._revokeInputHandle = self:AddInputActionBinding("RevokeBind", EInputEvent.IE_Pressed, self._OnRevokeBtnClick, self, EDisplayInputActionPriority.UI_Tip)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 400-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:HideTipsBar]
SystemSettingHDInputPane_truncated.HideTipsBar = function(self)
  self._wtTipsBar:Hide(true, true)
  if isvalid(self._TipsTimerHandle) then
    Timer.CancelDelay(self._TipsTimerHandle)
    self._TipsTimerHandle = nil
  end
  if self._revokeInputHandle then
    self:RemoveInputActionBinding(self._revokeInputHandle)
    self._revokeInputHandle = nil
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 414-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnTipsBarTimeUp]
SystemSettingHDInputPane_truncated.OnTipsBarTimeUp = function(self)
  self:HideTipsBar()
  self:SaveAppliedKeyRebindings()
  self:InitDropDownItemForInputPreset()
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 423-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnRevokeBtnClick]
SystemSettingHDInputPane_truncated.OnRevokeBtnClick = function(self)
  self:HideTipsBar()
  self:RevokeKeyRebinding()
  self:SaveAppliedKeyRebindings()
  self:UpdateFunctionGroupList()
  self:InitDropDownItemForInputPreset()
  self._wtDisplayInputPreset:ActivateBottomTabByIndex(self._wtDisplayInputPreset.ActivatedBottomTabIndex)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 437-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_NotifySubTabType]
SystemSettingHDInputPane_truncated.NotifySubTabType = function(self, inSettingMainView, inType)
  self:SaveAppliedKeyRebindings()
  self.SettingMainView = inSettingMainView
  self._wtItemForFootInputPreset:Collapsed()
  self._wtItemForVehicleInputPreset:Collapsed()
  self._wtItemForHelicopterInputPreset:Collapsed()
  self._wtItemForJetInputPreset:Collapsed()
  if inType == ESystemSettingHDInputPanel_Gamepad.CCC then
    self.resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetInput3CTxt
    self.__cppinst.KeyFunctionTypeListInThisPanel = {1, 2}
    self._wtItemForFootInputPreset:SelfHitTestInvisible()
    self._wtDisplayInputPreset:Show()
    self._wtDisplayInputPreset:SetTextOnly(false)
    self._wtDisplayInputPreset:SetTabRange(0, 0)
    self._wtDisplayInputPreset:ActivateBottomTabByIndex(0)
    self._wtPresetTitle:SelfHitTestInvisible()
  elseif inType == ESystemSettingHDInputPanel_Gamepad.Aiming then
    self.resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetInputAimingTxt
    self.__cppinst.KeyFunctionTypeListInThisPanel = {3}
    self._wtDisplayInputPreset:Show()
    self._wtDisplayInputPreset:SetTextOnly(true, Module.SystemSetting.Config.Loc.HDSetting.GamepadPresetAnimTitle, Module.SystemSetting.Config.Loc.HDSetting.GamepadPresetAnimDesc)
    self._wtPresetTitle:Collapsed()
  elseif inType == ESystemSettingHDInputPanel_Gamepad.Vehicle then
    self.resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetInputVehicleTxt
    self.__cppinst.KeyFunctionTypeListInThisPanel = {
      4,
      7,
      8
    }
    self._wtItemForVehicleInputPreset:SelfHitTestInvisible()
    self._wtItemForHelicopterInputPreset:SelfHitTestInvisible()
    self._wtItemForJetInputPreset:SelfHitTestInvisible()
    self._wtDisplayInputPreset:Show()
    self._wtDisplayInputPreset:SetTextOnly(false)
    self._wtDisplayInputPreset:SetTabRange(1, 3)
    self._wtDisplayInputPreset:ActivateBottomTabByIndex(1)
    self._wtPresetTitle:SelfHitTestInvisible()
  end
  self._wtScrollBox:JumpToOffset(0)
  self._curPanelType = inType
  self:InitFunctionGroupList()
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  Module.SystemSetting.Field.bIsGamepadSettingChanged = false
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 494-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_RegisterNavGroup]
SystemSettingHDInputPane_truncated.RegisterNavGroup = function(self)
  local defaultFocusGroup
  local wtScrollBox = self:Wnd("InputPanelScrollBox", UIWidgetBase)
  if wtScrollBox then
    local navGroup = WidgetUtil.RegisterNavigationGroup(wtScrollBox, self, "Hittest")
    if navGroup then
      navGroup:AddNavWidgetToArray(wtScrollBox)
      navGroup:SetScrollRecipient(wtScrollBox)
      table.insert(self._NavGroups, navGroup)
      defaultFocusGroup = navGroup
    end
  end
  for functionType, groupInsID in pairs(self._SubUIIDlist) do
    local navGroup
    local weakUIIns, instanceID = Facade.UIManager:GetSubUI(self.SettingMainView, UIName2ID.InputKeyFunctionGroup_Gamepad, groupInsID)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      navGroup = WidgetUtil.RegisterNavigationGroup(uiIns, self, "Hittest")
    end
    if navGroup then
      navGroup:AddNavWidgetToArray(uiIns)
      table.insert(self._NavGroups, navGroup)
      if functionType == 1 or functionType == 4 then
        defaultFocusGroup = navGroup
      end
    end
  end
  if defaultFocusGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(defaultFocusGroup)
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 531-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_RemoveNavGroup]
SystemSettingHDInputPane_truncated.RemoveNavGroup = function(self)
  self._NavGroups = {}
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 538-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:InitDropDownItemForInputPreset]
SystemSettingHDInputPane_truncated.InitDropDownItemForInputPreset = function(self)
  self.InputPresetRows = self.GameplayInputManager:GetAllInputPresetRows()
  self.AvailablePresetTypes = {}
  self.DropDownLocs = {}
  for PresetType, PresetData in pairs(self.InputPresetRows) do
    table.insert(self.AvailablePresetTypes, PresetType)
    table.insert(self.DropDownLocs, PresetData.DisplayName)
  end
  table.insert(self.AvailablePresetTypes, EDFMGamepadPresetType.Custom)
  local SceneNames = {
    [EDFMInputSceneType.Foot] = Module.SystemSetting.Config.Loc.HDSetting.GamepadIMCBaseInputTxt,
    [EDFMInputSceneType.Vehicle] = Module.SystemSetting.Config.Loc.HDSetting.GamepadIMCVehicleInputTxt,
    [EDFMInputSceneType.Helicopter] = Module.SystemSetting.Config.Loc.HDSetting.GamepadIMCHelicopterInputTxt,
    [EDFMInputSceneType.Jet] = Module.SystemSetting.Config.Loc.HDSetting.GamepadIMCJetInputTxt
  }
  for i = 0, EDFMInputSceneType.NumMax - 1 do
    local SceneType = i
    local IndexToPresetName = {}
    local ThisSceneDropDownLocs = {}
    for k, v in pairs(self.DropDownLocs) do
      ThisSceneDropDownLocs[k] = v
    end
    local DropDownActivatedIndex = 0
    local ActivatedPresetType = self.GameplayInputManager.KeyRebindingSaveGame.MapSceneType2SelectedInputPresetType:Get(SceneType)
    for j, PresetType in ipairs(self.AvailablePresetTypes) do
      table.insert(IndexToPresetName, PresetType)
      if PresetType == ActivatedPresetType then
        DropDownActivatedIndex = #IndexToPresetName - 1
      end
      if PresetType == EDFMGamepadPresetType.Custom then
      end
    end
    if self.GameplayInputManager:HasKeyRebindings(SceneType) then
      table.insert(ThisSceneDropDownLocs, Module.SystemSetting.Config.Loc.HDSettingTab.InputSettingControl_CustomInputPresetTxt_Gamepad)
      if self.GameplayInputManager:IsEnableForKeyRebindings(SceneType) then
        DropDownActivatedIndex = #IndexToPresetName - 1
      end
    end
    if SceneType == EDFMInputSceneType.Foot then
      self._wtItemForFootInputPreset:SetTitleText(SceneNames[SceneType])
      self._wtItemForFootInputPreset:InitDropDownBox(ThisSceneDropDownLocs, {}, DropDownActivatedIndex, self._wtDisplayInputPreset, self, self._OnPresetDropDownHovered, "FootInputPreset")
    elseif SceneType == EDFMInputSceneType.Vehicle then
      self._wtItemForVehicleInputPreset:SetTitleText(SceneNames[SceneType])
      self._wtItemForVehicleInputPreset:InitDropDownBox(ThisSceneDropDownLocs, {}, DropDownActivatedIndex, self._wtDisplayInputPreset, self, self._OnPresetDropDownHovered, "VehicleInputPreset")
    elseif SceneType == EDFMInputSceneType.Helicopter then
      self._wtItemForHelicopterInputPreset:SetTitleText(SceneNames[SceneType])
      self._wtItemForHelicopterInputPreset:InitDropDownBox(ThisSceneDropDownLocs, {}, DropDownActivatedIndex, self._wtDisplayInputPreset, self, self._OnPresetDropDownHovered, "HelicopterInputPreset")
    elseif SceneType == EDFMInputSceneType.Jet then
      self._wtItemForJetInputPreset:SetTitleText(SceneNames[SceneType])
      self._wtItemForJetInputPreset:InitDropDownBox(ThisSceneDropDownLocs, {}, DropDownActivatedIndex, self._wtDisplayInputPreset, self, self._OnPresetDropDownHovered, "JetInputPreset")
    end
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 601-643.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnClickDropDownItemBox]
SystemSettingHDInputPane_truncated.OnClickDropDownItemBox = function(self, itemIns, curIndex, lastIndex)
  local bIsInputPresetItem = true
  if itemIns == self._wtItemForFootInputPreset then
    local SelectedPresetType = self.AvailablePresetTypes[curIndex + 1]
    if SelectedPresetType then
      self.GameplayInputManager:SetInputPreset(EDFMInputSceneType.Foot, SelectedPresetType)
    end
  elseif itemIns == self._wtItemForVehicleInputPreset then
    local SelectedPresetType = self.AvailablePresetTypes[curIndex + 1]
    if SelectedPresetType then
      self.GameplayInputManager:SetInputPreset(EDFMInputSceneType.Vehicle, SelectedPresetType)
    end
  elseif itemIns == self._wtItemForHelicopterInputPreset then
    local SelectedPresetType = self.AvailablePresetTypes[curIndex + 1]
    if SelectedPresetType then
      self.GameplayInputManager:SetInputPreset(EDFMInputSceneType.Helicopter, SelectedPresetType)
    end
  elseif itemIns == self._wtItemForJetInputPreset then
    local SelectedPresetType = self.AvailablePresetTypes[curIndex + 1]
    if SelectedPresetType then
      self.GameplayInputManager:SetInputPreset(EDFMInputSceneType.Jet, SelectedPresetType)
    end
  else
    bIsInputPresetItem = false
  end
  if bIsInputPresetItem then
    self.GameplayInputManager:ApplyInputSettings()
    self:InitDropDownItemForInputPreset()
    self:_OnPresetDropDownHovered(itemIns)
    Module.SystemSetting.Config.Event.evtCloudSettingGamepadKeySettingChanged:Invoke()
    Facade.UIManager:RemoveSubUIByParent(self.SettingMainView, self._wtFunctionGroupList)
    self:InitFunctionGroupList()
    return
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 645-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnDropDownMenuOpenChanged]
SystemSettingHDInputPane_truncated.OnDropDownMenuOpenChanged = function(self, itemIns, bOpen)
  if bOpen then
    if itemIns == self._wtItemForFootInputPreset then
      self._openingSceneType = EDFMInputSceneType.Foot
    elseif itemIns == self._wtItemForVehicleInputPreset then
      self._openingSceneType = EDFMInputSceneType.Vehicle
    elseif itemIns == self._wtItemForHelicopterInputPreset then
      self._openingSceneType = EDFMInputSceneType.Helicopter
    elseif itemIns == self._wtItemForJetInputPreset then
      self._openingSceneType = EDFMInputSceneType.Jet
    else
      self._openingSceneType = nil
    end
    self:HideTipsBar()
    self:SaveAppliedKeyRebindings()
  else
    self._openingSceneType = nil
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 670-691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnPresetDropDownHovered]
SystemSettingHDInputPane_truncated.OnPresetDropDownHovered = function(self, itemIns)
  if self._openingSceneType then
    return
  end
  if self._wtDisplayInputPreset then
    local tabIndex = -1
    if itemIns == self._wtItemForFootInputPreset then
      tabIndex = 0
    elseif itemIns == self._wtItemForVehicleInputPreset then
      tabIndex = 1
    elseif itemIns == self._wtItemForHelicopterInputPreset then
      tabIndex = 2
    elseif itemIns == self._wtItemForJetInputPreset then
      tabIndex = 3
    end
    if 0 <= tabIndex then
      self._lastHoveredPresetIndex = tabIndex
      self._wtDisplayInputPreset:ActivateBottomTabByIndex(tabIndex)
    end
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 693-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:OnHoveringDropDownChangedHD]
SystemSettingHDInputPane_truncated.OnHoveringDropDownChangedHD = function(self, id, index, bConfirm)
  if self._wtDisplayInputPreset then
    local tabIndex = -1
    if id == "FootInputPreset" then
      tabIndex = 0
    elseif id == "VehicleInputPreset" then
      tabIndex = 1
    elseif id == "HelicopterInputPreset" then
      tabIndex = 2
    elseif id == "JetInputPreset" then
      tabIndex = 3
    end
    if 0 <= tabIndex then
      local presetType = self.AvailablePresetTypes[index + 1]
      if presetType == EDFMGamepadPresetType.Custom then
        self._wtDisplayInputPreset:ActivateBottomTabByIndex(tabIndex)
      else
        self._wtDisplayInputPreset:ActivateBottomTabByIndex(tabIndex, presetType)
      end
    elseif self._openingSceneType then
      self._wtDisplayInputPreset:ActivateBottomTabByIndex(self._openingSceneType)
    end
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 725-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_SetKeyHintPositionAndImage]
SystemSettingHDInputPane_truncated.SetKeyHintPositionAndImage = function(self)
  if IsPS5Family() or WidgetUtil.GetCurrentGamepadInputType() == EGPGamepadInputType.Sony then
    self._wtItem_SpecialLeft.Slot:SetPosition(FVector2D(0, -532))
    self._wtItem_LeftTrigger.Slot:SetPosition(FVector2D(0, -420))
    self._wtItem_LeftShoulder.Slot:SetPosition(FVector2D(0, -280))
    self._wtItem_LS.Slot:SetPosition(FVector2D(0, 280))
    self._wtItem_LeftThumbstickBtn.Slot:SetPosition(FVector2D(0, 410))
    self._wtItem_DpadLeft.Slot:SetPosition(FVector2D(0, -220))
    self._wtItem_DpadUp.Slot:SetPosition(FVector2D(0, -100))
    self._wtItem_DpadRight.Slot:SetPosition(FVector2D(0, 30))
    self._wtItem_DpadDown.Slot:SetPosition(FVector2D(0, 150))
    self._wtItem_SpecialRight.Slot:SetPosition(FVector2D(0, -532))
    self._wtItem_RightTrigger.Slot:SetPosition(FVector2D(0, -416))
    self._wtItem_RightShoulder.Slot:SetPosition(FVector2D(0, -290))
    self._wtItem_FaceBtnLeft.Slot:SetPosition(FVector2D(0, -208))
    self._wtItem_FaceBtnTop.Slot:SetPosition(FVector2D(0, -92))
    self._wtItem_FaceBtnRight.Slot:SetPosition(FVector2D(0, 28))
    self._wtItem_FaceBtnBottom.Slot:SetPosition(FVector2D(0, 156))
    self._wtItem_RightThumbstickBtn.Slot:SetPosition(FVector2D(0, 408))
    self._wtItem_RS.Slot:SetPosition(FVector2D(0, 288))
  else
  end
end

-- Original source @SystemSettingHDInputPanel_Gamepad.lua, lines 757-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Gamepad.SystemSettingHDInputPane<truncated>][string:_OnCloudWindowClosed]
SystemSettingHDInputPane_truncated.OnCloudWindowClosed = function(self)
  if Module.SystemSetting.Field.bIsGamepadSettingChanged then
    Module.SystemSetting.Field.bIsGamepadSettingChanged = false
    self:InitDropDownItemForInputPreset()
    Facade.UIManager:RemoveSubUIByParent(self.SettingMainView, self._wtFunctionGroupList)
    self:InitFunctionGroupList()
  end
end

return SystemSettingHDInputPane_truncated
