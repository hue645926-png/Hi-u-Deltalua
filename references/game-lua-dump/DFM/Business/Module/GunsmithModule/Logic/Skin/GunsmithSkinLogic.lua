-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic
-- Debug sources: @GunsmithSkinLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSkinLogic = {}

-- Original source @GunsmithSkinLogic.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:OpenMainUI]
GunsmithSkinLogic.OpenMainUI = function(uiParam)
  Module.Gunsmith:OpenStackUIWithParam(UIName2ID.GunsmithMainAppearanceUI, uiParam)
end

-- Original source @GunsmithSkinLogic.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetDefaultItemUIDatasFromContext]
GunsmithSkinLogic.GetDefaultItemUIDatasFromContext = function(param)
  GunsmithSkinLogic.GetDefaultItemUIDatasSearchParamFromContext(param)
  GunsmithSkinLogic.GetDefaultItemUIDatas4Skin(param)
end

-- Original source @GunsmithSkinLogic.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetMysticalItemUIDatasFromContext4Skin]
GunsmithSkinLogic.GetMysticalItemUIDatasFromContext4Skin = function(param)
  GunsmithSkinLogic.GetDefaultItemUIDatasSearchParamFromContext(param)
  GunsmithSkinLogic.GetMysticalItemUIDatas4Skin(param)
end

-- Original source @GunsmithSkinLogic.lua, lines 32-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetDefaultItemUIDatasSearchParamFromContext]
GunsmithSkinLogic.GetDefaultItemUIDatasSearchParamFromContext = function(param)
  local weaponID = GunsmithUIContextLogic.GetItemID()
  param:SetWeaponID(weaponID)
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  param:SetWeaponDescription(weaponDescription)
  local equippedID = GunsmithSkinLogic.GetEquippedSkinID()
  param:SetEquippedID(equippedID)
  local equippedGUID = GunsmithUIContextLogic.GetSkinGUIDFromBackup()
  param:SetEquippedGUID(equippedGUID)
  GunsmithUIContextLogic.FillSkinSearchParamSolGlobals(param, weaponID)
end

-- Original source @GunsmithSkinLogic.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetEquippedSkinID]
GunsmithSkinLogic.GetEquippedSkinID = function()
  return GunsmithUIContextLogic.GetSkinIDFromBackup()
end

-- Original source @GunsmithSkinLogic.lua, lines 55-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetDefaultItemUIDatas4Skin]
GunsmithSkinLogic.GetDefaultItemUIDatas4Skin = function(param)
  local dataContainer = param:GetDataContainer()
  dataContainer:Reset()
  GunsmithSkinLogic._InternalGetDefaultItemUIDatas4Skin(param)
  dataContainer:SortFromSortID()
  GunsmithSkinLogic._InternalAddFirstFlag(dataContainer)
end

-- Original source @GunsmithSkinLogic.lua, lines 64-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetMysticalItemUIDatas4Skin]
GunsmithSkinLogic.GetMysticalItemUIDatas4Skin = function(param)
  local dataContainer = param:GetDataContainer()
  dataContainer:Reset()
  GunsmithSkinLogic._InternalGetMysticalItemUIDatas4Skin(param)
  dataContainer:SortFromSortID()
end

-- Original source @GunsmithSkinLogic.lua, lines 72-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalAddTitleText]
GunsmithSkinLogic.InternalAddTitleText = function(dataContainer)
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
      text = GunsmithSkinLogic._GetHeaderTitleText(curFlag - 1, param)
      itemUIData:SetHeaderText(text)
      lastFlag = curFlag
    end
  end
end

-- Original source @GunsmithSkinLogic.lua, lines 94-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalAddFirstFlag]
GunsmithSkinLogic.InternalAddFirstFlag = function(dataContainer)
  local count = dataContainer:GetCount()
  if count < 1 then
    return
  end
  local itemUIData = dataContainer:Get(1)
  itemUIData:SetIsFirst(true)
end

