-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideModule
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideModule = {}

-- Original source @GuideModule_OS.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>.<upvalue:_IsMpHallStartBtnLayoutReady>.<upvalue:_IsMpHallStartBtnReady>
GuideModule.OpenGuideClickUINew = function()
  return _GetRawStartBtnFromStackPanel(UIName2ID.BattlefieldEntryMainPanel) ~= nil
end

-- Original source @GuideModule_OS.lua, lines 474-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_InvokeClickOpenMethod>.<upvalue:_DoesClickMatchCurGuideStep>
GuideModule.OpenGuideClickUINew__L474_484 = function(guideData, guideClickId)
  if not guideData then
    return false
  end
  local guideCfg = guideData:GetGuideCfg()
  if not guideCfg or not kClickGuideTypes[guideCfg.GuideType] then
    return false
  end
  local stepClickId = tonumber(guideCfg.Args)
  return stepClickId and stepClickId == guideClickId
end

-- Original source @GuideModule_OS.lua, lines 486-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_InvokeClickOpenMethod>.<upvalue:_TryEndOrStopAll>
GuideModule.OpenGuideClickUINew__L486_493 = function(GuideLogic, guideClickId, reason)
  if GuideModule_OS.TryEndCurrentStepOnMissingClickTarget(guideClickId, reason) then
    return true
  end
  logerror("[GuideModule_OS] missing click target fallback DoStopAllGuide", guideClickId, reason)
  GuideLogic.DoStopAllGuide(true)
  return true
end

-- Original source @GuideModule_OS.lua, lines 495-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_InvokeClickOpenMethod>.<upvalue:_LogClick293Resolve>.<upvalue:_GetGuideClickCfg>
GuideModule.OpenGuideClickUINew__L495_498 = function(guideClickId)
  return GuideConfig_OS.GetGuideClickConfig(guideClickId) or GuideConfig.TableGuideClickConfig[guideClickId]
end

-- Original source @GuideModule_OS.lua, lines 508-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>.<upvalue:_IsMpHallStartWeakClickOpen>.<upvalue:_ClickCfgTargetsMpHallStartBtn>.<upvalue:_WidgetCfgTargetsMpHallStartBtn>
GuideModule.OpenGuideClickUINew__L508_535 = function(widgetId)
  if not widgetId or widgetId <= 0 then
    return false
  end
  local trunkCfg = GuideConfig.TableGuideWidgetConfig[widgetId]
  local wcfg = GuideConfig_OS.GetWidgetConfig(widgetId, trunkCfg)
  if not wcfg then
    return false
  end
  local resolverName = GuideConfig_OS.WidgetNameOverrideById[widgetId]
  if not resolverName and IsMobile() then
    if GuideConfig_OS.IsMobileV2LoadoutGuideRemapActive() then
      resolverName = GuideConfig_OS.WidgetNameOverrideMobileV2LoadoutById[widgetId]
    end
    resolverName = resolverName or GuideConfig_OS.WidgetNameOverrideMobileById[widgetId]
  end
  if resolverName and kMpHallStartBtnWidgetResolverNames[resolverName] then
    return true
  end
  if wcfg.UIName == "BattlefieldEntryMainPanel" then
    local widgetName = wcfg.WidgetName or ""
    if string.find(widgetName, "wtStartBtn", 1, true) or string.find(widgetName, "wtForGuide", 1, true) then
      return true
    end
  end
  return false
end

-- Original source @GuideModule_OS.lua, lines 537-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>.<upvalue:_IsMpHallStartWeakClickOpen>.<upvalue:_ClickCfgTargetsMpHallStartBtn>
GuideModule.OpenGuideClickUINew__L537_552 = function(clickId)
  local cfg = _GetGuideClickCfg(clickId)
  if not cfg then
    return false
  end
  local calId = cfg.UIWidgetIdForCalSizeAndPos
  if calId and 0 < calId and _WidgetCfgTargetsMpHallStartBtn(calId) then
    return true
  end
  for _, widgetId in ipairs(cfg.UIWidgetId or {}) do
    if _WidgetCfgTargetsMpHallStartBtn(widgetId) then
      return true
    end
  end
  return false
