-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.ItemStruct.ItemBase
-- Debug source: @ItemBase.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/ItemStruct/ItemBase.lua
-- Native chunk: module_bytecode/000082_ItemBase.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local UKismetSystemLibrary = import("KismetSystemLibrary")
local EItemState = import("EItemState")
local EDeadType = import("EDeadType")
local EArchiveAscription = import("EArchiveAscription")
local UGunPresetTableManager = import("GunPresetTableManager")
local UWeaponAssemblyBPLibrary = import("WeaponAssemblyBPLibrary")
local UAssembleWeaponDataLibrary = import("AssembleWeaponDataLibrary")
local UItemIDUtil = import("ItemIDUtil")
local UModularWeaponDesc = import("ModularWeaponDesc")
local UGPModularWeaponDesc = import("GPModularWeaponDesc")
local FWeaponDataAttribute = import("WeaponDataAttribute")
local FInventoryItemInfo = import("InventoryItemInfo")
local EItemInfoUpdatedReason = import("EItemInfoUpdatedReason")
local UGPBlueprintUtils = import("GPBlueprintUtils")
local ULootUtil = import("LootUtil")
local EPropertyClass = import("EPropertyClass")
local UHardwareParamHelper = import("HardwareParamHelper")
local UInventoryUtil = import("InventoryUtil")
local URedPackageConfigWrapper = import("RedPackageConfigWrapper")
local EItemBindType = import("EItemBindType")
local UHardwareParamHelper = import("HardwareParamHelper")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local SlotConfig = require("DFM.Business.DataStruct.InventoryStruct.SlotConfig")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local InGameController = require("DFM.YxFramework.Managers.GameFlow.InGameControl.InGameController")
local VehicleHelperTool = require("DFM.StandaloneLua.BusinessTool.VehicleHelperTool")
local RefUtil = require("DFM.YxFramework.Util.RefUtil")
local Time = require("DFM.Business.DataStruct.Common.Base.Time")
local LocalizeTool = require("DFM.StandaloneLua.BusinessTool.LocalizeTool")
local defaultItemIconPath = FSoftObjectPath()
ItemBase = class("ItemBase", LuaObject)
OverrideClassByDynamicUD(ItemBase, {
  "_solPresetID",
  FieldType.Integer
}, {
  "rootItem",
  FieldType.Table
}, {
  "socketGUID",
  FieldType.Integer
}, {
  "cabinetId",
  FieldType.Integer
}, {
  "gridId",
  FieldType.Integer
}, {
  "InSlot",
  FieldType.Table
}, {
  "RawDescObj",
  FieldType.Userdata
}, {
  "SocketId",
  FieldType.Integer
}, {
  "_archiveInfo",
  FieldType.Table
}, {
  "_extraRecord",
  FieldType.Table
}, {
  "coins",
  FieldType.Integer
}, {
  "remainTimes",
  FieldType.Integer
}, {
  "_bModularDescDirty",
  FieldType.Boolean
}, {
  "_bSkinDescFromrPropInfo",
  FieldType.Boolean
}, {
  "_curChosenIdx",
  FieldType.Integer
}, {
  "_feature",
  FieldType.Table
}, {
  "_itemUsingPlayerUin",
  FieldType.Integer
}, {
  "_itemUsingState",
  FieldType.Integer
}, {
  "_preUseAnimSeconds",
  FieldType.Float
}, {
  "_typePropList",
  FieldType.Table
}, {
  "_useFinishTime",
  FieldType.Float
}, {
  "aginBeginTime",
  FieldType.Integer
}, {
  "aginDuration",
  FieldType.Integer
}, {
  "aginType",
  FieldType.Integer
}, {
  "bIsCheck",
  FieldType.Boolean
}, {
  "bLegitGid",
  FieldType.Boolean
}, {
  "bNeedBuy",
  FieldType.Boolean
}, {
  "bUseRenderTexture",
  FieldType.Boolean
}, {
  "bindPlayerId",
  FieldType.Integer
}, {
  "bindType",
  FieldType.Integer
}, {
  "bitUsage",
  FieldType.String
}, {
  "canStack",
  FieldType.Boolean
}, {
  "canUse",
  FieldType.Boolean
}, {
  "commercializeType",
  FieldType.Integer
}, {
  "components",
  FieldType.Table
}, {
  "descAttrCount",
  FieldType.Integer
}, {
  "descCount",
  FieldType.Integer
}, {
  "description",
  FieldType.String
}, {
  "evtItemInfoUpdate",
  FieldType.Table
}, {
  "expireTimesTamp",
  FieldType.Integer
}, {
  "gameItemType",
  FieldType.Integer
}, {
  "gid",
  FieldType.Integer
}, {
  "id",
  FieldType.Integer
}, {
  "instanceId",
  FieldType.Integer
}, {
  "inventory",
  FieldType.Integer
}, {
  "itemAsset",
  FieldType.Userdata
}, {
  "itemDurableType",
  FieldType.Integer
}, {
  "itemFoldedIconPath",
  FieldType.Userdata
}, {
  "itemIconPath",
  FieldType.Userdata
}, {
  "itemMainTagID",
  FieldType.Integer
}, {
  "itemMainTagName",
  FieldType.String
}, {
  "itemMainType",
  FieldType.Integer
}, {
  "itemSpriteIcon",
  FieldType.String
}, {
  "itemSubTagID",
  FieldType.Integer
}, {
  "itemSubTagName",
  FieldType.String
}, {
  "itemSubType",
  FieldType.Integer
}, {
  "itemThirdType",
  FieldType.Integer
}, {
  "length",
  FieldType.Integer
}, {
  "localPickupFrame",
  FieldType.Integer
}, {
  "maxStackCount",
  FieldType.Integer
}, {
  "modifyParam",
  FieldType.Number
}, {
  "modifyParam2",
  FieldType.Number
}, {
  "modifyTimeStamp",
  FieldType.Number
}, {
  "name",
  FieldType.String
}, {
  "num",
  FieldType.Integer
}, {
  "previousNum",
  FieldType.Integer
}, {
  "priority",
  FieldType.Integer
}, {
  "quality",
  FieldType.Integer
}, {
  "rawPropInfo",
  FieldType.Table
}, {
  "reward_type",
  FieldType.Integer
}, {
  "shortName",
  FieldType.String
}, {
  "shortNameSec",
  FieldType.String
}, {
  "size",
  FieldType.Integer
}, {
  "sortWeight",
  FieldType.Integer
}, {
  "subName",
  FieldType.String
}, {
  "useCnt",
  FieldType.Integer
}, {
  "weight",
  FieldType.Number
}, {
  "width",
  FieldType.Integer
}, {
  "exceedPercent",
  FieldType.Number
}, {
  "modifyParamArena",
  FieldType.Number
}, {
  "modifyParam2Arena",
  FieldType.Number
})
ItemBase.evtItemInfoUpdate = LuaEvent:NewIns("ItemBase.evtItemInfoUpdate")
require("DFM.Business.DataStruct.InventoryStruct.ItemSlot")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
ItemBase.EItemRemoved = LuaEvent:NewIns("ItemBase.EItemRemoved")
ItemBase.EViewSearchState = {
  None = 0,
  Waiting = 1,
  Searching = 2,
  SearchingByTeammate = 3
}
ItemBase.SlotsNeedSearch = table.append({}, ULootUtil.GetSlotsNeedSearch({}))
ItemBase.bMirrorPreUseItemInfoToItem = UHardwareParamHelper.GetConsoleVariableRefBoolValue("DFM.UseItem.MirrorPreUseItemInfoToItem")
local UnSearchedItemID = UItemIDUtil.GetUnSearchedID()
local EViewSearchState = ItemBase.EViewSearchState

local function log(...)
  loginfo("[ItemBase]", ...)
end

local function logerr(...)
  logerror("[ItemBase]", ...)
end

local LOW_DURABILITY_PERCENT = 0.3
local bContainerUseFakeItemIDForUnSearchedItems = UHardwareParamHelper.GetConsoleVariableRefBoolValue("loot.ContainerUseFakeItemIDForUnSearchedItems")

function ItemBase:Ctor(id, num, gid, bNewAdded, groupID, bForceNotLegit)
  self.id = id or 0
  self:InternalSetGid(gid, bForceNotLegit)
  self.num = num or 1
  self.bindType = 1
  self.bindPlayerId = 0
  self.aginType = 0
  self.aginBeginTime = 0
  self.aginDuration = 0
  self.useCnt = 0
  self.priority = -1
  self.weight = 0
  self.expireTimesTamp = 0
  self.gainedTime = 0
  self._MPHeroItemSkinRawPropInfo = nil
  self.SocketId = 0
  self._itemUsingState = EItemState.ItemState_None
  self._itemUsingPlayerUin = 0
  self._curChosenIdx = 1
  self._typePropList = {}
  self._archiveInfo = {
    CharacterName = "",
    CharacterAvatarID = "",
    Ascription = EArchiveAscription.EArchiveAscription_None,
    BeKilledUin = 0,
    bBornInCurrentRoom = false,
    CustomID = 0,
    EquipmentValue = 0,
    CNKillTimestampUseUTC0 = false
  }
  self._extraRecord = {OwnerName = "", TimeStamp = 0}
  self._ownerPlayerId = 0
  self.coins = 0
  self.remainTimes = 0
  self._feature = nil
  self:_InitFeatureById(id)
  self:_LoadItemInfo()
  self._bModularDescDirty = true
  self.localPickupFrame = 0
  self.modifyTimeStamp = 0
  self.descCount = 0
  self.descAttrCount = 0
  self._itemUsingState = EItemState.ItemState_None
  self._useFinishTime = -1
  self._preUseAnimSeconds = 0
  self._reloadExtraDelay = 0
  self.previousNum = 0
  self.endUsingTime = 0
  self._bSkinDescFromrPropInfo = false
  self.searchDoneStamp = -1
  self.weaponRackInfo = nil
  self.footballSignature = nil
  self.paperPieceInfo = nil
  self.bNeedRefresh = false
