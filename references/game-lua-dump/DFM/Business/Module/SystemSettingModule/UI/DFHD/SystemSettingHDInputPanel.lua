-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel
-- Debug sources: @SystemSettingHDInputPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDInputPanel = {}

-- Original source @SystemSettingHDInputPanel.lua, lines 20-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:Ctor]
SystemSettingHDInputPanel.Ctor = function(self)
  loginfo("[george]<InputPanel> Ctor()")
  self:_BindWidget()
  self.BottomBarState = {
    Common = 1,
    Hovering = 2,
    Selecting = 3,
    Quit = 4
  }
  self.TipsBarShowSeconds = 10
  self:SetCppValue("bSupportModifierKeys", true)
  self.InputFunctionKeyItemsTable = {}
  self._SubUIIDlist = {}
end

-- Original source @SystemSettingHDInputPanel.lua, lines 39-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_BindWidget]
SystemSettingHDInputPanel.BindWidget = function(self)
  self._wtScrollBox = self:Wnd("InputPanelScrollBox", UIWidgetBase)
  self._wtFunctionGroupList = self:Wnd("FunctionGroupList", UIWidgetBase)
  self._wtFunctionKeyPoolList = self:Wnd("FunctionKeyPoolList", UIWidgetBase)
  self._wtTipsBar = self:Wnd("WBP_SetUpComponent_TipsBar", UIWidgetBase)
  self._wtTipsBarChange = self._wtTipsBar:Wnd("Tips_Change", UIWidgetBase)
  self._wtTipsBarKeyIconBox = self._wtTipsBar:Wnd("Box", HDKeyIconBox)
  self._wtTipsBarTextBlock = self._wtTipsBar:Wnd("TextBlock", UITextBlock)
  self._wtTipsBarRevokeBtn = self._wtTipsBar:Wnd("WBP_SetUp_RevokeBtn", UIWidgetBase)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 54-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_BindBtnEvent]
SystemSettingHDInputPanel.BindBtnEvent = function(self)
  self._wtTipsBarRevokeBtn:Wnd("Button_163", UIButton):Event("OnClicked", self._OnClickTipsBarRevokeBtn, self)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 63-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:OnOpen]
SystemSettingHDInputPanel.OnOpen = function(self)
  self:_BindBtnEvent()
  self.__cppinst.KeySettingManager.NotifyKeyMappingsFullUpdated:Add(self.UpdateFunctionKeyMappingList, self)
  self.__cppinst.OnEndKeySelecting:Bind(self._OnEndKeySelecting, self)
  self.__cppinst.NotifyUpdateHoveringRow:Bind(self.UpdateHoveringRow, self)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 72-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:OnShow]
SystemSettingHDInputPanel.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
  self:HideTipsBar()
  if self:IsCurInInputPanel() then
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
    self:SwitchBottomBarState(self.BottomBarState.Common)
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:OnHideBegin]
SystemSettingHDInputPanel.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

-- Original source @SystemSettingHDInputPanel.lua, lines 94-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:OnHide]
SystemSettingHDInputPanel.OnHide = function(self)
  self:SwitchBottomBarState(self.BottomBarState.Quit)
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
  self.__cppinst.KeySettingManager.CurSettingHeroId = self.__cppinst.KeySettingManager.InvalidSettingHeroId
  self:_RemoveNavGroup()
end

-- Original source @SystemSettingHDInputPanel.lua, lines 105-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:OnClose]
SystemSettingHDInputPanel.OnClose = function(self)
  self.__cppinst.KeySettingManager.NotifyKeyMappingsFullUpdated:Remove(self.UpdateFunctionKeyMappingList, self)
  self.__cppinst.OnEndKeySelecting:Clear()
  self.__cppinst.NotifyUpdateHoveringRow:Clear()
  Facade.UIManager:RemoveSubUIByParent(self.SettingMainView, self._wtFunctionGroupList)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:IsCurInInputPanel]
