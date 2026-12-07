-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg
-- Debug sources: @CommonSkipOverBg.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSkipOverBg = {}

-- Original source @CommonSkipOverBg.lua, lines 20-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:Ctor]
CommonSkipOverBg.Ctor = function(self)
  self._wtSkipBtn = self:Wnd("Button_134", UIButton)
  if IsHD() then
    self._wtPCSkipTxt = self:Wnd("wtSkipText_PCOnly", UITextBlock)
    self._wtInputSummaryHBox = self:Wnd("wtInputSummaryHBox", UIWidgetBase)
    self._wtCanvasPanel = self:Wnd("CanvasPanel_979", UIWidgetBase)
    self._skipTextDisplayData_Gamepad = {
      bisValid = true,
      iconActionName = nil,
      iconDisplayText = nil,
      bHidenIcon = false,
      bHidenText = false
    }
    self._tmpActionRegs = {}
    self._bAllowedRegNewNavConfig = true
    self._defaultKeyIcon = "JumpOver_Gamepad"
  else
    self._wtPhoneSkipTxt = self:Wnd("wtSkipText", UITextBlock)
  end
  self._needKeepBtn = true
  self._callBackIns = nil
  self._bShowSkipTxt = true
  self._overrideSkipText = nil
end

-- Original source @CommonSkipOverBg.lua, lines 60-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:OnOpen]
CommonSkipOverBg.OnOpen = function(self)
  if IsHD() then
    self:AddSummaries({
      self._defaultKeyIcon
    }, {
      self._callBackIns
    })
  end
end

-- Original source @CommonSkipOverBg.lua, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:OnClose]
CommonSkipOverBg.OnClose = function(self)
  self:RemoveAllLuaEvent()
  self:RemoveJumpInputAction()
end

-- Original source @CommonSkipOverBg.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:OnShow]
CommonSkipOverBg.OnShow = function(self)
  self._wtSkipBtn:Event("OnClicked", self._OnSkipBtnClick, self)
end

-- Original source @CommonSkipOverBg.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:_OnSkipBtnClick]
CommonSkipOverBg.OnSkipBtnClick = function(self)
  if not self._needKeepBtn then
    Facade.UIManager:CloseUI(self)
  end
  if self._callBackIns then
    self._callBackIns()
  end
end

-- Original source @CommonSkipOverBg.lua, lines 98-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:AddJumpInputAction]
CommonSkipOverBg.AddJumpInputAction = function(self)
  if IsHD() and not self._skipHandle then
    self._skipHandle = self:AddInputActionBinding("JumpOver", EInputEvent.IE_Pressed, self._OnSkipBtnClick, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @CommonSkipOverBg.lua, lines 112-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:RemoveJumpInputAction]
CommonSkipOverBg.RemoveJumpInputAction = function(self)
  if self._skipHandle then
    self:RemoveInputActionBinding(self._skipHandle)
    self._skipHandle = nil
  end
end

-- Original source @CommonSkipOverBg.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:SetKeepSelfOnClick]
CommonSkipOverBg.SetKeepSelfOnClick = function(self, bKeep)
  self._needKeepBtn = bKeep or false
end

-- Original source @CommonSkipOverBg.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:BindClickEvent]
CommonSkipOverBg.BindClickEvent = function(self, fCallBack, caller, ...)
  self._callBackIns = SafeCallBack(fCallBack, caller, ...)
end

-- Original source @CommonSkipOverBg.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:RemoveClickEvent]
CommonSkipOverBg.RemoveClickEvent = function(self)
  self._callBackIns = nil
end

-- Original source @CommonSkipOverBg.lua, lines 131-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:SetOverrideSkipText]
CommonSkipOverBg.SetOverrideSkipText = function(self, text)
  if self._overrideSkipText ~= text then
    self._overrideSkipText = text
    local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    self:_handleInputTypeChanged(curInputType)
  end
end

-- Original source @CommonSkipOverBg.lua, lines 140-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:SetPCSkipText]
CommonSkipOverBg.SetPCSkipText = function(self, text)
  if isvalid(self._wtSkipText_PCOnly) then
    self._wtSkipText_PCOnly:SetText(text)
  end
end

-- Original source @CommonSkipOverBg.lua, lines 146-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:SetEnableSkipTxt]
CommonSkipOverBg.SetEnableSkipTxt = function(self, bShowSkipTxt)
  self._bShowSkipTxt = bShowSkipTxt
  self:ToggleSkipTxt(self._bShowSkipTxt)
end

-- Original source @CommonSkipOverBg.lua, lines 151-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:ToggleSkipTxt]
CommonSkipOverBg.ToggleSkipTxt = function(self, bShowSkipTxt)
  if bShowSkipTxt then
    if IsHD() then
      if not hasdestroy(self._wtPhoneSkipTxt) then
        self._wtPhoneSkipTxt:Collapsed()
      end
      if not hasdestroy(self._wtPCSkipTxt) then
        if WidgetUtil.IsGamepad() then
          self._wtPCSkipTxt:Collapsed()
        else
          local btnStr = self._overrideSkipText or Module.Reward.Config.Loc.SpaceToContinue
          self._wtPCSkipTxt:SelfHitTestInvisible()
          self._wtPCSkipTxt:SetText(btnStr)
        end
      end
    else
      local btnStr = self._overrideSkipText or Module.Reward.Config.Loc.SpaceToSkip
      self._wtPhoneSkipTxt:SelfHitTestInvisible()
      self._wtPhoneSkipTxt:SetText(btnStr)
    end
  else
    if IsHD() and not hasdestroy(self._wtPCSkipTxt) then
      self._wtPCSkipTxt:Collapsed()
    end
    if not hasdestroy(self._wtPhoneSkipTxt) then
      self._wtPhoneSkipTxt:Collapsed()
    end
  end
