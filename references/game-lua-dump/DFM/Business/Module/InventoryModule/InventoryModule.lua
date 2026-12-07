-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.InventoryModule
-- Debug sources: @InventoryModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryModule = {}

-- Original source @InventoryModule.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:Ctor]
InventoryModule.Ctor = function(self)
end

-- Original source @InventoryModule.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OnInitModule]
InventoryModule.OnInitModule = function(self)
  self:InitBaseItemSize()
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized_V4, self)
end

-- Original source @InventoryModule.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OnDestroyModule]
InventoryModule.OnDestroyModule = function(self)
  ULuaSubsystem.Get().OnNotifyLuaResolutionResized:Remove(self._OnNotifyResolutionResized_V4, self)
end

-- Original source @InventoryModule.lua, lines 46-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OnGameFlowChangeEnter]
InventoryModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.ModeHall or gameFlowType == EGameFlowStageType.Lobby then
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    InventoryEvtLogic.AddBlackSiteListeners()
  end
  local bDebugPreCreate = false
  if bDebugPreCreate and Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    self:ShowMainPanel(nil, nil, nil, true)
  end
  self.Field.singleClickEquipTargetItem = nil
  self.Field.bSingleClickEquipOrReplace = true
end

-- Original source @InventoryModule.lua, lines 66-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OnGameFlowChangeLeave]
InventoryModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.ModeHall or gameFlowType == EGameFlowStageType.Lobby then
    self:RemoveAllLuaEvent()
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    InventoryEvtLogic.RemoveBlackSiteListeners()
  end
end

-- Original source @InventoryModule.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OnLoadingLogin2Frontend]
InventoryModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  InventoryLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @InventoryModule.lua, lines 87-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OnLoadingGame2Frontend]
InventoryModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  InventoryLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
  self.Field.scrollBoxToScrollItem = {}
  self.Field.cachedItemViewSize = 0
end

-- Original source @InventoryModule.lua, lines 94-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OnLoadingFrontend2Game]
InventoryModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  InventoryLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
  self.Field.scrollBoxToScrollItem = {}
  self.Field.cachedItemViewSize = 0
end

-- Original source @InventoryModule.lua, lines 102-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:_OnItemMoveBatch]
InventoryModule.OnItemMoveBatch = function(self, itemMoveInfos)
  local bAddNewExtItem = false
  local extItem
  for itemGID, itemMoveInfo in pairs(itemMoveInfos) do
    local item = itemMoveInfo.item
    local newLoc = itemMoveInfo.NewLoc
    local targetSlot = newLoc and newLoc.ItemSlot or nil
    local srcLoc = itemMoveInfo.OldLoc
    local sourceSlot = srcLoc and srcLoc.ItemSlot or nil
    if targetSlot and targetSlot:IsExtendSlot() then
      extItem = item
      bAddNewExtItem = true
    elseif sourceSlot and sourceSlot:IsExtendSlot() then
      bAddNewExtItem = false
      break
    end
  end
  if bAddNewExtItem and extItem then
    local itemSubType = ItemHelperTool.GetSubTypeById(extItem.id)
    if itemSubType ~= EExtensionType.Item then
      self:ShowFirstTimeEquipExtItemConfirmWindow(extItem)
    end
  end
end

-- Original source @InventoryModule.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckRunWarehouseLogic]
InventoryModule.CheckRunWarehouseLogic = function(self)
  return ItemOperaTool.CheckRunWarehouseLogic()
end

-- Original source @InventoryModule.lua, lines 142-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OpenItemSubmitPanel]
InventoryModule.OpenItemSubmitPanel = function(self, itemList, submitDataList, zeroStoredItemList, fSubmitFunc)
  self:CloseItemSubmitPanel()
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.ItemsSubmitPanel, nil, nil, itemList, submitDataList, zeroStoredItemList, fSubmitFunc)
  self.Field:SetSubmitPanelHandle(handle)
end

-- Original source @InventoryModule.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetItemSubmitPanel]
InventoryModule.GetItemSubmitPanel = function(self)
  return self.Field:GetSubmitPanelHandle()
end

-- Original source @InventoryModule.lua, lines 152-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CloseItemSubmitPanel]
InventoryModule.CloseItemSubmitPanel = function(self)
  local handle = self:GetItemSubmitPanel()
  if handle then
    Facade.UIManager:CloseUIByHandle(handle)
    self.Field:SetSubmitPanelHandle(nil)
  end
