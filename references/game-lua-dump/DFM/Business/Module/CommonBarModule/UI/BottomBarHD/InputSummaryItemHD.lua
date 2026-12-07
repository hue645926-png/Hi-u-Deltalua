-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD
-- Debug sources: @InputSummaryItemHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputSummaryItemHD = {}

-- Original source @InputSummaryItemHD.lua, lines 25-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:Ctor]
InputSummaryItemHD.Ctor = function(self)
  self._wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", UIWidgetBase)
  self._wtKeyIconBox.bIgnoreDisplayRegionLimit = true
  self._actionName = ""
  self._wtTxt = self:Wnd("ZoomText1", UITextBlock)
  self._wtBtn = self:Wnd("Button_94", UIButton)
  self._wtBtn:Event("OnClicked", self._OnClicked, self)
  self._wtReddotContainer = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._HoldInputHandle = -1
  self._UsageType = UsageTypes.UI
  self._bAutoSetVisibility = true
  if self.RefreshKeyIcon then
    self.RefreshKeyIcon:Add(CreateCPlusCallBack(self._RefreshVisibility, self))
  end
  self.OnBPSetKey:Add(CreateCPlusCallBack(self._OnBPSetKey, self))
end

-- Original source @InputSummaryItemHD.lua, lines 61-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:GetDisplayName]
InputSummaryItemHD.GetDisplayName = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local displayName = self._displayName or inputMonitor:GetDisplayActionDisplayName(self._actionName)
  if self._optionalStr then
    if displayName == "" then
      displayName = self._optionalStr
    else
      displayName = string.format(displayName, self._optionalStr)
    end
  end
  return displayName
end

-- Original source @InputSummaryItemHD.lua, lines 75-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:SetData]
InputSummaryItemHD.SetData = function(self, actionName, eventProxy, bHideIcon, bHideText, optionalStr, reddot, disable, displayName)
  if disable then
    reddot = nil
  end
  self:SetIsEnabled(not disable)
  self._actionName = actionName
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  self._optionalStr = optionalStr
  self._displayName = displayName
  local displayName = self:GetDisplayName()
  local mapping = inputMonitor:GetBestKeyMappingForDisplayAction(actionName)
  if bHideText then
    self._wtTxt:Collapsed()
  else
    self._wtTxt:SetText(displayName)
  end
  self.eventProxy = eventProxy
  if bHideIcon then
    self._wtKeyIconBox:Collapsed()
  else
    self._wtKeyIconBox:InitByDisplayInputActionName(actionName, false, 0, true)
  end
  if reddot and next(reddot) then
    self._reddotProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(self, reddot)
    
    local function placeOperation(reddot)
      local anchors = FAnchors()
      anchors.Minimum = FVector2D(1, 0)
      anchors.Maximum = FVector2D(1, 0)
      local canvasSlot = reddot.Slot
      canvasSlot:SetAnchors(anchors)
      canvasSlot:SetPosition(FVector2D(0, -12))
      canvasSlot:SetAlignment(FVector2D(1, 0))
    end
    
    if self._reddotProxy then
      self._reddotProxy:SetDotPlaceMode(EReddotPlaceMode.Custom, placeOperation)
    end
  end
  self:_RefreshVisibility()
end

-- Original source @InputSummaryItemHD.lua, lines 137-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:EnableAutoSetVisibility]
InputSummaryItemHD.EnableAutoSetVisibility = function(self, bEnable)
  if bEnable ~= nil and self._bAutoSetVisibility ~= bEnable then
    self._bAutoSetVisibility = bEnable
  end
end

-- Original source @InputSummaryItemHD.lua, lines 143-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:_InternalSetVisibility]
InputSummaryItemHD.InternalSetVisibility = function(self, inVisibilityType)
  if self._bAutoSetVisibility and inVisibilityType then
    self:SetVisibility(inVisibilityType)
  end
end

-- Original source @InputSummaryItemHD.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:_OnInputTypeChanged]
InputSummaryItemHD.OnInputTypeChanged = function(self, InputType)
  self:_RefreshVisibility()
end

-- Original source @InputSummaryItemHD.lua, lines 154-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:_OnBPSetKey]
InputSummaryItemHD.OnBPSetKey = function(self, actionOrAxisName, UsageTypeName)
  self._actionName = actionOrAxisName
  if UsageTypes[UsageTypeName] then
    self._UsageType = UsageTypes[UsageTypeName]
  end
  self:_RefreshVisibility()
end

-- Original source @InputSummaryItemHD.lua, lines 162-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:_RefreshVisibility]
InputSummaryItemHD.RefreshVisibility = function(self)
  if self._OnNotifyInputTypeChangedHandle == nil then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  if self._UsageType == UsageTypes.UI then
    local displayName = self:GetDisplayName()
    if displayName ~= "" then
      self._wtTxt:SetText(displayName)
    end
    self:_InternalSetVisibility(ESlateVisibility.Collapsed)
    if self._actionName == "" then
      return
    end
    local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    local displayInputActionBindingRow = inputMonitor:GetDisplayInputActionBindingRow(self._actionName)
    if displayInputActionBindingRow ~= nil then
      if curInputType == EGPInputType.Gamepad then
        if #displayInputActionBindingRow.GamepadChords > 0 then
          self:_InternalSetVisibility(ESlateVisibility.Visible)
        end
      elseif 0 < #displayInputActionBindingRow.Chords then
        self:_InternalSetVisibility(ESlateVisibility.Visible)
      end
    end
    self:SetLongPressBinding(self._actionHandle, self._actionCaller, self._actionName)
  else
    if self._UsageType == UsageTypes.Gameplay then
      self:SetDataByActionOrAxisName(self._actionName)
    else
    end
  end
