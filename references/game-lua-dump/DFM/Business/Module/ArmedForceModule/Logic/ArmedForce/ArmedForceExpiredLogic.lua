-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic
-- Debug source: @ArmedForceExpiredLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceExpiredLogic.lua
-- Native chunk: module_bytecode/000188_ArmedForceExpiredLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local ArmedForceExpiredLogic = {}

function ArmedForceExpiredLogic.CheckExpired(item)
  if item == nil then
    return false, false
  end
  local isExpired, expireTime = item:IsExpiredItem()
  local currentTimestamp = Facade.ClockManager:GetServerTimestamp()
  if item:IsWeaponFromItemType() then
    if isExpired and expireTime and expireTime < currentTimestamp then
      return true, false
    else
      return WeaponAssemblyTool.HasExpiredPartOnly(item:GetRawPropInfo()), true
    end
  elseif not isExpired then
    return false, false
  else
    return expireTime and expireTime < currentTimestamp, false
  end
end

function ArmedForceExpiredLogic.CheckIsTimeLimited(item)
  if item == nil then
    return false
  end
  local isExpired, expireTime = item:IsExpiredItem()
  if item:IsWeaponFromItemType() then
    if isExpired then
      return true
    end
    return WeaponAssemblyTool.HasExpirationPart(item:GetRawPropInfo())
  else
    return isExpired
  end
end

function ArmedForceExpiredLogic.CheckWeaponAndPartExpired(item)
  if item == nil or not item:IsWeaponFromItemType() then
    return false, false
  end
  local isExpired, expireTime = item:IsExpiredItem()
  local currentTimestamp = Facade.ClockManager:GetServerTimestamp()
  local bPartExpiredOnly = WeaponAssemblyTool.HasExpiredPartOnly(item:GetRawPropInfo())
  if isExpired and expireTime and expireTime < currentTimestamp then
    return true, bPartExpiredOnly
  else
    return false, bPartExpiredOnly
  end
end

return ArmedForceExpiredLogic
