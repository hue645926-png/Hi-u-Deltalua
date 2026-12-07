-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.QuestLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestLogic = {}

-- Original source =?, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_OnLockedQuestLineOpen]
QuestLogic.OnLockedQuestLineOpen = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.Quest
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.CachingNewlyOpenQuestLine
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 14-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_UpdateQuestTips]
QuestLogic.UpdateQuestTips = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

  function L0_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
    local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
    if A0_2 then
      L8_2 = hasdestroy
      L9_2 = A0_2
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L9_2 = A0_2
        L8_2 = A0_2.UpdateTips
        L10_2 = A1_2
        L11_2 = A2_2
        L12_2 = A3_2
        L13_2 = A4_2
        L14_2 = A5_2
        L15_2 = A6_2
        L16_2 = A7_2
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        L8_2 = _UPVALUE1_
        L9_2 = "_UpdateShowTips, Tip:"
        L10_2 = tostring
        L11_2 = A1_2
        L10_2 = L10_2(L11_2)
        L11_2 = ", "
        L12_2 = A2_2
        L13_2 = ", "
        L14_2 = A3_2
        L15_2 = ", "
        L16_2 = A4_2
        L17_2 = ", "
        L18_2 = A5_2
        L19_2 = ", "
        L20_2 = Module
        L20_2 = L20_2.Quest
        L20_2 = L20_2.Field
        L20_2 = L20_2.questUpdateTipsHandle
        L21_2 = ", "
        L22_2 = Module
        L22_2 = L22_2.Quest
        L22_2 = L22_2.Field
        L22_2 = L22_2.cacheQuestObjUpdateTips
        L22_2 = #L22_2
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
        L9_2 = A0_2
        L8_2 = A0_2.SetVisibility
        L10_2 = ESlateVisibility
        L10_2 = L10_2.SelfHitTestInvisible
        L8_2(L9_2, L10_2)
      end
    end
  end

  L1_1 = Module
  L1_1 = L1_1.Quest
  L1_1 = L1_1.Field
  L1_1 = L1_1.questUpdateTipsHandle
  if L1_1 == nil then
    L1_1 = Module
    L1_1 = L1_1.Quest
    L1_1 = L1_1.Field
    L1_1 = L1_1.cacheQuestObjUpdateTips
    L1_1 = #L1_1
    if 1 <= L1_1 then
      L1_1 = UIName2ID
      L1_1 = L1_1.QuestUpdateTips_PC
      L2_1 = DFHD_LUA
      if L2_1 ~= 1 then
        L2_1 = UIName2ID
        L1_1 = L2_1.QuestUpdateTips
      end
      L2_1 = table
      L2_1 = L2_1.remove
      L3_1 = Module
      L3_1 = L3_1.Quest
      L3_1 = L3_1.Field
      L3_1 = L3_1.cacheQuestObjUpdateTips
      L4_1 = 1
      L2_1 = L2_1(L3_1, L4_1)
      if not L2_1 then
        L3_1 = _UPVALUE1_
        L4_1 = "_UpdateShowTips, tipsData is nil"
        L3_1(L4_1)
        return
      end
      L3_1 = Module
      L3_1 = L3_1.Quest
      L3_1 = L3_1.Field
      L4_1 = Facade
      L4_1 = L4_1.UIManager
      L5_1 = L4_1
      L4_1 = L4_1.AsyncShowUI
      L6_1 = L1_1
      
      function L7_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
        L1_2 = L0_1
        L2_2 = A0_2
        L3_2 = _UPVALUE1_[1]
        L4_2 = _UPVALUE1_[2]
        L5_2 = _UPVALUE1_[3]
        L6_2 = _UPVALUE1_[4]
        L7_2 = _UPVALUE1_[5]
        L8_2 = _UPVALUE1_[6]
        L9_2 = _UPVALUE1_[7]
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
        L1_2 = Module
        L1_2 = L1_2.Quest
        L1_2 = L1_2.Field
        L2_2 = Timer
        L3_2 = L2_2
        L2_2 = L2_2.NewIns
        L4_2 = 5
        L5_2 = 0
        L2_2 = L2_2(L3_2, L4_2, L5_2)
        L1_2.questUpdateTipsTimeHandle = L2_2
        L1_2 = Module
        L1_2 = L1_2.Quest
        L1_2 = L1_2.Field
        L1_2 = L1_2.questUpdateTipsTimeHandle
        L2_2 = L1_2
        L1_2 = L1_2.AddListener
        
        function L3_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
          L0_3 = Module
          L0_3 = L0_3.Quest
          L0_3 = L0_3.Field
          L0_3 = L0_3.cacheQuestObjUpdateTips
          L0_3 = #L0_3
          if 0 < L0_3 then
            L0_3 = Module
            L0_3 = L0_3.Quest
            L0_3 = L0_3.Field
            L0_3 = L0_3.questUpdateTipsHandle
            if L0_3 then
              L0_3 = table
              L0_3 = L0_3.remove
              L1_3 = Module
              L1_3 = L1_3.Quest
              L1_3 = L1_3.Field
              L1_3 = L1_3.cacheQuestObjUpdateTips
              L2_3 = 1
              L0_3 = L0_3(L1_3, L2_3)
              if L0_3 then
                L1_3 = L0_1
                L2_3 = Module
                L2_3 = L2_3.Quest
                L2_3 = L2_3.Field
                L2_3 = L2_3.questUpdateTipsHandle
                L2_3 = L2_3.objIns
                L3_3 = L0_3[1]
                L4_3 = L0_3[2]
                L5_3 = L0_3[3]
                L6_3 = L0_3[4]
                L7_3 = L0_3[5]
                L8_3 = L0_3[6]
                L9_3 = L0_3[7]
                L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
              end
          end
          else
            L0_3 = Module
            L0_3 = L0_3.Quest
            L0_3 = L0_3.Field
            L0_3 = L0_3.cacheQuestUpdateTipsData
            L0_3 = #L0_3
            if 0 < L0_3 then
              L0_3 = Module
              L0_3 = L0_3.Quest
              L0_3 = L0_3.Field
              L0_3 = L0_3.questUpdateTipsHandle
              if L0_3 then
                L0_3 = table
                L0_3 = L0_3.remove
                L1_3 = Module
                L1_3 = L1_3.Quest
                L1_3 = L1_3.Field
                L1_3 = L1_3.cacheQuestUpdateTipsData
                L2_3 = 1
                L0_3 = L0_3(L1_3, L2_3)
                if L0_3 then
                  L1_3 = L0_1
                  L2_3 = Module
                  L2_3 = L2_3.Quest
                  L2_3 = L2_3.Field
                  L2_3 = L2_3.questUpdateTipsHandle
                  L2_3 = L2_3.objIns
                  L3_3 = false
                  L4_3 = L0_3[1]
                  L5_3 = L0_3[2]
                  L6_3 = L0_3[3]
                  L7_3 = L0_3[4]
                  L8_3 = L0_3[5]
                  L9_3 = L0_3[6]
                  L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
                end
            end
            else
              L0_3 = _UPVALUE2_
              L1_3 = "_UpdateShowTips Close"
              L0_3(L1_3)
              L0_3 = Module
              L0_3 = L0_3.Quest
              L0_3 = L0_3.Field
              L0_3 = L0_3.questUpdateTipsTimeHandle
              if L0_3 then
                L0_3 = Module
                L0_3 = L0_3.Quest
                L0_3 = L0_3.Field
                L0_3 = L0_3.questUpdateTipsTimeHandle
                L1_3 = L0_3
                L0_3 = L0_3.Release
                L0_3(L1_3)
                L0_3 = Module
                L0_3 = L0_3.Quest
                L0_3 = L0_3.Field
                L0_3.questUpdateTipsTimeHandle = nil
              end
              L0_3 = Module
              L0_3 = L0_3.Quest
              L0_3 = L0_3.Field
              L0_3 = L0_3.questUpdateTipsHandle
              if L0_3 then
                L0_3 = Facade
                L0_3 = L0_3.UIManager
                L1_3 = L0_3
                L0_3 = L0_3.CloseUIByHandle
                L2_3 = Module
                L2_3 = L2_3.Quest
                L2_3 = L2_3.Field
                L2_3 = L2_3.questUpdateTipsHandle
                L0_3(L1_3, L2_3)
                L0_3 = Module
                L0_3 = L0_3.Quest
                L0_3 = L0_3.Field
                L0_3.questUpdateTipsHandle = nil
              end
            end
          end
        end
        
        L4_2 = self
        L1_2(L2_2, L3_2, L4_2)
        L1_2 = Module
        L1_2 = L1_2.Quest
        L1_2 = L1_2.Field
        L1_2 = L1_2.questUpdateTipsTimeHandle
        L2_2 = L1_2
        L1_2 = L1_2.Start
        L1_2(L2_2)
      end
      
      L4_1 = L4_1(L5_1, L6_1, L7_1)
      L3_1.questUpdateTipsHandle = L4_1
    end
  end
