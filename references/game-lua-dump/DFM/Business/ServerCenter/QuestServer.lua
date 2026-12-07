-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.QuestServer
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestServer = {}

-- Original source =?, lines 34-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:Ctor]
QuestServer.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = {}
  A0_1._questId2QuestDict = L1_1
  L1_1 = {}
  A0_1._underwayQuestId2QuestDict = L1_1
  L1_1 = {}
  A0_1._solQuestLineId2QuestLineDict = L1_1
  L1_1 = {}
  A0_1._solSeasonQuestLineId2LineDict = L1_1
  L1_1 = {}
  A0_1._solRebirthLineId2LineDict = L1_1
  A0_1._questCollectorData = nil
  A0_1.curSeasonId = 0
  A0_1._questFactData = nil
  A0_1._questInvestigationBoardData = nil
  L1_1 = {}
  A0_1._questId2CondGroupIdsForInvestigation = L1_1
  L1_1 = {}
  A0_1._newlyUnlockedIds = L1_1
  L1_1 = {}
  A0_1._pendingCluePopupItems = L1_1
  L1_1 = {}
  A0_1._pendingCluePopupIdSet = L1_1
  L1_1 = {}
  A0_1._cachedNtfQuestIds = L1_1
  A0_1._bHasPendingInvestigationPopup = false
  A0_1._bInitQuestLineNQuestDataAlready = false
  A0_1._bCanUpdateReddot = false
  L1_1 = {}
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtUpdateObjectiveState"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateObjectiveState = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtUpdateQuestState"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateQuestState = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtQuestSubmitItemsSuccess"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtQuestSubmitItemsSuccess = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtQuestTrackingStateUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtQuestTrackingStateUpdate = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtLockedQuestLineOpen"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtLockedQuestLineOpen = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtUpdateSeasonLevel"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateSeasonLevel = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtCacheLockedQuestLineOpen"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtCacheLockedQuestLineOpen = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtQuestAcceptSuccess"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtQuestAcceptSuccess = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtQuestGetReward"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtQuestGetReward = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtQuestObjectiveUpdateTips"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtQuestObjectiveUpdateTips = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtUpdateQuestReddots"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateQuestReddots = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtShowNewQuestInfo"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtShowNewQuestInfo = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtSeasonClose"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSeasonClose = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtQuestExitDetailView"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtQuestExitDetailView = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtSeasonInfoUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSeasonInfoUpdate = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtSeasonCollectorRefresh"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSeasonCollectorRefresh = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtSeasonCollectorLockRefresh"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSeasonCollectorLockRefresh = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtSeasonCollectorRewardRefresh"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSeasonCollectorRewardRefresh = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtSeasonOvertimeRewardTaken"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSeasonOvertimeRewardTaken = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtQuestSeasonCollectorTimeRefresh"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtQuestSeasonCollectorTimeRefresh = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtInvestigationBoardUnlockChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtInvestigationBoardUnlockChanged = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtInvestigationBoardCluePopup"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtInvestigationBoardCluePopup = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "QuestServer.evtQuestSeasonChange"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtQuestSeasonChange = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtRebirthWeeklyTakeReward"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtRebirthWeeklyTakeReward = L2_1
  L2_1 = LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtRebirthWeeklyRefresh"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtRebirthWeeklyRefresh = L2_1
  A0_1.Events = L1_1
  A0_1._server_time = 0
  A0_1._client_time_recive_pkg = 0
  L1_1 = CreateCPlusCallBack
  L2_1 = A0_1.GetLuaQuestDataFunc
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  A0_1.server_quest_data_req = L1_1
  L1_1 = _UPVALUE1_.Get
  L2_1 = GetWorld
  L2_1, L3_1, L4_1, L5_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = L1_1.GetLuaQuestData
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = A0_1.server_quest_data_req
  L1_1(L2_1, L3_1)
  L1_1 = {}
  A0_1._questObjectiveId2QuestIdDict = L1_1
  L1_1 = {}
  A0_1._questConditionId2QuestIdDict = L1_1
  L1_1 = {}
  A0_1._questRewardId2QuestIdDict = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "QuestLine"
  L4_1 = A0_1._OnHotfixQuestLineDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._questLinenDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "Quest"
  L4_1 = A0_1._OnHotfixQuestDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._questDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "QuestObjectives"
  L4_1 = A0_1._OnHotfixQuestObjectivesDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._questObjectivesDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "ComplexPropObjective"
  L4_1 = A0_1._OnComplexPropObjectiveDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._ComplexPropObjectiveDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "QuestRewards"
  L4_1 = A0_1._OnHotfixQuestRewardsDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._questRewardsDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "QuestCondition"
  L4_1 = A0_1._OnHotfixQuestConditionDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._questConditionDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "SeasonQuestLine"
  L4_1 = A0_1._OnHotfixSeasonQuestLineDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._seasonQuestLineDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "SeasonQuestStage"
  L4_1 = A0_1._OnHotfixSeasonQuestStageDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._seasonQuestStageDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "SeasonQuestGroup"
  L4_1 = A0_1._OnHotfixSeasonQuestGroupDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._seasonQuestGroupDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "RebirthQuestline"
  L4_1 = A0_1._OnHotFixRebirthLineDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._rebirthLineDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "RebirthPrerequestGroup"
  L4_1 = A0_1._OnHotFixRebirthPrerequestGroupDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._rebirthPrequestGroupDTHotfixHandle = L1_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.AddHotfixCallback
  L3_1 = "RebirthTextConfig"
  L4_1 = A0_1._OnHotFixRebirthTextConfigDT
  L5_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._rebirthTextConfigDTHotfixHandle = L1_1
  L1_1 = {}
  L1_1.Star = 1
  L1_1.Collection = 2
  L1_1.Fate = 3
  L1_1.Mission = 4
  A0_1.EQuestSeasonConditionType = L1_1
end

-- Original source =?, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:OnInitServer]
QuestServer.OnInitServer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSQuestDataChangeNtf"
  L4_1 = A0_1._CSQuestDataChangeNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1._InitData
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.RoleInfoServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSeasonLevelUpdate
  L4_1 = A0_1._OpenLevelAchieved
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = A0_1.Events
  L3_1 = L3_1.evtUpdateQuestState
  L4_1 = A0_1._OnUpdateQuestStateForInvestigation
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 163-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:OnDestroyServer]
QuestServer.OnDestroyServer = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._questLinenDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._questLinenDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._questDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._questDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._questObjectivesDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._questObjectivesDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._ComplexPropObjectiveDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._ComplexPropObjectiveDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._questRewardsDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._questRewardsDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._seasonQuestLineDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._seasonQuestLineDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._seasonQuestStageDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._seasonQuestStageDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._seasonQuestGroupDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._seasonQuestGroupDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._rebirthLineDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._rebirthLineDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._rebirthPrequestGroupDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._rebirthPrequestGroupDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.DataTableHotfixManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveHotfixCallback
  L3_1 = A0_1._rebirthTextConfigDTHotfixHandle
  L1_1(L2_1, L3_1)
  A0_1._rebirthTextConfigDTHotfixHandle = nil
  L1_1 = Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveAllNtfListenerByCaller
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  A0_1._questId2QuestDict = nil
  A0_1._underwayQuestId2QuestDict = nil
  A0_1._solQuestLineId2QuestLineDict = nil
  A0_1._solSeasonQuestLineId2LineDict = nil
  A0_1._solRebirthLineId2LineDict = nil
  A0_1._questObjectiveId2QuestIdDict = nil
  A0_1._questConditionId2QuestIdDict = nil
  A0_1._questRewardId2QuestIdDict = nil
  L1_1 = _UPVALUE1_.Get
  L2_1 = GetWorld
  L2_1, L3_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1)
  L1_1 = L1_1.GetLuaQuestData
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = A0_1.server_quest_data_req
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.RoleInfoServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSeasonLevelUpdate
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 203-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:OnLoadingLogin2Frontend]
QuestServer.OnLoadingLogin2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1
  L3_1 = A0_1
  L2_1 = A0_1.FetchServerData
  L2_1(L3_1)
end

-- Original source =?, lines 207-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:OnLoadingGame2Frontend]
QuestServer.OnLoadingGame2Frontend = function(A0_1, A1_1)
  local L2_1, L3_1
  A0_1._bInitQuestLineNQuestDataAlready = false
  A0_1._bCanUpdateReddot = false
  L3_1 = A0_1
  L2_1 = A0_1.FetchServerData
  L2_1(L3_1)
  A0_1._solUnderwayQuest = nil
end

-- Original source =?, lines 214-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:OnLoadingFrontend2Game]
QuestServer.OnLoadingFrontend2Game = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = {}
  A0_1._questId2QuestDict = L2_1
  L2_1 = {}
  A0_1._underwayQuestId2QuestDict = L2_1
  L2_1 = {}
  A0_1._solQuestLineId2QuestLineDict = L2_1
  L2_1 = {}
  A0_1._solSeasonQuestLineId2LineDict = L2_1
  L2_1 = {}
  A0_1._solRebirthLineId2LineDict = L2_1
  L2_1 = {}
  A0_1._questObjectiveId2QuestIdDict = L2_1
  L2_1 = {}
  A0_1._questConditionId2QuestIdDict = L2_1
  L2_1 = {}
  A0_1._questRewardId2QuestIdDict = L2_1
  A0_1._bInitQuestLineNQuestDataAlready = false
  A0_1._bCanUpdateReddot = false
  L3_1 = A0_1
  L2_1 = A0_1._GetAllSOLUnderwayQuestForce
  L2_1 = L2_1(L3_1)
  A0_1._solUnderwayQuest = L2_1
  A0_1._questCollectorData = nil
  A0_1._questFactData = nil
end

-- Original source =?, lines 232-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:OnGameFlowChangeEnter]
QuestServer.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = IsPS5Family
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = EGameFlowStageType
    L2_1 = L2_1.ModeHall
    if A1_1 == L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._SyncPS5Activities
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 241-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetLuaQuestDataFunc]
QuestServer.GetLuaQuestDataFunc = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L2_1 = pairs
  L3_1 = A0_1._questId2QuestDict
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_
    L7_1 = L7_1()
    L7_1.quest_id = L5_1
    L8_1 = L6_1.state
    L7_1.quest_state = L8_1
    L8_1 = L6_1.acceptTime
    L7_1.quest_accept_time = L8_1
    L8_1 = L6_1.expire_time
    L7_1.expire_time = L8_1
    L8_1 = setdefault
    L9_1 = L6_1.reward_time
    L10_1 = L7_1.reward_time
    L8_1 = L8_1(L9_1, L10_1)
    L7_1.reward_time = L8_1
    L7_1.marked = false
    L8_1 = A0_1._server_time
    L7_1.ServerTime = L8_1
    L8_1 = TimeUtil
    L8_1 = L8_1.GetTimeSeconds
    L9_1 = A0_1
    L8_1 = L8_1(L9_1)
    L9_1 = A0_1._client_time_recive_pkg
    L9_1 = L8_1 - L9_1
    L10_1 = L7_1.expire_time
    L11_1 = L7_1.ServerTime
    L10_1 = L10_1 - L11_1
    L10_1 = L10_1 - L9_1
    L7_1.expire_left_time = L10_1
    L10_1 = pairs
    L11_1 = L6_1.trackingObjectivesId
    L10_1, L11_1, L12_1 = L10_1(L11_1)
    for L13_1, L14_1 in L10_1, L11_1, L12_1 do
      L15_1 = L7_1.marked_objective_id
      L15_1 = L15_1.Add
      L16_1 = L14_1
      L15_1(L16_1)
    end
    L10_1 = pairs
    L11_1 = L6_1._objectiveDict
    L10_1, L11_1, L12_1 = L10_1(L11_1)
    for L13_1, L14_1 in L10_1, L11_1, L12_1 do
      L15_1 = _UPVALUE2_
      L15_1 = L15_1()
      L16_1 = L14_1.id
      L15_1.quest_objective_id = L16_1
      L16_1 = L14_1.bIsFinsih
      L15_1.has_completed = L16_1
      L16_1 = L14_1.num
      L15_1.value = L16_1
      L16_1 = L14_1.bTracking
      L15_1.has_marked = L16_1
      L16_1 = L15_1.has_marked
      if L16_1 then
        L7_1.marked = true
      end
      L16_1 = L14_1.spendTime
      L15_1.spent_seconds = L16_1
      L16_1 = L14_1.numNeeded
      L15_1.required_count = L16_1
      L16_1 = L14_1.bAcceptedState
      L15_1.accepted_state = L16_1
      L16_1 = L7_1.quest_objectives
      L17_1 = L16_1
      L16_1 = L16_1.Add
      L18_1 = L15_1
      L16_1(L17_1, L18_1)
    end
    L10_1 = A1_1.data
    L11_1 = L10_1
    L10_1 = L10_1.Add
    L12_1 = L7_1
    L10_1(L11_1, L12_1)
  end
  L2_1 = {}
  return L2_1
end

-- Original source =?, lines 284-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:FetchServerData]
QuestServer.FetchServerData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._bInitQuestLineNQuestDataAlready
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._InitData
    L1_1(L2_1)
    L2_1 = A0_1
    L1_1 = A0_1._UpdateQuestLine
    L3_1 = Server
    L3_1 = L3_1.RoleInfoServer
    L3_1 = L3_1.seasonLevel
    L4_1 = false
    L1_1(L2_1, L3_1, L4_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1.GetAllQuest
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.GetQuestLineSeasonDataReq
  L1_1(L2_1)
  A0_1._bCanUpdateReddot = true
end

-- Original source =?, lines 295-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:ResetServerData]
QuestServer.ResetServerData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = {}
  A0_1._questId2QuestDict = L1_1
  L1_1 = {}
  A0_1._underwayQuestId2QuestDict = L1_1
  L1_1 = {}
  A0_1._solQuestLineId2QuestLineDict = L1_1
  A0_1._questCollectorData = nil
  A0_1._questFactData = nil
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.SetMap
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.QuestSeasonInvestigationBoardSubReddot
  L4_1 = {}
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.SetMap
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.QuestSeasonInvestigationBoardAnimPlayed
  L4_1 = {}
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1._InitData
  L1_1(L2_1)
end

-- Original source =?, lines 317-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotfixQuestLineDT]
QuestServer.OnHotfixQuestLineDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_
      L10_1 = " >>>>>>>>>> xhz >> OnHotfixQuestLineDT >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = A0_1._solQuestLineId2QuestLineDict
        L11_1 = L9_1.QuestLineID
        L10_1 = L10_1[L11_1]
        if not L10_1 then
          goto lbl_127
        end
        L11_1 = L9_1.OpenLimits
        L11_1 = #L11_1
        L12_1 = L10_1.openLimits
        L12_1 = #L12_1
        L11_1 = L11_1 ~= L12_1
        if not L11_1 then
          L12_1 = L10_1.openLimits
          L12_1 = #L12_1
          if 0 < L12_1 then
            L12_1 = ipairs
            L13_1 = L10_1.openLimits
            L12_1, L13_1, L14_1 = L12_1(L13_1)
            for L15_1, L16_1 in L12_1, L13_1, L14_1 do
              L17_1 = L9_1.OpenLimits
              L17_1 = L17_1[L15_1]
              if L16_1 ~= L17_1 then
                L11_1 = true
                break
              end
            end
          end
        end
        if not L11_1 then
          L12_1 = L9_1.OpenLevel
          L13_1 = L10_1.openLevel
          if L12_1 == L13_1 then
            goto lbl_82
          end
        end
        L12_1 = Server
        L12_1 = L12_1.RoleInfoServer
        L12_1 = L12_1.seasonLevel
        L13_1 = L9_1.OpenLevel
        L13_1 = A0_1
        L12_1 = A0_1.IsQuestCompleted
        L14_1 = L9_1.OpenLimits
        L12_1 = L12_1 >= L13_1 and L12_1
        L13_1 = L10_1.bLineOpened
        if L13_1 ~= L12_1 then
          L10_1.bLineOpened = L12_1
        end
        ::lbl_82::
        L12_1 = L9_1.RootQuestID
        L13_1 = L10_1.rootQuestId
        if L12_1 ~= L13_1 then
          L12_1 = A0_1._questId2QuestDict
          L13_1 = L9_1.RootQuestID
          L12_1 = L12_1[L13_1]
          if L12_1 then
            L14_1 = L12_1
            L13_1 = L12_1.SetQuestLine
            L15_1 = L10_1.questLineId
            L13_1(L14_1, L15_1)
            L13_1 = L12_1.state
            L14_1 = QuestState
            L14_1 = L14_1.Unread
            if L13_1 <= L14_1 then
              L14_1 = L12_1
              L13_1 = L12_1.UpdateState
              L15_1 = QuestState
              L15_1 = L15_1.Unaccepted
              L13_1(L14_1, L15_1)
            end
            L13_1 = L12_1.preQuestIdList
            L13_1 = #L13_1
            if L13_1 ~= 0 then
              L13_1 = _UPVALUE2_
              L14_1 = string
              L14_1 = L14_1.format
              L15_1 = "Hotfix Quest 【%d】 is not a Root quest for Quest Line 【%d】 in QuestLine Table !"
              L16_1 = L9_1.RootQuestID
              L17_1 = L10_1.questLineId
              L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1, L16_1, L17_1)
              L13_1(L14_1, L15_1, L16_1, L17_1)
            end
          end
        end
        L13_1 = L10_1
        L12_1 = L10_1.HotFixQuestLine
        L14_1 = L9_1
        L12_1(L13_1, L14_1)
        goto lbl_127
      else
        L10_1 = _UPVALUE2_
        L11_1 = string
        L11_1 = L11_1.format
        L12_1 = "Cannot find Quest Line 【%s】 in QuestLine Table !"
        L13_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L11_1(L12_1, L13_1)
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
      end
      ::lbl_127::
    end
  end
end

