-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideModule_OS
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideModule_OS = {}

-- Original source @GuideModule_OS.lua, lines 237-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:RefreshMpLoadoutGuideProxy]
GuideModule_OS.RefreshMpLoadoutGuideProxy = function()
  if not GuideConfig_OS.IsMobileV2LoadoutGuideRemapActive() then
    return
  end
  if not _GetStackHallMainPanel(UIName2ID.BattlefieldEntryMainPanel) then
    return
  end
  local btn = _GetWidgetFunc_os_v2_mobile_hall_loadout_btn()
  local guideCfg = Module.Guide and Module.Guide.Config
  if btn and guideCfg and guideCfg.EGuideProxyWidget then
    Module.Guide:AddGuideWidgetProxy(guideCfg.EGuideProxyWidget.guideProxyBottomBarPrimary0, btn)
    loginfo("[GuideModule_OS] refreshed guideProxyBottomBarPrimary0 -> DFButton_98")
  end
end

-- Original source @GuideModule_OS.lua, lines 257-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:InstallGuideLogic].<upvalue:_InstallLoadoutGuideProxyRefresh>
GuideModule_OS.InstallGuideLogic = function()
  if GuideModule_OS._loadoutGuideProxyRefreshInstalled then
    return
  end
  if IsHD() then
    return
  end
  GuideModule_OS._loadoutGuideProxyRefreshInstalled = true
  local LobbyBottomBar = require("DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar")
  local origSetBottomTabGroup = LobbyBottomBar.SetBottomTabGroup

  function LobbyBottomBar:SetBottomTabGroup(topTabGroupRegInfo, overrideIndex, bInvoke)
    origSetBottomTabGroup(self, topTabGroupRegInfo, overrideIndex, bInvoke)
    _RefreshMpLoadoutGuideProxy()
  end

  loginfo("[GuideModule_OS] LobbyBottomBar.SetBottomTabGroup wrapped (mobile v2 loadout guide only)")
end

-- Original source @GuideModule_OS.lua, lines 326-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:InstallGuideLogic].<upvalue:_MergeGetWidgetFuncs>
GuideModule_OS.InstallGuideLogic__L326_339 = function()
  local GuideGetWidgetLogic = require("DFM.Business.Module.GuideModule.Logic.GuideGetWidgetLogic")
  GuideGetWidgetLogic.os_v2_mobile_hall_prepare_for_guide = _GetWidgetFunc_os_v2_mobile_hall_prepare_for_guide
  GuideGetWidgetLogic.os_v2_mobile_hall_loadout_btn = _GetWidgetFunc_os_v2_mobile_hall_loadout_btn
  GuideGetWidgetLogic.os_v2_mobile_hall_click188 = _GetWidgetFunc_os_v2_mobile_hall_click188
  GuideGetWidgetLogic.os_v2_mobile_mp_for_guide = _GetWidgetFunc_os_v2_mobile_mp_for_guide
  GuideGetWidgetLogic.os_v2_mobile_hall_start_btn = _GetWidgetFunc_os_v2_mobile_hall_start_btn
  GuideGetWidgetLogic.os_v2_mobile_sandbox_dam_target = _GetWidgetFunc_os_v2_mobile_sandbox_dam_target
  GuideGetWidgetLogic.os_v2_hd_mp_for_guide = _GetWidgetFunc_os_v2_hd_mp_for_guide
  GuideGetWidgetLogic.os_v2_hd_mp_start_btn = _GetWidgetFunc_os_v2_hd_mp_start_btn
  GuideGetWidgetLogic.os_v2_hd_hall_rank_banner = _GetWidgetFunc_os_v2_hd_hall_rank_banner
  GuideGetWidgetLogic.os_v2_ranking_main_reward_btn = _GetWidgetFunc_os_v2_ranking_main_reward_btn
  loginfo("[GuideModule_OS] merged getWidgetFunc os_v2 mobile/hd hall + sandbox dam")
