-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer_SOLChallenge
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer_SOLChallenge = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchChallengeItems_Start].<upvalue:log>.<upvalue:loginfo>
InventoryServer_SOLChallenge.FetchChallengeItems_Start = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer_SOLChallenge][string:_FetchRollServerProcessGridProps].<upvalue:logerror>
InventoryServer_SOLChallenge.FetchRollServerProcessGridProps = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return InventoryServer_SOLChallenge