SystemSettingHDInputPanel.IsCurInInputPanel = function(self)
  return Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.InputSetting
end

-- Original source @SystemSettingHDInputPanel.lua, lines 118-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:UpdateFunctionKeyMappingList]
SystemSettingHDInputPanel.UpdateFunctionKeyMappingList = function(self, skipNavRefresh)
  loginfo("[george]<InputPanel> UpdateFunctionKeyMappingList()")
  Facade.UIManager:RemoveSubUIByParent(self.SettingMainView, self._wtFunctionGroupList)
  self.__cppinst.KeySettingManager:PreprocRows()
  self.KeyFunctionTypeDataTable = setdefault(self.KeyFunctionTypeDataTable, Facade.TableManager:GetTable("KeyMappings/KeyFunctionType"))
  self.validGroupNum = 0
  for i = 1, #self.__cppinst.KeyFunctionTypeListInThisPanel do
    for k, v in pairs(self.KeyFunctionTypeDataTable) do
      if self.__cppinst.KeyFunctionTypeListInThisPanel[i] == v.keyFunctionType then
        if not v.bHide then
          local functionType = v.keyFunctionType
          self.validGroupNum = self.validGroupNum + 1
          local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self.SettingMainView, UIName2ID.InputKeyFunctionGroup, self._wtFunctionGroupList)
          local uiIns = getfromweak(weakUIIns)
          if uiIns then
            uiIns:InitFunctionGroup(functionType, self.validGroupNum, self)
          end
          self._SubUIIDlist[#self._SubUIIDlist] = instanceID
        end
        break
      end
    end
  end
  if not skipNavRefresh then
    self:_RemoveNavGroup()
    self:_RegisterNavGroup()
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 164-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:UpdateFunctionKeyItem]
SystemSettingHDInputPanel.UpdateFunctionKeyItem = function(self, inputFunctionKeyItem)
  if inputFunctionKeyItem ~= nil then
    local newRowInfo = self.__cppinst.KeySettingManager:GetRowByActionOrAxisName(inputFunctionKeyItem.rowInfo.ActionOrAxisName, inputFunctionKeyItem.rowInfo.AxisScale, false)
    inputFunctionKeyItem:InitFunctionKeyItem(newRowInfo, self, self.__cppinst.KeySettingManager:GetBinderRowsByActionOrAxisName(inputFunctionKeyItem.rowInfo.ActionOrAxisName, EKeyFunctionBindType.None))
    if newRowInfo.PairedWrappedAsActionName ~= "" then
      for key, value in pairs(self.InputFunctionKeyItemsTable) do
        if key == newRowInfo.PairedWrappedAsActionName then
          local pairedNewRowInfo = self.__cppinst.KeySettingManager:GetRowByActionOrAxisName(value.rowInfo.ActionOrAxisName, value.rowInfo.AxisScale, false)
          value:InitFunctionKeyItem(pairedNewRowInfo, self, self.__cppinst.KeySettingManager:GetBinderRowsByActionOrAxisName(value.rowInfo.ActionOrAxisName, EKeyFunctionBindType.None))
          break
        end
      end
    end
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 181-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:PlayerConfirmedNewAddedChange]
SystemSettingHDInputPanel.PlayerConfirmedNewAddedChange = function(self, ActionOrAxisName)
  if ActionOrAxisName ~= nil and self.__cppinst.KeySettingManager ~= nil and self.__cppinst.KeySettingManager.ConfirmChangedTipsActionName ~= nil then
    self.__cppinst.KeySettingManager:ConfirmChangedTipsActionName(ActionOrAxisName)
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:AddFunctionKeyItemToPool]
SystemSettingHDInputPanel.AddFunctionKeyItemToPool = function(self, functionKeyItem)
  self._wtFunctionKeyPoolList:AddChild(functionKeyItem)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 191-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnAnyOptionalBindCheckBoxChanged]
