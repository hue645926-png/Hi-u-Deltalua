-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceBatchLogic
-- Debug source: @ArmedForceBatchLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceBatchLogic.lua
-- Native chunk: module_bytecode/000184_ArmedForceBatchLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceBatchLogic = {}
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")

function ArmedForceBatchLogic.CheckItemCanBatch(item1, item2)
  local itemFeature1 = item1:GetFeature()
  local curDurability1 = 1
  local itemFeature2 = item2:GetFeature()
  local curDurability2 = 1
  if itemFeature1 and itemFeature1.GetDurabilityCurValue then
    curDurability1 = itemFeature1:GetDurabilityCurValue()
  end
  if itemFeature2 and itemFeature2.GetDurabilityCurValue then
    curDurability2 = itemFeature2:GetDurabilityCurValue()
  end
  return ItemBaseTool.CompareItem(item1, item2) and item1:CheckIsBind() == item2:CheckIsBind() and curDurability1 == curDurability2
end

function ArmedForceBatchLogic.DoBatchItem(targetSlotType, fitSampleItem)
  local itemId = fitSampleItem.id
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  loginfo("[ ArmedForce ]-------------------当前槽位推荐药品最大堆叠数量:", maxStackNum)
  local finalNeedNum = math.min(fitSampleItem.num, maxStackNum)
  local needNum = finalNeedNum
  fitSampleItem:ClientSetNum(needNum)
  loginfo("[ ArmedForce ]-------------------当前槽位推荐药品需要:", needNum)
  local targetSlot = Server.InventoryServer:GetSlot(targetSlotType)
  local curSlotEquipedItem = targetSlot:GetEquipItem()
  local toItem
  local changeNum = fitSampleItem.num
  if curSlotEquipedItem then
    if not ArmedForceBatchLogic.CheckItemCanBatch(curSlotEquipedItem, fitSampleItem) then
      ItemOperaTool.DoUnEquipItem(curSlotEquipedItem)
      logwarning("[ ArmedForce ]-------------------槽位: ", targetSlotType, " 不符合, 先卸掉原有堆叠道具")
    else
      toItem = curSlotEquipedItem
      changeNum = fitSampleItem.num - curSlotEquipedItem.num
      logwarning("[ ArmedForce ]-------------------槽位: ", targetSlotType, " 符合, 当前槽位已有该道具", curSlotEquipedItem.num, "个，可继续堆叠")
    end
  end
  local bNeedBatchBuy = false
  if 0 < changeNum then
    local needBuyNum = ArmedForceBatchLogic._BatchFromInventory(targetSlotType, fitSampleItem)
    if 0 < needBuyNum then
      fitSampleItem:ClientSetNum(needBuyNum)
      logwarning("[ ArmedForce ]-------------------槽位: ", targetSlotType, "还需要买", needBuyNum, "个")
      bNeedBatchBuy = true
    else
      fitSampleItem:ClientSetNum(0)
      logwarning("[ ArmedForce ]-------------------槽位: ", targetSlotType, "已经补齐，还需要买", needBuyNum, "个")
    end
  elseif toItem then
    local takeOffNum = math.abs(changeNum)
    local mainDepositSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
    ItemOperaTool.DoPlaceItem(toItem, mainDepositSlot, false, takeOffNum)
    loginfo("[ ArmedForce ]-------------------原槽位多余，卸下:", takeOffNum)
  end
  return fitSampleItem, bNeedBatchBuy, finalNeedNum
end

