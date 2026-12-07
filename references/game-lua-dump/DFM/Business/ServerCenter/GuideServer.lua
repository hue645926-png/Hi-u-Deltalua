-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.GuideServer
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideServer = {}

-- Original source =?, lines 19-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:OnGameFlowChangeLeave].<upvalue:(*no name)>
GuideServer.OnGameFlowChangeLeave = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[GuideServer]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 103-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:Ctor]
GuideServer.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = {}
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "GuideServer.evtNewPlayerGuidePassed"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtNewPlayerGuidePassed = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "GuideServer.evtWaitServerGuideDataStateUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtWaitServerGuideDataStateUpdate = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "GuideServer.evtSkipGuideStage"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSkipGuideStage = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "GuideServer.evtSkipAllGuide"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSkipAllGuide = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "GuideServer.evtStopAllGuide"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStopAllGuide = L2_1
  A0_1.Events = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "GuideDisableOpItemConfig"
  L1_1 = L1_1(L2_1, L3_1)
  A0_1.tableGuideDisableOpItemConfig = L1_1
  L1_1 = {}
  A0_1.matchCountDict = L1_1
  L1_1 = {}
  A0_1.needSkipGuideList = L1_1
  A0_1.bNeedSkipAll = false
  A0_1.newPlayerGuideStage = nil
  A0_1.waitServerUpdateGuideDataNum = 0
  L1_1 = {}
  A0_1.waitFlags = L1_1
  A0_1.bInitData = false
  A0_1.lastGameResult = 0
  A0_1._bNeedFetchDataOnLeaveGame = false
  A0_1._lastResetItemList = nil
  A0_1.curGuideStageFromLogin = nil
  A0_1.playerAccountBatch = 999
  A0_1.playingStageId = nil
  L1_1 = _UPVALUE1_
  A0_1.forceGuideList = L1_1
  A0_1._lastFetchStructTutorialTime = nil
  L1_1 = {}
  A0_1._traceStructTutorialStageIds = L1_1
  L1_1 = {}
  A0_1._structedGuideTriggerCount = L1_1
  L1_1 = {}
  A0_1.mapStructTutorialId2GuideStageId = L1_1
  L1_1 = {}
  A0_1.mapGuideStageId2StructTutorialId = L1_1
  A0_1.bIntentReflowNewPlayerMatch = false
  A0_1.bIntentReflowNewPlayerMatch_Retry = false
  A0_1.reflowNewPlayerSessionSeed = 0
  A0_1.currentReflowNewPlayerSessionId = nil
  L2_1 = A0_1
  L1_1 = A0_1.AddListeners
  L1_1(L2_1)
  L1_1 = IsPS5Family
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = IsXboxSeries
    L1_1 = L1_1()
    if not L1_1 then
      goto lbl_76
    end
  end
  A0_1._hasGuideAchievementBeenGranted = false
  ::lbl_76::
  A0_1.bDisableItemOp = true
end

-- Original source =?, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsGuideEnable]
GuideServer.IsGuideEnable = function(A0_1)
  local L1_1
  L1_1 = A0_1.FlagEnableGuide
  return L1_1
end

-- Original source =?, lines 164-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:OnInitServer]
GuideServer.OnInitServer = function(A0_1)
  local L1_1
end

-- Original source =?, lines 167-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:OnDestroyServer]
GuideServer.OnDestroyServer = function(A0_1)
  local L1_1, L2_1, L3_1
  A0_1.newPlayerGuideStage = nil
  A0_1.playerAccountBatch = 999
  A0_1.waitServerUpdateGuideDataNum = 0
  L1_1 = {}
  A0_1.waitFlags = L1_1
  A0_1.bInitData = false
  A0_1.lastGameResult = 0
  L1_1 = {}
  A0_1.matchCountDict = L1_1
  L1_1 = {}
  A0_1.needSkipGuideList = L1_1
  A0_1.bNeedSkipAll = false
  A0_1._bNeedFetchDataOnLeaveGame = false
  A0_1._lastResetItemList = nil
  A0_1.bIntentReflowNewPlayerMatch = false
  A0_1.bIntentReflowNewPlayerMatch_Retry = false
  A0_1.reflowNewPlayerSessionSeed = 0
  A0_1.currentReflowNewPlayerSessionId = nil
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveAllNtfListenerByCaller
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 192-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:AddListeners]
GuideServer.AddListeners = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = FlagOnlyClient
  if L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSGuildPassedNtf"
  L4_1 = A0_1._OnCSGuidePassedNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSGuideSkipStageNtf"
  L4_1 = A0_1._OnCSGuideSkipStageNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSPlayerStructTriggerGuideNtf"
  L4_1 = A0_1._OnCSPlayerStructTriggerGuideNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 200-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:OnGameFlowChangeEnter]
GuideServer.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
  end
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckMainFlowSOL
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.NextForceSkipSeamless
    if L2_1 then
      _UPVALUE1_.LastInGameSuccess = false
    end
  end
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Game
  if A1_1 == L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.ResetNextForceSkipSeamless
    L2_1(L3_1)
  end
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.SafeHouse
  if A1_1 ~= L2_1 then
    L2_1 = EGameFlowStageType
    L2_1 = L2_1.Lobby
    if A1_1 ~= L2_1 then
      L2_1 = EGameFlowStageType
      L2_1 = L2_1.ModeHall
      if A1_1 ~= L2_1 then
        L2_1 = Facade
        L2_1 = L2_1.GameFlowManager
        L3_1 = L2_1
        L2_1 = L2_1.CheckIsInFrontEnd
        L4_1 = A1_1
        L2_1 = L2_1(L3_1, L4_1)
        if not L2_1 then
          goto lbl_51
        end
      end
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1._EndReflowNewPlayerSession
  L4_1 = "OnGameFlowChangeEnter"
  L5_1 = tostring
  L6_1 = A1_1
  L5_1 = L5_1(L6_1)
  L4_1 = L4_1 .. L5_1
  L2_1(L3_1, L4_1)
  ::lbl_51::
end

-- Original source =?, lines 224-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:OnGameFlowChangeLeave]
GuideServer.OnGameFlowChangeLeave__L224_247 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
  end
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Game
  if A1_1 == L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "对局结束，更新引导状态"
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1._InitGuideData
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1.RequestSolMatchCountInfo
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1.RequestMpUpdateRoleInfoData
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1._RequestStructGuideIds
    L2_1(L3_1)
    A0_1._bNeedFetchDataOnLeaveGame = false
    L3_1 = A0_1
    L2_1 = A0_1._EndReflowNewPlayerSession
    L4_1 = "OnGameFlowChangeLeave"
    L5_1 = tostring
    L6_1 = A1_1
    L5_1 = L5_1(L6_1)
    L4_1 = L4_1 .. L5_1
    L2_1(L3_1, L4_1)
  else
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.CheckMainFlowSOL
    L4_1 = A1_1
    L2_1 = L2_1(L3_1, L4_1)
    if not L2_1 then
      L2_1 = EGameFlowStageType
      L2_1 = L2_1.Lobby
      if A1_1 ~= L2_1 then
        goto lbl_45
      end
    end
    L3_1 = A0_1
    L2_1 = A0_1._RequestStructGuideIds
    L2_1(L3_1)
  end
  ::lbl_45::
end

-- Original source =?, lines 252-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:FetchServerData]
GuideServer.FetchServerData = function(A0_1)
  local L1_1, L2_1
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = Server
    L1_1 = L1_1.RoleInfoServer
    L2_1 = L1_1
    L1_1 = L1_1.FetchSeasonTotalData
    L1_1(L2_1)
  end
  L1_1 = A0_1.FlagEnableGuide
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.SkipNewPlayerGuide
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.FlagEnableGuide
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.FlagOnlyClient
  if L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1._InitGuideData
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.RequestSolMatchCountInfo
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.RequestMpUpdateRoleInfoData
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RequestStructGuideIds
  L1_1(L2_1)
end

-- Original source =?, lines 277-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_OnCSGuidePassedNtf]
GuideServer.OnCSGuidePassedNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "后端新手引导进度更新，上一个阶段"
  L4_1 = A1_1.passed_guide_stage_id
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentGameFlow
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.EGameFlowStageType
  L3_1 = L3_1.Game
  if L2_1 == L3_1 then
    L2_1 = _ENV
    L3_1 = "_OnCSGuidePassedNtf, gameFlow == Game, 延迟拉取协议"
    L2_1(L3_1)
    A0_1._bNeedFetchDataOnLeaveGame = true
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1._InitGuideData
  L2_1(L3_1)
