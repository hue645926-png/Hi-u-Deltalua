-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.FastEquipLogic
-- Debug sources: @FastEquipLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipLogic = {}

-- Original source @FastEquipLogic.lua, lines 21-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:FastEquipInLoby]
FastEquipLogic.FastEquipInLoby = function(item, gunItem, socketInfo, bShowTips)
  bShowTips = setdefault(bShowTips, true)
  local raw_propInfo = gunItem:GetRawPropInfo()
  local raw_desc = gunItem:GetRawDescObj()
  local dest_propInfo = item:GetRawPropInfo()
  local adapaterFeature = item:GetFeature(EFeatureType.Adapter)
  if raw_propInfo == nil or raw_propInfo == {} or item == nil or dest_propInfo == {} or adapaterFeature == nil then
    return false
  end
  local result
  local ItemInfo = WeaponAssemblyTool.CreateItemInfoContextFromItemBase(item)
  if socketInfo then
    if socketInfo.PartGid and socketInfo.SocketId then
      result = UAssembleWeaponDataLibrary.AddNodeToDesc(raw_desc, item.id, ItemInfo, item.gid, socketInfo.PartGid, socketInfo.SocketId, false)
    else
      result = UAssembleWeaponDataLibrary.AddNodeToDesc(raw_desc, item.id, ItemInfo, item.gid, socketInfo:GetPartGid(), socketInfo:GetSocketID(), false)
    end
  else
    result = UAssembleWeaponDataLibrary.AutoAddNodeToDesc(raw_desc, item.id, ItemInfo, item.gid, false)
    gunItem._bModularDescDirty = true
  end
  local targetLoc = item and item.InSlot and item.InSlot:GetItemLocation(item)
  local bIsInvalid = isinvalid(targetLoc)
  if bIsInvalid then
    logerror("FastEquipLogic.FastEquipInLoby -- targetLoc is nil!!")
  end
  if not result.bSuccess then
    return false
  end
  local newGun = WeaponAssemblyTool.Desc_To_PropInfo(raw_desc)
  local partID = item.id
  if newGun then
    local unequipPos = pb.UnEquipPosition:New()
    if not bIsInvalid then
      unequipPos.loc = targetLoc:ToPbLocation()
    end
    local bHasUnEquippedPart = false
    for index, value in ipairs(result.RecyclePartItemIds) do
      local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(value)
      if not bIsVirtualPart then
        bHasUnEquippedPart = true
        local gid = result.RecyclePartGids[index]
        unequipPos.prop_id = value
        unequipPos.prop_gid = gid
      end
    end
    local bNeedNavFocus = not bHasUnEquippedPart and IsHD() and WidgetUtil.IsGamepad()
    if bNeedNavFocus then
      InventoryNavManager.bIsQuickCarry = true
      InventoryNavManager.nextTargetItem = Module.Inventory:GetNavNextTarget(item)
    end
    
    local function fOnResCallback(resResult)
      local InventoryConfig = Module.Inventory.Config
      if resResult == 0 then
        local gun = {
          key = newGun.key,
          Rec = newGun.id,
          Index = 5,
          design = newGun
        }
        local item = Server.InventoryServer:GetItemByGid(gun.design.gid)
        local PartsDisplayTool = require("DFM.StandaloneLua.BusinessTool.PartsDisplayTool")
        if item then
          PartsDisplayTool.RefreshPartsDisplayObj(item)
        end
        local bShowReplaceTips = FastEquipLogic.ShowAutoRemovePartsTips(result, partID, bShowTips, false)
        if not bShowReplaceTips and bShowTips then
          local targetItem, bEquipOrReplace = Module.Inventory:GetSingleClickEquipTargetItem()
          if targetItem == gunItem then
            if bEquipOrReplace then
              Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.SingleClickMove_EquipSucceed)
            else
              Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.SingleClickMove_ReplaceSucceed)
            end
            return
          end
          Module.CommonTips:ShowSimpleTip(FastEquipConfig.Loc.PartequipSuccess)
        end
        if bNeedNavFocus and InventoryNavManager.bIsQuickCarry and IsHD() and WidgetUtil.IsGamepad() then
          InventoryNavManager.FocusByItem(InventoryNavManager.nextTargetItem)
          InventoryNavManager.nextTargetItem = nil
          InventoryNavManager.bIsQuickCarry = false
        end
      else
        if gunItem then
          gunItem._bModularDescDirty = true
          gunItem:GetRawDescObj()
        end
        local targetItem, bEquipOrReplace = Module.Inventory:GetSingleClickEquipTargetItem()
        if targetItem == gunItem then
          if bEquipOrReplace then
            Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.SingleClickMove_EquipFail)
          else
            Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.SingleClickMove_ReplaceFail)
          end
          return
        end
        if bNeedNavFocus and IsHD() then
          InventoryNavManager.nextTargetItem = nil
          InventoryNavManager.bIsQuickCarry = false
        end
      end
    end
    
    local dataType = FastEquipLogic._InternalGetDataType()
    Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(newGun, fOnResCallback, nil, unequipPos, nil, nil, nil, nil, nil, dataType, UpdateWeaponSource.FastEquip)
  end
