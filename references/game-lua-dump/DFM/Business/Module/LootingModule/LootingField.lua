-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingField
-- Debug sources: @LootingField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingField = {}

-- Original source @LootingField.lua, lines 35-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:Ctor]
LootingField.Ctor = function(self)
  self._bAutoLoot = false
  self._mainPanel = nil
  self._pickupPanel = nil
  self._currentLootUIState = LootingConfig.ELootUIState.None
  self._lootSearchHudHandle = nil
  self._lootSearchHud = nil
  self._curSearchingBox = nil
  self._curSearchInfo = nil
  self._itemDetailPanelHandle = nil
  self._bSafeBoxPreferHighValueItem = true
  self._bSafeBoxPreferMarkItem = true
  self._safeBoxPriceThreshold = DFMGlobalConst.GetDepositConstNumber("SafeBoxPriceThreshold", LootingField.DEFAULT_SAFEBOX_PRICE_THRESHOLD)
  self._autoPickupPriceThreshold = LootingField.DEFAULT_AUTO_PICKUP_PRICE_THRESHOLD
  self._armorThreshold = 0.1
  self._bManageVehicleItems = false
  self._lootedInteractors = {}
  self.searchItemStack = {}
  self.searchItemWaiting = {}
  self.simpleBtnListPanelItem = nil
  self.onCloseSimpleBtnListPanelCallback = nil
  self.transferItemBtnListPanleItem = nil
  self.bHasScrollToSearchedItem = false
  self.itemScrollCmd = setmetatable({}, weakmeta)
  self.openBagTime = 0
  self.reqUnEquipAmmoTime = 0
  self.bDisableScrollSearchedItem = false
  self.bOBIsActivelyOpenBag = false
  self.pickupItem = nil
  self.pickupItemNoCppInfo = nil
  self.gid2LastPickupTime = {}
  self.bIsCreatingUIForCollectionRoom = false
  self:InitBaseConfig()
  self:InitTabConfig()
  self.bHasEverSwim = false
  self.hasShowForbiddenToCarryOut = {}
  self.safeBoxSkinID = 0
  self.bInAutoLootState = false
  self.bHasFullUpdateOBData = false
  self.bNeedRecoverSpectateUI = false
  self.bHasMoveToNewPlayer = false
  self.allowPickupTime = nil
  self.bIsPreCreatingUI = false
end

-- Original source @LootingField.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:UpdateOBLootState]
LootingField.UpdateOBLootState = function(self, playerUin, bIsOpenBag, lootObj)
  self.obLootState = {
    playerUin,
    bIsOpenBag,
    lootObj
  }
end

-- Original source @LootingField.lua, lines 112-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:InitTabConfig]
LootingField.InitTabConfig = function(self)
  self._mainTabNum = 2
end

-- Original source @LootingField.lua, lines 116-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:InitBaseConfig]
LootingField.InitBaseConfig = function(self)
  self._bSafeBoxPreferHighValueItem = Facade.ConfigManager:GetUserBoolean(LootingField.CONFIG_KEY_PREFER_HIGH_VALUE_ITEM, true)
  self._bSafeBoxPreferMarkItem = Facade.ConfigManager:GetUserBoolean(LootingField.CONFIG_KEY_PREFER_MARK_ITEM, true)
  self._safeBoxPriceThreshold = Facade.ConfigManager:GetUserInt(LootingField.CONFIG_KEY_PRICE_THRESHOLD, self._safeBoxPriceThreshold)
end

-- Original source @LootingField.lua, lines 122-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SaveLootConfig]
LootingField.SaveLootConfig = function(self)
  Facade.ConfigManager:SetUserBoolean(LootingField.CONFIG_KEY_PREFER_HIGH_VALUE_ITEM, self._bSafeBoxPreferHighValueItem)
  Facade.ConfigManager:SetUserBoolean(LootingField.CONFIG_KEY_PREFER_MARK_ITEM, self._bSafeBoxPreferMarkItem)
  Facade.ConfigManager:SetUserInt(LootingField.CONFIG_KEY_PRICE_THRESHOLD, self._safeBoxPriceThreshold)