end

function ItemBase:InternalSetGid(gid, bForceNotLegit)
  bForceNotLegit = setdefault(bForceNotLegit, false)
  if gid then
    self.instanceId = gid
    if bForceNotLegit then
      self.bLegitGid = false
    else
      self.bLegitGid = true
    end
  else
    self.instanceId = GetGid()
    self.bLegitGid = false
  end
  self.gid = self.instanceId
end

function ItemBase:SetupArchiveInfo(cppArchiveInfo)
  local archiveInfoTable = self._archiveInfo
  archiveInfoTable.CharacterName = cppArchiveInfo.CharacterName
  archiveInfoTable.Ascription = cppArchiveInfo.Ascription
  archiveInfoTable.CharacterAvatarID = cppArchiveInfo.CharacterAvatarID
  archiveInfoTable.CharacterAvatarLevel = cppArchiveInfo.CharacterAvatarLevel
  archiveInfoTable.MajorRankID = cppArchiveInfo.MajorRankID
  archiveInfoTable.BeKilledType = cppArchiveInfo.BeKilledType
  archiveInfoTable.KillerName = cppArchiveInfo.KillerName
  archiveInfoTable.KillerWeaponID = cppArchiveInfo.KillerWeaponID
  archiveInfoTable.KillTimestamp = not (not IsBuildRegionCN() or cppArchiveInfo.CNKillTimestampUseUTC0) and math.max(cppArchiveInfo.KillTimestamp - 28800, 0) or cppArchiveInfo.KillTimestamp
  archiveInfoTable.KillerAmmoId = cppArchiveInfo.KillerAmmoId
  archiveInfoTable.BeKilledUin = cppArchiveInfo.BeKilledUin
  archiveInfoTable.MapID = cppArchiveInfo.MapID
  archiveInfoTable.bBornInCurrentRoom = cppArchiveInfo.bBornInCurrentRoom
  archiveInfoTable.KillerAmmoLevel = cppArchiveInfo.KillerAmmoLevel
  archiveInfoTable.CustomID = cppArchiveInfo.CustomID
  archiveInfoTable.EquipmentValue = cppArchiveInfo.EquipmentValue
  archiveInfoTable.CNKillTimestampUseUTC0 = cppArchiveInfo.CNKillTimestampUseUTC0
  self.name = ItemConfigTool.GetCustomizedDogTagName(cppArchiveInfo.CustomID) or self.name
  log("SetupArchiveInfo", archiveInfoTable.CharacterName, archiveInfoTable.Ascription, archiveInfoTable.CharacterAvatarID, archiveInfoTable.BeKilledUin, archiveInfoTable.CustomID, archiveInfoTable.MajorRankID, archiveInfoTable.EquipmentValue, archiveInfoTable.CNKillTimestampUseUTC0)
end

function ItemBase:SetExtraRecord(extraRecord)
  self._extraRecord.OwnerName = extraRecord.OwnerName
  if IsBuildRegionCN() then
    self._extraRecord.TimeStamp = math.max(extraRecord.TimeStamp - 28800, 0)
  else
    self._extraRecord.TimeStamp = extraRecord.TimeStamp
  end
end

function ItemBase:SetupArchiveInfoByProp(propInfo)
  local propRecord = propInfo.record
  if propRecord then
    local recordType = propRecord.RecordType
    local ascription
    if recordType == PropRecordType.PropRecordPlayer then
      ascription = EArchiveAscription.EArchiveAscription_Player
    elseif recordType == PropRecordType.PropRecordAI then
      ascription = EArchiveAscription.EArchiveAscription_AI
    else
      ascription = EArchiveAscription.EArchiveAscription_None
    end
    self._archiveInfo = {
      CharacterName = propRecord.Owner,
      CharacterAvatarID = propRecord.AvatarID,
      Ascription = ascription,
      CharacterAvatarLevel = propRecord.OwnerLevel,
      MajorRankID = propRecord.MajorRankID,
      BeKilledType = propRecord.DeathReason,
      KillerName = propRecord.Killer,
      KillerWeaponID = propRecord.KillerWeaponID,
      KillTimestamp = not (not IsBuildRegionCN() or propRecord.CNKillTimestampUseUTC0) and math.max(propRecord.KillTimestamp - 28800, 0) or propRecord.KillTimestamp,
      KillerAmmoId = propRecord.KillerBulletID,
      KillerAmmoLevel = propRecord.KillerBulletLevel,
      BeKilledUin = 0,
      MapID = propRecord.MapID,
      bBornInCurrentRoom = false,
      CustomID = propRecord.CustomID,
      EquipmentValue = propRecord.EquipmentValue,
      CNKillTimestampUseUTC0 = propRecord.CNKillTimestampUseUTC0
    }
    self.name = ItemConfigTool.GetCustomizedDogTagName(propRecord.CustomID) or self.name
  else
    self._archiveInfo = {
      CharacterName = "",
      CharacterAvatarID = 0,
      Ascription = EArchiveAscription.EArchiveAscription_None,
      CharacterAvatarLevel = 0,
      MajorRankID = 0,
      BeKilledType = 0,
      KillerName = "",
      KillerWeaponID = 0,
      KillTimestamp = 0,
      KillerAmmoId = 0,
      KillerAmmoLevel = 0,
      BeKilledUin = 0,
      MapID = 0,
      CustomID = 0,
      EquipmentValue = 0,
      CNKillTimestampUseUTC0 = false
    }
  end
end

function ItemBase:GetArchiveInfo()
  return self._archiveInfo
end

function ItemBase:GetExtraRecord()
  return self._extraRecord
end

function ItemBase:GetOwnerPlayerId()
  return self._ownerPlayerId
end

local priorityTable = Facade.TableManager:GetTable("PropIDPriority")

function ItemBase:_CalItemPriority()
  local priorityRow
  local firstTwoDigitStr = tostring(self.itemMainType)
  priorityRow = priorityTable[firstTwoDigitStr]
  if not priorityRow then
    local firstFourDigitStr = self.itemMainType * 100 + self.itemSubType
    priorityRow = priorityTable[firstFourDigitStr]
  end
  if not priorityRow then
    return -1
  end
  return priorityRow.Priority
end

local luaKeys = {
  "subName",
  "shortName",
  "shortNameSec",
  "quality",
  "description",
  "length",
  "width",
  "bIsCheck",
  "bitUsage",
  "itemMainTagID",
  "itemSubTagID",
  "gameItemType",
  "name",
  "canUse",
  "maxStackCount",
  "sortWeight",
  "commercializeType",
  "modifyParam",
  "modifyParam2",
  "modifyParamArena",
  "modifyParam2Arena"
}
local rowKeys = {
  "SubName",
  "ShortName",
  "ShortNameSec",
  "Quality",
  "Description",
  "Length",
  "Width",
  "bIsCheck",
  "BitUsage",
  "TagFilterMain",
  "TagFilterSub",
  "GameItemType",
  "Name",
  "CanUsed",
  "MaxStackCount",
  "sortWeight",
  "CommercializeType",
  "ModifyParam",
  "ModifyParam2",
  "ModifyParamArena",
  "ModifyParam2Arena"
}
local FDFMCommonItemRow = import("DFMCommonItemRow")
local batchReadFunc = slua.genBatchReadFunc(FDFMCommonItemRow, rowKeys, luaKeys)

function ItemBase:_LoadItemInfo()
  local itemData = ItemConfigTool.GetItemConfigById(self.id)
  if not itemData then
    logerror(">>>> xhz >>>> Item basic info not found, check id: ", self.Id, debug.traceback())
    self.name = "INFO_NOT_FOUND"
    self.subName = "INFO_NOT_FOUND"
    self.shortName = "INFO_NOT_FOUND"
    self.shortNameSec = "INFO_NOT_FOUND"
    self.quality = ItemConfig.MinItemQuality
    self.description = "INFO_NOT_FOUND"
    self.length = 1
    self.width = 1
    self.bIsCheck = false
    self.bitUsage = ""
    self.size = self.length * self.width
    self.itemMainType = ItemHelperTool.GetMainTypeById(self.id) or 0
    self.itemSubType = ItemHelperTool.GetSubTypeById(self.id) or 0
    self.itemThirdType = ItemHelperTool.GetThirdTypeById(self.id) or 0
    self.itemDurableType = ItemHelperTool.GetMedicalDurableTypeById(self.id) or 0
    self.canStack = false
    self.maxStackCount = 1
    self.itemMainTagID = 0
    self.itemMainTagName = ""
    self.itemSubTagID = 0
    self.itemSubTagName = ""
    self.gameItemType = 0
    self.canUse = false
    self.sortWeight = 0
    self.commercializeType = 0
    self.modifyParam = 0
    self.modifyParam2 = 0
    self.modifyParamArena = 0
    self.modifyParam2Arena = 0
  else
    batchReadFunc(itemData, self)
    if self.quality < ItemConfig.MinItemQuality or self.quality > ItemConfig.MaxItemQuality then
      logerr(string.format("Item [%s] has wrong quality value [%d]", self.name, self.quality))
      self.quality = ItemConfig.MinItemQuality
    end
    self.weight = math.abs(itemData.Weight * self.num)
    self.size = self.length * self.width
    self.itemMainType = ItemHelperTool.GetMainTypeById(self.id)
    self.itemSubType = ItemHelperTool.GetSubTypeById(self.id)
    self.itemThirdType = ItemHelperTool.GetThirdTypeById(self.id)
    self.itemDurableType = ItemHelperTool.GetMedicalDurableTypeById(self.id)
    self.itemMainTagName = ItemConfigTool.GetItemTagName(self.itemMainTagID)
    self.itemSubTagName = ItemConfigTool.GetItemTagName(self.itemSubTagID)
    self.prefixName = ItemConfigTool.GetNamePrefix(self.itemMainType, self.itemSubType)
    if self.prefixName then
      self.name = StringUtil.SequentialFormat(Module.CommonWidget.Config.Loc.GameItemNameWithPrefix, self.prefixName, self.name)
    end
    self.canStack = 1 < self.maxStackCount
    if self.maxStackCount == 0 then
      self.maxStackCount = 1
    end
    local gameItemConfig = Server.CollectionServer:GetGameItemConfigById(self.id)
    if gameItemConfig then
      self.name = gameItemConfig.Name
      self.description = gameItemConfig.Description
      self.quality = gameItemConfig.Quality
    end
    if tostring(self.name):find("%[Term#") then
      self.name = LocalizeTool.ConvertTermText(self.name)
    end
  end
  self.itemAsset = self.id ~= UnSearchedItemID and ItemConfigTool.GetItemAssetById(self.id) or nil
  self.itemIconPath = defaultItemIconPath
  self.itemFoldedIconPath = defaultItemIconPath
  self.itemSpriteIcon = ""
  if self.itemAsset then
    self.itemIconPath = self.itemAsset.ItemIconPath
    self.itemFoldedIconPath = self.itemAsset.ItemIconPathAfterFold
  elseif self.id ~= UnSearchedItemID then
    loginfo("ItemBase:_LoadItemInfo unable to find CommonItemAssets for", self.id)
  end
  if self.itemAsset and self.itemAsset.ItemSpriteIcon then
    self.itemSpriteIcon = FLuaHelper.SoftObjectPtrToString(self.itemAsset.ItemSpriteIcon)
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    self.priority = self:_CalItemPriority()
  else
    self.priority = -1
  end
