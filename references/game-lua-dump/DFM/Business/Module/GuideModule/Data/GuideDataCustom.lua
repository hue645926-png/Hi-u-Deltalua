-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataCustom
-- Debug sources: @GuideDataCustom.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataCustom = {}

-- Original source @GuideDataCustom.lua, lines 20-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsPlayerHaveAmorRepairItem].<upvalue:log>
GuideDataCustom.IsPlayerHaveAmorRepairItem = function(...)
  loginfo("[GuideDataCustom]", ...)
end

-- Original source @GuideDataCustom.lua, lines 21-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:OnSkillAgainstVideoStepEnd].<upvalue:warn>
GuideDataCustom.OnSkillAgainstVideoStepEnd = function(...)
  logwarning("[GuideDataCustom]", ...)
end

-- Original source @GuideDataCustom.lua, lines 22-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddGuideWidgetLootingItem].<upvalue:err>
GuideDataCustom.TryAddGuideWidgetLootingItem = function(...)
  logerror("[GuideDataCustom]", ...)
end

-- Original source @GuideDataCustom.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:Ctor]
GuideDataCustom.Ctor = function(self)
  self._timerHandler = nil
end

-- Original source @GuideDataCustom.lua, lines 31-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:Destroy]
GuideDataCustom.Destroy = function(self)
end

-- Original source @GuideDataCustom.lua, lines 35-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:OnStartGuide]
GuideDataCustom.OnStartGuide = function(self)
  local ret = 1
  local args = self._guideCfg.Args
  local optArgs = self._guideCfg.OptArgs
  local guideDataCustomConfigIdx = tonumber(args)
  if guideDataCustomConfigIdx ~= nil then
    local guideCustomConfig = GuideConfig.TableGuideCustomConfig[guideDataCustomConfigIdx]
    local funcname = guideCustomConfig.Args[1]
    local params = {}
    for idx, arg in ipairs(guideCustomConfig.Args) do
      if idx ~= 1 then
        table.insert(params, arg)
      end
    end
    ret = GuideDataCustom[funcname](self, params)
  else
    local arr = string.split(args, delimiter)
    assert(arr ~= false, "split failed, maybe args is empty")
    assert(0 < #arr and arr[1] ~= "", "split failed, maybe args is empty")
    local funcname = arr[1]
    local params = table.pack(select(2, unpack(arr)))
    for _, arg in pairs(optArgs) do
      table.insert(params, arg)
    end
    ret = GuideDataCustom[funcname](self, params)
  end
  ret = ret or 1
  self:EndGuide(ret)
end

-- Original source @GuideDataCustom.lua, lines 76-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHealthItemEnough]
GuideDataCustom.CheckHealthItemEnough = function(self)
  local medItemIdList = GuideConfig.RouletteAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 83-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckDefenseItemEnough]
GuideDataCustom.CheckDefenseItemEnough = function(self)
  local medItemIdList = GuideConfig.AmorRepairItemIds
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 95-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsPlayerHaveAmorRepairItem]
GuideDataCustom.IsPlayerHaveAmorRepairItem__L95_126 = function(self)
  if Module.Guide.Field.inGamePlayerArmor < Module.Guide.Field.inGamePlayerMaxArmor then
    if GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(GuideConfig.OnlyAmorRepairItemIds) then
      log("have amort repair item in roulette")
      return 1
    end
    for _, item in pairs(GuideConfig.OnlyAmorRepairItemIds) do
      local items = Server.InventoryServer:GetItemsById(item, ESlotGroup.Player)
      if items and 0 < #items then
        log("have amort repair item in bag")
        return 2
      end
    end
  end
  if Module.Guide.Field.inGamePlayerHelmetArmor < Module.Guide.Field.inGamePlayerHelmetMaxArmor then
    if GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(GuideConfig.OnlyHelmetAmorRepairItemIds) then
      log("have helmet amort repair item in roulette")
      return 1
    end
    for _, item in pairs(GuideConfig.OnlyHelmetAmorRepairItemIds) do
      local items = Server.InventoryServer:GetItemsById(item, ESlotGroup.Player)
      if items and 0 < #items then
        log("have helmet amort repair item in bag")
        return 2
      end
    end
  end
  log("nothing in both bag and roulette")
  return 3
end

-- Original source @GuideDataCustom.lua, lines 129-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckOnlyArmorRepairItemEnough]
GuideDataCustom.CheckOnlyArmorRepairItemEnough = function(self)
  local medItemIdList = GuideConfig.OnlyAmorRepairItemIds
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 136-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckOnlyHelmetArmorRepairItemEnough]
GuideDataCustom.CheckOnlyHelmetArmorRepairItemEnough = function(self)
  local medItemIdList = GuideConfig.OnlyHelmetAmorRepairItemIds
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 143-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckLegHealthItemEnough]
GuideDataCustom.CheckLegHealthItemEnough = function(self)
  local medItemIdList = GuideConfig.RouletteLegAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 150-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHandHealthItemEnough]
GuideDataCustom.CheckHandHealthItemEnough = function(self)
  local medItemIdList = GuideConfig.RouletteHandAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 157-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHeadHealthItemEnough]
GuideDataCustom.CheckHeadHealthItemEnough = function(self)
  local medItemIdList = GuideConfig.RouletteHeadAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 164-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckChestHealthItemEnough]
GuideDataCustom.CheckChestHealthItemEnough = function(self)
  local medItemIdList = GuideConfig.RouletteChestAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 171-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemAddHp]
GuideDataCustom.SetRooleteeMedItemAddHp = function(self)
  local medItemIdList = GuideConfig.RouletteAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 181-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemAddDEF]
GuideDataCustom.SetRooleteeMedItemAddDEF = function(self)
  local medItemIdList = GuideConfig.RouletteAddDEFMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 191-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemAddArmor]
GuideDataCustom.SetRooleteeMedItemAddArmor = function(self)
  local medItemIdList = GuideConfig.OnlyAmorRepairItemIds
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 201-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemAddHelmetArmor]
GuideDataCustom.SetRooleteeMedItemAddHelmetArmor = function(self)
  local medItemIdList = GuideConfig.OnlyHelmetAmorRepairItemIds
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 211-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemLegAddHp]
GuideDataCustom.SetRooleteeMedItemLegAddHp = function(self)
  local medItemIdList = GuideConfig.RouletteLegAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 221-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemHandAddHp]
GuideDataCustom.SetRooleteeMedItemHandAddHp = function(self)
  local medItemIdList = GuideConfig.RouletteHandAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 231-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemHeadAddHp]
GuideDataCustom.SetRooleteeMedItemHeadAddHp = function(self)
  local medItemIdList = GuideConfig.RouletteHeadAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 241-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemChestAddHp]
GuideDataCustom.SetRooleteeMedItemChestAddHp = function(self)
  local medItemIdList = GuideConfig.RouletteChestAddHpMedList
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 253-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsResidentDeBuffGameItemEnough]
GuideDataCustom.IsResidentDeBuffGameItemEnough = function(self)
  local medIds = GuideConfig.MedOperationItems
  local ret = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medIds)
  return ret and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 260-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRooleteeMedItemClearDeBuff]
GuideDataCustom.SetRooleteeMedItemClearDeBuff = function(self)
  local medItemIdList = GuideConfig.MedOperationItems
  local result, medItemWrap = GuideLogic_CheckCondition.GetCurHaveMedItemInRoulette(medItemIdList)
  if medItemWrap then
    Module.HUDToolBar:SetCurSelectMedkitItemWrap(medItemWrap)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 270-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:HideRouletteMedList]
GuideDataCustom.HideRouletteMedList = function(self)
  Module.HUDToolBar:HideRouletteMedList()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 276-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveDragLootingUI]
GuideDataCustom.CheckHaveDragLootingUI = function(self)
  local result = Module.Guide.Field:GetProxyWidget(GuideConfig.EGuideProxyWidget.guideProxyLootingDrag)
  return result ~= nil and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 282-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveDoubleClickLootingUI]
GuideDataCustom.CheckHaveDoubleClickLootingUI = function(self)
  local result = Module.Guide.Field:GetProxyWidget(GuideConfig.EGuideProxyWidget.guideProxyLootingDoubleClick)
  return result ~= nil and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 288-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveAiLootingUI]
GuideDataCustom.CheckHaveAiLootingUI = function(self)
  local result = Module.Guide.Field:GetProxyWidget(GuideConfig.EGuideProxyWidget.guideProxyLootingAI)
  return result ~= nil and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 294-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveMostValueLootingUI]
GuideDataCustom.CheckHaveMostValueLootingUI = function(self)
  local result = Module.Guide.Field:GetProxyWidget(GuideConfig.EGuideProxyWidget.guideProxyLootingMostValueItem)
  return result ~= nil and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 300-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckSafeHouseHUDOpenFinish]
GuideDataCustom.CheckSafeHouseHUDOpenFinish = function(self)
  local GuideLogic = require("DFM.Business.Module.GuideModule.GuideLogic")
  local hudUIWidget
  if DFHD_LUA == 1 then
    hudUIWidget = GuideLogic.GetWidgetByPath(nil, "wtBattleMainPanel", "IrisWorldEntryMainPanel")
  else
    hudUIWidget = GuideLogic.GetWidgetByPath(nil, "wtBattleMainPanel", "IrisWorldEntryMainPanel")
  end
  if hudUIWidget then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 318-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckTopbarEnable]
GuideDataCustom.CheckTopbarEnable = function(self)
  if GuideLogic.IsTopbarEnable() then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 329-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckInSubStageCantGuide]
GuideDataCustom.CheckInSubStageCantGuide = function(self)
  if GuideLogic.IsInSubStage3dSafehouse() or GuideLogic.IsInSubStageRange() then
    return 1
  end
  if Module.IrisSafeHouse:IsEnteringSafeHouse() then
    loginfo("GuideDataCustom:CheckInSubStageCantGuide, EnteringSafeHouse")
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckIsWaitServerUpdateGuideStage]
GuideDataCustom.CheckIsWaitServerUpdateGuideStage = function(self)
  return Server.GuideServer:IsWaitServerUpdateGuideStage() and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 346-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:EnableBigMapSpecStateForGuide]
GuideDataCustom.EnableBigMapSpecStateForGuide = function(self)
  local UDFMHudHelper = import("DFMHudHelper")
  local world = GetWorld()
  UDFMHudHelper.ReSetBigmapScale(world)
  UDFMHudHelper.EnableBigmapInput(world, false)
  UDFMHudHelper.SetBigMapFocusCenterUV(world, FVector2D(0, 0))
  Module.Guide.Field.bSetBigMapInput = true
  return 1
end

-- Original source @GuideDataCustom.lua, lines 358-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:DisableBigMapSpecStateForGuide]
GuideDataCustom.DisableBigMapSpecStateForGuide = function(self)
  Module.Guide.Field.bSetBigMapInput = false
  local UDFMHudHelper = import("DFMHudHelper")
  local world = GetWorld()
  UDFMHudHelper.EnableBigmapInput(world, true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 367-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:AutoReadyMatch]
GuideDataCustom.AutoReadyMatch = function(self)
  local gameModeServer = Server.GameModeServer
  local ret, targetMatchMode = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(2, MatchSubMode.SOLPMC)
  gameModeServer:SetMatchID(0)
  gameModeServer:SetMatchMode(targetMatchMode)
  gameModeServer:SetMatchModes({targetMatchMode})
  Module.ArmedForce:MarkOutfitFlowFlag()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 378-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckLastGameIsFail]
GuideDataCustom.CheckLastGameIsFail = function(self)
  return Server.GuideServer:IsLastSolGameResultFail() and 2 or 1
end

