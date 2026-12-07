-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController
-- Debug sources: @LuaMemoize.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameController = {}

-- Original source @LuaMemoize.lua, lines 103-110.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController][string:_ins][string:GetGPPlayerController]
InGameController.ins_GetGPPlayerController = function(...)
  local ud = cache[f]
  if not ud or bCheckUD and type(ud) == "userdata" and not isvalid(ud) then
    ud = f(...)
    cache[f] = ud
  end
  return ud
end

return InGameController
