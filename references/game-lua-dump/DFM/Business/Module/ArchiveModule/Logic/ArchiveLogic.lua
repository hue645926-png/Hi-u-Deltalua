-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArchiveModule.Logic.ArchiveLogic
-- Debug source: @ArchiveLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArchiveModule/Logic/ArchiveLogic.lua
-- Native chunk: module_bytecode/000174_ArchiveLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArchive)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ArchiveLogic = {}

function ArchiveLogic.ProcessArchiveDescInternal(item)
  local itemFeature = item:GetFeature(EFeatureType.Default)
  local resultStr = ""
  if itemFeature and itemFeature:IsArchiveItem() then
    if not itemFeature:IsPlayerArchiveItem() then
      return item.description
    end
    local archiveInfo = item:GetArchiveInfo()
    if archiveInfo then
      local datetime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(archiveInfo.KillTimestamp)
      local rawMapTable = Facade.TableManager:GetTable("MapConfig")
      local mapConfig = rawMapTable[tostring(archiveInfo.MapID)]
      if mapConfig then
        local weaponItemInfo = archiveInfo.BeKilledType == 1 and ItemConfigTool.GetItemConfigById(archiveInfo.KillerWeaponID) or nil
        local bWeaponKill = archiveInfo.BeKilledType == 1 and weaponItemInfo ~= nil
        local bHasKiller = tostring(archiveInfo.KillerName) ~= "" and tostring(archiveInfo.KillerName) ~= tostring(archiveInfo.CharacterName)
        local customDesc = ItemConfigTool.GetCustomizedDogTagDesc(archiveInfo.CustomID)
        if customDesc then
          local bCustomDescHasKiller = string.find(customDesc, "{killer}") ~= nil
          local bCustomDescHasWeapon = string.find(customDesc, "{weapon}") ~= nil
          if not ((not (bCustomDescHasKiller and bHasKiller and bCustomDescHasWeapon) or not bWeaponKill) and (not (bCustomDescHasKiller and bHasKiller) or bCustomDescHasWeapon)) or not bCustomDescHasKiller and not bCustomDescHasWeapon then
            resultStr = StringUtil.Key2StrFormat(customDesc, {
              datetime = datetime,
              map = mapConfig.DisplayName,
              deceased = archiveInfo.CharacterName,
              killer = archiveInfo.KillerName,
              weapon = weaponItemInfo and weaponItemInfo.name or "",
              equipmentvalue = MathUtil.GetNumberFormatStr(archiveInfo.EquipmentValue)
            })
            return resultStr
          end
        end
        if not bWeaponKill then
          if bHasKiller then
            resultStr = StringUtil.Key2StrFormat(archiveInfo.EquipmentValue <= 0 and Module.Archive.Config.Loc.NormalDeathWithoutAmmo or Module.Archive.Config.Loc.NormalDeathWithoutAmmoWithEquipmentValue, {
              datetime = datetime,
              killer = archiveInfo.KillerName,
              map = mapConfig.DisplayName,
              deceased = archiveInfo.CharacterName,
              equipmentvalue = MathUtil.GetNumberFormatStr(archiveInfo.EquipmentValue)
            })
          else
            resultStr = StringUtil.Key2StrFormat(archiveInfo.EquipmentValue <= 0 and Module.Archive.Config.Loc.UnusualDeath or Module.Archive.Config.Loc.UnusualDeathWithEquipmentValue, {
              datetime = datetime,
              deceased = archiveInfo.CharacterName,
              map = mapConfig.DisplayName,
              equipmentvalue = MathUtil.GetNumberFormatStr(archiveInfo.EquipmentValue)
            })
          end
        else
          local bIsRequireAmmoWeapon = ItemHelperTool.IsRequireAmmoWeapon(archiveInfo.KillerWeaponID)
          local ammoItemInfo = bIsRequireAmmoWeapon and ItemConfigTool.GetItemConfigById(archiveInfo.KillerAmmoId) or nil
          if bIsRequireAmmoWeapon and ammoItemInfo then
            resultStr = StringUtil.Key2StrFormat(archiveInfo.EquipmentValue <= 0 and Module.Archive.Config.Loc.NormalDeathWithAmmo or Module.Archive.Config.Loc.NormalDeathWithAmmoWithEquipmentValue, {
              datetime = datetime,
              killer = archiveInfo.KillerName,
              weapon = weaponItemInfo.name,
              ammo = ammoItemInfo.name,
              map = mapConfig.DisplayName,
              deceased = archiveInfo.CharacterName,
              equipmentvalue = MathUtil.GetNumberFormatStr(archiveInfo.EquipmentValue)
            })
          elseif bIsRequireAmmoWeapon and 0 < archiveInfo.KillerAmmoLevel then
            resultStr = StringUtil.Key2StrFormat(archiveInfo.EquipmentValue <= 0 and Module.Archive.Config.Loc.NormalDeathWithAmmoLevel or Module.Archive.Config.Loc.NormalDeathWithAmmoLevelWithEquipmentValue, {
              datetime = datetime,
              killer = archiveInfo.KillerName,
              weapon = weaponItemInfo.name,
              ammo_level = archiveInfo.KillerAmmoLevel,
              map = mapConfig.DisplayName,
              deceased = archiveInfo.CharacterName,
              equipmentvalue = MathUtil.GetNumberFormatStr(archiveInfo.EquipmentValue)
            })
          else
            resultStr = StringUtil.Key2StrFormat(archiveInfo.EquipmentValue <= 0 and Module.Archive.Config.Loc.NormalDeath or Module.Archive.Config.Loc.NormalDeathWithEquipmentValue, {
              datetime = datetime,
              killer = archiveInfo.KillerName,
              weapon = weaponItemInfo.name,
              map = mapConfig.DisplayName,
              deceased = archiveInfo.CharacterName,
              equipmentvalue = MathUtil.GetNumberFormatStr(archiveInfo.EquipmentValue)
            })
          end
        end
      else
        logerror("ArchiveLogic.ProcessArchiveDescInternal mapConfig==nil!")
      end
    else
      logerror("ArchiveLogic.ProcessArchiveDescInternal archiveInfo==nil!")
    end
  end
  return resultStr
end

function ArchiveLogic.IsItemInBuyList(item)
  local result = false
  local buyList = Module.Archive.Field:GetBuyList()
  for k, v in pairs(buyList) do
    if v == item then
      result = true
    end
  end
  return result
end

function ArchiveLogic.GetItemCountInBuyList(id)
  local count = 0
  local buyList = Module.Archive.Field:GetBuyList()
  for k, v in pairs(buyList) do
    if v.id == id then
      count = count + 1
    end
  end
  return count
end

function ArchiveLogic.GetBuyListIdAndCount()
  local result = {}
  local buyList = Module.Archive.Field:GetBuyList()
  for _, item in pairs(buyList) do
    if not result[item.id] then
      result[item.id] = 1
    else
      result[item.id] = result[item.id] + 1
    end
  end
  return result
end

return ArchiveLogic