end

-- Original source =?, lines 356-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:AddEventListener]
QuestLogic.AddEventListener = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtCacheLockedQuestLineOpen
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnLockedQuestLineOpen
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateObjectiveState
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._UpdateQuestObjectState
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtQuestObjectiveUpdateTips
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._UpdateQuestObjectState
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateQuestState
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._UpdateQuestState
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateSeasonLevel
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnUnlockQuestChapter
  L0_1(L1_1, L2_1)
  L0_1 = Facade
  L0_1 = L0_1.ProtoManager
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnRelayConnected
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnRelayConnected
  L0_1(L1_1, L2_1)
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtStackUIChanged
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnStackViewChange
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtQuestSeasonChange
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnSeasonChange
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 369-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:RemoveEventListener]
QuestLogic.RemoveEventListener = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtCacheLockedQuestLineOpen
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnLockedQuestLineOpen
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateObjectiveState
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._UpdateQuestObjectState
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtQuestObjectiveUpdateTips
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._UpdateQuestObjectState
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateQuestState
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._UpdateQuestState
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtUpdateSeasonLevel
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnUnlockQuestChapter
  L0_1(L1_1, L2_1)
  L0_1 = Facade
  L0_1 = L0_1.ProtoManager
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnRelayConnected
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnRelayConnected
  L0_1(L1_1, L2_1)
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtStackUIChanged
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnStackViewChange
  L0_1(L1_1, L2_1)
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtQuestSeasonChange
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE1_._OnSeasonChange
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 381-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_OnSeasonChange]
QuestLogic.OnSeasonChange = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.SetBoolean
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.QuestSeasonalTutorial
  L3_1 = false
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.SetBoolean
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.QuestSeasonCollector
  L3_1 = false
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.SetBoolean
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.QuestSeasonFact
  L3_1 = false
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.SetMap
  L2_1 = Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.QuestSeasonGroupReddot
  L3_1 = {}
  L0_1(L1_1, L2_1, L3_1)
end

