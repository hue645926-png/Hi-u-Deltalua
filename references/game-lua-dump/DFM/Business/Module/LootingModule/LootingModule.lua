-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingModule
-- Debug sources: @LootingModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingModule = {}

-- Original source @LootingModule.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnGamePickUpDestroy].<upvalue:log>
LootingModule.OnGamePickUpDestroy = function(...)
  loginfo("[LootingModule]", ...)
end

-- Original source @LootingModule.lua, lines 38-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:Ctor]
LootingModule.Ctor = function(self)
  self._bEnabled = false
end

-- Original source @LootingModule.lua, lines 44-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:Destroy]
LootingModule.Destroy = function(self)
  local field = self.Field
  local waitTimer = field:GetPickupPanelWaitTimer()
  if waitTimer then
    waitTimer:Release()
    field:SetPickupPanelWaitTimer(nil)
  end
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @LootingModule.lua, lines 56-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnInitModule]
LootingModule.OnInitModule = function(self)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlow == EGameFlowStageType.Game and not self._bEnabled then
    self:OnGameFlowChangeEnter(curGameFlow)
  end
  Facade.ProtoManager:AddNtfListener("CSSettlementEmptyNtf", self._OnReceiveSettlementNtf, self)
end

-- Original source @LootingModule.lua, lines 65-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnGameFlowChangeEnter]
LootingModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    logerror("LootingModule:OnGameFlowChangeEnter", gameFlowType)
    if Facade.GameFlowManager:IsInTDMMode() then
      return
    end
    self._bEnabled = true
    LootingEvtLogic.BindLuaEvents()
    LootingEvtLogic.BindSpectateEvents()
    LootingEvtLogic._InitWishItemInfos()
    if ItemOperaTool.IsInTestMap() and InGameController:Get():IsSOLMode() then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GMSetMaxReceiveValue 1 10000000")
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GMSetMaxReceiveValue 0 100000000")
      if not self:GetMainPanel() then
        self:PreCreateUIs()
      end
    end
  end
end

-- Original source @LootingModule.lua, lines 87-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnGameFlowChangeLeave]
LootingModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game or gameFlowType == EGameFlowStageType.GameSettlement then
    logerror("LootingModule:OnGameFlowChangeLeave", gameFlowType)
    self._bEnabled = false
    LootingEvtLogic.ResetField()
    LootingEvtLogic.UnBindLuaEvents()
    LootingEvtLogic.UnBindSpectateEvents()
  end
end

-- Original source @LootingModule.lua, lines 97-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnDestroyModule]
LootingModule.OnDestroyModule = function(self)
  LootingEvtLogic.ResetField()
  LootingEvtLogic.UnBindLuaEvents()
  LootingEvtLogic.UnBindSpectateEvents()
end

-- Original source @LootingModule.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnLoadingLogin2Frontend]
LootingModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  LootingLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @LootingModule.lua, lines 114-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnLoadingGame2Frontend]
LootingModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  LootingLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
  UInventoryDataCenter.Get(GetWorld()):ClearItemInfo()
end

-- Original source @LootingModule.lua, lines 120-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnLoadingFrontend2Game]
LootingModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  LootingLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
  LootingEvtLogic.ResetField()
end

-- Original source @LootingModule.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnToggleLootPanelAction]
LootingModule.OnToggleLootPanelAction = function(self)
  LootingLogic._OnToggleLootPanelAction(LootingConfig.ESOLSelectPanel.Bag)
end

-- Original source @LootingModule.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnToggleLootPanelHealthTab]
LootingModule.OnToggleLootPanelHealthTab = function(self)
  LootingLogic._OnToggleLootPanelAction(LootingConfig.ESOLSelectPanel.Health)
end

-- Original source @LootingModule.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnToggleLootPanelScoreTab]
LootingModule.OnToggleLootPanelScoreTab = function(self)
  LootingLogic._OnToggleLootPanelAction(LootingConfig.ESOLSelectPanel.Score)
end

-- Original source @LootingModule.lua, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnOpenHealthPanel]
LootingModule.OnOpenHealthPanel = function(self)
  LootingLogic._OnOpenHealthPanel()
end

-- Original source @LootingModule.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:PreCreateUIs]
LootingModule.PreCreateUIs = function(self, task, callback)
  LootingLogic.PreCreateUIs(task, callback)
end

-- Original source @LootingModule.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OpenMainPanel]
LootingModule.OpenMainPanel = function(self)
  LootingLogic.OpenBagView()
end

-- Original source @LootingModule.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OpenHealthView]
LootingModule.OpenHealthView = function(self)
  LootingLogic.OpenHealthView()
end

-- Original source @LootingModule.lua, lines 156-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DestroyMainPanel]
LootingModule.DestroyMainPanel = function(self)
  log("DestroyMainPanel")
  local mainPanel = self.Field:GetMainPanel()
  local mainPanelHandle = self.Field:GetMainPanelHandle()
  if isvalid(mainPanel) then
    Facade.UIManager:CloseUI(mainPanel)
    UIReleaseUtil._ProcessReleaseUnbindLuaRefs(mainPanel, mainPanel:GetUISettings())
  elseif isvalid(mainPanelHandle) then
    Facade.UIManager:CloseUIByHandle(mainPanelHandle)
  end
  self.Field:SetMainPanel(nil)
  self.Field:SetMainPanelHandle(nil)
