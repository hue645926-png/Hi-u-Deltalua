-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCheckBoxWithText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCheckBoxWithText = {}

-- Original source @DFCheckBoxWithText.lua, lines 16-21.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:Ctor]
DFCheckBoxWithText.DFCheckBoxWithText_Ctor = function(self)
  self._wtCheckBox = self:Wnd("DFCheckBox_Icon", UICheckBox)
  self._wtTextName = self:Wnd("DFTextBlock_Name", UITextBlock)
  UIThemeUtil.CheckIfAutoApplyTheme(self)
end

-- Original source @DFCheckBoxWithText.lua, lines 23-30.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:Event]
DFCheckBoxWithText.DFCheckBoxWithText_Event = function(self, delegateName, fCallback, caller, ...)
  if self._wtCheckBox then
    logframe("Start binding!!! DFCheckBoxWithText:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller)
    self._wtCheckBox:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFCheckBox_Icon], Failed to DFCheckBoxWithText:Event(delegateName, fCallback, caller, ...)")
  end
end

-- Original source @DFCheckBoxWithText.lua, lines 32-39.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:RemoveEvent]
DFCheckBoxWithText.DFCheckBoxWithText_RemoveEvent = function(self, delegateName)
  if self._wtCheckBox then
    logframe("Start unbinding!!! DFCheckBoxWithText:RemoveEvent(delegateName)", delegateName)
    self._wtCheckBox:RemoveEvent(delegateName)
  else
    logerror("Cant find Btn named [DFCheckBox_Icon], Failed to DFCheckBoxWithText:RemoveEvent(delegateName)")
  end
end

-- Original source @DFCheckBoxWithText.lua, lines 41-53.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:SetMainTitle]
DFCheckBoxWithText.DFCheckBoxWithText_SetMainTitle = function(self, text)
  self.btnMainTitle = text
  if self.BP_SetMainTitle then
    self:BP_SetMainTitle(text)
  elseif self._wtTextName then
    logframe("Start binding!!! DFCheckBoxWithText:SetText(text)", text)
    self._wtTextName:SetText(text)
  else
    logerror("Cant find Text named [DFTextBlock_Name], Failed to DFCheckBoxWithText:SetText(text)")
  end
end

-- Original source @DFCheckBoxWithText.lua, lines 55-67.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:SetStyle]
DFCheckBoxWithText.DFCheckBoxWithText_SetStyle = function(self, text, bCheckBox)
  self.btnMainTitle = text
  if self.BP_SetStyle then
    self:BP_SetStyle(text, bCheckBox)
  elseif self._wtTextName then
    logframe("Start binding!!! DFCheckBoxWithText:SetText(text)", text)
    self._wtTextName:SetText(text)
  else
    logerror("Cant find Text named [DFTextBlock_Name], Failed to DFCheckBoxWithText:SetText(text)")
  end
end

-- Original source @DFCheckBoxWithText.lua, lines 72-77.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:SetIsChecked]
DFCheckBoxWithText.DFCheckBoxWithText_SetIsChecked = function(self, bIsChecked, bTriggerCallback)
  bTriggerCallback = setdefault(bTriggerCallback, true)
  if self._wtCheckBox then
    self._wtCheckBox:SetIsChecked(bIsChecked, bTriggerCallback)
  end
end

-- Original source @DFCheckBoxWithText.lua, lines 80-84.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:SelfClick]
DFCheckBoxWithText.DFCheckBoxWithText_SelfClick = function(self)
  if IsHD() and self._wtCheckBox then
    self._wtCheckBox:SelfClick()
  end
end

-- Original source @DFCheckBoxWithText.lua, lines 87-91.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:GetIsChecked]
DFCheckBoxWithText.DFCheckBoxWithText_GetIsChecked = function(self)
  if self._wtCheckBox then
    return self._wtCheckBox:GetIsChecked()
  end
end

-- Original source @DFCheckBoxWithText.lua, lines 97-99.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:SetCanBeChecked]
DFCheckBoxWithText.DFCheckBoxWithText_SetCanBeChecked = function(self, fConditionFunc, inst)
  self._wtCheckBox:SetCanBeChecked(fConditionFunc, inst)
end

-- Original source @DFCheckBoxWithText.lua, lines 101-103.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:SetCheckedState]
DFCheckBoxWithText.DFCheckBoxWithText_SetCheckedState = function(self, CheckedState)
  self._wtCheckBox:SetCheckedState(CheckedState)
end

-- Original source @DFCheckBoxWithText.lua, lines 107-109.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:InitGroup]
DFCheckBoxWithText.DFCheckBoxWithText_InitGroup = function(self, groupId, groupIdx)
  self._wtCheckBox:InitGroup(groupId, groupIdx)
end

-- Original source @DFCheckBoxWithText.lua, lines 112-114.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:IsCanBeChecked]
DFCheckBoxWithText.DFCheckBoxWithText_IsCanBeChecked = function(self)
  return self._wtCheckBox:IsCanBeChecked()
end

-- Original source @DFCheckBoxWithText.lua, lines 116-117.
-- First live path: PRIMARY._G[string:DFCheckBoxWithText][string:OnClose]
DFCheckBoxWithText.DFCheckBoxWithText_OnClose = function(self)
end

return DFCheckBoxWithText