-- Original source =?, lines 388-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_OnStackViewChange]
QuestLogic.OnStackViewChange = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentStackUIId
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_._IsSeasonStack
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = Module
    L3_1 = L3_1.Quest
    L3_1 = L3_1.Field
    L4_1 = L3_1
    L3_1 = L3_1.GetIsPlayingSeasonMusic
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = Facade
      L3_1 = L3_1.SoundManager
      L4_1 = L3_1
      L3_1 = L3_1.PlayOutgameMusicByName
      L5_1 = "Music_Skyhigh_flames_Normal_Stop"
      L3_1(L4_1, L5_1)
      L3_1 = Facade
      L3_1 = L3_1.SoundManager
      L4_1 = L3_1
      L3_1 = L3_1.PlayOutgameMusicByName
      L5_1 = "Music_Skyhigh_flames_Hard_Stop"
      L3_1(L4_1, L5_1)
      L3_1 = Module
      L3_1 = L3_1.Quest
      L3_1 = L3_1.Field
      L4_1 = L3_1
      L3_1 = L3_1.GetIsShowSeasonOvertime
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L3_1 = Facade
        L3_1 = L3_1.SoundManager
        L4_1 = L3_1
        L3_1 = L3_1.PlayOutgameMusicByName
        L5_1 = "Music_Skyhigh_flames_Hard_Start"
        L3_1(L4_1, L5_1)
      else
        L3_1 = Facade
        L3_1 = L3_1.SoundManager
        L4_1 = L3_1
        L3_1 = L3_1.PlayOutgameMusicByName
        L5_1 = "Music_Skyhigh_flames_Normal_Start"
        L3_1(L4_1, L5_1)
      end
      L3_1 = Module
      L3_1 = L3_1.Quest
      L3_1 = L3_1.Field
      L4_1 = L3_1
      L3_1 = L3_1.SetIsPlayingSeasonMusic
      L5_1 = true
      L3_1(L4_1, L5_1)
    end
  else
    L3_1 = _UPVALUE1_._IsRebirthStack
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = Module
      L3_1 = L3_1.Quest
      L3_1 = L3_1.Field
      L4_1 = L3_1
      L3_1 = L3_1.GetIsPlayingRebirthMusic
      L3_1 = L3_1(L4_1)
      if not L3_1 then
        L3_1 = Facade
        L3_1 = L3_1.SoundManager
        L4_1 = L3_1
        L3_1 = L3_1.PlayOutgameMusicByName
        L5_1 = "Music_Lobby_Said_PassOut"
        L3_1(L4_1, L5_1)
        L3_1 = Server
        L3_1 = L3_1.RebornGrowthLineServer
        L4_1 = L3_1
        L3_1 = L3_1.FetchRebornQuestLine
        L3_1 = L3_1(L4_1)
        if L3_1 then
          L4_1 = L3_1.rebirthLineId
          L5_1 = Server
          L5_1 = L5_1.QuestServer
          L6_1 = L5_1
          L5_1 = L5_1.IsBonusBgmUnlockedByRebirthlineId
          L7_1 = L4_1
          L5_1 = L5_1(L6_1, L7_1)
          if L5_1 then
            L5_1 = Facade
            L5_1 = L5_1.SoundManager
            L6_1 = L5_1
            L5_1 = L5_1.PlayOutgameMusicByName
            L7_1 = "Music_Lobby_Said_Pass2"
            L5_1(L6_1, L7_1)
          else
            L5_1 = Facade
            L5_1 = L5_1.SoundManager
            L6_1 = L5_1
            L5_1 = L5_1.PlayOutgameMusicByName
            L7_1 = "Music_Lobby_Said_Pass1"
            L5_1(L6_1, L7_1)
          end
          L5_1 = Module
          L5_1 = L5_1.Quest
          L5_1 = L5_1.Field
          L6_1 = L5_1
          L5_1 = L5_1.SetIsPlayingRebirthMusic
          L7_1 = true
          L5_1(L6_1, L7_1)
        end
      end
    else
      L3_1 = UIName2ID
      L3_1 = L3_1.QuestLinePanel
      if L2_1 == L3_1 then
      else
        L3_1 = Facade
        L3_1 = L3_1.SoundManager
        L4_1 = L3_1
        L3_1 = L3_1.PlayOutgameMusicByName
        L5_1 = "Music_Lobby_Said_PassOut"
        L3_1(L4_1, L5_1)
        L3_1 = Module
        L3_1 = L3_1.Quest
        L3_1 = L3_1.Field
        L4_1 = L3_1
        L3_1 = L3_1.SetIsPlayingRebirthMusic
        L5_1 = false
        L3_1(L4_1, L5_1)
        L3_1 = Facade
        L3_1 = L3_1.SoundManager
        L4_1 = L3_1
        L3_1 = L3_1.PlayOutgameMusicByName
        L5_1 = "Music_Skyhigh_flames_Normal_Stop"
        L3_1(L4_1, L5_1)
        L3_1 = Facade
        L3_1 = L3_1.SoundManager
        L4_1 = L3_1
        L3_1 = L3_1.PlayOutgameMusicByName
        L5_1 = "Music_Skyhigh_flames_Hard_Stop"
        L3_1(L4_1, L5_1)
        L3_1 = Module
        L3_1 = L3_1.Quest
        L3_1 = L3_1.Field
        L4_1 = L3_1
        L3_1 = L3_1.SetIsPlayingSeasonMusic
        L5_1 = false
        L3_1(L4_1, L5_1)
      end
    end
  end
end

-- Original source =?, lines 429-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_IsSeasonStack]
QuestLogic.IsSeasonStack = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Config
  L2_1 = L2_1.QuestSeasonUIID
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    if A0_1 == L5_1 then
      L6_1 = true
      return L6_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 438-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_IsRebirthStack]
QuestLogic.IsRebirthStack = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = pairs
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Config
  L2_1 = L2_1.QuestRebirthUIID
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    if A0_1 == L5_1 then
      L6_1 = true
      return L6_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 447-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_OnRelayConnected]
QuestLogic.OnRelayConnected = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "QuestLogic._OnRelayConnected PullRoomInfoList"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.QuestServer
  L1_1 = L0_1
  L0_1 = L0_1.GetAllQuest
  L0_1(L1_1)
end

-- Original source =?, lines 452-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_OnUnlockQuestChapter]
QuestLogic.OnUnlockQuestChapter = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.ModuleUnlock
  L1_1 = L0_1
  L0_1 = L0_1.NotifyUnlockStateChanged
  L0_1(L1_1)
end

