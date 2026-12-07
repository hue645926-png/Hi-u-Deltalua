-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic
-- Debug sources: @HUDToolBarLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HUDToolBarLogic = {}

-- Original source @HUDToolBarLogic.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:OnPlayerItemsFetched].<upvalue:ShouldSkipMedicineRoulette>
HUDToolBarLogic.OnPlayerItemsFetched = function()
  local bIsTDM = InGameController:Get():IsTDMMode()
  loginfo("ShouldSkipMedicineRoulette: IsTDMMode=", bIsTDM)
  return bIsTDM
end

-- Original source @HUDToolBarLogic.lua, lines 68-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:BindLuaEvents]
HUDToolBarLogic.BindLuaEvents = function()
  Server.LootingServer.Events.evtLootingItemMove:AddListener(HUDToolBarLogic._OnLootingItemChanged)
end

-- Original source @HUDToolBarLogic.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:UnBindLuaEvents]
HUDToolBarLogic.UnBindLuaEvents = function()
  Server.LootingServer.Events.evtLootingItemMove:RemoveListener(HUDToolBarLogic._OnLootingItemChanged)
end

-- Original source @HUDToolBarLogic.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:MarkCacheDirty]
HUDToolBarLogic.MarkCacheDirty = function()
  Module.HUDToolBar.Field:SetCacheDirty(true)
end

-- Original source @HUDToolBarLogic.lua, lines 89-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:GetAllMedItems].<upvalue:_EnsureCacheUpToDate>
HUDToolBarLogic.GetAllMedItems = function()
  if Module.HUDToolBar.Field:GetCacheDirty() then
    HUDToolBarLogic.InitMedItemsMap()
  end
end

-- Original source @HUDToolBarLogic.lua, lines 96-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:GetMedItemsInOrder]
HUDToolBarLogic.GetMedItemsInOrder = function()
  if not Module.HUDToolBar.Field:GetCacheDirty() then
    return Module.HUDToolBar.Field:GetCacheMedItemsInOrder()
  end
  _EnsureCacheUpToDate()
  local MedItems = {}
  local MedicineRouletteDisplaySubsystem = UGPSingletonUtils.GetGameInstanceSubsystem(GetGameInstance(), UMedicineRouletteDisplaySubsystem)
  local OutDisplayInventoryItem = {}
  OutDisplayInventoryItem = MedicineRouletteDisplaySubsystem:GetDisplayMedicineRouletteItems(8, OutDisplayInventoryItem)
  for index, itemInfo in ipairs(OutDisplayInventoryItem) do
    local itemWrap = RouleteeItemWrap:NewIns()
    itemWrap:InitByNormalItem(itemInfo.ItemGid)
    itemWrap.bFromBackpack = itemInfo.AttachPosition == EAttachPosition.Attach_BagContainer
    itemWrap.bFromVault = itemInfo.AttachPosition == EAttachPosition.Attach_SafeBoxContainer
    table.insert(MedItems, itemWrap)
  end
  loginfo("HUDToolBarLogic.GetMedItemsInOrder MedItems num ", #MedItems)
  Module.HUDToolBar.Field:SetCacheMedItemsInOrder(MedItems)
  Module.HUDToolBar.Field:SetCacheDirty(false)
  return MedItems
end

-- Original source @HUDToolBarLogic.lua, lines 127-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:GetAllMedItems]
HUDToolBarLogic.GetAllMedItems__L127_130 = function()
  _EnsureCacheUpToDate()
  return Module.HUDToolBar.Field:GetAllMedItems()
end

-- Original source @HUDToolBarLogic.lua, lines 132-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:GetBestRecommend_HP]
HUDToolBarLogic.GetBestRecommend_HP = function(Items, CurrentHp)
  local function fSortMedItemWrap(lhs, rhs)
    if lhs.quality ~= rhs.quality then
      return lhs.quality > rhs.quality
    end
    local lhs_curDurability = 0
    local rhs_curDurability = 0
    local lhs_healthFeature = lhs:GetFeature(EFeatureType.Health)
    if lhs_healthFeature then
      lhs_curDurability = lhs_healthFeature:GetDurabilityCurValue()
    end
    local rhs_healthFeature = rhs:GetFeature(EFeatureType.Health)
    if rhs_healthFeature then
      rhs_curDurability = rhs_healthFeature:GetDurabilityCurValue()
    end
    local diffLhf = lhs_curDurability - CurrentHp
    local diffRhs = rhs_curDurability - CurrentHp
    if diffLhf ~= diffRhs then
      return diffLhf < diffRhs
    end
    return lhs.id < rhs.id
  end

  table.sort(Items, fSortMedItemWrap)
