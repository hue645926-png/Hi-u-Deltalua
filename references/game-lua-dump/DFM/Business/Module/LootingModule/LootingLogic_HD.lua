-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingLogic_HD
-- Debug sources: @LootingLogic_HD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingLogic_HD = {}

-- Original source @LootingLogic_HD.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic_HD][string:CloseTransferItemBtnListPanel].<upvalue:getField>
LootingLogic_HD.CloseTransferItemBtnListPanel = function()
  return Module.Looting.Field
end

-- Original source @LootingLogic_HD.lua, lines 16-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic_HD][string:CheckScrollBoxMaskLogic]
LootingLogic_HD.CheckScrollBoxMaskLogic = function(scrollBox, scrollMask)
  local offset = scrollBox:GetScrollOffset()
  local maxOffset = scrollBox:GetScrollOffsetOfEnd()
  local tolerance = 1
  if maxOffset > offset + tolerance then
    scrollMask:SelfHitTestInvisible()
  else
    scrollMask:Collapsed()
  end
end

-- Original source @LootingLogic_HD.lua, lines 29-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic_HD][string:CreateTransferItemBtnList]
LootingLogic_HD.CreateTransferItemBtnList = function(item)
  if not item.InSlot then
    return
  end
  if not IsHD() then
    return
  end
  local isAdapter = false
  local isBlindBox = false
  local isWeapon = false
  local isPoorWeapon = false
  local isRandomGift = false
  local itemFeature = item:GetFeature()
  local featureType = itemFeature:GetFeatureType()
  local isKeyChain = false
  local isBullet = false
  local isKey = false
  local isHealth = false
  local isCollectableItem = false
  local isChest = false
  local isHelmet = false
  local isBreastPlate = false
  local isBag = false
  if featureType == EFeatureType.Equipment then
    isKeyChain = itemFeature:IsKeyChain()
    isChest = itemFeature:IsChestHanging()
    isHelmet = itemFeature:IsHelmet()
    isBreastPlate = itemFeature:IsBreastPlate()
    isBag = itemFeature:IsBag()
  elseif featureType == EFeatureType.Reward then
    isBlindBox = itemFeature:IsBlindBox()
    isRandomGift = itemFeature:IsRandomGift()
  elseif featureType == EFeatureType.Default then
    isCollectableItem = itemFeature:IsCollectableItem()
  elseif featureType == EFeatureType.Weapon then
    isWeapon = itemFeature:IsWeapon()
    isPoorWeapon = itemFeature:IsPoorWeapon()
  elseif featureType == EFeatureType.Adapter then
    isAdapter = itemFeature:IsAdapter()
  elseif featureType == EFeatureType.Bullet then
    isBullet = true
  elseif featureType == EFeatureType.Health then
    isHealth = true
  elseif featureType == EFeatureType.Key then
    isKey = true
  end
  local btnTypeList = {}

  local function AddBtnTypeList(btnType, isRec)
    isRec = setdefault(isRec, false)
    local copyBtnType = simpleclone(btnType)
    copyBtnType.isRec = isRec
    table.insert(btnTypeList, copyBtnType)
  end

  local itemNeedTransferType = Module.CommonWidget:GetItemNeedTransferType(item)
  if itemNeedTransferType == Module.CommonWidget.Config.EItemTransferType.None then
    return nil
  end
  local MainWeaponTypes = {
    ItemConfig.EWeaponItemType.Rifle,
    ItemConfig.EWeaponItemType.Submachine,
    ItemConfig.EWeaponItemType.Shotgun,
    ItemConfig.EWeaponItemType.LightMachine,
    ItemConfig.EWeaponItemType.PrecisionShootingRifle,
    ItemConfig.EWeaponItemType.Sniper
  }
  local bIsMainWeaponItem = false
  if isWeapon then
    bIsMainWeaponItem = table.contains(MainWeaponTypes, item.itemSubType)
  end
  if bIsMainWeaponItem then
    local mainWeaponLeftSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft)
    local mainWeaponRightSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight)
    if mainWeaponLeftSlot and mainWeaponLeftSlot:GetEquipItem() ~= nil then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.ReplaceMainWeaponLeft)
    else
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipMainWeaponLeft)
    end
    if mainWeaponRightSlot and mainWeaponRightSlot:GetEquipItem() ~= nil then
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.ReplaceMainWeaponRight)
    else
      AddBtnTypeList(Module.ItemDetail.Config.ButtonType.EquipMainWeaponRight)
    end
  else
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.TransToChestOrPocket)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.TransToBag)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.TransToCardBag)
    AddBtnTypeList(Module.ItemDetail.Config.ButtonType.TransToSafeBox)
  end
  return btnTypeList
end

-- Original source @LootingLogic_HD.lua, lines 133-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic_HD][string:OpenTransferItemBtnListPanel]
LootingLogic_HD.OpenTransferItemBtnListPanel = function(refWidget, alignPosition)
  local item = refWidget.item
  local btnTypeList = LootingLogic.CreateTransferItemBtnList(item)
  if btnTypeList == nil then
    Module.CommonWidget:SetOpenedPopItemView(nil)
    return
  end

  local function OpenTransferItemBtnListPanel()
    local function fCustomCloseCallback()
      getField().transferItemBtnListPanleItem = nil
      
      if refWidget then
        Module.Looting:DoSelectItem(refWidget, false)
      end
    end
    
    getField().transferItemBtnListPanleItem = item
    local customData = {itemWidget = refWidget}
    Module.ItemDetail:OpenTransferItemBtnListPanel(item, btnTypeList, alignPosition, fCustomCloseCallback, nil, customData)
  end

  OpenTransferItemBtnListPanel()
end

-- Original source @LootingLogic_HD.lua, lines 161-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic_HD][string:CloseTransferItemBtnListPanel]
LootingLogic_HD.CloseTransferItemBtnListPanel__L161_165 = function(item)
  if not item or getField().transferItemBtnListPanleItem == item then
    Module.ItemDetail:CloseTransferItemBtnListPanel()
  end
end

return LootingLogic_HD