end

-- Original source @FastEquipLogic.lua, lines 152-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:CheckFastEquip]
FastEquipLogic.CheckFastEquip = function(item, gunItem, bShowTips)
  bShowTips = setdefault(bShowTips, false)
  if gunItem == nil or item == nil then
    return false
  end
  if not item:IsSearched() or not gunItem:IsSearched() then
    return false
  end
  local bIsMatch = FastEquipLogic._InternalIsMatch(gunItem, bShowTips)
  if bIsMatch then
    return false
  end
  local bIsInFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  local bIsExpired = bIsInFrontEnd and FastEquipLogic._InternalIsExpired(item, bShowTips)
  if bIsExpired then
    return false
  end
  if Module.Looting:IsInAutoLootState() then
    if item.InSlot and item.InSlot:GetSlotGroup() ~= Server.LootingServer:GetSelfSlotGroup() then
      loginfo("FastEquipLogic.CheckFastEquip not allowed in auto loot")
      return false
    end
    if gunItem.InSlot and gunItem.InSlot:GetSlotGroup() ~= Server.LootingServer:GetSelfSlotGroup() then
      loginfo("FastEquipLogic.CheckFastEquip not allowed in auto loot")
      return false
    end
  end
  if Server.CollectionRoomServer:IsItemOnCabinet(gunItem.gid) and not ItemOperaTool.CheckRunCollectionRoomLootingLogic() then
    return false
  end
  local raw_desc = gunItem:GetRawDescObj()
  local dest_propInfo = item:GetRawPropInfo()
  local adapaterFeature = item:GetFeature(EFeatureType.Adapter)
  if not raw_desc or not dest_propInfo then
    return false
  end
  local rawType = ItemHelperTool.GetMainTypeById(gunItem.id)
  local destType = ItemHelperTool.GetMainTypeById(dest_propInfo.id)
  local rawSubType = ItemHelperTool.GetSubTypeById(gunItem.id)
  local destSubType = ItemHelperTool.GetSubTypeById(dest_propInfo.id)
  local ItemInfo = WeaponAssemblyTool.CreateItemInfoContextFromItemBase(item)
  if rawType == EItemType.Receiver and rawType == destType then
    return false
  end
  if rawSubType == ItemConfig.EAdapterItemType.Ammo or destSubType == ItemConfig.EAdapterItemType.Ammo then
    return false
  end
  if (rawType == EItemType.Receiver or rawType == EItemType.Adapter) and (destType == EItemType.Receiver or destType == EItemType.Adapter) then
    if not raw_desc then
      return false
    end
    if not gunItem.InSlot then
      return false
    end
    local bCanInstallOnlyPartsRules = UAssembleWeaponDataLibrary.IsCanInstallOnWeaponOnlyPartsRules(raw_desc, dest_propInfo.id)
    local bCanInstall = bCanInstallOnlyPartsRules and not WeaponAssemblyTool.IsForbidInstallPart(raw_desc, dest_propInfo.id, gunItem.InSlot.SlotType)
    if not bCanInstall then
      if bShowTips then
        if not bCanInstallOnlyPartsRules then
          Module.CommonTips:ShowSimpleTip(string.format(Module.WeaponAssembly.Config.Loc.CantInstallPart_STip, gunItem.name, item.name))
          return bCanInstall
        end
        local slotName
        if FastEquipConfig.SlotNameText[gunItem.InSlot.SlotType] then
          slotName = FastEquipConfig.SlotNameText[gunItem.InSlot.SlotType]
        else
          slotName = FastEquipConfig.Loc.DefaultSlotName
        end
        local tipsStr = StringUtil.Key2StrFormat(FastEquipConfig.Loc.PartForbidInstallTips, {weaponSlot = slotName})
        Module.CommonTips:ShowSimpleTip(tipsStr)
        return bCanInstall
      end
    elseif not Facade.GameFlowManager:CheckIsInFrontEnd() and not FastEquipLogic.HasFastEquipFlag(dest_propInfo.id) then
      if bShowTips then
        Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.CantFastEquipPart_STip)
      end
      bCanInstall = false
    end
    return bCanInstall
  end
  return false