end

-- Original source @CommonSkipOverBg.lua, lines 184-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:SetEnableRegisterNewNavConfig]
CommonSkipOverBg.SetEnableRegisterNewNavConfig = function(self, bEnable)
  if IsHD() then
    self._bAllowedRegNewNavConfig = bEnable == true
  end
end

-- Original source @CommonSkipOverBg.lua, lines 190-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:OnShowBegin]
CommonSkipOverBg.OnShowBegin = function(self)
  if IsHD() and self:IsVisible() then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._handleInputTypeChanged, self))
    local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    self:_handleInputTypeChanged(curInputType)
    if self._bAllowedRegNewNavConfig and not self._NavConfigHandler then
      self._NavConfigHandler = WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
    end
  end
end

-- Original source @CommonSkipOverBg.lua, lines 204-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:OnHideBegin]
CommonSkipOverBg.OnHideBegin = function(self)
  if IsHD() then
    if self._OnNotifyInputTypeChangedHandle then
      UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
      self._OnNotifyInputTypeChangedHandle = nil
    end
    if self._NavConfigHandler then
      WidgetUtil.DisableDynamicNavConfig(self._NavConfigHandler)
      self._NavConfigHandler = nil
    end
  end
end

-- Original source @CommonSkipOverBg.lua, lines 217-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:ToggleInputSummaryVisibility]
CommonSkipOverBg.ToggleInputSummaryVisibility = function(self, bVisible)
  if IsHD() then
    if bVisible then
      self._wtInputSummaryHBox:Visible()
    else
      self._wtInputSummaryHBox:Collapsed()
    end
  end
end

-- Original source @CommonSkipOverBg.lua, lines 227-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:_handleInputTypeChanged]
CommonSkipOverBg.handleInputTypeChanged = function(self, inputType)
  if IsHD() and inputType == EGPInputType.Gamepad then
    self:ToggleSkipTxt(false)
    self:ToggleInputSummaryVisibility(self._bShowSkipTxt)
  else
    self:ToggleSkipTxt(self._bShowSkipTxt)
    self:ToggleInputSummaryVisibility(false)
  end
end

-- Original source @CommonSkipOverBg.lua, lines 237-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:AddSummaries]
CommonSkipOverBg.AddSummaries = function(self, actionNames, eventProxies)
  if IsHD() then
    self:RemoveSummaries()
    for index, actionName in ipairs(actionNames) do
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.InputSummaryItemHD, self._wtInputSummaryHBox)
      local summaryItem = getfromweak(weakUIIns)
      if not hasdestroy(summaryItem) then
        local eventProxy
        if eventProxies then
          eventProxy = eventProxies[index]
        end
        summaryItem:SetData(actionName, eventProxy, false, false, nil, nil)
        table.insert(self._tmpActionRegs, {
          actionName = actionName,
          summaryItem = summaryItem,
          summaryItemInsId = instanceId
        })
        if #self._tmpActionRegs > 1 then
          summaryItem:SetPadding(FMargin(50, 0, 0, 0))
        end
      end
    end
  end
end

-- Original source @CommonSkipOverBg.lua, lines 265-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:ResetSummaryData]
CommonSkipOverBg.ResetSummaryData = function(self, lastActionName, newActionName)
  if IsHD() then
    for _, reg in ipairs(self._tmpActionRegs) do
      if lastActionName == reg.actionName then
        reg.actionName = newActionName
        reg.summaryItem:SetData(newActionName)
      end
    end
  end
end

-- Original source @CommonSkipOverBg.lua, lines 276-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:RemoveSummaries]
CommonSkipOverBg.RemoveSummaries = function(self)
  if IsHD() then
    for _, reg in ipairs(self._tmpActionRegs) do
      if reg.summaryItemInsId then
        local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.InputSummaryItemHD, reg.summaryItemInsId)
        local uiIns = getfromweak(weakUIIns)
        if uiIns then
          uiIns:RemoveBindings()
        end
        reg.summaryItemInsId = nil
      end
    end
    table.empty(self._tmpActionRegs)
  end
end

-- Original source @CommonSkipOverBg.lua, lines 292-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:RemoveSummary]
CommonSkipOverBg.RemoveSummary = function(self, actionName)
  if IsHD() then
    local removeItem
    for _, reg in ipairs(self._tmpActionRegs) do
      if actionName == reg.actionName then
        local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.InputSummaryItemHD, reg.summaryItemInsId)
        local uiIns = getfromweak(weakUIIns)
        if uiIns then
          uiIns:RemoveBindings()
        end
        reg.summaryItemInsId = nil
        removeItem = reg
        break
      end
    end
    table.remove(self._tmpActionRegs, {removeItem})
  end
end

-- Original source @CommonSkipOverBg.lua, lines 312-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:DisableNavConfig]
CommonSkipOverBg.DisableNavConfig = function(self)
  if not IsHD() then
    return
  end
  if self._NavConfigHandler then
    WidgetUtil.DisableDynamicNavConfig(self._NavConfigHandler)
    self._NavConfigHandler = nil
  end
end

-- Original source @CommonSkipOverBg.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.FullScreen.CommonSkipOverBg][string:SetEnableFullScreenClickToJump]
CommonSkipOverBg.SetEnableFullScreenClickToJump = function(self, bEnable)
  self._wtSkipBtn:SetVisibility(bEnable and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
end

return CommonSkipOverBg
