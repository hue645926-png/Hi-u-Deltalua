-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker
-- Debug sources: @ItemDetailLogic_BtnClick.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailLogic_Linker = {}

-- Original source @ItemDetailLogic_BtnClick.lua, lines 32-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnDropBtnClicked]
ItemDetailLogic_Linker.OnDropBtnClicked = function(itemStruct, parentSlot)
  if IsHD() then
    InventoryNavManager.bIsQuickCarry = true
    InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(itemStruct)
  end
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemDetailPanelBtnClick)
  Module.Looting:DoDiscardItem(itemStruct)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 45-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnReloadBtnClick]
ItemDetailLogic_Linker.OnReloadBtnClick = function(itemStruct)
  local weapon = WeaponHelperTool.GetWeaponWrapperByItem(itemStruct)
  local bIsValid = isvalid(weapon)
  if not bIsValid then
    return
  end
  Module.Looting:DoReloadWeapon(itemStruct.gid)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 58-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnUseItemBtnClick]
ItemDetailLogic_Linker.OnUseItemBtnClick = function(itemStruct)
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bFrontEnd then
    local bClientUseResult = Server.InventoryServer:DoUseItem(itemStruct)
    if not bClientUseResult then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errItemUsedFailed)
    end
  else
    Module.Looting:DoReqUseItem(itemStruct)
  end
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 77-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsDeployVehicleItem]
ItemDetailLogic_Linker.IsDeployVehicleItem = function(itemStruct)
  if not itemStruct then
    return false
  end
  local defaultFeature = itemStruct:GetFeature(EFeatureType.Default)
  return defaultFeature and defaultFeature:IsDeployVehicle() or false
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 87-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsDeployVehicleEnable]
ItemDetailLogic_Linker.IsDeployVehicleEnable = function(itemStruct)
  if not itemStruct or not itemStruct.GetUseCount then
    return false
  end
  local character = Facade.GameFlowManager:GetCharacter()
  if character and character.Comboard and (character.Comboard.IsEyeUnderWater or character.Comboard.IsBottomUnderWater) then
    return false
  end
  local curTimes = itemStruct:GetUseCount()
  return curTimes ~= nil and 0 < curTimes
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 103-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnDeployVehicleBtnClicked]
ItemDetailLogic_Linker.OnDeployVehicleBtnClicked = function(itemStruct)
  if not itemStruct then
    logwarning("[DeployVehicle] OnDeployVehicleBtnClicked itemStruct is nil")
    return
  end
  if not ItemDetailLogic.IsDeployVehicleEnable(itemStruct) then
    logwarning("[DeployVehicle] OnDeployVehicleBtnClicked blocked: useCount <= 0, itemId =", itemStruct.id)
    return
  end
  ItemDetailLogic.OnUseItemBtnClick(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:IsPlayPokerEnable]
ItemDetailLogic_Linker.IsPlayPokerEnable = function(itemStruct)
  if not itemStruct or not itemStruct.IsPokerBoxFull then
    return false
  end
  return itemStruct:IsPokerBoxFull()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 128-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnOpenPokerBoxBtnClicked]
ItemDetailLogic_Linker.OnOpenPokerBoxBtnClicked = function(itemStruct)
  if itemStruct == nil then
    logwarning("[PokerBox] OnOpenPokerBoxBtnClicked: itemStruct is nil")
    return
  end
  Module.AhsarahCard:OpenPanel(itemStruct.gid)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 139-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnPlayPokerBtnClicked]
ItemDetailLogic_Linker.OnPlayPokerBtnClicked = function(itemStruct)
  if itemStruct == nil then
    logwarning("[PokerBox] OnPlayPokerBtnClicked: itemStruct is nil")
    return
  end
  if not itemStruct:IsPokerBoxFull() then
    Module.AhsarahCard:ShowNeedFullDeckToast()
    return
  end
  Module.Looting:InspectHighValueItem(itemStruct, false, false, true)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 153-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnPickUpBtnClick]
ItemDetailLogic_Linker.OnPickUpBtnClick = function(itemStruct)
  if IsHD() then
    InventoryNavManager.bIsQuickCarry = true
    InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(itemStruct)
  end
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemDetailPanelBtnClick)
  local ret = Module.Looting:DoQuickLootItem(itemStruct, ESlotGroup.Player, false, false)
  if ret == false then
    Module.CommonTips:ShowTipWithGrid(Module.ItemDetail.Config.Loc.errBagCapacityNotEnough, 2, itemStruct.length, itemStruct.width)
  end
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 170-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnPickUpAdapterItem]
ItemDetailLogic_Linker.OnPickUpAdapterItem = function(itemStruct)
  local targetEquipSlot = Server.InventoryServer:GetItemAvaiableCarrySlot(itemStruct)
  local bIsValid = isvalid(targetEquipSlot)
  if not bIsValid then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
    return
  end
  local adapterFeature = itemStruct:GetFeature(EFeatureType.Adapter)
  local gunItem = Server.InventoryServer:FindItemByGid(adapterFeature:GetRootGid(), true)
  local bCouldFastUnEquip = Module.FastEquip:CheckFastUnEquip(itemStruct, gunItem, true)
  if not bCouldFastUnEquip then
    return
  end
  local targetLoc = targetEquipSlot:TryFindLocationForItem(itemStruct)
  bIsValid = isvalid(targetLoc)
  if bIsValid then
    Module.FastEquip:FastUnEquip(gunItem, targetEquipSlot, itemStruct, nil, targetLoc.X, targetLoc.Y, targetLoc.SubIndex, targetLoc.bRotated)
    Module.ItemDetail:CloseItemDetailPanel(Module.ItemDetail.Config.ETipsLayerLevel.Second)
  else
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 196-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnCheckBtnClicked]
ItemDetailLogic_Linker.OnCheckBtnClicked = function(itemStruct)
  local uiHandle
  local defaultFeature = itemStruct:GetFeature(EFeatureType.Default)
  local bIsDefaultFeature = isvalid(defaultFeature)
  local bIsArchiveItem = bIsDefaultFeature and defaultFeature.IsArchiveItem and defaultFeature:IsArchiveItem()
  local bIsViewable = isvalid(itemStruct) and itemStruct.IsViewable and itemStruct:IsViewable()
  local bIsNarrativeProps = bIsDefaultFeature and defaultFeature.IsNarrativeProps and defaultFeature:IsNarrativeProps()
  if bIsArchiveItem then
    uiHandle = Facade.UIManager:AsyncShowUI(UIName2ID.ArchivePanel, nil, nil, itemStruct)
  elseif bIsViewable then
    if bIsNarrativeProps then
      uiHandle = Facade.UIManager:AsyncShowUI(UIName2ID.NarrativePropsPanel, nil, nil, itemStruct.id)
    else
      uiHandle = Facade.UIManager:AsyncShowUI(UIName2ID.TreasureMapMain, nil, nil, itemStruct, false)
    end
  end
  Module.ItemDetail.Field:ReturnItemDetailSubDetailHandle(uiHandle)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnCheckWeaponSkinBtnClicked]
