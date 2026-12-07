-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic
-- Debug sources: @GunsmithPendantLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPendantLogic = {}

-- Original source @GunsmithPendantLogic.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetDefaultItemUIDatasFromContext]
GunsmithPendantLogic.GetDefaultItemUIDatasFromContext = function(param)
  GunsmithPendantLogic.GetDefaultItemUIDatasSearchParamFromContext(param)
  GunsmithPendantLogic.GetDefaultItemUIDatas4Pendant(param)
end

-- Original source @GunsmithPendantLogic.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetMysticalItemUIDatasFromContext4Pendant]
GunsmithPendantLogic.GetMysticalItemUIDatasFromContext4Pendant = function(param)
  GunsmithPendantLogic.GetDefaultItemUIDatasSearchParamFromContext(param)
  GunsmithPendantLogic.GetMysticalItemUIDatas4Pendant(param)
end

-- Original source @GunsmithPendantLogic.lua, lines 27-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetDefaultItemUIDatasSearchParamFromContext]
GunsmithPendantLogic.GetDefaultItemUIDatasSearchParamFromContext = function(param)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  param:SetWeaponID(weaponID)
  local equippedID = GunsmithUIContextLogic.GetPendantIDFromBackupServer()
  param:SetEquippedID(equippedID)
  local equippedGUID = GunsmithUIContextLogic.GetPendantGUIDFromBackupServer()
  param:SetEquippedGUID(equippedGUID)
  GunsmithUIContextLogic.FillPendantSearchParamSolGlobals(param, weaponID)
end

-- Original source @GunsmithPendantLogic.lua, lines 40-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetDefaultItemUIDatas4Pendant]
GunsmithPendantLogic.GetDefaultItemUIDatas4Pendant = function(param)
  local dataContainer = param:GetDataContainer()
  dataContainer:Reset()
  GunsmithPendantLogic._InternalGetDefaultItemUIDatas4Pendant(param)
  dataContainer:SortFromSortID()
  GunsmithPendantLogic._InternalAddFirstFlag(dataContainer)
end

-- Original source @GunsmithPendantLogic.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetMysticalItemUIDatas4Pendant]
GunsmithPendantLogic.GetMysticalItemUIDatas4Pendant = function(param)
  local dataContainer = param:GetDataContainer()
  dataContainer:Reset()
  GunsmithPendantLogic._InternalGetMysticalItemUIDatas4Pendant(param)
  dataContainer:SortFromSortID()
end

-- Original source @GunsmithPendantLogic.lua, lines 56-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalGetDefaultItemUIDatas4Pendant]
GunsmithPendantLogic.InternalGetDefaultItemUIDatas4Pendant = function(param)
  local dataContainer = param:GetDataContainer()
  local weaponID = param:GetWeaponID()
  local equippedID = param:GetEquippedID()
  local solGlobalEquippedID = param:GetSolGlobalEquippedID()
  local solGlobalEquippedGUID = param:GetSolGlobalEquippedGUID()
  dataContainer:Reset()
  local pendantPartIDs = WeaponHelperTool.GetAllPendantPartIDs()
  local bIsValid = isvalid(pendantPartIDs)
  if not bIsValid then
    return
  end
  for _, itemID in ipairs(pendantPartIDs) do
    GunsmithPendantLogic._InternalGetDefaultItemUIData4Pendant(dataContainer, weaponID, itemID, equippedID, solGlobalEquippedID, solGlobalEquippedGUID)
  end
end

