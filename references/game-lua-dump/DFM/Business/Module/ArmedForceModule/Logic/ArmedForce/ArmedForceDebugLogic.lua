-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDebugLogic
-- Debug source: @ArmedForceDebugLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceDebugLogic.lua
-- Native chunk: module_bytecode/000186_ArmedForceDebugLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceDebugLogic = {}
local ArmedForceRecommendationsLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceRecommendationsLogic")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local debugMapPlanLevel2Name = {
  [1] = "轻装上阵",
  [2] = "战局生存",
  [3] = "战场主宰"
}

function ArmedForceDebugLogic.DebugShowRecommendationsProcess()
  loginfo("[ ArmedForce ]-------------##################################################################智能推荐配装")
  for armId = 1, 4 do
    loginfo("[ ArmedForce ]-------------#####定制化兵种预设概览######:", armId, Module.ArmedForce.Config.MapArmId2Name[armId])
    for planLevel = 1, 3 do
      loginfo("[ ArmedForce ]----------------###方案###:", planLevel, debugMapPlanLevel2Name[planLevel])
      for _, slotType in pairs(EActualSlotType) do
        if ItemHelperTool.IsEquipmentSlotType(slotType) then
          local fitSampleItem, bNeedBuy = ArmedForceRecommendationsLogic.TryGetFitSampleItemProcess(armId, slotType, planLevel)
          local targetSlotType = slotType
          local targetGroup = ESlotGroup.Player
          local targetSlot = Server.InventoryServer:GetSlot(targetSlotType, targetGroup)
          local curSlotEquipedItem = targetSlot and targetSlot:GetEquipItem()
          local planKey = string.format("%s_%s_%s", tostring(armId), tostring(slotType), tostring(planLevel))
          local durabilityPer = 1
          local dynamicGuidePrice = fitSampleItem and Server.ShopServer:GetShopStackDynamicGuidePriceByItem(fitSampleItem, durabilityPer) or 0
          if curSlotEquipedItem and ItemBaseTool.CompareItem(curSlotEquipedItem, fitSampleItem) and curSlotEquipedItem.gid == fitSampleItem.gid then
            loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", curSlotEquipedItem.name, "装备gid:", curSlotEquipedItem.gid, "装备id:", curSlotEquipedItem.id, "【来源:槽位原装备】, planKey", planKey, "价值:", dynamicGuidePrice)
          elseif fitSampleItem then
            if bNeedBuy then
              loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "【来源:商店待购买】, planKey", planKey, "价值:", dynamicGuidePrice)
            else
              loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "【来源:仓库待替换】, planKey", planKey, "价值:", dynamicGuidePrice)
            end
          else
            loginfo("[ ArmedForce ]-------------------槽位: ", slotType, " 空 【来源:无符合筛选条件道具】, planKey", planKey)
          end
        end
      end
    end
  end
end

function ArmedForceDebugLogic.DebugShowSingleRecommendationProcess(armId, planLevel)
  loginfo("[ ArmedForce ]----------------###兵种id为", armId, "的智能方案###:", planLevel, debugMapPlanLevel2Name[planLevel])
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsEquipmentSlotType(slotType) then
      local fitSampleItem, bNeedBuy = ArmedForceRecommendationsLogic.TryGetFitSampleItemProcess(armId, slotType, planLevel)
      local targetSlotType = slotType
      local targetGroup = ESlotGroup.Player
      local targetSlot = Server.InventoryServer:GetSlot(targetSlotType, targetGroup)
      local curSlotEquipedItem = targetSlot and targetSlot:GetEquipItem()
      local planKey = string.format("%s_%s_%s", tostring(armId), tostring(slotType), tostring(planLevel))
      local durabilityPer = 1
      local dynamicGuidePrice = fitSampleItem and Server.ShopServer:GetShopStackDynamicGuidePriceByItem(fitSampleItem, durabilityPer) or 0
      if curSlotEquipedItem and ItemBaseTool.CompareItem(curSlotEquipedItem, fitSampleItem) and curSlotEquipedItem.gid == fitSampleItem.gid then
        loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", curSlotEquipedItem.name, "装备gid:", curSlotEquipedItem.gid, "装备id:", curSlotEquipedItem.id, "【来源:槽位原装备】, planKey", planKey, "价值:", dynamicGuidePrice)
      elseif fitSampleItem then
        if bNeedBuy then
          loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "【来源:商店待购买】, planKey", planKey, "价值:", dynamicGuidePrice)
        else
          loginfo("[ ArmedForce ]-------------------槽位:", slotType, "装备Name:", fitSampleItem.name, "装备gid:", fitSampleItem.gid, "装备id:", fitSampleItem.id, "【来源:仓库待替换】, planKey", planKey, "价值:", dynamicGuidePrice)
        end
      else
        loginfo("[ ArmedForce ]-------------------槽位: ", slotType, " 空 【来源:无符合筛选条件道具】, planKey", planKey)
      end
    end
  end
end

return ArmedForceDebugLogic
