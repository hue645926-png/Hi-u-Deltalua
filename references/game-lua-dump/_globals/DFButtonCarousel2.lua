-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DFButtonCarousel2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFButtonCarousel2 = {}

-- Original source @DFButtonCarousel2.lua, lines 15-19.
-- First live path: PRIMARY._G[string:DFButtonCarousel2][string:Ctor]
DFButtonCarousel2.DFButtonCarousel2_Ctor = function(self)
  self._wtBtn = self:Wnd("DFButton_Icon", UIButton)
  UIThemeUtil.CheckIfAutoApplyTheme(self)
end

-- Original source @DFButtonCarousel2.lua, lines 21-28.
-- First live path: PRIMARY._G[string:DFButtonCarousel2][string:Event]
DFButtonCarousel2.DFButtonCarousel2_Event = function(self, delegateName, fCallback, caller, ...)
  if self._wtBtn then
    logframe("Start binding!!! DFButtonOnly:Event(delegateName, fCallback, caller, ...)", delegateName, fCallback, caller)
    self._wtBtn:Event(delegateName, fCallback, caller, ...)
  else
    logerror("Cant find Btn named [DFButton_Icon], Failed to DFButtonOnly:Event(delegateName, fCallback, caller, ...)")
  end
end

-- Original source @DFButtonCarousel2.lua, lines 30-37.
-- First live path: PRIMARY._G[string:DFButtonCarousel2][string:RemoveEvent]
DFButtonCarousel2.DFButtonCarousel2_RemoveEvent = function(self, delegateName)
  if self._wtBtn then
    logframe("Start unbinding!!! DFButtonCarousel2:RemoveEvent(delegateName)", delegateName)
    self._wtBtn:RemoveEvent(delegateName)
  else
    logerror("Cant find Btn named [DFButton_Icon], Failed to DFButtonCarousel2:RemoveEvent(delegateName)")
  end
end

-- Original source @DFButtonCarousel2.lua, lines 39-53.
-- First live path: PRIMARY._G[string:DFButtonCarousel2][string:SetIsEnabledStyle]
DFButtonCarousel2.DFButtonCarousel2_SetIsEnabledStyle = function(self, bEnabled)
  if self.__cppinst ~= nil then
    if bEnabled then
      self.__cppinst:SetStyle(0)
    else
      self.__cppinst:SetStyle(1)
    end
  end
end

-- Original source @DFButtonCarousel2.lua, lines 55-56.
-- First live path: PRIMARY._G[string:DFButtonCarousel2][string:OnClose]
DFButtonCarousel2.DFButtonCarousel2_OnClose = function(self)
end

return DFButtonCarousel2