-- Original source @GunsmithSkinLogic.lua, lines 104-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_GetHeaderTitleText]
GunsmithSkinLogic.GetHeaderTitleText = function(flag, param)
  local title
  if flag == EGunsmithCommonDataFlag.OneTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultUnlockTitleText
  elseif flag == EGunsmithCommonDataFlag.SecondTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithSkinDefaultLockTitleText
  end
  return title
end

-- Original source @GunsmithSkinLogic.lua, lines 114-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetPBWeaponApplySkinCmdFromContext]
GunsmithSkinLogic.GetPBWeaponApplySkinCmdFromContext = function(skinID, skinGUID, bApplyAll)
  local commond, dataType = GunsmithSkinLogic._InternalGetDefaultWeaponApplySkinCmd()
  GunsmithSkinLogic._InternalSetDefaultPendantCmd(commond)
  commond.skin_id = skinID
  commond.skin_gid = skinGUID
  commond.apply_all = bApplyAll
  return commond, dataType
end

-- Original source @GunsmithSkinLogic.lua, lines 123-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalGetDefaultWeaponApplySkinCmd]
GunsmithSkinLogic.InternalGetDefaultWeaponApplySkinCmd = function()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local weaponGUID = GunsmithUIContextLogic.GetGUID()
  local commond = pb.WeaponApplySkinCmd:New()
  commond.weapon_id = weaponID
  commond.weapon_gid = weaponGUID
  local groupID = GunsmithUIContextLogic.GetGroupID()
  local dataType = GunsmithUIContextLogic.GetSolutionWAssemblyType(groupID)
  return commond, dataType
end

-- Original source @GunsmithSkinLogic.lua, lines 137-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalSetDefaultPendantCmd]
GunsmithSkinLogic.InternalSetDefaultPendantCmd = function(commond)
  local pendantID = GunsmithUIContextLogic.GetPendantIDFromBackupServer()
  local pendantGUID = GunsmithUIContextLogic.GetPendantGUIDFromBackupServer()
  commond.pendant_id = pendantID
  commond.pendant_gid = pendantGUID
  commond.pendant_apply_all = false
end

-- Original source @GunsmithSkinLogic.lua, lines 145-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetIsShowSkin]
GunsmithSkinLogic.GetIsShowSkin = function(skinID, bLocked)
  local skinConfig = Facade.TableManager:GetRowByKey("WeaponSkin/WeaponSkinDataTable", tostring(skinID))
  if isinvalid(skinConfig) then
    return false
  end
  local bOpenCollection = skinConfig.OpenCollection
  if not bOpenCollection then
    return false
  end
  local resourceType = tonumber(skinConfig.ResourceType) or 0
  if resourceType == 1 then
    return not bLocked
  elseif resourceType == 2 then
    return true
  end
  if resourceType ~= 3 then
    return false
  end
  if not bLocked then
    return true
  end
  local startTimeStrs = skinConfig.StartTime
  local endTimeStrs = skinConfig.EndTime
  local bIsValid = isvalid(startTimeStrs) and isvalid(endTimeStrs)
  if not bIsValid then
    return false
  end

  local function fIsValidString(inStr)
    local str = inStr and tostring(inStr)
    return str and str ~= "" and string.len(str) > 0
  end

  local startTimeNum = startTimeStrs:Num()
  local endTimeNum = endTimeStrs:Num()
  local length = math.min(startTimeNum, endTimeNum)
  local iCurrTimestamp = Facade.ClockManager:GetServerTimestamp()
  for i = 0, length do
    local startTimeStr = startTimeStrs[i]
    local endTimeStr = endTimeStrs[i]
    bIsValid = fIsValidString(startTimeStr) and fIsValidString(endTimeStr)
    if bIsValid then
      local startTime = GunsmithSkinLogic.TimeStringToTimeStamp(startTimeStr)
      local endTime = GunsmithSkinLogic.TimeStringToTimeStamp(endTimeStr)
      if iCurrTimestamp > startTime and iCurrTimestamp < endTime then
        return true
      end
    end
  end
  return false
end

