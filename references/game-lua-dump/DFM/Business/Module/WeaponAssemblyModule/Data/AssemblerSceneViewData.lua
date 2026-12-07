-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData
-- Debug sources: @AssemblerSceneViewData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblerSceneViewData = {}

-- Original source @AssemblerSceneViewData.lua, lines 11-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:Ctor]
AssemblerSceneViewData.Ctor = function(self)
  self._gunsmithWPActor = nil
  self._gunsmithCameraActor = nil
  self._curCameraPoint = 0
  self._bPreviewSocket = false
  self._curGun = nil
  self._curGunSocketList = {}
  self._lastOutlinePartIndex = -1
  self._inventoryGunList = {}
  self._sortedRecList = {}
  self._bFromeInventory = false
  self._previewGun = nil
  self._partChangeCacheData = {curSelectSocketInfo = nil}
end

-- Original source @AssemblerSceneViewData.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:InitSceneActor]
AssemblerSceneViewData.InitSceneActor = function(self, weaponActor, cameraCtrlActor)
  self._gunsmithWPActor = weaponActor
  self._gunsmithCameraActor = cameraCtrlActor
end

-- Original source @AssemblerSceneViewData.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetSceneWeaponActor]
AssemblerSceneViewData.GetSceneWeaponActor = function(self)
  return self._gunsmithWPActor
end

-- Original source @AssemblerSceneViewData.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetCameraCtrlActor]
AssemblerSceneViewData.GetCameraCtrlActor = function(self)
  return self._gunsmithCameraActor
end

-- Original source @AssemblerSceneViewData.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetCurGun]
AssemblerSceneViewData.GetCurGun = function(self)
  return self._curGun
end

-- Original source @AssemblerSceneViewData.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetCurGun]
AssemblerSceneViewData.SetCurGun = function(self, gun)
  self._curGun = gun
end

-- Original source @AssemblerSceneViewData.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetCurCameraPoint]
AssemblerSceneViewData.GetCurCameraPoint = function(self)
  return self._curCameraPoint
end

-- Original source @AssemblerSceneViewData.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetCurCameraPoint]
AssemblerSceneViewData.SetCurCameraPoint = function(self, point)
  self._curCameraPoint = point
end

-- Original source @AssemblerSceneViewData.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetCurGunSocketList]
AssemblerSceneViewData.GetCurGunSocketList = function(self)
  return self._curGunSocketList
end

-- Original source @AssemblerSceneViewData.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetCurGunSocketList]
AssemblerSceneViewData.SetCurGunSocketList = function(self, socketList)
  self._curGunSocketList = socketList
end

-- Original source @AssemblerSceneViewData.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetLastOutlineIndex]
AssemblerSceneViewData.SetLastOutlineIndex = function(self, index)
  self._lastOutlinePartIndex = index
end

-- Original source @AssemblerSceneViewData.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetLastOutlineIndex]
AssemblerSceneViewData.GetLastOutlineIndex = function(self)
  return self._lastOutlinePartIndex
end

-- Original source @AssemblerSceneViewData.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetInventoryGunList]
AssemblerSceneViewData.SetInventoryGunList = function(self, inventoryGunList)
  self._inventoryGunList = inventoryGunList
end

-- Original source @AssemblerSceneViewData.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetInventoryGunList]
AssemblerSceneViewData.GetInventoryGunList = function(self)
  return self._inventoryGunList
end

-- Original source @AssemblerSceneViewData.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetSortInventoryRecList]
AssemblerSceneViewData.SetSortInventoryRecList = function(self, list)
  self._sortedRecList = list
end

-- Original source @AssemblerSceneViewData.lua, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetSortInventoryRecList]
AssemblerSceneViewData.GetSortInventoryRecList = function(self)
  return self._sortedRecList
end

-- Original source @AssemblerSceneViewData.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetIsFromInventory]
AssemblerSceneViewData.SetIsFromInventory = function(self, bFromeInventory)
  self._bFromeInventory = bFromeInventory
end

-- Original source @AssemblerSceneViewData.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetIsFromInventory]
AssemblerSceneViewData.GetIsFromInventory = function(self)
  return self._bFromeInventory
end

-- Original source @AssemblerSceneViewData.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetPreviewGun]
AssemblerSceneViewData.SetPreviewGun = function(self, gun)
  self._previewGun = gun
end

-- Original source @AssemblerSceneViewData.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetPreviewGun]
AssemblerSceneViewData.GetPreviewGun = function(self)
  return self._previewGun
end

-- Original source @AssemblerSceneViewData.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetIsPreviewSocket]
AssemblerSceneViewData.SetIsPreviewSocket = function(self, bPreview)
  self._bPreviewSocket = bPreview
end

-- Original source @AssemblerSceneViewData.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetIsPreviewSocket]
AssemblerSceneViewData.GetIsPreviewSocket = function(self)
  return self._bPreviewSocket
end

-- Original source @AssemblerSceneViewData.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetPartChangeCacheData]
AssemblerSceneViewData.GetPartChangeCacheData = function(self)
  return self._partChangeCacheData
end

-- Original source @AssemblerSceneViewData.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:GetPartChangeCacheDataSocket]
AssemblerSceneViewData.GetPartChangeCacheDataSocket = function(self)
  return self._partChangeCacheData.curSelectSocketInfo
end

-- Original source @AssemblerSceneViewData.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.AssemblerSceneViewData][string:SetPartChangeCacheDataSocket]
AssemblerSceneViewData.SetPartChangeCacheDataSocket = function(self, socketInfo)
  self._partChangeCacheData.curSelectSocketInfo = socketInfo
end

return AssemblerSceneViewData
