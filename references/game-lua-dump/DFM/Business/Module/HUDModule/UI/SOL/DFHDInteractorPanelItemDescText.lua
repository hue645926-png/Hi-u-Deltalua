-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText
-- Debug sources: @DFHDInteractorPanelItemDescText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DFHDInteractorPanelItemDescText = {}

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:OnHide].<upvalue:log>
DFHDInteractorPanelItemDescText.OnHide = function(...)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 22-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:Ctor]
DFHDInteractorPanelItemDescText.Ctor = function(self)
  log("Ctor")
  self.descText = self:Wnd("DescText", UITextBlock)
  local gameInst = GetGameInstance()
  UDFMGameplayDelegates.Get(gameInst).RefreshDFHDInteractorPanelItemDesc:Add(DFHDInteractorPanelItemDescText.OnRefreshDesc, self)
  self:SetIsIgnoreWorldForceGc(true)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 34-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:OnRefreshDesc]
DFHDInteractorPanelItemDescText.OnRefreshDesc = function(self, itemID)
  if itemID == 0 then
    self:SetVisibility(ESlateVisibility.Hidden)
  else
    self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  if itemID <= 0 then
    return
  end
  log("OnRefreshDesc, itemID = ", tostring(itemID))
  if itemID == 111 then
    self:SetIsIgnoreWorldForceGc(false)
    local gameInst = GetGameInstance()
    UDFMGameplayDelegates.Get(gameInst).RefreshDFHDInteractorPanelItemDesc:Remove(DFHDInteractorPanelItemDescText.OnRefreshDesc, self)
    return
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local itemSubType = ItemHelperTool.GetSubTypeById(itemID)
  if ItemHelperTool.IsArmedForceUniquePropById(itemID) then
    self:RefreshDesc_ArmedForce(itemID, itemMainType, itemSubType)
  elseif itemMainType == EItemType.Medicine then
    self:RefreshDesc_Medicine(itemID, itemMainType, itemSubType)
  elseif itemMainType == EItemType.CollectionProp or itemMainType == EItemType.WeaponSkin then
    self:RefreshDesc_Collectable(itemID, itemMainType, itemSubType)
  elseif itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver or itemMainType == EItemType.PoorWeapon or itemMainType == EItemType.WeaponSkin then
    self:RefreshDesc_Weapon(itemID, itemMainType, itemSubType)
  elseif itemMainType == EItemType.Bullet then
    self:RefreshDesc_Bullet(itemID, itemMainType, itemSubType)
  elseif itemMainType == EItemType.Equipment or itemMainType == EItemType.ExtendItem and itemSubType ~= 11 then
    self:RefreshDesc_Equipment(itemID, itemMainType, itemSubType)
  elseif itemMainType == EItemType.Adapter and itemSubType ~= ItemConfig.EAdapterItemType.Ammo then
    self:RefreshDesc_Adapter(itemID, itemMainType, itemSubType)
  elseif itemMainType == EItemType.CollectableItem and itemSubType == ECollectableType.Key then
    self:RefreshDesc_Key(itemID, itemMainType, itemSubType)
  else
    self:RefreshDesc_ItemDesc(itemID, itemMainType, itemSubType)
  end
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 80-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_ArmedForce]
DFHDInteractorPanelItemDescText.RefreshDesc_ArmedForce = function(self, itemID, itemMainType, itemSubType)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local itemCfg = ItemConfigTool.GetItemArmedForceCfgNew(itemID)
  local descTable = {}
  if armedForceMode == EArmedForceMode.MP and itemCfg then
    table.insert(descTable, {
      desc = itemCfg.SOLCD,
      extra = itemCfg.SOLDefaultNum
    })
  elseif itemCfg then
    table.insert(descTable, {
      desc = itemCfg.MPCD,
      extra = itemCfg.MPDefaultNum
    })
  end
  self:DoRefreshDescText(descTable)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 94-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_Medicine]
