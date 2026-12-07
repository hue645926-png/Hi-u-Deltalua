-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideEvtLogic
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideEvtLogic = {}

-- Original source @GuideModule_OS.lua, lines 1338-1345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnStackUIChanged].<upvalue:_GetCurGuideCfgForStackPatch>
GuideEvtLogic.OnStackUIChanged = function()
  local guideField = Module.Guide and Module.Guide.Field
  if not guideField then
    return nil
  end
  local guideData = guideField:GetCurGuideData()
  return guideData and guideData:GetGuideCfg() or nil
end

-- Original source @GuideModule_OS.lua, lines 1347-1369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnStackUIChanged].<upvalue:_DeferInvokeRankMainPanelShowForGuide>
GuideEvtLogic.OnStackUIChanged__L1347_1369 = function()
  Timer.DelayCall(0.1, function()
    local guideField = Module.Guide and Module.Guide.Field
    if not guideField then
      return
    end
    local guideData = guideField:GetCurGuideData()
    if not guideData then
      return
    end
    local guideCfg = guideData:GetGuideCfg()
    if not _IsRankEntryWeakClickAwaitingPanelShow(guideCfg) then
      return
    end
    local baseWeak = Facade.UIManager:GetStackUIByUINavId(UIName2ID.RankingBasePanel)
    local basePanel = baseWeak and getfromweak(baseWeak) or nil
    if not basePanel or hasdestroy(basePanel) then
      return
    end
    loginfo("[GuideModule_OS] defer evtRankMainPanelShow, guideId=", guideData:GetGuideId())
    GuideConfig.EGuideEvent.evtRankMainPanelShow:Invoke()
  end)
end

-- Original source @GuideModule_OS.lua, lines 1376-1404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnStackUIChanged]
GuideEvtLogic.OnStackUIChanged__L1376_1404 = function(uiNavId, OpType)
  local guideCfg = _GetCurGuideCfgForStackPatch()
  local skipStackOpenGuideEvt = OpType == EStackAction.Push and uiNavId == UIName2ID.RankingBasePanel and _IsRankEntryWeakClickAwaitingPanelShow(guideCfg)
  if OpType == EStackAction.Pop then
    GuideConfig.EGuideEvent.evtStackUIClose:Invoke(uiNavId)
  elseif OpType == EStackAction.Push and not skipStackOpenGuideEvt then
    GuideConfig.EGuideEvent.evtStackUIOpen:Invoke(uiNavId)
  elseif skipStackOpenGuideEvt then
    loginfo("[GuideModule_OS] skip evtStackUIOpen, rank entry weak-click, guideId=", guideCfg and guideCfg.GuideId)
    _DeferInvokeRankMainPanelShowForGuide()
  end
  GuideConfig.EGuideEvent.evtStackUIChanged:Invoke(uiNavId, OpType)
  if Server.AccountServer:IsPlayerInGame() then
    return
  end
  local gf = Facade.GameFlowManager:GetCurrentGameFlow()
  local bMainFlowSOL = Facade.GameFlowManager:CheckMainFlowSOL(gf)
  if bMainFlowSOL then
    GuideEvtLogic.OnGuideOpenSafehouse("_OnStackUIChanged")
  end
  if not bMainFlowSOL then
    GuideEvtLogic._ProcessHDTopBarHighlight(gf)
  end
end

-- Original source @GuideModule_OS.lua, lines 1418-1424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:InitMsgDispatcher]
GuideEvtLogic.InitMsgDispatcher = function()
  if GuideEvtLogic._osMsgDispatcherInited then
    return
  end
  origInit()
  GuideEvtLogic._osMsgDispatcherInited = true
end

-- Original source @GuideModule_OS.lua, lines 1427-1430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:BindLuaEventsGlobal]
GuideEvtLogic.BindLuaEventsGlobal = function()
  GuideEvtLogic.InitMsgDispatcher()
  origBind()
end

-- Original source @GuideModule_OS.lua, lines 1433-1438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideMsg]
GuideEvtLogic.OnGuideMsg = function(sig, ...)
  if not GuideEvtLogic._osMsgDispatcherInited then
    GuideEvtLogic.InitMsgDispatcher()
  end
  return origOnGuideMsg(sig, ...)
end

-- Original source @GuideModule_OS.lua, lines 1457-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpMainPanelShowBegin]
GuideEvtLogic.OnMpMainPanelShowBegin = function()
  trunkShowBegin()
  if not GuideConfig.bMa2MpPrePullMatchCount then
    return
  end
  local curMpCount = Server.GuideServer:GetMatchCount(MatchGameRule.TDMClassGameRule)
  if curMpCount == 0 then
    loginfo("[GuideModule_OS] MpMainGuide Ma2 gap: curMpCount=0, TryStartMpMainGuide after ShowBegin")
    GuideEvtLogic._TryStartMpMainGuide("OnMainPanelShowBegin.osMa2Gap")
  end
end

-- Original source @GuideModule_OS.lua, lines 1470-1478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpMainUIOpen]
GuideEvtLogic.OnMpMainUIOpen = function()
  trunkOpen()
  local gf = Facade.GameFlowManager:GetCurrentGameFlow()
  if gf ~= EGameFlowStageType.Lobby and gf ~= EGameFlowStageType.ModeHallToLobby then
    return
  end
  loginfo("[GuideModule_OS] MpMainGuide retry after evtMainPanelOpen, gf=", gf)
  GuideEvtLogic._TryStartMpMainGuide("OnMpMainUIOpen.osRetry")
end

return GuideEvtLogic