-- Original source =?, lines 378-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotfixQuestDT]
QuestServer.OnHotfixQuestDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = "QuestObjectives"
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = Facade
  L4_1 = L4_1.TableManager
  L5_1 = L4_1
  L4_1 = L4_1.GetTable
  L6_1 = "ComplexPropObjective"
  L7_1 = false
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = Facade
  L5_1 = L5_1.TableManager
  L6_1 = L5_1
  L5_1 = L5_1.GetTable
  L7_1 = "QuestRewards"
  L8_1 = false
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = Facade
  L6_1 = L6_1.TableManager
  L7_1 = L6_1
  L6_1 = L6_1.GetTable
  L8_1 = A1_1
  L9_1 = false
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  L7_1 = Facade
  L7_1 = L7_1.TableManager
  L8_1 = L7_1
  L7_1 = L7_1.GetTable
  L9_1 = "QuestCondition"
  L10_1 = false
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  if L6_1 then
    L8_1 = pairs
    L9_1 = L2_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = _UPVALUE1_
      L14_1 = " >>>>>>>>>> xhz >> OnHotfixQuestDT >> >> Table: "
      L15_1 = A1_1
      L16_1 = " index:"
      L17_1 = L11_1
      L18_1 = " row key:"
      L19_1 = L12_1
      L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
      L13_1 = L6_1[L12_1]
      if L13_1 then
        L14_1 = A0_1._questId2QuestDict
        L15_1 = L13_1.QuestID
        L14_1 = L14_1[L15_1]
        if L14_1 then
          L15_1 = L13_1.PreviousIDList
          if L15_1 then
            L15_1 = L13_1.PreviousIDList
            L15_1 = #L15_1
            L16_1 = false
            L17_1 = pairs
            L18_1 = L13_1.PreviousIDList
            L17_1, L18_1, L19_1 = L17_1(L18_1)
            for L20_1, L21_1 in L17_1, L18_1, L19_1 do
              L22_1 = A0_1._questId2QuestDict
              L22_1 = L22_1[L21_1]
              if L22_1 ~= nil then
                if 1 < L15_1 then
                  L24_1 = L22_1
                  L23_1 = L22_1.AddMultiPostQuest
                  L25_1 = L14_1
                  L23_1(L24_1, L25_1)
                  L24_1 = L22_1
                  L23_1 = L22_1.IsConnectToPrevious
                  L23_1 = L23_1(L24_1)
                  if L23_1 and not L16_1 then
                    L24_1 = L22_1
                    L23_1 = L22_1.AddPostQuests
                    L25_1 = L14_1
                    L23_1(L24_1, L25_1)
                    L16_1 = true
                  end
                else
                  L24_1 = L22_1
                  L23_1 = L22_1.AddPostQuests
                  L25_1 = L14_1
                  L23_1(L24_1, L25_1)
                  L16_1 = true
                end
              end
            end
          end
          L16_1 = L14_1
          L15_1 = L14_1.DeleteQuestCondition
          L17_1 = -1
          L15_1(L16_1, L17_1)
          L15_1 = L13_1.ResetAllWhenSettlementFailed
          if L15_1 then
            L16_1 = L14_1
            L15_1 = L14_1.AddQuestCondition
            L17_1 = {}
            L17_1.QuestConditionID = -1
            L17_1.desc = ""
            L15_1(L16_1, L17_1)
          end
          L16_1 = L14_1
          L15_1 = L14_1.DeleteQuestCondition
          L17_1 = -2
          L15_1(L16_1, L17_1)
          L15_1 = L13_1.ResetAllWhenFailed
          if L15_1 then
            L16_1 = L14_1
            L15_1 = L14_1.AddQuestCondition
            L17_1 = {}
            L17_1.QuestConditionID = -2
            L17_1.desc = ""
            L15_1(L16_1, L17_1)
          end
          L15_1 = L13_1.QuestConditionIDArray
          if L15_1 then
            L15_1 = ipairs
            L16_1 = L13_1.QuestConditionIDArray
            L15_1, L16_1, L17_1 = L15_1(L16_1)
            for L18_1, L19_1 in L15_1, L16_1, L17_1 do
              L20_1 = tostring
              L21_1 = L19_1
              L20_1 = L20_1(L21_1)
              L20_1 = L7_1[L20_1]
              if L20_1 ~= nil then
                L22_1 = L14_1
                L21_1 = L14_1.AddQuestCondition
                L23_1 = L20_1
                L21_1(L22_1, L23_1)
              end
            end
          end
          L15_1 = L13_1.ObjectiveList
          if L15_1 then
            L16_1 = L14_1
            L15_1 = L14_1.GetObjectIDList
            L15_1 = L15_1(L16_1)
            L16_1 = ipairs
            L17_1 = L15_1
            L16_1, L17_1, L18_1 = L16_1(L17_1)
            for L19_1, L20_1 in L16_1, L17_1, L18_1 do
              L21_1 = A0_1._questObjectiveId2QuestIdDict
              L21_1[L20_1] = nil
            end
            L17_1 = L14_1
            L16_1 = L14_1.DeleteAllQuestObjective
            L16_1(L17_1)
            L16_1 = ipairs
            L17_1 = L13_1.ObjectiveList
            L16_1, L17_1, L18_1 = L16_1(L17_1)
            for L19_1, L20_1 in L16_1, L17_1, L18_1 do
              if L3_1 then
                L21_1 = nil
                if L4_1 then
                  L22_1 = tostring
                  L23_1 = L20_1
                  L22_1 = L22_1(L23_1)
                  L21_1 = L4_1[L22_1]
                else
                  L22_1 = _UPVALUE2_
                  L23_1 = " DataTable ComplexPropObjective is nil!!!"
                  L22_1(L23_1)
                end
                L22_1 = tostring
                L23_1 = L20_1
                L22_1 = L22_1(L23_1)
                L22_1 = L3_1[L22_1]
                if L22_1 then
                  L24_1 = L14_1
                  L23_1 = L14_1.GetQusetObjectiveById
                  L25_1 = L20_1
                  L23_1 = L23_1(L24_1, L25_1)
                  if L23_1 == nil then
                    if L21_1 then
                      L25_1 = L14_1
                      L24_1 = L14_1.AddQuestObjective
                      L26_1 = L22_1
                      L27_1 = L21_1
                      L24_1(L25_1, L26_1, L27_1)
                    else
                      L25_1 = L14_1
                      L24_1 = L14_1.AddQuestObjective
                      L26_1 = L22_1
                      L24_1(L25_1, L26_1)
                      L24_1 = _UPVALUE2_
                      L25_1 = "Can't find Objective ID 【%d】 in ComplexPropObjective Table !"
                      L26_1 = L20_1
                      L24_1(L25_1, L26_1)
                    end
                    L24_1 = A0_1._questObjectiveId2QuestIdDict
                    L25_1 = L22_1.ObjectiveID
                    L26_1 = L14_1.id
                    L24_1[L25_1] = L26_1
                  else
                    L25_1 = L23_1
                    L24_1 = L23_1.HotFixObjective
                    L26_1 = L22_1
                    L27_1 = L14_1
                    L28_1 = L21_1
                    L24_1(L25_1, L26_1, L27_1, L28_1)
                  end
                else
                  L23_1 = _UPVALUE2_
                  L24_1 = string
                  L24_1 = L24_1.format
                  L25_1 = "Can't find Objective ID 【%d】 in QuestObjectives Table !"
                  L26_1 = L20_1
                  L24_1, L25_1, L26_1, L27_1, L28_1 = L24_1(L25_1, L26_1)
                  L23_1(L24_1, L25_1, L26_1, L27_1, L28_1)
                end
              end
            end
          end
          L15_1 = L13_1.RewardList
          if L15_1 then
            L16_1 = L14_1
            L15_1 = L14_1.GetAllQuestRewards
            L15_1 = L15_1(L16_1)
            L16_1 = pairs
            L17_1 = L15_1
            L16_1, L17_1, L18_1 = L16_1(L17_1)
            for L19_1, L20_1 in L16_1, L17_1, L18_1 do
              L21_1 = A0_1._questRewardId2QuestIdDict
              L21_1[L19_1] = nil
            end
            L17_1 = L14_1
            L16_1 = L14_1.DeleteAllQuestReward
            L16_1(L17_1)
            L16_1 = {}
            L17_1 = ipairs
            L18_1 = table
            L18_1 = L18_1.tolist
            L19_1 = L13_1.RewardList
            L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1 = L18_1(L19_1)
            L17_1, L18_1, L19_1 = L17_1(L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1)
            for L20_1, L21_1 in L17_1, L18_1, L19_1 do
              L22_1 = L5_1[L21_1]
              if L22_1 ~= nil then
                L24_1 = L14_1
                L23_1 = L14_1.AddQuestReward
                L25_1 = L22_1
                L23_1(L24_1, L25_1)
                L23_1 = A0_1._questRewardId2QuestIdDict
                L24_1 = L14_1.id
                L23_1[L21_1] = L24_1
              else
                L23_1 = _UPVALUE2_
                L24_1 = string
                L24_1 = L24_1.format
                L25_1 = " Can't find Reward ID 【%d】 in QuestRewards Table !"
                L26_1 = L21_1
                L24_1, L25_1, L26_1, L27_1, L28_1 = L24_1(L25_1, L26_1)
                L23_1(L24_1, L25_1, L26_1, L27_1, L28_1)
              end
            end
          end
          L16_1 = L14_1
          L15_1 = L14_1.HotFixQuest
          L17_1 = L13_1
          L15_1(L16_1, L17_1)
        else
          L16_1 = A0_1
          L15_1 = A0_1._OnCreateQuestData
          L17_1 = L13_1
          L18_1 = L3_1
          L19_1 = L5_1
          L20_1 = L4_1
          L21_1 = L7_1
          L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
          L16_1 = A0_1._questId2QuestDict
          L17_1 = L15_1.id
          L16_1[L17_1] = L15_1
        end
      else
        L14_1 = _UPVALUE2_
        L15_1 = string
        L15_1 = L15_1.format
        L16_1 = "Cannot find Quest 【%s】 in Quest Table !"
        L17_1 = L12_1
        L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1 = L15_1(L16_1, L17_1)
        L14_1(L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1)
      end
    end
  end
  L8_1 = pairs
  L9_1 = A0_1._questId2QuestDict
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = false
    L14_1 = pairs
    L15_1 = L12_1.preQuestIdList
    L14_1, L15_1, L16_1 = L14_1(L15_1)
    for L17_1, L18_1 in L14_1, L15_1, L16_1 do
      L19_1 = A0_1._questId2QuestDict
      L19_1 = L19_1[L18_1]
      if L19_1 ~= nil then
        L20_1 = L12_1.preQuestIdList
        L20_1 = #L20_1
        if 1 < L20_1 then
          L21_1 = L19_1
          L20_1 = L19_1.AddMultiPostQuest
          L22_1 = L12_1
          L20_1(L21_1, L22_1)
          L21_1 = L19_1
          L20_1 = L19_1.IsConnectToPrevious
          L20_1 = L20_1(L21_1)
          if L20_1 and not L13_1 then
            L21_1 = L19_1
            L20_1 = L19_1.AddPostQuests
            L22_1 = L12_1
            L20_1(L21_1, L22_1)
            L13_1 = true
          end
        else
          L21_1 = L19_1
          L20_1 = L19_1.AddPostQuests
          L22_1 = L12_1
          L20_1(L21_1, L22_1)
          L13_1 = true
        end
      end
    end
  end
end

-- Original source =?, lines 529-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotfixQuestObjectivesDT]
QuestServer.OnHotfixQuestObjectivesDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = "ComplexPropObjective"
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = Facade
  L4_1 = L4_1.TableManager
  L5_1 = L4_1
  L4_1 = L4_1.GetTable
  L6_1 = A1_1
  L7_1 = false
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  if L4_1 then
    L5_1 = pairs
    L6_1 = L2_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = _UPVALUE1_
      L11_1 = " >>>>>>>>>> xhz >> OnHotfixQuestObjectivesDT >> Table: "
      L12_1 = A1_1
      L13_1 = " index:"
      L14_1 = L8_1
      L15_1 = " row key:"
      L16_1 = L9_1
      L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
      L10_1 = L4_1[L9_1]
      if L10_1 then
        L11_1 = A0_1._questObjectiveId2QuestIdDict
        L12_1 = L10_1.ObjectiveID
        L11_1 = L11_1[L12_1]
        if L11_1 then
          L12_1 = A0_1._questId2QuestDict
          L12_1 = L12_1[L11_1]
          if L12_1 then
            L13_1 = nil
            if L3_1 then
              L14_1 = tostring
              L15_1 = L10_1.ObjectiveID
              L14_1 = L14_1(L15_1)
              L13_1 = L3_1[L14_1]
            else
              L14_1 = _UPVALUE2_
              L15_1 = " HotfixQuestObjectives: DataTable ComplexPropObjective is nil!!!"
              L14_1(L15_1)
            end
            L15_1 = L12_1
            L14_1 = L12_1.GetQusetObjectiveById
            L16_1 = L10_1.ObjectiveID
            L14_1 = L14_1(L15_1, L16_1)
            if L14_1 then
              L16_1 = L14_1
              L15_1 = L14_1.HotFixObjective
              L17_1 = L10_1
              L18_1 = L12_1
              L19_1 = L13_1
              L15_1(L16_1, L17_1, L18_1, L19_1)
            end
          end
        end
      else
        L11_1 = _UPVALUE2_
        L12_1 = string
        L12_1 = L12_1.format
        L13_1 = "Cannot find Quest Objective 【%s】 in QuestObjectives Table !"
        L14_1 = L9_1
        L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1 = L12_1(L13_1, L14_1)
        L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
      end
    end
  end
end

-- Original source =?, lines 562-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotfixQuestConditionDT]
QuestServer.OnHotfixQuestConditionDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_
      L10_1 = " >>>>>>>>>> xhz >> OnHotfixQuestObjectivesDT >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = A0_1._questConditionId2QuestIdDict
        L11_1 = L9_1.QuestConditionID
        L10_1 = L10_1[L11_1]
        if L10_1 then
          L11_1 = A0_1._questId2QuestDict
          L11_1 = L11_1[L10_1]
          if L11_1 then
            L13_1 = L11_1
            L12_1 = L11_1.GetQusetConditionById
            L14_1 = L9_1.QuestConditionID
            L12_1 = L12_1(L13_1, L14_1)
            if L12_1 then
              L14_1 = L12_1
              L13_1 = L12_1.HotFixObjective
              L15_1 = L9_1
              L16_1 = L11_1
              L13_1(L14_1, L15_1, L16_1)
            end
          end
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = string
        L11_1 = L11_1.format
        L12_1 = "Cannot find Quest Objective 【%s】 in QuestObjectives Table !"
        L13_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L11_1(L12_1, L13_1)
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
      end
    end
  end
end

-- Original source =?, lines 588-612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnComplexPropObjectiveDT]
QuestServer.OnComplexPropObjectiveDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_
      L10_1 = " >>>>>>>>>> xhz >> OnHotfixQuestRewardsDT >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = A0_1._questObjectiveId2QuestIdDict
        L11_1 = L9_1.ObjectiveID
        L10_1 = L10_1[L11_1]
        if L10_1 then
          L11_1 = A0_1._questId2QuestDict
          L11_1 = L11_1[L10_1]
          if L11_1 then
            L13_1 = L11_1
            L12_1 = L11_1.GetQusetObjectiveById
            L14_1 = L9_1.ObjectiveID
            L12_1 = L12_1(L13_1, L14_1)
            if L12_1 then
              L14_1 = L12_1
              L13_1 = L12_1.AddComplexPropObjective
              L15_1 = L9_1
              L13_1(L14_1, L15_1)
            end
          end
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = string
        L11_1 = L11_1.format
        L12_1 = "Cannot find Quest Objective 【%s】 in ComplexPropObjective Table !"
        L13_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1 = L11_1(L12_1, L13_1)
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
      end
    end
  end
end

-- Original source =?, lines 614-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotfixQuestRewardsDT]
QuestServer.OnHotfixQuestRewardsDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_
      L10_1 = " >>>>>>>>>> xhz >> OnHotfixQuestRewardsDT >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = A0_1._questRewardId2QuestIdDict
        L11_1 = L9_1.RewardID
        L10_1 = L10_1[L11_1]
        if L10_1 then
          L11_1 = A0_1._questId2QuestDict
          L11_1 = L11_1[L10_1]
          if L11_1 then
            L13_1 = L11_1
            L12_1 = L11_1.HotFixQuestRewardById
            L14_1 = L9_1.RewardID
            L15_1 = L9_1
            L12_1(L13_1, L14_1, L15_1)
          end
        else
          L11_1 = _UPVALUE2_
          L12_1 = string
          L12_1 = L12_1.format
          L13_1 = "Cannot find Quest Reward 【%d】 in RewardId2QuestId map, maybe add new reward line and not be used in Quest Table !"
          L14_1 = L9_1.RewardID
          L12_1, L13_1, L14_1, L15_1 = L12_1(L13_1, L14_1)
          L11_1(L12_1, L13_1, L14_1, L15_1)
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = string
        L11_1 = L11_1.format
        L12_1 = "Cannot find Quest Reward 【%s】 in QuestRewards Table !"
        L13_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1 = L11_1(L12_1, L13_1)
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
      end
    end
  end
end

-- Original source =?, lines 644-663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotfixSeasonQuestLineDT]
QuestServer.OnHotfixSeasonQuestLineDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_
      L10_1 = " >>>>>>>>>> xhz >> OnHotfixSeasonQuestLineDT >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = A0_1._solSeasonQuestLineId2LineDict
        L11_1 = L9_1.LineID
        L10_1 = L10_1[L11_1]
        if L10_1 then
          L12_1 = L10_1
          L11_1 = L10_1.HotFixQuestLine
          L13_1 = L9_1
          L11_1(L12_1, L13_1)
        else
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = string
        L11_1 = L11_1.format
        L12_1 = "Cannot find Quest Line 【%s】 in QuestLine Table !"
        L13_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1 = L11_1(L12_1, L13_1)
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
      end
    end
  end
end

-- Original source =?, lines 665-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotfixSeasonQuestStageDT]
QuestServer.OnHotfixSeasonQuestStageDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_
      L10_1 = " >>>>>>>>>> xhz >> OnHotfixSeasonQuestLineDT >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = pairs
        L11_1 = A0_1._solQuestLineId2QuestLineDict
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L16_1 = L14_1
          L15_1 = L14_1.GetStageInfoByID
          L17_1 = L9_1.StageID
          L15_1 = L15_1(L16_1, L17_1)
          if L15_1 then
            L16_1 = L14_1
            L15_1 = L14_1.InitSeasonStageCfg
            L17_1 = L9_1
            L15_1(L16_1, L17_1)
          end
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = string
        L11_1 = L11_1.format
        L12_1 = "Cannot find Quest Line 【%s】 in QuestLine Table !"
        L13_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L11_1(L12_1, L13_1)
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
      end
    end
  end
end

-- Original source =?, lines 686-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotfixSeasonQuestGroupDT]
QuestServer.OnHotfixSeasonQuestGroupDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE1_
      L10_1 = " >>>>>>>>>> xhz >> OnHotfixSeasonQuestLineDT >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = pairs
        L11_1 = A0_1._solQuestLineId2QuestLineDict
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L16_1 = L14_1
          L15_1 = L14_1.GetGroupInfo
          L17_1 = L9_1.GroupID
          L15_1 = L15_1(L16_1, L17_1)
          if L15_1 then
            L16_1 = L14_1
            L15_1 = L14_1.InitSeasonGroupCfg
            L17_1 = L9_1
            L15_1(L16_1, L17_1)
          end
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = string
        L11_1 = L11_1.format
        L12_1 = "Cannot find Quest Line 【%s】 in QuestLine Table !"
        L13_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L11_1(L12_1, L13_1)
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
      end
    end
  end
end

-- Original source =?, lines 707-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotFixRebirthLineDT]
QuestServer.OnHotFixRebirthLineDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = _ENV
  L3_1 = "--QuestServer:OnHotfixActivityRebirthLineTable--"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = _UPVALUE1_.pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _ENV
      L10_1 = " >>>>>>>>>> xhz >> OnHotfixActivityRebirthLineTable >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = A0_1._solRebirthLineId2LineDict
        L11_1 = L9_1.rebirthLineId
        L10_1 = L10_1[L11_1]
        if L10_1 then
          L12_1 = L10_1
          L11_1 = L10_1.InitRebirthLine
          L13_1 = L9_1
          L11_1(L12_1, L13_1)
        else
          L11_1 = _UPVALUE1_.ActivityRebirthLineStruct
          L12_1 = L11_1
          L11_1 = L11_1.New
          L13_1 = L9_1
          L11_1 = L11_1(L12_1, L13_1)
          L12_1 = A0_1._solRebirthLineId2LineDict
          L13_1 = L11_1.rebirthLineId
          L12_1[L13_1] = L11_1
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = _UPVALUE1_.string
        L11_1 = L11_1.format
        L12_1 = "Cannot find Rebirthline Line 【%s】 in Table !"
        L13_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1 = L11_1(L12_1, L13_1)
        L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
      end
    end
  end
end

-- Original source =?, lines 731-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotFixRebirthPrerequestGroupDT]
QuestServer.OnHotFixRebirthPrerequestGroupDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = _ENV
  L3_1 = "--QuestServer:OnHotFixActivityRebirthPrerequestGroup--"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = _UPVALUE1_.pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _ENV
      L10_1 = " >>>>>>>>>> xhz >> OnHotFixActivityRebirthPrerequestGroup >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = _UPVALUE1_.pairs
        L11_1 = A0_1._solRebirthLineId2LineDict
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L16_1 = L14_1
          L15_1 = L14_1.GetGroupInfoById
          L17_1 = L9_1.GroupID
          L15_1 = L15_1(L16_1, L17_1)
          if L15_1 then
            L16_1 = L14_1
            L15_1 = L14_1.InitPrerequestGroup
            L17_1 = L9_1
            L15_1(L16_1, L17_1)
          end
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = "Group is not associate with a Rebirth line"
        L10_1(L11_1)
      end
    end
  end
