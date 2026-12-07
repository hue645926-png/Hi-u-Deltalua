-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @RootUIBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RootUIBase = {}

-- Original source @RootUIBase.lua, lines 129-141.
-- First live path: PRIMARY._G[string:UECall_AddToPersistentFrameLayer]
RootUIBase.UECall_AddToPersistentFrameLayer = function(uiIns, zOrder, uiLayer)
  logframe("RootUIBase:UECall_AddToPersistentFrameLayer(uiIns, uiLayer, zOrder) Loading")
  if Facade.UIManager then
    Facade.UIManager:AddToFrameRoot(uiIns, zOrder, uiLayer)
    return true
  else
    return false
  end
end

return RootUIBase