end

-- Original source @LootingModule.lua, lines 170-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OpenScoreBoardView]
LootingModule.OpenScoreBoardView = function(self)
  LootingLogic.OpenScoreBoardView()
end

-- Original source @LootingModule.lua, lines 174-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:StopAllLoots]
LootingModule.StopAllLoots = function(self)
  loginfo("LootingModule:StopAllLoots")
  if LootingMarkItemLogic.IsInMarkSelectionMode() then
    LootingMarkItemLogic.LeaveMarkSelectionMode()
  end
  local lootUIState = self.Field:GetCurrentLootUIState()
  if lootUIState == LootingConfig.ELootUIState.LootPanel then
    Module.CommonWidget:CancelDragDrop()
    LootingLogic.ClosePickupPanel()
  elseif lootUIState == LootingConfig.ELootUIState.LootBag then
    Module.CommonWidget:CancelDragDrop()
    LootingLogic.InternalCloseMainPanel()
  end
  LootingLogic.CloseDetailPanel(true)
end

-- Original source @LootingModule.lua, lines 201-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SwitchFromLoot2BagView]
LootingModule.SwitchFromLoot2BagView = function(self)
  logerror("LootingModule:SwitchFromLoot2BagView")
  local lootState = self.Field:GetCurrentLootUIState()
  if lootState ~= LootingConfig.ELootUIState.LootPanel then
    return false
  end
  LootingAutoLootLogic.StopAutoLoot(LootingConfig.Loc.BreakAutoLoot)
  LootingLogic.ClosePickupPanel(false)
  self.Field:SetCurrentLootUIState(LootingConfig.ELootUIState.LootBag)
  Server.LootingServer:SetCurrentSelectorData()
  if IsHD() then
    local mainPanel = self.Field:GetMainPanel()
    mainPanel:InitPanel()
  else
    local mainPanel = self.Field:GetMainPanel()
    mainPanel:SwitchFromLoot2BagView()
  end
  Server.LootingServer:ServerNotifySwitchFromLoot2BagView()
end

-- Original source @LootingModule.lua, lines 224-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:NotifyLootingBlock]
LootingModule.NotifyLootingBlock = function(self, bSwitchFromLoot2BagView)
  logerror("LootingModule:NotifyLootingBlock", bSwitchFromLoot2BagView)
  if bSwitchFromLoot2BagView then
    self:SwitchFromLoot2BagView()
  else
    self:StopAllLoots()
  end
end

-- Original source @LootingModule.lua, lines 233-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnGamePickUpDestroy]
LootingModule.OnGamePickUpDestroy__L233_246 = function(self, containerGID)
  local currentInteractor = Server.LootingServer:GetCurrentInteractingBox()
  if isvalid(currentInteractor) and currentInteractor.InventoryGID == containerGID then
    log("Trigger SwitchFromLoot2BagView for containerGID=", containerGID)
    Module.Looting:SwitchFromLoot2BagView()
  elseif not isvalid(currentInteractor) then
    local interactorType = Server.LootingServer:GetCurrentInteractorType()
    if interactorType == EGamePickupType.SceneBox or interactorType == EGamePickupType.NearbyDeadBody or interactorType == EGamePickupType.DropContainer then
      log("Trigger SwitchFromLoot2BagView because currentInteractor not valid")
      Module.Looting:SwitchFromLoot2BagView()
    end
  end
end

-- Original source @LootingModule.lua, lines 249-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OpenDetailPanel]
LootingModule.OpenDetailPanel = function(self, refWidget)
  LootingLogic.OpenDetailPanel(refWidget)
end

-- Original source @LootingModule.lua, lines 253-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetAutoLoot]
LootingModule.SetAutoLoot = function(self, bAutoLoot)
  Server.LootingServer:SetAutoSortSpace(bAutoLoot)
end

-- Original source @LootingModule.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetAutoLoot]
LootingModule.GetAutoLoot = function(self)
  return Server.LootingServer:GetAutoSortSpace()
end

-- Original source @LootingModule.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:AutoProcessItem]
LootingModule.AutoProcessItem = function(self, item)
  return LootingOperaLogic.AutoProcessItem(item)
end

-- Original source @LootingModule.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoDiscardItem]
LootingModule.DoDiscardItem = function(self, item)
  return LootingLogic.DiscardOperation(item)
end

-- Original source @LootingModule.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoReqUseItem]
LootingModule.DoReqUseItem = function(self, item)
  return LootingOperaLogic.DoUseItem(item)
end

-- Original source @LootingModule.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoReqUseItemById]
LootingModule.DoReqUseItemById = function(self, itemId)
  return LootingOperaLogic.DoUseItemById(itemId)
end

-- Original source @LootingModule.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoLoadingAmmo]
LootingModule.DoLoadingAmmo = function(self, ammoItem, weaponItem, useItemSource)
  return LootingOperaLogic.DoLoadingAmmo(ammoItem, weaponItem, useItemSource)
