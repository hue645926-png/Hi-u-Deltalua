-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData
-- Debug sources: @WeaponPresetData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponPresetData = {}

-- Original source @WeaponPresetData.lua, lines 21-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:Ctor]
WeaponPresetData.Ctor = function(self)
  self._allServerWeaponPresets = {}
  self._curPresetNames = {}
  self._curPresets = nil
  self._curPresetPropInfo = nil
  self._previewGun = nil
  self._presetRecommend = nil
  self._allPresetRecommendGun = nil
  self:AddLuaEvent(Server.WeaponAssemblyServer.Events.evtOnServerPresetGunUpdate, self.OnServerUpdatePresetData, self)
end

-- Original source @WeaponPresetData.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:Destroy]
WeaponPresetData.Destroy = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @WeaponPresetData.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:Reset]
WeaponPresetData.Reset = function(self)
  self._allServerWeaponPresets = {}
  self._curPresets = nil
  self._previewGun = nil
  self._curPresetNames = {}
  self._presetRecommend = nil
end

-- Original source @WeaponPresetData.lua, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:ResetPreviewGun]
WeaponPresetData.ResetPreviewGun = function(self)
  self._previewGun = nil
  self._curPresetPropInfo = nil
end

-- Original source @WeaponPresetData.lua, lines 49-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:OnServerUpdatePresetData]
WeaponPresetData.OnServerUpdatePresetData = function(self, protos)
  if not protos then
    return
  end
  local sceneGunPropinfo = self:GetSceneGunPropinfo()
  self._allServerWeaponPresets = {}
  for i, design in ipairs(protos) do
    local gunPropInfo = design.prop
    if not self._allServerWeaponPresets[gunPropInfo.id] then
      self._allServerWeaponPresets[gunPropInfo.id] = {}
    end
    self:ProcessSkinOnServerUpdatePresetData(gunPropInfo, sceneGunPropinfo)
    local presetGun = AssembleGunData.CreateGunFromPropInfo(gunPropInfo, design.design_name)
    presetGun.Index = i
    table.insert(self._allServerWeaponPresets[gunPropInfo.id], presetGun)
  end
  if sceneGunPropinfo ~= nil then
    self:SetCurPresets(sceneGunPropinfo.id)
  end
end

-- Original source @WeaponPresetData.lua, lines 72-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:RefreshCustomGun]
WeaponPresetData.RefreshCustomGun = function(self, gun)
  if not gun then
    return
  end
  local rec = gun.Rec
  local index = gun.Index
  if not self._allServerWeaponPresets[rec] then
    self._allServerWeaponPresets[rec] = {}
  end
  self._allServerWeaponPresets[rec][index] = gun
  self:SetCurPresets(rec)
end

-- Original source @WeaponPresetData.lua, lines 87-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:SetPreviewGun]
WeaponPresetData.SetPreviewGun = function(self, gun, callback)
  self._previewGun = gun
  self:GenPresetPropInfo()
  if not gun then
    return
  end
  AssemblySceneLogic.SetPreviewGun(gun, function()
    if callback then
      callback()
    end
  end)
end

-- Original source @WeaponPresetData.lua, lines 102-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:PresetInfoToPropInfo]
WeaponPresetData.PresetInfoToPropInfo = function(self)
  if not self._curPresetPropInfo then
    return nil
  end
end

-- Original source @WeaponPresetData.lua, lines 108-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:SetPartInfoSelected]
WeaponPresetData.SetPartInfoSelected = function(self, partInfo, bSelected)
  local function SetSelected(propInfo, bSelectd)
    propInfo.bSelected = bSelected
    
    for index, child in ipairs(propInfo.components) do
      child.prop_data.bSelected = bSelected
    end
  end

  SetSelected(partInfo, bSelected)
end

