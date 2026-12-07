-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.QuestModule
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestModule = {}

-- Original source =?, lines 9-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:Ctor]
QuestModule.Ctor = function(A0_1)
  local L1_1
end

-- Original source =?, lines 12-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OnInitModule]
QuestModule.OnInitModule = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = AddEventListener
  L1_1()
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Settlement
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtEndSolSettlementPop
  L4_1 = A0_1._OnSettlementEndForCluePop
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Settlement
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtEndMpSettlementPop
  L4_1 = A0_1._OnSettlementEndForCluePop
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 21-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OnDestroyModule]
QuestModule.OnDestroyModule = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.CloseQuestTraceView
  L1_1(L2_1)
  L1_1 = RemoveEventListener
  L1_1()
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Settlement
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtEndSolSettlementPop
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Settlement
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtEndMpSettlementPop
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._timerHandle
  if L1_1 then
    L1_1 = A0_1._timerHandle
    L2_1 = L1_1
    L1_1 = L1_1.Release
    L1_1(L2_1)
    A0_1._timerHandle = nil
  end
end

-- Original source =?, lines 34-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OnGameFlowChangeLeave]
QuestModule.OnGameFlowChangeLeave = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.CloseQuestTraceView
    L2_1(L3_1)
    L2_1 = A0_1._timerHandle
    if L2_1 then
      L2_1 = A0_1._timerHandle
      L3_1 = L2_1
      L2_1 = L2_1.Release
      L2_1(L3_1)
      A0_1._timerHandle = nil
    end
  end
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.ResetQuestUpdateTipsHandle
  L2_1(L3_1)
end

-- Original source =?, lines 47-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OnGameFlowChangeEnter]
QuestModule.OnGameFlowChangeEnter = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckIsInFrontEnd
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE1_._UpdateQuestTips
    L2_1()
    L2_1 = A0_1._timerHandle
    if L2_1 then
      L2_1 = A0_1._timerHandle
      L3_1 = L2_1
      L2_1 = L2_1.Release
      L2_1(L3_1)
      A0_1._timerHandle = nil
    end
  end
end

-- Original source =?, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSOLQuestMainPanel]
QuestModule.OpenSOLQuestMainPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = UIName2ID
  L4_1 = L4_1.QuestMainPanel
  L5_1 = nil
  L6_1 = nil
  L7_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  L3_1 = Module
  L3_1 = L3_1.Quest
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SetQuestMainPanelHandle
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 97-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseSOLQuestMainPanel]
QuestModule.CloseSOLQuestMainPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.Quest
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetQuestMainPanelHandle
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.CloseUIByHandle
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = Module
    L2_1 = L2_1.Quest
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.SetQuestMainPanelHandle
    L4_1 = nil
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 106-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:TryOpenBigWorldMissionTurnInItemPanel]
QuestModule.TryOpenBigWorldMissionTurnInItemPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = import
  L3_1 = "MissionTurnInItemGameplayHelper"
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.GetTurnInItemInfo
  L4_1 = A1_1
  L5_1 = itemArray
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = false
  L5_1 = pairs
  L6_1 = itemArray
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.hasNum
    if 0 < L10_1 then
      L4_1 = true
      break
    end
  end
  if L4_1 == false then
    L5_1 = Module
    L5_1 = L5_1.CommonTips
    L6_1 = L5_1
    L5_1 = L5_1.ShowSimpleTip
    L7_1 = Module
    L7_1 = L7_1.Quest
    L7_1 = L7_1.Config
    L7_1 = L7_1.Loc
    L7_1 = L7_1.MissionNoItems
    L8_1 = 3.0
    L5_1(L6_1, L7_1, L8_1)
  else
    L5_1 = Module
    L5_1 = L5_1.Quest
    L6_1 = L5_1
    L5_1 = L5_1.OpenBigWorldMissionTurnInItemPanel
    L7_1 = A1_1
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 125-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenBigWorldMissionTurnInItemPanel]
QuestModule.OpenBigWorldMissionTurnInItemPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = A0_1.Field
  L2_1 = L2_1.bigWorldMissionTurnInItemPanel
  if L2_1 == nil then
    L2_1 = A0_1.Field
    L3_1 = Facade
    L3_1 = L3_1.UIManager
    L4_1 = L3_1
    L3_1 = L3_1.AsyncShowUI
    L5_1 = UIName2ID
    L5_1 = L5_1.MissionTurnInItemPanel
    L6_1 = nil
    L7_1 = nil
    L8_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    L2_1.bigWorldMissionTurnInItemPanel = L3_1
  end