end

function ItemBase:SetRawPropInfo(propInfo, bBuildDescFromPropInfo)
  bBuildDescFromPropInfo = setdefault(bBuildDescFromPropInfo, true)
  if propInfo then
    self:SetModularDescDirty(true)
    self:_InitFeatureByProp(propInfo)
    self.rawPropInfo = propInfo
    self.num = propInfo.num
    if ItemOperaTool.CheckRunWarehouseLogic() then
      self.instanceId = propInfo.gid
      self.gid = propInfo.gid
    end
    self.components = self.rawPropInfo.components
    self.bindType = propInfo.bind_type or self.bindType
    self.bindPlayerId = propInfo.bind_player or self.bindPlayerId
    self.aginType = propInfo.aging_type or self.aginType
    self.aginBeginTime = propInfo.aging_begin_time or self.aginBeginTime
    self.aginDuration = propInfo.aging_duration or self.aginDuration
    self.useCnt = propInfo.use_cnt or self.useCnt
    self.bNeedBuy = propInfo.bNeedBuy or false
    self.expireTimesTamp = propInfo.expire_timestamp or self.expireTimesTamp
    self.gainedTime = propInfo.gained_time or self.gainedTime
    local defaultFeature = self:GetFeature(EFeatureType.Default)
    if defaultFeature then
      if defaultFeature:IsPlayerArchiveItem() then
        self:SetupArchiveInfoByProp(propInfo)
      end
      if defaultFeature:IsGoldNest() and propInfo.gold_egg_record then
        self._extraRecord.OwnerName = propInfo.gold_egg_record.owner
        if IsBuildRegionCN() then
          self._extraRecord.TimeStamp = math.max(propInfo.gold_egg_record.time - 28800, 0)
        else
          self._extraRecord.TimeStamp = propInfo.gold_egg_record.time
        end
      end
      if defaultFeature:IsRedEnvelope() then
        local times, coins = 0, 0
        times, coins = URedPackageConfigWrapper.GetRedEnvelopeTotalTimesAndCoins(propInfo.id, times, coins)
        self.remainTimes = times - propInfo.red_envelope.given_num
        self.coins = coins - propInfo.red_envelope.given_price
      end
      if defaultFeature:IsHongBao() then
        self.coins = propInfo.red_envelope.hongbao_price
        self._extraRecord.OwnerName = propInfo.red_envelope.sender_nick
      end
    end
    self._ownerPlayerId = propInfo.owner_player_id
    self:CalculateWeightByRawPropInfo()
    ItemBase.evtItemInfoUpdate:Invoke(self)
  else
    loginfo("[ItemBase:SetRawPropInfo] Pass a nil propinfo, item id:", self.id)
  end
end

function ItemBase:SetRawPropInfoCopyed(propinfo)
  self._rawPropInfo = propinfo
end

function ItemBase:CalculateWeightByRawPropInfo()
  local function GetWeightFromPropInfo(propInfo)
    if not propInfo.num then
      loginfo("propInfo num should not be zero,id = ", propInfo.id)
      
      return 0
    end
    local comTotalWeight = 0
    local num = math.max(propInfo.num, 1)
    local componentItem = ItemConfigTool.GetItemConfigById(propInfo.id)
    if componentItem then
      comTotalWeight = (componentItem.Weight or 0) * num
      for _, component in ipairs(propInfo.components) do
        comTotalWeight = comTotalWeight + GetWeightFromPropInfo(component.prop_data)
      end
    end
    return comTotalWeight
  end
  
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    local bulletWeight = 0
    local bullets = WeaponAssemblyTool.GetWeaponBullets(self:GetRawPropInfo())
    if not table.isempty(bullets) then
      for _, bulletPropInfo in ipairs(bullets) do
        local itemData = ItemConfigTool.GetItemConfigById(bulletPropInfo.id)
        if itemData then
          bulletWeight = bulletWeight + itemData.Weight * bulletPropInfo.num
        end
      end
    end
    self.weight = math.abs(GetWeightFromPropInfo(self.rawPropInfo)) + bulletWeight
  else
    local itemData = ItemConfigTool.GetItemConfigById(self.id)
    if itemData ~= nil then
      self.weight = math.abs(itemData.Weight * self.num)
    end
  end
end

function ItemBase:GetRawPropInfo()
  return self.rawPropInfo
end

function ItemBase:SetFakeIDs(itemID, GUID)
  self.id = itemID
  self.gid = GUID
  self:_InitFeatureById(itemID)
  self:_LoadItemInfo()
end

function ItemBase.SetWeaponSkinInfo2PropInfo(propinfo, skininfo)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.skinInfo = skininfo
end

