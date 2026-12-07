-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InventoryServer
-- Debug sources: @InventoryServer_SkinLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryServer = {}

-- Original source @InventoryServer_SkinLogic.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:Destory]
InventoryServer.Destory = function(self)
  releaseobject(self._CSQueue)
  self._CSQueue = nil
end

-- Original source @InventoryServer_SkinLogic.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OnProcessServerDependsDataReady]
InventoryServer.OnProcessServerDependsDataReady = function(self)
  logwarning("InventoryServer:OnProcessServerDependsDataReady, InventoryServerSkinCSQueue completed.")
  self:OverrideItemBaseSkinInfosFromDependsServer()
  Server.SettlementServer.Events.evtInventoryCollectionFetchFinished:Invoke()
  Server.InventoryServer.Events.evtInventoryFetchFinished:Invoke()
end

-- Original source @InventoryServer_SkinLogic.lua, lines 44-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessSkinDependsCSReq]
InventoryServer.ProcessSkinDependsCSReq = function(self, id)
  if self._CSQueue == nil then
    return
  end
  self._CSQueue:Req(id)
end

-- Original source @InventoryServer_SkinLogic.lua, lines 51-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:ProcessSkinDependsCSRes]
InventoryServer.ProcessSkinDependsCSRes = function(self, id)
  if self._CSQueue == nil then
    return
  end
  self._CSQueue:Res(id)
end

-- Original source @InventoryServer_SkinLogic.lua, lines 58-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverrideItemBaseSkinInfosFromDependsServer]
InventoryServer.OverrideItemBaseSkinInfosFromDependsServer = function(self)
  for _, group in pairs(self._allRecParts) do
    for _, item in pairs(group) do
      self:OverrideItemBaseSkinInfos(item)
    end
  end
end

-- Original source @InventoryServer_SkinLogic.lua, lines 66-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverrideItemBaseSkinInfosChecked]
InventoryServer.OverrideItemBaseSkinInfosChecked = function(self, itemBase)
  if itemBase == nil then
    return false
  end
  local bWeapon = itemBase:IsWeaponFromItemType()
  if not bWeapon then
    return false
  end
  local bOverrided = self:OverrideItemBaseSkinInfos(itemBase)
  return bOverrided
end

-- Original source @InventoryServer_SkinLogic.lua, lines 80-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverridePropInfoSkinInfosChecked]
InventoryServer.OverridePropInfoSkinInfosChecked = function(self, propInfo)
  if propInfo == nil then
    return false
  end
  local itemMainType = ItemHelperTool.GetMainTypeById(propInfo.id)
  if itemMainType ~= EItemType.Receiver then
    return false
  end
  local bOverrided = self:OverridePropInfoSkinInfos(propInfo)
  return bOverrided
end

-- Original source @InventoryServer_SkinLogic.lua, lines 94-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverrideItemBaseSkinInfos]
InventoryServer.OverrideItemBaseSkinInfos = function(self, itemBase)
  if itemBase == nil then
    return false
  end
  local propInfo = itemBase:GetRawPropInfo()
  local bOverrided = self:OverridePropInfoSkinInfos(propInfo)
  if bOverrided then
    itemBase:SetModularDescDirty(true)
  end
  return bOverrided
end

-- Original source @InventoryServer_SkinLogic.lua, lines 107-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverridePropInfoSkinInfos]
InventoryServer.OverridePropInfoSkinInfos = function(self, propinfo)
  if propinfo == nil then
    return false
  end
  local bOverridedGunsmith = self:OverrideSkinInfoFromGunsmithServer(propinfo)
  local bOverridedCollection = self:OverrideMysticalSkinInfoFromCollectionServer(propinfo)
  local bOverrideMysticalPendant = self:OverrideWeaponMysticalPendantFromCollectionServer(propinfo)
  local bOverrided = bOverridedGunsmith or bOverridedCollection or bOverrideMysticalPendant
  return bOverrided
end