DFHDInteractorPanelItemDescText.RefreshDesc_Medicine = function(self, itemID, itemMainType, itemSubType)
  local descTable = {}
  local healthFeature = HealthFeature:NewIns()
  healthFeature:InitFromItemId(itemID)
  local ItemHealthInfo = ItemConfigTool.GetHealthInfoById(itemID)
  for _, tag in pairs(ItemHealthInfo.FunctionTags) do
    if tag == EUseItemFunctionType.HP then
      table.insert(descTable, {
        desc = ItemDetailConfig.Loc.addHp,
        extra = ItemHealthInfo.HealAmount
      })
    elseif tag == EUseItemFunctionType.HelmetArmor then
      table.insert(descTable, {
        desc = ItemDetailConfig.Loc.helmetArmor,
        extra = ItemHealthInfo.HealArmor
      })
    elseif tag == EUseItemFunctionType.BodyArmor then
      table.insert(descTable, {
        desc = ItemDetailConfig.Loc.BodyArmor,
        extra = ItemHealthInfo.HealArmor
      })
    elseif tag == EUseItemFunctionType.Health then
      table.insert(descTable, {
        desc = ItemDetailConfig.Loc.addHealth,
        extra = ItemHealthInfo.CureBodyPartNum
      })
    end
  end
  for _, buffId in pairs(healthFeature.displayAddBuffs) do
    local buffCfg = ItemConfigTool.GetBuffById(buffId)
    if buffCfg and buffCfg.Duration > 0 then
      local fullDesc = buffCfg.DisplayName .. tostring(buffCfg.Duration) .. "s"
      table.insert(descTable, {desc = fullDesc})
    end
  end
  if itemMainType == EItemType.Medicine and (ItemHealthInfo.MedicineType == 1 or ItemHealthInfo.MedicineType == 3) then
    table.insert(descTable, {
      desc = ItemDetailConfig.Loc.timeToUse,
      extra = ItemHealthInfo.PreUseTime
    })
  else
    table.insert(descTable, {
      desc = ItemDetailConfig.Loc.timeToUse,
      extra = ItemHealthInfo.TimeToUse
    })
  end
  self:DoRefreshDescText(descTable)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 130-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_Collectable]
DFHDInteractorPanelItemDescText.RefreshDesc_Collectable = function(self, itemID, itemMainType, itemSubType)
  local descTable = {}
  self:DoRefreshDescText(descTable)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 137-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_Weapon]
DFHDInteractorPanelItemDescText.RefreshDesc_Weapon = function(self, itemID, itemMainType, itemSubType)
  local descTable = {}
  local weaponFeature = WeaponFeature:NewIns()
  weaponFeature:InitFromItemId(itemID)
  if weaponFeature:IsKnife() then
  elseif weaponFeature:IsAirBrush() then
  elseif weaponFeature:IsMeleeWeapon() then
  elseif ItemHelperTool.GetMainTypeById(itemID) == EItemType.WeaponSkin then
  else
    local subTypeName = ItemConfig.MapWeaponItemType2Name[itemSubType]
    if subTypeName then
      table.insert(descTable, {desc = subTypeName})
    end
  end
  self:DoRefreshDescText(descTable)
  if itemSubType == ItemConfig.EWeaponItemType.Pistol or itemSubType == ItemConfig.EWeaponItemType.Melee or itemSubType == ItemConfig.EWeaponItemType.EmptyHand or itemSubType == ItemConfig.EWeaponItemType.Throwable then
    self:SetLongWeapon(false)
  else
    self:SetLongWeapon(true)
  end
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 168-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_Bullet]
DFHDInteractorPanelItemDescText.RefreshDesc_Bullet = function(self, itemID, itemMainType, itemSubType)
  local descTable = {}
  local bulletCfg = WeaponHelperTool.GetAmmoConfig(itemID)
  if bulletCfg then
    local level = bulletCfg.PenetrateLevel
    local fullDesc = string.format(Module.HUD.Config.Loc.PenetrateLevel, tostring(level))
    table.insert(descTable, {desc = fullDesc})
  end
  self:DoRefreshDescText(descTable)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 181-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_Equipment]
