-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.PresetServer
-- Debug sources: @PresetServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PresetServer = {}

-- Original source @PresetServer.lua, lines 15-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:Ctor]
PresetServer.Ctor = function(self)
  self.Events = {
    evtUsePrePreset = LuaEvent:NewIns("PresetServer.evtUsePrePreset"),
    evtPresetSyncUpdate = LuaEvent:NewIns("PresetServer.evtPresetSyncUpdate"),
    evtCustomOutfitUpdate = LuaEvent:NewIns("PresetServer.evtCustomOutfitUpdate"),
    evtCustomOutfitNameUpdate = LuaEvent:NewIns("PresetServer.evtCustomOutfitNameUpdate")
  }
  self._curLoadedPreset = nil
  self._bQuickBuyLackItems = false
  self._playerPresets = {}
  self._loadLastEquipments = {}
  self._customOutfits = {}
  self._lastGameFlow = nil
end

-- Original source @PresetServer.lua, lines 40-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:OnDestroyServer]
PresetServer.OnDestroyServer = function(self)
end

-- Original source @PresetServer.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:FetchServerData]
PresetServer.FetchServerData = function(self, gameFlowType)
  self:FetchSOLArmedForceLoadOutfit()
  self._lastGameFlow = gameFlowType
end

-- Original source @PresetServer.lua, lines 61-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:OnGameFlowChangeEnter]
PresetServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.LobbySOLChallenge or gameFlowType == EGameFlowStageType.SafeHouse then
    if self._lastGameFlow == nil then
      self:FetchServerData(gameFlowType)
    elseif self._lastGameFlow ~= gameFlowType then
      self:FetchServerData(gameFlowType)
    end
  end
end

-- Original source @PresetServer.lua, lines 74-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:OnLoadingFrontend2Game]
PresetServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self._loadLastEquipments = {}
  self._customOutfits = {}
end

-- Original source @PresetServer.lua, lines 84-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:FetchAllPresets]
PresetServer.FetchAllPresets = function(self, fetchCallBack)
  local req = pb.CSPresetGetPresetsReq:New()
  local OnFetchAllPresets = CreateCallBack(function(self, res)
    if res.result == 0 then
      for _, preset in ipairs(res.preset_array) do
        local newPreset = PresetStruct:NewIns()
        newPreset:InitPresetProtoData(preset)
        self._playerPresets[newPreset.presetId] = newPreset
      end
      if fetchCallBack then
        fetchCallBack()
      end
    end
  end, self)
  req:Request(OnFetchAllPresets)
end

-- Original source @PresetServer.lua, lines 101-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:InitFakePresetItems]
PresetServer.InitFakePresetItems = function(self)
  for _, slotType in pairs(EActualSlotType) do
    local Slot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
    if Slot and Slot:IsDepositorySlot() then
      Slot:ClearItems()
      Slot.Length = 999
    end
  end
  local ItemMainType, tmpItem, targetSlot, propInfo
  local mallShopItems = Server.ShopServer:GetShopItems()
  for _, shopItem in ipairs(mallShopItems) do
    tmpItem = shopItem.item
    propInfo = shopItem:GetRawPropInfo()
    targetSlot = Server.InventoryServer:GetItemDefaultDepositorySlot(ESlotGroup.Preset)
    if propInfo and targetSlot then
      propInfo.loc = {}
      propInfo.loc.pos = targetSlot.SlotType
      propInfo.loc.rotate = false
      propInfo.loc.space_id = 1
      propInfo.loc.start_x = 0
      propInfo.loc.start_y = 0
      propInfo.loc.x = 1
      propInfo.loc.y = 1
      propInfo.num = 1
      Server.InventoryServer:CreateNewItem(propInfo, targetSlot)
    end
  end
  for _, Item in Server.InventoryServer:GetItemsIterator(ESlotGroup.Player) do
    local weaponFeature = Item:GetFeature(EFeatureType.Weapon)
    if weaponFeature and weaponFeature:IsAmmoWeapon() then
      print("fresh gun ---------------:", Item.name)
      propInfo = Item:GetRawPropInfo()
      targetSlot = Server.InventoryServer:GetItemDefaultDepositorySlot(ESlotGroup.Preset)
      Server.InventoryServer:CreateNewItem(propInfo, targetSlot)
    end
  end
