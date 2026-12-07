-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool
-- Debug sources: @WeaponAssemblyTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponAssemblyTool = {}

-- Original source @WeaponAssemblyTool.lua, lines 48-59.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetScore]
WeaponAssemblyTool.GetScore = function(desc)
  local score = 0
  if desc then
    local allParts = desc:GetAllParts()
    for index, part in pairs(allParts) do
      local partInfo = ItemConfigTool.GetItemConfigById(part.ItemId)
      if partInfo then
        score = score + partInfo.Score
      end
    end
  end
  return score
end

-- Original source @WeaponAssemblyTool.lua, lines 61-75.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPrice]
WeaponAssemblyTool.GetPrice = function(desc)
  if desc == nil then
    LogUtil.LogTraceback()
    logerror("WeaponAssemblyTool.GetPrice Desc == nil")
    return 0
  end
  local price = 0
  if desc then
    local allParts = desc:GetAllParts()
    for index, part in pairs(allParts) do
      price = price + Server.ShopServer:GetShopLocalBuyPrice(part.ItemId) * part.Num
    end
  end
  return price
end

-- Original source @WeaponAssemblyTool.lua, lines 79-100.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPbWeaponSkinInfoParam2PBSkinInfo]
WeaponAssemblyTool.SetPbWeaponSkinInfoParam2PBSkinInfo = function(cppSkinInfoParam, pbSkinInfo)
  if isinvalid(pbSkinInfo) then
    return
  end
  local skinID = 0
  local skinGID = 0
  local color = 0
  local transmog = false
  if isvalid(cppSkinInfoParam) then
    skinID = cppSkinInfoParam.SkinId
    skinGID = cppSkinInfoParam.SkinGid
    color = cppSkinInfoParam.FancyColorID
    transmog = cppSkinInfoParam.bLockApperance
  end
  pbSkinInfo.skin_id = skinID
  pbSkinInfo.skin_gid = skinGID
  pbSkinInfo.color = color
  pbSkinInfo.transmog = transmog
end

-- Original source @WeaponAssemblyTool.lua, lines 104-138.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPbWeaponSkinInfoParam2PBMysticalSkinInfo]
WeaponAssemblyTool.SetPbWeaponSkinInfoParam2PBMysticalSkinInfo = function(cppSkinInfoParam, pbMysticalSkinInfo)
  if isinvalid(pbMysticalSkinInfo) then
    return
  end
  local id = 0
  local seed = 0
  local wear = 0
  local uniqueNumber = 0
  local killCnt = 0
  local customName
  local source_type = 0
  if isvalid(cppSkinInfoParam) then
    id = cppSkinInfoParam.MysticalId
    seed = cppSkinInfoParam.MaterialRandomSeed
    wear = cppSkinInfoParam.Wear
    uniqueNumber = cppSkinInfoParam.UniqueNumber
    killCnt = cppSkinInfoParam.KillCnt
    customName = cppSkinInfoParam.CustomName
    source_type = cppSkinInfoParam.SourceType
  end
  if pbMysticalSkinInfo.appearance == nil then
    pbMysticalSkinInfo.appearance = pb.MysticalAppearanceInfo:New()
  end
  pbMysticalSkinInfo.appearance.id = id
  pbMysticalSkinInfo.appearance.seed = seed
  pbMysticalSkinInfo.wear = wear
  pbMysticalSkinInfo.unique_no = uniqueNumber
  pbMysticalSkinInfo.kill_cnter = killCnt
  pbMysticalSkinInfo.custom_name = customName
  pbMysticalSkinInfo.source_type = source_type
end

-- Original source @WeaponAssemblyTool.lua, lines 142-147.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPBMysticalPendantInfoByFPbWeaponSkinInfoParam]
WeaponAssemblyTool.SetPBMysticalPendantInfoByFPbWeaponSkinInfoParam = function(cppSkinInfoParam, pbMysticalPendantInfo)
  if isinvalid(pbMysticalPendantInfo) or isinvalid(cppSkinInfoParam) then
    return
  end
  WeaponAssemblyTool.SetPBMysticalPendantInfoByFPendantInfo(cppSkinInfoParam.PendantInfo, pbMysticalPendantInfo)
end

-- Original source @WeaponAssemblyTool.lua, lines 151-213.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPBMysticalPendantInfoByFPendantInfo]
WeaponAssemblyTool.SetPBMysticalPendantInfoByFPendantInfo = function(cppPendantInfo, pbMysticalPendantInfo)
  if isinvalid(pbMysticalPendantInfo) then
    return
  end
  local bIsValid = isvalid(cppPendantInfo)
  local uniqueNumber = 0
  local customName
  local bSuitActive = false
  if bIsValid then
    uniqueNumber = cppPendantInfo.UniqueNumber
    customName = cppPendantInfo.CustomName
    bSuitActive = cppPendantInfo.SuitActive
  end
  pbMysticalPendantInfo.unique_no = setdefault(uniqueNumber, 0)
  pbMysticalPendantInfo.custom_name = setdefault(customName, "")
  pbMysticalPendantInfo.suit_active = setdefault(bSuitActive, false)
  if not bIsValid then
    return
  end
  local bIsValidApperanceInfos = isvalid(cppPendantInfo.ApperanceInfos)
  if not bIsValidApperanceInfos then
    return
  end
  pbMysticalPendantInfo.show = {}

  local function fSetMysticalPendantShowInfo(apperanceInfo)
    local showType = 0
    local rarity = 0
    local mysticalId = 0
    local materialRandomSeed = 0
    if isvalid(apperanceInfo) then
      showType = apperanceInfo.ShowType
      rarity = apperanceInfo.Rarity
      mysticalId = apperanceInfo.PendantMysticalId
      materialRandomSeed = apperanceInfo.PendantMaterialRandomSeed
    end
    local show = pb.MysticalPendantShowInfo:New()
    if show.appearance == nil then
      show.appearance = pb.MysticalAppearanceInfo:New()
    end
    show.show_type = showType
    show.rarity = rarity
    show.appearance.id = mysticalId
    show.appearance.seed = materialRandomSeed
    return show
  end

  local index = 1
  for _, apperanceInfo in pairs(cppPendantInfo.ApperanceInfos) do
    pbMysticalPendantInfo.show[index] = fSetMysticalPendantShowInfo(apperanceInfo)
    index = index + 1
  end
end

-- Original source @WeaponAssemblyTool.lua, lines 217-250.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetWeaponDescription2PropInfoSkinInfo]
WeaponAssemblyTool.SetWeaponDescription2PropInfoSkinInfo = function(weaponDescription, propinfo)
  if isinvalid(weaponDescription) or isinvalid(propinfo) then
    return
  end
  local skinInfoParamFromDescription = weaponDescription:GetPbWeaponSkinInfoParam()
  if isinvalid(skinInfoParamFromDescription) then
    return
  end
  local skinID = skinInfoParamFromDescription.SkinId
  local skinGID = skinInfoParamFromDescription.SkinGid
  ItemBase.SetWeaponSkinID2PropInfo(propinfo, skinID)
  ItemBase.SetWeaponSkinGUID2PropInfo(propinfo, skinGID)
  local skinInfo = pb.WeaponSkinInfo:New()
  WeaponAssemblyTool.SetPbWeaponSkinInfoParam2PBSkinInfo(skinInfoParamFromDescription, skinInfo)
  ItemBase.SetWeaponSkinInfo2PropInfo(propinfo, skinInfo)
  local mystical_skin_info = pb.MysticalSkinInfo:New()
  WeaponAssemblyTool.SetPbWeaponSkinInfoParam2PBMysticalSkinInfo(skinInfoParamFromDescription, mystical_skin_info)
  ItemBase.SetWeaponMysticalSkinInfo2PropInfo(propinfo, mystical_skin_info)
  local pendantID = skinInfoParamFromDescription.PendantInfo.PendantId
  local pendantGUID = skinInfoParamFromDescription.PendantInfo.PendantGUID
  ItemBase.SetWeaponPendantID2PropInfo(propinfo, pendantID)
  ItemBase.SetWeaponPendantGUID2PropInfo(propinfo, pendantGUID)
  local mystical_pendant_info = pb.MysticalPendantInfo:New()
  WeaponAssemblyTool.SetPBMysticalPendantInfoByFPbWeaponSkinInfoParam(skinInfoParamFromDescription, mystical_pendant_info)
  ItemBase.SetWeaponMysticalPendantInfo2PropInfo(propinfo, mystical_pendant_info)
end

-- Original source @WeaponAssemblyTool.lua, lines 252-276.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SyncDescAttr2Prop]
WeaponAssemblyTool.SyncDescAttr2Prop = function(modularDesc, propInfo)
  WeaponAssemblyTool.SetWeaponDescription2PropInfoSkinInfo(modularDesc, propInfo)
  local IsGPWeaponDesc = LAI.GetObjectClassName(modularDesc) == "GPModularWeaponDesc"
  if IsGPWeaponDesc then
    propInfo.use_cnt = modularDesc:GetPartAttrValue(propInfo.gid, "UseCnt")
  end
  propInfo.weapon.load_bullets = {}
  if modularDesc.GetAmmoDataItems then
    local ammoDataItems = modularDesc:GetAmmoDataItems()
    if isvalid(ammoDataItems) then
      for _, ammoDataItem in pairs(ammoDataItems) do
        local bulletPropInfo = {}
        bulletPropInfo.id = ammoDataItem.ItemId
        bulletPropInfo.gid = ammoDataItem.Guid
        bulletPropInfo.num = ammoDataItem.Num
        bulletPropInfo.bind_player = ammoDataItem.BindPlayerId
        bulletPropInfo.sub_clip = ammoDataItem.bSubClip
        bulletPropInfo.contain_player_ids = ammoDataItem.ContainPlayerIds:AsTable()
        table.insert(propInfo.weapon.load_bullets, bulletPropInfo)
      end
    end
  end
end

-- Original source @WeaponAssemblyTool.lua, lines 278-288.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetMainClipAmmoNum]
WeaponAssemblyTool.GetMainClipAmmoNum = function(propInfo)
  local ammoNum = 0
  if propInfo and propInfo.weapon and propInfo.weapon.load_bullets then
    for _, bulletPropInfo in pairs(propInfo.weapon.load_bullets) do
      if not bulletPropInfo.sub_clip then
        ammoNum = ammoNum + bulletPropInfo.num
      end
    end
  end
  return ammoNum
end

-- Original source @WeaponAssemblyTool.lua, lines 290-300.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetSubClipAmmoNum]
WeaponAssemblyTool.GetSubClipAmmoNum = function(propInfo)
  local ammoNum = 0
  if propInfo and propInfo.weapon and propInfo.weapon.load_bullets then
    for _, bulletPropInfo in pairs(propInfo.weapon.load_bullets) do
      if bulletPropInfo.sub_clip then
        ammoNum = ammoNum + bulletPropInfo.num
      end
    end
  end
  return ammoNum
end

-- Original source @WeaponAssemblyTool.lua, lines 304-335.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetTuneProperty2PropInfoFromNode]
WeaponAssemblyTool.SetTuneProperty2PropInfoFromNode = function(propInfo, node)
  if isinvalid(propInfo) or isinvalid(node) then
    return
  end
  if propInfo.weapon == nil then
    propInfo.weapon = {}
  end
  if propInfo.weapon.attr_set == nil then
    propInfo.weapon.attr_set = {}
  end
  local attr_set = propInfo.weapon.attr_set
  tablecleararray(attr_set)
  local ids = node.TuneIds
  local values = node.TuneValues
  local idsCount = ids:Num()
  local valuesCount = values:Num()
  if idsCount ~= valuesCount then
    return
  end
  for index = 1, idsCount do
    local kv = {}
    kv.tune_id = ids[index]
    kv.value = values[index]
    table.insert(attr_set, kv)
  end
end

-- Original source @WeaponAssemblyTool.lua, lines 337-412.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:Desc_To_PropInfo]
WeaponAssemblyTool.Desc_To_PropInfo = function(modularDesc)
  if not modularDesc then
    logerror("WeaponAssemblyTool.Desc_To_PropInfo error Desc is nil")
    return nil
  end
  local allParts = modularDesc:GetAllParts()
  if allParts:Num() <= 0 then
    return
  end

  local function AddPart(partIndex)
    local propInfo = {}
    if partIndex < allParts:Num() then
      local partNode = allParts:Get(partIndex)
      propInfo.id = partNode.ItemId
      propInfo.gid = partNode.GUID
      propInfo.num = partNode.Num
      propInfo.health = partNode.Durability
      propInfo.bind_player = partNode.BindPlayerId
      propInfo.bRawBinded = partNode.bRawBinded
      local playerState = Facade.GameFlowManager:GetPlayerState()
      if iscppvalid(playerState) and ULAI.IsSubClassOf(playerState, ADFMPlayerState) then
        local ItemBindType = UInventoryUtil.GetBindType(playerState, propInfo.bind_player, propInfo.bRawBinded)
        propInfo.bind_type = ItemBindType
      else
        propInfo.bind_type = partNode.BindType
      end
      local subType = ItemHelperTool.GetSubTypeById(partNode.ItemId)
      if subType == ItemConfig.EAdapterItemType.Attacker then
        local attackAdapacterRow = UAttackAdapterFunctionManager.Get():GetRow(partNode.ItemId)
        if attackAdapacterRow.Id > 0 then
          propInfo.health_max = attackAdapacterRow.MaxDurability
        end
      end
      propInfo.weapon = {}
      WeaponAssemblyTool.SetTuneProperty2PropInfoFromNode(propInfo, partNode)
      if partIndex == 0 then
        WeaponAssemblyTool.SyncDescAttr2Prop(modularDesc, propInfo)
      end
      propInfo.components = {}
      local childIndex = 1
      for i, attachInfo in pairs(partNode.ChildPartInfos) do
        if 0 <= attachInfo.PartNodeIndex then
          local childPartNode = allParts:Get(attachInfo.PartNodeIndex)
          if childPartNode and childPartNode.NodeType == EModularPartNodeType.Adpater then
            propInfo.components[childIndex] = {}
            propInfo.components[childIndex].slot = attachInfo.SocketId
            propInfo.components[childIndex].prop_data = AddPart(attachInfo.PartNodeIndex)
            childIndex = childIndex + 1
          end
        end
      end
    end
    return propInfo
  end

  local pb_PropInfo = AddPart(0)
  return pb_PropInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 414-437.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:Desc_To_SocketGUID2IDs]