ItemDetailLogic_Linker.OnCheckWeaponSkinBtnClicked = function(itemStruct)
  Module.Collection:ShowWeaponSkinDetailPage(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnApplyWeaponSkinBtnClicked]
ItemDetailLogic_Linker.OnApplyWeaponSkinBtnClicked = function(itemStruct)
  Module.Collection:ApplyWeaponSkin(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 228-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnEquipPendantBtnClicked]
ItemDetailLogic_Linker.OnEquipPendantBtnClicked = function(itemStruct)
  Module.Collection:EquipPendant(itemStruct)
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnAddWorkshopItemToTargetPoolBtnClicked]
ItemDetailLogic_Linker.OnAddWorkshopItemToTargetPoolBtnClicked = function(itemStruct)
  Module.Collection:AddWorkshopItemToTargetPool(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnRemoveWorkshopItemFromTargetPoolBtnClicked]
ItemDetailLogic_Linker.OnRemoveWorkshopItemFromTargetPoolBtnClicked = function(itemStruct)
  Module.Collection:RemoveWorkshopItemFromTargetPool(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 244-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnEquipBtnClicked]
ItemDetailLogic_Linker.OnEquipBtnClicked = function(itemStruct)
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemDetailPanelBtnClick)
  local bIsWeapon = itemStruct:GetFeatureType() == EFeatureType.Weapon
  local bCouldRunWeaponSelection = bIsWeapon and Module.CommonWidget:CheckRunWeaponSelection(itemStruct)
  if bCouldRunWeaponSelection then
    Module.ItemDetail:CloseItemDetailPanel()
    return
  end
  local itemFeature = itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local isAdapter = featureType == EFeatureType.Adapter and itemFeature:IsAdapter()
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if bFrontEnd or isAdapter then
    local isExtendItem = false
    if featureType == EFeatureType.Equipment then
      isExtendItem = itemFeature:IsExtendItem()
    elseif featureType == EFeatureType.Adapter then
      isAdapter = itemFeature:IsAdapter()
    end
    if isAdapter then
      local isCanEquip, left, right, pistol, hasEquip = Module.Inventory:CheckIsEquippedWeapon(itemStruct)
      if left then
        Module.FastEquip:FastEquip(itemStruct, left)
      elseif right then
        Module.FastEquip:FastEquip(itemStruct, right)
      elseif pistol then
        Module.FastEquip:FastEquip(itemStruct, pistol)
      elseif not hasEquip then
        Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.EquipAdapterFailedTips)
      elseif not bFrontEnd and not itemFeature.bCanFastEquip then
        Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.EquipAdapterNoFastEquip)
      else
        Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.EquipAdapterNoMatchTips)
      end
    elseif isExtendItem then
      ItemOperaTool.DoEquipExtItem(itemStruct)
    else
      ItemOperaTool.DoEquipItem(itemStruct)
    end
  else
    Module.Looting:DoEquipItem(itemStruct, true)
  end
  if IsHD() and isAdapter == false then
    Module.CommonWidget:BeginToFocusItemView(itemStruct)
  end
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 310-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnUnEquipBtnClicked]
ItemDetailLogic_Linker.OnUnEquipBtnClicked = function(itemStruct)
  ItemMoveCmd.RecordMoveOperation(ItemMoveCmd.EFromOperation.ItemDetailPanelBtnClick)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    local adapterFeature = itemStruct:GetFeature(EFeatureType.Adapter)
    if adapterFeature and adapterFeature:IsAdapter() then
      local gunItem = Server.InventoryServer:GetItemByGid(adapterFeature:GetRootGid())
      if Module.FastEquip:CheckFastUnEquip(itemStruct, gunItem, true) then
        Module.FastEquip:FastUnEquip(gunItem, nil, itemStruct)
        Module.ItemDetail:CloseItemDetailPanel(Module.ItemDetail.Config.ETipsLayerLevel.Second)
      end
    else
      Module.ItemDetail.Config.evtItemUnEquipOperation:Invoke(itemStruct)
      Module.ItemDetail:CloseItemDetailPanel()
    end
  else
    local adapterFeature = itemStruct:GetFeature(EFeatureType.Adapter)
    local targetEquipSlot, gunItem
    if adapterFeature and adapterFeature:IsAdapter() then
      gunItem = Server.InventoryServer:GetItemByGid(adapterFeature:GetRootGid())
      gunItem = gunItem or itemStruct.rootItem
      if not gunItem then
        logerror("ItemDetailLogic.OnUnEquipBtnClicked, no gunItem", itemStruct.id)
        return
      end
      if not gunItem.InSlot then
        logerror("ItemDetailLogic.OnUnEquipBtnClicked, no gunItem.InSlot", itemStruct.id)
        return
      end
      targetEquipSlot = gunItem.InSlot
      if targetEquipSlot:GetSlotGroup() == Server.LootingServer:GetSelfSlotGroup() then
        targetEquipSlot = Server.InventoryServer:GetItemAvaiableCarrySlot(itemStruct)
      else
        targetEquipSlot = Module.Looting:GetCurrentInteractingSlot(itemStruct)
      end
      if not targetEquipSlot and gunItem and gunItem.InSlot and gunItem.InSlot.SlotType == ESlotType.NearbyPickups then
        targetEquipSlot = Server.InventoryServer:GetSlot(ESlotType.NearbyPickups, ESlotGroup.Nearby)
      end
    else
      targetEquipSlot = Server.InventoryServer:GetItemAvaiableCarrySlot(itemStruct)
    end
    if targetEquipSlot then
      if adapterFeature and adapterFeature:IsAdapter() then
        if Module.FastEquip:CheckFastUnEquip(itemStruct, gunItem, true) then
          local targetLoc = targetEquipSlot:TryFindLocationForItem(itemStruct)
          if targetLoc then
            Module.FastEquip:FastUnEquip(gunItem, targetEquipSlot, itemStruct, nil, targetLoc.X, targetLoc.Y, targetLoc.SubIndex, targetLoc.bRotated)
            Module.ItemDetail:CloseItemDetailPanel(Module.ItemDetail.Config.ETipsLayerLevel.Second)
          elseif targetEquipSlot.SlotType == ESlotType.NearbyPickups then
            local slotHeight = targetEquipSlot:GetSlotHeight()
            Module.FastEquip:FastUnEquip(gunItem, targetEquipSlot, itemStruct, nil, 0, slotHeight, 0, false)
          elseif targetEquipSlot:GetSlotGroup() == ESlotGroup.Player then
            Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
          else
            Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.SpaceLackingCantUnequip)
          end
        end
      else
        ItemOperaTool.DoPlaceItem(itemStruct, targetEquipSlot)
        Module.ItemDetail:CloseItemDetailPanel()
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
    end
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 394-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnUnequipBullet]
ItemDetailLogic_Linker.OnUnequipBullet = function(itemStruct)
  local itemFeature = itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local bIsWeapon = featureType == EFeatureType.Weapon and itemFeature:IsWeapon()
  if not bIsWeapon then
    return
  end
  local desc = itemFeature:GetRawDescObj()
  local curBulletId = desc:GetCurrentAmmoItemId()
  local bIsValidBulletID = curBulletId and curBulletId ~= 0
  if not bIsValidBulletID then
    return
  end
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bRunWarehouseLogic then
    local currentTime = TimeUtil.GetCurrentTimeMillis()
    local bFrequently = 0 < Module.ItemDetail.Field.reqUnEquipAmmoTime and currentTime - Module.ItemDetail.Field.reqUnEquipAmmoTime < 0.3
    if bFrequently then
      return
    end
    Module.ItemDetail.Field.reqUnEquipAmmoTime = currentTime
    ItemOperaTool.DoUnloadingAllAmmo(itemStruct)
  else
    Module.Looting:DoReqUnEquipAmmoByGunGid(itemStruct)
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 424-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnSellBtnClicked]
ItemDetailLogic_Linker.OnSellBtnClicked = function(itemStruct, parent, parentSlot)
  if IsHD() then
    InventoryNavManager.bIsQuickCarry = true
    InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(itemStruct)
  end
  local bIsGuide = Server.GuideServer:IsGuideItemDisableOp(itemStruct.id)
  if bIsGuide then
    Module.CommonTips:ShowSimpleTip(Module.Guide.Config.Loc.cantSellGuideItem)
    return
  end
  Module.ItemDetail.Config.evtItemDetailSellClicked:Invoke()

  local function OnSellRes()
    Module.ItemDetail.Config.evtItemDetailSellResult:Invoke()
  end

  local function OnSellConfirm(discardNum)
    local bIsValid = discardNum and 0 < discardNum
    if bIsValid then
      local item = ItemBase:New(itemStruct.id)
      local prop = {}
      deepcopy(prop, itemStruct:GetRawPropInfo())
      prop.num = discardNum
      item:SetRawPropInfo(prop)
      itemStruct = item
    end
    ItemOperaTool.DoSellItems({itemStruct}, OnSellRes)
    Module.ItemDetail:CloseItemDetailPanel()
  end

  OnSellConfirm()
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 462-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnSimpleSellBtnClicked]
ItemDetailLogic_Linker.OnSimpleSellBtnClicked = function(itemStruct, parent, parentSlot)
  if Server.GuideServer:IsGuideItemDisableOp(itemStruct.id) then
    Module.CommonTips:ShowSimpleTip(Module.Guide.Config.Loc.cantSellGuideItem)
    return
  end
  Module.ItemDetail.Config.evtItemDetailSellClicked:Invoke()

  local function OnSellRes()
    Module.ItemDetail.Config.evtItemDetailSellResult:Invoke()
  end

  local function OnSellConfirm(discardNum)
    if discardNum and 0 < discardNum then
      itemStruct = simpleclone(itemStruct, true)
      itemStruct:ClientSetNum(discardNum)
    end
    ItemOperaTool.DoSellItems({itemStruct}, OnSellRes)
    Module.ItemDetail:CloseItemDetailPanel()
  end

  OnSellConfirm()
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 489-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnFoldSellBtnClicked]
ItemDetailLogic_Linker.OnFoldSellBtnClicked = function(itemStruct, parent, parentSlot, itemWidget)
  Module.ItemDetail:CloseAllPopUI()

  local function OnSellRes()
    Module.ItemDetail.Config.evtItemDetailSellResult:Invoke()
  end

  local function OnCancel()
    ItemDetailLogic.CloseItemSellPanel()
  end

  local function OnSellConfirm(inItemStruct, discardNum)
    if discardNum and 0 < discardNum then
      local item = ItemBase:New(inItemStruct.id)
      local prop = {}
      deepcopy(prop, inItemStruct:GetRawPropInfo())
      prop.num = discardNum
      item:SetRawPropInfo(prop)
      inItemStruct = item
    end
    ItemOperaTool.DoSellItems({inItemStruct}, OnSellRes)
    OnCancel()
  end

  OnSellConfirm(itemStruct)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 518-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnTradeBtnClicked]