end

-- Original source @GuideModule_OS.lua, lines 345-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:TryEndCurrentStepOnMissingClickTarget].<upvalue:_FindNextGuideFailBranchIdx>
GuideModule_OS.TryEndCurrentStepOnMissingClickTarget = function(nextGuideIds)
  if not nextGuideIds then
    return nil
  end
  for idx, nextGuideId in ipairs(nextGuideIds) do
    if nextGuideId == -2 then
      return idx
    end
  end
  return nil
end

-- Original source @GuideModule_OS.lua, lines 357-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:TryEndCurrentStepOnMissingClickTarget].<upvalue:_IsRankEntryWeakClickAwaitingPanelShow>.<upvalue:_GetEndEventIndex>
GuideModule_OS.TryEndCurrentStepOnMissingClickTarget__L357_367 = function(endEvents, eventName)
  if not endEvents then
    return nil
  end
  for idx, evtStr in ipairs(endEvents) do
    if evtStr == eventName then
      return idx
    end
  end
  return nil
end

-- Original source @GuideModule_OS.lua, lines 370-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:TryEndCurrentStepOnMissingClickTarget].<upvalue:_IsRankEntryWeakClickAwaitingPanelShow>
GuideModule_OS.TryEndCurrentStepOnMissingClickTarget__L370_380 = function(guideCfg)
  if not (guideCfg and guideCfg.EndEvent) or not guideCfg.NextGuideId then
    return false
  end
  local idxRank = _GetEndEventIndex(guideCfg.EndEvent, "evtRankMainPanelShow")
  local idxStack = _GetEndEventIndex(guideCfg.EndEvent, "evtStackUIOpen")
  if not idxRank or not idxStack then
    return false
  end
  return guideCfg.NextGuideId[idxStack] == -2
end

-- Original source @GuideModule_OS.lua, lines 383-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:TryEndCurrentStepOnMissingClickTarget]
GuideModule_OS.TryEndCurrentStepOnMissingClickTarget__L383_421 = function(guideClickId, reason)
  logerror("[GuideModule_OS] missing click target, guideClickId=", guideClickId, "reason=", reason)
  if not GuideModule_OS.bAutoEndOnMissingClickTarget then
    logwarning("[GuideModule_OS] auto EndGuide(-2) disabled, guide may stall")
    return false
  end
  local guideField = Module.Guide and Module.Guide.Field
  if not guideField then
    logwarning("[GuideModule_OS] Guide.Field nil, cannot EndGuide")
    return false
  end
  local guideData = guideField:GetCurGuideData()
  if not guideData then
    logwarning("[GuideModule_OS] no curGuideData, cannot EndGuide")
    return false
  end
  local guideCfg = guideData:GetGuideCfg()
  if _IsRankEntryWeakClickAwaitingPanelShow(guideCfg) then
    logwarning("[GuideModule_OS] missing click target on rank-entry WeakClick, skip stack -2 branch, guideId=", guideData:GetGuideId(), "guideClickId=", guideClickId)
    return false
  end
  local failIdx = _FindNextGuideFailBranchIdx(guideCfg and guideCfg.NextGuideId)
  if not failIdx then
    logerror("[GuideModule_OS] no -2 in NextGuideId, guideId=", guideData:GetGuideId(), "stage=", guideCfg and guideCfg.GuideStageId)
    return false
  end
  logerror("[GuideModule_OS] EndGuide fail branch idx=", failIdx, "nextId=-2", "guideId=", guideData:GetGuideId(), "guideClickId=", guideClickId)
  guideData:EndGuide(failIdx)
  return true
end