-- Original source @GuideDataCustom.lua, lines 383-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckQuestIsGet]
GuideDataCustom.CheckQuestIsGet = function(self, params)
  local questId
  if 0 < #params then
    questId = tonumber(params[1])
  else
    questId = GuideConfig.NewPlayerGuideSpecItem.questItem
  end
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(questId)
  local result = false
  if specGuideItemInfo then
    result = Server.QuestServer:IsQuestAccepted(tonumber(specGuideItemInfo[1]))
  end
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 400-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckQuestIsRewarded]
GuideDataCustom.CheckQuestIsRewarded = function(self, params)
  if #params <= 0 then
    return 3
  end
  local questId = tonumber(params[1])
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(questId)
  local result = false
  if specGuideItemInfo then
    result = Server.QuestServer:IsQuestRewarded({questId})
  end
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 413-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckQuestIsCanReward]
GuideDataCustom.CheckQuestIsCanReward = function(self, params)
  if #params <= 0 then
    return 3
  end
  local ItemConfigId = tonumber(params[1])
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(ItemConfigId)
  local result = false
  if specGuideItemInfo then
    local questId = tonumber(specGuideItemInfo[1])
    result = not Server.QuestServer:IsQuestRewarded({questId}) and Server.QuestServer:IsQuestCompleted({questId})
  end
  return result and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 427-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CloseAllStackUI]
GuideDataCustom.CloseAllStackUI = function(self)
  Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToLobby)
  Facade.UIManager:CloseAllPopUI()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 439-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:AutoOpenSadboxAndSelectGameMode]
GuideDataCustom.AutoOpenSadboxAndSelectGameMode = function(self)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 444-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddGuideWidgetWareHouseItem]
GuideDataCustom.TryAddGuideWidgetWareHouseItem = function(self, args)
  GuideLogic.RemoveGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyInventoryItem)
  local itemIdList = Module.Guide:GetNewPlayerGuideItemInfo(GuideConfig.NewPlayerGuideSpecItem.invItem)
  local itemId = itemIdList[tonumber(args[1])]
  if not itemId then
    return 2
  end
  itemId = tonumber(itemId)
  local inventorySlotView = GuideLogic.getWidgetFuncWarehouseSlotView()
  if not inventorySlotView then
    return 2
  end
  local allItems = inventorySlotView:GetAllItems()
  for _, item in ipairs(allItems) do
    if item.id == itemId then
      if self:_WarehouseMoveByItem(item) then
        local uiIns = inventorySlotView:GetViewByItem(item)
        if uiIns then
          uiIns:SetHandleDrag(false)
          uiIns:SetHandleDoubleClick(false)
          Module.CommonWidget:SetFlagDisableOpForGuide(true)
          GuideLogic.AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyInventoryItem, uiIns)
          return 1
        else
          return 3
        end
      else
        return 2
      end
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 479-502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddGuideWidgetWareHouseItemAgain]
GuideDataCustom.TryAddGuideWidgetWareHouseItemAgain = function(self, args)
  local itemIdList = Module.Guide:GetNewPlayerGuideItemInfo(GuideConfig.NewPlayerGuideSpecItem.invItem)
  local itemId = itemIdList[tonumber(args[1])]
  if not itemId then
    return 2
  end
  itemId = tonumber(itemId)
  local inventorySlotView = GuideLogic.getWidgetFuncWarehouseSlotView()
  if not inventorySlotView then
    return 2
  end
  local allItems = inventorySlotView:GetAllItems()
  for _, item in ipairs(allItems) do
    if item.id == itemId then
      local uiIns = inventorySlotView:GetViewByItem(item)
      if uiIns then
        uiIns:SetHandleDrag(false)
        uiIns:SetHandleDoubleClick(false)
        Module.CommonWidget:SetFlagDisableOpForGuide(true)
        GuideLogic.AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyInventoryItem, uiIns)
        return 1
      end
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 505-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckIsLootingSearch]
GuideDataCustom.CheckIsLootingSearch = function(self, args)
  local lootingUI = Module.Looting:GetMainPanel()
  if not lootingUI then
    err("looting ui is nil")
    return 2
  end
  local targetUI = lootingUI._wtLootDeadbodyPanel
  if not targetUI then
    err("_wtLootDeadbodyPanel ui is nil")
    return 2
  end
  targetUI = targetUI._wtDeadbodyContainerPanel
  if not targetUI then
    err("_wtDeadbodyContainerPanel ui is nil")
    return 2
  end

  local function tryFind(widgetName)
    local targetUITemp = targetUI[widgetName]
    if not targetUITemp then
      err(widgetName, "_wtCHContainerView ui is nil")
      return 2
    end
    targetUITemp = targetUITemp._wtContainerSlotView
    if not targetUITemp then
      err("_wtContainerSlotView ui is nil")
      return 2
    end
    local allItemViews = targetUITemp:GetAllItemViews()
    for item, view in pairs(allItemViews) do
      if view._viewSearchState ~= 0 then
        return 1
      end
    end
    return 2
  end

  if tryFind("_wtCHContainerView") == 1 then
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 561-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddGuideWidgetLootingItem]
GuideDataCustom.TryAddGuideWidgetLootingItem__L561_625 = function(self, args)
  GuideLogic.RemoveGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingAI)
  local lootingUI = Module.Looting:GetMainPanel()
  if not lootingUI then
    err("looting ui is nil")
    return 2
  end
  local targetUI
  if IsHD() then
    targetUI = lootingUI.wtLootDeadbodyPanel
    if not targetUI then
      err("_wtLootDeadbodyPanel ui is nil")
      return 2
    end
    targetUI = targetUI._wtCHContainerView
    if not targetUI then
      err("_wtCHContainerView ui is nil")
      return 2
    end
    targetUI = targetUI._wtContainerSlotView
    if not targetUI then
      err("_wtContainerSlotView ui is nil")
      return 2
    end
  else
    targetUI = lootingUI:GetCurrentSubView()
    if not targetUI then
      err("_currentSubView ui is nil")
      return 2
    end
    targetUI = targetUI._wtLootDeadbodyPanel
    if not targetUI then
      err("_wtLootDeadbodyPanel ui is nil")
      return 2
    end
    targetUI = targetUI._wtCHContainerView
    if not targetUI then
      err("_wtCHContainerView ui is nil")
      return 2
    end
    targetUI = targetUI.wtContainerSlotView
    if not targetUI then
      err("wtContainerSlotView ui is nil")
      return 2
    end
  end
  local allItemViews = targetUI:GetAllItemViews()
  for item, view in pairs(allItemViews) do
    if item:IsBullet() then
      GuideLogic.AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingAI, view)
      return 1
    end
  end
  err("Still cannot find target item bullet!!")
  return 2
end

-- Original source @GuideDataCustom.lua, lines 628-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:GetLootingDeadBodyPanelHD]
GuideDataCustom.GetLootingDeadBodyPanelHD = function()
  return Module.Looting:GetMainPanel().wtLootDeadbodyPanel
end

-- Original source @GuideDataCustom.lua, lines 632-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddGuideWidgetLootingLeftWeapon]
GuideDataCustom.TryAddGuideWidgetLootingLeftWeapon = function(self)
  GuideLogic.RemoveGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingLeftWeapon)
  local targetUI = GuideDataCustom.GetLootingDeadBodyPanelHD()
  if not targetUI then
    err("_wtLootDeadbodyPanel ui is nil")
    return 2
  end
  if IsHD() then
    targetUI = targetUI._wtDeadbodyEquipPanel
    if not targetUI then
      err("_wtDeadbodyEquipPanel ui is nil")
      return 2
    end
    targetUI = targetUI._wtLeftWeaponSlotView
    if not targetUI then
      err("_wtLeftWeaponSlotView ui is nil")
      return 2
    end
    targetUI = targetUI._wtForGuide
    if not targetUI then
      err("_wtForGuide ui is nil")
      return 2
    end
  end
  if not targetUI then
    err("faield to find left weapon ui")
    return 2
  end
  GuideLogic.AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingLeftWeapon, targetUI)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 669-700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryMoveItemToInventory]
GuideDataCustom.TryMoveItemToInventory = function(self, args)
  if not args or #args < 1 then
    return 3
  end
  local itemIdList = Module.Guide:GetNewPlayerGuideItemInfo(GuideConfig.NewPlayerGuideSpecItem.invItem)
  local itemId = tonumber(itemIdList[tonumber(args[1])])
  local allMatchItems = Server.InventoryServer:GetItemsById(itemId)
  local targetGroup = ESlotGroup.Player
  local targetSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer, targetGroup)
  local bMoveNum = 0
  for _, item in pairs(allMatchItems) do
    local oldSlotType = item.InSlot.SlotType
    if oldSlotType ~= ESlotType.MainContainer then
      local ret = ItemOperaTool.DoPlaceItem(item, targetSlot)
      if not ret then
        return 3
      end
      bMoveNum = bMoveNum + 1
    end
  end
  log("TryMoveItemToInventory", itemId, bMoveNum, #allMatchItems)
  if bMoveNum == 0 then
    return 2
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 709-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveTwoWeapon]
GuideDataCustom.CheckHaveTwoWeapon = function(self)
  local ret = Module.ArmedForce:GetEquipWeaponCount()
  if ret ~= 2 then
    return 2
  end
  local slot2 = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight, ESlotGroup.Player)
  if not slot2 then
    return 2
  end
  local item = slot2:GetEquipItem()
  if not item then
    return 2
  end
  local targetSlot = Server.InventoryServer:GetItemAvaiableDepositSlot(item)
  if not targetSlot then
    return 2
  end
  return ret == 2 and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 734-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveWeaponMainSlot]
GuideDataCustom.CheckHaveWeaponMainSlot = function(self)
  local ret = Module.ArmedForce:GetEquipWeaponCount({
    ESlotType.MainWeaponLeft
  })
  return ret == 1 and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 740-743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveWeaponSubSlot]
GuideDataCustom.CheckHaveWeaponSubSlot = function(self)
  local ret = Module.ArmedForce:GetEquipWeaponCount({
    ESlotType.MainWeaponRight
  })
  return ret == 1 and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 746-749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckNotHaveWeapon]
GuideDataCustom.CheckNotHaveWeapon = function(self)
  local ret = Module.ArmedForce:GetEquipWeaponCount()
  return ret == 0 and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 754-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveGunInInventory]
GuideDataCustom.CheckHaveGunInInventory = function(self)
  local ItemMatchConditionTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool")
  local itemSlot = Server.InventoryServer:GetSlot(111, ESlotGroup.Player)
  for _, item in Server.InventoryServer:GetItemsIterator(ESlotGroup.Player) do
    if ItemMatchConditionTool.CheckItemMatchSOLCondition(item, itemSlot, 0) then
      return 1
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 767-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:GetCurShopListUI]
GuideDataCustom.GetCurShopListUI = function(self)
  local ret = GuideLogic.getWidgetFuncCurShopList()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 773-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckCurHaveDepositSlot]
GuideDataCustom.CheckCurHaveDepositSlot = function(self)
  local result = Module.Guide.Field:GetProxyWidget(GuideConfig.EGuideProxyWidget.guideProxyWarehouseExpansion)
  return result ~= nil and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 779-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowGetRewardUI]
GuideDataCustom.ShowGetRewardUI = function(self, params)
  local itemList = {}
  for _, itemIdStr in ipairs(params) do
    local itemId = tonumber(itemIdStr)
    local itemStructs = Server.InventoryServer:GetItemsById(itemId)
    if 0 < #itemStructs then
      table.insert(itemList, itemStructs[1])
    else
      logerror("GuideDataCustom:ShowGetRewardUI, item is nil", itemId, params)
    end
  end
  if 0 < #itemList then
    Module.Reward:OpenRewardPanel(GuideConfig.Loc.getReward, nil, itemList)
  else
    logerror("GuideDataCustom:ShowGetRewardUI, itemList is nil", params)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 799-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowFailRebackUI]