end

-- Original source =?, lines 133-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseMissionTurnInItemPanel]
QuestModule.CloseMissionTurnInItemPanel = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.Field
  L1_1 = L1_1.bigWorldMissionTurnInItemPanel
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = A0_1.Field
    L3_1 = L3_1.bigWorldMissionTurnInItemPanel
    L1_1(L2_1, L3_1)
    L1_1 = A0_1.Field
    L1_1.bigWorldMissionTurnInItemPanel = nil
  end
end

-- Original source =?, lines 142-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenBigWorldQuestMainPanel]
QuestModule.OpenBigWorldQuestMainPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = A0_1.Field
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = UIName2ID
  L5_1 = L5_1.BigWorldQuestMainPanel
  L6_1 = nil
  L7_1 = nil
  L8_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1.bigWorldQuestMainHandle = L3_1
end

-- Original source =?, lines 148-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseBigWorldQuestMainPanel]
QuestModule.CloseBigWorldQuestMainPanel = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.Field
  L1_1 = L1_1.bigWorldQuestMainHandle
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = A0_1.Field
    L3_1 = L3_1.bigWorldQuestMainHandle
    L1_1(L2_1, L3_1)
    L1_1 = A0_1.Field
    L1_1.bigWorldQuestMainHandle = nil
  end
end

-- Original source =?, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenQuestTraceView]
QuestModule.OpenQuestTraceView = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = A0_1.Field
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = UIName2ID
  L5_1 = L5_1.QuestTraceView
  L6_1 = nil
  L7_1 = nil
  L8_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1.traceViewHandle = L3_1
end

-- Original source =?, lines 161-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseQuestTraceView]
QuestModule.CloseQuestTraceView = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.Field
  L1_1 = L1_1.traceViewHandle
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = A0_1.Field
    L3_1 = L3_1.traceViewHandle
    L1_1(L2_1, L3_1)
    L1_1 = A0_1.Field
    L1_1.traceViewHandle = nil
  end
end

-- Original source =?, lines 169-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenCGPlayPanel]
QuestModule.OpenCGPlayPanel = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = A0_1.Field
  L4_1 = Facade
  L4_1 = L4_1.UIManager
  L5_1 = L4_1
  L4_1 = L4_1.AsyncShowUI
  L6_1 = UIName2ID
  L6_1 = L6_1.CGPlayPanel
  L7_1 = nil
  L8_1 = nil
  L9_1 = A1_1
  L10_1 = A2_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L3_1.cgPlayPanelHandle = L4_1
end

-- Original source =?, lines 174-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseCGPlayPanel]
QuestModule.CloseCGPlayPanel = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.Field
  L1_1 = L1_1.cgPlayPanelHandle
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = A0_1.Field
    L3_1 = L3_1.cgPlayPanelHandle
    L1_1(L2_1, L3_1)
    L1_1 = A0_1.Field
    L1_1.cgPlayPanelHandle = nil
  end
end

-- Original source =?, lines 182-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenNPCRolfInfoPanel]
QuestModule.OpenNPCRolfInfoPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = UIName2ID
  L4_1 = L4_1.NPCRoleInfoPanel
  L5_1 = nil
  L6_1 = nil
  L7_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSOLQuestLinePanel]