end

-- Original source @LootingModule.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoCancelUseItem]
LootingModule.DoCancelUseItem = function(self)
  return LootingOperaLogic.DoCancelUseItem()
end

-- Original source @LootingModule.lua, lines 285-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoEquipWeaponItemById]
LootingModule.DoEquipWeaponItemById = function(self, itemId, toSlotType)
  return LootingLogic.ReqEquipWeaponItemById(itemId, toSlotType)
end

-- Original source @LootingModule.lua, lines 289-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoEquipWeaponItemByGid]
LootingModule.DoEquipWeaponItemByGid = function(self, itemGid)
  return LootingLogic.ReqEquipWeaponItemByGid(itemGid)
end

-- Original source @LootingModule.lua, lines 293-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoReqUnEquipAmmoByGunGid]
LootingModule.DoReqUnEquipAmmoByGunGid = function(self, weaponItem)
  return LootingLogic.ReqUnEquipAmmoByGunGid(weaponItem)
end

-- Original source @LootingModule.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoQuickLootItem]
LootingModule.DoQuickLootItem = function(self, itemData, slotGroup, bRefreshView, bCheckEquipSlot, bShowTip)
  return LootingLogic.QuickLootItem(itemData, slotGroup, bRefreshView, bCheckEquipSlot, bShowTip)
end

-- Original source @LootingModule.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoEquipItem]
LootingModule.DoEquipItem = function(self, item, bAllowReplace, bShowTip)
  return LootingOperaLogic.DoEquipItem(item, bAllowReplace, bShowTip)
end

-- Original source @LootingModule.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoUnEquipItem]
LootingModule.DoUnEquipItem = function(self, item)
  LootingOperaLogic.DoUnEquipItem(item)
end

-- Original source @LootingModule.lua, lines 309-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoCarryItem]
LootingModule.DoCarryItem = function(self, item)
  LootingOperaLogic.DoCarryItem(item)
end

-- Original source @LootingModule.lua, lines 313-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoSplitItem]
LootingModule.DoSplitItem = function(self, item, splitNum)
  return LootingOperaLogic.DoSplitItem(item, splitNum)
end

-- Original source @LootingModule.lua, lines 317-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoReloadWeapon]
LootingModule.DoReloadWeapon = function(self, weaponGid, itemId, itemGid)
  LootingLogic.ReloadWeapon(weaponGid, itemId, itemGid)
end

-- Original source @LootingModule.lua, lines 321-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:DoSelectItem]
LootingModule.DoSelectItem = function(self, selectedView, bForceSelected, bFromDoubleClick)
  LootingInputLogic.SetIVSelected(selectedView, bForceSelected, bFromDoubleClick)
end

-- Original source @LootingModule.lua, lines 325-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CommonBuildDragDropInfoInLooting]
LootingModule.CommonBuildDragDropInfoInLooting = function(self, item, itemPreview)
  return LootingLogic.CommonBuildDragDropInfoInLooting(item, itemPreview)
end

-- Original source @LootingModule.lua, lines 329-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetSafeBoxPreferMarkItem]
LootingModule.GetSafeBoxPreferMarkItem = function(self)
  return self.Field:GetSafeBoxPreferMarkItem()
end

-- Original source @LootingModule.lua, lines 333-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetSafeBoxPreferMarkItem]
LootingModule.SetSafeBoxPreferMarkItem = function(self, bSafeBoxPreferMarkItem)
  self.Field:SetSafeBoxPreferMarkItem(bSafeBoxPreferMarkItem)
end

-- Original source @LootingModule.lua, lines 337-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetSafeBoxPreferHighValueItem]
LootingModule.SetSafeBoxPreferHighValueItem = function(self, bSafeBoxPreferHighValueItem)
  self.Field:SetSafeBoxPreferHighValueItem(bSafeBoxPreferHighValueItem)
end

-- Original source @LootingModule.lua, lines 341-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetSafeBoxPreferHighValueItem]
LootingModule.GetSafeBoxPreferHighValueItem = function(self)
  return self.Field:GetSafeBoxPreferHighValueItem()
end

-- Original source @LootingModule.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetSafeBoxPriceThreshold]
LootingModule.SetSafeBoxPriceThreshold = function(self, safeBoxPriceThreshold)
  self.Field:SetSafeBoxPriceThreshold(safeBoxPriceThreshold)
end

-- Original source @LootingModule.lua, lines 349-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetSafeBoxPriceThreshold]
LootingModule.GetSafeBoxPriceThreshold = function(self)
  return self.Field:GetSafeBoxPriceThreshold()
end

-- Original source @LootingModule.lua, lines 353-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetAutoPickupPriceThreshold]
LootingModule.SetAutoPickupPriceThreshold = function(self, autoPickupPriceThreshold)
  self.Field:SetAutoPickupPriceThreshold(autoPickupPriceThreshold)
end

-- Original source @LootingModule.lua, lines 357-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetAutoPickupPriceThreshold]
LootingModule.GetAutoPickupPriceThreshold = function(self)
  return self.Field:GetAutoPickupPriceThreshold()