GuideDataCustom.ShowFailRebackUI = function(self, params)
  local itemList = Server.GuideServer:GetLastGetItemList()
  if 0 < #itemList then
    local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
    
    local function sortFunc1(item1, item2)
      local itemMainType1 = ItemHelperTool.GetMainTypeById(item1.id)
      local itemMainType2 = ItemHelperTool.GetMainTypeById(item2.id)
      local itemSubType1 = ItemHelperTool.GetSubTypeById(item1.id)
      local itemSubType2 = ItemHelperTool.GetSubTypeById(item2.id)
      if (itemMainType1 == EItemType.Weapon or itemMainType1 == EItemType.Receiver or itemMainType1 == EItemType.PoorWeapon) and (itemMainType2 == EItemType.Weapon or itemMainType2 == EItemType.Receiver or itemMainType2 == EItemType.PoorWeapon) then
        return item1.id < item2.id
      end
      if itemMainType1 == EItemType.Weapon or itemMainType1 == EItemType.Receiver or itemMainType1 == EItemType.PoorWeapon then
        return true
      end
      if itemMainType2 == EItemType.Weapon or itemMainType2 == EItemType.Receiver or itemMainType2 == EItemType.PoorWeapon then
        return false
      end
      if itemMainType1 == EItemType.Equipment and itemMainType2 == EItemType.Equipment then
        return itemSubType1 < itemSubType2
      end
      if itemMainType1 == EItemType.Equipment then
        return true
      end
      if itemMainType2 == EItemType.Equipment then
        return false
      end
      if itemMainType1 == EItemType.Bullet and itemMainType2 == EItemType.Bullet then
        return item1.id < item2.id
      end
      if itemMainType1 == EItemType.Bullet then
        return true
      end
      if itemMainType2 == EItemType.Bullet then
        return false
      end
      if itemMainType1 == EItemType.Medicine and itemMainType2 == EItemType.Medicine then
        return item1.id < item2.id
      end
      if itemMainType1 == EItemType.Medicine then
        return true
      end
      if itemMainType2 == EItemType.Medicine then
        return false
      end
      return item1.id < item2.id
    end
    
    table.sort(itemList, sortFunc1)
    for _, item in pairs(itemList) do
      if item:GetFeature(EFeatureType.Bullet) then
        item:ForceSetBindType(PropBindingType.BindingNotBind)
      end
    end
    Module.Reward:OpenRewardPanel(GuideConfig.Loc.getReward, GuideConfig.Loc.guideSolFailFirstGiveEuipDesc, itemList, nil, false, true)
  else
    logerror("GuideDataCustom:ShowFailRebackUI, itemList is nil")
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 876-942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowFailRebackUIWithNotFirst]
GuideDataCustom.ShowFailRebackUIWithNotFirst = function(self, params)
  local itemList = Server.GuideServer:GetLastGetItemList()
  if 0 < #itemList then
    local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
    
    local function sortFunc1(item1, item2)
      local itemMainType1 = ItemHelperTool.GetMainTypeById(item1.id)
      local itemMainType2 = ItemHelperTool.GetMainTypeById(item2.id)
      local itemSubType1 = ItemHelperTool.GetSubTypeById(item1.id)
      local itemSubType2 = ItemHelperTool.GetSubTypeById(item2.id)
      if (itemMainType1 == EItemType.Weapon or itemMainType1 == EItemType.Receiver or itemMainType1 == EItemType.PoorWeapon) and (itemMainType2 == EItemType.Weapon or itemMainType2 == EItemType.Receiver or itemMainType2 == EItemType.PoorWeapon) then
        return item1.id < item2.id
      end
      if itemMainType1 == EItemType.Weapon or itemMainType1 == EItemType.Receiver or itemMainType1 == EItemType.PoorWeapon then
        return true
      end
      if itemMainType2 == EItemType.Weapon or itemMainType2 == EItemType.Receiver or itemMainType2 == EItemType.PoorWeapon then
        return false
      end
      if itemMainType1 == EItemType.Equipment and itemMainType2 == EItemType.Equipment then
        return itemSubType1 < itemSubType2
      end
      if itemMainType1 == EItemType.Equipment then
        return true
      end
      if itemMainType2 == EItemType.Equipment then
        return false
      end
      if itemMainType1 == EItemType.Bullet and itemMainType2 == EItemType.Bullet then
        return item1.id < item2.id
      end
      if itemMainType1 == EItemType.Bullet then
        return true
      end
      if itemMainType2 == EItemType.Bullet then
        return false
      end
      if itemMainType1 == EItemType.Medicine and itemMainType2 == EItemType.Medicine then
        return item1.id < item2.id
      end
      if itemMainType1 == EItemType.Medicine then
        return true
      end
      if itemMainType2 == EItemType.Medicine then
        return false
      end
      return item1.id < item2.id
    end
    
    table.sort(itemList, sortFunc1)
    for _, item in pairs(itemList) do
      if item:GetFeature(EFeatureType.Bullet) then
        item:ForceSetBindType(PropBindingType.BindingNotBind)
      end
    end
    Module.Reward:OpenRewardPanel(GuideConfig.Loc.guideSolFailGiveEuipTitle, GuideConfig.Loc.guideSolFailGiveEuipDesc, itemList, nil, false, true)
  else
    logerror("GuideDataCustom:ShowFailRebackUIWithNotFirst, itemList is nil")
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 945-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:WarehouseHightlightEquipPart]
GuideDataCustom.WarehouseHightlightEquipPart = function(self, params)
  local equipPanel = GuideLogic.getWidgetFuncWarehouseEquipPanel()
  if not equipPanel then
    return 1
  end
  equipPanel:GuideHighlightEquipPart()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 953-958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:WarehouseHightlightBagPart]
GuideDataCustom.WarehouseHightlightBagPart = function(self, params)
  local equipPanel = GuideLogic.getWidgetFuncWarehouseEquipPanel()
  if not equipPanel then
    return 1
  end
  equipPanel:GuideHighlightBagPart()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 961-966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:StopWarehouseLeftHighlight]
GuideDataCustom.StopWarehouseLeftHighlight = function(self, params)
  local equipPanel = GuideLogic.getWidgetFuncWarehouseEquipPanel()
  if not equipPanel then
    return 1
  end
  equipPanel:GuideStopHighlight()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 969-974.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:WarehouseMoveToBagPart]
GuideDataCustom.WarehouseMoveToBagPart = function(self, params)
  local equipPanel = GuideLogic.getWidgetFuncWarehouseEquipPanel()
  if not equipPanel then
    return 1
  end
  equipPanel:GuideMoveToBagPart()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 977-989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:_WarehouseMoveByItem]
GuideDataCustom.WarehouseMoveByItem = function(self, item)
  local slotView = GuideLogic.getWidgetFuncWarehouseSlotView()
  if not slotView then
    return false
  end
  if IsConsole() then
    return true
  end
  slotView:ScrollToItem(item, true, nil, true)
  return true
end

-- Original source @GuideDataCustom.lua, lines 992-1006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetWareHouseScrollDisable]
GuideDataCustom.SetWareHouseScrollDisable = function(self)
  local slotView = GuideLogic.getWidgetFuncWarehouseWidget()
  if not slotView then
    return 2
  end
  if IsConsole() then
    return 1
  end
  slotView:SetScrollEnable(false)
  Module.CommonWidget:SetDisableHover(true)
  Module.CommonWidget:SetFlagDisableOpForGuide(true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1009-1022.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetWareHouseScrollEnable]
GuideDataCustom.SetWareHouseScrollEnable = function(self)
  local slotView = GuideLogic.getWidgetFuncWarehouseWidget()
  if not slotView then
    return 2
  end
  if IsConsole() then
    return 1
  end
  slotView:SetScrollEnable(true)
  Module.CommonWidget:SetDisableHover(false)
  Module.CommonWidget:SetFlagDisableOpForGuide(false)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1025-1042.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:Set_SolSettlementSelf_EquipmentPanel_ScrollEnableState]
GuideDataCustom.Set_SolSettlementSelf_EquipmentPanel_ScrollEnableState = function(bEnable)
  if IsHD() then
    assert(false)
    return false
  else
    local targetUI = Facade.UIManager:GetStackUIByUINavId(UIName2ID.EvacuatePrivateTrophyInfoView)
    if targetUI then
      local equipPanel = targetUI:GeteEquipmentPanle()
      if equipPanel then
        equipPanel:SetScrollEnable(bEnable)
        return true
      end
    end
  end
  return false
end

-- Original source @GuideDataCustom.lua, lines 1044-1047.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:DisableSettlementSelfEquipmentPnaelScroll]
GuideDataCustom.DisableSettlementSelfEquipmentPnaelScroll = function(self)
  local ret = self.Set_SolSettlementSelf_EquipmentPanel_ScrollEnableState(false)
  return ret and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1049-1052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:EnableSettlementSelfEquipmentPnaelScroll]
GuideDataCustom.EnableSettlementSelfEquipmentPnaelScroll = function(self)
  local ret = self.Set_SolSettlementSelf_EquipmentPanel_ScrollEnableState(true)
  return ret and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1057-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:WarehouseSetPlayGuideHighlightForItemMove]
GuideDataCustom.WarehouseSetPlayGuideHighlightForItemMove = function(self, params)
  local invSlotView = GuideLogic.getWidgetFuncWarehouseSlotView()
  if not invSlotView then
    return 1
  end
  invSlotView:SetPlayGuideHighlightForItemMove(params[1] == "1" and true or false)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1065-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:StopAllItemsHighlight]
GuideDataCustom.StopAllItemsHighlight = function(self, params)
  local invSlotView = GuideLogic.getWidgetFuncWarehouseSlotView()
  if not invSlotView then
    return 1
  end
  invSlotView:StopAllItemsHighlight()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1073-1087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowShopUIAndNotSelectByExchangeId]
GuideDataCustom.ShowShopUIAndNotSelectByExchangeId = function(self, params)
  local guideItemCfgId = tonumber(params[1])
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(guideItemCfgId)
  if not specGuideItemInfo then
    return 2
  end
  local itemId = tonumber(specGuideItemInfo[1])
  local shopData = Module.Shop:GetJumpBuyDataById(itemId)
  if shopData then
    local _, ret = Module.Shop:ShowMainPanelByExchangeId(shopData.exchangeId, false)
    if ret == 0 then
      return 1
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1090-1111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:StartNewPlayerMatch]
GuideDataCustom.StartNewPlayerMatch = function(self, params)
  assert(Module.Guide.Field.bEnteringNewPlayerMatch == false, "GuideDataCustom:StartNewPlayerMatch already in new player match")
  local gameModeServer = Server.GameModeServer
  local ret, targetMatchMode = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(2, MatchSubMode.SOLPMC)
  gameModeServer:SetMatchID(0)
  gameModeServer:SetMatchMode(targetMatchMode)
  gameModeServer:SetMatchModes({targetMatchMode})
  Module.ArmedForce:MarkOutfitFlowFlag()
  Module.Guide:ResetNewPlayerMatchGuideVariables()
  Server.GuideServer:BeginNewPlayerMatch(function(ret)
    GuideDataCustom:CleanStartNewPlayerMatchState()
    if ret.result == 0 then
      log("GuideDataCustom:StartNewPlayerMatch success")
      Module.Guide.Field.bEnteringNewPlayerMatch = true
    end
  end)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1113-1118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CleanStartNewPlayerMatchState]
GuideDataCustom.CleanStartNewPlayerMatchState = function(self)
  loginfo("GuideDataCustom:CleanStartNewPlayerMatchState")
  Server.GameModeServer:ResetMatchMode()
  Module.ArmedForce:ClearOutfitFlowFlag()
end

-- Original source @GuideDataCustom.lua, lines 1121-1124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:StartMiniGameMatch]
GuideDataCustom.StartMiniGameMatch = function(self, params)
  Server.GuideServer:BeginMiniGameMatch()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1127-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckPlayerArmorLessPercent]
GuideDataCustom.CheckPlayerArmorLessPercent = function(self, params)
  local checkPercent = tonumber(params[1])
  local guideField = Module.Guide.Field
  local curValue = guideField.inGamePlayerArmor
  local maxValue = guideField.inGamePlayerMaxArmor
  if maxValue == 0 then
    return 2
  end
  loginfo("GuideDataCustom:CheckPlayerArmorLessPercent", curValue, maxValue, curValue / maxValue)
  return checkPercent >= curValue / maxValue and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1140-1150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckPlayerHelmetArmorLessPercent]
GuideDataCustom.CheckPlayerHelmetArmorLessPercent = function(self, params)
  local checkPercent = tonumber(params[1])
  local guideField = Module.Guide.Field
  local curValue = guideField.inGamePlayerHelmetArmor
  local maxValue = guideField.inGamePlayerHelmetMaxArmor
  if maxValue == 0 then
    return 2
  end
  loginfo("GuideDataCustom:CheckPlayerHelmetArmorLessPercent", curValue, maxValue, curValue / maxValue)
  return checkPercent >= curValue / maxValue and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1153-1163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckPlayerHealthLessPercent]
GuideDataCustom.CheckPlayerHealthLessPercent = function(self, params)
  local checkPercent = tonumber(params[1])
  local guideField = Module.Guide.Field
  local curValue = guideField.inGamePlayerHealth
  local maxValue = guideField.inGamePlayerMaxHealth
  if maxValue == 0 then
    return 2
  end
  loginfo("GuideDataCustom:CheckPlayerHealthLessPercent", curValue, maxValue, curValue / maxValue)
  return checkPercent >= curValue / maxValue and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1166-1170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckPlayerCurHaveBuff]
GuideDataCustom.CheckPlayerCurHaveBuff = function(self, params)
  local buffId = tonumber(params[1])
  local guideField = Module.Guide.Field
  return table.contains(guideField.inGameBuffList, buffId) and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1172-1182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsPlayerHaveNegativeState]
GuideDataCustom.IsPlayerHaveNegativeState = function(self)
  local negativeBufIds = Module.Guide.Config.PartDeBuffIds
  local guideField = Module.Guide.Field
  for _, buffId in pairs(negativeBufIds) do
    if table.contains(guideField.inGameBuffList, buffId) then
      return 1
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1185-1190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetFlagDisableCommendInGuide]
GuideDataCustom.SetFlagDisableCommendInGuide = function(self, params)
  local bDisable = params[1]
  Module.HUDToolBar:SetFlagDisableCommendInGuide(bDisable == "1")
  Module.Guide.Field.bChangeRouletteState = true
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1193-1203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckMiniMapExist]
GuideDataCustom.CheckMiniMapExist = function(self, params)
  local GuideLogic = require("DFM.Business.Module.GuideModule.GuideLogic")
  local uiWidgetId = 37
  local widgetConfig = GuideConfig.TableGuideWidgetConfig[uiWidgetId]
  local hudUIWidget = GuideLogic.GetWidgetByConfig(widgetConfig)
  if hudUIWidget then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 1206-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetAssemblySelectItem]
GuideDataCustom.SetAssemblySelectItem = function(self, params)
  local GuideLogic = require("DFM.Business.Module.GuideModule.GuideLogic")
  local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
  local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
  local assemblyUI = GuideLogic.getWidgetFuncAssemblySelectionMain()
  if not assemblyUI then
    return 2
  end
  local itemId = tonumber(params[1])
  local itemMainType = ItemHelperTool.GetMainTypeById(itemId)
  local mergeDataList = Module.ArmedForce:GetAssemblySelectionDataList()
  if itemMainType == EItemType.Weapon then
    for _, data in ipairs(mergeDataList) do
      local item = data:GetRepresentativeItem()
      local weaponFeature = item:GetFeature(EFeatureType.Weapon)
      if weaponFeature then
        local desc = weaponFeature:GetRawDescObj()
        if WeaponHelperTool.CompareWeaponDescriptionWithPresetID(itemId, desc) then
          assemblyUI:DoSelectCommonItem(Module.ArmedForce:GetAssemblySelectionDataIdx(data))
          return 1
        end
      end
    end
  else
    for _, data in ipairs(mergeDataList) do
      local item = data:GetRepresentativeItem()
      if item and item.id == itemId then
        assemblyUI:DoSelectCommonItem(Module.ArmedForce:GetAssemblySelectionDataIdx(data))
        return 1
      end
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1240-1247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TrySetBulletSelectNum]
GuideDataCustom.TrySetBulletSelectNum = function(self, params)
  if not params then
    return 1
  end
  local num = tonumber(params[1])
  Module.ArmedForce:TrySetBulletSelectNum(num)
end

-- Original source @GuideDataCustom.lua, lines 1250-1279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:AutoPlaceItemsInArmedForce]
GuideDataCustom.AutoPlaceItemsInArmedForce = function(self, params)
  if not params or #params % 2 == 1 then
    return 2
  end
  local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
  local itemInfos = {}
  local optItems = {}
  for i = 1, #params, 2 do
    local itemId = tonumber(params[i])
    local needNum = tonumber(params[i + 1])
    local itemStructs = Server.InventoryServer:GetItemsById(itemId)
    for _, itemStruct in pairs(itemStructs) do
      if needNum <= itemStruct.num then
        table.insert(optItems, {item = itemStruct, num = needNum})
        break
      else
        table.insert(optItems, {
          item = itemStruct,
          num = itemStruct.num
        })
        needNum = needNum - itemStruct.num
      end
    end
  end
  ItemOperaTool.DoPlaceItems(optItems, Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer), false, {bAutoMerge = true})

  local function fOnSyncInvFinished()
    GuideConfig.EGuideEvent.evtAutoDoPlaceItemFinished:Invoke()
  end

  Server.InventoryServer:SyncInventoryChanged(fOnSyncInvFinished)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1282-1287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:RefreshAssemblyMedicineView]
GuideDataCustom.RefreshAssemblyMedicineView = function(self, params)
  local assemblyUI = GuideLogic.getWidgetFuncAssemblyMedicineViewUI()
  if not assemblyUI then
    return 2
  end
  assemblyUI:RefreshView()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1290-1302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetEvacuateNotAutoContinueFlag]
GuideDataCustom.SetEvacuateNotAutoContinueFlag = function(self, params)
  if not params then
    return 2
  end
  if params[1] == "0" then
    Module.Settlement:SetNotAutoContineFlag(false)
  else
    Module.Settlement:SetNotAutoContineFlag(true)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1306-1318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetDisableItemdDetailPanelClickBgCloseState]
GuideDataCustom.SetDisableItemdDetailPanelClickBgCloseState = function(self, params)
  if not params then
    return 2
  end
  if params[1] == "0" then
    Module.ItemDetail:SetDisableItemdDetailPanelClickBgCloseState(false)
  else
    Module.ItemDetail:SetDisableItemdDetailPanelClickBgCloseState(true)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1320-1324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetDisableItemDetailContextMenuState]
GuideDataCustom.SetDisableItemDetailContextMenuState = function(self, params)
  local bDisabled = params[1] == "1"
  Module.ItemDetail:SetDisableItemDetailContextMenuState(bDisabled)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1327-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckQuestObjectionIsAvtive]
GuideDataCustom.CheckQuestObjectionIsAvtive = function(self, params)
  if not params then
    return 2
  end
  local ASOLPlayerQuestSystem = import("SOLPlayerQuestSystem")
  local ESOLQuestObjectionState = import("ESOLQuestObjectionState")
  local questId = tonumber(params[1])
  local questObjectionId = tonumber(params[2])
  local questSystem = ASOLPlayerQuestSystem.GetInstance(GetWorld())
  local playerQuestComp = questSystem:GetPlayerQuestComponent()
  if playerQuestComp then
    local ret, objectionInfo = playerQuestComp:GetQuestObjectionInfo(questId, questObjectionId, objectionInfo)
    if objectionInfo then
      return objectionInfo.QuestObjectionState == ESOLQuestObjectionState.Active and 1 or 2
    end
  else
    return 2
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1352-1366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckBigMapLoadItemFinished]
GuideDataCustom.CheckBigMapLoadItemFinished = function(self, params)
  local _, targetUI = GuideLogic.GetWidgetByPath(nil, "CommonButtonIcon_Task", "MobileHUD_BigMap", true)
  if not targetUI then
    err("CheckBigMapLoadItemFinished, no targetUI")
    return 3
  end
  if not targetUI.IsLoadAllMapItem then
    err("CheckBigMapLoadItemFinished, no func IsLoadAllMapItem")
    return 3
  end
  if targetUI:IsLoadAllMapItem() then
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1369-1371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckIsInCombat]
GuideDataCustom.CheckIsInCombat = function(self, params)
  return Module.Guide.Field.bInCombat and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1374-1376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckIsInSafeHouseGameFlow]
GuideDataCustom.CheckIsInSafeHouseGameFlow = function(self, params)
  return Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1379-1381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckIsRenameFinished]
GuideDataCustom.CheckIsRenameFinished = function(self, params)
  return Server.AccountServer:GetPlayerRegisterState() and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1384-1387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:BeginRename]
GuideDataCustom.BeginRename = function(self, params)
  Module.Login:ShowRegisterView()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1396-1404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowModuleUnlock]
GuideDataCustom.ShowModuleUnlock = function(self, params)
  if not params or #params < 1 then
    return 2
  end
  local unlockId = tonumber(params[1])
  Module.Reward:OpenModuleUnlockPanel(unlockId)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1407-1411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetItemDetailPanelDisableShowState]
GuideDataCustom.SetItemDetailPanelDisableShowState = function(self, params)
  local bDisable = params[1] and tonumber(params[1]) ~= 0
  Module.ItemDetail:SetDisableItemDetailPanelShowState(bDisable)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1415-1442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetSandBoxItemSelectEffectEnable]
GuideDataCustom.SetSandBoxItemSelectEffectEnable = function(self, params)
  local sandBoxMapUtil = Module.SandBoxMap:GetSandBoxMapUtil()

  local function _checkMapAndPlayAnim(mapId, sandBoxIdx)
    local mapCfg = Server.GameModeServer:GetWorldEntranceInfoByMapID(mapId)
    if mapCfg then
      local bLock = sandBoxMapUtil.IsTargetPointLocked(mapCfg)
      if not bLock then
        Module.SandBoxMap:PlayGuideAnim(sandBoxIdx)
        return true
      end
    end
    return false
  end

  for _ = 1, 1 do
    if _checkMapAndPlayAnim(2201, 2) or _checkMapAndPlayAnim(1901, 1) or _checkMapAndPlayAnim(8101, 5) or _checkMapAndPlayAnim(3902, 3) then
      break
    end
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1445-1448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetSandBoxItemSelectEffectDisable]
GuideDataCustom.SetSandBoxItemSelectEffectDisable = function(self, params)
  Module.SandBoxMap:StopGuideAnim(1)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1451-1462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRestrictSelectMapFlag]
GuideDataCustom.SetRestrictSelectMapFlag = function(self, params)
  if not params or #params < 1 then
    return 2
  end
  Module.SandBoxMap:SetRestrictSelectMapFlag(params[1] ~= "0")
  if params[1] ~= "0" then
    self:SetRestrictUnlockMapList({2, 0})
  else
    self:SetRestrictUnlockMapList(nil)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1465-1476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetRestrictUnlockMapList]
GuideDataCustom.SetRestrictUnlockMapList = function(self, params)
  if not params or #params < 1 then
    Module.SandBoxMap:SetUnlockMapByGuide(nil)
    return 1
  end
  local unlockList = {}
  for _, mapIdxStr in pairs(params) do
    table.insert(unlockList, tonumber(mapIdxStr))
  end
  Module.SandBoxMap:SetUnlockMapByGuide(unlockList)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1479-1486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetDisableSandboxClick]