WeaponAssemblyTool.Desc_To_SocketGUID2IDs = function(desctiption)
  if not desctiption then
    return nil
  end
  local parts = desctiption:GetAllParts()
  local totalCount = parts:Num()
  if totalCount < 1 then
    return nil
  end
  local invalidSocketGUID = G_GUNSMITH.SOCKET_GUID_INVALID
  local socketGUID2IDs = {}
  for i = 1, totalCount do
    local index = i - 1
    local node = parts:Get(index)
    local itemID = node.ItemId
    local socketGUID = node.SocketGUID
    if socketGUID ~= invalidSocketGUID and itemID ~= 0 then
      socketGUID2IDs[socketGUID] = itemID
    end
  end
  return socketGUID2IDs
end

-- Original source @WeaponAssemblyTool.lua, lines 441-467.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetTuneValue2FItemInfoContext]
WeaponAssemblyTool.SetTuneValue2FItemInfoContext = function(propInfo, itemInfoContext)
  if isinvalid(propInfo) or isinvalid(propInfo.weapon) then
    return
  end
  itemInfoContext.TuneValues:Clear()
  local attr_set = propInfo.weapon.attr_set
  if isinvalid(attr_set) then
    return
  end
  local count = table.getkeynum(attr_set)
  if count < 1 then
    return
  end
  local keys = {}
  local values = {}
  for key, value in pairs(attr_set) do
    table.insert(keys, value.tune_id)
    table.insert(values, value.value)
  end
  itemInfoContext.TuneIDs = keys
  itemInfoContext.TuneValues = values
end

-- Original source @WeaponAssemblyTool.lua, lines 470-582.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:PropInfo_To_Desc]
WeaponAssemblyTool.PropInfo_To_Desc = function(propinfo, modularDesc, inGame)
  inGame = setdefault(inGame, false)
  if not propinfo or not propinfo.id then
    return
  end

  local function GetDesc()
    return UGPModularWeaponDesc()
  end

  modularDesc = modularDesc or GetDesc()
  modularDesc:CleanTree()
  local partRow = UPartsDataTableManager.Get():GetRow(propinfo.id)
  local partType = ItemHelperTool.GetSubTypeById(partRow.ItemId)
  local ItemInfoContext = FItemInfoContext()
  local index = modularDesc:BuildTree(propinfo.id, partRow.FunctionId, partRow.AnimFunctionId, partRow.AudioFunctionId, partRow.FxFuntionId, partRow.PartsTypeId, partRow.PartsTypePriority, propinfo.gid, partType, ItemInfoContext)

  local function fAddPart(propinfos, index, Desc)
    if propinfos and next(propinfos) then
      for i, child in pairs(propinfos) do
        if child.prop_data.id and child.prop_data.id > 0 and 0 < child.slot then
          local partRow = UPartsDataTableManager.Get():GetRow(child.prop_data.id)
          local parentIndx = index
          local parentSId = child.slot
          local partId = child.prop_data.id
          local partGid = child.prop_data.gid
          local durabilty = 0
          if child.prop_data.health then
            durabilty = child.prop_data.health
          end
          local bind_type = 1
          if child.prop_data.bind_type then
            bind_type = child.prop_data.bind_type
          end
          local bind_player = 0
          if child.prop_data.bind_player then
            bind_player = child.prop_data.bind_player
          end
          local bRawBind = false
          if child.prop_data.bRawBinded then
            bRawBind = child.prop_data.bRawBinded
          end
          local partType = ItemHelperTool.GetSubTypeById(partRow.ItemId)
          local weaponInfo = child.prop_data.weapon
          local ItemInfoContext = UModularWeaponUtil.GetPartsDefaultItemInfo(partId, durabilty, bind_type, bind_player, bRawBind)
          WeaponAssemblyTool.SetTuneValue2FItemInfoContext(child.prop_data, ItemInfoContext)
          local newIndex = Desc:AddAPartToTree(parentIndx, parentSId, partId, partGid, ItemInfoContext)
          if 0 < #child.prop_data.components then
            fAddPart(child.prop_data.components, newIndex, Desc)
          end
        end
      end
    end
  end

  fAddPart(propinfo.components, index, modularDesc)
  local totalAmmoCount = 0

  local function fAddAmmoInfo(weaponInfo, Desc)
    if not weaponInfo or table.isempty(weaponInfo.load_bullets) then
      return
    end
    for _, bulletPropInfo in ipairs(weaponInfo.load_bullets) do
      local AmmoItemID = bulletPropInfo.id or 0
      local AmmoItemGID = bulletPropInfo.gid or 0
      local AmmoItemNum = bulletPropInfo.num or 0
      local AmmoBindPlayerID = bulletPropInfo.bind_player or 0
      local containPlayerIds = {}
      if AmmoBindPlayerID ~= 0 then
        table.insert(containPlayerIds, AmmoBindPlayerID)
      end
      totalAmmoCount = totalAmmoCount + AmmoItemNum
      Desc:AddAmmoDataItem(AmmoItemID, AmmoItemGID, AmmoItemNum, AmmoBindPlayerID, containPlayerIds)
    end
  end

  fAddAmmoInfo(propinfo.weapon, modularDesc)
  if modularDesc.SetAmmoCount then
    modularDesc:SetAmmoCount(totalAmmoCount)
  end
  modularDesc:LoadClientOnlyWeaponExtraModelInfo()
  if propinfo.weapon and propinfo.weapon.sub_preset_id then
    modularDesc:SetPoorItemId(propinfo.weapon.sub_preset_id)
  end
  WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(modularDesc, propinfo)
  modularDesc:RelinkSocketGUID()
  local skinId = ItemBase.GetWeaponSkinIDFromPropInfo(propinfo)
  if ItemHelperTool.IsMPHeroItemSkinId(skinId) then
    local appearnceId = 0
    local armedSkinDataRow = Facade.TableManager:GetRowByKey("ArmProp/ArmedPropSkinDataTable", tostring(skinId))
    if armedSkinDataRow then
      appearnceId = armedSkinDataRow.DefaultSkinApperaranceID
    end
    modularDesc:SetSkinApperanceId(appearnceId)
    loginfo(string.format("[jobsjunlin][WeaponAssemblyTool.PropInfo_To_Desc] MP Hero Skin Set ApperanceId:%d for SkinId:%d", appearnceId, skinId))
  end
  return modularDesc
end

-- Original source @WeaponAssemblyTool.lua, lines 584-596.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:PendantPropInfo_To_Desc]
WeaponAssemblyTool.PendantPropInfo_To_Desc = function(propinfo, modularDesc)
  local function GetDesc()
    return UGPModularWeaponDesc()
  end

  modularDesc = modularDesc or GetDesc()
  modularDesc:CleanTree()
  local ItemInfoContext = FItemInfoContext()
  local index = modularDesc:BuildTree(propinfo.id, 0, 0, 0, 0, 0, 0, propinfo.gid, ItemConfig.EAdapterItemType.Pendant, ItemInfoContext)
  WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(modularDesc, propinfo)
  modularDesc:RelinkSocketGUID()
  return modularDesc
end

-- Original source @WeaponAssemblyTool.lua, lines 599-607.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:ItemId_To_NewDesc]
WeaponAssemblyTool.ItemId_To_NewDesc = function(itemId, durabilty)
  local partRow = UPartsDataTableManager.Get():GetRow(itemId)
  local desc = UGPModularWeaponDesc()
  local partType = ItemHelperTool.GetSubTypeById(partRow.ItemId)
  local ItemInfoContext = WeaponAssemblyTool.CreateItemInfoContext(durabilty)
  desc:BuildTree(itemId, partRow.FunctionId, partRow.AnimFunctionId, partRow.AudioFunctionId, partRow.FxFuntionId, partRow.PartsTypeId, partRow.PartsTypePriority, 0, partType, ItemInfoContext)
  desc:LoadClientOnlyWeaponExtraModelInfo()
  return desc
end

-- Original source @WeaponAssemblyTool.lua, lines 609-615.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:CreateItemInfoContext]
WeaponAssemblyTool.CreateItemInfoContext = function(durabilty)
  local ItemInfoContext = FItemInfoContext()
  if durabilty then
    ItemInfoContext.Durability = setdefault(durabilty, 0)
  end
  return ItemInfoContext
end

-- Original source @WeaponAssemblyTool.lua, lines 618-631.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:CreateItemInfoContextFromItemBase]
WeaponAssemblyTool.CreateItemInfoContextFromItemBase = function(itemBase)
  local adapaterFeature = itemBase:GetFeature(EFeatureType.Adapter)
  if not adapaterFeature then
    return
  end
  local durabilty = 0
  local attackInfo = adapaterFeature:GetAttackerInfo()
  if attackInfo then
    durabilty = attackInfo.durabilty
  end
  local ItemInfo = WeaponAssemblyTool.CreateItemInfoContext(durabilty)
  return ItemInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 633-650.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:Find_Gid_InPropInfo]
WeaponAssemblyTool.Find_Gid_InPropInfo = function(PropInfo, ItemId, ParentSlot)
  local function FindGid(propInfo, ItemId, Slot)
    local findResult = 0
    
    for index, child in pairs(propInfo.components) do
      if child.prop_data.id == ItemId and child.slot == ParentSlot then
        return child.prop_data.gid
      else
        findResult = FindGid(child.prop_data, ItemId, Slot)
        if 0 < findResult then
          return findResult
        end
      end
    end
    return findResult
  end

  local gid = FindGid(PropInfo, ItemId, ParentSlot)
  return gid
end

-- Original source @WeaponAssemblyTool.lua, lines 652-670.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:FindChildPropByGid]
WeaponAssemblyTool.FindChildPropByGid = function(PropInfo, Gid)
  local function FindPropInfo(PropInfo, Gid)
    local findResult
    
    for index, child in pairs(PropInfo.components) do
      if child.prop_data.gid == Gid then
        findResult = child.prop_data
        break
      else
        findResult = FindPropInfo(child.prop_data, Gid)
        if findResult then
          break
        end
      end
    end
    return findResult
  end

  local FindResult = FindPropInfo(PropInfo, Gid)
  return FindResult
end

-- Original source @WeaponAssemblyTool.lua, lines 672-688.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:FindChildPropsByItemId]
WeaponAssemblyTool.FindChildPropsByItemId = function(PropInfo, id)
  local outResult = {}

  local function FindPropInfo(PropInfo, id, outResult)
    for index, child in pairs(PropInfo.components) do
      if child.prop_data.id == id then
        local findResult = child.prop_data
        table.insert(outResult, child)
      else
        FindPropInfo(child.prop_data, id, outResult)
      end
    end
  end

  FindPropInfo(PropInfo, id, outResult)
  return outResult
end

-- Original source @WeaponAssemblyTool.lua, lines 691-697.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:PresetRow_to_Desc]
WeaponAssemblyTool.PresetRow_to_Desc = function(PresetId)
  if not PresetId then
    return nil
  end
  local desc = UAssembleWeaponDataLibrary.GetWeaponDescFromPresetId(PresetId)
  RefUtil.AddRef(desc)
  return desc
end

-- Original source @WeaponAssemblyTool.lua, lines 699-706.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:PresetRow_to_PropInfo]
WeaponAssemblyTool.PresetRow_to_PropInfo = function(presetId)
  local desc = WeaponAssemblyTool.PresetRow_to_Desc(presetId)
  if desc then
    return WeaponAssemblyTool.Desc_To_PropInfo(desc)
  else
    loginfo(string.format("Preset Id [%s] not configured, please checked!!!!", presetId))
  end
end

-- Original source @WeaponAssemblyTool.lua, lines 711-719.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsValidGunByPropInfo]
WeaponAssemblyTool.IsValidGunByPropInfo = function(propInfo)
  if not propInfo then
    loginfo("error: WeaponAssemblyTool.IsValidGun: propInfo is nil", propInfo)
    return
  end
  local desc = WeaponAssemblyTool.PropInfo_To_Desc(propInfo)
  return WeaponAssemblyTool.IsValidGunByDesc(desc)
end

-- Original source @WeaponAssemblyTool.lua, lines 721-723.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsValidGunByDesc]
WeaponAssemblyTool.IsValidGunByDesc = function(Desc)
  return UAssembleWeaponDataLibrary.IsValidWeapon(Desc)
end

-- Original source @WeaponAssemblyTool.lua, lines 726-735.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:RemovePropInfoGID]
WeaponAssemblyTool.RemovePropInfoGID = function(propInfo)
  propInfo.gid = 0
  for index, value in pairs(propInfo.components) do
    if value.prop_data then
      WeaponAssemblyTool.RemovePropInfoGID(value.prop_data)
    end
  end
  return propInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 738-748.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:ResetPropInfo]
WeaponAssemblyTool.ResetPropInfo = function(propInfo)
  propInfo.bind_type = 1
  propInfo.bind_player = 0
  for index, value in pairs(propInfo.components) do
    if value.prop_data then
      WeaponAssemblyTool.ResetPropInfo(value.prop_data)
    end
  end
  return propInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 755-760.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsSocketValid]
WeaponAssemblyTool.IsSocketValid = function(socketInfo)
  if not socketInfo:CanBeInteraction() then
    return false
  end
  return true
end

-- Original source @WeaponAssemblyTool.lua, lines 764-781.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsAssembledWeapon]
WeaponAssemblyTool.IsAssembledWeapon = function(ItemId)
  local itemMainType = ItemHelperTool.GetMainTypeById(ItemId)
  local subType = ItemHelperTool.GetSubTypeById(ItemId)
  if itemMainType ~= EItemType.Receiver and itemMainType ~= EItemType.Adapter then
    return false
  end
  if itemMainType == EItemType.Receiver and (subType == ItemConfig.EWeaponItemType.Melee or subType == ItemConfig.EWeaponItemType.Throwable or subType == ItemConfig.EWeaponItemType.EmptyHand or subType == ItemConfig.EWeaponItemType.Heavy) then
    return false
  end
  return true