end

-- Original source =?, lines 288-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_OnCSGuideSkipStageNtf]
GuideServer.OnCSGuideSkipStageNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = "后端通知跳过新手引导阶段："
  L4_1 = A1_1.skip_stage
  L4_1 = #L4_1
  L5_1 = A1_1.skip_all
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.pairs
  L3_1 = A1_1.skip_stage
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _ENV
    L8_1 = "----skip"
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
    L7_1 = _UPVALUE1_.table
    L7_1 = L7_1.contains
    L8_1 = A0_1.needSkipGuideList
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if not L7_1 then
      L7_1 = _UPVALUE1_.table
      L7_1 = L7_1.insert
      L8_1 = A0_1.needSkipGuideList
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
  end
  L2_1 = A1_1.skip_all
  if L2_1 then
    L2_1 = A1_1.skip_all
    A0_1.bNeedSkipAll = L2_1
  end
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtSkipGuideStage
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1.skip_stage
  L5_1 = A1_1.skip_all
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 305-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_RebuildStructTutorialIdMapping]
GuideServer.RebuildStructTutorialIdMapping = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1._traceStructTutorialStageIds
  L1_1 = #L1_1
  if L1_1 == 0 then
    return
  end
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "GuideStructuredConfig"
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "_RebuildStructTutorialIdMapping: GuideStructuredConfig table is nil"
    L2_1(L3_1)
    return
  end
  L2_1 = {}
  A0_1.mapGuideStageId2StructTutorialId = L2_1
  L2_1 = {}
  A0_1.mapStructTutorialId2GuideStageId = L2_1
  L2_1 = pairs
  L3_1 = A0_1._traceStructTutorialStageIds
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L1_1[L6_1]
    L8_1 = A0_1.mapGuideStageId2StructTutorialId
    L9_1 = L7_1.GuideStageConfigId
    L8_1[L9_1] = L6_1
    L8_1 = A0_1.mapStructTutorialId2GuideStageId
    L9_1 = L7_1.GuideStageConfigId
    L8_1[L6_1] = L9_1
  end
end

-- Original source =?, lines 324-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_OnCSPlayerStructTriggerGuideNtf]
GuideServer.OnCSPlayerStructTriggerGuideNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = {}
  L3_1 = _ENV
  L4_1 = "_OnCSPlayerStructTriggerGuideNtf"
  L5_1 = A1_1.trigger_guide
  L5_1 = #L5_1
  L6_1 = A1_1.need_hide_guide
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = A1_1.need_hide_guide
  if L3_1 == true then
    L3_1 = _ENV
    L4_1 = "hide struct guide 1"
    L3_1(L4_1)
    L4_1 = A0_1
    L3_1 = A0_1._ReportStructGuidesTrigger
    L5_1 = A1_1.trigger_guide_info
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = _UPVALUE1_.pairs
  L4_1 = A1_1.trigger_guide_info
  if not L4_1 then
    L4_1 = {}
  end
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _ENV
    L9_1 = "--trigger "
    L10_1 = L7_1.structed_guide_id
    L11_1 = L7_1.trigger_cnt
    L8_1(L9_1, L10_1, L11_1)
    L8_1 = _UPVALUE1_.table
    L8_1 = L8_1.insert
    L9_1 = L2_1
    L10_1 = L7_1.structed_guide_id
    L8_1(L9_1, L10_1)
    L9_1 = A0_1
    L8_1 = A0_1._SetStructGuideTriggerCount
    L10_1 = L7_1.structed_guide_id
    L11_1 = L7_1.trigger_cnt
    L8_1(L9_1, L10_1, L11_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1.AddStructTutorialIds
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 348-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_RequestStructGuideIds]
GuideServer.RequestStructGuideIds = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = pb
  L1_1 = L1_1.CSGetPlayerStructTriggerGuideDataReq
  L2_1 = L1_1
  L1_1 = L1_1.New
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.Request

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.need_hide_guide
      if L1_2 == true then
        L1_2 = _UPVALUE0_
        L2_2 = "hide struct guide 2"
        L1_2(L2_2)
        L1_2 = A0_1
        L2_2 = L1_2
        L1_2 = L1_2._ReportStructGuidesTrigger
        L3_2 = A0_2.trigger_guide_info
        L1_2(L2_2, L3_2)
        return
      end
      L1_2 = _UPVALUE0_
      L2_2 = "_RequestStructGuideIds success"
      L1_2(L2_2)
      L1_2 = {}
      L2_2 = pairs
      L3_2 = A0_2.trigger_guide_info
      if not L3_2 then
        L3_2 = {}
      end
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = _UPVALUE0_
        L8_2 = "--trigger "
        L9_2 = L6_2.structed_guide_id
        L10_2 = L6_2.trigger_cnt
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L1_2
        L9_2 = L6_2.structed_guide_id
        L7_2(L8_2, L9_2)
        L7_2 = A0_1
        L8_2 = L7_2
        L7_2 = L7_2._SetStructGuideTriggerCount
        L9_2 = L6_2.structed_guide_id
        L10_2 = L6_2.trigger_cnt
        L7_2(L8_2, L9_2, L10_2)
      end
      L2_2 = {}
      A0_1._traceStructTutorialStageIds = L2_2
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2.AddStructTutorialIds
      L4_2 = L1_2
      L2_2(L3_2, L4_2)
    else
      L1_2 = _UPVALUE3_
      L2_2 = "_RequestStructGuideIds 失败"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 380-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_SetStructGuideTriggerCount]
GuideServer.SetStructGuideTriggerCount = function(A0_1, A1_1, A2_1)
  local L3_1
  if not A2_1 then
    A2_1 = -1
  end
  L3_1 = A0_1._structedGuideTriggerCount
  L3_1[A1_1] = A2_1
end

-- Original source =?, lines 385-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:GetStructGuideTriggerCount]
GuideServer.GetStructGuideTriggerCount = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._structedGuideTriggerCount
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L2_1 = -1
  end
  return L2_1
end

-- Original source =?, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:DoRequestStructGuideIds]
GuideServer.DoRequestStructGuideIds = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._RequestStructGuideIds
  L1_1(L2_1)
end

-- Original source =?, lines 396-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_ReportStructGuidesTrigger]
GuideServer.ReportStructGuidesTrigger = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if A1_1 then
    L3_1 = #A1_1
    if L3_1 ~= 0 then
      goto lbl_10
    end
  end
  L3_1 = _ENV
  L4_1 = "_ReportStructGuideTrigger displayGuideInfo is empty"
  L3_1(L4_1)
  do return end
  ::lbl_10::
  if not A2_1 then
    L3_1 = {}
    A2_1 = L3_1
  end
  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSPlayerStructedTriggerGuideDisplayReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.display_guide_info = A1_1
  L5_1 = L3_1
  L4_1 = L3_1.Request

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      L2_2 = "_ReportStructGuideTrigger success..."
      L1_2(L2_2)
      L1_2 = _UPVALUE1_.onReportSuccess
      if L1_2 then
        L1_2 = _UPVALUE1_.onReportSuccess
        L2_2 = A0_2
        L1_2(L2_2)
      end
    else
      L1_2 = _UPVALUE2_
      L2_2 = "_ReportStructGuideTrigger failed..."
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
      L1_2 = _UPVALUE1_.onReportFailed
      if L1_2 then
        L1_2 = _UPVALUE1_.onReportFailed
        L2_2 = A0_2
        L1_2(L2_2)
      end
    end
  end

  L4_1(L5_1, L6_1)
  L4_1 = "_ReportStructGuideTrigger: "
  L5_1 = _UPVALUE1_.pairs
  L6_1 = A1_1 or L6_1
  if not A1_1 then
    L6_1 = {}
  end
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L4_1
    L11_1 = L9_1.structed_guide_id
    L12_1 = "("
    L13_1 = L9_1.trigger_cnt
    L14_1 = "), "
    L4_1 = L10_1 .. L11_1 .. L12_1 .. L13_1 .. L14_1
  end
  L5_1 = _UPVALUE2_
  L6_1 = L4_1
  L5_1(L6_1)
end