end

-- Original source @InputSummaryItemHD.lua, lines 210-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:SetDataByActionOrAxisName]
InputSummaryItemHD.SetDataByActionOrAxisName = function(self, actionOrAxisName, eventProxy, bHideIcon, bHideText, optionalStr)
  self._actionName = actionOrAxisName
  self._UsageType = UsageTypes.Gameplay
  local CurInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
  if self.bUseActionNameOverride then
    if CurInputType == EGPInputType.MouseAndKeyboard then
      local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
      local settingTableRow = DFHDKeySettingMgr:GetRowByActionOrAxisName(actionOrAxisName, 0, true)
      if settingTableRow then
        self._wtTxt:SetText(settingTableRow.FunctionName)
      else
        self._wtTxt:Collapsed()
      end
    else
      local DFMGameplayInputManager = UDFMGameplayInputManager.Get(GetGameInstance())
      local InputTrigger = DFMGameplayInputManager:GetBestInputTriggerByName(actionOrAxisName, true)
      local GamepadKeyMappingTableRow
      if InputTrigger then
        GamepadKeyMappingTableRow = InputTrigger:GetDefaultInputMappingData()
      end
      if GamepadKeyMappingTableRow then
        self._wtTxt:SetText(GamepadKeyMappingTableRow.FunctionName)
      else
        self._wtTxt:Collapsed()
      end
    end
  end
  self._wtKeyIconBox:InitByActionOrAxisName(actionOrAxisName, 0.0, true, 0.0, true)
end

-- Original source @InputSummaryItemHD.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:GetReddotContainer]
InputSummaryItemHD.GetReddotContainer = function(self)
  return self._wtReddotContainer
end

-- Original source @InputSummaryItemHD.lua, lines 251-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:OnClose]
InputSummaryItemHD.OnClose = function(self)
  loginfo("InputSummaryItemHD:OnClose()", self)
  self:RemoveBindings()
end

-- Original source @InputSummaryItemHD.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:Destroy]
InputSummaryItemHD.Destroy = function(self)
  loginfo("InputSummaryItemHD:Destroy()", self)
end

-- Original source @InputSummaryItemHD.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:SetDisplayName]
InputSummaryItemHD.SetDisplayName = function(self, inName)
  self._wtTxt:SetText(inName)
end

-- Original source @InputSummaryItemHD.lua, lines 264-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:ResetDisplayName]
InputSummaryItemHD.ResetDisplayName = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local displayName = self._displayName or inputMonitor:GetDisplayActionDisplayName(self._actionName)
  self._wtTxt:SetText(displayName)
end

-- Original source @InputSummaryItemHD.lua, lines 270-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:OnDeactivate]
InputSummaryItemHD.OnDeactivate = function(self)
  self:RemoveBindings()
end

-- Original source @InputSummaryItemHD.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:OnShow]
InputSummaryItemHD.OnShow = function(self)
  self:_RefreshVisibility()
end

-- Original source @InputSummaryItemHD.lua, lines 280-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:OnHide]
InputSummaryItemHD.OnHide = function(self)
end

-- Original source @InputSummaryItemHD.lua, lines 283-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:RemoveBindings]
InputSummaryItemHD.RemoveBindings = function(self)
  self.eventProxy = nil
  if self._reddotProxy then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddotProxy)
    self._reddotProxy = nil
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @InputSummaryItemHD.lua, lines 298-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:SetLongPressBinding]
InputSummaryItemHD.SetLongPressBinding = function(self, ActionHandle, caller, actionName)
  if not (ActionHandle and caller) or not actionName then
    return
  end
  self._actionHandle = ActionHandle
  self._actionCaller = caller
  self._actionName = actionName
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local mapping = inputMonitor:GetBestKeyMappingForDisplayAction(actionName)
  if not mapping.bHold then
    self._wtKeyIconBox:BP_ShowHoldProgressBarTips(false)
    if self._HoldInputHandle ~= -1 then
      self:RemoveHoldInputActionBinding(self._HoldInputHandle)
      self._HoldInputHandle = nil
    end
    return
  end
  if ActionHandle then
    self._HoldInputHandle = ActionHandle
    if self._wtKeyIconBox then
      self._wtKeyIconBox:BP_ShowHoldProgressBarTips(true)
      caller:AddHoldInputActionProgressedBinding(ActionHandle, self.OnConfirmBtnInLongPressing, self)
      caller:AddHoldInputActionReleaseBinding(ActionHandle, self.OnConfirmBtnLongPressFinished, self)
    end
  end
end

-- Original source @InputSummaryItemHD.lua, lines 327-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:OnConfirmBtnInLongPressing]
InputSummaryItemHD.OnConfirmBtnInLongPressing = function(self, Percent)
  if self._wtKeyIconBox then
    self._wtKeyIconBox:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @InputSummaryItemHD.lua, lines 333-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemHD][string:OnConfirmBtnLongPressFinished]
InputSummaryItemHD.OnConfirmBtnLongPressFinished = function(self)
  if self._wtKeyIconBox then
    self._wtKeyIconBox:BP_UpdateProgressBar(0)
  end
end

return InputSummaryItemHD