end

-- Original source @PresetServer.lua, lines 151-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:GetPresetById]
PresetServer.GetPresetById = function(self, presetId)
  local preset = self._playerPresets[presetId]
  if not preset then
    loginfo(string.format("preset id [%d] not found", presetId))
  end
  return preset
end

-- Original source @PresetServer.lua, lines 162-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:LoadPresetById]
PresetServer.LoadPresetById = function(self, presetId)
  self._curLoadedPreset = self:GetPresetById(presetId)
  if self._curLoadedPreset then
    self._curLoadedPreset:LoadPreset()
  else
  end
  return self._curLoadedPreset
end

-- Original source @PresetServer.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:GetCurLoadedPreset]
PresetServer.GetCurLoadedPreset = function(self)
  return self._curLoadedPreset
end

-- Original source @PresetServer.lua, lines 175-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:ReloadCurPreset]
PresetServer.ReloadCurPreset = function(self)
  if self._curLoadedPreset then
    self._curLoadedPreset:LoadPreset()
  end
end

-- Original source @PresetServer.lua, lines 181-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:SaveCurPreset]
PresetServer.SaveCurPreset = function(self, callbackIns)
  if self._curLoadedPreset then
    self._curLoadedPreset:SavePreset(true, callbackIns)
  end
end

-- Original source @PresetServer.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:CheckIsManuelPreset]
PresetServer.CheckIsManuelPreset = function(self)
  local CurLoadedPreset = self._curLoadedPreset
end

-- Original source @PresetServer.lua, lines 191-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:BuildPresetFromCurSlots]
PresetServer.BuildPresetFromCurSlots = function(self)
  local preset = PresetStruct:NewIns()
  preset.presetId = -1
  preset.presetName = "Temp Preset"
  preset.presetStyle = -1
  preset.bIsLocked = false
  preset:SetAllEquipmentBindList({})
  local presetSlot
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) then
      presetSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Preset)
      if ItemHelperTool.IsEquipmentSlotType(slotType) then
        local PresetItem = presetSlot:GetEquipItem()
        if PresetItem then
          if preset:GetBindListBySlotType(slotType) == nil then
            preset:SetBindListBySlotType(slotType, {})
          end
          preset:AddToBindListBySlotType(slotType, PresetItem.rawPropInfo)
          print("[PresetStruct] Equipment Slot Preset Item", PresetItem.name, PresetItem.num)
        end
      elseif ItemHelperTool.IsContainerSlotType(slotType) then
        local PresetContainItems = presetSlot:GetItems()
        for i, containItem in ipairs(PresetContainItems) do
          if containItem then
            if preset:GetBindListBySlotType(slotType) == nil then
              preset:SetBindListBySlotType(slotType, {})
            end
            preset:AddToBindListBySlotType(slotType, containItem.rawPropInfo)
            print("[PresetStruct] Container Slot Preset Item", containItem.name, containItem.num)
          end
        end
      end
    end
  end
  return preset
end

-- Original source @PresetServer.lua, lines 232-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:GetIsQuickBuy]
PresetServer.GetIsQuickBuy = function(self)
  return self._bQuickBuyLackItems
end

-- Original source @PresetServer.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:SetIsQuickBuy]
PresetServer.SetIsQuickBuy = function(self, bQuickBuyLackItems)
  self._bQuickBuyLackItems = bQuickBuyLackItems
end