end

-- Original source @FastEquipLogic.lua, lines 259-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:CheckFastUnEquip]
FastEquipLogic.CheckFastUnEquip = function(item, gunItem, bShowTips)
  if not (item:IsSearched() and gunItem) or not gunItem:IsSearched() then
    return false
  end
  local bIsMatch = FastEquipLogic._InternalIsMatch(gunItem, bShowTips)
  if bIsMatch then
    return false
  end
  if Module.Looting:IsInAutoLootState() then
    if item.InSlot and item.InSlot:GetSlotGroup() ~= Server.LootingServer:GetSelfSlotGroup() then
      loginfo("FastEquipLogic.CheckFastUnEquip not allowed in auto loot")
      return false
    end
    if gunItem.InSlot and gunItem.InSlot:GetSlotGroup() ~= Server.LootingServer:GetSelfSlotGroup() then
      loginfo("FastEquipLogic.CheckFastUnEquip not allowed in auto loot")
      return false
    end
  end
  local raw_propInfo = gunItem:GetRawPropInfo()
  local raw_desc = gunItem:GetRawDescObj()
  if raw_propInfo == nil or raw_propInfo == {} then
    return false
  end
  if not raw_desc then
    return false
  end
  local result = UAssembleWeaponDataLibrary.AutoRemoveNodeFromeDesc(raw_desc, item.id, item.gid, true)
  if not result.bSuccess and bShowTips then
    Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.CantUnInstallPart_STip)
  end
  return result.bSuccess
end

-- Original source @FastEquipLogic.lua, lines 292-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:FastUnEquipInLoby]
FastEquipLogic.FastUnEquipInLoby = function(item, gunItem, targetSlot, x, y, index, bRotatar, bShowTips)
  bShowTips = setdefault(bShowTips, true)
  local swapGunItem
  if targetSlot then
    swapGunItem = targetSlot:GetItemAtPos(x, y, index)
  end
  local raw_desc = gunItem:GetRawDescObj()
  local fastUnEquipResult = UAssembleWeaponDataLibrary.AutoRemoveNodeFromeDesc(raw_desc, item.id, item.gid, false)
  local opItem = item
  gunItem._bModularDescDirty = true
  local gunPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(raw_desc)
  if gunPropInfo and fastUnEquipResult.bSuccess then
    local function OnUnquipCallback(res, newGun)
      if res == 0 then
        local item = Server.InventoryServer:GetItemByGid(newGun.gid)
        
        local PartsDisplayTool = require("DFM.StandaloneLua.BusinessTool.PartsDisplayTool")
        if item then
          PartsDisplayTool.RefreshPartsDisplayObj(item)
        end
        local bShowReplaceTips = FastEquipLogic.ShowAutoRemovePartsTips(fastUnEquipResult, opItem.id, bShowTips, true)
        if not bShowReplaceTips and bShowTips then
          Module.CommonTips:ShowSimpleTip(FastEquipConfig.Loc.PartUnequipSuccess)
        end
      else
        if gunItem then
          gunItem._bModularDescDirty = true
          gunItem:GetRawDescObj()
        end
        if swapGunItem then
          swapGunItem._bModularDescDirty = true
          swapGunItem:GetRawDescObj()
        end
      end
    end
    
    local targetLoc
    if targetSlot then
      targetLoc = ItemLocation:NewIns()
      targetLoc:Init(targetSlot, x, y, item.length, item.width, index)
      targetLoc:SetRotation(bRotatar)
    else
      targetSlot, targetLoc = Server.InventoryServer:GetItemAvaiableDepositSlot(item)
    end
    if not targetLoc then
      Module.CommonTips:ShowTipWithGrid(Module.Inventory.Config.Loc.InventorySpaceLacking2, 2, item.length, item.width)
      return
    end
    local unequipPos = pb.UnEquipPosition:New()
    unequipPos.loc = targetLoc:ToPbLocation()
    unequipPos.prop_id = item.id
    unequipPos.prop_gid = item.gid
    local bIsMatch = FastEquipLogic._InternalIsMatchByPos(unequipPos.loc.pos, bShowTips)
    if bIsMatch then
      return
    end
    local swapGunPropInfo
    if swapGunItem then
      local swapGunDesc = swapGunItem:GetRawDescObj()
      local ItemInfo = WeaponAssemblyTool.CreateItemInfoContext()
      swapGunItem._bModularDescDirty = true
      for index, value in ipairs(fastUnEquipResult.RecyclePartItemIds) do
        local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(value)
        if not bIsVirtualPart then
          local gid = fastUnEquipResult.RecyclePartGids[index]
          local swapGunFastEquipResult = UAssembleWeaponDataLibrary.AutoAddNodeToDesc(swapGunDesc, value, ItemInfo, gid, false)
          if swapGunFastEquipResult.RecyclePartItemIds:Num() > 0 then
            for index, value in ipairs(swapGunFastEquipResult.RecyclePartItemIds) do
              local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(value)
              if not bIsVirtualPart then
                local swapgid = swapGunFastEquipResult.RecyclePartGids[index]
                local fastUnEquipResult = UAssembleWeaponDataLibrary.AutoAddNodeToDesc(raw_desc, value, ItemInfo, swapgid, false)
                gunItem._bModularDescDirty = true
                if not fastUnEquipResult.bSuccess then
                end
              end
            end
            gunPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(raw_desc)
          end
          swapGunPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(swapGunDesc)
        end
      end
    end
    local dataType = FastEquipLogic._InternalGetDataType()
    Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(gunPropInfo, OnUnquipCallback, nil, unequipPos, nil, swapGunPropInfo, nil, nil, nil, dataType, UpdateWeaponSource.FastEquip)
  else
  end