-- Original source @GunsmithSkinLogic.lua, lines 199-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:TimeStringToTimeStamp]
GunsmithSkinLogic.TimeStringToTimeStamp = function(timeString)
  local year, month, day, hour, minute, second = string.match(timeString, "(%d+)-(%d+)-(%d+) (%d+):(%d+):(%d+)")
  local timeStamp = os.time({
    year = year,
    month = month,
    day = day,
    hour = hour,
    min = minute,
    sec = second
  })
  return timeStamp
end

-- Original source @GunsmithSkinLogic.lua, lines 205-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetOpenCollection]
GunsmithSkinLogic.GetOpenCollection = function(skinID)
  local skinConfig = Facade.TableManager:GetRowByKey("WeaponSkin/WeaponSkinDataTable", tostring(skinID))
  if isinvalid(skinConfig) then
    return false
  end
  return skinConfig.OpenCollection
end

-- Original source @GunsmithSkinLogic.lua, lines 214-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetIsEnableLockAppearance]
GunsmithSkinLogic.GetIsEnableLockAppearance = function(skinID)
  local skinConfig = Facade.TableManager:GetRowByKey("WeaponSkin/WeaponSkinDataTable", tostring(skinID))
  if isinvalid(skinConfig) then
    return false
  end
  local appearanceID = skinConfig.DefaultSkinApperaranceId
  local config = Facade.TableManager:GetRowByKey("WeaponSkin/WeaponSkinAppearanceTable", tostring(appearanceID))
  if isinvalid(config) then
    return false
  end
  local map = config.PartsConfigsMap_AdapterType
  if isinvalid(map) then
    return
  end
  for key, value in pairs(map) do
    if key ~= ItemConfig.EAdapterItemType.Receiver and not value.bForceLockApperance then
      return true
    end
  end
  return false
end

-- Original source @GunsmithSkinLogic.lua, lines 240-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalGetDefaultItemUIDatas4Skin]
GunsmithSkinLogic.InternalGetDefaultItemUIDatas4Skin = function(param)
  local dataContainer = param:GetDataContainer()
  local weaponID = param:GetWeaponID()
  local baseWeaponDescription = param:GetWeaponDescription()
  local skinData = param:GetWeaponSkinData()
  local equippedID = param:GetEquippedID()
  local equippedGUID = param:GetEquippedGUID()
  local solGlobalEquippedID = param:GetSolGlobalEquippedID()
  local solGlobalEquippedGUID = param:GetSolGlobalEquippedGUID()
  dataContainer:Reset()
  GunsmithSkinLogic._InternalGetBaseWeaponDefaultItemUIData4Skin(dataContainer, weaponID, baseWeaponDescription, skinData, equippedID, solGlobalEquippedID, solGlobalEquippedGUID)
  local skinIDs = Server.GunsmithServer:GetDataStore():GetWeaponSkinIDsFromBaseWeaponID(weaponID)
  if skinIDs == nil then
    return
  end
  local bHasUnlockSkin = GunsmithSkinLogic.HasUnlockSkin(skinIDs)
  if bHasUnlockSkin then
    GunsmithSkinLogic._InternalGetBaseWeaponRandomItemUIData4Skin(dataContainer, weaponID, baseWeaponDescription, skinData, equippedID, equippedGUID, solGlobalEquippedID, solGlobalEquippedGUID)
  end
  for _, id in ipairs(skinIDs) do
    GunsmithSkinLogic._InternalGetDefaultItemUIData4Skin(dataContainer, weaponID, id, baseWeaponDescription, skinData, equippedID, solGlobalEquippedID, solGlobalEquippedGUID)
  end
end

-- Original source @GunsmithSkinLogic.lua, lines 289-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalGetMysticalItemUIDatas4Skin]
GunsmithSkinLogic.InternalGetMysticalItemUIDatas4Skin = function(param)
  local dataContainer = param:GetDataContainer()
  local weaponID = param:GetWeaponID()
  local baseWeaponDescription = param:GetWeaponDescription()
  local skinData = param:GetWeaponSkinData()
  local skinID = param:GetSkinID()
  local equippedGUID = param:GetEquippedGUID()
  local solGlobalEquippedID = param:GetSolGlobalEquippedID()
  local solGlobalEquippedGUID = param:GetSolGlobalEquippedGUID()
  dataContainer:Reset()
  local map = Server.CollectionServer:GetWeaponMysticalSkinInfosFromSkinID(skinID)
  if map == nil then
    return
  end
  for guid, itemBase in pairs(map) do
    GunsmithSkinLogic._InternalGetMysticalItemUIData4Skin(dataContainer, weaponID, skinID, guid, baseWeaponDescription, skinData, equippedGUID, solGlobalEquippedID, solGlobalEquippedGUID)
  end