-- Original source @GuideModule_OS.lua, lines 423-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:CheckSafeHouseIsTop]
GuideModule_OS.CheckSafeHouseIsTop = function()
  if not Module.Guide or not Module.Guide.Field then
    return false
  end
  if Module.Guide.Field.loadingUINumUpSafeHouse > 0 then
    return false
  end
  local stackCount = Facade.UIManager:GetStackUICount()
  if stackCount == 1 then
    return true
  end
  if not DirectLoginLogic.IsV2() then
    return false
  end
  local curStackUIId = Facade.UIManager:GetCurrentStackUIId()
  local bV2HallTop = curStackUIId == UIName2ID.IrisWorldEntryMainPanel or curStackUIId == UIName2ID.BattlefieldEntryMainPanel
  if not bV2HallTop then
    return false
  end
  if stackCount == 2 then
    loginfo("[GuideModule_OS] CheckSafeHouseIsTop v2 hall ok, uiNavId=", curStackUIId, "stackCount=2")
    return true
  end
  loginfo("[GuideModule_OS] CheckSafeHouseIsTop v2 reject, stackCount=", stackCount)
  return false
end

-- Original source @GuideModule_OS.lua, lines 554-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_InstallMpPrepareRegionLayoutHook>.<upvalue:_ScheduleMpStartWeakClickLayoutRefresh>.<upvalue:_RefreshMpStartWeakClickIfGuiding>.<upvalue:_GetCurMpHallStartWeakClickId>
GuideModule_OS.Install = function()
  local guideField = Module.Guide and Module.Guide.Field
  local guideData = guideField and guideField:GetCurGuideData()
  if not guideData then
    return nil
  end
  local guideCfg = guideData:GetGuideCfg()
  local clickId = guideCfg and tonumber(guideCfg.Args)
  if not clickId or not _ClickCfgTargetsMpHallStartBtn(clickId) then
    return nil
  end
  if not _DoesClickMatchCurGuideStep(guideData, clickId) then
    return nil
  end
  return clickId
end

-- Original source @GuideModule_OS.lua, lines 698-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_StartMpMainInAnimPoll>.<upvalue:_GetBattlefieldEntryMainPanel>
GuideModule_OS.Install__L698_705 = function()
  local panelWeak = Facade.UIManager:GetStackUIByUINavId(UIName2ID.BattlefieldEntryMainPanel)
  local panel = panelWeak and getfromweak(panelWeak) or nil
  if not panel or hasdestroy(panel) then
    return nil
  end
  return panel
end

-- Original source @GuideModule_OS.lua, lines 778-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_InstallMpPrepareRegionLayoutHook>.<upvalue:_ScheduleMpStartWeakClickLayoutRefresh>.<upvalue:_RefreshMpStartWeakClickIfGuiding>.<upvalue:_ReopenMpStartWeakClickUI>
GuideModule_OS.Install__L778_793 = function(clickId)
  if not Module.Guide then
    return
  end
  clickId = clickId or _GetCurMpHallStartWeakClickId()
  if not clickId then
    return
  end
  Module.Guide:CloseGuideWeakClickUINew(clickId)
  Module.Guide:CloseGuideHDWeakClickUI(clickId)
  if IsHD() then
    Module.Guide:OpenGuideHDWeakClickUI(clickId)
  else
    Module.Guide:OpenGuideWeakClickUINew(clickId)
  end
end

-- Original source @GuideModule_OS.lua, lines 795-815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_InstallMpPrepareRegionLayoutHook>.<upvalue:_ScheduleMpStartWeakClickLayoutRefresh>.<upvalue:_RefreshMpStartWeakClickIfGuiding>
GuideModule_OS.Install__L795_815 = function()
  if not Module.Guide then
    return
  end
  if _bMpStartWeakClickLayoutRefreshDone then
    return
  end
  local clickId = _GetCurMpHallStartWeakClickId()
  if not clickId then
    return
  end
  _bMpStartWeakClickLayoutRefreshDone = true
  if not IsHD() then
    loginfo("[GuideModule_OS] skip mp start weakclick reopen on mobile, clickId=", clickId)
    return
  end
  loginfo("[GuideModule_OS] refresh mp hall start weakclick after layout settle, clickId=", clickId)
  _LogMpStartBtnGlobalPos("refresh weakclick " .. tostring(clickId))
  _ReopenMpStartWeakClickUI(clickId)