-- Original source @PresetServer.lua, lines 245-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:ApplyPreset]
PresetServer.ApplyPreset = function(self, preset, buyItems)
  local itemsEquipped, items2Equip, items2Carry, items2Buy = self:_GenItemsOperaList(preset, buyItems)
  self:_HandleOldEquipedItems(itemsEquipped)
  self:_HandleItemsNeedToEquip(items2Equip)
  self:_HandleItemsNeedToCarry(items2Carry)
  if items2Buy and next(items2Buy) then
    self:_HandleItemsNeedToBuy(preset, items2Buy)
  else
    self:_OnUsePresetFinished()
  end
end

-- Original source @PresetServer.lua, lines 262-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:_GenItemsOperaList]
PresetServer.GenItemsOperaList = function(self, preset, buyItems)
  local tempSlot = Server.InventoryServer:GetSlot(ESlotType.TempContainer)

  local function fCheckItemShouldBuy(Item)
    for _, BuyItem in ipairs(buyItems) do
      if ItemBaseTool.CompareItem(Item, BuyItem) then
        return true
      end
    end
    return false
  end

  local tempSlot = Server.InventoryServer:GetSlot(ESlotType.TempContainer)
  local itemsEquipped, items2Equip, items2Carry, items2Buy = {}, {}, {}, {}
  for slotType, propInfoList in pairs(preset._mapType2EquipmentBindList) do
    if ItemHelperTool.IsEquipmentSlotType(slotType) then
      local propInfo = propInfoList[1]
      local newItem = ItemBase:New(propInfo.id, propInfo.num, propInfo.gid, false)
      newItem:SetRawPropInfo(propInfo)
      local matchItem = Server.InventoryServer:FindMatchPresetItem(newItem)
      if matchItem and items2Carry[matchItem] == nil and items2Equip[matchItem] == nil then
        if matchItem.num == newItem.num then
          if matchItem:IsEquipped() then
            itemsEquipped[matchItem] = slotType
          else
            items2Equip[matchItem] = slotType
          end
        else
          items2Buy[newItem] = slotType
        end
      else
        if fCheckItemShouldBuy(newItem) then
          items2Buy[newItem] = slotType
        else
        end
      end
    elseif ItemHelperTool.IsContainerSlotType(slotType) then
      for i, propInfo in ipairs(propInfoList) do
        local newItem = ItemBase:New(propInfo.id, propInfo.num, propInfo.gid, false)
        newItem:SetRawPropInfo(propInfo)
        local matchItem = Server.InventoryServer:FindMatchPresetItem(newItem)
        if matchItem and items2Carry[matchItem] == nil and items2Equip[matchItem] == nil then
          if matchItem.num ~= newItem.num then
            items2Buy[newItem] = slotType
          else
            items2Carry[matchItem] = slotType
          end
        else
          if fCheckItemShouldBuy(newItem) then
            items2Buy[newItem] = slotType
          else
          end
        end
      end
    end
  end
  return itemsEquipped, items2Equip, items2Carry, items2Buy
end

-- Original source @PresetServer.lua, lines 319-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:_HandleOldEquipedItems]
PresetServer.HandleOldEquipedItems = function(self, itemsEquipped)
  for _, slotType in pairs(EActualSlotType) do
    if ItemHelperTool.IsPresetSlotType(slotType) and ItemHelperTool.IsEquipmentSlotType(slotType) then
      local Slot = Server.InventoryServer:GetSlot(slotType)
      if slotType == ESlotType.ChestHanging or slotType == ESlotType.Bag or slotType == ESlotType.SafeBox or slotType == ESlotType.KeyChain then
        local containerSlot = Server.InventoryServer:GetRefContainerSlot(Slot)
        for _, Item in ipairs(containerSlot:GetItems()) do
          loginfo("*****[PresetServer]", containerSlot.SlotType, "Equip Operation UnCarry Container Item:", Item.name, Item.num)
          ItemOperaTool.DoUnEquipItem(Item)
        end
      end
      local EquipItem = Slot:GetEquipItem()
      if EquipItem and slotType ~= ESlotType.SafeBox and slotType ~= ESlotType.KeyChain and slotType ~= ESlotType.Hero and not itemsEquipped[EquipItem] and EquipItem and EquipItem.id ~= ItemConfig.DEFAULT_CONTAINER_ID then
        ItemOperaTool.DoUnEquipItem(EquipItem)
      end
    end
  end
  Server.InventoryServer:SyncInventoryChanged(nil, {allow_partly = true})
