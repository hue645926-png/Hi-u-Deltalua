-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor
-- Debug sources: @GunsmithPartProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithPartProcessor = {}

-- Original source @GunsmithPartProcessor.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:Ctor]
GunsmithPartProcessor.Ctor = function(self)
  self._dataContainer = nil
  self._param = nil
  self._missionRecordData = nil
end

-- Original source @GunsmithPartProcessor.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:Reset]
GunsmithPartProcessor.Reset = function(self)
  self:OnReset()
end

-- Original source @GunsmithPartProcessor.lua, lines 32-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnInit]
GunsmithPartProcessor.OnInit = function(self, dataContainer, param, missionRecordData)
  self._dataContainer = dataContainer
  self._param = param
  self._missionRecordData = missionRecordData
end

-- Original source @GunsmithPartProcessor.lua, lines 38-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnReset]
GunsmithPartProcessor.OnReset = function(self)
  self._dataContainer = nil
  self._param = nil
  self._missionRecordData = nil
  self:OnResetInternalData()
end

-- Original source @GunsmithPartProcessor.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnResetInternalData]
GunsmithPartProcessor.OnResetInternalData = function(self)
  self._bIsRange = false
  self._bIsParentSimulate = false
  self._validList = nil
end

-- Original source @GunsmithPartProcessor.lua, lines 51-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:GetPartMainListUIDatas]
GunsmithPartProcessor.GetPartMainListUIDatas = function(self, dataContainer, param, missionRecordData)
  self:OnResetInternalData()
  local bIsValid = self:GetPartMainListUIDatasParamsIsValid(dataContainer, param, missionRecordData)
  if not bIsValid then
    return
  end
  self:OnPreProcessGetPartMainListUIDatas(dataContainer, param, missionRecordData)
  self:OnProcessGetPartMainListUIDatas()
  self:OnPostProcessGetPartMainListUIDatas()
end

-- Original source @GunsmithPartProcessor.lua, lines 66-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:GetPartMainListUIDatasParamsIsValid]
GunsmithPartProcessor.GetPartMainListUIDatasParamsIsValid = function(self, dataContainer, param, missionRecordData)
  local bIsValid = isvalid(dataContainer) and isvalid(param)
  if not bIsValid then
    logerror("GetPartMainListUIDatasParamsIsValid failed -- dataContainer: ", dataContainer, ", param: ", param)
    return false
  end
  dataContainer:Reset()
  local socket = param:GetSocket()
  bIsValid = isvalid(socket)
  if not bIsValid then
    logerror("GetPartMainListUIDatasParamsIsValid failed -- socket: ", socket)
    return false
  end
  self:ProcessesValidPartIDList(param)
  local bIsEmpty = table.isempty(self._validList)
  if bIsEmpty then
    logwarning("GunsmithPartProcessor:GetPartMainListUIDatasParamsIsValid ---Error  self._validList is nil, self._validList: ", LogUtil.LogTable(self._validList))
    return false
  end
  return true
end

-- Original source @GunsmithPartProcessor.lua, lines 91-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnPreProcessGetPartMainListUIDatas]
GunsmithPartProcessor.OnPreProcessGetPartMainListUIDatas = function(self, dataContainer, param, missionRecordData)
  self:OnInit(dataContainer, param, missionRecordData)
  self._bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  local socket = self._param:GetSocket()
  local socketFlag = GunsmithUIContextLogic.GetSocketFlagBySocket(socket)
  self._bIsParentSimulate = GPModularWeaponDescLogic.IsParentSimulateState(socketFlag)
end

-- Original source @GunsmithPartProcessor.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnProcessGetPartMainListUIDatas]
GunsmithPartProcessor.OnProcessGetPartMainListUIDatas = function(self)
  self:ProcessesGetPartMainListUIDatas4Inventory()
  self:ProcessesGetPartMainListUIDatas4Purchase()
end

