-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.CrashSightLogic
-- Debug sources: @CrashSightLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CrashSightLogic = {}

-- Original source @CrashSightLogic.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.CrashSightLogic][string:ReportError]
CrashSightLogic.ReportError = function(traceback)
  UDFMCrashSight.ReportException(6, "LuaErrorStack", "reason", traceback or "", "{\"tracelyl\":\"errorlyl\"}", false)
end

-- Original source @CrashSightLogic.lua, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.CrashSightLogic][string:InitWhenLoginSuccess]
CrashSightLogic.InitWhenLoginSuccess = function()
  local openId = Server.AccountServer:GetPlayerIdStr()
  UDFMCrashSight.SetUserId(openId)
  CrashSightLogic.SetGameInfoData("NetBarPriv", Server.RoleInfoServer:GetNetBarPrivilegeLevel())
end

-- Original source @CrashSightLogic.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.CrashSightLogic][string:RecordPlayerPos]
CrashSightLogic.RecordPlayerPos = function(x, y, z)
  local _crashSightIns = UGameSDKManager.GetCrashSightIns(GetGameInstance())
  if _crashSightIns and _crashSightIns.SetPlayerPos then
    _crashSightIns:SetPlayerPos(x, y, z)
  end
end

-- Original source @CrashSightLogic.lua, lines 37-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.CrashSightLogic][string:SetPerfGearData]
CrashSightLogic.SetPerfGearData = function(key, value)
  local _crashSightIns = UGameSDKManager.GetCrashSightIns(GetGameInstance())
  if _crashSightIns then
    if _crashSightIns.SetPerfGearData then
      _crashSightIns:SetPerfGearData(key, value)
    else
      logerror("[CrashSight] SetPerfGearData not exist")
    end
  end
end

-- Original source @CrashSightLogic.lua, lines 51-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.CrashSightLogic][string:SetHotfixData]
CrashSightLogic.SetHotfixData = function(key, value)
  local _crashSightIns = UGameSDKManager.GetCrashSightIns(GetGameInstance())
  if _crashSightIns then
    if _crashSightIns.SetHotfixData then
      _crashSightIns:SetHotfixData(key, value)
    else
      logerror("[CrashSight] SetHotFixData not exist")
    end
  end
end

-- Original source @CrashSightLogic.lua, lines 65-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.CrashSightLogic][string:SetGameInfoData]
CrashSightLogic.SetGameInfoData = function(key, value)
  local _crashSightIns = UGameSDKManager.GetCrashSightIns(GetGameInstance())
  if _crashSightIns then
    if _crashSightIns.SetGameInfoData then
      _crashSightIns:SetGameInfoData(key, value)
    else
      logerror("[CrashSight] SetGameInfoData not exist")
    end
  end
end

-- Original source @CrashSightLogic.lua, lines 79-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.CrashSightLogic][string:SetLoadingFlowData]
CrashSightLogic.SetLoadingFlowData = function(key, value)
  local _crashSightIns = UGameSDKManager.GetCrashSightIns(GetGameInstance())
  if _crashSightIns then
    if _crashSightIns.SetLoadingFlowData then
      _crashSightIns:SetLoadingFlowData(key, value)
    else
      logerror("[CrashSight] SetLoadingFlowData not exist")
    end
  end
end

return CrashSightLogic