SystemSettingHDInputPanel.OnAnyOptionalBindCheckBoxChanged = function(self, functionKeyItem, bIsChecked)
  local row = functionKeyItem.rowInfo
  row.bIsOptionalBindEnable = bIsChecked
  self.__cppinst.KeySettingManager:SetFunctionMappingByRow(row, false, false, false)
  self:UpdateFunctionKeyItem(functionKeyItem)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 198-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnClickAnyKeyButton]
SystemSettingHDInputPanel.OnClickAnyKeyButton = function(self, functionKeyItem, keyBtn)
  self.SelectingRowFunctionKeyItem = functionKeyItem
  self.SelectingRowKeyBtn = keyBtn
  self:SetCppValue("SelectingSettingTableRow", self.SelectingRowFunctionKeyItem.rowInfo)
  self:SetCppValue("SelectingKeySN", self.SelectingRowKeyBtn.keyIndex - 1)
  if not self.__cppinst.SelectingSettingTableRow.IsAxis then
    self.SelectingKeyMapping = self.__cppinst.KeySettingManager:GetActionKeyMappingByActionName(self.__cppinst.SelectingSettingTableRow.ActionOrAxisName, self.__cppinst.KeySettingManager.InputDeviceType_KM)
  else
    self.SelectingKeyMapping = self.__cppinst.KeySettingManager:GetAxisKeyMappingByAxisName(self.__cppinst.SelectingSettingTableRow.ActionOrAxisName, self.__cppinst.SelectingSettingTableRow.AxisScale, self.__cppinst.KeySettingManager.InputDeviceType_KM)
  end
  self.__cppinst:StartKeySelecting()
  self._wtScrollBox:SetConsumeMouseWheel(EConsumeMouseWheel.Never)
  self:SwitchBottomBarState(self.BottomBarState.Selecting)
  self:HideTipsBar()
end