-- Original source @GunsmithPartProcessor.lua, lines 105-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnPostProcessGetPartMainListUIDatas]
GunsmithPartProcessor.OnPostProcessGetPartMainListUIDatas = function(self)
  self:InternalPostProcessGetPartMainListUIDatas()
  self:OnReset()
end

-- Original source @GunsmithPartProcessor.lua, lines 110-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ProcessesGetPartMainListUIDatas4Inventory]
GunsmithPartProcessor.ProcessesGetPartMainListUIDatas4Inventory = function(self)
  local bHasInventory = self:HasInventoryPartItemIDList() and not self._bIsRange
  if not bHasInventory then
    return
  end
  if self._bIsParentSimulate then
    return
  end
  self:OnProcessesGetPartMainListUIDatas4Inventory()
end

-- Original source @GunsmithPartProcessor.lua, lines 124-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ProcessesGetPartMainListUIDatas4Purchase]
GunsmithPartProcessor.ProcessesGetPartMainListUIDatas4Purchase = function(self)
  local bIsEmpty = table.isempty(self._validList)
  if bIsEmpty then
    logerror("ProcessesGetPartMainListUIDatas4Purchase self._validList is empty!!! self._validList: ", self._validList)
    return
  end
  for _, itemID in pairs(self._validList) do
    self:_InternalGetPartMainListUIDatas4Purchase(itemID)
  end
end

-- Original source @GunsmithPartProcessor.lua, lines 140-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnProcessesGetPartMainListUIDatas4Inventory]
GunsmithPartProcessor.OnProcessesGetPartMainListUIDatas4Inventory = function(self)
  self:_InternalGetPartMainListUIDatas4Equipped()
  local inventoryList = self:GetInventoryPartItemIDList()
  local bIsEmpty = table.isempty(inventoryList)
  if bIsEmpty then
    return
  end
  for _, itemBase in pairs(inventoryList) do
    self:_InternalGetPartMainListUIDatas4Inventory(itemBase)
  end
end

-- Original source @GunsmithPartProcessor.lua, lines 154-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalGetPartMainListUIDatas4Equipped]
GunsmithPartProcessor.InternalGetPartMainListUIDatas4Equipped = function(self)
  local itemID = self._param:GetEquippedID4Server()
  local itemGUID = self._param:GetEquippedGUID4Server()
  local bIsValid = itemID and itemID ~= 0 and table.contains(self._validList, itemID)
  if not bIsValid then
    return
  end
  local itemBase = ItemBase:NewIns()
  itemBase:SetFakeIDs(itemID, itemGUID)
  self:_InternalGetPartMainListUIDatas4Inventory(itemBase)
end

-- Original source @GunsmithPartProcessor.lua, lines 168-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalGetPartMainListUIDatas4Inventory]
GunsmithPartProcessor.InternalGetPartMainListUIDatas4Inventory = function(self, itemBase)
  local itemID = itemBase.id
  if not table.contains(self._validList, itemID) then
    return
  end
  self:_InternalGetPartMainListUIDataBase(itemID, itemBase)
end

-- Original source @GunsmithPartProcessor.lua, lines 177-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalGetPartMainListUIDatas4Purchase]
GunsmithPartProcessor.InternalGetPartMainListUIDatas4Purchase = function(self, itemID)
  local itemBase = ItemBase:NewIns()
  itemBase:SetFakeIDs(itemID, 0)
  self:_InternalGetPartMainListUIDataBase(itemID, itemBase)
end