end

-- Original source @GuideModule_OS.lua, lines 571-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>.<upvalue:_IsMpHallStartWeakClickOpen>
GuideModule.OpenGuideClickUINew__L571_581 = function(guideClickId)
  if not _ClickCfgTargetsMpHallStartBtn(guideClickId) then
    return false
  end
  local guideField = Module.Guide and Module.Guide.Field
  local guideData = guideField and guideField:GetCurGuideData()
  if not guideData then
    return false
  end
  return _DoesClickMatchCurGuideStep(guideData, guideClickId)
end

-- Original source @GuideModule_OS.lua, lines 583-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_InvokeClickOpenMethod>.<upvalue:_CountResolvedClickTargets>
GuideModule.OpenGuideClickUINew__L583_609 = function(GuideLogic, guideClickId)
  local guideClickDataCfg = _GetGuideClickCfg(guideClickId)
  if not guideClickDataCfg then
    return 0
  end
  local count = 0
  for _, uiWidgetId in ipairs(guideClickDataCfg.UIWidgetId) do
    local widgetConfig = GuideConfig_OS.GetWidgetConfig(uiWidgetId, GuideConfig.TableGuideWidgetConfig[uiWidgetId])
    if not widgetConfig then
      logerror("[GuideModule_OS] widget config nil", guideClickId, uiWidgetId)
      return -1
    end
    local targetWidget, _, targetWidgetList = GuideLogic.GetWidgetByConfig(widgetConfig)
    if targetWidgetList then
      for _ in pairs(targetWidgetList) do
        count = count + 1
      end
    elseif targetWidget then
      count = count + 1
    else
      logwarning("[GuideModule_OS] unresolved widget", guideClickId, uiWidgetId, widgetConfig.UIName, widgetConfig.WidgetName)
    end
  end
  return count
end

-- Original source @GuideModule_OS.lua, lines 611-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_InvokeClickOpenMethod>.<upvalue:_WithGuideClickCfg>
GuideModule.OpenGuideClickUINew__L611_625 = function(guideClickId, fn)
  local trunkCfg = GuideConfig.TableGuideClickConfig[guideClickId]
  local useCfg = _GetGuideClickCfg(guideClickId)
  if not useCfg or useCfg == trunkCfg or not GuideConfig_OS.IsWidgetRemapActive() then
    return fn(trunkCfg)
  end
  GuideConfig.TableGuideClickConfig[guideClickId] = useCfg
  local ok, r1, r2, r3 = pcall(fn, useCfg)
  GuideConfig.TableGuideClickConfig[guideClickId] = trunkCfg
  if not ok then
    logerror("[GuideModule_OS] click cfg patch failed", guideClickId, tostring(r1))
    return
  end
  return r1, r2, r3
end

-- Original source @GuideModule_OS.lua, lines 630-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_GetCurGuideId>
GuideModule.OpenGuideClickUINew__L630_633 = function()
  local guideField = Module.Guide and Module.Guide.Field
  return guideField and guideField:GetCurGuideId() or nil
end

-- Original source @GuideModule_OS.lua, lines 642-644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_LogStage2>
GuideModule.OpenGuideClickUINew__L642_644 = function(tag, ...)
  loginfo("[GuideModule_OS][Stage2]", tag, ...)
end

