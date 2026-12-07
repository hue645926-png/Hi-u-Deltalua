-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem
-- Debug sources: @InputFunctionKeyItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputFunctionKeyItem = {}

-- Original source @InputFunctionKeyItem.lua, lines 17-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:Ctor]
InputFunctionKeyItem.Ctor = function(self)
  self:_BindWidget()
  self.InputFunctionKeyItemSubsTable = {}
  self.InputFunctionKeyItemSub_DefaultChangedTips = nil
  self._SubUIWeakIns = {}
  self._SubUIIDlist = {}
  self.FunctionKeyItemDroDownLoc_KeyActionLogic = {
    SettingConfig.Loc.HDSetting.InputModeSwitchTxt,
    SettingConfig.Loc.HDSetting.InputModeHoldTxt
  }
  self.FunctionKeyItemDroDownLoc_BusinessLogic = {}
  self.FunctionKeyItemDroDownLoc_BusinessLogic[EFunctionBusinessLogic.None] = ""
  self.FunctionKeyItemDroDownLoc_BusinessLogic[EFunctionBusinessLogic.ThrownDefault] = SettingConfig.Loc.HDSetting.ThrownDefaultTxt
  self.FunctionKeyItemDroDownLoc_BusinessLogic[EFunctionBusinessLogic.ThrownInHand] = SettingConfig.Loc.HDSetting.ThrownInHandTxt
  self.FunctionKeyItemDroDownLoc_BusinessLogic[EFunctionBusinessLogic.ThrownQuick] = SettingConfig.Loc.HDSetting.ThrownQuickTxt
  self.FunctionKeyItemDroDownLoc_BusinessLogic[EFunctionBusinessLogic.InputSwitch] = SettingConfig.Loc.HDSetting.InputModeSwitchTxt
  self.FunctionKeyItemDroDownLoc_BusinessLogic[EFunctionBusinessLogic.InputHold] = SettingConfig.Loc.HDSetting.InputModeHoldTxt
  self.FunctionKeyItemDroDownLoc_BusinessLogic[EFunctionBusinessLogic.InputMix] = SettingConfig.Loc.HDSetting.InputModeMixTxt
  self.businessOption2dropDownOptionMap = {}
  self.dropDownOption2businessOptionMap = {}
end

-- Original source @InputFunctionKeyItem.lua, lines 43-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_BindWidget]
InputFunctionKeyItem.BindWidget = function(self)
  self._wtBckg = self:Wnd("BtnBg", UIWidgetBase)
  self._wtHoverPan = self:Wnd("HoverPan", UIWidgetBase)
  self._wtKeyButton1 = self:Wnd("KeyButton1", InputKeyButton)
  self._wtKeyButton2 = self:Wnd("KeyButton2", InputKeyButton)
  self._wtModeSelector = self:Wnd("WBP_SetUp_DroDownBox_Pc", UIWidgetBase)
  self._wtModeSelectorMask = self._wtModeSelector:Wnd("DFImage_Mask", UIWidgetBase)
  self._wtModeSelectorDropDownBox = UIUtil.WndDropDownBox(self._wtModeSelector, "WBP_DFTabGroupDroDownBox_Pc", CreateCallBack(self._OnClickDroDownItem, self))
  self._wtModeSelectorProtectMask = self:Wnd("DFImage_Disabled_ModeSelect", UIWidgetBase)
  self._wtOptionalBindFuncNameTxtBlock = self:Wnd("OptionalBindFunctioName", UITextBlock)
  self._wtEnableOptionalBindCheckBox = self:Wnd("DFCheckBox_EnableOptionalBind", UICheckBox)
  self._wtOptionalBindCover = self:Wnd("OptionalBindCover", UIWidgetBase)
  self._wtItemSubsBoxSwitchBtn = self._wtModeSelector:Wnd("WBP_SetUpComponent_SwitchBtn_V1", UIWidgetBase)
  self._wtItemSubsBox = self:Wnd("ItemSubList", UIWidgetBase)
  self._wtProtectMask = self:Wnd("DFImage_Disabled", UIWidgetBase)