-- Original source @GunsmithPartProcessor.lua, lines 184-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalGetPartMainListUIDataBase]
GunsmithPartProcessor.InternalGetPartMainListUIDataBase = function(self, itemID, itemBase)
  local bIsValid = itemID and itemID ~= 0 and isvalid(itemBase)
  if not bIsValid then
    return
  end
  local itemGUID = itemBase.gid
  local bEquipped, bEquipped4Server, bEquipped4Local = self:GetItemIDEquippedState(itemID, itemGUID)
  bIsValid = self:IsValidPartID4Business(itemID, bEquipped)
  if not bIsValid then
    return
  end
  local dataGUID = itemGUID == 0 and itemID or itemGUID
  local itemUIData = self._dataContainer:Add()
  itemUIData:SetID(itemID)
  itemUIData:SetGUID(itemGUID)
  itemUIData:SetItemBase(itemBase)
  itemUIData:SetDataGUID(dataGUID)
  itemUIData:SetEquipped(bEquipped)
  itemUIData:SetEquipped4Server(bEquipped4Server)
  itemUIData:SetEquipped4Local(bEquipped4Local)
  local currencyClientType = GunsmithUIContextLogic.GetCurrencyClientType()
  itemUIData:SetCurrencyClientType(currencyClientType)
  self:ProcessesitemUIData4LockedState(itemID, itemGUID, itemUIData)
  self:ProcessesitemUIData4Mode(itemID, itemUIData)
  self:ProcessesitemUIData4Business(itemID, itemUIData)
end

-- Original source @GunsmithPartProcessor.lua, lines 219-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:IsPartUIDataEnabledBuy]
GunsmithPartProcessor.IsPartUIDataEnabledBuy = function(self, itemUIData)
  if not isvalid(itemUIData) then
    return false
  end
  if itemUIData:GetStateLocked() then
    return false
  end
  return self:_OnIsPartUIDataEnabledBuy(itemUIData)
end

-- Original source @GunsmithPartProcessor.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ComputePartMainItemUIShowLockedDesc]
GunsmithPartProcessor.ComputePartMainItemUIShowLockedDesc = function(self, itemUIData)
  return false
end

-- Original source @GunsmithPartProcessor.lua, lines 238-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ComputePartMainItemUIShowPrice]
GunsmithPartProcessor.ComputePartMainItemUIShowPrice = function(self, itemUIData)
  if not isvalid(itemUIData) then
    return false
  end
  local bUnlock4Inventory = itemUIData:GetIsUnlock4Inventory()
  local bLocked = itemUIData:GetStateLocked()
  local bUpdatePrice = itemUIData:IsUpdatePrice()
  return not bUnlock4Inventory and not bLocked and bUpdatePrice
end

-- Original source @GunsmithPartProcessor.lua, lines 249-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_OnIsPartUIDataEnabledBuy]
GunsmithPartProcessor.OnIsPartUIDataEnabledBuy = function(self, itemUIData)
  if not itemUIData:IsUpdatePrice() then
    return false
  end
  local buyChannel = itemUIData:GetBuyChannel()
  if buyChannel == CheapBuyChannel.Channel_Mall then
    return itemUIData:IsUnlockShop() and not itemUIData:IsSoldOutShop()
  elseif buyChannel == CheapBuyChannel.Channel_Auction then
    return itemUIData:IsUnlockAuction() and not itemUIData:IsSoldOutAuction()
  end
  return true
end

-- Original source @GunsmithPartProcessor.lua, lines 262-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ProcessesitemUIData4LockedState]
GunsmithPartProcessor.ProcessesitemUIData4LockedState = function(self, itemID, itemGUID, itemUIData)
  if self._bIsRange then
    self:OnProcessesitemUIData4LockedState4Range(itemID, itemGUID, itemUIData)
    return
  end
  self:OnProcessesitemUIData4LockedState(itemID, itemGUID, itemUIData)
end

-- Original source @GunsmithPartProcessor.lua, lines 270-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnProcessesitemUIData4LockedState]
GunsmithPartProcessor.OnProcessesitemUIData4LockedState = function(self, itemID, itemGUID, itemUIData)
  local bUnlock4Inventory = itemGUID and itemGUID ~= 0
  local bLock = not bUnlock4Inventory
  local flag = bUnlock4Inventory and EGunsmithCommonDataFlag.OneEntity or EGunsmithCommonDataFlag.SecondEntity
  itemUIData:SetLocked(bLock)
  itemUIData:SetUnlock4Inventory(bUnlock4Inventory)
  itemUIData:SetFlag(flag)
  self:_InternalOnProcessesitemUIData4LockedState(itemID, itemGUID, itemUIData)
  if not bLock then
    return
  end
  self:ProcessesitemUIData4UnlockPath(itemID, itemUIData)
