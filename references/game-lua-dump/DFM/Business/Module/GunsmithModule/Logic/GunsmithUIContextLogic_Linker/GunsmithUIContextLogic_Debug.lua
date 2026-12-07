-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker
-- Debug sources: @GunsmithUIContextLogic_Debug.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextLogic_Linker = {}

-- Original source @GunsmithUIContextLogic_Debug.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsDebug]
GunsmithUIContextLogic_Linker.IsDebug = function()
  return GunsmithUIContextLogic.ENABLE_DEBUG_CONTEXT
end

-- Original source @GunsmithUIContextLogic_Debug.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetDebug]
GunsmithUIContextLogic_Linker.SetDebug = function(debug)
  GunsmithUIContextLogic.ENABLE_DEBUG_CONTEXT = debug
  CloseModuleType.bIsCloseDebugItemInfomation = debug
end

-- Original source @GunsmithUIContextLogic_Debug.lua, lines 30-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:DebugContext]
GunsmithUIContextLogic_Linker.DebugContext = function(messsage)
  if not GunsmithUIContextLogic.IsDebug() then
    return
  end
  logformaterr("-------------------debug context: %s----------------------------", messsage)
  local uiState = GunsmithUIContextLogic.GetUIState()
  local uiSimulateAnimState = GunsmithUIContextLogic.GetSimulateUIAnimState()
  logformaterr("uistate:%s simulate anim state:%s", uiState, uiSimulateAnimState)
  local focusSocketID = GunsmithUIContextLogic.GetFocusSocketID()
  logerror("focusSocketID:", focusSocketID)
  local weaponDescription4Frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  GunsmithUIContextLogic.DebugContext4WeaponDesctiption("desc-frontend", weaponDescription4Frontend)
  local weaponDescription4BackupServer = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  GunsmithUIContextLogic.DebugContext4WeaponDesctiption("desc-server", weaponDescription4BackupServer)
  local weaponDescription4BackupLocal = GunsmithUIContextLogic.GetWeaponDescription4BackupLocal()
  GunsmithUIContextLogic.DebugContext4WeaponDesctiption("desc-local", weaponDescription4BackupLocal)
  local weaponDescription4Sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  GunsmithUIContextLogic.DebugContext4WeaponDesctiption("desc-sync", weaponDescription4Sync)
  local socketSnapshot4Frontend = GunsmithUIContextLogic.GetWeaponSocketSnapshot4FrontEnd()
  GunsmithUIContextLogic.DebugContext4SocketSnapshot("frontend", socketSnapshot4Frontend)
  local socketSnapshot4Backup = GunsmithUIContextLogic.GetWeaponSocketSnapshot4Backup()
  GunsmithUIContextLogic.DebugContext4SocketSnapshot("backup", socketSnapshot4Backup)
end

-- Original source @GunsmithUIContextLogic_Debug.lua, lines 63-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:DebugContext4WeaponDesctiption]
GunsmithUIContextLogic_Linker.DebugContext4WeaponDesctiption = function(message, description)
  if description == nil then
    return
  end
  logformaterr("-------------------description: %s - %s ----------------------------", message, tostring(description))
  local skinID = GPModularWeaponDescLogic.GetSkinID(description)
  local fancyColorID = GPModularWeaponDescLogic.GetSkinFancyColorID(description)
  logformaterr("[%s] skinID:%d. fancyColorID:%d", message, skinID, fancyColorID)
  local allparts = description:GetAllParts()
  if allparts == nil then
    return
  end
  for _, value in ipairs(allparts) do
    logformaterr("[%s] itemID:%d. itemGUID:%d, socketGUID:%d, flag:%d", message, value.Itemid, value.GUID, value.SocketGUID, value.Flag)
  end
end

-- Original source @GunsmithUIContextLogic_Debug.lua, lines 84-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:DebugContext4SocketSnapshot]
GunsmithUIContextLogic_Linker.DebugContext4SocketSnapshot = function(message, snapshot)
  local sockets = snapshot:GetSockets()
  if null == sockets then
    return
  end
  local count = sockets:GetCount()
  logformaterr("-------------------socket snapshot: %s, count:%d----------------------------", message, count)
  for i = 1, count do
    local value = sockets:Get(i)
    local socketID = value:GetSocketID()
    local itemID = value:GetItemID()
    local itemGUID = value:GetItemGUID()
    local socketGUID = value:GetSocketGUID()
    local parent = GPModularWeaponDescLogic.DecodeParentSocketGUIDFromSocketGUID(socketGUID)
    local flag = value:GetFlag()
    logformaterr("[%s] socketID:%d, itemID:%d, guid:%d, socketGUID:%d, parent:%d, flag:%d", message, socketID, itemID, itemGUID, socketGUID, parent, flag)
  end
end

-- Original source @GunsmithUIContextLogic_Debug.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:DebugSocketHiddenInfo]
GunsmithUIContextLogic_Linker.DebugSocketHiddenInfo = function(messsage)
  if not GunsmithUIContextLogic.IsDebug() then
    return
  end
  logerror("--------GunsmithUIContextLogic.DebugSocketHiddenInfo--------", message)
end

return GunsmithUIContextLogic_Linker