ItemDetailLogic_Linker.OnTradeBtnClicked = function(itemStruct)
  Module.ItemDetail:CloseAllPopUI()
  Module.Market:JumpToMysticalSkinSellPopWindow(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 524-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnCarryBtnClicked]
ItemDetailLogic_Linker.OnCarryBtnClicked = function(itemStruct)
  if IsHD() then
    InventoryNavManager.bIsQuickCarry = true
    InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(itemStruct)
  end
  local bIsGuide = Server.GuideServer:IsGuideItemDisableOp(itemStruct.id)
  if bIsGuide then
    Module.CommonTips:ShowSimpleTip(Module.Guide.Config.Loc.cantMoveGuideItem)
    return
  end
  Module.ItemDetail.Config.evtItemCarryOperation:Invoke(itemStruct)
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 543-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnPutBackBtnClicked]
ItemDetailLogic_Linker.OnPutBackBtnClicked = function(itemStruct)
  if IsHD() and not Module.Inventory:CheckIsInKeyChainManagement() then
    InventoryNavManager.bIsQuickCarry = true
    InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(itemStruct)
  end
  local allDepositIds = Server.InventoryServer:GetAllDepositIds()
  table.insert(allDepositIds, 1, Module.Inventory:GetCurDepositId())
  allDepositIds = table.unique(allDepositIds, true)
  for _, depositId in ipairs(allDepositIds) do
    local depositSlot = Server.InventoryServer:GetSlot(depositId)
    if depositSlot and depositSlot:CheckItemFitSlot(itemStruct) and ItemOperaTool.DoCarryItem(itemStruct, depositSlot, true) then
      Module.ItemDetail:CloseItemDetailPanel()
      return
    end
  end
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 568-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnAssemblyBtnClicked]
ItemDetailLogic_Linker.OnAssemblyBtnClicked = function(itemStruct)
  if itemStruct.itemMainType == EItemType.Receiver then
    local bAllDownloaded = ItemDetailLogic._CheckAllWeaponPartDownloaded()
    if not bAllDownloaded then
      ItemDetailLogic._InternalProcessWeaponPakDownload()
      return
    end
    loginfo("ItemDetailLogic.OnAssemblyBtnClicked: ", itemStruct.name)
    local slotGroupID = Server.ArmedForceServer:GetGroupIDFromUIContext()
    local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
    local uiParam = GunsmithUIParam.SetFromItemBase(itemStruct, slotGroupID)
    Module.Gunsmith:OpenGunsmithMainUI(uiParam)
  end
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 587-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:_CheckAllWeaponPartDownloaded]
ItemDetailLogic_Linker.CheckAllWeaponPartDownloaded = function()
  local bAllDownloaded = Module.ExpansionPackCoordinator:GetWeaponPartItemResDownloaded()
  if not bAllDownloaded then
    logwarning("[ DownloadCheck MA3 ] ItemDetailLogic._CheckAllWeaponPartDownloaded() 武器大小包资源尚未下载", bAllDownloaded)
  end
  return bAllDownloaded
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 595-614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:_InternalProcessWeaponPakDownload]
ItemDetailLogic_Linker.InternalProcessWeaponPakDownload = function()
  local function fConfirm()
    local pakCategory = Module.LitePackage:GetRuntimeWeaponPartModuleKey()
    
    Module.ExpansionPackCoordinator:DownloadByModuleName(pakCategory)
    Module.ExpansionPackCoordinator:ShowExpansionPackDownloadPanel()
  end

  local function fCancel()
  end

  Module.CommonTips:ShowConfirmWindow(Module.Gunsmith.Config.Loc.GunsmithInspectorMainPakNoDownloadTipsText, fConfirm, fCancel, Module.SystemSetting.Config.Loc.cancelBtnText, Module.SystemSetting.Config.Loc.confirmBtnText)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 617-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnMaintainBtnClicked]
