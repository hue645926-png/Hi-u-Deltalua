-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.QuestDotUnit.QuestTrie.QuestDataTri<truncated>
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestDataTri_truncated = {}

-- Original source =?, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.QuestDotUnit.QuestTrie.QuestDataTri<truncated>][string:InitTrie]
QuestDataTri_truncated.InitTrie = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GenerateSubTrie
  L3_1 = _ENV
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.QuestDotUnit.QuestTrie.QuestDataTri<truncated>][string:CheckNeedTakeAndRewardByLineID]
QuestDataTri_truncated.CheckNeedTakeAndRewardByLineID = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Server
  L1_1 = L1_1.QuestServer
  L2_1 = L1_1
  L1_1 = L1_1.GetQuestLineInfoById
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.GetNotifyQuestInQuestLine
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  return L2_1
end

-- Original source =?, lines 24-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.QuestDotUnit.QuestTrie.QuestDataTri<truncated>][string:CheckQuestSeason]
QuestDataTri_truncated.CheckQuestSeason = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentSeasonLine
  L0_1 = L0_1(L1_1)
  L1_1 = false
  if L0_1 ~= nil then
    L2_1 = Server
    L2_1 = L2_1.RoleInfoServer
    L2_1 = L2_1.seasonLevel
    L3_1 = L0_1.openLevel
    if L2_1 >= L3_1 then
      L4_1 = Server
      L4_1 = L4_1.QuestServer
      L5_1 = L4_1
      L4_1 = L4_1.GetNotifyQuestInSeasonLine
      L6_1 = L0_1
      L4_1 = L4_1(L5_1, L6_1)
      L1_1 = L4_1
    else
      L4_1 = false
      return L4_1
    end
  else
    L2_1 = false
    return L2_1
  end
  L2_1 = Server
  L2_1 = L2_1.QuestServer
  L3_1 = L2_1
  L2_1 = L2_1.GetCollectorDataInfo
  L2_1 = L2_1(L3_1)
  L3_1 = false
  if L2_1 ~= nil then
    L5_1 = L2_1
    L4_1 = L2_1.IsCanGainRewardExist
    L4_1 = L4_1(L5_1)
    L3_1 = L4_1
  end
  L4_1 = Server
  L4_1 = L4_1.QuestServer
  L4_1 = L4_1._questFactData
  L5_1 = false
  if L4_1 ~= nil then
    L6_1 = Server
    L6_1 = L6_1.QuestServer
    L6_1 = L6_1._questFactData
    L7_1 = L6_1
    L6_1 = L6_1.IsCanGainRewardExist
    L6_1 = L6_1(L7_1)
    L5_1 = L6_1
  end
  L6_1 = _UPVALUE1_.CheckInvestigationBoard
  L6_1 = L6_1()
  L7_1 = L1_1 or L7_1
  L7_1 = L3_1 or L7_1
  L7_1 = L5_1 or L7_1
  if not L1_1 and not L3_1 and not L5_1 then
    L7_1 = L6_1
  end
  return L7_1
end

