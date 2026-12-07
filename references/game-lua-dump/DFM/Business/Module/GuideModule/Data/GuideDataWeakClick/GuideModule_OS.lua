-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataWeakClick
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataWeakClick = {}

-- Original source @GuideModule_OS.lua, lines 1237-1249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:OnStartGuide].<upvalue:_IsMobileSolRankStage73WeakClickNeedWatchdog>
GuideDataWeakClick.OnStartGuide = function(guideCfg)
  if not guideCfg or not GuideConfig_OS.IsWidgetRemapActive() then
    return false
  end
  if guideCfg.GuideStageId ~= 73 or guideCfg.GuideType ~= "WeakClick" then
    return false
  end
  local t = guideCfg.AutoNextGuideTime
  if t and 0 < t then
    return false
  end
  return true
end

-- Original source @GuideModule_OS.lua, lines 1251-1272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:OnStartGuide].<upvalue:_StartStage73WeakClickWatchdog>
GuideDataWeakClick.OnStartGuide__L1251_1272 = function(guideId)
  _CancelStage73WeakClickWatchdog()
  local sec = GuideModule_OS.kMobileSolRankStage73WeakClickWatchdogSec
  _stage73WeakClickWatchdogHandle = Timer.DelayCall(sec, function()
    _stage73WeakClickWatchdogHandle = nil
    local guideField = Module.Guide and Module.Guide.Field
    if not (guideField and _guideLogicForWatchdog) or not _guideLogicForWatchdog.IsGuiding() then
      return
    end
    if guideField:GetCurGuideId() ~= guideId then
      return
    end
    local guideData = guideField:GetCurGuideData()
    local guideCfg = guideData and guideData:GetGuideCfg()
    if not _IsMobileSolRankStage73WeakClickNeedWatchdog(guideCfg) then
      return
    end
    logerror("[GuideModule_OS] stage73 WeakClick watchdog timeout, DoStopAllGuide, guideId=", guideId, "sec=", sec)
    _guideLogicForWatchdog.DoStopAllGuide(true)
  end)
end

-- Original source @GuideModule_OS.lua, lines 1278-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataWeakClick][string:OnStartGuide]
GuideDataWeakClick.OnStartGuide__L1278_1285 = function(self)
  origOnStartGuide(self)
  local guideId = self:GetGuideId()
  local guideCfg = self:GetGuideCfg()
  if _IsMobileSolRankStage73WeakClickNeedWatchdog(guideCfg) then
    _StartStage73WeakClickWatchdog(guideId)
  end
end

return GuideDataWeakClick