end

-- Original source @FastEquipLogic.lua, lines 394-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:HasFastEquipFlag]
FastEquipLogic.HasFastEquipFlag = function(itemId)
  local gameItemTable = Facade.TableManager:GetTable("GameItem")
  local itemIdStr = tostring(itemId)
  local row = gameItemTable[itemIdStr]
  if row then
    return row.bCanFastEquip == true
  end
  return false
end

-- Original source @FastEquipLogic.lua, lines 404-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:IsFastEquipItem]
FastEquipLogic.IsFastEquipItem = function(Operation)
  local dragItemView = Operation.DefaultDragVisual
  if not dragItemView then
    return false
  end
  if dragItemView.socketInfo then
    return true
  end
  return false
end

-- Original source @FastEquipLogic.lua, lines 411-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:PrepareFastEquipCmd]
FastEquipLogic.PrepareFastEquipCmd = function(item, gunItem, socketInfo)
  if not item:IsSearched() or not gunItem:IsSearched() then
    return
  end
  local srcWeaponGid = 0
  if item:IsAdapterInGun() then
    local adapterFeature = item:GetAdapter()
    if adapterFeature then
      srcWeaponGid = adapterFeature:GetRootGid()
    end
  end
  local inGameInvMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
  if inGameInvMgr then
    if socketInfo then
      if socketInfo.SocketId then
        inGameInvMgr:ClientSendFastEquip(item.gid, srcWeaponGid, gunItem.gid, socketInfo:GetSocketGUID(), socketInfo.SocketId)
      else
        inGameInvMgr:ClientSendFastEquip(item.gid, srcWeaponGid, gunItem.gid, socketInfo:GetSocketGUID(), socketInfo:GetSocketID())
      end
    else
      inGameInvMgr:ClientSendFastEquip(item.gid, srcWeaponGid, gunItem.gid, -1, -1)
    end
  end
end