-- Original source @GunsmithPendantLogic.lua, lines 81-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalGetDefaultItemUIData4Pendant]
GunsmithPendantLogic.InternalGetDefaultItemUIData4Pendant = function(dataContainer, weaponID, pendantID, equippedID, solGlobalEquippedID, solGlobalEquippedGUID)
  local bOpenCollection = WeaponHelperTool.GetPendantOpenCollection(pendantID)
  if not bOpenCollection then
    return
  end
  local itemGUID = 0
  local bLocked = true
  local owned = Server.CollectionServer:IsOwnedHanging(pendantID)
  local guid = pendantID
  if owned then
    bLocked = false
  end
  local bDisplayResources = WeaponHelperTool.GetPendantDisplayResources(pendantID)
  if not bDisplayResources and bLocked then
    return
  end
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(pendantID)
  local rawPendantPropInfo
  local bMysticalPendant = ItemHelperTool.IsMysticalPendant(pendantID)
  if not bLocked and not bMysticalPendant then
    rawPendantPropInfo = Server.CollectionServer:GetCollectionPropById(pendantID, 0)
  end
  itemUIData:SetItemBase(pendantID, itemGUID, rawPendantPropInfo)
  itemUIData:SetLocked(bLocked)
  if bLocked then
    itemUIData:SetFlag(EGunsmithCommonDataFlag.SecondEntity)
  else
    itemUIData:SetFlag(EGunsmithCommonDataFlag.OneEntity)
  end
  itemUIData:SetGUID(guid)
  local name = GunsmithHelperLogic.GetPendantName(pendantID)
  itemUIData:SetName(name)
  local bEquipped = equippedID == pendantID
  itemUIData:SetEquipped(bEquipped)
  GunsmithPendantLogic._InternalPostBuildDefaultItemUIData(itemUIData, weaponID, solGlobalEquippedID, solGlobalEquippedGUID)
  GunsmithPendantLogic._InternalSetNormalObtainWay(pendantID, itemUIData)
  local buyPriceRichText = GunsmithUIContextLogic.GetShopBuyPriceRichText(skinID)
  itemUIData:SetNormalBuyPriceRichText(buyPriceRichText)
end

-- Original source @GunsmithPendantLogic.lua, lines 137-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalPostBuildDefaultItemUIData]
GunsmithPendantLogic.InternalPostBuildDefaultItemUIData = function(itemUIData, weaponID, solGlobalEquippedID, solGlobalEquippedGUID)
  local name = Module.Gunsmith.Config.Loc.GunsmithSkinSOLGlobalEquipped4PendantFormat
  itemUIData:SetSOLGlobalEquippedID(solGlobalEquippedID, solGlobalEquippedGUID, name)
end

-- Original source @GunsmithPendantLogic.lua, lines 144-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalSetNormalObtainWay]
GunsmithPendantLogic.InternalSetNormalObtainWay = function(pendantID, itemUIData)
  local bMysticalPendant = ItemHelperTool.IsMysticalPendant(pendantID)
  if bMysticalPendant then
    return
  end
  local itemConfigRow = ItemConfigTool.GetItemConfigById(pendantID)
  local bIsValid = isvalid(itemConfigRow)
  if not bIsValid then
    return
  end
  local jumpID, obtainDesc, lockDesc, unlockTip
  if itemConfigRow.JumpID and itemConfigRow.JumpID ~= 0 then
    jumpID = itemConfigRow.JumpID
  end
  if itemConfigRow.ButtonDes and itemConfigRow.ButtonDes ~= "" then
    obtainDesc = itemConfigRow.ButtonDes
  end
  if itemConfigRow.EndButtonDes and itemConfigRow.EndButtonDes ~= "" then
    lockDesc = itemConfigRow.EndButtonDes
  end
  if itemConfigRow.UnlockTip and itemConfigRow.UnlockTip ~= "" then
    unlockTip = itemConfigRow.UnlockTip
  end
  itemUIData:SetNormalJumpID(jumpID)
  itemUIData:SetNormalObtainDesc(obtainDesc)
  itemUIData:SetNormalLockDesc(lockDesc)
  itemUIData:SetNormalUnlockTips(unlockTip)
end