-- Original source @SystemSettingHDInputPanel.lua, lines 221-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnEndKeySelecting]
SystemSettingHDInputPanel.OnEndKeySelecting = function(self, resultType)
  if self.SelectingRowKeyBtn == nil then
    return
  end

  local function fReconfirm(bHasConflictRow)
    local KeyIconRichTxt = ""
    local Keys = self.__cppinst.KeySettingManager.GetValidKeysFromSettingRow(self.__cppinst.CachedRow, self.__cppinst.SelectingKeySN)
    for index, value in ipairs(Keys) do
      local KeyName = Keys[index]:GetFName()
      local Postfix = ""
      if KeyName == "MouseX" or KeyName == "MouseY" then
        local keyInfo
        if self.__cppinst.SelectingKeySN == 0 then
          keyInfo = self.__cppinst.CachedRow.KeyInfo
        elseif self.__cppinst.SelectingKeySN == 1 then
          keyInfo = self.__cppinst.CachedRow.KeyInfo_Second
        end
        if keyInfo.IsPositiveInAxis then
          Postfix = "_pos"
        else
          Postfix = "_neg"
        end
      end
      KeyIconRichTxt = KeyIconRichTxt .. "<dfmrichtext type=\"img\" id=\"KeyIcon_" .. KeyName .. Postfix .. "\"/>"
      if index < #Keys then
        KeyIconRichTxt = KeyIconRichTxt .. "<dfmrichtext type=\"img\" id=\"KeyIcon_Padding\"/>"
      end
    end
    local reconfirmTxt = string.format(Module.SystemSetting.Config.Loc.HDSetting.ImpConfirmTxt, KeyIconRichTxt, self.__cppinst.ConflictRows[#self.__cppinst.ConflictRows].FunctionName)
    
    local function fConfirmCallBack()
      self.__cppinst:ConfirmBindKeyConflicted(bHasConflictRow)
      Timer.DelayCall(0.1, function()
        self:SwitchBottomBarState(self.curBottomBarState, true)
      end)
    end
    
    local function fCancelCallBack()
      Timer.DelayCall(0.1, function()
        self:SwitchBottomBarState(self.curBottomBarState, true)
      end)
    end
    
    local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
    local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ImpConfirmConfirmTxt
    self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(reconfirmTxt, CreateCallBack(fConfirmCallBack, self), CreateCallBack(fCancelCallBack, self), cancelTxt, confirmTxt)
  end

  if resultType == 0 then
    self:UpdateFunctionKeyItem(self.SelectingRowFunctionKeyItem)
    self.SelectingRowFunctionKeyItem:UpdateDesc()
    Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged:Invoke()
  elseif resultType == 1 then
    self:UpdateFunctionKeyItem(self.SelectingRowFunctionKeyItem)
    self.SelectingRowFunctionKeyItem:UpdateDesc()
    for index, row in ipairs(self.__cppinst.ConflictRows) do
      self:UpdateFunctionKeyItem(self.InputFunctionKeyItemsTable[row.ActionOrAxisName])
    end
    Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged:Invoke()
    self:ShowTipsBar(resultType)
  elseif resultType == -1 then
    self.SelectingRowKeyBtn:UpdateType(0)
  elseif resultType == -2 then
    self.SelectingRowKeyBtn:UpdateType(0)
    self:ShowTipsBar(resultType)
  elseif resultType == -3 then
    self.SelectingRowKeyBtn:UpdateType(0)
    fReconfirm(false)
  elseif resultType == -4 then
    self.SelectingRowKeyBtn:UpdateType(0)
    fReconfirm(true)
  elseif resultType == -5 then
    self.SelectingRowKeyBtn:UpdateType(0)
    self:ShowTipsBar(resultType)
  elseif resultType == -6 then
    self.SelectingRowKeyBtn:UpdateType(0)
    self:ShowTipsBar(resultType)
  end
  self.SelectingRowKeyBtn:UpdateLine()
  self._wtScrollBox:SetConsumeMouseWheel(EConsumeMouseWheel.WhenScrollingPossible)
  self:SwitchBottomBarState(self.BottomBarState.Common)
  local HeroDesc = Module.SystemSetting.Field:GetHeroDesc()
  if isvalid(HeroDesc) then
    HeroDesc:_UpdateHasConfigTips()
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 305-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnChangeKeyInputMode]
SystemSettingHDInputPanel.OnChangeKeyInputMode = function(self, functionKeyItem, droDownIndex)
  if functionKeyItem.rowInfo.KeyActionLogic ~= 0 and functionKeyItem.rowInfo.FunctionBusinessLogic == 0 then
    if droDownIndex == 0 then
      self.__cppinst:NotifyChangeInputMode(functionKeyItem.rowInfo.ActionOrAxisName, EKeyActionLogic.Switch)
    else
      self.__cppinst:NotifyChangeInputMode(functionKeyItem.rowInfo.ActionOrAxisName, EKeyActionLogic.Hold)
    end
    local LeanPeekPairName
    if functionKeyItem.rowInfo.ActionOrAxisName == "LeftLeanPeek" then
      LeanPeekPairName = "RightLeanPeek"
    elseif functionKeyItem.rowInfo.ActionOrAxisName == "RightLeanPeek" then
      LeanPeekPairName = "LeftLeanPeek"
    end
    if LeanPeekPairName ~= nil then
      self.InputFunctionKeyItemsTable[LeanPeekPairName]._wtModeSelectorDropDownBox:SetTabIndex(droDownIndex, false)
      self.InputFunctionKeyItemsTable[LeanPeekPairName]._wtModeSelectorDropDownBox:RefreshDropDownBox(false)
      if droDownIndex == 0 then
        self.__cppinst:NotifyChangeInputMode(LeanPeekPairName, EKeyActionLogic.Switch)
      else
        self.__cppinst:NotifyChangeInputMode(LeanPeekPairName, EKeyActionLogic.Hold)
      end
    end
  elseif functionKeyItem.rowInfo.FunctionBusinessLogic ~= 0 and functionKeyItem.rowInfo.KeyActionLogic == 0 then
    self.__cppinst:NotifyChangeFunctionBusinessLogic(functionKeyItem.rowInfo.ActionOrAxisName, droDownIndex)
  else
    logerror("LogKeySetting SystemSettingHDInputPanel:_OnChangeKeyInputMode KeyActionLogic and FunctionBusinessLogic conflict!")
  end
  local HeroDesc = Module.SystemSetting.Field:GetHeroDesc()
  if isvalid(HeroDesc) then
    HeroDesc:_UpdateHasConfigTips()
  end
  Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged:Invoke()
end

-- Original source @SystemSettingHDInputPanel.lua, lines 344-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnHoverAnyKeyButton]
SystemSettingHDInputPanel.OnHoverAnyKeyButton = function(self, functionKeyItem, keyBtn)
  if self.__cppinst.bIsSelectingKey then
    return
  end
  self:SetCppValue("bIsHoveringKey", true)
  self.HoveringRowFunctionKeyItem = functionKeyItem
  self.HoveringRowKeyBtn = keyBtn
  self:SetCppValue("HoveringSettingTableRow", self.HoveringRowFunctionKeyItem.rowInfo)
  self:SetCppValue("HoveringKeySN", self.HoveringRowKeyBtn.keyIndex - 1)
  if self.HoveringRowKeyBtn.keyIndex == 1 and self.HoveringRowFunctionKeyItem.rowInfo.KeyInfo.Key.KeyName ~= "None" or self.HoveringRowKeyBtn.keyIndex == 2 and self.HoveringRowFunctionKeyItem.rowInfo.KeyInfo_Second.Key.KeyName ~= "None" then
    self:SwitchBottomBarState(self.BottomBarState.Hovering)
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 361-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnUnhoverAnyKeyButton]
SystemSettingHDInputPanel.OnUnhoverAnyKeyButton = function(self, functionKeyItem, keyBtn)
  if self.__cppinst.bIsSelectingKey then
    return
  end
  self:SetCppValue("bIsHoveringKey", false)
  self:SwitchBottomBarState(self.BottomBarState.Common)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:UpdateHoveringRow]