end

-- Original source @WeaponAssemblyTool.lua, lines 784-791.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPresetPreviewGunFromRecId]
WeaponAssemblyTool.GetPresetPreviewGunFromRecId = function(recId, adpaterItemIds)
  local recRowData = URecFunctionTableManager.Get():GetRow(recId)
  if recRowData.RecFunctionId == 0 then
    logerror("机匣RecId " .. recId .. "不存在")
    return nil
  end
  return WeaponAssemblyTool.CreatePreviewPresetGun(recRowData.DefaultPreset, adpaterItemIds)
end

-- Original source @WeaponAssemblyTool.lua, lines 794-810.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPreviewGunItemBaseFromRecId]
WeaponAssemblyTool.GetPreviewGunItemBaseFromRecId = function(recId, num, armedForceMode)
  num = setdefault(num, 1)
  local recRowData = URecFunctionTableManager.Get():GetRow(recId)
  if recRowData.RecFunctionId == 0 then
    logerror("机匣RecId " .. recId .. "不存在")
    return nil
  end
  local item
  armedForceMode = armedForceMode or Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    item = ItemBase:NewIns(recRowData.MPDefaultPreset, num, 0)
  else
    item = ItemBase:NewIns(recRowData.DefaultPreset, num, 0)
  end
  return item
end

-- Original source @WeaponAssemblyTool.lua, lines 813-837.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPreviewGunItemIdFromRecId]
WeaponAssemblyTool.GetPreviewGunItemIdFromRecId = function(recId, armedForceMode, bClear)
  bClear = setdefault(bClear, false)
  local recRowData = URecFunctionTableManager.Get():GetRow(recId)
  if recRowData.RecFunctionId == 0 then
    logerror("机匣RecId " .. recId .. "不存在")
    return nil
  end
  local itemId
  armedForceMode = armedForceMode or Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    if bClear then
      itemId = recRowData.MPDefaultClearPreset
      if itemId == nil or itemId == 0 then
        itemId = recRowData.MPDefaultPreset
      end
    else
      itemId = recRowData.MPDefaultPreset
    end
  else
    itemId = recRowData.DefaultPreset
  end
  return itemId
end

-- Original source @WeaponAssemblyTool.lua, lines 839-895.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:CreatePreviewPresetGun]
WeaponAssemblyTool.CreatePreviewPresetGun = function(presetId, partItemIds)
  local gun = AssembleGunData.CreateGunFromPresetId(presetId)
  local validPartItemIDs = {}

  local function fGetValidPartItemIDs(partItemIDs)
    if table.isempty(partItemIDs) then
      return
    end
    for _, itemID in pairs(partItemIDs) do
      local bIsValidPart = ItemHelperTool.GetMainTypeById(itemID) == EItemType.Adapter
      if bIsValidPart then
        table.insert(validPartItemIDs, itemID)
      end
    end
  end

  fGetValidPartItemIDs(partItemIds)
  local bInstallPart = not table.isempty(validPartItemIDs)
  local bIsValidGun = isvalid(gun)
  if not bInstallPart or not bIsValidGun then
    return gun
  end
  local desc = gun:GetModularDesc()
  local bIsValidDesc = isvalid(desc)
  if not bIsValidDesc then
    return gun
  end
  local ItemInfo = WeaponAssemblyTool.CreateItemInfoContext()
  local illegals = {}
  local allEquippedPartItemIDs, equippedPartItemIDs
  local LoopCnt = 5
  local lastPartItemIds = validPartItemIDs
  for i = 1, LoopCnt do
    for key, itemId in pairs(lastPartItemIds) do
      local fastEquipResult = UAssembleWeaponDataLibrary.AutoAddNodeToDesc(desc, itemId, ItemInfo, 0, false)
    end
    allEquippedPartItemIDs = WeaponAssemblyTool.GetAllEquippedPartItemIDs(desc)
    equippedPartItemIDs, illegals = WeaponAssemblyTool.GetArrayIntersectionAndDifference(validPartItemIDs, allEquippedPartItemIDs)
    if table.isempty(illegals) then
      break
    end
    lastPartItemIds = illegals
  end
  return gun, illegals
end

-- Original source @WeaponAssemblyTool.lua, lines 897-907.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetAllEquippedPartItemIDs]
WeaponAssemblyTool.GetAllEquippedPartItemIDs = function(weaponDescription)
  local socketGUID2IDs = WeaponAssemblyTool.Desc_To_SocketGUID2IDs(weaponDescription)
  if table.isempty(socketGUID2IDs) then
    return nil
  end
  local allEquippedPartItemID = {}
  for socketGUID, itemID in pairs(socketGUID2IDs) do
    table.insert(allEquippedPartItemID, itemID)
  end
  return allEquippedPartItemID
end

-- Original source @WeaponAssemblyTool.lua, lines 909-946.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetArrayIntersectionAndDifference]
WeaponAssemblyTool.GetArrayIntersectionAndDifference = function(targetArray, compareArray)
  if table.isempty(targetArray) then
    logwarning("WeaponAssemblyTool.GetArrayIntersectionAndDifference -- targetArray is nil !!!")
    return {}, {}
  end
  if table.isempty(compareArray) then
    logwarning("WeaponAssemblyTool.GetArrayIntersectionAndDifference -- compareArray is nil !!!")
    return {}, targetArray
  end
  local intersection = {}
  local difference = {}
  local count1 = {}
  local count2 = {}
  for _, itemID in pairs(targetArray) do
    count1[itemID] = (count1[itemID] or 0) + 1
  end
  for _, itemID in pairs(compareArray) do
    count2[itemID] = (count2[itemID] or 0) + 1
  end
  for itemID, num in pairs(count1) do
    if count2[itemID] then
      for i = 1, math.min(num, count2[itemID]) do
        table.insert(intersection, itemID)
      end
    end
  end
  for _, itemID in pairs(targetArray) do
    if not count2[itemID] or count2[itemID] <= 0 then
      table.insert(difference, itemID)
    else
      count2[itemID] = count2[itemID] - 1
    end
  end
  return intersection, difference
end

-- Original source @WeaponAssemblyTool.lua, lines 949-961.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetBaseWeaponIDFromWeaponSkinID]
WeaponAssemblyTool.GetBaseWeaponIDFromWeaponSkinID = function(skinID)
  if skinID == nil then
    return 0
  end
  local config = Module.WeaponAssembly.Config.WeaponSkinDataTable[tostring(skinID)]
  if config == nil then
    return 0
  end
  local weaponID = config.BaseWeaponId
  return weaponID
end

-- Original source @WeaponAssemblyTool.lua, lines 964-976.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponBlueprintIDFromWeaponSkinID]
WeaponAssemblyTool.GetWeaponBlueprintIDFromWeaponSkinID = function(skinID)
  if skinID == nil then
    return 0
  end
  local config = Module.WeaponAssembly.Config.WeaponSkinDataTable[tostring(skinID)]
  if config == nil then
    return 0
  end
  local weaponID = config.BlueprintId
  return weaponID
end

-- Original source @WeaponAssemblyTool.lua, lines 980-988.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetWeaponDescriptionSkinInfoFromPropInfo]
WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo = function(weaponDescription, propinfo)
  if isinvalid(weaponDescription) then
    return
  end
  local weaponSkinInfoParam = weaponDescription:GetPbWeaponSkinInfoParam()
  weaponSkinInfoParam = WeaponAssemblyTool.SetPropInfo2PbWeaponSkinInfoParam(propinfo, weaponSkinInfoParam)
  WeaponAssemblyTool.SetPbWeaponSkinInfoParam2WeaponDescription(weaponDescription, weaponSkinInfoParam)
end

-- Original source @WeaponAssemblyTool.lua, lines 992-1002.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPbWeaponSkinInfoParam2WeaponDescription]
WeaponAssemblyTool.SetPbWeaponSkinInfoParam2WeaponDescription = function(weaponDescription, fPbweaponSkinInfoParam)
  if isinvalid(weaponDescription) then
    return
  end
  if isinvalid(fPbweaponSkinInfoParam) then
    fPbweaponSkinInfoParam = WeaponAssemblyTool.GetNewPbWeaponSkinInfoParam()
  end
  weaponDescription:SetSkinInfoFromPbWeaponSkinInfoParam(fPbweaponSkinInfoParam)
end

-- Original source @WeaponAssemblyTool.lua, lines 1006-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetSkinInfoFromPendantInfo]
WeaponAssemblyTool.SetSkinInfoFromPendantInfo = function(weaponDescription, fPendantInfo)
  if isinvalid(weaponDescription) then
    return
  end
  if isinvalid(fPendantInfo) then
    fPendantInfo = WeaponAssemblyTool.GetNewPendantInfo()
  end
  weaponDescription:SetSkinInfoFromPendantInfo(fPendantInfo)
end

-- Original source @WeaponAssemblyTool.lua, lines 1021-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPendantInfoFromWeaponDesc]
WeaponAssemblyTool.SetPendantInfoFromWeaponDesc = function(weaponDescription, fPbweaponSkinInfoParam)
  if isinvalid(weaponDescription) then
    return fPbweaponSkinInfoParam
  end
  if isinvalid(fPbweaponSkinInfoParam) then
    fPbweaponSkinInfoParam = WeaponAssemblyTool.GetNewPbWeaponSkinInfoParam()
  end
  fPbweaponSkinInfoParam = weaponDescription:SetPendantInfoFromSkinInfo(fPbweaponSkinInfoParam)
  return fPbweaponSkinInfoParam
end

-- Original source @WeaponAssemblyTool.lua, lines 1036-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPropInfo2PbWeaponSkinInfoParam]
WeaponAssemblyTool.SetPropInfo2PbWeaponSkinInfoParam = function(propinfo, fPbweaponSkinInfoParam)
  if isinvalid(fPbweaponSkinInfoParam) then
    return
  end
  local skinInfo = ItemBase.GetWeaponSkinInfoFromPropInfo(propinfo)
  fPbweaponSkinInfoParam = WeaponAssemblyTool.SetPBSkinInfo2PbWeaponSkinInfoParam(skinInfo, fPbweaponSkinInfoParam)
  local mystical_skin_info = ItemBase.GetWeaponMysticalSkinInfoFromPropInfo(propinfo)
  fPbweaponSkinInfoParam = WeaponAssemblyTool.SetPBMysticalSkinInfo2PbWeaponSkinInfoParam(mystical_skin_info, fPbweaponSkinInfoParam)
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(propinfo)
  local skinGID = ItemBase.GetWeaponSkinGUIDFromPropInfo(propinfo)
  fPbweaponSkinInfoParam.SkinId = skinID
  fPbweaponSkinInfoParam.SkinGid = skinGID
  fPbweaponSkinInfoParam.SkinApperanceId = 0
  fPbweaponSkinInfoParam.PendantInfo = WeaponAssemblyTool.SetPropInfo2FPendantInfo(propinfo, fPbweaponSkinInfoParam.PendantInfo)
  return fPbweaponSkinInfoParam
end

-- Original source @WeaponAssemblyTool.lua, lines 1060-1082.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPBSkinInfo2PbWeaponSkinInfoParam]
WeaponAssemblyTool.SetPBSkinInfo2PbWeaponSkinInfoParam = function(pbSkininfo, cppSkinInfoParam)
  if isinvalid(cppSkinInfoParam) then
    return cppSkinInfoParam
  end
  local skinID = 0
  local skinGID = 0
  local colodID = 0
  local transmog = false
  if pbSkininfo ~= nil then
    skinID = setdefault(pbSkininfo.skin_id, 0)
    skinGID = setdefault(pbSkininfo.skin_gid, 0)
    colodID = setdefault(pbSkininfo.color, 0)
    transmog = setdefault(pbSkininfo.transmog, false)
  end
  cppSkinInfoParam.SkinId = skinID
  cppSkinInfoParam.SkinGid = skinGID
  cppSkinInfoParam.FancyColorID = colodID
  cppSkinInfoParam.bLockApperance = transmog
  return cppSkinInfoParam
end

-- Original source @WeaponAssemblyTool.lua, lines 1086-1119.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPBMysticalSkinInfo2PbWeaponSkinInfoParam]
WeaponAssemblyTool.SetPBMysticalSkinInfo2PbWeaponSkinInfoParam = function(pb_mystical_skin_info, cppSkinInfoParam)
  if isinvalid(cppSkinInfoParam) then
    return cppSkinInfoParam
  end
  local mysticalId = 0
  local materialRandomSeed = 0
  local wear = 0
  local uniqueNumber = 0
  local killCnt = 0
  local customName
  local source_type = 0
  if pb_mystical_skin_info ~= nil then
    if pb_mystical_skin_info.appearance ~= nil then
      mysticalId = pb_mystical_skin_info.appearance.id
      materialRandomSeed = pb_mystical_skin_info.appearance.seed
    end
    wear = pb_mystical_skin_info.wear
    uniqueNumber = pb_mystical_skin_info.unique_no
    killCnt = pb_mystical_skin_info.kill_cnter
    customName = pb_mystical_skin_info.custom_name
    source_type = pb_mystical_skin_info.source_type
  end
  cppSkinInfoParam.MysticalId = setdefault(mysticalId, 0)
  cppSkinInfoParam.MaterialRandomSeed = setdefault(materialRandomSeed, 0)
  cppSkinInfoParam.Wear = setdefault(wear, 0)
  cppSkinInfoParam.UniqueNumber = setdefault(uniqueNumber, 0)
  cppSkinInfoParam.KillCnt = setdefault(killCnt, 0)
  cppSkinInfoParam.CustomName = setdefault(customName, "")
  cppSkinInfoParam.SourceType = setdefault(source_type, 0)
  return cppSkinInfoParam
end