QuestModule.OpenSOLQuestLinePanel = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = TryOpenSOLQuestLinePanelProcess
  L4_1 = A1_1
  L5_1 = A2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 191-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSeasonQuestDetailView]
QuestModule.OpenSeasonQuestDetailView = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Server
  L1_1 = L1_1.QuestServer
  L2_1 = L1_1
  L1_1 = L1_1.GetQuestLineInfoById
  L3_1 = 1008
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L2_1 = Module
    L2_1 = L2_1.Quest
    L3_1 = L2_1
    L2_1 = L2_1.OpenSOLQuestDetailView
    L4_1 = L1_1
    L5_1 = nil
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 200-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSOLQuestDetailView]
QuestModule.OpenSOLQuestDetailView = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A1_1 then
    L3_1 = nil
    L4_1 = Facade
    L4_1 = L4_1.UIManager
    L5_1 = L4_1
    L4_1 = L4_1.AsyncShowUI
    L6_1 = UIName2ID
    L6_1 = L6_1.QuestDetailView
    L7_1 = nil
    L8_1 = nil
    L9_1 = A1_1
    L10_1 = A2_1
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
    L3_1 = L4_1
    L4_1 = Module
    L4_1 = L4_1.Quest
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.SetQuestDetailViewHandle
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseSOLQuestDetailView]
QuestModule.CloseSOLQuestDetailView = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.Quest
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetQuestDetailViewHandle
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.CloseUIByHandle
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = Module
    L2_1 = L2_1.Quest
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.SetQuestDetailViewHandle
    L4_1 = nil
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 219-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:Jump]
QuestModule.Jump = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = {}
  L3_1 = A0_1
  L2_1 = A0_1.OpenSOLQuestMainPanel
  L2_1(L3_1)
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = L1_1
  L4_1 = UIName2ID
  L4_1 = L4_1.QuestMainPanel
  L2_1(L3_1, L4_1)
  return L1_1
end

-- Original source =?, lines 226-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:JumpToQuestByLineId]
QuestModule.JumpToQuestByLineId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.GetQuestLineInfoById
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L3_1 = Module
    L3_1 = L3_1.Quest
    L4_1 = L3_1
    L3_1 = L3_1.OpenSOLQuestDetailView
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  else
    L3_1 = Module
    L3_1 = L3_1.Quest
    L4_1 = L3_1
    L3_1 = L3_1.Jump
    L3_1(L4_1)
  end
end

-- Original source =?, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:SetSubmitObjectiveId]
QuestModule.SetSubmitObjectiveId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetSubmitObjId
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 240-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:GetCurrentSubmitQuestId]
QuestModule.GetCurrentSubmitQuestId = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetSubmitQuestId
  return L1_1(L2_1)
end

-- Original source =?, lines 244-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:GetCurrentSubmitObjId]
QuestModule.GetCurrentSubmitObjId = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetSubmitObjId
  return L1_1(L2_1)
end

-- Original source =?, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:GetCur3ItemSubmitInfos]
QuestModule.GetCur3ItemSubmitInfos = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = Get3ItemSubmitInfos
  L3_1 = A1_1
  return L2_1(L3_1)
end

