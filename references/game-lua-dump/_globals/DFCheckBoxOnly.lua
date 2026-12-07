-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFCheckBoxOnly.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFCheckBoxOnly = {}

-- Original source @DFCheckBoxOnly.lua, lines 15-19.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:Ctor]
DFCheckBoxOnly.DFCheckBoxOnly_Ctor = function(self)
  self._wtCheckBox = self:Wnd("DFCheckBox_Icon", UICheckBox)
  UIThemeUtil.CheckIfAutoApplyTheme(self)
end

-- Original source @DFCheckBoxOnly.lua, lines 28-35.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:Event]
DFCheckBoxOnly.DFCheckBoxOnly_Event = function(self, delegateName, fCallback, caller, ...)
  if self._wtCheckBox then
    logframe("Start binding!!! DFCheckBoxOnly:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller)
    self._wtCheckBox:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFCheckBox_Icon], Failed to DFCheckBoxOnly:Event(delegateName, fCallback, caller, ...)")
  end
end

-- Original source @DFCheckBoxOnly.lua, lines 38-45.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:RemoveEvent]
DFCheckBoxOnly.DFCheckBoxOnly_RemoveEvent = function(self, delegateName)
  if self._wtCheckBox then
    logframe("Start unbinding!!! DFCheckBoxOnly:RemoveEvent(delegateName)", delegateName)
    self._wtCheckBox:RemoveEvent(delegateName)
  else
    logerror("Cant find Btn named [DFCheckBox_Icon], Failed to DFCheckBoxOnly:RemoveEvent(delegateName)")
  end
end

-- Original source @DFCheckBoxOnly.lua, lines 52-56.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:SetCallback]
DFCheckBoxOnly.DFCheckBoxOnly_SetCallback = function(self, fCallback, inst)
  if self._wtCheckBox then
    self._wtCheckBox:SetCallback(fCallback, inst)
  end
end

-- Original source @DFCheckBoxOnly.lua, lines 62-67.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:SetIsChecked]
DFCheckBoxOnly.DFCheckBoxOnly_SetIsChecked = function(self, bIsChecked, bTriggerCallback)
  bTriggerCallback = setdefault(bTriggerCallback, true)
  if self._wtCheckBox then
    self._wtCheckBox:SetIsChecked(bIsChecked, bTriggerCallback)
  end
end

-- Original source @DFCheckBoxOnly.lua, lines 70-72.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:SetChildHandle]
DFCheckBoxOnly.DFCheckBoxOnly_SetChildHandle = function(self, childHandle)
  self._childHandle = childHandle
end

-- Original source @DFCheckBoxOnly.lua, lines 73-75.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:GetChildHandle]
DFCheckBoxOnly.DFCheckBoxOnly_GetChildHandle = function(self)
  return self._childHandle
end

-- Original source @DFCheckBoxOnly.lua, lines 76-81.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:SetSelectState]
DFCheckBoxOnly.DFCheckBoxOnly_SetSelectState = function(self, state)
  if state == false then
    self._childHandle = nil
  end
  self:SetIsChecked(state, false)
end

-- Original source @DFCheckBoxOnly.lua, lines 84-85.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:OnClose]
DFCheckBoxOnly.DFCheckBoxOnly_OnClose = function(self)
end

-- Original source @DFCheckBoxOnly.lua, lines 87-93.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:GetIsChecked]
DFCheckBoxOnly.DFCheckBoxOnly_GetIsChecked = function(self)
  if self._wtCheckBox then
    return self._wtCheckBox:GetIsChecked()
  else
    return false
  end
end

-- Original source @DFCheckBoxOnly.lua, lines 95-99.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:SetPreciseTap]
DFCheckBoxOnly.DFCheckBoxOnly_SetPreciseTap = function(self)
  if self._wtCheckBox then
    self._wtCheckBox:SetCppValue("TouchMethod", EButtonTouchMethod.PreciseTap)
  end
end

-- Original source @DFCheckBoxOnly.lua, lines 102-106.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:SelfClick]
DFCheckBoxOnly.DFCheckBoxOnly_SelfClick = function(self)
  if IsHD() and self._wtCheckBox then
    self._wtCheckBox:SelfClick()
  end
end

-- Original source @DFCheckBoxOnly.lua, lines 110-114.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:ClearSound]
DFCheckBoxOnly.DFCheckBoxOnly_ClearSound = function(self)
  if self._wtCheckBox then
    self._wtCheckBox:ClearSound()
  end
end

-- Original source @DFCheckBoxOnly.lua, lines 116-137.
-- First live path: PRIMARY._G[string:DFCheckBoxOnly][string:AddDisplayKeyIconBox]
DFCheckBoxOnly.DFCheckBoxOnly_AddDisplayKeyIconBox = function(self, actionName, bShowNoneKey, keyIconHeight, bOnlyDisplayOnGamepad)
  bShowNoneKey = setdefault(bShowNoneKey, true)
  keyIconHeight = setdefault(keyIconHeight, 0)
  bOnlyDisplayOnGamepad = setdefault(bOnlyDisplayOnGamepad, true)
  if DFHD_LUA == 1 then
    local keyIconSlot = self:Wnd("KeyIconSlot", UIWidgetBase)
    if keyIconSlot then
      local weakIns = Facade.UIManager:GetSubUI(self, UIName2ID.HDKeyIconBox, 1)
      local uiIns = getfromweak(weakIns)
      if not uiIns then
        weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.HDKeyIconBox, keyIconSlot, 1)
        uiIns = getfromweak(weakIns)
      end
      if uiIns then
        uiIns:SetOnlyDisplayOnGamepad(bOnlyDisplayOnGamepad)
        uiIns:InitByDisplayInputActionName(actionName, bShowNoneKey, keyIconHeight, true)
      end
    end
  end
end

return DFCheckBoxOnly