end

-- Original source @LootingField.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetAutoLoot]
LootingField.SetAutoLoot = function(self, bAutoLoot)
  self._bAutoLoot = bAutoLoot
end

-- Original source @LootingField.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetAutoLoot]
LootingField.GetAutoLoot = function(self, bAutoLoot)
  return self._bAutoLoot
end

-- Original source @LootingField.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetMainPanel]
LootingField.GetMainPanel = function(self)
  return self._mainPanel
end

-- Original source @LootingField.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetMainPanel]
LootingField.SetMainPanel = function(self, mainPanel)
  self._mainPanel = mainPanel
end

-- Original source @LootingField.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetMainPanelHandle]
LootingField.GetMainPanelHandle = function(self)
  return self._mainPanelHandle
end

-- Original source @LootingField.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetMainPanelHandle]
LootingField.SetMainPanelHandle = function(self, mainPanelHandle)
  self._mainPanelHandle = mainPanelHandle
end

-- Original source @LootingField.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetPickupPanelWaitTimer]
LootingField.GetPickupPanelWaitTimer = function(self)
  return self._pickupPanelWaitTimer
end

-- Original source @LootingField.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetPickupPanelWaitTimer]
LootingField.SetPickupPanelWaitTimer = function(self, pickupPanelWaitTimer)
  self._pickupPanelWaitTimer = pickupPanelWaitTimer
end

-- Original source @LootingField.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetCurSelectedItem]
LootingField.GetCurSelectedItem = function(self)
  return self._curSelectedItem
end

-- Original source @LootingField.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetCurSelectedItem]
LootingField.SetCurSelectedItem = function(self, curSelectedItem)
  self._curSelectedItem = curSelectedItem
end

-- Original source @LootingField.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetlootSearchHudHandle]
LootingField.GetlootSearchHudHandle = function(self)
  return self._lootSearchHudHandle
end

-- Original source @LootingField.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetlootSearchHudHandle]
LootingField.SetlootSearchHudHandle = function(self, lootSearchHudHandle)
  self._lootSearchHudHandle = lootSearchHudHandle
end

-- Original source @LootingField.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetCurSearchingBox]
LootingField.GetCurSearchingBox = function(self)
  return self._curSearchingBox
end

-- Original source @LootingField.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetCurSearchingBox]
LootingField.SetCurSearchingBox = function(self, curSearchingBox)
  self._curSearchingBox = curSearchingBox
end

-- Original source @LootingField.lua, lines 180-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetCurSearchInfo]
LootingField.GetCurSearchInfo = function(self)
  return self._curSearchInfo
end

-- Original source @LootingField.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetCurSearchInfo]
LootingField.SetCurSearchInfo = function(self, curSearchInfo)
  self._curSearchInfo = curSearchInfo
end

-- Original source @LootingField.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetItemDetailPanelHandle]
LootingField.GetItemDetailPanelHandle = function(self)
  return self._itemDetailPanelHandle
end

-- Original source @LootingField.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetItemDetailPanelHandle]
LootingField.SetItemDetailPanelHandle = function(self, itemDetailPanelHandle)
  self._itemDetailPanelHandle = itemDetailPanelHandle
end

-- Original source @LootingField.lua, lines 195-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetItemDetailPanel]
LootingField.GetItemDetailPanel = function(self)
  if self._itemDetailPanelHandle then
    return self._itemDetailPanelHandle:GetUIIns()
  end
  return nil
end

-- Original source @LootingField.lua, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetSafeBoxPreferHighValueItem]
LootingField.GetSafeBoxPreferHighValueItem = function(self)
  return self._bSafeBoxPreferHighValueItem
end

-- Original source @LootingField.lua, lines 206-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetSafeBoxPreferHighValueItem]
LootingField.SetSafeBoxPreferHighValueItem = function(self, bSafeBoxPreferHighValueItem)
  self._bSafeBoxPreferHighValueItem = bSafeBoxPreferHighValueItem
  Facade.ConfigManager:SetUserBoolean(LootingField.CONFIG_KEY_PREFER_HIGH_VALUE_ITEM, self._bSafeBoxPreferHighValueItem)