end

-- Original source @HUDToolBarLogic.lua, lines 211-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:GetBestRecommend_HelmetArmor]
HUDToolBarLogic.GetBestRecommend_HelmetArmor = function(Items, Armor)
  local function fSortMedItemWrap(lhs, rhs)
    if lhs.quality ~= rhs.quality then
      return lhs.quality > rhs.quality
    end
    local lhs_curDurability = 0
    local rhs_curDurability = 0
    local lhs_healthFeature = lhs:GetFeature(EFeatureType.Health)
    if lhs_healthFeature then
      lhs_curDurability = lhs_healthFeature:GetDurabilityCurValue()
    end
    local rhs_healthFeature = rhs:GetFeature(EFeatureType.Health)
    if rhs_healthFeature then
      rhs_curDurability = rhs_healthFeature:GetDurabilityCurValue()
    end
    local diffLhf = lhs_curDurability - Armor
    local diffRhs = rhs_curDurability - Armor
    if diffLhf ~= diffRhs then
      return diffLhf < diffRhs
    end
    return lhs.id < rhs.id
  end

  table.sort(Items, fSortMedItemWrap)
end

-- Original source @HUDToolBarLogic.lua, lines 237-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:GetBestRecommend_Needle]
HUDToolBarLogic.GetBestRecommend_Needle = function(Items)
  local function fSortMedItemWrap(lhs, rhs)
    if lhs.quality ~= rhs.quality then
      return lhs.quality > rhs.quality
    end
    return lhs.id < rhs.id
  end

  table.sort(Items, fSortMedItemWrap)
end

-- Original source @HUDToolBarLogic.lua, lines 262-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:InitMedItemsMap]
HUDToolBarLogic.InitMedItemsMap = function()
  loginfo("HUDToolBarLogic.InitMedItemsMap")
  local MedicineRouletteDisplaySubsystem = UGPSingletonUtils.GetGameInstanceSubsystem(GetGameInstance(), UMedicineRouletteDisplaySubsystem)
  local PocketSlot = Server.InventoryServer:GetSlot(ESlotType.Pocket, ESlotGroup.Player)
  local PocketItems = PocketSlot:GetItems()
  local ChestHangingSlot = Server.InventoryServer:GetSlot(ESlotType.ChestHangingContainer, ESlotGroup.Player)
  local ChestHangingItems = ChestHangingSlot:GetItems()
  local BagSlot = Server.InventoryServer:GetSlot(ESlotType.BagContainer, ESlotGroup.Player)
  local BagItems = BagSlot and BagSlot:GetItems() or {}
  local SafeBoxSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer, ESlotGroup.Player)
  local SafeBoxItems = SafeBoxSlot and SafeBoxSlot:GetItems() or {}
  local AllItems = {}
  table.insertto(AllItems, PocketItems)
  table.insertto(AllItems, ChestHangingItems)
  local InventoryItemInfos = {}
  for _, item in ipairs(AllItems) do
    table.insert(InventoryItemInfos, item:GetRawCppInfo())
  end
  if ENABLE_BACKPACK_VAULT_IN_ROULETTE and (not IsHD() or WidgetUtil.IsGamepad()) then
    for _, item in ipairs(BagItems) do
      table.insert(InventoryItemInfos, item:GetRawCppInfo())
    end
    for _, item in ipairs(SafeBoxItems) do
      table.insert(InventoryItemInfos, item:GetRawCppInfo())
    end
  end
  local character = Facade.GameFlowManager:GetCharacter()
  MedicineRouletteDisplaySubsystem:InitMedicineRouletteItemGroup(InventoryItemInfos, character)
  local AllMedItems = {}

  local function FilterHealthItem(item)
    local id = item.id
    local gid = item.gid
    local itemHealthRow = ItemConfigTool.GetHealthInfoById(id)
    if itemHealthRow then
      local itemWrap = RouleteeItemWrap:NewIns()
      itemWrap:InitByNormalItem(gid)
      itemWrap.bFromBackpack = item.InSlot and item.InSlot.SlotType == ESlotType.BagContainer or false
      itemWrap.bFromVault = item.InSlot and item.InSlot.SlotType == ESlotType.SafeBoxContainer or false
      table.insert(AllMedItems, itemWrap)
    end
  end

  for _, item in ipairs(PocketItems) do
    FilterHealthItem(item)
  end
  for _, item in ipairs(ChestHangingItems) do
    FilterHealthItem(item)
  end
  if ENABLE_BACKPACK_VAULT_IN_ROULETTE then
    for _, item in ipairs(BagItems) do
      FilterHealthItem(item)
    end
    for _, item in ipairs(SafeBoxItems) do
      FilterHealthItem(item)
    end
  end
  Module.HUDToolBar.Field:SetAllMedItems(AllMedItems)