-- Original source =?, lines 253-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:GetRelatedSubmitQuestInfoByWeaponId]
QuestModule.GetRelatedSubmitQuestInfoByWeaponId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.GetAllSOLUnderwayQuest
  L2_1 = L2_1(L3_1)
  L3_1 = ipairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = ipairs
    L10_1 = L7_1
    L9_1 = L7_1.GetSubmitObjectives
    L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L9_1(L10_1)
    L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = L12_1.bIsFinsih
      if not L13_1 then
        L13_1 = tonumber
        L14_1 = L12_1.param1
        L13_1 = L13_1(L14_1)
        if L13_1 == A1_1 then
          L13_1 = true
          L14_1 = L7_1.name
          L16_1 = L12_1
          L15_1 = L12_1.GetQuestObjectDesc
          L15_1 = L15_1(L16_1)
          L16_1 = L12_1.listParam
          L17_1 = L12_1
          return L13_1, L14_1, L15_1, L16_1, L17_1
        end
      end
    end
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 267-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:GetRelatedSubmitQuestInfoByMissionIDAndWeaponID]
QuestModule.GetRelatedSubmitQuestInfoByMissionIDAndWeaponID = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L3_1 = Server
  L3_1 = L3_1.QuestServer
  L4_1 = L3_1
  L3_1 = L3_1.GetAllSOLUnderwayQuest
  L3_1 = L3_1(L4_1)
  L4_1 = ipairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.id
    if L9_1 == A1_1 then
      L9_1 = ipairs
      L11_1 = L8_1
      L10_1 = L8_1.GetSubmitObjectives
      L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L10_1(L11_1)
      L9_1, L10_1, L11_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
      for L12_1, L13_1 in L9_1, L10_1, L11_1 do
        L14_1 = L13_1.bIsFinsih
        if not L14_1 then
          L14_1 = tonumber
          L15_1 = L13_1.param1
          L14_1 = L14_1(L15_1)
          if L14_1 == A2_1 then
            L14_1 = true
            L15_1 = L8_1.name
            L17_1 = L13_1
            L16_1 = L13_1.GetQuestObjectDesc
            L16_1 = L16_1(L17_1)
            L17_1 = L13_1.listParam
            L18_1 = L13_1
            return L14_1, L15_1, L16_1, L17_1, L18_1
          end
        end
      end
    end
  end
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CachingTrackingObjective]
QuestModule.CachingTrackingObjective = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = A0_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.CachingTrackingObjective
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 286-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:PopNewlyOpenQuestLine]
QuestModule.PopNewlyOpenQuestLine = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.PopNewlyOpenQuestLine
  return L1_1(L2_1)
end

-- Original source =?, lines 290-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:ResetNewlyOpenQuestLine]
QuestModule.ResetNewlyOpenQuestLine = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ResetNewlyOpenQuestLine
  return L1_1(L2_1)
end

-- Original source =?, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:QuestLineCreateEndToJump]
QuestModule.QuestLineCreateEndToJump = function(A0_1)
  local L1_1
  L1_1 = QuestLineCreateEndToJump
  return L1_1()
end

-- Original source =?, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:ShowUpdateQuestTips]
QuestModule.ShowUpdateQuestTips = function(A0_1)
  local L1_1
  L1_1 = _UpdateQuestTips
  L1_1()
end

-- Original source =?, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:GetSubmitQuestId]
QuestModule.GetSubmitQuestId = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.Quest
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetSubmitQuestId
  return L1_1(L2_1)
end

-- Original source =?, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:SetToDetailFromSource]
QuestModule.SetToDetailFromSource = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetToDetailFromSource
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 310-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:GetToDetailFromSource]
QuestModule.GetToDetailFromSource = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetToDetailFromSource
  return L1_1(L2_1)
end

-- Original source =?, lines 320-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSeasonalQuestTutorial]
QuestModule.OpenSeasonalQuestTutorial = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  if A2_1 then
    L4_1 = Server
    L4_1 = L4_1.QuestServer
    L5_1 = L4_1
    L4_1 = L4_1.GetCurrentSeasonLine
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L5_1 = Server
      L5_1 = L5_1.TipsRecordServer
      L7_1 = L5_1
      L6_1 = L5_1.GetBoolean
      L8_1 = A2_1
      L6_1 = L6_1(L7_1, L8_1)
      if not L6_1 then
        L8_1 = L5_1
        L7_1 = L5_1.SetBoolean
        L9_1 = A2_1
        L10_1 = true
        L7_1(L8_1, L9_1, L10_1)
        L7_1 = Facade
        L7_1 = L7_1.UIManager
        L8_1 = L7_1
        L7_1 = L7_1.AsyncShowUI
        L9_1 = UIName2ID
        L9_1 = L9_1.QuestSeasonalTutorial
        L10_1 = nil
        L11_1 = A0_1
        L12_1 = A1_1
        L13_1 = A3_1
        L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
      end
    end
  else
    L4_1 = Facade
    L4_1 = L4_1.UIManager
    L5_1 = L4_1
    L4_1 = L4_1.AsyncShowUI
    L6_1 = UIName2ID
    L6_1 = L6_1.QuestSeasonalTutorial
    L7_1 = nil
    L8_1 = A0_1
    L9_1 = A1_1
    L10_1 = A3_1
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  end
end