end

-- Original source @LootingField.lua, lines 211-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetSafeBoxPreferMarkItem]
LootingField.GetSafeBoxPreferMarkItem = function(self)
  return self._bSafeBoxPreferMarkItem
end

-- Original source @LootingField.lua, lines 214-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetSafeBoxPreferMarkItem]
LootingField.SetSafeBoxPreferMarkItem = function(self, bSafeBoxPreferMarkItem)
  self._bSafeBoxPreferMarkItem = bSafeBoxPreferMarkItem
  Facade.ConfigManager:SetUserBoolean(LootingField.CONFIG_KEY_PREFER_MARK_ITEM, self._bSafeBoxPreferMarkItem)
end

-- Original source @LootingField.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetSafeBoxPriceThreshold]
LootingField.GetSafeBoxPriceThreshold = function(self)
  return self._safeBoxPriceThreshold
end

-- Original source @LootingField.lua, lines 222-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetSafeBoxPriceThreshold]
LootingField.SetSafeBoxPriceThreshold = function(self, safeBoxPriceThreshold)
  self._safeBoxPriceThreshold = safeBoxPriceThreshold
  Facade.ConfigManager:SetUserInt(LootingField.CONFIG_KEY_PRICE_THRESHOLD, self._safeBoxPriceThreshold)
end

-- Original source @LootingField.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetAutoPickupPriceThreshold]
LootingField.GetAutoPickupPriceThreshold = function(self)
  return self._autoPickupPriceThreshold
end

-- Original source @LootingField.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetAutoPickupPriceThreshold]
LootingField.SetAutoPickupPriceThreshold = function(self, autoPickupPriceThreshold)
  self._autoPickupPriceThreshold = autoPickupPriceThreshold
end

-- Original source @LootingField.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetArmorThreshold]
LootingField.GetArmorThreshold = function(self)
  return self._armorThreshold
end

-- Original source @LootingField.lua, lines 237-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetDurabilityThreshold]
LootingField.SetDurabilityThreshold = function(self, durabilityThreshold)
  self._armorThreshold = durabilityThreshold
end

-- Original source @LootingField.lua, lines 241-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetItemDetailForLootHandle]
LootingField.GetItemDetailForLootHandle = function(self)
  if self._itemDetailForLootHandle then
    return self._itemDetailForLootHandle:GetUIIns()
  end
  return nil
end

-- Original source @LootingField.lua, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetItemDetailForLootHandle]
LootingField.SetItemDetailForLootHandle = function(self, Handle)
  self._itemDetailForLootHandle = Handle
end

-- Original source @LootingField.lua, lines 252-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetItemDetailForLootPanel]
LootingField.GetItemDetailForLootPanel = function(self)
  return self._itemDetailForLootPanel
end

-- Original source @LootingField.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetItemDetailForLootPanel]
LootingField.SetItemDetailForLootPanel = function(self, Panel)
  self._itemDetailForLootPanel = Panel
end

-- Original source @LootingField.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:IsLootPanelOrBag]
LootingField.IsLootPanelOrBag = function(self)
  return self._currentLootUIState == LootingConfig.ELootUIState.LootBag or self._currentLootUIState == LootingConfig.ELootUIState.LootPanel
end

-- Original source @LootingField.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetCurrentLootUIState]
LootingField.GetCurrentLootUIState = function(self)
  return self._currentLootUIState
end

-- Original source @LootingField.lua, lines 267-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetCurrentLootUIState]
LootingField.SetCurrentLootUIState = function(self, currentLootState)
  logerror("LootingField:SetCurrentLootUIState", enum2string(LootingConfig.ELootUIState, currentLootState))
  self._currentLootUIState = currentLootState
  if Facade.GameFlowManager:IsInOBMode() then
    return
  end
  Server.LootingServer:SetPlayerLootingState(LootingField.LootingStateMapping[currentLootState])