end

-- Original source @GuideModule_OS.lua, lines 817-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_InstallMpPrepareRegionLayoutHook>.<upvalue:_ScheduleMpStartWeakClickLayoutRefresh>
GuideModule_OS.Install__L817_842 = function(delay, source, retryLeft)
  if not IsHD() then
    return
  end
  if _bMpStartWeakClickLayoutRefreshDone then
    return
  end
  _mpStartWeakClickRefreshGen = _mpStartWeakClickRefreshGen + 1
  local gen = _mpStartWeakClickRefreshGen
  retryLeft = retryLeft or 8
  Timer.DelayCall(delay or 0.1, function()
    if gen ~= _mpStartWeakClickRefreshGen then
      return
    end
    if not _IsMpHallStartBtnReady() then
      return
    end
    if not _IsMpPrepareRegionLayoutReady() and 0 < retryLeft then
      loginfo("[GuideModule_OS] defer mp weakclick layout refresh, prepare anim playing, source=", tostring(source), "retryLeft=", retryLeft)
      _ScheduleMpStartWeakClickLayoutRefresh(0.1, source, retryLeft - 1)
      return
    end
    _RefreshMpStartWeakClickIfGuiding()
  end)
end

-- Original source @GuideModule_OS.lua, lines 844-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_MarkMpMainShowAnimFinished>
GuideModule_OS.Install__L844_853 = function(source)
  if _bMpMainShowAnimFinished then
    return
  end
  _bMpMainShowAnimFinished = true
  loginfo("[GuideModule_OS] mp main panel show anim finish, source=", tostring(source))
  if IsHD() then
    _ScheduleMpStartWeakClickLayoutRefresh(0.05, "main anim finish " .. tostring(source))
  end
end

-- Original source @GuideModule_OS.lua, lines 856-880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_InstallMpMainPanelAnimFinishBridge>
GuideModule_OS.Install__L856_880 = function()
  local BattlefieldEntryMainPanel = require("DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.BattlefieldEntryMainPanel")
  if BattlefieldEntryMainPanel._OS_MpMainAnimFinishBridge then
    return
  end
  BattlefieldEntryMainPanel._OS_MpMainAnimFinishBridge = true
  local BattlefieldEntryConfig = require("DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig")
  local origOnAnimFinished = BattlefieldEntryMainPanel.OnAnimFinished

  function BattlefieldEntryMainPanel:OnAnimFinished(anim)
    local mainIn = _GetMpMainInAnim(self)
    local bMainInDone = mainIn and anim == mainIn
    if bMainInDone and self.WBP_Hall_Battle_Main_In ~= mainIn then
      self.WBP_Hall_Battle_Main_In = mainIn
    end
    if bMainInDone then
      BattlefieldEntryConfig.evtMainPanelShowAnimFinish:Invoke()
    end
    if origOnAnimFinished then
      origOnAnimFinished(self, anim)
    end
  end

  loginfo("[GuideModule_OS] patched BattlefieldEntryMainPanel.OnAnimFinished (Main_in alias)")
end

-- Original source @GuideModule_OS.lua, lines 882-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_InstallMpMainInPlayHook>
GuideModule_OS.Install__L882_899 = function()
  local BattlefieldEntryMainPanel = require("DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.BattlefieldEntryMainPanel")
  if BattlefieldEntryMainPanel._OS_MpMainInPlayHook then
    return
  end
  BattlefieldEntryMainPanel._OS_MpMainInPlayHook = true
  local origLayerReset = BattlefieldEntryMainPanel._OnLayerBinaryKeyReset

  function BattlefieldEntryMainPanel:_OnLayerBinaryKeyReset()
    _bMpMainInAnimStarted = true
    loginfo("[GuideModule_OS] mp main in anim play requested")
    if origLayerReset then
      origLayerReset(self)
    end
  end

  loginfo("[GuideModule_OS] patched BattlefieldEntryMainPanel._OnLayerBinaryKeyReset")