end

-- Original source =?, lines 753-772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnHotFixRebirthTextConfigDT]
QuestServer.OnHotFixRebirthTextConfigDT = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = _ENV
  L3_1 = "--QuestServer:OnHotFixActivityRebirthPrerequestGroup--"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.DataTableHotfixManager
  L3_1 = L2_1
  L2_1 = L2_1.GetHotfixedKeys
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = A1_1
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 then
    L4_1 = _UPVALUE1_.pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _ENV
      L10_1 = " >>>>>>>>>> xhz >> OnHotFixActivityRebirthPrerequestGroup >> >> Table: "
      L11_1 = A1_1
      L12_1 = " index:"
      L13_1 = L7_1
      L14_1 = " row key:"
      L15_1 = L8_1
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      L9_1 = L3_1[L8_1]
      if L9_1 then
        L10_1 = _UPVALUE1_.pairs
        L11_1 = A0_1._solRebirthLineId2LineDict
        L10_1, L11_1, L12_1 = L10_1(L11_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L15_1 = L14_1.textRowId
          L16_1 = L9_1.TextRowId
          if L15_1 == L16_1 then
            L16_1 = L14_1
            L15_1 = L14_1.InitTextConfig
            L17_1 = L9_1
            L15_1(L16_1, L17_1)
          end
        end
      else
        L10_1 = _UPVALUE2_
        L11_1 = "Group is not associate with a Rebirth line"
        L10_1(L11_1)
      end
    end
  end
end

-- Original source =?, lines 777-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_InitData]
QuestServer.InitData = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "QuestServer._InitData"
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._InitQuestData
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._InitQuestLineData
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._InitRebirthLineTable
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._InitInvestigationBoardData
  L1_1(L2_1)
end

-- Original source =?, lines 785-846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnCreateQuestData]
QuestServer.OnCreateQuestData = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L6_1 = _ENV
  L7_1 = L6_1
  L6_1 = L6_1.New
  L8_1 = A1_1
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = _UPVALUE1_.ipairs
  L8_1 = _UPVALUE1_.table
  L8_1 = L8_1.tolist
  L9_1 = A1_1.ObjectiveList
  L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L8_1(L9_1)
  L7_1, L8_1, L9_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = _UPVALUE1_.tostring
    L13_1 = L11_1
    L12_1 = L12_1(L13_1)
    L12_1 = A2_1[L12_1]
    if L12_1 ~= nil then
      L13_1 = L12_1.Type
      L14_1 = _UPVALUE1_.QuestObjectiveType
      L14_1 = L14_1.Submit
      if L13_1 == L14_1 then
        L13_1 = L12_1.IsComplexPropObjective
        if L13_1 then
          L13_1 = 0
          L14_1 = L12_1.Param1
          if L14_1 ~= "" then
            L14_1 = _UPVALUE1_.tonumber
            L15_1 = L12_1.Param1
            L14_1 = L14_1(L15_1)
            L13_1 = L14_1
          else
            L14_1 = _UPVALUE1_.tonumber
            L15_1 = L11_1
            L14_1 = L14_1(L15_1)
            L13_1 = L14_1
          end
          if A4_1 then
            L14_1 = _UPVALUE1_.tostring
            L15_1 = L13_1
            L14_1 = L14_1(L15_1)
            L14_1 = A4_1[L14_1]
            if L14_1 ~= nil then
              L16_1 = L6_1
              L15_1 = L6_1.AddQuestObjective
              L17_1 = L12_1
              L18_1 = L14_1
              L15_1(L16_1, L17_1, L18_1)
            else
              L15_1 = _UPVALUE2_
              L16_1 = _UPVALUE1_.string
              L16_1 = L16_1.format
              L17_1 = "Can't find ComplexPropObjective's RuleID 【%d】 in ComplexPropObjective Table !"
              L18_1 = L13_1
              L16_1, L17_1, L18_1 = L16_1(L17_1, L18_1)
              L15_1(L16_1, L17_1, L18_1)
            end
          else
            L14_1 = _UPVALUE2_
            L15_1 = "DataTable complexPropObjCfg is nil !!!"
            L14_1(L15_1)
          end
      end
      else
        L14_1 = L6_1
        L13_1 = L6_1.AddQuestObjective
        L15_1 = L12_1
        L13_1(L14_1, L15_1)
      end
    else
      L13_1 = _UPVALUE2_
      L14_1 = _UPVALUE1_.string
      L14_1 = L14_1.format
      L15_1 = "Can't find Objective ID 【%d】 in QuestObjectives Table !"
      L16_1 = L11_1
      L14_1, L15_1, L16_1, L17_1, L18_1 = L14_1(L15_1, L16_1)
      L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
    end
    L13_1 = A0_1._questObjectiveId2QuestIdDict
    L14_1 = L6_1.id
    L13_1[L11_1] = L14_1
  end
  L8_1 = L6_1
  L7_1 = L6_1.ResetQuestCondition
  L7_1(L8_1)
  L7_1 = A1_1.ResetAllWhenSettlementFailed
  if L7_1 then
    L8_1 = L6_1
    L7_1 = L6_1.AddQuestCondition
    L9_1 = {}
    L9_1.QuestConditionID = -1
    L9_1.desc = ""
    L7_1(L8_1, L9_1)
  end
  L7_1 = A1_1.ResetAllWhenFailed
  if L7_1 then
    L8_1 = L6_1
    L7_1 = L6_1.AddQuestCondition
    L9_1 = {}
    L9_1.QuestConditionID = -2
    L9_1.desc = ""
    L7_1(L8_1, L9_1)
  end
  L7_1 = _UPVALUE1_.ipairs
  L8_1 = A1_1.QuestConditionIDArray
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  for L10_1, L11_1 in L7_1, L8_1, L9_1 do
    L12_1 = _UPVALUE1_.tostring
    L13_1 = L11_1
    L12_1 = L12_1(L13_1)
    L12_1 = A5_1[L12_1]
    if L12_1 ~= nil then
      L14_1 = L6_1
      L13_1 = L6_1.AddQuestCondition
      L15_1 = L12_1
      L13_1(L14_1, L15_1)
    end
  end
  L7_1 = {}
  L8_1 = _UPVALUE1_.ipairs
  L9_1 = _UPVALUE1_.table
  L9_1 = L9_1.tolist
  L10_1 = A1_1.RewardList
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L9_1(L10_1)
  L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = _UPVALUE1_.tostring
    L14_1 = L12_1
    L13_1 = L13_1(L14_1)
    L13_1 = A3_1[L13_1]
    if L13_1 ~= nil then
      L15_1 = L6_1
      L14_1 = L6_1.AddQuestReward
      L16_1 = L13_1
      L14_1(L15_1, L16_1)
      L14_1 = A0_1._questRewardId2QuestIdDict
      L15_1 = L6_1.id
      L14_1[L12_1] = L15_1
    else
      L14_1 = _UPVALUE2_
      L15_1 = _UPVALUE1_.string
      L15_1 = L15_1.format
      L16_1 = "Can't find Reward ID 【%d】 in QuestRewards Table !"
      L17_1 = L12_1
      L15_1, L16_1, L17_1, L18_1 = L15_1(L16_1, L17_1)
      L14_1(L15_1, L16_1, L17_1, L18_1)
    end
  end
  return L6_1
end

-- Original source =?, lines 848-885.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_InitQuestData]
QuestServer.InitQuestData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L1_1 = {}
  A0_1._questId2QuestDict = L1_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "Quest"
  L4_1 = false
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetTable
  L4_1 = "QuestObjectives"
  L5_1 = false
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = "QuestRewards"
  L6_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = Facade
  L4_1 = L4_1.TableManager
  L5_1 = L4_1
  L4_1 = L4_1.GetTable
  L6_1 = "ComplexPropObjective"
  L7_1 = false
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L5_1 = Facade
  L5_1 = L5_1.TableManager
  L6_1 = L5_1
  L5_1 = L5_1.GetTable
  L7_1 = "QuestCondition"
  L8_1 = false
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = pairs
  L7_1 = L1_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = A0_1._questId2QuestDict
    L12_1 = L10_1.QuestID
    L11_1 = L11_1[L12_1]
    if L11_1 == nil then
      L12_1 = A0_1
      L11_1 = A0_1._OnCreateQuestData
      L13_1 = L10_1
      L14_1 = L2_1
      L15_1 = L3_1
      L16_1 = L4_1
      L17_1 = L5_1
      L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
      L12_1 = A0_1._questId2QuestDict
      L13_1 = L11_1.id
      L12_1[L13_1] = L11_1
    else
      L11_1 = _UPVALUE1_
      L12_1 = string
      L12_1 = L12_1.format
      L13_1 = "Duplicate Quest ID 【%d】 in Quest Table ！"
      L14_1 = L10_1.QuestID
      L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L12_1(L13_1, L14_1)
      L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
    end
  end
  L6_1 = pairs
  L7_1 = A0_1._questId2QuestDict
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = false
    L12_1 = pairs
    L13_1 = L10_1.preQuestIdList
    L12_1, L13_1, L14_1 = L12_1(L13_1)
    for L15_1, L16_1 in L12_1, L13_1, L14_1 do
      L17_1 = A0_1._questId2QuestDict
      L17_1 = L17_1[L16_1]
      if L17_1 ~= nil then
        L18_1 = L10_1.preQuestIdList
        L18_1 = #L18_1
        if 1 < L18_1 then
          L19_1 = L17_1
          L18_1 = L17_1.AddMultiPostQuest
          L20_1 = L10_1
          L18_1(L19_1, L20_1)
          L19_1 = L17_1
          L18_1 = L17_1.IsConnectToPrevious
          L18_1 = L18_1(L19_1)
          if L18_1 and not L11_1 then
            L19_1 = L17_1
            L18_1 = L17_1.AddPostQuests
            L20_1 = L10_1
            L18_1(L19_1, L20_1)
            L11_1 = true
          end
        else
          L19_1 = L17_1
          L18_1 = L17_1.AddPostQuests
          L20_1 = L10_1
          L18_1(L19_1, L20_1)
          L11_1 = true
        end
      end
    end
  end
end

-- Original source =?, lines 887-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_InitQuestLineData]
QuestServer.InitQuestLineData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "QuestLine"
  L4_1 = false
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_
    L8_1 = L7_1
    L7_1 = L7_1.New
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    L8_1 = L6_1.SeasonId
    if 0 < L8_1 then
      L8_1 = _UPVALUE2_
      L9_1 = "questline exist seasonid"
      L8_1(L9_1)
    else
      L8_1 = A0_1._solQuestLineId2QuestLineDict
      L9_1 = L7_1.questLineId
      L8_1[L9_1] = L7_1
    end
    L8_1 = A0_1._questId2QuestDict
    L9_1 = L7_1.rootQuestId
    L8_1 = L8_1[L9_1]
    if L8_1 then
      L10_1 = L8_1
      L9_1 = L8_1.SetQuestLine
      L11_1 = L7_1.questLineId
      L9_1(L10_1, L11_1)
      L10_1 = L8_1
      L9_1 = L8_1.UpdateState
      L11_1 = QuestState
      L11_1 = L11_1.Unaccepted
      L9_1(L10_1, L11_1)
      L9_1 = L8_1.preQuestIdList
      L9_1 = #L9_1
      if L9_1 ~= 0 then
        L9_1 = _UPVALUE3_
        L10_1 = string
        L10_1 = L10_1.format
        L11_1 = "Quest 【%d】 is not a Root quest for Quest Line 【%d】 in QuestLine Table !"
        L12_1 = L7_1.rootQuestId
        L13_1 = L7_1.questLineId
        L10_1, L11_1, L12_1, L13_1 = L10_1(L11_1, L12_1, L13_1)
        L9_1(L10_1, L11_1, L12_1, L13_1)
      end
    end
  end
  L2_1 = Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetTable
  L4_1 = "SeasonQuestLine"
  L5_1 = false
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  if L2_1 then
    L3_1 = pairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = _UPVALUE4_
      L9_1 = L8_1
      L8_1 = L8_1.New
      L10_1 = L7_1
      L8_1 = L8_1(L9_1, L10_1)
      L9_1 = CreateCallBack
      
      function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
        local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
        L6_2 = A0_2
        L5_2 = A0_2.GetQuestInfoById
        L7_2 = A1_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L7_2 = L5_2
          L6_2 = L5_2.SetSeasonInfo
          L8_2 = A2_2
          L9_2 = A3_2
          L10_2 = A4_2
          L6_2(L7_2, L8_2, L9_2, L10_2)
        end
      end
      
      L11_1 = A0_1
      L9_1 = L9_1(L10_1, L11_1)
      L11_1 = L8_1
      L10_1 = L8_1.ForechSetQuestData
      L12_1 = L9_1
      L10_1(L11_1, L12_1)
      L10_1 = A0_1._solSeasonQuestLineId2LineDict
      L11_1 = L8_1.seasonLineId
      L10_1[L11_1] = L8_1
    end
  end
end

-- Original source =?, lines 937-966.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_InitRebirthLineTable]
QuestServer.InitRebirthLineTable = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "RebirthQuestline"
  L4_1 = false
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 then
    L2_1 = pairs
    L3_1 = L1_1
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _UPVALUE1_
      L8_1 = L7_1
      L7_1 = L7_1.New
      L9_1 = L6_1
      L7_1 = L7_1(L8_1, L9_1)
      L8_1 = _UPVALUE2_
      L9_1 = "QuestServer:_InitRebirthLineTable"
      L10_1 = L7_1.rebirthLineId
      L11_1 = L7_1.name
      L12_1 = L7_1.startTime
      L13_1 = L7_1.endTime
      L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
      L8_1 = A0_1._solRebirthLineId2LineDict
      L9_1 = L7_1.rebirthLineId
      L8_1[L9_1] = L7_1
      L9_1 = A0_1
      L8_1 = A0_1.GetQuestLineInfoById
      L10_1 = L7_1.bossQuestlineId
      L8_1 = L8_1(L9_1, L10_1)
      if L8_1 then
        L9_1 = L7_1.rebirthLineId
        L8_1._rebirthID = L9_1
      end
      L10_1 = A0_1
      L9_1 = A0_1.GetQuestLineInfoById
      L11_1 = L7_1.minionQuestlineId
      L9_1 = L9_1(L10_1, L11_1)
      L8_1 = L9_1
      if L8_1 then
        L9_1 = L7_1.rebirthLineId
        L8_1._rebirthID = L9_1
      end
      
      function L9_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2
        L2_2 = A0_1
        L3_2 = L2_2
        L2_2 = L2_2.GetQuestInfoById
        L4_2 = A0_2
        L2_2 = L2_2(L3_2, L4_2)
        if L2_2 then
          L2_2._rebirthGroupId = A1_2
          L3_2 = _UPVALUE1_.rebirthLineId
          L2_2._rebirthLineId = L3_2
        end
      end
      
      L11_1 = L7_1
      L10_1 = L7_1.SetQuestRebirthData
      L12_1 = L9_1
      L10_1(L11_1, L12_1)
    end
  end
end

-- Original source =?, lines 968-972.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_InitInvestigationBoardData]
QuestServer.InitInvestigationBoardData = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.New
  L1_1 = L1_1(L2_1)
  A0_1._questInvestigationBoardData = L1_1
  L1_1 = A0_1._questInvestigationBoardData
  L2_1 = L1_1
  L1_1 = L1_1.InitData
  L1_1(L2_1)
  L1_1 = A0_1._questInvestigationBoardData
  L2_1 = L1_1
  L1_1 = L1_1.GetQuestId2CondGroupIdsDict
  L1_1 = L1_1(L2_1)
  A0_1._questId2CondGroupIdsForInvestigation = L1_1
end

-- Original source =?, lines 978-1026.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_CSQuestDataChangeNtf]
QuestServer.CSQuestDataChangeNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
  L2_1 = _ENV
  L3_1 = _UPVALUE1_.string
  L3_1 = L3_1.format
  L4_1 = "_UpdateQuestObjectState_self._questId2QuestDict_num【%d】"
  L5_1 = A0_1._questId2QuestDict
  L5_1 = #L5_1
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1 = L3_1(L4_1, L5_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1)
  L2_1 = {}
  A0_1._cachedNtfQuestIds = L2_1
  L2_1 = _UPVALUE1_.ipairs
  L3_1 = A1_1.player_quests
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = A0_1
    L7_1 = A0_1._UpdateQuest
    L9_1 = A0_1._questId2QuestDict
    L10_1 = L6_1.quest_id
    L9_1 = L9_1[L10_1]
    L10_1 = L6_1
    L7_1(L8_1, L9_1, L10_1)
  end
  L2_1 = _UPVALUE1_.ipairs
  L3_1 = A1_1.player_quests
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = A1_1.quest_data_pre
    if L7_1 then
      L7_1 = _ENV
      L8_1 = "_UpdateQuestObjectState_ntf.quest_data_pre"
      L7_1(L8_1)
      L7_1 = _UPVALUE1_.ipairs
      L8_1 = A1_1.quest_data_pre
      L7_1, L8_1, L9_1 = L7_1(L8_1)
      for L10_1, L11_1 in L7_1, L8_1, L9_1 do
        L12_1 = L6_1.quest_id
        L13_1 = L11_1.quest_id
        if L12_1 == L13_1 then
          L12_1 = _UPVALUE1_.ipairs
          L13_1 = L6_1.quest_objectives
          L12_1, L13_1, L14_1 = L12_1(L13_1)
          for L15_1, L16_1 in L12_1, L13_1, L14_1 do
            L17_1 = _UPVALUE1_.ipairs
            L18_1 = L11_1.quest_objectives
            L17_1, L18_1, L19_1 = L17_1(L18_1)
            for L20_1, L21_1 in L17_1, L18_1, L19_1 do
              L22_1 = L16_1.quest_objective_id
              L23_1 = L21_1.quest_objective_id
              if L22_1 == L23_1 then
                L22_1 = L16_1.value
                L23_1 = L21_1.value
                if L22_1 ~= L23_1 then
                  L22_1 = _ENV
                  L23_1 = "_UpdateQuestObjectState_QuestObj.quest_objective_id"
                  L22_1(L23_1)
                  L22_1 = _ENV
                  L23_1 = _UPVALUE1_.string
                  L23_1 = L23_1.format
                  L24_1 = "_UpdateQuestObjectState_QuestObj.quest_objective_id_【%d】"
                  L25_1 = L16_1.quest_objective_id
                  L23_1, L24_1, L25_1, L26_1, L27_1 = L23_1(L24_1, L25_1)
                  L22_1(L23_1, L24_1, L25_1, L26_1, L27_1)
                  L22_1 = A0_1._questId2QuestDict
                  L23_1 = L6_1.quest_id
                  L22_1 = L22_1[L23_1]
                  if L22_1 then
                    L23_1 = A0_1.Events
                    L23_1 = L23_1.evtQuestObjectiveUpdateTips
                    L24_1 = L23_1
                    L23_1 = L23_1.Invoke
                    L26_1 = L22_1
                    L25_1 = L22_1.GetQuestObjectivesById
                    L27_1 = L16_1.quest_objective_id
                    L25_1 = L25_1(L26_1, L27_1)
                    L26_1 = L22_1
                    L23_1(L24_1, L25_1, L26_1)
                  else
                    L23_1 = A0_1._cachedNtfQuestIds
                    L24_1 = L6_1.quest_id
                    L23_1[L24_1] = true
                    L23_1 = A0_1.Events
                    L23_1 = L23_1.evtQuestObjectiveUpdateTips
                    L24_1 = L23_1
                    L23_1 = L23_1.Invoke
                    L25_1 = L16_1
                    L26_1 = L6_1
                    L23_1(L24_1, L25_1, L26_1)
                  end
                end
              end
            end
          end
          break
        end
      end
    end
  end
  L2_1 = _UPVALUE1_.next
  L3_1 = A0_1._questId2QuestDict
  L2_1 = L2_1(L3_1)
  if L2_1 ~= nil then
    L2_1 = {}
    A0_1._cachedNtfQuestIds = L2_1
    L3_1 = A0_1
    L2_1 = A0_1.TryShowInvestigationCluePop
    L2_1(L3_1)
  end