end

-- Original source @LootingField.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetIsManageVehicleItems]
LootingField.GetIsManageVehicleItems = function(self)
  return self._bManageVehicleItems
end

-- Original source @LootingField.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetIsManageVehicleItems]
LootingField.SetIsManageVehicleItems = function(self, bManageVehicleItems)
  self._bManageVehicleItems = bManageVehicleItems
end

-- Original source @LootingField.lua, lines 285-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetLootedInteractors]
LootingField.GetLootedInteractors = function(self)
  return self._lootedInteractors
end

-- Original source @LootingField.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetLootedInteractors]
LootingField.SetLootedInteractors = function(self, lootedInteractors)
  self._lootedInteractors = lootedInteractors
end

-- Original source @LootingField.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:CheckInteractorHasLooted]
LootingField.CheckInteractorHasLooted = function(self, interactorUin)
  return self._lootedInteractors[interactorUin] or false
end

-- Original source @LootingField.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:MarkInteractorHasLooted]
LootingField.MarkInteractorHasLooted = function(self, interactorUin)
  self._lootedInteractors[interactorUin] = true
end

-- Original source @LootingField.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:SetFirstPickUpTeammateItem]
LootingField.SetFirstPickUpTeammateItem = function(self, bFirstPickUpTeammateItem)
  Facade.ConfigManager:SetUserBoolean(LootingField.CONFIG_KEY_FIRST_PICK_UP_TEAMMATE_ITEM, bFirstPickUpTeammateItem)
end

-- Original source @LootingField.lua, lines 303-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetFirstPickUpTeammateItem]
LootingField.GetFirstPickUpTeammateItem = function(self)
  return Facade.ConfigManager:GetUserBoolean(LootingField.CONFIG_KEY_FIRST_PICK_UP_TEAMMATE_ITEM, true)
end

-- Original source @LootingField.lua, lines 307-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:NeedSearchItems]
LootingField.NeedSearchItems = function(self)
  return #self.searchItemStack > 0
end

-- Original source @LootingField.lua, lines 311-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:PopSearchItems]
LootingField.PopSearchItems = function(self)
  local num = #self.searchItemStack
  if 0 < num then
    local value = self.searchItemStack[num]
    self.searchItemStack[num] = nil
    return value[1], value[2], value[3]
  end
  return nil
end

-- Original source @LootingField.lua, lines 323-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetOneSearchItem]
LootingField.GetOneSearchItem = function(self)
  local num = #self.searchItemStack
  if 0 < num then
    local value = self.searchItemStack[num]
    return value[1], value[2], value[3]
  end
  return nil
end

-- Original source @LootingField.lua, lines 333-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:PushSearchItems]
LootingField.PushSearchItems = function(self, itemGid, startTS, finishTS)
  table.insert(self.searchItemStack, 1, {
    itemGid,
    startTS,
    finishTS
  })
end

-- Original source @LootingField.lua, lines 337-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:ClearSeachItems]
LootingField.ClearSeachItems = function(self)
  self.searchItemStack = {}
end

-- Original source @LootingField.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:AddSearchItemWaiting]
LootingField.AddSearchItemWaiting = function(self, gid)
  self.searchItemWaiting[gid] = true
end

-- Original source @LootingField.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:CheckSearchItemWaiting]
LootingField.CheckSearchItemWaiting = function(self, gid)
  return self.searchItemWaiting[gid] == true
end

-- Original source @LootingField.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:ClearSearchItemWaiting]
LootingField.ClearSearchItemWaiting = function(self)
  self.searchItemWaiting = {}
end

-- Original source @LootingField.lua, lines 353-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingField][string:GetMainTabNum]
LootingField.GetMainTabNum = function(self)
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if gameState ~= nil and gameState.DFMGamePlayerSubMode == EDFMGamePlaySubMode.GamePlaySubMode_Arena then
    self._mainTabNum = 3
  else
    self._mainTabNum = 2
  end
  return self._mainTabNum
end

return LootingField