end

-- Original source @GuideModule_OS.lua, lines 901-941.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_StartMpMainInAnimPoll>
GuideModule_OS.Install__L901_941 = function()
  local BattlefieldEntryConfig = require("DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig")
  _mpMainAnimPollGen = _mpMainAnimPollGen + 1
  local pollGen = _mpMainAnimPollGen
  local pollIdx = 0
  local maxPoll = 60

  local function poll()
    if pollGen ~= _mpMainAnimPollGen or _bMpMainShowAnimFinished then
      return
    end
    pollIdx = pollIdx + 1
    local panel = _GetBattlefieldEntryMainPanel()
    if panel then
      if panel.IsAnyAnimationPlayingRealtime then
        if panel:IsAnyAnimationPlayingRealtime() then
          _bMpMainInAnimStarted = true
        elseif _bMpMainInAnimStarted then
          loginfo("[GuideModule_OS] mp main in anim poll detected finish, tryIdx=", pollIdx)
          BattlefieldEntryConfig.evtMainPanelShowAnimFinish:Invoke()
          return
        end
      end
      if _bMpMainInAnimStarted then
        local mainIn = _GetMpMainInAnim(panel)
        if mainIn and panel.IsAnimationPlaying and not panel:IsAnimationPlaying(mainIn) then
          loginfo("[GuideModule_OS] mp main in anim poll detected skip/end, tryIdx=", pollIdx)
          BattlefieldEntryConfig.evtMainPanelShowAnimFinish:Invoke()
          return
        end
      end
    end
    if pollIdx >= maxPoll then
      logwarning("[GuideModule_OS] mp main in anim poll timeout, force evtMainPanelShowAnimFinish")
      BattlefieldEntryConfig.evtMainPanelShowAnimFinish:Invoke()
      return
    end
    Timer.DelayCall(0.1, poll)
  end

  Timer.DelayCall(0.1, poll)
end

-- Original source @GuideModule_OS.lua, lines 943-984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>.<upvalue:_InstallMpPrepareRegionLayoutHook>
GuideModule_OS.Install__L943_984 = function()
  if not IsHD() then
    return
  end
  if GuideModule_OS._mpPrepareRegionLayoutHookInstalled then
    return
  end
  local ok, err = pcall(function()
    local HallPrepareRegionHD = require("DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD")
    if HallPrepareRegionHD._OS_MpStartWeakClickLayoutHook then
      GuideModule_OS._mpPrepareRegionLayoutHookInstalled = true
      return
    end
    HallPrepareRegionHD._OS_MpStartWeakClickLayoutHook = true
    local origOnAnimFinished = HallPrepareRegionHD.OnAnimFinished
    
    function HallPrepareRegionHD:OnAnimFinished(anim)
      if origOnAnimFinished then
        origOnAnimFinished(self, anim)
      end
      if self._bIsMp then
        _ScheduleMpStartWeakClickLayoutRefresh(0.05, "prepare region anim finish")
      end
    end
    
    local origSkipAll = HallPrepareRegionHD.SkipAllAnimation
    
    function HallPrepareRegionHD:SkipAllAnimation()
      if origSkipAll then
        origSkipAll(self)
      end
      if self._bIsMp then
        _ScheduleMpStartWeakClickLayoutRefresh(0.05, "prepare region skip all")
      end
    end
    
    loginfo("[GuideModule_OS] patched HallPrepareRegionHD layout hooks for mp start weakclick")
  end)
  if not ok then
    logerror("[GuideModule_OS] _InstallMpPrepareRegionLayoutHook FAILED, err=", tostring(err))
    return
  end
  GuideModule_OS._mpPrepareRegionLayoutHookInstalled = true