end

-- Original source @GunsmithSkinLogic.lua, lines 320-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalGetBaseWeaponDefaultItemUIData4Skin]
GunsmithSkinLogic.InternalGetBaseWeaponDefaultItemUIData4Skin = function(dataContainer, weaponID, baseWeaponDescription, skinData, equippedID, solGlobalEquippedID, solGlobalEquippedGUID)
  local defaultID = 0
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(defaultID)
  itemUIData:SetItemBase(weaponID, 0)
  itemUIData:SetLocked(false)
  itemUIData:SetGUID(0)
  itemUIData:SetWeaponDescription(baseWeaponDescription)
  skinData:ResetPbWeaponSkinInfoParam()
  itemUIData:SetSkinData2Description(skinData)
  local name = GunsmithHelperLogic.GetSkinName(weaponID)
  itemUIData:SetName(name)
  local bEquipped = equippedID == defaultID
  itemUIData:SetEquipped(bEquipped)
  GunsmithUIContextLogic.ApplyBaseWeaponSkinRandomPoolFlag(itemUIData, weaponID)
  GunsmithSkinLogic._InternalPostBuildDefaultItemUIData(itemUIData, weaponID, solGlobalEquippedID, solGlobalEquippedGUID)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.OneEntity)
end

-- Original source @GunsmithSkinLogic.lua, lines 351-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalGetBaseWeaponRandomItemUIData4Skin]
GunsmithSkinLogic.InternalGetBaseWeaponRandomItemUIData4Skin = function(dataContainer, weaponID, baseWeaponDescription, skinData, equippedID, equippedGUID, solGlobalEquippedID, solGlobalEquippedGUID)
  if not GunsmithUIContextLogic.ShouldBuildSkinRandomRow() then
    return
  end
  local defaultID = 0
  local itemUIData = dataContainer:Add()
  itemUIData:SetIsRandomItem(true)
  itemUIData:SetID(weaponID)
  itemUIData:SetItemBase(weaponID, 0)
  itemUIData:SetLocked(false)
  itemUIData:SetGUID(0)
  itemUIData:SetWeaponDescription(baseWeaponDescription)
  local name = ItemConfigTool.GetItemName(weaponID)
  itemUIData:SetName(name)
  local bEquipped = false
  itemUIData:SetEquipped(bEquipped)
  local skinInfo = Server.GunsmithServer:GetDataStore():GetSkinInfo(equippedID)
  skinData:ResetPbWeaponSkinInfoParam()
  skinData:SetFromPBSkinInfo(equippedID, equippedGUID, skinInfo)
  local bIsMysticalSkin = ItemHelperTool.IsMysticalSkin(equippedID)
  if bIsMysticalSkin then
    local itemBase = Server.CollectionServer:GetWeaponSkinIfOwned(equippedID, equippedGUID)
    skinData:SetFromSkinItemBase(itemBase)
  end
  itemUIData:SetSkinData2Description(skinData)
  local bRandom = GunsmithSkinLogic.CheckIsRandomPoolEnabled(weaponID)
  itemUIData:SetIsEnabledRandom(bRandom)
  itemUIData:SetIsWeaponEnabledRandom(bRandom)
  GunsmithSkinLogic._InternalPostBuildDefaultItemUIData(itemUIData, weaponID, solGlobalEquippedID, solGlobalEquippedGUID)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.OneEntity)
end