-- Original source @WeaponPresetData.lua, lines 119-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetBuyList]
WeaponPresetData.GetBuyList = function(self, propInfo)
  local bHasLockPart = false
  local buyList = {}
  local priceList = {}
  if not propInfo then
    return buyList, priceList, bHasLockPart
  end
  local totalPrice = 0

  local function AddBuyList(propInfo, list)
    if propInfo.InventoryGid == 0 then
      if propInfo.bIsLock then
        bHasLockPart = true
      end
      local BuyItem = {}
      deepcopy(BuyItem, propInfo)
      BuyItem.components = {}
      BuyItem.gid = 0
      BuyItem.slot = nil
      BuyItem.num = 1
      table.insert(buyList, {prop_info = BuyItem, merchant_id = 1})
      totalPrice = totalPrice + BuyItem.Price
    end
    for index, child in ipairs(propInfo.components) do
      AddBuyList(child.prop_data)
    end
  end

  AddBuyList(propInfo, buyList)
  return buyList, Server.ShopServer:GenTotalPricesForReq(totalPrice), bHasLockPart
end

-- Original source @WeaponPresetData.lua, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:AttachInventoryGID]
WeaponPresetData.AttachInventoryGID = function(self, propInfo)
  return WeaponPresetLogic.AttachInventoryGID(propInfo)
end

-- Original source @WeaponPresetData.lua, lines 160-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GenerateFinalPreset]
WeaponPresetData.GenerateFinalPreset = function(self)
  if not self._curPresetPropInfo then
    return nil
  end

  local function fRemoveUnSelected(propInfo)
    local index = 1
    while index <= #propInfo.components do
      local child = propInfo.components[index].prop_data
      if child.bSelected == true then
        index = index + 1
        fRemoveUnSelected(child)
      else
        local item = table.remove(propInfo.components, index)
      end
    end
  end

  local propInfo = {}
  deepcopy(propInfo, self._curPresetPropInfo)
  fRemoveUnSelected(propInfo)
  return propInfo
end

-- Original source @WeaponPresetData.lua, lines 184-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:CalPresetTotalPrice]
WeaponPresetData.CalPresetTotalPrice = function(self)
  if not self._curPresetPropInfo then
    return nil
  end
  local totalPrice = 0

  local function CalTotalPrice(propInfo)
    if propInfo.ShopItemIndex > 0 and propInfo.bSelected then
      totalPrice = totalPrice + propInfo.Price
    end
    for index, child in ipairs(propInfo.components) do
      CalTotalPrice(child.prop_data)
    end
  end

  CalTotalPrice(self._curPresetPropInfo)
  return totalPrice
end

-- Original source @WeaponPresetData.lua, lines 203-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetPartInfo]
WeaponPresetData.GetPartInfo = function(self, index)
  if not self._curPresetPropInfo then
    return nil
  end

  local function FindPartInfo(propInfo, index)
    if propInfo.PartIndex == index then
      return propInfo
    end
    local result
    for _, child in ipairs(propInfo.components) do
      result = FindPartInfo(child.prop_data, index)
      if result then
        return result
      end
    end
    return result
  end

  local findResult = FindPartInfo(self._curPresetPropInfo, index)
  return findResult
end

-- Original source @WeaponPresetData.lua, lines 231-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GenPresetPropInfo]
WeaponPresetData.GenPresetPropInfo = function(self)
  if not self._previewGun then
    self._curPresetPropInfo = nil
    return
  end
  local recId = self._previewGun.Rec
  local presetPropInfo = {}
  if self._previewGun.row then
    presetPropInfo = self._previewGun:GetPropInfo()
    presetPropInfo.InventoryGid = Module.WeaponAssembly:GetSceneViewData():GetCurGun().design.gid
  end
  if self._previewGun.design then
    deepcopy(presetPropInfo, self._previewGun.design)
    presetPropInfo.InventoryGid = Module.WeaponAssembly:GetSceneViewData():GetCurGun().design.gid
  end
  WeaponPresetLogic.GenPresetPropInfo(recId, presetPropInfo, Module.WeaponAssembly:GetSceneViewData():GetCurGun())
  self._curPresetPropInfo = presetPropInfo
end

-- Original source @WeaponPresetData.lua, lines 257-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:ProcessSkinOnServerUpdatePresetData]
WeaponPresetData.ProcessSkinOnServerUpdatePresetData = function(self, destPropinfo, srcPropinfo)
  if destPropinfo == nil or destPropinfo.weapon == nil then
    return
  end
  local skinID = 0
  if srcPropinfo ~= nil and srcPropinfo.weapon ~= nil then
    skinID = srcPropinfo.weapon.skin_id
  end
  destPropinfo.weapon.skin_id = skinID