SystemSettingHDInputPanel.UpdateHoveringRow = function(self)
  self:UpdateFunctionKeyItem(self.HoveringRowFunctionKeyItem)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 378-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:ShowTipsBar]
SystemSettingHDInputPanel.ShowTipsBar = function(self, resultType)
  self._wtTipsBarKeyIconBox:SetVisibility(ESlateVisibility.Collapsed)
  self._wtTipsBarRevokeBtn:SetVisibility(ESlateVisibility.Collapsed)
  if resultType == 1 then
    self._wtTipsBarKeyIconBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtTipsBarRevokeBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    local row = self.__cppinst.KeySettingManager:GetRowByActionOrAxisName(self.__cppinst.SelectingSettingTableRow.ActionOrAxisName, self.__cppinst.SelectingSettingTableRow.AxisScale, false)
    self._wtTipsBarKeyIconBox:InitBySettingTableRow(row, self.__cppinst.SelectingKeySN + 1, true, 0)
    self._wtTipsBarTextBlock:SetText(string.format(Module.SystemSetting.Config.Loc.HDSetting.KeyBindChangeTxt, self.__cppinst.ConflictRows[#self.__cppinst.ConflictRows].FunctionName, self.__cppinst.SelectingSettingTableRow.FunctionName))
  elseif resultType == -2 then
    self._wtTipsBarTextBlock:SetText(Module.SystemSetting.Config.Loc.HDSetting.KeyBindAlreadyBoundTxt)
  elseif resultType == -5 then
    self._wtTipsBarTextBlock:SetText(Module.SystemSetting.Config.Loc.HDSetting.AxisKeyBindAlreadyBoundTxt)
  elseif resultType == -6 then
    self._wtTipsBarTextBlock:SetText(Module.SystemSetting.Config.Loc.HDSetting.KeyEnterNotAvaliableTxt)
  end
  self._wtTipsBar:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if isvalid(self._TipsBarTimerHandle) then
    Timer.CancelDelay(self._TipsBarTimerHandle)
  end
  self._TipsBarTimerHandle = Timer.DelayCall(self.TipsBarShowSeconds, self.HideTipsBar, self)
end

-- Original source @SystemSettingHDInputPanel.lua, lines 403-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:HideTipsBar]
SystemSettingHDInputPanel.HideTipsBar = function(self)
  self._wtTipsBar:SetVisibility(ESlateVisibility.Collapsed)
  Timer.CancelDelay(self._TipsBarTimerHandle)
  self._TipsBarTimerHandle = nil
end

-- Original source @SystemSettingHDInputPanel.lua, lines 409-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnClickTipsBarRevokeBtn]
SystemSettingHDInputPanel.OnClickTipsBarRevokeBtn = function(self)
  self.__cppinst.KeySettingManager:SetFunctionMappingByRow(self.__cppinst.SelectingSettingTableRow, false, false, false)
  for index, row in ipairs(self.__cppinst.ConflictRows) do
    self.__cppinst.KeySettingManager:SetFunctionMappingByRow(row, false, false, false)
  end
  self:UpdateFunctionKeyItem(self.SelectingRowFunctionKeyItem)
  for index, row in ipairs(self.__cppinst.ConflictRows) do
    self:UpdateFunctionKeyItem(self.InputFunctionKeyItemsTable[row.ActionOrAxisName])
  end
  self:HideTipsBar()
end

-- Original source @SystemSettingHDInputPanel.lua, lines 421-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:SwitchBottomBarState]
SystemSettingHDInputPanel.SwitchBottomBarState = function(self, state, bForce)
  if self.curBottomBarState == state and bForce ~= true then
    return
  end
  self.curBottomBarState = state
  local resetList = {
    {
      actionName = "ResetInput",
      func = self._OnClickResetBtn,
      caller = self
    }
  }
  local globalList = Module.SystemSetting.Field:GetGlobalSummaryList()
  for _, v in ipairs(globalList) do
    table.insert(resetList, v)
  end
  local heroId = Module.SystemSetting.Field:GetCurrentHero()
  if heroId == nil or heroId ~= "0" then
  end
  if state == self.BottomBarState.Common then
    Module.CommonBar:SetBottomBarTempInputSummaryList(resetList, false)
  end
  if state == self.BottomBarState.Hovering then
    local list = {
      {
        actionName = "Unbind",
        func = self._OnUnbindHoveringKey,
        caller = self
      },
      {
        actionName = "UnbindDelete",
        func = self._OnUnbindHoveringKey,
        caller = self,
        bHide = true
      }
    }
    for key, value in pairs(resetList) do
      table.insert(list, value)
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(list, false)
  end
  if state == self.BottomBarState.Selecting then
    Module.CommonBar:SetBottomBarTempInputSummaryList({
      {
        actionName = "CancelBind",
        func = self._Lua_CancelKeySelecting,
        caller = self
      }
    }, true, true)
  end
  if state == self.BottomBarState.Quit then
    Module.CommonBar:RecoverBottomBarInputSummaryList()
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 466-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnUnbindHoveringKey]
SystemSettingHDInputPanel.OnUnbindHoveringKey = function(self)
  self.__cppinst:UnbindHoveringKey()
  self:_OnUnhoverAnyKeyButton(nil, nil)
  local HeroDesc = Module.SystemSetting.Field:GetHeroDesc()
  if isvalid(HeroDesc) then
    HeroDesc:_UpdateHasConfigTips()
  end
  self:HideTipsBar()
  Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged:Invoke()
