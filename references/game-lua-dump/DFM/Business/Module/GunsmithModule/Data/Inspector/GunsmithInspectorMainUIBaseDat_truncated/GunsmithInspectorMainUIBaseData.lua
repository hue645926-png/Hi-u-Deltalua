-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>
-- Debug sources: @GunsmithInspectorMainUIBaseData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithInspectorMainUIBaseDat_truncated = {}

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 17-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:Ctor]
GunsmithInspectorMainUIBaseDat_truncated.Ctor = function(self)
  self._itemUIDataContainer = ItemUIDataContainer:NewIns(GunsmithInspectorMainItemUIData)
  self._groupUIDataContainer = ItemUIDataContainer:NewIns(GunsmithInspectorMainGroupUIData)
  self._activeGroupID = nil
  self._focusUID = -1
  self._uiParam = nil
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 25-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:Destroy]
GunsmithInspectorMainUIBaseDat_truncated.Destroy = function(self)
  releaseobject(self._itemUIDataContainer)
  self._itemUIDataContainer = nil
  releaseobject(self._groupUIDataContainer)
  self._groupUIDataContainer = nil
  self._uiParam = nil
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 35-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:Reset]
GunsmithInspectorMainUIBaseDat_truncated.Reset = function(self)
  GunsmithInspectorMainLogic.OnItemBaseAlloctorReset()
  self._itemUIDataContainer:Reset()
  self._groupUIDataContainer:Reset()
  self._activeGroupID = nil
  self._focusUID = -1
  self._uiParam = nil
  self:OnReset()
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 45-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:OnReset]
GunsmithInspectorMainUIBaseDat_truncated.OnReset = function(self)
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 52-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:Build]
GunsmithInspectorMainUIBaseDat_truncated.Build = function(self, uiParam)
  self:Reset()
  self._uiParam = uiParam
  local slotGroupID = self:GetGroupIDFromUIParam()
  local slotType = self:GetSlotTypeFromUIParam()
  GunsmithUIContextLogic.BuildInspectorMainUIData(self, slotGroupID, slotType)
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 60-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:SetActiveGroupID]
GunsmithInspectorMainUIBaseDat_truncated.SetActiveGroupID = function(self, groupID, uiDataGUID, bForce)
  bForce = setdefault(bForce, false)
  if self._activeGroupID == groupID and not bForce then
    return -1
  end
  self._activeGroupID = groupID
  self:_ProcessItemUIDataHeader()
  self._focusUID = -1
  uiDataGUID = setdefault(uiDataGUID, 0)
  local index = self:_GetItemIndexFromUIDataGUID(uiDataGUID)
  local result = index
  if index == 0 then
    index = 1
  end
  self:SetFocusUIDFromIndex(index)
  return result
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 80-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:SetFocusUIDFromIndex]
GunsmithInspectorMainUIBaseDat_truncated.SetFocusUIDFromIndex = function(self, index)
  local itemUIData = self:GetItemUIDataFromIndex(index)
  local bResult = self:SetFocusUIDFromItemUIData(itemUIData)
  return bResult
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 86-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:SetFocusUIDFromItemUIData]
GunsmithInspectorMainUIBaseDat_truncated.SetFocusUIDFromItemUIData = function(self, itemUIData)
  if itemUIData == nil then
    return false
  end
  local uid = itemUIData:GetGUID()
  if self._focusUID == uid then
    return false
  end
  self._itemUIDataContainer:SetFocusFromGUID(uid)
  self._focusUID = uid
  return true
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetActiveGroupID]
GunsmithInspectorMainUIBaseDat_truncated.GetActiveGroupID = function(self)
  return self._activeGroupID
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetFocusUID]
GunsmithInspectorMainUIBaseDat_truncated.GetFocusUID = function(self)
  return self._focusUID
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 108-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetCount]
GunsmithInspectorMainUIBaseDat_truncated.GetCount = function(self)
  local bContained, groupUIData = self._groupUIDataContainer:ContainsFromGUID(self._activeGroupID)
  if not bContained then
    return 0
  end
  local count = groupUIData:GetCount()
  return count
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 117-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetItemUIDataFromIndex]
GunsmithInspectorMainUIBaseDat_truncated.GetItemUIDataFromIndex = function(self, index)
  local bContained, groupUIData = self._groupUIDataContainer:ContainsFromGUID(self._activeGroupID)
  if not bContained then
    return nil
  end
  local guid = groupUIData:GetUIDFromIndex(index)
  local itemUIData = self:_GetItemUIDataFromGUID(guid)
  return itemUIData
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 127-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetItemGroupIDFromGUID]
GunsmithInspectorMainUIBaseDat_truncated.GetItemGroupIDFromGUID = function(self, guid)
  local itemUIData = self:_GetItemUIDataFromGUID(guid)
  local bIsValid = isvalid(itemUIData)
  if not bIsValid then
    return nil
  end
  local groupID = itemUIData:GetGroupID()
  return groupID
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 137-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetFocusItemUIData]
GunsmithInspectorMainUIBaseDat_truncated.GetFocusItemUIData = function(self)
  local itemUIData = self:_GetItemUIDataFromGUID(self._focusUID)
  return itemUIData
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 142-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetFocusItemUIDataIndex]
GunsmithInspectorMainUIBaseDat_truncated.GetFocusItemUIDataIndex = function(self)
  local focusIndex = 0
  local itemUIData = self:_GetItemUIDataFromGUID(self._focusUID)
  if itemUIData == nil then
    return focusIndex
  end
  focusIndex = itemUIData:GetIndex()
  return focusIndex
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 152-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetItemUIDataGUIDFromItemID]
GunsmithInspectorMainUIBaseDat_truncated.GetItemUIDataGUIDFromItemID = function(self, inItemID)
  local count = self._itemUIDataContainer:GetCount()
  for i = 1, count do
    local itemUIData = self._itemUIDataContainer:Get(i)
    local itemID = itemUIData:GetID()
    if itemID == inItemID then
      local guid = itemUIData:GetGUID()
      return guid
    end
  end
  return 0
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 165-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetUIParam]
GunsmithInspectorMainUIBaseDat_truncated.GetUIParam = function(self)
  return self._uiParam
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:SetUIParam]
GunsmithInspectorMainUIBaseDat_truncated.SetUIParam = function(self, uiParam)
  self._uiParam = uiParam
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 173-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetGroupIDFromUIParam]
GunsmithInspectorMainUIBaseDat_truncated.GetGroupIDFromUIParam = function(self)
  local bIsValid = isvalid(self._uiParam)
  if not bIsValid then
    return ESlotGroup.Player
  end
  return self._uiParam:GetGroupID()
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 181-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetSlotTypeFromUIParam]
GunsmithInspectorMainUIBaseDat_truncated.GetSlotTypeFromUIParam = function(self)
  local bIsValid = isvalid(self._uiParam)
  if not bIsValid then
    return nil
  end
  return self._uiParam:GetSlotType()
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 192-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_AddGroupUIData]
GunsmithInspectorMainUIBaseDat_truncated.AddGroupUIData = function(self, groupID)
  local groupUIData = self._groupUIDataContainer:Add()
  groupUIData:SetGUID(groupID)
  return groupUIData
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 198-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_AddItemUIData]
GunsmithInspectorMainUIBaseDat_truncated.AddItemUIData = function(self, itemBase)
  if itemBase == nil then
    return nil
  end
  local itemUIData = self._itemUIDataContainer:Add()
  itemUIData:SetItemBase(itemBase)
  local itemID = itemUIData:GetID()
  local bFake = itemBase.gid == 0
  local guid = bFake and itemID or itemBase.gid
  itemUIData:SetGUID(guid)
  local missionID = GunsmithUIContextLogic.GetMissionID()
  local bMark = Module.Quest:GetRelatedSubmitQuestInfoByMissionIDAndWeaponID(missionID, itemID)
  itemUIData:SetMark4Mission(bMark)
  return itemUIData
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_GetGroupUIDataCount]
GunsmithInspectorMainUIBaseDat_truncated.GetGroupUIDataCount = function(self)
  return self._groupUIDataContainer:GetCount()
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 222-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_GetGroupIDByGroupIndex]
GunsmithInspectorMainUIBaseDat_truncated.GetGroupIDByGroupIndex = function(self, index)
  local groupUIData = self._groupUIDataContainer:Get(index)
  if groupUIData == nil then
    return nil
  end
  return groupUIData:GetGUID()
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 230-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:FinalizeItemData]
GunsmithInspectorMainUIBaseDat_truncated.FinalizeItemData = function(self)
  self._itemUIDataContainer:SortFromSortID()
  self:_BuildItemUIData2GroupUIData()
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 238-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_BuildItemUIData2GroupUIData]
GunsmithInspectorMainUIBaseDat_truncated.BuildItemUIData2GroupUIData = function(self)
  local count = self._itemUIDataContainer:GetCount()
  for i = 1, count do
    local itemUIData = self._itemUIDataContainer:Get(i)
    local itemID = itemUIData:GetID()
    local guid = itemUIData:GetGUID()
    self:_AddItemUIData2GroupUIData(itemID, guid)
  end
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 248-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_AddItemUIData2GroupUIData]
GunsmithInspectorMainUIBaseDat_truncated.AddItemUIData2GroupUIData = function(self, itemID, itemUIDataGUID)
  local groupID = ItemHelperTool.GetSubTypeById(itemID)
  local bContained, groupUIData = self._groupUIDataContainer:ContainsFromGUID(groupID)
  if bContained then
    groupUIData:Add(itemUIDataGUID)
  end
  local defaultGroupID = ItemConfig.EWeaponItemType.Unknown
  if groupID == defaultGroupID then
    return
  end
  local bDefaultContained, defaultGroupUIData = self._groupUIDataContainer:ContainsFromGUID(defaultGroupID)
  if not bDefaultContained then
    return
  end
  defaultGroupUIData:Add(itemUIDataGUID)
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 267-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_ProcessItemUIDataHeader]
GunsmithInspectorMainUIBaseDat_truncated.ProcessItemUIDataHeader = function(self)
  local count = self._itemUIDataContainer:GetCount()
  for i = 1, count do
    local itemUIData = self._itemUIDataContainer:Get(i)
    itemUIData:SetDataFlag(EGunsmithCommonDataFlag.Default)
  end
  local bContained, groupUIData = self._groupUIDataContainer:ContainsFromGUID(self._activeGroupID)
  if not bContained then
    return
  end
  local bInventory = false
  local bPurchase = false
  local groupDataCount = groupUIData:GetCount()
  for i = 1, groupDataCount do
    local guid = groupUIData:GetUIDFromIndex(i)
    local itemUIData = self:_GetItemUIDataFromGUID(guid)
    bInventory, bPurchase = self:_ProcessItemUIDataHeader4FromItemUIData(itemUIData, bInventory, bPurchase)
    itemUIData:SetIndex(i)
  end
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 291-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_ProcessItemUIDataHeader4FromItemUIData]
GunsmithInspectorMainUIBaseDat_truncated.ProcessItemUIDataHeader4FromItemUIData = function(self, itemUIData, inbInventory, inbPurchase)
  if itemUIData == nil then
    return inbInventory, inbPurchase
  end
  local bIsFirst = not inbInventory and not inbPurchase
  itemUIData:SetIsFirst(bIsFirst)
  local bInventory = itemUIData:GetUnlock4Inventory()
  if bInventory then
    if not inbInventory then
      itemUIData:SetDataFlag(EGunsmithCommonDataFlag.OneTitle)
      return true, inbPurchase
    end
    itemUIData:SetDataFlag(EGunsmithCommonDataFlag.OneEntity)
    return inbInventory, inbPurchase
  end
  if not inbPurchase then
    itemUIData:SetDataFlag(EGunsmithCommonDataFlag.SecondTitle)
    return inbInventory, true
  end
  itemUIData:SetDataFlag(EGunsmithCommonDataFlag.SecondEntity)
  return inbInventory, inbPurchase
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 319-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_GetItemUIDataFromGUID]
GunsmithInspectorMainUIBaseDat_truncated.GetItemUIDataFromGUID = function(self, guid)
  local bContained, itemUIData = self._itemUIDataContainer:ContainsFromGUID(guid)
  return itemUIData
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 324-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_GetItemIndexFromUIDataGUID]
GunsmithInspectorMainUIBaseDat_truncated.GetItemIndexFromUIDataGUID = function(self, uiDataGUID)
  local bContained, itemUIData = self._itemUIDataContainer:ContainsFromGUID(uiDataGUID)
  if not bContained then
    return 0
  end
  local index = itemUIData:GetIndex()
  return index
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 334-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_IsGroupContainsID]
GunsmithInspectorMainUIBaseDat_truncated.IsGroupContainsID = function(self, groupUIData, itemID)
  if groupUIData == nil then
    return
  end
  local count = groupUIData:GetCount()
  for i = 1, count do
    local guid = groupUIData:GetUIDFromIndex(i)
    local itemUIData = self:_GetItemUIDataFromGUID(guid)
    local itemUIDataID = itemUIData == nil and 0 or itemUIData:GetID()
    if itemUIDataID == itemID then
      return true
    end
  end
  return false
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 352-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:_IsGroupContainsIDAndGetItem]
GunsmithInspectorMainUIBaseDat_truncated.IsGroupContainsIDAndGetItem = function(self, groupUIData, itemID)
  if groupUIData == nil then
    return false, nil
  end
  local count = groupUIData:GetCount()
  for i = 1, count do
    local guid = groupUIData:GetUIDFromIndex(i)
    local itemUIData = self:_GetItemUIDataFromGUID(guid)
    local itemUIDataID = itemUIData == nil and 0 or itemUIData:GetID()
    if itemUIDataID == itemID then
      return true, itemUIData
    end
  end
  return false, nil
end

-- Original source @GunsmithInspectorMainUIBaseData.lua, lines 370-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Data.Inspector.GunsmithInspectorMainUIBaseDat<truncated>][string:GetItemUIDataByItemId]
GunsmithInspectorMainUIBaseDat_truncated.GetItemUIDataByItemId = function(self, itemId)
  local bContained, groupUIData = self._groupUIDataContainer:ContainsFromGUID(self._activeGroupID)
  if not bContained then
    return nil
  end
  local result, data = self:_IsGroupContainsIDAndGetItem(groupUIData, itemId)
  return data
end

return GunsmithInspectorMainUIBaseDat_truncated