-- Original source @GunsmithSkinLogic.lua, lines 397-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalGetDefaultItemUIData4Skin]
GunsmithSkinLogic.InternalGetDefaultItemUIData4Skin = function(dataContainer, weaponID, skinID, baseWeaponDescription, skinData, equippedID, solGlobalEquippedID, solGlobalEquippedGUID)
  local bLocked = not Server.CollectionServer:GetContainedWeaponSkinFromOwned(skinID)
  local bShowSkin = GunsmithSkinLogic.GetIsShowSkin(skinID, bLocked)
  if not bShowSkin then
    return
  end
  local itemGUID = 0
  local guid = skinID
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(skinID)
  itemUIData:SetItemBase(skinID, itemGUID)
  itemUIData:SetLocked(bLocked)
  if bLocked then
    itemUIData:SetFlag(EGunsmithCommonDataFlag.SecondEntity)
  else
    itemUIData:SetFlag(EGunsmithCommonDataFlag.OneEntity)
  end
  itemUIData:SetGUID(guid)
  local name = GunsmithHelperLogic.GetSkinName(skinID)
  itemUIData:SetName(name)
  local bEquipped = equippedID == skinID
  itemUIData:SetEquipped(bEquipped)
  GunsmithSkinLogic._InternalRightsSkin(itemUIData, skinID, nil)
  GunsmithUIContextLogic.ApplySkinItemRandomPoolFlags(itemUIData, weaponID, skinID, 0)
  GunsmithSkinLogic._InternalPostBuildDefaultItemUIData(itemUIData, weaponID, solGlobalEquippedID, solGlobalEquippedGUID)
  GunsmithSkinLogic._InternalSetNormalObtainWay(skinID, itemUIData)
  local buyPriceRichText = GunsmithUIContextLogic.GetShopBuyPriceRichText(skinID)
  itemUIData:SetNormalBuyPriceRichText(buyPriceRichText)
end

-- Original source @GunsmithSkinLogic.lua, lines 452-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:SetGunsmithSkinDefaultMainItemUIData4SkinInfo]
GunsmithSkinLogic.SetGunsmithSkinDefaultMainItemUIData4SkinInfo = function(itemUIData, skinData)
  local bIsValid = isvalid(itemUIData) and isvalid(skinData)
  if not bIsValid then
    logerror("SetGunsmithSkinDefaultMainItemUIData4SkinInfo -- itemUIData or skinData is nil")
    return
  end
  local skinID = itemUIData:GetID()
  local skinGUID = itemUIData:GetGUID()
  local bIsValidMysticalSkin = ItemHelperTool.IsMysticalSkin(skinID)
  bIsValidMysticalSkin = bIsValidMysticalSkin and skinGUID ~= skinID
  if bIsValidMysticalSkin then
    GunsmithSkinLogic._InternalSetMysticalItemUIData4SkinInfo(itemUIData, skinData)
  else
    GunsmithSkinLogic._InternalSetDefaultItemUIData4SkinInfo(itemUIData, skinData)
  end
end

-- Original source @GunsmithSkinLogic.lua, lines 470-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalSetDefaultItemUIData4SkinInfo]
GunsmithSkinLogic.InternalSetDefaultItemUIData4SkinInfo = function(itemUIData, skinData)
  local bIsValid = isvalid(itemUIData) and isvalid(skinData)
  if not bIsValid then
    logerror("_InternalSetDefaultItemUIData4SkinInfo -- itemUIData or skinData is nil")
    return
  end
  itemUIData:SetHasSkinInfo(true)
  local skinID = itemUIData:GetID()
  itemUIData:SetItemBaseModularDescDirty(true)
  itemUIData:SetSkinWeaponDescription()
  local skinInfo = Server.GunsmithServer:GetDataStore():GetSkinInfo(skinID)
  skinData:ResetPbWeaponSkinInfoParam()
  skinData:SetFromPBSkinInfo(skinID, 0, skinInfo)
  itemUIData:SetSkinData2Description(skinData)
end

-- Original source @GunsmithSkinLogic.lua, lines 490-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalPostBuildDefaultItemUIData]
GunsmithSkinLogic.InternalPostBuildDefaultItemUIData = function(itemUIData, weaponID, solGlobalEquippedID, solGlobalEquippedGUID)
  local name = Module.Gunsmith.Config.Loc.GunsmithSkinSOLGlobalEquippedFormat
  itemUIData:SetSOLGlobalEquippedID(solGlobalEquippedID, solGlobalEquippedGUID, name)