-- Original source @GuideModule_OS.lua, lines 646-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_InvokeClickOpenMethod>.<upvalue:_LogClick293Resolve>
GuideModule.OpenGuideClickUINew__L646_681 = function(GuideLogic, guideClickId, tag)
  if guideClickId ~= kStage2SandBoxDamClickId then
    return
  end
  local cfg = _GetGuideClickCfg(guideClickId)
  if not cfg then
    logerror("[GuideModule_OS][Stage2]", tag, "click293 cfg nil")
    return
  end
  local calId = cfg.UIWidgetIdForCalSizeAndPos or 0
  _LogStage2(tag, "click293 cfg", "UIWidgetId=", table.concat(cfg.UIWidgetId or {}, ","), "calSizeId=", calId, "curGuideId=", _GetCurGuideId())
  for _, uiWidgetId in ipairs(cfg.UIWidgetId or {}) do
    local widgetConfig = GuideConfig_OS.GetWidgetConfig(uiWidgetId, GuideConfig.TableGuideWidgetConfig[uiWidgetId])
    if not widgetConfig then
      logerror("[GuideModule_OS][Stage2]", tag, "widget cfg nil", uiWidgetId)
    else
      local w = GuideLogic.GetWidgetByConfig(widgetConfig)
      _LogStage2(tag, "widget", uiWidgetId, widgetConfig.WidgetName, "resolved=", w ~= nil, "uiname=", widgetConfig.UIName)
    end
  end
  if 0 < calId then
    local calCfg = GuideConfig_OS.GetWidgetConfig(calId, GuideConfig.TableGuideWidgetConfig[calId])
    if calCfg then
      local calW = GuideLogic.GetWidgetByConfig(calCfg)
      _LogStage2(tag, "calSize", calId, calCfg.WidgetName, "resolved=", calW ~= nil)
    end
  end
  _LogStage2(tag, "stackTop=", Facade.UIManager:GetCurrentStackUIId(), "stackCount=", Facade.UIManager:GetStackUICount(), "targetCount=", _CountResolvedClickTargets(GuideLogic, guideClickId))
end

-- Original source @GuideModule_OS.lua, lines 707-717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>.<upvalue:_IsMpHallStartBtnLayoutReady>.<upvalue:_IsMpPrepareRegionLayoutReady>.<upvalue:_GetMpPrepareRegion>
GuideModule.OpenGuideClickUINew__L707_717 = function()
  local panel = _GetBattlefieldEntryMainPanel()
  if not panel then
    return nil
  end
  local prepareRegion = panel._wtPrepareRegion
  if not prepareRegion or hasdestroy(prepareRegion) then
    return nil
  end
  return prepareRegion
end

-- Original source @GuideModule_OS.lua, lines 719-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>.<upvalue:_IsMpHallStartBtnLayoutReady>.<upvalue:_IsMpPrepareRegionLayoutReady>
GuideModule.OpenGuideClickUINew__L719_732 = function()
  if not IsHD() then
    return true
  end
  local prepareRegion = _GetMpPrepareRegion()
  if not prepareRegion then
    return false
  end
  if prepareRegion.IsAnyAnimationPlayingRealtime then
    return not prepareRegion:IsAnyAnimationPlayingRealtime()
  end
  return true
end

-- Original source @GuideModule_OS.lua, lines 734-743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>.<upvalue:_IsMpHallStartBtnLayoutReady>.<upvalue:_IsMpStartBtnVisibleForGuide>
GuideModule.OpenGuideClickUINew__L734_743 = function()
  local btn = _GetRawStartBtnFromStackPanel(UIName2ID.BattlefieldEntryMainPanel)
  if not btn or hasdestroy(btn) then
    return false
  end
  if btn.IsVisible and not btn:IsVisible() then
    return false
  end
  return true
end

-- Original source @GuideModule_OS.lua, lines 745-763.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>.<upvalue:_IsMpHallStartBtnLayoutReady>
GuideModule.OpenGuideClickUINew__L745_763 = function()
  if not _IsMpHallStartBtnReady() then
    return false
  end
  if not _IsMpStartBtnVisibleForGuide() then
    return false
  end
  if not _bMpMainShowAnimFinished then
    return false
  end
  if not _IsMpPrepareRegionLayoutReady() then
    return false
  end
  if not IsHD() and not _GetWidgetFunc_os_v2_mobile_mp_for_guide() then
    return false
  end
  return true
end