end

-- Original source @HUDToolBarLogic.lua, lines 345-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:_SortMedItems]
HUDToolBarLogic.SortMedItems = function(MedItemsMap)
  local character = Facade.GameFlowManager:GetCharacter()
  if not character then
    return
  end
  local healthCom = character:GetHealthComp()
  for SubType, MedItems in pairs(MedItemsMap) do
    if SubType == EItemHealthSubType.HP then
      HUDToolBarLogic.GetBestRecommend_HP(MedItemsMap[SubType], character:GetHealthMAX() - character:GetHealth())
    elseif SubType == EItemHealthSubType.HelmetArmor then
      if healthCom then
        local Armor = healthCom:GetArmorHealth()
        local ArmorMax = healthCom:GetArmorHealthMAX()
        HUDToolBarLogic.GetBestRecommend_HelmetArmor(MedItemsMap[SubType], ArmorMax - Armor)
      end
    elseif SubType == EItemHealthSubType.BodyArmor then
      if healthCom then
        local Armor = healthCom:GetArmorHealth()
        local ArmorMax = healthCom:GetArmorHealthMAX()
        HUDToolBarLogic.GetBestRecommend_BodyArmor(MedItemsMap[SubType], ArmorMax - Armor)
      end
    elseif SubType == EItemHealthSubType.Painkiller then
      HUDToolBarLogic.GetBestRecommend_Painkiller(MedItemsMap[SubType])
    elseif SubType == EItemHealthSubType.OperationKits then
      HUDToolBarLogic.GetBestRecommend_OperationKits(MedItemsMap[SubType])
    elseif SubType == EItemHealthSubType.Needle then
      HUDToolBarLogic.GetBestRecommend_Needle(MedItemsMap[SubType])
    elseif SubType == EItemHealthSubType.FireCracker then
      HUDToolBarLogic.GetBestRecommend_FireCracker(MedItemsMap[SubType])
    end
  end
end

-- Original source @HUDToolBarLogic.lua, lines 377-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:OnPlayerItemsFetched]
HUDToolBarLogic.OnPlayerItemsFetched__L377_387 = function()
  loginfo("HUDToolBarLogic.OnPlayerItemsFetched")
  if ShouldSkipMedicineRoulette() then
    return
  end
  Module.HUDToolBar.Field:SetCacheDirty(true)
  local medItemsInOrder = HUDToolBarLogic.GetMedItemsInOrder()
  HUDToolBarLogic._RefreshRecommendItem()
end

-- Original source @HUDToolBarLogic.lua, lines 392-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:_OnLootingItemChanged]
HUDToolBarLogic.OnLootingItemChanged = function(itemMoveInfo)
  local item = itemMoveInfo.item
  loginfo("[HUDToolBar._OnLootingItemChanged] enter, item.id=", item and item.id, " item.name=", item and item.name, " item.gid=", item and item.gid, " Reason=", itemMoveInfo.Reason)
  if not ItemConfigTool.GetHealthInfoById(item.id) then
    return
  end
  HUDToolBarLogic.MarkCacheDirty()
  if itemMoveInfo.Reason == PropChangeType.Add then
    local useItemMgr = InGameController:Get():GetUseItemMgr()
    local recommendItemID = useItemMgr and useItemMgr.ServerRecommandItemId or 0
    if item.id == recommendItemID then
      HUDToolBarLogic._RefreshRecommendItem()
    end
  elseif itemMoveInfo.Reason == PropChangeType.Modify or itemMoveInfo.Reason == PropChangeType.Del or itemMoveInfo.Reason == PropChangeType.Move then
    local curSelectedMedItemWrap = Module.HUDToolBar.Field:GetCurSelectMedkitItemWrap()
    if curSelectedMedItemWrap and curSelectedMedItemWrap:CheckRelativeToItem(item) then
      if not curSelectedMedItemWrap:CheckIsValid() then
        Module.HUDToolBar.Field:SetCurSelectMedkitItemWrap(nil)
        HUDToolBarLogic._RefreshRecommendItem()
      elseif curSelectedMedItemWrap:SelfUpdateData() then
        HUDToolBarConfig.Events.evtOnRefreshMedItemWrap:Invoke(curSelectedMedItemWrap)
      end
    end
  end
