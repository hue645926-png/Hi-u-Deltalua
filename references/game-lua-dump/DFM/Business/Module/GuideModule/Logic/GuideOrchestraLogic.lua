-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Logic.GuideOrchestraLogic
-- Debug sources: @GuideOrchestraLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideOrchestraLogic = {}

-- Original source @GuideOrchestraLogic.lua, lines 5-5.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideOrchestraLogic][string:FillMPModeGuide].<upvalue:_GetCurrentGroupName>.<upvalue:log>
GuideOrchestraLogic.FillMPModeGuide = function(...)
  loginfo("[GuideOrchestraLogic]", ...)
end

-- Original source @GuideOrchestraLogic.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideOrchestraLogic][string:FillMPModeGuide].<upvalue:_GetCurrentGroupName>
GuideOrchestraLogic.FillMPModeGuide__L30_36 = function()
  local groupID = Module.BattlefieldEntry:GetGroupId()
  local groupInfoList = Server.GameModeServer:GetTDMMapInGroup(groupID) or {}
  local groupName = groupInfoList[1] and groupInfoList[1].group_name or nil
  log("TryStartMPModeGuide", groupID, groupName)
  return groupName
end

-- Original source @GuideOrchestraLogic.lua, lines 38-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideOrchestraLogic][string:FillMPModeGuide]
GuideOrchestraLogic.FillMPModeGuide__L38_51 = function(readyStageList)
  local function fTryInsertMPModeGuideStage(list, guideStageId)
    if guideStageId then
      GuideLogic.TryInsertIfMeetGuideStageStartCondition(list, guideStageId)
      
      return true
    end
    return false
  end

  local groupName = _GetCurrentGroupName()
  groupName = type(groupName) == "string" and string.lower(groupName) or groupName
  fTryInsertMPModeGuideStage(readyStageList, mapGroupName2GuideStage[groupName])
end

return GuideOrchestraLogic