end

-- Original source @InventoryModule.lua, lines 162-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CalMaxNumOfItemCanPlaceInDeposit]
InventoryModule.CalMaxNumOfItemCanPlaceInDeposit = function(self, itemId)
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  return Server.InventoryServer:CalMaxNumOfItemCanPlace(itemId, allDepositIds)
end

-- Original source @InventoryModule.lua, lines 167-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowMainPanel]
InventoryModule.ShowMainPanel = function(self, bOpenFromArmedForce, navTabIndex, targetItem, bTestPreCreate)
  local function fShowMainPanel()
    bOpenFromArmedForce = setdefault(bOpenFromArmedForce, false)
    
    if bTestPreCreate then
      local function _afterCreate(uiIns)
        uiIns:Hide()
      end
      
      Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseMain, nil, _afterCreate, bOpenFromArmedForce, navTabIndex, targetItem)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseMain, nil, nil, bOpenFromArmedForce, navTabIndex, targetItem)
    end
  end

  if self.Config.bUseSpecialItemViewSizeRuleForMobileWarehouse and self.Field.cachedItemViewSize > 0 then
    self:UpdateItemUnitSize(self.Field.cachedItemViewSize)
  end
  fShowMainPanel()
end

-- Original source @InventoryModule.lua, lines 187-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowEquipView]
InventoryModule.ShowEquipView = function(self, fCallback)
  local fOnCreateFin = CreateCallBack(function(self, uiIns)
    uiIns:OnEquipmentBtnClick()
    uiIns:SwitchEquipmentView(2)
    fCallback()
  end, self)
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseMain, fOnCreateFin)
end

-- Original source @InventoryModule.lua, lines 196-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowSupplyView]
InventoryModule.ShowSupplyView = function(self, fCallback)
  local fOnCreateFin = CreateCallBack(function(self, uiIns)
    uiIns:OnEquipmentBtnClick()
    uiIns:SwitchEquipmentView(1)
    fCallback()
  end, self)
  Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseMain, fOnCreateFin)
end

-- Original source @InventoryModule.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowKeyUnlockWindow]
InventoryModule.ShowKeyUnlockWindow = function(self, mapId)
  Facade.UIManager:AsyncShowUI(UIName2ID.KeyUnlockWindow, nil, nil, mapId)
end

-- Original source @InventoryModule.lua, lines 209-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowLevelUpItemConfirmWindow]
InventoryModule.ShowLevelUpItemConfirmWindow = function(self, item)
  InventoryLogic.ShowLevelUpItemConfirmWindow(item)
end

-- Original source @InventoryModule.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowRepairConfirmWindow]
InventoryModule.ShowRepairConfirmWindow = function(self, item)
  InventoryLogic.ShowRepairConfirmWindow(item)
end

-- Original source @InventoryModule.lua, lines 217-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowSellMissionItemConfirmWindow]
InventoryModule.ShowSellMissionItemConfirmWindow = function(self, item, sellNum)
  InventoryLogic.ShowSellMissionItemConfirmWindow(item, sellNum)
end

-- Original source @InventoryModule.lua, lines 221-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowExtArrangeWindow]
InventoryModule.ShowExtArrangeWindow = function(self)
  InventoryLogic.ShowExtArrangeWindow()
end

-- Original source @InventoryModule.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowFirstTimeEquipExtItemConfirmWindow]
InventoryModule.ShowFirstTimeEquipExtItemConfirmWindow = function(self, item)
  InventoryLogic.ShowFirstTimeEquipExtItemConfirmWindow(item)
end

-- Original source @InventoryModule.lua, lines 230-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:SwitchAutoSortMode]
InventoryModule.SwitchAutoSortMode = function(self, bAutoSort)
  Server.InventoryServer:DoSwitchAutoSortMode(bAutoSort)
end

-- Original source @InventoryModule.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetAutoSort]
InventoryModule.GetAutoSort = function(self)
  return Server.InventoryServer:GetAutoSort()
end

-- Original source @InventoryModule.lua, lines 242-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:InitBaseItemSize]
InventoryModule.InitBaseItemSize = function(self)
  log("[InventorySize]InitBaseItemSize====")
  local ViewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
  self:_OnNotifyResolutionResized_V4(ViewportSize.X, ViewportSize.Y)