-- Original source @GunsmithPendantLogic.lua, lines 175-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalGetMysticalItemUIDatas4Pendant]
GunsmithPendantLogic.InternalGetMysticalItemUIDatas4Pendant = function(param)
  local dataContainer = param:GetDataContainer()
  local weaponID = param:GetWeaponID()
  local pendantID = param:GetPendantID()
  local equippedGUID = param:GetEquippedGUID()
  local solGlobalEquippedID = param:GetSolGlobalEquippedID()
  local solGlobalEquippedGUID = param:GetSolGlobalEquippedGUID()
  dataContainer:Reset()
  local map = Server.CollectionServer:GetWeaponMysticalPendantInfosFromPendantID(pendantID)
  if map == nil then
    return
  end
  for guid, itemBase in pairs(map) do
    GunsmithPendantLogic._InternalGetMysticalItemUIData4Pendant(dataContainer, weaponID, pendantID, guid, equippedGUID, solGlobalEquippedID, solGlobalEquippedGUID)
  end
end

-- Original source @GunsmithPendantLogic.lua, lines 202-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalGetMysticalItemUIData4Pendant]
GunsmithPendantLogic.InternalGetMysticalItemUIData4Pendant = function(dataContainer, weaponID, pendantID, pendantGUID, equippedGUID, solGlobalEquippedID, solGlobalEquippedGUID)
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(pendantID)
  itemUIData:SetGUID(pendantGUID)
  local rawPendantPropInfo = Server.CollectionServer:GetCollectionPropById(pendantID, pendantGUID)
  itemUIData:SetItemBase(pendantID, pendantGUID, rawPendantPropInfo)
  itemUIData:SetLocked(false)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.OneEntity)
  local name = GunsmithHelperLogic.GetPendantName(pendantID)
  itemUIData:SetName(name)
  local bEquipped = equippedGUID == pendantGUID
  itemUIData:SetEquipped(bEquipped)
  local customName = GunsmithPendantLogic.GetPendantCustomName(pendantID, pendantGUID)
  if customName then
    itemUIData:SetCustomName(customName)
  end
  GunsmithPendantLogic._InternalPostBuildDefaultItemUIData(itemUIData, weaponID, solGlobalEquippedID, solGlobalEquippedGUID)
  if not CloseModuleType.bIsCloseDebugItemInfomation then
    name = string.format("%s-%s", tostring(pendantGUID), name)
    itemUIData:SetName(name)
  end
end

-- Original source @GunsmithPendantLogic.lua, lines 236-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalAddTitleText]
GunsmithPendantLogic.InternalAddTitleText = function(dataContainer)
  local count = dataContainer:GetCount()
  if count < 1 then
    return
  end
  local lastFlag, curFlag, text
  for i = 1, count do
    local itemUIData = dataContainer:Get(i)
    curFlag = itemUIData:GetFlag()
    if lastFlag == nil or lastFlag ~= curFlag then
      itemUIData:SetIsShowHeader(true)
      text = GunsmithPendantLogic._GetHeaderTitleText(curFlag - 1, param)
      itemUIData:SetHeaderText(text)
      lastFlag = curFlag
    end
  end
end

-- Original source @GunsmithPendantLogic.lua, lines 258-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalAddFirstFlag]
GunsmithPendantLogic.InternalAddFirstFlag = function(dataContainer)
  local count = dataContainer:GetCount()
  if count < 1 then
    return
  end
  local itemUIData = dataContainer:Get(1)
  itemUIData:SetIsFirst(true)
end

-- Original source @GunsmithPendantLogic.lua, lines 268-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_GetHeaderTitleText]
GunsmithPendantLogic.GetHeaderTitleText = function(flag, param)
  local title
  if flag == EGunsmithCommonDataFlag.OneTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultUnlockTitleText
  elseif flag == EGunsmithCommonDataFlag.SecondTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultLockTitleText
  end
  return title
end

