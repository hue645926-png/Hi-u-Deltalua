-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UISizeBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UISizeBox = {}

-- Original source @UISizeBox.lua, lines 9-11.
-- First live path: PRIMARY._G[string:UISizeBox][string:GetHeightOverride].<upvalue:xxww_>
UISizeBox.UISizeBox_GetHeightOverride = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @UISizeBox.lua, lines 13-16.
-- First live path: PRIMARY._G[string:UISizeBox][string:GetHeightOverride]
UISizeBox.UISizeBox_GetHeightOverride__L13_16 = function(self)
  xxww_("UISizeBox:GetHeightOverride")
  return self.__cppinst.HeightOverride
end

return UISizeBox
