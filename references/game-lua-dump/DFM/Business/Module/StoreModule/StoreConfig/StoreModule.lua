-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoreModule.StoreConfig
-- Debug sources: @StoreModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoreConfig = {}

-- Original source @StoreModule.lua, lines 65-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoreModule.StoreConfig][string:evtStoreRecommendItemJumpClick][string:_registry_map_][function:function: 000000013F5FDB20].<key>
StoreConfig.evtStoreRecommendItemJumpClick_registry_map = function(arg1)
  local curKey
  if keyField ~= nil then
    if type(arg1) == "table" then
      curKey = arg1[keyField]
    end
  else
    curKey = arg1
  end
  if curKey ~= nil and self._lastFSRCutKeyMap[eventName] == curKey then
    return
  end
  self._lastFSRCutKeyMap[eventName] = curKey
  InGameController:Get():GameCameraCutForFSR(nil, eventName)
end

return StoreConfig
