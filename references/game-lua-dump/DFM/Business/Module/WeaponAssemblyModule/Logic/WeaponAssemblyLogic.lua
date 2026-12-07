-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic
-- Debug sources: @WeaponAssemblyLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponAssemblyLogic = {}

-- Original source @WeaponAssemblyLogic.lua, lines 20-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:GetAssemblerAudioRow]
WeaponAssemblyLogic.GetAssemblerAudioRow = function(audioType)
  local audioTable = Module.WeaponAssembly.Config.AudioTab
  if not audioTable then
    loginfo("error: not WeaponAssemblyLogic.AudioTab")
    return nil
  end
  local audioAssetRow = audioTable[tostring(audioType)]
  if not audioAssetRow then
    loginfo("error: not AudioAsset for", audioType)
    return nil
  end
  return audioAssetRow
end

-- Original source @WeaponAssemblyLogic.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:GetAssmblerAudioName]
WeaponAssemblyLogic.GetAssmblerAudioName = function(audioType)
  local audioType2Name = Module.WeaponAssembly.Config.AudioType2Name
  return audioType2Name[audioType]
end

-- Original source @WeaponAssemblyLogic.lua, lines 39-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:PlayAssemblerAudio]
WeaponAssemblyLogic.PlayAssemblerAudio = function(audioType)
  loginfo("WeaponAssemblyLogic.PlayAssemblerAudio()")
  local evtRowName = WeaponAssemblyLogic.GetAssmblerAudioName(audioType)
  if evtRowName then
    loginfo(evtRowName)
    Facade.SoundManager:PlayUIAudioEvent(evtRowName)
  else
    loginfo("no such audio named", audioType)
  end
end

-- Original source @WeaponAssemblyLogic.lua, lines 51-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:CreatePartInfo]
WeaponAssemblyLogic.CreatePartInfo = function(partId, gid, itembase)
  return {
    Gid = gid,
    ItemId = partId,
    ItemBase = itembase,
    bValidInstall = true,
    bAllStyleLock = false,
    bEquip = false,
    bIsLock = false,
    UnlockLvl = 0,
    LockText = "",
    Price = 0,
    ShopItemIndex = 0,
    currencyClientType = 0,
    bEquippedLocal = false,
    bEquippedState = 0,
    bUnlocked4Inventory = false
  }
end

-- Original source @WeaponAssemblyLogic.lua, lines 76-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:GetInstallablePartList]
WeaponAssemblyLogic.GetInstallablePartList = function(weaponPropInfo, partSocket, partItemId, guid)
  local inventoryPartList = {}
  local mallPartList = {}
  local validPartItemList = partSocket.validPartItemList
  for i, partId in pairs(validPartItemList) do
    for key, itembase in pairs(Server.InventoryServer:GetAllWeaponParts()) do
      local partInfo = WeaponAssemblyLogic.CreatePartInfo(partId, itembase.gid, itembase)
      local shopItem = Server.ShopServer:GetPurchaseShopItemById(itembase.id)
      if shopItem then
        partInfo.UnlockLvl = shopItem:GetSafeHouseUnlockInfo().unlockLv
      end
      partInfo.bValidInstall = true
      partInfo.bUnlocked4Inventory = true
      table.insert(inventoryPartList, partInfo)
    end
    local childPropInfos = {}
    childPropInfos = WeaponAssemblyTool.FindChildPropsByItemId(weaponPropInfo, partId)
    if #childPropInfos then
      for key, childPropInfoTable in pairs(childPropInfos) do
        local childPropInfo = childPropInfoTable.prop_data
        local socketId = childPropInfoTable.slot
        local bIsVirtualPart = UAssembleWeaponDataLibrary.IsVirutalPartItem(childPropInfo.id)
        if not bIsVirtualPart and socketId == partSocket.SocketId then
          local itemBase = ItemBase:NewIns(childPropInfo.id, 1, childPropInfo.gid)
          itemBase:SetRawPropInfo(childPropInfo)
          local itemBaseAdapterFeature = itemBase:GetFeature(EFeatureType.Adapter)
          if itemBaseAdapterFeature then
            itemBaseAdapterFeature:SetAdapterDataFromPropInfo(weaponPropInfo, partSocket.SocketId)
          end
          local partInfo = WeaponAssemblyLogic.CreatePartInfo(childPropInfo.id, childPropInfo.gid, itemBase)
          partInfo.bEquip = true
          partInfo.bUnlocked4Inventory = true
          table.insert(inventoryPartList, partInfo)
        end
      end
    end
  end
  table.sort(inventoryPartList, function(partInfo1, partInfo2)
    if partInfo1.bEquip ~= partInfo2.bEquip then
      return partInfo1.bEquip
    else
      return partInfo1.UnlockLvl < partInfo2.UnlockLvl
    end
  end)
  return inventoryPartList