end

-- Original source @InventoryModule.lua, lines 288-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:UpdateItemUnitSize]
InventoryModule.UpdateItemUnitSize = function(self, TargetSize)
  logerror("[InventorySize]UpdateItemUnitSize====TargetSize:", TargetSize, ItemConfig.DefaultItemViewSize)
  if ItemConfig.DefaultItemViewSize == TargetSize then
    return
  end
  ItemConfig.DefaultItemViewSize = TargetSize
  for _, slotType in ipairs(AllContainerSlots) do
    local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
    if slot then
      slot:RecalculateGeometry()
    end
    local rentalSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.MainRental)
    if rentalSlot then
      rentalSlot:RecalculateGeometry()
    end
  end
  do
    local slotType = ESlotType.MainContainer
    local slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
    if slot then
      slot:RecalculateGeometry()
    end
    local rentalSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.MainRental)
    if rentalSlot then
      rentalSlot:RecalculateGeometry()
    end
  end
  local allExtIds = Server.InventoryServer:GetAllExtIds()
  for _, extId in ipairs(allExtIds) do
    local slot = Server.InventoryServer:GetSlot(extId)
    if slot then
      slot:RecalculateGeometry()
    end
  end
  local inGameController = InGameController:Get()
  if inGameController:IsArena() then
    local arenaSlot2update = {
      ESlotType.ChestHangingContainer,
      ESlotType.Pocket,
      ESlotType.BagContainer
    }
    for _, slotType in ipairs(arenaSlot2update) do
      local slot = Server.InventoryServer:GetSlot(slotType)
      if slot then
        slot:RecalculateGeometry()
      end
    end
  end
  Module.Inventory.Config.Events.evtUpdateItemUnitSize:Invoke(TargetSize)
end

-- Original source @InventoryModule.lua, lines 350-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:InitItemScrollBoxParams]
InventoryModule.InitItemScrollBoxParams = function(self, scrollbox)
  if IsHD() then
    scrollbox:SetOverrideScrollAmount(ITEM_UNIT_SIZE_HD_CONSTANT)
  end
end

-- Original source @InventoryModule.lua, lines 356-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:SetItemLabelMark]
InventoryModule.SetItemLabelMark = function(self, markWidget, itemId)
  InventoryLogic.SetItemLabelMark(markWidget, itemId)
end

-- Original source @InventoryModule.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowAdapterSelectWindow]
InventoryModule.ShowAdapterSelectWindow = function(self, fLoadCallback)
  Facade.UIManager:AsyncShowUI(UIName2ID.InvAdapterSelectWindow, fLoadCallback)
end

-- Original source @InventoryModule.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ShowPerkSelectWindow]
InventoryModule.ShowPerkSelectWindow = function(self, fLoadCallback)
  Facade.UIManager:AsyncShowUI(UIName2ID.InvPerkSelectWindow, fLoadCallback)
end

-- Original source @InventoryModule.lua, lines 368-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CreateItemView]
InventoryModule.CreateItemView = function(self, itemStruct, bDraggable, fCallBack, compParentWidget, compWidget)
  InventoryLogic.CreateItemView(itemStruct, bDraggable, fCallBack, compParentWidget, compWidget)
end

-- Original source @InventoryModule.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CommonOnDropForPerk]
InventoryModule.CommonOnDropForPerk = function(self, item, slot, x, y)
  return InventoryLogic.CommonOnDropForPerk(item, slot, x, y)
end

-- Original source @InventoryModule.lua, lines 376-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CommonOnDropForFastEquip]
InventoryModule.CommonOnDropForFastEquip = function(self, operation, slot, x, y, index, bRotated, bShowTips)
  local result = InventoryLogic.CommonOnDropForFastEquip(operation, slot, x, y, index, bRotated, bShowTips)
  if result == Module.Inventory.Config.EFastEquipCheckResult.Success then
    local itemID = operation.DefaultDragVisual and operation.DefaultDragVisual.item.id
    if slot:IsEquipableSlot() then
      LootingAudioLogic.PlayEquipAudio(itemID)
    else
      LootingAudioLogic.PlayDropAudio(itemID)
    end
  elseif result == Module.Inventory.Config.EFastEquipCheckResult.InMatching then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.MatchingText)
  end
  return result
end