end

-- Original source @GunsmithSkinLogic.lua, lines 497-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalSetNormalObtainWay]
GunsmithSkinLogic.InternalSetNormalObtainWay = function(skinID, itemUIData)
  local bIsMysticalSkin = ItemHelperTool.IsMysticalSkin(skinID)
  if bIsMysticalSkin then
    return
  end
  local itemConfigRow = ItemConfigTool.GetItemConfigById(skinID)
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

-- Original source @GunsmithSkinLogic.lua, lines 529-575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalGetMysticalItemUIData4Skin]
GunsmithSkinLogic.InternalGetMysticalItemUIData4Skin = function(dataContainer, weaponID, skinID, skinGUID, baseWeaponDescription, skinData, equippedGUID, solGlobalEquippedID, solGlobalEquippedGUID)
  local itemUIData = dataContainer:Add()
  itemUIData:SetID(skinID)
  itemUIData:SetGUID(skinGUID)
  itemUIData:SetItemBase(skinID, skinGUID)
  itemUIData:SetLocked(false)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.OneEntity)
  local name = GunsmithHelperLogic.GetSkinName(skinID)
  itemUIData:SetName(name)
  local bEquipped = equippedGUID == skinGUID
  itemUIData:SetEquipped(bEquipped)
  GunsmithSkinLogic._InternalRightsSkin(itemUIData, skinID, skinGUID)
  GunsmithUIContextLogic.ApplySkinItemRandomPoolFlags(itemUIData, weaponID, skinID, skinGUID)
  GunsmithSkinLogic._InternalPostBuildDefaultItemUIData(itemUIData, weaponID, solGlobalEquippedID, solGlobalEquippedGUID)
  if not CloseModuleType.bIsCloseDebugItemInfomation then
    name = string.format("%s-%s", tostring(skinData:GetMysticalWear()), name)
    itemUIData:SetName(name)
  end
end

-- Original source @GunsmithSkinLogic.lua, lines 577-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalSetMysticalItemUIData4SkinInfo]
GunsmithSkinLogic.InternalSetMysticalItemUIData4SkinInfo = function(itemUIData, skinData)
  local bIsValid = isvalid(itemUIData) and isvalid(skinData)
  if not bIsValid then
    logerror("_InternalSetMysticalItemUIData4SkinInfo -- itemUIData or skinData is nil")
    return
  end
  itemUIData:SetHasSkinInfo(true)
  local skinID = itemUIData:GetID()
  local skinGUID = itemUIData:GetGUID()
  itemUIData:SetItemBaseModularDescDirty(true)
  itemUIData:SetSkinWeaponDescription()
  local skinInfo = Server.GunsmithServer:GetDataStore():GetSkinInfo(skinID)
  skinData:ResetPbWeaponSkinInfoParam()
  skinData:SetFromPBSkinInfo(skinID, skinGUID, skinInfo)
  local itemBase = Server.CollectionServer:GetWeaponSkinIfOwned(skinID, skinGUID)
  skinData:SetFromSkinItemBase(itemBase)
  itemUIData:SetSkinData2Description(skinData)
  local customName = skinData:GetCustomName()
  if customName then
    itemUIData:SetCustomName(customName)
  end
end

-- Original source @GunsmithSkinLogic.lua, lines 605-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetPakCategoryBySkinID]
GunsmithSkinLogic.GetPakCategoryBySkinID = function(skinID)
  local bIsValid = ItemHelperTool.GetMainTypeById(skinID) == EItemType.WeaponSkin
  if not bIsValid then
    logerror("skinID: ", skinID, " is not WeaponSkinID")
    return
  end
  local weaponSkinPakPolicyDataTable = Facade.TableManager:GetTable("Weapon/WeaponSkinPakPolicy")
  if isinvalid(weaponSkinPakPolicyDataTable) then
    logerror("Weapon/WeaponSkinPakPolicy is nil")
    return
  end
  for _, weaponSkinPakPolicyInfo in pairs(weaponSkinPakPolicyDataTable) do
    local id = tonumber(weaponSkinPakPolicyInfo.Id)
    if id == skinID then
      return weaponSkinPakPolicyInfo.Category
    end
  end