-- Original source @WeaponAssemblyTool.lua, lines 1121-1132.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponMysticalPendantInfoFromItembase]
WeaponAssemblyTool.GetWeaponMysticalPendantInfoFromItembase = function(itembase)
  if isinvalid(itembase) then
    return nil
  end
  local propinfo = itembase:GetRawPropInfo()
  if isinvalid(propinfo) then
    return nil
  end
  return ItemBase.GetWeaponMysticalPendantInfoFromPropInfo(propinfo)
end

-- Original source @WeaponAssemblyTool.lua, lines 1136-1197.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPBPendantInfo2FPendantInfo]
WeaponAssemblyTool.SetPBPendantInfo2FPendantInfo = function(pbPendantInfo, cppPendantInfo)
  if isinvalid(cppPendantInfo) then
    return cppPendantInfo
  end
  local uniqueNumber = 0
  local customName
  local bSuitActive = false
  local bIsValid = isvalid(pbPendantInfo)
  if bIsValid then
    uniqueNumber = pbPendantInfo.unique_no
    customName = pbPendantInfo.custom_name
    bSuitActive = pbPendantInfo.suit_active
  end
  cppPendantInfo.UniqueNumber = setdefault(uniqueNumber, 0)
  cppPendantInfo.CustomName = setdefault(customName, "")
  cppPendantInfo.SuitActive = setdefault(bSuitActive, false)
  local bIsValidApperanceInfos = isvalid(cppPendantInfo.ApperanceInfos)
  if bIsValidApperanceInfos then
    local TempApperanceInfos = cppPendantInfo.ApperanceInfos
    TempApperanceInfos:Clear()
    cppPendantInfo.ApperanceInfos = TempApperanceInfos
  end
  local bIsValidShowInfos = bIsValid and isvalid(pbPendantInfo.show)
  if not bIsValidShowInfos then
    return cppPendantInfo
  end

  local function fSetApperanceInfo(mysticalPendantShowInfo)
    if isinvalid(cppPendantInfo) then
      return cppPendantInfo
    end
    local showType = 0
    local rarity = 0
    local mysticalId = 0
    local materialRandomSeed = 0
    if mysticalPendantShowInfo ~= nil then
      showType = mysticalPendantShowInfo.show_type
      rarity = mysticalPendantShowInfo.rarity
      if mysticalPendantShowInfo.appearance ~= nil then
        mysticalId = mysticalPendantShowInfo.appearance.id
        materialRandomSeed = mysticalPendantShowInfo.appearance.seed
      end
    end
    showType = setdefault(showType, 0)
    rarity = setdefault(rarity, 0)
    mysticalId = setdefault(mysticalId, 0)
    materialRandomSeed = setdefault(materialRandomSeed, 0)
    cppPendantInfo = UWeaponAssemblyBPLibrary.AddApperanceInfoToPendantInfo(cppPendantInfo, showType, rarity, mysticalId, materialRandomSeed)
  end

  for _, mysticalPendantShowInfo in pairs(pbPendantInfo.show) do
    fSetApperanceInfo(mysticalPendantShowInfo)
  end
  return cppPendantInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 1201-1214.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPropInfo2FPendantInfo]
WeaponAssemblyTool.SetPropInfo2FPendantInfo = function(propinfo, cppPendantInfo)
  if isinvalid(cppPendantInfo) then
    return cppPendantInfo
  end
  local pendantID = ItemBase.GetWeaponPendantIDFromPropInfo(propinfo)
  local pendantGUID = ItemBase.GetWeaponPendantGUIDFromPropInfo(propinfo)
  cppPendantInfo.PendantId = pendantID
  cppPendantInfo.PendantGUID = pendantGUID
  local pendantInfo = ItemBase.GetWeaponMysticalPendantInfoFromPropInfo(propinfo)
  cppPendantInfo = WeaponAssemblyTool.SetPBPendantInfo2FPendantInfo(pendantInfo, cppPendantInfo)
  return cppPendantInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 1218-1223.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPbWeaponSkinInfoParamFromWeaponDescription]
WeaponAssemblyTool.GetPbWeaponSkinInfoParamFromWeaponDescription = function(weaponDescription)
  if isinvalid(weaponDescription) then
    return nil
  end
  return weaponDescription:GetPbWeaponSkinInfoParam()
end

-- Original source @WeaponAssemblyTool.lua, lines 1227-1232.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPendantInfoFromWeaponDescription]
WeaponAssemblyTool.GetPendantInfoFromWeaponDescription = function(weaponDescription)
  if isinvalid(weaponDescription) then
    return nil
  end
  return weaponDescription:GetPendantInfo()
end

-- Original source @WeaponAssemblyTool.lua, lines 1235-1238.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetNewPbWeaponSkinInfoParam]
WeaponAssemblyTool.GetNewPbWeaponSkinInfoParam = function()
  local fPbWeaponSkininfoParam = FPbWeaponSkinInfoParam()
  return fPbWeaponSkininfoParam
end

-- Original source @WeaponAssemblyTool.lua, lines 1241-1244.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetNewPendantInfo]
WeaponAssemblyTool.GetNewPendantInfo = function()
  local fPendantInfo = FPendantInfo()
  return fPendantInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 1247-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetNewPendantApperanceInfo]
WeaponAssemblyTool.GetNewPendantApperanceInfo = function()
  local fPendantApperanceInfo = FPendantApperanceInfo()
  return fPendantApperanceInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 1254-1260.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:ChangeWeaponItemIDToPresetID]
WeaponAssemblyTool.ChangeWeaponItemIDToPresetID = function(itemID, armedForceMode, bClear)
  local type = ItemHelperTool.GetMainTypeById(itemID)
  itemID = type == EItemType.Receiver and WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(itemID, armedForceMode, bClear) or itemID
  return itemID
end

-- Original source @WeaponAssemblyTool.lua, lines 1264-1284.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetFunctionIdByPresetID]
WeaponAssemblyTool.GetFunctionIdByPresetID = function(presetID, armedForceMode)
  local mainType = ItemHelperTool.GetMainTypeById(presetID)
  local bIsPreset = mainType == EItemType.Weapon
  if not bIsPreset then
    return presetID
  end
  local solPrestID = 0
  local mpPresetID = 0
  armedForceMode = armedForceMode or Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    mpPresetID = presetID
  else
    solPrestID = presetID
  end
  local recId = URecFunctionTableManager.Get():GetFunctionIdByPresetID(solPrestID, mpPresetID)
  if recId == nil or recId == 0 then
    return presetID
  end
  return recId
end

-- Original source @WeaponAssemblyTool.lua, lines 1288-1300.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetRecIDByPresetID]
WeaponAssemblyTool.GetRecIDByPresetID = function(presetID)
  local mainType = ItemHelperTool.GetMainTypeById(presetID)
  local bIsPreset = mainType == EItemType.Weapon
  if not bIsPreset then
    return presetID
  end
  local recId = UGunPresetTableManager.Get():GetRecIDByPresetID(presetID)
  if recId == nil or recId == 0 then
    return presetID
  end
  return recId
end

-- Original source @WeaponAssemblyTool.lua, lines 1304-1327.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponAssemblyPointLimitByItemID]
WeaponAssemblyTool.GetWeaponAssemblyPointLimitByItemID = function(itemID)
  local oldItemID = itemID
  local mainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsPreset = mainType == EItemType.Weapon
  if bIsPreset then
    itemID = WeaponAssemblyTool.GetFunctionIdByPresetID(itemID, EArmedForceMode.MP)
  end
  local newMainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsReceiver = newMainType == EItemType.Receiver
  if not bIsReceiver then
    logerror("WeaponAssemblyTool.GetWeaponAssemblyPointLimitByItemID --- itemID: %d is not Receiver, ReceiverItemID: %d", oldItemID, itemID)
    return 0
  end
  local recRowData = URecFunctionTableManager.Get():GetRow(itemID)
  if recRowData.RecFunctionId == 0 then
    logerror("机匣RecId " .. itemID .. "不存在")
  end
  return recRowData.WeaponAssemblyPointLimit or 0
end

-- Original source @WeaponAssemblyTool.lua, lines 1330-1341.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponAssemblyPointByItemID]
WeaponAssemblyTool.GetWeaponAssemblyPointByItemID = function(itemID)
  local mainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsAdapter = mainType == EItemType.Adapter
  if not bIsAdapter then
    logerror("WeaponAssemblyTool.GetWeaponAssemblyPointByItemID --- itemID: %d is not Adapter", itemID)
    return 0
  end
  local partRow = UPartsDataTableManager.Get():GetRow(itemID)
  return partRow.WeaponAssemblyPoint or 0
end

-- Original source @WeaponAssemblyTool.lua, lines 1344-1385.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponAssemblyPointInfoByWeaponDec]
WeaponAssemblyTool.GetWeaponAssemblyPointInfoByWeaponDec = function(weaponDesctiption)
  local weaponAssemblyPoint = 0
  local weaponAssemblyPointLimit = 0

  local function callback()
    return weaponAssemblyPoint, weaponAssemblyPointLimit
  end

  if not weaponDesctiption then
    return callback()
  end
  local parts = weaponDesctiption:GetAllParts()
  local totalCount = parts:Num()
  if totalCount < 1 then
    return callback()
  end
  local invalidSocketGUID = G_GUNSMITH.SOCKET_GUID_INVALID
  local bAlready = false
  local lastItemID
  for i = 1, totalCount do
    local index = i - 1
    local node = parts:Get(index)
    local socketGUID = node.SocketGUID
    if socketGUID ~= invalidSocketGUID then
      local itemID = node.ItemId
      local mainType = ItemHelperTool.GetMainTypeById(itemID)
      local bIsWeaponOrReceiver = mainType == EItemType.Weapon or mainType == EItemType.Receiver
      if bIsWeaponOrReceiver then
        weaponAssemblyPointLimit = WeaponAssemblyTool.GetWeaponAssemblyPointLimitByItemID(itemID)
        if bAlready then
          logerror("WeaponAssemblyTool.GetWeaponAssemblyPointInfoByWeaponDec --- ERROR weaponDesctiption has two weapon or Receiver itemID ---- lastItemID: %d, itemID: %d", lastItemID, itemID)
        end
        lastItemID = itemID
        bAlready = true
      else
        weaponAssemblyPoint = weaponAssemblyPoint + WeaponAssemblyTool.GetWeaponAssemblyPointByItemID(itemID)
      end
    end
  end
  return callback()
end

-- Original source @WeaponAssemblyTool.lua, lines 1388-1427.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponAssemblyPointInfoByPropInfo]
WeaponAssemblyTool.GetWeaponAssemblyPointInfoByPropInfo = function(propInfo)
  local weaponAssemblyPoint = 0
  local weaponAssemblyPointLimit = 0

  local function callback()
    return weaponAssemblyPoint, weaponAssemblyPointLimit
  end

  if not propinfo or not propinfo.id then
    return callback()
  end
  weaponAssemblyPointLimit = WeaponAssemblyTool.GetWeaponAssemblyPointLimitByItemID(propinfo.id)

  local function checkValidData(id)
    if id and 0 < id then
      return true
    end
    return false
  end

  local function fAddPart(propinfos)
    local bIsValidData = not table.isempty(propinfos)
    if bIsValidData then
      for i, child in pairs(propinfos) do
        local itemID = child.prop_data.id
        local itemSlot = child.slot
        local bIsValidID = checkValidData(itemID)
        local bIsValidSlot = checkValidData(itemSlot)
        if bIsValidID and bIsValidSlot then
          weaponAssemblyPoint = weaponAssemblyPoint + WeaponAssemblyTool.GetWeaponAssemblyPointByItemID(itemID)
          if #child.prop_data.components > 0 then
            fAddPart(child.prop_data.components)
          end
        end
      end
    end
  end

  fAddPart(propinfo.components)
  return callback()
end

-- Original source @WeaponAssemblyTool.lua, lines 1432-1440.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPropInfoByItemBase]
WeaponAssemblyTool.GetPropInfoByItemBase = function(weaponItemBase)
  if isinvalid(weaponItemBase) then
    logerror("WeaponAssemblyTool.GetWeaponInfoByItemBase --- weaponItemBase:%d is error!!!")
    return nil
  end
  local propInfo = weaponItemBase:GetRawPropInfo()
  return propInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 1443-1446.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPropInfoByWeaponGUID]
WeaponAssemblyTool.GetPropInfoByWeaponGUID = function(weaponGUID)
  local weaponItemBase = Server.InventoryServer:GetItemByGid(weaponGUID, ESlotGroup.Player)
  return WeaponAssemblyTool.GetWeaponInfoByItemBase(weaponItemBase)
end

-- Original source @WeaponAssemblyTool.lua, lines 1449-1455.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponBullets]
WeaponAssemblyTool.GetWeaponBullets = function(propInfo)
  if propInfo == nil or propInfo.weapon == nil then
    return nil
  end
  local weaponInfo = propInfo.weapon
  return weaponInfo.load_bullets
end

-- Original source @WeaponAssemblyTool.lua, lines 1458-1465.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetCurShowWeaponBullet]
WeaponAssemblyTool.GetCurShowWeaponBullet = function(propInfo)
  local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
  if table.isempty(bullets) then
    return nil
  else
    return bullets[#bullets]
  end
end

-- Original source @WeaponAssemblyTool.lua, lines 1468-1487.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponBulletsByBulletID]
WeaponAssemblyTool.GetWeaponBulletsByBulletID = function(propInfo, bulletID)
  local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
  local bulletList = {}

  local function fCallback()
    return bulletList
  end

  if isinvalid(bullets) then
    return fCallback()
  end
  for _, bulletInfo in pairs(bullets) do
    if bulletInfo.id == bulletID then
      table.insert(bulletList, bulletInfo)
    end
  end
  return fCallback()
end

-- Original source @WeaponAssemblyTool.lua, lines 1490-1509.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponBulletsByBulletGUID]
WeaponAssemblyTool.GetWeaponBulletsByBulletGUID = function(propInfo, bulletGUID)
  local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
  local bulletList = {}

  local function fCallback()
    return bulletList
  end

  if isinvalid(bullets) then
    return fCallback()
  end
  for _, bulletInfo in pairs(bullets) do
    if bulletInfo.gid == bulletGUID then
      table.insert(bulletList, bulletInfo)
    end
  end
  return fCallback()