-- Original source @FastEquipLogic.lua, lines 438-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:PrepareFastUnEquipCmd]
FastEquipLogic.PrepareFastUnEquipCmd = function(item, gunItem, targetSlot, x, y, index, bRotatar)
  if not item:IsSearched() or not gunItem:IsSearched() then
    return
  end
  local toGroupID = targetSlot and targetSlot:GetSlotGroup() or 0
  local toSlotType = targetSlot and targetSlot.SlotType or 0
  local targetContainter
  local inGameInvMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
  local _bRotatar = setdefault(bRotatar, false)
  local _index = setdefault(index, 0)
  if toGroupID == Server.LootingServer:GetSelfSlotGroup() then
    targetContainter = inGameInvMgr
  elseif toGroupID == ESlotGroup.Nearby then
    if toSlotType == ESlotType.NearbyPickups and item then
      targetContainter = Server.LootingServer:GetCurrentNearbyPickupByGID(item.gid)
    else
      targetContainter = Server.LootingServer:GetCurrentInteractingBox()
    end
  elseif toGroupID == ESlotGroup.DeadBody then
    targetContainter = Server.LootingServer:GetCurrentInteractingBox()
  end
  local swapGunItem
  if targetSlot then
    swapGunItem = targetSlot:GetItemAtPos(x, y, index)
  end
  if not isvalid(targetContainter) then
    targetContainter = nil
  end
  if inGameInvMgr then
    if swapGunItem then
      inGameInvMgr:ClientSendFastEquip(item.gid, gunItem.gid, swapGunItem.gid, -1, -1)
    else
      inGameInvMgr:ClientSendFastUnEquip(item.gid, gunItem.gid, targetContainter, toSlotType, x, y, _index, _bRotatar)
    end
  end
end

-- Original source @FastEquipLogic.lua, lines 487-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:SendAnalysisDataClickBtnOpenAttrPage]
FastEquipLogic.SendAnalysisDataClickBtnOpenAttrPage = function(param)
  LogAnalysisTool.SetWeaponAttiPageWeaponID(param.weaponId)
  LogAnalysisTool.DoSendClickBtnOpenWeaponAttrLog()
end

-- Original source @FastEquipLogic.lua, lines 494-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:ShowAutoRemovePartsTips]
FastEquipLogic.ShowAutoRemovePartsTips = function(fastEquipInfo, excludeItemId, bToShowTips, bIsRemove)
  bToShowTips = setdefault(bToShowTips, true)
  bIsRemove = setdefault(bIsRemove, false)
  local bShowTips = false
  if fastEquipInfo.bSuccess then
    local nameList = {}
    for _, itemId in ipairs(fastEquipInfo.RecyclePartItemIds) do
      if itemId ~= excludeItemId then
        local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(itemId)
        if not bIsVirtualPart then
          local itemCfg = ItemConfigTool.GetItemConfigById(itemId)
          table.insert(nameList, itemCfg.Name)
        end
      end
    end
    if 0 < #nameList and bToShowTips then
      local names = table.concat(nameList, FastEquipConfig.Loc.PartItemRemoveSplit)
      local tipsStr
      if bIsRemove then
        tipsStr = string.format(FastEquipConfig.Loc.PartItemRemove, names)
      else
        local excludeItem = ItemConfigTool.GetItemConfigById(excludeItemId)
        local excludename = excludeItem.name
        tipsStr = string.format(FastEquipConfig.Loc.PartItemExchange, names, excludename)
      end
      Module.CommonTips:ShowSimpleTip(tipsStr)
      bShowTips = true
    end
  end
  return bShowTips
end