end

-- Original source @LootingModule.lua, lines 361-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SaveLootConfig]
LootingModule.SaveLootConfig = function(self)
  self.Field:SaveLootConfig()
end

-- Original source @LootingModule.lua, lines 365-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:NotifyEnterSettlement]
LootingModule.NotifyEnterSettlement = function(self)
  self:StopAllLoots()
end

-- Original source @LootingModule.lua, lines 371-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:ShouldHideWhiteDotForThisBox]
LootingModule.ShouldHideWhiteDotForThisBox = function(self, box)
  return false
end

-- Original source @LootingModule.lua, lines 382-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:ShouldShowInteractorView]
LootingModule.ShouldShowInteractorView = function(self)
  return self.Field:GetCurrentLootUIState() == LootingConfig.ELootUIState.None
end

-- Original source @LootingModule.lua, lines 387-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:IsInLootingView]
LootingModule.IsInLootingView = function(self)
  local lootState = self.Field:GetCurrentLootUIState()
  return lootState == LootingConfig.ELootUIState.LootPanel
end

-- Original source @LootingModule.lua, lines 392-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:IsLootPanelOrBag]
LootingModule.IsLootPanelOrBag = function(self)
  return self.Field:IsLootPanelOrBag()
end

-- Original source @LootingModule.lua, lines 396-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:IsOBLoot]
LootingModule.IsOBLoot = function(self)
  return self.Field:GetCurrentLootUIState() == LootingConfig.ELootUIState.OBLoot
end

-- Original source @LootingModule.lua, lines 400-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetAICharacterNameConfig]
LootingModule.GetAICharacterNameConfig = function(self, aiName)
  return LootingLogic.GetAICharacterNameConfig(aiName)
end

-- Original source @LootingModule.lua, lines 404-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetFirstPickUpTeammateItem]
LootingModule.SetFirstPickUpTeammateItem = function(self, bFirstPickUpTeammateItem)
  self.Field:SetFirstPickUpTeammateItem(bFirstPickUpTeammateItem)
end

-- Original source @LootingModule.lua, lines 408-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:ResetFirstPickUpTeammateItem]
LootingModule.ResetFirstPickUpTeammateItem = function(self)
  if not self.Field:GetFirstPickUpTeammateItem() then
    self.Field:SetFirstPickUpTeammateItem(true)
  end
  loginfo("LootingModule:ResetFirstPickUpTeammateItem(", self.Field:GetFirstPickUpTeammateItem())
end

-- Original source @LootingModule.lua, lines 417-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetFirstPickUpTeammateItem]
LootingModule.GetFirstPickUpTeammateItem = function(self)
  return self.Field:GetFirstPickUpTeammateItem()
end

-- Original source @LootingModule.lua, lines 423-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckItemCanPickup]
LootingModule.CheckItemCanPickup = function(self, pickup)
  if not isvalid(pickup) then
    return false
  end
  local itemInfo = pickup:GetPickupItemInfo()
  local id = UItemIDUtil.ToUint64(itemInfo.ItemId)
  if id <= 0 then
    return true
  end
  if not self.Field.pickupItem then
    self.Field.pickupItem = ItemBase:NewIns(id, itemInfo.ItemCount, itemInfo.ItemGid)
  else
    self.Field.pickupItem:Ctor(tonumber(itemInfo:GetIdName()), 1, itemInfo.ItemGid)
  end
  self.Field.pickupItem:SetRawCppInfo(itemInfo)
  return LootingOperaLogic.CheckItemCanPickup(self.Field.pickupItem)
end

-- Original source @LootingModule.lua, lines 441-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckItemIdCanPickup]
LootingModule.CheckItemIdCanPickup = function(self, id)
  local itemGid = 1
  if not self.Field.pickupItemNoCppInfo then
    self.Field.pickupItemNoCppInfo = ItemBase:NewIns(id, 1, itemGid)
  else
    self.Field.pickupItemNoCppInfo:Ctor(id, 1, itemGid)
  end
  return LootingOperaLogic.CheckItemCanPickup(self.Field.pickupItemNoCppInfo)
end

-- Original source @LootingModule.lua, lines 453-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckItemCanEquipDirectly]
LootingModule.CheckItemCanEquipDirectly = function(self, pickup)
  local itemInfo = pickup:GetPickupItemInfo()
  local id = UItemIDUtil.ToUint64(itemInfo.ItemId)
  local gid = itemInfo.ItemGid
  local num = itemInfo.ItemCount
  local item = ItemBase:New(id, num, gid)
  item:SetRawCppInfo(itemInfo)
  return Server.InventoryServer:GetEquipmentEmptySlot(item) ~= nil
end

-- Original source @LootingModule.lua, lines 465-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetItemSize]
LootingModule.GetItemSize = function(self, pickup)
  local itemInfo = pickup:GetPickupItemInfo()
  local id = UItemIDUtil.ToUint64(itemInfo.ItemId)
  local itemData = ItemConfigTool.GetItemConfigById(id)
  local length = itemData.Length
  local width = itemData.Width
  return length, width
end