-- Original source =?, lines 429-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:ReportStructGuideTrigger]
GuideServer.ReportStructGuideTrigger = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  if not A2_1 then
    L3_1 = {}
    A2_1 = L3_1
  end
  L3_1 = pb
  L3_1 = L3_1.CSPlayerStructedTriggerGuideDisplayReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L4_1 = {}
  L3_1.display_guide_info = L4_1
  L4_1 = {}
  L4_1.structed_guide_id = A1_1
  L6_1 = A0_1
  L5_1 = A0_1.GetStructGuideTriggerCount
  L7_1 = A1_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.trigger_cnt = L5_1
  L5_1 = table
  L5_1 = L5_1.insert
  L6_1 = L3_1.display_guide_info
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
  L5_1 = A2_1.onPreReport
  if L5_1 then
    L5_1 = A2_1.onPreReport
    L6_1 = A1_1
    L5_1(L6_1)
  end
  L6_1 = L3_1
  L5_1 = L3_1.Request

  function L7_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      L2_2 = "_ReportStructGuideTrigger success..."
      L1_2(L2_2)
      L1_2 = _UPVALUE1_.onReportSuccess
      if L1_2 then
        L1_2 = _UPVALUE1_.onReportSuccess
        L2_2 = _UPVALUE2_
        L3_2 = A0_2
        L1_2(L2_2, L3_2)
      end
    else
      L1_2 = _UPVALUE3_
      L2_2 = "_ReportStructGuideTrigger 失败"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
      L1_2 = _UPVALUE1_.onReportFailed
      if L1_2 then
        L1_2 = _UPVALUE1_.onReportFailed
        L2_2 = _UPVALUE2_
        L3_2 = A0_2
        L1_2(L2_2, L3_2)
      end
    end
  end

  L5_1(L6_1, L7_1)
  L5_1 = _UPVALUE1_
  L6_1 = "_ReportStructGuideTrigger"
  L7_1 = A1_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 462-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:ReportStructGuideSkip]
GuideServer.ReportStructGuideSkip = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = ""
  L3_1 = pairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = tostring
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L9_1 = L2_1
      L10_1 = L8_1
      L11_1 = ","
      L2_1 = L9_1 .. L10_1 .. L11_1
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "_ReportStructGideSkip ntf send"
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = pb
  L3_1 = L3_1.CSPlayerStructedGuideCrowdOutNtf
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L4_1 = {}
  L3_1.crowd_out_guide_ids = L4_1
  L4_1 = pairs
  L5_1 = A1_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = table
    L9_1 = L9_1.insert
    L10_1 = L3_1.crowd_out_guide_ids
    L11_1 = L8_1
    L9_1(L10_1, L11_1)
  end
  L5_1 = L3_1
  L4_1 = L3_1.SendNtf
  L4_1(L5_1)
end

-- Original source =?, lines 481-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:GetTraceStructTutorialStageIds]
GuideServer.GetTraceStructTutorialStageIds = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = TimeUtil
  L1_1 = L1_1.GetCurrentTime
  L1_1 = L1_1()
  L2_1 = A0_1._lastFetchStructTutorialTime
  if L2_1 then
    L2_1 = A0_1._lastFetchStructTutorialTime
    L2_1 = L1_1 - L2_1
    if not (120 < L2_1) then
      goto lbl_14
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1._RequestStructGuideIds
  L2_1(L3_1)
  A0_1._lastFetchStructTutorialTime = L1_1
  ::lbl_14::
  L2_1 = simpleclone
  L3_1 = A0_1._traceStructTutorialStageIds
  return L2_1(L3_1)
end

-- Original source =?, lines 490-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:AddStructTutorialIds]
GuideServer.AddStructTutorialIds = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = #A1_1
  if L2_1 == 0 then
    return
  end
  L2_1 = ""
  L3_1 = pairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = tostring
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L9_1 = L2_1
      L10_1 = L8_1
      L11_1 = ","
      L2_1 = L9_1 .. L10_1 .. L11_1
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "AddStructTutorialIds"
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = pairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = table
    L8_1 = L8_1.contains
    L9_1 = A0_1._traceStructTutorialStageIds
    L10_1 = L7_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L8_1 = _UPVALUE2_
      L9_1 = "struct tutorial id already exist"
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
    else
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = A0_1._traceStructTutorialStageIds
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1._RebuildStructTutorialIdMapping
  L3_1(L4_1)
end

-- Original source =?, lines 510-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:RemoveStructTutorialIds]
GuideServer.RemoveStructTutorialIds = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = #A1_1
  if L2_1 == 0 then
    return
  end
  L2_1 = _ENV
  L3_1 = "RemoveStructTutorialIds"
  L4_1 = _UPVALUE1_.table
  L4_1 = L4_1.concat
  L5_1 = A1_1
  L6_1 = ","
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L4_1(L5_1, L6_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L2_1 = _UPVALUE1_.pairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_.table
    L7_1 = L7_1.removebyvalue
    L8_1 = A0_1._traceStructTutorialStageIds
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1._RebuildStructTutorialIdMapping
  L2_1(L3_1)
end

-- Original source =?, lines 523-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_InitGuideData]
GuideServer.InitGuideData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = 1
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = _UPVALUE1_
  L3_1 = "_InitGuideData, req num:"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      A0_1.bInitData = true
      L1_2 = A0_2.guide_stage_id
      A0_1.newPlayerGuideStage = L1_2
      L1_2 = A0_2.player_account_batch
      if not L1_2 then
        L1_2 = _UPVALUE1_
        L2_2 = "cannot fetch player_account_batch!!!"
        L1_2(L2_2)
      else
        L1_2 = A0_2.player_account_batch
        A0_1.playerAccountBatch = L1_2
        L1_2 = _UPVALUE2_
        L2_2 = "fetch player_account_batch"
        L3_2 = A0_1.playerAccountBatch
        L1_2(L2_2, L3_2)
      end
      L1_2 = A0_2.skip_stage_id
      if L1_2 then
        L1_2 = pairs
        L2_2 = A0_2.skip_stage_id
        L1_2, L2_2, L3_2 = L1_2(L2_2)
        for L4_2, L5_2 in L1_2, L2_2, L3_2 do
          L6_2 = _UPVALUE2_
          L7_2 = "----skip"
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
          L6_2 = table
          L6_2 = L6_2.contains
          L7_2 = A0_1.needSkipGuideList
          L8_2 = L5_2
          L6_2 = L6_2(L7_2, L8_2)
          if not L6_2 then
            L6_2 = table
            L6_2 = L6_2.insert
            L7_2 = A0_1.needSkipGuideList
            L8_2 = L5_2
            L6_2(L7_2, L8_2)
          end
        end
      end
      L1_2 = A0_2.skip_all
      A0_1.bNeedSkipAll = L1_2
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtNewPlayerGuidePassed
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
      L1_2 = _UPVALUE2_
      L2_2 = "guide FetchServerData"
      L3_2 = A0_1.newPlayerGuideStage
      if L3_2 then
        L3_2 = A0_1.newPlayerGuideStage
        L3_2 = #L3_2
      end
      L4_2 = table
      L4_2 = L4_2.concat
      L5_2 = A0_1.newPlayerGuideStage
      L6_2 = ","
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2, L6_2)
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.IsForceNewPlayerGuideFinished
      L1_2 = L1_2(L2_2)
      L2_2 = _UPVALUE2_
      L3_2 = "init skipIdList"
      L4_2 = A0_1.needSkipGuideList
      L4_2 = #L4_2
      L5_2 = A0_2.skip_all
      L6_2 = L1_2
      L2_2(L3_2, L4_2, L5_2, L6_2)
      if not L1_2 then
        L2_2 = A0_2.skip_all
        if L2_2 then
          L2_2 = A0_1
          L3_2 = L2_2
          L2_2 = L2_2.SkipNewPlayerGuide
          L2_2(L3_2)
        else
          L2_2 = pairs
          L3_2 = A0_1.needSkipGuideList
          L2_2, L3_2, L4_2 = L2_2(L3_2)
          for L5_2, L6_2 in L2_2, L3_2, L4_2 do
            L7_2 = table
            L7_2 = L7_2.contains
            L8_2 = A0_1.forceGuideList
            L9_2 = L6_2
            L7_2 = L7_2(L8_2, L9_2)
            if L7_2 then
              L7_2 = A0_1
              L8_2 = L7_2
              L7_2 = L7_2.SkipNewPlayerGuide
              L7_2(L8_2)
              break
            end
          end
        end
      end
    else
      L1_2 = A0_2.result
      if 0 < L1_2 then
        L1_2 = _UPVALUE4_
        L2_2 = "GuideServer:FetchServerData 失败"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
      else
        L1_2 = _UPVALUE4_
        L2_2 = "GuideServer:FetchServerData 失败，等待重新发包"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
        L1_2 = VersionUtil
        L1_2 = L1_2.IsShipping
        L1_2 = L1_2()
        if not L1_2 then
          L1_2 = Module
          L1_2 = L1_2.CommonTips
          L2_2 = L1_2
          L1_2 = L1_2.ShowConfirmWindow
          L3_2 = "错误: 拉取新手引导数据失败, 会造成新手流程阻塞以及ui层级消失等问题, 请使用GM跳过所有引导"
          L1_2(L2_2, L3_2)
        end
        return
      end
    end
    L1_2 = A0_1
    L2_2 = L1_2
    L1_2 = L1_2._ReduceWaitServerFlag
    L3_2 = "CSGuideGetPlayerGuide"
    L1_2(L2_2, L3_2)
  end

  L3_1 = pb
  L3_1 = L3_1.CSGuideGetPlayerGuideReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L7_1 = {}
  L7_1.bNeedResendAfterReconnected = true
  L7_1.iDefaultSendNum = 100
  L7_1.bEnableHighFrequency = true
  L4_1(L5_1, L6_1, L7_1)
  L5_1 = A0_1
  L4_1 = A0_1._AddWaitServerFlag
  L6_1 = "CSGuideGetPlayerGuide"
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 588-621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:SetGuidePassed]
GuideServer.SetGuidePassed = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = FlagEnableGuide
  if not L3_1 then
    return
  end
  L3_1 = FlagOnlyClient
  if L3_1 then
    return
  end
  L3_1 = _UPVALUE1_
  L4_1 = "SetGuidePassed request"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.newPlayerGuideStage3
  L3_1 = A1_1 == L3_1

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = false
    L2_2 = A0_2.result
    if L2_2 == 0 then
      L2_2 = A0_2.guide_stage_id
      A0_1.newPlayerGuideStage = L2_2
      L2_2 = A0_1.Events
      L2_2 = L2_2.evtNewPlayerGuidePassed
      L3_2 = L2_2
      L2_2 = L2_2.Invoke
      L2_2(L3_2)
      L2_2 = _UPVALUE1_
      L3_2 = "SetGuidePassed"
      L4_2 = _UPVALUE2_
      L5_2 = A0_1.newPlayerGuideStage
      if L5_2 then
        L5_2 = A0_1.newPlayerGuideStage
        L5_2 = #L5_2
      end
      L6_2 = A0_1.newPlayerGuideStage
      L6_2 = L6_2[1]
      L7_2 = A0_1.newPlayerGuideStage
      L7_2 = L7_2[2]
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    else
      L2_2 = A0_2.result
      if 0 < L2_2 then
        L2_2 = _UPVALUE3_
        L3_2 = "SetGuidePassed 失败,"
        L4_2 = _UPVALUE2_
        L2_2(L3_2, L4_2)
      else
        L2_2 = _UPVALUE3_
        L3_2 = "SetGuidePassed 失败，等待重新发包"
        L4_2 = A0_2.result
        L2_2(L3_2, L4_2)
        return
      end
    end
    L2_2 = _UPVALUE4_
    if not L2_2 then
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2._ReduceWaitServerFlag
      L4_2 = "CSGuidePassed"
      L2_2(L3_2, L4_2)
    end
    if not L1_2 then
      L2_2 = _UPVALUE5_
      if L2_2 then
        L2_2 = _UPVALUE5_
        L2_2()
      end
    end
  end

  L5_1 = _UPVALUE4_.pb
  L5_1 = L5_1.CSGuidePassedReq
  L6_1 = L5_1
  L5_1 = L5_1.New
  L5_1 = L5_1(L6_1)
  L5_1.guide_stage_id = A1_1
  L7_1 = L5_1
  L6_1 = L5_1.Request
  L8_1 = L4_1
  L9_1 = {}
  L9_1.bNeedResendAfterReconnected = true
  L9_1.iDefaultSendNum = 100
  L9_1.bEnableHighFrequency = true
  L6_1(L7_1, L8_1, L9_1)
  if not L3_1 then
    L7_1 = A0_1
    L6_1 = A0_1._AddWaitServerFlag
    L8_1 = "CSGuidePassed"
    L6_1(L7_1, L8_1)
  end