end

-- Original source @InputFunctionKeyItem.lua, lines 63-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_BindEvent]
InputFunctionKeyItem.BindEvent = function(self)
  self:Event("OnMouseEnterEvent", self._OnMouseEnter, self)
  self:Event("OnMouseLeaveEvent", self._OnMouseLeave, self)
  local realBtn = self._wtItemSubsBoxSwitchBtn:Wnd("Button_231", UIWidgetBase)
  realBtn:RemoveEvent("OnClicked")
  realBtn:Event("OnClicked", self._OnClickSubsBoxSwitchBtn, self)
end

-- Original source @InputFunctionKeyItem.lua, lines 72-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:OnOpen]
InputFunctionKeyItem.OnOpen = function(self)
  self._wtModeSelectorProtectMask:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @InputFunctionKeyItem.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:OnShow]
InputFunctionKeyItem.OnShow = function(self)
  self:_BindEvent()
  self._wtHoverPan:Collapsed()
  self:_OnClickSubsBoxSwitchBtn(0)
end

-- Original source @InputFunctionKeyItem.lua, lines 84-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:OnHide]
InputFunctionKeyItem.OnHide = function(self)
  Facade.UIManager:RemoveSubUIByParent(self.inputPanel.SettingMainView, self._wtItemSubsBox)
  self._wtKeyButton1:SetTipsRed(false)
  self._wtKeyButton2:SetTipsRed(false)
  self._SubUIWeakIns = {}
  self._SubUIIDlist = {}
end