GuideDataCustom.SetDisableSandboxClick = function(self, params)
  if not params or #params < 1 then
    Module.SandBoxMap:SetDisableSelectModeByGuide(false)
    return 1
  end
  Module.SandBoxMap:SetDisableSelectModeByGuide(params[1] ~= "0")
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1489-1496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowDialogUI]
GuideDataCustom.ShowDialogUI = function(self, params)
  if not params or #params < 1 then
    return 1
  end
  local dialogId = tonumber(params[1])
  Module.Guide:OpenGuideDialogUI(dialogId)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1499-1502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CloseDialogUI]
GuideDataCustom.CloseDialogUI = function(self, params)
  Module.Guide:CloseGuideDialogUI()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1505-1510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CancelUseApp]
GuideDataCustom.CancelUseApp = function(self, params)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not localCtrl then
    return 1
  end
  Module.CommonBar:SetUseStarAppState(false, true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1513-1518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:UseApp]
GuideDataCustom.UseApp = function(self, params)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not localCtrl then
    return 1
  end
  Module.CommonBar:SetUseStarAppState(true, true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1521-1524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:RecordVedioPlayed]
GuideDataCustom.RecordVedioPlayed = function(self, params)
  Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.GuideSolVedioPlayed, true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1527-1533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsVedioPlayed]
GuideDataCustom.IsVedioPlayed = function(self, params)
  if Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.GuideSolVedioPlayed) then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 1536-1539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowRegisterGetTaskUI]
GuideDataCustom.ShowRegisterGetTaskUI = function(self, params)
  Facade.UIManager:AsyncShowUI(UIName2ID.RegisterView, nil, nil, nil, 1)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1542-1553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckLevelMoreThan]
GuideDataCustom.CheckLevelMoreThan = function(self, params)
  if not params or #params < 1 then
    return 2
  end
  local targetLevel = tonumber(params[1])
  log("CheckLevelMoreThan target:", targetLevel, "cur Level:", Server.RoleInfoServer.seasonLevel)
  if targetLevel <= Server.RoleInfoServer.seasonLevel then
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1556-1577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowInventoryMainUI]
GuideDataCustom.ShowInventoryMainUI = function(self, params)
  if IsConsole() then
    loginfo("[Console] Jump over the GuideDataCustom:ShowInventoryMainUI")
    return 2
  end
  if DFHD_LUA == 1 then
    local warehouseIdx = 2
    if Module.CommonBar:GetTopTabGroupIndex(1) == warehouseIdx then
      return 2
    else
      Module.CommonBar:CheckTopTabGroup(warehouseIdx, true, 1)
    end
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1580-1587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsWarehouseOpened]
GuideDataCustom.IsWarehouseOpened = function(self, params)
  if Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.GuideWarehouseOpened) then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 1590-1597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsDepartmentOpened]
GuideDataCustom.IsDepartmentOpened = function(self, params)
  if Server.TipsRecordServer:GetBoolean(Server.TipsRecordServer.keys.GuideDepartmentOpened) then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 1600-1606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsNewPlayerMatchFinished]
GuideDataCustom.IsNewPlayerMatchFinished = function(self, params)
  if Server.GuideServer:IsNewPlayerMatchFinished() then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 1608-1659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsStrategicGuideAllOpFinished]
GuideDataCustom.IsStrategicGuideAllOpFinished = function(self, params)
  local bAllFinish = true
  if Server.GuideServer:GetMatchCount(MatchGameRule.SOLGameRule) == 1 then
    bAllFinish = false
    local sandBoxMapUtil = Module.SandBoxMap:GetSandBoxMapUtil()
    
    local function _checkMapAndPlayAnim(mapId, sandBoxIdx)
      local mapCfg = Server.GameModeServer:GetWorldEntranceInfoByMapID(mapId)
      if mapCfg then
        local bLock = sandBoxMapUtil.IsTargetPointLocked(mapCfg)
        if not bLock then
          Module.SandBoxMap:PlayGuideAnim(sandBoxIdx)
          return true
        end
      end
      return false
    end
    
    for _ = 1, 1 do
      if _checkMapAndPlayAnim(2201, 2) or _checkMapAndPlayAnim(1901, 1) or _checkMapAndPlayAnim(8101, 5) or _checkMapAndPlayAnim(3902, 3) then
        goto lbl_46
      end
    end
  end
  ::lbl_46::
  if self:IsWarehouseOpened() ~= 1 then
    bAllFinish = false
    Module.Guide:OpenGuideHDWeakClickUI(148)
  end
  if bAllFinish then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 1665-1695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SwitchValidSandBoxMap]
GuideDataCustom.SwitchValidSandBoxMap = function(self, params)
  local sandBoxMapUtil = Module.SandBoxMap:GetSandBoxMapUtil()

  local function _checkMap(mapId)
    local mapCfg = Server.GameModeServer:GetWorldEntranceInfoByMapID(mapId)
    if mapCfg then
      local bLock = sandBoxMapUtil.IsTargetPointLocked(mapCfg)
      if not bLock then
        return true
      end
    end
    return false
  end

  if _checkMap(2201) then
    return 1
  elseif _checkMap(1901) then
    return 2
  else
    if _checkMap(3902) then
      return 3
    else
    end
  end
  return 4
end

-- Original source @GuideDataCustom.lua, lines 1699-1702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetArmedForceNotShowHoverTips]
GuideDataCustom.SetArmedForceNotShowHoverTips = function(self, params)
  Module.ArmedForce:SetNotShowHoverTipsFlag(true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1705-1708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetArmedForceShowHoverTips]
GuideDataCustom.SetArmedForceShowHoverTips = function(self, params)
  Module.ArmedForce:SetNotShowHoverTipsFlag(false)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1710-1712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsRewardShowingPopUI]
GuideDataCustom.IsRewardShowingPopUI = function(self, params)
  return Module.Reward:IsShowingPopUI() and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1714-1729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:PlayDialogAndVedio]
GuideDataCustom.PlayDialogAndVedio = function(self, params)
  if not params or #params < 1 then
    return 2
  end
  local dialogConfigId = tonumber(params[1])
  local playTime = 2
  if 2 <= #params then
    playTime = tonumber(params[2])
  end
  log("PlayDialogAndVedio", dialogConfigId, playTime)

  local function _delay()
    Module.Guide.CloseGuideDialogUI()
  end

  Module.Guide:OpenGuideDialogUI(dialogConfigId)
  Timer.DelayCall(playTime, _delay)
end

-- Original source @GuideDataCustom.lua, lines 1731-1733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsAuctionUnlockSell]
GuideDataCustom.IsAuctionUnlockSell = function(self, params)
  return GuideLogic.IsAuctionUnlockSell() and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1738-1740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:WarmUpFirstSequence]
GuideDataCustom.WarmUpFirstSequence = function(self, params)
  return GuideLogic.WarmUpNewPlayerLevelFirstSequence()
end

-- Original source @GuideDataCustom.lua, lines 1742-1744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsMarkHighValueBox]
GuideDataCustom.IsMarkHighValueBox = function(self, params)
  return GuideLogic.IsMarkHighValueBox() and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1746-1753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckMarkHighValueBoxIconValid]
GuideDataCustom.CheckMarkHighValueBoxIconValid = function(self, params)
  log("CheckMarkHighValueBoxIconValid")
  local widgets = GuideGetWidgetLogic.GetHighValueBoxIconInBigMap()
  if widgets and 0 < #widgets then
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1755-1758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:LootingScrollToDeadBodyChest]
GuideDataCustom.LootingScrollToDeadBodyChest = function(self, params)
  Module.Looting:ScrollToItemSlot(ESlotType.ChestHanging, ESlotGroup.DeadBody)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1763-1780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveSellItem]
GuideDataCustom.CheckHaveSellItem = function(self, params)
  local itemIdList = Module.Guide:GetNewPlayerGuideItemInfo(GuideConfig.NewPlayerGuideSpecItem.sellItemMobile)
  local itemId = tonumber(itemIdList[1])
  local items = Server.InventoryServer:GetItemsById(itemId)
  local targetSlot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  if 0 < #items then
    for _, item in pairs(items) do
      if item.InSlot == targetSlot and item:CheckIsBind() then
        return 1
      end
    end
    logerror("item not in main container, id", itemId)
    return 2
  end
  logerror("not have sell item, id", itemId)
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1785-1787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveBuyItem]
GuideDataCustom.CheckHaveBuyItem = function(self, params)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1792-1800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckSolHallOpen]
GuideDataCustom.CheckSolHallOpen = function(self, params)
  if Facade.UIManager:GetStackUICount() == 0 then
    return 2
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1806-1836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddGuideWidgetWareHouseBindItem]
GuideDataCustom.TryAddGuideWidgetWareHouseBindItem = function(self, args)
  GuideLogic.RemoveGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyInventoryBindItem)
  local itemIdList = Module.Guide:GetNewPlayerGuideItemInfo(GuideConfig.NewPlayerGuideSpecItem.sellItemMobile)
  local itemId = itemIdList[tonumber(args[1])]
  if not itemId then
    return 2
  end
  itemId = tonumber(itemId)
  local inventorySlotView = GuideLogic.getWidgetFuncWarehouseSlotView()
  if not inventorySlotView then
    return 2
  end
  local allItems = inventorySlotView:GetAllItems()
  for _, item in ipairs(allItems) do
    if item.id == itemId and item:CheckIsBind() then
      if self:_WarehouseMoveByItem(item) then
        local uiIns = inventorySlotView:GetViewByItem(item)
        if uiIns then
          uiIns:SetHandleDrag(false)
          uiIns:SetHandleDoubleClick(false)
          Module.CommonWidget:SetFlagDisableOpForGuide(true)
          GuideLogic.AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyInventoryBindItem, uiIns)
          return 1
        else
          return 3
        end
      else
        return 2
      end
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1841-1864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddGuideWidgetWareHouseBindItemAgain]
GuideDataCustom.TryAddGuideWidgetWareHouseBindItemAgain = function(self, args)
  local itemIdList = Module.Guide:GetNewPlayerGuideItemInfo(GuideConfig.NewPlayerGuideSpecItem.sellItemMobile)
  local itemId = itemIdList[tonumber(args[1])]
  if not itemId then
    return 2
  end
  itemId = tonumber(itemId)
  local inventorySlotView = GuideLogic.getWidgetFuncWarehouseSlotView()
  if not inventorySlotView then
    return 2
  end
  local allItems = inventorySlotView:GetAllItems()
  for _, item in ipairs(allItems) do
    if item.id == itemId and item:CheckIsBind() then
      local uiIns = inventorySlotView:GetViewByItem(item)
      if uiIns then
        uiIns:SetHandleDrag(false)
        uiIns:SetHandleDoubleClick(false)
        Module.CommonWidget:SetFlagDisableOpForGuide(true)
        GuideLogic.AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyInventoryBindItem, uiIns)
        return 1
      end
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1867-1904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddProxyNewPlayerLevelSafeBoxLootItem]
GuideDataCustom.TryAddProxyNewPlayerLevelSafeBoxLootItem = function(self)
  local brokeRadio, radio = GuideLogic.GetNewPlayerLevelSafeBoxLootItems()
  log("TryAddProxyNewPlayerLevelSafeBoxLootItem", brokeRadio, radio)
  local safeBoxContainerView = GuideLogic.GetLootingContainerView(ESlotType.NearbyContainer, false)
  if not safeBoxContainerView then
    warn("TryAddProxyNewPlayerLevelSafeBoxLootItem, no safeBoxContainerView")
    return 2
  end
  local slotView = safeBoxContainerView:GetContainerSlotView()
  if hasdestroy(slotView) then
    warn("TryAddProxyNewPlayerLevelSafeBoxLootItem, no slotView")
    return 2
  end
  local itemSlotView
  for item, itemView in pairs(slotView:GetAllItemViews() or {}) do
    if not hasdestroy(item) and not hasdestroy(itemView) then
      if item.id == brokeRadio then
        itemSlotView = itemView
        break
      end
      if item.id == radio then
        itemSlotView = itemView
        break
      end
    end
  end
  if not itemSlotView then
    warn("TryAddProxyNewPlayerLevelSafeBoxLootItem, no itemSlotView")
    return 2
  end
  Module.Guide:AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyNewPlayerLevelSafeBoxLootItem, itemSlotView)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1908-1917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAutoSetBulletSelectNum]
GuideDataCustom.TryAutoSetBulletSelectNum = function(self, args)
  local targetNum = 180
  local targetQuality = 2
  if self:CheckHaveWeaponMainSlot() == 1 then
    return GuideLogic.TryAutoSetBulletSelectNum(111, targetQuality, targetNum) and 1 or 2
  elseif self:CheckHaveWeaponSubSlot() == 1 then
    return GuideLogic.TryAutoSetBulletSelectNum(112, targetQuality, targetNum) and 1 or 2
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1920-1925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAutoSetMedicineSelectNum]
GuideDataCustom.TryAutoSetMedicineSelectNum = function(self, args)
  local itemId = tonumber(args[1])
  local slot = tonumber(args[2])
  local num = tonumber(args[3])
  return GuideLogic.TryAutoSetBulletSelectNum(slot, itemId, num) and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1928-1930.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAutoSetMedicineSelectNumHealth]
GuideDataCustom.TryAutoSetMedicineSelectNumHealth = function(self, args)
  return GuideLogic.TryAutoSetMedicineSelectNum(1, GuideConfig.TakeItemAddHealth, 2) and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1933-1935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAutoSetMedicineSelectNumRecover]
GuideDataCustom.TryAutoSetMedicineSelectNumRecover = function(self, args)
  return GuideLogic.TryAutoSetMedicineSelectNum(2, GuideConfig.TakeItemAddRecover, 2) and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 1938-1946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryCheckCanBulletSelect]
GuideDataCustom.TryCheckCanBulletSelect = function(self, args)
  local targetQuality = 2
  if self:CheckHaveWeaponMainSlot() == 1 then
    return GuideLogic.CheckCanGetBullet(111, targetQuality) and 1 or 2
  elseif self:CheckHaveWeaponSubSlot() == 1 then
    return GuideLogic.CheckCanGetBullet(112, targetQuality) and 1 or 2
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1949-1966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ShowTips]
GuideDataCustom.ShowTips = function(self, args)
  local text = args[1]
  local duration = tonumber(args[2])
  loginfo("GuideDataCustom:ShowTips", text, duration)
  local UDFMHudHelper = import("DFMHudHelper")
  text = text and GuideConfig.Loc[text]
  if not text then
    logerror("GuideDataCustom:ShowTips text is nil,", args[1])
    return
  end
  local guideMgrIns = UDFMGuideManager.Get(GetWorld())
  local opt = args[3]
  guideMgrIns:ShowCommonBanner(text, duration, opt or 0)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 1971-1980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveAuctionSellItem]
GuideDataCustom.CheckHaveAuctionSellItem = function(self, params)
  local itemIdList = Module.Guide:GetNewPlayerGuideItemInfo(GuideConfig.NewPlayerGuideSpecItem.invItem)
  local itemId = tonumber(itemIdList[5])
  local items = Server.InventoryServer:GetItemsById(itemId)
  if 0 < #items then
    return 1
  end
  logerror("not have sell item, id", itemId)
  return 2
end

-- Original source @GuideDataCustom.lua, lines 1983-1985.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryStartMpAssemblyTopbarBtnAnim]
GuideDataCustom.TryStartMpAssemblyTopbarBtnAnim = function(self, args)
  Module.Guide:OpenGuideHDWeakClickUI(181)
end

-- Original source @GuideDataCustom.lua, lines 1988-1990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryStopMpAssemblyTopbarBtnAnim]
GuideDataCustom.TryStopMpAssemblyTopbarBtnAnim = function(self, args)
  Module.Guide:CloseGuideHDWeakClickUI(181)
end

-- Original source @GuideDataCustom.lua, lines 1993-1995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryStartMpRankTopbarBtnAnim]
GuideDataCustom.TryStartMpRankTopbarBtnAnim = function(self, args)
  Module.Guide:OpenGuideHDWeakClickUI(205)
end

-- Original source @GuideDataCustom.lua, lines 1998-2000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryStopMpRankTopbarBtnAnim]
GuideDataCustom.TryStopMpRankTopbarBtnAnim = function(self, args)
  Module.Guide:CloseGuideHDWeakClickUI(205)
end

-- Original source @GuideDataCustom.lua, lines 2004-2010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckHaveWeaponExpItem]
GuideDataCustom.CheckHaveWeaponExpItem = function(self, args)
  local itemData = Server.CollectionServer:GetCollectionItemById(GuideConfig.MpWeaponUpgradeItemId)
  if not itemData then
    return 2
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2013-2023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetLootingDeadBodyScrollDisable]
GuideDataCustom.SetLootingDeadBodyScrollDisable = function(self)
  local slotView = GuideLogic.getWidgetFuncLootingDeadBody()
  if not slotView then
    return 2
  end
  slotView:SetScrollEnable(false)
  Module.Guide.Field:AddExternalModified(GuideConfig.EExternalModification.LootingDeadBodyPanelScrollEnable)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2026-2032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetLootingDeadBodyScrollEnable]
GuideDataCustom.SetLootingDeadBodyScrollEnable = function(self)
  local slotView = GuideLogic.getWidgetFuncLootingDeadBody()
  if not slotView then
    return 2
  end
  slotView:SetScrollEnable(true)
  Module.Guide.Field:AddExternalModified(GuideConfig.EExternalModification.LootingDeadBodyPanelScrollEnable)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2035-2049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetLootingWarehouseScrollEnable]
GuideDataCustom.SetLootingWarehouseScrollEnable = function(self, params)
  local bEnable = params[1] == "1" and true or false
  local implWidget = GuideLogic.getWidgetFuncLootingWarehouse()
  if not implWidget then
    return 2
  end
  if IsConsole() then
    return 1
  end
  loginfo("GuideDataCustom.SwitchDisableLootingWarehouseScroll", bEnable)
  implWidget:SetScrollEnable(bEnable)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2052-2060.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ScrollToFastMedicineSecendItem]
GuideDataCustom.ScrollToFastMedicineSecendItem = function(self)
  local uiIns = GuideLogic.getWidgetFuncAssemblyBulletView()
  if not uiIns then
    return 2
  end
  if uiIns.ScrollToSecendItem then
    uiIns:ScrollToSecendItem()
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2063-2069.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsMember]
GuideDataCustom.IsMember = function(self)
  if Server.TeamServer:IsMember() then
    return 1
  else
    return 2
  end
end

-- Original source @GuideDataCustom.lua, lines 2072-2075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:DisableCloseHeroSkillPanel]
GuideDataCustom.DisableCloseHeroSkillPanel = function(self)
  Module.Hero:SetFlagDisableClickBgCloseHeroSkill(true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2078-2081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:EnableCloseHeroSkillPanel]
GuideDataCustom.EnableCloseHeroSkillPanel = function(self)
  Module.Hero:SetFlagDisableClickBgCloseHeroSkill(false)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2084-2095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckDeadBodyHaveMainWeapon]
GuideDataCustom.CheckDeadBodyHaveMainWeapon = function(self)
  local slot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, ESlotGroup.DeadBody)
  if slot then
    local item = slot:GetEquipItem()
    if item then
      loginfo("CheckDeadBodyHaveMainWeapon", item.id)
      return 1
    end
  end
  loginfo("CheckDeadBodyHaveMainWeapon no item")
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2100-2133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:GetPlayerSlotCanGetWeapon]
GuideDataCustom.GetPlayerSlotCanGetWeapon = function(self)
  local cantChangeItemId = 18010000001
  local slot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft, ESlotGroup.Player)
  if slot then
    local item = slot:GetEquipItem()
    if item then
      loginfo("GetPlayerSlotCanGetWeapon left", item.id)
      if item.id == cantChangeItemId then
        return 2
      else
        local slot2 = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight, ESlotGroup.Player)
        if slot2 then
          local item2 = slot2:GetEquipItem()
          if item2 then
            loginfo("GetPlayerSlotCanGetWeapon right", item2.id)
            if item2.id == cantChangeItemId then
              return 1
            else
              return 2
            end
          else
            loginfo("GetPlayerSlotCanGetWeapon right no item")
            return 2
          end
        end
      end
    else
      loginfo("GetPlayerSlotCanGetWeapon left no item")
      return 1
    end
  end
  loginfo("GetPlayerSlotCanGetWeapon something wrong")
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2136-2139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:LootingScrollToDeadBodyWeapon]
GuideDataCustom.LootingScrollToDeadBodyWeapon = function(self, params)
  Module.Looting:ScrollToItemSlot(ESlotType.MainWeaponLeft, ESlotGroup.DeadBody)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2141-2144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:DisableScrollSearchedItem]
GuideDataCustom.DisableScrollSearchedItem = function(self, params)
  Module.Looting:SetDisableScrollSearchedItemState(true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2146-2149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:EnableScrollSearchedItem]
GuideDataCustom.EnableScrollSearchedItem = function(self, params)
  Module.Looting:SetDisableScrollSearchedItemState(false)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2154-2174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckWhichAromorDurabilityLower]
GuideDataCustom.CheckWhichAromorDurabilityLower = function(self, parms)
  local branch = 3
  local minDurabilityPercent = tonumber(parms[1])
  local percent, bCanRepair = GuideLogic.GetPlayerEquipSlotDurabilityPercent(ESlotType.Helmet)
  if percent and minDurabilityPercent > percent and bCanRepair then
    minDurabilityPercent = percent
    branch = 1
  end
  percent = nil
  bCanRepair = nil
  local percent, bCanRepair = GuideLogic.GetPlayerEquipSlotDurabilityPercent(ESlotType.BreastPlate)
  if percent and minDurabilityPercent > percent and bCanRepair then
    minDurabilityPercent = percent
    branch = 2
  end
  return branch
end

-- Original source @GuideDataCustom.lua, lines 2177-2218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckWhichAmorMatchLowMaxDurability]
GuideDataCustom.CheckWhichAmorMatchLowMaxDurability = function(self, params)
  local requiredAmorLevel = GuideConfig.LowMaxAmorDurabilityGuide.requiredAmorLevel
  local requiredCurPercent = GuideConfig.LowMaxAmorDurabilityGuide.requiredCurPercent
  local requiredCurMaxPercent = GuideConfig.LowMaxAmorDurabilityGuide.requiredCurMaxPercent
  loginfo("GuideDataCustom:CheckWhichAmorMatchLowMaxDurability", requiredAmorLevel, requiredCurPercent, requiredCurMaxPercent)
  local feature
  feature = GuideLogic.GetEquipmentFeature(ESlotType.BreastPlate)
  if feature then
    loginfo("GuideDataCustom:CheckWhichAmorMatchLowMaxDurability breastPlate", feature.ArmorLevel, feature.curDurability, feature.maxDurability, feature.maxDurabilityOriginal)
    if requiredAmorLevel <= feature.ArmorLevel then
      local cur = feature.curDurability or 0
      local max = feature.maxDurability or 1
      local originMax = feature.maxDurabilityOriginal or 1
      if requiredCurPercent >= cur / max and requiredCurMaxPercent >= max / originMax then
        return 2
      end
    end
  end
  feature = nil
  feature = GuideLogic.GetEquipmentFeature(ESlotType.Helmet)
  if feature then
    loginfo("GuideDataCustom:CheckWhichAmorMatchLowMaxDurability helmet", feature.ArmorLevel, feature.curDurability, feature.maxDurability, feature.maxDurabilityOriginal)
    if requiredAmorLevel <= feature.ArmorLevel then
      local cur = feature.curDurability or 0
      local max = feature.maxDurability or 1
      local originMax = feature.maxDurabilityOriginal or 1
      if requiredCurPercent >= cur / max and requiredCurMaxPercent >= max / originMax then
        return 1
      end
    end
  end
  return 3
