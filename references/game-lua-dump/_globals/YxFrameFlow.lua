-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @YxFrameFlow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local YxFrameFlow = {}

-- Original source @YxFrameFlow.lua, lines 12-20.
-- First live path: PRIMARY._G[string:YxFrameFlow][string:InitYxFramework]
YxFrameFlow.YxFrameFlow_InitYxFramework = function()
  print("-------------- InitYxFramework Start --------------")
  LuaDriver:Init()
  bYxFrameInited = true
  tickctl = LuaTickController:Get()
  tickfunc = tickctl.Tick
  print("-------------- InitYxFramework End !! --------------")
end

-- Original source @YxFrameFlow.lua, lines 26-32.
-- First live path: PRIMARY._G[string:YxFrameFlow][string:TickYxFramework]
YxFrameFlow.YxFrameFlow_TickYxFramework = function(delta)
  if bYxFrameInited then
    tickfunc(tickctl, delta)
  end
end

-- Original source @YxFrameFlow.lua, lines 37-41.
-- First live path: PRIMARY._G[string:YxFrameFlow][string:DestroyYxFramework]
YxFrameFlow.YxFrameFlow_DestroyYxFramework = function()
  print("-------------- DestroyYxFramework Start --------------")
  LuaDriver:ReleaseAll()
  print("-------------- DestroyYxFramework End !! -------------")
end

return YxFrameFlow
