-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.UnLoadInGame.ProtoInGameWhielist
-- Debug sources: @ProtoInGameWhielist.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoInGameWhielist = {}

-- Original source @ProtoInGameWhielist.lua, lines 16-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.UnLoadInGame.ProtoInGameWhielist][string:IsInWhitelist]
ProtoInGameWhielist.IsInWhitelist = function(k)
  if k == nil then
    return false
  end
  local v = ProtoInGameWhielistConfig[k]
  return v == true
end

return ProtoInGameWhielist