end

-- Original source @GuideModule_OS.lua, lines 986-1010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainPanelAnimFinishGate>
GuideModule_OS.Install__L986_1010 = function()
  local BattlefieldEntryConfig = require("DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig")
  if GuideModule_OS._mpMainAnimFinishGateInstalled then
    return
  end
  GuideModule_OS._mpMainAnimFinishGateInstalled = true
  _InstallMpMainPanelAnimFinishBridge()
  _InstallMpMainInPlayHook()
  BattlefieldEntryConfig.evtMainPanelOpen:AddListener(function()
    if IsHD() then
      _InstallMpPrepareRegionLayoutHook()
    end
    _bMpMainShowAnimFinished = false
    _bMpMainInAnimStarted = false
    _bMpStartWeakClickLayoutRefreshDone = false
    _mpStartWeakClickRefreshGen = _mpStartWeakClickRefreshGen + 1
    loginfo("[GuideModule_OS] mp main panel open, reset anim finish gate")
    _StartMpMainInAnimPoll()
  end)
  BattlefieldEntryConfig.evtMainPanelShowAnimFinish:AddListener(function()
    _MarkMpMainShowAnimFinished("evt")
  end)
  loginfo("[GuideModule_OS] mp main panel anim finish gate installed")
end

-- Original source @GuideModule_OS.lua, lines 1136-1163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_WrapClickOpenMethod>
GuideModule_OS.Install__L1136_1163 = function(GuideLogic, cls, methodName)
  local orig = cls[methodName]
  if not orig then
    logwarning("[GuideModule_OS] method missing", methodName)
    return
  end
  cls[methodName] = function(self, guideClickId, ...)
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
end

-- Original source @GuideModule_OS.lua, lines 1165-1201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:InstallGuideLogic].<upvalue:_InstallStage2GuideTraceHooks>
GuideModule_OS.InstallGuideLogic__L1165_1201 = function(GuideLogic)
  if GuideLogic._OS_Stage2GuideTraceInstalled then
    return
  end
  GuideLogic._OS_Stage2GuideTraceInstalled = true
  local origDoEndGuide = GuideLogic.DoEndGuide

  function GuideLogic.DoEndGuide(nextGuideId, idx)
    local curGuideId = Module.Guide.Field:GetCurGuideId()
    if _IsStage2GuideId(curGuideId) then
      _LogStage2("DoEndGuide", "cur=", curGuideId, "next=", nextGuideId, "idx=", idx)
    end
    return origDoEndGuide(nextGuideId, idx)
  end

  local origRealStart = GuideLogic._RealStartGuide

  function GuideLogic._RealStartGuide(guideId)
    if _IsStage2GuideId(guideId) then
      _LogStage2("_RealStartGuide", "guideId=", guideId, "stackTop=", Facade.UIManager:GetCurrentStackUIId())
    end
    return origRealStart(guideId)
  end

  GuideConfig.EGuideEvent.evtSandBoxOpenBegin:AddListener(function()
    if not GuideLogic.IsGuiding() then
      return
    end
    local curGuideId = _GetCurGuideId()
    if _IsStage2GuideId(curGuideId) then
      _LogStage2("evtSandBoxOpenBegin", "curGuideId=", curGuideId, "damReady=", _IsSandBoxDamClickReady())
    end
  end)
  loginfo("[GuideModule_OS] stage2 guide trace hooks installed")
end