-- Original source =?, lines 457-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:DoAcceptQuest]
QuestLogic.DoAcceptQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = nil
  L2_1 = A0_1.acceptDiaIogId
  if L2_1 ~= "" then
    function L2_1(A0_2)
      local L1_2, L2_2, L3_2
      
      L1_2 = Module
      L1_2 = L1_2.StoryDialog
      L2_2 = L1_2
      L1_2 = L1_2.OpenStoryDialogPanel
      L3_2 = A0_2.acceptDiaIogId
      L1_2(L2_2, L3_2)
    end
    
    L1_1 = L2_1
  end
  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.AcceptQuest
  L4_1 = A0_1.id
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 467-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:DoFactAcceptQuest]
QuestLogic.DoFactAcceptQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = nil
  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.QuestFateContractAcceptReq
  L4_1 = A0_1
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 472-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:DoBossAcceptQuest]
QuestLogic.DoBossAcceptQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = nil
  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.QuestBossAcceptReq
  L4_1 = A0_1.id
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 478-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:DoGiveUpQuest]
QuestLogic.DoGiveUpQuest = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Server
  L1_1 = L1_1.QuestServer
  L2_1 = L1_1
  L1_1 = L1_1.GiveUpQuset
  L3_1 = A0_1.id
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 484-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:DoGetQuestRewards]
QuestLogic.DoGetQuestRewards = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2, A1_2, A2_2, A3_2)
    local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      L0_3 = A0_1
      L1_3 = L0_3
      L0_3 = L0_3.GetRewardList
      L0_3 = L0_3(L1_3)
      L1_3 = {}
      L2_3 = pairs
      L3_3 = L0_3
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = L6_3.id
        L8_3 = ECurrencyItemId
        L8_3 = L8_3.UnBindBankNote
        if L7_3 ~= L8_3 then
          L7_3 = table
          L7_3 = L7_3.insert
          L8_3 = L1_3
          L9_3 = L6_3
          L7_3(L8_3, L9_3)
        end
      end
      L2_3 = pairs
      L3_3 = _UPVALUE2_.currency_changes
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = L6_3.delta
        if L7_3 then
          L7_3 = L6_3.currency_id
          L8_3 = ECurrencyItemId
          L8_3 = L8_3.UnBindBankNote
          if L7_3 == L8_3 then
            L7_3 = table
            L7_3 = L7_3.insert
            L8_3 = L1_3
            L9_3 = ItemBase
            L10_3 = L9_3
            L9_3 = L9_3.NewIns
            L11_3 = L6_3.currency_id
            L12_3 = L6_3.delta
            L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3, L11_3, L12_3)
            L7_3(L8_3, L9_3, L10_3, L11_3, L12_3)
            L7_3 = #L1_3
            L7_3 = L1_3[L7_3]
            L8_3 = L6_3.src_id
            L7_3.src_id = L8_3
          end
        end
      end
      L2_3 = Module
      L2_3 = L2_3.Reward
      L3_3 = L2_3
      L2_3 = L2_3.OpenRewardPanel
      L4_3 = A0_1.bCgQuest
      if L4_3 then
        L4_3 = Module
        L4_3 = L4_3.Quest
        L4_3 = L4_3.Config
        L4_3 = L4_3.Loc
        L4_3 = L4_3.WatchFinish
        if L4_3 then
          goto lbl_66
        end
      end
      L4_3 = Module
      L4_3 = L4_3.Quest
      L4_3 = L4_3.Config
      L4_3 = L4_3.Loc
      L4_3 = L4_3.questFinish
      ::lbl_66::
      L5_3 = nil
      L6_3 = L1_3
      L2_3(L3_3, L4_3, L5_3, L6_3)
      L2_3 = A0_2
      if not L2_3 then
        L2_3 = _UPVALUE4_
        if not L2_3 then
          L2_3 = _UPVALUE5_
          if not L2_3 then
            goto lbl_88
          end
        end
      end
      L2_3 = Module
      L2_3 = L2_3.CommonTips
      L3_3 = L2_3
      L2_3 = L2_3.ShowSimpleTip
      L4_3 = Module
      L4_3 = L4_3.Quest
      L4_3 = L4_3.Config
      L4_3 = L4_3.Loc
      L4_3 = L4_3.questGeneralFullToMail
      L5_3 = 2
      L2_3(L3_3, L4_3, L5_3)
      ::lbl_88::
    end
    
    L5_2 = A0_1.rewardDialogId
    if L5_2 ~= "" then
      L5_2 = Module
      L5_2 = L5_2.StoryDialog
      L6_2 = L5_2
      L5_2 = L5_2.OpenStoryDialogPanel
      L7_2 = A0_1.rewardDialogId
      L8_2 = L4_2
      L5_2(L6_2, L7_2, L8_2)
    else
      L5_2 = Server
      L5_2 = L5_2.QuestServer
      L5_2 = L5_2._questFactData
      if L5_2 then
        L5_2 = Server
        L5_2 = L5_2.QuestServer
        L5_2 = L5_2._questFactData
        L6_2 = L5_2
        L5_2 = L5_2.GetFactQuestIDByQuestID
        L7_2 = A0_1.id
        L5_2 = L5_2(L6_2, L7_2)
        if 0 < L5_2 then
          L5_2 = Facade
          L5_2 = L5_2.SoundManager
          L6_2 = L5_2
          L5_2 = L5_2.PlayUIAudioEvent
          L7_2 = DFMAudioRes
          L7_2 = L7_2.UI_SeasonMission_Destiny_Contract_Complete
          L5_2(L6_2, L7_2)
          L5_2 = Module
          L5_2 = L5_2.CommonWidget
          L6_2 = L5_2
          L5_2 = L5_2.ShowFullScreenVideoView
          L7_2 = "SeasonQuest_QuestDone"
          L8_2 = false
          L9_2 = false
          L10_2 = L4_2
          L11_2 = nil
          L12_2 = 1
          L13_2 = 0
          L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      end
      else
        L5_2 = L4_2
        L5_2()
      end
    end
  end

  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.GetQuestRewards
  L4_1 = A0_1.id
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 536-668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:Get3ItemSubmitInfos]
QuestLogic.Get3ItemSubmitInfos = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = {}
  L4_1 = Facade
  L4_1 = L4_1.TableManager
  L5_1 = L4_1
  L4_1 = L4_1.GetTable
  L6_1 = "GameItem"
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = ipairs
  L7_1 = A0_1
  L6_1 = A0_1.GetSubmitObjectives
  L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1 = L6_1(L7_1)
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = tonumber
    L11_1 = L9_1.param2
    L10_1 = L10_1(L11_1)
    if not L10_1 then
      L10_1 = -1
    end
    L11_1 = nil
    L12_1 = {}
    
    function L13_1(A0_2)
      local L1_2, L2_2, L3_2
      L1_2 = _UPVALUE0_.complexPropRequirment
      L1_2 = L1_2.itemType
      if L1_2 then
        L1_2 = _UPVALUE0_.complexPropRequirment
        L1_2 = L1_2.itemType
        L2_2 = A0_2.itemSubTagID
        if L1_2 ~= L2_2 then
          L1_2 = false
          return L1_2
        end
      end
      L1_2 = _UPVALUE0_.complexPropRequirment
      L1_2 = L1_2.bIsMoreThanQuality
      if L1_2 then
        L1_2 = _UPVALUE0_.complexPropRequirment
        L1_2 = L1_2.itemQuality
        L2_2 = A0_2.quality
        if L1_2 > L2_2 then
          L1_2 = false
          return L1_2
        end
      end
      L1_2 = _UPVALUE0_.complexPropRequirment
      L1_2 = L1_2.bIsMoreThanPrice
      if L1_2 then
        L1_2 = _UPVALUE0_.complexPropRequirment
        L1_2 = L1_2.itemPrice
        L3_2 = A0_2
        L2_2 = A0_2.GetTotalSellPrice
        L2_2 = L2_2(L3_2)
        if L1_2 > L2_2 then
          L1_2 = false
          return L1_2
        end
      end
      L1_2 = true
      return L1_2
    end
    
    function L14_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
      L1_2 = {}
      L2_2 = {}
      L3_2 = #A0_2
      if L3_2 == 0 then
        L3_2 = {}
        return L3_2
      end
      L3_2 = 1
      L4_2 = #A0_2
      L5_2 = 1
      for L6_2 = L3_2, L4_2, L5_2 do
        L7_2 = A0_2[L6_2]
        L8_2 = L7_2
        L7_2 = L7_2.GetFeature
        L7_2 = L7_2(L8_2)
        L9_2 = L7_2
        L8_2 = L7_2.GetFeatureType
        L8_2 = L8_2(L9_2)
        L9_2 = EFeatureType
        L9_2 = L9_2.Weapon
        if L8_2 ~= L9_2 then
          L9_2 = L7_2.maxDurability
          if not L9_2 then
            goto lbl_41
          end
          L9_2 = L7_2.maxDurability
          if not (0 < L9_2) then
            goto lbl_41
          end
        end
        L9_2 = _UPVALUE1_
        if L9_2 ~= -1 then
          L9_2 = _UPVALUE1_
          L10_2 = A0_2[L6_2]
          L10_2 = L10_2.bindType
          if L9_2 ~= L10_2 then
            goto lbl_57
          end
        end
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = A0_2[L6_2]
        L9_2(L10_2, L11_2)
        goto lbl_57
        ::lbl_41::
        L9_2 = nil
        L10_2 = A0_2[L6_2]
        L10_2 = L10_2.id
        L11_2 = "-"
        L12_2 = A0_2[L6_2]
        L12_2 = L12_2.bindType
        L9_2 = L10_2 .. L11_2 .. L12_2
        L10_2 = L2_2[L9_2]
        if not L10_2 then
          L2_2[L9_2] = true
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L1_2
          L12_2 = A0_2[L6_2]
          L10_2(L11_2, L12_2)
        end
        ::lbl_57::
      end
      return L1_2
    end
    
    L15_1 = L9_1.bIsComplexPropObjective
    if not L15_1 then
      L15_1 = tonumber
      L16_1 = L9_1.param1
      L15_1 = L15_1(L16_1)
      if not L15_1 then
        L15_1 = tonumber
        L16_1 = L9_1.listParam
        L16_1 = L16_1[1]
        L15_1 = L15_1(L16_1)
      end
      L16_1 = ItemBase
      L17_1 = L16_1
      L16_1 = L16_1.New
      L18_1 = L15_1
      L19_1 = 1
      L16_1 = L16_1(L17_1, L18_1, L19_1)
      L11_1 = L16_1
      L11_1.bindType = L10_1
      L17_1 = L11_1
      L16_1 = L11_1.GetFeature
      L18_1 = EFeatureType
      L18_1 = L18_1.Weapon
      L16_1 = L16_1(L17_1, L18_1)
      if L16_1 then
        L18_1 = L16_1
        L17_1 = L16_1.IsWeapon
        L17_1 = L17_1(L18_1)
        if L17_1 then
          L17_1 = _UPVALUE1_.GetPresetPreviewGunFromRecId
          L18_1 = L15_1
          L19_1 = L9_1.listParam
          L17_1 = L17_1(L18_1, L19_1)
          if L17_1 then
            L19_1 = L11_1
            L18_1 = L11_1.SetRawDescObj
            L21_1 = L17_1
            L20_1 = L17_1.GetModularDesc
            L20_1, L21_1 = L20_1(L21_1)
            L18_1(L19_1, L20_1, L21_1)
            L19_1 = L11_1
            L18_1 = L11_1.SetRawPropInfo
            L21_1 = L17_1
            L20_1 = L17_1.GetPropInfo
            L20_1, L21_1 = L20_1(L21_1)
            L18_1(L19_1, L20_1, L21_1)
          end
        end
      end
      L17_1 = L9_1.bIsFinsih
      if not L17_1 then
        L17_1 = L14_1
        L18_1 = Server
        L18_1 = L18_1.InventoryServer
        L19_1 = L18_1
        L18_1 = L18_1.GetItemsById
        L20_1 = L15_1
        L18_1, L19_1, L20_1, L21_1 = L18_1(L19_1, L20_1)
        L17_1 = L17_1(L18_1, L19_1, L20_1, L21_1)
        L12_1 = L17_1
        L17_1 = #L12_1
        if L17_1 == 0 then
          if L16_1 then
            L18_1 = L16_1
            L17_1 = L16_1.IsWeapon
            L17_1 = L17_1(L18_1)
          end
          if not L17_1 then
            L17_1 = table
            L17_1 = L17_1.insert
            L18_1 = L3_1
            L19_1 = L11_1
            L17_1(L18_1, L19_1)
          end
        end
      end
    else
      L15_1 = L9_1.bIsFinsih
      if not L15_1 then
        L15_1 = L14_1
        L16_1 = Server
        L16_1 = L16_1.InventoryServer
        L17_1 = L16_1
        L16_1 = L16_1.GetItemsByCondition
        L18_1 = L13_1
        L16_1, L17_1, L18_1, L19_1, L20_1, L21_1 = L16_1(L17_1, L18_1)
        L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
        L12_1 = L15_1
      end
    end
    L15_1 = table
    L15_1 = L15_1.insert
    L16_1 = L2_1
    L17_1 = {}
    L18_1 = L9_1.id
    L17_1.submitObjId = L18_1
    L18_1 = L9_1.num
    L17_1.numSubmited = L18_1
    L18_1 = L9_1.numNeeded
    L17_1.numNeeded = L18_1
    L17_1.submitItemStruct = L11_1
    L17_1.bindType = L10_1
    L15_1(L16_1, L17_1)
    L15_1 = L9_1.bIsFinsih
    if not L15_1 then
      L15_1 = ipairs
      L16_1 = L12_1
      L15_1, L16_1, L17_1 = L15_1(L16_1)
      for L18_1, L19_1 in L15_1, L16_1, L17_1 do
        L20_1 = {}
        L20_1.itemStruct = L19_1
        L21_1 = L9_1.id
        L20_1.matchSubmitObjId = L21_1
        L1_1[L19_1] = L20_1
      end
    end
  end
  L5_1 = L1_1
  L6_1 = L2_1
  L7_1 = L3_1
  return L5_1, L6_1, L7_1