-- Original source @LootingModule.lua, lines 475-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:ProcessGuideLogic]
LootingModule.ProcessGuideLogic = function(self, itemViews, bFromPickUp)
  local GuideConfig = Module.Guide.Config
  if bFromPickUp then
    Module.Guide:RemoveGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingDrag)
    Module.Guide:RemoveGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingDoubleClick)
  end
  Module.Guide:RemoveGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingMostValueItem)
  local mostValueItemUI, dragItem, doubleClickItem
  local mostValue = 0
  if 0 < #itemViews then
    mostValueItemUI = itemViews[1]
  end
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(GuideConfig.NewPlayerGuideSpecItem.lootingItemList)
  for _, itemView in ipairs(itemViews) do
    local item = itemView.item
    local realPrice = item:GetSingleSellPrice()
    log("ProcessGuideLogic", item.name, realPrice)
    if mostValue < realPrice then
      mostValueItemUI = itemView
      mostValue = realPrice
    end
    if bFromPickUp and specGuideItemInfo then
      if tostring(item.id) == specGuideItemInfo[1] then
        Module.Guide:AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingDrag, itemView)
      elseif tostring(item.id) == specGuideItemInfo[2] then
        Module.Guide:AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingDoubleClick, itemView)
      elseif tostring(item.id) == specGuideItemInfo[3] then
        Module.Guide:AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingAI, itemView)
      end
    end
  end
  Module.Guide:AddGuideWidgetProxy(GuideConfig.EGuideProxyWidget.guideProxyLootingMostValueItem, mostValueItemUI)
end

-- Original source @LootingModule.lua, lines 512-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:NotifyItemDropPassively]
LootingModule.NotifyItemDropPassively = function(self, itemid)
  local itemCfg = ItemConfigTool.GetItemConfigById(itemid)
  if itemCfg then
    local tip = string.format(LootingConfig.Loc.LootingDropItemSuccess, itemCfg.Name)
    Module.CommonTips:ShowSimpleTip(tip)
  end
end

-- Original source @LootingModule.lua, lines 520-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:_OnReceiveSettlementNtf]
LootingModule.OnReceiveSettlementNtf = function(self)
  self:ResetFirstPickUpTeammateItem()
  loginfo("LootingModule:_OnReceiveSettlementNtf", self.Field:GetFirstPickUpTeammateItem())
end

-- Original source @LootingModule.lua, lines 526-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetCurrentInteractingSlot]
LootingModule.GetCurrentInteractingSlot = function(self, item)
  return LootingOperaLogic.GetCurrentInteractingSlot(item)
end

-- Original source @LootingModule.lua, lines 531-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckItemMarkedByLooting]
LootingModule.CheckItemMarkedByLooting = function(self, item)
  return LootingMarkItemLogic.CheckItemMarked(item.gid)
end

-- Original source @LootingModule.lua, lines 536-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:ToggleItemMarkedByLooting]
LootingModule.ToggleItemMarkedByLooting = function(self, item)
  local gid = item.gid
  if LootingMarkItemLogic.CheckItemMarkedByPlayer(gid) then
    LootingMarkItemLogic.CancelMarkItem()
  else
    LootingMarkItemLogic.MarkItem(item)
  end
end

-- Original source @LootingModule.lua, lines 545-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckItemMarkable]
LootingModule.CheckItemMarkable = function(self, item)
  return LootingMarkItemLogic.CheckItemMarkable(item)
end

-- Original source @LootingModule.lua, lines 549-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:IsInMarkSelectionMode]
LootingModule.IsInMarkSelectionMode = function(self)
  return LootingMarkItemLogic.IsInMarkSelectionMode()
end

-- Original source @LootingModule.lua, lines 553-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:PlayerSelectMarkItem]
LootingModule.PlayerSelectMarkItem = function(self, item)
  LootingMarkItemLogic.PlayerSelectMarkItem(item)
end

-- Original source @LootingModule.lua, lines 557-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:Play_LootItemSearchStart]
LootingModule.Play_LootItemSearchStart = function(self)
  LootingAudioLogic.Play_LootItemSearchStart()
end

-- Original source @LootingModule.lua, lines 561-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:Play_LootItemSearchStop]
LootingModule.Play_LootItemSearchStop = function(self)
  LootingAudioLogic.Play_LootItemSearchStop()
end

-- Original source @LootingModule.lua, lines 565-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:Play_LootItemShow]
LootingModule.Play_LootItemShow = function(self, quality)
  LootingAudioLogic.Play_LootItemShow(quality)
end

-- Original source @LootingModule.lua, lines 569-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetMainPanel]
LootingModule.GetMainPanel = function(self)
  if IsHD() then
    local mainPanel = self.Field:GetMainPanel()
    return mainPanel
  else
    local mainPanel = self.Field:GetMainPanel()
    return mainPanel
  end
end