end

-- Original source =?, lines 1029-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_UpdateQuest]
QuestServer.UpdateQuest = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L5_1 = setdefault
  L6_1 = A3_1
  L7_1 = true
  L5_1 = L5_1(L6_1, L7_1)
  A3_1 = L5_1
  if A1_1 ~= nil then
    L5_1 = A1_1.state
    L7_1 = A1_1
    L6_1 = A1_1.UpdateQuest
    L8_1 = A2_1
    L9_1 = A3_1
    L10_1 = A4_1
    L6_1(L7_1, L8_1, L9_1, L10_1)
    L6_1 = A1_1.state
    if L5_1 ~= L6_1 then
      L6_1 = A1_1.state
      L7_1 = QuestState
      L7_1 = L7_1.Completed
      if L6_1 >= L7_1 then
        L7_1 = A0_1
        L6_1 = A0_1._UpdateQuestLine
        L8_1 = Server
        L8_1 = L8_1.RoleInfoServer
        L8_1 = L8_1.seasonLevel
        L9_1 = A3_1
        L6_1(L7_1, L8_1, L9_1)
      end
    end
  end
end

-- Original source =?, lines 1052-1118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetAllQuest]
QuestServer.GetAllQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "QuestServer_GetAllQuest_Begin"
  L1_1(L2_1)

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1._cachedNtfQuestIds
      L2_2 = {}
      A0_1._cachedNtfQuestIds = L2_2
      L2_2 = _UPVALUE1_.ipairs
      L3_2 = A0_2.player_quests
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L6_2.quest_id
        L7_2 = L1_2[L7_2]
        if not L7_2 then
          L7_2 = A0_1
          L8_2 = L7_2
          L7_2 = L7_2._UpdateQuest
          L9_2 = A0_1._questId2QuestDict
          L10_2 = L6_2.quest_id
          L9_2 = L9_2[L10_2]
          L10_2 = L6_2
          L11_2 = false
          L12_2 = true
          L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
        end
      end
      L2_2 = A0_1._questInvestigationBoardData
      if L2_2 then
        L2_2 = A0_1._questInvestigationBoardData
        L3_2 = L2_2
        L2_2 = L2_2.ComputeInitialUnlockStates
        L2_2(L3_2)
      end
      L2_2 = _UPVALUE1_.ipairs
      L3_2 = A0_2.player_quests
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L6_2.quest_id
        L7_2 = L1_2[L7_2]
        if L7_2 then
          L7_2 = A0_1
          L8_2 = L7_2
          L7_2 = L7_2._UpdateQuest
          L9_2 = A0_1._questId2QuestDict
          L10_2 = L6_2.quest_id
          L9_2 = L9_2[L10_2]
          L10_2 = L6_2
          L7_2(L8_2, L9_2, L10_2)
        end
      end
      L2_2 = _UPVALUE1_.pairs
      L3_2 = A0_1._questId2QuestDict
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L8_2 = L6_2
        L7_2 = L6_2.UpdateQuestLockState
        L7_2(L8_2)
      end
      L2_2 = _ENV
      L3_2 = "QuestServer_GetAllQuest_End"
      L2_2(L3_2)
      L2_2 = A0_2.lobby_server_time
      A0_1._server_time = L2_2
      L2_2 = _UPVALUE1_.TimeUtil
      L2_2 = L2_2.GetTimeSeconds
      L3_2 = _UPVALUE1_.GetWorld
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L3_2()
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      A0_1._client_time_recive_pkg = L2_2
      L2_2 = A0_2.is_take_overtime_reward
      A0_1._bIsTakeOvertimeReward = L2_2
      L2_2 = A0_1._questCollectorData
      if L2_2 == nil then
        L2_2 = _UPVALUE3_
        L3_2 = L2_2
        L2_2 = L2_2.New
        L2_2 = L2_2(L3_2)
        A0_1._questCollectorData = L2_2
      end
      L2_2 = A0_2.collector_data
      if L2_2 then
        L2_2 = A0_1._questCollectorData
        L3_2 = L2_2
        L2_2 = L2_2.UpdateCollectorData
        L4_2 = A0_2.collector_data
        L2_2(L3_2, L4_2)
      end
      L2_2 = A0_1._questFactData
      if L2_2 == nil then
        L2_2 = _UPVALUE4_
        L3_2 = L2_2
        L2_2 = L2_2.New
        L2_2 = L2_2(L3_2)
        A0_1._questFactData = L2_2
      end
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2.StartSeasonCollectorRefresh
      L2_2(L3_2)
      L2_2 = A0_2.boss_quest_line_info
      if L2_2 then
        L2_2 = _UPVALUE1_.pairs
        L3_2 = A0_2.boss_quest_line_info
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        for L5_2, L6_2 in L2_2, L3_2, L4_2 do
          L7_2 = A0_1._solRebirthLineId2LineDict
          L8_2 = L6_2.boss_quest_line_id
          L7_2 = L7_2[L8_2]
          if L7_2 then
            L7_2 = A0_1._solRebirthLineId2LineDict
            L8_2 = L6_2.boss_quest_line_id
            L7_2 = L7_2[L8_2]
            L8_2 = L7_2
            L7_2 = L7_2.UpdateRebirthlineData
            L9_2 = L6_2.is_unlock
            L7_2(L8_2, L9_2)
          else
            L7_2 = _UPVALUE5_
            L8_2 = "boss questline not find in table"
            L9_2 = L6_2.boss_quest_line_id
            L7_2(L8_2, L9_2)
          end
        end
      end
      L2_2 = A0_1.Events
      L2_2 = L2_2.evtUpdateQuestReddots
      L3_2 = L2_2
      L2_2 = L2_2.Invoke
      L2_2(L3_2)
    end
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSQuestGetPlayerDataReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1121-1149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:AcceptQuest]
QuestServer.AcceptQuest = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1._questId2QuestDict
      L2_2 = A0_2.quest_id
      L1_2 = L1_2[L2_2]
      if L1_2 ~= nil then
        L2_2 = _UPVALUE1_
        if L2_2 then
          L2_2 = _UPVALUE1_
          L3_2 = L1_2
          L2_2(L3_2)
        end
        L2_2 = LuaGlobalEvents
        L2_2 = L2_2.evtServerShowTip
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L4_2 = ServerTipCode
        L4_2 = L4_2.AcceptingQuest
        L2_2(L3_2, L4_2)
        L2_2 = A0_1.Events
        L2_2 = L2_2.evtQuestAcceptSuccess
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L2_2(L3_2)
      end
      L2_2 = IsPS5Family
      L2_2 = L2_2()
      if L2_2 then
        L2_2 = _UPVALUE3_.Get
        L3_2 = GetWorld
        L3_2, L4_2, L5_2 = L3_2()
        L2_2 = L2_2(L3_2, L4_2, L5_2)
        if L2_2 then
          L4_2 = L2_2
          L3_2 = L2_2.StartActivity
          L5_2 = A0_2.quest_id
          L3_2(L4_2, L5_2)
        end
      end
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSQuestAcceptReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.quest_id = A1_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 1152-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_FinishQuest]
QuestServer.FinishQuest = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1._questId2QuestDict
      L2_2 = A0_2.quest_id
      L1_2 = L1_2[L2_2]
      if L1_2 ~= nil then
        L3_2 = L1_2
        L2_2 = L1_2.UpdateState
        L4_2 = A0_2.quest_state
        L5_2 = true
        L2_2(L3_2, L4_2, L5_2)
      end
    end
  end

  L3_1 = pb
  L3_1 = L3_1.CSQuestCompleteReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.quest_id = A1_1
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1168-1196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetQuestRewards]
QuestServer.GetQuestRewards = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtQuestGetReward
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
      L1_2 = _UPVALUE1_
      if L1_2 then
        L1_2 = _UPVALUE1_
        L2_2 = A0_2.is_send_prop_by_mail
        L3_2 = A0_2.is_currency_sent_by_mail
        L4_2 = A0_2.is_collection_send_by_mail
        L5_2 = A0_2.deposit_change
        L1_2(L2_2, L3_2, L4_2, L5_2)
      end
      L1_2 = IsPS5Family
      L1_2 = L1_2()
      if L1_2 then
        L1_2 = _UPVALUE3_.Get
        L2_2 = GetWorld
        L2_2, L3_2, L4_2, L5_2 = L2_2()
        L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
        if L1_2 then
          L3_2 = L1_2
          L2_2 = L1_2.CompleteActivity
          L4_2 = A0_2.quest_id
          L2_2(L3_2, L4_2)
          L2_2 = A0_1
          L3_2 = L2_2
          L2_2 = L2_2.CompleteQuestLineActivityByQuestID
          L4_2 = A0_2.quest_id
          L2_2(L3_2, L4_2)
        end
      end
    else
      L1_2 = A0_2.result
      if L1_2 == -1 then
        L1_2 = Facade
        L1_2 = L1_2.ProtoManager
        L2_2 = L1_2
        L1_2 = L1_2.ManuelHandleErrCode
        L3_2 = A0_2
        L1_2(L2_2, L3_2)
      end
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSQuestGetRewardReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.quest_id = A1_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 1199-1220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:SubmitItems]
QuestServer.SubmitItems = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = ipairs
      L2_2 = A0_2.player_quest
      L2_2 = L2_2.quest_objectives
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = L5_2.quest_objective_id
        L7_2 = _UPVALUE1_
        if L6_2 == L7_2 then
          L6_2 = A0_1._questId2QuestDict
          L7_2 = A0_2.quest_id
          L6_2 = L6_2[L7_2]
          L7_2 = L6_2
          L6_2 = L6_2.GetQuestObjectivesById
          L8_2 = _UPVALUE1_
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = L6_2
          L6_2 = L6_2.UpdateObjective
          L8_2 = L5_2
          L9_2 = true
          L6_2(L7_2, L8_2, L9_2)
          L6_2 = A0_1.Events
          L6_2 = L6_2.evtQuestSubmitItemsSuccess
          L7_2 = L6_2
          L6_2 = L6_2.Invoke
          L8_2 = _UPVALUE3_
          L6_2(L7_2, L8_2)
        end
      end
    end
  end

  L5_1 = pb
  L5_1 = L5_1.CSQuestSubmitPropReq
  L6_1 = L5_1
  L5_1 = L5_1.New
  L5_1 = L5_1(L6_1)
  L5_1.quest_id = A1_1
  L6_1 = {}
  L7_1 = {}
  L7_1.obj_id = A2_1
  L7_1.submit_props = A3_1
  L6_1[1] = L7_1
  L5_1.submit_list = L6_1
  L7_1 = L5_1
  L6_1 = L5_1.Request
  L8_1 = L4_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 1223-1236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:PauseQuset]
QuestServer.PauseQuset = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1._questId2QuestDict
      L2_2 = A0_2.quest_id
      L1_2 = L1_2[L2_2]
      if L1_2 ~= nil then
        L3_2 = L1_2
        L2_2 = L1_2.UpdateState
        L4_2 = A0_2.quest_state
        L5_2 = true
        L2_2(L3_2, L4_2, L5_2)
      end
    end
  end

  L3_1 = pb
  L3_1 = L3_1.CSQuestPauseReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.quest_id = A1_1
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1239-1258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GiveUpQuset]
QuestServer.GiveUpQuset = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.remove_quest_id
    if L1_2 then
      L1_2 = A0_1._questId2QuestDict
      L2_2 = A0_2.remove_quest_id
      L1_2 = L1_2[L2_2]
      if L1_2 ~= nil then
        L3_2 = L1_2
        L2_2 = L1_2.GiveUpQuest
        L2_2(L3_2)
      else
        L2_2 = print
        L3_2 = " >>>>>>>> GiveUpQuset failed : "
        L4_2 = A0_2.remove_quest_id
        L2_2(L3_2, L4_2)
      end
    end
  end

  L3_1 = pb
  L3_1 = L3_1.CSQuestGiveUpReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L3_1.remove_quest_id = A1_1
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1261-1288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:TraceQuestOjection]
QuestServer.TraceQuestOjection = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1._questId2QuestDict
      L2_2 = A0_2.quest_id
      L1_2 = L1_2[L2_2]
      if L1_2 ~= nil then
        L3_2 = L1_2
        L2_2 = L1_2.UpdateQuestObjectiveTrack
        L4_2 = A0_2.quest_objective_id
        L5_2 = A0_2.mark_value
        L2_2(L3_2, L4_2, L5_2)
        L2_2 = A0_2.obj_unmark_by_replace
        if L2_2 then
          L2_2 = A0_2.obj_unmark_by_replace
          L2_2 = L2_2.quest_id
          if 0 < L2_2 then
            L2_2 = A0_1._questId2QuestDict
            L3_2 = A0_2.obj_unmark_by_replace
            L3_2 = L3_2.quest_id
            L2_2 = L2_2[L3_2]
            if L2_2 then
              L4_2 = L2_2
              L3_2 = L2_2.UpdateQuestObjectiveTrack
              L5_2 = A0_2.obj_unmark_by_replace
              L5_2 = L5_2.obj_id
              L6_2 = false
              L3_2(L4_2, L5_2, L6_2)
              L3_2 = A0_1.Events
              L3_2 = L3_2.evtQuestTrackingStateUpdate
              L4_2 = L3_2
              L3_2 = L3_2.Invoke
              L5_2 = A0_2.obj_unmark_by_replace
              L5_2 = L5_2.obj_id
              L6_2 = L2_2
              L3_2(L4_2, L5_2, L6_2)
              L3_2 = LuaGlobalEvents
              L3_2 = L3_2.evtServerShowTip
              L4_2 = L3_2
              L3_2 = L3_2.Invoke
              L5_2 = ServerTipCode
              L5_2 = L5_2.TrackReplace
              L3_2(L4_2, L5_2)
            end
        end
        else
          L2_2 = LuaGlobalEvents
          L2_2 = L2_2.evtServerShowTip
          L3_2 = L2_2
          L2_2 = L2_2.Invoke
          L4_2 = _UPVALUE2_
          if L4_2 then
            L4_2 = ServerTipCode
            L4_2 = L4_2.TrackSucc
            if L4_2 then
              goto lbl_57
            end
          end
          L4_2 = ServerTipCode
          L4_2 = L4_2.TrackFail
          ::lbl_57::
          L2_2(L3_2, L4_2)
        end
        L2_2 = A0_1.Events
        L2_2 = L2_2.evtQuestTrackingStateUpdate
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L4_2 = A0_2.quest_objective_id
        L5_2 = L1_2
        L2_2(L3_2, L4_2, L5_2)
      end
    end
  end

  L5_1 = pb
  L5_1 = L5_1.CSQuestSetObjectiveMarkValueReq
  L6_1 = L5_1
  L5_1 = L5_1.New
  L5_1 = L5_1(L6_1)
  L5_1.quest_id = A1_1
  L5_1.quest_objective_id = A2_1
  L5_1.mark_value = A3_1
  L7_1 = L5_1
  L6_1 = L5_1.Request
  L8_1 = L4_1
  L6_1(L7_1, L8_1)
end

-- Original source =?, lines 1291-1301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:CGQuestPlayFinish]
QuestServer.CGQuestPlayFinish = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSQuestPlayCGCompletedReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.quest_id = A1_1
  L4_1.quest_objective_id = A2_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 1303-1305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetQuestInfoById]
QuestServer.GetQuestInfoById = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._questId2QuestDict
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 1335-1346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsQuestCompleted]
QuestServer.IsQuestCompleted = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if A1_1 ~= nil then
    L2_1 = #A1_1
    if not (L2_1 <= 0) then
      goto lbl_8
    end
  end
  L2_1 = true
  do return L2_1 end
  ::lbl_8::
  L2_1 = pairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = A0_1._questId2QuestDict
    L7_1 = L7_1[L6_1]
    if L7_1 then
      L8_1 = L7_1.state
      L9_1 = QuestState
      L9_1 = L9_1.Completed
      if L8_1 < L9_1 then
        L8_1 = false
        return L8_1
      end
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 1350-1356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsQuestAccepted]
QuestServer.IsQuestAccepted = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._questId2QuestDict
  L2_1 = L2_1[A1_1]
  if L2_1 then
    L3_1 = L2_1.state
    L4_1 = QuestState
    L4_1 = L4_1.Unaccepted
    L3_1 = L3_1 > L4_1
    return L3_1
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 1360-1372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsQuestRewarded]
QuestServer.IsQuestRewarded = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if A1_1 ~= nil then
    L2_1 = #A1_1
    if not (L2_1 < 0) then
      goto lbl_8
    end
  end
  L2_1 = true
  do return L2_1 end
  ::lbl_8::
  L2_1 = pairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = A0_1._questId2QuestDict
    L7_1 = L7_1[L6_1]
    if L7_1 then
      L8_1 = L7_1.state
      L9_1 = QuestState
      L9_1 = L9_1.Rewarded
      if L8_1 < L9_1 then
        L8_1 = false
        return L8_1
      end
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 1374-1379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:AddUnderwayQuestId]
QuestServer.AddUnderwayQuestId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = table
  L2_1 = L2_1.contains
  L3_1 = A0_1._underwayQuestId2QuestDict
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    return
  end
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = A0_1._underwayQuestId2QuestDict
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1381-1388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:RemoveNotUnderwayQuestId]
QuestServer.RemoveNotUnderwayQuestId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = ipairs
  L3_1 = A0_1._underwayQuestId2QuestDict
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 == A1_1 then
      L7_1 = table
      L7_1 = L7_1.remove
      L8_1 = A0_1._underwayQuestId2QuestDict
      L9_1 = L5_1
      L7_1(L8_1, L9_1)
      break
    end
  end
end

-- Original source =?, lines 1391-1397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetAllSOLUnderwayQuest]
QuestServer.GetAllSOLUnderwayQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._solUnderwayQuest
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.CheckIsInFrontEnd
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L1_1 = A0_1._solUnderwayQuest
      return L1_1
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1._GetAllSOLUnderwayQuestForce
  L1_1, L2_1 = L1_1(L2_1)
  L3_1 = L1_1
  L4_1 = L2_1
  return L3_1, L4_1
end

-- Original source =?, lines 1399-1416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_GetAllSOLUnderwayQuestForce]
QuestServer.GetAllSOLUnderwayQuestForce = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = ipairs
  L4_1 = A0_1._underwayQuestId2QuestDict
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = A0_1._questId2QuestDict
    L8_1 = L8_1[L7_1]
    L9_1 = L8_1.state
    L10_1 = QuestState
    L10_1 = L10_1.Accepted
    if L9_1 ~= L10_1 then
      L9_1 = L8_1.state
      L10_1 = QuestState
      L10_1 = L10_1.Failed
      if L9_1 ~= L10_1 then
        goto lbl_37
      end
    end
    L10_1 = L8_1
    L9_1 = L8_1.IsQuestNeedShow
    L9_1 = L9_1(L10_1)
    if L9_1 then
      L9_1 = table
      L9_1 = L9_1.insert
      L10_1 = L1_1
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
      L9_1 = L8_1.trackingObjectivesId
      L9_1 = #L9_1
      if 0 < L9_1 then
        L9_1 = table
        L9_1 = L9_1.append
        L10_1 = L2_1
        L11_1 = L8_1.trackingObjectivesId
        L9_1(L10_1, L11_1)
      end
    end
    ::lbl_37::
  end
  L3_1 = L1_1
  L4_1 = L2_1
  return L3_1, L4_1
