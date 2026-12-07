-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD
-- Debug sources: @InputSummaryItemV2HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputSummaryItemV2HD = {}

-- Original source @InputSummaryItemV2HD.lua, lines 12-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:Ctor]
InputSummaryItemV2HD.Ctor = function(self)
  self._actionName = ""
  self._wtBtn = self:Wnd("_wtBtn", UIButton)
  self._wtBtn:Event("OnClicked", self._OnClicked, self)
  self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "_wtTipsAnchor", self._OnHovered, self._OnUnhovered, self)
  self._wtIcon = self:Wnd("_wtIcon", UIImage)
  self._wtReddotPanel = self
  self._bAllowedRegisterShortcut = true
  self._bShowGamepadHoverHint = true
end

-- Original source @InputSummaryItemV2HD.lua, lines 62-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:SetData]
InputSummaryItemV2HD.SetData = function(self, actionName, eventProxy, iconID, reddot, lockData, displayData, tipsHideKeyIcon)
  self._actionName = actionName
  self._lockData = lockData
  self._displayData = displayData
  self._eventProxy = eventProxy
  self._tipsHideKeyIcon = tipsHideKeyIcon
  if self._bAllowedRegisterShortcut then
    self._hAction = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, self._OnClicked, self, EDisplayInputActionPriority.UI_Stack)
  end
  if iconID then
    self._wtIcon:AsyncSetImageID(iconID)
  end
  if self._reddotProxy and self._reddotProxy:GetIsValid() then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddotProxy)
    self._reddotProxy = nil
  end
  if reddot and next(reddot) then
    self._reddotProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(self._wtReddotPanel, reddot)
  end
end

-- Original source @InputSummaryItemV2HD.lua, lines 101-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:TryUpdateWithLockData]
InputSummaryItemV2HD.TryUpdateWithLockData = function(self, lockData)
  local bLockUpdate = false
  self._lockData = lockData
  if self._lockData then
    if self._lockData:GetBindWidget() == nil then
      self._lockData:BindWidget(self)
      bLockUpdate = true
    elseif self._lockData:GetBindWidget() ~= self then
      self._lockData:UnbindWidget()
      self._lockData:BindWidget(self)
      bLockUpdate = true
    elseif self._lockData:GetBindWidget() == self then
      self._lockData:UpdateWidgetState()
      bLockUpdate = true
    end
  end
  if not bLockUpdate then
    if self.SetIsLocked then
      self:SetIsLocked(false)
    end
    if self.BP_SetIsLocked then
      self:BP_SetIsLocked(false)
    end
    if self.SetVisibility then
      self:SetVisibility(ESlateVisibility.Visible)
    end
  end
end

-- Original source @InputSummaryItemV2HD.lua, lines 130-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:OnClose]
InputSummaryItemV2HD.OnClose = function(self)
  loginfo("InputSummaryItemV2HD:OnClose()", self)
  self:RemoveBindings()
end

-- Original source @InputSummaryItemV2HD.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:Destroy]
InputSummaryItemV2HD.Destroy = function(self)
  loginfo("InputSummaryItemV2HD:Destroy()", self)
end

-- Original source @InputSummaryItemV2HD.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:OnDeactivate]
InputSummaryItemV2HD.OnDeactivate = function(self)
  self:RemoveBindings()
end

-- Original source @InputSummaryItemV2HD.lua, lines 143-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:RemoveBindings]
InputSummaryItemV2HD.RemoveBindings = function(self)
  self._eventProxy = nil
  if self._hAction then
    self:RemoveInputActionBinding(self._hAction)
    self._hAction = nil
  end
  self._wtTipsAnchor:HideTipsManually()
  if self._reddotProxy then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._reddotProxy)
    self._reddotProxy = nil
  end
  if self._lockData then
    self._lockData:Release()
    self._lockData = nil
  end
  if self._displayData then
    self._displayData:Release()
    self._displayData = nil
  end
end

-- Original source @InputSummaryItemV2HD.lua, lines 168-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:SetCanBeClicked]
InputSummaryItemV2HD.SetCanBeClicked = function(self, fConditionFunc, caller)
  if fConditionFunc then
    self._canBeClickedHandler = SafeCallBack(fConditionFunc, caller)
  else
    self._canBeClickedHandler = nil
  end
end

-- Original source @InputSummaryItemV2HD.lua, lines 176-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:IsCanBeClicked]
InputSummaryItemV2HD.IsCanBeClicked = function(self)
  if self._canBeClickedHandler then
    return self._canBeClickedHandler()
  end
  return true
end

-- Original source @InputSummaryItemV2HD.lua, lines 183-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:SetClickFailedHandler]
InputSummaryItemV2HD.SetClickFailedHandler = function(self, fHandler, caller)
  if fHandler then
    self._ClickFailedHandler = SafeCallBack(fHandler, caller)
  else
    self._ClickFailedHandler = nil
  end
end

-- Original source @InputSummaryItemV2HD.lua, lines 191-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:_OnCheckFailed]
InputSummaryItemV2HD.OnCheckFailed = function(self)
  if self._ClickFailedHandler then
    self._ClickFailedHandler()
  end
end

-- Original source @InputSummaryItemV2HD.lua, lines 198-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:SetEnableRegisterShortcut]
InputSummaryItemV2HD.SetEnableRegisterShortcut = function(self, bEnable)
  self._bAllowedRegisterShortcut = true == bEnable
end

-- Original source @InputSummaryItemV2HD.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.InputSummaryItemV2HD][string:SetGamepadHoverHint]
InputSummaryItemV2HD.SetGamepadHoverHint = function(self, bIsVisible)
  self._bShowGamepadHoverHint = true == bIsVisible
end

return InputSummaryItemV2HD