-- Original source @InputFunctionKeyItem.lua, lines 100-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:InitFunctionKeyItem]
InputFunctionKeyItem.InitFunctionKeyItem = function(self, settingTableRow, inputPanel, binderRows)
  self.businessOption2dropDownOptionMap = {}
  self.dropDownOption2businessOptionMap = {}
  self.rowInfo = settingTableRow
  self.inputPanel = inputPanel
  self.binderRows = binderRows
  self.showBinderRowsNum = 0
  self.conflictRows = self.inputPanel.__cppinst:GetConflictRow(self.rowInfo)
  self:UpdateShowName()
  self._wtKeyButton1:InitKeyBtn(1, true, self.rowInfo, self)
  self._wtKeyButton2:InitKeyBtn(2, true, self.rowInfo, self)
  if self.showBinderRowsNum == 0 then
    self._wtItemSubsBox:SetVisibility(ESlateVisibility.Collapsed)
    if self.rowInfo.KeyActionLogic ~= 0 then
      self._wtModeSelector:SetType(1)
      UIUtil.InitDropDownBox(self._wtModeSelectorDropDownBox, self.FunctionKeyItemDroDownLoc_KeyActionLogic, {}, self.rowInfo.KeyActionLogic - 1)
    elseif self.rowInfo.FunctionBusinessLogic ~= 0 then
      local optionsTxt = {}
      local dropIndex = 0
      for index, value in ipairs(self.rowInfo.FunctionBusinessLogicOptions) do
        self.businessOption2dropDownOptionMap[value] = dropIndex
        self.dropDownOption2businessOptionMap[dropIndex] = value
        table.insert(optionsTxt, self.FunctionKeyItemDroDownLoc_BusinessLogic[value])
        dropIndex = dropIndex + 1
      end
      self._wtModeSelector:SetType(1)
      UIUtil.InitDropDownBox(self._wtModeSelectorDropDownBox, optionsTxt, {}, self.businessOption2dropDownOptionMap[self.rowInfo.FunctionBusinessLogic])
      if self.inputPanel.__cppinst.KeySettingManager.GetThrownFixChangeableType and self.rowInfo.FunctionBusinessLogic >= EFunctionBusinessLogic.ThrownDefault and self.rowInfo.FunctionBusinessLogic <= EFunctionBusinessLogic.ThrownQuick then
        local HeroThrownFixChangeableType = self.inputPanel.__cppinst.KeySettingManager:GetThrownFixChangeableType(self.rowInfo.ActionOrAxisName)
        if HeroThrownFixChangeableType ~= 0 then
          self._wtModeSelectorProtectMask:SetVisibility(ESlateVisibility.Visible)
          local txt = ThrownDefaultTxt
          UIUtil.InitDropDownBox(self._wtModeSelectorDropDownBox, {txt}, {}, 0)
        end
      end
    else
      self._wtModeSelector:SetType(0)
    end
  else
    local rows = {
      self.rowInfo
    }
    local n = 1
    for i, row in ipairs(self.binderRows) do
      if self.inputPanel.__cppinst.KeySettingManager:IsRowEditable(row) and row.FunctionBindType == EKeyFunctionBindType.FixedBind then
        n = n + 1
        rows[n] = row
      end
    end
    local bHasChangableKeyActionLogicRow = false
    for index, value in ipairs(rows) do
      if value.KeyActionLogic ~= 0 or value.FunctionBusinessLogic ~= 0 then
        bHasChangableKeyActionLogicRow = true
        break
      end
    end
    if bHasChangableKeyActionLogicRow then
      for i, row in ipairs(rows) do
        if row.FunctionName ~= "" and row.IsAxis ~= true then
          local uiIns
          if i <= #self._SubUIWeakIns then
            uiIns = getfromweak(self._SubUIWeakIns[i])
          else
            local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self.inputPanel.SettingMainView, UIName2ID.InputFunctionKeyItemSub, self._wtItemSubsBox)
            uiIns = getfromweak(weakUIIns)
            self._SubUIWeakIns[i] = weakUIIns
            self._SubUIIDlist[i] = instanceID
          end
          if uiIns then
            uiIns:InitFunctionKeyItemSub(row, self)
          end
        end
      end
      self._wtModeSelector:SetType(2)
      self.CurBoxType = setdefault(self.CurBoxType, 0)
      self:_OnClickSubsBoxSwitchBtn(self.CurBoxType)
    else
      self._wtModeSelector:SetType(0)
      self._wtItemSubsBox:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  if self.rowInfo.FunctionBindType == EKeyFunctionBindType.OptionalBind then
    self._wtOptionalBindFuncNameTxtBlock:SetText(Module.SystemSetting.Config.Loc.HDSetting.RelativeBindToTxt .. self.inputPanel.__cppinst.KeySettingManager:GetRowByActionOrAxisName(self.rowInfo.BindedFunctionActionOrAxisName, 0.0, false).FunctionName)
    self._wtOptionalBindFuncNameTxtBlock:SetVisibility(ESlateVisibility.Visible)
    self._wtEnableOptionalBindCheckBox:SetCallback(self._OnOptionalBindCheckBoxChanged, self)
    self._wtEnableOptionalBindCheckBox:SetIsChecked(self.rowInfo.bIsOptionalBindEnable, false)
    self._wtEnableOptionalBindCheckBox:SetVisibility(ESlateVisibility.Visible)
    if self.rowInfo.bIsOptionalBindEnable then
      self._wtOptionalBindCover:SetVisibility(ESlateVisibility.Visible)
    else
      self._wtOptionalBindCover:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  self._wtProtectMask:SetVisibility(ESlateVisibility.Collapsed)
  if self.inputPanel.__cppinst.KeySettingManager:IsFunctionProtected(self.rowInfo.ActionOrAxisName) then
    self._wtProtectMask:SetVisibility(ESlateVisibility.Visible)
  end
  local changedTipsContent = self.inputPanel.__cppinst.KeySettingManager:GetNeedConfirmedRecord(self.rowInfo.ActionOrAxisName)
  if changedTipsContent.SelfConflictKeySN > -1 then
    self._wtItemSubsBox:SetVisibility(ESlateVisibility.Visible)
    local uiIns
    if self._SubUI_TipsWeakIns ~= nil then
      uiIns = getfromweak(self._SubUI_TipsWeakIns)
    else
      local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self.inputPanel.SettingMainView, UIName2ID.InputFunctionKeyItemSub_DefaultChangedTips, self._wtItemSubsBox)
      uiIns = getfromweak(weakUIIns)
      self._SubUI_TipsWeakIns = weakUIIns
      self._SubUI_TipsWeakInsID = instanceID
    end
    if uiIns then
      uiIns:InitDefaultChangedTips(row, self, changedTipsContent)
    end
    if changedTipsContent.SelfConflictKeySN == 0 then
      self._wtKeyButton1:SetTipsRed(true)
    else
      self._wtKeyButton2:SetTipsRed(true)
    end
  end
  self.inputPanel.InputFunctionKeyItemsTable[self.rowInfo.ActionOrAxisName] = self