-- Original source @GuideModule_OS.lua, lines 765-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ScheduleMpStartWeakClickOpen>.<upvalue:_LogMpStartBtnGlobalPos>
GuideModule.OpenGuideClickUINew__L765_776 = function(tag)
  local btn = _GetRawStartBtnFromStackPanel(UIName2ID.BattlefieldEntryMainPanel)
  if not btn or hasdestroy(btn) then
    logwarning("[GuideModule_OS]", tag, "startBtn nil")
    return
  end
  local GuideLogic = require("DFM.Business.Module.GuideModule.GuideLogic")
  local pos, size = GuideLogic.GetGlobalPosAndSizeByWidget(btn)
  if pos and size then
    loginfo("[GuideModule_OS]", tag, "startBtn global", pos.X, pos.Y, size.X, size.Y)
  end
end

-- Original source @GuideModule_OS.lua, lines 1012-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_InvokeClickOpenMethod>.<upvalue:_ShouldPatchClickCfg>
GuideModule.OpenGuideClickUINew__L1012_1020 = function(methodName)
  if not GuideConfig_OS.IsWidgetRemapActive() then
    return false
  end
  return methodName == "OpenGuideHDWeakClickUI" or methodName == "OpenGuideHDClickUI" or methodName == "OpenGuideClickUINew" or methodName == "OpenGuideWeakClickUINew"
end

-- Original source @GuideModule_OS.lua, lines 1022-1066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_InvokeClickOpenMethod>
GuideModule.OpenGuideClickUINew__L1022_1066 = function(GuideLogic, cls, orig, methodName, self, guideClickId, ...)
  if _IsMpHallStartWeakClickOpen(guideClickId) then
    _LogMpStartBtnGlobalPos("invoke mp start weakclick " .. tostring(guideClickId))
  end
  if guideClickId == kStage2SandBoxDamClickId then
    _LogClick293Resolve(GuideLogic, guideClickId, "invoke " .. methodName)
  end
  local targetCount = _CountResolvedClickTargets(GuideLogic, guideClickId)
  if targetCount <= 0 then
    local reason = methodName .. " clipDataList empty"
    local guideField = Module.Guide and Module.Guide.Field
    local guideData = guideField and guideField:GetCurGuideData()
    if guideClickId == kStage2SandBoxDamClickId then
      logerror("[GuideModule_OS][Stage2] click293 abort", reason, "curGuideId=", guideData and guideData:GetGuideId())
    end
    if guideData then
      if _DoesClickMatchCurGuideStep(guideData, guideClickId) then
        _TryEndOrStopAll(GuideLogic, guideClickId, reason)
      else
        logwarning("[GuideModule_OS] ancillary click open skipped (not cur step)", guideClickId, reason, "curGuideId=", guideData:GetGuideId(), "curGuideType=", guideData:GetGuideCfg() and guideData:GetGuideCfg().GuideType)
      end
    else
      logwarning("[GuideModule_OS] standalone click open skipped (no curGuideData)", guideClickId, reason)
    end
    return
  end
  local extraArgs = {
    ...
  }
  if guideClickId == kStage2SandBoxDamClickId then
    _LogStage2("open click293 ok", methodName, "targetCount=", targetCount)
  end
  local ret
  if _ShouldPatchClickCfg(methodName) then
    ret = _WithGuideClickCfg(guideClickId, function()
      return orig(self, guideClickId, unpack(extraArgs))
    end)
  else
    ret = orig(self, guideClickId, unpack(extraArgs))
  end
  return ret
end

-- Original source @GuideModule_OS.lua, lines 1068-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_IsSandBoxDamClickReady>
GuideModule.OpenGuideClickUINew__L1068_1070 = function()
  return _GetWidgetFunc_os_v2_mobile_sandbox_dam_target() ~= nil
end