end

-- Original source @SystemSettingHDInputPanel.lua, lines 478-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnClickApplyGlobalBtn]
SystemSettingHDInputPanel.OnClickApplyGlobalBtn = function(self)
  SystemSettingLogic.HDHeroSettingConfigApplyGlobal(Module.SystemSetting.Field:GetCurrentHero())
  local HeroDesc = Module.SystemSetting.Field:GetHeroDesc()
  if isvalid(HeroDesc) then
    HeroDesc:_UpdateHasConfigTips()
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 487-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_OnClickResetBtn]
SystemSettingHDInputPanel.OnClickResetBtn = function(self)
  local function fReset()
    self.__cppinst:ResetKeySettings()
    
    self:HideTipsBar()
    Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged:Invoke()
    Timer.DelayCall(0.1, function()
      self:SwitchBottomBarState(self.curBottomBarState, true)
    end)
  end

  local function fCancelCallBack()
    Timer.DelayCall(0.1, function()
      self:SwitchBottomBarState(self.curBottomBarState, true)
    end)
  end

  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(self.resetContentTxt, CreateCallBack(fReset, self), CreateCallBack(fCancelCallBack, self), cancelTxt, confirmTxt)
  local HeroDesc = Module.SystemSetting.Field:GetHeroDesc()
  if isvalid(HeroDesc) then
    HeroDesc:_UpdateHasConfigTips()
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 508-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_NotifySubTabType]
SystemSettingHDInputPanel.NotifySubTabType = function(self, inSettingMainView, inType)
  self.SettingMainView = inSettingMainView
  if inType == ESystemSettingHDInputPanel.CCC then
    self.resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetInput3CTxt
    self.__cppinst.KeyFunctionTypeListInThisPanel = {1, 2}
  elseif inType == ESystemSettingHDInputPanel.UI then
    self.resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetInputUITxt
    self.__cppinst.KeyFunctionTypeListInThisPanel = {
      3,
      5,
      6
    }
  elseif inType == ESystemSettingHDInputPanel.Vehicle then
    self.resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetInputVehicleTxt
    self.__cppinst.KeyFunctionTypeListInThisPanel = {
      4,
      12,
      7
    }
  elseif inType == ESystemSettingHDInputPanel.GM then
    if VersionUtil.IsShipping() then
      return
    end
    self.resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetInputGMTxt
    self.__cppinst.KeyFunctionTypeListInThisPanel = {0, 100}
  elseif inType == ESystemSettingHDInputPanel.OB then
    self.resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetInputVehicleTxt
    self.__cppinst.KeyFunctionTypeListInThisPanel = {
      4,
      12,
      7
    }
  end
  self._wtScrollBox:JumpToOffset(0)
  self:UpdateFunctionKeyMappingList()