-- Original source @InventoryModule.lua, lines 391-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CommonOnDropForBullet]
InventoryModule.CommonOnDropForBullet = function(self, inOperation, slot, x, y, index, bRotated)
  local result = InventoryLogic.CommonOnDropForBullet(inOperation, slot, x, y, index, bRotated)
  if result == ELoadAmmoResult.Success then
    local itemID = inOperation.DefaultDragVisual and inOperation.DefaultDragVisual.item.id
    if slot:IsEquipableSlot() then
      LootingAudioLogic.PlayEquipAudio(itemID)
    else
      LootingAudioLogic.PlayDropAudio(itemID)
    end
  elseif result == ELoadAmmoResult.InMatching then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.MatchingText)
  end
  return result
end

-- Original source @InventoryModule.lua, lines 407-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CommonOnDropForPoker]
InventoryModule.CommonOnDropForPoker = function(self, inOperation, slot, x, y, index, bRotated)
  local result = InventoryLogic.CommonOnDropForPoker(inOperation, slot, x, y, index, bRotated)
  if result == ELoadAmmoResult.Success then
  elseif result == ELoadAmmoResult.InMatching then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.MatchingText)
  elseif result == ELoadAmmoResult.ContainerFull then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ContainerIsFull)
  end
  return result
end

-- Original source @InventoryModule.lua, lines 424-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CommonItemDoubleClickedInWH]
InventoryModule.CommonItemDoubleClickedInWH = function(self, item, curSelectDepositId)
  InventoryLogic.CommonItemDoubleClickedInWH(item, curSelectDepositId)
end

-- Original source @InventoryModule.lua, lines 428-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CommonItemDoubleClickedInWH2Slot]
InventoryModule.CommonItemDoubleClickedInWH2Slot = function(self, item, curSelectDepositId, depositIds)
  InventoryLogic.CommonItemDoubleClickedInWH2Slot(item, curSelectDepositId, depositIds)
end

-- Original source @InventoryModule.lua, lines 432-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CommonBuildDragDropInfoInWH]
InventoryModule.CommonBuildDragDropInfoInWH = function(self, item, itemPreview)
  return InventoryLogic.CommonBuildDragDropInfoInWH(item, itemPreview)
end

-- Original source @InventoryModule.lua, lines 436-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OpenDetailPanelInWH]
InventoryModule.OpenDetailPanelInWH = function(self, item, refWidget)
  if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
    InventoryLogic.OpenDetailPanelInCollectionRoom(item, refWidget)
    return
  end
  InventoryLogic.OpenDetailPanelInWH(item, refWidget)
end

-- Original source @InventoryModule.lua, lines 445-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:DoSelectItemInWH]
InventoryModule.DoSelectItemInWH = function(self, itemView, bSelected, bOnlyTop)
  InventoryEvtLogic.SetSelected(itemView, bSelected, nil, nil, nil, nil, bOnlyTop)
end

-- Original source @InventoryModule.lua, lines 449-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:RegisterCommonClickBehavior]
InventoryModule.RegisterCommonClickBehavior = function(self)
  InventoryEvtLogic.BindLuaEvents()
end

-- Original source @InventoryModule.lua, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:UnregisterCommonClickBehavior]
InventoryModule.UnregisterCommonClickBehavior = function(self)
  InventoryEvtLogic.UnBindLuaEvents()
end

-- Original source @InventoryModule.lua, lines 457-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CommonItemDoubleClickedInWHForCarry]
InventoryModule.CommonItemDoubleClickedInWHForCarry = function(self, item, curSelectDepositId)
  InventoryLogic.CommonItemDoubleClickedInWHForCarry(item, curSelectDepositId)
end

-- Original source @InventoryModule.lua, lines 461-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetFilterFunctionBySortClassId]
InventoryModule.GetFilterFunctionBySortClassId = function(self, sortClassId)
  return InventoryLogic.GetFilterFunctionBySortClassId(sortClassId)
end

-- Original source @InventoryModule.lua, lines 465-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:StartExtItemReplacement]
InventoryModule.StartExtItemReplacement = function(self, extItem)
  return InventoryLogic.StartExtItemReplacement(extItem)
end

-- Original source @InventoryModule.lua, lines 469-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:IsOpenWarehouse]
InventoryModule.IsOpenWarehouse = function(self)
  return Module.Inventory.Field:GetIsShowWarehouse()
end