end

-- Original source @HUDToolBarLogic.lua, lines 438-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:_OnControllerInit]
HUDToolBarLogic.OnControllerInit = function()
end

-- Original source @HUDToolBarLogic.lua, lines 447-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:_RefreshRecommendItem]
HUDToolBarLogic.RefreshRecommendItem = function()
  if ShouldSkipMedicineRoulette() then
    return
  end
  local bIsLiveSpectating = UGPBattleFieldSystem.Get(GetWorld()).bIsLiveSpectating
  if bIsLiveSpectating then
    return
  end
  if not Module.HUDToolBar.Field:GetIsEnableTreat() then
    local MedItems = HUDToolBarLogic.GetMedItemsInOrder()
    for _, wrap in ipairs(MedItems) do
      if not HUDToolBarLogic.IsItemLocked(wrap) then
        Module.HUDToolBar.Field:SetCurSelectMedkitItemWrap(wrap)
        break
      end
    end
    return
  end
  local useItemMgr = InGameController:Get():GetUseItemMgr()
  if not useItemMgr then
    return
  end
  local recommendItemID = useItemMgr.ServerRecommandItemId
  loginfo("HUDToolBarLogic._RefreshRecommendItem() ServerRecommandItemId", recommendItemID)
  if recommendItemID == 0 then
    local MedItems = HUDToolBarLogic.GetMedItemsInOrder()
    local bestItem
    for _, wrap in ipairs(MedItems) do
      if wrap:CheckIsValid() then
        if not HUDToolBarLogic.IsItemLocked(wrap) then
          bestItem = wrap
          break
        elseif bestItem == nil then
          bestItem = wrap
        end
      end
    end
    Module.HUDToolBar.Field:SetCurSelectMedkitItemWrap(bestItem)
    return
  end
  local AllMedItems = HUDToolBarLogic.GetAllMedItems()
  local matchItem = table.find(AllMedItems, function(wrapItem)
    return wrapItem.id == recommendItemID and wrapItem:CheckIsValid()
  end)
  if not matchItem then
    logwarning("HUDToolBarLogic._RefreshRecommendItem() no matching wrap (id==recommendItemID and CheckIsValid) in AllMedItems, return without updating CurSelectMedkitItemWrap")
    return
  end
  local currentMedItem = Module.HUDToolBar.Field:GetCurSelectMedkitItemWrap()
  if not currentMedItem or not currentMedItem:IsEqual(matchItem) then
    Module.HUDToolBar.Field:SetCurSelectMedkitItemWrap(matchItem)
  end
end

-- Original source @HUDToolBarLogic.lua, lines 514-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:_OnItemHealthRecommendStateChange]
HUDToolBarLogic.OnItemHealthRecommendStateChange = function()
  local clientSolSetting = UClientSolSetting.Get(GetWorld())
  if not clientSolSetting.bEnableTreat then
    loginfo("HUDToolBarLogic._OnItemHealthRecommendStateChange: return bEnableTreat false")
    return
  end
  loginfo("HUDToolBarLogic._OnItemHealthRecommendStateChange")
  HUDToolBarLogic._RefreshRecommendItem()
end

-- Original source @HUDToolBarLogic.lua, lines 526-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:SetRouletteType]
HUDToolBarLogic.SetRouletteType = function(rouletteType)
  loginfo("[HUDToolBarLogic] SetRouletteType rouletteType=", rouletteType)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
    if roulettePanel then
      roulettePanel:SetType(rouletteType)
      roulettePanel:_PrepareItemWrapData()
      roulettePanel:_InternalRefresh()
    end
  end
