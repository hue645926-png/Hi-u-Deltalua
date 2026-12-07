-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataMedicineStruct
-- Debug source: @QuickOperationDataMedicineStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Data/QuickOperationDataMedicineStruct.lua
-- Native chunk: module_bytecode/000182_QuickOperationDataMedicineStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ArmedForceExpiredLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic")
local QuickOperationDataBaseStruct = require("DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataBaseStruct")
local QuickOperationDataMedicineStruct = class("QuickOperationDataMedicineStruct", QuickOperationDataBaseStruct)

function QuickOperationDataMedicineStruct:InitData()
  self._depositoryPropInfos = {}
end

function QuickOperationDataMedicineStruct:InitDepositoryItems()
  self._curDepositoryNum = 0
  self._depositoryPropInfos = {}
  local groupId = self:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  local allMatchItems = Server.InventoryServer:GetItemsById(self.id, groupId)
  for gid, item in pairs(allMatchItems) do
    local result = true
    local inSlot = item.InSlot
    if inSlot and inSlot.SlotType == ESlotType.SafeBoxContainer and Module.Inventory:CheckSafeBoxExpiredStatus() then
      logerror("QuickOperationDataMedicineStruct:InitDepositoryItems 安全箱过期了， 过滤掉安全箱里的仓库数量")
      result = false
    end
    if result and ItemHelperTool.IsExpiredByItemBase(item) then
      logwarning("QuickOperationDataMedicineStruct:InitDepositoryItems 道具过期了，过滤掉过期道具 id:", self.id, "gid:", gid)
      result = false
    end
    if result and self:CheckDurabilityMatch(item:GetRawPropInfo()) then
      self._curDepositoryNum = self._curDepositoryNum + item.num
      local newPropInfo = {}
      deepcopy(newPropInfo, item:GetRawPropInfo())
      newPropInfo.originalGid = newPropInfo.gid
      self:AddDepositoryPropInfo(newPropInfo)
    end
  end
end

function QuickOperationDataMedicineStruct:AddDepositoryPropInfo(propInfo)
  if self:CheckDurabilityMatch(propInfo) then
    local isTimeLimited, _ = ItemHelperTool.IsExpiredItemByPropInfo(propInfo)
    if isTimeLimited then
      table.insert(self._depositoryPropInfos, 1, propInfo)
    else
      table.insert(self._depositoryPropInfos, propInfo)
    end
  end
end

function QuickOperationDataMedicineStruct:GetDepositoryPropInfo(gid)
  if gid then
    local propInfo = table.find(self._depositoryPropInfos, function(v, k)
      return v.gid == gid
    end)
    if propInfo then
      table.removebyvalue(self._depositoryPropInfos, propInfo)
      return propInfo
    else
      return nil
    end
  elseif not table.isempty(self._depositoryPropInfos) then
    return table.remove(self._depositoryPropInfos, 1)
  end
  return nil
end

function QuickOperationDataMedicineStruct:GetAddNum()
  if self.item:IsMedicine() then
    return self._maxStackCount
  end
end

function QuickOperationDataMedicineStruct:CalculateMoveNum(item, num)
  declare_if_nil(self._itemDatas, item.gid, {
    id = item.id,
    gid = item.gid,
    moveNum = 0,
    buyNum = 0
  })
  self._itemDatas[item.gid].moveNum = self._itemDatas[item.gid].moveNum + num
  self:CheckAndFreedItemData(item)
  self._curMoveNum = self._curMoveNum + num
  self._curOperationNum = self._curOperationNum + num
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if slotGroupId == ESlotGroup.OutFit or self:CheckDurabilityMatch(item:GetRawPropInfo()) then
    self._curDepositoryNum = self._curDepositoryNum - num
  end
end

function QuickOperationDataMedicineStruct:CheckDurabilityMatch(propInfo)
  if propInfo then
    local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.id)
    if itemMainType == EItemType.Medicine then
      local drugDuration = Module.SystemSetting:GetDrugDuration()
      if 0 < drugDuration then
        local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(propInfo.id)
        local curDurability = ItemHealthInfo.Durability
        local maxDurability = ItemHealthInfo.Durability
        curDurability = propInfo.health and propInfo.health ~= 0 and propInfo.health or curDurability
        maxDurability = propInfo.health_max and propInfo.health_max ~= 0 and propInfo.health_max or maxDurability
        if 0 < curDurability and 0 < maxDurability then
          local curDuration = curDurability / maxDurability * 100
          if drugDuration <= curDuration then
            return true
          end
        else
          logerror("QuickOperationDataMedicineStruct:CheckDurabilityMatch 非耐久度道具", ItemConfigTool.GetItemName(propInfo.id), propInfo.id)
          return true
        end
      else
        return true
      end
    end
  end
  return false