end

-- Original source @WeaponAssemblyTool.lua, lines 1512-1530.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponBulletNumAndCapacity]
WeaponAssemblyTool.GetWeaponBulletNumAndCapacity = function(propInfo)
  local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
  local capacity = WeaponAssemblyTool.GetWeaponCapacity(propInfo)
  local currentBulletNum = 0

  local function fCallback()
    return currentBulletNum, capacity
  end

  if isinvalid(bullets) then
    return fCallback()
  end
  for _, bulletInfo in pairs(bullets) do
    currentBulletNum = currentBulletNum + bulletInfo.num
  end
  return fCallback()
end

-- Original source @WeaponAssemblyTool.lua, lines 1533-1561.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponCapacity]
WeaponAssemblyTool.GetWeaponCapacity = function(propInfo)
  if not propInfo then
    return 0
  end
  local weaponItemID = propInfo.id
  local capacity = 0
  if propInfo and propInfo.weapon and propInfo.weapon.magazine_capacity then
    capacity = propInfo.weapon.magazine_capacity
  end
  if capacity == 0 then
    local weaponClipAmmoCount = WeaponAssemblyTool.GetWeaponClipAmmoCount(weaponItemID)
    local weaponClipAmmoCountInPropInfo, addCapacity = WeaponAssemblyTool.GetWeaponClipAmmoCountInPropInfo(propInfo)
    if weaponClipAmmoCountInPropInfo == nil or weaponClipAmmoCountInPropInfo == 0 then
      capacity = weaponClipAmmoCount
    else
      capacity = weaponClipAmmoCountInPropInfo
    end
    if addCapacity then
      capacity = capacity + addCapacity
    end
  end
  return capacity
end

-- Original source @WeaponAssemblyTool.lua, lines 1564-1579.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponClipAmmoCount]
WeaponAssemblyTool.GetWeaponClipAmmoCount = function(weaponItemID)
  local WeaponAttributeTableConfig = Facade.TableManager:GetTable("WeaponBase/WeaponAttributeTable")
  local weaponDataAttributeDataRow
  if isvalid(WeaponAttributeTableConfig) then
    for _, Row in pairs(WeaponAttributeTableConfig) do
      if Row.recId == weaponItemID then
        weaponDataAttributeDataRow = Row
        break
      end
    end
  end
  if isinvalid(weaponDataAttributeDataRow) then
    return 0
  end
  return weaponDataAttributeDataRow.WeaponClipAmmoCount
end

-- Original source @WeaponAssemblyTool.lua, lines 1582-1597.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetProjectileNumPerShot]
WeaponAssemblyTool.GetProjectileNumPerShot = function(weaponItemID)
  local WeaponAttributeTableConfig = Facade.TableManager:GetTable("WeaponBase/WeaponAttributeTable")
  local weaponDataAttributeDataRow
  if isvalid(WeaponAttributeTableConfig) then
    for _, Row in pairs(WeaponAttributeTableConfig) do
      if Row.recId == weaponItemID then
        weaponDataAttributeDataRow = Row
        break
      end
    end
  end
  if isinvalid(weaponDataAttributeDataRow) then
    return 0
  end
  return weaponDataAttributeDataRow.ProjectileNumPerShot
end

-- Original source @WeaponAssemblyTool.lua, lines 1600-1645.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponClipAmmoCountInPropInfo]
WeaponAssemblyTool.GetWeaponClipAmmoCountInPropInfo = function(propInfo)
  local function checkValidData(id)
    if id and 0 < id then
      return true
    end
    return false
  end

  local magazinePartItemID
  local partItemIDs = {}

  local function fFindMagazinePart(propInfoList)
    local bIsValidData = not table.isempty(propInfoList)
    if bIsValidData then
      local partItemID
      for i, child in pairs(propInfoList) do
        local itemID = child.prop_data.id
        local bIsMagazinePart = WeaponAssemblyTool.IsMagazinePart(itemID)
        if bIsMagazinePart then
          magazinePartItemID = itemID
        else
          table.insert(partItemIDs, itemID)
        end
        local itemSlot = child.slot
        local bIsValidID = checkValidData(itemID)
        local bIsValidSlot = checkValidData(itemSlot)
        if bIsValidID and bIsValidSlot and child.prop_data.components and #child.prop_data.components > 0 then
          fFindMagazinePart(child.prop_data.components)
        end
      end
    end
  end

  fFindMagazinePart(propInfo.components)
  local capacity, addCapacity = 0, 0
  if magazinePartItemID then
    capacity = WeaponAssemblyTool.GetCapacityByPartItemID(magazinePartItemID)
  end
  for _, partItemID in ipairs(partItemIDs) do
    local _, partAddCapacity = WeaponAssemblyTool.GetCapacityByPartItemID(partItemID)
    addCapacity = addCapacity + partAddCapacity
  end
  return capacity, addCapacity
end

-- Original source @WeaponAssemblyTool.lua, lines 1648-1690.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetCapacityByPartItemID]
WeaponAssemblyTool.GetCapacityByPartItemID = function(partItemID)
  local capacity = 0
  local addCapacity = 0
  local bSuccess = false
  bSuccess, capacity, addCapacity = PartsFunctionTableManager.Get():GetCapacityByPartItemID(partItemID, capacity, addCapacity)
  if not bSuccess then
    return 0, 0
  end
  return capacity or 0, addCapacity or 0
end

-- Original source @WeaponAssemblyTool.lua, lines 1693-1695.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsMagazinePart]
WeaponAssemblyTool.IsMagazinePart = function(partItemID)
  return WeaponAssemblyTool.IsAdapterPart(partItemID, ItemConfig.EAdapterItemType.Magazine)
end

-- Original source @WeaponAssemblyTool.lua, lines 1698-1720.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponIDFromWeaponDescription]
WeaponAssemblyTool.GetWeaponIDFromWeaponDescription = function(weaponDesc)
  if isinvalid(weaponDesc) then
    return 0
  end
  local weaponParts = weaponDesc.WeaponParts
  if isinvalid(weaponParts) then
    return 0
  end
  local partNum = weaponParts:Num()
  if partNum <= 0 then
    return 0
  end
  local weaponPart = weaponParts:Get(0)
  if isinvalid(weaponPart) then
    return 0
  end
  local weaponID = weaponPart.ItemId
  return weaponID
end

-- Original source @WeaponAssemblyTool.lua, lines 1722-1749.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsUnlockMPWeapon2Part]
WeaponAssemblyTool.IsUnlockMPWeapon2Part = function(weaponID, partID)
  local bIsMPWeaponExtraUnLockPart = WeaponAssemblyTool.IsMPWeaponExtraUnLockPart(weaponID, partID)
  if bIsMPWeaponExtraUnLockPart then
    return true, ECompLockReason.Unlock
  end
  local bIsInMPUnlockTable = WeaponAssemblyTool.IsInMPWeaponLevelPartsTable(weaponID, partID)
  if not bIsInMPUnlockTable then
    return false, ECompLockReason.NotInTable
  end
  local curWeaponLevel = WeaponAssemblyTool.GetMPWeaponLevel(weaponID)
  local unLockLvl = Server.WeaponAssemblyServer:GetWeaponPartsUnLockLvl(weaponID, partID)
  if unLockLvl <= 0 then
    return false, ECompLockReason.LevelLock
  end
  if curWeaponLevel >= unLockLvl then
    return true, ECompLockReason.Unlock
  else
    return false, ECompLockReason.LevelLock
  end
end

-- Original source @WeaponAssemblyTool.lua, lines 1751-1765.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsMPWeaponExtraUnLockPart]
WeaponAssemblyTool.IsMPWeaponExtraUnLockPart = function(weaponID, partID)
  local bIsMPWeaponExtraUnLockPart = Server.InventoryServer:IsMPWeaponSvrUnLockPart(weaponID, partID)
  if bIsMPWeaponExtraUnLockPart then
    return true
  end
  local bIsGlobalUnLock = Server.InventoryServer:GetIsUnLockMPWeaponGlobalParts(weaponID, partID)
  if bIsGlobalUnLock then
    return true
  end
  return false
end

-- Original source @WeaponAssemblyTool.lua, lines 1767-1792.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsValidMPPartID]
WeaponAssemblyTool.IsValidMPPartID = function(weaponID, partID)
  local bIsValid = WeaponAssemblyTool.IsInMPWeaponLevelPartsTable(weaponID, partID)
  if bIsValid then
    return true
  end
  local bIsGlobalUnLock = Server.InventoryServer:GetIsUnLockMPWeaponGlobalParts(weaponID, partID)
  if bIsGlobalUnLock then
    return true
  end
  bIsValid = Server.ItemUnlockPathServer:HasItemUnlockPathBySource(EArmedForceMode.MP, partID, EItemUnlockSources.Activity)
  if bIsValid then
    return true
  end
  bIsValid = Server.ItemUnlockPathServer:HasItemUnlockPathBySource(EArmedForceMode.MP, partID, EItemUnlockSources.Armory)
  if bIsValid then
    return true
  end
  return false
end

-- Original source @WeaponAssemblyTool.lua, lines 1796-1806.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsInMPWeaponLevelPartsTable]
WeaponAssemblyTool.IsInMPWeaponLevelPartsTable = function(weaponID, partID)
  local bIsInMPWeaponLevelPartsTable = Server.WeaponAssemblyServer:CheckWeaponPartByMPTable(weaponID, partID)
  if not bIsInMPWeaponLevelPartsTable then
    if not MapErr2Printed[partID] then
      logerror("WeaponAssemblyTool.IsInMPWeaponLevelPartsTable(weaponID, partID)  MPWeaponLevelParts 配置不存在", weaponID, partID)
    end
    MapErr2Printed[partID] = true
    return false
  end
  return true
end

-- Original source @WeaponAssemblyTool.lua, lines 1809-1815.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetMPWeaponLevel]
WeaponAssemblyTool.GetMPWeaponLevel = function(weaponID)
  local weaponExp = WeaponAssemblyTool.GetMPWeaponCurrentExp(weaponID)
  local weaponLevel = Server.WeaponAssemblyServer:GetWeaponLevelMsgByExp(weaponID, weaponExp)
  return weaponLevel
end

-- Original source @WeaponAssemblyTool.lua, lines 1818-1827.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetMPWeaponCurrentExp]
WeaponAssemblyTool.GetMPWeaponCurrentExp = function(weaponID)
  local weaponItemBase = Server.InventoryServer:GetItemFromID(weaponID, ESlotGroup.MPApply)
  local bIsValidWeapon = isvalid(weaponItemBase)
  if not bIsValidWeapon then
    return 0
  end
  local weaponPropInfo = weaponItemBase:GetRawPropInfo()
  return WeaponAssemblyTool.GetMPWeaponCurrentExpFromPropInfo(weaponPropInfo)
end

-- Original source @WeaponAssemblyTool.lua, lines 1830-1835.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetMPWeaponCurrentExpFromPropInfo]
WeaponAssemblyTool.GetMPWeaponCurrentExpFromPropInfo = function(weaponPropInfo)
  if weaponPropInfo == nil or weaponPropInfo.weapon == nil then
    return 0
  end
  return weaponPropInfo.weapon.exp or 0
end

-- Original source @WeaponAssemblyTool.lua, lines 1838-1869.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:CheckWeaponHasAvailableEmptyAdapterSocket]
WeaponAssemblyTool.CheckWeaponHasAvailableEmptyAdapterSocket = function(weaponDesc, itemID)
  if not weaponDesc or not itemID then
    return false
  end
  local allNodeTree = UAssembleWeaponDataLibrary.GetAssemblePartNodesFromeDesc(weaponDesc)
  local allWeaponPartNodes = allNodeTree.AllNodes
  for _, node in pairs(allWeaponPartNodes) do
    if node.NodeType == EModularPartNodeType.Adpater then
      for _, socket in pairs(node.AllSocketList) do
        local ItemConf = ItemConfigTool.GetItemConfigById(socket.AttachItemId)
        if (socket.AttachItemId == 0 or ItemConf and ItemConf.IsModelOnly and ItemHelperTool.GetMainTypeById(socket.AttachItemId) ~= 12) and UAssembleWeaponDataLibrary.CheckSocketCanAddItem(socket, node.ItemId, itemID) then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @WeaponAssemblyTool.lua, lines 1873-1899.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponSuitableSocketsForAdapter]
WeaponAssemblyTool.GetWeaponSuitableSocketsForAdapter = function(weaponDesc, itemID)
  if not weaponDesc or not itemID then
    return {}
  end
  local suitableSocketIDs = {}
  suitableSocketIDs = UAssembleWeaponDataLibrary.FindValidSocketIdList(weaponDesc, itemID)
  return suitableSocketIDs
end

-- Original source @WeaponAssemblyTool.lua, lines 1903-1908.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPendantIDFormPropInfo]
WeaponAssemblyTool.GetPendantIDFormPropInfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  return propinfo.weapon.pendant_id or 0
end

-- Original source @WeaponAssemblyTool.lua, lines 1912-1917.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPendantGUIDFormPropInfo]
WeaponAssemblyTool.GetPendantGUIDFormPropInfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  return propinfo.weapon.pendant_gid or 0
end

-- Original source @WeaponAssemblyTool.lua, lines 1920-1934.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPendantID2PropInfo]
WeaponAssemblyTool.SetPendantID2PropInfo = function(propinfo, pendantID)
  if propinfo == nil then
    return
  end
  if pendantID == nil then
    pendantID = 0
  end
  if isinvalid(propinfo.weapon) then
    propinfo.weapon = {}
  end
  propinfo.weapon.pendant_id = pendantID
end

-- Original source @WeaponAssemblyTool.lua, lines 1936-1950.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:ResetPendantInfo]
WeaponAssemblyTool.ResetPendantInfo = function(propinfo)
  if propinfo == nil then
    return propinfo
  end
  if isinvalid(propinfo.weapon) then
    propinfo.weapon = {}
  end
  propinfo.weapon.pendant_id = 0
  propinfo.weapon.pendant_gid = 0
  propinfo.mystical_pendant_data = {}
  return propinfo
end

