-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule
-- Debug sources: @WeaponAssemblyModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponAssemblyModule = {}

-- Original source @WeaponAssemblyModule.lua, lines 32-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:Ctor]
WeaponAssemblyModule.Ctor = function(self)
end

-- Original source @WeaponAssemblyModule.lua, lines 40-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:OnGameFlowChangeLeave]
WeaponAssemblyModule.OnGameFlowChangeLeave = function(self, gameFlowType)
end

-- Original source @WeaponAssemblyModule.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:OnLoadingLogin2Frontend]
WeaponAssemblyModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  WeaponAssemblyLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @WeaponAssemblyModule.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:OnLoadingGame2Frontend]
WeaponAssemblyModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  WeaponAssemblyLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @WeaponAssemblyModule.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:OnLoadingFrontend2Game]
WeaponAssemblyModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  WeaponAssemblyLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @WeaponAssemblyModule.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:ForceEnter]
WeaponAssemblyModule.ForceEnter = function(self)
  WeaponAssemblyLogic.ForceEnter()
end

-- Original source @WeaponAssemblyModule.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:EnterWeaponAssembly]
WeaponAssemblyModule.EnterWeaponAssembly = function(self)
  WeaponAssemblyLogic.EnterWeaponAssembly()
end

-- Original source @WeaponAssemblyModule.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:EnterAssembly]
WeaponAssemblyModule.EnterAssembly = function(self, weaponItemBase, bagId)
  WeaponAssemblyLogic.EnterAssembly(weaponItemBase, bagId)
end

-- Original source @WeaponAssemblyModule.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:_ExitAssembly]
WeaponAssemblyModule.ExitAssembly = function(self)
  WeaponAssemblyLogic._ExitAssembly()
end

-- Original source @WeaponAssemblyModule.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:GetAllPresetGuns]
WeaponAssemblyModule.GetAllPresetGuns = function(self)
  local presetData = self:GetWeaponPresetData()
  return presetData:GetAllGunPresetData()
end

-- Original source @WeaponAssemblyModule.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:GetOrBuyPresetGun]
WeaponAssemblyModule.GetOrBuyPresetGun = function(self, assembleGun, fCallback)
  local presetPropInfo = WeaponPresetLogic.GenPresetPropInfo(assembleGun.Rec, assembleGun:GetPropInfo())
  WeaponPresetLogic.GetOrBuyPresetGun(presetPropInfo, fCallback)
end

-- Original source @WeaponAssemblyModule.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:GenPresetGunShopItemBuyInfoList]
WeaponAssemblyModule.GenPresetGunShopItemBuyInfoList = function(self, assembleGun)
  return WeaponPresetLogic.GenShopItemBuyInfoListByGun(assembleGun)
end

-- Original source @WeaponAssemblyModule.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:GetDisplayBoradData]
WeaponAssemblyModule.GetDisplayBoradData = function(self)
  return self.Field._displayBoardData
end

-- Original source @WeaponAssemblyModule.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:GetWeaponPresetData]
WeaponAssemblyModule.GetWeaponPresetData = function(self)
  return self.Field._weaponPresetData
end

-- Original source @WeaponAssemblyModule.lua, lines 110-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:GetWeaponSkinMainUIData]
WeaponAssemblyModule.GetWeaponSkinMainUIData = function(self)
  return self.Field._weaponSkinMainUIData
end

-- Original source @WeaponAssemblyModule.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:SetWeaponSkinMainUIData]
WeaponAssemblyModule.SetWeaponSkinMainUIData = function(self, data)
  self.Field._weaponSkinMainUIData = data
end

-- Original source @WeaponAssemblyModule.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:GetSceneViewData]
WeaponAssemblyModule.GetSceneViewData = function(self)
  return self.Field._assemblerSceneViewData
end

-- Original source @WeaponAssemblyModule.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:GetUIContext]
WeaponAssemblyModule.GetUIContext = function(self)
  return self.Field:GetUIContext()
end

-- Original source @WeaponAssemblyModule.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:Desc_To_PropInfo]
WeaponAssemblyModule.Desc_To_PropInfo = function(self, modularDesc)
  return WeaponAssemblyTool.Desc_To_PropInfo(modularDesc)
end

-- Original source @WeaponAssemblyModule.lua, lines 136-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.WeaponAssemblyModule][string:Jump]
WeaponAssemblyModule.Jump = function(self)
  local openUINavIdList = {}
  self:EnterWeaponAssembly()
  table.insert(openUINavIdList, UIName2ID.AssemblerSelectMainView)
  return openUINavIdList
end

return WeaponAssemblyModule