end

function QuickOperationDataMedicineStruct:Redistribution()
  logwarning(string.format("QuickOperationDataMedicineStruct:Redistribution id = %s 重新分配开始++++++++++++++++++++++++++++", self.id))
  local curDepositoryNum = 0
  local curBuyNum = 0
  local curMoveNum = 0
  local groupId = self:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  local allMatchItems = Server.InventoryServer:GetItemsById(self.id, groupId)
  local canUseGidList = {}
  local updataGidMap = {}
  for _, item in pairs(allMatchItems) do
    local result = true
    local inSlot = item.InSlot
    if inSlot and inSlot.SlotType == ESlotType.SafeBoxContainer and Module.Inventory:CheckSafeBoxExpiredStatus() then
      logerror("QuickOperationDataMedicineStruct:Redistribution 安全箱过期了， 过滤掉安全箱里的仓库数量")
      result = false
    end
    if result and ItemHelperTool.IsExpiredByItemBase(item) then
      logwarning("QuickOperationDataMedicineStruct:Redistribution 道具过期了，过滤掉过期道具 id:", self.id)
      result = false
    end
    if result then
      if self._itemDatas[item.gid] or self:CheckDurabilityMatch(item:GetRawPropInfo()) then
        curDepositoryNum = curDepositoryNum + item.num
      end
      local healthFeature = item:GetFeature(EFeatureType.Health)
      if healthFeature and healthFeature:GetDurabilityPercent() == 1 and not self._itemDatas[item.gid] then
        table.insert(canUseGidList, item.gid)
      end
    end
  end
  for gid, itemData in pairs(self._itemDatas) do
    local moveNum = itemData.moveNum
    local buyNum = itemData.buyNum
    if 0 < curDepositoryNum then
      local moveOperateNum = math.min(moveNum, curDepositoryNum)
      curDepositoryNum = curDepositoryNum - moveOperateNum
      if 0 < buyNum then
        local buyOperateNum = math.min(buyNum, curDepositoryNum)
        moveOperateNum = moveOperateNum + buyOperateNum
        curDepositoryNum = curDepositoryNum - buyOperateNum
        buyNum = buyNum - buyOperateNum
      end
      curMoveNum = curMoveNum + moveOperateNum
      curBuyNum = curBuyNum + buyNum
      if moveOperateNum ~= itemData.moveNum or buyNum ~= itemData.buyNum then
        if not table.isempty(canUseGidList) then
          updataGidMap[gid] = table.remove(canUseGidList)
        end
        logwarning(string.format("QuickOperationDataMedicineStruct:Redistribution itemData id = %s, gid = %s, 数据刷新 moveNum: %s => %s, buyNum: %s => %s", itemData.id, itemData.gid, itemData.moveNum, moveOperateNum, itemData.buyNum, buyNum))
      end
      itemData.moveNum = moveOperateNum
      itemData.buyNum = buyNum
    else
      curMoveNum = curMoveNum + moveNum
      curBuyNum = curBuyNum + buyNum
    end
  end
  if self._curDepositoryNum ~= math.max(0, curDepositoryNum) or self._curMoveNum ~= curMoveNum or self._curBuyNum ~= curBuyNum then
    logwarning(string.format("QuickOperationDataMedicineStruct:Redistribution itemData id = %s, 数据刷新 curDepositoryNum: %s => %s, curMoveNum: %s => %s, curBuyNum: %s => %s", self.id, self._curDepositoryNum, math.max(0, curDepositoryNum), self._curMoveNum, curMoveNum, self._curBuyNum, curBuyNum))
  end
  self._curDepositoryNum = math.max(0, curDepositoryNum)
  self._curBuyNum = curBuyNum
  self._curMoveNum = curMoveNum
  if not table.isempty(updataGidMap) then
    for oldGid, newGid in pairs(updataGidMap) do
      local oldData = self._itemDatas[oldGid]
      if oldData then
        local newData = {
          id = oldData.id,
          gid = newGid,
          moveNum = oldData.moveNum,
          buyNum = oldData.buyNum
        }
        local oldItem = Server.InventoryServer:GetItemByGid(oldGid, ESlotGroup.Preset)
        local newItem = Server.InventoryServer:GetItemByGid(newGid, groupId)
        if oldItem and newItem then
          local newPropInfo = {}
          local propInfo = newItem:GetRawPropInfo()
          deepcopy(newPropInfo, propInfo)
          newPropInfo.originalGid = newPropInfo.gid
          Module.ArmedForce.Config.evtOnOperationItemViewUpDatePropInfo:Invoke(oldItem, newPropInfo)
          self._itemDatas[oldGid] = nil
          self._itemDatas[newGid] = newData
        end
      end
    end
  end
  Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(self.id)
end

return QuickOperationDataMedicineStruct
