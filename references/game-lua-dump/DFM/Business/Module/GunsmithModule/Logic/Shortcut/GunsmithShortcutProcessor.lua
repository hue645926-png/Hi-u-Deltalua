-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Shortcut.GunsmithShortcutProcessor
-- Debug sources: @GunsmithShortcutProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithShortcutProcessor = {}

-- Original source @GunsmithShortcutProcessor.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Shortcut.GunsmithShortcutProcessor][string:Reset]
GunsmithShortcutProcessor.Reset = function(self)
  self._shortcutFocusSocket = nil
end

-- Original source @GunsmithShortcutProcessor.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Shortcut.GunsmithShortcutProcessor][string:SetShortcutFocusSocket]
GunsmithShortcutProcessor.SetShortcutFocusSocket = function(self, socket)
  self._shortcutFocusSocket = socket
end

-- Original source @GunsmithShortcutProcessor.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Shortcut.GunsmithShortcutProcessor][string:GetShortcutFocusSocket]
GunsmithShortcutProcessor.GetShortcutFocusSocket = function(self)
  return self._shortcutFocusSocket
end

-- Original source @GunsmithShortcutProcessor.lua, lines 84-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Shortcut.GunsmithShortcutProcessor][string:OnEventRemovePart]
GunsmithShortcutProcessor.OnEventRemovePart = function(self)
  local bIsValid = isvalid(self._shortcutFocusSocket)
  if not bIsValid then
    return
  end
  local itemID = self._shortcutFocusSocket:GetItemID()
  local itemGUID = self._shortcutFocusSocket:GetItemGUID()
  local socketGUID = self._shortcutFocusSocket:GetSocketGUID()
  local socketFlag = GunsmithUIContextLogic.GetSocketFlagBySocket(self._shortcutFocusSocket)
  local bUnlock = itemGUID and itemGUID ~= 0
  bUnlock = GunsmithPartMainLogic._InternalResolveUnEquipUnlock(itemID, socketGUID, socketFlag, bUnlock)
  GunsmithUIContextLogic.ProcessSyncRemovePartNode(socketGUID, bUnlock)
end

-- Original source @GunsmithShortcutProcessor.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Shortcut.GunsmithShortcutProcessor][string:OnEventRemoveAllPart]
GunsmithShortcutProcessor.OnEventRemoveAllPart = function(self)
  GunsmithUIContextLogic.ProcessRemoveAllPart()
end

return GunsmithShortcutProcessor
