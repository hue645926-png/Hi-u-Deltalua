-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.LogAnalysis.GameLaunchReportTool
-- Debug sources: @GameLaunchReportTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameLaunchReportTool = {}

-- Original source @GameLaunchReportTool.lua, lines 7-32.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.LogAnalysis.GameLaunchReportTool][string:ReportGameLaunchStep]
GameLaunchReportTool.ReportGameLaunchStep = function(gameLaunchStepName, gopenid, isSuccess, msg)
  loginfo("GameLaunchReportTool.ReportGameLaunchStep", gameLaunchStepName, tostring(gopenid))
  if DFGameLaunchManager and DFGameLaunchManager.ReportGameLaunchStepOutOfLogin then
    if gameLaunchStepName == LogAnalysisTool.EGameLaunchOutOfLoginStepName.StepEnd then
      DFGameLaunchManager:ReportGameLaunchStepEnd(gopenid)
      return
    end
    if msg == nil then
      msg = ""
    end
    if gopenid and gopenid ~= "" then
      msg = msg .. "|" .. tostring(gopenid)
    end
    local result = ELaunchStepResult.ELSR_Success
    if isSuccess == false or isSuccess == nil then
      result = ELaunchStepResult.ELSR_Failed
    end
    DFGameLaunchManager:ReportGameLaunchStepOutOfLogin(gameLaunchStepName, msg, result)
  end
end

return GameLaunchReportTool