function ArmedForceBatchLogic._BatchFromInventory(targetSlotType, fitSampleItem)
  local needNum = fitSampleItem.num
  local finalOperateItemNums = {}
  local targetGroup = ESlotGroup.Player
  local targetSlot = Server.InventoryServer:GetSlot(targetSlotType)
  local toItem = targetSlot:GetEquipItem()
  local invGidList = Module.ArmedForce.Field:GetSortedGidListByPos(targetSlotType)
  if invGidList and next(invGidList) then
    for _, gid in ipairs(invGidList) do
      local optItem = Server.InventoryServer:GetItemByGid(gid, targetGroup)
      if ArmedForceBatchLogic.CheckItemCanBatch(fitSampleItem, optItem) then
        local moveItemNum = optItem.num
        local maxStackNum = ItemConfigTool.GetMaxStacksNumById(optItem.id)
        if 0 < needNum then
          if toItem == nil then
            toItem = optItem
            local finalOperateNum = 0
            if needNum <= moveItemNum then
              moveItemNum = needNum
              needNum = 0
              loginfo("[ ArmedForce ]-------------------本次move:", moveItemNum, "剩余需要change:", needNum)
              finalOperateNum = moveItemNum
              table.insert(finalOperateItemNums, {item = optItem, num = finalOperateNum})
              local remainNum = optItem.num - moveItemNum
              if 0 < remainNum then
                loginfo("[ ArmedForce ]-------------------item被拆分,仓库遗留数目:", remainNum)
              end
            elseif 0 < moveItemNum then
              needNum = needNum - moveItemNum
              loginfo("[ ArmedForce ]-------------------本次move:", moveItemNum, "剩余需要change:", needNum)
              finalOperateNum = moveItemNum
              table.insert(finalOperateItemNums, {item = optItem, num = finalOperateNum})
            end
          else
            local oriNum = moveItemNum
            local needFillStackItemNum = toItem.num
            local curStackCanFillNum = maxStackNum - needFillStackItemNum
            local finalOperateNum = 0
            if moveItemNum >= needNum then
              moveItemNum = needNum
              needNum = 0
              loginfo("[ ArmedForce ]-------------------本次move:", moveItemNum, "剩余需要change:", needNum)
              if 0 < curStackCanFillNum then
                if curStackCanFillNum < moveItemNum then
                  finalOperateNum = curStackCanFillNum
                  if 0 < finalOperateNum then
                    table.insert(finalOperateItemNums, {item = optItem, num = finalOperateNum})
                    moveItemNum = moveItemNum - curStackCanFillNum
                    needFillStackItemNum = maxStackNum
                    toItem.num = needFillStackItemNum
                  end
                  local remainNum = oriNum - moveItemNum
                  if 0 < remainNum then
                    loginfo("[ ArmedForce ]-------------------item被拆分,仓库遗留数目:", remainNum)
                  end
                elseif 0 < moveItemNum then
                  finalOperateNum = moveItemNum
                  if 0 < finalOperateNum then
                    table.insert(finalOperateItemNums, {item = optItem, num = finalOperateNum})
                    needFillStackItemNum = needFillStackItemNum + moveItemNum
                    moveItemNum = 0
                    toItem.num = needFillStackItemNum
                  end
                end
              else
                loginfo("[ ArmedForce ]-------------------已达到堆叠上限")
                break
              end
            else
              needNum = needNum - moveItemNum
              loginfo("[ ArmedForce ]-------------------本次move:", moveItemNum, "剩余需要change:", needNum)
              if 0 < curStackCanFillNum then
                if curStackCanFillNum < moveItemNum then
                  finalOperateNum = curStackCanFillNum
                  if 0 < finalOperateNum then
                    table.insert(finalOperateItemNums, {item = optItem, num = finalOperateNum})
                    moveItemNum = moveItemNum - curStackCanFillNum
                    needFillStackItemNum = maxStackNum
                    toItem.num = needFillStackItemNum
                  end
                  local remainNum = oriNum - moveItemNum
                  if 0 < remainNum then
                    loginfo("[ ArmedForce ]-------------------item被拆分,仓库遗留数目:", remainNum)
                  end
                elseif 0 < moveItemNum then
                  finalOperateNum = moveItemNum
                  table.insert(finalOperateItemNums, {item = optItem, num = finalOperateNum})
                  needFillStackItemNum = needFillStackItemNum + moveItemNum
                  moveItemNum = 0
                  toItem.num = needFillStackItemNum
                end
              else
                loginfo("[ ArmedForce ]-------------------已达到堆叠上限")
                break
              end
            end
          end
        else
          loginfo("[ ArmedForce ]-------------------已满足所需数量条件")
          break
        end
      end
    end
  end
  ItemOperaTool.DoPlaceItems(finalOperateItemNums, targetSlot, false, {bAutoMerge = true})
  
  local function fOnDepositBatchRes(res)
    loginfo("[ ArmedForce ]-------------------仓库合并移动同步完成")
  end
  
  Server.InventoryServer:SyncInventoryChanged(fOnDepositBatchRes)
  return needNum
end