end

-- Original source @WeaponAssemblyLogic.lua, lines 128-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:GetInstallablePartList_MallPart]
WeaponAssemblyLogic.GetInstallablePartList_MallPart = function(partSocket)
  local mallPartList = {}
  local validPartItemList = partSocket.validPartItemList
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
    return mallPartList
  end
  for index, shopitem in pairs(Server.ShopServer:GetShopItemsByMainType(EItemType.Adapter)) do
    local partId = shopitem.item.rawPropInfo.id
    local adapterFeature = shopitem.item:GetFeature(EFeatureType.Adapter)
    if shopitem.item.rawPropInfo ~= nil and adapterFeature and adapterFeature:IsAdapter() then
      local partInfo = WeaponAssemblyLogic.CreatePartInfo(partId, shopitem.item.rawPropInfo.gid, shopitem.item)
      partInfo.Price = shopitem:GetShopPropBuyPrice()
      partInfo.currencyClientType = Server.ShopServer:GetClientCurrencyTypeById(shopitem.item.id)
      partInfo.ShopItemIndex = index
      partInfo.bIsLock = not shopitem:GetIsUnlock()
      partInfo.UnlockLvl = shopitem:GetSafeHouseUnlockInfo().unlockLv
      partInfo.LockText = shopitem:GetUnlockLvText()
      partInfo.bValidInstall = true
      partInfo.bUnlocked4Inventory = false
      table.insert(mallPartList, partInfo)
    end
  end
  table.sort(mallPartList, function(a, b)
    return a.UnlockLvl < b.UnlockLvl
  end)
  return mallPartList
end

-- Original source @WeaponAssemblyLogic.lua, lines 161-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:GetInstallablePartList_MP]
WeaponAssemblyLogic.GetInstallablePartList_MP = function(weaponPropInfo, partSocket)
  local inventoryPartList = {}
  local mallPartList = {}
  local validPartItemList = partSocket.validPartItemList
  local gunRecId = weaponPropInfo.id
  for i, validPartId in pairs(validPartItemList) do
    local equipParts = {}
    local childPropInfos = WeaponAssemblyTool.FindChildPropsByItemId(weaponPropInfo, validPartId)
    if #childPropInfos then
      for key, childPropInfoTable in ipairs(childPropInfos) do
        local childPropInfo = childPropInfoTable.prop_data
        local socketId = childPropInfoTable.slot
        if socketId == partSocket.SocketId and not UAssembleWeaponDataLibrary.IsVirutalPartItem(childPropInfo.id) then
          equipParts[childPropInfo.id] = childPropInfo
        end
      end
    end
    local unLockLvl = Server.WeaponAssemblyServer:GetWeaponPartsUnLockLvl(gunRecId, validPartId)
    local unlockPartInfo
    if 0 < unLockLvl or unlockPartInfo then
      local itembase
      local bIsLock = true
      if unlockPartInfo then
        local items = Server.InventoryServer:GetItemsById(validPartId, ESlotGroup.MPApply)
        if 0 < #items then
          bIsLock = false
          itembase = items[1]
        else
          logwarning("WeaponAssemblyLogic GetInstallablePartList_MP : Cannot Get UnLock Parts From Inventory, weaponId : ", gunRecId, ", PartId :", validPartId)
        end
      end
      if itembase == nil then
        itembase = ItemBase:NewIns(validPartId)
      end
      local partInfo = WeaponAssemblyLogic.CreatePartInfo(validPartId, itembase.gid, itembase)
      partInfo.bIsLock = bIsLock
      partInfo.UnlockLvl = unLockLvl
      partInfo.LockText = string.format(Module.WeaponAssembly.Config.Loc.weaponLvlUnlocked, unLockLvl)
      partInfo.bEquip = equipParts[validPartId] ~= nil
      partInfo.bUnlocked4Inventory = not bIsLock
      table.insert(inventoryPartList, 1, partInfo)
    end
  end
  table.sort(inventoryPartList, function(partInfo1, partInfo2)
    if partInfo1.bEquip ~= partInfo2.bEquip then
      return partInfo1.bEquip
    elseif partInfo1.bIsLock ~= partInfo2.bIsLock then
      return partInfo2.bIsLock
    else
      return partInfo1.UnlockLvl < partInfo2.UnlockLvl
    end
  end)
  return inventoryPartList
end

-- Original source @WeaponAssemblyLogic.lua, lines 279-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:BeginAssemblyView]
WeaponAssemblyLogic.BeginAssemblyView = function()
  WeaponUIContextLogic.ResetSceneData()
  AssemblySceneLogic.RefreshGunList()
  UWeaponAssembleSubsystem.Get():InitLightSceneActor()
  UWeaponAssembleSubsystem.Get():InitSceneActor()
  AssemblySceneLogic.InitAssemblerObj()
  Module.WeaponAssembly.Field:SetBackSubStage(Facade.GameFlowManager:GetCurrentSubStage())
  Facade.GameFlowManager:EnterSubStage(ESubStage.WeaponAssemble)