-- Original source @LootingModule.lua, lines 580-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetItemAvailableCarrySlot]
LootingModule.GetItemAvailableCarrySlot = function(self, itemGidStr, slotGroup)
  local itemGid = ULuautils.GetUInt64StrToInt64(itemGidStr)
  local item = Server.InventoryServer:GetItemByGid(itemGid, slotGroup)
  local slotTypeList = {}
  if item then
    local _, allAvailableSlots = ItemOperaTool.GetItemAvaiableCarrySlot(item, slotGroup)
    for _, slot in ipairs(allAvailableSlots) do
      table.insert(slotTypeList, slot.SlotType)
    end
  end
  return table.concat(slotTypeList, " ")
end

-- Original source @LootingModule.lua, lines 593-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetOnCloseSimpleBtnListPanelCallback]
LootingModule.SetOnCloseSimpleBtnListPanelCallback = function(self, callback)
  self.Field.onCloseSimpleBtnListPanelCallback = callback
end

-- Original source @LootingModule.lua, lines 597-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CloseItemDetailForLootPanel]
LootingModule.CloseItemDetailForLootPanel = function(self)
  LootingLogic.CloseItemDetailForLootPanel()
end

-- Original source @LootingModule.lua, lines 601-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:ScrollToItemSlot]
LootingModule.ScrollToItemSlot = function(self, slotType, slotGroup)
  self.Config.Events.evtScrollToItemSlot:Invoke(slotType, slotGroup)
end

-- Original source @LootingModule.lua, lines 605-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckDeadbodyShouldBehaveAsPlayer]
LootingModule.CheckDeadbodyShouldBehaveAsPlayer = function(self)
  if Server.LootingServer:GetCurrentInteractorType() == EGamePickupType.NearbyDeadBody then
    local interactor = Server.LootingServer:GetCurrentInteractingBox()
    if interactor and interactor.ShouldBehaveAsPlayer then
      return interactor:ShouldBehaveAsPlayer()
    end
  end
  return false
end

-- Original source @LootingModule.lua, lines 615-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckDeadbodyShouldHaveArchiveContainer]
LootingModule.CheckDeadbodyShouldHaveArchiveContainer = function(self)
  if Server.LootingServer:GetCurrentInteractorType() == EGamePickupType.NearbyDeadBody then
    local interactor = Server.LootingServer:GetCurrentInteractingBox()
    if interactor and interactor.ShouldHaveArchiveContainer then
      return interactor:ShouldHaveArchiveContainer()
    end
  end
  return false
end

-- Original source @LootingModule.lua, lines 625-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetScrollConfig]
LootingModule.SetScrollConfig = function(self, acceleration, minSpeed, maxSpeed)
  if VersionUtil.IsShipping() then
    return
  end
  loginfo("LootingModule:SetScrollConfig", acceleration, minSpeed, maxSpeed)
  self.Config.SCROLL_ACCELERATION = acceleration
  self.Config.SCROLL_MIN_SPEED = minSpeed
  self.Config.SCROLL_MAX_SPEED = maxSpeed
  self.Config.Events.evtScrollConfigChanged:Invoke()
end

-- Original source @LootingModule.lua, lines 636-638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetOpenBagTime]
LootingModule.GetOpenBagTime = function(self)
  return self.Field.openBagTime
end

-- Original source @LootingModule.lua, lines 641-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetDisableScrollSearchedItemState]
LootingModule.SetDisableScrollSearchedItemState = function(self, newState)
  self.Field.bDisableScrollSearchedItem = newState
  if newState then
    self:SetHasScrollToSearchedItem(true)
  end
end

-- Original source @LootingModule.lua, lines 648-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetDisableScrollSearchedItem]
LootingModule.GetDisableScrollSearchedItem = function(self)
  return self.Field.bDisableScrollSearchedItem
end

-- Original source @LootingModule.lua, lines 652-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetHasScrollToSearchedItem]
LootingModule.SetHasScrollToSearchedItem = function(self, bHasScrollToSearchedItem)
  self.Field.bHasScrollToSearchedItem = bHasScrollToSearchedItem
end

-- Original source @LootingModule.lua, lines 656-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:HasScrollToSearchedItem]
LootingModule.HasScrollToSearchedItem = function(self)
  return self.Field.bHasScrollToSearchedItem
end

-- Original source @LootingModule.lua, lines 660-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckItemValid]
LootingModule.CheckItemValid = function(self, itemGid)
  local item = Server.LootingServer:GetItemDataByGid(itemGid)
  if not item or not item.InSlot then
    return false
  end
  if not item.InSlot:HasItem(item) then
    return false
  end
  return true
end

-- Original source @LootingModule.lua, lines 671-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:HasEnoughSpaceToAddAmmo]
LootingModule.HasEnoughSpaceToAddAmmo = function(self, ItemID)
  for _, slotType in ipairs({
    ESlotType.ChestHangingContainer,
    ESlotType.Pocket,
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer
  }) do
    local slot = Server.InventoryServer:GetSlot(slotType)
    if slot then
      local item = ItemBase:NewIns(ItemID, 1)
      if slot:TryFindLocationForItem(item) then
        return true
      end
      for _, item in ipairs(slot:GetItems_RefConst()) do
        if ItemBaseTool.CheckItemCanCombine(item, item) then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @LootingModule.lua, lines 689-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:InspectHighValueItem]