end

-- Original source =?, lines 671-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:ProcessItemSubmit]
QuestLogic.ProcessItemSubmit = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L5_1 = SafeCallBack

  function L6_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = Server
    L0_2 = L0_2.QuestServer
    L1_2 = L0_2
    L0_2 = L0_2.SubmitItems
    L2_2 = Module
    L2_2 = L2_2.Quest
    L2_2 = L2_2.Field
    L2_2 = L2_2.submitQuestId
    L3_2 = _UPVALUE1_.submitObjId
    L4_2 = A0_1
    L0_2(L1_2, L2_2, L3_2, L4_2)
  end

  L7_1 = nil
  L5_1 = L5_1(L6_1, L7_1)
  if not A4_1 then
    L6_1 = Module
    L6_1 = L6_1.Quest
    L6_1 = L6_1.Config
    L6_1 = L6_1.Loc
    L6_1 = L6_1.SubmitConfirm
    L7_1 = false
    L8_1 = ipairs
    L9_1 = A0_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = L12_1.bindType
      if L13_1 == 1 then
        L7_1 = true
      end
    end
    L8_1 = A1_1.bindType
    if L8_1 == -1 and L7_1 then
      L8_1 = Module
      L8_1 = L8_1.Quest
      L8_1 = L8_1.Config
      L8_1 = L8_1.Loc
      L6_1 = L8_1.SubmitConfirmBindTypeTip
    end
    L8_1 = Module
    L8_1 = L8_1.CommonTips
    L9_1 = L8_1
    L8_1 = L8_1.ShowConfirmWindow
    L10_1 = string
    L10_1 = L10_1.format
    L11_1 = L6_1
    L12_1 = A2_1
    L13_1 = A3_1
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L11_1 = L5_1
    return L8_1(L9_1, L10_1, L11_1)
  else
    L6_1 = Module
    L6_1 = L6_1.CommonTips
    L7_1 = L6_1
    L6_1 = L6_1.ShowConfirmWindow
    L8_1 = string
    L8_1 = L8_1.format
    L9_1 = Module
    L9_1 = L9_1.Quest
    L9_1 = L9_1.Config
    L9_1 = L9_1.Loc
    L9_1 = L9_1.SubmitEquippedConfirm
    L10_1 = A2_1
    L8_1 = L8_1(L9_1, L10_1)
    L9_1 = L5_1
    return L6_1(L7_1, L8_1, L9_1)
  end