end

-- Original source @GunsmithPartProcessor.lua, lines 285-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalOnProcessesitemUIData4LockedState]
GunsmithPartProcessor.InternalOnProcessesitemUIData4LockedState = function(self, itemID, itemGUID, itemUIData)
end

-- Original source @GunsmithPartProcessor.lua, lines 288-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:OnProcessesitemUIData4LockedState4Range]
GunsmithPartProcessor.OnProcessesitemUIData4LockedState4Range = function(self, itemID, itemGUID, itemUIData)
  itemUIData:SetLocked(false)
  itemUIData:SetUnlock4Inventory(true)
  itemUIData:SetFlag(EGunsmithCommonDataFlag.OneEntity)
end

-- Original source @GunsmithPartProcessor.lua, lines 294-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ProcessesitemUIData4UnlockPath]
GunsmithPartProcessor.ProcessesitemUIData4UnlockPath = function(self, itemID, itemUIData)
end

-- Original source @GunsmithPartProcessor.lua, lines 297-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:GetItemIDEquippedState]
GunsmithPartProcessor.GetItemIDEquippedState = function(self, itemID, itemGUID)
  if self._bIsRange then
    return self:_InternalGetItemIDEquippedState4Range(itemID, itemGUID)
  end
  return self:_InternalGetItemIDEquippedState(itemID, itemGUID)
end

-- Original source @GunsmithPartProcessor.lua, lines 304-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalGetItemIDEquippedState]
GunsmithPartProcessor.InternalGetItemIDEquippedState = function(self, itemID, itemGUID)
  local bUnlock4Inventory = itemGUID and itemGUID ~= 0
  local bEquipped4Server, bEquipped4Local = self._param:GetIsEquippedFromSocketFlag(itemID, itemGUID)
  local equippedID4Local = self._param:GetEquippedID4Local()
  local equippedGUID4Local = self._param:GetEquippedGUID4Local()
  local bEquipped = bEquipped4Server
  local bIsSimulateState = GunsmithUIContextLogic.GetIsSimulateState()
  if not bIsSimulateState then
    return bEquipped, bEquipped4Server, bEquipped4Local
  end
  local socket = self._param:GetSocket()
  local socketFlag = GunsmithUIContextLogic.GetSocketFlagBySocket(socket)
  local bSelfSimulateState = GPModularWeaponDescLogic.IsSelfSimulateState(socketFlag)
  if not bSelfSimulateState then
    bEquipped = itemID == equippedID4Local and equippedGUID4Local == itemGUID
    return bEquipped, bEquipped4Server, bEquipped4Local
  end
  if bUnlock4Inventory then
    bEquipped = false
  else
    bEquipped = bEquipped4Local
  end
  return bEquipped, bEquipped4Server, bEquipped4Local
end

-- Original source @GunsmithPartProcessor.lua, lines 334-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalGetItemIDEquippedState4Range]
GunsmithPartProcessor.InternalGetItemIDEquippedState4Range = function(self, itemID, itemGuid)
  local equippedID4Server = self._param:GetEquippedID4Server()
  local equippedID4Local = self._param:GetEquippedID4Local()
  local bEquipped4Server = equippedID4Server == itemID
  local bEquipped4Local = equippedID4Local == itemID
  local bEquipped = bEquipped4Server
  return bEquipped, bEquipped4Server, bEquipped4Local
end

-- Original source @GunsmithPartProcessor.lua, lines 344-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:IsValidPartID4Business]
GunsmithPartProcessor.IsValidPartID4Business = function(self, itemID, bEquipped)
  if not bEquipped then
    local bIsExpired = GunsmithUIContextLogic.IsExpired4PartID(itemID)
    if bIsExpired then
      return false
    end
  end
  return true
end

-- Original source @GunsmithPartProcessor.lua, lines 357-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:GetInventoryPartItemIDList]
GunsmithPartProcessor.GetInventoryPartItemIDList = function(self)
  return nil