end

-- Original source @SystemSettingHDInputPanel.lua, lines 540-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:OnMainViewSwitchLeave]
SystemSettingHDInputPanel.OnMainViewSwitchLeave = function(self)
  self.__cppinst:CancelKeySelecting()
end

-- Original source @SystemSettingHDInputPanel.lua, lines 545-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_RegisterNavGroup]
SystemSettingHDInputPanel.RegisterNavGroup = function(self)
  self._NavGroups = {}
  local defaultFocusGroup
  if self._wtScrollBox then
    local navGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollBox, self, "Hittest")
    if navGroup then
      navGroup:AddNavWidgetToArray(self._wtScrollBox)
      navGroup:SetScrollRecipient(self._wtScrollBox)
      table.insert(self._NavGroups, navGroup)
      defaultFocusGroup = navGroup
    end
  end
  local ConfigByHero = self:Wnd("WBP_SetUpComponentFull", UIWidgetBase)
  local navGroup = WidgetUtil.RegisterNavigationGroup(ConfigByHero, self, "Hittest")
  navGroup:AddNavWidgetToArray(ConfigByHero)
  table.insert(self._NavGroups, navGroup)
  if defaultFocusGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(defaultFocusGroup)
  end
end

-- Original source @SystemSettingHDInputPanel.lua, lines 587-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDInputPanel][string:_RemoveNavGroup]
SystemSettingHDInputPanel.RemoveNavGroup = function(self)
  self._NavGroups = {}
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  WidgetUtil.RemoveNavigationGroup(self)
end

return SystemSettingHDInputPanel