end

-- Original source =?, lines 624-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:ResetGuidePrepare]
GuideServer.ResetGuidePrepare = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = FlagEnableGuide
  if not L3_1 then
    return
  end
  L3_1 = FlagOnlyClient
  if L3_1 then
    return
  end
  L3_1 = _UPVALUE1_
  L4_1 = "ResetGuidePrepare request"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_
    L2_2 = "ResetGuidePrepare res"
    L3_2 = _UPVALUE1_
    L4_2 = A0_2.result
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.item_list
      A0_1._lastResetItemList = L1_2
      L1_2 = _UPVALUE0_
      L2_2 = "ResetGuidePrepare "
      L3_2 = A0_1._lastResetItemList
      L3_2 = #L3_2
      L1_2(L2_2, L3_2)
      L1_2 = _UPVALUE3_
      L1_2()
    else
      L1_2 = A0_2.result
      if 0 < L1_2 then
        A0_1._lastResetItemList = nil
        L1_2 = _UPVALUE4_
        L2_2 = "ResetGuidePrepare 失败,"
        L3_2 = _UPVALUE1_
        L4_2 = A0_2.result
        L1_2(L2_2, L3_2, L4_2)
        L1_2 = _UPVALUE5_.IsInEditor
        L1_2 = L1_2()
        if L1_2 then
          L1_2 = A0_1.Events
          L1_2 = L1_2.evtSkipAllGuide
          L2_2 = L1_2
          L1_2 = L1_2.Invoke
          L1_2(L2_2)
        end
        L1_2 = A0_2.result
        if L1_2 == 155003 then
          L1_2 = A0_1
          L2_2 = L1_2
          L1_2 = L1_2._InitGuideData
          L1_2(L2_2)
          L1_2 = A0_1.Events
          L1_2 = L1_2.evtStopAllGuide
          L2_2 = L1_2
          L1_2 = L1_2.Invoke
          L1_2(L2_2)
          return
        end
        L1_2 = A0_2.result
        if L1_2 == 14032 then
          L1_2 = _UPVALUE3_
          L1_2()
          return
        end
      else
        A0_1._lastResetItemList = nil
        L1_2 = _UPVALUE4_
        L2_2 = "ResetGuidePrepare 失败，等待重新发包"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
        return
      end
    end
  end

  L4_1 = _UPVALUE3_.pb
  L4_1 = L4_1.CSGuideResetPrepareReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.guide_stage_id = A1_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L8_1 = {}
  L8_1.bNeedResendAfterReconnected = true
  L8_1.iDefaultSendNum = 100
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 669-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:UpdateGuideData]
GuideServer.UpdateGuideData = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = FlagOnlyClient
  if L2_1 then
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1._InitGuideData
  L2_1(L3_1)
end