end

-- Original source @PresetServer.lua, lines 350-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:_HandleItemsNeedToEquip]
PresetServer.HandleItemsNeedToEquip = function(self, items2Equip)
  for Item, targetSlotType in pairs(items2Equip) do
    local targetSlot = Server.InventoryServer:GetSlot(targetSlotType)
    loginfo("*****[PresetServer]", targetSlotType, "Equip Always Own Item:", Item.name, Item.num)
    ItemOperaTool.DoEquipItem(Item, targetSlot)
  end
  Server.InventoryServer:SyncInventoryChanged(nil, {allow_partly = true})
end

-- Original source @PresetServer.lua, lines 359-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:_HandleItemsNeedToCarry]
PresetServer.HandleItemsNeedToCarry = function(self, items2Carry)
  for Item, targetSlotType in pairs(items2Carry) do
    local targetSlot = Server.InventoryServer:GetSlot(targetSlotType)
    loginfo("*****[PresetServer]", targetSlotType, "Carry Always Own Item:", Item.name, Item.num)
    ItemOperaTool.DoCarryItem(Item, targetSlot)
  end
  Server.InventoryServer:SyncInventoryChanged(nil, {allow_partly = true})
end

-- Original source @PresetServer.lua, lines 368-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:_HandleItemsNeedToBuy]
PresetServer.HandleItemsNeedToBuy = function(self, preset, items2Buy)
  local buyReq = pb.CSMallBatchBuyReq:New()
  buyReq.props = {}
  buyReq.exchange_type = EShopOptType.Purchase
  buyReq.entrance_type = LogAnalysisTool.EMallExtranceType.Equipment
  local totalPrice = 0
  for Item, targetSlotType in pairs(items2Buy) do
    if Server.ShopServer:CheckItemIdIsOnSell(Item.id) then
      local mallPropInfo = Server.ShopServer:GetItemMallProp(Item.id)
      if ItemHelperTool.IsEquipmentSlotType(targetSlotType) then
        mallPropInfo.prop_info.components = preset._mapType2EquipmentBindList[targetSlotType][1].components
      end
      mallPropInfo.prop_info.num = Item.num
      mallPropInfo.prop_info.position = targetSlotType
      mallPropInfo.prop_info.loc.space_id = 0
      loginfo("*****[PresetServer]", targetSlotType, "Buy New Item:", Item.name, Item.num)
      table.insert(buyReq.props, mallPropInfo)
      totalPrice = totalPrice + Server.ShopServer:GetShopBuyPriceByItem(Item)
    else
      loginfo("*****[PresetServer]", targetSlotType, "Buy New [Not launched] Item:", Item.name)
    end
  end
  buyReq.total_prices = Server.ShopServer:GenTotalPricesForReq(totalPrice)
  if #buyReq.props > 0 and not table.isempty(buyReq.props) then
    local function OnBuyFin(BuyRes)
      if BuyRes.result == 0 then
      end
      self:_OnUsePresetFinished()
    end
    
    buyReq:Request(OnBuyFin)
  else
    self:_OnUsePresetFinished()
  end
end

-- Original source @PresetServer.lua, lines 405-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:_OnUsePresetFinished]
PresetServer.OnUsePresetFinished = function(self)
  loginfo("Apply preset succeed.")
  LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.ApplyPresetSuccessfully)
  Server.InventoryServer:SetEditMode(EEditMode.Normal)
  self:CheckIsManuelPreset()
end