-- Original source @GuideModule_OS.lua, lines 1072-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ScheduleSandBoxDamClickOpen>
GuideModule.OpenGuideClickUINew__L1072_1097 = function(GuideLogic, cls, orig, self, guideClickId, ...)
  local extraArgs = {
    ...
  }
  local tryIdx = 0
  local maxTry = 50

  local function attempt()
    tryIdx = tryIdx + 1
    local bReady = _IsSandBoxDamClickReady()
    if bReady or tryIdx >= maxTry then
      if tryIdx >= maxTry and not bReady then
        logerror("[GuideModule_OS][Stage2] click293 defer timeout, try=", tryIdx, "curGuideId=", _GetCurGuideId())
      else
        _LogStage2("click293 defer ready", "try=", tryIdx)
      end
      _InvokeClickOpenMethod(GuideLogic, cls, orig, "OpenGuideClickUINew", self, guideClickId, unpack(extraArgs))
      return
    end
    if tryIdx == 1 or tryIdx % 10 == 0 then
      _LogStage2("click293 defer poll", "try=", tryIdx, "stackTop=", Facade.UIManager:GetCurrentStackUIId())
    end
    Timer.DelayCall(0.1, attempt)
  end

  _LogStage2("click293 defer start", "curGuideId=", _GetCurGuideId())
  Timer.DelayCall(0.1, attempt)
end

-- Original source @GuideModule_OS.lua, lines 1099-1110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ShouldDeferMpStartWeakClick>
GuideModule.OpenGuideClickUINew__L1099_1110 = function(methodName, guideClickId)
  if not _IsMpHallStartWeakClickOpen(guideClickId) then
    return false
  end
  if not GuideConfig_OS.IsWidgetRemapActive() then
    return false
  end
  if methodName ~= "OpenGuideHDWeakClickUI" and methodName ~= "OpenGuideWeakClickUINew" then
    return false
  end
  return not _IsMpHallStartBtnLayoutReady()
end

-- Original source @GuideModule_OS.lua, lines 1112-1134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew].<upvalue:_ScheduleMpStartWeakClickOpen>
GuideModule.OpenGuideClickUINew__L1112_1134 = function(GuideLogic, cls, orig, methodName, self, guideClickId, ...)
  local extraArgs = {
    ...
  }
  local tryIdx = 0
  local maxTry = 50

  local function attempt()
    tryIdx = tryIdx + 1
    if _IsMpHallStartBtnLayoutReady() or tryIdx >= maxTry then
      if tryIdx >= maxTry and not _IsMpHallStartBtnLayoutReady() then
        logerror("[GuideModule_OS] mp start weakclick defer timeout, try open anyway", "clickId=", guideClickId, "method=", methodName)
      else
        loginfo("[GuideModule_OS] mp start weakclick layout ready after defer, try=", tryIdx, "clickId=", guideClickId, "animFinished=", _bMpMainShowAnimFinished, "method=", methodName)
      end
      _LogMpStartBtnGlobalPos("open weakclick " .. tostring(guideClickId))
      _InvokeClickOpenMethod(GuideLogic, cls, orig, methodName, self, guideClickId, unpack(extraArgs))
      return
    end
    Timer.DelayCall(0.1, attempt)
  end

  loginfo("[GuideModule_OS] defer", methodName, guideClickId, "wait main_in + prepare region layout")
  Timer.DelayCall(0.1, attempt)
end

-- Original source @GuideModule_OS.lua, lines 1142-1162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule][string:OpenGuideClickUINew]
GuideModule.OpenGuideClickUINew__L1142_1162 = function(self, guideClickId, ...)
  if _ShouldDeferMpStartWeakClick(methodName, guideClickId) then
    _ScheduleMpStartWeakClickOpen(GuideLogic, cls, orig, methodName, self, guideClickId, ...)
    return
  end
  if methodName == "OpenGuideClickUINew" and guideClickId == kStage2SandBoxDamClickId then
    _LogStage2("OpenGuideClickUINew 293 entry", "curGuideId=", _GetCurGuideId(), "damReady=", _IsSandBoxDamClickReady(), "remap=", GuideConfig_OS.IsWidgetRemapActive())
  end
  if methodName == "OpenGuideClickUINew" and guideClickId == kStage2SandBoxDamClickId and GuideConfig_OS.IsWidgetRemapActive() and not IsHD() and not _IsSandBoxDamClickReady() then
    _ScheduleSandBoxDamClickOpen(GuideLogic, cls, orig, self, guideClickId, ...)
    return
  end
  _InvokeClickOpenMethod(GuideLogic, cls, orig, methodName, self, guideClickId, ...)
end

return GuideModule