-- Original source @InventoryServer_SkinLogic.lua, lines 121-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverrideSkinInfoFromGunsmithServer]
InventoryServer.OverrideSkinInfoFromGunsmithServer = function(self, propInfo)
  if propInfo == nil then
    return false
  end
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(propInfo)
  local skinInfo = Server.GunsmithServer:GetDataStore():GetSkinInfo(skinID)
  local bOverrided = self:OverrideSkinInfo2PropInfo(propInfo, skinInfo)
  return bOverrided
end

-- Original source @InventoryServer_SkinLogic.lua, lines 134-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverrideSkinInfo2PropInfo]
InventoryServer.OverrideSkinInfo2PropInfo = function(self, propInfo, skinInfo)
  if propInfo == nil then
    return false
  end
  local itemBaseSkinInfo = ItemBase.GetWeaponSkinInfoFromPropInfo(propInfo)
  if WeaponAssemblyTool.ComparePBWeaponSkinInfo(itemBaseSkinInfo, skinInfo) then
    return false
  end
  ItemBase.SetWeaponSkinInfo2PropInfo(propInfo, skinInfo)
  return true
end

-- Original source @InventoryServer_SkinLogic.lua, lines 150-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverrideMysticalSkinInfoFromCollectionServer]
InventoryServer.OverrideMysticalSkinInfoFromCollectionServer = function(self, propInfo)
  if propInfo == nil then
    return false
  end
  local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(propInfo)
  local skinGUID = ItemBase.GetWeaponSkinGUIDFromPropInfo(propInfo)
  local skinItemPropInfo = Server.CollectionServer:GetCollectionPropById(skinID, skinGUID)
  local mysticalSkinInfo
  if skinItemPropInfo ~= nil then
    mysticalSkinInfo = ItemBase.GetWeaponMysticalSkinInfoFromPropInfo(skinItemPropInfo)
  end
  local bOverrided = self:OverrideMysticalSkinInfo2PropInfo(propInfo, mysticalSkinInfo)
  return bOverrided
end

-- Original source @InventoryServer_SkinLogic.lua, lines 168-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverrideMysticalSkinInfo2PropInfo]
InventoryServer.OverrideMysticalSkinInfo2PropInfo = function(self, propInfo, mysticalSkinInfo)
  if propInfo == nil then
    return false
  end
  ItemBase.SetWeaponMysticalSkinInfo2PropInfo(propInfo, mysticalSkinInfo)
  return true
end

-- Original source @InventoryServer_SkinLogic.lua, lines 181-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:OverrideWeaponMysticalPendantFromCollectionServer]
InventoryServer.OverrideWeaponMysticalPendantFromCollectionServer = function(self, propInfo)
  if propInfo == nil then
    return
  end
  local id = ItemBase.GetWeaponPendantIDFromPropInfo(propInfo)
  local guid = ItemBase.GetWeaponPendantGUIDFromPropInfo(propInfo)
  local pendantInfo = Server.CollectionServer:GetCollectionPropById(id, guid)
  local mystical_pendant_data = isvalid(pendantInfo) and pendantInfo.mystical_pendant_data or nil
  if mystical_pendant_data then
    ItemBase.SetWeaponMysticalPendantInfo2PropInfo(propInfo, mystical_pendant_data)
    return true
  end
  return false
end

-- Original source @InventoryServer_SkinLogic.lua, lines 196-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DebugInventorySkinInfo]
InventoryServer.DebugInventorySkinInfo = function(self)
  for key, group in pairs(self._allRecParts) do
    for _, item in pairs(group) do
      self:DebugInventorySkinInfoFromItem(key, item)
    end
  end
end

-- Original source @InventoryServer_SkinLogic.lua, lines 204-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DebugMysticalSkinInfo]
InventoryServer.DebugMysticalSkinInfo = function(self, skinID, skinGUID)
  local skinItemPropInfo = Server.CollectionServer:GetCollectionPropById(skinID, skinGUID)
  local mysticalSkinInfo
  if skinItemPropInfo ~= nil then
    mysticalSkinInfo = ItemBase.GetWeaponMysticalSkinInfoFromPropInfo(skinItemPropInfo)
  end
  if mysticalSkinInfo == nil then
    logerror("[InventoryServer:DebugMysticalSkinInfo] MysticalSkinInfo is nil ", skinID, skinGUID)
    return
  end
  local id = 0
  local seed = 0
  if mysticalSkinInfo.appearance ~= nil then
    id = setdefault(mysticalSkinInfo.appearance.id, 0)
    seed = setdefault(mysticalSkinInfo.appearance.seed, 0)
  end
  logerror("[InventoryServer:DebugMysticalSkinInfo] ", skinID, skinGUID, id, seed, mysticalSkinInfo.wear, mysticalSkinInfo.rarity, mysticalSkinInfo.color, mysticalSkinInfo.material, mysticalSkinInfo.unique_no, mysticalSkinInfo.kill_cnter, mysticalSkinInfo.custom_name)