function ArmedForceBatchLogic.DoBatchMedicine(fitSampleItem)
  local bDoEquipItem = false
  loginfo("[ zwj ]-------------------药品合批开始")
  local itemId = fitSampleItem.id
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  local needNum = math.min(fitSampleItem.num, maxStackNum)
  loginfo("[ zwj ]-------------------推荐药品需求:", needNum)
  local invGidList = Module.ArmedForce.Field:GetSortedGidListByPos(ESlotType.Medicine)
  local targetSlot = Server.InventoryServer:GetSlot(ESlotType.Medicine)
  local equipedItem = targetSlot:GetEquipItem()
  if equipedItem then
    if not ArmedForceBatchLogic.CheckItemCanBatch(equipedItem, fitSampleItem, true) then
      ItemOperaTool.DoUnEquipItem(equipedItem)
      loginfo("[ zwj ]-------------------卸下不符合推荐的药品")
    else
      needNum = needNum - equipedItem.num
      loginfo("[ zwj ]-------------------已装备数量：" .. equipedItem.num .. " 新需求：" .. needNum)
    end
  end
  if needNum < 0 then
    local takeOffNum = math.abs(needNum)
    loginfo("[ zwj ]-------------------已装备数量高于需求，卸下多余数量：" .. takeOffNum)
    local mainContainer = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
    ItemOperaTool.DoPlaceItem(equipedItem, mainContainer, false, takeOffNum)
    loginfo("[ zwj ]-------------------药品合批结束")
  elseif 0 < needNum then
    loginfo("[ zwj ]-------------------已装备数量低于需求")
    local optItemTable = {}
    if invGidList and next(invGidList) then
      for _, gid in ipairs(invGidList) do
        if 0 < needNum then
          local optItem = Server.InventoryServer:GetItemByGid(gid)
          if ArmedForceBatchLogic.CheckItemCanBatch(fitSampleItem, optItem, true) and optItem.InSlot.SlotType ~= ESlotType.Medicine then
            if needNum > optItem.num then
              table.insert(optItemTable, {
                item = optItem,
                num = optItem.num
              })
              needNum = needNum - optItem.num
            else
              table.insert(optItemTable, {item = optItem, num = needNum})
              needNum = 0
            end
            loginfo("[ zwj ]-------------------找到符合的道具，数量：" .. optItem.num .. " 来自SlotType：" .. optItem.InSlot.SlotType .. " 新需求：" .. needNum)
          end
        end
      end
    end
    
    local function fOnSyncInvFinished(res)
      loginfo("[ zwj ]-------------------药品合批结束")
    end
    
    if 0 < needNum then
      loginfo("[ zwj ]-------------------还有" .. needNum .. "无法满足")
    else
      loginfo("[ zwj ]-------------------把符合推荐的道具合批到槽位中")
      ItemOperaTool.DoPlaceItems(optItemTable, targetSlot, false, {bAutoMerge = true})
      bDoEquipItem = true
    end
  else
    loginfo("[ zwj ]-------------------药品合批结束")
  end
  return bDoEquipItem
end

function ArmedForceBatchLogic.DoBatchDrug(fitSampleItem, SlotType, targetSlotType)
  local bDoEquipItem = false
  loginfo("[ LZW ]-------------------药品合批开始")
  local itemId = fitSampleItem.id
  local maxStackNum = ItemConfigTool.GetMaxStacksNumById(itemId)
  local needNum = math.min(fitSampleItem.num, maxStackNum)
  loginfo("[ LZW ]-------------------推荐药品需求:", needNum)
  local invGidList = Module.ArmedForce.Field:GetSortedGidListByPos(SlotType)
  if 0 < needNum then
    loginfo("[ LZW ]-------------------已装备数量低于需求")
    local optItemTable = {}
    if invGidList and next(invGidList) then
      for _, gid in ipairs(invGidList) do
        if 0 < needNum then
          local optItem = Server.InventoryServer:GetItemByGid(gid)
          if ArmedForceBatchLogic.CheckItemCanBatch(fitSampleItem, optItem, true) then
            if needNum > optItem.num then
              table.insert(optItemTable, {
                item = optItem,
                num = optItem.num
              })
              needNum = needNum - optItem.num
            else
              table.insert(optItemTable, {item = optItem, num = needNum})
              needNum = 0
            end
            loginfo("[ LZW ]-------------------找到符合的道具，数量：" .. optItem.num .. " 来自SlotType：" .. optItem.InSlot.SlotType .. " 新需求：" .. needNum)
          end
        end
      end
    end
    
    local function fOnSyncInvFinished(res)
      loginfo("[ LZW ]-------------------药品合批结束")
    end
    
    if 0 < needNum then
      loginfo("[ LZW ]-------------------还有" .. needNum .. "无法满足")
    else
      loginfo("[ LZW ]-------------------把符合推荐的道具合批到槽位中")
      ItemOperaTool.DoPlaceItems(optItemTable, Server.InventoryServer:GetSlot(targetSlotType), false, {bAutoMerge = true})
      bDoEquipItem = true
    end
  else
    loginfo("[ LZW ]-------------------药品合批结束")
  end
  return bDoEquipItem
end

return ArmedForceBatchLogic
