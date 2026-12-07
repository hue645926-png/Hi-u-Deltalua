-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @TopBarHDIconBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarHDIconBtn = {}

-- Original source @TopBarHDIconBtn.lua, lines 105-110.
-- First live path: PRIMARY.debug.registry[number:20270]
TopBarHDIconBtn.TopBarHDIconBtn = function(self)
  self._wtTipsAnchor_HoverTips:HideTipsManually()
  if self._fCallbackIns then
    self._fCallbackIns()
  end
end

-- Original source @TopBarHDIconBtn.lua, lines 129-133.
-- First live path: PRIMARY.debug.registry[number:21115]
TopBarHDIconBtn.TopBarHDIconBtn__L129_133 = function(self)
  if self._fShowHoverCallbackIns then
    self._fShowHoverCallbackIns()
  end
end

-- Original source @TopBarHDIconBtn.lua, lines 135-139.
-- First live path: PRIMARY.debug.registry[number:4094]
TopBarHDIconBtn.TopBarHDIconBtn__L135_139 = function(self)
  if self._fHideHoverCallbackIns then
    self._fHideHoverCallbackIns()
  end
end

return TopBarHDIconBtn