ItemDetailLogic_Linker.OnMaintainBtnClicked = function(itemStruct)
  Facade.UIManager:AsyncShowUI(UIName2ID.WeaponMaintainancePanel, nil, nil, itemStruct)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 623-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnRepairBtnClicked]
ItemDetailLogic_Linker.OnRepairBtnClicked = function(itemStruct)
  local itemFeature = itemStruct:GetFeature()
  if itemFeature:GetFeatureType() == EFeatureType.Equipment then
    local maxDurability = itemFeature:GetDurabilityMaxValue()
    local curDurability = itemFeature:GetDurabilityCurValue()
    if itemFeature:IsBreastPlate() and maxDurability <= itemFeature.MIN_CAN_REPAIR_DURABILITY then
      Module.CommonTips:ShowSimpleTip(string.format(Module.ItemDetail.Config.Loc.notfCantRepair, itemFeature.MIN_CAN_REPAIR_DURABILITY))
    elseif itemFeature:IsHelmet() and maxDurability <= 5 then
      Module.CommonTips:ShowSimpleTip(string.format(Module.ItemDetail.Config.Loc.notfCantRepair, 5))
    elseif maxDurability == curDurability then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.notfFullDurability)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseRepairWindow, nil, nil, itemStruct)
      Module.ItemDetail:CloseItemDetailPanel()
    end
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 643-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnSplitBtnClicked]
ItemDetailLogic_Linker.OnSplitBtnClicked = function(itemStruct, parent, parentSlot)
  local function OnSplitConfirm(itemStruct, splitNum)
    if ItemOperaTool.CheckRunWarehouseLogic() then
      ItemOperaTool.DoSplitItem(itemStruct, splitNum)
    else
      Module.Looting:DoSplitItem(itemStruct, splitNum)
    end
    Module.ItemDetail:CloseItemDetailPanel()
  end

  local function OnCancel()
    Module.ItemDetail.Config.evtOnSellOrSplitCloseClicked:Invoke()
  end

  local btnTypeList = {}
  local btnType = {
    bEnable = true,
    txt = Module.ItemDetail.Config.Loc.split,
    txtCancel = Module.ItemDetail.Config.Loc.cancel,
    fOnClick = OnSplitConfirm,
    fOnCancelClick = OnCancel
  }
  table.insert(btnTypeList, btnType)
  Module.ItemDetail.Config.evtOnSellOrSplitOpenClicked:Invoke(itemStruct, btnTypeList)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 672-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnOpenBtnClicked]
ItemDetailLogic_Linker.OnOpenBtnClicked = function(itemStruct)
  local isNarrativeProps = false
  local isRandomGift = false
  local itemFeature = itemStruct:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  if featureType == EFeatureType.Default then
    isNarrativeProps = itemFeature:IsNarrativeProps()
  elseif featureType == EFeatureType.Reward then
    isRandomGift = itemFeature:IsRandomGift()
  end
  if isRandomGift then
    Server.RewardServer:UseGift(itemStruct)
    Module.ItemDetail:CloseItemDetailPanel()
    return
  end
  if isNarrativeProps then
    Facade.UIManager:AsyncShowUI(UIName2ID.NarrativePropsPanel, nil, nil, itemStruct.id)
    return
  end
  local open = Server.RewardServer:GetBlindBoxCanBeOpen(itemStruct)
  Facade.UIManager:AsyncShowUI(UIName2ID.ItemDetailOpenCondition, nil, nil, itemStruct, open)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 699-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnOpenBlindBtnClicked]
ItemDetailLogic_Linker.OnOpenBlindBtnClicked = function(itemStruct)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Module.ItemDetail:CloseItemDetailPanel()
    if itemStruct:GetFeature(EFeatureType.Reward):IsSpecialBrick() then
      local function OnCollectionOpenBoxSucess(res)
        local dataChange = res.change
        
        if dataChange then
          local itemList = {}
          for i, propChange in ipairs(dataChange.prop_changes) do
            if propChange.change_type == PropChangeType.Add or propChange.change_type == PropChangeType.Modify or propChange.change_type == PropChangeType.PropChangeNone then
              local propInfo = propChange.prop
              if propInfo.num > 0 then
                local item = ItemBase:NewIns(propInfo.id, propInfo.num, propInfo.gid)
                if item ~= EItemType.WeaponSkin then
                  item:SetRawPropInfo(propInfo)
                  table.insert(itemList, item)
                end
              end
            end
          end
          for _, change in pairs(dataChange.currency_changes) do
            if change.delta and change.currency_id then
              local item = ItemBase:NewIns(change.currency_id, change.delta)
              table.insert(itemList, item)
            end
          end
        end
      end
      
      Server.CollectionServer:OpenBoxs({itemStruct}, {1}, {}, {}, false, OnCollectionOpenBoxSucess)
    else
      Module.Store:ShowBlindBoxDetailPage(itemStruct, true)
    end
  else
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.CanNotOpenDuringSettlement)
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 739-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnGoToGetBtnClicked]
ItemDetailLogic_Linker.OnGoToGetBtnClicked = function(itemStruct)
  Module.Auction:JumpToBuyPage(itemStruct.Id)
  Module.ItemDetail:CloseItemDetailPanel()
  Module.ItemDetail.Config.evtItemDetailGoToGet:Invoke()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 748-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnTransferBtnClicked]
