-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PermissionModule.Logic.PermissionLogic
-- Debug sources: @PermissionLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PermissionLogic = {}

-- Original source @PermissionLogic.lua, lines 19-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:OnInitModule]
PermissionLogic.OnInitModule = function()
  PermissionField = Module.Permission.Field
  if IDFPermissionMgr and IDFPermissionMgr.GetPermissionMgr then
    PermissionField._permissionMgr = IDFPermissionMgr.GetPermissionMgr()
  end
  if DFMGameLoadingManager and DFMGameLoadingManager.GetGameLoadingManager then
    PermissionField._dfmGameLoadingMgr = DFMGameLoadingManager.GetGameLoadingManager(GetGameInstance())
  end
  local permissionCallback = PermissionLogic.GetPermissionCallback()
  if permissionCallback then
    loginfo("Register request permission callback")
    permissionCallback:Add(PermissionField.OnPermissionRequestCallback, PermissionField)
  end
  if PLATFORM_OPENHARMONY then
    local DFPermissionType = import("EDFPermissionType")
    if PermissionLogic.IsFirstTimeRequest(DFPermissionType.AppTrackingConsent) then
      PermissionLogic.AsyncRequestPermissions(DFPermissionType.AppTrackingConsent, function(permission, result)
        local UDFMGameGPM = import("DFMGameGPM")
        loginfo("permission is " .. permission .. "result is " .. (result and "True" or "False"))
        loginfo("OAID is " .. UDFMGameGPM.GetOAID())
      end)
    end
  end
end

-- Original source @PermissionLogic.lua, lines 51-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:OnDestroyModule]
PermissionLogic.OnDestroyModule = function()
  if PermissionField._permissionMgr then
    PermissionField._permissionMgr = nil
  end
  local permissionCallback = PermissionLogic.GetPermissionCallback()
  if permissionCallback then
    loginfo("Register request permission callback")
    permissionCallback:Remove(PermissionField.OnPermissionRequestCallback)
  end
end

-- Original source @PermissionLogic.lua, lines 64-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:ShowMainPanelProcess]
PermissionLogic.ShowMainPanelProcess = function(...)
  Facade.UIManager:AsyncShowUI(UIName2ID.PermissionTips, PermissionLogic.OnMainPanelCreateFinished, nil, ...)
end

-- Original source @PermissionLogic.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:OnMainPanelCreateFinished]
PermissionLogic.OnMainPanelCreateFinished = function(uiIns)
  PermissionField:SetMainPanel(uiIns)
end

-- Original source @PermissionLogic.lua, lines 78-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:CloseMainPanelProcess]
PermissionLogic.CloseMainPanelProcess = function()
  local mainPanel = PermissionField:GetMainPanel()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
  end
end

-- Original source @PermissionLogic.lua, lines 89-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:IfPermissionGranted]
PermissionLogic.IfPermissionGranted = function(permission)
  if PermissionField and PermissionField._permissionMgr then
    return PermissionField._permissionMgr:IfPermissionGranted(permission)
  end
  return true
end

-- Original source @PermissionLogic.lua, lines 99-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:IfRequestPermissionSupport]
PermissionLogic.IfRequestPermissionSupport = function(permission)
  local DFPermissionConfigLibrary = import("DFPermissionConfigLibrary")
  local currentPlatform = 0
  if PLATFORM_ANDROID then
    currentPlatform = currentPlatform | PermissionField.PermissionPlatformType.Android
  end
  if PLATFORM_OPENHARMONY then
    currentPlatform = currentPlatform | PermissionField.PermissionPlatformType.OpenHarmony
  end
  if PLATFORM_IOS then
    currentPlatform = currentPlatform | PermissionField.PermissionPlatformType.iOS
  end
  if DFPermissionConfigLibrary and DFPermissionConfigLibrary.GetSupportPlatforms and PermissionField and PermissionField.GetPermissionSupportPlatforms and DFPermissionConfigLibrary.GetSupportPlatforms(PermissionField:GetPermissionSupportPlatforms(permission)) & currentPlatform ~= 0 and PermissionField._permissionMgr then
    return PermissionField._permissionMgr:IfRequestPermissionSupport(permission)
  end
  return false
end

-- Original source @PermissionLogic.lua, lines 128-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:ShouldShowRequestPermissionRationale]
PermissionLogic.ShouldShowRequestPermissionRationale = function(permission)
  if PermissionField and PermissionField._permissionMgr then
    return PermissionField._permissionMgr:ShouldShowRequestPermissionRationale(permission)
  end
  return false
end

-- Original source @PermissionLogic.lua, lines 139-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:RequestPermissionsDirect]
PermissionLogic.RequestPermissionsDirect = function(permission, requestIndex)
  if PermissionField and PermissionField._permissionMgr then
    return PermissionField._permissionMgr:RequestPermissions(permission, requestIndex)
  end
  return false
end

-- Original source @PermissionLogic.lua, lines 149-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:JumpToSysSetting]
PermissionLogic.JumpToSysSetting = function(permission, requestIndex)
  if PermissionField and PermissionField.GetPermissionJumpSettingDisplayText and PermissionField._permissionMgr and Module.CommonTips and Module.CommonTips.ShowConfirmWindow then
    Module.CommonTips:ShowConfirmWindow(PermissionField:GetPermissionJumpSettingDisplayText(permission), function()
      PermissionField._permissionMgr:JumpToSysSetting()
      PermissionField:OnPermissionRequestCallback(requestIndex, false)
    end, function()
      PermissionField:OnPermissionRequestCallback(requestIndex, false)
    end)
    return true
  end
  return false
end