end

-- Original source @GunsmithPartProcessor.lua, lines 361-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ProcessesValidPartIDList]
GunsmithPartProcessor.ProcessesValidPartIDList = function(self, param)
  local socket = param:GetSocket()
  local rawList = socket:GetValidPartItemList()
  self._validList = self:GetValidListByFilter(rawList, param)
end

-- Original source @GunsmithPartProcessor.lua, lines 368-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:GetValidListByFilter]
GunsmithPartProcessor.GetValidListByFilter = function(self, rawList, param)
  local weaponID = param:GetWeaponID()
  local validList = self:_GetBaseValidPartList(rawList, weaponID)
  validList = GunsmithPartMainLogic.GetPlayerPartFilterValidList(validList, param)
  return validList
end

-- Original source @GunsmithPartProcessor.lua, lines 379-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_GetBaseValidPartList]
GunsmithPartProcessor.GetBaseValidPartList = function(self, rawList, weaponID)
  local validList = GunsmithSceneSocketLogic.GetValidListExceptVirtual(rawList)
  validList = GunsmithSceneSocketLogic.GetValidListExceptHiddenInGunsmith(validList)
  validList = self:GetValidListExceptModeLocks(validList, weaponID) or validList
  return validList
end

-- Original source @GunsmithPartProcessor.lua, lines 389-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ProcessesitemUIData4Business]
GunsmithPartProcessor.ProcessesitemUIData4Business = function(self, itemID, itemUIData)
  GunsmithPartMainLogic.SetForbidData(itemID, itemUIData)
  GunsmithPartMainLogic.SetExpiredData(itemID, itemUIData)
end

-- Original source @GunsmithPartProcessor.lua, lines 394-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:InternalPostProcessGetPartMainListUIDatas]
GunsmithPartProcessor.InternalPostProcessGetPartMainListUIDatas = function(self)
  local count = self._dataContainer:GetCount()
  if count < 1 then
    return
  end
  self:SetMissionState()
  local socket = self._param:GetSocket()
  if socket then
    local socketFlag = GunsmithUIContextLogic.GetSocketFlagBySocket(socket)
    local bIsSimulate = GPModularWeaponDescLogic.IsSimulateState(socketFlag)
    local equippedID4Local = self._param:GetEquippedID4Local()
    for i = 1, count do
      local itemUIData = self._dataContainer:Get(i)
      itemUIData:SetEquippedState(bIsSimulate, equippedID4Local)
      itemUIData:MarkFocusCacheDirty()
    end
  end
  self._dataContainer:SortFromSortID()
  local itemUIData = self._dataContainer:Get(1)
  itemUIData:SetIsFirst(true)
  self:AddTitleText()
end

-- Original source @GunsmithPartProcessor.lua, lines 424-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:SetMissionState]
GunsmithPartProcessor.SetMissionState = function(self)
  local bHasMission = self:HasMission()
  local bCanShowMission = GunsmithUIContextLogic.CanShowMission()
  local bSetMissionState = bHasMission and bCanShowMission
  if not bSetMissionState then
    return
  end
  self:InternalSetMissionState()
end

-- Original source @GunsmithPartProcessor.lua, lines 435-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:HasMission]
GunsmithPartProcessor.HasMission = function(self)
  return false
end

-- Original source @GunsmithPartProcessor.lua, lines 441-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:GetIsHiddenNode]
GunsmithPartProcessor.GetIsHiddenNode = function(self, validPartItemList, weaponID)
  local validList = self:_GetBaseValidPartList(validPartItemList, weaponID)
  return table.isempty(validList)
end

-- Original source @GunsmithPartProcessor.lua, lines 450-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:GetValidListExceptModeLocks]
GunsmithPartProcessor.GetValidListExceptModeLocks = function(self, validPartItemList, weaponID)
  return nil
end