end

-- Original source @GuideDataCustom.lua, lines 2221-2228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsLowHelmetDurability]
GuideDataCustom.IsLowHelmetDurability = function(self)
  local percent, bCanRepair = GuideLogic.GetPlayerEquipSlotDurabilityPercent(ESlotType.Helmet)
  if percent and 0 <= percent and percent < GuideConfig.guideArmedForceArmorDurabilityPercent and bCanRepair then
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2231-2238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsLowBreastPlateDurability]
GuideDataCustom.IsLowBreastPlateDurability = function(self)
  local percent, bCanRepair = GuideLogic.GetPlayerEquipSlotDurabilityPercent(ESlotType.BreastPlate)
  if percent and 0 <= percent and percent < GuideConfig.guideArmedForceArmorDurabilityPercent and bCanRepair then
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2247-2278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsSelectMapAlreadyDownloaded]
GuideDataCustom.IsSelectMapAlreadyDownloaded = function(self)
  local matchMode = Module.SandBoxMap:GetSelectedMatchMode()
  if table.isempty(matchMode) then
    logerror("Module.SanBoxMap:IsSelectMapAlreadyDownloaded: 4, current did not select any map!!!")
    return 4
  end
  if not Module.SandBoxMap.GetCurrentSelectedMapModeLockReason then
    logerror("Module.SanBoxMap:IsSelectMapAlreadyDownloaded: 4, Module.SanBoxMap:GetCurrentSelectedMapModeLockReason is nil!!!")
    return 4
  end
  local lockReason = Module.SandBoxMap:GetCurrentSelectedMapModeLockReason()
  loginfo("Module.SanBoxMap:IsSelectMapAlreadyDownloaded: lockReason = " .. tostring(lockReason))
  if lockReason ~= MapBoardLockReason.MapOpen then
    return 3
  end
  local LiteDownloadManager = require("DFM.Business.Module.LitePackageModule.Logic.LiteDownloadManager")
  if LiteDownloadManager:IsSupportLitePackage() then
    local mapid = matchMode.map_id
    local moduleName = LiteDownloadManager:GetModuleNameByMapId(tostring(mapid))
    local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(moduleName)
    loginfo("Module.SanBoxMap:IsSelectMapAlreadyDownloaded: LiteDownloadManager:IsDownloadedByModuleName(moduleName) = " .. tostring(bDownloaded))
    return bDownloaded and 1 or 2
  else
    loginfo("Module.SanBoxMap:IsSelectMapAlreadyDownloaded: LiteDownloadManager:IsSupportLitePackage() = false")
    return 1
  end
  loginfo("Module.SandBoxMap:IsSelectMapAlreadyDownloaded: 4, exception!!!")
  return 4
end

-- Original source @GuideDataCustom.lua, lines 2285-2297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsCollectionRoomAlreadyDownloaded]
GuideDataCustom.IsCollectionRoomAlreadyDownloaded = function(self)
  local LiteDownloadManager = require("DFM.Business.Module.LitePackageModule.Logic.LiteDownloadManager")
  local moduleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SafeHouse)
  if LiteDownloadManager:IsSupportLitePackage() then
    local bDownLoaded = LiteDownloadManager:GetModuleStateByModuleName(moduleName) == 1
    log("IsCollectionRoomAlreadyDownloaded: LiteDownloadManager:IsDownloadedByModuleName(EDownloadSystem.SafeHouse) = " .. tostring(bDownLoaded))
    return bDownLoaded and 1 or 2
  else
    return 1
  end
  return 3
end

-- Original source @GuideDataCustom.lua, lines 2299-2302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:DisableMandelPanelOpen]
GuideDataCustom.DisableMandelPanelOpen = function(self)
  Module.SandBoxMap:SetGuideDisableJumpMandelState(true)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2304-2307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:EnableMandelPanelOpen]
GuideDataCustom.EnableMandelPanelOpen = function(self)
  Module.SandBoxMap:SetGuideDisableJumpMandelState(false)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2310-2313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsTargetWidgetValidToClick]
GuideDataCustom.IsTargetWidgetValidToClick = function(self, params)
  local guideWidgetId = params[1]
  return GuideLogic.IsTargetWidgetValidToClick(guideWidgetId) and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2315-2319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsRootUIValid]
GuideDataCustom.IsRootUIValid = function(self, params)
  local guideWidgetID = params[1]
  return GuideLogic.IsRootUIValid(guideWidgetID) and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2325-2338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsTargetClickUIValid]
GuideDataCustom.IsTargetClickUIValid = function(self, params)
  local guideClickId = params[1]
  log("GuideDataCustom:IsTargetClickUIValid -> checking guideClickId: " .. guideClickId)
  local guideClickDataCfg = GuideConfig.TableGuideClickConfig[guideClickId]
  for _, uiWidgetId in ipairs(guideClickDataCfg.UIWidgetId) do
    local bValid = GuideLogic.IsTargetWidgetValidToClick(uiWidgetId)
    if not bValid then
      return 2
    end
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2345-2365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsTargetClickUIValidAndVisible]
GuideDataCustom.IsTargetClickUIValidAndVisible = function(self, params)
  local guideClickId = params[1]
  log("GuideDataCustom:IsTargetClickUIValid -> checking guideClickId: " .. guideClickId)
  local guideClickDataCfg = GuideConfig.TableGuideClickConfig[guideClickId]
  local uiWidgetId = guideClickDataCfg.UIWidgetId[1]
  local widgetConfig = GuideConfig.TableGuideWidgetConfig[uiWidgetId]
  local targetWidget, targetUI, targetWidgetList = GuideLogic.GetWidgetByConfig(widgetConfig)
  if targetWidget then
    log("target widget, RenderOpacity:", targetWidget.RenderOpacity, "Visibility:", targetWidget.Visibility)
    if targetWidget.RenderOpacity > 0 and targetWidget.Visibility ~= ESlateVisibility.Hidden and targetWidget.Visibility ~= ESlateVisibility.Collapsed then
      return 1
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2374-2389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CheckCurrentTopStackUI]
GuideDataCustom.CheckCurrentTopStackUI = function(self, params)
  local Id = tonumber(params[1])
  local controller = Facade.UIManager:GetLayerControllerByType(EUILayer.Stack)
  local topStackViewId = controller:GetCurrentViewId()
  local topStackView = controller:GetCurrentView()
  if topStackViewId and topStackView and topStackViewId == Id then
    if topStackView:IsInHideState() or topStackView:IsInHideBeginState() then
      return 2
    end
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2391-2395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsCurrentStackUIEqual]
GuideDataCustom.IsCurrentStackUIEqual = function(self, params)
  local uiName2ID = params[1]
  local stackId = GuideLogic.GetValueByPath(uiName2ID)
  return self:CheckCurrentTopStackUI({stackId})
end

-- Original source @GuideDataCustom.lua, lines 2400-2402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsInAssemblyHDMainPanelNow]
GuideDataCustom.IsInAssemblyHDMainPanelNow = function(self)
  return self:CheckCurrentTopStackUI({
    UIName2ID.AssemblyHDMainPanel
  })
end

-- Original source @GuideDataCustom.lua, lines 2407-2409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsSystemSettingMainViewShow]
GuideDataCustom.IsSystemSettingMainViewShow = function(self)
  return self:CheckCurrentTopStackUI({
    UIName2ID.SystemSettingMainView
  })
end

-- Original source @GuideDataCustom.lua, lines 2413-2417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SetBigMapFocusCenterUV]
GuideDataCustom.SetBigMapFocusCenterUV = function(self, args)
  local UDFMHudHelper = import("DFMHudHelper")
  UDFMHudHelper.SetBigMapFocusCenterUV(GetWorld(), FVector2D(0, 0))
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2419-2421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsGuidingOrWaitGuide]
GuideDataCustom.IsGuidingOrWaitGuide = function(self)
  return GuideLogic.IsGuidingOrWaitGuide() and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2428-2457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsGunSmithCurrentWeaponMaxLevele]
GuideDataCustom.IsGunSmithCurrentWeaponMaxLevele = function(self)
  local curSelectedSelectionData = Module.ArmedForce.Field:GetCurAssemblySelectionData()
  if not curSelectedSelectionData then
    log("curSelectedSelectionData is nil")
    return 3
  end
  local weaponItem = curSelectedSelectionData:GetRepresentativeItem()
  local bLocked = curSelectedSelectionData:CheckIsLocked()
  if not weaponItem or bLocked then
    log("Auto selected should be not be equipped")
    return 3
  end
  local weaponFeature = weaponItem:GetFeature(EFeatureType.Weapon)
  local currentLevel = weaponFeature:GetWeaponLevel()
  local levelCfgs = Server.WeaponAssemblyServer:GetWeaponLevelUnLockData(weaponItem.id)
  if not (weaponFeature and levelCfgs) or not currentLevel then
    log("weaponFeature or levelCfgs or currentLevel is nil")
    return 3
  end
  log("currentLevel: ", currentLevel)
  local bMaxLevel = levelCfgs[currentLevel].Exp <= 0
  log("is max level: ", bMaxLevel)
  return bMaxLevel and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2460-2474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:HasEnoughMystialWeapon]
GuideDataCustom.HasEnoughMystialWeapon = function(self)
  local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
  local ownedWeaponSkins = Server.CollectionServer:GetOwnedWeaponSkins()
  local counter = 0
  for skinId, group in pairs(ownedWeaponSkins) do
    if Server.CollectionServer:IsVisibleProp(skinId) and ItemHelperTool.IsMysticalSkin(skinId) then
      local quality = ItemHelperTool.GetQualityTypeById(skinId)
      if quality < 5 then
        counter = counter + table.nums(group)
      end
    end
  end
  return counter >= GuideConfig.guideMysticalWorkshopMinWeaponAmount and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2478-2480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsPlayerInGame]
GuideDataCustom.IsPlayerInGame = function(self)
  return Server.AccountServer:IsPlayerInGame() and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2482-2492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SwitchGuideHDPopButton]
GuideDataCustom.SwitchGuideHDPopButton = function(self, params)
  local bOpen = (tonumber(params[1]) or 0) == 1
  if bOpen then
    local word = tostring(params[2])
    Module.Guide:OpenGuideHDPopButtonUI(word)
  else
    Module.Guide:CloseGuideHDPopButtonUI()
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2494-2529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SwitchGuideHDPopButtonByActionName]
GuideDataCustom.SwitchGuideHDPopButtonByActionName = function(self, params)
  local bOpen = tonumber(params[1])
  if bOpen == 0 then
    Module.Guide:CloseGuideHDPopButtonUI()
  elseif bOpen == 1 then
    local actionName = tostring(params[2])
    local bValid = true
    if not actionName or actionName == "" then
      bValid = false
    end
    local keyMapping = GuideLogic.GetActionKeyMapping(actionName)
    if not (keyMapping and keyMapping.Key) or not keyMapping.Key.KeyName then
      log("keyMapping or key is nil")
      bValid = false
    end
    local keyName = keyMapping.Key.KeyName
    if keyName ~= "M" and keyName ~= "X" then
      bValid = false
      log("keyname for pop button is not support currently, 2024/12/24, keyName: ", keyName)
    end
    if bValid then
      Module.Guide:OpenGuideHDPopButtonUI(keyName)
      return 1
    else
      log("that key is not valid: ", keyName)
      return 2
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2533-2535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsWarehouseContainDoorKey]
GuideDataCustom.IsWarehouseContainDoorKey = function(self)
  return GuideLogic_CheckCondition.IsWarehouseContainDoorKey() and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2538-2540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsItemDetailPanelUnFold]
GuideDataCustom.IsItemDetailPanelUnFold = function(self)
  return Module.ItemDetail:GetIsFold() and 2 or 1