function ItemBase.GetWeaponSkinInfoFromPropInfo(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return nil
  end
  local skinInfo = propinfo.weapon.skinInfo
  return skinInfo
end

function ItemBase.SetWeaponMysticalSkinInfo2PropInfo(propinfo, mysticalSkinInfo)
  if propinfo == nil then
    return
  end
  propinfo.mystical_skin_data = mysticalSkinInfo
end

function ItemBase.GetWeaponMysticalSkinInfoFromPropInfo(propinfo)
  if propinfo == nil then
    return nil
  end
  local mysticalSkinInfo = propinfo.mystical_skin_data
  return mysticalSkinInfo
end

function ItemBase.SetWeaponSkinID2PropInfo(propinfo, skinID)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.skin_id = skinID
end

function ItemBase.GetWeaponSkinIDFromPropInfo(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  local id = propinfo.weapon.skin_id
  return id
end

function ItemBase.SetWeaponSkinGUID2PropInfo(propinfo, skinGUID)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.skin_gid = skinGUID
end

function ItemBase.GetWeaponSkinGUIDFromPropInfo(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  local guid = propinfo.weapon.skin_gid
  return guid
end

function ItemBase.SetWeaponPendantID2PropInfo(propinfo, pendantID)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.pendant_id = pendantID
end

function ItemBase.GetWeaponPendantIDFromPropInfo(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  if ItemHelperTool.GetMainTypeById(propinfo.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(propinfo.id) == ItemConfig.EAdapterItemType.Pendant then
    return propinfo.id
  end
  return propinfo.weapon.pendant_id
end

function ItemBase.SetWeaponPendantGUID2PropInfo(propinfo, pendantGUID)
  if propinfo == nil or propinfo.weapon == nil then
    return
  end
  propinfo.weapon.pendant_gid = pendantGUID
end

function ItemBase.GetWeaponPendantGUIDFromPropInfo(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  if ItemHelperTool.GetMainTypeById(propinfo.id) == EItemType.Adapter and ItemHelperTool.GetSubTypeById(propinfo.id) == ItemConfig.EAdapterItemType.Pendant then
    return propinfo.gid
  end
  return propinfo.weapon.pendant_gid
end

function ItemBase.SetWeaponMysticalPendantInfo2PropInfo(propinfo, mysticalPendantInfo)
  if propinfo == nil then
    return
  end
  propinfo.mystical_pendant_data = mysticalPendantInfo
end

function ItemBase.GetWeaponMysticalPendantInfoFromPropInfo(propinfo)
  if propinfo == nil then
    return nil
  end
  return propinfo.mystical_pendant_data
end

function ItemBase:Get_PropInfo_Weapon_SkinID()
  local propinfo = self:GetRawPropInfo()
  local id = ItemBase.GetWeaponSkinIDFromPropInfo(propinfo)
  return id
end

function ItemBase:Get_PropInfo_Weapon_SkinGUID()
  local propinfo = self:GetRawPropInfo()
  local guid = ItemBase.GetWeaponSkinGUIDFromPropInfo(propinfo)
  return guid
end

function ItemBase:Get_PropInfo_Weapon_PendantID()
  local propinfo = self:GetRawPropInfo()
  local id = ItemBase.GetWeaponPendantIDFromPropInfo(propinfo)
  return id
end

function ItemBase:Get_PropInfo_Weapon_PendantGUID()
  local propinfo = self:GetRawPropInfo()
  local guid = ItemBase.GetWeaponPendantGUIDFromPropInfo(propinfo)
  return guid
end

function ItemBase:Get_PropInfo_Weapon_SkinInfo()
  local skinInfo = ItemBase.GetWeaponSkinInfoFromPropInfo(self:GetRawPropInfo())
  return skinInfo
end

function ItemBase:Get_PropInfo_Weapon_MysticalSkinInfo()
  local mysticalSkinInfo = ItemBase.GetWeaponMysticalSkinInfoFromPropInfo(self:GetRawPropInfo())
  return mysticalSkinInfo
end

function ItemBase:Get_PropInfo_Weapon_MysticalPendantInfo()
  local mysticalPendantInfo = ItemBase.GetWeaponMysticalPendantInfoFromPropInfo(self:GetRawPropInfo())
  return mysticalPendantInfo
end

function ItemBase:SetRawCppInfo(cppInfo)
  local cppItemId = UItemIDUtil.ToUint64(cppInfo.ItemId)
  local bRefreshItemId = false
  if bContainerUseFakeItemIDForUnSearchedItems then
    bRefreshItemId = self.id ~= cppItemId
    if bRefreshItemId then
      self.id = cppItemId
      self:_InitFeatureById(cppItemId)
      self:_LoadItemInfo()
      loginfo("ItemBase:SetRawCppInfo refresh itemID for", self:ToString())
    end
    if cppItemId == UnSearchedItemID then
      self.length = cppInfo.ItemSpaceLocation.Length
      self.width = cppInfo.ItemSpaceLocation.Height
      self.size = self.length * self.width
    end
    if ItemBase.GetSearchStateByItemInfo(cppInfo) == EViewSearchState.None and self.id == UnSearchedItemID then
      logerror("ItemBase:SetRawCppInfo unexpectedly get unsearched itemID for searched item", self.gid)
    end
  end
  local copyInfo = FInventoryItemInfo()
  copyInfo:InitFromOtherItemInfo(cppInfo)
  self._rawCppInfo = copyInfo
  cppInfo = nil
  if self.id ~= cppItemId then
    logerr("ItemBase:SetRawCppInfo item id not match.")
  end
  self.num = copyInfo.ItemCount or 0
  local featureType = self:GetFeatureType()
  if featureType == EFeatureType.Weapon or featureType == EFeatureType.Adapter then
    local descCount = copyInfo:GetDescCount()
    local attrDescCount = copyInfo:GetAttrDescCount()
    local bDescDirty = self.descCount ~= descCount
    local bAttrDirty = self.descAttrCount ~= attrDescCount
    local bOnlyAttrDirty = not bDescDirty and bAttrDirty
    if bRefreshItemId or bDescDirty or bAttrDirty then
      self.descCount = descCount
      self.descAttrCount = attrDescCount
      if not bRefreshItemId and bOnlyAttrDirty then
        local descObj = self:GetRawDescObj()
        copyInfo:SyncDescAttr(descObj)
        WeaponAssemblyTool.SyncDescAttr2Prop(descObj, self.rawPropInfo)
        self:CalculateWeightByRawDescObj()
      else
        local descObj = copyInfo:GetItemExtraInfoData()
        RefUtil.AddRef(descObj)
        if descObj then
          self:SetRawDescObjOnly(descObj)
          local propInfo = WeaponAssemblyTool.Desc_To_PropInfo(descObj)
          if propInfo then
            self.rawPropInfo = propInfo
            self.components = self.rawPropInfo.components
            self:CalculateWeightByRawDescObj()
          end
        end
      end
      if featureType == EFeatureType.Weapon then
        local weaponFeature = self:GetFeature(EFeatureType.Weapon)
        if weaponFeature then
          weaponFeature:InitFromProp(self.rawPropInfo)
        end
      end
    end
  else
    local itemData = ItemConfigTool.GetItemConfigById(self.id)
    if itemData ~= nil then
      self.weight = math.abs(itemData.Weight * self.num)
    end
  end
  local curDurability = copyInfo.ItemDurability or 0
  local equipmentFeature = self:GetFeature(EFeatureType.Equipment)
  if equipmentFeature and equipmentFeature:IsPlayerEquipment() then
    self.ProtectionPercent = 0
  end
  self.maxStackCount = copyInfo.ItemNumMax
  self.bindType = self:GetBindType()
  self.bindPlayerId = copyInfo.BindPlayerId
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bRunWarehouseLogic then
    self.modifyTimeStamp = 0
  else
    self.modifyTimeStamp = copyInfo.ModifyTimeStamp
  end
  local defaultFeature = self:GetFeature(EFeatureType.Default)
  if defaultFeature and defaultFeature:IsPlayerArchiveItem() then
    self:SetupArchiveInfo(copyInfo.ArchiveInfo)
  end
  self:SetExtraRecord(copyInfo.ExtraRecord)
  self.coins = copyInfo.Coins
  self.remainTimes = copyInfo.RemainTimes
  self:SetItemUsingStateAndPlayerUin(copyInfo.ItemState, copyInfo.UsingPlayerUin)
  self._ownerPlayerId = copyInfo.OwnerPlayerId
  if not ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    self.weaponRackInfo = nil
    self.footballSignature = nil
    self.paperPieceInfo = nil
  end
  if ItemBase.bMirrorPreUseItemInfoToItem then
    self._useFinishTime = copyInfo:GetItemEndUseTimestamp()
    self._preUseAnimSeconds = copyInfo:GetTimeToUse()
    self._reloadExtraDelay = copyInfo:GetNextReloadExtraDelay()
  end
  if copyInfo then
    self:_InitFeatureByCppInfo(copyInfo)
  end
end

function ItemBase:GetBindType()
  return ItemBase.GetBindTypeByItemInfo(self._rawCppInfo)
end

function ItemBase.GetBindTypeByItemInfo(copyInfo)
  if Facade.GameFlowManager:IsInOBMode() then
    local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
    if isvalid(obInvMgr) then
      return copyInfo:GetBindTypeByUin(obInvMgr.PlayerUin, obInvMgr.TeammateUinArray)
    end
  else
    local character = Facade.GameFlowManager:GetCharacter()
    if isvalid(character) then
      return copyInfo:GetBindType(character)
    end
  end
  return EItemBindType.BindingNotBind
end

function ItemBase:GetRawCppInfo()
  return self._rawCppInfo
end

function ItemBase:SetRawDescObj(DescObj)
  self.RawDescObj = DescObj
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  if weaponFeature then
    weaponFeature:SetRawDescObj(DescObj)
  end
  self:CalculateWeightByRawDescObj()
end

function ItemBase:SetRawDescObjOnly(DescObj)
  self.RawDescObj = DescObj
end

function ItemBase:SetModularDescDirty(bDirty)
  self._bModularDescDirty = setdefault(bDirty, true)
end

function ItemBase:SetSkinDescFromrPropInfo(propInfo, bSkinDescFromrPropInfo)
  if self.itemMainType == EItemType.WeaponSkin then
    ItemBase.SetWeaponSkinID2PropInfo(propInfo, propInfo.id)
    ItemBase.SetWeaponSkinGUID2PropInfo(propInfo, propInfo.gid)
  end
  self._bSkinDescFromrPropInfo = setdefault(bSkinDescFromrPropInfo, false)
end

function ItemBase:SetCollectionRawPropInfo(propInfo)
  self:SetRawPropInfo(propInfo)
  if self.itemMainType == EItemType.WeaponSkin then
    self:SetSkinDescFromrPropInfo(propInfo, true)
  end
end

function ItemBase:SetCollectionInfo(itemInfo)
  if itemInfo then
    self:SetSecondaryTab(itemInfo.SecondaryTab)
    self:SetSortWeight(itemInfo.SortWeight)
    self:SetInventory(itemInfo.Inventory)
  end
end

function ItemBase:SetSecondaryTab(secondaryTab)
end

function ItemBase:SetSortWeight(sortWeight)
  self.sortWeight = sortWeight
end

function ItemBase:SetInventory(inventory)
  self.inventory = inventory
end

function ItemBase:CalculateWeightByRawDescObj()
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    if self.RawDescObj then
      self.weight = math.abs(UAssembleWeaponDataLibrary.CalculateWeaponWeight(self.RawDescObj))
    end
  else
    local itemData = ItemConfigTool.GetItemConfigById(self.id)
    if itemData ~= nil then
      self.weight = math.abs(itemData.Weight * self.num)
    end
  end
end

function ItemBase:IsWeaponFromItemType()
  return self.itemMainType == EItemType.Receiver
end

function ItemBase:GetSingleItemDisplayWeight()
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature.IsWeapon and weaponFeature:IsWeapon() then
    return self.weight or 0
  end
  if self.maxStackCount and self.maxStackCount > 1 and self.num and 1 <= self.num then
    return self.weight or 0
  end
  local itemData = ItemConfigTool.GetItemConfigById(self.id)
  if itemData and itemData.Weight then
    return math.abs(itemData.Weight)
  end
  return self.weight or 0
end

function ItemBase:GetRawDescObj()
  if self._bModularDescDirty then
    local adapterFeature = self:GetFeature(EFeatureType.Adapter)
    if self.itemMainType == EItemType.Weapon or itemMainType == EItemType.PoorWeapon then
      local RecId = WeaponHelperTool.GetRecIdByWeaponPresetId(self.id)
      local RecItemInfo = ItemConfigTool.GetItemConfigById(RecId)
      if not RecItemInfo then
        logerr("RecItemInfo == nil RecId self.id = ", RecId, self.id)
      end
      if RecItemInfo then
        self.name = RecItemInfo.Name
        self.length = RecItemInfo.Length
        self.width = RecItemInfo.Width
        self.size = RecItemInfo.Length * RecItemInfo.Width
        local PresetRow = UGunPresetTableManager.Get():GetGunByItemId(self.id)
        local ModularDesc = UAssembleWeaponDataLibrary.GetWeaponDescFromPreset(PresetRow)
        if ModularDesc then
          self:SetRawDescObj(ModularDesc)
        end
      end
    elseif self.itemMainType == EItemType.Receiver then
      if self.rawPropInfo then
        local modularDesc = WeaponAssemblyTool.PropInfo_To_Desc(self.rawPropInfo, self.RawDescObj)
        self:SetRawDescObj(modularDesc)
      elseif self._solPresetID then
        local modularDesc = WeaponAssemblyTool.PresetRow_to_Desc(self._solPresetID)
        if modularDesc then
          Module.Gunsmith:SetWeaponDesPartNodeGUID(modularDesc, 0, 0)
          self:SetRawDescObj(modularDesc)
        else
          local errorStr = string.format("ItemBase:GetRawDescObj -- self._solPresetID: %s modularDesc is nil!!!", self._solPresetID)
          local bIsShipping = VersionUtil.IsShipping()
          if not bIsShipping then
            LuaGlobalEvents.evtServerShowTip:Invoke(errorStr)
          end
          logerr(errorStr)
        end
      end
    elseif adapterFeature and (adapterFeature:IsAdapter() or adapterFeature:IsPendant()) then
      local modularDesc
      if self.rawPropInfo and adapterFeature:IsPendant() then
        local bMysticalPendant = ItemHelperTool.IsMysticalPendant(self.id)
        if bMysticalPendant then
          modularDesc = WeaponAssemblyTool.PendantPropInfo_To_Desc(self.rawPropInfo, self.RawDescObj)
        end
      end
      if not modularDesc then
        modularDesc = WeaponAssemblyTool.ItemId_To_NewDesc(self.id)
        if self.gid then
          modularDesc:SetRootGUID(self.gid)
        end
      end
      self:SetRawDescObj(modularDesc)
    elseif self.itemMainType == EItemType.WeaponSkin then
      local ModularDesc = WeaponHelperTool.GetWeaponDescriptionFromSkinID(self.id)
      if ModularDesc then
        self:SetRawDescObj(ModularDesc)
        if self._bSkinDescFromrPropInfo then
          WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(ModularDesc, self.rawPropInfo)
        end
      end
    elseif self.itemMainType == EItemType.Vehicle then
      local vehicleInfo = self:GetRawVehicleInfo()
      if isinvalid(vehicleInfo) then
        vehicleInfo = pb.CSVehicle:New()
        vehicleInfo.id = self.id
      end
      local vehicleContext = VehicleHelperTool.Vehicle_To_Context(vehicleInfo)
      self:SetRawDescObj(vehicleContext)
    elseif self.itemMainType == EItemType.VehicleAdapter then
      local vehicleInfo = pb.CSVehicle:New()
      vehicleInfo.id = self.id
      local vehicleContext = VehicleHelperTool.Vehicle_To_Context(vehicleInfo)
      self:SetRawDescObj(vehicleContext)
    elseif self.itemMainType == EItemType.VehicleSkin then
      local vehicleInfo = self:GetRawVehicleInfo()
      if isinvalid(vehicleInfo) then
        vehicleInfo = nil
        local vehicleItemID = VehicleHelperTool.GetItemIdBySkinID(self.id)
        if vehicleItemID then
          vehicleInfo = pb.CSVehicle:New()
          vehicleInfo.id = vehicleItemID
          vehicleInfo.skin = self.id
        end
      end
      local vehicleContext = VehicleHelperTool.Vehicle_To_Context(vehicleInfo)
      self:SetRawDescObj(vehicleContext)
    end
    self:SetModularDescDirty(false)
  end
  return self.RawDescObj
end

function ItemBase:AddToSlot(Slot, bRefreshView, bSendEvt)
  bRefreshView = setdefault(bRefreshView, true)
  bSendEvt = setdefault(bSendEvt, true)
  if not Slot:HasItem(self) then
    return Slot:AddItem(self, bRefreshView, bSendEvt)
  end
  return nil
end

function ItemBase:RemoveSelf()
  local OldSlot = self.InSlot
  if OldSlot then
    OldSlot:RemoveItem(self)
  end
  self.InSlot = nil
  ItemBase.EItemRemoved:Invoke(self, OldSlot and OldSlot:GetSlotGroup() or 0)
end

function ItemBase:GetLength(slotType)
  if not self.InSlot and not slotType then
    return self.length
  end
  slotType = slotType or self.InSlot.SlotType
  local SlotConfig = SlotConfig.GetSlotConfigByType(slotType)
  if SlotConfig:IsEquipSlot() or SlotConfig:IsExtendSlot() then
    return 1
  else
    return self.length
  end
end

function ItemBase:GetWidth(slotType)
  if not self.InSlot and not slotType then
    return self.width
  end
  slotType = slotType or self.InSlot.SlotType
  local SlotConfig = SlotConfig.GetSlotConfigByType(slotType)
  if SlotConfig:IsEquipSlot() or SlotConfig:IsExtendSlot() then
    return 1
  else
    return self.width
  end
end

function ItemBase:GetSizeInSlot(slotType)
  if not self.InSlot and not slotType then
    return self.length, self.width
  end
  slotType = slotType or self.InSlot.SlotType
  local SlotConfig = SlotConfig.GetSlotConfigByType(slotType)
  if SlotConfig:IsEquipSlot() or SlotConfig:IsExtendSlot() then
    return 1, 1
  else
    return self.length, self.width
  end
end

function ItemBase:SetAdapterData(RootItem, SocketId)
  self.bAdapterInGun = true
  self.SocketId = SocketId
  local adapterFeature = self:GetFeature(EFeatureType.Adapter)
  if adapterFeature then
    adapterFeature:SetAdapterData(RootItem, SocketId)
  end
end

function ItemBase:IsAdapterInGun()
  return self.bAdapterInGun
end

function ItemBase:IsInUserContainer()
  if not self.InSlot then
    return false
  end
  return self.InSlot:IsContainerSlot()
end

function ItemBase:IsInDepository()
  if not self.InSlot then
    return false
  end
  local SlotConfig = self.InSlot:GetSelfSlotConfig()
  if SlotConfig then
    return SlotConfig:IsDepositorySlot()
  else
    return false
  end
end

function ItemBase:CanPutInDIYCabinet()
  if self.itemMainType == 15 and not self:CheckIsBind() and self.itemSubType ~= 9 then
    return true
  end
end

function ItemBase:GetTotalSellPrice()
  return Server.ShopServer:GetShopStackDynamicGuidePriceByItem(self)
end

function ItemBase:GetSingleSellPrice()
  return Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(self)
end

function ItemBase:GetTotalMallSellPrice()
  return Server.ShopServer:GetShopStackDynamicGuidePriceByItem(self, nil, true)
end

function ItemBase:GetSingleMallSellPrice()
  return Server.ShopServer:GetShopSingleDynamicGuidePriceByItem(self, nil, true)
end

function ItemBase:TryGetComponents()
  if self:IsAssemblyItem() then
    return self.components
  else
    return {}
  end
end

function ItemBase:GetRefContainerSlotType()
  if self.itemSubType == EEquipmentType.Bag then
    return ESlotType.BagContainer
  elseif self.itemSubType == EEquipmentType.ChestHanging then
    return ESlotType.ChestHangingContainer
  elseif self.itemSubType == EEquipmentType.SafeBox then
    return ESlotType.SafeBoxContainer
  elseif self.itemSubType == EEquipmentType.KeyChain then
    return ESlotType.KeyChainContainer
  end
end

function ItemBase:IsRotated()
  if not self.InSlot then
    return false
  end
  local refLoc = self.InSlot:GetItemLocation(self)
  return refLoc and refLoc.bRotated or false
end

function ItemBase:CheckCanRotate()
  return self.length ~= self.width
end

function ItemBase:IsInvisibleItem()
  return self.length == 0 and self.width == 0
end

function ItemBase:ForceSetBindType(forceBindType)
  self.bindType = forceBindType
end

function ItemBase:CheckIsBind()
  return self.bindType ~= PropBindingType.BindingNotBind
end

function ItemBase:CheckIsTeammateBind()
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return self.bindPlayerId ~= 0 and self.bindPlayerId ~= Server.AccountServer:GetPlayerId() or self.bindType >= PropBindingType.BindingTeammate
  else
    return self.bindType >= PropBindingType.BindingTeammate
  end
end

function ItemBase:CheckItemLocked()
  return self.InSlot and self.InSlot:GetSlotGroup() == ESlotGroup.Player and Module.Inventory.Config.SlotsNotAllowOperate[self.InSlot.SlotType]
end

function ItemBase:CheckShowBulletHint()
  if self:IsBullet() then
    local bShowIcon = false
    local slotGroup = Server.ArmedForceServer:CheckIsRentalStatus() and ESlotGroup.MainRental or ESlotGroup.Player
    local weaponSlot2Check = {
      ESlotType.MainWeaponLeft,
      ESlotType.MainWeaponRight,
      ESlotType.Pistrol
    }
    for _, slotType in ipairs(weaponSlot2Check) do
      local slot = Server.InventoryServer:GetSlot(slotType, slotGroup)
      local weapon = slot:GetEquipItem()
      if weapon and ItemOperaTool.CheckLoadingAmmoAvailable(self, weapon) == ELoadAmmoResult.Success then
        bShowIcon = true
        break
      end
    end
    return bShowIcon
  end
  return false
end

function ItemBase:CheckIsPoorWeapon()
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  return weaponFeature and weaponFeature:IsPoorWeapon()
end

function ItemBase:IsTimeLimitItem()
  return self.aginType ~= 0
end

function ItemBase:IsTimeLimitItemValid(curTime)
  if self.aginType ~= 0 then
    if self.aginType == 3 then
      if 0 < self.useCnt then
        return ETimeLimitState.CanBeUsed, self.useCnt, 0
      else
        return ETimeLimitState.OutOfDate, 0, 0
      end
    else
      curTime = setdefault(curTime, TimeUtil.GetCurrentTime())
      local endTime = self.aginBeginTime + self.aginDuration
      local dayLeft, _, _, _ = TimeUtil.GetSecondsFormatDDHHMMSS(endTime - curTime)
      local timeLimitState = ETimeLimitState.UpToDate
      if curTime < self.aginBeginTime then
        timeLimitState = ETimeLimitState.AheadOfDate
      elseif dayLeft < 0 then
        timeLimitState = ETimeLimitState.OutOfDate
      end
      return timeLimitState, dayLeft, endTime
    end
  end
  return ETimeLimitState.UpToDate, 1, 0
end

function ItemBase:FreshRawPropInfoByLoc(Loc)
  if self.rawPropInfo then
    local pbLocation = Loc:ToPbLocation()
    self.rawPropInfo.loc = pbLocation
    self.rawPropInfo.position = pbLocation.pos
  end
end

function ItemBase:IsEquipableItem()
  local isMedicine = false
  local isPlayerEquipment = false
  local isWeapon = false
  local isHero = false
  if self._feature then
    local featureType = self._feature:GetFeatureType()
    if featureType == EFeatureType.Health then
      isMedicine = self._feature:IsMedicine()
    elseif featureType == EFeatureType.Equipment then
      isPlayerEquipment = self._feature:IsPlayerEquipment()
    elseif featureType == EFeatureType.Hero then
      isHero = self._feature:IsHeroItem()
    elseif featureType == EFeatureType.Weapon then
      isWeapon = self._feature:IsWeapon()
    end
  end
  return isPlayerEquipment or isWeapon or isHero
end

function ItemBase:IsEquipped()
  if not self.InSlot then
    return false
  end
  local SlotConfig = self.InSlot:GetSelfSlotConfig()
  if SlotConfig then
    return SlotConfig:IsEquipableSlot()
  else
    return false
  end
end

function ItemBase:IsEquippedByPlayer()
  if not self.InSlot then
    return false
  end
  return self.InSlot:IsEquipableSlot() and self.InSlot:GetSlotGroup() == ESlotGroup.Player
end

function ItemBase:IsNewlyItem()
  if not self.InSlot then
    return false
  end
  local refLoc = self.InSlot:GetItemLocation(self)
  return refLoc and refLoc.bNewlyGet
end

function ItemBase:IsAssemblyItem()
  local weaponFeature = self:GetFeature(EFeatureType.Weapon)
  return weaponFeature and weaponFeature:IsWeapon() and WeaponAssemblyTool.IsAssembledWeapon(self.id)
end

function ItemBase:GetAdapter()
  local adapterFeature = self:GetFeature(EFeatureType.Adapter)
  return adapterFeature
end

function ItemBase:TryGetRootGunItem()
  local adapterFeature = self:GetFeature(EFeatureType.Adapter)
  if adapterFeature and adapterFeature:IsAdapterInGun() then
    return Server.LootingServer:GetItemDataByGid(adapterFeature:GetRootGid())
  end
  return nil
end

function ItemBase:GetRootGid()
  local adapterFeature = self:GetFeature(EFeatureType.Adapter)
  if adapterFeature then
    return adapterFeature:GetRootGid()
  end
  return 0
end

function ItemBase:IsUsableItem()
  return self.canUse
end

function ItemBase:IsWeapon()
  return self.itemMainType == EItemType.Weapon or self.itemMainType == EItemType.Receiver
end

function ItemBase:IsAdapter()
  return self.itemMainType == EItemType.Adapter and self.itemSubType ~= ItemConfig.EAdapterItemType.Ammo and self.itemSubType ~= ItemConfig.EAdapterItemType.Pendant
end

function ItemBase:IsWeaponModule()
  return self.itemMainType == EItemType.Adapter or self.itemMainType == EItemType.Receiver or self.itemMainType == EItemState.PoorWeapon
end

function ItemBase:IsBullet()
  return self.itemMainType == EItemType.Bullet
end

function ItemBase:IsPoker()
  if not self.id then
    return false
  end
  if self.id == 15209500055 then
    return false
  end
  return string.find(tostring(self.id), "152095") ~= nil
end

function ItemBase:IsPokerBox()
  return self.id == 15209500055
end

function ItemBase:GetPokerCountInPokerBox()
  local capacity = 54
  if not ItemOperaTool.CheckRunWarehouseLogic() then
    return self._rawCppInfo and self._rawCppInfo.CardNum or 0, capacity
  end
  local propInfo = self.rawPropInfo
  if not propInfo or not propInfo.poker_list then
    return 0, capacity
  end
  local totalCount = 0
  for _, pokerProp in ipairs(propInfo.poker_list) do
    totalCount = totalCount + 1
  end
  return totalCount, capacity
end

function ItemBase:IsPokerBoxFull()
  if not VersionUtil.IsShipping() then
    local character = Facade.GameFlowManager:GetCharacter()
    if character and not character:IsCheckPokerBoxFullEnabled() then
      return true
    end
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return self:GetPokerCountInPokerBox() == 54
  else
    return self._rawCppInfo and self._rawCppInfo.bIsFullPokerBox or false
  end
end

function ItemBase:IsMedicine()
  return self.itemMainType == EItemType.Medicine
end

function ItemBase:IsWeaponSkin()
  return self.itemMainType == EItemType.WeaponSkin
end

function ItemBase:IsViewable()
  return self.bIsCheck
end

function ItemBase:ClientSetNum(num)
  self.num = num
  if self.rawPropInfo then
    self.rawPropInfo.num = num
  end
end

function ItemBase:IsPVEWeapon()
  local WeaponFeature = self:GetFeature(EFeatureType.Weapon)
  return WeaponFeature and WeaponFeature:IsPVEWeapon()
end

function ItemBase:IsComplexItem()
  if self.itemMainType == EItemType.Weapon or self.itemMainType == EItemType.Receiver or self.itemMainType == EItemType.PoorWeapon or self.itemMainType == EItemType.Adapter or self.itemMainType == EItemType.Equipment and (self.itemSubType == EEquipmentType.Helmet or self.itemSubType == EEquipmentType.BreastPlate) or self.itemMainType == EItemType.Medicine or self.itemMainType == EItemType.Gift then
    return true
  end
  return false
end

function ItemBase:ToString()
  return string.format("name = %s, id = %s, gid = %s", self.name or "NameNotFound", self.id or "IDNotFound", ULuautils.GetUInt64String(self.gid or 0) or "GIDNotFound")
end

function ItemBase:SetLocalPickupFrame(localPickupFrame)
  self.localPickupFrame = localPickupFrame
end

function ItemBase:ReachMaxStack()
  return self.num == self.maxStackCount
end

function ItemBase:IsInUsing()
  local usingState = self:GetItemUsingState()
  return usingState ~= EItemState.ItemState_None and usingState ~= EItemState.ItemState_Active
end

function ItemBase:IsSearchingByPlayer(player)
  if self._rawCppInfo then
    return self._rawCppInfo:IsSearchingBySelf(player)
  end
  return false
end

function ItemBase:GetSearchState()
  return ItemBase.GetSearchStateByItemInfo(self._rawCppInfo)
end

function ItemBase:IsInNeedSearchSlot()
  return table.contains(ItemBase.SlotsNeedSearch or {}, self.InSlot and self.InSlot.SlotType)
end

function ItemBase.GetSearchStateByItemInfo(ItemInfo)
  if ItemInfo then
    if not table.contains(ItemBase.SlotsNeedSearch or {}, ItemInfo.AttachPosition) then
      return EViewSearchState.None
    end
    if ItemInfo.AttachPosition == ESlotType.NearbyPickups then
      return EViewSearchState.None
    end
    local playerUin = 0
    if Facade.GameFlowManager:IsInOBMode() then
      playerUin = Facade.GameFlowManager:GetOBPlayerUin()
    else
      playerUin = Facade.GameFlowManager:GetPlayerUin()
    end
    if playerUin ~= 0 then
      if ItemInfo:HasSearchedByPlayer(playerUin) then
        return EViewSearchState.None
      end
      if ItemInfo:IsSearchingBySelf(playerUin) then
        return EViewSearchState.Searching
      elseif 0 <= ItemBase.GetTeamSearchingIndexByItemInfo(ItemInfo) then
        return EViewSearchState.SearchingByTeammate
      end
      return EViewSearchState.Waiting
    end
  end
  return EViewSearchState.None
end

function ItemBase:IsSearched()
  return self:GetSearchState() == EViewSearchState.None
end

function ItemBase:GetTeamSearchingIndex()
  return ItemBase.GetTeamSearchingIndexByItemInfo(self._rawCppInfo)
end

function ItemBase.GetTeamSearchingIndexByItemInfo(ItemInfo)
  if not ItemInfo then
    return -1
  end
  local playerUin = 0
  local teammateUinArray = slua.Array(EPropertyClass.UInt64)
  local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
  if Facade.GameFlowManager:IsInOBMode() then
    local obInvMgr = Facade.GameFlowManager:GetOBInvMgr()
    if isvalid(obInvMgr) then
      playerUin = obInvMgr.PlayerUin
      teammateUinArray = obInvMgr.TeammateUinArray
    end
  elseif isvalid(playerState) then
    playerUin = playerState.Uin
    local memberInfoList = playerState.MemberInfoList
    local num = memberInfoList:Num()
    for index = 0, num - 1 do
      local memberInfo = memberInfoList:Get(index)
      if isvalid(memberInfo) and memberInfo.PlayerUin ~= playerUin then
        teammateUinArray:Add(memberInfo.PlayerUin)
      end
    end
  end
  local searchingPlayerUin = ItemInfo:GetTeamSearchingPlayer(playerUin, teammateUinArray)
  if searchingPlayerUin == 0 then
    return -1
  end
  if searchingPlayerUin == playerUin then
    return -1
  end
  if Facade.GameFlowManager:IsInOBMode() then
    local index = 0
    for _, teammateUin in ipairs(teammateUinArray) do
      if teammateUin == searchingPlayerUin then
        return index
      end
      index = index + 1
    end
  else
    local memberInfoList = playerState.MemberInfoList
    for _, memberInfo in ipairs(memberInfoList) do
      if memberInfo.PlayerUin == searchingPlayerUin then
        return memberInfo.InnerTeamIndex
      end
    end
  end
  return -1
end

function ItemBase:NeedSearchByLocalPlayer()
  return self:GetSearchState() ~= EViewSearchState.None
end

function ItemBase:GetLastModifyReason()
  return self._rawCppInfo and self._rawCppInfo.LastUpdateReason or EItemInfoUpdatedReason.None
end

function ItemBase:CheckShouldTriggerHoverLogic()
  if not self then
    return false
  end
  local inSlot = self.InSlot
  if not inSlot then
    return false
  end
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bRunWarehouseLogic then
    return true
  else
    return not self:NeedSearchByLocalPlayer()
  end
end

function ItemBase:CheckHasNotMatchSlotPart(slotType)
  if not UInventoryUtil.IsWeaponPos(slotType) then
    return false
  end
  if ItemOperaTool.CheckRunWarehouseLogic() then
    local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
    local propinfo = self.rawPropInfo
    local bIsValid = isvalid(propinfo)
    if not bIsValid then
      local weaponDesc = self:GetRawDescObj()
      propinfo = WeaponAssemblyTool.Desc_To_PropInfo(weaponDesc)
    end
    bIsValid = isvalid(propinfo)
    if not bIsValid then
      return false
    end
    local bIsSOL = true
    local bIsMP = ItemHelperTool.IsMpWeaponSlotType(slotType)
    if bIsMP then
      bIsSOL = false
    end
    local bCanFold, notFitPartIDs = ItemMatchConditionTool.CheckWeaponCanFoldByPropInfo(propinfo, slotType, bIsSOL)
    return not bCanFold, notFitPartIDs
  else
    if self._rawCppInfo then
      return self._rawCppInfo:HasNotMatchSlotPart(slotType, true)
    end
    return false
  end
end

function ItemBase:SetItemUseInfo(preUseItemInfo)
  if not ItemBase.bMirrorPreUseItemInfoToItem then
    self._useFinishTime = preUseItemInfo.ItemEndUseTimestamp
    self._preUseAnimSeconds = preUseItemInfo.TimeToUse
    self._reloadExtraDelay = preUseItemInfo.NextReloadExtraDelay
  end
end

function ItemBase:GetPreUseAnimSeconds()
  if not self._preUseAnimSeconds then
    self._preUseAnimSeconds = 0
  end
  return self._preUseAnimSeconds
end

function ItemBase:GetUseFinishTime()
  if not self._useFinishTime then
    self._useFinishTime = -1
  end
  return self._useFinishTime
end

function ItemBase:GetReloadExtraDelay()
  if not self._reloadExtraDelay then
    self._reloadExtraDelay = 0
  end
  return self._reloadExtraDelay
end

function ItemBase:SetItemUsingStateAndPlayerUin(itemState, itemUsingPlayerUin)
  if self._itemUsingState ~= itemState then
    local localPlayerUin = Facade.GameFlowManager:GetPlayerUin()
    if itemUsingPlayerUin == localPlayerUin and not self:CheckItemBeingUsed() and self:CheckItemStateIsUsingState(itemState) then
      self.previousNum = self.num
    elseif self._itemUsingPlayerUin == localPlayerUin and self:CheckItemBeingUsed() and not self:CheckItemStateIsUsingState(itemState) then
    else
      self.previousNum = 0
    end
    self._itemUsingState = itemState
    if self._itemUsingState == EItemState.ItemState_Using then
    else
      self._useFinishTime = -1
      self._preUseAnimSeconds = 0
    end
  end
  self._itemUsingPlayerUin = itemUsingPlayerUin
end

function ItemBase:GetItemUsingState()
  return self._itemUsingState
end

function ItemBase:GetItemUsingPlayerUin()
  return self._itemUsingPlayerUin
end

function ItemBase:CheckItemBeingUsed()
  return self._itemUsingState ~= EItemState.ItemState_Active and self._itemUsingState ~= EItemState.ItemState_None
end

function ItemBase:CheckItemStateIsUsingState(state)
  return state ~= EItemState.ItemState_Active and state ~= EItemState.ItemState_None
end

function ItemBase:SetRawVehicleInfo(vehicleInfo)
  local vehicleFeature = self:GetFeature(EFeatureType.Vehicle)
  if vehicleFeature then
    vehicleFeature:SetVehicleInfo(vehicleInfo)
  end
end

function ItemBase:GetRawVehicleInfo()
  local vehicleFeature = self:GetFeature(EFeatureType.Vehicle)
  if vehicleFeature then
    return vehicleFeature:GetVehicleInfo()
  end
  return nil
end

function ItemBase:IsVehicleFeatureType()
  local vehicleFeature = self:GetFeature(EFeatureType.Vehicle)
  if vehicleFeature then
    return true
  end
  return false
end

function ItemBase:SetWeaponPresetID(presetID)
  self._solPresetID = presetID
  self:SetModularDescDirty(true)
end

function ItemBase:InitCollectionIVInfo(cabinetId, gridId, cabinetInfo)
  self.cabinetId = cabinetId
  self.gridId = gridId
  self._cabinetInfo = cabinetInfo
end

function ItemBase:IsCollectionCabinetItem()
  return self._cabinetInfo and true or false
end

function ItemBase:IsFoldedWeaponIcon()
  local bIsWeapon = self:IsWeapon()
  local bIsWeaponSkin = self:IsWeaponSkin()
  if not bIsWeapon and not bIsWeaponSkin then
    return false
  end
  local weaponID = self.id
  local slotType = self:GetSlotType()
  return WeaponAssemblyTool.IsUseFoldedIcon(weaponID, slotType)
end

function ItemBase:GetSlotType()
  local bIsValid = isvalid(self.InSlot) and self.InSlot.SlotType and self.InSlot.SlotType ~= ESlotType.None
  if bIsValid then
    return self.InSlot.SlotType
  end
  local propInfo = self:GetRawPropInfo()
  bIsValid = isvalid(propInfo)
  if not bIsValid then
    return ESlotType.None
  end
  bIsValid = propInfo.position and propInfo.position ~= ESlotType.None
  if bIsValid then
    return propInfo.position
  end
  return ESlotType.None
end

function ItemBase:IsMPHeroItemSkin()
  local skinId = self.GetWeaponSkinIDFromPropInfo(self:GetRawPropInfo())
  if not skinId or skinId == 0 then
    skinId = self.id
  end
  return ItemHelperTool.IsMPHeroItemSkinId(skinId)
end

function ItemBase:IsMPHeroItem()
  local skinId = self.GetWeaponSkinIDFromPropInfo(self:GetRawPropInfo())
  if not skinId or skinId == 0 then
    skinId = self.id
  end
  if ItemHelperTool.IsMPHeroItemSkinId(skinId) then
    return true
  end
  local row = Facade.TableManager:GetRowByKey("PresetArmedProps", tostring(skinId))
  if row then
    return true
  end
  return false
end

function ItemBase:GetMPHeroItemSkinRawPropInfo()
  local skinId = self.GetWeaponSkinIDFromPropInfo(self:GetRawPropInfo())
  if ItemHelperTool.IsMPHeroItemSkinId(skinId) then
    self._MPHeroItemSkinRawPropInfo = self.rawPropInfo
  elseif not self._MPHeroItemSkinRawPropInfo then
    self:CreateMPHeroItemSkinRawPropInfo()
  else
    local PropSkinId = self.GetWeaponSkinIDFromPropInfo(self._MPHeroItemSkinRawPropInfo)
    local isSkin = ItemHelperTool.IsMPHeroItemSkinId(PropSkinId)
    if isSkin then
      self:CreateMPHeroItemSkinRawPropInfo()
    end
  end
  return self._MPHeroItemSkinRawPropInfo
end

function ItemBase:GetRedEnvelopeLeftPrice()
  return self.coins
end

function ItemBase:GetRedEnvelopeLeftTimes()
  return self.remainTimes
end

function ItemBase:GetHongbaoPrice()
  return self.coins
end

function ItemBase:GetHongbaoSenderNick()
  return self._extraRecord.OwnerName
end

function ItemBase:GetRedEnvelopeCostTimes()
  local redEnvelopeRow = self:GetRedEnvelopeRow()
  if not redEnvelopeRow then
    return nil
  end
  return tonumber(redEnvelopeRow.CostTimes) or 0
end

function ItemBase:GetRedEnvelopeCointainCoins()
  local redEnvelopeRow = self:GetRedEnvelopeRow()
  if not redEnvelopeRow then
    return nil
  end
  return tonumber(redEnvelopeRow.CointainCoins) or 0
end

function ItemBase:GetRedEnvelopeRow(itemID)
  itemID = setdefault(itemID, self.id)
  local bIsRedEnvelope = self:IsRedEnvelope()
  if not bIsRedEnvelope then
    return nil
  end
  local redEnvelopeTable = Facade.TableManager:GetTable("RedEnvelope")
  if redEnvelopeTable == nil then
    logerror("ItemBase:GetRedEnvelopeRow -- RedEnvelope is nil!!!")
    return nil
  end
  local redEnvelopeRow = redEnvelopeTable[itemID]
  return redEnvelopeRow
end

function ItemBase:GetHongbaoRow(itemID)
  itemID = setdefault(itemID, self.id)
  local bIsHongbao = self:IsHongbao()
  if not bIsHongbao then
    return nil
  end
  local hongbaoTable = Facade.TableManager:GetTable("Hongbao")
  if redEnvelopeTable == nil then
    logerror("ItemBase:GetHongbaoRow -- Hongbao is nil!!!")
    return nil
  end
  local hongbaoRow = hongbaoTable[itemID]
  return hongbaoRow
end

function ItemBase:IsPlayerSource()
  local hongbaoRow = self:GetHongbaoRow()
  if not hongbaoRow then
    return nil
  end
  local generation = tonumber(hongbaoRow.Generation) or 0
  return generation == 2
end

function ItemBase:IsHongbao()
  local defaultFeature = self:GetFeature(EFeatureType.Default)
  return defaultFeature and defaultFeature:IsHongBao() or false
end

function ItemBase:IsRedEnvelope()
  local defaultFeature = self:GetFeature(EFeatureType.Default)
  return defaultFeature and defaultFeature:IsRedEnvelope() or false
end

function ItemBase:GetSourcePlayerId()
  return self._rawCppInfo and self._rawCppInfo.SourcePlayerId or 0
end

function ItemBase:IsUnreceivedRedEnvelope()
  local bUnreceived = self:IsUnreceived()
  return bUnreceived
end

function ItemBase:IsUnreceived()
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if not bRunWarehouseLogic then
    return self._rawCppInfo == nil
  end
  local bUnreceived = self.rawPropInfo == nil or self.rawPropInfo.gid == nil or self.rawPropInfo.gid == 0 or self.gid == nil or self.gid == 0
  return bUnreceived
end

function ItemBase:IsExpiredItem()
  local row = ItemHelperTool.GetStashExpireConfigRaw(self.id)
  if not row then
    return false, 0
  end
  local expireType = row.ExpireType
  if expireType == 1 then
    local bUnreceived = self:IsUnreceived()
    if bUnreceived then
      return false, 0
    end
    local expireTime = self.gainedTime + tonumber(row.Duration)
    return true, expireTime
  elseif expireType == 2 then
    local expireTime = Time.ParseTime(row.TheDateTime)
    if expireTime then
      return true, expireTime
    end
  end
  return false, 0
end

function ItemBase:GetWeaponRackData()
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if not self.weaponRackInfo then
      local propInfo = self:GetRawPropInfo()
      local bIsValid = isvalid(propInfo) and isvalid(propInfo.weapon_rack)
      if bIsValid then
        self.weaponRackInfo = {
          KillNumArray = {
            propInfo.weapon_rack.kill_num,
            propInfo.weapon_rack.kill_num_secret,
            propInfo.weapon_rack.kill_num_topsecret
          },
          EvacuateNum = propInfo.weapon_rack.evacuate_num
        }
      end
    end
    if self.weaponRackInfo then
      return Server.RoleInfoServer.nickName, self.weaponRackInfo.KillNumArray, self.weaponRackInfo.EvacuateNum
    end
  elseif ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    if not self.weaponRackInfo and self._rawCppInfo then
      self.weaponRackInfo = {
        KillNumArray = self._rawCppInfo.WeaponRackInfo.OriginalKillNum:AsTable(),
        EvacuateNum = self._rawCppInfo.WeaponRackInfo.EvacuateNum
      }
    end
    if self.weaponRackInfo then
      return Server.RoleInfoServer.nickName, self.weaponRackInfo.KillNumArray, self.weaponRackInfo.EvacuateNum
    end
  else
    if not self.weaponRackInfo and self._rawCppInfo then
      local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
      if isvalid(playerState) then
        local OwnerName = ""
        local KillNumArray = {
          0,
          0,
          0
        }
        local EvacuateNum = 0
        if playerState then
          OwnerName, KillNumArray, EvacuateNum = self._rawCppInfo:GetWeaponRackData(playerState, OwnerName, KillNumArray, EvacuateNum)
          KillNumArray = KillNumArray:AsTable()
        end
        self.weaponRackInfo = {
          OwnerName = OwnerName,
          KillNumArray = KillNumArray,
          EvacuateNum = EvacuateNum
        }
      end
    end
    if self.weaponRackInfo then
      return self.weaponRackInfo.OwnerName, self.weaponRackInfo.KillNumArray, self.weaponRackInfo.EvacuateNum
    end
  end
  return "", {
    0,
    0,
    0
  }, 0
end

function ItemBase:GetFootballSignature()
  if self.footballSignature then
    return self.footballSignature
  end
  self.footballSignature = {}
  if ItemOperaTool.CheckRunWarehouseLogic() then
    local propInfo = self:GetRawPropInfo()
    local bIsValid = isvalid(propInfo) and not table.isempty(propInfo.football_signature)
    if bIsValid then
      for _, signature in ipairs(propInfo.football_signature) do
        if signature.signature ~= "" then
          table.insert(self.footballSignature, signature.signature)
        end
      end
    end
  elseif self._rawCppInfo then
    self.footballSignature = self._rawCppInfo:GetAllFootballSignature(true):AsTable()
  end
  return self.footballSignature
end

function ItemBase:HasFootballSignature()
  local defaultFeature = self:GetFeature(EFeatureType.Default)
  local bCanSignature4Football = defaultFeature and defaultFeature.CanSignature4Football and defaultFeature:CanSignature4Football()
  if not bCanSignature4Football then
    return false
  end
  local footballSignature = self:GetFootballSignature()
  local bIsEmpty = table.isempty(footballSignature)
  if bIsEmpty then
    return false
  end
  return true
end

function ItemBase:GetPaperPieceInfo()
  if self.paperPieceInfo then
    return self.paperPieceInfo.TimeStamp, self.paperPieceInfo.NickName, self.paperPieceInfo.Message, self.paperPieceInfo.GiftItemId
  end
  local timeStamp, nickName, message, giftItemId = 0, "", "", 0
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if self.rawPropInfo then
      local record = self.rawPropInfo.treasure_digging_record
      timeStamp = record.timestamp
      if record.is_preset_nickname then
        nickName = LocalizeTool.GetTransStr(record.giver_nickname)
      else
        nickName = record.giver_nickname
      end
      if record.is_preset_msg then
        message = LocalizeTool.GetTransStr(record.message)
      else
        message = record.message
      end
      giftItemId = record.most_valuable_prop_id
    end
  elseif self._rawCppInfo then
    local paperPieceInfo = self._rawCppInfo.PaperPieceInfo
    timeStamp = paperPieceInfo.TimeStamp
    if paperPieceInfo.bIsNickNamePreset then
      nickName = LocalizeTool.GetTransStr(paperPieceInfo.GiverNickName)
    else
      nickName = paperPieceInfo.GiverNickName
    end
    if paperPieceInfo.bIsMessagePreset then
      message = LocalizeTool.GetTransStr(paperPieceInfo.Message)
    else
      message = paperPieceInfo.Message
    end
    giftItemId = paperPieceInfo.GiftItemId
  end
  self.paperPieceInfo = {
    TimeStamp = timeStamp,
    NickName = nickName,
    Message = message,
    GiftItemId = giftItemId
  }
  return self.paperPieceInfo.TimeStamp, self.paperPieceInfo.NickName, self.paperPieceInfo.Message, self.paperPieceInfo.GiftItemId
end

function ItemBase:IsInGameUnCarryableToSafeBoxItem()
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    return false
  end
  local rawCppInfo = self:GetRawCppInfo()
  if rawCppInfo and rawCppInfo:IsItemUnCarryable(ESlotType.SafeBoxContainer) then
    return true
  end
  return false
end

function ItemBase:GetFalloutType()
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    return 0
  end
  local rawCppInfo = self:GetRawCppInfo()
  if rawCppInfo then
    return rawCppInfo:GetFalloutType()
  end
  return 0
end

function ItemBase:GetTeammateToBulletNums()
  local teammateToNum = {}
  if self._rawCppInfo then
    local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
    if isvalid(playerState) then
      local teammateSet = playerState:GetTeammateSet()
      for playerUin, _ in pairs(teammateSet) do
        local index = table.indexof(self._rawCppInfo.ContainPlayerIds, playerUin)
        local num = self._rawCppInfo.ContainNums[index]
        if num ~= nil and 0 < num then
          teammateToNum[playerUin] = num
        end
      end
    end
  end
  return teammateToNum
end

function ItemBase:IsExposureItem()
  if self._rawCppInfo and self._rawCppInfo.bIsWantedItem then
    if self.id == 15080050196 and self.bindPlayerId ~= 0 then
      return false
    end
    return true
  end
  return false
end

function ItemBase:IsRainbowSixCar()
  return self.id == 15200000201
end

function ItemBase:GetRemainingCooldown()
  if self._rawCppInfo then
    local gameState = InGameController:Get():GetGameState()
    if gameState then
      local serverTime = gameState:GetServerWorldTimeSeconds()
      return self._rawCppInfo:GetRemainingCooldown(serverTime)
    end
  end
  return 0
end

function ItemBase:GetCooldownEndTimestamp()
  return self._rawCppInfo and self._rawCppInfo:GetCooldownEndTimestamp() or 0
end

function ItemBase:GetUseCount()
  return self._rawCppInfo and self._rawCppInfo.UseCount or 0
end

function ItemBase:GetMaxUseCount()
  return self._rawCppInfo and self._rawCppInfo.MaxUseCount or 0
end

function ItemBase:IsPokerBoxStrictlyFull()
  if self.rawPropInfo then
    local itemIds = {}
    for _, propInfo in ipairs(self.rawPropInfo.poker_list) do
      table.insert(itemIds, propInfo.id)
    end
    itemIds = table.unique(itemIds, true)
    return #itemIds == 54
  end
  return false
end

extendclass(ItemBase, require("DFM.Business.DataStruct.ItemStruct.ItemBase_Feature"))
return ItemBase