-- Original source =?, lines 676-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:SkipNewPlayerGuide]
GuideServer.SkipNewPlayerGuide = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = Server
      L1_2 = L1_2.TipsRecordServer
      L2_2 = L1_2
      L1_2 = L1_2.SetBoolean
      L3_2 = Server
      L3_2 = L3_2.TipsRecordServer
      L3_2 = L3_2.keys
      L3_2 = L3_2.IsSetSkipGuideState
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
      A0_1.newPlayerGuideStage = nil
      L1_2 = _UPVALUE2_
      L2_2 = "SkipNewPlayerGuide success"
      L1_2(L2_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtNewPlayerGuidePassed
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
      L1_2 = _UPVALUE3_
      if L1_2 then
        L1_2 = _UPVALUE3_
        L1_2()
      end
    else
      L1_2 = A0_2.result
      if 0 < L1_2 then
        L1_2 = _UPVALUE4_
        L2_2 = "SkipNewPlayerGuide 失败"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
      end
    end
  end

  L3_1 = pb
  L3_1 = L3_1.CSGuideSkipReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.reason = 1
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L7_1 = {}
  L7_1.bNeedResendAfterReconnected = true
  L7_1.iDefaultSendNum = 100
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 699-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:RequestSolMatchCountInfo]
GuideServer.RequestSolMatchCountInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = FlagOnlyClient
  if L2_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L3_1 = "RequestMatchCountInfo request"
  L2_1(L3_1)

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.matchCountDict
      L2_2 = A0_2.game_rule
      L3_2 = A0_2.count
      L1_2[L2_2] = L3_2
      L1_2 = A0_2.game_result
      A0_1.lastGameResult = L1_2
      L1_2 = _UPVALUE1_
      L2_2 = "RequestMatchCountInfo"
      L3_2 = A0_2.game_rule
      L4_2 = A0_2.count
      L5_2 = A0_2.game_result
      L1_2(L2_2, L3_2, L4_2, L5_2)
      L1_2 = _UPVALUE2_
      if L1_2 then
        L1_2 = _UPVALUE2_
        L1_2()
      end
    else
      L1_2 = A0_2.result
      if 0 < L1_2 then
        L1_2 = _UPVALUE3_
        L2_2 = "GuideServer:RequestMatchCountInfo 失败"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
      else
        L1_2 = _UPVALUE3_
        L2_2 = "RequestMatchCountInfo 失败，等待重新发包"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
        return
      end
    end
  end

  L3_1 = _UPVALUE3_.pb
  L3_1 = L3_1.CSGuideGetMatchCountReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE3_.MatchGameRule
  L4_1 = L4_1.SOLGameRule
  L3_1.game_rule = L4_1
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L7_1 = {}
  L7_1.bNeedResendAfterReconnected = true
  L7_1.iDefaultSendNum = 100
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE4_
  L5_1 = "pre CSSeasonGetTotalDataReq"
  L4_1(L5_1)
  L4_1 = {}
  L5_1 = _UPVALUE3_.MatchGameMode
  L5_1 = L5_1.WorldGameMode
  L4_1.game_mode = L5_1
  L5_1 = _UPVALUE3_.MatchGameRule
  L5_1 = L5_1.SOLGameRule
  L4_1.game_rule = L5_1
  L4_1.sub_mode = 0
  L5_1 = _UPVALUE3_.pb
  L5_1 = L5_1.CSSeasonGetTotalDataReq
  L6_1 = L5_1
  L5_1 = L5_1.New
  L5_1 = L5_1(L6_1)
  L5_1.mode = L4_1
  L6_1 = _UPVALUE3_.Server
  L6_1 = L6_1.AccountServer
  L7_1 = L6_1
  L6_1 = L6_1.GetPlayerId
  L6_1 = L6_1(L7_1)
  L5_1.player_id = L6_1
  L5_1.is_career = true

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      L2_2 = "CSSeasonGetTotalDataReq success"
      L1_2(L2_2)
      L1_2 = A0_2.sol_data
      if L1_2 then
        L1_2 = _UPVALUE2_.simpleclone
        L2_2 = A0_2.sol_data
        L1_2 = L1_2(L2_2)
        A0_1.solSeanDataCache = L1_2
        L1_2 = A0_2.sol_data
        L1_2 = L1_2.total_fight
        A0_1.solTotalFight = L1_2
        L1_2 = A0_2.sol_data
        L1_2 = L1_2.total_fight_all
        A0_1.solTotalFightAll = L1_2
        L1_2 = A0_2.sol_data
        L1_2 = L1_2.total_quit
        A0_1.solTotalQuit = L1_2
      else
        L1_2 = _UPVALUE3_
        L2_2 = "CSSeasonGetTotalDataReq res.sol_data is nil"
        L1_2(L2_2)
      end
    else
      L1_2 = _UPVALUE4_
      L2_2 = "CSSeasonGetTotalDataReq failed"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  L8_1 = L5_1
  L7_1 = L5_1.Request
  L9_1 = L6_1
  L10_1 = {}
  L10_1.bNeedResendAfterReconnected = true
  L10_1.iDefaultSendNum = 100
  L10_1.bEnableHighFrequency = true
  L7_1(L8_1, L9_1, L10_1)
end

-- Original source =?, lines 759-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:RequestMpUpdateRoleInfoData]
GuideServer.RequestMpUpdateRoleInfoData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = {}
  L2_1 = MatchGameMode
  L2_1 = L2_1.TDMGameMode
  L1_1.game_mode = L2_1
  L1_1.game_rule = 0
  L2_1 = Server
  L2_1 = L2_1.AccountServer
  L3_1 = L2_1
  L2_1 = L2_1.GetPlayerId
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_
  L4_1 = "pre CSSeasonGetTotalDataReq"
  L3_1(L4_1)
  L3_1 = pb
  L3_1 = L3_1.CSSeasonGetTotalDataReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.mode = L1_1
  L4_1 = Server
  L4_1 = L4_1.AccountServer
  L5_1 = L4_1
  L4_1 = L4_1.GetPlayerId
  L4_1 = L4_1(L5_1)
  L3_1.player_id = L4_1
  L3_1.is_career = true

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      L2_2 = "GuideServer:RequestMpUpdateRoleInfoData success"
      L1_2(L2_2)
      L1_2 = A0_2.mp_data
      if L1_2 then
        L1_2 = simpleclone
        L2_2 = A0_2.mp_data
        L1_2 = L1_2(L2_2)
        A0_1.mpSeanDataCache = L1_2
        L1_2 = A0_2.mp_data
        L1_2 = L1_2.total_fight
        A0_1.mpTotalFight = L1_2
        L1_2 = A0_2.mp_data
        L1_2 = L1_2.total_quit
        A0_1.mpTotalQuit = L1_2
      else
        L1_2 = _UPVALUE3_
        L2_2 = "GuideServer:RequestMpUpdateRoleInfoData res.mp_data is nil"
        L1_2(L2_2)
      end
    else
      L1_2 = _UPVALUE4_
      L2_2 = "GuideServer:RequestMpUpdateRoleInfoData 失败，等待重新发包"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  L6_1 = L3_1
  L5_1 = L3_1.Request
  L7_1 = L4_1
  L8_1 = {}
  L8_1.bNeedResendAfterReconnected = true
  L8_1.iDefaultSendNum = 100
  L8_1.bEnableHighFrequency = true
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 792-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:BeginNewPlayerMatch]
GuideServer.BeginNewPlayerMatch = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if not A2_1 then
    L3_1 = FlagEnableGuide
    if not L3_1 then
      return
    end
    L3_1 = FlagOnlyClient
    if L3_1 then
      return
    end
  end

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      L2_2 = "BeginNewPlayerMatch success"
      L1_2(L2_2)
    else
      L1_2 = A0_2.result
      if 0 < L1_2 then
        L1_2 = _UPVALUE1_
        L2_2 = "BeginNewPlayerMatch 失败"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
        L1_2 = _UPVALUE2_.IsInEditor
        L1_2 = L1_2()
        if L1_2 then
          L1_2 = A0_1.Events
          L1_2 = L1_2.evtSkipAllGuide
          L2_2 = L1_2
          L1_2 = L1_2.Invoke
          L1_2(L2_2)
        end
      end
    end
    L1_2 = _UPVALUE4_
    if L1_2 then
      L1_2 = _UPVALUE4_
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end

  L4_1 = _UPVALUE4_
  L4_1 = L4_1()
  L5_1 = _UPVALUE3_.Server
  L5_1 = L5_1.MatchServer
  L6_1 = L5_1
  L5_1 = L5_1.SeamlessGuide
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
  L5_1 = _UPVALUE3_.pb
  L5_1 = L5_1.CSGuideBeginMatchReq
  L6_1 = L5_1
  L5_1 = L5_1.New
  L5_1 = L5_1(L6_1)
  L5_1.guide_stage_id = 1
  L7_1 = L5_1
  L6_1 = L5_1.Request
  L8_1 = L3_1
  L9_1 = {}
  L9_1.bNeedResendAfterReconnected = true
  L9_1.iDefaultSendNum = 100
  L6_1(L7_1, L8_1, L9_1)
  L6_1 = NextForceSkipSeamless
  if L6_1 then
    LastInGameSuccess = false
  end
  NextForceSkipSeamless = true
end