end

-- Original source @InputFunctionKeyItem.lua, lines 271-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:UpdateShowName]
InputFunctionKeyItem.UpdateShowName = function(self)
  local FunctionName = self.rowInfo.FunctionName
  for index, binderRow in ipairs(self.binderRows) do
    if self.inputPanel.__cppinst.KeySettingManager:IsRowEditable(binderRow) and binderRow.FunctionBindType == EKeyFunctionBindType.FixedBind then
      FunctionName = FunctionName .. " " .. string.format(Module.SystemSetting.Config.Loc.HDSetting.OrTxt, tostring(binderRow.FunctionName))
      self.showBinderRowsNum = self.showBinderRowsNum + 1
    end
  end
  if #self.conflictRows > 0 then
  end
  self._wtBckg:UpdateTitle(FunctionName)
end

-- Original source @InputFunctionKeyItem.lua, lines 285-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:SetGroup]
InputFunctionKeyItem.SetGroup = function(self, group)
  self.group = group
  for i, row in ipairs(self.group.validRows) do
    if row.ActionOrAxisName == self.rowInfo.ActionOrAxisName and row.AxisScale == self.rowInfo.AxisScale then
      self:SetType((i + 1) % 2)
      break
    end
  end
end

-- Original source @InputFunctionKeyItem.lua, lines 295-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnOptionalBindCheckBoxChanged]
InputFunctionKeyItem.OnOptionalBindCheckBoxChanged = function(self, bIsChecked)
  if bIsChecked then
    self._wtOptionalBindCover:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtOptionalBindCover:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.inputPanel:_OnAnyOptionalBindCheckBoxChanged(self, bIsChecked)
end

-- Original source @InputFunctionKeyItem.lua, lines 307-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnClickKeyButton]
InputFunctionKeyItem.OnClickKeyButton = function(self, keyBtn)
  self:_OnConfirmedChangedTip()
  local activatedBtn
  if keyBtn.keyIndex == 1 or keyBtn.keyIndex == 2 and self.rowInfo.KeyInfo.Key.KeyName == "None" then
    activatedBtn = self._wtKeyButton1
    self._wtKeyButton1:UpdateType(1)
  else
    activatedBtn = self._wtKeyButton2
    self._wtKeyButton2:UpdateType(1)
  end
  self.inputPanel:_OnClickAnyKeyButton(self, activatedBtn)
end

-- Original source @InputFunctionKeyItem.lua, lines 322-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnHoverKeyButton]
InputFunctionKeyItem.OnHoverKeyButton = function(self, keyBtn)
  self.inputPanel:_OnHoverAnyKeyButton(self, keyBtn)
end

-- Original source @InputFunctionKeyItem.lua, lines 327-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnUnhoverKeyButton]
InputFunctionKeyItem.OnUnhoverKeyButton = function(self, keyBtn)
  self.inputPanel:_OnUnhoverAnyKeyButton(self, keyBtn)
end