-- Original source @GuideModule_OS.lua, lines 1203-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:InstallGuideLogic].<upvalue:_InstallDoStopAllGuideShowUIFix>
GuideModule_OS.InstallGuideLogic__L1203_1219 = function(GuideLogic)
  if GuideLogic._OS_DoStopAllGuideShowUIFix then
    return
  end
  GuideLogic._OS_DoStopAllGuideShowUIFix = true
  local origDoStopAllGuide = GuideLogic.DoStopAllGuide

  function GuideLogic.DoStopAllGuide(bResetWidget)
    local guideField = Module.Guide and Module.Guide.Field
    if guideField and guideField.curShowUIFlags and #guideField.curShowUIFlags > 0 then
      logwarning("[GuideModule_OS] DoStopAllGuide clear curShowUIFlags, flags=", table.concat(guideField.curShowUIFlags, ","))
      guideField:ClearCurShowUIState()
    end
    return origDoStopAllGuide(bResetWidget)
  end

  loginfo("[GuideModule_OS] patched DoStopAllGuide to clear OnlyGuidingAndStack on abort")
end

-- Original source @GuideModule_OS.lua, lines 1274-1301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:InstallGuideLogic].<upvalue:_InstallStage73WeakClickWatchdogHooks>
GuideModule_OS.InstallGuideLogic__L1274_1301 = function(GuideLogic)
  _guideLogicForWatchdog = GuideLogic
  local GuideDataWeakClick = require("DFM.Business.Module.GuideModule.Data.GuideDataWeakClick")
  local origOnStartGuide = GuideDataWeakClick.OnStartGuide

  function GuideDataWeakClick:OnStartGuide()
    origOnStartGuide(self)
    local guideId = self:GetGuideId()
    local guideCfg = self:GetGuideCfg()
    if _IsMobileSolRankStage73WeakClickNeedWatchdog(guideCfg) then
      _StartStage73WeakClickWatchdog(guideId)
    end
  end

  local origDoEndGuide = GuideLogic.DoEndGuide

  function GuideLogic.DoEndGuide(nextGuideId, idx)
    _CancelStage73WeakClickWatchdog()
    return origDoEndGuide(nextGuideId, idx)
  end

  local origDoStopAllGuide = GuideLogic.DoStopAllGuide

  function GuideLogic.DoStopAllGuide(bResetWidget)
    _CancelStage73WeakClickWatchdog()
    return origDoStopAllGuide(bResetWidget)
  end

  loginfo("[GuideModule_OS] stage73 WeakClick watchdog hooks installed, sec=", GuideModule_OS.kMobileSolRankStage73WeakClickWatchdogSec)
end

-- Original source @GuideModule_OS.lua, lines 1306-1334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:InstallGuideLogic]
GuideModule_OS.InstallGuideLogic__L1306_1334 = function(GuideLogic)
  _MergeGetWidgetFuncs()
  _InstallLoadoutGuideProxyRefresh()
  _InstallDoStopAllGuideShowUIFix(GuideLogic)
  _InstallStage2GuideTraceHooks(GuideLogic)
  _InstallStage73WeakClickWatchdogHooks(GuideLogic)
  local origGetWidgetByConfig = GuideLogic.GetWidgetByConfig

  function GuideLogic.GetWidgetByConfig(cfg)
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

  function GuideLogic.CheckSafeHouseIsTop()
    if Module.Guide.Field.loadingUINumUpSafeHouse > 0 then
      return
    end
    return GuideModule_OS.CheckSafeHouseIsTop()
  end

  loginfo("[GuideModule_OS] InstallGuideLogic done")
end

-- Original source @GuideModule_OS.lua, lines 1371-1407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallStackUIChangedPatch>
GuideModule_OS.Install__L1371_1407 = function()
  local GuideEvtLogic = require("DFM.Business.Module.GuideModule.GuideEvtLogic")
  if GuideEvtLogic._OnStackUIChanged_OS_Patched then
    return
  end

  function GuideEvtLogic._OnStackUIChanged(uiNavId, OpType)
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

  GuideEvtLogic._OnStackUIChanged_OS_Patched = true
  loginfo("[GuideModule_OS] patched GuideEvtLogic._OnStackUIChanged (rank entry weak-click)")
end