end

-- Original source =?, lines 711-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:TryOpenSOLQuestLinePanelProcess]
QuestLogic.TryOpenSOLQuestLinePanelProcess = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Config
  L2_1 = L2_1.EQuestlinePanelType
  if A0_1 then
    L4_1 = A0_1
    L3_1 = A0_1.IsLineOpend
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = Facade
      L3_1 = L3_1.UIManager
      L4_1 = L3_1
      L3_1 = L3_1.AsyncShowUI
      L5_1 = UIName2ID
      L5_1 = L5_1.QuestLinePanel
      L6_1 = nil
      L7_1 = nil
      L8_1 = A0_1
      L9_1 = A1_1
      L10_1 = L2_1.Main
      return L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  end
  else
    L3_1 = Module
    L3_1 = L3_1.CommonTips
    L4_1 = L3_1
    L3_1 = L3_1.ShowSimpleTip
    L5_1 = Module
    L5_1 = L5_1.Quest
    L5_1 = L5_1.Config
    L5_1 = L5_1.Loc
    L5_1 = L5_1.questLineLocked
    L3_1(L4_1, L5_1)
    L3_1 = nil
    return L3_1
  end
end

-- Original source =?, lines 721-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:TryOpenSOLQuestSeasonLinePanelProcess]
QuestLogic.TryOpenSOLQuestSeasonLinePanelProcess = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Config
  L2_1 = L2_1.EQuestlinePanelType
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = UIName2ID
  L5_1 = L5_1.QuestLinePanel
  L6_1 = nil
  L7_1 = nil
  L8_1 = A0_1
  L9_1 = A1_1
  L10_1 = L2_1.Season
  return L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 726-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:TryOpenSOLRebirthLinePanelProcess]
QuestLogic.TryOpenSOLRebirthLinePanelProcess = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Config
  L2_1 = L2_1.EQuestlinePanelType
  L3_1 = Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = UIName2ID
  L5_1 = L5_1.QuestLinePanel
  L6_1 = nil
  L7_1 = nil
  L8_1 = A0_1
  L9_1 = A1_1
  L10_1 = L2_1.Rebirth
  return L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 731-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:QuestLineCreateEndToJump]
QuestLogic.QuestLineCreateEndToJump = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.Quest
  L0_1 = L0_1.Field
  L0_1 = L0_1.jumpToQuestInfo
  if L0_1 then
    L0_1 = Module
    L0_1 = L0_1.Quest
    L0_1 = L0_1.Field
    L1_1 = L0_1
    L0_1 = L0_1.GetCurQuestLineItemPos
    L2_1 = Module
    L2_1 = L2_1.Quest
    L2_1 = L2_1.Field
    L2_1 = L2_1.jumpToQuestInfo
    L2_1 = L2_1.id
    L0_1 = L0_1(L1_1, L2_1)
    if L0_1 then
      L1_1 = Module
      L1_1 = L1_1.Quest
      L1_1 = L1_1.Field
      L1_1 = L1_1.jumpToQuestInfo
      L1_1 = L1_1.state
      L2_1 = QuestState
      L2_1 = L2_1.Locked
      if L1_1 >= L2_1 then
        L1_1 = Module
        L1_1 = L1_1.Quest
        L1_1 = L1_1.Config
        L1_1 = L1_1.evtJumpToQuestLineItem
        L2_1 = L1_1
        L1_1 = L1_1.Invoke
        L3_1 = L0_1
        L1_1(L2_1, L3_1)
        L1_1 = Module
        L1_1 = L1_1.Quest
        L1_1 = L1_1.Field
        L1_1.jumpToQuestInfo = nil
      end
    end
  end
end

-- Original source =?, lines 743-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:GetCollectorItemSubmitInfos]
QuestLogic.GetCollectorItemSubmitInfos = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = ipairs
  L4_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.itemId
    L9_1 = ItemBase
    L10_1 = L9_1
    L9_1 = L9_1.New
    L11_1 = L8_1
    L12_1 = L7_1.num
    L9_1 = L9_1(L10_1, L11_1, L12_1)
    
    function L10_1(A0_2)
      local L1_2, L2_2
      L1_2 = A0_2.id
      L2_2 = _UPVALUE0_
      L1_2 = L1_2 == L2_2
      return L1_2
    end
    
    L11_1 = Server
    L11_1 = L11_1.InventoryServer
    L12_1 = L11_1
    L11_1 = L11_1.GetItemsByCondition
    L13_1 = L10_1
    L11_1 = L11_1(L12_1, L13_1)
    L12_1 = table
    L12_1 = L12_1.insert
    L13_1 = L2_1
    L14_1 = {}
    L15_1 = L7_1.itemId
    L14_1.submitObjId = L15_1
    L15_1 = L7_1.num
    L14_1.numNeeded = L15_1
    L14_1.submitItemStruct = L9_1
    L12_1(L13_1, L14_1)
    L12_1 = ipairs
    L13_1 = L11_1
    L12_1, L13_1, L14_1 = L12_1(L13_1)
    for L15_1, L16_1 in L12_1, L13_1, L14_1 do
      L17_1 = {}
      L17_1.itemStruct = L16_1
      L1_1[L16_1] = L17_1
    end
  end
  L3_1 = L1_1
  L4_1 = L2_1
  return L3_1, L4_1
end

