-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeGameSDKModule.Logic.StartupTipsReportLogic
-- Debug sources: @StartupTipsReportLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StartupTipsReportLogic = {}

-- Original source @StartupTipsReportLogic.lua, lines 39-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.Logic.StartupTipsReportLogic][string:BuildAndCacheReport]
StartupTipsReportLogic.BuildAndCacheReport = function(args)
  if not PLATFORM_WINDOWS or not IsHD() then
    return
  end
  args = args or {}
  _pendingReportData = {
    bOSWarn = args.bOSWarn and 1 or 0,
    bDriverWarn = args.bDriverWarn and 1 or 0,
    driverWarnReason = args.driverWarnReason or "none",
    adapterName = args.adapterName or "",
    driverVersion = args.driverVersion or "",
    isWin11 = args.isWin11 and 1 or 0,
    osVersion = args.osVersion or "",
    tipsCount = args.tipsCount or 0
  }
  _bReported = false
  loginfo("StartupTipsReportLogic.BuildAndCacheReport cached: ", table.dump(_pendingReportData))
end

-- Original source @StartupTipsReportLogic.lua, lines 59-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeGameSDKModule.Logic.StartupTipsReportLogic][string:DoReport]
StartupTipsReportLogic.DoReport = function()
  if _bReported then
    return
  end
  if not PLATFORM_WINDOWS or not IsWeGameEnabled() then
    return
  end
  if not _pendingReportData then
    return
  end
  local UWeGameManager = import("WeGameSDKManager")
  local WeGameManager = UWeGameManager.Get(GetGameInstance())
  if not WeGameManager then
    logwarning("StartupTipsReportLogic.DoReport WeGameManager nil, skip")
    return
  end
  local FWeGameAcccountInfo = import("WeGameAcccountInfo")
  local info = FWeGameAcccountInfo()
  local successful, info2 = WeGameManager:GetAccountInfo(info)
  if successful and info2 and info2.OpenID and info2.OpenID ~= "" then
    _pendingReportData.gopenid = tostring(info2.OpenID)
  else
    _pendingReportData.gopenid = ""
    logwarning("StartupTipsReportLogic.DoReport get openid fail, report with empty gopenid")
  end
  local status = _pendingReportData.tipsCount and _pendingReportData.tipsCount > 0 and STATUS_SHOWN or STATUS_NONE
  local prefix = "sail_"
  if IsBuildRegionCN() then
    prefix = "rail_"
  end
  local curRegionAction = prefix .. ACTION_NAME
  local ExtStr = JsonFactory.createJson().encode(_pendingReportData)
  loginfo("StartupTipsReportLogic.DoReport Report:", curRegionAction, status, ExtStr)
  WeGameManager:ReportToWeGame(curRegionAction, status, ExtStr)
  _bReported = true
  _pendingReportData = nil
end

return StartupTipsReportLogic
