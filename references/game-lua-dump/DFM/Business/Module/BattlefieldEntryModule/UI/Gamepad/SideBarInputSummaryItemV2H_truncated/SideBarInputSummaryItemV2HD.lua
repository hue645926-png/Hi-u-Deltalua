-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>
-- Debug sources: @SideBarInputSummaryItemV2HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SideBarInputSummaryItemV2H_truncated = {}

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 14-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:Ctor]
SideBarInputSummaryItemV2H_truncated.Ctor = function(self)
  self._wtReddotPanel = self:Wnd("Panel_RedDot", UIWidgetBase)
  self._wtSummaryDescTxt = self:Wnd("TextBlockMain", UITextBlock)
  self._wtCommonHoverBg = self:Wnd("WBP_CommonHoverBg_V2", UIWidgetBase)
  self._fClickedCallbackIns = nil
  self._bAllowedRegisterShortcut = false
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 25-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:OnOpen]
SideBarInputSummaryItemV2H_truncated.OnOpen = function(self)
  self:_CollapsedDescription()
  Module.BattlefieldEntry.Config.evtOnSideBarExpand:AddListener(self._ExpandDescription, self)
  Module.BattlefieldEntry.Config.evtOnSideBarCollapsed:AddListener(self._CollapsedDescription, self)
  self:Event("OnMouseEnterEvent", self._OnMouseEnter, self)
  self:Event("OnMouseLeaveEvent", self._OnMouseLeave, self)
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 34-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:OnClose]
SideBarInputSummaryItemV2H_truncated.OnClose = function(self)
  self:_CollapsedDescription()
  Module.BattlefieldEntry.Config.evtOnSideBarExpand:RemoveListener(self._ExpandDescription)
  Module.BattlefieldEntry.Config.evtOnSideBarCollapsed:RemoveListener(self._CollapsedDescription)
  self:RemoveEvent("OnMouseEnterEvent")
  self:RemoveEvent("OnMouseLeaveEvent")
  self._fClickedCallbackIns = nil
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:_OnMouseEnter]
SideBarInputSummaryItemV2H_truncated.OnMouseEnter = function(self)
  if self._wtCommonHoverBg and not self._wtCommonHoverBg:IsVisible() then
    self._wtCommonHoverBg:SelfHitTestInvisible()
  end
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 51-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:_OnMouseLeave]
SideBarInputSummaryItemV2H_truncated.OnMouseLeave = function(self)
  if self._wtCommonHoverBg and self._wtCommonHoverBg:IsVisible() then
    self._wtCommonHoverBg:Collapsed()
  end
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 57-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:_OnClicked]
SideBarInputSummaryItemV2H_truncated.OnClicked = function(self)
  InputSummaryItemV2HD._OnClicked(self)
  if self._fClickedCallbackIns then
    self._fClickedCallbackIns()
  end
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 65-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:SetData]
SideBarInputSummaryItemV2H_truncated.SetData = function(self, actionName, eventProxy, iconID, reddot, lockData, displayData)
  InputSummaryItemV2HD.SetData(self, actionName, eventProxy, iconID, reddot, lockData, displayData)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if actionName and inputMonitor then
    local displayName = inputMonitor:GetDisplayActionDisplayName(actionName)
    if displayName then
      self._wtSummaryDescTxt:SetText(displayName)
    end
  end
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:GetReddotPanel]
SideBarInputSummaryItemV2H_truncated.GetReddotPanel = function(self)
  return self._wtReddotPanel
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:_ExpandDescription]
SideBarInputSummaryItemV2H_truncated.ExpandDescription = function(self)
  self:BP_SetFocusState(true)
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:_CollapsedDescription]
SideBarInputSummaryItemV2H_truncated.CollapsedDescription = function(self)
  self:BP_SetFocusState(false)
end

-- Original source @SideBarInputSummaryItemV2HD.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarInputSummaryItemV2H<truncated>][string:BindClickedCallBack]
SideBarInputSummaryItemV2H_truncated.BindClickedCallBack = function(self, fClickedCallbackIns)
  self._fClickedCallbackIns = fClickedCallbackIns
end

return SideBarInputSummaryItemV2H_truncated