-- Original source =?, lines 829-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:BeginReflowNewPlayerMatch]
GuideServer.BeginReflowNewPlayerMatch = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if not A2_1 then
    A2_1 = A0_1.currentReflowNewPlayerSessionId
  end
  L4_1 = A0_1
  L3_1 = A0_1.IsGuideEnable
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1._EndReflowNewPlayerSession
    L5_1 = "BeginReflowNewPlayerMatch-guide-disabled"
    L6_1 = A2_1
    L3_1(L4_1, L5_1, L6_1)
    return
  end

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "BeginReflowNewPlayerMatch ret= "
    L3_2 = A0_2.result
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.result
    if 0 < L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = "BeginReflowNewPlayerMatch failed"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2._EndReflowNewPlayerSession
      L3_2 = "req-failed:"
      L4_2 = _UPVALUE3_.tostring
      L5_2 = A0_2.result
      L4_2 = L4_2(L5_2)
      L3_2 = L3_2 .. L4_2
      L4_2 = _UPVALUE4_
      L1_2(L2_2, L3_2, L4_2)
    else
      L1_2 = A0_2.result
      if L1_2 < 0 then
        L1_2 = _UPVALUE1_
        L2_2 = "BeginReflowNewPlayerMatch timeout"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
        L1_2 = A0_1
        L2_2 = L1_2
        L1_2 = L1_2._EndReflowNewPlayerSession
        L3_2 = "req-timeout:"
        L4_2 = _UPVALUE3_.tostring
        L5_2 = A0_2.result
        L4_2 = L4_2(L5_2)
        L3_2 = L3_2 .. L4_2
        L4_2 = _UPVALUE4_
        L1_2(L2_2, L3_2, L4_2)
      end
    end
    L1_2 = _UPVALUE5_
    if L1_2 then
      L1_2 = _UPVALUE5_
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end

  L4_1 = _UPVALUE2_.pb
  L4_1 = L4_1.CSPlayerBeginBackLevelMatchReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L8_1 = {}
  L8_1.bNeedResendAfterReconnected = true
  L8_1.iDefaultSendNum = 100
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 869-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:GiveupReflowNewPlayerMatch]
GuideServer.GiveupReflowNewPlayerMatch = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _ENV
      L2_2 = "GiveupReflowNewPlayerMatch success"
      L1_2(L2_2)
      L1_2 = _UPVALUE1_.Module
      L1_2 = L1_2.Guide
      L1_2 = L1_2.Field
      L1_2.bEnteringNewPlayerMatch = true
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.NotifyReflowGiveUp
      L1_2(L2_2)
      L1_2 = _UPVALUE3_
      if L1_2 then
        L1_2 = _UPVALUE3_
        L2_2 = A0_2
        L1_2(L2_2)
      end
    else
      L1_2 = _UPVALUE4_
      L2_2 = "GiveupReflowNewPlayerMatch failed"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
    end
  end

  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSPlayerGiveUpBackLevelReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L7_1 = {}
  L7_1.bNeedResendAfterReconnected = true
  L7_1.iDefaultSendNum = 100
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 888-910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:BeginMiniGameMatch]
GuideServer.BeginMiniGameMatch = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = FlagEnableGuide
  if not L2_1 then
    return
  end
  L2_1 = FlagOnlyClient
  if L2_1 then
    return
  end

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      L2_2 = "BeginMiniGameMatch success"
      L1_2(L2_2)
      L1_2 = _UPVALUE1_
      if L1_2 then
        L1_2 = _UPVALUE1_
        L1_2()
      end
    else
      L1_2 = A0_2.result
      if 0 < L1_2 then
        L1_2 = _UPVALUE2_
        L2_2 = "BeginMiniGameMatch 失败"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
      end
    end
  end

  L3_1 = _UPVALUE3_
  L3_1 = L3_1()
  L4_1 = _UPVALUE4_.Server
  L4_1 = L4_1.MatchServer
  L5_1 = _UPVALUE5_.StartMatchSucceed
  L6_1 = _UPVALUE4_.GetWorld
  L6_1 = L6_1()
  L7_1 = 999
  L8_1 = "QStage_999_1"
  L9_1 = 1
  L10_1 = "Forrest_Level999"
  L11_1 = _UPVALUE4_.Server
  L11_1 = L11_1.AccountServer
  L12_1 = L11_1
  L11_1 = L11_1.IsInRoom
  L11_1 = L11_1(L12_1)
  L12_1 = L3_1
  L13_1 = 0
  L14_1 = 0
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L4_1.UseSeamlessTravel = L5_1
  L4_1 = _UPVALUE4_.pb
  L4_1 = L4_1.CSGuideBeginMatchReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.guide_stage_id = 3
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L2_1
  L8_1 = {}
  L8_1.bNeedResendAfterReconnected = true
  L8_1.iDefaultSendNum = 100
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 918-958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:GetMatchCount]
GuideServer.GetMatchCount = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = false
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L3_1 = _UPVALUE1_
  L4_1 = "GetMatchCount "
  L5_1 = A1_1
  L6_1 = A2_1
  L7_1 = A0_1.matchCountDict
  L7_1 = L7_1[A1_1]
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = A0_1.matchCountDict
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L3_1 = 0
  end
  L4_1 = MatchGameRule
  L4_1 = L4_1.SOLGameRule
  if A1_1 == L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.IsNewPlayerMatchFinished
    L4_1 = L4_1(L5_1)
    if not L4_1 then
      L4_1 = 0
      return L4_1
    else
      L4_1 = _UPVALUE1_
      L5_1 = "self.solTotalFight"
      L6_1 = A0_1.solTotalFight
      L7_1 = L3_1
      L4_1(L5_1, L6_1, L7_1)
      L4_1 = A0_1.solTotalFight
      if L4_1 then
        if A2_1 then
          L4_1 = A0_1.solTotalFight
          L5_1 = A0_1.solTotalQuit
          L4_1 = L4_1 - L5_1
          if L4_1 then
            goto lbl_48
          end
          L4_1 = 0
          if L4_1 then
            goto lbl_48
          end
        end
        L4_1 = A0_1.solTotalFight
        ::lbl_48::
        L5_1 = math
        L5_1 = L5_1.max
        L6_1 = math
        L6_1 = L6_1.max
        L7_1 = L4_1 + 1
        L8_1 = L3_1
        L6_1 = L6_1(L7_1, L8_1)
        L7_1 = 1
        return L5_1(L6_1, L7_1)
      else
        L4_1 = _UPVALUE1_
        L5_1 = "self.solTotalFight is nil"
        L4_1(L5_1)
        L4_1 = math
        L4_1 = L4_1.max
        L5_1 = L3_1
        L6_1 = 1
        return L4_1(L5_1, L6_1)
      end
    end
  else
    L4_1 = MatchGameRule
    L4_1 = L4_1.TDMClassGameRule
    if A1_1 == L4_1 then
      L4_1 = _UPVALUE1_
      L5_1 = "self.mp "
      L6_1 = A0_1.mpTotalFight
      L7_1 = L3_1
      L8_1 = A0_1.mpTotalQuit
      L4_1(L5_1, L6_1, L7_1, L8_1)
      L4_1 = A0_1.mpTotalFight
      if L4_1 then
        if A2_1 then
          L4_1 = A0_1.mpTotalFight
          L5_1 = A0_1.mpTotalQuit
          L4_1 = L4_1 - L5_1
          if L4_1 then
            goto lbl_93
          end
          L4_1 = 0
          if L4_1 then
            goto lbl_93
          end
        end
        L4_1 = A0_1.mpTotalFight
        ::lbl_93::
        return L4_1
      else
        L4_1 = _UPVALUE1_
        L5_1 = "mpTotalFight is nil"
        L4_1(L5_1)
        L4_1 = 0
        return L4_1
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 961-980.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsNewPlayerMatchFinished]
GuideServer.IsNewPlayerMatchFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1.newPlayerGuideStage
  if not L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = nil
  L2_1 = DFHD_LUA
  if L2_1 == 1 then
    L2_1 = {}
    L3_1 = _UPVALUE1_.newPlayerGuideStage1
    L2_1[1] = L3_1
    L1_1 = L2_1
  else
    L2_1 = {}
    L3_1 = _UPVALUE1_.newPlayerGuideStage1
    L2_1[1] = L3_1
    L1_1 = L2_1
  end
  L2_1 = ipairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = table
    L7_1 = L7_1.contains
    L8_1 = A0_1.newPlayerGuideStage
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      L7_1 = false
      return L7_1
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 983-985.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:WantEnterNewPlayerMatch]
GuideServer.WantEnterNewPlayerMatch = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.WantEnterReflowNewPlayerMatch
  return L1_1(L2_1)
end

-- Original source =?, lines 987-990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:WantEnterReflowNewPlayerMatch]
GuideServer.WantEnterReflowNewPlayerMatch = function(A0_1)
  local L1_1
  L1_1 = A0_1.bIntentReflowNewPlayerMatch
  return L1_1
end