end

-- Original source @GuideDataCustom.lua, lines 2543-2545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsInWarehouseStackUI]
GuideDataCustom.IsInWarehouseStackUI = function(self)
  return Facade.UIManager:GetCurrentStackUIId() == UIName2ID.WarehouseMain and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2551-2597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsLootingItemHudValidToGuide]
GuideDataCustom.IsLootingItemHudValidToGuide = function(self, param)
  local uiWidgetId = tonumber(param[1])
  log("GuideDataCustom:IsLootingHudValidToGuide -> checking uiWidgetId: ", uiWidgetId)
  local widgetConfig = GuideConfig.TableGuideWidgetConfig[uiWidgetId]
  local targetWidget, targetUI, targetWidgetList = GuideLogic.GetWidgetByConfig(widgetConfig)
  if not targetWidget then
    log("target widget is nil")
    return 2
  end
  log("target widget, RenderOpacity:", targetWidget.RenderOpacity, "Visibility:", targetWidget.Visibility)
  if targetWidget.RenderOpacity == 0 or targetWidget.Visibility == ESlateVisibility.Hidden or targetWidget.Visibility == ESlateVisibility.Collapsed then
    return 2
  end
  local hudContext = targetWidget.HUDContext
  if not hudContext then
    log("cannot get hudContext, please confirm the right class")
    return 2
  end
  local layout = hudContext.layout
  if not layout then
    log("cannot get layout, please confirm the right class")
    return 2
  end
  print("layout: ", layout)
  if layout == EInteractorPanelLayout.InteractorPanelLayout_Container or layout == EInteractorPanelLayout.InteractorPanelLayout_DeadBody or layout == EInteractorPanelLayout.InteractorPanelLayout_PickupContainer then
    log("ok")
    return 1
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2605-2663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsUDFMInteractorButtonValidToGuide]
GuideDataCustom.IsUDFMInteractorButtonValidToGuide = function(self)
  log("GuideDataCustom:IsLootingHudValidToGuide")

  local function isInteractWidgetItemValid(widgetName, uiName)
    log(widgetName, uiName)
    local targetWidget = GuideLogic.GetWidgetByPath("", widgetName, uiName, true)
    if not targetWidget then
      log("target widget is nil")
      return false
    end
    log("target widget, RenderOpacity:", targetWidget.RenderOpacity, "Visibility:", targetWidget.Visibility)
    if targetWidget.RenderOpacity == 0 or targetWidget.Visibility == ESlateVisibility.Hidden or targetWidget.Visibility == ESlateVisibility.Collapsed then
      return false
    end
    local curInteractInfo = targetWidget.CurrInteractableInfo
    if not curInteractInfo then
      log("cannot get  curInteractInfo, please confirm the right class")
      return false
    end
    local type = curInteractInfo.InteractorType
    if not type then
      log("cannot get type, please confirm the right class")
      return false
    end
    print("interactorType: ", type)
    if type == EInteractorType.InteractorType_BoxOrBag or type == EInteractorType.InteractorType_DeadBody or type == EInteractorType.InteractorType_SingleItem or type == EInteractorType.InteractorType_SingleItemContainer or type == EInteractorType.InteractorType_HackPC then
      log("ok")
      return true
    end
    return false
  end

  local widgetName1 = "WBP_IteractPanel.InteractorButton0"
  local widgetName2 = "WBP_IteractPanel.InteractorButton1"
  local uiName = "MobileHUD_Interactor"
  if isInteractWidgetItemValid(widgetName1, uiName) == true then
    return 1
  elseif isInteractWidgetItemValid(widgetName2, uiName) == true then
    return 2
  end
  return 3
end

-- Original source @GuideDataCustom.lua, lines 2666-2668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsBagUIOpen]
GuideDataCustom.IsBagUIOpen = function(self)
  return Module.Guide.Field.lootingInGameOpenState and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2670-2675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:PlaySettlementVideoGuide]
GuideDataCustom.PlaySettlementVideoGuide = function(self, param)
  local esacpeReason = tonumber(param[1])
  return Module.Guide:PlayEvacuateTeaching(1, esacpeReason) and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2677-2681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:RecordSettlementVideoGuidePlayed]
GuideDataCustom.RecordSettlementVideoGuidePlayed = function(self, param)
  local esacpeReason = tonumber(param[1])
  GuideLogic.RecordSettlementVideoGuidePlayed(esacpeReason)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2684-2694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ChangeBlackSiteTabIndex]
GuideDataCustom.ChangeBlackSiteTabIndex = function(self, param)
  local idx = tonumber(param[1])
  local curIdx = Module.BlackSite:GetCurTabIdx()
  if idx ~= curIdx then
    loginfo("GuideDataCustom:ChangeBlackSiteTabIndex", idx, curIdx)
    Module.CommonBar:CheckTopTabGroup(idx, true, 2, false)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2697-2739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:TryAddGuideWidgetLootingMove2SafeBoxItem]
GuideDataCustom.TryAddGuideWidgetLootingMove2SafeBoxItem = function(self)
  if not Module.Guide.Field.lootingInGameOpenState == true then
    err("TryAddGuideWidgetLootingMove2SafeBoxItem lootingInGameOpenState is false")
    return false
  end
  local data = Module.Guide.Field.SafeBoxGuideData:Get()
  if data == nil then
    err("TryAddGuideWidgetLootingMove2SafeBoxItem SafeBoxGuideData is nil")
    return 2
  end
  local gid = data.gid
  local itemSlotType = data.slotType
  if gid == nil or itemSlotType == nil then
    err("TryAddGuideWidgetLootingMove2SafeBoxItem gid or itemSlotType is nil")
    return 2
  end
  GuideLogic.RemoveGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingBindItem)
  local containerView = GuideLogic.GetLootingContainerView(itemSlotType, true)
  if not containerView then
    err("TryAddGuideWidgetLootingMove2SafeBoxItem containerView is nil")
    return 2
  end
  local slotView = containerView:GetContainerSlotView()
  if not slotView then
    err("TryAddGuideWidgetLootingMove2SafeBoxItem slotView is nil")
    return 2
  end
  local itemView = slotView:GetViewByGID(gid)
  if not itemView then
    err("TryAddGuideWidgetLootingMove2SafeBoxItem itemView is nil")
    return 2
  end
  GuideLogic.AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingBindItem, itemView)
  Module.Guide.Field.SafeBoxGuideData:Reset()
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2741-2763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:DispatchEvacuationPointGuideType]
GuideDataCustom.DispatchEvacuationPointGuideType = function(self)
  local guideType = Module.Guide.Field.LastEvacuationPointGuideType:Get()
  log("DispatchEvacuationPointGuideType", guideType)
  if guideType == nil then
    return 1
  end
  if guideType == GuideConfig.EEvacuationPointType.Pay then
    return 2
  elseif guideType == GuideConfig.EEvacuationPointType.Random then
    return 3
  elseif guideType == GuideConfig.EEvacuationPointType.DropBag then
    return 4
  elseif guideType == GuideConfig.EEvacuationPointType.WeightLimit then
    return 5
  elseif guideType == GuideConfig.EEvacuationPointType.Switcher then
    return 6
  end
  warn("DispatchEvacuationPointGuideType not a valid  EEvacuationPointType")
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2766-2779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ReportEvacuationPointGuide]
GuideDataCustom.ReportEvacuationPointGuide = function(self)
  local guideType = Module.Guide.Field.LastEvacuationPointGuideType:Get()
  log("ReportEvacuationPointGuideType", guideType)
  if guideType == nil then
    log("ReportEvacuationPointGuideType is nil")
  else
    LogAnalysisTool.DoSendGuideEvacuationPointInstructReportLog(guideType)
    Module.Guide.Field.LastEvacuationPointGuideType:Set(nil)
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2781-2787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:SwitchCommbarGroup]
GuideDataCustom.SwitchCommbarGroup = function(self, params)
  local index = tonumber(params[1])
  local level = tonumber(params[2])
  assert(index and level, "GuideDataCustom:SwitchCommbarGroup index or level is nil")
  Module.CommonBar:CheckTopTabGroup(index, true, level, false)
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2790-2807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:ChooseHeroSkillAgainstEntry]
GuideDataCustom.ChooseHeroSkillAgainstEntry = function(self)
  local bNeed = GuideLogic_CheckCondition.NeedSkillAgainstGuide()
  assert(bNeed == true, "GuideDataCustom:ChooseHeroSkillAgainstEntry bNeed is nil, must be true to enter current logic!!")
  local entry = GuideLogic.GetFirstAvailableSkillAgainstEntry()
  if not entry then
    return 1
  end
  assert(1 < entry.branch, "GuideDataCustom:ChooseHeroSkillAgainstEntry entry.branch is nil")
  Module.Guide.Field.lastPlayedSkillAgainstEntry = entry
  return entry.branch
end

-- Original source @GuideDataCustom.lua, lines 2809-2821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:OnSkillAgainstVideoStepEnd]
GuideDataCustom.OnSkillAgainstVideoStepEnd__L2809_2821 = function(self)
  if IsHD() then
    warn("GuideDataCustom:OnSkillAgainstVideoStepEnd is not support in HD")
  else
    GuideLogic.OnSkillAgainstVideoStepEnd()
  end
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2828-2846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsRegion]
GuideDataCustom.IsRegion = function(self, regions)
  local debugsStr = string.format("GuideDataCustom:IsRegion regions: %s, %s, %s", IsBuildRegionGA(), IsBuildRegionCN(), IsBuildRegionGlobal())
  if 0 < #regions then
    debugsStr = string.format("%s, regions: %s", debugsStr, table.concat(regions, ", "))
  end
  log(debugsStr)
  for _, region in ipairs(regions) do
    local v = string.lower(region)
    if v == "ga" and IsBuildRegionGA() then
      return 1
    elseif v == "cn" and IsBuildRegionCN() then
      return 1
    elseif v == "global" and IsBuildRegionGlobal() then
      return 1
    end
  end
  return 2
end

-- Original source @GuideDataCustom.lua, lines 2848-2870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:IsEQ]
GuideDataCustom.IsEQ = function(self, params)
  log("GuideDataCustom:CheckEquation", params[1], params[2])
  local lhs = params[1]
  local rhs = params[2]
  if GuideLogic.IsVariablePath(lhs) then
    lhs = GuideLogic.GetValueByPath(lhs)
  end
  if GuideLogic.IsVariablePath(rhs) then
    rhs = GuideLogic.GetValueByPath(rhs)
  end
  if type(lhs) == "string" and type(rhs) ~= "string" then
    rhs = tostring(rhs)
  elseif type(rhs) == "string" and type(lhs) ~= "string" then
    lhs = tostring(lhs)
  end
  log("GuideDataCustom:CheckEquation", lhs, rhs)
  if type(lhs) == "string" and type(rhs) == "string" then
    lhs = string.lower(lhs)
    rhs = string.lower(rhs)
  end
  return lhs == rhs and 1 or 2
end

-- Original source @GuideDataCustom.lua, lines 2872-2883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:PubMsg]
GuideDataCustom.PubMsg = function(self, params)
  local msg = table.concat(params, ", ")
  for idx, v in ipairs(params) do
    if GuideLogic.IsVariablePath(v) then
      params[idx] = GuideLogic.GetValueByPath(v)
    end
  end
  msg = msg .. " | " .. table.concat(params, ", ")
  log("GuideDataCustom:PubMsg", msg)
  Module.Guide.Config.EGuideEvent.evtGuidePubMsg:Invoke(table.unpack(params))
  return 1
end

-- Original source @GuideDataCustom.lua, lines 2885-2888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataCustom][string:CloseAllItemDetailPopUI]
GuideDataCustom.CloseAllItemDetailPopUI = function(self)
  Module.ItemDetail:CloseAllPopUI()
  return 1
end

return GuideDataCustom