DFHDInteractorPanelItemDescText.RefreshDesc_Equipment = function(self, itemID, itemMainType, itemSubType)
  local descTable = {}
  local equipmentFeature = EquipmentFeature:NewIns()
  equipmentFeature:InitFromItemId(itemID)
  if equipmentFeature:IsContainerItem() then
    if equipmentFeature:IsBag() or equipmentFeature:IsChestHanging() then
      table.insert(descTable, {
        desc = ItemDetailConfig.Loc.bagSpace,
        extra = equipmentFeature:GetContainerSize()
      })
    else
      table.insert(descTable, {
        desc = ItemDetailConfig.Loc.capacity,
        extra = equipmentFeature:GetContainerSize()
      })
    end
  elseif equipmentFeature:IsBreastPlate() or equipmentFeature:IsHelmet() then
    local fullDesc = string.format(Module.HUD.Config.Loc.ArmorLevel, tostring(equipmentFeature.ArmorLevel))
    table.insert(descTable, {desc = fullDesc})
  end
  self:DoRefreshDescText(descTable)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 201-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_Adapter]
DFHDInteractorPanelItemDescText.RefreshDesc_Adapter = function(self, itemID, itemMainType, itemSubType)
  local descTable = {}
  local subTypeName = ItemConfig.MapAdapterType2Name[itemSubType]
  if subTypeName then
    table.insert(descTable, {desc = subTypeName})
  end
  self:DoRefreshDescText(descTable)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 212-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_Key]
DFHDInteractorPanelItemDescText.RefreshDesc_Key = function(self, itemID, itemMainType, itemSubType)
  local descTable = {}
  local keyInfoData = Module.ItemDetail.Config.KeyInfoConfig[tostring(itemID)]
  if keyInfoData then
    local useLoc = string.format("%s: %s", keyInfoData.MapName, keyInfoData.Area)
    table.insert(descTable, {desc = useLoc})
  end
  self:DoRefreshDescText(descTable)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 224-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:RefreshDesc_ItemDesc]
DFHDInteractorPanelItemDescText.RefreshDesc_ItemDesc = function(self, itemID, itemMainType, itemSubType)
  local descTable = {}
  local itemData = ItemConfigTool.GetItemConfigById(itemID)
  if itemData then
    local description = itemData.Description
    description = ""
    table.insert(descTable, {desc = description})
  end
  self:DoRefreshDescText(descTable)
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 237-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:DoRefreshDescText]
DFHDInteractorPanelItemDescText.DoRefreshDescText = function(self, descTable)
  if #descTable == 0 then
    table.insert(descTable, {desc = ""})
  end
  if not self.SelfHitTestInvisible then
    return
  end
  self:SelfHitTestInvisible()
  if descTable[1].extra then
    self.descText:SetText(descTable[1].desc .. " " .. tostring(descTable[1].extra))
  else
    self.descText:SetText(descTable[1].desc)
  end
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:Destroy]
DFHDInteractorPanelItemDescText.Destroy = function(self)
  log("Destroy")
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:OnOpen]
DFHDInteractorPanelItemDescText.OnOpen = function(self)
  log("OnOpen")
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:OnShow]
DFHDInteractorPanelItemDescText.OnShow = function(self)
  log("OnShow")
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:OnHide]
DFHDInteractorPanelItemDescText.OnHide__L267_269 = function(self)
  log("OnHide")
end

-- Original source @DFHDInteractorPanelItemDescText.lua, lines 271-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.DFHDInteractorPanelItemDescText][string:OnClose]
DFHDInteractorPanelItemDescText.OnClose = function(self)
  log("Close")
  self:SetIsIgnoreWorldForceGc(false)
  local gameInst = GetGameInstance()
  if gameInst and UDFMGameplayDelegates.Get(gameInst) then
    UDFMGameplayDelegates.Get(gameInst).RefreshDFHDInteractorPanelItemDesc:Remove(DFHDInteractorPanelItemDescText.OnRefreshDesc, self)
  end
end

return DFHDInteractorPanelItemDescText