-- Original source =?, lines 992-999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:ConsumeWantEnterReflowNewPlayerMatch]
GuideServer.ConsumeWantEnterReflowNewPlayerMatch = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1.bIntentReflowNewPlayerMatch
  L1_1 = L1_1 == true
  if L1_1 then
    L2_1 = _ENV
    L3_1 = "GuideServer:ConsumeWantEnterReflowNewPlayerMatch"
    L4_1 = A0_1.currentReflowNewPlayerSessionId
    L2_1(L3_1, L4_1)
  end
  A0_1.bIntentReflowNewPlayerMatch = false
  return L1_1
end

-- Original source =?, lines 1001-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsCurrentReflowNewPlayerMatch]
GuideServer.IsCurrentReflowNewPlayerMatch = function(A0_1)
  local L1_1
  L1_1 = A0_1.currentReflowNewPlayerSessionId
  L1_1 = L1_1 ~= nil
  return L1_1
end

-- Original source =?, lines 1005-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:BeginReflowNewPlayerSession]
GuideServer.BeginReflowNewPlayerSession = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1._BeginReflowNewPlayerSession
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1018-1024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_BeginReflowNewPlayerSession]
GuideServer.BeginReflowNewPlayerSession__L1018_1024 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1.reflowNewPlayerSessionSeed
  if not L2_1 then
    L2_1 = 0
  end
  L2_1 = L2_1 + 1
  A0_1.reflowNewPlayerSessionSeed = L2_1
  L2_1 = A0_1.reflowNewPlayerSessionSeed
  A0_1.currentReflowNewPlayerSessionId = L2_1
  A0_1.bIntentReflowNewPlayerMatch = true
  L2_1 = _ENV
  L3_1 = "GuideServer:_BeginReflowNewPlayerSession"
  L4_1 = A1_1
  L5_1 = A0_1.currentReflowNewPlayerSessionId
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = A0_1.currentReflowNewPlayerSessionId
  return L2_1
end

-- Original source =?, lines 1026-1034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_EndReflowNewPlayerSession]
GuideServer.EndReflowNewPlayerSession = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = _ENV
  L4_1 = "_EndReflowNewPlayerSession"
  L5_1 = A1_1
  L6_1 = A2_1
  L7_1 = A0_1.currentReflowNewPlayerSessionId
  L3_1(L4_1, L5_1, L6_1, L7_1)
  if A2_1 ~= nil then
    L3_1 = A0_1.currentReflowNewPlayerSessionId
    if L3_1 ~= A2_1 then
      return
    end
  end
  A0_1.bIntentReflowNewPlayerMatch = false
  A0_1.currentReflowNewPlayerSessionId = nil
end

-- Original source =?, lines 1037-1040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:NotifyReflowGiveUp]
GuideServer.NotifyReflowGiveUp = function(A0_1)
  local L1_1, L2_1, L3_1
  A0_1.bIntentReflowNewPlayerMatch_Retry = false
  L2_1 = A0_1
  L1_1 = A0_1._EndReflowNewPlayerSession
  L3_1 = "player-give-up"
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1043-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:SetRetryReflowNewPlayerMatch]
GuideServer.SetRetryReflowNewPlayerMatch = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "GuideServer:SetIntentReflowAgain"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  if A1_1 then
    L3_1 = true
    if L3_1 then
      goto lbl_12
    end
  end
  L3_1 = false
  ::lbl_12::
  A0_1.bIntentReflowNewPlayerMatch_Retry = L3_1
end

-- Original source =?, lines 1048-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsRetryReflowNewPlayerMatch]
GuideServer.IsRetryReflowNewPlayerMatch = function(A0_1)
  local L1_1
  L1_1 = A0_1.bIntentReflowNewPlayerMatch_Retry
  L1_1 = L1_1 == true
  return L1_1
end

-- Original source =?, lines 1052-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:ConsumeRetryReflowNewPlayerMatch]
GuideServer.ConsumeRetryReflowNewPlayerMatch = function(A0_1)
  local L1_1
  L1_1 = A0_1.bIntentReflowNewPlayerMatch_Retry
  L1_1 = L1_1 == true
  A0_1.bIntentReflowNewPlayerMatch_Retry = false
  return L1_1
end

-- Original source =?, lines 1100-1113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsLobbyGuideFinished]
GuideServer.IsLobbyGuideFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1.newPlayerGuideStage
  if not L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = {}
  L2_1 = newPlayerGuideStage2
  L1_1[1] = L2_1
  L2_1 = _UPVALUE1_.ipairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_.table
    L7_1 = L7_1.contains
    L8_1 = A0_1.newPlayerGuideStage
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      L7_1 = false
      return L7_1
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 1116-1129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsWaitAuctionUnlock]
GuideServer.IsWaitAuctionUnlock = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.newPlayerGuideStage
  if not L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = table
    L1_1 = L1_1.contains
    L2_1 = A0_1.newPlayerGuideStage
    L3_1 = _UPVALUE1_.newPlayerGuideStage2
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = true
      return L1_1
    end
  else
    L1_1 = table
    L1_1 = L1_1.contains
    L2_1 = A0_1.newPlayerGuideStage
    L3_1 = _UPVALUE1_.newPlayerGuideStage2
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = true
      return L1_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 1133-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:SetStageFromLogin]
GuideServer.SetStageFromLogin = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  A0_1.curGuideStageFromLogin = A1_1
  L2_1 = A0_1.bInitData
  if L2_1 then
    L2_1 = _ENV
    L3_1 = "SetStageFromLogin fail, guide server is init"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE1_.IsPS5Family
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = _UPVALUE1_.IsXboxSeries
    L2_1 = L2_1()
    if not L2_1 then
      goto lbl_62
    end
  end
  L2_1 = A0_1._hasGuideAchievementBeenGranted
  if L2_1 == false then
    L2_1 = _UPVALUE1_.import
    L3_1 = "DFMAchievementsManager"
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1.Get
    L4_1 = _UPVALUE1_.GetWorld
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L4_1()
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    if A1_1 then
      L4_1 = #A1_1
      if L4_1 then
        goto lbl_33
      end
    end
    L4_1 = 0
    ::lbl_33::
    if L3_1 then
      L6_1 = L3_1
      L5_1 = L3_1.QueryAchievements
      L5_1(L6_1)
    end
    if L4_1 == 0 then
      if L3_1 then
        L6_1 = L3_1
        L5_1 = L3_1.GrantAchievementByConfigIndex
        L7_1 = 1
        L8_1 = 100
        L5_1(L6_1, L7_1, L8_1)
        A0_1._hasGuideAchievementBeenGranted = true
      end
    else
      L5_1 = _UPVALUE1_.ipairs
      L6_1 = A1_1
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        if 38 < L9_1 and L3_1 then
          L11_1 = L3_1
          L10_1 = L3_1.GrantAchievementByConfigIndex
          L12_1 = 1
          L13_1 = 100
          L10_1(L11_1, L12_1, L13_1)
          A0_1._hasGuideAchievementBeenGranted = true
        end
      end
    end
  end
  ::lbl_62::
  if not A1_1 then
    return
  end
  L2_1 = _ENV
  L3_1 = "SetStageFromLogin"
  L4_1 = #A1_1
  L2_1(L3_1, L4_1)
  A0_1.newPlayerGuideStage = A1_1
end

-- Original source =?, lines 1176-1188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:GetLastGetItemIdList]
GuideServer.GetLastGetItemIdList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = {}
  L2_1 = A0_1._lastResetItemList
  if L2_1 then
    L2_1 = pairs
    L3_1 = A0_1._lastResetItemList
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = pairs
      L8_1 = L6_1.load_props
      L7_1, L8_1, L9_1 = L7_1(L8_1)
      for L10_1, L11_1 in L7_1, L8_1, L9_1 do
        L12_1 = _UPVALUE1_
        L13_1 = "GetLastGetItemList"
        L14_1 = L11_1.id
        L12_1(L13_1, L14_1)
        L12_1 = table
        L12_1 = L12_1.insert
        L13_1 = L1_1
        L14_1 = L11_1.id
        L12_1(L13_1, L14_1)
      end
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = "GetLastGetItemList ret"
  L4_1 = #L1_1
  L2_1(L3_1, L4_1)
  return L1_1
end