-- Original source @WeaponAssemblyTool.lua, lines 1952-1967.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:ResetSkinInfo]
WeaponAssemblyTool.ResetSkinInfo = function(propinfo)
  if propinfo == nil then
    return propinfo
  end
  ItemBase.SetWeaponSkinID2PropInfo(propinfo, 0)
  ItemBase.SetWeaponSkinGUID2PropInfo(propinfo, 0)
  local skinInfo = pb.WeaponSkinInfo:New()
  local fancyColorID = 0
  local bLockAllAppearance = false
  skinInfo.color = fancyColorID
  skinInfo.transmog = bLockAllAppearance
  ItemBase.SetWeaponSkinInfo2PropInfo(propinfo, skinInfo)
  return propinfo
end

-- Original source @WeaponAssemblyTool.lua, lines 1972-1983.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:ComparePBWeaponSkinInfo]
WeaponAssemblyTool.ComparePBWeaponSkinInfo = function(lhs, rhs)
  if lhs == nil or rhs == nil then
    return false
  end
  local bEqual = true
  bEqual = bEqual and lhs.skin_id == rhs.skin_id
  bEqual = bEqual and lhs.skin_gid == rhs.skin_gid
  bEqual = bEqual and lhs.color == rhs.color
  bEqual = bEqual and lhs.transmog == rhs.transmog
  return bEqual
end

-- Original source @WeaponAssemblyTool.lua, lines 1988-2004.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:ComparePBMysticalSkinInfo]
WeaponAssemblyTool.ComparePBMysticalSkinInfo = function(lhs, rhs)
  if lhs == nil or rhs == nil then
    return false
  end
  local bEqual = true
  bEqual = bEqual and lhs.rarity == rhs.rarity
  bEqual = bEqual and lhs.color == rhs.color
  bEqual = bEqual and lhs.material == rhs.material
  bEqual = bEqual and lhs.wear == rhs.wear
  bEqual = bEqual and lhs.unique_no == rhs.unique_no
  bEqual = bEqual and lhs.kill_cnter == rhs.kill_cnter
  bEqual = bEqual and lhs.custom_name == rhs.custom_name
  bEqual = bEqual and lhs.appearance.id == rhs.appearance.id
  bEqual = bEqual and lhs.appearance.seed == rhs.appearance.seed
  return bEqual
end

-- Original source @WeaponAssemblyTool.lua, lines 2007-2009.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsPendantPart]
WeaponAssemblyTool.IsPendantPart = function(partItemID)
  return WeaponAssemblyTool.IsAdapterPart(partItemID, ItemConfig.EAdapterItemType.Pendant)
end

-- Original source @WeaponAssemblyTool.lua, lines 2013-2021.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsAdapterPart]
WeaponAssemblyTool.IsAdapterPart = function(partItemID, adapterSubType)
  local mainType = ItemHelperTool.GetMainTypeById(partItemID)
  local bIsAdapterPart = mainType == EItemType.Adapter
  if adapterSubType then
    local subType = ItemHelperTool.GetSubTypeById(partItemID)
    bIsAdapterPart = bIsAdapterPart and subType == adapterSubType
  end
  return bIsAdapterPart
end

-- Original source @WeaponAssemblyTool.lua, lines 2026-2032.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsAssemblyPart]
WeaponAssemblyTool.IsAssemblyPart = function(partItemID)
  local mainType = ItemHelperTool.GetMainTypeById(partItemID)
  local bIsAdapterPart = mainType == EItemType.Adapter
  local bVirutal = UAssembleWeaponDataLibrary.IsVirutalPartItem(partItemID)
  local bIsPendantPart = WeaponAssemblyTool.IsPendantPart(partItemID)
  return bIsAdapterPart and not bVirutal and not bIsPendantPart
end

-- Original source @WeaponAssemblyTool.lua, lines 2034-2039.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetSkinIDFromPropinfo]
WeaponAssemblyTool.GetSkinIDFromPropinfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  return propinfo.weapon.skin_id or 0
end

-- Original source @WeaponAssemblyTool.lua, lines 2041-2046.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetSkinGUIDFromPropinfo]
WeaponAssemblyTool.GetSkinGUIDFromPropinfo = function(propinfo)
  if propinfo == nil or propinfo.weapon == nil then
    return 0
  end
  return propinfo.weapon.skin_gid or 0
end

-- Original source @WeaponAssemblyTool.lua, lines 2049-2062.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsUnlockMPWeapon2PartIncludeSkin]
WeaponAssemblyTool.IsUnlockMPWeapon2PartIncludeSkin = function(weaponID, id, skinID)
  local bIsUnlockMPWeapon2Part, eCompLockReason = WeaponAssemblyTool.IsUnlockMPWeapon2Part(weaponID, id)
  if bIsUnlockMPWeapon2Part then
    return bIsUnlockMPWeapon2Part, eCompLockReason
  end
  bIsUnlockMPWeapon2Part = Server.InventoryServer:GetMPWeaponSkinIsUnLockPartsInfo(weaponID, skinID, id)
  if bIsUnlockMPWeapon2Part then
    return true, ECompLockReason.Unlock
  else
    return false, ECompLockReason.SkinLock
  end
end

-- Original source @WeaponAssemblyTool.lua, lines 2069-2107.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsAllUnlockMPWeapon2Part]
WeaponAssemblyTool.IsAllUnlockMPWeapon2Part = function(propinfo, skinID)
  if not propinfo or not propinfo.id then
    return false, ECompLockReason.Invalid
  end
  local weaponID = propinfo.id
  skinID = skinID or WeaponAssemblyTool.GetSkinIDFromPropinfo(propinfo)

  local function fIsUnlockPartFromComponents(components)
    local bUnlockResult = true
    local eCompLockReason = ECompLockReason.Unlock
    if components == nil or next(components) == nil then
      return bUnlockResult, eCompLockReason
    end
    for i, child in pairs(components) do
      local partID = child.prop_data.id
      if partID and 0 < partID and 0 < child.slot then
        local bVirutal = UAssembleWeaponDataLibrary.IsVirutalPartItem(partID)
        if not bVirutal then
          bUnlockResult, eCompLockReason = WeaponAssemblyTool.IsUnlockMPWeapon2PartIncludeSkin(weaponID, partID, skinID)
        else
          bUnlockResult = bVirutal
        end
        if not bUnlockResult then
          return false, eCompLockReason
        end
        bUnlockResult = fIsUnlockPartFromComponents(child.prop_data.components)
        if not bUnlockResult then
          return false, eCompLockReason
        end
      end
    end
    return bUnlockResult, eCompLockReason
  end

  local bUnlock, eCompLockReason = fIsUnlockPartFromComponents(propinfo.components)
  return bUnlock, eCompLockReason
end

-- Original source @WeaponAssemblyTool.lua, lines 2115-2123.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsAllUnlockMPWeapon2PartFromPropInfo]
WeaponAssemblyTool.IsAllUnlockMPWeapon2PartFromPropInfo = function(curPropInfo, targetPropInfo, bOverrideSkinInfo)
  bOverrideSkinInfo = setdefault(bOverrideSkinInfo, false)
  local skinID = WeaponAssemblyTool.GetSkinIDFromPropinfo(curPropInfo)
  if bOverrideSkinInfo then
    skinID = WeaponAssemblyTool.GetSkinIDFromPropinfo(targetPropInfo)
  end
  return WeaponAssemblyTool.IsAllUnlockMPWeapon2Part(targetPropInfo, skinID)
end

-- Original source @WeaponAssemblyTool.lua, lines 2132-2179.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetUnlocksAndLocksMPWeapon2Part]
WeaponAssemblyTool.GetUnlocksAndLocksMPWeapon2Part = function(propinfo, skinID, bContainVirutal, bContainedPendant)
  local unlocks = {}
  local locks = {}

  local function fReturnFunc()
    return unlocks, locks
  end

  if not propinfo or not propinfo.id then
    return fReturnFunc()
  end
  bContainVirutal = setdefault(bContainVirutal, false)
  bContainedPendant = setdefault(bContainedPendant, false)
  local weaponID = propinfo.id
  skinID = skinID or WeaponAssemblyTool.GetSkinIDFromPropinfo(propinfo)

  local function fAddToTables(bIsUnlock, itemID)
    if bIsUnlock then
      table.insert(unlocks, itemID)
    else
      table.insert(locks, itemID)
    end
  end

  local function fProcessor(currentPropInfo, slotIndex)
    local bIsWeapon = slotIndex == 0
    local itemID = currentPropInfo.id or 0
    local bVirutal = not bIsWeapon or UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if bContainVirutal and bVirutal then
      fAddToTables(true, itemID)
    end
    local bIsPendant = not bIsWeapon or WeaponAssemblyTool.IsPendantPart(itemID)
    if bContainedPendant and bIsPendant then
      local itemBase = Server.CollectionServer:GetCollectionItemById(itemID, 0)
      local bIsUnlock = isvalid(itemBase)
      fAddToTables(bIsUnlock, itemID)
    end
    if not bVirutal and not bIsPendant then
      local bIsUnlock = WeaponAssemblyTool.IsUnlockMPWeapon2PartIncludeSkin(weaponID, itemID, skinID)
      fAddToTables(bIsUnlock, itemID)
    end
  end

  WeaponAssemblyTool.PropInfoIterator(propinfo, 0, fProcessor)
  return fReturnFunc()
end

-- Original source @WeaponAssemblyTool.lua, lines 2189-2197.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetUnlocksAndLocksMPWeapon2PartFromPropInfo]
WeaponAssemblyTool.GetUnlocksAndLocksMPWeapon2PartFromPropInfo = function(curPropInfo, targetPropInfo, bOverrideSkinInfo, bContainVirutal, bContainedPendant)
  bOverrideSkinInfo = setdefault(bOverrideSkinInfo, false)
  local skinID = WeaponAssemblyTool.GetSkinIDFromPropinfo(curPropInfo)
  if bOverrideSkinInfo then
    skinID = WeaponAssemblyTool.GetSkinIDFromPropinfo(targetPropInfo)
  end
  return WeaponAssemblyTool.GetUnlocksAndLocksMPWeapon2Part(targetPropInfo, skinID, bContainVirutal, bContainedPendant)
end

-- Original source @WeaponAssemblyTool.lua, lines 2204-2229.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:LinkMPWeaponPartGUID]
WeaponAssemblyTool.LinkMPWeaponPartGUID = function(propinfo, bAddWeaponGUID)
  if not propinfo or not propinfo.id then
    return propinfo
  end
  bAddWeaponGUID = setdefault(bAddWeaponGUID, true)

  local function fProcessor(currentPropInfo, slotIndex)
    local itemID = currentPropInfo.id or 0
    local bIsValid = slotIndex == 0 or not UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID) and not WeaponAssemblyTool.IsPendantPart(itemID)
    if not bIsValid then
      return
    end
    local itemBase = Server.InventoryServer:GetItemFromID(itemID, ESlotGroup.MPApply, 1)
    local bContained = itemBase ~= nil
    local bAllowSet = slotIndex ~= 0 or bAddWeaponGUID
    if bContained and bAllowSet then
      local itemGUID = itemBase == nil and 0 or itemBase.gid
      currentPropInfo.gid = itemGUID
    end
  end

  WeaponAssemblyTool.PropInfoIterator(propinfo, 0, fProcessor)
  return propinfo
end

-- Original source @WeaponAssemblyTool.lua, lines 2231-2251.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:PropInfoIterator]
WeaponAssemblyTool.PropInfoIterator = function(propinfo, slotIndex, fProcessor)
  local function fIsValidPropInfo(currentPropInfo, currentSlotIndex)
    return currentPropInfo ~= nil and currentPropInfo.id and currentSlotIndex ~= nil and 0 <= currentSlotIndex
  end

  local bIsValid = fIsValidPropInfo(propinfo, slotIndex)
  if not bIsValid then
    return
  end
  if fProcessor then
    fProcessor(propinfo, slotIndex)
  end
  if isinvalid(propinfo.components) or #propinfo.components <= 0 then
    return
  end
  for i, child in pairs(propinfo.components) do
    WeaponAssemblyTool.PropInfoIterator(child.prop_data, child.slot, fProcessor)
  end
end

-- Original source @WeaponAssemblyTool.lua, lines 2254-2281.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:Desc_To_ItemGUID2IDs]
WeaponAssemblyTool.Desc_To_ItemGUID2IDs = function(desctiption)
  if not desctiption then
    return nil
  end
  local parts = desctiption:GetAllParts()
  local totalCount = parts:Num()
  if totalCount < 1 then
    return nil
  end
  local invalidSocketGUID = G_GUNSMITH.SOCKET_GUID_INVALID
  local itemGUID2IDs = {}
  for i = 1, totalCount do
    local index = i - 1
    local node = parts:Get(index)
    local itemID = node.ItemId
    local itemGUID = node.GUID
    local socketGUID = node.SocketGUID
    local bIsValid = itemID ~= 0 and itemGUID ~= 0 and socketGUID ~= invalidSocketGUID
    bIsValid = bIsValid and not UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    bIsValid = bIsValid and not WeaponAssemblyTool.IsPendantPart(itemID)
    if bIsValid then
      itemGUID2IDs[itemGUID] = itemID
    end
  end
  return itemGUID2IDs
end

-- Original source @WeaponAssemblyTool.lua, lines 2283-2289.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetPendantCustomNameByPBPendantInfo]
WeaponAssemblyTool.GetPendantCustomNameByPBPendantInfo = function(pbPendantInfo)
  if not pbPendantInfo then
    return nil
  end
  return pbPendantInfo.custom_name
end