-- Original source @FastEquipLogic.lua, lines 527-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:FastSwapPartInLoby]
FastEquipLogic.FastSwapPartInLoby = function(item, gunItem, socketInfo, bShowTips)
  bShowTips = setdefault(bShowTips, true)
  local raw_propInfo = gunItem:GetRawPropInfo()
  local raw_desc = gunItem:GetRawDescObj()
  local dest_propInfo = item:GetRawPropInfo()
  local adapaterFeature = item:GetFeature(EFeatureType.Adapter)
  if raw_propInfo == nil or raw_propInfo == {} or item == nil or dest_propInfo == {} or adapaterFeature == nil then
    return false
  end
  local bIsValidSocket = isvalid(socketInfo)
  if not bIsValidSocket then
    return false
  end

  local function fRefreshDescObj()
    if gunItem then
      gunItem._bModularDescDirty = true
      gunItem:GetRawDescObj()
    end
  end

  local bIsSwap = false
  local reqSwapItemID = item.id
  local reqSwapItemGID = item.gid
  local outIndex = -1
  local reqSwapNode = raw_desc:GetWeaponPartNodeByGUID(reqSwapItemGID, outIndex)
  local reqSwapSocketGUID = reqSwapNode.SocketGUID
  local resSwapSocketGUID = socketInfo:GetSocketGUID()
  local resSwapNode = raw_desc:GetWeaponPartNodeFromSocketGUID(resSwapSocketGUID, outIndex)
  local bIsValidNode = isvalid(resSwapNode) and resSwapNode.ItemId ~= 0 and resSwapNode.GUID ~= 0
  local resSwapItemID = 0
  local resSwapItemGID = 0
  local resSwapItemInfo
  if bIsValidNode then
    bIsSwap = true
    resSwapItemID = resSwapNode.ItemId
    resSwapItemGID = resSwapNode.GUID
    resSwapItemInfo = UModularWeaponUtil.GetPartsDefaultItemInfoFromDesc(resSwapItemID, resSwapItemGID, resSwapItemID, raw_desc)
  end
  local fastUnEquipResult = UAssembleWeaponDataLibrary.AutoRemoveNodeFromeDesc(raw_desc, item.id, item.gid, false)
  local bfastUnEquipSuccess = isvalid(fastUnEquipResult) and fastUnEquipResult.bSuccess
  if not bfastUnEquipSuccess then
    return
  end
  local reqSwapItemInfo = WeaponAssemblyTool.CreateItemInfoContextFromItemBase(item)
  local fastEquipResult = UAssembleWeaponDataLibrary.AddNodeToDescFromSocketGUID(raw_desc, item.id, item.gid, item, resSwapSocketGUID, false)
  local bfastEquipSuccess = isvalid(fastEquipResult) and fastEquipResult.bSuccess
  local bFindUnEquippedPart = not bIsSwap
  if bIsSwap then
    for index, itemID in ipairs(fastEquipResult.RecyclePartItemIds) do
      local itemGID = fastEquipResult.RecyclePartGids[index]
      local itemSocketGUID = fastEquipResult.RecycleSocketGUIDs[index]
      local bSameItemID = itemID == resSwapItemID
      local bSameItemGID = itemGID == resSwapItemGID
      local bSameItemSocketGUID = itemSocketGUID == resSwapSocketGUID
      if bSameItemID and bSameItemGID and bSameItemSocketGUID then
        bFindUnEquippedPart = true
        break
      end
    end
  end
  bfastEquipSuccess = bfastEquipSuccess and bFindUnEquippedPart
  if not bfastEquipSuccess then
    fRefreshDescObj()
    return
  end
  local fastSwapResult
  if bIsSwap then
    fastSwapResult = UAssembleWeaponDataLibrary.AddNodeToDescFromSocketGUID(raw_desc, resSwapItemID, resSwapItemGID, resSwapItemInfo, reqSwapSocketGUID, false)
    local bIsValid = isvalid(fastSwapResult) and fastSwapResult.bSuccess
    if not bIsValid then
      fRefreshDescObj()
      return
    end
  end
  local newGunPropInfo = WeaponAssemblyTool.Desc_To_PropInfo(raw_desc)

  local function fOnResCallback(resResult, newGun)
    local InventoryConfig = Module.Inventory.Config
    if resResult == 0 then
      local newGunItem = Server.InventoryServer:GetItemByGid(newGun.gid)
      if newGunItem then
        local PartsDisplayTool = require("DFM.StandaloneLua.BusinessTool.PartsDisplayTool")
        PartsDisplayTool.RefreshPartsDisplayObj(newGunItem)
      end
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.SingleClickMove_ReplaceSucceed)
    else
      fRefreshDescObj()
      Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.SingleClickMove_ReplaceFail)
    end
  end

  local dataType = FastEquipLogic._InternalGetDataType()
  Server.GunsmithServer:CSWAssemblyDepositPropUpdateReq(newGunPropInfo, fOnResCallback, nil, nil, nil, nil, nil, nil, nil, dataType, UpdateWeaponSource.FastEquip)
end