LootingModule.InspectHighValueItem = function(self, item, bSpecial, bInspectFootball, bPlayPoker)
  bSpecial = setdefault(bSpecial, false)
  bInspectFootball = setdefault(bInspectFootball, false)
  bPlayPoker = setdefault(bPlayPoker, false)
  local lootUIState = self.Field:GetCurrentLootUIState()
  if item then
    if item.InSlot then
      if item.InSlot:GetSlotGroup() == Server.LootingServer:GetSelfSlotGroup() then
        if lootUIState ~= LootingConfig.ELootUIState.None then
          Server.LootingServer.highValueItemGid = item.gid
          Server.LootingServer.bSpecialInspect = bSpecial
          Server.LootingServer.bInspectFootball = bInspectFootball
          Server.LootingServer.bPlayPoker = bPlayPoker
          trycall(self.StopAllLoots, self)
          Server.LootingServer.highValueItemGid = 0
          Server.LootingServer.bSpecialInspect = false
          Server.LootingServer.bInspectFootball = false
          Server.LootingServer.bPlayPoker = false
        else
          loginfo("LootingModule:InspectHighValueItem blocked", item.name, item.gid, "lootUIState ==", lootUIState)
        end
      else
        loginfo("LootingModule:InspectHighValueItem blocked", item.name, item.gid, "item.InSlot:GetSlotGroup() ==", item.InSlot:GetSlotGroup())
      end
    else
      loginfo("LootingModule:InspectHighValueItem blocked", item.name, item.gid, "item.InSlot == nil")
    end
  else
    loginfo("LootingModule:InspectHighValueItem blocked item == nil")
  end
end

-- Original source @LootingModule.lua, lines 721-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:ShowItemConsumeAllTip]
LootingModule.ShowItemConsumeAllTip = function(self, itemId)
  if ItemHelperTool.GetMainTypeById(itemId) == EItemType.CollectableItem and ItemHelperTool.GetSubTypeById(itemId) == ECollectableType.Key then
    local itemName = ItemConfigTool.GetItemName(itemId)
    if itemName ~= "" then
      Timer.DelayCall(2, function()
        Module.CommonTips:ShowSimpleTip(string.format(LootingConfig.Loc.KeyConsumeAllTip, itemName), 3)
      end)
    end
  end
end

-- Original source @LootingModule.lua, lines 732-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnNotifyLootingState]
LootingModule.OnNotifyLootingState = function(self, cmdGid, lootingState)
  Server.LootingServer:OnNotifyLootingState(cmdGid, lootingState)
end

-- Original source @LootingModule.lua, lines 736-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OnContainerLootingPlayersChange]
LootingModule.OnContainerLootingPlayersChange = function(self, container)
  if container == Server.LootingServer:GetCurrentInteractingBox() then
    self.Config.Events.evtContainerLootingPlayerChange:Invoke()
  end
end

-- Original source @LootingModule.lua, lines 742-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetLootingTeammates]
LootingModule.GetLootingTeammates = function(self)
  local container = Server.LootingServer:GetCurrentInteractingBox()
  if isinvalid(container) then
    return
  end
  local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
  local teammateUinToIndex = {}
  if isvalid(playerState) then
    local memberInfoList = playerState.MemberInfoList
    for _, memberInfo in ipairs(memberInfoList) do
      if memberInfo.PlayerUin ~= playerState.Uin then
        teammateUinToIndex[memberInfo.PlayerUin] = memberInfo.InnerTeamIndex
      end
    end
  end
  local lootingTeammates = {}
  for _, playerUin in pairs(container:GetCurrentLootingPlayers()) do
    local teamInnerIndex = teammateUinToIndex[playerUin]
    if teamInnerIndex ~= nil and 0 <= teamInnerIndex then
      lootingTeammates[teamInnerIndex + 1] = true
    end
  end
  return lootingTeammates
end

-- Original source @LootingModule.lua, lines 767-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:CheckSafeBoxFirstByItemId]
LootingModule.CheckSafeBoxFirstByItemId = function(self, itemId, itemNum)
  return LootingOperaLogic.CheckSafeBoxFirstByItemId(itemId, itemNum) or false
end

-- Original source @LootingModule.lua, lines 771-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetPlayerGainValue]
LootingModule.GetPlayerGainValue = function(self)
  return LootingLogic.GetPlayerGainValue()
end

-- Original source @LootingModule.lua, lines 776-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetShopDynamicGuidePrice]
LootingModule.GetShopDynamicGuidePrice = function(self, itemId, dur)
  return Server.ShopServer:GetShopDynamicGuidePrice(itemId, dur)
end

-- Original source @LootingModule.lua, lines 780-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetShopDynamicGuidePriceByGid]
LootingModule.GetShopDynamicGuidePriceByGid = function(self, itemGId)
  local itemBase = Server.LootingServer:GetItemDataByGid(itemGId)
  if itemBase then
    return itemBase:GetTotalSellPrice()
  end
  return 0
end

