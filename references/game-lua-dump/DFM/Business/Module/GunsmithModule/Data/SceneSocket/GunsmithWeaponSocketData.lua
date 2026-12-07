-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketData
-- Debug sources: @GunsmithWeaponSocketData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithWeaponSocketData = {}

-- Original source @GunsmithWeaponSocketData.lua, lines 14-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketData][string:Ctor]
GunsmithWeaponSocketData.Ctor = function(self)
end

-- Original source @GunsmithWeaponSocketData.lua, lines 17-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.SceneSocket.GunsmithWeaponSocketData][string:_InternalSetHiddenNode]
GunsmithWeaponSocketData.InternalSetHiddenNode = function(self, groupID, weaponID)
  self._bHiddenNode = GunsmithUIContextLogic.GetIsHiddenNode(self._validPartItemList, weaponID, groupID)
  if self._validPartItemList == nil then
    local errorMessage = string.format("SocketID: %d, SocketGUID: %d -- validPartItemList is nil!!!", self._socketID, self._socketGUID)
    GunsmithUIContextLogic.DebugSocketHiddenInfo(errorMessage)
  elseif self._bHiddenNode then
    local errorMessage = string.format("SocketID: %d, SocketGUID: %d -- validPartItemList is all Hidden!!!", self._socketID, self._socketGUID)
    GunsmithUIContextLogic.DebugSocketHiddenInfo(errorMessage)
  end
end

return GunsmithWeaponSocketData