end

-- Original source @WeaponPresetData.lua, lines 271-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:InitSystemRecommendData]
WeaponPresetData.InitSystemRecommendData = function(self)
  self._presetRecommend = {}
  self._allPresetRecommendGun = {}
  local weaponPresetRecommendTable = Facade.TableManager:GetTable("WeaponPart/WeaponPresetRecommend")
  for key, row in pairs(weaponPresetRecommendTable) do
    if not self._presetRecommend[row.RecId] then
      self._presetRecommend[row.RecId] = {}
    end
    if not self._presetRecommend[row.RecId][row.SectId] then
      self._presetRecommend[row.RecId][row.SectId] = {}
    end
    table.insert(self._presetRecommend[row.RecId][row.SectId], row)
    table.insert(self._allPresetRecommendGun, row)
  end
end

-- Original source @WeaponPresetData.lua, lines 288-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetSystemRecommendData]
WeaponPresetData.GetSystemRecommendData = function(self, recId)
  if not self._presetRecommend then
    self:InitSystemRecommendData()
  end
  if self._presetRecommend[recId] == nil then
    return {}
  end
  return table.tolist(self._presetRecommend[recId])
end

-- Original source @WeaponPresetData.lua, lines 298-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetAllGunPresetData]
WeaponPresetData.GetAllGunPresetData = function(self)
  if not self._presetRecommend then
    self:InitSystemRecommendData()
  end
  local systemRecommendGun = {}
  for key, weaponPresetRecommendRow in pairs(self._allPresetRecommendGun) do
    local presetGun = AssembleGunData.CreateGunFromPresetId(weaponPresetRecommendRow.PresetId)
    if presetGun and presetGun.Rec ~= 0 then
      table.insert(systemRecommendGun, presetGun)
    end
  end
  local playerPresetGun = {}
  for k, v in pairs(self._allServerWeaponPresets) do
    for idx, gun in pairs(v) do
      table.insert(playerPresetGun, gun)
    end
  end
  return systemRecommendGun, playerPresetGun
end

-- Original source @WeaponPresetData.lua, lines 320-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetSectName]
WeaponPresetData.GetSectName = function(self, sectId)
  if self._sectName[sectId] then
    return self._sectName[sectId]
  end
  return Module.WeaponAssembly.Config.Loc.UnKnowPlayType
end

-- Original source @WeaponPresetData.lua, lines 327-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetPresetName]
WeaponPresetData.GetPresetName = function(self, presetIndex)
  return self._curPresetNames[presetIndex]
end

-- Original source @WeaponPresetData.lua, lines 332-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetCurrentRecPreset]
WeaponPresetData.GetCurrentRecPreset = function(self)
  return self._curPresets
end

-- Original source @WeaponPresetData.lua, lines 336-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:SetCurPresets]
WeaponPresetData.SetCurPresets = function(self, recId)
  self._curPresetNames = {}
  self._curPresets = self._allServerWeaponPresets[recId]
  for i = 1, 4 do
    local preset = self._curPresets and self._curPresets[i] or nil
    local name = "空"
    if preset then
      name = tostring(preset:GetGunName())
    end
    table.insert(self._curPresetNames, tostring(name))
  end
end

-- Original source @WeaponPresetData.lua, lines 350-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetCurPresetPropInfo]
WeaponPresetData.GetCurPresetPropInfo = function(self)
  return self._curPresetPropInfo
end

-- Original source @WeaponPresetData.lua, lines 355-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.WeaponPresetData][string:GetSceneGunPropinfo]
WeaponPresetData.GetSceneGunPropinfo = function(self)
  local sceneViewData = Module.WeaponAssembly:GetSceneViewData()
  if null == sceneViewData then
    return nil
  end
  local gunData = sceneViewData:GetCurGun()
  if gunData == nil then
    return gunData
  end
  return gunData.design
end

return WeaponPresetData