-- Original source @GunsmithPendantLogic.lua, lines 278-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetPBWeaponApplyPendantCmdFromContext]
GunsmithPendantLogic.GetPBWeaponApplyPendantCmdFromContext = function(pendantID, pendantGUID, bApplyAll)
  local commond, dataType = GunsmithPendantLogic._InternalGetDefaultWeaponApplySkinCmd()
  GunsmithPendantLogic._InternalSetDefaultSkinCmd(commond)
  commond.pendant_id = pendantID
  commond.pendant_gid = pendantGUID
  commond.pendant_apply_all = bApplyAll
  return commond, dataType
end

-- Original source @GunsmithPendantLogic.lua, lines 287-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalGetDefaultWeaponApplySkinCmd]
GunsmithPendantLogic.InternalGetDefaultWeaponApplySkinCmd = function()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  local commond = pb.WeaponApplySkinCmd:New()
  commond.weapon_id = weaponID
  commond.weapon_gid = weaponGUID
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local dataType = GunsmithUIContextLogic.GetSolutionWAssemblyType(groupID)
  return commond, dataType
end

-- Original source @GunsmithPendantLogic.lua, lines 301-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:_InternalSetDefaultSkinCmd]
GunsmithPendantLogic.InternalSetDefaultSkinCmd = function(commond)
  local skinID4Server = GunsmithUIContextLogic.GetSkinIDFromBackupServer()
  local skinGUID4Server = GunsmithUIContextLogic.GetSkinGUIDFromBackupServer()
  local skinID = GunsmithUIContextLogic.GetSkinIDFromBackup()
  local skinGUID = GunsmithUIContextLogic.GetSkinGUIDFromBackup()
  if skinID4Server ~= skinID or skinGUID4Server ~= skinGUID then
    logwarning("GunsmithPendantLogic._InternalSetDefaultSkinCmd -- skinID4Server: ", skinID4Server, " skinGUID4Server: ", skinGUID4Server, " skinID: ", skinID, " skinGUID: ", skinGUID)
  end
  commond.skin_id = skinID
  commond.skin_gid = skinGUID
  commond.apply_all = false
end

-- Original source @GunsmithPendantLogic.lua, lines 317-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetPakCategoryByPendantID]
GunsmithPendantLogic.GetPakCategoryByPendantID = function(pendantID)
  local bIsValid = WeaponAssemblyTool.IsPendantPart(pendantID)
  if not bIsValid then
    logerror("pendantID: ", pendantID, " is not WeaponPendantID")
    return
  end
  local weaponPartItemPakPolicyDataTable = Facade.TableManager:GetTable("Weapon/WeaponPartItemPakPolicy")
  if isinvalid(weaponPartItemPakPolicyDataTable) then
    logerror("Weapon/WeaponPartItemPakPolicy is nil")
    return
  end
  for _, weaponPartItemPakPolicyInfo in pairs(weaponPartItemPakPolicyDataTable) do
    local id = tonumber(weaponPartItemPakPolicyInfo.Id)
    if id == pendantID then
      return weaponPartItemPakPolicyInfo.Category
    end
  end
end

-- Original source @GunsmithPendantLogic.lua, lines 337-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetPbPendantInfo]
GunsmithPendantLogic.GetPbPendantInfo = function(pendantID, pendantGUID)
  local pendantItembase = Server.CollectionServer:GetCollectionItemById(pendantID, pendantGUID)
  return WeaponAssemblyTool.GetWeaponMysticalPendantInfoFromItembase(pendantItembase)
end

-- Original source @GunsmithPendantLogic.lua, lines 342-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Pendant.GunsmithPendantLogic][string:GetPendantCustomName]
GunsmithPendantLogic.GetPendantCustomName = function(pendantID, pendantGUID)
  local pbPendantInfo = GunsmithPendantLogic.GetPbPendantInfo(pendantID, pendantGUID)
  return WeaponAssemblyTool.GetPendantCustomNameByPBPendantInfo(pbPendantInfo)
end

return GunsmithPendantLogic
