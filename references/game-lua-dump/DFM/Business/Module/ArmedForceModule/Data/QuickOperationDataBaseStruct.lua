-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Data.QuickOperationDataBaseStruct
-- Debug source: @QuickOperationDataBaseStruct.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Data/QuickOperationDataBaseStruct.lua
-- Native chunk: module_bytecode/000180_QuickOperationDataBaseStruct.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local QuickOperationDataBaseStruct = class("QuickOperationDataBaseStruct", LuaObject)

function QuickOperationDataBaseStruct:Ctor(id, type)
  self.id = id
  self.itemMainType = ItemHelperTool.GetMainTypeById(self.id)
  self.item = ItemBase:NewIns(id)
  self._curBuyNum = 0
  self._curMoveNum = 0
  self._curDepositoryNum = 0
  self._curOperationNum = 0
  self._maxStackCount = ItemConfigTool.GetMaxStacksNumById(id)
  self._itemDatas = {}
  self:InitData()
  self:InitDepositoryItems()
end

function QuickOperationDataBaseStruct:InitData()
end

function QuickOperationDataBaseStruct:GetItemId()
  return self.id
end

function QuickOperationDataBaseStruct:GetItem()
  return self.item
end

function QuickOperationDataBaseStruct:InitDepositoryItems()
  local groupId = self:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  self._curDepositoryNum = 0
  local allMatchItems = Server.InventoryServer:GetItemsById(self.id, groupId)
  for gid, item in pairs(allMatchItems) do
    local result = true
    local inSlot = item.InSlot
    if inSlot and inSlot.SlotType == ESlotType.SafeBoxContainer and Module.Inventory:CheckSafeBoxExpiredStatus() then
      logerror("QuickOperationDataBaseStruct:InitDepositoryItems 安全箱过期了， 过滤掉安全箱里的仓库数量")
      result = false
    end
    if result and ItemHelperTool.IsExpiredByItemBase(item) then
      logwarning("QuickOperationDataBaseStruct:InitDepositoryItems 道具过期了，过滤掉过期道具 id:", self.id, "gid:", gid)
      result = false
    end
    if result then
      self._curDepositoryNum = self._curDepositoryNum + item.num
    end
  end
end

function QuickOperationDataBaseStruct:GetDepositoryNum()
  return self._curDepositoryNum
end

function QuickOperationDataBaseStruct:CheckAndFreedItemData(item)
  if self._itemDatas[item.gid] and self._itemDatas[item.gid].buyNum + self._itemDatas[item.gid].moveNum == 0 then
    self._itemDatas[item.gid] = nil
  end
end

function QuickOperationDataBaseStruct:CalculateBuyNum(item, num)
  declare_if_nil(self._itemDatas, item.gid, {
    id = item.id,
    gid = item.gid,
    moveNum = 0,
    buyNum = 0
  })
  self._itemDatas[item.gid].buyNum = self._itemDatas[item.gid].buyNum + num
  self:CheckAndFreedItemData(item)
  self._curBuyNum = self._curBuyNum + num
  self._curOperationNum = self._curOperationNum + num
end

function QuickOperationDataBaseStruct:GetBuyNum()
  return self._curBuyNum
end

function QuickOperationDataBaseStruct:CalculateMoveNum(item, num)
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
  self._curDepositoryNum = self._curDepositoryNum - num
end

function QuickOperationDataBaseStruct:CalculateNum_Outfit(item, num)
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
end

function QuickOperationDataBaseStruct:GetMoveNum()
  return self._curMoveNum
end

function QuickOperationDataBaseStruct:GetOperationNum()
  return self._curOperationNum
end

function QuickOperationDataBaseStruct:GetAddNum()
  return 0
end

function QuickOperationDataBaseStruct:GetMaxStackCount()
  return self._maxStackCount
end

function QuickOperationDataBaseStruct:SetItemData(item, moveNum, buyNum)
  self._itemDatas[item.gid] = {
    id = item.id,
    gid = item.gid,
    moveNum = moveNum,
    buyNum = buyNum
  }
  self:CheckAndFreedItemData(item)
end

function QuickOperationDataBaseStruct:GetItemDataByGid(gid)
  return self._itemDatas[gid]
end

function QuickOperationDataBaseStruct:GetAllItemDatas()
  return self._itemDatas
end

function QuickOperationDataBaseStruct:Redistribution()
  local groupId = self:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  logwarning(string.format("QuickOperationDataBaseStruct:Redistribution id = %s 重新分配开始++++++++++++++++++++++++++++", self.id))
  local curDepositoryNum = 0
  local curBuyNum = 0
  local curMoveNum = 0
  local allMatchItems = Server.InventoryServer:GetItemsById(self.id, groupId)
  for gid, item in pairs(allMatchItems) do
    local result = true
    local inSlot = item.InSlot
    if inSlot and inSlot.SlotType == ESlotType.SafeBoxContainer and Module.Inventory:CheckSafeBoxExpiredStatus() then
      logerror("QuickOperationDataBaseStruct:Redistribution 安全箱过期了， 过滤掉安全箱里的仓库数量")
      result = false
    end
    if result and ItemHelperTool.IsExpiredByItemBase(item) then
      logwarning("QuickOperationDataBaseStruct:Redistribution 道具过期了，过滤掉过期道具 id:", self.id, "gid:", gid)
      result = false
    end
    if result then
      curDepositoryNum = curDepositoryNum + item.num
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
        logwarning(string.format("QuickOperationDataBaseStruct:Redistribution itemData id = %s, gid = %s, 数据刷新 moveNum: %s => %s, buyNum: %s => %s", itemData.id, itemData.gid, itemData.moveNum, moveOperateNum, itemData.buyNum, buyNum))
      end
      itemData.moveNum = moveOperateNum
      itemData.buyNum = buyNum
    else
      curMoveNum = curMoveNum + moveNum
      curBuyNum = curBuyNum + buyNum
    end
  end
  if self._curDepositoryNum ~= math.max(0, curDepositoryNum) or self._curMoveNum ~= curMoveNum or self._curBuyNum ~= curBuyNum then
    logwarning(string.format("QuickOperationDataBaseStruct:Redistribution itemData id = %s, 数据刷新 curDepositoryNum: %s => %s, curMoveNum: %s => %s, curBuyNum: %s => %s", self.id, self._curDepositoryNum, math.max(0, curDepositoryNum), self._curMoveNum, curMoveNum, self._curBuyNum, curBuyNum))
  end
  self._curDepositoryNum = math.max(0, curDepositoryNum)
  self._curBuyNum = curBuyNum
  self._curMoveNum = curMoveNum
  Module.ArmedForce.Config.evtQuickOperationDataInfoChanged:Invoke(self.id)
end

function QuickOperationDataBaseStruct:CheckInSOLChallengeMode()
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow(), EMainFlowStageType.SOLChallenge) then
    return true
  else
    return false
  end
end

function QuickOperationDataBaseStruct:GetArenaShopLimitType()
  if self:CheckInSOLChallengeMode() then
    local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(self.id)
    if goods then
      local arenaShopLimitType = goods:GetArenaShopLimitType()
      return arenaShopLimitType
    end
  end
  return 0
end

return QuickOperationDataBaseStruct