-- Original source =?, lines 339-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:GetSeasonQuestTutorialState]
QuestModule.GetSeasonQuestTutorialState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 then
    L2_1 = Server
    L2_1 = L2_1.TipsRecordServer
    L4_1 = L2_1
    L3_1 = L2_1.GetBoolean
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    return L3_1
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 356-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSeasonMainPanel]
QuestModule.OpenSeasonMainPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.AsyncShowUI
  L3_1 = UIName2ID
  L3_1 = L3_1.QuestSeasonMainPanel
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetQuestSeasonMainPanelHandle
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 361-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseSeasonMainPanel]
QuestModule.CloseSeasonMainPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.Quest
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetQuestSeasonMainPanelHandle
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.CloseUIByHandle
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = Module
    L2_1 = L2_1.Quest
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.SetQuestSeasonMainPanelHandle
    L4_1 = nil
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 369-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSeasonListPanel]
QuestModule.OpenSeasonListPanel = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L4_1 = Facade
  L4_1 = L4_1.UIManager
  L5_1 = L4_1
  L4_1 = L4_1.AsyncShowUI
  L6_1 = UIName2ID
  L6_1 = L6_1.QuestSeasonListPanel
  L7_1 = nil
  L8_1 = nil
  L9_1 = A1_1
  L10_1 = A2_1
  L11_1 = A3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L5_1 = Module
  L5_1 = L5_1.Quest
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.SetQuestSeasonListPanelHandle
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 374-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseSeasonListPanel]
QuestModule.CloseSeasonListPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.Quest
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetQuestSeasonListPanelHandle
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.CloseUIByHandle
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = Module
    L2_1 = L2_1.Quest
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.SetQuestSeasonListPanelHandle
    L4_1 = nil
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 382-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenQuestSeasonLinePanel]
QuestModule.OpenQuestSeasonLinePanel = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = TryOpenSOLQuestSeasonLinePanelProcess
  L4_1 = A1_1
  L5_1 = A2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 386-388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenQuestSeasonCollector]
QuestModule.OpenQuestSeasonCollector = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.AsyncShowUI
  L3_1 = UIName2ID
  L3_1 = L3_1.QuestSeasonCollectionPanel
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenQuestSeasonFact]
QuestModule.OpenQuestSeasonFact = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.AsyncShowUI
  L3_1 = UIName2ID
  L3_1 = L3_1.QuestSeasonFactContractPanel
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 397-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSeasonInvestigationEntry]
QuestModule.OpenSeasonInvestigationEntry = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = A0_1
  L1_1 = A0_1._MarkInvestigationEntryClicked
  L1_1(L2_1)
  L1_1 = Server
  L1_1 = L1_1.QuestServer
  L2_1 = L1_1
  L1_1 = L1_1.GetInvestigationBoardData
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetEndingBoardOpenData
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.choice
  if 0 < L3_1 then
    L3_1 = Facade
    L3_1 = L3_1.UIManager
    L4_1 = L3_1
    L3_1 = L3_1.AsyncShowUI
    L5_1 = UIName2ID
    L5_1 = L5_1.QuestSeasonEndingBoard
    L6_1 = nil
    L7_1 = nil
    L8_1 = L2_1
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  else
    L3_1 = Facade
    L3_1 = L3_1.UIManager
    L4_1 = L3_1
    L3_1 = L3_1.AsyncShowUI
    L5_1 = UIName2ID
    L5_1 = L5_1.QuestSeasonInvestigationBoard
    L6_1 = nil
    L7_1 = nil
    L8_1 = L2_1
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 411-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:_MarkInvestigationEntryClicked]
QuestModule.MarkInvestigationEntryClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMap
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.QuestSeasonInvestigationBoardEntryReddot
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L1_1 = {}
  end
  L2_1 = L1_1.boardClicked
  if L2_1 == "1" then
    return
  end
  L1_1.boardClicked = "1"
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L3_1 = L2_1
  L2_1 = L2_1.SetMap
  L4_1 = Server
  L4_1 = L4_1.TipsRecordServer
  L4_1 = L4_1.keys
  L4_1 = L4_1.QuestSeasonInvestigationBoardEntryReddot
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L2_1 = L2_1.Events
  L2_1 = L2_1.evtUpdateQuestReddots
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
end

