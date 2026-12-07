-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_AliveCountLogic
-- Debug sources: @UIManager_AliveCountLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_AliveCountLogic = {}

-- Original source @UIManager_AliveCountLogic.lua, lines 23-34.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_AliveCountLogic][string:Ctor]
UIManager_AliveCountLogic.Ctor = function(self)
  self._clearTimeWhenUltimating = 0
  self._mapUINavID2AliveCount = {}
  self._mapUINavID2TokenIDMap = {}
  self._mapUINavID2ClearTimerHandle = {}
  self._mapWeakOwerIns2bSubHistory = setmetatable({}, weakmeta_key)
  self._mapLoadingGid2SubHistory = {}
  self._mapLoadingGid2ClearTimerHandle = {}
  self._mapUITokenID2IsLuaPendingKill = {}
end

-- Original source @UIManager_AliveCountLogic.lua, lines 36-46.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_AliveCountLogic][string:Destroy]
UIManager_AliveCountLogic.Destroy = function(self)
  self._mapUINavID2AliveCount = {}
  self._mapUINavID2TokenIDMap = {}
  self._mapUINavID2ClearTimerHandle = {}
  self._mapWeakOwerIns2bSubHistory = setmetatable({}, weakmeta_key)
  self._mapLoadingGid2SubHistory = {}
  self._mapLoadingGid2ClearTimerHandle = {}
  self._mapUITokenID2IsLuaPendingKill = {}
end

return UIManager_AliveCountLogic