-- Original source @PresetServer.lua, lines 415-447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:SyncPresetById]
PresetServer.SyncPresetById = function(self, presetId, callbackIns)
  local preset = self:GetPresetById(presetId)
  local req = pb.CSPresetUpdatePresetReq:New()
  req.id = preset.presetId
  req.preset = preset.rawPresetData
  req.preset.id = preset.presetId
  req.preset.name = preset.presetName
  req.preset.style = preset.presetStyle
  req.preset.bIsLocked = preset.bIsLocked
  req.preset.bind_array = {}
  for slotType, propInfoList in pairs(preset:GetAllEquipmentBindList()) do
    if propInfoList then
      for i, propInfo in ipairs(propInfoList) do
        propInfo.position = slotType
      end
      table.insert(req.preset.bind_array, {position = slotType, equipment = propInfoList})
      if ItemHelperTool.IsContainerSlotType(slotType) then
        print("save to container preset items", presetId, slotType, propInfoList)
        editordump(propInfoList)
      end
    end
  end

  local function callback()
    if callbackIns then
      callbackIns()
    end
    self:LoadPresetById(presetId)
    self.Events.evtPresetSyncUpdate:Invoke(presetId)
  end

  req:Request(callback)
end

-- Original source @PresetServer.lua, lines 452-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:DoUsePrePreset]
PresetServer.DoUsePrePreset = function(self)
  local function OnCSPresetGetLastOutfitDescRes(res)
    if res.result == 0 and res.outfit_desc and res.outfit_desc.bind_array then
      print("上次配装----------------")
      
      editordump(res.outfit_desc.bind_array)
      if 0 < #res.outfit_desc.bind_array then
        local prePreset = PresetStruct:NewIns()
        prePreset:InitPresetProtoData(res.outfit_desc)
        prePreset:LoadPreset()
        self.Events.evtUsePrePreset:Invoke(prePreset)
      else
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.NoPrePreset)
      end
    end
  end

  local req = pb.CSPresetGetLastOutfitDescReq:New()
  req:Request(OnCSPresetGetLastOutfitDescRes)
end

-- Original source @PresetServer.lua, lines 474-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:GetPlayerPresets]
PresetServer.GetPlayerPresets = function(self)
  return self._playerPresets
end

-- Original source @PresetServer.lua, lines 483-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:SaveCurrentToPresetById]
PresetServer.SaveCurrentToPresetById = function(self, presetId, presetName)
  local preset = self._playerPresets[presetId]
  if not preset then
    loginfo(string.format("Preset id [%d] not found", presetId))
  end

  local function OnSaveFinCallback(res)
    if res.result == 0 then
      preset:UpdatePresetProtoData(res.preset)
      self.Events.evtPresetSyncUpdate:Invoke(preset.presetId)
      LuaGlobalEvents.evtServerShowTip:Invoke(string.format(ServerTipCode.SaveToPresetSuccess, preset.presetName))
    end
  end

  local req = pb.CSPresetSaveOutfitAsPresetReq:New()
  req.id = preset.presetId
  req.name = presetName
  req:Request(OnSaveFinCallback)
end

-- Original source @PresetServer.lua, lines 505-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:FetchSOLArmedForceLoadOutfit]
PresetServer.FetchSOLArmedForceLoadOutfit = function(self)
  local req = pb.CSArmedforceLoadOutfitReq:New()

  local function fOnArmedforceLoadOutfitRes(res)
    if res.result == 0 then
      self._loadLastEquipments = res.last_equipments
      for _, equipPosition in ipairs(self._loadLastEquipments) do
        local pos = equipPosition.position
        if pos == ESlotType.Helmet or pos == ESlotType.BreastPlate then
          local propInfo = equipPosition.load_props[1]
          if propInfo then
            local armorInfo
            if pos == ESlotType.Helmet then
              armorInfo = ItemConfigTool.GetHelmetArmorFunctionById(propInfo.id)
            elseif pos == ESlotType.BreastPlate then
              armorInfo = ItemConfigTool.GetBodyArmorFunctionById(propInfo.id)
            end
            if armorInfo then
              local rawDurability = armorInfo.MaxDurability
              propInfo.health = rawDurability
              propInfo.health_max = rawDurability
            end
          end
        elseif pos >= ESlotType.MainWeaponLeft and pos <= ESlotType.MainWeaponRight then
          local propInfo = equipPosition.load_props[1]
          if propInfo and propInfo.gid == 0 then
            propInfo.gid = GetGid()
          end
        end
      end
      self._customOutfits = {}
      for _, customOutfit in ipairs(res.outfit_list) do
        local index = customOutfit.index
        local name = customOutfit.name
        local items = customOutfit.items
        self._customOutfits[index] = customOutfit
      end
    else
      loginfo("[ ArmedForce ] Can not FetchArmedForceLoadLastEquipment")
    end
  end

  req.mode = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and GameMode.MODE_ROLL or GameMode.MODE_SOL
  req:Request(fOnArmedforceLoadOutfitRes, {bNeedResendAfterReconnected = true})
