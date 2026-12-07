-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PermissionModule.PermissionField
-- Debug sources: @PermissionField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PermissionField = {}

-- Original source @PermissionField.lua, lines 28-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:Ctor]
PermissionField.Ctor = function(self)
  self._permissionMgr = nil
  self.DFPermissionType = import("EDFPermissionType")
  self.PermissionPlatformType = import("EPermissionPlatformType")
  self._permissionConfig = Facade.TableManager:GetTable("DFPermissionConfig")
  self.DFPermissionShowType = import("EDFPermissionShowType")
  self._asyncRequestIndex = 0
  self._isRequestingPermission = false
  self._asyncRequestPermissionData = {}
  self._timerHandle = nil
end

-- Original source @PermissionField.lua, lines 44-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetPermissionConfig]
PermissionField.GetPermissionConfig = function(self, permission)
  if self._permissionConfig then
    local Name = IDFPermissionMgr.GetDFPermissionTypeName(permission)
    return self._permissionConfig[Name:sub(20)]
  end
  return nil
end

-- Original source @PermissionField.lua, lines 55-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetPermissionDisplayText]
PermissionField.GetPermissionDisplayText = function(self, permission)
  local Row = self:GetPermissionConfig(permission)
  if Row then
    return Row.DescribeText
  end
  return ""
end

-- Original source @PermissionField.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetPermissionTitleText]
PermissionField.GetPermissionTitleText = function(self, permission)
  local Row = self:GetPermissionConfig(permission)
  if Row then
    return Row.TitleText
  end
  return ""
end

-- Original source @PermissionField.lua, lines 77-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetPermissionJumpSettingDisplayText]
PermissionField.GetPermissionJumpSettingDisplayText = function(self, permission)
  local Row = self:GetPermissionConfig(permission)
  if Row then
    return Row.JumpSettingDescribeText
  end
  return ""
end

-- Original source @PermissionField.lua, lines 88-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetPermissionDetailText]
PermissionField.GetPermissionDetailText = function(self, permission)
  local Row = self:GetPermissionConfig(permission)
  if Row then
    return Row.PermissionDetailText
  end
  return ""
end

-- Original source @PermissionField.lua, lines 99-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetPermissionDisplayType]
PermissionField.GetPermissionDisplayType = function(self, permission)
  local Row = self:GetPermissionConfig(permission)
  if Row then
    return Row.ShowType
  end
  return self.DFPermissionShowType and self.DFPermissionShowType.Director or 0
end

-- Original source @PermissionField.lua, lines 110-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetPermissionSupportPlatforms]
PermissionField.GetPermissionSupportPlatforms = function(self, permission)
  local Row = self:GetPermissionConfig(permission)
  if Row then
    return Row.SupportPlatform
  end
  return ""
end

-- Original source @PermissionField.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:SetIsPermissionVar]
PermissionField.SetIsPermissionVar = function(self, bPermissionVar)
end

-- Original source @PermissionField.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetIsPermissionVar]
PermissionField.GetIsPermissionVar = function(self)
end

-- Original source @PermissionField.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:SetMainPanel]
PermissionField.SetMainPanel = function(self, mainPanel)
  self._mainPanel = mainPanel
end

-- Original source @PermissionField.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:GetMainPanel]
PermissionField.GetMainPanel = function(self)
  return self._mainPanel
end

-- Original source @PermissionField.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:OnDestroyField]
PermissionField.OnDestroyField = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @PermissionField.lua, lines 158-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.PermissionField][string:OnPermissionRequestCallback]
PermissionField.OnPermissionRequestCallback = function(self, requestIndex, isGranted)
  loginfo(string.format("Request permission callback requestIndex:%d, isGranted:%d", requestIndex, isGranted and 1 or 0))
  self._isRequestingPermission = false
  if self._asyncRequestPermissionData[requestIndex] then
    local permissionType = self._asyncRequestPermissionData[requestIndex].permissionType
    local callBackFunction = self._asyncRequestPermissionData[requestIndex].callBackFunction
    if permissionType and callBackFunction then
      callBackFunction(permissionType, isGranted)
    end
    self._asyncRequestPermissionData[requestIndex] = nil
  end
  if PermissionLogic then
    PermissionLogic.DealWithPermissionQueue()
  end
end

return PermissionField
