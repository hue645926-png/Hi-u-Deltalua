-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideLogic
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideLogic = {}

-- Original source @GuideModule_OS.lua, lines 635-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_RealStartGuide].<upvalue:_IsStage2GuideId>
GuideLogic.RealStartGuide = function(guideId)
  if not guideId then
    return false
  end
  return math.floor(guideId / 1000) == kStage2GuideStageId
end

-- Original source @GuideModule_OS.lua, lines 1172-1178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoEndGuide].<upvalue:origDoEndGuide>
GuideLogic.DoEndGuide = function(nextGuideId, idx)
  local curGuideId = Module.Guide.Field:GetCurGuideId()
  if _IsStage2GuideId(curGuideId) then
    _LogStage2("DoEndGuide", "cur=", curGuideId, "next=", nextGuideId, "idx=", idx)
  end
  return origDoEndGuide(nextGuideId, idx)
end

-- Original source @GuideModule_OS.lua, lines 1181-1187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:_RealStartGuide]
GuideLogic.RealStartGuide__L1181_1187 = function(guideId)
  if _IsStage2GuideId(guideId) then
    _LogStage2("_RealStartGuide", "guideId=", guideId, "stackTop=", Facade.UIManager:GetCurrentStackUIId())
  end
  return origRealStart(guideId)
end

-- Original source @GuideModule_OS.lua, lines 1209-1217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoStopAllGuide].<upvalue:origDoStopAllGuide>
GuideLogic.DoStopAllGuide = function(bResetWidget)
  local guideField = Module.Guide and Module.Guide.Field
  if guideField and guideField.curShowUIFlags and #guideField.curShowUIFlags > 0 then
    logwarning("[GuideModule_OS] DoStopAllGuide clear curShowUIFlags, flags=", table.concat(guideField.curShowUIFlags, ","))
    guideField:ClearCurShowUIState()
  end
  return origDoStopAllGuide(bResetWidget)
end

-- Original source @GuideModule_OS.lua, lines 1230-1235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoEndGuide].<upvalue:_CancelStage73WeakClickWatchdog>
GuideLogic.DoEndGuide__L1230_1235 = function()
  if _stage73WeakClickWatchdogHandle then
    Timer.CancelDelay(_stage73WeakClickWatchdogHandle)
    _stage73WeakClickWatchdogHandle = nil
  end
end

-- Original source @GuideModule_OS.lua, lines 1288-1291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoEndGuide]
GuideLogic.DoEndGuide__L1288_1291 = function(nextGuideId, idx)
  _CancelStage73WeakClickWatchdog()
  return origDoEndGuide(nextGuideId, idx)
end

-- Original source @GuideModule_OS.lua, lines 1294-1297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:DoStopAllGuide]
GuideLogic.DoStopAllGuide__L1294_1297 = function(bResetWidget)
  _CancelStage73WeakClickWatchdog()
  return origDoStopAllGuide(bResetWidget)
end

-- Original source @GuideModule_OS.lua, lines 1314-1324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:GetWidgetByConfig]
GuideLogic.GetWidgetByConfig = function(cfg)
  if cfg and cfg.Id then
    local widgetId = cfg.Id
    cfg = GuideConfig_OS.GetWidgetConfig(widgetId, cfg)
    if not cfg then
      logerror("[GuideModule_OS] GetWidgetByConfig nil after OS remap", widgetId)
      return nil, nil, nil
    end
  end
  return origGetWidgetByConfig(cfg)
end

-- Original source @GuideModule_OS.lua, lines 1326-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideLogic][string:CheckSafeHouseIsTop]
GuideLogic.CheckSafeHouseIsTop = function()
  if Module.Guide.Field.loadingUINumUpSafeHouse > 0 then
    return
  end
  return GuideModule_OS.CheckSafeHouseIsTop()
end

return GuideLogic
