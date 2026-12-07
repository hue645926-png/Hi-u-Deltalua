-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFButtonOnly.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFButtonOnly = {}

-- Original source @DFButtonOnly.lua, lines 15-19.
-- First live path: PRIMARY._G[string:DFButtonOnly][string:Ctor]
DFButtonOnly.DFButtonOnly_Ctor = function(self)
  self._wtBtn = self:Wnd("DFButton_Icon", UIButton)
  UIThemeUtil.CheckIfAutoApplyTheme(self)
end

-- Original source @DFButtonOnly.lua, lines 21-28.
-- First live path: PRIMARY._G[string:DFButtonOnly][string:Event]
DFButtonOnly.DFButtonOnly_Event = function(self, delegateName, fCallback, caller, ...)
  if self._wtBtn then
    logframe("Start binding!!! DFButtonOnly:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller)
    self._wtBtn:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFButton_Icon], Failed to DFButtonOnly:Event(delegateName, fCallback, caller, ...)")
  end
end

-- Original source @DFButtonOnly.lua, lines 30-37.
-- First live path: PRIMARY._G[string:DFButtonOnly][string:RemoveEvent]
DFButtonOnly.DFButtonOnly_RemoveEvent = function(self, delegateName)
  if self._wtBtn then
    logframe("Start unbinding!!! DFButtonOnly:RemoveEvent(delegateName)", delegateName)
    self._wtBtn:RemoveEvent(delegateName)
  else
    logerror("Cant find Btn named [DFButton_Icon], Failed to DFButtonOnly:RemoveEvent(delegateName)")
  end
end

-- Original source @DFButtonOnly.lua, lines 39-40.
-- First live path: PRIMARY._G[string:DFButtonOnly][string:OnClose]
DFButtonOnly.DFButtonOnly_OnClose = function(self)
end

return DFButtonOnly