-- Original source =?, lines 57-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.QuestDotUnit.QuestTrie.QuestDataTri<truncated>][string:CheckInvestigationBoard]
QuestDataTri_truncated.CheckInvestigationBoard = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  L0_1 = Server
  L0_1 = L0_1.TipsRecordServer
  L0_1 = L0_1.bIsInitFinished
  if not L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "CheckInvestigationBoard 红点未触发: TipsRecordServer 未初始化"
    L0_1(L1_1)
    L0_1 = false
    return L0_1
  end
  L0_1 = Server
  L0_1 = L0_1.QuestServer
  L0_1 = L0_1._questInvestigationBoardData
  if not L0_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "CheckInvestigationBoard 红点未触发: boardData 为空"
    L1_1(L2_1)
    L1_1 = false
    return L1_1
  end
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
  if L2_1 ~= "1" then
    L2_1 = _UPVALUE1_
    L3_1 = "CheckInvestigationBoard 红点触发: 条件1-玩家从未点击过调查看板入口"
    L2_1(L3_1)
    L2_1 = true
    return L2_1
  end
  L3_1 = L0_1
  L2_1 = L0_1.GetEndingBoardOpenData
  L2_1 = L2_1(L3_1)
  L3_1 = L1_1.endingViewed
  if L3_1 ~= "1" then
    L3_1 = L2_1.choice
    if 0 < L3_1 then
      L3_1 = _UPVALUE1_
      L4_1 = "CheckInvestigationBoard 红点触发: 条件2-结局看板可展示但玩家未浏览过"
      L3_1(L4_1)
      L3_1 = true
      return L3_1
    end
  end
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
  L4_1 = Facade
  L4_1 = L4_1.ClockManager
  L5_1 = L4_1
  L4_1 = L4_1.GetServerTimestamp
  L4_1 = L4_1(L5_1)
  L5_1 = pairs
  L6_1 = L0_1.cacheUnlock
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1.mainUnlocked
    if L10_1 then
      L11_1 = L0_1
      L10_1 = L0_1.IsElementInCurrentVisibleBoards
      L12_1 = L8_1
      L10_1 = L10_1(L11_1, L12_1)
      if L10_1 then
        L10_1 = false
        L12_1 = L0_1
        L11_1 = L0_1._IsEndingBoardOnlyElement
        L13_1 = L8_1
        L11_1 = L11_1(L12_1, L13_1)
        if L11_1 then
          L11_1 = L2_1.choice
          if L11_1 <= 0 then
            L10_1 = true
          else
            L12_1 = L0_1
            L11_1 = L0_1.GetEndingUnlockOffsetByChoice
            L13_1 = L8_1
            L14_1 = L2_1.choice
            L11_1 = L11_1(L12_1, L13_1, L14_1)
            L12_1 = L2_1.completeTime
            L12_1 = L12_1 + L11_1
            if L4_1 < L12_1 then
              L10_1 = true
            end
          end
        end
        if not L10_1 then
          L12_1 = L0_1
          L11_1 = L0_1.GetAllSubItemsData
          L13_1 = L8_1
          L11_1 = L11_1(L12_1, L13_1)
          L12_1 = ipairs
          L13_1 = L11_1
          L12_1, L13_1, L14_1 = L12_1(L13_1)
          for L15_1, L16_1 in L12_1, L13_1, L14_1 do
            L17_1 = L16_1.cardUnlocked
            if L17_1 then
              L17_1 = L16_1.subData
              L17_1 = L17_1.subId
              if L17_1 then
                L17_1 = tostring
                L18_1 = L8_1
                L17_1 = L17_1(L18_1)
                L18_1 = "_"
                L19_1 = tostring
                L20_1 = L16_1.subData
                L20_1 = L20_1.subId
                L19_1 = L19_1(L20_1)
                L17_1 = L17_1 .. L18_1 .. L19_1
                L18_1 = L3_1[L17_1]
                if L18_1 ~= "1" then
                  L18_1 = _UPVALUE1_
                  L19_1 = "CheckInvestigationBoard 红点触发: 条件3-未读子条目 interactionId="
                  L20_1 = tostring
                  L21_1 = L8_1
                  L20_1 = L20_1(L21_1)
                  L21_1 = " subId="
                  L22_1 = tostring
                  L23_1 = L16_1.subData
                  L23_1 = L23_1.subId
                  L22_1, L23_1 = L22_1(L23_1)
                  L18_1(L19_1, L20_1, L21_1, L22_1, L23_1)
                  L18_1 = true
                  return L18_1
                end
              end
            end
          end
        end
      end
    end
  end
  L5_1 = _UPVALUE1_
  L6_1 = "CheckInvestigationBoard 红点未触发: 三个条件均不满足 (boardClicked="
  L7_1 = tostring
  L8_1 = L1_1.boardClicked
  L7_1 = L7_1(L8_1)
  L8_1 = " endingViewed="
  L9_1 = tostring
  L10_1 = L1_1.endingViewed
  L9_1 = L9_1(L10_1)
  L10_1 = ")"
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  L5_1 = false
  return L5_1
end

return QuestDataTri_truncated