-- Original source =?, lines 1190-1204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:GetLastGetItemList]
GuideServer.GetLastGetItemList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = {}
  L2_1 = A0_1._lastResetItemList
  if L2_1 then
    L2_1 = pairs
    L3_1 = A0_1._lastResetItemList
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = pairs
      L8_1 = L6_1.load_props
      L7_1, L8_1, L9_1 = L7_1(L8_1)
      for L10_1, L11_1 in L7_1, L8_1, L9_1 do
        L12_1 = _UPVALUE1_
        L13_1 = "GetLastGetItemList"
        L14_1 = L11_1.id
        L12_1(L13_1, L14_1)
        L12_1 = ItemBase
        L13_1 = L12_1
        L12_1 = L12_1.New
        L14_1 = L11_1.id
        L12_1 = L12_1(L13_1, L14_1)
        L14_1 = L12_1
        L13_1 = L12_1.SetRawPropInfo
        L15_1 = L11_1
        L13_1(L14_1, L15_1)
        L13_1 = table
        L13_1 = L13_1.insert
        L14_1 = L1_1
        L15_1 = L12_1
        L13_1(L14_1, L15_1)
      end
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = "GetLastGetItemList ret"
  L4_1 = #L1_1
  L2_1(L3_1, L4_1)
  return L1_1
end

-- Original source =?, lines 1206-1215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsForceNewPlayerGuideFinished]
GuideServer.IsForceNewPlayerGuideFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1.newPlayerGuideStage
  if not L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = ipairs
  L2_1 = A0_1.newPlayerGuideStage
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = table
    L6_1 = L6_1.contains
    L7_1 = A0_1.forceGuideList
    L8_1 = L5_1
    L6_1 = L6_1(L7_1, L8_1)
    if L6_1 then
      L6_1 = false
      return L6_1
    end
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 1218-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsLastSolGameResultFail]
GuideServer.IsLastSolGameResultFail = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "IsLastSolGameResultFail"
  L3_1 = A0_1.lastGameResult
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.lastGameResult
  L2_1 = _UPVALUE1_.EGspPlayerResultType
  L2_1 = L2_1.kGspPlayerResultEscaped
  L1_1 = L1_1 ~= L2_1
  return L1_1
end

-- Original source =?, lines 1224-1226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsWaitServerUpdateGuideData]
GuideServer.IsWaitServerUpdateGuideData = function(A0_1)
  local L1_1
  L1_1 = A0_1.waitServerUpdateGuideDataNum
  L1_1 = 0 < L1_1
  return L1_1
end

-- Original source =?, lines 1228-1230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsInitFinish]
GuideServer.IsInitFinish = function(A0_1)
  local L1_1
  L1_1 = A0_1.bInitData
  return L1_1
end

-- Original source =?, lines 1232-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsNeedSkipGuide]
GuideServer.IsNeedSkipGuide = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1.bNeedSkipAll
  if L2_1 then
    L2_1 = true
    return L2_1
  end
  L2_1 = table
  L2_1 = L2_1.contains
  L3_1 = A0_1.needSkipGuideList
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1240-1255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsGuideItemDisableOp]
GuideServer.IsGuideItemDisableOp = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1.bDisableItemOp
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = A0_1.tableGuideDisableOpItemConfig
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = A0_1.newPlayerGuideStage
  if not L3_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = ipairs
  L4_1 = A0_1.newPlayerGuideStage
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = table
    L8_1 = L8_1.contains
    L9_1 = L2_1.DisableOpStageList
    L10_1 = L7_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L8_1 = true
      return L8_1
    end
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 1257-1271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_AddWaitServerFlag]
GuideServer.AddWaitServerFlag = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = FlagDisabledInputWhenRequestData
  if not L2_1 then
    return
  end
  if A1_1 then
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.contains
    L3_1 = A0_1.waitFlags
    L4_1 = A1_1
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L2_1 = _UPVALUE2_
      L3_1 = "_AddWaitServerFlag repeat"
      L4_1 = A0_1.waitServerUpdateGuideDataNum
      L5_1 = A1_1
      L2_1(L3_1, L4_1, L5_1)
      return
    end
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.insert
    L3_1 = A0_1.waitFlags
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = A0_1.waitServerUpdateGuideDataNum
  L2_1 = L2_1 + 1
  A0_1.waitServerUpdateGuideDataNum = L2_1
  L2_1 = _UPVALUE2_
  L3_1 = "_AddWaitServerFlag"
  L4_1 = A0_1.waitServerUpdateGuideDataNum
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtWaitServerGuideDataStateUpdate
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L5_1 = A0_1
  L4_1 = A0_1.IsWaitServerUpdateGuideData
  L4_1, L5_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1273-1292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:_ReduceWaitServerFlag]
GuideServer.ReduceWaitServerFlag = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = FlagDisabledInputWhenRequestData
  if not L2_1 then
    return
  end
  if A1_1 then
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.contains
    L3_1 = A0_1.waitFlags
    L4_1 = A1_1
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L2_1 = _UPVALUE1_.table
      L2_1 = L2_1.removebyvalue
      L3_1 = A0_1.waitFlags
      L4_1 = A1_1
      L2_1(L3_1, L4_1)
    else
      L2_1 = _UPVALUE2_
      L3_1 = "_ReduceWaitServerFlag not have flagName"
      L4_1 = A0_1.waitServerUpdateGuideDataNum
      L5_1 = A1_1
      L2_1(L3_1, L4_1, L5_1)
      return
    end
  end
  L2_1 = A0_1.waitServerUpdateGuideDataNum
  L2_1 = L2_1 - 1
  A0_1.waitServerUpdateGuideDataNum = L2_1
  L2_1 = _UPVALUE2_
  L3_1 = "_ReduceWaitServerFlag"
  L4_1 = A0_1.waitServerUpdateGuideDataNum
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = A0_1.waitServerUpdateGuideDataNum
  if L2_1 < 0 then
    A0_1.waitServerUpdateGuideDataNum = 0
    L2_1 = _UPVALUE3_
    L3_1 = "GuideServer.waitServerUpdateGuideDataNum < 0, 请保存log提单给开发排查"
    L4_1 = A0_1.waitServerUpdateGuideDataNum
    L2_1(L3_1, L4_1)
  end
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtWaitServerGuideDataStateUpdate
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L5_1 = A0_1
  L4_1 = A0_1.IsWaitServerUpdateGuideData
  L4_1, L5_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1294-1296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:IsNewPlayerGuiding]
GuideServer.IsNewPlayerGuiding = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.playingStageId
  L2_1 = newPlayerGuideStage1
  L1_1 = L1_1 == L2_1
  return L1_1
end

-- Original source =?, lines 1298-1303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:SetGuideNotForceGuideEnd]
GuideServer.SetGuideNotForceGuideEnd = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "GuideServer:SetGuideNotForceGuideEnd"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if A1_1 then
    L2_1 = A0_1.newPlayerGuideStage
    if L2_1 then
      L2_1 = _UPVALUE1_.table
      L2_1 = L2_1.contains
      L3_1 = A0_1.newPlayerGuideStage
      L4_1 = A1_1
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L2_1 = _UPVALUE1_.table
        L2_1 = L2_1.removebyvalue
        L3_1 = A0_1.newPlayerGuideStage
        L4_1 = A1_1
        L2_1(L3_1, L4_1)
      end
    end
  end
end

-- Original source =?, lines 1305-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:ResetNextForceSkipSeamless]
GuideServer.ResetNextForceSkipSeamless = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "GuideServer:ResetNextForceSkipSeamless"
  L1_1(L2_1)
  _UPVALUE1_.NextForceSkipSeamless = false
end

-- Original source =?, lines 1311-1327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:CheckNextForceSkipSeamless]
GuideServer.CheckNextForceSkipSeamless = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.CheckIsHDD
    L1_1 = L1_1()
    L2_1 = _UPVALUE2_
    L3_1 = "GuideServer:CheckNextForceSkipSeamless"
    L4_1 = _UPVALUE3_.NextForceSkipSeamless
    L5_1 = _UPVALUE3_.LastInGameSuccess
    L6_1 = L1_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    if L1_1 then
      L2_1 = true
      return L2_1
    end
    L2_1 = _UPVALUE3_.NextForceSkipSeamless
    if L2_1 then
      L2_1 = _UPVALUE3_.LastInGameSuccess
      L2_1 = not L2_1
    end
    return L2_1
  else
    L1_1 = false
    return L1_1
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 1330-1333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GuideServer][string:SetLastInGameSuccessFail]
GuideServer.SetLastInGameSuccessFail = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  LastInGameSuccess = false
  L1_1 = _UPVALUE1_
  L2_1 = "GuideServer:SetLastInGameSuccessFail"
  L3_1 = NextForceSkipSeamless
  L4_1 = LastInGameSuccess
  L1_1(L2_1, L3_1, L4_1)
end

return GuideServer