end

-- Original source =?, lines 1419-1452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetSOLTrackingQuestObjectivesByMapId]
QuestServer.GetSOLTrackingQuestObjectivesByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L2_1 = {}
  L4_1 = A0_1
  L3_1 = A0_1.GetAllSOLUnderwayQuest
  L3_1 = L3_1(L4_1)
  L4_1 = #L3_1
  if 0 < L4_1 then
    L4_1 = table
    L4_1 = L4_1.sort
    L5_1 = L3_1
    
    function L6_1(A0_2, A1_2)
      local L2_2, L3_2
      L2_2 = A0_2.acceptTime
      L3_2 = A1_2.acceptTime
      L2_2 = L2_2 > L3_2
      return L2_2
    end
    
    L4_1(L5_1, L6_1)
    L4_1 = {}
    L5_1 = ipairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = ipairs
      L12_1 = L9_1
      L11_1 = L9_1.GetQusetObjectives
      L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L11_1(L12_1)
      L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
      for L13_1, L14_1 in L10_1, L11_1, L12_1 do
        L15_1 = L14_1.bIsFinsih
        if L15_1 == false then
          L15_1 = L14_1.ownerQuestInfo
          L15_1 = L15_1.state
          L16_1 = QuestState
          L16_1 = L16_1.Accepted
          if L15_1 == L16_1 then
            L15_1 = ipairs
            L16_1 = L14_1.mapId
            L15_1, L16_1, L17_1 = L15_1(L16_1)
            for L18_1, L19_1 in L15_1, L16_1, L17_1 do
              if A1_1 == L19_1 then
                L20_1 = L14_1.bShowTracking
                if L20_1 then
                  L20_1 = table
                  L20_1 = L20_1.insert
                  L21_1 = L2_1
                  L22_1 = L14_1
                  L20_1(L21_1, L22_1)
                  break
                end
                L20_1 = table
                L20_1 = L20_1.insert
                L21_1 = L4_1
                L22_1 = L14_1
                L20_1(L21_1, L22_1)
                break
              end
            end
          end
        end
      end
    end
    L5_1 = ipairs
    L6_1 = L4_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = table
      L10_1 = L10_1.insert
      L11_1 = L2_1
      L12_1 = L9_1
      L10_1(L11_1, L12_1)
    end
  end
  return L2_1
end

-- Original source =?, lines 1455-1492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetSOLTrackingQuestByMapId]
QuestServer.GetSOLTrackingQuestByMapId = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L3_1 = {}
  L5_1 = A0_1
  L4_1 = A0_1.GetAllSOLUnderwayQuest
  L4_1 = L4_1(L5_1)
  L5_1 = #L4_1
  if 0 < L5_1 then
    L5_1 = ipairs
    L6_1 = L4_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = false
      L11_1 = L9_1.state
      L12_1 = QuestState
      L12_1 = L12_1.Accepted
      if L11_1 == L12_1 then
        L11_1 = ipairs
        L13_1 = L9_1
        L12_1 = L9_1.GetQusetObjectives
        L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L12_1(L13_1)
        L11_1, L12_1, L13_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
        for L14_1, L15_1 in L11_1, L12_1, L13_1 do
          L16_1 = L15_1.bIsFinsih
          if L16_1 == false then
            L16_1 = ipairs
            L17_1 = L15_1.mapId
            L16_1, L17_1, L18_1 = L16_1(L17_1)
            for L19_1, L20_1 in L16_1, L17_1, L18_1 do
              if A1_1 == L20_1 then
                if A2_1 == true then
                  L21_1 = L9_1.type
                  L22_1 = QuestType
                  L22_1 = L22_1.BossQuest
                  if L21_1 ~= L22_1 then
                    L21_1 = L9_1.type
                    L22_1 = QuestType
                    L22_1 = L22_1.SoldierQuest
                    if L21_1 ~= L22_1 then
                      break
                    end
                  end
                  L10_1 = true
                  break
                end
                L21_1 = L9_1.type
                L22_1 = QuestType
                L22_1 = L22_1.BossQuest
                if L21_1 ~= L22_1 then
                  L21_1 = L9_1.type
                  L22_1 = QuestType
                  L22_1 = L22_1.SoldierQuest
                  if L21_1 ~= L22_1 then
                    goto lbl_57
                  end
                end
                L10_1 = false
                do break end
                ::lbl_57::
                L10_1 = true
                break
              end
            end
          end
        end
        if L10_1 then
          L11_1 = table
          L11_1 = L11_1.insert
          L12_1 = L3_1
          L13_1 = L9_1
          L11_1(L12_1, L13_1)
        end
      end
    end
  end
  L6_1 = A0_1
  L5_1 = A0_1.SortQuestListByType
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L3_1 = L5_1
  return L3_1
end

-- Original source =?, lines 1494-1519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetSOLQuestByMapID]
QuestServer.GetSOLQuestByMapID = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L3_1 = {}
  L4_1 = pairs
  L5_1 = A0_1._questId2QuestDict
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = false
    L10_1 = L8_1.state
    L11_1 = QuestState
    L11_1 = L11_1.Accepted
    if L10_1 >= L11_1 then
      L10_1 = L8_1.state
      L11_1 = QuestState
      L11_1 = L11_1.Completed
      if L10_1 <= L11_1 then
        L10_1 = L8_1.type
        L11_1 = QuestType
        L11_1 = L11_1.SeasonQuest
        if L10_1 ~= L11_1 then
          L10_1 = L8_1.type
          L11_1 = QuestType
          L11_1 = L11_1.FateQuest
          if L10_1 ~= L11_1 then
            goto lbl_50
          end
        end
        L10_1 = ipairs
        L12_1 = L8_1
        L11_1 = L8_1.GetQusetObjectives
        L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L11_1(L12_1)
        L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
        for L13_1, L14_1 in L10_1, L11_1, L12_1 do
          L15_1 = ipairs
          L16_1 = L14_1.mapId
          L15_1, L16_1, L17_1 = L15_1(L16_1)
          for L18_1, L19_1 in L15_1, L16_1, L17_1 do
            if A1_1 == L19_1 then
              L9_1 = true
            end
          end
        end
        if L9_1 then
          L10_1 = table
          L10_1 = L10_1.insert
          L11_1 = L3_1
          L12_1 = L8_1
          L10_1(L11_1, L12_1)
        end
      end
    end
    ::lbl_50::
  end
  L5_1 = A0_1
  L4_1 = A0_1.SortQuestListByType
  L6_1 = L3_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1 = L4_1
  L4_1 = table
  L4_1 = L4_1.sort
  L5_1 = L3_1

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.state
    L3_2 = A1_2.state
    L2_2 = L2_2 > L3_2
    return L2_2
  end

  L4_1(L5_1, L6_1)
  return L3_1
end

-- Original source =?, lines 1521-1582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:SortQuestListByType]
QuestServer.SortQuestListByType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L2_1 = {}
  L3_1 = {}
  L4_1 = {}
  L5_1 = {}
  L6_1 = {}
  L7_1 = {}
  L8_1 = {}
  L9_1 = {}
  L10_1 = pairs
  L11_1 = A1_1
  L10_1, L11_1, L12_1 = L10_1(L11_1)
  for L13_1, L14_1 in L10_1, L11_1, L12_1 do
    L15_1 = L14_1.type
    L16_1 = QuestType
    L16_1 = L16_1.Mission
    if L15_1 == L16_1 then
      L15_1 = table
      L15_1 = L15_1.insert
      L16_1 = L6_1
      L17_1 = L14_1
      L15_1(L16_1, L17_1)
    else
      L15_1 = L14_1.type
      L16_1 = QuestType
      L16_1 = L16_1.Branch
      if L15_1 == L16_1 then
        L15_1 = table
        L15_1 = L15_1.insert
        L16_1 = L7_1
        L17_1 = L14_1
        L15_1(L16_1, L17_1)
      else
        L15_1 = L14_1.type
        L16_1 = QuestType
        L16_1 = L16_1.FateQuest
        if L15_1 == L16_1 then
          L15_1 = table
          L15_1 = L15_1.insert
          L16_1 = L3_1
          L17_1 = L14_1
          L15_1(L16_1, L17_1)
        else
          L15_1 = L14_1.type
          L16_1 = QuestType
          L16_1 = L16_1.BossPrologueQuest
          if L15_1 == L16_1 then
            L15_1 = table
            L15_1 = L15_1.insert
            L16_1 = L5_1
            L17_1 = L14_1
            L15_1(L16_1, L17_1)
          else
            L15_1 = L14_1.type
            L16_1 = QuestType
            L16_1 = L16_1.SeasonQuest
            if L15_1 == L16_1 then
              L16_1 = A0_1
              L15_1 = A0_1.GetSeasonLineData
              L17_1 = L14_1._seasonLineID
              L15_1 = L15_1(L16_1, L17_1)
              if L15_1 then
                L17_1 = L15_1
                L16_1 = L15_1.IsMainGroup
                L18_1 = L14_1._seasonStageID
                L19_1 = L14_1._seasonGroupID
                L16_1 = L16_1(L17_1, L18_1, L19_1)
                if L16_1 then
                  L16_1 = table
                  L16_1 = L16_1.insert
                  L17_1 = L2_1
                  L18_1 = L14_1
                  L16_1(L17_1, L18_1)
                else
                  L16_1 = table
                  L16_1 = L16_1.insert
                  L17_1 = L4_1
                  L18_1 = L14_1
                  L16_1(L17_1, L18_1)
                end
              end
            else
              L15_1 = L14_1.type
              L16_1 = QuestType
              L16_1 = L16_1.BossQuest
              if L15_1 == L16_1 then
                L15_1 = table
                L15_1 = L15_1.insert
                L16_1 = L8_1
                L17_1 = L14_1
                L15_1(L16_1, L17_1)
              else
                L15_1 = L14_1.type
                L16_1 = QuestType
                L16_1 = L16_1.SoldierQuest
                if L15_1 == L16_1 then
                  L15_1 = table
                  L15_1 = L15_1.insert
                  L16_1 = L9_1
                  L17_1 = L14_1
                  L15_1(L16_1, L17_1)
                end
              end
            end
          end
        end
      end
    end
  end

  function L10_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.id
    L3_2 = A1_2.id
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L11_1 = table
  L11_1 = L11_1.sort
  L12_1 = L2_1
  L13_1 = L10_1
  L11_1(L12_1, L13_1)
  L11_1 = table
  L11_1 = L11_1.sort
  L12_1 = L3_1
  L13_1 = L10_1
  L11_1(L12_1, L13_1)
  L11_1 = table
  L11_1 = L11_1.sort
  L12_1 = L4_1
  L13_1 = L10_1
  L11_1(L12_1, L13_1)
  L11_1 = table
  L11_1 = L11_1.sort
  L12_1 = L5_1
  L13_1 = L10_1
  L11_1(L12_1, L13_1)
  L11_1 = table
  L11_1 = L11_1.sort
  L12_1 = L6_1
  L13_1 = L10_1
  L11_1(L12_1, L13_1)
  L11_1 = table
  L11_1 = L11_1.sort
  L12_1 = L7_1
  L13_1 = L10_1
  L11_1(L12_1, L13_1)
  L11_1 = table
  L11_1 = L11_1.sort
  L12_1 = L8_1
  L13_1 = L10_1
  L11_1(L12_1, L13_1)
  L11_1 = table
  L11_1 = L11_1.sort
  L12_1 = L9_1
  L13_1 = L10_1
  L11_1(L12_1, L13_1)
  L11_1 = {}
  L12_1 = table
  L12_1 = L12_1.append
  L13_1 = L11_1
  L14_1 = L2_1
  L12_1(L13_1, L14_1)
  L12_1 = table
  L12_1 = L12_1.append
  L13_1 = L11_1
  L14_1 = L3_1
  L12_1(L13_1, L14_1)
  L12_1 = table
  L12_1 = L12_1.append
  L13_1 = L11_1
  L14_1 = L4_1
  L12_1(L13_1, L14_1)
  L12_1 = table
  L12_1 = L12_1.append
  L13_1 = L11_1
  L14_1 = L5_1
  L12_1(L13_1, L14_1)
  L12_1 = table
  L12_1 = L12_1.append
  L13_1 = L11_1
  L14_1 = L6_1
  L12_1(L13_1, L14_1)
  L12_1 = table
  L12_1 = L12_1.append
  L13_1 = L11_1
  L14_1 = L7_1
  L12_1(L13_1, L14_1)
  L12_1 = table
  L12_1 = L12_1.append
  L13_1 = L11_1
  L14_1 = L8_1
  L12_1(L13_1, L14_1)
  L12_1 = table
  L12_1 = L12_1.append
  L13_1 = L11_1
  L14_1 = L9_1
  L12_1(L13_1, L14_1)
  return L11_1
end

-- Original source =?, lines 1587-1602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsSOLQuestItem]
QuestServer.IsSOLQuestItem = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  if A1_1 == nil then
    L3_1 = false
    return L3_1
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetAllSOLUnderwayQuest
  L3_1 = L3_1(L4_1)
  L4_1 = setdefault
  L5_1 = A2_1
  L6_1 = PropBindingType
  L6_1 = L6_1.BindingBinded
  L4_1 = L4_1(L5_1, L6_1)
  A2_1 = L4_1
  L4_1 = ipairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = ipairs
    L11_1 = L8_1
    L10_1 = L8_1.GetQusetObjectives
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L10_1(L11_1)
    L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
    for L12_1, L13_1 in L9_1, L10_1, L11_1 do
      L14_1 = L13_1.bIsFinsih
      if not L14_1 then
        L15_1 = L13_1
        L14_1 = L13_1.IsObjectiveItem
        L16_1 = A1_1
        L17_1 = A2_1
        L14_1 = L14_1(L15_1, L16_1, L17_1)
        if L14_1 then
          L14_1 = true
          return L14_1
        end
      end
    end
  end
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 1607-1625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsSOLQuestItemButNotDSPickUpProp]
QuestServer.IsSOLQuestItemButNotDSPickUpProp = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  if A1_1 == nil then
    L3_1 = false
    return L3_1
  end
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = PropBindingType
  L5_1 = L5_1.BindingBinded
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L4_1 = A0_1
  L3_1 = A0_1.GetAllSOLUnderwayQuest
  L3_1 = L3_1(L4_1)
  L4_1 = ipairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = ipairs
    L11_1 = L8_1
    L10_1 = L8_1.GetQusetObjectives
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L10_1(L11_1)
    L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
    for L12_1, L13_1 in L9_1, L10_1, L11_1 do
      L14_1 = L13_1.bIsFinsih
      if not L14_1 then
        L14_1 = L13_1.type
        L15_1 = QuestObjectiveType
        L15_1 = L15_1.DSPickUpProp
        if L14_1 ~= L15_1 then
          L15_1 = L13_1
          L14_1 = L13_1.IsObjectiveItem
          L16_1 = A1_1
          L17_1 = A2_1
          L14_1 = L14_1(L15_1, L16_1, L17_1)
          if L14_1 then
            L14_1 = true
            return L14_1
          end
        end
      end
    end
  end
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 1631-1659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_SyncPS5Activities]
QuestServer.SyncPS5Activities = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = IsPS5Family
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.Get
  L2_1 = GetWorld
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  if L1_1 then
    L2_1 = L1_1.bNeedSyncActivities
    if L2_1 then
      L2_1 = pairs
      L3_1 = A0_1._solQuestLineId2QuestLineDict
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        L8_1 = A0_1
        L7_1 = A0_1.CompleteQuestLineActivity
        L9_1 = L6_1
        L7_1(L8_1, L9_1)
      end
      L2_1 = setdefault
      L3_1 = questType
      L4_1 = QuestType
      L4_1 = L4_1.Mission
      L2_1 = L2_1(L3_1, L4_1)
      L3_1 = pairs
      L4_1 = A0_1._questId2QuestDict
      L3_1, L4_1, L5_1 = L3_1(L4_1)
      for L6_1, L7_1 in L3_1, L4_1, L5_1 do
        L8_1 = L7_1.type
        if L8_1 == L2_1 then
          L8_1 = L7_1.state
          L9_1 = QuestState
          L9_1 = L9_1.Accepted
          if L8_1 == L9_1 then
            L9_1 = L1_1
            L8_1 = L1_1.StartActivity
            L10_1 = L7_1.id
            L8_1(L9_1, L10_1)
          end
          L8_1 = L7_1.state
          L9_1 = QuestState
          L9_1 = L9_1.Rewarded
          if L8_1 == L9_1 then
            L9_1 = L1_1
            L8_1 = L1_1.CompleteActivity
            L10_1 = L7_1.id
            L8_1(L9_1, L10_1)
          end
        end
      end
      L1_1.bNeedSyncActivities = false
    end
  end
end

-- Original source =?, lines 1662-1689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:CompleteQuestLineActivity]
QuestServer.CompleteQuestLineActivity = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = IsPS5Family
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  if A1_1 then
    L3_1 = A1_1
    L2_1 = A1_1.IsLineOpend
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.GetAllQuestsByQuestLine
      L4_1 = A1_1
      L2_1 = L2_1(L3_1, L4_1)
      L3_1 = setdefault
      L4_1 = questType
      L5_1 = QuestType
      L5_1 = L5_1.Mission
      L3_1 = L3_1(L4_1, L5_1)
      L4_1 = #L2_1
      if L4_1 == 0 then
        return
      end
      L4_1 = ipairs
      L5_1 = L2_1
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      for L7_1, L8_1 in L4_1, L5_1, L6_1 do
        L9_1 = L8_1.type
        if L9_1 == L3_1 then
          L9_1 = L8_1.state
          L10_1 = QuestState
          L10_1 = L10_1.Rewarded
          if L9_1 ~= L10_1 then
            return
          end
        end
      end
      L4_1 = _UPVALUE1_.Get
      L5_1 = GetWorld
      L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L5_1()
      L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
      if L4_1 then
        L6_1 = L4_1
        L5_1 = L4_1.CompleteActivity
        L7_1 = A1_1.questLineId
        L5_1(L6_1, L7_1)
      end
    end
  end
end

-- Original source =?, lines 1692-1706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:CompleteQuestLineActivityByQuestID]
QuestServer.CompleteQuestLineActivityByQuestID = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = IsPS5Family
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  L2_1 = A0_1._questId2QuestDict
  L2_1 = L2_1[A1_1]
  if L2_1 then
    L3_1 = setdefault
    L4_1 = questType
    L5_1 = QuestType
    L5_1 = L5_1.Mission
    L3_1 = L3_1(L4_1, L5_1)
    L4_1 = L2_1.type
    if L4_1 == L3_1 then
      L5_1 = A0_1
      L4_1 = A0_1.GetQuestLineInfoByQuest
      L6_1 = L2_1
      L4_1 = L4_1(L5_1, L6_1)
      L6_1 = A0_1
      L5_1 = A0_1.CompleteQuestLineActivity
      L7_1 = L4_1
      L5_1(L6_1, L7_1)
    end
  end
end

-- Original source =?, lines 1711-1714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OpenLevelAchieved]
QuestServer.OpenLevelAchieved = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1
  L5_1 = A0_1
  L4_1 = A0_1._UpdateQuestLine
  L6_1 = A1_1
  L7_1 = A3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = A0_1.Events
  L4_1 = L4_1.evtUpdateSeasonLevel
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L4_1(L5_1)
end