-- Original source @InventoryModule.lua, lines 473-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CleanMissionItemArray]
InventoryModule.CleanMissionItemArray = function(self)
  return Module.Inventory.Field:CleanMissionItemArray()
end

-- Original source @InventoryModule.lua, lines 476-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetMissionItemArray]
InventoryModule.GetMissionItemArray = function(self)
  return Module.Inventory.Field:GetMissionItemArray()
end

-- Original source @InventoryModule.lua, lines 479-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:SetMissionItemArray]
InventoryModule.SetMissionItemArray = function(self, data)
  return Module.Inventory.Field:SetMissionItemArray(data)
end

-- Original source @InventoryModule.lua, lines 483-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckIsEquippedWeapon]
InventoryModule.CheckIsEquippedWeapon = function(self, item)
  return InventoryLogic.CheckIsEquippedWeapon(item)
end

-- Original source @InventoryModule.lua, lines 487-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetWHExtMode]
InventoryModule.GetWHExtMode = function(self)
  return Module.Inventory.Field:GetWHExtMode()
end

-- Original source @InventoryModule.lua, lines 491-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetWHExtManageMode]
InventoryModule.GetWHExtManageMode = function(self)
  return Module.Inventory.Field:GetWHExtManageMode()
end

-- Original source @InventoryModule.lua, lines 499-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:Jump]
InventoryModule.Jump = function(self)
  local openUINavIdList = {}
  self:ShowMainPanel()
  table.insert(openUINavIdList, UIName2ID.WarehouseMain)
  return openUINavIdList
end

-- Original source @InventoryModule.lua, lines 509-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetWishList]
InventoryModule.GetWishList = function(self, sortIndex)
  return InventoryLogic.GetWishList(sortIndex)
end

-- Original source @InventoryModule.lua, lines 517-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckWishNeedItemInfos]
InventoryModule.CheckWishNeedItemInfos = function(self, param, wishNeedItemInfos)
  return InventoryLogic.CheckWishNeedItemInfos(param, wishNeedItemInfos)
end

-- Original source @InventoryModule.lua, lines 523-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:SetIsInDetailPanel]
InventoryModule.SetIsInDetailPanel = function(self, bInDetailPanel)
  Module.Inventory.Field:SetIsInDetailPanel(bInDetailPanel)
end

-- Original source @InventoryModule.lua, lines 527-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetMysticalRatityInfoBySkinId]
InventoryModule.GetMysticalRatityInfoBySkinId = function(self, mysticalPropInfo, bSpecial)
  return InventoryLogic.GetMysticalRatityInfoBySkinId(mysticalPropInfo, bSpecial)
end

-- Original source @InventoryModule.lua, lines 531-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetMysticalPendantInfoByDetailInfos]
InventoryModule.GetMysticalPendantInfoByDetailInfos = function(self, detailInfos, itemQuality)
  return InventoryLogic.GetMysticalPendantInfoByDetailInfos(detailInfos, itemQuality)
end

-- Original source @InventoryModule.lua, lines 557-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CleanWarehouseDepositTabPool].<upvalue:getField>
InventoryModule.CleanWarehouseDepositTabPool = function()
  return Module.Inventory.Field
end

-- Original source @InventoryModule.lua, lines 561-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:ObtainWarehouseDepositTabFromPool]
InventoryModule.ObtainWarehouseDepositTabFromPool = function(self)
  return getField():ObtainWarehouseDepositTab()
end

-- Original source @InventoryModule.lua, lines 565-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:FreeWarehouseDepositTabToPool]
InventoryModule.FreeWarehouseDepositTabToPool = function(self, warehouseIV)
  getField():FreeWarehouseDepositTab(warehouseIV)
end

-- Original source @InventoryModule.lua, lines 569-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:PreloadWarehouseDepositTab]
InventoryModule.PreloadWarehouseDepositTab = function(self, num)
  Facade.UIRegisterManager:PreLoadGlobalRegisterUI()
  getField():PreloadWarehouseDepositTab(num)
end

-- Original source @InventoryModule.lua, lines 574-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CleanWarehouseDepositTabPool]
InventoryModule.CleanWarehouseDepositTabPool__L574_576 = function(self)
  getField():CleanWarehouseDepositTabPool()
end