-- Original source =?, lines 770-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:IsCanSubmitCollector]
QuestLogic.IsCanSubmitCollector = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = true
  L2_1 = ipairs
  L3_1 = A0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.itemId
    
    function L8_1(A0_2)
      local L1_2, L2_2
      L1_2 = A0_2.id
      L2_2 = _UPVALUE0_.itemId
      L1_2 = L1_2 == L2_2
      return L1_2
    end
    
    L9_1 = Server
    L9_1 = L9_1.InventoryServer
    L10_1 = L9_1
    L9_1 = L9_1.GetItemsByCondition
    L11_1 = L8_1
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = #L9_1
    L11_1 = L6_1.num
    if L10_1 < L11_1 then
      L1_1 = false
      break
    end
  end
  return L1_1
end

-- Original source =?, lines 787-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:DoGetSeasonCollectorRewards]
QuestLogic.DoGetSeasonCollectorRewards = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
    L3_2 = {}
    L4_2 = Facade
    L4_2 = L4_2.TableManager
    L5_2 = L4_2
    L4_2 = L4_2.GetRowByKey
    L6_2 = "CollectorRewards"
    L7_2 = tostring
    L8_2 = A0_1
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L5_2 = ipairs
    L6_2 = L4_2.RewardIdArr
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = _UPVALUE2_._GenerateRewardItem
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
    L5_2 = {}
    L6_2 = pairs
    L7_2 = L3_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.id
      L12_2 = ECurrencyItemId
      L12_2 = L12_2.UnBindBankNote
      if L11_2 ~= L12_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L5_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
    L6_2 = pairs
    L7_2 = A2_2.currency_changes
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.delta
      if L11_2 then
        L11_2 = L10_2.currency_id
        L12_2 = ECurrencyItemId
        L12_2 = L12_2.UnBindBankNote
        if L11_2 == L12_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L5_2
          L13_2 = ItemBase
          L14_2 = L13_2
          L13_2 = L13_2.NewIns
          L15_2 = L10_2.currency_id
          L16_2 = L10_2.delta
          L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2, L16_2)
          L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
          L11_2 = #L5_2
          L11_2 = L5_2[L11_2]
          L12_2 = L10_2.src_id
          L11_2.src_id = L12_2
        end
      end
    end
    L6_2 = Module
    L6_2 = L6_2.Reward
    L7_2 = L6_2
    L6_2 = L6_2.OpenRewardPanel
    L8_2 = Module
    L8_2 = L8_2.Quest
    L8_2 = L8_2.Config
    L8_2 = L8_2.Loc
    L8_2 = L8_2.questFinish
    L9_2 = nil
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    if A0_2 and A1_2 then
      L6_2 = Module
      L6_2 = L6_2.CommonTips
      L7_2 = L6_2
      L6_2 = L6_2.ShowSimpleTip
      L8_2 = Module
      L8_2 = L8_2.Quest
      L8_2 = L8_2.Config
      L8_2 = L8_2.Loc
      L8_2 = L8_2.questRewardCurrencyBothFullToMail
      L9_2 = 2
      L6_2(L7_2, L8_2, L9_2)
    elseif A0_2 then
      L6_2 = Module
      L6_2 = L6_2.CommonTips
      L7_2 = L6_2
      L6_2 = L6_2.ShowSimpleTip
      L8_2 = Module
      L8_2 = L8_2.Quest
      L8_2 = L8_2.Config
      L8_2 = L8_2.Loc
      L8_2 = L8_2.questRewardFullToMail
      L9_2 = 2
      L6_2(L7_2, L8_2, L9_2)
    else
      if A1_2 then
        L6_2 = Module
        L6_2 = L6_2.CommonTips
        L7_2 = L6_2
        L6_2 = L6_2.ShowSimpleTip
        L8_2 = Module
        L8_2 = L8_2.Quest
        L8_2 = L8_2.Config
        L8_2 = L8_2.Loc
        L8_2 = L8_2.questCurrencyFullToMail
        L9_2 = 2
        L6_2(L7_2, L8_2, L9_2)
      else
      end
    end
  end

  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.CollectorTaskRewardsReq
  L4_1 = A0_1
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 829-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:_GenerateRewardItem]
QuestLogic.GenerateRewardItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetRowByKey
  L3_1 = "QuestRewards"
  L4_1 = tostring
  L5_1 = A0_1
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L4_1(L5_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L2_1 = {}
  L3_1 = L1_1.ItemID
  L2_1.id = L3_1
  L3_1 = L1_1.Type
  L2_1.type = L3_1
  L3_1 = L1_1.Number
  L2_1.num = L3_1
  L3_1 = L1_1.bindType
  L2_1.bindType = L3_1
  L3_1 = L1_1.ImportantReward
  L2_1.important = L3_1
  L3_1 = ItemBase
  L4_1 = L3_1
  L3_1 = L3_1.New
  L5_1 = L2_1.id
  L6_1 = L2_1.num
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = _UPVALUE1_.GetMainTypeById
  L5_1 = L2_1.id
  L4_1 = L4_1(L5_1)
  L5_1 = EItemType
  L5_1 = L5_1.Weapon
  if L4_1 == L5_1 then
    L4_1 = _UPVALUE2_.PresetRow_to_Desc
    L5_1 = L3_1.id
    L4_1 = L4_1(L5_1)
    L6_1 = L3_1
    L5_1 = L3_1.SetRawDescObj
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
    L5_1 = _UPVALUE2_.Desc_To_PropInfo
    L6_1 = L4_1
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L6_1 = L2_1.bindType
      L5_1.bind_type = L6_1
    end
    L6_1 = L5_1.components
    
    function L7_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
      L1_2 = A0_2.prop_data
      if L1_2 then
        L1_2 = A0_2.prop_data
        L2_2 = _UPVALUE0_.bindType
        L1_2.bind_type = L2_2
        L1_2 = ipairs
        L2_2 = A0_2.prop_data
        L2_2 = L2_2.components
        L1_2, L2_2, L3_2 = L1_2(L2_2)
        for L4_2, L5_2 in L1_2, L2_2, L3_2 do
          L6_2 = _UPVALUE2_
          L7_2 = L5_2
          L6_2(L7_2)
        end
      end
    end
    
    L8_1 = ipairs
    L9_1 = L6_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = L7_1
      L14_1 = L12_1
      L13_1(L14_1)
    end
    L9_1 = L3_1
    L8_1 = L3_1.SetRawPropInfo
    L10_1 = L5_1
    L8_1(L9_1, L10_1)
  end
  L4_1 = L2_1.type
  L5_1 = QuestRewardType
  L5_1 = L5_1.RewardProp
  if L4_1 == L5_1 then
    L5_1 = L3_1
    L4_1 = L3_1.ForceSetBindType
    L6_1 = L2_1.bindType
    L4_1(L5_1, L6_1)
  end
  return L3_1
end

-- Original source =?, lines 871-919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:GetMapQuestListByQuestline]
QuestLogic.GetMapQuestListByQuestline = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = Server
  L1_1 = L1_1.QuestServer
  L2_1 = L1_1
  L1_1 = L1_1.GetAllQuestsByQuestLine
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = {}
  L3_1 = {}
  L4_1 = {}
  L5_1 = ipairs
  L6_1 = L1_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.state
    L11_1 = QuestState
    L11_1 = L11_1.Locked
    if L10_1 ~= L11_1 then
      L10_1 = L9_1.mapId
      L10_1 = #L10_1
      if L10_1 < 1 then
        L10_1 = table
        L10_1 = L10_1.insert
        L11_1 = L4_1
        L12_1 = L9_1
        L10_1(L11_1, L12_1)
      else
        L10_1 = _UPVALUE1_.GetWorldEntranceIdByQuest
        L11_1 = L9_1
        L10_1 = L10_1(L11_1)
        if L10_1 == -1 then
          L11_1 = table
          L11_1 = L11_1.insert
          L12_1 = L4_1
          L13_1 = L9_1
          L11_1(L12_1, L13_1)
        else
          L11_1 = L3_1[L10_1]
          if L11_1 == nil then
            L11_1 = {}
            L12_1 = L9_1
            L11_1[1] = L12_1
            L3_1[L10_1] = L11_1
            L11_1 = table
            L11_1 = L11_1.insert
            L12_1 = L2_1
            L13_1 = L10_1
            L11_1(L12_1, L13_1)
          else
            L11_1 = table
            L11_1 = L11_1.insert
            L12_1 = L3_1[L10_1]
            L13_1 = L9_1
            L11_1(L12_1, L13_1)
          end
        end
      end
    end
  end
  L5_1 = table
  L5_1 = L5_1.sort
  L6_1 = L2_1

  function L7_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = Server
    L2_2 = L2_2.GameModeServer
    L3_2 = L2_2
    L2_2 = L2_2.GetTargetPointUnlockLevelWithoutLockReason
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = Server
    L3_2 = L3_2.GameModeServer
    L4_2 = L3_2
    L3_2 = L3_2.GetTargetPointUnlockLevelWithoutLockReason
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L2_2 < L3_2
    return L4_2
  end

  L5_1(L6_1, L7_1)
  L5_1 = #L4_1
  if 0 < L5_1 then
    L5_1 = table
    L5_1 = L5_1.insert
    L6_1 = L2_1
    L7_1 = -1
    L5_1(L6_1, L7_1)
    L3_1[-1] = L4_1
  end
  L5_1 = pairs
  L6_1 = L3_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE1_.SortQuestList
    L11_1 = L9_1
    L12_1 = 0
    L10_1 = L10_1(L11_1, L12_1)
    L3_1[L8_1] = L10_1
  end
  L5_1 = L2_1
  L6_1 = L3_1
  return L5_1, L6_1