-- Original source @FastEquipLogic.lua, lines 663-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:CheckFastSwapPart]
FastEquipLogic.CheckFastSwapPart = function(item, gunItem, socketInfo, bShowTips)
  bShowTips = setdefault(bShowTips, false)
  local bIsValidItem = isvalid(item) and item.GetRawPropInfo and item.IsSearched
  local bIsValidGunItem = isvalid(gunItem) and gunItem.GetRawDescObj and gunItem.IsSearched
  local bIsValidSocket = isvalid(socketInfo) and socketInfo.GetSocketGUID
  if not (bIsValidItem and bIsValidGunItem) or not bIsValidSocket then
    return false
  end
  if not item:IsSearched() or not gunItem:IsSearched() then
    return false
  end
  local raw_desc = gunItem:GetRawDescObj()
  local bIsValidWeaponDesc = isvalid(raw_desc)
  local dest_propInfo = item:GetRawPropInfo()
  local bIsValidPropInfo = isvalid(dest_propInfo)
  if not bIsValidWeaponDesc or not bIsValidPropInfo then
    return false
  end
  local bIsMatch = FastEquipLogic._InternalIsMatch(gunItem, bShowTips)
  bIsMatch = bIsMatch or FastEquipLogic._InternalIsMatch(item, bShowTips)
  if bIsMatch then
    return false
  end
  local bIsInFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  local bIsExpired = bIsInFrontEnd and FastEquipLogic._InternalIsExpired(item, bShowTips)
  bIsExpired = bIsInFrontEnd and (bIsExpired or FastEquipLogic._InternalIsExpired(gunItem, bShowTips, socketInfo))
  if bIsExpired then
    return false
  end
  local rawType = ItemHelperTool.GetMainTypeById(gunItem.id)
  local destType = ItemHelperTool.GetMainTypeById(dest_propInfo.id)
  local rawSubType = ItemHelperTool.GetSubTypeById(gunItem.id)
  local destSubType = ItemHelperTool.GetSubTypeById(dest_propInfo.id)
  if rawSubType == ItemConfig.EAdapterItemType.Ammo or destSubType == ItemConfig.EAdapterItemType.Ammo then
    return false
  end
  if rawType ~= EItemType.Receiver or destType ~= EItemType.Adapter then
    return false
  end
  local bIsSwap = false
  local reqSwapItemID = item.id
  local reqSwapItemGID = item.gid
  local outIndex = -1
  local reqSwapNode = raw_desc:GetWeaponPartNodeByGUID(reqSwapItemGID, outIndex)
  local reqSwapSocketGUID = reqSwapNode.SocketGUID
  local resSwapSocketGUID = socketInfo:GetSocketGUID()
  local resSwapNode = raw_desc:GetWeaponPartNodeFromSocketGUID(resSwapSocketGUID, outIndex)
  local bIsValidNode = isvalid(resSwapNode) and resSwapNode.ItemId ~= 0 and resSwapNode.GUID ~= 0
  local resSwapItemID = 0
  local resSwapItemInfo
  if bIsValidNode then
    bIsSwap = true
    resSwapItemID = resSwapNode.ItemId
  end
  local slotType = gunItem.InSlot and gunItem.InSlot.slotType or ESlotType.None
  local bIsCanInstall = FastEquipLogic._InternalCheckFastSwapPart(raw_desc, reqSwapItemID, reqSwapSocketGUID, bIsSwap, resSwapSocketGUID, resSwapItemID, slotType)
  if not bIsCanInstall then
    if bShowTips then
      Module.CommonTips:ShowSimpleTip(string.format(Module.WeaponAssembly.Config.Loc.CantInstallPart_STip, gunItem.name, item.name))
    end
  else
    local bIsInFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
    local breqHasFastEquipFlag = FastEquipLogic.HasFastEquipFlag(reqSwapItemID)
    local bresHasFastEquipFlag = not bIsSwap
    if bIsSwap then
      bresHasFastEquipFlag = FastEquipLogic.HasFastEquipFlag(resSwapItemID)
    end
    if not bIsInFrontEnd and not breqHasFastEquipFlag and not bresHasFastEquipFlag then
      if bShowTips then
        Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.CantFastEquipPart_STip)
      end
      bIsCanInstall = false
    end
  end
  return bIsCanInstall
end

-- Original source @FastEquipLogic.lua, lines 758-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:_InternalCheckFastSwapPart]
FastEquipLogic.InternalCheckFastSwapPart = function(weaponDesc, reqSwapItemID, reqSwapSocketGUID, bIsSwap, resSwapSocketGUID, resSwapItemID, slotType)
  slotType = setdefault(slotType, ESlotType.None)

  local function fIsValidItemID(itemID)
    return itemID and itemID ~= 0
  end

  local invalidSocketGUID = G_GUNSMITH.SOCKET_GUID_INVALID

  local function fIsValidSocketGUID(socketGUID)
    return socketGUID and socketGUID ~= invalidSocketGUID
  end

  local bIsValid = isvalid(weaponDesc) and fIsValidItemID(reqSwapItemID) and fIsValidSocketGUID(reqSwapSocketGUID) and bIsSwap and fIsValidItemID(resSwapItemID) and fIsValidSocketGUID(resSwapSocketGUID)
  if not bIsValid then
    return false
  end
  local bIsCanInstall = UAssembleWeaponDataLibrary.IsCanInstallBySocketGUID(weaponDesc, resSwapSocketGUID, reqSwapItemID, slotType)
  if bIsSwap and bIsCanInstall then
    bIsCanInstall = UAssembleWeaponDataLibrary.IsCanInstallBySocketGUID(weaponDesc, reqSwapSocketGUID, resSwapItemID, slotType)
  end
  return bIsCanInstall