ItemDetailLogic_Linker.OnTransferBtnClicked = function(itemStruct)
  local Slot = Server.InventoryServer:GetSlot(ESlotType.MainContainer)
  if ItemOperaTool.DoPlaceItem(itemStruct, Slot) then
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.transferToBagSuccess)
  else
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errTransferToBagFail)
  end
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 760-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnExchangeBtnClicked]
ItemDetailLogic_Linker.OnExchangeBtnClicked = function(itemStruct)
  local function fShopItemFilterFunc(shopItem)
    local exchangeIdList = ItemHelperTool.GetCanExchangeIdListById(itemStruct.id)
    
    if table.contains(exchangeIdList, shopItem.exchangeId) then
      return true
    else
      return false
    end
  end

  Module.Shop:ShowMainPanelByFlitFunc(fShopItemFilterFunc)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 775-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnLevelUpBtnClicked]
ItemDetailLogic_Linker.OnLevelUpBtnClicked = function(itemStruct)
  local bCanLevelUp = Server.InventoryServer:CheckExtItemCanLevelUp(itemStruct)
  if bCanLevelUp then
    Module.Inventory:ShowLevelUpItemConfirmWindow(itemStruct)
  else
    Module.CommonTips:ShowSimpleTip(ServerTipCode.LevelUpExtItemFail_MaterialNotEnough)
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 785-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnBadgeUpgradePreviewBtnClicked]
ItemDetailLogic_Linker.OnBadgeUpgradePreviewBtnClicked = function(itemStruct)
  if not itemStruct or not itemStruct.id then
    return
  end
  local badgeCheckItemId = ItemDetailLogic.GetBadgeCheckItemId(itemStruct)
  local achievementRow = ItemDetailLogic.GetBadgeAchievementRowByBadgeId(badgeCheckItemId)
  if not achievementRow or not achievementRow.ID then
    return
  end
  RoleInfoLogic.JumpToBadgeAchievement(achievementRow.ID)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 801-809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnEquipExtItemBtnClicked]
ItemDetailLogic_Linker.OnEquipExtItemBtnClicked = function(itemStruct)
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  if 0 < availableDepositNum then
    local newExtId = Server.InventoryServer:GetAvailableExtId()
    local targetExtSlot = Server.InventoryServer:GetSlot(newExtId)
    ItemOperaTool.DoEquipExtItem(itemStruct, targetExtSlot)
    Module.ItemDetail:CloseItemDetailPanel()
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 812-815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnReplaceExtItemBtnClicked]
ItemDetailLogic_Linker.OnReplaceExtItemBtnClicked = function(itemStruct)
  Module.ItemDetail:CloseItemDetailPanel()
  Module.Inventory:StartExtItemReplacement(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 818-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetLabelMarkBtnTxt]
ItemDetailLogic_Linker.GetLabelMarkBtnTxt = function(itemStruct)
  return ItemDetailLogic.GetLabelMarkBtnSelectState(itemStruct) and Module.ItemDetail.Config.Loc.ItemMarked or Module.ItemDetail.Config.Loc.ItemMark
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 822-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetLabelMarkBtnSelectState]
ItemDetailLogic_Linker.GetLabelMarkBtnSelectState = function(itemStruct)
  local inventoryServer = Server.InventoryServer
  local bMark = inventoryServer:CheckItemMarked(itemStruct.id)
  return bMark
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 829-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnLabelMarkBtnClicked]
ItemDetailLogic_Linker.OnLabelMarkBtnClicked = function(itemStruct)
  local inventoryServer = Server.InventoryServer
  inventoryServer:ToggleItemMarkStatus(itemStruct.id)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 835-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnOpenDetailPanel]
ItemDetailLogic_Linker.OnOpenDetailPanel = function(itemStruct, customData)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    local refWidget = customData.itemWidget
    Module.Inventory:OpenDetailPanelInWH(itemStruct, refWidget)
    Module.Inventory:SetIsInDetailPanel(true)
  else
    local itemView = Module.CommonWidget:GetAssignedItemView(itemStruct)
    if itemView then
      Module.Looting:SetOnCloseSimpleBtnListPanelCallback(function()
        Module.Looting:DoSelectItem(itemView, true)
      end)
    end
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 852-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:MoveItem]
ItemDetailLogic_Linker.MoveItem = function(item, customData)
  Module.Looting:AutoProcessItem(item)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 857-861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnFastSplitClicked]
ItemDetailLogic_Linker.OnFastSplitClicked = function(itemStruct, customData)
  if customData and customData.itemWidget then
    ItemDetailLogic.OpenItemSplitPanel(itemStruct, customData.itemWidget)
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 864-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnFoldFastSplitClicked]
ItemDetailLogic_Linker.OnFoldFastSplitClicked = function(itemStruct, parent, parentSlot, itemWidget)
  Module.ItemDetail:CloseAllPopUI()
  ItemDetailLogic.OpenItemSplitPanel(itemStruct, itemWidget)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 870-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnBuyBulletClicked]