-- Original source =?, lines 422-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenSeasonFactDetail]
QuestModule.OpenSeasonFactDetail = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = UIName2ID
  L5_1 = L5_1.QuestSeasonFactContractDetail
  L6_1 = nil
  L7_1 = nil
  L8_1 = A1_1
  L9_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 427-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CalCompletedQuestByQuestlineId]
QuestModule.CalCompletedQuestByQuestlineId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.CalCompletedQuestByQuestlineId
  L4_1 = A1_1
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 431-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:IsAllQuestCompletedCurSersonLine]
QuestModule.IsAllQuestCompletedCurSersonLine = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Server
  L1_1 = L1_1.QuestServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentSeasonLine
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.IsAllQuestCompleted
    return L2_1(L3_1)
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 440-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenRebirthChallengeDetail]
QuestModule.OpenRebirthChallengeDetail = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L4_1 = Facade
  L4_1 = L4_1.UIManager
  L5_1 = L4_1
  L4_1 = L4_1.AsyncShowUI
  L6_1 = UIName2ID
  L6_1 = L6_1.QuestRebirthChallengePanel
  L7_1 = nil
  L8_1 = nil
  L9_1 = A1_1
  L10_1 = A2_1
  L11_1 = A3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L5_1 = Module
  L5_1 = L5_1.Quest
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.SetRebirthChanllengeHandle
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 445-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:CloseOpenRebirthChallengeDetail]
QuestModule.CloseOpenRebirthChallengeDetail = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.Quest
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetRebirthChanllengeHandle
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.CloseUIByHandle
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = Module
    L2_1 = L2_1.Quest
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.SetRebirthChanllengeHandle
    L4_1 = nil
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenRebirthPrerequestMain]
QuestModule.OpenRebirthPrerequestMain = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = UIName2ID
  L4_1 = L4_1.QuestRebirthPrerequestMain
  L5_1 = nil
  L6_1 = nil
  L7_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 457-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenRebirthPrerequestDetail]
QuestModule.OpenRebirthPrerequestDetail = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = UIName2ID
  L5_1 = L5_1.QuestRebirthPrerequestDetail
  L6_1 = nil
  L7_1 = nil
  L8_1 = A1_1
  L9_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 461-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenRebirthWeeklyMain]
QuestModule.OpenRebirthWeeklyMain = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = UIName2ID
  L4_1 = L4_1.QuestRebirthWeeklyMain
  L5_1 = nil
  L6_1 = nil
  L7_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 465-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:OpenRebirthChallengeQuestLinePanel]
QuestModule.OpenRebirthChallengeQuestLinePanel = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = TryOpenSOLRebirthLinePanelProcess
  L4_1 = A1_1
  L5_1 = A2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 470-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestModule][string:_OnSettlementEndForCluePop]
QuestModule.OnSettlementEndForCluePop = function(A0_1)
  local L1_1, L2_1
  L1_1 = Server
  L1_1 = L1_1.QuestServer
  L2_1 = L1_1
  L1_1 = L1_1.TryShowInvestigationCluePop
  L1_1(L2_1)
end

return QuestModule