-- Original source @LootingModule.lua, lines 788-797.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetSlotAllItemTotalPrice]
LootingModule.GetSlotAllItemTotalPrice = function(self, slotType)
  local totalPrice = 0
  local slot = Server.InventoryServer:GetSlot(slotType)
  if slot then
    for _, item in ipairs(slot:GetItems_RefConst()) do
      totalPrice = totalPrice + item:GetTotalSellPrice()
    end
  end
  return totalPrice
end

-- Original source @LootingModule.lua, lines 799-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:IsCreatingUIForCollectionRoom]
LootingModule.IsCreatingUIForCollectionRoom = function(self)
  return self.Field.bIsCreatingUIForCollectionRoom
end

-- Original source @LootingModule.lua, lines 803-805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:PlayDropAudio]
LootingModule.PlayDropAudio = function(self, itemID)
  LootingAudioLogic.PlayDropAudio(itemID)
end

-- Original source @LootingModule.lua, lines 807-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:OpenItemSplitPanel]
LootingModule.OpenItemSplitPanel = function(self, item, parentWidget)
  return LootingLogic.OpenItemSplitPanel(item, parentWidget)
end

-- Original source @LootingModule.lua, lines 811-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetMainPanelHandle]
LootingModule.GetMainPanelHandle = function(self)
  return self.Field:GetMainPanelHandle()
end

-- Original source @LootingModule.lua, lines 815-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:BindEvents]
LootingModule.BindEvents = function(self, bBind)
  if bBind then
    LootingEvtLogic.BindLuaEvents()
  else
    LootingEvtLogic.UnBindLuaEvents()
  end
end

-- Original source @LootingModule.lua, lines 823-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:BindSpectateEvents]
LootingModule.BindSpectateEvents = function(self, bBind)
  if bBind then
    LootingEvtLogic.BindSpectateEvents()
  else
    LootingEvtLogic.UnBindSpectateEvents()
  end
end

-- Original source @LootingModule.lua, lines 831-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:HasShowForbiddenToCarryOut]
LootingModule.HasShowForbiddenToCarryOut = function(self, itemGid)
  return self.Field.hasShowForbiddenToCarryOut[itemGid]
end

-- Original source @LootingModule.lua, lines 835-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:MarkShowForbiddenToCarryOut]
LootingModule.MarkShowForbiddenToCarryOut = function(self, itemGid)
  self.Field.hasShowForbiddenToCarryOut[itemGid] = true
end

-- Original source @LootingModule.lua, lines 839-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetCachedSafeBoxSkinID]
LootingModule.GetCachedSafeBoxSkinID = function(self)
  return self.Field.safeBoxSkinID
end

-- Original source @LootingModule.lua, lines 843-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:SetCachedSafeBoxSkinID]
LootingModule.SetCachedSafeBoxSkinID = function(self, safeBoxSkinID)
  self.Field.safeBoxSkinID = safeBoxSkinID
end

-- Original source @LootingModule.lua, lines 847-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:GetSafeBoxSkinID]
LootingModule.GetSafeBoxSkinID = function(self)
  return LootingLogic.GetSafeBoxSkinID()
end

-- Original source @LootingModule.lua, lines 851-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:StartAutoLoot]
LootingModule.StartAutoLoot = function(self)
  LootingAutoLootLogic.StartAutoLoot()
end

-- Original source @LootingModule.lua, lines 855-857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:StopAutoLoot]
LootingModule.StopAutoLoot = function(self)
  LootingAutoLootLogic.StopAutoLoot(LootingConfig.Loc.BreakAutoLoot)
end

-- Original source @LootingModule.lua, lines 859-861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:IsInAutoLootState]
LootingModule.IsInAutoLootState = function(self)
  return self.Field.bInAutoLootState
end

-- Original source @LootingModule.lua, lines 863-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:HasItemToAutoLoot]
LootingModule.HasItemToAutoLoot = function(self)
  return LootingAutoLootLogic.HasItemToAutoLoot()
end

-- Original source @LootingModule.lua, lines 867-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:NotifyAchieveAdapterLimit]
LootingModule.NotifyAchieveAdapterLimit = function(self, DestroyNum)
  Module.CommonTips:ShowSimpleTip(self.Config.Loc.AchieveAdapterLimit)
end

-- Original source @LootingModule.lua, lines 871-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:TemporarilyForbidPickup]
LootingModule.TemporarilyForbidPickup = function(self, delayTime)
  self.Field.allowPickupTime = TimeUtil.GetCurrentTimeMillis() + delayTime
end

-- Original source @LootingModule.lua, lines 875-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingModule][string:PreloadSOLSubUIs]
LootingModule.PreloadSOLSubUIs = function(self)
  Timer.DelayCall(0, function()
    logerror("LootingModule:PreloadSOLSubUIs")
    local subUIDynamicList = {
      UIName2ID.IVSearchAnimComponent,
      UIName2ID.IVMaskLockComponent,
      UIName2ID.ItemViewUseAnim,
      UIName2ID.IVPutInSafeboxComponent,
      UIName2ID.IVItemMarkComponent
    }
    Facade.UIManager:UpdateDynamicSubUIIdListById(UIName2ID.IVWarehouseTemplate, subUIDynamicList)
  end)
end

return LootingModule