-- Original source @InventoryModule.lua, lines 579-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckShowNotifyReissueWindow]
InventoryModule.CheckShowNotifyReissueWindow = function(self)
  if Server.InventoryServer:ConsumeNotifyReissue() then
    log("CheckShowNotifyReissueWindow")
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.Inventory.Config.Loc.NotifyReissueText)
  end
end

-- Original source @InventoryModule.lua, lines 586-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetSingleClickEquipTargetItem]
InventoryModule.GetSingleClickEquipTargetItem = function(self)
  local singleClickEquipTargetItem = self.Field.singleClickEquipTargetItem
  self.Field.singleClickEquipTargetItem = nil
  local bSingleClickEquipOrReplace = self.Field.bSingleClickEquipOrReplace
  self.Field.bSingleClickEquipOrReplace = nil
  return singleClickEquipTargetItem, bSingleClickEquipOrReplace
end

-- Original source @InventoryModule.lua, lines 594-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:SetSingleClickEquipTargetItem]
InventoryModule.SetSingleClickEquipTargetItem = function(self, item, bEquipOrReplace)
  self.Field.singleClickEquipTargetItem = item
  self.Field.bSingleClickEquipOrReplace = bEquipOrReplace
end

-- Original source @InventoryModule.lua, lines 599-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetCurDepositId]
InventoryModule.GetCurDepositId = function(self)
  return self.Field:GetCurDepositId()
end

-- Original source @InventoryModule.lua, lines 603-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckSafeBoxExpiredStatus]
InventoryModule.CheckSafeBoxExpiredStatus = function(self, groupId)
  return InventoryLogic.CheckSafeBoxExpiredStatus(groupId)
end

-- Original source @InventoryModule.lua, lines 607-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckKeyChainExpiredStatus]
InventoryModule.CheckKeyChainExpiredStatus = function(self, groupId)
  return InventoryLogic.CheckKeyChainExpiredStatus(groupId)
end

-- Original source @InventoryModule.lua, lines 611-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckDragItemType]
InventoryModule.CheckDragItemType = function(self, healthItemId, equipmentItem)
  return InventoryLogic.CheckDragItemType(healthItemId, equipmentItem)
end

-- Original source @InventoryModule.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckItemDurability]
InventoryModule.CheckItemDurability = function(self, equipmentItem)
  return InventoryLogic.CheckItemDurability(equipmentItem)
end

-- Original source @InventoryModule.lua, lines 619-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:SetInvSlotViewType]
InventoryModule.SetInvSlotViewType = function(self, inInvSlotViewType)
  self.Field:SetInvSlotViewType(inInvSlotViewType)
end

-- Original source @InventoryModule.lua, lines 623-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetInvSlotViewType]
InventoryModule.GetInvSlotViewType = function(self)
  return self.Field:GetInvSlotViewType()
end

-- Original source @InventoryModule.lua, lines 627-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:OpenItemSplitPanel]
InventoryModule.OpenItemSplitPanel = function(self, item, parentWidget)
  return InventoryLogic.OpenItemSplitPanel(item, parentWidget)
end

-- Original source @InventoryModule.lua, lines 631-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetNavWidgetFromSlot]
InventoryModule.GetNavWidgetFromSlot = function(self, Direction)
  return InventoryLogic.GetNearestNavTarget(Direction)
end

-- Original source @InventoryModule.lua, lines 635-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetIsYMode]
InventoryModule.GetIsYMode = function(self)
  return self.Field:GetIsYMode()
end

-- Original source @InventoryModule.lua, lines 639-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:SetIsYMode]
InventoryModule.SetIsYMode = function(self, bNewState)
  self.Field:SetIsYMode(bNewState)
end

-- Original source @InventoryModule.lua, lines 643-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetMultiState]
InventoryModule.GetMultiState = function(self)
  return self.Field:GetMultiState()
end

-- Original source @InventoryModule.lua, lines 647-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:SetMultiState]
InventoryModule.SetMultiState = function(self, bDrag)
  self.Field:SetMultiState(bDrag)
end

-- Original source @InventoryModule.lua, lines 651-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:GetNavNextTarget]
InventoryModule.GetNavNextTarget = function(self, item)
  return InventoryLogic.GetNavNextTarget(item)
end

-- Original source @InventoryModule.lua, lines 655-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryModule][string:CheckIsInKeyChainManagement]
InventoryModule.CheckIsInKeyChainManagement = function(self)
  return InventoryLogic.CheckIsInKeyChainManagement()
end

return InventoryModule