end

-- Original source @WeaponAssemblyLogic.lua, lines 296-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:OpenAssemblerView]
WeaponAssemblyLogic.OpenAssemblerView = function()
  if Module.WeaponAssembly:GetSceneViewData():GetIsFromInventory() then
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblerDetailView)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblerSelectMainView)
  end
end

-- Original source @WeaponAssemblyLogic.lua, lines 304-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:OpenAssemblerPartView]
WeaponAssemblyLogic.OpenAssemblerPartView = function(socketInfo)
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblerPartView, function(uiIns)
    uiIns:UpdateUI(socketInfo)
  end)
end

-- Original source @WeaponAssemblyLogic.lua, lines 312-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:ForceEnter]
WeaponAssemblyLogic.ForceEnter = function()
  local function fOpenSuccess()
    WeaponAssemblyLogic.BeginAssemblyView()
  end

  WeaponAssemblyLogic._EnterAssemblyWithCallback(fOpenSuccess, true)
end

-- Original source @WeaponAssemblyLogic.lua, lines 320-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:EnterWeaponAssembly]
WeaponAssemblyLogic.EnterWeaponAssembly = function()
  Module.WeaponAssembly:GetSceneViewData():SetIsFromInventory(false)

  local function fOpenSuccess()
    WeaponAssemblyLogic.BeginAssemblyView()
    WeaponAssemblyLogic.OpenAssemblerView()
  end

  WeaponAssemblyLogic._EnterAssemblyWithCallback(fOpenSuccess, false)
end

-- Original source @WeaponAssemblyLogic.lua, lines 331-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:EnterAssembly]
WeaponAssemblyLogic.EnterAssembly = function(weaponItemBase, bagId)
  if weaponItemBase == nil or not WeaponAssemblyTool.IsAssembledWeapon(weaponItemBase.id) then
    Module.CommonTips:ShowSimpleTip(Module.WeaponAssembly.Config.Loc.EnterAssemblyWithPropInfoFaild01)
    return
  end

  local function fOpenSuccess()
    loginfo("EnterAssembly.fOpenSuccess")
    Module.WeaponAssembly:GetSceneViewData():SetIsFromInventory(true)
    local gun = AssembleGunData.CreateGunByItemBase(weaponItemBase, bagId)
    WeaponAssemblyLogic.BeginAssemblyView()
    WeaponUIContextLogic.SetContextFromItemBase(weaponItemBase)
    WeaponUIContextLogic.SetUIDefaultState()
    AssemblySceneLogic.SetCurrentGun(gun, function()
      WeaponAssemblyLogic.OpenAssemblerView()
    end)
  end

  WeaponAssemblyLogic._EnterAssemblyWithCallback(fOpenSuccess, false)
end

-- Original source @WeaponAssemblyLogic.lua, lines 355-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:_EnterAssemblyWithCallback]
WeaponAssemblyLogic.EnterAssemblyWithCallback = function(fOnCallback, bSetMask)
  loginfo("【LevelLoadManager】WeaponAssemblyLogic._EnterAssemblyWithCallback")
  if Module.WeaponAssembly:GetSceneViewData().bOpenGumSmith then
    logerror("Scene : GunSmith Has Been Open,Cant Open Again!")
    return
  end
  UWeaponAssembleSubsystem.Get().OnOpenGunSmithScene:Clear()
  UWeaponAssembleSubsystem.Get().OnOpenGunSmithScene:Add(fOnCallback)

  local function fOnReadyGunSmith()
  end

  UWeaponAssembleSubsystem.Get().OnGunSmithLightEnvPrepareFinsh:Clear()
  UWeaponAssembleSubsystem.Get().OnGunSmithLightEnvPrepareFinsh:Add(fOnReadyGunSmith)
end

-- Original source @WeaponAssemblyLogic.lua, lines 369-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Logic.WeaponAssemblyLogic][string:_ExitAssembly]
WeaponAssemblyLogic.ExitAssembly = function()
  loginfo("【LevelLoadManager】WeaponAssemblyLogic._ExitAssembly")

  local function fCloseSuccess()
    AssemblySceneLogic.Reset()
    Facade.GameFlowManager:EnterSubStage(Module.WeaponAssembly.Field:GetBackSubStage())
  end

  UWeaponAssembleSubsystem.Get().OnCloseGunSmithScene:Clear()
  UWeaponAssembleSubsystem.Get().OnCloseGunSmithScene:Add(fCloseSuccess)
  Module.WeaponAssembly:GetSceneViewData().bOpenGumSmith = false
  UWeaponAssembleSubsystem.Get():CloseGunSmith()
end

return WeaponAssemblyLogic