end

-- Original source @GunsmithSkinLogic.lua, lines 625-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:SaveEquipSolutionState]
GunsmithSkinLogic.SaveEquipSolutionState = function(bEquipSolution)
  Facade.ConfigManager:SetUserBoolean(USER_KEY_GUNSMITH_SKIN_EQUIP_SOLUTION, bEquipSolution)
end

-- Original source @GunsmithSkinLogic.lua, lines 629-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetEquipSolutionState]
GunsmithSkinLogic.GetEquipSolutionState = function()
  local bEquipSolution = Facade.ConfigManager:GetUserBoolean(USER_KEY_GUNSMITH_SKIN_EQUIP_SOLUTION, false)
  return bEquipSolution
end

-- Original source @GunsmithSkinLogic.lua, lines 634-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetSkinSolutionItemUIDatas]
GunsmithSkinLogic.GetSkinSolutionItemUIDatas = function(backupSkinSolutionItemUIData, overrideSkinSolutionItemUIData, skinID, skinWeaponDescription)
  GunsmithSkinLogic.GetBackupSkinSolutionItemUIData(backupSkinSolutionItemUIData)
  GunsmithSkinLogic.GetOverrideSkinSolutionItemUIData(overrideSkinSolutionItemUIData, skinID, skinWeaponDescription)
end

-- Original source @GunsmithSkinLogic.lua, lines 639-652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetBackupSkinSolutionItemUIData]
GunsmithSkinLogic.GetBackupSkinSolutionItemUIData = function(itemUIData)
  local bIsValid = isvalid(itemUIData)
  if not bIsValid then
    logerror("GetBackupSkinSolutionItemUIData -- itemUIData is nil")
    return
  end
  local backupWeaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  itemUIData:SetID(0)
  itemUIData:SetIsFromBackup(true)
  itemUIData:SetItemBase(weaponID, 0)
  itemUIData:SetWeaponDescription(backupWeaponDescription)
end

-- Original source @GunsmithSkinLogic.lua, lines 654-670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:GetOverrideSkinSolutionItemUIData]
GunsmithSkinLogic.GetOverrideSkinSolutionItemUIData = function(itemUIData, skinID, skinWeaponDescription)
  local bIsValid = isvalid(itemUIData)
  if not bIsValid then
    logerror("GetOverrideSkinSolutionItemUIData -- itemUIData is nil")
    return
  end
  local name = GunsmithHelperLogic.GetSkinName(skinID)
  if skinID == 0 then
    skinID = GunsmithUIContextLogic.GetItemID()
  end
  itemUIData:SetID(skinID)
  itemUIData:SetIsFromBackup(false)
  itemUIData:SetName(name)
  itemUIData:SetItemBase(skinID, 0)
  itemUIData:SetWeaponDescription(skinWeaponDescription)
end

-- Original source @GunsmithSkinLogic.lua, lines 672-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:RandomSkin]
GunsmithSkinLogic.RandomSkin = function(weaponID, skinID, skinGUID, bRandom)
  local function fUpdateRandomFunc(res)
    local bIsValid = isvalid(res)
    
    if not bIsValid or res.result ~= 0 then
      return
    end
    if bRandom then
      LuaGlobalEvents.evtServerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIAddRandomTips)
    else
      LuaGlobalEvents.evtServerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithSkinDefaultMainUIRemoveRandomTips)
    end
  end

  local bIsMysticalSkin = ItemHelperTool.IsMysticalSkin(skinID)
  if not bIsMysticalSkin then
    skinGUID = 0
  end
  Server.CollectionServer:UpdateRandomSkinPool(weaponID, {skinID}, {skinGUID}, bRandom, false, fUpdateRandomFunc)
end