end

-- Original source @InventoryServer_SkinLogic.lua, lines 236-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DebugMysticalPendantInfo]
InventoryServer.DebugMysticalPendantInfo = function(self, id, guid)
  local propInfo = Server.CollectionServer:GetCollectionPropById(id, guid)
  local mysticalPendantInfo
  if propInfo ~= nil then
    mysticalPendantInfo = ItemBase.GetWeaponMysticalSkinInfoFromPropInfo(propInfo)
  end
  if mysticalPendantInfo == nil then
    logerror("[InventoryServer:DebugMysticalPendantInfo] MysticalPendantInfo is nil ", id, guid)
    return
  end
  local mysticalID = 0
  local mysticalSeed = 0
  if mysticalPendantInfo.appearance ~= nil then
    mysticalID = setdefault(mysticalPendantInfo.appearance.id, 0)
    mysticalSeed = setdefault(mysticalPendantInfo.appearance.seed, 0)
  end
  logerror("[InventoryServer:DebugMysticalPendantInfo] ", id, guid, mysticalID, mysticalSeed)
end

-- Original source @InventoryServer_SkinLogic.lua, lines 261-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DebugInventorySkinInfoFromItem]
InventoryServer.DebugInventorySkinInfoFromItem = function(self, group, item)
  local mysticalSkinInfo = item:Get_PropInfo_Weapon_MysticalSkinInfo()
  if mysticalSkinInfo == nil then
    logerror("[InventoryServer:DebugInventorySkinInfoFromItem] mysticalSkinInfo is nil ", group, item.id, item.gid)
    return
  end
  local id = 0
  local seed = 0
  if mysticalSkinInfo.appearance ~= nil then
    id = setdefault(mysticalSkinInfo.appearance.id, 0)
    seed = setdefault(mysticalSkinInfo.appearance.seed, 0)
  end
  local skinID = item:Get_PropInfo_Weapon_SkinID()
  local skinGUID = item:Get_PropInfo_Weapon_SkinGUID()
  logerror("[InventoryServer:DebugInventorySkinInfoFromItem] ", group, item.id, item.gid, skinID, skinGUID, id, seed, mysticalSkinInfo.wear, mysticalSkinInfo.rarity, mysticalSkinInfo.color, mysticalSkinInfo.material, mysticalSkinInfo.unique_no, mysticalSkinInfo.kill_cnter, mysticalSkinInfo.custom_name)
end

-- Original source @InventoryServer_SkinLogic.lua, lines 295-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InventoryServer][string:DebugInventoryMysticalPendantInfoFromItem]
InventoryServer.DebugInventoryMysticalPendantInfoFromItem = function(self, group, item)
  local mysticalPendantInfo = item:Get_PropInfo_Weapon_MysticalPendantInfo()
  if mysticalPendantInfo == nil then
    logerror("[InventoryServer:DebugInventoryMysticalPendantInfoFromItem] mysticalPendantInfo is nil ", group, item.id, item.gid)
    return
  end
  local id = item:Get_PropInfo_Weapon_PendantID()
  local guid = item:Get_PropInfo_Weapon_PendantGUID()
  local mysticalID = 0
  local mysticalSeed = 0
  if mysticalPendantInfo.appearance ~= nil then
    mysticalID = setdefault(mysticalPendantInfo.appearance.id, 0)
    mysticalSeed = setdefault(mysticalPendantInfo.appearance.seed, 0)
  end
  logerror("[InventoryServer:DebugInventoryMysticalPendantInfoFromItem] ", group, id, guid, mysticalID, mysticalSeed)
end

return InventoryServer