end

-- Original source @HUDToolBarLogic.lua, lines 540-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:ShowRoulettePanel]
HUDToolBarLogic.ShowRoulettePanel = function(rouletteType)
  loginfo("[HUDToolBarLogic] ShowRoulettePanel rouletteType=", rouletteType, " cachedView=", tostring(Module.HUDToolBar.Field.cachedRouletteMainView))
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
    if roulettePanel then
      roulettePanel:SetType(rouletteType)
      roulettePanel:AnimShow()
    end
    if not roulettePanel then
      loginfo("[HUDToolBarLogic] ShowRoulettePanel panel is nil, creating via AddHudOrState")
      local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
      if baseHud and baseHud:IsUseNewHudFramework() then
        baseHud:AddHudOrState("RouletteMain", nil, false)
      end
    end
    if not IsHD() and hudLayerController then
      hudLayerController:AddState(GameHUDState.GHS_RoulettePanel, true)
      hudLayerController:AddState(GameHUDState.GHS_MedicRoulette, true)
    end
  end
end

-- Original source @HUDToolBarLogic.lua, lines 570-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:HideRoulettePanel]
HUDToolBarLogic.HideRoulettePanel = function()
  loginfo("[HUDToolBarLogic] HideRoulettePanel")
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
    if roulettePanel then
      roulettePanel:AnimHide()
    end
    if not IsHD() and hudLayerController then
      hudLayerController:RemoveState(GameHUDState.GHS_MedicRoulette, true)
      hudLayerController:RemoveState(GameHUDState.GHS_RoulettePanel, true)
    end
  end
end

-- Original source @HUDToolBarLogic.lua, lines 593-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:IsBackpackItemLocked]
HUDToolBarLogic.IsBackpackItemLocked = function(gid)
  if IsHD() and not WidgetUtil.IsGamepad() then
    return false
  end
  return not _unlockedBackpackGids[gid]
end

-- Original source @HUDToolBarLogic.lua, lines 601-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:IsVaultItemLocked]
HUDToolBarLogic.IsVaultItemLocked = function(gid)
  if IsHD() and not WidgetUtil.IsGamepad() then
    return false
  end
  return not _unlockedVaultGids[gid]
end

-- Original source @HUDToolBarLogic.lua, lines 609-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:IsItemLocked]
HUDToolBarLogic.IsItemLocked = function(itemWrap)
  if not ENABLE_BACKPACK_VAULT_IN_ROULETTE then
    return false
  end
  if not itemWrap then
    return false
  end
  if itemWrap.bFromBackpack then
    return HUDToolBarLogic.IsBackpackItemLocked(itemWrap.gid)
  elseif itemWrap.bFromVault then
    return HUDToolBarLogic.IsVaultItemLocked(itemWrap.gid)
  end
  return false
end

-- Original source @HUDToolBarLogic.lua, lines 623-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:StartLockTimersForItems].<upvalue:_GetBackpackLockDuration>
HUDToolBarLogic.StartLockTimersForItems = function(itemId)
  local subsystem = UGPSingletonUtils.GetGameInstanceSubsystem(GetGameInstance(), UMedicineRouletteDisplaySubsystem)
  if subsystem then
    return subsystem:GetBackpackLockDurationByItemId(itemId)
  end
  return BACKPACK_LOCK_DURATION_FALLBACK
end

-- Original source @HUDToolBarLogic.lua, lines 636-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:StartLockTimersForItems]
HUDToolBarLogic.StartLockTimersForItems__L636_671 = function(itemWraps)
  if not ENABLE_BACKPACK_VAULT_IN_ROULETTE then
    return
  end
  if IsHD() and not WidgetUtil.IsGamepad() then
    return
  end
  local panel = HUDToolBarLogic.GetRouletteMainPanel()
  for _, itemWrap in ipairs(itemWraps) do
    local gid = itemWrap and itemWrap.gid
    if gid and gid ~= 0 then
      local bLockable = itemWrap.bFromBackpack or itemWrap.bFromVault
      if bLockable then
        local duration = _GetBackpackLockDuration(itemWrap.id)
        if duration <= 0 then
          if itemWrap.bFromVault then
            _unlockedVaultGids[gid] = true
          else
            _unlockedBackpackGids[gid] = true
          end
        else
          if panel then
            panel:StartSlotLockProgress(gid, duration)
          end
          do
            local bFromVault = itemWrap.bFromVault
            _activeLockTimers[gid] = Timer.DelayCall(duration, function()
              if bFromVault then
                _unlockedVaultGids[gid] = true
              else
                _unlockedBackpackGids[gid] = true
              end
              _activeLockTimers[gid] = nil
              local p = HUDToolBarLogic.GetRouletteMainPanel()
              if p then
                p:StopSlotLockProgress(gid)
              end
              if p then
                p:RefreshBackpackItemsVisual()
              end
            end)
          end
        end
      end
    end
  end