-- Original source @GunsmithSkinLogic.lua, lines 692-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:CheckIsSkinInRandomPool]
GunsmithSkinLogic.CheckIsSkinInRandomPool = function(weaponID, skinID, skinGUID)
  local bIsMysticalSkin = ItemHelperTool.IsMysticalSkin(skinID)
  if not bIsMysticalSkin then
    skinGUID = 0
  elseif skinGUID == nil or skinGUID == 0 then
    return Server.CollectionServer:CheckIsMysticalSkinInRandomPool(weaponID, skinID)
  end
  return Server.CollectionServer:CheckIsSkinInRandomPool(weaponID, skinID, skinGUID)
end

-- Original source @GunsmithSkinLogic.lua, lines 703-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:CheckIsRandomPoolEnabled]
GunsmithSkinLogic.CheckIsRandomPoolEnabled = function(weaponID)
  return Server.CollectionServer:CheckIsRandomPoolEnabled(weaponID)
end

-- Original source @GunsmithSkinLogic.lua, lines 707-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:EnableRandomSkin]
GunsmithSkinLogic.EnableRandomSkin = function(weaponID, bEnable, fCustomCallback)
  Server.CollectionServer:EnableRandomSkin(weaponID, bEnable, fCustomCallback)
end

-- Original source @GunsmithSkinLogic.lua, lines 711-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:_InternalRightsSkin]
GunsmithSkinLogic.InternalRightsSkin = function(itemUIData, skinID, skinGUID)
  local bIsRights = Server.CollectionServer:IsRightsProp(skinID, skinGUID)
  local rightsType = Server.CollectionServer:GetRightsType(skinID, skinGUID)
  itemUIData:SetIsRights(bIsRights)
  itemUIData:SetRightsType(rightsType)
end

-- Original source @GunsmithSkinLogic.lua, lines 718-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:HasUnlockSkin]
GunsmithSkinLogic.HasUnlockSkin = function(skinIDs)
  if skinIDs == nil then
    return false
  end
  for _, skinID in ipairs(skinIDs) do
    local bIsUnlock = Server.CollectionServer:GetContainedWeaponSkinFromOwned(skinID)
    if bIsUnlock then
      return true
    end
  end
  return false
end

-- Original source @GunsmithSkinLogic.lua, lines 732-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:IsRandomEnabled]
GunsmithSkinLogic.IsRandomEnabled = function(weaponID)
  weaponID = weaponID or GunsmithUIContextLogic.GetItemID()
  local bAnySkinsInRandomPool = Module.Collection:CheckAreAnySkinsInRandomPool(weaponID) or false
  local IsRandomPoolEnabled = Module.Collection:CheckIsRandomPoolEnabled(weaponID) or false
  return bAnySkinsInRandomPool and IsRandomPoolEnabled
end

-- Original source @GunsmithSkinLogic.lua, lines 739-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Skin.GunsmithSkinLogic][string:SetMysticalSkinItemBestAppearance]
GunsmithSkinLogic.SetMysticalSkinItemBestAppearance = function(itemUIData, skinInfo)
  local bIsValid = isvalid(itemUIData)
  if not bIsValid then
    return
  end
  local skinID = itemUIData:GetID()
  local bIsMysticalSkin = ItemHelperTool.IsMysticalSkin(skinID)
  local bIsLocked = itemUIData:GetStateLocked()
  local bCouldSet = bIsMysticalSkin and bIsLocked
  if not bCouldSet then
    return
  end
  local bestAppearanceID = WeaponAssemblyTool.GetBestAppearanceID(skinID)
  if bestAppearanceID == nil then
    return
  end
  local weaponDescription = itemUIData:GetWeaponDescription()
  local skininfoParam = WeaponAssemblyTool.GetPbWeaponSkinInfoParamFromWeaponDescription(weaponDescription)
  local bIsValidSkininfoParam = isvalid(skininfoParam) and skininfoParam.SkinApperanceId
  if not bIsValidSkininfoParam then
    return
  end
  skininfoParam.MysticalId = bestAppearanceID
  WeaponAssemblyTool.SetPbWeaponSkinInfoParam2WeaponDescription(weaponDescription, skininfoParam)
end

return GunsmithSkinLogic