-- Original source @PermissionLogic.lua, lines 167-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:RequestPermissions]
PermissionLogic.RequestPermissions = function(permission, requestIndex)
  if PermissionLogic.IfRequestPermissionSupport(permission) and PermissionField and PermissionField.DFPermissionShowType then
    if PermissionLogic.IsFirstTimeRequest(permission) or PermissionLogic.ShouldShowRequestPermissionRationale(permission) then
      if PermissionField.GetPermissionDisplayType then
        local permissionDisplayType = PermissionField:GetPermissionDisplayType(permission)
        if permissionDisplayType == PermissionField.DFPermissionShowType.Director then
          return PermissionLogic.RequestPermissionsDirect(permission, requestIndex)
        elseif permissionDisplayType == PermissionField.DFPermissionShowType.ShowConfirmWindow then
          if PermissionField.GetPermissionDisplayText and Module.CommonTips and Module.CommonTips.ShowConfirmWindow then
            Module.CommonTips:ShowConfirmWindow(PermissionField:GetPermissionDisplayText(permission), function()
              if not PermissionLogic.RequestPermissionsDirect(permission, requestIndex) then
                PermissionField:OnPermissionRequestCallback(requestIndex, false)
              end
            end, function()
              PermissionField:OnPermissionRequestCallback(requestIndex, false)
            end)
            return true
          end
        elseif permissionDisplayType == PermissionField.DFPermissionShowType.ShowFloatingWindow and PermissionField.GetPermissionDisplayText then
          PermissionLogic.ShowMainPanelProcess(permission, requestIndex, PermissionField:GetPermissionDisplayText(permission), PermissionField:GetPermissionTitleText(permission))
          return true
        end
      end
    else
      return PermissionLogic.JumpToSysSetting(permission, requestIndex)
    end
  end
  return false
end

-- Original source @PermissionLogic.lua, lines 213-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:IsFirstTimeRequest]
PermissionLogic.IsFirstTimeRequest = function(permission)
  if PermissionField and PermissionField._permissionMgr then
    return PermissionField._permissionMgr:IsFirstTimeRequest(permission)
  end
  return false
end

-- Original source @PermissionLogic.lua, lines 221-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:GetPermissionCallback]
PermissionLogic.GetPermissionCallback = function()
  if PermissionField and PermissionField._permissionMgr then
    return PermissionField._permissionMgr.OnPermissionRequestResultEvent
  end
  return nil
end

-- Original source @PermissionLogic.lua, lines 230-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:CheckForRequestPermission]
PermissionLogic.CheckForRequestPermission = function()
  if PermissionField and not PermissionField._isRequestingPermission and not PermissionField._mainPanel then
    local _dfmGameLoadingMgr = PermissionField._dfmGameLoadingMgr
    if _dfmGameLoadingMgr and not _dfmGameLoadingMgr:IsLoading() then
      loginfo("CheckForRequestPermission true")
      return true
    end
  end
  loginfo("CheckForRequestPermission false")
  return false
end

-- Original source @PermissionLogic.lua, lines 245-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:AsyncRequestPermissions]
PermissionLogic.AsyncRequestPermissions = function(permission, callBackFunction)
  if PermissionField and PermissionField._asyncRequestPermissionData then
    PermissionField._asyncRequestIndex = PermissionField._asyncRequestIndex + 1
    PermissionField._asyncRequestPermissionData[PermissionField._asyncRequestIndex] = {permissionType = permission, callBackFunction = callBackFunction}
    loginfo(string.format("AsyncRequestPermissions permission: %d, index: %d", permission, PermissionField._asyncRequestIndex))
    PermissionLogic.DealWithPermissionQueue()
  end
end

-- Original source @PermissionLogic.lua, lines 258-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:DealWithPermissionQueue]
PermissionLogic.DealWithPermissionQueue = function()
  if PermissionLogic.CheckForRequestPermission() and PermissionField then
    if PermissionField._asyncRequestPermissionData[PermissionField._asyncRequestIndex] then
      for index, value in pairs(PermissionField._asyncRequestPermissionData) do
        loginfo("Start request permission")
        PermissionField._isRequestingPermission = true
        if PermissionLogic.RequestPermissions(value.permissionType, index) then
          loginfo("Request permission success")
          return
        end
        loginfo("Request permission failed")
        PermissionField._isRequestingPermission = false
        PermissionField._asyncRequestPermissionData[index] = nil
      end
    end
  elseif PermissionField and not PermissionField._timerHandle then
    PermissionField._timerHandle = Timer.DelayCall(1, function()
      PermissionField._timerHandle = nil
      PermissionLogic.DealWithPermissionQueue()
    end)
    loginfo("Delay Call DealWithPermissionQueue")
  end
end

-- Original source @PermissionLogic.lua, lines 287-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PermissionModule.Logic.PermissionLogic][string:GetDisplayPermissionList]
PermissionLogic.GetDisplayPermissionList = function()
  local DFPermissionConfigLibrary = import("DFPermissionConfigLibrary")
  local currentPlatform = 0
  if PLATFORM_ANDROID then
    currentPlatform = currentPlatform | PermissionField.PermissionPlatformType.Android
  end
  if PLATFORM_OPENHARMONY then
    currentPlatform = currentPlatform | PermissionField.PermissionPlatformType.OpenHarmony
  end
  if PLATFORM_IOS then
    currentPlatform = currentPlatform | PermissionField.PermissionPlatformType.iOS
  end
  local permissionList = {}
  for _, config in pairs(PermissionField._permissionConfig) do
    if DFPermissionConfigLibrary.GetSupportPlatforms(config.SupportPlatform) & currentPlatform ~= 0 then
      permissionList[#permissionList + 1] = config.PermissionType
    end
  end
  table.sort(permissionList)
  return permissionList
end

return PermissionLogic
