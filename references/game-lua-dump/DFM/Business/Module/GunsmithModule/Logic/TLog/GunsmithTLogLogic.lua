-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic
-- Debug sources: @GunsmithTLogLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithTLogLogic = {}

-- Original source @GunsmithTLogLogic.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLogEnterGunsmith]
GunsmithTLogLogic.TLogEnterGunsmith = function()
  GunsmithTLogLogic.TLog(WassemblyTriggerTime.WassemblyTriggerTime_Enter)
end

-- Original source @GunsmithTLogLogic.lua, lines 16-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLogExitGunsmith]
GunsmithTLogLogic.TLogExitGunsmith = function()
  local bSimulate = GunsmithUIContextLogic.GetIsSimulateState()
  local way = bSimulate and ExitGunsmithWay.ExitGunsmithWay_Yes or ExitGunsmithWay.ExitGunsmithWay_No
  LogAnalysisTool.GunsmithTLog_SetExitGunsmithWay(way)
  GunsmithTLogLogic.TLog(WassemblyTriggerTime.WassemblyTriggerTime_Leave)
end

-- Original source @GunsmithTLogLogic.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLogEnterSimulate]
GunsmithTLogLogic.TLogEnterSimulate = function()
  GunsmithTLogLogic.TLog(WassemblyTriggerTime.WassemblyTriggerTime_EnterPre)
end

-- Original source @GunsmithTLogLogic.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLogExitSimulate]
GunsmithTLogLogic.TLogExitSimulate = function()
  GunsmithTLogLogic.TLog(WassemblyTriggerTime.WassemblyTriggerTime_LeavePre)
end

-- Original source @GunsmithTLogLogic.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLogSaveSolution]
GunsmithTLogLogic.TLogSaveSolution = function()
  local bSimulate = GunsmithUIContextLogic.GetIsSimulateState()
  local way = bSimulate and SaveSettingInfo.SaveSettingInfo_Yes or SaveSettingInfo.SaveSettingInfo_No
  LogAnalysisTool.GunsmithTLog_SetSaveSettingInfo(way)
  GunsmithTLogLogic.TLog(WassemblyTriggerTime.WassemblyTriggerTime_Save)
end

-- Original source @GunsmithTLogLogic.lua, lines 38-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLogBuy]
GunsmithTLogLogic.TLogBuy = function(code)
  local result = OneClickUnlockInfo.OneClickUnlockInfo_None
  if code == 0 then
    result = OneClickUnlockInfo.OneClickUnlockInfo_Succ
  else
    result = code == Err.DepositCurrencyNotEnough and OneClickUnlockInfo.OneClickUnlockInfo_MoneyError or OneClickUnlockInfo.OneClickUnlockInfo_OtherError
  end
  LogAnalysisTool.GunsmithTLog_SetOneClickUnlockInfo(result)
  GunsmithTLogLogic.TLog(WassemblyTriggerTime.WassemblyTriggerTime_Buy)
end

-- Original source @GunsmithTLogLogic.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLogSkinDefaultSkin]
GunsmithTLogLogic.TLogSkinDefaultSkin = function(itemID)
  LogAnalysisTool.GunsmithTLog_SetSkinInfo(tostring(itemID))
  GunsmithTLogLogic.TLog(WassemblyTriggerTime.WassemblyTriggerTime_SetDefaultSkin)
end

-- Original source @GunsmithTLogLogic.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLogSkinApplyOne]
GunsmithTLogLogic.TLogSkinApplyOne = function(itemID)
  LogAnalysisTool.GunsmithTLog_SetSkinInfo(tostring(itemID))
  GunsmithTLogLogic.TLog(WassemblyTriggerTime.WassemblyTriggerTime_ApplyOne)
end

-- Original source @GunsmithTLogLogic.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.TLog.GunsmithTLogLogic][string:TLog]
GunsmithTLogLogic.TLog = function(time)
  LogAnalysisTool.GunsmithTLog_SetWassemblyTriggerTime(time)
  LogAnalysisTool.GunsmithTLog()
end

return GunsmithTLogLogic
