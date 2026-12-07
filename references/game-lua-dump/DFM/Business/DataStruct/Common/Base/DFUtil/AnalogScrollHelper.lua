-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.DataStruct.Common.Base.DFUtil.AnalogScrollHelper
-- Debug sources: @AnalogScrollHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AnalogScrollHelper = {}

-- Original source @AnalogScrollHelper.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.Common.Base.DFUtil.AnalogScrollHelper][string:New]
AnalogScrollHelper.New = function(ownerUI, scrollWidget, direction, scrollSpeed)
  return AnalogScrollHelper:NewIns(ownerUI, scrollWidget, direction, scrollSpeed)
end

-- Original source @AnalogScrollHelper.lua, lines 40-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.Common.Base.DFUtil.AnalogScrollHelper][string:Ctor]
AnalogScrollHelper.Ctor = function(self, ownerUI, scrollWidget, direction, scrollSpeed)
  self._ownerUI = makeweak(ownerUI)
  self._scrollWidget = makeweak(scrollWidget)
  self._direction = direction or "vertical"
  self._scrollSpeed = scrollSpeed or 60
  self._navGroup = nil
  self._inputActionBinding = nil
end

-- Original source @AnalogScrollHelper.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.Common.Base.DFUtil.AnalogScrollHelper][string:GetOwnerAndScrollWidget]
AnalogScrollHelper.GetOwnerAndScrollWidget = function(self)
  return getfromweak(self._ownerUI), getfromweak(self._scrollWidget)
end

-- Original source @AnalogScrollHelper.lua, lines 55-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.Common.Base.DFUtil.AnalogScrollHelper][string:OnShowBegin]
AnalogScrollHelper.OnShowBegin = function(self)
  if not IsHD() then
    return
  end
  local ownerUI, scrollWidget = self:GetOwnerAndScrollWidget()
  if not ownerUI or not scrollWidget then
    return
  end
  if not ownerUI:IsVisible() then
    return
  end
  self._navGroup = NavigationAgent.StaticCreateGroup(ownerUI, {
    id = "ScrollGroup",
    rootWidget = scrollWidget,
    members = {scrollWidget},
    scrollRecipient = scrollWidget,
    bShowSelector = false,
    scrollWithoutFocus = true
  })
  local axis = self._direction == "horizontal" and "Common_RightStickX_Gamepad" or "Common_RightStickY_Gamepad"
  local inputActionPriority
  if ownerUI.UISettings.UILayer == EUILayer.Stack then
    inputActionPriority = EDisplayInputActionPriority.UI_Stack
  elseif ownerUI.UISettings.UILayer == EUILayer.Pop then
    inputActionPriority = EDisplayInputActionPriority.UI_Pop
  end
  self._inputActionBinding = ownerUI:AddAxisInputActionBinding(axis, self.ProcessAxisInput, self, inputActionPriority)
end

-- Original source @AnalogScrollHelper.lua, lines 92-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.Common.Base.DFUtil.AnalogScrollHelper][string:OnHideBegin]
AnalogScrollHelper.OnHideBegin = function(self)
  if not IsHD() then
    return
  end
  local ownerUI, scrollWidget = self:GetOwnerAndScrollWidget()
  if ownerUI and self._inputActionBinding then
    ownerUI:RemoveInputActionBinding(self._inputActionBinding)
    self._inputActionBinding = nil
  end
  if self._navGroup then
    WidgetUtil.RemoveOneNavigationGroup(self._navGroup)
    self._navGroup = nil
  end
end

-- Original source @AnalogScrollHelper.lua, lines 107-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.Common.Base.DFUtil.AnalogScrollHelper][string:ProcessAxisInput]
AnalogScrollHelper.ProcessAxisInput = function(self, axisValue)
  if not IsHD() then
    return
  end
  local ownerUI, scrollWidget = self:GetOwnerAndScrollWidget()
  if not ownerUI or not scrollWidget then
    return
  end
  if axisValue == 0 then
    return
  end
  if not ownerUI:IsVisible() then
    return
  end
  if not scrollWidget:IsVisible() then
    return
  end
  if not (scrollWidget.GetScrollOffset and scrollWidget.GetScrollOffsetOfEnd) or not scrollWidget.SetScrollOffset then
    return
  end
  local offCurr = scrollWidget:GetScrollOffset()
  local offEnd = scrollWidget:GetScrollOffsetOfEnd()
  local offDesired = math.clamp(0, offCurr + axisValue * self._scrollSpeed, offEnd)
  scrollWidget:SetScrollOffset(offDesired)
end

return AnalogScrollHelper
