-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic
-- Debug sources: @GunsmithPartUnlockLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPartUnlockLogic = {}

-- Original source @GunsmithPartUnlockLogic.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:OpenPurchaseUI]
GunsmithPartUnlockLogic.OpenPurchaseUI = function(description, bEquipWhenPurchaseSuccess)
  Module.ComparePrice:ShowGunsmithFluctuationPopWin(description, bShopWhenPurchaseSuccess, 2)
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 19-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:OpenWeaponUpgradePanel]
GunsmithPartUnlockLogic.OpenWeaponUpgradePanel = function(itemBase, slotType)
  local uiParam = GunsmithUIParam.SetFromItemBase(itemBase, ESlotGroup.MPApply)
  uiParam:SetMainTabIndex(5)
  uiParam:SetSlotType(slotType)
  local mainUIInst = Facade.UIManager:GetStackUIByUINavId(UIName2ID.GunsmithMainUI)
  mainUIInst = mainUIInst and getfromweak(mainUIInst)
  if not mainUIInst then
    Module.Gunsmith:OpenGunsmithMainUI(uiParam)
    return
  end
  Facade.UIManager:TryPopToStackUI(mainUIInst)
  mainUIInst:OnRepeatOpen(uiParam)
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:ProcessUnlockMP]
GunsmithPartUnlockLogic.ProcessUnlockMP = function(weaponGUID)
  local itemBase = GunsmithUIContextLogic.GetItem(nil, weaponGUID, ESlotGroup.MPApply)
  local slotType = GunsmithUIContextLogic.GetSlotType()
  GunsmithPartUnlockLogic.OpenWeaponUpgradePanel(itemBase, slotType)
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 41-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:ProcessUnlock]
GunsmithPartUnlockLogic.ProcessUnlock = function(group, weaponGUID, description, bEquipWhenPurchaseSuccess)
  if group ~= ESlotGroup.MPApply then
    GunsmithPartUnlockLogic.OpenPurchaseUI(description, bEquipWhenPurchaseSuccess)
    return
  end
  GunsmithPartUnlockLogic.OpenUnlockPathUI(description)
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 52-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:GetGlobalPosAndSizeByWidget]
GunsmithPartUnlockLogic.GetGlobalPosAndSizeByWidget = function(widget)
  if widget == nil then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  if not widget.GetCachedGeometry then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  local alignWidgetGeometry = widget:GetCachedGeometry()
  local itemScreenPosLT = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local itemScreenPosRB = alignWidgetGeometry:GetAbsolutePositionAtCoordinates(FVector2D(1, 1))
  return itemScreenPosLT, FVector2D(itemScreenPosRB.X - itemScreenPosLT.X, itemScreenPosRB.Y - itemScreenPosLT.Y)
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 69-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:GetLocalPosAndSize]
GunsmithPartUnlockLogic.GetLocalPosAndSize = function(parentWidget, globalPos, globalSize)
  if parentWidget == nil then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  local parentWidgetGeometry = parentWidget:GetCachedGeometry()
  if parentWidgetGeometry == nil then
    return FVector2D(0, 0), FVector2D(0, 0)
  end
  local localPos = parentWidgetGeometry:AbsoluteToLocal(globalPos)
  local localSize = parentWidgetGeometry:AbsoluteToLocal(globalPos + globalSize) - localPos
  return localPos, localSize
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 88-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:GetSubUiInst]
GunsmithPartUnlockLogic.GetSubUiInst = function(caller, uiNavId, container, itemType, index)
  if caller == nil or uiNavId == nil or container == nil then
    return
  end
  if caller.subInstIdMap == nil then
    caller.subInstIdMap = {}
  end
  if caller.subInstIdMap[uiNavId] == nil then
    caller.subInstIdMap[uiNavId] = {}
  end
  if caller.subInstIdMap[uiNavId][tostring(container)] == nil then
    caller.subInstIdMap[uiNavId][tostring(container)] = {}
  end
  local uiIns, instanceID
  if itemType == nil then
    Facade.UIManager:ClearSubUIByParent(caller, container)
    caller.subInstIdMap[uiNavId][tostring(container)] = nil
  elseif itemType == 0 then
    for key, instanceID in ipairs(caller.subInstIdMap[uiNavId][tostring(container)] or {}) do
      Facade.UIManager:RemoveSubUI(caller, uiNavId, instanceID)
    end
    caller.subInstIdMap[uiNavId][tostring(container)] = nil
  elseif itemType == 1 then
    if caller.subInstIdMap[uiNavId][tostring(container)] then
      local length = #caller.subInstIdMap[uiNavId][tostring(container)]
      if index and index <= length then
        for key, instId in ipairs(caller.subInstIdMap[uiNavId][tostring(container)] or {}) do
          if key == index then
            uiIns, instanceID = Facade.UIManager:GetSubUI(caller, uiNavId, instId)
            local btn = getfromweak(uiIns)
            if btn then
              btn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
              return btn, instanceID
            end
          end
        end
      end
    end
    uiIns, instanceID = Facade.UIManager:AddSubUI(caller, uiNavId, container)
  elseif itemType == -1 then
    for key, instId in ipairs(caller.subInstIdMap[uiNavId][tostring(container)] or {}) do
      uiIns, instanceID = Facade.UIManager:GetSubUI(caller, uiNavId, instId)
      local btn = getfromweak(uiIns)
      if btn then
        btn:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
    return
  end
  if uiIns and instanceID then
    local btn = getfromweak(uiIns)
    if btn then
      table.insert(caller.subInstIdMap[uiNavId][tostring(container)], instanceID)
      btn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      return btn, instanceID
    end
  end
  return nil
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 151-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:OnPlayAnim]
GunsmithPartUnlockLogic.OnPlayAnim = function(caller, animName, isLoop, isToStartFrame, isStopAllAnim, startTime, animFinishFunc)
  if caller and type(caller) == "table" then
    if caller.animNameOnlyList == nil then
      caller.animNameOnlyList = {}
    end
    
    local function stopAllAnimFunc()
      caller:StopAllAnimations()
      for key, anim in pairs(caller.animNameOnlyList or {}) do
        if anim then
          caller:PlayWidgetAnimAt(anim, anim:GetEndTime())
        end
      end
    end
    
    if animName then
      if caller.animNameOnlyList[tostring(animName)] == nil then
        caller.animNameOnlyList[tostring(animName)] = animName
      end
      if isStopAllAnim then
        stopAllAnimFunc()
      else
        caller:StopAnimation(animName)
      end
      if type(animFinishFunc) == "function" then
        caller.OnAnimFinished = animFinishFunc
      end
      local num = 1
      if type(isLoop) == "boolean" and isLoop then
        num = 0
      end
      local isFristFrame = false
      if type(isToStartFrame) == "boolean" then
        isFristFrame = isToStartFrame
      end
      local time = 0
      if type(startTime) == "number" then
        time = startTime
      end
      caller:PlayAnimation(animName, time, num, EUMGSequencePlayMode.Forward, 1, isFristFrame)
    else
      stopAllAnimFunc()
      caller.animNameOnlyList = nil
    end
  end
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 209-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:GetNameByItemId]
GunsmithPartUnlockLogic.GetNameByItemId = function(itemStruct)
  if itemStruct == nil or itemStruct.id == nil then
    return false, ""
  end
  local isBool, typeName = Module.ItemDetail:IsCommercializeItem(itemStruct)
  if isBool then
    return isBool, typeName
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(itemStruct.id)
  if itemMainType == EItemType.WeaponSkin then
    return true, Module.Gunsmith.Config.Loc.GunsmithWeaponSkin
  elseif itemMainType == EItemType.VehicleSkin then
    return true, Module.Gunsmith.Config.Loc.GunsmithVehicleSkin
  elseif itemMainType == EItemType.Vehicle then
    return true, Module.Gunsmith.Config.Loc.GunsmithVehicle
  end
  return false, ""
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:OpenUnlockPathUI]
GunsmithPartUnlockLogic.OpenUnlockPathUI = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.GunsmithUnlockPathUI)
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 326-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:GetUnlockPathItemUIDatas]
GunsmithPartUnlockLogic.GetUnlockPathItemUIDatas = function(dataContainer, weaponDescription)
  local bIsValid = isvalid(dataContainer) and isvalid(weaponDescription)
  if not bIsValid then
    return
  end
  dataContainer:Reset()
  local lockedSocketGUID2ItemIDs = GunsmithUIContextLogic.GetLockSocketGUID2IDsFromMPWeaponDescription(weaponDescription)
  local bIsEmpty = table.isempty(lockedSocketGUID2ItemIDs)
  if not bIsEmpty then
    for socketGUID, itemID in pairs(lockedSocketGUID2ItemIDs) do
      GunsmithPartUnlockLogic._InternalGetUnlockPathItemUIData(dataContainer, weaponDescription, itemID, socketGUID)
    end
  end
  dataContainer:SortFromSortID()
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 343-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:_InternalGetUnlockPathItemUIData]
GunsmithPartUnlockLogic.InternalGetUnlockPathItemUIData = function(dataContainer, weaponDescription, itemID, socketGUID)
  local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
  local bIsReceiver = itemMainType == EItemType.Receiver
  local bIsPendant = WeaponAssemblyTool.IsPendantPart(itemID)
  if bIsReceiver or bIsPendant then
    return
  end
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(itemID)
  local unlockMethod, jumpID = GunsmithPartUnlockLogic._InternalGetMPUnlockMethod(weaponDescription, itemID)
  local bSelect = unlockMethod == EGunsmithPartMPUnlockMethod.Inventory
  itemUIData:SetSelect(bSelect)
  local bCanSelect = bSelect
  itemUIData:SetCanSelect(bCanSelect)
  itemUIData:SetMPUnlockMethod(unlockMethod)
  itemUIData:SetMPUnlockjumpID(jumpID)
  local bIsFinetune = GPModularWeaponDescLogic.IsFinetune(weaponDescription, socketGUID)
  itemUIData:SetIsFinetune(bIsFinetune)
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 367-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:_InternalGetMPUnlockMethod]
GunsmithPartUnlockLogic.InternalGetMPUnlockMethod = function(weaponDescription, itemID, socketGUID)
  local IsUnlockInventoryForMP = GunsmithPartUnlockLogic._InternalIsUnlockInventoryForMP(weaponDescription, itemID)
  if IsUnlockInventoryForMP then
    return EGunsmithPartMPUnlockMethod.Inventory, 0
  end
  local unlockMethod = EGunsmithPartMPUnlockMethod.Unknown
  local jumpID = 0
  local itemUnlockRegistryItem = Server.ItemUnlockPathServer:GetPreferredItemUnlockPathRegistryItem(EArmedForceMode.MP, itemID)
  local bIsValid = isvalid(itemUnlockRegistryItem)
  if bIsValid then
    local source = itemUnlockRegistryItem.source or 0
    jumpID = itemUnlockRegistryItem.jumpID or 0
    if source == EItemUnlockSources.Activity then
      unlockMethod = EGunsmithPartMPUnlockMethod.Activity
    elseif source == EItemUnlockSources.Armory then
      unlockMethod = EGunsmithPartMPUnlockMethod.Armory
    end
  else
    local weaponItemID = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription, 0)
    local bIsInMPWeaponLevelPartsTable = WeaponAssemblyTool.IsInMPWeaponLevelPartsTable(weaponItemID, itemID)
    if bIsInMPWeaponLevelPartsTable then
      unlockMethod = EGunsmithPartMPUnlockMethod.Level
    end
  end
  return unlockMethod, jumpID
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 394-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:_InternalIsUnlockInventoryForMP]
GunsmithPartUnlockLogic.InternalIsUnlockInventoryForMP = function(weaponDescription, itemID)
  local itemGUID = GunsmithPartUnlockLogic._InternalGetItemGUIDForMPInventory(weaponDescription, itemID)
  return itemGUID ~= 0
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 399-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:_InternalGetItemGUIDForMPInventory]
GunsmithPartUnlockLogic.InternalGetItemGUIDForMPInventory = function(weaponDescription, itemID)
  local bIsValid = isvalid(weaponDescription)
  if not bIsValid then
    return 0
  end
  local weaponItemID = GunsmithUIContextLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription, 0)
  local skinID = GPModularWeaponDescLogic.GetSkinID(weaponDescription)
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local bContained, itemBase = GunsmithUIContextLogic.ContainsFromInventory(itemID, groupID, 1, weaponItemID, skinID)
  if not bContained or itemBase == nil then
    return 0
  end
  local itemGUID = itemBase.gid or 0
  return itemGUID
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 415-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:SyncPart2MPServerBySelectedItem]
GunsmithPartUnlockLogic.SyncPart2MPServerBySelectedItem = function(dataContainer)
  local frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local selectedIDs = GunsmithPartUnlockLogic.GetSelectedUnlockIDs(dataContainer, frontend)
  local unlockPartsInfo, lockPartsInfo = GunsmithPartUnlockLogic._InternalGetIDsFromMPWeapondescription(frontend, selectedIDs)
  local bIsEmpty = table.isempty(selectedIDs)
  local bHasLock = not table.isempty(lockPartsInfo)
  local bEmptySync = bIsEmpty and bHasLock
  if bEmptySync then
    Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithUnlockPathUIEmptyTips)
    return
  end
  if not table.isempty(unlockPartsInfo) then
    GunsmithUIContextLogic._InternalLinkPartNodeGUIDBySocketGUIDTable(frontend, unlockPartsInfo)
  end
  GunsmithUIContextLogic.SetWeaponDescription4SyncFromServer()
  local sync = GunsmithUIContextLogic.GetWeaponDescription4Sync()
  GPModularWeaponDescLogic.BuildFromModularWeaponDesc(sync, frontend)
  if not table.isempty(lockPartsInfo) then
    GunsmithUIContextLogic._InternalRemovePartNodeBySocketGUIDTable(sync, lockPartsInfo)
  end
  local propinfo4Sync = WeaponAssemblyTool.Desc_To_PropInfo(sync)
  local propinfo4Frontend = WeaponAssemblyTool.Desc_To_PropInfo(frontend)
  local curUIState = GunsmithUIContextLogic.GetUIState()
  local pass = tostring(curUIState)
  GunsmithUIContextLogic.CSWAssemblyDepositPropUpdateReq(propinfo4Sync, nil, propinfo4Frontend, pass)
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 446-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:_InternalGetIDsFromMPWeapondescription]
GunsmithPartUnlockLogic.InternalGetIDsFromMPWeapondescription = function(weaponDescription, selectedIDs)
  local unlockedSocketGUID2GUIDs = {}
  local lockedSocketGUID2ItemIDs = {}
  local bIsNotValid = isinvalid(weaponDescription)
  if bIsNotValid then
    return unlockedSocketGUID2GUIDs, lockedSocketGUID2ItemIDs
  end
  local parts = weaponDescription:GetAllParts()
  local totalCount = parts:Num()
  if totalCount < 1 then
    return unlockedSocketGUID2GUIDs, lockedSocketGUID2ItemIDs
  end

  local function fIsValid(itemID)
    return itemID ~= nil and itemID ~= 0
  end

  local function fFilterWeaponPartNode(node)
    local bIsValid = isvalid(node)
    if not bIsValid then
      return
    end
    local itemID = node.ItemId
    local bIsValidPart = GunsmithUIContextLogic._InternalIsValidPart(itemID)
    if not bIsValidPart then
      return
    end
    local socketGUID = node.SocketGUID
    local bIsValidSocketGUID = fIsValid(socketGUID) and socketGUID ~= invalidSocketGUID
    if not bIsValidSocketGUID then
      return
    end
    local itemGUID = node.GUID
    local bIsUnlocked = fIsValid(itemGUID)
    if bIsUnlocked then
      unlockedSocketGUID2GUIDs[socketGUID] = itemGUID
      return
    end
    local bIsSelected = selectedIDs[itemID]
    if bIsSelected then
      unlockedSocketGUID2GUIDs[socketGUID] = GunsmithPartUnlockLogic._InternalGetItemGUIDForMPInventory(weaponDescription, itemID)
    else
      lockedSocketGUID2ItemIDs[socketGUID] = itemID
    end
  end

  local invalidSocketGUID = G_GUNSMITH.SOCKET_GUID_INVALID
  for i = 1, totalCount do
    local index = i - 1
    local node = parts:Get(index)
    fFilterWeaponPartNode(node)
  end
  return unlockedSocketGUID2GUIDs, lockedSocketGUID2ItemIDs
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 502-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:GetSelectedUnlockIDs]
GunsmithPartUnlockLogic.GetSelectedUnlockIDs = function(dataContainer, weaponDescription)
  local selectedIDs = {}
  local bIsValid = isvalid(dataContainer) and isvalid(weaponDescription)
  if not bIsValid then
    return selectedIDs
  end

  local function fFilterItemData(data)
    if isinvalid(data) then
      return
    end
    local bSelect = data:GetSelect()
    if not bSelect then
      return
    end
    local itemID = data:GetID()
    local IsUnlockInventoryForMP = GunsmithPartUnlockLogic._InternalIsUnlockInventoryForMP(weaponDescription, itemID)
    if not IsUnlockInventoryForMP then
      return
    end
    if selectedIDs[itemID] then
      return
    end
    selectedIDs[itemID] = true
  end

  local count = dataContainer:GetCount()
  for i = 1, count do
    local data = dataContainer:Get(i)
    fFilterItemData(data)
  end
  return selectedIDs
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 536-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:OverseasResourceDownload]
GunsmithPartUnlockLogic.OverseasResourceDownload = function(resourceName)
  if resourceName == nil then
    return false
  end
  if IsBuildRegionGlobal() then
    local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(resourceName)
    if not bDownloaded then
      local function fConfirm()
        Module.ExpansionPackCoordinator:DownloadByModuleName(resourceName)
      end
      
      local function fCancel()
      end
      
      local mainTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ModeResourceDownloadTip, Module.IrisSafeHouse.Config.Loc.IrisModeTitle)
      Module.CommonTips:ShowConfirmWindow(mainTitle or "", fConfirm, fCancel)
    end
    return not bDownloaded
  else
    return false
  end
end

-- Original source @GunsmithPartUnlockLogic.lua, lines 559-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Unlock.GunsmithPartUnlockLogic][string:PreloadingImages]
GunsmithPartUnlockLogic.PreloadingImages = function()
  logerror("ssy is in game loading GunsmithPartUnlockLogic get GetSOLData ... ... ")
  for key, items in pairs(Server.GrowthRoadServer:GetSOLData() or {}) do
    for index, item in ipairs(items or {}) do
      if item.iconType == 2 and item.itemData then
        RuntimeIconTool.PreLoadItemIcon(item.itemData)
      elseif item.iconType == 1 and item.iconPath then
        ResImageUtil.StaticAsyncLoadImgObjByPath(item.iconPath, false)
      end
    end
  end
  local path = "PaperSprite'/Game/UI/UIAtlas/System/PathofGrowth/BakedSprite/PatnofGrowth_De_38.PatnofGrowth_De_38'"
  ResImageUtil.StaticAsyncLoadImgObjByPath(path, false)
end

return GunsmithPartUnlockLogic