end

-- Original source @HUDToolBarLogic.lua, lines 673-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:NotifyPalettePanel]
HUDToolBarLogic.NotifyPalettePanel = function(dirVector, factor)
  local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
  if roulettePanel then
    roulettePanel:SetSelectedByInteraction(dirVector, factor)
  end
end

-- Original source @HUDToolBarLogic.lua, lines 683-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:NotifyPalettePanelClearSelected]
HUDToolBarLogic.NotifyPalettePanelClearSelected = function()
  if not IsHD() then
    return
  end
  local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
  if roulettePanel then
    roulettePanel:ClearSelectedState()
  end
end

-- Original source @HUDToolBarLogic.lua, lines 695-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:NotifyPalettePanelChangeStickState]
HUDToolBarLogic.NotifyPalettePanelChangeStickState = function(_bIsInputting)
  if not IsHD() then
    return
  end
  local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
  if roulettePanel then
    roulettePanel:SetGamePadStickInputState(_bIsInputting)
  end
end

-- Original source @HUDToolBarLogic.lua, lines 709-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:NotifyPalettePanelSearchDone]
HUDToolBarLogic.NotifyPalettePanelSearchDone = function(bUseRouletteSelection)
  loginfo("[HUDToolBarLogic] NotifyPalettePanelSearchDone bUseRouletteSelection=", tostring(bUseRouletteSelection))
  local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
  if bUseRouletteSelection and roulettePanel then
    roulettePanel:SelectDone()
  else
    local medkitItemWrap = Module.HUDToolBar.Field:GetCurSelectMedkitItemWrap()
    HUDToolBarLogic.DoUseItemWrap(medkitItemWrap)
  end
end

-- Original source @HUDToolBarLogic.lua, lines 721-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:UpdateRoulettePanelDebug]
HUDToolBarLogic.UpdateRoulettePanelDebug = function(mouseLoc, innerRadius, outerRadius, bOpen)
  local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
  if roulettePanel then
    roulettePanel:UpdateDebugItems(mouseLoc, innerRadius, outerRadius, bOpen)
  end
end

-- Original source @HUDToolBarLogic.lua, lines 729-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:GetPalettePanelCurSelectedIndexHD]
HUDToolBarLogic.GetPalettePanelCurSelectedIndexHD = function(rouletteType)
  loginfo("[HUDToolBarLogic] GetPalettePanelCurSelectedIndexHD rouletteType=", rouletteType)
  if not IsHD() then
    return -1, FVector2D(0, 0)
  end
  local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
  if roulettePanel then
    return roulettePanel:GetCurSelectedIndexByTypeHD(rouletteType)
  end
  return -1, FVector2D(0, 0)
end

-- Original source @HUDToolBarLogic.lua, lines 743-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:SetSelectMedkitItemWrap].<upvalue:checkItemWrapSeletable>
HUDToolBarLogic.SetSelectMedkitItemWrap = function(itemWrap)
  if not itemWrap then
    return false
  end
  if not itemWrap:CheckIsValid() then
    return false
  end
  if itemWrap:IsEmpty() then
    return false
  end
  return true
end