-- Original source @WeaponAssemblyTool.lua, lines 2291-2312.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetItemIDsByPropInfo]
WeaponAssemblyTool.GetItemIDsByPropInfo = function(propinfo, bFilterVirtual, bFilterPendant, bFilterRepeat)
  bFilterVirtual = setdefault(bFilterVirtual, false)
  bFilterPendant = setdefault(bFilterPendant, false)
  bFilterRepeat = setdefault(bFilterRepeat, false)
  local itemIDs = {}

  local function fProcessor(currentPropInfo, slotIndex)
    local itemID = currentPropInfo.id
    local bFiltered = bFilterVirtual and UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    bFiltered = bFiltered or bFilterPendant and WeaponAssemblyTool.IsPendantPart(itemID)
    bFiltered = bFiltered or bFilterRepeat and table.contains(itemIDs, itemID)
    if bFiltered then
      return
    end
    table.insert(itemIDs, itemID)
  end

  WeaponAssemblyTool.PropInfoIterator(propinfo, 0, fProcessor)
  return itemIDs
end

-- Original source @WeaponAssemblyTool.lua, lines 2314-2318.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:OverrideDefaultAppearanceInfo]
WeaponAssemblyTool.OverrideDefaultAppearanceInfo = function(propinfo)
  WeaponAssemblyTool.SetDefaultSkinIDAndGUID(propinfo)
  WeaponAssemblyTool.SetDefaultPendantIDAndGUID(propinfo)
  return Server.InventoryServer:OverridePropInfoSkinInfosChecked(propinfo)
end

-- Original source @WeaponAssemblyTool.lua, lines 2320-2323.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:OverrideDefaultSkinInfo]
WeaponAssemblyTool.OverrideDefaultSkinInfo = function(propinfo)
  WeaponAssemblyTool.SetDefaultSkinIDAndGUID(propinfo)
  return Server.InventoryServer:OverridePropInfoSkinInfosChecked(propinfo)
end

-- Original source @WeaponAssemblyTool.lua, lines 2325-2339.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetDefaultSkinIDAndGUID]
WeaponAssemblyTool.SetDefaultSkinIDAndGUID = function(propinfo)
  if not propinfo or not propinfo.id then
    return false
  end
  local weaponID = propinfo.id
  local solGlobalEquippedID = Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(weaponID)
  if solGlobalEquippedID then
    ItemBase.SetWeaponSkinID2PropInfo(propinfo, solGlobalEquippedID)
  end
  local solGlobalEquippedGUID = Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(weaponID)
  if solGlobalEquippedGUID then
    ItemBase.SetWeaponSkinGUID2PropInfo(propinfo, solGlobalEquippedGUID)
  end
  return true
end

-- Original source @WeaponAssemblyTool.lua, lines 2341-2344.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:OverrideDefaultPendantInfo]
WeaponAssemblyTool.OverrideDefaultPendantInfo = function(propinfo)
  WeaponAssemblyTool.SetDefaultPendantIDAndGUID(propinfo)
  return Server.InventoryServer:OverridePropInfoSkinInfosChecked(propinfo)
end

-- Original source @WeaponAssemblyTool.lua, lines 2346-2360.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetDefaultPendantIDAndGUID]
WeaponAssemblyTool.SetDefaultPendantIDAndGUID = function(propinfo)
  if not propinfo or not propinfo.id then
    return false
  end
  local weaponID = propinfo.id
  local solGlobalEquippedID = Server.InventoryServer:GetWeaponPendantIDFromBaseWeaponID(weaponID)
  if solGlobalEquippedID then
    ItemBase.SetWeaponPendantID2PropInfo(propinfo, solGlobalEquippedID)
  end
  local solGlobalEquippedGUID = Server.InventoryServer:GetWeaponPendantGUIDFromBaseWeaponID(weaponID)
  if solGlobalEquippedGUID then
    ItemBase.SetWeaponPendantGUID2PropInfo(propinfo, solGlobalEquippedGUID)
  end
  return true
end

-- Original source @WeaponAssemblyTool.lua, lines 2362-2379.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:OverrideAppearanceInfoByPropInfo]
WeaponAssemblyTool.OverrideAppearanceInfoByPropInfo = function(curPropInfo, targetPropInfo)
  if not (curPropInfo and curPropInfo.id and targetPropInfo) or not targetPropInfo.id then
    return false
  end
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(targetPropInfo)
  ItemBase.SetWeaponSkinID2PropInfo(curPropInfo, skinID)
  local skinGUID = ItemBase.GetWeaponSkinGUIDFromPropInfo(targetPropInfo)
  ItemBase.SetWeaponSkinGUID2PropInfo(curPropInfo, skinGUID)
  local pendantID = ItemBase.GetWeaponPendantIDFromPropInfo(targetPropInfo)
  ItemBase.SetWeaponPendantID2PropInfo(curPropInfo, pendantID)
  local pendantGUID = ItemBase.GetWeaponPendantGUIDFromPropInfo(targetPropInfo)
  ItemBase.SetWeaponPendantGUID2PropInfo(curPropInfo, pendantGUID)
  return Server.InventoryServer:OverridePropInfoSkinInfosChecked(curPropInfo)
end

-- Original source @WeaponAssemblyTool.lua, lines 2382-2398.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsCrosshairPart]
WeaponAssemblyTool.IsCrosshairPart = function(partItemID)
  local scoFunctionDataRow = WeaponAssemblyTool.GetScoFunctionDataRow(partItemID)
  local bIsValid = isvalid(scoFunctionDataRow)
  if not bIsValid then
    return false
  end
  local crosshairRatios = scoFunctionDataRow.CrosshairRatios
  local crosshairPaths = scoFunctionDataRow.CrosshairPaths
  bIsValid = isvalid(crosshairRatios) and crosshairRatios.Num and isvalid(crosshairPaths) and crosshairPaths.Num
  if not bIsValid then
    return false
  end
  local ratioNum = crosshairRatios:Num() or 0
  local pathNum = crosshairPaths:Num() or 0
  return 1 <= ratioNum and 1 <= pathNum
end

-- Original source @WeaponAssemblyTool.lua, lines 2400-2415.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetScoFunctionDataRow]
WeaponAssemblyTool.GetScoFunctionDataRow = function(partItemID)
  local ScoFunctionTableConfig = Facade.TableManager:GetTable("WeaponPart/ScoFunctionTable")
  local scoFunctionDataRow
  if isvalid(ScoFunctionTableConfig) then
    for _, Row in pairs(ScoFunctionTableConfig) do
      if Row.ItemId == partItemID then
        scoFunctionDataRow = Row
        break
      end
    end
  end
  if isinvalid(scoFunctionDataRow) then
    return nil
  end
  return scoFunctionDataRow
end

-- Original source @WeaponAssemblyTool.lua, lines 2417-2429.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:PrintWeaponSkinInfo]
WeaponAssemblyTool.PrintWeaponSkinInfo = function(weaponDesc)
  logerror("WeaponAssemblyTool.PrintWeaponSkinInfo -- Start --- ")
  local bIsValid = isvalid(weaponDesc) and weaponDesc.GetSkinInfo
  if not bIsValid then
    logerror("WeaponAssemblyTool.PrintWeaponSkinInfo -- weaponDesc is invalid")
    return
  end
  local skinInfo = weaponDesc:GetSkinInfo()
  logerror("WeaponAssemblyTool.PrintWeaponSkinInfo -- SkinId: ", skinInfo.SkinId, ", SkinGid: ", skinInfo.SkinGid, ", SkinApperanceId: ", skinInfo.SkinApperanceId, ", MysticalId: ", skinInfo.MysticalId, ", FancyColorID: ", skinInfo.FancyColorID, ", Wear: ", skinInfo.Wear, ", MaterialRandomSeed: ", skinInfo.MaterialRandomSeed, ", UniqueNumber: ", skinInfo.UniqueNumber, ", KillCnt: ", skinInfo.KillCnt)
  logerror("WeaponAssemblyTool.PrintWeaponSkinInfo -- End --- ")
end

-- Original source @WeaponAssemblyTool.lua, lines 2431-2450.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:PrintPrintSkinInfo]
WeaponAssemblyTool.PrintPrintSkinInfo = function(propInfo)
  logerror("WeaponAssemblyTool.PrintPrintSkinInfo -- Start --- ")
  local bIsValid = isvalid(propInfo) and isvalid(propInfo.weapon)
  if not bIsValid then
    logerror("WeaponAssemblyTool.PrintPrintSkinInfo -- propInfo is invalid")
    return
  end
  local weapon = propInfo.weapon
  logerror("WeaponAssemblyTool.PrintPrintSkinInfo -- SkinId: ", weapon.skin_id, ", SkinGid: ", weapon.skin_gid)
  local mystical_skin_data = propInfo.mystical_skin_data
  bIsValid = isvalid(mystical_skin_data)
  if not bIsValid then
    logerror("WeaponAssemblyTool.PrintPrintSkinInfo -- mystical_skin_data is invalid")
    return
  end
  logerror("WeaponAssemblyTool.PrintPrintSkinInfo -- rarity: ", mystical_skin_data.rarity, ", color: ", mystical_skin_data.color, ", material: ", mystical_skin_data.material, ", wear: ", mystical_skin_data.wear, ", unique_no: ", mystical_skin_data.unique_no, ", kill_cnter: ", mystical_skin_data.kill_cnter, ", MysticalId: ", mystical_skin_data.appearance.id, ", seed: ", mystical_skin_data.appearance.seed)
  logerror("WeaponAssemblyTool.PrintPrintSkinInfo -- End --- ")
end

-- Original source @WeaponAssemblyTool.lua, lines 2452-2457.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponIDByPropInfo]
WeaponAssemblyTool.GetWeaponIDByPropInfo = function(propInfo)
  if propInfo and propInfo.id then
    return propInfo.id
  end
  return 0
end

-- Original source @WeaponAssemblyTool.lua, lines 2459-2464.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetWeaponGUIDByPropInfo]
WeaponAssemblyTool.GetWeaponGUIDByPropInfo = function(propInfo)
  if propInfo and propInfo.gid then
    return propInfo.gid
  end
  return 0
end

-- Original source @WeaponAssemblyTool.lua, lines 2466-2471.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsSameWeapon]
WeaponAssemblyTool.IsSameWeapon = function(lPropInfo, rPropInfo)
  local lWeaponID = WeaponAssemblyTool.GetWeaponIDByPropInfo(lPropInfo)
  local rWeaponID = WeaponAssemblyTool.GetWeaponIDByPropInfo(rPropInfo)
  return lWeaponID ~= 0 and lWeaponID == rWeaponID
end

-- Original source @WeaponAssemblyTool.lua, lines 2473-2476.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsLockedWeaponWithMP]
WeaponAssemblyTool.IsLockedWeaponWithMP = function(weaponID)
  local weapon = Server.InventoryServer:GetItemsById(tonumber(weaponID), ESlotGroup.MPApply)
  return table.isempty(weapon)
end

-- Original source @WeaponAssemblyTool.lua, lines 2478-2492.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetMPWeaponGUIDByWeaponID]
WeaponAssemblyTool.GetMPWeaponGUIDByWeaponID = function(weaponID)
  local weaponGUID = 0
  local weapon = Server.InventoryServer:GetItemsById(tonumber(weaponID), ESlotGroup.MPApply)
  local bIsValid = isvalid(weapon) and 0 < #weapon and isvalid(weapon[1])
  if not bIsValid then
    return weaponGUID
  end
  local serverPropInfo = weapon[1]:GetRawPropInfo()
  bIsValid = isvalid(serverPropInfo) and serverPropInfo.gid and 0 < serverPropInfo.gid
  if not bIsValid then
    return weaponGUID
  end
  weaponGUID = serverPropInfo.gid
  return weaponGUID
end

-- Original source @WeaponAssemblyTool.lua, lines 2494-2501.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetPropInfoWeaponGID]
WeaponAssemblyTool.SetPropInfoWeaponGID = function(propInfo, weaponGUID)
  local bIsValid = isvalid(propInfo)
  if not bIsValid then
    return propInfo
  end
  propInfo.gid = weaponGUID
  return propInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 2503-2511.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetGunPresetPropInfoByPropInfo]
WeaponAssemblyTool.GetGunPresetPropInfoByPropInfo = function(propinfo, groupID)
  local armedForceMode
  if groupID then
    armedForceMode = WeaponAssemblyTool.GetArmedForceModeByGroupID(groupID)
  end
  local weaponID = WeaponAssemblyTool.GetWeaponIDByPropInfo(propinfo)
  local presetId = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(weaponID, armedForceMode)
  return WeaponAssemblyTool.PresetRow_to_PropInfo(presetId)
end

-- Original source @WeaponAssemblyTool.lua, lines 2513-2519.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetArmedForceModeByGroupID]
WeaponAssemblyTool.GetArmedForceModeByGroupID = function(groupID)
  local bIsMP = groupID and groupID == ESlotGroup.MPApply and groupID == ESlotGroup.SafeHouseRangeMP
  if bIsMP then
    return EArmedForceMode.MP
  end
  return EArmedForceMode.SOL
end

-- Original source @WeaponAssemblyTool.lua, lines 2521-2527.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetBestAppearanceID]
WeaponAssemblyTool.GetBestAppearanceID = function(skinID)
  local bestAppearanceID = 0
  if UFMysticalSkinColorMaterialManager.GetBestAppearance then
    bestAppearanceID = UFMysticalSkinColorMaterialManager.GetBestAppearance(skinID)
  end
  return bestAppearanceID
end

-- Original source @WeaponAssemblyTool.lua, lines 2529-2544.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:FastCheckSimulateByPropInfo]
WeaponAssemblyTool.FastCheckSimulateByPropInfo = function(propinfo)
  local bIsSimulate = false

  local function fProcessor(currentPropInfo, slotIndex)
    local itemID = currentPropInfo.id or 0
    local bVirutal = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemID)
    if bVirutal then
      return
    end
    local itemGUID = currentPropInfo.gid
    local bIsValid = itemGUID and itemGUID ~= 0
    bIsSimulate = bIsSimulate or not bIsValid
  end

  WeaponAssemblyTool.PropInfoIterator(propinfo, 0, fProcessor)
  return bIsSimulate
end

-- Original source @WeaponAssemblyTool.lua, lines 2551-2556.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsForbidInstallPart]
WeaponAssemblyTool.IsForbidInstallPart = function(weaponDesc, itemID, slotType)
  if slotType == nil or slotType == ESlotType.None then
    return false, nil
  end
  return UAssembleWeaponDataLibrary.IsForbidInstallPart(weaponDesc, itemID, slotType)