-- Original source @InputFunctionKeyItem.lua, lines 332-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:UpdateDesc]
InputFunctionKeyItem.UpdateDesc = function(self)
  if self.bIsHovered then
    self:_OnMouseLeave(_, _)
    self:_OnMouseEnter(_, _)
  end
end

-- Original source @InputFunctionKeyItem.lua, lines 340-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnMouseEnter]
InputFunctionKeyItem.OnMouseEnter = function(self, _, _)
  loginfo("[george]<InputPanel> _OnMouseEnter()", self.rowInfo.FunctionName)
  self.bIsHovered = true
  self.conflictRows = self.inputPanel.__cppinst:GetConflictRow(self.rowInfo)
  self:UpdateShowName()
  self.rowInfo.Desc.Template = ESystemSettingDescTemplateHD.KeySettingItem
  local descData = CommonSettingLogicHD.GetDescDataByDesc(self.rowInfo.Desc)
  descData.title = self.rowInfo.FunctionName
  descData.conflictRows = self.conflictRows
  CommonSettingLogicHD.ShowDescByID(descData, nil)
end

-- Original source @InputFunctionKeyItem.lua, lines 352-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnMouseLeave]
InputFunctionKeyItem.OnMouseLeave = function(self, _, _)
  self.bIsHovered = false
  CommonSettingLogicHD.RemoveDesc()
end

-- Original source @InputFunctionKeyItem.lua, lines 357-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnClickDroDownItem]
InputFunctionKeyItem.OnClickDroDownItem = function(self, dropDownBoxOuter, curIndex, lastIndex)
  self:_OnConfirmedChangedTip()
  if table.nums(self.businessOption2dropDownOptionMap) > 0 then
    curIndex = self.dropDownOption2businessOptionMap[curIndex]
  end
  self.inputPanel:_OnChangeKeyInputMode(self, curIndex)
end

-- Original source @InputFunctionKeyItem.lua, lines 367-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnClickSubsBoxSwitchBtn]
InputFunctionKeyItem.OnClickSubsBoxSwitchBtn = function(self, targetType)
  targetType = setdefault(targetType, 1 - self._wtItemSubsBoxSwitchBtn.Type)
  if targetType == 0 then
    self.CurBoxType = 0
    self._wtItemSubsBoxSwitchBtn:SetType(0)
    self._wtItemSubsBox:SetVisibility(ESlateVisibility.Collapsed)
  elseif targetType == 1 then
    self:_OnConfirmedChangedTip()
    self.CurBoxType = 1
    self._wtItemSubsBoxSwitchBtn:SetType(1)
    self._wtItemSubsBox:SetVisibility(ESlateVisibility.Visible)
  end
end

-- Original source @InputFunctionKeyItem.lua, lines 382-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnItemSubClickDroDownItem]
InputFunctionKeyItem.OnItemSubClickDroDownItem = function(self, keyItemSub, curIndex, lastIndex)
  if table.nums(keyItemSub.businessOption2dropDownOptionMap) > 0 then
    curIndex = keyItemSub.dropDownOption2businessOptionMap[curIndex]
  end
  self.inputPanel:_OnChangeKeyInputMode(keyItemSub, curIndex)
  self.inputPanel:UpdateFunctionKeyItem(self)
end

-- Original source @InputFunctionKeyItem.lua, lines 392-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Common.InputFunctionKeyItem][string:_OnConfirmedChangedTip]
InputFunctionKeyItem.OnConfirmedChangedTip = function(self)
  self._wtKeyButton1:SetTipsRed(false)
  self._wtKeyButton2:SetTipsRed(false)
  Facade.UIManager:RemoveSubUI(self.inputPanel.SettingMainView, UIName2ID.InputFunctionKeyItemSub_DefaultChangedTips, self._SubUI_TipsWeakInsID)
  if self.inputPanel then
    self.inputPanel:PlayerConfirmedNewAddedChange(self.rowInfo.ActionOrAxisName)
  end
end

return InputFunctionKeyItem