-- Original source @GuideModule_OS.lua, lines 1411-1442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMsgDispatcherInitOrderPatch>
GuideModule_OS.Install__L1411_1442 = function()
  local GuideEvtLogic = require("DFM.Business.Module.GuideModule.GuideEvtLogic")
  if GuideEvtLogic._OS_MsgDispatcherPatchInstalled then
    return
  end
  local origInit = GuideEvtLogic.InitMsgDispatcher

  function GuideEvtLogic.InitMsgDispatcher()
    if GuideEvtLogic._osMsgDispatcherInited then
      return
    end
    origInit()
    GuideEvtLogic._osMsgDispatcherInited = true
  end

  local origBind = GuideEvtLogic.BindLuaEventsGlobal

  function GuideEvtLogic.BindLuaEventsGlobal()
    GuideEvtLogic.InitMsgDispatcher()
    origBind()
  end

  local origOnGuideMsg = GuideEvtLogic.OnGuideMsg

  function GuideEvtLogic.OnGuideMsg(sig, ...)
    if not GuideEvtLogic._osMsgDispatcherInited then
      GuideEvtLogic.InitMsgDispatcher()
    end
    return origOnGuideMsg(sig, ...)
  end

  GuideEvtLogic._OS_MsgDispatcherPatchInstalled = true
  loginfo("[GuideModule_OS] patched InitMsgDispatcher init-before-bind order")
end

-- Original source @GuideModule_OS.lua, lines 1449-1481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>.<upvalue:_InstallMpMainGuideMa2GapPatch>
GuideModule_OS.Install__L1449_1481 = function()
  local GuideEvtLogic = require("DFM.Business.Module.GuideModule.GuideEvtLogic")
  if GuideEvtLogic._OS_MpMainGuideMa2GapPatched then
    return
  end
  GuideEvtLogic._OS_MpMainGuideMa2GapPatched = true
  local trunkShowBegin = GuideEvtLogic._OnMpMainPanelShowBegin

  function GuideEvtLogic._OnMpMainPanelShowBegin()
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

  local trunkOpen = GuideEvtLogic._OnMpMainUIOpen

  function GuideEvtLogic._OnMpMainUIOpen()
    trunkOpen()
    local gf = Facade.GameFlowManager:GetCurrentGameFlow()
    if gf ~= EGameFlowStageType.Lobby and gf ~= EGameFlowStageType.ModeHallToLobby then
      return
    end
    loginfo("[GuideModule_OS] MpMainGuide retry after evtMainPanelOpen, gf=", gf)
    GuideEvtLogic._TryStartMpMainGuide("OnMpMainUIOpen.osRetry")
  end

  loginfo("[GuideModule_OS] patched MpMainGuide Ma2 prefetch gap + post-intro retry")
end

-- Original source @GuideModule_OS.lua, lines 1483-1493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install].<upvalue:_DoInstall>
GuideModule_OS.Install__L1483_1493 = function(GuideLogic, GuideModuleCls)
  GuideModule_OS.InstallGuideLogic(GuideLogic)
  _InstallMpMainPanelAnimFinishGate()
  _InstallMsgDispatcherInitOrderPatch()
  _InstallStackUIChangedPatch()
  _InstallMpMainGuideMa2GapPatch()
  for _, methodName in ipairs(kClickOpenMethodNames) do
    _WrapClickOpenMethod(GuideLogic, GuideModuleCls, methodName)
  end
  loginfo("[GuideModule_OS] Install done")
end

-- Original source @GuideModule_OS.lua, lines 1495-1500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideModule_OS][string:Install]
GuideModule_OS.Install__L1495_1500 = function(GuideLogic, GuideModuleCls)
  local ok, err = pcall(_DoInstall, GuideLogic, GuideModuleCls)
  if not ok then
    logerror("[GuideModule_OS] Install FAILED, err=", tostring(err))
  end
end

return GuideModule_OS