-- Original source =?, lines 1716-1732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetAllQuestsByQuestLine]
QuestServer.GetAllQuestsByQuestLine = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  if A1_1 then
    L4_1 = A1_1
    L3_1 = A1_1.IsLineOpend
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = pairs
      L4_1 = A0_1._questId2QuestDict
      L3_1, L4_1, L5_1 = L3_1(L4_1)
      for L6_1, L7_1 in L3_1, L4_1, L5_1 do
        L9_1 = L7_1
        L8_1 = L7_1.GetQuestLine
        L8_1 = L8_1(L9_1)
        L9_1 = A1_1.questLineId
        if L8_1 == L9_1 then
          L8_1 = table
          L8_1 = L8_1.insert
          L9_1 = L2_1
          L10_1 = L7_1
          L8_1(L9_1, L10_1)
        end
      end
      L3_1 = table
      L3_1 = L3_1.sort
      L4_1 = L2_1
      
      function L5_1(A0_2, A1_2)
        local L2_2, L3_2
        L2_2 = A0_2.id
        L3_2 = A1_2.id
        L2_2 = L2_2 < L3_2
        return L2_2
      end
      
      L3_1(L4_1, L5_1)
    end
  end
  return L2_1
end

-- Original source =?, lines 1734-1750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_UpdateQuestLine]
QuestServer.UpdateQuestLine = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L3_1 = {}
  L4_1 = pairs
  L5_1 = A0_1._solQuestLineId2QuestLineDict
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.bLineOpened
    L11_1 = L8_1
    L10_1 = L8_1.IsLineOpend
    L10_1 = L10_1(L11_1)
    if L10_1 and not L9_1 then
      L11_1 = L8_1._rebirthID
      if L11_1 == 0 then
        if A2_1 then
          L11_1 = A0_1.Events
          L11_1 = L11_1.evtCacheLockedQuestLineOpen
          L12_1 = L11_1
          L11_1 = L11_1.Invoke
          L13_1 = L8_1
          L11_1(L12_1, L13_1)
        end
        L11_1 = table
        L11_1 = L11_1.insert
        L12_1 = L3_1
        L13_1 = L8_1
        L11_1(L12_1, L13_1)
      end
    end
  end
  L4_1 = #L3_1
  if 0 < L4_1 then
    L4_1 = A0_1.Events
    L4_1 = L4_1.evtLockedQuestLineOpen
    L5_1 = L4_1
    L4_1 = L4_1.Invoke
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 1752-1768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetQuestLineInfosByQuestType]
QuestServer.GetQuestLineInfosByQuestType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = pairs
  L4_1 = A0_1._solQuestLineId2QuestLineDict
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.questType
    if L8_1 == A1_1 then
      L8_1 = L7_1._rebirthID
      if L8_1 == 0 then
        L8_1 = table
        L8_1 = L8_1.insert
        L9_1 = L2_1
        L10_1 = L7_1
        L8_1(L9_1, L10_1)
      end
    end
  end
  L3_1 = #L2_1
  if 0 < L3_1 then
    L3_1 = table
    L3_1 = L3_1.sort
    L4_1 = L2_1
    
    function L5_1(A0_2, A1_2)
      local L2_2, L3_2
      L2_2 = A0_2.questLineId
      L3_2 = A1_2.questLineId
      L2_2 = L2_2 < L3_2
      return L2_2
    end
    
    L3_1(L4_1, L5_1)
  end
  return L2_1
end

-- Original source =?, lines 1771-1776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetQuestLineInfoById]
QuestServer.GetQuestLineInfoById = function(A0_1, A1_1)
  local L2_1
  if A1_1 then
    L2_1 = A0_1._solQuestLineId2QuestLineDict
    L2_1 = L2_1[A1_1]
    return L2_1
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 1779-1783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetQuestLineInfoByQuest]
QuestServer.GetQuestLineInfoByQuest = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A1_1
  L2_1 = A1_1.GetQuestLine
  L2_1 = L2_1(L3_1)
  L4_1 = A0_1
  L3_1 = A0_1.GetQuestLineInfoById
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  return L3_1
end

-- Original source =?, lines 1787-1797.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestByQuestType]
QuestServer.GetNotifyQuestByQuestType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = QuestType
  L4_1 = L4_1.Mission
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.GetQuestLineInfosByQuestType
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = pairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = A0_1
    L9_1 = A0_1.GetNotifyQuestInQuestLine
    L11_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = type
    L11_1 = L9_1
    L10_1 = L10_1(L11_1)
    if L10_1 == "table" then
      L10_1 = #L9_1
      if 0 < L10_1 then
        return L9_1
      end
    end
  end
  L4_1 = {}
  return L4_1
end

-- Original source =?, lines 1800-1816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestInQuestLine]
QuestServer.GetNotifyQuestInQuestLine = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  if A1_1 == nil then
    L2_1 = false
    return L2_1
  end
  L2_1 = false
  if A1_1 then
    L4_1 = A1_1
    L3_1 = A1_1.IsLineOpend
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = A1_1.bUnopenShow
      if L3_1 then
        L4_1 = A0_1
        L3_1 = A0_1.GetAllQuestsByQuestLine
        L5_1 = A1_1
        L3_1 = L3_1(L4_1, L5_1)
        L4_1 = pairs
        L5_1 = L3_1
        L4_1, L5_1, L6_1 = L4_1(L5_1)
        for L7_1, L8_1 in L4_1, L5_1, L6_1 do
          L10_1 = A0_1
          L9_1 = A0_1.IsQuestAcceptable
          L11_1 = L8_1
          L9_1 = L9_1(L10_1, L11_1)
          L10_1 = QuestState
          L10_1 = L10_1.Completed
          L11_1 = L8_1.state
          if L10_1 == L11_1 or L9_1 then
            L2_1 = true
            break
          end
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1818-1828.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestInQuestList]
QuestServer.GetNotifyQuestInQuestList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = false
  L3_1 = pairs
  L4_1 = A1_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L9_1 = A0_1
    L8_1 = A0_1.IsQuestAcceptable
    L10_1 = L7_1
    L8_1 = L8_1(L9_1, L10_1)
    L9_1 = QuestState
    L9_1 = L9_1.Completed
    L10_1 = L7_1.state
    if L9_1 == L10_1 or L8_1 then
      L2_1 = true
      break
    end
  end
  return L2_1
end

-- Original source =?, lines 1837-1865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetQuestLineSeasonDataReq]
QuestServer.GetQuestLineSeasonDataReq = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "GetQuestLineSeasonDataReq"
  L1_1(L2_1)

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _ENV
      L2_2 = "GetQuestLineSeasonDataReq_End"
      L1_2(L2_2)
      L1_2 = A0_2.cur_season_id
      A0_1.curSeasonId = L1_2
      L1_2 = _UPVALUE2_.Server
      L1_2 = L1_2.TipsRecordServer
      L3_2 = L1_2
      L2_2 = L1_2.GetNumber
      L4_2 = L1_2.keys
      L4_2 = L4_2.QuestLastSeasonId
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = A0_1.curSeasonId
      if L2_2 ~= L3_2 then
        L3_2 = L1_2.bIsInitFinished
        if L3_2 == true then
          L3_2 = A0_1.Events
          L3_2 = L3_2.evtQuestSeasonChange
          L4_2 = L3_2
          L3_2 = L3_2.Invoke
          L3_2(L4_2)
          L4_2 = L1_2
          L3_2 = L1_2.SetNumber
          L5_2 = L1_2.keys
          L5_2 = L5_2.QuestLastSeasonId
          L6_2 = A0_1.curSeasonId
          L3_2(L4_2, L5_2, L6_2)
        end
      end
      L3_2 = _UPVALUE2_.pairs
      L4_2 = A0_1._solSeasonQuestLineId2LineDict
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.table_SeasonIdAry
        L8_2 = #L8_2
        if 0 < L8_2 then
          L9_2 = L7_2
          L8_2 = L7_2.UpdateQuestLineData
          L10_2 = A0_2.cur_season_id
          L11_2 = A0_2.season_info
          L12_2 = A0_2.server_time_stamp
          L8_2(L9_2, L10_2, L11_2, L12_2)
        end
      end
      L3_2 = A0_1.Events
      L3_2 = L3_2.evtSeasonInfoUpdate
      L4_2 = L3_2
      L3_2 = L3_2.Invoke
      L3_2(L4_2)
      L3_2 = A0_1._questFactData
      if L3_2 == nil then
        L3_2 = _UPVALUE3_
        L4_2 = L3_2
        L3_2 = L3_2.New
        L3_2 = L3_2(L4_2)
        A0_1._questFactData = L3_2
      end
      L3_2 = A0_1._questFactData
      L4_2 = L3_2
      L3_2 = L3_2.InitFact
      L3_2(L4_2)
    end
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSQuestGetQuestLineExtraInfoReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1867-1869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetSeasonLineData]
QuestServer.GetSeasonLineData = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._solSeasonQuestLineId2LineDict
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 1871-1879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetCurrentSeasonLine]
QuestServer.GetCurrentSeasonLine = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = pairs
  L2_1 = A0_1._solSeasonQuestLineId2LineDict
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L7_1 = L5_1
    L6_1 = L5_1.IsCurSeasonLine
    L6_1 = L6_1(L7_1)
    if L6_1 then
      return L5_1
    end
  end
  L1_1 = _UPVALUE1_
  L2_1 = "No Current Season Line Availiable"
  L1_1(L2_1)
  L1_1 = nil
  return L1_1
end

-- Original source =?, lines 1881-1887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetCurrentSeasonStartTime]
QuestServer.GetCurrentSeasonStartTime = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCurrentSeasonLine
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetSeasonStartTime
    return L2_1(L3_1)
  end
  L2_1 = 0
  return L2_1
end

-- Original source =?, lines 1890-1905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:CollectorTaskRefreshReq]
QuestServer.CollectorTaskRefreshReq = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _ENV
      L2_2 = "CollectorTaskRefreshReq_End"
      L1_2(L2_2)
      L1_2 = A0_1._questCollectorData
      if L1_2 == nil then
        L1_2 = _UPVALUE2_
        L2_2 = L1_2
        L1_2 = L1_2.New
        L1_2 = L1_2(L2_2)
        A0_1._questCollectorData = L1_2
      end
      L1_2 = A0_2.collector_data
      if L1_2 then
        L1_2 = A0_1._questCollectorData
        L2_2 = L1_2
        L1_2 = L1_2.UpdateCollectorData
        L3_2 = A0_2.collector_data
        L1_2(L2_2, L3_2)
      end
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtSeasonCollectorRefresh
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = true
      L4_2 = false
      L1_2(L2_2, L3_2, L4_2)
    end
  end

  L2_1 = _UPVALUE2_.pb
  L2_1 = L2_1.CSQuestCollectorTaskRefreshReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1907-1921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:StartSeasonCollectorRefresh]
QuestServer.StartSeasonCollectorRefresh = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1._CollectorTimer
  if L1_1 then
    L1_1 = A0_1._CollectorTimer
    L2_1 = L1_1
    L1_1 = L1_1.Release
    L1_1(L2_1)
    A0_1._CollectorTimer = nil
  end
  L1_1 = A0_1._questCollectorData
  if L1_1 then
    L1_1 = A0_1._questCollectorData
    L2_1 = L1_1
    L1_1 = L1_1.GetCollectorProgress
    L1_1, L2_1 = L1_1(L2_1)
    if L1_1 < L2_1 then
      L4_1 = A0_1
      L3_1 = A0_1.OnRefreshCollector
      L3_1(L4_1)
      L3_1 = Timer
      L4_1 = L3_1
      L3_1 = L3_1.NewIns
      L5_1 = 60
      L6_1 = 0
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      A0_1._CollectorTimer = L3_1
      L3_1 = A0_1._CollectorTimer
      L4_1 = L3_1
      L3_1 = L3_1.AddListener
      L5_1 = A0_1.OnRefreshCollector
      L6_1 = A0_1
      L3_1(L4_1, L5_1, L6_1)
      L3_1 = A0_1._CollectorTimer
      L4_1 = L3_1
      L3_1 = L3_1.Start
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 1923-1939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:OnRefreshCollector]
QuestServer.OnRefreshCollector = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1._questCollectorData
  if L1_1 == nil then
    L1_1 = A0_1._CollectorTimer
    if L1_1 then
      L1_1 = A0_1._CollectorTimer
      L2_1 = L1_1
      L1_1 = L1_1.Release
      L1_1(L2_1)
      A0_1._CollectorTimer = nil
    end
    return
  end
  L1_1 = A0_1._questCollectorData
  L2_1 = L1_1
  L1_1 = L1_1.GetAutoRefreshTimeDelta
  L1_1 = L1_1(L2_1)
  if L1_1 <= 0 then
    L1_1 = Server
    L1_1 = L1_1.TipsRecordServer
    L3_1 = L1_1
    L2_1 = L1_1.SetBoolean
    L4_1 = L1_1.keys
    L4_1 = L4_1.QuestCollectorChecked
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
  L1_1 = A0_1.Events
  L1_1 = L1_1.evtQuestSeasonCollectorTimeRefresh
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 1942-1956.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:CollectorTaskSetStatusReq]
QuestServer.CollectorTaskSetStatusReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _ENV
      L2_2 = "CollectorTaskSetStatusReq_End"
      L1_2(L2_2)
      L1_2 = A0_1._questCollectorData
      L2_2 = L1_2
      L1_2 = L1_2.UpdateCollectorTaskLock
      L3_2 = A0_2.collector_id
      L4_2 = A0_2.status
      L1_2(L2_2, L3_2, L4_2)
    else
      L1_2 = _ENV
      L2_2 = "CollectorTaskRefreshReq_Failed"
      L1_2(L2_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtSeasonCollectorLockRefresh
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = _UPVALUE2_
      L4_2 = false
      L1_2(L2_2, L3_2, L4_2)
    end
  end

  L4_1 = _UPVALUE1_.pb
  L4_1 = L4_1.CSQuestCollectorSetStatusReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.collector_id = A1_1
  L4_1.status = A2_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L8_1 = {}
  L8_1.bBuildEmptyRecv = false
  L8_1.bEnableHighFrequency = true
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1959-1973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:CollectorTaskSubmitReq]
QuestServer.CollectorTaskSubmitReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.collector_data
      if L1_2 then
        L1_2 = A0_1._questCollectorData
        L2_2 = L1_2
        L1_2 = L1_2.UpdateCollectorData
        L3_2 = A0_2.collector_data
        L1_2(L2_2, L3_2)
      end
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtSeasonCollectorRefresh
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = false
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSQuestCollectorSubmitReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.collector_id = A1_1
  L5_1 = {}
  L6_1 = {}
  L6_1.obj_id = A1_1
  L6_1.submit_props = A2_1
  L5_1[1] = L6_1
  L4_1.submit_list = L5_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 1975-1989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:CollectorTaskRewardsReq]
QuestServer.CollectorTaskRewardsReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE0_
      if L1_2 then
        L1_2 = _UPVALUE0_
        L2_2 = A0_2.is_send_prop_by_mail
        L3_2 = A0_2.is_currency_sent_by_mail
        L4_2 = A0_2.deposit_change
        L1_2(L2_2, L3_2, L4_2)
      end
      L1_2 = A0_1._questCollectorData
      L2_2 = L1_2
      L1_2 = L1_2.UpdateCollectorRewardInfo
      L3_2 = A0_2.already_take_rewards
      L1_2(L2_2, L3_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtSeasonCollectorRewardRefresh
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSQuestCollectorTakeRewardReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.reward_id = A1_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 1991-1993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetCollectorDataInfo]
QuestServer.GetCollectorDataInfo = function(A0_1)
  local L1_1
  L1_1 = A0_1._questCollectorData
  return L1_1
end

-- Original source =?, lines 1997-2030.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:QuestFateContractAcceptReq]
QuestServer.QuestFateContractAcceptReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1._questFactData
      if L1_2 then
        L1_2 = A0_1._questId2QuestDict
        L2_2 = A0_1._questFactData
        L3_2 = L2_2
        L2_2 = L2_2.GetQuestIdByFactId
        L4_2 = A0_2.accept_contract_id
        L2_2 = L2_2(L3_2, L4_2)
        L1_2 = L1_2[L2_2]
        if L1_2 ~= nil then
          L2_2 = _UPVALUE1_
          if L2_2 then
            L2_2 = _UPVALUE1_
            L3_2 = L1_2
            L2_2(L3_2)
          end
          L2_2 = LuaGlobalEvents
          L2_2 = L2_2.evtServerShowTip
          L3_2 = L2_2
          L2_2 = L2_2.Invoke
          L4_2 = ServerTipCode
          L4_2 = L4_2.AcceptingQuest
          L2_2(L3_2, L4_2)
          L2_2 = A0_1.Events
          L2_2 = L2_2.evtQuestAcceptSuccess
          L3_2 = L2_2
          L2_2 = L2_2.Invoke
          L2_2(L3_2)
        end
        L2_2 = A0_1._questId2QuestDict
        L3_2 = A0_1._questFactData
        L4_2 = L3_2
        L3_2 = L3_2.GetQuestIdByFactId
        L5_2 = A0_2.cancel_contract_id
        L3_2 = L3_2(L4_2, L5_2)
        L2_2 = L2_2[L3_2]
        if L2_2 then
          L4_2 = L2_2
          L3_2 = L2_2.UpdateState
          L5_2 = QuestState
          L5_2 = L5_2.Unaccepted
          L6_2 = true
          L3_2(L4_2, L5_2, L6_2)
        end
        L3_2 = IsPS5Family
        L3_2 = L3_2()
        if L3_2 then
          L3_2 = _UPVALUE3_.Get
          L4_2 = GetWorld
          L4_2, L5_2, L6_2 = L4_2()
          L3_2 = L3_2(L4_2, L5_2, L6_2)
          if L3_2 then
            L5_2 = L3_2
            L4_2 = L3_2.StartActivity
            L6_2 = A0_2.accept_contract_id
            L4_2(L5_2, L6_2)
          end
        end
      end
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSQuestFateContractAcceptReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.contract_id = A1_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 2032-2044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsFactQuestById]
QuestServer.IsFactQuestById = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1._questFactData
  if L2_1 then
    L2_1 = pairs
    L3_1 = A0_1._questFactData
    L3_1 = L3_1.questIds
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      if L6_1 == A1_1 then
        L7_1 = true
        return L7_1
      end
    end
    L2_1 = false
    return L2_1
  else
    L2_1 = _UPVALUE1_
    L3_1 = "Fact Data is Invalid"
    L2_1(L3_1)
    return
  end
end

-- Original source =?, lines 2046-2048.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetFactData]
QuestServer.GetFactData = function(A0_1)
  local L1_1
  L1_1 = A0_1._questFactData
  return L1_1
end

-- Original source =?, lines 2050-2052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetInvestigationBoardData]
QuestServer.GetInvestigationBoardData = function(A0_1)
  local L1_1
  L1_1 = A0_1._questInvestigationBoardData
  return L1_1
end

-- Original source =?, lines 2057-2074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:HasInvestigationNewContent]
QuestServer.HasInvestigationNewContent = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.bIsInitFinished
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = A0_1._questInvestigationBoardData
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = A0_1._questInvestigationBoardData
  L2_1 = L2_1.cacheUnlock
  L2_1 = L2_1[A1_1]
  if L2_1 then
    L3_1 = L2_1.mainUnlocked
    if L3_1 then
      goto lbl_23
    end
  end
  L3_1 = false
  do return L3_1 end
  ::lbl_23::
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMap
  L5_1 = Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.keys
  L5_1 = L5_1.QuestSeasonInvestigationBoardSubReddot
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L3_1 = {}
  end
  L4_1 = A0_1._questInvestigationBoardData
  L5_1 = L4_1
  L4_1 = L4_1.GetAllSubItemsData
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = ipairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.cardUnlocked
    if L10_1 then
      L10_1 = L9_1.subData
      L10_1 = L10_1.subId
      if L10_1 then
        L10_1 = tostring
        L11_1 = A1_1
        L10_1 = L10_1(L11_1)
        L11_1 = "_"
        L12_1 = tostring
        L13_1 = L9_1.subData
        L13_1 = L13_1.subId
        L12_1 = L12_1(L13_1)
        L10_1 = L10_1 .. L11_1 .. L12_1
        L11_1 = L3_1[L10_1]
        if L11_1 ~= "1" then
          L11_1 = true
          return L11_1
        end
      end
    end
  end
  L5_1 = false
  return L5_1