-- Original source @HUDToolBarLogic.lua, lines 760-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:SetSelectMedkitItemWrap]
HUDToolBarLogic.SetSelectMedkitItemWrap__L760_794 = function(targetItemWrap)
  loginfo("[HUDToolBarLogic] SetSelectMedkitItemWrap id=", targetItemWrap and targetItemWrap.id or "nil", " gid=", targetItemWrap and targetItemWrap.gid or "nil", " type=", targetItemWrap and targetItemWrap.type or "nil")
  local bSelectable = checkItemWrapSeletable(targetItemWrap)
  loginfo("[HUDToolBarLogic] SetSelectMedkitItemWrap checkItemWrapSeletable=", bSelectable)
  if bSelectable then
    local bLocked = HUDToolBarLogic.IsItemLocked(targetItemWrap)
    loginfo("[HUDToolBarLogic] SetSelectMedkitItemWrap IsItemLocked=", bLocked)
    if bLocked then
      loginfo("[HUDToolBarLogic] SetSelectMedkitItemWrap branch=Locked, call SetCurSelectMedkitItemWrap and return")
      Module.HUDToolBar.Field:SetCurSelectMedkitItemWrap(targetItemWrap)
      return
    end
    local bNeedResident = targetItemWrap:IsNeedResident()
    loginfo("[HUDToolBarLogic] SetSelectMedkitItemWrap IsNeedResident=", bNeedResident)
    if bNeedResident then
      loginfo("[HUDToolBarLogic] SetSelectMedkitItemWrap branch=NeedResident, call SetCurSelectMedkitItemWrap")
      Module.HUDToolBar.Field:SetCurSelectMedkitItemWrap(targetItemWrap)
    else
      loginfo("[HUDToolBarLogic] SetSelectMedkitItemWrap branch=NOT NeedResident, SKIP SetCurSelectMedkitItemWrap (type=MedicineListEntry?)")
    end
    if HUDToolBarLogic.DoUseItemWrap(targetItemWrap) then
    end
  end
end

-- Original source @HUDToolBarLogic.lua, lines 808-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:DoUseItemWrap]
HUDToolBarLogic.DoUseItemWrap = function(targetItemWrap)
  if targetItemWrap then
    return targetItemWrap:Execute()
  else
    logerror("HUDToolBarLogic DoUseItemWrap targetItemWrap == nil")
  end
end

-- Original source @HUDToolBarLogic.lua, lines 817-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:UseTelescope]
HUDToolBarLogic.UseTelescope = function()
  local inputMgr = Facade.GameFlowManager:GetInputManager()
  if inputMgr then
    inputMgr:OnHudInputAction(EInputActionType.EInputAction_TelescopeBtnDown, true)
    return true
  end
  return false
end

-- Original source @HUDToolBarLogic.lua, lines 830-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:NotifyPanelWithoutUsing]
HUDToolBarLogic.NotifyPanelWithoutUsing = function()
  loginfo("[HUDToolBarLogic] NotifyPanelWithoutUsing")
  local roulettePanel = HUDToolBarLogic.GetRouletteMainPanel()
  if roulettePanel then
    roulettePanel:SelectDoneWithoutUsing()
  end
end

-- Original source @HUDToolBarLogic.lua, lines 839-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:SetSelectItemWrapWithoutUsing]
HUDToolBarLogic.SetSelectItemWrapWithoutUsing = function(targetItemWrap, rouletteType)
  if checkItemWrapSeletable(targetItemWrap) and rouletteType == HUDToolBarConfig.ERouletteType.Med then
    Module.HUDToolBar.Field:SetCurSelectMedkitItemWrap(targetItemWrap)
  end
end

-- Original source @HUDToolBarLogic.lua, lines 848-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Logic.HUDToolBarLogic][string:GetRouletteMainPanel]
HUDToolBarLogic.GetRouletteMainPanel = function()
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  local hud = ABaseHUD.GetHUD(GetWorld(), 0)
  local roulettePanel
  if hud and hud:IsUseNewHudFramework() then
    local tempHud = Module.HUDToolBar.Field.cachedRouletteMainView
    if tempHud and tempHud:IsHUDReady() then
      roulettePanel = tempHud
    else
      loginfo("[HUDToolBarLogic] GetRouletteMainPanel cachedView=", tostring(tempHud), " IsHUDReady=", tostring(tempHud and tempHud:IsHUDReady()))
    end
  elseif hudLayerController then
    roulettePanel = hudLayerController:GetHudByName("RouletteMain")
  end
  if not roulettePanel then
    loginfo("[HUDToolBarLogic] GetRouletteMainPanel roulettePanel == nil")
  end
  return roulettePanel
end

return HUDToolBarLogic