-- Original source @GunsmithPartProcessor.lua, lines 454-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:InternalSetMissionState]
GunsmithPartProcessor.InternalSetMissionState = function(self)
  if isinvalid(self._missionRecordData) then
    return
  end
  local count = self._dataContainer:GetCount()
  if count < 1 then
    return
  end
  local socket = self._param:GetSocket()
  if isinvalid(socket) then
    return
  end
  local socketGUID = socket:GetSocketGUID()
  self._missionRecordData:SetSocketGUID(socketGUID)
  local unequippedPartItemIDList = GunsmithUIContextLogic.GetUnequippedPartItemIDList()
  if table.isempty(unequippedPartItemIDList) then
    return
  end
  for i = 1, count do
    local itemUIData = self._dataContainer:Get(i)
    local itemID = itemUIData:GetID()
    local bIsMissionNeedPart = false
    if table.contains(unequippedPartItemIDList, itemID) then
      bIsMissionNeedPart = true
    end
    itemUIData:SetIsMissionNeedPart(bIsMissionNeedPart)
  end
end

-- Original source @GunsmithPartProcessor.lua, lines 488-507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:AddTitleText]
GunsmithPartProcessor.AddTitleText = function(self)
  local count = self._dataContainer:GetCount()
  if count < 1 then
    return
  end
  local lastFlag, curFlag, text
  for i = 1, count do
    local itemUIData = self._dataContainer:Get(i)
    curFlag = itemUIData:GetFlag()
    if lastFlag == nil or lastFlag ~= curFlag then
      itemUIData:SetIsShowHeader(true)
      text = self:GetHeaderTitleText(curFlag - 1)
      itemUIData:SetHeaderText(text)
      lastFlag = curFlag
    end
  end
end

-- Original source @GunsmithPartProcessor.lua, lines 509-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:GetHeaderTitleText]
GunsmithPartProcessor.GetHeaderTitleText = function(self, flag)
  local bHasInventory = self:HasInventoryPartItemIDList()
  if bHasInventory then
    return self:_InternalGetHeaderTitleTextByInventory(flag)
  end
  return self:_InternalGetHeaderTitleText(flag)
end

-- Original source @GunsmithPartProcessor.lua, lines 518-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalGetHeaderTitleTextByInventory]
GunsmithPartProcessor.InternalGetHeaderTitleTextByInventory = function(self, flag)
  local title
  if flag == EGunsmithCommonDataFlag.OneTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithPartSOLInventoryTitleText
  elseif flag == EGunsmithCommonDataFlag.SecondTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithPartSOLShopTitleText
  end
  return title
end

-- Original source @GunsmithPartProcessor.lua, lines 528-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_InternalGetHeaderTitleText]
GunsmithPartProcessor.InternalGetHeaderTitleText = function(self, flag)
  local title
  if flag == EGunsmithCommonDataFlag.OneTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithPartMainUIUnlockTitleText
  elseif flag == EGunsmithCommonDataFlag.SecondTitle then
    title = Module.Gunsmith.Config.Loc.GunsmithPartMainUILockTitleText
  end
  return title
end

-- Original source @GunsmithPartProcessor.lua, lines 554-593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:ComputePartFocusCache]
GunsmithPartProcessor.ComputePartFocusCache = function(self, itemUIData)
  if not isvalid(itemUIData) then
    return
  end
  self:_ResetFocusCache(itemUIData)
  local equippedState = itemUIData:GetEquippedState()
  local bIsEquipped = not EGunsmithUIState.IsUnknownState(equippedState)
  local bIsForbid = itemUIData:GetIsForbid()
  local bIsForbidPart = itemUIData:GetIsForbidPart()
  if bIsForbid or bIsForbidPart then
    local content = bIsForbid and Module.Gunsmith.Config.Loc.GunsmithPartMainUIForbidEquipText or Module.Gunsmith.Config.Loc.GunsmithPartMainUIForbidPartText
    itemUIData:SetTips(true, 3, content)
  end
  if bIsEquipped then
    itemUIData:SetUnequipBtn(true)
    return
  end
  local bUnlock4Inventory = itemUIData:GetIsUnlock4Inventory()
  if not bUnlock4Inventory then
    self:_WriteUnlockedFlow(itemUIData, bIsForbid, bIsForbidPart)
    return
  end
  itemUIData:SetEquipBtn(true, not bIsForbid)
  if self:_CanSimulateOnDirectEquip() then
    itemUIData:SetSimulateBtn(true, not bIsForbid)
  end