end

-- Original source =?, lines 2078-2080.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:MarkInvestigationContentRead]
QuestServer.MarkInvestigationContentRead = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtUpdateQuestReddots
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
end

-- Original source =?, lines 2084-2096.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetOvertimeReward]
QuestServer.GetOvertimeReward = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      A0_1._bIsTakeOvertimeReward = true
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtSeasonOvertimeRewardTaken
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L1_2(L2_2)
      L1_2 = _UPVALUE1_
      if L1_2 then
        L1_2 = _UPVALUE1_
        L1_2()
      end
    end
  end

  L3_1 = pb
  L3_1 = L3_1.CSQuestTakeOverTimeRewardReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 2098-2160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestInSeasonGroup]
QuestServer.GetNotifyQuestInSeasonGroup = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  if A1_1 == nil then
    L2_1 = false
    return L2_1
  end
  L2_1 = false
  L4_1 = A0_1
  L3_1 = A0_1.GetCurrentSeasonLine
  L3_1 = L3_1(L4_1)
  if L3_1 == nil then
    L4_1 = false
    return L4_1
  end
  L5_1 = L3_1
  L4_1 = L3_1.IsUnlockByGroupId
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L5_1 = L3_1
    L4_1 = L3_1.GetGroupInfo
    L6_1 = A1_1
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 == nil then
      L5_1 = false
      return L5_1
    end
    L5_1 = L4_1.type
    if L5_1 == 1 then
      L6_1 = L3_1
      L5_1 = L3_1.GetAllQuestIdsByGroupID
      L7_1 = A1_1
      L5_1 = L5_1(L6_1, L7_1)
      L6_1 = pairs
      L7_1 = L5_1
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      for L9_1, L10_1 in L6_1, L7_1, L8_1 do
        L12_1 = A0_1
        L11_1 = A0_1.GetQuestInfoById
        L13_1 = L10_1
        L11_1 = L11_1(L12_1, L13_1)
        if L11_1 ~= nil then
          L13_1 = A0_1
          L12_1 = A0_1.IsQuestAcceptable
          L14_1 = L11_1
          L12_1 = L12_1(L13_1, L14_1)
          L13_1 = QuestState
          L13_1 = L13_1.Completed
          L14_1 = L11_1.state
          if L13_1 == L14_1 or L12_1 then
            L13_1 = L3_1._finalQuestID
            if L10_1 == L13_1 then
              L13_1 = L3_1._finalQuestID
              if L10_1 ~= L13_1 then
                goto lbl_62
              end
              L14_1 = A0_1
              L13_1 = A0_1.IsAllConditionCompeleted
              L15_1 = L3_1._unLockConditionList
              L13_1 = L13_1(L14_1, L15_1)
              if not L13_1 then
                goto lbl_62
              end
            end
            L2_1 = true
            break
          end
        end
        ::lbl_62::
      end
    else
      L6_1 = L3_1
      L5_1 = L3_1.GetAllQuestIdsByGroupID
      L7_1 = A1_1
      L5_1 = L5_1(L6_1, L7_1)
      L6_1 = Server
      L6_1 = L6_1.TipsRecordServer
      L7_1 = L6_1
      L6_1 = L6_1.GetMap
      L8_1 = Server
      L8_1 = L8_1.TipsRecordServer
      L8_1 = L8_1.keys
      L8_1 = L8_1.QuestSeasonGroupReddot
      L6_1 = L6_1(L7_1, L8_1)
      L7_1 = true
      L8_1 = tostring
      L9_1 = A1_1
      L8_1 = L8_1(L9_1)
      L8_1 = L6_1[L8_1]
      if L8_1 ~= nil then
        L8_1 = tostring
        L9_1 = A1_1
        L8_1 = L8_1(L9_1)
        L8_1 = L6_1[L8_1]
        if L8_1 ~= false then
          goto lbl_90
        end
      end
      L7_1 = false
      ::lbl_90::
      L8_1 = pairs
      L9_1 = L5_1
      L8_1, L9_1, L10_1 = L8_1(L9_1)
      for L11_1, L12_1 in L8_1, L9_1, L10_1 do
        L14_1 = A0_1
        L13_1 = A0_1.GetQuestInfoById
        L15_1 = L12_1
        L13_1 = L13_1(L14_1, L15_1)
        if L13_1 ~= nil then
          L15_1 = A0_1
          L14_1 = A0_1.IsQuestAcceptable
          L16_1 = L13_1
          L14_1 = L14_1(L15_1, L16_1)
          L15_1 = QuestState
          L15_1 = L15_1.Completed
          L16_1 = L13_1.state
          if L15_1 == L16_1 or L14_1 and not L7_1 then
            L2_1 = true
            break
          end
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2162-2185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestInSeasonStage]
QuestServer.GetNotifyQuestInSeasonStage = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  if A1_1 == nil then
    L2_1 = false
    return L2_1
  end
  L2_1 = false
  L4_1 = A0_1
  L3_1 = A0_1.GetCurrentSeasonLine
  L3_1 = L3_1(L4_1)
  if L3_1 == nil then
    L4_1 = false
    return L4_1
  end
  L5_1 = L3_1
  L4_1 = L3_1.IsUnLockByStageID
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L5_1 = L3_1
    L4_1 = L3_1.GetAllGroupIDsByStageID
    L6_1 = A1_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = pairs
    L6_1 = L4_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L11_1 = A0_1
      L10_1 = A0_1.GetNotifyQuestInSeasonGroup
      L12_1 = L9_1
      L10_1 = L10_1(L11_1, L12_1)
      if L10_1 then
        L2_1 = true
        break
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2187-2199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestInSeasonLine]
QuestServer.GetNotifyQuestInSeasonLine = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = A1_1
  L2_1 = A1_1.GetStageIDList
  L2_1 = L2_1(L3_1)
  L3_1 = false
  if L2_1 ~= nil then
    L4_1 = pairs
    L5_1 = L2_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = Server
      L9_1 = L9_1.QuestServer
      L10_1 = L9_1
      L9_1 = L9_1.GetNotifyQuestInSeasonStage
      L11_1 = L8_1
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 then
        L3_1 = true
        break
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 2201-2223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsAllConditionCompeleted]
QuestServer.IsAllConditionCompeleted = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = pairs
  L3_1 = A1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L5_1 ~= 0 then
      L8_1 = A0_1
      L7_1 = A0_1.GetConditionProgress
      L9_1 = L5_1
      L10_1 = L6_1
      L7_1 = L7_1(L8_1, L9_1, L10_1)
      L9_1 = A0_1
      L8_1 = A0_1.GetConditionGoal
      L10_1 = L5_1
      L11_1 = L6_1
      L8_1 = L8_1(L9_1, L10_1, L11_1)
      if L7_1 and L8_1 then
        if L7_1 < L8_1 then
          L9_1 = false
          return L9_1
        end
      else
        L9_1 = _UPVALUE1_
        L10_1 = "[QuestServer] ConditionCheck Invalid values: Index: "
        L11_1 = L5_1
        L12_1 = " progress: "
        L13_1 = L7_1
        L14_1 = " Value: "
        L15_1 = L6_1.param
        L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
      end
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 2225-2264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetConditionProgress]
QuestServer.GetConditionProgress = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = Server
  L3_1 = L3_1.QuestServer
  L4_1 = L3_1
  L3_1 = L3_1.GetCurrentSeasonLine
  L3_1 = L3_1(L4_1)
  if L3_1 == nil then
    L4_1 = _UPVALUE1_
    L5_1 = "Invalid Current Season Questline"
    L4_1(L5_1)
    return
  end
  L4_1 = A0_1.EQuestSeasonConditionType
  L4_1 = L4_1.Star
  if A1_1 == L4_1 then
    L5_1 = L3_1
    L4_1 = L3_1.CalGainStar
    return L4_1(L5_1)
  else
    L4_1 = A0_1.EQuestSeasonConditionType
    L4_1 = L4_1.Collection
    if A1_1 == L4_1 then
      L4_1 = Server
      L4_1 = L4_1.QuestServer
      L5_1 = L4_1
      L4_1 = L4_1.GetCollectorDataInfo
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L6_1 = L4_1
        L5_1 = L4_1.GetCollectorProgress
        L5_1, L6_1 = L5_1(L6_1)
        return L5_1
      else
        L5_1 = _UPVALUE1_
        L6_1 = "Invalid Collector Data"
        L5_1(L6_1)
        return
      end
    else
      L4_1 = A0_1.EQuestSeasonConditionType
      L4_1 = L4_1.Fate
      if A1_1 == L4_1 then
        L4_1 = A0_1._questFactData
        if L4_1 then
          L4_1 = Server
          L4_1 = L4_1.QuestServer
          L4_1 = L4_1._questFactData
          L5_1 = L4_1
          L4_1 = L4_1.GetFactProgress
          L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1)
          return L4_1
        else
          L4_1 = _UPVALUE1_
          L5_1 = "Invalid Fact Data"
          L4_1(L5_1)
          return
        end
      else
        L4_1 = A0_1.EQuestSeasonConditionType
        L4_1 = L4_1.Mission
        if A1_1 == L4_1 then
          if A2_1 then
            L4_1 = A2_1.param
            if L4_1 ~= nil then
              L5_1 = A0_1
              L4_1 = A0_1.IsQuestRewarded
              L6_1 = {}
              L7_1 = A2_1.param
              L6_1[1] = L7_1
              L4_1 = L4_1(L5_1, L6_1)
              if L4_1 then
                L4_1 = 1
                return L4_1
              else
                L4_1 = 0
                return L4_1
              end
          end
          else
            L4_1 = _UPVALUE1_
            L5_1 = "[GetConditionProgress] quest id invalid"
            L4_1(L5_1)
          end
        end
      end
    end
  end
  L4_1 = _UPVALUE1_
  L5_1 = "Undefined Condition Type"
  L4_1(L5_1)
end

-- Original source =?, lines 2266-2272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetConditionGoal]
QuestServer.GetConditionGoal = function(A0_1, A1_1, A2_1)
  local L3_1
  L3_1 = A0_1.EQuestSeasonConditionType
  L3_1 = L3_1.Mission
  if A1_1 == L3_1 then
    L3_1 = 1
    return L3_1
  else
    L3_1 = A2_1.param
    return L3_1
  end
end

-- Original source =?, lines 2274-2325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:UpdateSeasonQuestReddotRecord]
QuestServer.UpdateSeasonQuestReddotRecord = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = A0_1
  L3_1 = A0_1.GetCurrentSeasonLine
  L3_1 = L3_1(L4_1)
  if L3_1 == nil then
    L4_1 = _ENV
    L5_1 = "UpdateSeasonQuestReddotRecord Invalid Lineinfo"
    L4_1(L5_1)
    return
  end
  L5_1 = L3_1
  L4_1 = L3_1.GetGroupInfo
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 == nil then
    L5_1 = _ENV
    L6_1 = "UpdateSeasonQuestReddotRecord Invalid Group Info"
    L5_1(L6_1)
    return
  end
  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.bIsInitFinished
  if L5_1 ~= true then
    return
  end
  L5_1 = A0_1._bCanUpdateReddot
  if L5_1 == false then
    return
  end

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = _UPVALUE0_.Server
    L0_2 = L0_2.TipsRecordServer
    L1_2 = L0_2
    L0_2 = L0_2.SetMap
    L2_2 = _UPVALUE0_.Server
    L2_2 = L2_2.TipsRecordServer
    L2_2 = L2_2.keys
    L2_2 = L2_2.QuestSeasonGroupReddot
    L3_2 = A0_1._cacheReddotTable
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = A0_1.Events
    L0_2 = L0_2.evtUpdateQuestReddots
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L0_2(L1_2)
    L0_2 = A0_1._ReddotTimer
    L1_2 = L0_2
    L0_2 = L0_2.Stop
    L0_2(L1_2)
    L0_2 = A0_1._ReddotTimer
    L1_2 = L0_2
    L0_2 = L0_2.Release
    L0_2(L1_2)
    A0_1._ReddotTimer = nil
  end

  L6_1 = L4_1.type
  if L6_1 ~= 1 then
    L6_1 = A0_1._ReddotTimer
    if L6_1 then
      L6_1 = A0_1._cacheReddotTable
      if L6_1 then
        L6_1 = A0_1._cacheReddotTable
        L7_1 = _UPVALUE1_.tostring
        L8_1 = A1_1
        L7_1 = L7_1(L8_1)
        L6_1 = L6_1[L7_1]
        if L6_1 == nil then
          goto lbl_52
        end
      end
      L6_1 = A0_1._cacheReddotTable
      L7_1 = _UPVALUE1_.tostring
      L8_1 = A1_1
      L7_1 = L7_1(L8_1)
      L6_1 = L6_1[L7_1]
      ::lbl_52::
      if L6_1 ~= A2_1 then
        L6_1 = A0_1._cacheReddotTable
        L7_1 = _UPVALUE1_.tostring
        L8_1 = A1_1
        L7_1 = L7_1(L8_1)
        L6_1[L7_1] = A2_1
        L6_1 = A0_1._ReddotTimer
        L7_1 = L6_1
        L6_1 = L6_1.Reset
        L6_1(L7_1)
      end
    else
      L6_1 = _UPVALUE1_.Server
      L6_1 = L6_1.TipsRecordServer
      L7_1 = L6_1
      L6_1 = L6_1.GetMap
      L8_1 = _UPVALUE1_.Server
      L8_1 = L8_1.TipsRecordServer
      L8_1 = L8_1.keys
      L8_1 = L8_1.QuestSeasonGroupReddot
      L6_1 = L6_1(L7_1, L8_1)
      A0_1._cacheReddotTable = L6_1
      L6_1 = A0_1._cacheReddotTable
      L7_1 = _UPVALUE1_.tostring
      L8_1 = A1_1
      L7_1 = L7_1(L8_1)
      L6_1 = L6_1[L7_1]
      if L6_1 ~= nil then
        L6_1 = A0_1._cacheReddotTable
        L7_1 = _UPVALUE1_.tostring
        L8_1 = A1_1
        L7_1 = L7_1(L8_1)
        L6_1 = L6_1[L7_1]
        if L6_1 == A2_1 then
          goto lbl_103
        end
      end
      L6_1 = A0_1._cacheReddotTable
      L7_1 = _UPVALUE1_.tostring
      L8_1 = A1_1
      L7_1 = L7_1(L8_1)
      L6_1[L7_1] = A2_1
      L6_1 = _UPVALUE1_.Timer
      L7_1 = L6_1
      L6_1 = L6_1.NewIns
      L8_1 = 0.5
      L9_1 = 1
      L6_1 = L6_1(L7_1, L8_1, L9_1)
      A0_1._ReddotTimer = L6_1
      L6_1 = A0_1._ReddotTimer
      L7_1 = L6_1
      L6_1 = L6_1.AddListener
      L8_1 = L5_1
      L9_1 = A0_1
      L6_1(L7_1, L8_1, L9_1)
      L6_1 = A0_1._ReddotTimer
      L7_1 = L6_1
      L6_1 = L6_1.Start
      L6_1(L7_1)
    end
  end
  ::lbl_103::
end

-- Original source =?, lines 2329-2363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_OnUpdateQuestStateForInvestigation]
QuestServer.OnUpdateQuestStateForInvestigation = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L2_1 = A0_1._questId2CondGroupIdsForInvestigation
  L2_1 = L2_1[A1_1]
  if not L2_1 then
    return
  end
  L3_1 = {}
  L4_1 = false
  L5_1 = ipairs
  L6_1 = L2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = A0_1._questInvestigationBoardData
    L11_1 = L10_1
    L10_1 = L10_1.UpdateCacheByCondGroup
    L12_1 = L9_1
    L10_1, L11_1, L12_1, L13_1 = L10_1(L11_1, L12_1)
    L14_1 = ipairs
    L15_1 = L10_1
    L14_1, L15_1, L16_1 = L14_1(L15_1)
    for L17_1, L18_1 in L14_1, L15_1, L16_1 do
      L19_1 = table
      L19_1 = L19_1.contains
      L20_1 = L3_1
      L21_1 = L18_1
      L19_1 = L19_1(L20_1, L21_1)
      if not L19_1 then
        L19_1 = table
        L19_1 = L19_1.insert
        L20_1 = L3_1
        L21_1 = L18_1
        L19_1(L20_1, L21_1)
      end
    end
    L14_1 = ipairs
    L15_1 = L11_1
    L14_1, L15_1, L16_1 = L14_1(L15_1)
    for L17_1, L18_1 in L14_1, L15_1, L16_1 do
      L19_1 = tostring
      L20_1 = L18_1.interactionId
      L19_1 = L19_1(L20_1)
      L20_1 = "_"
      L21_1 = tostring
      L22_1 = L18_1.subId
      if not L22_1 then
        L22_1 = 0
      end
      L21_1 = L21_1(L22_1)
      L19_1 = L19_1 .. L20_1 .. L21_1
      L20_1 = A0_1._pendingCluePopupIdSet
      L20_1 = L20_1[L19_1]
      if not L20_1 then
        L20_1 = A0_1._pendingCluePopupIdSet
        L20_1[L19_1] = true
        L20_1 = table
        L20_1 = L20_1.insert
        L21_1 = A0_1._pendingCluePopupItems
        L22_1 = L18_1
        L20_1(L21_1, L22_1)
      end
    end
    L14_1 = ipairs
    L15_1 = L12_1
    L14_1, L15_1, L16_1 = L14_1(L15_1)
    for L17_1, L18_1 in L14_1, L15_1, L16_1 do
      L19_1 = table
      L19_1 = L19_1.contains
      L20_1 = A0_1._newlyUnlockedIds
      L21_1 = L18_1
      L19_1 = L19_1(L20_1, L21_1)
      if not L19_1 then
        L19_1 = table
        L19_1 = L19_1.insert
        L20_1 = A0_1._newlyUnlockedIds
        L21_1 = L18_1
        L19_1(L20_1, L21_1)
      end
      L4_1 = true
    end
  end
  L5_1 = #L3_1
  if 0 < L5_1 then
    L5_1 = A0_1.Events
    L5_1 = L5_1.evtInvestigationBoardUnlockChanged
    L6_1 = L5_1
    L5_1 = L5_1.Invoke
    L7_1 = L3_1
    L5_1(L6_1, L7_1)
    L5_1 = A0_1.Events
    L5_1 = L5_1.evtUpdateQuestReddots
    L6_1 = L5_1
    L5_1 = L5_1.Invoke
    L5_1(L6_1)
  end
end

-- Original source =?, lines 2366-2372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:_FlushInvestigationCluePopup]
QuestServer.FlushInvestigationCluePopup = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._pendingCluePopupItems
  L1_1 = #L1_1
  if 0 < L1_1 then
    L1_1 = A0_1.Events
    L1_1 = L1_1.evtInvestigationBoardCluePopup
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L3_1 = A0_1._pendingCluePopupItems
    L1_1(L2_1, L3_1)
    L1_1 = {}
    A0_1._pendingCluePopupItems = L1_1
    L1_1 = {}
    A0_1._pendingCluePopupIdSet = L1_1
  end
end

-- Original source =?, lines 2375-2386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:TryShowInvestigationCluePop]
QuestServer.TryShowInvestigationCluePop = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._pendingCluePopupItems
  L1_1 = #L1_1
  if L1_1 == 0 then
    A0_1._bHasPendingInvestigationPopup = false
    return
  end
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsInFrontEnd
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.MatchServer
    L2_1 = L1_1
    L1_1 = L1_1.GetIsWaitForGotoGame
    L1_1 = L1_1(L2_1)
    L1_1 = not L1_1
    if L1_1 then
      goto lbl_22
    end
  end
  A0_1._bHasPendingInvestigationPopup = true
  do return end
  ::lbl_22::
  A0_1._bHasPendingInvestigationPopup = false
  L2_1 = A0_1
  L1_1 = A0_1._FlushInvestigationCluePopup
  L1_1(L2_1)