end

-- Original source =?, lines 921-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:GetPointIdByQuest]
QuestLogic.GetPointIdByQuest = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.mapId
  L1_1 = #L1_1
  if L1_1 < 1 then
    L1_1 = -1
    return L1_1
  else
    L1_1 = GetWorldEntranceIdByQuest
    L2_1 = A0_1
    L1_1 = L1_1(L2_1)
    return L1_1
  end
end

-- Original source =?, lines 930-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:GetWorldEntranceIdByQuest]
QuestLogic.GetWorldEntranceIdByQuest = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = nil
  L2_1 = ipairs
  L4_1 = A0_1
  L3_1 = A0_1.GetQusetObjectives
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L3_1(L4_1)
  L2_1, L3_1, L4_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = ipairs
    L8_1 = L6_1.mapId
    L7_1, L8_1, L9_1 = L7_1(L8_1)
    for L10_1, L11_1 in L7_1, L8_1, L9_1 do
      L12_1 = Server
      L12_1 = L12_1.GameModeServer
      L13_1 = L12_1
      L12_1 = L12_1.GetWorldEntranceInfoByMapID
      L14_1 = L11_1
      L12_1 = L12_1(L13_1, L14_1)
      if L1_1 == nil then
        L1_1 = L12_1
      else
        L13_1 = L12_1.EntranceIdx
        if L13_1 ~= -1 then
          L13_1 = L1_1.EntranceIdx
          L14_1 = L12_1.EntranceIdx
          if L13_1 ~= L14_1 then
            L13_1 = -1
            return L13_1
          end
        end
      end
    end
  end
  if L1_1 then
    L2_1 = L1_1.EntranceIdx
    if L2_1 then
      goto lbl_39
    end
  end
  L2_1 = -1
  ::lbl_39::
  return L2_1
end

-- Original source =?, lines 998-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:GetCollectorGoalByStage]
QuestLogic.GetCollectorGoalByStage = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentSeasonLine
  L0_1 = L0_1(L1_1)
  if L0_1 == nil then
    return
  end
  L1_1 = {}
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetIsShowSeasonOvertime
  L2_1 = L2_1(L3_1)
  if L2_1 == false then
    L1_1 = L0_1._unLockConditionList
  else
    L1_1 = L0_1._overConditionList
  end
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = Server
    L7_1 = L7_1.QuestServer
    L7_1 = L7_1.EQuestSeasonConditionType
    L7_1 = L7_1.Collection
    if L5_1 == L7_1 then
      L7_1 = L6_1.param
      return L7_1
    end
  end
  L2_1 = -1
  return L2_1
end

-- Original source =?, lines 1022-1044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.QuestLogic][string:GetContractGoalByStage]
QuestLogic.GetContractGoalByStage = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentSeasonLine
  L0_1 = L0_1(L1_1)
  if L0_1 == nil then
    return
  end
  L1_1 = {}
  L2_1 = Module
  L2_1 = L2_1.Quest
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetIsShowSeasonOvertime
  L2_1 = L2_1(L3_1)
  if L2_1 == false then
    L1_1 = L0_1._unLockConditionList
  else
    L1_1 = L0_1._overConditionList
  end
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = Server
    L7_1 = L7_1.QuestServer
    L7_1 = L7_1.EQuestSeasonConditionType
    L7_1 = L7_1.Fate
    if L5_1 == L7_1 then
      L7_1 = L6_1.param
      return L7_1
    end
  end
  L2_1 = -1
  return L2_1
end

return QuestLogic