end

-- Original source @FastEquipLogic.lua, lines 783-805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:_InternalIsMatch]
FastEquipLogic.InternalIsMatch = function(gunItem, bShowTips)
  bShowTips = setdefault(bShowTips, false)
  local bIsValid = isvalid(gunItem)
  if not bIsValid then
    return false
  end
  local bValidInMatch = not gunItem:IsEquipped()
  local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
  if bReady and not bValidInMatch then
    if readyState == 1 then
      if bShowTips then
        Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.CantFastEquipInMatching_STip)
      end
    elseif readyState == 2 and bShowTips then
      Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.CantFastEquipInReadying_STip)
    end
    return true
  end
  return false
end

-- Original source @FastEquipLogic.lua, lines 807-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:_InternalIsMatchByPos]
FastEquipLogic.InternalIsMatchByPos = function(pos, bShowTips)
  bShowTips = setdefault(bShowTips, false)
  local bIsValid = pos ~= nil
  if not bIsValid then
    return false
  end
  local bInBody = pos == ESlotType.ChestHangingContainer or pos == ESlotType.SafeBoxContainer or pos == ESlotType.KeyChainContainer or pos == ESlotType.Pocket or pos == ESlotType.BagContainer
  local bReady, readyState = Server.MatchServer:GetIsReadytoGo()
  if bReady and bInBody then
    if readyState == 1 then
      if bShowTips then
        Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.CantFastEquipInMatching_STip)
      end
    elseif readyState == 2 and bShowTips then
      Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.CantFastEquipInReadying_STip)
    end
    return true
  end
  return false
end

-- Original source @FastEquipLogic.lua, lines 835-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:_InternalGetDataType]
FastEquipLogic.InternalGetDataType = function()
  local bIsChallenge = ItemOperaTool.CheckRunSolChallengeMode()
  if bIsChallenge then
    return WAssemblyType.WAssemblyTypeRoll
  end
  return WAssemblyType.WAssemblyTypeSOL
end

-- Original source @FastEquipLogic.lua, lines 843-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipLogic][string:_InternalIsExpired]
FastEquipLogic.InternalIsExpired = function(item, bShowTips, socketInfo)
  bShowTips = setdefault(bShowTips, false)
  local bIsValidItem = isvalid(item)
  if not bIsValidItem then
    return false
  end
  local bIsExpired = ItemHelperTool.IsExpiredByItemBase(item)
  if bIsExpired then
    if bShowTips then
      local tipsStr = string.format(FastEquipConfig.Loc.ExpiredTips, item.name)
      Module.CommonTips:ShowSimpleTip(tipsStr)
    end
    return true
  end
  local bIsValidSocket = isvalid(socketInfo) and socketInfo.GetSocketGUID
  if not bIsValidSocket then
    return false
  end
  local socketGUID = socketInfo:GetSocketGUID()
  local propInfo = item:GetRawPropInfo()
  local childPropInfo = WeaponAssemblyTool.GetChildPropInfoBySocketGUID(propInfo, socketGUID)
  bIsExpired = ItemHelperTool.IsExpiredByPropInfo(childPropInfo)
  if bIsExpired then
    if bShowTips then
      local function fGetItemName(inPropInfo)
        local bIsValid = isvalid(inPropInfo) and inPropInfo.id and inPropInfo.id ~= 0
        
        if not bIsValid then
          return FastEquipConfig.Loc.ExchangedPartNameText
        end
        return ItemConfigTool.GetItemName(childPropInfo.id)
      end
      
      local itemName = fGetItemName(childPropInfo.id)
      local tipsStr = string.format(FastEquipConfig.Loc.ExpiredTips, itemName)
      Module.CommonTips:ShowSimpleTip(tipsStr)
    end
    return true
  end
  return false
end

return FastEquipLogic
