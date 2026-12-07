-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideConfig
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideConfig = {}

-- Original source @GuideModule_OS.lua, lines 1189-1198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig][string:EGuideEvent][string:evtSandBoxOpenBegin][string:_registry_map_][function:function: 0000000164F69750].<key>
GuideConfig.EGuideEvent_evtSandBoxOpenBegin_registry_map = function()
  if not GuideLogic.IsGuiding() then
    return
  end
  local curGuideId = _GetCurGuideId()
  if _IsStage2GuideId(curGuideId) then
    _LogStage2("evtSandBoxOpenBegin", "curGuideId=", curGuideId, "damReady=", _IsSandBoxDamClickReady())
  end
end

return GuideConfig