end

-- Original source @GunsmithPartProcessor.lua, lines 596-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_WriteUnlockedFlow]
GunsmithPartProcessor.WriteUnlockedFlow = function(self, itemUIData, bIsForbid, bIsForbidPart)
  local socketFlag = GunsmithUIContextLogic.GetFocusSocketFlag()
  local bParentSimulate = GPModularWeaponDescLogic.IsParentSimulateState(socketFlag)
  local bUnlockActive = not bParentSimulate
  itemUIData:SetSimulateBtn(true, not bIsForbid)
  itemUIData:SetUnlockPanel(bUnlockActive)
  if not bUnlockActive then
    return
  end
  self:_WriteUnlockBranch(itemUIData)
  if not bIsForbid and not bIsForbidPart then
    self:_WriteUnlockTipsByMode(itemUIData)
  end
end

-- Original source @GunsmithPartProcessor.lua, lines 620-622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_ComputeUnlockBtnEnabled]
GunsmithPartProcessor.ComputeUnlockBtnEnabled = function(self, itemUIData)
  return self:IsPartUIDataEnabledBuy(itemUIData) and not itemUIData:GetIsForbid()
end

-- Original source @GunsmithPartProcessor.lua, lines 624-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_ResetFocusCache]
GunsmithPartProcessor.ResetFocusCache = function(self, itemUIData)
  itemUIData:SetEquipBtn(false, true)
  itemUIData:SetUnequipBtn(false)
  itemUIData:SetSimulateBtn(false, true)
  itemUIData:SetUnlockMPBtn(false, nil)
  itemUIData:SetPurchaseBtn(false, true, nil)
  itemUIData:SetUnlockPanel(false)
  itemUIData:SetTips(false, 0, nil)
end

-- Original source @GunsmithPartProcessor.lua, lines 641-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_WriteUnlockBranch]
GunsmithPartProcessor.WriteUnlockBranch = function(self, itemUIData)
  local bEnabledBuy = self:_ComputeUnlockBtnEnabled(itemUIData)
  local title = self:_BuildSOLPurchaseTitle(itemUIData)
  itemUIData:SetPurchaseBtn(true, bEnabledBuy, title)
end

-- Original source @GunsmithPartProcessor.lua, lines 647-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_BuildSOLPurchaseTitle]
GunsmithPartProcessor.BuildSOLPurchaseTitle = function(self, itemUIData)
  if not itemUIData:IsReceivePrice() then
    return Module.Gunsmith.Config.Loc.GunsmithPartMainUIUnReceivePrice
  end
  if itemUIData:GetStateLocked() then
    return Module.Gunsmith.Config.Loc.GunsmithPartMainUIButtonUnenabledText
  end
  return self:_FormatBuyPriceText(itemUIData)
end

-- Original source @GunsmithPartProcessor.lua, lines 657-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_FormatBuyPriceText]
GunsmithPartProcessor.FormatBuyPriceText = function(self, itemUIData)
  local price = itemUIData:GetPrice()
  local itemPriceStr = MathUtil.GetNumberFormatStr(price)
  local currencyClientType = itemUIData:GetCurrencyClientType()
  local currencyIconTxt = ECurrencyClientType2RichIconTxt[currencyClientType]
  local param = {currencyIconTxt = currencyIconTxt, priceStr = itemPriceStr}
  return StringUtil.Key2StrFormat(Module.Gunsmith.Config.Loc.GunsmithPriceText, param)
end

-- Original source @GunsmithPartProcessor.lua, lines 671-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Part.GunsmithPartProcessor][string:_WriteUnlockTipsByMode]
GunsmithPartProcessor.WriteUnlockTipsByMode = function(self, itemUIData)
end

return GunsmithPartProcessor