ItemDetailLogic_Linker.OnBuyBulletClicked = function(itemStruct, customData)
  if not itemStruct then
    loginfo("传入的 item 为 nil ")
  end
  local bulletItems = WeaponHelperTool.GetAmmoListForWeapon(itemStruct.id)
  Module.Auction:ShowPagePanel(ItemDetailLogic.FindAmmoAuctionTab(bulletItems[1]))
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 880-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnSourceClicked]
ItemDetailLogic_Linker.OnSourceClicked = function(itemStruct, customData)
  if not itemStruct then
    loginfo("传入的 item 为 nil ")
  end
  local itemView = Module.CommonWidget:GetAssignedItemView(itemStruct)
  if itemView then
    local allSourceInfo = {}
    local sourceDataList = {}
    ItemDetailLogic.InitSource(itemStruct, allSourceInfo)
    if 0 < #allSourceInfo then
      for _, sourceInfo in ipairs(allSourceInfo) do
        if 0 < #sourceInfo.dataList then
          for _, datalist in pairs(sourceInfo.dataList) do
            table.insert(sourceDataList, datalist)
          end
        end
      end
      table.sort(sourceDataList, function(a, b)
        if a.sortIDX ~= b.sortIDX then
          return a.sortIDX < b.sortIDX
        end
        return a.insertIDX < b.insertIDX
      end)
      Module.Inventory:SetIsInDetailPanel(true)
      Module.CommonTips:ShowDescriptionWindow(itemView, Module.ItemDetail.Config.Loc.titleSource, nil, sourceDataList, itemView, nil, nil, nil, true)
    else
      loginfo("#allSourceInfo > 0, itemStruct.id: ", itemStruct.id)
    end
  else
    loginfo("not find itemview!")
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 924-965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnUsePlaceClicked]
ItemDetailLogic_Linker.OnUsePlaceClicked = function(itemStruct, customData)
  if not itemStruct then
    loginfo("传入的 item 为 nil ")
  end
  local itemView = Module.CommonWidget:GetAssignedItemView(itemStruct)
  if itemView then
    local allUsePlaceInfo = {}
    local sourceDataList = {}
    ItemDetailLogic.InitUsePlace(itemStruct, allUsePlaceInfo)
    if 0 < #allUsePlaceInfo then
      for _, sourceInfo in ipairs(allUsePlaceInfo) do
        if 0 < #sourceInfo.dataList then
          for _, datalist in pairs(sourceInfo.dataList) do
            table.insert(sourceDataList, datalist)
          end
        end
      end
      table.sort(sourceDataList, function(a, b)
        if a.sortIDX ~= b.sortIDX then
          return a.sortIDX < b.sortIDX
        end
        return a.insertIDX < b.insertIDX
      end)
      Module.Inventory:SetIsInDetailPanel(true)
      Module.CommonTips:ShowDescriptionWindow(itemView, Module.ItemDetail.Config.Loc.titleUsePlace, nil, sourceDataList, itemView, nil, nil, nil, true)
    else
      loginfo("#allUsePlaceInfo > 0, itemStruct.id: ", itemStruct.id)
    end
  else
    loginfo("not find itemview!")
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 968-1017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnUsePlaceClickedOnFold]
ItemDetailLogic_Linker.OnUsePlaceClickedOnFold = function(itemStruct, customData)
  if not itemStruct then
    loginfo("传入的 item 为 nil ")
  end
  local itemView = Module.CommonWidget:GetAssignedItemView(itemStruct)
  if itemView then
    local allUsePlaceInfo = {}
    local sourceDataList = {}
    ItemDetailLogic.InitUsePlace(itemStruct, allUsePlaceInfo)
    if 0 < #allUsePlaceInfo then
      for _, sourceInfo in ipairs(allUsePlaceInfo) do
        if 0 < #sourceInfo.dataList then
          for _, datalist in pairs(sourceInfo.dataList) do
            table.insert(sourceDataList, datalist)
          end
        end
      end
      table.sort(sourceDataList, function(a, b)
        if a.sortIDX ~= b.sortIDX then
          return a.sortIDX < b.sortIDX
        end
        return a.insertIDX < b.insertIDX
      end)
      Module.Inventory:SetIsInDetailPanel(true)
      local loadFinCall
      if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
        function loadFinCall(uiIns)
          local uiController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
          
          if uiController then
            uiController:SetUIToLastPos(uiIns)
          end
        end
      end
      Module.CommonTips:ShowDescriptionWindow(itemView, Module.ItemDetail.Config.Loc.titleUsePlace, nil, sourceDataList, itemView, nil, true, loadFinCall)
    else
      loginfo("#allUsePlaceInfo > 0, itemStruct.id: ", itemStruct.id)
    end
  else
    loginfo("not find itemview!")
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1020-1126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnPlaceOfUseClicked]
ItemDetailLogic_Linker.OnPlaceOfUseClicked = function(itemStruct)
  if not itemStruct then
    loginfo("传入的 item 为 nil ")
  end
  local UMapInfoSystem = import("MapInfoSystem")
  local KeyId = itemStruct.id
  local MapInfoSystem = UMapInfoSystem.GetInst(GetGameInstance())
  if not MapInfoSystem then
    loginfo("not MapInfoSystem!")
    return
  end
  if Module.ItemDetail.Config.KeyInfoConfig == nil then
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errKeyInfoConfigFail)
    return
  end
  local keyInfoData = Module.ItemDetail.Config.KeyInfoConfig[tostring(KeyId)]
  if not keyInfoData then
    loginfo("not keyInfoData! KeyId: ", KeyId)
    return
  end
  local keyLevelName = keyInfoData.MapLevelStr
  if keyLevelName == "" then
    loginfo("ruochen: no map for selected key")
    return
  end
  local doorDataTable = Facade.TableManager:GetTable("DoorDatabase_" .. keyLevelName)
  if not doorDataTable then
    loginfo("ruochen: no door datatable for selected key")
    return
  end
  local doorLocation, doorName
  for _, doorCfg in pairs(doorDataTable) do
    local doorKeyIdSet = doorCfg.KeyId
    for _, KeyId in pairs(doorKeyIdSet) do
      if KeyId == tostring(itemStruct.id) then
        doorLocation = doorCfg.Location
        doorName = KeyId
        break
      end
    end
  end
  local bIsFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Inventory:CheckRunWarehouseLogic()
  if bIsFrontEnd then
    local MapInfoTab = Module.ArmedForce.Config.mapInfoTable
    if not MapInfoTab then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errMapInfoConfigNotFound)
      return
    end
    local keyMapInfo = MapInfoTab[keyLevelName]
    if not keyMapInfo then
      Module.CommonTips:ShowSimpleTip(string.format(Module.ItemDetail.Config.Loc.errKeyInMapInfoNotFound, keyInfoData.MapName))
      return
    end
    if not doorLocation or not doorName then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errKeyToDoorInfoNotFound)
      return
    end
    local keyMapInfoConfig = MapInfoSystem:GetMapInfoConfig(keyLevelName)
    if not keyMapInfoConfig then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.downLoadMapHit)
      loginfo("not keyMapInfoConfig! keyLevelName: ", keyLevelName)
      return
    end
    
    local function OnCreatePanelFinished(keyMapInst)
      keyMapInst:InitMapPanel(keyMapInfoConfig:GetMapPath(), keyMapInfoConfig.WorldExtent, keyMapInfoConfig.WorldCenter, keyMapInfoConfig.RotationType, doorLocation, itemStruct.name, keyInfoData.MapName)
    end
    
    Facade.UIManager:AsyncShowUI(UIName2ID.KeyInMapPanel, OnCreatePanelFinished)
  else
    if not doorLocation or not doorName then
      Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.errKeyToDoorInfoNotFound)
      return
    end
    local playerState = Facade.GameFlowManager:GetPlayerState()
    local mapInfoComp = UE.GameplayBlueprintHelper.FindComponentByClass(playerState, UE.MapInfoComponent)
    if mapInfoComp then
      local bKeyIsTracked = mapInfoComp:IsDoorTracked(doorName)
      loginfo("ruochen find mapinfo component", bKeyIsTracked, doorName)
      local UDFMGameplayDelegates = import("DFMGamePlayDelegates")
      UDFMGameplayDelegates.Get(GetGameInstance()):TryMarkMapFromLua(doorName, doorLocation, not bKeyIsTracked)
    else
      loginfo("ruochen can't find mapinfo component")
    end
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1129-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnRelatedSearchBtnClicked]
ItemDetailLogic_Linker.OnRelatedSearchBtnClicked = function(itemStruct)
  Module.Auction:ShowRelatedSearchPanel(itemStruct.id)
  Facade.UIManager:GetLayerControllerByType(EUILayer.Pop):Reset()
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1136-1138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnInspectBtnClicked]
ItemDetailLogic_Linker.OnInspectBtnClicked = function(itemStruct)
  Module.Looting:InspectHighValueItem(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1141-1143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnSpecialInspectBtnClicked]
ItemDetailLogic_Linker.OnSpecialInspectBtnClicked = function(itemStruct)
  Module.Looting:InspectHighValueItem(itemStruct, true)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1151-1154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnPutInCollectionItemBtnClicked]
ItemDetailLogic_Linker.OnPutInCollectionItemBtnClicked = function(itemStruct)
  Module.CollectionRoom:DoPlaceItemToCabinet(itemStruct)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1157-1160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnUnLoadCollectionItemBtnClicked]
ItemDetailLogic_Linker.OnUnLoadCollectionItemBtnClicked = function(itemStruct)
  Module.CollectionRoom:UnShelveDIYCabinet(itemStruct)
  Module.ItemDetail:CloseItemDetailPanel()
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1168-1185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnOpenRedEnvelopeBtnClicked]
ItemDetailLogic_Linker.OnOpenRedEnvelopeBtnClicked = function(itemStruct)
  local itemFeature = itemStruct:GetFeature(EFeatureType.Default)
  local bIsValid = isvalid(itemFeature) and itemFeature.IsHongBao
  if not bIsValid then
    logerror("ItemDetailLogic.OnOpenRedEnvelopeBtnClicked -- itemStruct.id: ", itemStruct.id, ", is not hongbao!!!")
    return
  end
  local bIsHongbao = itemFeature:IsHongBao()
  if not bIsHongbao then
    logerror("ItemDetailLogic.OnOpenRedEnvelopeBtnClicked -- itemStruct.id: ", itemStruct.id, ", is not hongbao!!!")
    return
  end
  local itemGID = itemStruct.gid
  local gids = {itemGID}
  Server.CollectionServer:RequestOpenHongbao2026(gids)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1188-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnCopyWeaponShareCodeBtnClicked]
ItemDetailLogic_Linker.OnCopyWeaponShareCodeBtnClicked = function(itemStruct)
  local bIsValid = isvalid(itemStruct) and itemStruct.GetRawPropInfo
  if not bIsValid then
    return
  end
  local propInfo = itemStruct:GetRawPropInfo()
  bIsValid = isvalid(propInfo)
  if not bIsValid then
    return
  end
  local RecID = WeaponAssemblyTool.GetWeaponIDByPropInfo(propInfo)
  local weaponNameStr = ItemConfigTool.GetItemName(RecID)
  local slotGroupID = Server.ArmedForceServer:GetGroupIDFromUIContext()
  local modeStr = Module.Gunsmith:GetModelString(slotGroupID)
  local modeType = Module.Gunsmith:GetSolutionWAssemblyTypeByGroupID(slotGroupID)
  local weaponSelfPlayerID = WeaponAssemblyTool.GetBindPlayerByPropInfo(propInfo)
  local bIsSelf = weaponSelfPlayerID == Server.AccountServer:GetPlayerId()
  if bIsSelf then
    weaponSelfPlayerID = nil
  end

  local function fCallBack(res)
    local bIsValid = isvalid(res)
    if not bIsValid then
      return
    end
    local shareCode = res.sharing_code
    bIsValid = shareCode ~= nil and string.len(shareCode) ~= 0
    if not bIsValid then
      return
    end
    ULuautils.ClipboardCopy(tostring(shareCode))
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithSolutionShareUICopySuccessText)
  end

  Server.GunsmithServer:CSWeaponAssemblyGetSharingCodeReq(propInfo, weaponNameStr, modeStr, modeType, weaponSelfPlayerID, fCallBack)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1230-1232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnFindSimilarSkinsBtnClicked]
ItemDetailLogic_Linker.OnFindSimilarSkinsBtnClicked = function(itemStruct)
  Module.Market:SearchSimilarMysticalSkin(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1235-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnFootballClearSignatureClicked]
ItemDetailLogic_Linker.OnFootballClearSignatureClicked = function(itemStruct)
  Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.FootballClearSignature)

  local function fOnCancel()
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.cancel)
  end

  local function fOnConfim()
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.FootballClearSignature)
  end

  Module.CommonTips:ShowConfirmWindow(Module.ItemDetail.Config.Loc.ItemDetailFootballClearSignatureTips, fOnConfim, fOnCancel)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1249-1265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:DoPlaceWeaponToTargetSlot]
ItemDetailLogic_Linker.DoPlaceWeaponToTargetSlot = function(item, weaponSlotType)
  if item == nil then
    return
  end
  if item:GetFeatureType() ~= EFeatureType.Weapon then
    return
  end
  local targetWeaponSlot = Server.InventoryServer:GetSlot(weaponSlotType)
  if targetWeaponSlot ~= nil and ItemOperaTool.DoPlaceItem(item, targetWeaponSlot, true) == true then
    Module.CommonWidget:BeginToFocusItemView(item)
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1267-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnEquipMainWeaponLeftClicked]
ItemDetailLogic_Linker.OnEquipMainWeaponLeftClicked = function(item)
  if item == nil then
    return
  end
  ItemDetailLogic.DoPlaceWeaponToTargetSlot(item, ESlotType.MainWeaponLeft)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1275-1281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:OnEquipMainWeaponRightClicked]
ItemDetailLogic_Linker.OnEquipMainWeaponRightClicked = function(item)
  if item == nil then
    return
  end
  ItemDetailLogic.DoPlaceWeaponToTargetSlot(item, ESlotType.MainWeaponRight)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1283-1303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetEquipMainWeaponTxt]
ItemDetailLogic_Linker.GetEquipMainWeaponTxt = function(item, weaponSlotType)
  if item == nil then
    return Module.ItemDetail.Config.Loc.equip
  end
  local targetWeaponSlot = Server.InventoryServer:GetSlot(weaponSlotType)
  if targetWeaponSlot then
    local ItemInSlot = targetWeaponSlot:GetEquipItem()
    if ItemInSlot then
      return string.format("%s %s", Module.ItemDetail.Config.Loc.Replace, ItemInSlot.shortName)
    end
  end
  local slotName = Module.Inventory.Config.SlotNameMapping[weaponSlotType]
  local equipSlotTxt = Module.ItemDetail.Config.Loc.equip
  if slotName then
    equipSlotTxt = string.format("%s %s", Module.ItemDetail.Config.Loc.equip, slotName)
  end
  return equipSlotTxt
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1305-1311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetEquipMainWeaponLeftTxt]
ItemDetailLogic_Linker.GetEquipMainWeaponLeftTxt = function(item)
  if item == nil then
    return nil
  end
  return ItemDetailLogic.GetEquipMainWeaponTxt(item, ESlotType.MainWeaponLeft)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1313-1315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetCollectionRoomPutInTxt]
ItemDetailLogic_Linker.GetCollectionRoomPutInTxt = function()
  return Module.CollectionRoom.Config.Loc.PutInTxt
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1317-1323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:GetEquipMainWeaponRightTxt]
ItemDetailLogic_Linker.GetEquipMainWeaponRightTxt = function(item)
  if item == nil then
    return nil
  end
  return ItemDetailLogic.GetEquipMainWeaponTxt(item, ESlotType.MainWeaponRight)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1326-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:TransItemToChestOrPocket]
ItemDetailLogic_Linker.TransItemToChestOrPocket = function(itemStruct)
  loginfo("ItemDetailLogic.TransItem To Chest, item id:", itemStruct.id)
  if not ItemDetailLogic._CheckTransValid(itemStruct) then
    return
  end
  local bHasChestHanging = Server.InventoryServer:GetChestHangingItem()
  if bHasChestHanging then
    local Slot = Server.InventoryServer:GetSlot(ESlotType.ChestHangingContainer, ItemOperaTool.GetSelfSlotGroup())
    if ItemOperaTool.DoCarryItem(itemStruct, Slot, false) then
      Module.ItemDetail:CloseItemDetailPanel()
      if IsHD() then
        Module.CommonWidget:BeginToFocusItemView(itemStruct)
      end
      return
    end
  end
  local Slot = Server.InventoryServer:GetSlot(ESlotType.Pocket, ItemOperaTool.GetSelfSlotGroup())
  if ItemOperaTool.DoCarryItem(itemStruct, Slot, true) then
    Module.ItemDetail:CloseItemDetailPanel()
    if IsHD() then
      Module.CommonWidget:BeginToFocusItemView(itemStruct)
    end
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1365-1383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:TransItemToBag]
ItemDetailLogic_Linker.TransItemToBag = function(itemStruct)
  loginfo("ItemDetailLogic.TransItem To Bag, item id:", itemStruct.id)
  if not ItemDetailLogic._CheckTransValid(itemStruct) then
    return
  end
  local Slot = Server.InventoryServer:GetSlot(ESlotType.BagContainer, ItemOperaTool.GetSelfSlotGroup())
  if ItemOperaTool.DoPlaceItem(itemStruct, Slot, true) then
    Module.ItemDetail:CloseItemDetailPanel()
    if IsHD() then
      Module.CommonWidget:BeginToFocusItemView(itemStruct)
    end
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1386-1416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:TransItemToCardBag]
ItemDetailLogic_Linker.TransItemToCardBag = function(itemStruct)
  loginfo("ItemDetailLogic.TransItem To CardBag, item id:", itemStruct.id)
  if not ItemDetailLogic._CheckTransValid(itemStruct) then
    return
  end
  local slot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  local equipSlot = Server.InventoryServer:GetSlot(slot:GetContainerType())
  local safeboxItem = equipSlot and equipSlot:GetEquipItem()
  local equipmentFeature = safeboxItem and safeboxItem:GetFeature()
  if not equipmentFeature or equipmentFeature:GetExpiredStatus() then
    Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.ExpiredTips)
    return
  end
  local bMatch = ItemOperaTool.VerifyItemForTargetSlot(itemStruct, slot, true)
  if not bMatch then
    return
  end
  if ItemOperaTool.DoPlaceItem(itemStruct, slot, true) then
    Module.ItemDetail:CloseItemDetailPanel()
    if IsHD() then
      Module.CommonWidget:BeginToFocusItemView(itemStruct)
    end
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1419-1453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:TransItemToSafebox]
ItemDetailLogic_Linker.TransItemToSafebox = function(itemStruct)
  loginfo("ItemDetailLogic.TransItem To Safebox, item id:", itemStruct.id)
  if not ItemDetailLogic._CheckTransValid(itemStruct) then
    return
  end
  local slot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer)
  local equipSlot = Server.InventoryServer:GetSlot(slot:GetContainerType())
  local safeboxItem = equipSlot and equipSlot:GetEquipItem()
  local equipmentFeature = safeboxItem and safeboxItem:GetFeature()
  if not equipmentFeature or equipmentFeature:GetExpiredStatus() then
    if Server.GameModeServer:CheckCurrentMatchModeIsArena() then
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.ExpiredNonsupportTips)
    else
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.ExpiredTips)
    end
    return
  end
  local bMatch = ItemOperaTool.VerifyItemForTargetSlot(itemStruct, slot, true)
  if not bMatch then
    return
  end
  if ItemOperaTool.DoPlaceItem(itemStruct, slot, true) then
    Module.ItemDetail:CloseItemDetailPanel()
    if IsHD() then
      Module.CommonWidget:BeginToFocusItemView(itemStruct)
    end
  end
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1456-1459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:TransItemToRemove]
ItemDetailLogic_Linker.TransItemToRemove = function(itemStruct)
  loginfo("ItemDetailLogic.TransItem To Remove, item id:", itemStruct.id)
  ItemDetailLogic.OnDropBtnClicked(itemStruct)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1462-1464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:InspectFootball]
ItemDetailLogic_Linker.InspectFootball = function(itemStruct)
  Module.Looting:InspectHighValueItem(itemStruct, false, true)
end

-- Original source @ItemDetailLogic_BtnClick.lua, lines 1466-1468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.Logic.ItemDetailLogic_Linker][string:CreateFootballGoal]
ItemDetailLogic_Linker.CreateFootballGoal = function(itemStruct)
  Module.Looting:InspectHighValueItem(itemStruct, true, true)
end

return ItemDetailLogic_Linker