end

-- Original source =?, lines 2390-2409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:QuestBossAcceptReq]
QuestServer.QuestBossAcceptReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1._questId2QuestDict
      L2_2 = A0_2.quest_id
      L1_2 = L1_2[L2_2]
      if L1_2 ~= nil then
        L2_2 = _UPVALUE1_
        if L2_2 then
          L2_2 = _UPVALUE1_
          L3_2 = L1_2
          L2_2(L3_2)
        end
        L2_2 = LuaGlobalEvents
        L2_2 = L2_2.evtServerShowTip
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L4_2 = ServerTipCode
        L4_2 = L4_2.AcceptingQuest
        L2_2(L3_2, L4_2)
        L2_2 = A0_1.Events
        L2_2 = L2_2.evtQuestAcceptSuccess
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L2_2(L3_2)
      end
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSBossQuestAcceptReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.boss_quest_id = A1_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 2411-2421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetActiveRebirthline]
QuestServer.GetActiveRebirthline = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = {}
  L2_1 = pairs
  L3_1 = A0_1._solRebirthLineId2LineDict
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L8_1 = L6_1
    L7_1 = L6_1.IsRebirthLineOpen
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = L1_1
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    else
    end
  end
  return L1_1
end

-- Original source =?, lines 2423-2425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetRebirthlineById]
QuestServer.GetRebirthlineById = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._solRebirthLineId2LineDict
  L2_1 = L2_1[A1_1]
  return L2_1
end

-- Original source =?, lines 2427-2435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsRebirthLineOpenById]
QuestServer.IsRebirthLineOpenById = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.GetRebirthlineById
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.IsRebirthLineOpen
    return L3_1(L4_1)
  else
    L3_1 = false
    return L3_1
  end
end

-- Original source =?, lines 2467-2497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestRebirthChallenge]
QuestServer.GetNotifyQuestRebirthChallenge = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  if A1_1 == nil then
    L4_1 = false
    return L4_1
  end
  if A2_1 and A3_1 == true then
    L5_1 = A2_1
    L4_1 = A2_1.IsPrerequestFinished
    L4_1 = L4_1(L5_1)
    if not L4_1 then
      L4_1 = false
      return L4_1
    end
  end
  L4_1 = Server
  L4_1 = L4_1.TipsRecordServer
  L5_1 = L4_1
  L4_1 = L4_1.GetMap
  L6_1 = Server
  L6_1 = L6_1.TipsRecordServer
  L6_1 = L6_1.keys
  L6_1 = L6_1.QuestRebirthChallengeReddot
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = true
  L6_1 = tostring
  L7_1 = A1_1.questLineId
  L6_1 = L6_1(L7_1)
  L6_1 = L4_1[L6_1]
  if L6_1 ~= nil then
    L6_1 = tostring
    L7_1 = A1_1.questLineId
    L6_1 = L6_1(L7_1)
    L6_1 = L4_1[L6_1]
    if L6_1 ~= false then
      goto lbl_37
    end
  end
  L5_1 = false
  ::lbl_37::
  L6_1 = false
  if A1_1 then
    L8_1 = A1_1
    L7_1 = A1_1.IsLineOpend
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = A1_1.bUnopenShow
      if L7_1 then
        L8_1 = A0_1
        L7_1 = A0_1.GetAllQuestsByQuestLine
        L9_1 = A1_1
        L7_1 = L7_1(L8_1, L9_1)
        L8_1 = pairs
        L9_1 = L7_1
        L8_1, L9_1, L10_1 = L8_1(L9_1)
        for L11_1, L12_1 in L8_1, L9_1, L10_1 do
          L14_1 = A0_1
          L13_1 = A0_1.IsQuestAcceptable
          L15_1 = L12_1
          L13_1 = L13_1(L14_1, L15_1)
          L14_1 = QuestState
          L14_1 = L14_1.Completed
          L15_1 = L12_1.state
          if L14_1 == L15_1 or L13_1 and not L5_1 then
            L6_1 = true
            break
          end
        end
      end
    end
  end
  return L6_1
end

-- Original source =?, lines 2499-2540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:UpdateRebirthChallengeReddotRecord]
QuestServer.UpdateRebirthChallengeReddotRecord = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = A0_1
  L3_1 = A0_1.GetQuestLineInfoById
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 == nil then
    L4_1 = _ENV
    L5_1 = "UpdateRebirthChallengeReddotRecord Invalid Lineinfo"
    L4_1(L5_1)
    return
  end
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.TipsRecordServer
  L4_1 = L4_1.bIsInitFinished
  if L4_1 ~= true then
    return
  end
  L4_1 = A0_1._bCanUpdateReddot
  if L4_1 == false then
    return
  end

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = _UPVALUE0_.Server
    L0_2 = L0_2.TipsRecordServer
    L1_2 = L0_2
    L0_2 = L0_2.SetMap
    L2_2 = _UPVALUE0_.Server
    L2_2 = L2_2.TipsRecordServer
    L2_2 = L2_2.keys
    L2_2 = L2_2.QuestRebirthChallengeReddot
    L3_2 = A0_1._cacheReddotTableRebirth
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = A0_1.Events
    L0_2 = L0_2.evtUpdateQuestReddots
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L0_2(L1_2)
    L0_2 = A0_1._ReddotTimerChallenge
    L1_2 = L0_2
    L0_2 = L0_2.Stop
    L0_2(L1_2)
    L0_2 = A0_1._ReddotTimerChallenge
    L1_2 = L0_2
    L0_2 = L0_2.Release
    L0_2(L1_2)
    A0_1._ReddotTimerChallenge = nil
  end

  L5_1 = A0_1._ReddotTimerChallenge
  if L5_1 then
    L5_1 = A0_1._cacheReddotTableRebirth
    if L5_1 then
      L5_1 = A0_1._cacheReddotTableRebirth
      L6_1 = _UPVALUE1_.tostring
      L7_1 = A1_1
      L6_1 = L6_1(L7_1)
      L5_1 = L5_1[L6_1]
      if L5_1 == nil then
        goto lbl_41
      end
    end
    L5_1 = A0_1._cacheReddotTableRebirth
    L6_1 = _UPVALUE1_.tostring
    L7_1 = A1_1
    L6_1 = L6_1(L7_1)
    L5_1 = L5_1[L6_1]
    ::lbl_41::
    if L5_1 ~= A2_1 then
      L5_1 = A0_1._cacheReddotTableRebirth
      L6_1 = _UPVALUE1_.tostring
      L7_1 = A1_1
      L6_1 = L6_1(L7_1)
      L5_1[L6_1] = A2_1
      L5_1 = A0_1._ReddotTimerChallenge
      L6_1 = L5_1
      L5_1 = L5_1.Reset
      L5_1(L6_1)
    end
  else
    L5_1 = _UPVALUE1_.Server
    L5_1 = L5_1.TipsRecordServer
    L6_1 = L5_1
    L5_1 = L5_1.GetMap
    L7_1 = _UPVALUE1_.Server
    L7_1 = L7_1.TipsRecordServer
    L7_1 = L7_1.keys
    L7_1 = L7_1.QuestRebirthChallengeReddot
    L5_1 = L5_1(L6_1, L7_1)
    A0_1._cacheReddotTableRebirth = L5_1
    L5_1 = A0_1._cacheReddotTableRebirth
    L6_1 = _UPVALUE1_.tostring
    L7_1 = A1_1
    L6_1 = L6_1(L7_1)
    L5_1 = L5_1[L6_1]
    if L5_1 ~= nil then
      L5_1 = A0_1._cacheReddotTableRebirth
      L6_1 = _UPVALUE1_.tostring
      L7_1 = A1_1
      L6_1 = L6_1(L7_1)
      L5_1 = L5_1[L6_1]
      if L5_1 == A2_1 then
        goto lbl_92
      end
    end
    L5_1 = A0_1._cacheReddotTableRebirth
    L6_1 = _UPVALUE1_.tostring
    L7_1 = A1_1
    L6_1 = L6_1(L7_1)
    L5_1[L6_1] = A2_1
    L5_1 = _UPVALUE1_.Timer
    L6_1 = L5_1
    L5_1 = L5_1.NewIns
    L7_1 = 0.5
    L8_1 = 1
    L5_1 = L5_1(L6_1, L7_1, L8_1)
    A0_1._ReddotTimerChallenge = L5_1
    L5_1 = A0_1._ReddotTimerChallenge
    L6_1 = L5_1
    L5_1 = L5_1.AddListener
    L7_1 = L4_1
    L8_1 = A0_1
    L5_1(L6_1, L7_1, L8_1)
    L5_1 = A0_1._ReddotTimerChallenge
    L6_1 = L5_1
    L5_1 = L5_1.Start
    L5_1(L6_1)
  end
  ::lbl_92::
end

-- Original source =?, lines 2542-2568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestRebirthPrerequest]
QuestServer.GetNotifyQuestRebirthPrerequest = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = false
  if A1_1 == nil then
    L3_1 = _ENV
    L4_1 = "[QuestServer] GetNotifyQuestRebirthPrerequest Invalid Prerequest Group"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.TipsRecordServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMap
  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.TipsRecordServer
  L5_1 = L5_1.keys
  L5_1 = L5_1.QuestRebirthPrerequestReddot
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = true
  L5_1 = _UPVALUE1_.tostring
  L6_1 = A1_1.groupId
  L5_1 = L5_1(L6_1)
  L5_1 = L3_1[L5_1]
  if L5_1 ~= nil then
    L5_1 = _UPVALUE1_.tostring
    L6_1 = A1_1.groupId
    L5_1 = L5_1(L6_1)
    L5_1 = L3_1[L5_1]
    if L5_1 ~= false then
      goto lbl_30
    end
  end
  L4_1 = false
  ::lbl_30::
  L5_1 = _UPVALUE1_.ipairs
  L6_1 = A1_1.questArr
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE1_.Server
    L10_1 = L10_1.QuestServer
    L11_1 = L10_1
    L10_1 = L10_1.GetQuestInfoById
    L12_1 = L9_1
    L10_1 = L10_1(L11_1, L12_1)
    if L10_1 then
      L12_1 = A0_1
      L11_1 = A0_1.IsQuestAcceptable
      L13_1 = L10_1
      L11_1 = L11_1(L12_1, L13_1)
      L12_1 = L10_1.state
      L13_1 = _UPVALUE1_.QuestState
      L13_1 = L13_1.Completed
      if L12_1 == L13_1 or L11_1 and not L4_1 then
        L2_1 = true
        break
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2570-2604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:UpdateRebirthPrerequestReddotRecord]
QuestServer.UpdateRebirthPrerequestReddotRecord = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.bIsInitFinished
  if L3_1 ~= true then
    return
  end
  L3_1 = A0_1._bCanUpdateReddot
  if L3_1 == false then
    return
  end

  function L3_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = Server
    L0_2 = L0_2.TipsRecordServer
    L1_2 = L0_2
    L0_2 = L0_2.SetMap
    L2_2 = Server
    L2_2 = L2_2.TipsRecordServer
    L2_2 = L2_2.keys
    L2_2 = L2_2.QuestRebirthPrerequestReddot
    L3_2 = A0_1._cacheReddotTablePrereq
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = A0_1.Events
    L0_2 = L0_2.evtUpdateQuestReddots
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L0_2(L1_2)
    L0_2 = A0_1._ReddotTimerPrereq
    L1_2 = L0_2
    L0_2 = L0_2.Stop
    L0_2(L1_2)
    L0_2 = A0_1._ReddotTimerPrereq
    L1_2 = L0_2
    L0_2 = L0_2.Release
    L0_2(L1_2)
    A0_1._ReddotTimerPrereq = nil
  end

  L4_1 = A0_1._ReddotTimerPrereq
  if L4_1 then
    L4_1 = A0_1._cacheReddotTablePrereq
    if L4_1 then
      L4_1 = A0_1._cacheReddotTablePrereq
      L5_1 = tostring
      L6_1 = A1_1
      L5_1 = L5_1(L6_1)
      L4_1 = L4_1[L5_1]
      if L4_1 == nil then
        goto lbl_32
      end
    end
    L4_1 = A0_1._cacheReddotTablePrereq
    L5_1 = tostring
    L6_1 = A1_1
    L5_1 = L5_1(L6_1)
    L4_1 = L4_1[L5_1]
    ::lbl_32::
    if L4_1 ~= A2_1 then
      L4_1 = A0_1._cacheReddotTablePrereq
      L5_1 = tostring
      L6_1 = A1_1
      L5_1 = L5_1(L6_1)
      L4_1[L5_1] = A2_1
      L4_1 = A0_1._ReddotTimerPrereq
      L5_1 = L4_1
      L4_1 = L4_1.Reset
      L4_1(L5_1)
    end
  else
    L4_1 = Server
    L4_1 = L4_1.TipsRecordServer
    L5_1 = L4_1
    L4_1 = L4_1.GetMap
    L6_1 = Server
    L6_1 = L6_1.TipsRecordServer
    L6_1 = L6_1.keys
    L6_1 = L6_1.QuestRebirthPrerequestReddot
    L4_1 = L4_1(L5_1, L6_1)
    A0_1._cacheReddotTablePrereq = L4_1
    L4_1 = A0_1._cacheReddotTablePrereq
    L5_1 = tostring
    L6_1 = A1_1
    L5_1 = L5_1(L6_1)
    L4_1 = L4_1[L5_1]
    if L4_1 ~= nil then
      L4_1 = A0_1._cacheReddotTablePrereq
      L5_1 = tostring
      L6_1 = A1_1
      L5_1 = L5_1(L6_1)
      L4_1 = L4_1[L5_1]
      if L4_1 == A2_1 then
        goto lbl_83
      end
    end
    L4_1 = A0_1._cacheReddotTablePrereq
    L5_1 = tostring
    L6_1 = A1_1
    L5_1 = L5_1(L6_1)
    L4_1[L5_1] = A2_1
    L4_1 = Timer
    L5_1 = L4_1
    L4_1 = L4_1.NewIns
    L6_1 = 0.5
    L7_1 = 1
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    A0_1._ReddotTimerPrereq = L4_1
    L4_1 = A0_1._ReddotTimerPrereq
    L5_1 = L4_1
    L4_1 = L4_1.AddListener
    L6_1 = L3_1
    L7_1 = A0_1
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = A0_1._ReddotTimerPrereq
    L5_1 = L4_1
    L4_1 = L4_1.Start
    L4_1(L5_1)
  end
  ::lbl_83::
end

-- Original source =?, lines 2606-2623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetNotifyQuestRebirthWeekly]
QuestServer.GetNotifyQuestRebirthWeekly = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  if A1_1 == nil then
    L3_1 = _ENV
    L4_1 = "[QuestServer] GetNotifyQuestRebirthWeekly, invalid rebirthline"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = false
  L5_1 = A1_1
  L4_1 = A1_1.GetWeeklyQuestsByType
  L6_1 = A2_1
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L5_1 = _UPVALUE1_.pairs
    L6_1 = L4_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = L9_1.state
      L11_1 = _UPVALUE1_.ActivityTaskState
      L11_1 = L11_1.ActivityTaskStateCompleted
      if L10_1 == L11_1 then
        L3_1 = true
        break
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 2625-2637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:RebirthWeeklyRefreshReq]
QuestServer.RebirthWeeklyRefreshReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = Server
      L1_2 = L1_2.ActivityServer
      L2_2 = L1_2
      L1_2 = L1_2.HandleActivityLocalizeText
      L3_2 = A0_2.activity_info
      L1_2(L2_2, L3_2)
      L1_2 = Server
      L1_2 = L1_2.ActivityServer
      L2_2 = L1_2
      L1_2 = L1_2.UpdateServerActivityInfoList
      L3_2 = {}
      L4_2 = A0_2.activity_info
      L3_2[1] = L4_2
      L1_2(L2_2, L3_2)
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtRebirthWeeklyRefresh
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.activity_info
      L1_2(L2_2, L3_2)
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSActivityPlayBossRefreshTaskReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.activity_id = A1_1
  L4_1.task_id = A2_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 2639-2661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:RebirthWeeklyTakeRewardReq]
QuestServer.RebirthWeeklyTakeRewardReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.actv_infos
      if L1_2 then
        L1_2 = pairs
        L2_2 = A0_2.actv_infos
        L1_2, L2_2, L3_2 = L1_2(L2_2)
        for L4_2, L5_2 in L1_2, L2_2, L3_2 do
          L6_2 = Server
          L6_2 = L6_2.ActivityServer
          L7_2 = L6_2
          L6_2 = L6_2.HandleActivityLocalizeText
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
        end
      end
      L1_2 = Server
      L1_2 = L1_2.ActivityServer
      L2_2 = L1_2
      L1_2 = L1_2.UpdateServerActivityInfoList
      L3_2 = A0_2.actv_infos
      L1_2(L2_2, L3_2)
      L1_2 = _UPVALUE1_
      if L1_2 then
        L1_2 = _UPVALUE1_
        L2_2 = A0_2.actv_infos
        L2_2 = L2_2[1]
        L1_2(L2_2)
      end
      L1_2 = A0_1.Events
      L1_2 = L1_2.evtRebirthWeeklyTakeReward
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = A0_2.actv_infos
      L3_2 = L3_2[1]
      L1_2(L2_2, L3_2)
    end
  end

  L4_1 = pb
  L4_1 = L4_1.CSActivityTaskReceiveAwardReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L5_1 = {}
  L6_1 = A1_1
  L5_1[1] = L6_1
  L4_1.tasks = L5_1
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 2663-2684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:GetRebirthTrackingWeeklyTaskByMapId]
QuestServer.GetRebirthTrackingWeeklyTaskByMapId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L3_1 = A0_1
  L2_1 = A0_1.GetActiveRebirthline
  L2_1 = L2_1(L3_1)
  L3_1 = {}
  L4_1 = pairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = L8_1
    L9_1 = L8_1.GetWeeklyQuestsByType
    L11_1 = true
    L9_1 = L9_1(L10_1, L11_1)
    L11_1 = L8_1
    L10_1 = L8_1.GetWeeklyQuestsByType
    L12_1 = false
    L10_1 = L10_1(L11_1, L12_1)
    L11_1 = table
    L11_1 = L11_1.append
    L12_1 = L9_1
    L13_1 = L10_1
    L11_1(L12_1, L13_1)
    L11_1 = pairs
    L12_1 = L9_1
    L11_1, L12_1, L13_1 = L11_1(L12_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      L16_1 = L15_1.state
      L17_1 = ActivityTaskState
      L17_1 = L17_1.ActivityTaskStateAccepted
      if L16_1 == L17_1 then
        L16_1 = L15_1.info1
        if L16_1 then
          L16_1 = string
          L16_1 = L16_1.split
          L17_1 = L15_1.info1
          L18_1 = ","
          L16_1 = L16_1(L17_1, L18_1)
          L17_1 = pairs
          L18_1 = L16_1
          L17_1, L18_1, L19_1 = L17_1(L18_1)
          for L20_1, L21_1 in L17_1, L18_1, L19_1 do
            L22_1 = tonumber
            L23_1 = L21_1
            L22_1 = L22_1(L23_1)
            if L22_1 == A1_1 then
              L22_1 = table
              L22_1 = L22_1.insert
              L23_1 = L3_1
              L24_1 = L15_1
              L22_1(L23_1, L24_1)
            end
          end
        end
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 2686-2692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.QuestServer][string:IsBonusBgmUnlockedByRebirthlineId]
QuestServer.IsBonusBgmUnlockedByRebirthlineId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.GetRebirthlineById
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.IsBonusBgmUnlocked
    return L3_1(L4_1)
  end
  L3_1 = false
  return L3_1
end

return QuestServer