end

-- Original source @WeaponAssemblyTool.lua, lines 2562-2567.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsForbidInstallPartByWeaponID]
WeaponAssemblyTool.IsForbidInstallPartByWeaponID = function(weaponItemID, itemID, slotType)
  if slotType == nil or slotType == ESlotType.None then
    return false, nil
  end
  return UAssembleWeaponDataLibrary.IsForbidInstallPartByWeaponID(weaponItemID, itemID, slotType)
end

-- Original source @WeaponAssemblyTool.lua, lines 2573-2581.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:HasForbidInstallPart]
WeaponAssemblyTool.HasForbidInstallPart = function(weaponDesc, slotType)
  if slotType == nil or slotType == ESlotType.None then
    return false, nil
  end
  local forbidItemIDs
  local bHasForbidInstallPart = false
  bHasForbidInstallPart, forbidItemIDs = UAssembleWeaponDataLibrary.HasForbidInstallPart(weaponDesc, forbidItemIDs, slotType)
  return bHasForbidInstallPart, forbidItemIDs
end

-- Original source @WeaponAssemblyTool.lua, lines 2587-2593.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:HasForbidInstallPartByPropInfo]
WeaponAssemblyTool.HasForbidInstallPartByPropInfo = function(propInfo, slotType)
  if slotType == nil or slotType == ESlotType.None then
    return false, nil
  end
  local weaponDesc = WeaponAssemblyTool.PropInfo_To_Desc(propInfo)
  return WeaponAssemblyTool.HasForbidInstallPart(weaponDesc, slotType)
end

-- Original source @WeaponAssemblyTool.lua, lines 2595-2600.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsUseFoldedIcon]
WeaponAssemblyTool.IsUseFoldedIcon = function(weaponItemID, slotType)
  if slotType == nil or slotType == ESlotType.None then
    return false
  end
  return UAssembleWeaponDataLibrary.IsUseFoldedIcon(weaponItemID, slotType)
end

-- Original source @WeaponAssemblyTool.lua, lines 2602-2611.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:SetIsFolding]
WeaponAssemblyTool.SetIsFolding = function(weaponDesc, bIsFoldingState)
  bIsFoldingState = setdefault(bIsFoldingState, false)
  local bIsValid = isvalid(weaponDesc)
  if not bIsValid then
    return false
  end
  weaponDesc:SetIsfolding(bIsFoldingState)
  return true
end

-- Original source @WeaponAssemblyTool.lua, lines 2616-2618.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsForbidPartByWeaponID]
WeaponAssemblyTool.IsForbidPartByWeaponID = function(weaponItemID, itemID)
  return UAssembleWeaponDataLibrary.IsForbidPartByWeaponID(weaponItemID, itemID)
end

-- Original source @WeaponAssemblyTool.lua, lines 2622-2630.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsFoldedWeaponIconByItembase]
WeaponAssemblyTool.IsFoldedWeaponIconByItembase = function(Item)
  local bUseFoldedWeaponIcon = false
  local bIsValid = isvalid(Item) and Item.IsFoldedWeaponIcon
  if bIsValid then
    bUseFoldedWeaponIcon = Item:IsFoldedWeaponIcon()
  end
  return bUseFoldedWeaponIcon
end

-- Original source @WeaponAssemblyTool.lua, lines 2633-2656.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:MPHeroItemSkin_To_Desc]
WeaponAssemblyTool.MPHeroItemSkin_To_Desc = function(Item)
  if not isvalid(Item) then
    logerror("[josbjunlin][RuntimeIconTool.SetMPHeroItemSkinIconByItem] Item is invalid")
    return
  end
  local PropInfo = Item:GetMPHeroItemSkinRawPropInfo()
  if not PropInfo then
    logerror("[josbjunlin][RuntimeIconTool.SetMPHeroItemSkinIconByItem] PropInfo is nil, itemid= " .. tostring(Item.id))
    return
  end
  local skinId = ItemBase.GetWeaponSkinIDFromPropInfo(PropInfo)
  local Desc = WeaponAssemblyTool.PropInfo_To_Desc(PropInfo)
  local appearnceId = 0
  local armedSkinDataRow = Facade.TableManager:GetRowByKey("ArmProp/ArmedPropSkinDataTable", tostring(skinId))
  if armedSkinDataRow then
    appearnceId = armedSkinDataRow.DefaultSkinApperaranceID
  end
  Desc:SetSkinApperanceId(appearnceId)
  return Desc
end

-- Original source @WeaponAssemblyTool.lua, lines 2658-2663.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetBindPlayerByPropInfo]
WeaponAssemblyTool.GetBindPlayerByPropInfo = function(propInfo)
  if propInfo and propInfo.bind_player then
    return propInfo.bind_player
  end
  return 0
end

-- Original source @WeaponAssemblyTool.lua, lines 2665-2730.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetChildPropInfoBySocketGUID]
WeaponAssemblyTool.GetChildPropInfoBySocketGUID = function(propInfo, socketGUID)
  local childPropInfo
  local bIsValid = isvalid(propInfo) and socketGUID and socketGUID ~= G_GUNSMITH.SOCKET_GUID_INVALID
  if not bIsValid then
    return childPropInfo
  end
  if socketGUID == 0 then
    return propInfo
  end
  local socketIDList = {}
  local curSocketGUID = socketGUID
  local index = 0
  while curSocketGUID ~= 0 or 4 < index do
    index = index + 1
    local socketID = UGPModularWeaponDesc.DecodeSocketIDFromSocketGUID(curSocketGUID)
    table.insert(socketIDList, socketID)
    curSocketGUID = UGPModularWeaponDesc.DecodeParentSocketGUIDFromSocketGUID(curSocketGUID)
  end
  if 4 < index then
    return childPropInfo
  end

  local function fFindPropInfo(child, slotID)
    local bIsValid = isvalid(child) and isvalid(child.prop_data) and child.prop_data.id and child.prop_data.id ~= 0 and child.slot and child.slot ~= 0
    if not bIsValid then
      return false
    end
    if slotID ~= child.slot then
      return false
    end
    return true, child.prop_data
  end

  local function fFindSlot(inPropInfo, slotID)
    local bIsValid = isvalid(inPropInfo) and isvalid(inPropInfo.components) and next(inPropInfo.components)
    if not bIsValid then
      return nil
    end
    for _, child in pairs(inPropInfo.components) do
      local bFind, nextPropInfo = fFindPropInfo(child, slotID)
      if bFind then
        return nextPropInfo
      end
    end
    return nil
  end

  local curPropInfo = propInfo
  for slotIndex = #socketIDList, 1, -1 do
    local slotID = socketIDList[slotIndex]
    curPropInfo = fFindSlot(curPropInfo, slotID)
    local bIsValid = isvalid(curPropInfo)
    if not bIsValid then
      return nil
    end
    if slotIndex == 1 then
      childPropInfo = curPropInfo
    end
  end
  return childPropInfo
end

-- Original source @WeaponAssemblyTool.lua, lines 2733-2754.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:HasExpirationPart]
WeaponAssemblyTool.HasExpirationPart = function(propInfo)
  local bHasExpirationPart = false

  local function fIsExpirationItem(inPropInfo)
    local itemID = inPropInfo.id
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsAdapter = itemMainType == EItemType.Adapter
    if bIsAdapter then
      return ItemHelperTool.IsExpiredItem4WeaponPartID(itemID)
    end
    return ItemHelperTool.IsExpiredItemByPropInfo(inPropInfo)
  end

  local function fProcessor(currentPropInfo, slotIndex)
    bHasExpirationPart = bHasExpirationPart or fIsExpirationItem(currentPropInfo)
    if bHasExpirationPart then
      return
    end
  end

  WeaponAssemblyTool.PropInfoIterator(propInfo, 0, fProcessor)
  return bHasExpirationPart
end

-- Original source @WeaponAssemblyTool.lua, lines 2757-2778.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:HasExpiredPart]
WeaponAssemblyTool.HasExpiredPart = function(propInfo)
  local bHasExpiredPart = false

  local function fIsExpired(inPropInfo)
    local itemID = inPropInfo.id
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsAdapter = itemMainType == EItemType.Adapter
    if bIsAdapter then
      return ItemHelperTool.IsExpiredByWeaponPartID(itemID)
    end
    return ItemHelperTool.IsExpiredByPropInfo(inPropInfo)
  end

  local function fProcessor(currentPropInfo, slotIndex)
    bHasExpiredPart = bHasExpiredPart or fIsExpired(currentPropInfo)
    if bHasExpiredPart then
      return
    end
  end

  WeaponAssemblyTool.PropInfoIterator(propInfo, 0, fProcessor)
  return bHasExpiredPart
end

-- Original source @WeaponAssemblyTool.lua, lines 2780-2811.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetExpiredPartIDs]
WeaponAssemblyTool.GetExpiredPartIDs = function(propInfo)
  if not propInfo then
    return false
  end
  local expiredPartIDs = {}
  local bHasExpiredPart = false

  local function fIsExpired(inPropInfo)
    local itemID = inPropInfo.id
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsAdapter = itemMainType == EItemType.Adapter
    if bIsAdapter then
      local bIsExpired = ItemHelperTool.IsExpiredByWeaponPartID(itemID)
      if bIsExpired then
        if expiredPartIDs[itemID] then
          expiredPartIDs[itemID] = expiredPartIDs[itemID] + 1
        else
          expiredPartIDs[itemID] = 1
        end
        return true
      end
    end
    return false
  end

  local function fProcessor(currentPropInfo, slotIndex)
    local bIsExpiredPart = fIsExpired(currentPropInfo)
    bHasExpiredPart = bHasExpiredPart or bIsExpiredPart
  end

  WeaponAssemblyTool.PropInfoIterator(propInfo, 0, fProcessor)
  return bHasExpiredPart, expiredPartIDs
end

-- Original source @WeaponAssemblyTool.lua, lines 2814-2839.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:HasExpiredPartOnly]
WeaponAssemblyTool.HasExpiredPartOnly = function(propInfo)
  if not propInfo or isinvalid(propInfo.components) or #propInfo.components <= 0 then
    return false
  end
  local bHasExpiredPart = false

  local function fIsExpired(inPropInfo)
    local itemID = inPropInfo.id
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsAdapter = itemMainType == EItemType.Adapter
    if bIsAdapter then
      return ItemHelperTool.IsExpiredByWeaponPartID(itemID)
    end
    return ItemHelperTool.IsExpiredByPropInfo(inPropInfo)
  end

  local function fProcessor(currentPropInfo, slotIndex)
    bHasExpiredPart = bHasExpiredPart or fIsExpired(currentPropInfo)
    if bHasExpiredPart then
      return
    end
  end

  for i, child in pairs(propInfo.components) do
    WeaponAssemblyTool.PropInfoIterator(child.prop_data, child.slot, fProcessor)
  end
  return bHasExpiredPart
end

-- Original source @WeaponAssemblyTool.lua, lines 2843-2884.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:GetMinPartExpireTime]
WeaponAssemblyTool.GetMinPartExpireTime = function(propInfo)
  if not propInfo then
    return nil
  end
  local minExpireTime

  local function fGetExpireTime(inPropInfo)
    local itemID = inPropInfo.id
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsAdapter = itemMainType == EItemType.Adapter
    if bIsAdapter then
      local bIsExpired, expireTime = ItemHelperTool.IsExpiredItem4WeaponPartID(itemID)
      if bIsExpired and expireTime and expireTime ~= 0 then
        return expireTime
      end
    else
      local bIsExpired, expireTime = ItemHelperTool.IsExpiredItemByPropInfo(inPropInfo)
      if bIsExpired and expireTime and expireTime ~= 0 then
        return expireTime
      end
    end
    return nil
  end

  local function fProcessor(currentPropInfo, slotIndex)
    if slotIndex == 0 then
      return
    end
    local expireTime = fGetExpireTime(currentPropInfo)
    if expireTime and (minExpireTime == nil or expireTime < minExpireTime) then
      minExpireTime = expireTime
    end
  end

  WeaponAssemblyTool.PropInfoIterator(propInfo, 0, fProcessor)
  return minExpireTime
end

-- Original source @WeaponAssemblyTool.lua, lines 2886-2896.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsPistolWeapon]
WeaponAssemblyTool.IsPistolWeapon = function(weaponItemID)
  local mainType = ItemHelperTool.GetMainTypeById(weaponItemID)
  if mainType ~= EItemType.Weapon and mainType ~= EItemType.Receiver then
    return false
  end
  if mainType == EItemType.Receiver then
    weaponItemID = WeaponAssemblyTool.ChangeWeaponItemIDToPresetID(weaponItemID)
  end
  local subType = ItemHelperTool.GetSubTypeById(weaponItemID)
  return subType == ItemConfig.EWeaponItemType.Pistol
end

-- Original source @WeaponAssemblyTool.lua, lines 2898-2906.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:IsValidWeaponPropInfo]
WeaponAssemblyTool.IsValidWeaponPropInfo = function(propInfo)
  local weaponID = WeaponAssemblyTool.GetWeaponIDByPropInfo(propInfo)
  local bIsValid = weaponID and weaponID ~= 0
  if not bIsValid then
    return false
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(weaponID)
  return itemMainType == EItemType.Receiver
end

-- Original source @WeaponAssemblyTool.lua, lines 2908-2923.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool][string:HasDualClipMagByPropinfo]
WeaponAssemblyTool.HasDualClipMagByPropinfo = function(inPropInfo)
  local bHasDualClipMag = false

  local function fHasDualClipMag(currentPropInfo, slotIndex)
    if bHasDualClipMag then
      return
    end
    local itemID = isvalid(currentPropInfo) and currentPropInfo.id or 0
    local bIsMagazinePart = WeaponAssemblyTool.IsMagazinePart(itemID)
    if not bIsMagazinePart then
      return
    end
    bHasDualClipMag = UAssembleWeaponDataLibrary.IsDualClipMag(itemID)
  end

  WeaponAssemblyTool.PropInfoIterator(inPropInfo, 0, fHasDualClipMag)
  return bHasDualClipMag
end

return WeaponAssemblyTool
