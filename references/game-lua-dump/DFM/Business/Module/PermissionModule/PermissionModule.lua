-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PermissionModule.PermissionModule
-- Debug sources: @PermissionModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PermissionModule = {}

-- Original source @PermissionModule.lua, lines 12-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:Ctor]
PermissionModule.Ctor = function(self)
end

-- Original source @PermissionModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:OnInitModule]
PermissionModule.OnInitModule = function(self)
  PermissionLogic.OnInitModule()
end

-- Original source @PermissionModule.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:OnDestroyModule]
PermissionModule.OnDestroyModule = function(self)
  PermissionLogic.OnDestroyModule()
  PermissionLogic.CloseMainPanelProcess()
  self:RemoveAllLuaEvent()
end

-- Original source @PermissionModule.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:OnGameFlowChangeLeave]
PermissionModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @PermissionModule.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:OnLoadingLogin2Frontend]
PermissionModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @PermissionModule.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:IfPermissionGranted]
PermissionModule.IfPermissionGranted = function(self, permission)
  return PermissionLogic.IfPermissionGranted(permission)
end

-- Original source @PermissionModule.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:AsyncRequestPermissions]
PermissionModule.AsyncRequestPermissions = function(self, permission, callBackFunction)
  PermissionLogic.AsyncRequestPermissions(permission, callBackFunction)
end

-- Original source @PermissionModule.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:IsFirstTimeRequest]
PermissionModule.IsFirstTimeRequest = function(self, permission)
  return PermissionLogic.IsFirstTimeRequest(permission)
end

-- Original source @PermissionModule.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:ShowPermissionSetting]
PermissionModule.ShowPermissionSetting = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.PermissionSetting, nil, nil)
end

-- Original source @PermissionModule.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionModule][string:GetPermissionJumpSettingDisplayText]
PermissionModule.GetPermissionJumpSettingDisplayText = function(self, permission)
  return Module.Permission.Field:GetPermissionJumpSettingDisplayText(permission)
end

return PermissionModule
