-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.GamePushLogic
-- Debug sources: @GamePushLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GamePushLogic = {}

-- Original source @GamePushLogic.lua, lines 12-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GamePushLogic][string:InitWhenLoginSuccess]
GamePushLogic.InitWhenLoginSuccess = function()
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  _push:RegisterPush(openId)
end

-- Original source @GamePushLogic.lua, lines 24-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GamePushLogic][string:AddListeners]
GamePushLogic.AddListeners = function()
  logerror("GamePushLogic.AddListeners")
  if _push then
    logerror("GamePushLogic.AddListeners1")
    _push.OnGamePushOptNotify:Clear()
    _push.OnGamePushOptNotify:Add(GamePushLogic.OnGamePushOptNotify)
  end
end

-- Original source @GamePushLogic.lua, lines 37-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GamePushLogic][string:RemoveListeners]
GamePushLogic.RemoveListeners = function()
  logerror("GamePushLogic.RemoveListeners")
end

-- Original source @GamePushLogic.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GamePushLogic][string:GetTpnsToken]
GamePushLogic.GetTpnsToken = function()
  return _xgTpnsToken
end

-- Original source @GamePushLogic.lua, lines 80-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GamePushLogic][string:OnPermissionRequest]
GamePushLogic.OnPermissionRequest = function(permissionType, isGranted)
  loginfo("GamePushLogic.OnPermissionRequest permissionType: %s, isGranted: %s", tostring(permissionType), tostring(isGranted))
  if isGranted and permissionType == DFPermissionType.Notifications then
    loginfo("GamePushLogic.OnPermissionRequest permissionType isGranted")
    local openId = Server.SDKInfoServer:GetOpenIdStr()
    _push:RegisterPush(openId)
  end
end

-- Original source @GamePushLogic.lua, lines 89-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.GamePushLogic][string:ReqNotificationPermisson]
GamePushLogic.ReqNotificationPermisson = function()
  if Module.Permission:IfPermissionGranted(DFPermissionType.Notifications) then
    loginfo("[GamePushLogic] ReqPermisson has Notifications permission")
  elseif not Facade.ConfigManager:GetBoolean("ReqNotificationPermisson", false) then
    loginfo("[GamePushLogic] ReqPermisson no Notifications permission and req")
    Facade.ConfigManager:SetBoolean("ReqNotificationPermisson", true)
    Module.Permission:AsyncRequestPermissions(DFPermissionType.Notifications)
  else
    loginfo("[GamePushLogic] ReqPermisson no Notifications permission")
  end
end

return GamePushLogic