end

-- Original source @PresetServer.lua, lines 567-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:GetSOLArmedForceLoadLastEquipment]
PresetServer.GetSOLArmedForceLoadLastEquipment = function(self)
  return self._loadLastEquipments
end

-- Original source @PresetServer.lua, lines 582-588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:GetSOLArmedForceOutfit]
PresetServer.GetSOLArmedForceOutfit = function(self, index)
  if not index then
    return self._customOutfits
  else
    return self._customOutfits[index]
  end
end

-- Original source @PresetServer.lua, lines 590-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:UpdateOutfitName]
PresetServer.UpdateOutfitName = function(self, index, name)
  local req = pb.CSArmedforceSaveOutfitNameReq:New()

  local function fOnArmedforceSaveOutfitNameRes(res)
    if res.result == 0 then
      local customOutfit = self:GetSOLArmedForceOutfit(res.index)
      customOutfit.name = res.name
      self.Events.evtCustomOutfitNameUpdate:Invoke(res.index)
    else
      logerror("[ PresetServer UpdateOutfitName fail] ", res.result)
    end
  end

  req.index = index
  req.name = name
  req.mode = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and GameMode.MODE_ROLL or GameMode.MODE_SOL
  req:Request(fOnArmedforceSaveOutfitNameRes)
end

-- Original source @PresetServer.lua, lines 607-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:UpdateOutfit]
PresetServer.UpdateOutfit = function(self, index, posItems, durabilityLvls)
  local req = pb.CSArmedforceUpdateOutfitReq:New()

  local function fOnArmedforceUpdateOutfitRes(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SavedSchemeSuccess)
      local customOutfit = self:GetSOLArmedForceOutfit(res.index)
      customOutfit.items = res.props
      customOutfit.name = res.name
      customOutfit.durability_lvls = res.durability_lvls
      self:_DiyPresetSaveProcess()
      self.Events.evtCustomOutfitUpdate:Invoke(res.index)
    else
      logerror("[ PresetServer UpdateOutfit fail] ", res.result)
    end
  end

  req.index = index
  local customOutfit = self:GetSOLArmedForceOutfit(index)
  local schemeIndex = math.clamp(index + 1, 1, math.huge)
  local name = not string.isempty(customOutfit.name) and customOutfit.name or tostring(string.format(ServerTipCode.DefaultPlanString, schemeIndex))
  req.name = name
  req.pos_items = posItems
  req.durability_lvls = durabilityLvls or {}
  req.mode = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and GameMode.MODE_ROLL or GameMode.MODE_SOL
  req:Request(fOnArmedforceUpdateOutfitRes)
end

-- Original source @PresetServer.lua, lines 639-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PresetServer][string:_DiyPresetSaveProcess]
PresetServer.DiyPresetSaveProcess = function(self)
  local num = 0
  for _, customOutfit in pairs(self._customOutfits) do
    if not string.isempty(customOutfit.name) then
      num = num + 1
    end
  end
  LogAnalysisTool.DoSendDiyPresetSaveLog(num)
end

return PresetServer
