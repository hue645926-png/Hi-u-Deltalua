-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.SettlementLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementLogic = {}

-- Original source =?, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnGameSettlementEnd].<upvalue:(*no name)>
SettlementLogic.OnGameSettlementEnd = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[xxww] "
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnGameSettlementEnd].<upvalue:(*no name)>
SettlementLogic.OnGameSettlementEnd__L13_15 = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[xxww] @error@"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:AddListener]
SettlementLogic.AddListener = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtGameToGameSettlementChange
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnGameSettlementChange
  L0_1(L1_1, L2_1)
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtSettlementEnd
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnGameSettlementEnd
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 63-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:RemoveListener]
SettlementLogic.RemoveListener = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic._RemoveListener"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.SettlementServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtGameToGameSettlementChange
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnGameSettlementChange
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtSettlementEnd
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnGameSettlementEnd
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.GetGameInstance
  L0_1 = L0_1()
  L1_1 = _UPVALUE3_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnPlayerExitSpectateMode
  L2_1 = L1_1
  L1_1 = L1_1.Clear
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.RemoveListenerToInGameDelegate
  L1_1()
end

-- Original source =?, lines 72-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:AddListenerToInGameDelegate]
SettlementLogic.AddListenerToInGameDelegate = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic.AddListenerToInGameDelegate"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.GetWorld
  L0_1 = L0_1()
  L1_1 = _UPVALUE2_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnClientPlayerMatchOver
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _UPVALUE3_._OnPlayerMatchOver
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnClientPlayerMatchOver
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE3_._OnPlayerMatchOver
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnClientMatchReviewInfoReceived
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _UPVALUE3_._OnMatchReviewInfoReceived
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnClientMatchReviewInfoReceived
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE3_._OnMatchReviewInfoReceived
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 81-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:RemoveListenerToInGameDelegate]
SettlementLogic.RemoveListenerToInGameDelegate = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic.RemoveListenerToInGameDelegate"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.GetWorld
  L0_1 = L0_1()
  L1_1 = _UPVALUE2_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnClientPlayerMatchOver
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _UPVALUE3_._OnPlayerMatchOver
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnClientMatchReviewInfoReceived
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _UPVALUE3_._OnMatchReviewInfoReceived
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 88-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnPlayerMatchOver]
SettlementLogic.OnPlayerMatchOver = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "SettlementLogic._OnPlayerMatchOver"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  if L1_1 then
    L1_1 = _UPVALUE2_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.GetPlayerSettlementComponent
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE2_.isvalid
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.ServerReceiveSecReportData
      L4_1 = _UPVALUE1_
      L5_1 = L4_1
      L4_1 = L4_1.GetSdkCoreData
      L4_1, L5_1, L6_1 = L4_1(L5_1)
      L2_1(L3_1, L4_1, L5_1, L6_1)
    end
  end
  L1_1 = _UPVALUE2_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetPlayerState
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE2_.isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetPlayerMatchInfo
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE2_.isvalid
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = _UPVALUE2_.Module
      L3_1 = L3_1.Settlement
      L3_1 = L3_1.Field
      L3_1 = L3_1.pingStatistics
      L4_1 = L2_1.AvgPing
      L3_1.AvgPing = L4_1
      L3_1 = _UPVALUE2_.Module
      L3_1 = L3_1.Settlement
      L3_1 = L3_1.Field
      L3_1 = L3_1.pingStatistics
      L4_1 = L2_1.SDPing
      L3_1.SDPing = L4_1
      L3_1 = _UPVALUE2_.Module
      L3_1 = L3_1.Settlement
      L3_1 = L3_1.Field
      L3_1 = L3_1.pingStatistics
      L4_1 = L2_1.Over200msCounts
      L3_1.Over200msCounts = L4_1
    end
  end
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentGameFlow
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE3_.MatchEnd
  if A0_1 == L3_1 then
    L3_1 = _UPVALUE2_.Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.IsInTDMMode
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = _UPVALUE2_.EGameFlowStageType
      L3_1 = L3_1.Game
      if L2_1 ~= L3_1 then
        L3_1 = _UPVALUE2_.EGameFlowStageType
        L3_1 = L3_1.GameSettlement
      end
      if L2_1 == L3_1 then
        L3_1 = _UPVALUE4_.Get
        L4_1 = _UPVALUE2_.GetWorld
        L4_1, L5_1, L6_1 = L4_1()
        L3_1 = L3_1(L4_1, L5_1, L6_1)
        L5_1 = L3_1
        L4_1 = L3_1.SetMoveAndRotEnabled
        L6_1 = false
        L4_1(L5_1, L6_1)
      end
    end
  else
    L3_1 = _UPVALUE3_.Quit
    if A0_1 == L3_1 then
      L3_1 = _UPVALUE2_.Timer
      L3_1 = L3_1.DelayCall
      L4_1 = 2
      
      function L5_1()
        local L0_2, L1_2
        L0_2 = _UPVALUE0_.Facade
        L0_2 = L0_2.GameFlowManager
        L1_2 = L0_2
        L0_2 = L0_2.GetCurrentGameFlow
        L0_2 = L0_2(L1_2)
        L1_2 = _UPVALUE0_.EGameFlowStageType
        L1_2 = L1_2.Game
        if L0_2 == L1_2 then
          L0_2 = _UPVALUE0_.Module
          L0_2 = L0_2.Guide
          L1_2 = L0_2
          L0_2 = L0_2.IsInNewPlayerMatch
          L0_2 = L0_2(L1_2)
          if not L0_2 then
            L0_2 = _UPVALUE0_.Module
            L0_2 = L0_2.Settlement
            L0_2 = L0_2.Config
            L0_2 = L0_2.Events
            L0_2 = L0_2.evtSettlementEnd
            L1_2 = L0_2
            L0_2 = L0_2.Invoke
            L0_2(L1_2)
          end
        end
      end
      
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.IsInOBMode
  L5_1 = false
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1 = _UPVALUE2_.EGameFlowStageType
    L3_1 = L3_1.Game
    if L2_1 == L3_1 then
      L3_1 = _UPVALUE3_.Quit
      if A0_1 ~= L3_1 then
        L3_1 = _UPVALUE5_
        L4_1 = L3_1
        L3_1 = L3_1.Get
        L3_1 = L3_1(L4_1)
        L4_1 = L3_1
        L3_1 = L3_1.IsSOLMode
        L3_1 = L3_1(L4_1)
        if L3_1 then
          L3_1 = _UPVALUE2_.Timer
          L3_1 = L3_1.DelayCall
          L4_1 = 20
          
          function L5_1()
            local L0_2, L1_2
            L0_2 = _UPVALUE0_.Facade
            L0_2 = L0_2.GameFlowManager
            L1_2 = L0_2
            L0_2 = L0_2.GetCurrentGameFlow
            L0_2 = L0_2(L1_2)
            L1_2 = _UPVALUE0_.EGameFlowStageType
            L1_2 = L1_2.Game
            if L0_2 == L1_2 then
              L0_2 = _UPVALUE0_.Module
              L0_2 = L0_2.Settlement
              L0_2 = L0_2.Config
              L0_2 = L0_2.Events
              L0_2 = L0_2.evtSettlementEnd
              L1_2 = L0_2
              L0_2 = L0_2.Invoke
              L0_2(L1_2)
            end
          end
          
          L3_1(L4_1, L5_1)
        else
          L3_1 = _UPVALUE2_.Module
          L3_1 = L3_1.Settlement
          L3_1 = L3_1.Config
          L3_1 = L3_1.Events
          L3_1 = L3_1.evtSettlementEnd
          L4_1 = L3_1
          L3_1 = L3_1.Invoke
          L3_1(L4_1)
        end
      end
    end
  end
end

-- Original source =?, lines 179-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnMatchReviewInfoReceived].<upvalue:(*no name)>[number:7][number:2][string:condition]
SettlementLogic.OnMatchReviewInfoReceived_condition = function(A0_1)
  local L1_1
  L1_1 = A0_1.bIsBoss
  return L1_1
end

-- Original source =?, lines 180-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnMatchReviewInfoReceived].<upvalue:(*no name)>[number:7][number:3][string:condition]
SettlementLogic.OnMatchReviewInfoReceived_condition__L180_180 = function(A0_1)
  local L1_1
  L1_1 = A0_1.bIsBoss
  L1_1 = not L1_1
  return L1_1
end

-- Original source =?, lines 187-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnMatchReviewInfoReceived].<upvalue:(*no name)>[number:8][number:2][string:condition]
SettlementLogic.OnMatchReviewInfoReceived_condition__L187_187 = function(A0_1)
  local L1_1
  L1_1 = A0_1.OperationType
  L1_1 = L1_1 == 1
  return L1_1
end

-- Original source =?, lines 193-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnMatchReviewInfoReceived].<upvalue:(*no name)>[number:9][number:3][string:condition]
SettlementLogic.OnMatchReviewInfoReceived_condition__L193_193 = function(A0_1)
  local L1_1
  L1_1 = A0_1.OperationType
  L1_1 = L1_1 == 0
  return L1_1
end

-- Original source =?, lines 198-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnMatchReviewInfoReceived]
SettlementLogic.OnMatchReviewInfoReceived = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
  if A0_1 == nil then
    return
  end
  L1_1 = _ENV
  L2_1 = "SettlementLogic._OnMatchReviewInfoReceived"
  L3_1 = A0_1.MatchReviewPOIEventInfos
  L3_1 = #L3_1
  L4_1 = A0_1.Strings
  L4_1 = #L4_1
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.Get
  L2_1 = _UPVALUE2_.GetWorld
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1)
  L2_1 = nil
  L3_1 = nil
  L4_1 = 0

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    if not A0_2 then
      L1_2 = ""
      return L1_2
    end
    L1_2 = _UPVALUE0_
    L2_2 = L1_2
    L1_2 = L1_2.Read4Buffer
    L3_2 = A0_1.Strings
    L4_2 = L3_2
    L3_2 = L3_2.Get
    L5_2 = A0_2
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    return L1_2(L2_2, L3_2, L4_2, L5_2)
  end

  function L6_1(A0_2)
    local L1_2, L2_2
    L1_2 = A0_2.Integers32
    L2_2 = _UPVALUE0_
    L1_2 = L1_2[L2_2]
    L2_2 = _UPVALUE0_
    L2_2 = L2_2 + 1
    _UPVALUE0_ = L2_2
    L2_2 = L1_2 or L2_2
    if not L1_2 then
      L2_2 = 0
    end
    return L2_2
  end

  function L7_1(A0_2)
    local L1_2, L2_2
    L1_2 = A0_2.Integers64
    L2_2 = _UPVALUE0_
    L1_2 = L1_2[L2_2]
    L2_2 = _UPVALUE0_
    L2_2 = L2_2 + 1
    _UPVALUE0_ = L2_2
    L2_2 = L1_2 or L2_2
    if not L1_2 then
      L2_2 = 0
    end
    return L2_2
  end

  L8_1 = {}

  function L9_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = _UPVALUE0_
    L3_2 = _UPVALUE1_
    L4_2 = A0_2
    L3_2, L4_2 = L3_2(L4_2)
    return L2_2(L3_2, L4_2)
  end

  L8_1.string = L9_1

  function L9_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = _UPVALUE0_
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L2_2 = 0 < L2_2
    return L2_2
  end

  L8_1.boolean = L9_1
  L8_1.int32 = L6_1
  L8_1.int64 = L7_1

  function L9_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
    L1_2 = 1
    _UPVALUE0_ = L1_2
    L1_2 = 1
    _UPVALUE1_ = L1_2
    L1_2 = A0_2.Type
    L2_2 = _UPVALUE2_.MatchReviewEventClassMap
    L2_2 = L2_2[L1_2]
    if not L2_2 then
      L3_2 = nil
      return L3_2
    end
    L4_2 = L2_2
    L3_2 = L2_2.NewIns
    L3_2 = L3_2(L4_2)
    L3_2.pointID = 0
    L3_2.type = L1_2
    L4_2 = _UPVALUE2_.math
    L4_2 = L4_2.floor
    L5_2 = A0_2.TimePoint
    L4_2 = L4_2(L5_2)
    L3_2.timePoint = L4_2
    L4_2 = _UPVALUE2_.math
    L4_2 = L4_2.floor
    L5_2 = A0_2.LocX
    L4_2 = L4_2(L5_2)
    L3_2.locX = L4_2
    L4_2 = _UPVALUE2_.math
    L4_2 = L4_2.floor
    L5_2 = A0_2.LocY
    L4_2 = L4_2(L5_2)
    L3_2.locY = L4_2
    L4_2 = _UPVALUE3_[L1_2]
    if L4_2 then
      L5_2 = _UPVALUE2_.ipairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = true
        L11_2 = L9_2.condition
        if L11_2 then
          L11_2 = L9_2.condition
          L12_2 = L3_2
          L11_2 = L11_2(L12_2)
          L10_2 = L11_2
        end
        if L10_2 then
          L11_2 = L9_2.reader
          L11_2 = _UPVALUE4_[L11_2]
          if L11_2 then
            L12_2 = L9_2.field
            L13_2 = L11_2
            L14_2 = A0_2
            L15_2 = L9_2
            L13_2 = L13_2(L14_2, L15_2)
            L3_2[L12_2] = L13_2
          end
        end
      end
    end
    return L3_2
  end

  L10_1 = {}
  L11_1 = A0_1.PointsX
  L12_1 = L11_1
  L11_1 = L11_1.AsTable
  L11_1 = L11_1(L12_1)
  L12_1 = A0_1.PointsY
  L13_1 = L12_1
  L12_1 = L12_1.AsTable
  L12_1 = L12_1(L13_1)
  L13_1 = A0_1.PointTime
  L14_1 = L13_1
  L13_1 = L13_1.AsTable
  L13_1 = L13_1(L14_1)
  L14_1 = _UPVALUE2_.ipairs
  L15_1 = L11_1
  L14_1, L15_1, L16_1 = L14_1(L15_1)
  for L17_1, L18_1 in L14_1, L15_1, L16_1 do
    L19_1 = L12_1[L17_1]
    L20_1 = L13_1[L17_1]
    if L19_1 and L20_1 then
      L21_1 = _UPVALUE2_.table
      L21_1 = L21_1.insert
      L22_1 = L10_1
      L23_1 = {}
      L23_1.locX = L18_1
      L23_1.locY = L19_1
      L23_1.timePoint = L20_1
      L23_1.type = 0
      L23_1.pointID = 0
      L21_1(L22_1, L23_1)
    end
  end
  L14_1 = {}
  L15_1 = _UPVALUE2_.ipairs
  L16_1 = A0_1.MatchReviewPOIEventInfos
  L15_1, L16_1, L17_1 = L15_1(L16_1)
  for L18_1, L19_1 in L15_1, L16_1, L17_1 do
    L20_1 = _UPVALUE2_.MatchReviewPOIEventInfo
    L21_1 = L20_1
    L20_1 = L20_1.NewIns
    L20_1 = L20_1(L21_1)
    L20_1.poiID = L18_1
    L21_1 = L5_1
    L22_1 = L19_1.POIName
    L21_1 = L21_1(L22_1)
    L20_1.poiName = L21_1
    L21_1 = _UPVALUE2_.G_MatchReviewLongStringTest
    if L21_1 then
      L21_1 = L20_1.poiName
      L22_1 = "TEST_TEST_TEST_TEST_TEST_TEST_TEST_TEST_TEST_TEST"
      L21_1 = L21_1 .. L22_1
      L20_1.poiName = L21_1
    end
    L21_1 = L19_1.EnterTime
    L20_1.enterTime = L21_1
    L21_1 = L19_1.LeaveTime
    L20_1.leaveTime = L21_1
    L21_1 = {}
    L20_1.events = L21_1
    L21_1 = _UPVALUE2_.ipairs
    L22_1 = L19_1.MatchReviewEventInfos
    L21_1, L22_1, L23_1 = L21_1(L22_1)
    for L24_1, L25_1 in L21_1, L22_1, L23_1 do
      L26_1 = L9_1
      L27_1 = L25_1
      L26_1 = L26_1(L27_1)
      if L26_1 then
        L27_1 = _UPVALUE2_.table
        L27_1 = L27_1.insert
        L28_1 = L20_1.events
        L29_1 = L26_1
        L27_1(L28_1, L29_1)
      end
    end
    L21_1 = _UPVALUE4_.Filter
    L22_1 = L10_1
    
    function L23_1(A0_2)
      local L1_2, L2_2
      L1_2 = A0_2.timePoint
      L2_2 = _UPVALUE0_.enterTime
      L1_2 = L1_2 >= L2_2
      return L1_2
    end
    
    L21_1 = L21_1(L22_1, L23_1)
    L22_1 = 1
    L23_1 = _UPVALUE2_.ipairs
    L24_1 = L21_1
    L23_1, L24_1, L25_1 = L23_1(L24_1)
    for L26_1, L27_1 in L23_1, L24_1, L25_1 do
      while true do
        L28_1 = L20_1.events
        L28_1 = #L28_1
        if not (L22_1 <= L28_1) then
          break
        end
        L28_1 = L20_1.events
        L28_1 = L28_1[L22_1]
        L28_1 = L28_1.timePoint
        L29_1 = L27_1.timePoint
        if not (L28_1 < L29_1) then
          break
        end
        L22_1 = L22_1 + 1
      end
      L28_1 = _UPVALUE2_.table
      L28_1 = L28_1.insert
      L29_1 = L20_1.events
      L30_1 = L22_1
      L31_1 = L27_1
      L28_1(L29_1, L30_1, L31_1)
      L22_1 = L22_1 + 1
    end
    L23_1 = _UPVALUE2_.ipairs
    L24_1 = L20_1.events
    L23_1, L24_1, L25_1 = L23_1(L24_1)
    for L26_1, L27_1 in L23_1, L24_1, L25_1 do
      L4_1 = L4_1 + 1
      L27_1.pointID = L4_1
    end
    L23_1 = _UPVALUE2_.table
    L23_1 = L23_1.insert
    L24_1 = L14_1
    L25_1 = L20_1
    L23_1(L24_1, L25_1)
  end
  L15_1 = _UPVALUE2_.Module
  L15_1 = L15_1.Settlement
  L15_1 = L15_1.Field
  L15_1.matchReviewInfo = L14_1
  L15_1 = _UPVALUE2_.Module
  L15_1 = L15_1.Settlement
  L15_1 = L15_1.Field
  L16_1 = {}
  L15_1.fixedPointInfos = L16_1
  L15_1 = _UPVALUE2_.ipairs
  L16_1 = A0_1.FixedPointInfos
  L15_1, L16_1, L17_1 = L15_1(L16_1)
  for L18_1, L19_1 in L15_1, L16_1, L17_1 do
    L20_1 = _UPVALUE2_.table
    L20_1 = L20_1.insert
    L21_1 = _UPVALUE2_.Module
    L21_1 = L21_1.Settlement
    L21_1 = L21_1.Field
    L21_1 = L21_1.fixedPointInfos
    L22_1 = _UPVALUE2_.ULuautils
    L22_1 = L22_1.CopyStruct
    L23_1 = L19_1
    L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1 = L22_1(L23_1)
    L20_1(L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1)
  end
end

-- Original source =?, lines 352-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:ProcessFetchSettlementInfoFail]
SettlementLogic.ProcessFetchSettlementInfoFail = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = IsConsole
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = Module
    L0_1 = L0_1.InGame
    L0_1 = L0_1.Config
    L0_1 = L0_1.flowEvtReturnToLobby
    L1_1 = L0_1
    L0_1 = L0_1.Invoke
    L2_1 = ""
    L3_1 = GGameLevelUrl
    L3_1 = L3_1.Hall
    L4_1 = "Loading2Lobby"
    L5_1 = _UPVALUE1_.EGPLD_MainHall
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  else
    L0_1 = Module
    L0_1 = L0_1.Settlement
    L1_1 = L0_1
    L0_1 = L0_1.UECall_QuitGame
    L0_1(L1_1)
  end
end

-- Original source =?, lines 365-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:ShowRetryFetchSettlementInfoTips]
SettlementLogic.ShowRetryFetchSettlementInfoTips = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = New
  L0_1 = L0_1()
  L1_1 = _UPVALUE1_.IsConsole
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.ShowConfirmWindowWithSingleBtnAlwaysCallback
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Settlement
    L3_1 = L3_1.Config
    L3_1 = L3_1.Loc
    L3_1 = L3_1.SettlementFail2Retry_Gen9
    L4_1 = L0_1.fReject
    L5_1 = _UPVALUE1_.Module
    L5_1 = L5_1.Settlement
    L5_1 = L5_1.Config
    L5_1 = L5_1.Loc
    L5_1 = L5_1.ReturnToTheLobby
    L1_1(L2_1, L3_1, L4_1, L5_1)
  else
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.ShowConfirmWindow
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Settlement
    L3_1 = L3_1.Config
    L3_1 = L3_1.Loc
    L3_1 = L3_1.SettlementFail2Retry
    L4_1 = L0_1.fResolve
    L5_1 = L0_1.fReject
    L6_1 = _UPVALUE1_.Module
    L6_1 = L6_1.Settlement
    L6_1 = L6_1.Config
    L6_1 = L6_1.Loc
    L6_1 = L6_1.Settlement2SafeHouse
    L7_1 = _UPVALUE1_.Module
    L7_1 = L7_1.Settlement
    L7_1 = L7_1.Config
    L7_1 = L7_1.Loc
    L7_1 = L7_1.SettlementRetry
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  end
  L2_1 = L0_1
  L1_1 = L0_1.Else
  L3_1 = _UPVALUE2_.ProcessFetchSettlementInfoFail
  L1_1(L2_1, L3_1)
  return L0_1
end

-- Original source =?, lines 394-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:PromptEnterEndedGame_Console]
SettlementLogic.PromptEnterEndedGame_Console = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = New
  L0_1 = L0_1()

  function L1_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.InGame
    L0_2 = L0_2.Config
    L0_2 = L0_2.flowEvtReturnToLobby
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L2_2 = ""
    L3_2 = _UPVALUE0_.GGameLevelUrl
    L3_2 = L3_2.Hall
    L4_2 = "Loading2Lobby"
    L5_2 = _UPVALUE1_.EGPLD_MainHall
    L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
    L0_2 = L0_1
    L1_2 = L0_2
    L0_2 = L0_2.Reject
    L0_2(L1_2)
  end

  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.CommonTips
  L3_1 = L2_1
  L2_1 = L2_1.ShowConfirmWindowWithSingleBtnAlwaysCallback
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Settlement
  L4_1 = L4_1.Config
  L4_1 = L4_1.Loc
  L4_1 = L4_1.SettlementExceptionQuit
  L5_1 = L1_1
  L6_1 = _UPVALUE1_.Module
  L6_1 = L6_1.Settlement
  L6_1 = L6_1.Config
  L6_1 = L6_1.Loc
  L6_1 = L6_1.Quit
  L2_1(L3_1, L4_1, L5_1, L6_1)
  return L0_1
end

-- Original source =?, lines 418-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:PromptEnterEndedGame_AllowSettlement]
SettlementLogic.PromptEnterEndedGame_AllowSettlement = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = New
  L0_1 = L0_1()
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.CommonTips
  L2_1 = L1_1
  L1_1 = L1_1.ShowConfirmWindow
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Settlement
  L3_1 = L3_1.Config
  L3_1 = L3_1.Loc
  L3_1 = L3_1.SettlementExceptionQuit

  function L4_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Settlement
    L1_2 = L0_2
    L0_2 = L0_2.UECall_QuitGame
    L0_2(L1_2)
    L0_2 = L0_1
    L1_2 = L0_2
    L0_2 = L0_2.Reject
    L0_2(L1_2)
  end

  function L5_1()
    local L0_2, L1_2
    L0_2 = L0_1
    L1_2 = L0_2
    L0_2 = L0_2.Resolve
    L0_2(L1_2)
  end

  L6_1 = _UPVALUE1_.Module
  L6_1 = L6_1.Settlement
  L6_1 = L6_1.Config
  L6_1 = L6_1.Loc
  L6_1 = L6_1.ReviewSettlement
  L7_1 = _UPVALUE1_.Module
  L7_1 = L7_1.Settlement
  L7_1 = L7_1.Config
  L7_1 = L7_1.Loc
  L7_1 = L7_1.Quit
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  return L0_1
end

-- Original source =?, lines 439-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:PromptEnterEndedGame_NoSettlement]
SettlementLogic.PromptEnterEndedGame_NoSettlement = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = New
  L0_1 = L0_1()
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.CommonTips
  L2_1 = L1_1
  L1_1 = L1_1.ShowConfirmWindowWithSingleBtn
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Settlement
  L3_1 = L3_1.Config
  L3_1 = L3_1.Loc
  L3_1 = L3_1.SettlementExceptionQuit

  function L4_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Settlement
    L1_2 = L0_2
    L0_2 = L0_2.UECall_QuitGame
    L0_2(L1_2)
    L0_2 = L0_1
    L1_2 = L0_2
    L0_2 = L0_2.Reject
    L0_2(L1_2)
  end

  L5_1 = _UPVALUE1_.Module
  L5_1 = L5_1.Settlement
  L5_1 = L5_1.Config
  L5_1 = L5_1.Loc
  L5_1 = L5_1.Quit
  L1_1(L2_1, L3_1, L4_1, L5_1)
  return L0_1
end

-- Original source =?, lines 454-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:PromptEnterEndedGame]
SettlementLogic.PromptEnterEndedGame = function()
  local L0_1, L1_1
  L0_1 = IsConsole
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_.PromptEnterEndedGame_Console
    return L0_1()
  else
    L0_1 = _UPVALUE2_
    L1_1 = L0_1
    L0_1 = L0_1.Get
    L0_1 = L0_1(L1_1)
    L1_1 = L0_1
    L0_1 = L0_1.GetGamePlayerMode
    L0_1 = L0_1(L1_1)
    L1_1 = _UPVALUE3_.GamePlayMode_Breakthrough
    if L0_1 == L1_1 then
      L1_1 = _UPVALUE1_.PromptEnterEndedGame_NoSettlement
      return L1_1()
    else
      L1_1 = _UPVALUE3_.GamePlayMode_SOL
      if L0_1 ~= L1_1 then
        L1_1 = _UPVALUE3_.GamePlayMode_Raid
        if L0_1 ~= L1_1 then
          goto lbl_30
        end
      end
      L1_1 = _UPVALUE1_.PromptEnterEndedGame_AllowSettlement
      return L1_1()
    end
    ::lbl_30::
    L1_1 = _UPVALUE1_.PromptEnterEndedGame_NoSettlement
    return L1_1()
  end
end

-- Original source =?, lines 470-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnGameSettlementChange]
SettlementLogic.OnGameSettlementChange = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "SettlementLogic._OnGameSettlementChange, settlementModeType == "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.Game
  if L1_1 == L2_1 then
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.SoundManager
    L3_1 = L2_1
    L2_1 = L2_1.PlayUIAudioEvent
    L4_1 = _UPVALUE1_.DFMAudioRes
    L4_1 = L4_1.IngameSoundOff
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE2_.Get
    L3_1 = _UPVALUE1_.GetWorld
    L3_1, L4_1 = L3_1()
    L2_1 = L2_1(L3_1, L4_1)
    L4_1 = L2_1
    L3_1 = L2_1.BroadcastChangeGameFlow2GameSettlement
    L3_1(L4_1)
  else
    L2_1 = _ENV
    L3_1 = "SettlementLogic._OnGameSettlementChange, currentGameFlow == "
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 483-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_GameSettlementMainEntry]
SettlementLogic.GameSettlementMainEntry = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "SettlementModule:_GameSettlementMainEntry"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Settlement
  L1_1 = L1_1.Field
  L1_1.gameSettlementInProgress = true
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Settlement
  L2_1 = L1_1
  L1_1 = L1_1.SetInSettlementing
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Settlement
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.CacheCVars
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.EnsureSettlementCutSceneCacheAsync
  L1_1()
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Settlement
  L1_1 = L1_1.EnableCommonBar
  L1_1 = L1_1()
  L2_1 = L1_1
  L1_1 = L1_1.Then
  L3_1 = _UPVALUE1_.CreateCPlusCallBack

  function L4_1()
    local L0_2, L1_2, L2_2
    L0_2 = _ENV
    L1_2 = "SettlementModule:_GameSettlementMainEntry Load commonbar complete, invoke evtSettlementPreStart"
    L0_2(L1_2)
    L0_2 = _UPVALUE1_.Server
    L0_2 = L0_2.SettlementServer
    L0_2 = L0_2.Events
    L0_2 = L0_2.evtSettlementPreStart
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L2_2 = A0_1
    L0_2(L1_2, L2_2)
    L0_2 = _UPVALUE3_._DispatchSettlementPreStart
    L1_2 = A0_1
    return L0_2(L1_2)
  end

  L5_1 = _UPVALUE1_.Module
  L5_1 = L5_1.Settlement
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = L1_1
  L1_1 = L1_1.Then

  function L3_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_._CommonPreGameSettlement
    return L0_2()
  end

  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = L1_1
  L1_1 = L1_1.Then

  function L3_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Settlement
    L0_2 = L0_2.Field
    L0_2 = L0_2.gameSettlementInProgress
    if not L0_2 then
      L0_2 = _ENV
      L1_2 = "SettlementModule:_GameSettlementMainEntry gameSettlementInProgress is false, return"
      L0_2(L1_2)
      return
    end
    L0_2 = _UPVALUE2_._DispatchGameSettlement
    L1_2 = A0_1
    L0_2(L1_2)
  end

  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 522-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_DispatchSettlementPreStart]
SettlementLogic.DispatchSettlementPreStart = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "SettlementLogic._DispatchSettlementPreStart, settlementModeType == "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = {}
  L2_1 = _UPVALUE1_.ESettlementNtf
  L2_1 = L2_1.SNTF_SOL
  L3_1 = _UPVALUE2_._DoSOLSettlementPreStart
  L1_1[L2_1] = L3_1
  L2_1 = _UPVALUE1_.ESettlementNtf
  L2_1 = L2_1.SNTF_TDM
  L3_1 = _UPVALUE2_._DoTDMSettlementPreStart
  L1_1[L2_1] = L3_1
  L2_1 = _UPVALUE1_.ESettlementNtf
  L2_1 = L2_1.SNTF_SOLChallenge
  L3_1 = _UPVALUE2_._OnRollSettlementPreStart
  L1_1[L2_1] = L3_1
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.SoundManager
  L3_1 = L2_1
  L2_1 = L2_1.PlayUIAudioEvent
  L4_1 = _UPVALUE1_.DFMAudioRes
  L4_1 = L4_1.IngameSoundOff
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE3_.Get
  L3_1 = _UPVALUE1_.GetWorld
  L3_1, L4_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = L2_1
  L3_1 = L2_1.CloseForceQuit
  L3_1(L4_1)
  L3_1 = L1_1[A0_1]
  if L3_1 then
    L4_1 = L3_1
    return L4_1()
  end
  L4_1 = _UPVALUE4_.NewResolved
  return L4_1()
end

-- Original source =?, lines 541-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_DispatchGameSettlement]
SettlementLogic.DispatchGameSettlement = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "SettlementLogic._DispatchGameSettlement, settlementModeType == "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = {}
  L2_1 = _UPVALUE1_.ESettlementNtf
  L2_1 = L2_1.SNTF_SOL

  function L3_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_._DoSOLSettlement
    L1_2 = false
    L0_2(L1_2)
  end

  L1_1[L2_1] = L3_1
  L2_1 = _UPVALUE1_.ESettlementNtf
  L2_1 = L2_1.SNTF_TDM
  L3_1 = _UPVALUE2_._DoTDMSettlement
  L1_1[L2_1] = L3_1
  L2_1 = _UPVALUE1_.ESettlementNtf
  L2_1 = L2_1.SNTF_RAID
  L3_1 = _UPVALUE2_._DoRaidSettlement
  L1_1[L2_1] = L3_1
  L2_1 = _UPVALUE1_.ESettlementNtf
  L2_1 = L2_1.SNTF_Arena
  L3_1 = _UPVALUE2_._DoArenaSettlement
  L1_1[L2_1] = L3_1
  L2_1 = _UPVALUE1_.ESettlementNtf
  L2_1 = L2_1.SNTF_SOLChallenge

  function L3_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_._DoSOLSettlement
    L1_2 = true
    L0_2(L1_2)
  end

  L1_1[L2_1] = L3_1
  L2_1 = L1_1[A0_1]
  if L2_1 then
    L3_1 = L2_1
    L3_1()
  end
end

-- Original source =?, lines 556-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_DoSOLSettlementPreStart]
SettlementLogic.DoSOLSettlementPreStart = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L0_1 = ExecuteConsoleCommand
  L1_1 = _UPVALUE1_.GetGameInstance
  L1_1 = L1_1()
  L2_1 = "r.AvfMediaPlayerEnable 1"
  L3_1 = nil
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE2_._OnSetSettlementMapName
  L0_1()
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.AccountServer
  L1_1 = L0_1
  L0_1 = L0_1.GetStateInfo
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.InventoryServer
  L1_1 = L0_1
  L0_1 = L0_1.FetchAllItems
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.CollectionServer
  L1_1 = L0_1
  L0_1 = L0_1.FetchCollectionData
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.RoleInfoServer
  L1_1 = L0_1
  L0_1 = L0_1.FetchAllRoleInfo
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.CachePlayerTitleInfoFromPlayerState
  L0_1()
  L0_1 = _UPVALUE1_.IsPS5Family
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_.IsXboxSeries
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_87
    end
  end
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.SettlementServer
  L1_1 = L0_1
  L0_1 = L0_1.GetSettlementMatchInfo
  L0_1 = L0_1(L1_1)
  if L0_1 == nil then
    L0_1 = _UPVALUE3_
    L1_1 = "SettlementLogic._DoSOLSettlementPreStart, Server.SettlementServer:GetSettlementMatchInfo() == nil"
    L0_1(L1_1)
  else
    L0_1 = _UPVALUE1_.Server
    L0_1 = L0_1.SettlementServer
    L1_1 = L0_1
    L0_1 = L0_1.GetSOLData
    L0_1 = L0_1(L1_1)
    L1_1 = L0_1 or L1_1
    if L0_1 then
      L2_1 = L0_1
      L1_1 = L0_1.PlayerInfo
      L1_1 = L1_1(L2_1)
    end
    if L1_1 == nil then
      L2_1 = _UPVALUE3_
      L3_1 = "SettlementLogic._DoSOLSettlementPreStart, playerInfo == nil"
      L2_1(L3_1)
    else
      L2_1 = L1_1.game_achievements
      if L2_1 then
        L3_1 = _UPVALUE1_.pairs
        L4_1 = L2_1
        L3_1, L4_1, L5_1 = L3_1(L4_1)
        for L6_1, L7_1 in L3_1, L4_1, L5_1 do
          L8_1 = _UPVALUE4_.HasPlatformAchievementOverride
          L9_1 = L7_1.id
          L8_1 = L8_1(L9_1)
          if not L8_1 then
            L8_1 = _UPVALUE1_.Module
            L8_1 = L8_1.Achievement
            L9_1 = L8_1
            L8_1 = L8_1.GrantPlatformAchievement
            L10_1 = L7_1.id
            L11_1 = 100
            L8_1(L9_1, L10_1, L11_1)
          end
        end
      else
        L3_1 = _UPVALUE3_
        L4_1 = "SettlementLogic._DoSOLSettlementPreStart, playerInfo.game_achievements == nil"
        L3_1(L4_1)
      end
      L3_1 = _UPVALUE4_.ProcessPlatformAchievementOverrides
      L4_1 = L1_1
      L5_1 = "SOL"
      L3_1(L4_1, L5_1)
    end
  end
  ::lbl_87::
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.BindSpectateEvents
  L2_1 = true
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.PreloadSOLSubUIs
  L0_1(L1_1)
  L0_1 = _UPVALUE5_.Wait
  L1_1 = 2.0
  return L0_1(L1_1)
end

-- Original source =?, lines 599-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_BuildSOLSettlementUIList]
SettlementLogic.BuildSOLSettlementUIList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Server
  L1_1 = L1_1.SettlementServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSOLData
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.EscapeResultType
    L2_1 = L2_1(L3_1)
  end
  L3_1 = IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = UIName2ID
    L3_1 = L3_1.EvacuatePrivateTrophyInfoViewHD
    if L3_1 then
      goto lbl_19
    end
  end
  L3_1 = UIName2ID
  L3_1 = L3_1.EvacuatePrivateTrophyInfoView
  ::lbl_19::
  L4_1 = L1_1 or L4_1
  if L1_1 then
    L5_1 = L1_1
    L4_1 = L1_1.IsRestartNewPlayerMatch
    L4_1 = L4_1(L5_1)
  end
  if L1_1 then
    L6_1 = L1_1
    L5_1 = L1_1.IsGuide
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = {}
      L6_1 = UIName2ID
      L6_1 = L6_1.EvacuateResultTip
      L5_1[1] = L6_1
      L6_1 = EGspPlayerResultType
      L6_1 = L6_1.kGspPlayerResultEscaped
      if L2_1 == L6_1 then
        L7_1 = L1_1
        L6_1 = L1_1.IsRestartNewPlayerMatch
        L6_1 = L6_1(L7_1)
        if not L6_1 then
          L6_1 = table
          L6_1 = L6_1.insert
          L7_1 = L5_1
          L8_1 = UIName2ID
          L8_1 = L8_1.EvacuationResultInfo
          L6_1(L7_1, L8_1)
          L6_1 = table
          L6_1 = L6_1.insert
          L7_1 = L5_1
          L8_1 = L3_1
          L6_1(L7_1, L8_1)
        end
      end
      return L5_1
    end
  end
  L5_1 = Server
  L5_1 = L5_1.SettlementServer
  L6_1 = L5_1
  L5_1 = L5_1.GetSettlementMatchInfo
  L5_1 = L5_1(L6_1)
  if L5_1 and L1_1 then
    L6_1 = L1_1
    L5_1 = L1_1.PlayerInfo
    L5_1 = L5_1(L6_1)
    if L5_1 then
      goto lbl_70
    end
  end
  L5_1 = _UPVALUE1_
  L6_1 = "SettlementServer._OnSOLSettlementInternal settlement is fail!"
  L5_1(L6_1)
  L5_1 = {}
  do return L5_1 end
  ::lbl_70::
  L5_1 = {}
  L6_1 = table
  L6_1 = L6_1.insert
  L7_1 = L5_1
  L8_1 = UIName2ID
  L8_1 = L8_1.EvacuateResultTip
  L6_1(L7_1, L8_1)
  L6_1 = EGspPlayerResultType
  L6_1 = L6_1.kGspPlayerResultKilled
  if L2_1 == L6_1 then
    L6_1 = table
    L6_1 = L6_1.insert
    L7_1 = L5_1
    L8_1 = UIName2ID
    L8_1 = L8_1.DeathDamageInfoViewMain
    L6_1(L7_1, L8_1)
  end
  if not L4_1 then
    L6_1 = table
    L6_1 = L6_1.insert
    L7_1 = L5_1
    L8_1 = UIName2ID
    L8_1 = L8_1.EvacuationResultInfo
    L6_1(L7_1, L8_1)
  end
  L6_1 = VersionUtil
  L6_1 = L6_1.IsShipping
  L6_1 = L6_1()
  if not L6_1 then
    L6_1 = VersionUtil
    L7_1 = L6_1
    L6_1 = L6_1.IsBuildInExper
    L6_1 = L6_1(L7_1)
    if not L6_1 then
      L6_1 = table
      L6_1 = L6_1.insert
      L7_1 = L5_1
      L8_1 = UIName2ID
      L8_1 = L8_1.SolSettlementMatchReview
      L6_1(L7_1, L8_1)
    end
  end
  L6_1 = table
  L6_1 = L6_1.nums
  if L1_1 then
    L8_1 = L1_1
    L7_1 = L1_1.TeammateArray
    L7_1 = L7_1(L8_1)
    if L7_1 then
      goto lbl_120
    end
  end
  L7_1 = {}
  ::lbl_120::
  L6_1 = L6_1(L7_1)
  if 0 < L6_1 then
    L6_1 = table
    L6_1 = L6_1.insert
    L7_1 = L5_1
    L8_1 = UIName2ID
    L8_1 = L8_1.EvacuateTeamInfoView
    L6_1(L7_1, L8_1)
  end
  if A0_1 then
    L6_1 = table
    L6_1 = L6_1.insert
    L7_1 = L5_1
    L8_1 = UIName2ID
    L8_1 = L8_1.SolSettlementChallengeRollView
    L6_1(L7_1, L8_1)
  end
  L6_1 = false
  L7_1 = IsXSS
  L7_1 = L7_1()
  if L7_1 then
    L7_1 = import
    L8_1 = "ClientVideoSettingHD"
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L8_1 = L7_1.GetAvailablePhysicalMemoryMB
      if L8_1 then
        L8_1 = _UPVALUE2_
        L9_1 = "[Hotfix]XSSSkipTrophyView Memory<700, current AvailablePhysicalMemoryMB:"
        L10_1 = L7_1.GetAvailablePhysicalMemoryMB
        L10_1 = L10_1()
        L8_1(L9_1, L10_1)
        L8_1 = L7_1.GetAvailablePhysicalMemoryMB
        L8_1 = L8_1()
        if L8_1 < 700 then
          L6_1 = true
        end
    end
    else
      L6_1 = true
    end
  end
  L7_1 = EGspPlayerResultType
  L7_1 = L7_1.kGspPlayerResultEscaped
  if L2_1 == L7_1 then
    L8_1 = L1_1
    L7_1 = L1_1.SubModeCategory
    L7_1 = L7_1(L8_1)
    L8_1 = _UPVALUE3_.SOLEscapeResultType
    L8_1 = L8_1.PeakRank
    if L7_1 ~= L8_1 and not L6_1 then
      L7_1 = table
      L7_1 = L7_1.insert
      L8_1 = L5_1
      L9_1 = L3_1
      L7_1(L8_1, L9_1)
    end
  end
  return L5_1
end

-- Original source =?, lines 680-693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_DoSOLSettlement]
SettlementLogic.DoSOLSettlement = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "SettlementLogic._DoSOLSettlement"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_._BuildSOLSettlementUIList
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.Settlement
  L3_1 = L2_1
  L2_1 = L2_1.SetGameSettlementUIIDList
  L4_1 = L1_1
  L2_1(L3_1, L4_1)

  function L2_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_.Server
    L0_2 = L0_2.SettlementServer
    L0_2 = L0_2.Events
    L0_2 = L0_2.evtSettlementUILoadFinished
    L1_2 = L0_2
    L0_2 = L0_2.Invoke
    L0_2(L1_2)
  end

  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.Settlement
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSettlementStart
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L3_1(L4_1)
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = L1_1[1]
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 695-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_DoTDMSettlementPreStart]
SettlementLogic.DoTDMSettlementPreStart = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L2_1 = L0_1
  L1_1 = L0_1.HideAllPlayerActor
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.CanPlaySettlementCutScene
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE3_.Get
    L2_1 = _UPVALUE1_.GetWorld
    L2_1, L3_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1)
    L3_1 = L1_1
    L2_1 = L1_1.BindCutSceneEvent
    L2_1(L3_1)
  end
  L1_1 = _UPVALUE2_.PreloadAchievementIcon
  L1_1()
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Settlement
  L2_1 = L1_1
  L1_1 = L1_1.TriggerCreateChat
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.EnsureSettlementCutSceneCacheAsync
  return L1_1()
end

-- Original source =?, lines 710-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_DoTDMSettlement]
SettlementLogic.DoTDMSettlement = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L0_1 = ExecuteConsoleCommand
  L1_1 = _UPVALUE1_.GetGameInstance
  L1_1 = L1_1()
  L2_1 = "r.DiscardVTDecal 1"
  L3_1 = nil
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.SettlementServer
  L2_1 = L1_1
  L1_1 = L1_1.GetTDMData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.IsCommanderGame
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = _UPVALUE1_.table
      L2_1 = L2_1.insert
      L3_1 = L0_1
      L4_1 = _UPVALUE1_.UIUtil
      L4_1 = L4_1.CreateCacheInfo
      L5_1 = _UPVALUE1_.UIName2ID
      L5_1 = L5_1.TopTournament
      L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L4_1(L5_1)
      L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  end
  else
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.insert
    L3_1 = L0_1
    L4_1 = _UPVALUE1_.UIUtil
    L4_1 = L4_1.CreateCacheInfo
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.BF_Team
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L4_1(L5_1)
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  end
  L2_1 = _UPVALUE1_.table
  L2_1 = L2_1.insert
  L3_1 = L0_1
  L4_1 = _UPVALUE1_.UIUtil
  L4_1 = L4_1.CreateCacheInfo
  L5_1 = _UPVALUE1_.UIName2ID
  L5_1 = L5_1.GF_CaptureTips
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L2_1 = _UPVALUE1_.table
  L2_1 = L2_1.insert
  L3_1 = L0_1
  L4_1 = _UPVALUE1_.UIUtil
  L4_1 = L4_1.CreateCacheInfo
  L5_1 = _UPVALUE1_.UIName2ID
  L5_1 = L5_1.GF_Tips
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.BatchShowStackUI
  L4_1 = L0_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.CanPlaySettlementCutScene
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_.PreloadLevelSequenceResource
    L2_1()
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Settlement
  L2_1 = L2_1.Config
  L2_1 = L2_1.Events
  L2_1 = L2_1.evtSettlementStart
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.SettlementServer
  L3_1 = L2_1
  L2_1 = L2_1.GetTDMData
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.IsPS5Family
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _UPVALUE1_.IsXboxSeries
    L3_1 = L3_1()
  end
  if L3_1 and L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.PlayerInfo
    L5_1 = _UPVALUE1_.Server
    L5_1 = L5_1.AccountServer
    L6_1 = L5_1
    L5_1 = L5_1.GetPlayerId
    L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L5_1(L6_1)
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
    if L3_1 then
      L4_1 = L3_1.game_achievements
      if L4_1 then
        L4_1 = _UPVALUE1_.pairs
        L5_1 = L3_1.game_achievements
        L4_1, L5_1, L6_1 = L4_1(L5_1)
        for L7_1, L8_1 in L4_1, L5_1, L6_1 do
          L9_1 = _UPVALUE3_.HasPlatformAchievementOverride
          L10_1 = L8_1.id
          L9_1 = L9_1(L10_1)
          if not L9_1 then
            L9_1 = _UPVALUE1_.Module
            L9_1 = L9_1.Achievement
            L10_1 = L9_1
            L9_1 = L9_1.GrantPlatformAchievement
            L11_1 = L8_1.id
            L12_1 = 100
            L9_1(L10_1, L11_1, L12_1)
          end
        end
      end
      L4_1 = _UPVALUE3_.ProcessPlatformAchievementOverrides
      L5_1 = L3_1
      L6_1 = "TDM"
      L4_1(L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 747-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_DoRaidSettlement]
SettlementLogic.DoRaidSettlement = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = nil
  L1_1 = Server
  L1_1 = L1_1.SettlementServer
  L2_1 = L1_1
  L1_1 = L1_1.GetRaidData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.TaskSucc
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = {}
      L3_1 = UIName2ID
      L3_1 = L3_1.RaidSuccess
      L4_1 = UIName2ID
      L4_1 = L4_1.RaidTeamInfo
      L5_1 = UIName2ID
      L5_1 = L5_1.RaidTeamDetailInfo
      L2_1[1] = L3_1
      L2_1[2] = L4_1
      L2_1[3] = L5_1
      L0_1 = L2_1
  end
  else
    L2_1 = {}
    L3_1 = UIName2ID
    L3_1 = L3_1.RaidFail
    L4_1 = UIName2ID
    L4_1 = L4_1.RaidTeamInfo
    L5_1 = UIName2ID
    L5_1 = L5_1.RaidTeamDetailInfo
    L2_1[1] = L3_1
    L2_1[2] = L4_1
    L2_1[3] = L5_1
    L0_1 = L2_1
  end
  L2_1 = Facade
  L2_1 = L2_1.SoundManager
  L3_1 = L2_1
  L2_1 = L2_1.PlayUIAudioEvent
  L4_1 = "Ingame_Sound_Mute"
  L2_1(L3_1, L4_1)
  L2_1 = Module
  L2_1 = L2_1.Settlement
  L3_1 = L2_1
  L2_1 = L2_1.SetGameSettlementUIIDList
  L4_1 = L0_1
  L2_1(L3_1, L4_1)
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncShowUI
  L4_1 = L0_1[1]
  L2_1(L3_1, L4_1)
  L2_1 = Module
  L2_1 = L2_1.Settlement
  L2_1 = L2_1.Config
  L2_1 = L2_1.Events
  L2_1 = L2_1.evtSettlementStart
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
end

-- Original source =?, lines 763-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_DoArenaSettlement]
SettlementLogic.DoArenaSettlement = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L1_1 = L0_1
  L0_1 = L0_1.SetGameSettlementUIIDList
  L2_1 = {}
  L3_1 = UIName2ID
  L3_1 = L3_1.ArenaResult
  L4_1 = UIName2ID
  L4_1 = L4_1.ArenaResultDetail
  L5_1 = UIName2ID
  L5_1 = L5_1.ArenaTeamInfo
  L6_1 = UIName2ID
  L6_1 = L6_1.ArenaTeamDetailInfo
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L2_1[3] = L5_1
  L2_1[4] = L6_1
  L0_1(L1_1, L2_1)
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.AsyncShowUI
  L2_1 = UIName2ID
  L2_1 = L2_1.ArenaResult
  L0_1(L1_1, L2_1)
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtSettlementStart
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 771-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnRollSettlementPreStart]
SettlementLogic.OnRollSettlementPreStart = function()
  local L0_1, L1_1, L2_1
  L0_1 = _OnSetSettlementMapName
  L0_1()
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.AccountServer
  L1_1 = L0_1
  L0_1 = L0_1.GetStateInfo
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.InventoryServer
  L1_1 = L0_1
  L0_1 = L0_1.FetchAllItems
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.RoleInfoServer
  L1_1 = L0_1
  L0_1 = L0_1.FetchAllRoleInfo
  L0_1(L1_1)
  L0_1 = CachePlayerTitleInfoFromPlayerState
  L0_1()
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.BindSpectateEvents
  L2_1 = true
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.PreloadSOLSubUIs
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.Wait
  L1_1 = 2.0
  return L0_1(L1_1)
end

-- Original source =?, lines 784-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnSetSettlementMapName]
SettlementLogic.OnSetSettlementMapName = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = import
  L1_1 = "MapInfoSystem"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.GetInst
  L2_1 = GetGameInstance
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  if L1_1 then
    L2_1 = nil
    L3_1 = ""
    L4_1 = false
    L6_1 = L1_1
    L5_1 = L1_1.GetMapBaseInfoData
    L7_1 = L2_1
    L5_1, L6_1 = L5_1(L6_1, L7_1)
    L2_1 = L6_1
    L4_1 = L5_1
    L5_1 = _UPVALUE1_
    L6_1 = "SettlementLogic._OnSetSettlementMapName MapName ret = "
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
    if L4_1 and L2_1 then
      L5_1 = L2_1.MapName
      if L5_1 then
        L3_1 = L2_1.MapName
        L5_1 = _UPVALUE1_
        L6_1 = "SettlementLogic:_OnSetSettlementMapName MapName ="
        L7_1 = L3_1
        L5_1(L6_1, L7_1)
        L5_1 = Module
        L5_1 = L5_1.Settlement
        L5_1 = L5_1.Field
        L6_1 = L5_1
        L5_1 = L5_1.SetSOLMatchReviewMapName
        L7_1 = L3_1
        L5_1(L6_1, L7_1)
      end
    end
  end
end

-- Original source =?, lines 802-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_CommonPreGameSettlement]
SettlementLogic.CommonPreGameSettlement = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic._CommonPreGameSettlement"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.NotifyEnterSettlement
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.InventoryServer
  L1_1 = L0_1
  L0_1 = L0_1.NotifyEnterSettlement
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.BeginExtTag
  L1_1 = "EXCLUDE_Settlement"
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.BeginExclude
  L0_1()
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.AddHUDState
  L2_1 = "GHS_GlobalHideAllHUD"
  L3_1 = nil
  L4_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.AddHUDState
  L2_1 = "GHS_Settlement"
  L3_1 = nil
  L4_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE1_.import
  L1_1 = "DFMGameLoadingManager"
  L0_1 = L0_1(L1_1)
  L0_1 = L0_1.GetGameLoadingManager
  L1_1 = _UPVALUE1_.GetGameInstance
  L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.WarmUpLoadingView
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.pb
  L1_1 = L1_1.AchievementFlow
  L2_1 = L1_1
  L1_1 = L1_1.New
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.SettlementServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSOLData
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.PlayerInfo
    L3_1 = L3_1(L4_1)
  end
  if L3_1 then
    L4_1 = L3_1.game_achievements
    if L4_1 then
      L4_1 = ""
      L5_1 = _UPVALUE1_.ipairs
      L6_1 = L3_1.game_achievements
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L10_1 = L4_1
        L11_1 = L9_1.id
        L12_1 = ","
        L4_1 = L10_1 .. L11_1 .. L12_1
      end
      L6_1 = L4_1
      L5_1 = L4_1.sub
      L7_1 = 1
      L8_1 = -2
      L5_1 = L5_1(L6_1, L7_1, L8_1)
      L4_1 = L5_1
      L1_1.Achievements = L4_1
    end
  end
  L5_1 = L1_1
  L4_1 = L1_1.Request

  function L6_1(A0_2)
    local L1_2, L2_2
    if A0_2 then
      L1_2 = A0_2.code
      if L1_2 == 0 then
        L1_2 = _UPVALUE0_
        L2_2 = "report achievment flow success"
        L1_2(L2_2)
    end
    else
      L1_2 = _UPVALUE1_
      L2_2 = "report achievment flow failed"
      L1_2(L2_2)
    end
  end

  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Settlement
  L5_1 = L4_1
  L4_1 = L4_1.OpenSettlementBackgroundVideo
  return L4_1(L5_1)
end

-- Original source =?, lines 846-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnGameSettlementEnd].<upvalue:(*no name)>
SettlementLogic.OnGameSettlementEnd__L846_864 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = GetGameLoadingManager
  L1_1 = _UPVALUE1_.GetGameInstance
  L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L1_1 = _UPVALUE2_
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.GetGamePlayerMode
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE3_.EGPLD_NONE
  L3_1 = _UPVALUE4_.GamePlayMode_Conquest
  if L3_1 ~= L1_1 then
    L3_1 = _UPVALUE4_.GamePlayMode_Breakthrough
    if L3_1 ~= L1_1 then
      goto lbl_19
    end
  end
  L2_1 = _UPVALUE3_.EGPLD_BattlefieldHall
  goto lbl_26
  ::lbl_19::
  L3_1 = _UPVALUE4_.GamePlayMode_SOL
  if L3_1 ~= L1_1 then
    L3_1 = _UPVALUE4_.GamePlayMode_Raid
    if L3_1 ~= L1_1 then
      goto lbl_26
    end
  end
  L2_1 = _UPVALUE3_.EGPLD_SOLHall
  ::lbl_26::
  L3_1 = _UPVALUE5_
  L4_1 = "LoadingView: GPMode & Dest: "
  L5_1 = _UPVALUE1_.tostring
  L6_1 = L1_1
  L5_1 = L5_1(L6_1)
  L6_1 = " "
  L7_1 = _UPVALUE1_.tostring
  L8_1 = L2_1
  L7_1 = L7_1(L8_1)
  L4_1 = L4_1 .. L5_1 .. L6_1 .. L7_1
  L3_1(L4_1)
  return L2_1
end

-- Original source =?, lines 866-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_SettlementManagerSettlementEndBroadcast]
SettlementLogic.SettlementManagerSettlementEndBroadcast = function()
  local L0_1, L1_1, L2_1
  L0_1 = Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "settlementMgrIns is nil!"
    L1_1(L2_1)
    return
  end
  L2_1 = L0_1
  L1_1 = L0_1.SettlementEndBroadcast
  L1_1(L2_1)
end

-- Original source =?, lines 877-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnGameSettlementEnd]
SettlementLogic.OnGameSettlementEnd__L877_950 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic._OnGameSettlementEnd"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L1_1 = L0_1
  L0_1 = L0_1.CloseSettlementBackgroundVideo
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.ClearLevelSequenceAndFocusLocation
  L0_1()
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ResetGameSettlementAll
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L1_1 = L0_1
  L0_1 = L0_1._ClearSettlementState
  L0_1(L1_1)
  L0_1 = _UPVALUE3_.EndExtTag
  L1_1 = "EXCLUDE_Settlement"
  L0_1(L1_1)
  L0_1 = _UPVALUE3_.EndExclude
  L0_1()
  L0_1 = _UPVALUE1_.UGameplayStatics
  L0_1 = L0_1.GetGameState
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1, L4_1, L5_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.isvalid
    L2_1 = L0_1.BreakthroughNotifyReceiveComponent
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = L0_1.BreakthroughNotifyReceiveComponent
      L2_1 = L1_1
      L1_1 = L1_1.StopLoadingVO
      L1_1(L2_1)
      L1_1 = _UPVALUE4_
      L2_1 = "SettlementLogic._OnGameSettlementEnd StopLoadingVO"
      L1_1(L2_1)
    end
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.SoundManager
  L2_1 = L1_1
  L1_1 = L1_1.StopUIAudioEvent
  L3_1 = _UPVALUE1_.DFMAudioRes
  L3_1 = L3_1.MusicSOLSettlementWin
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.SoundManager
  L2_1 = L1_1
  L1_1 = L1_1.StopUIAudioEvent
  L3_1 = _UPVALUE1_.DFMAudioRes
  L3_1 = L3_1.MusicSOLSettlementLose
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.SoundManager
  L2_1 = L1_1
  L1_1 = L1_1.StopUIAudioEvent
  L3_1 = _UPVALUE1_.DFMAudioRes
  L3_1 = L3_1.UISettlementNumberLoop
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.SoundManager
  L2_1 = L1_1
  L1_1 = L1_1.StopUIAudioEvent
  L3_1 = _UPVALUE1_.DFMAudioRes
  L3_1 = L3_1.UISettlementBarLoop
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.SoundManager
  L2_1 = L1_1
  L1_1 = L1_1.StopUIAudioEvent
  L3_1 = _UPVALUE1_.DFMAudioRes
  L3_1 = L3_1.MusicBFSettlementWin
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.SoundManager
  L2_1 = L1_1
  L1_1 = L1_1.StopUIAudioEvent
  L3_1 = _UPVALUE1_.DFMAudioRes
  L3_1 = L3_1.MusicBFSettlementFail
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.SoundManager
  L2_1 = L1_1
  L1_1 = L1_1.PlayUIAudioEvent
  L3_1 = _UPVALUE1_.DFMAudioRes
  L3_1 = L3_1.IngameSoundOff
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.CloseAllPopUI
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsInFrontEnd
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _UPVALUE5_.GetGameLoadingManager
    L2_1 = _UPVALUE1_.GetGameInstance
    L2_1, L3_1, L4_1, L5_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
    L2_1 = _ENV
    L3_1 = "SettlementLogic._OnGameSettlementEnd UDFMGameLoadingManager"
    L4_1 = _UPVALUE5_
    L2_1(L3_1, L4_1)
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.EnableNewDFLoading
      L2_1 = L2_1(L3_1)
      if not L2_1 then
        L2_1 = _UPVALUE1_.LuaGlobalEvents
        L2_1 = L2_1.evtStartPreshowLoadingView
        L3_1 = L2_1
        L2_1 = L2_1.Invoke
        L4_1 = _UPVALUE6_
        L4_1, L5_1 = L4_1()
        L2_1(L3_1, L4_1, L5_1)
      end
      L3_1 = L1_1
      L2_1 = L1_1.PrepareReleaseGameResource
      L2_1(L3_1)
    end
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.EGameFlowStageType
  L2_1 = L2_1.GameSettlement
  if L1_1 == L2_1 then
    L2_1 = _UPVALUE7_
    L3_1 = "SettlementLogic._OnGameSettlementEnd, current gameflow GameSettlement"
    L2_1(L3_1)
    L2_1 = _UPVALUE2_._SettlementManagerSettlementEndBroadcast
    L2_1()
    L2_1 = _UPVALUE8_.WaitNextGameflowLeave
    L3_1 = _UPVALUE1_.EGameFlowStageType
    L3_1 = L3_1.GameSettlement
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1
    L2_1 = L2_1.Then
    
    function L4_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2
      L1_2 = _UPVALUE0_
      L2_2 = "SettlementLogic._OnGameSettlementEnd stage2:"
      L3_2 = _UPVALUE1_.__DebugOnly_GameFlowName
      L4_2 = A0_2
      L3_2, L4_2 = L3_2(L4_2)
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = _UPVALUE2_.WaitNextGameflowEnter
      return L1_2()
    end
    
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = L2_1
    L2_1 = L2_1.Then
    
    function L4_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2
      L1_2 = _UPVALUE0_
      L2_2 = "SettlementLogic._OnGameSettlementEnd stage3:"
      L3_2 = _UPVALUE1_.__DebugOnly_GameFlowName
      L4_2 = A0_2
      L3_2, L4_2 = L3_2(L4_2)
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = _UPVALUE2_._OnLeaveGameSettlementComplete
      L1_2()
    end
    
    L2_1(L3_1, L4_1)
  else
    L2_1 = _UPVALUE9_
    L3_1 = "SettlementLogic._OnGameSettlementEnd expected gameflow GameSettlement, got "
    L4_1 = _UPVALUE1_.__DebugOnly_GameFlowName
    L5_1 = L1_1
    L4_1, L5_1 = L4_1(L5_1)
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE2_._SettlementManagerSettlementEndBroadcast
    L2_1()
    L2_1 = _UPVALUE2_._OnLeaveGameSettlementComplete
    L2_1()
  end
end

-- Original source =?, lines 953-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnLeaveGameSettlementComplete]
SettlementLogic.OnLeaveGameSettlementComplete = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "[aidenliao] SettlementLogic._OnLeaveGameSettlementComplete"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L1_1 = L0_1
  L0_1 = L0_1.OnSettlementEnd
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Timer
  L0_1 = L0_1.DelayCall
  L1_1 = 0.5

  function L2_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = _UPVALUE0_.Facade
    L0_2 = L0_2.GameFlowManager
    L1_2 = L0_2
    L0_2 = L0_2.RemoveHUDState
    L2_2 = "GHS_GlobalHideAllHUD"
    L3_2 = false
    L4_2 = true
    L0_2(L1_2, L2_2, L3_2, L4_2)
    L0_2 = _UPVALUE0_.Facade
    L0_2 = L0_2.GameFlowManager
    L1_2 = L0_2
    L0_2 = L0_2.RemoveHUDState
    L2_2 = "GHS_Settlement"
    L3_2 = false
    L4_2 = true
    L0_2(L1_2, L2_2, L3_2, L4_2)
  end

  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Settlement
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.ProtoManager
  L1_1 = L0_1
  L0_1 = L0_1.ResetSystemReconnectState
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.LogAnalysisTool
  L0_1 = L0_1.SetIsInGame
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.LogAnalysisTool
  L0_1 = L0_1.SendAllInGameData
  L0_1()
  L0_1 = _UPVALUE2_
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.GetGamePlayerMode
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE3_.GamePlayMode_Conquest
  if L1_1 ~= L0_1 then
    L1_1 = _UPVALUE3_.GamePlayMode_Breakthrough
    if L1_1 ~= L0_1 then
      goto lbl_39
    end
  end
  L1_1 = _UPVALUE4_.UnLoadCurrentMap
  L1_1()
  ::lbl_39::
end

-- Original source =?, lines 984-989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:InvokeGameNotifyCloseNetDirver]
SettlementLogic.InvokeGameNotifyCloseNetDirver = function()
  local L0_1, L1_1, L2_1
  L0_1 = Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.OnSettlementPreUnloadGameLevels
    L1_1(L2_1)
  end
end

-- Original source =?, lines 991-1011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:NeedToUnLoadMap]
SettlementLogic.NeedToUnLoadMap = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = IsXSS
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = IsPS5Basic
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_48
    end
  end
  L0_1 = _UPVALUE1_
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.IsSOLMode
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = string
    L0_1 = L0_1.starts_with
    L1_1 = _UPVALUE2_.GetWorldName
    L2_1 = GetWorld
    L2_1, L3_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = "AZ-5"
    L0_1 = L0_1(L1_1, L2_1)
    if L0_1 then
      L0_1 = _UPVALUE3_
      L1_1 = "[Hotfix]XSS/PS5 NeedToUnLoadMap:"
      L2_1 = _UPVALUE2_.GetWorldName
      L3_1 = GetWorld
      L3_1 = L3_1()
      L2_1, L3_1 = L2_1(L3_1)
      L0_1(L1_1, L2_1, L3_1)
      L0_1 = true
      return L0_1
    end
    L0_1 = IsXSS
    L0_1 = L0_1()
    if L0_1 then
      L0_1 = _UPVALUE3_
      L1_1 = "[Hotfix]XSS NeedToUnLoadMap:"
      L2_1 = _UPVALUE2_.GetWorldName
      L3_1 = GetWorld
      L3_1 = L3_1()
      L2_1, L3_1 = L2_1(L3_1)
      L0_1(L1_1, L2_1, L3_1)
      L0_1 = true
      return L0_1
    end
  end
  ::lbl_48::
  L0_1 = _UPVALUE1_
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.IsSOLMode
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = Facade
    L0_1 = L0_1.UIManager
    L1_1 = L0_1
    L0_1 = L0_1.CycleSyncIsLowMemoryState
    L0_1 = L0_1(L1_1)
    if not L0_1 then
      L0_1 = false
      return L0_1
    end
  end
  L0_1 = true
  return L0_1
end

-- Original source =?, lines 1013-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:UnLoadCurrentMap]
SettlementLogic.UnLoadCurrentMap = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = NeedToUnLoadMap
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE1_.ACTIVE_UNLOAD_MAP
  if L0_1 then
    L0_1 = _UPVALUE2_.IsHD
    L0_1 = L0_1()
    if L0_1 then
      L0_1 = _UPVALUE2_.IsXSS
      L0_1 = L0_1()
      if not L0_1 then
        L0_1 = _UPVALUE2_.IsPS5Basic
        L0_1 = L0_1()
        if not L0_1 then
          goto lbl_63
        end
      end
    end
    L0_1 = _UPVALUE2_.isvalid
    L1_1 = _UPVALUE2_.GetWorld
    L1_1 = L1_1()
    L1_1 = L1_1.WorldComposition
    L0_1 = L0_1(L1_1)
    if L0_1 then
      L0_1 = _UPVALUE3_.Get
      L1_1 = _UPVALUE2_.GetWorld
      L1_1, L2_1, L3_1, L4_1 = L1_1()
      L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1)
      L2_1 = L0_1
      L1_1 = L0_1.OnSettlementPreUnloadGameLevels
      L1_1(L2_1)
      L1_1 = _UPVALUE4_
      L2_1 = "[xxww] SettlementLogic.UnLoadCurrentMap"
      L1_1(L2_1)
      L1_1 = _UPVALUE2_.GetWorld
      L1_1 = L1_1()
      L1_1 = L1_1.WorldComposition
      L2_1 = L1_1
      L1_1 = L1_1.UseStreamingSettings
      L3_1 = "Iris_Entry"
      L4_1 = {}
      L1_1(L2_1, L3_1, L4_1)
      L1_1 = _UPVALUE2_.Facade
      L1_1 = L1_1.UIManager
      L2_1 = L1_1
      L1_1 = L1_1.CycleSyncIsLowMemoryState
      L1_1 = L1_1(L2_1)
      if not L1_1 then
        L1_1 = _UPVALUE2_.IsXSS
        L1_1 = L1_1()
        if not L1_1 then
          L1_1 = _UPVALUE2_.IsPS5Basic
          L1_1 = L1_1()
          if not L1_1 then
            goto lbl_63
          end
        end
      end
      L1_1 = _UPVALUE4_
      L2_1 = "[xxww] SettlementLogic.UnLoadCurrentMap ULuaExtension.ForceGC()"
      L1_1(L2_1)
      L1_1 = _UPVALUE5_.ForceGC
      L1_1()
    end
  end
  ::lbl_63::
end

-- Original source =?, lines 1034-1042.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:GetCommanderGameContributorName]
SettlementLogic.GetCommanderGameContributorName = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = table
  L1_1 = L1_1.isempty
  L2_1 = Module
  L2_1 = L2_1.Settlement
  L2_1 = L2_1.Field
  L2_1 = L2_1.contributionTypeToName
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.TableManager
    L2_1 = L1_1
    L1_1 = L1_1.GetTable
    L3_1 = "BattleField/OutstandingContributionTable"
    L1_1 = L1_1(L2_1, L3_1)
    L2_1 = pairs
    L3_1 = L1_1
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = Module
      L7_1 = L7_1.Settlement
      L7_1 = L7_1.Field
      L7_1 = L7_1.contributionTypeToName
      L8_1 = L6_1.OutStandingContributionType
      L9_1 = L6_1.ContributorName
      L7_1[L8_1] = L9_1
    end
  end
  L1_1 = Module
  L1_1 = L1_1.Settlement
  L1_1 = L1_1.Field
  L1_1 = L1_1.contributionTypeToName
  L1_1 = L1_1[A0_1]
  return L1_1
end

-- Original source =?, lines 1044-1080.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:GetCommanderGameMotto]
SettlementLogic.GetCommanderGameMotto = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = {}
  L3_1 = {}
  L4_1 = Facade
  L4_1 = L4_1.TableManager
  L5_1 = L4_1
  L4_1 = L4_1.GetTable
  L6_1 = "CommanderGameMotto"
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = pairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    if A1_1 then
      L10_1 = L9_1.WinText
      if L10_1 ~= "" then
        L10_1 = table
        L10_1 = L10_1.insert
        L11_1 = L2_1
        L12_1 = L9_1.ID
        L10_1(L11_1, L12_1)
        L10_1 = L9_1.ID
        L11_1 = tostring
        L12_1 = L9_1.WinText
        L11_1 = L11_1(L12_1)
        L3_1[L10_1] = L11_1
      end
    else
      L10_1 = L9_1.LoseText
      if L10_1 ~= "" then
        L10_1 = table
        L10_1 = L10_1.insert
        L11_1 = L2_1
        L12_1 = L9_1.ID
        L10_1(L11_1, L12_1)
        L10_1 = L9_1.ID
        L11_1 = tostring
        L12_1 = L9_1.LoseText
        L11_1 = L11_1(L12_1)
        L3_1[L10_1] = L11_1
      end
    end
  end
  L5_1 = table
  L5_1 = L5_1.sort
  L6_1 = L2_1

  function L7_1(A0_2, A1_2)
    local L2_2
    if A0_2 == A1_2 or A0_2 == nil or A1_2 == nil then
      L2_2 = false
      return L2_2
    end
    L2_2 = A0_2 < A1_2
    return L2_2
  end

  L5_1(L6_1, L7_1)
  L5_1 = 0
  if not A1_1 or not A0_1 then
    L6_1 = math
    L6_1 = L6_1.floor
    L7_1 = A0_1 / 10
    L6_1 = L6_1(L7_1)
    A0_1 = L6_1
  end
  L6_1 = 0
  while 0 < A0_1 and L5_1 < 10 do
    L7_1 = A0_1 % 10
    L6_1 = L6_1 + L7_1
    L7_1 = math
    L7_1 = L7_1.floor
    L8_1 = A0_1 / 100
    L7_1 = L7_1(L8_1)
    A0_1 = L7_1
    L5_1 = L5_1 + 1
  end
  L7_1 = #L2_1
  L7_1 = L6_1 % L7_1
  L7_1 = L7_1 + 1
  L8_1 = L2_1[L7_1]
  L8_1 = L3_1[L8_1]
  return L8_1
end

-- Original source =?, lines 1082-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnHasTeammatePropInSOLSettlement]
SettlementLogic.OnHasTeammatePropInSOLSettlement = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L1_1 = L0_1
  L0_1 = L0_1.GetSOLData
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1 or L1_1
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.EndGameInfo
    L1_1 = L1_1(L2_1)
  end
  L2_1 = L0_1 or L2_1
  if L0_1 then
    L3_1 = L0_1
    L2_1 = L0_1.TeammateArray
    L2_1 = L2_1(L3_1)
  end
  if not L1_1 or not L2_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = false
  L4_1 = {}
  L5_1 = pairs
  L6_1 = L2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L9_1
    L11_1 = table
    L11_1 = L11_1.insert
    L12_1 = L4_1
    L13_1 = L10_1.basic_info
    L13_1 = L13_1.player_id
    L11_1(L12_1, L13_1)
  end
  L5_1 = ipairs
  L6_1 = L1_1.carry_out_props
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = ipairs
    L11_1 = L9_1.load_props
    L10_1, L11_1, L12_1 = L10_1(L11_1)
    for L13_1, L14_1 in L10_1, L11_1, L12_1 do
      L15_1 = table
      L15_1 = L15_1.contains
      L16_1 = L4_1
      L17_1 = L14_1.bind_player
      L15_1 = L15_1(L16_1, L17_1)
      if L15_1 then
        L3_1 = true
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 1110-1114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:PreloadLevelSequenceResource].<upvalue:(*no name)>
SettlementLogic.PreloadLevelSequenceResource = function()
  local L0_1, L1_1, L2_1
  L0_1 = next
  L1_1 = Module
  L1_1 = L1_1.Settlement
  L1_1 = L1_1.Field
  L1_1 = L1_1.sector2LevelSequence
  L0_1 = L0_1(L1_1)
  L0_1 = L0_1 ~= nil
  L1_1 = next
  L2_1 = Module
  L2_1 = L2_1.Settlement
  L2_1 = L2_1.Field
  L2_1 = L2_1.sector2FocusLocation
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1 ~= nil
  L2_1 = L0_1 or L2_1
  if L0_1 then
    L2_1 = L1_1
  end
  return L2_1
end

-- Original source =?, lines 1116-1120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:CanPlaySettlementCutScene]
SettlementLogic.CanPlaySettlementCutScene = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.IsTDMMode
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L0_1 = _UPVALUE1_.Server
    L0_1 = L0_1.MatchServer
    L1_1 = L0_1
    L0_1 = L0_1.IsInTDMGameMode
    L0_1 = L0_1(L1_1)
  end
  L1_1 = _UPVALUE2_.IsSkipLoadingLevelsDuringSettlement
  L1_1 = L1_1()
  L1_1 = not L1_1
  L2_1 = L0_1 or L2_1
  if L0_1 then
    L2_1 = L1_1
  end
  return L2_1
end

-- Original source =?, lines 1122-1124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:CheckNeedToEarlyLoadLevel].<upvalue:(*no name)>
SettlementLogic.CheckNeedToEarlyLoadLevel = function()
  local L0_1, L1_1
  L0_1 = CanPlaySettlementCutScene
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_
    L0_1 = L0_1()
    L0_1 = not L0_1
  end
  return L0_1
end

-- Original source =?, lines 1126-1139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:TryBuildCutSceneCacheFromDataTable].<upvalue:(*no name)>
SettlementLogic.TryBuildCutSceneCacheFromDataTable = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  if A0_1 == nil then
    L1_1 = nil
    return L1_1
  end
  L1_1 = type
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 == "string" then
    return A0_1
  end
  L1_1 = nil
  L2_1 = _UPVALUE1_.BreakSoftObjectPath
  L3_1 = A0_1
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 and L2_1 ~= "" then
    return L2_1
  end
  L3_1 = nil
  return L3_1
end

-- Original source =?, lines 1143-1153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:GetCutSceneFocusLocations]
SettlementLogic.GetCutSceneFocusLocations = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = GetWorldName
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1, L4_1, L5_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  if L0_1 ~= "" then
    L1_1 = _UPVALUE1_.string
    L1_1 = L1_1.split
    L2_1 = L0_1
    L3_1 = "_"
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L2_1 = #L1_1
      if 1 < L2_1 then
        L2_1 = _UPVALUE1_.string
        L2_1 = L2_1.lower
        L3_1 = L1_1[1]
        L2_1 = L2_1(L3_1)
        L0_1 = L2_1
        L2_1 = _UPVALUE1_.Facade
        L2_1 = L2_1.TableManager
        L3_1 = L2_1
        L2_1 = L2_1.GetRowByKey
        L4_1 = "MapName2FocusPoint"
        L5_1 = L0_1
        L2_1 = L2_1(L3_1, L4_1, L5_1)
        L3_1 = L2_1 or L3_1
        if L2_1 then
          L3_1 = L2_1.FocusPointArray
        end
        return L3_1
      end
    end
  end
end

-- Original source =?, lines 1155-1165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:GetCutLevelSequenceArrayFromDataTable]
SettlementLogic.GetCutLevelSequenceArrayFromDataTable = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = GetWorldName
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1, L4_1, L5_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  if L0_1 ~= "" then
    L1_1 = _UPVALUE1_.string
    L1_1 = L1_1.split
    L2_1 = L0_1
    L3_1 = "_"
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L2_1 = #L1_1
      if 1 < L2_1 then
        L2_1 = _UPVALUE1_.string
        L2_1 = L2_1.lower
        L3_1 = L1_1[1]
        L2_1 = L2_1(L3_1)
        L0_1 = L2_1
        L2_1 = _UPVALUE1_.Facade
        L2_1 = L2_1.TableManager
        L3_1 = L2_1
        L2_1 = L2_1.GetRowByKey
        L4_1 = "MapName2FocusPoint"
        L5_1 = L0_1
        L2_1 = L2_1(L3_1, L4_1, L5_1)
        L3_1 = L2_1 or L3_1
        if L2_1 then
          L3_1 = L2_1.LevelSequenceArray
        end
        return L3_1
      end
    end
  end
end

-- Original source =?, lines 1167-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:TryBuildCutSceneCacheFromDataTable]
SettlementLogic.TryBuildCutSceneCacheFromDataTable__L1167_1208 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = _ENV
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = false
    return L0_1
  end
  L0_1 = _UPVALUE1_.GetCutSceneFocusLocations
  L0_1 = L0_1()
  L1_1 = _UPVALUE1_.GetCutLevelSequenceArrayFromDataTable
  L1_1 = L1_1()
  if L0_1 == nil and L1_1 == nil then
    L2_1 = false
    return L2_1
  end
  if L0_1 then
    L2_1 = #L0_1
    L3_1 = 1
    L4_1 = L2_1
    L5_1 = 1
    for L6_1 = L3_1, L4_1, L5_1 do
      L7_1 = L0_1[L6_1]
      if L7_1 then
        L8_1 = _UPVALUE2_.Module
        L8_1 = L8_1.Settlement
        L8_1 = L8_1.Field
        L8_1 = L8_1.sector2FocusLocation
        L8_1[L6_1] = L7_1
      end
    end
  end
  if L1_1 then
    L2_1 = #L1_1
    L3_1 = 1
    L4_1 = L2_1
    L5_1 = 1
    for L6_1 = L3_1, L4_1, L5_1 do
      L7_1 = L1_1[L6_1]
      L8_1 = _UPVALUE3_
      L9_1 = L7_1
      L8_1 = L8_1(L9_1)
      if L8_1 and L8_1 ~= "" then
        L9_1 = _UPVALUE2_.Module
        L9_1 = L9_1.Settlement
        L9_1 = L9_1.Field
        L9_1 = L9_1.sector2LevelSequence
        L9_1[L6_1] = L8_1
      end
    end
  end
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.Settlement
  L2_1 = L2_1.Field
  L2_1.mapIdTagSector = nil
  L2_1 = _UPVALUE4_
  L2_1 = L2_1()
  L3_1 = _UPVALUE5_
  L4_1 = "SettlementLogic.TryBuildCutSceneCacheFromDataTable"
  L5_1 = L2_1
  L6_1 = _UPVALUE2_.table
  L6_1 = L6_1.nums
  L7_1 = _UPVALUE2_.Module
  L7_1 = L7_1.Settlement
  L7_1 = L7_1.Field
  L7_1 = L7_1.sector2LevelSequence
  L6_1 = L6_1(L7_1)
  L7_1 = _UPVALUE2_.table
  L7_1 = L7_1.nums
  L8_1 = _UPVALUE2_.Module
  L8_1 = L8_1.Settlement
  L8_1 = L8_1.Field
  L8_1 = L8_1.sector2FocusLocation
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  return L2_1
end

-- Original source =?, lines 1214-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:LoadDataFromSequenceActor]
SettlementLogic.LoadDataFromSequenceActor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentMapId
  L1_1 = L1_1(L2_1)
  L2_1 = "mapid="
  L3_1 = L1_1
  L2_1 = L2_1 .. L3_1
  L3_1 = _UPVALUE1_.pairs
  L4_1 = A0_1.Tags
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE1_.string
    L8_1 = L8_1.sub_start
    L9_1 = L7_1
    L10_1 = "EndMatchS"
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L9_1 = _UPVALUE1_.tonumber
      L10_1 = L8_1
      L9_1 = L9_1(L10_1)
      L8_1 = L9_1
      if 0 < L8_1 then
        L9_1 = nil
        L10_1 = _UPVALUE1_.Module
        L10_1 = L10_1.Settlement
        L10_1 = L10_1.Field
        L10_1 = L10_1.sector2LevelSequence
        L11_1 = _UPVALUE2_.BreakSoftObjectPath
        L12_1 = A0_1.LevelSequence
        L13_1 = L9_1
        L11_1 = L11_1(L12_1, L13_1)
        L10_1[L8_1] = L11_1
        L11_1 = A0_1
        L10_1 = A0_1.ActorHasTag
        L12_1 = L2_1
        L10_1 = L10_1(L11_1, L12_1)
        if L10_1 then
          L10_1 = _UPVALUE1_.Module
          L10_1 = L10_1.Settlement
          L10_1 = L10_1.Field
          L10_1.mapIdTagSector = L8_1
        end
        L10_1 = _UPVALUE3_
        L11_1 = "SettlementLogic.LoadDataFromSequenceActor load level sequence"
        L12_1 = L8_1
        L13_1 = _UPVALUE1_.Module
        L13_1 = L13_1.Settlement
        L13_1 = L13_1.Field
        L13_1 = L13_1.sector2LevelSequence
        L13_1 = L13_1[L8_1]
        L14_1 = _UPVALUE1_.Module
        L14_1 = L14_1.Settlement
        L14_1 = L14_1.Field
        L14_1 = L14_1.mapIdTagSector
        L10_1(L11_1, L12_1, L13_1, L14_1)
      end
      break
    end
  end
end

-- Original source =?, lines 1239-1253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:LoadDataFromFocusActor]
SettlementLogic.LoadDataFromFocusActor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = pairs
  L2_1 = A0_1.Tags
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = string
    L6_1 = L6_1.sub_start
    L7_1 = L5_1
    L8_1 = "EndMatchS"
    L6_1 = L6_1(L7_1, L8_1)
    if L6_1 then
      L7_1 = tonumber
      L8_1 = L6_1
      L7_1 = L7_1(L8_1)
      L6_1 = L7_1
      if 0 < L6_1 then
        L8_1 = A0_1
        L7_1 = A0_1.K2_GetActorLocation
        L7_1 = L7_1(L8_1)
        L8_1 = UGameplayStatics
        L8_1 = L8_1.RebaseLocalOriginOntoZero
        L9_1 = A0_1
        L10_1 = L7_1
        L8_1 = L8_1(L9_1, L10_1)
        L9_1 = Module
        L9_1 = L9_1.Settlement
        L9_1 = L9_1.Field
        L9_1 = L9_1.sector2FocusLocation
        L10_1 = FVector
        L11_1 = L8_1.X
        L12_1 = L8_1.Y
        L13_1 = L8_1.Z
        L10_1 = L10_1(L11_1, L12_1, L13_1)
        L9_1[L6_1] = L10_1
        L9_1 = _UPVALUE1_
        L10_1 = "SettlementLogic.LoadDataFromFocusActor load focus location"
        L11_1 = L6_1
        L12_1 = L7_1
        L13_1 = L8_1
        L9_1(L10_1, L11_1, L12_1, L13_1)
      end
      break
    end
  end
end

-- Original source =?, lines 1255-1313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:EnsureSettlementCutSceneCacheAsync].<upvalue:(*no name)>
SettlementLogic.EnsureSettlementCutSceneCacheAsync = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = New
  L0_1 = L0_1()
  L1_1 = _UPVALUE1_
  L2_1 = "SettlementLogic.TryBuildCutSceneCacheFromLoadedLevelAsync start load SettlementCutscene level"
  L1_1(L2_1)

  function L1_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
    L2_2 = _UPVALUE0_.EOperateStreamLevelReason
    L2_2 = L2_2.Success
    if A1_2 == L2_2 then
      L2_2 = _UPVALUE1_
      L3_2 = "SettlementLogic.TryBuildCutSceneCacheFromLoadedLevelAsync load succeeded"
      L2_2(L3_2)
      L2_2 = nil
      L3_2 = _UPVALUE0_.UGameplayStatics
      L3_2 = L3_2.GetAllActorsOfClass
      L4_2 = _UPVALUE0_.GetWorld
      L4_2 = L4_2()
      L5_2 = _UPVALUE2_
      L6_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L2_2 = L3_2
      L3_2 = nil
      L4_2 = _UPVALUE0_.UGameplayStatics
      L4_2 = L4_2.GetAllActorsOfClass
      L5_2 = _UPVALUE0_.GetWorld
      L5_2 = L5_2()
      L6_2 = _UPVALUE3_
      L7_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L3_2 = L4_2
      L4_2 = _UPVALUE4_
      L5_2 = L4_2
      L4_2 = L4_2.Get
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2
      L4_2 = L4_2.GetCurrentMapId
      L4_2 = L4_2(L5_2)
      L5_2 = _UPVALUE1_
      L6_2 = "SettlementLogic.LoadLevelSequenceAndFocusLocation"
      L7_2 = L4_2
      L8_2 = #L2_2
      L9_2 = #L3_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
      L5_2 = _UPVALUE0_.pairs
      L6_2 = L2_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = _UPVALUE5_.LoadDataFromSequenceActor
        L11_2 = L9_2
        L10_2(L11_2)
      end
      L5_2 = _UPVALUE0_.pairs
      L6_2 = L3_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = _UPVALUE5_.LoadDataFromFocusActor
        L11_2 = L9_2
        L10_2(L11_2)
      end
      L5_2 = _UPVALUE0_.Timer
      L5_2 = L5_2.DelayCall
      L6_2 = 0
      
      function L7_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
        
        function L0_3(A0_4, A1_4)
          local L2_4, L3_4, L4_4
          L2_4 = _UPVALUE0_
          L3_4 = "SettlementLogic.TryBuildCutSceneCacheFromLoadedLevelAsync unload finished, reason = "
          L4_4 = A1_4
          L2_4(L3_4, L4_4)
        end
        
        L1_3 = _UPVALUE1_.Facade
        L1_3 = L1_3.LevelLoadManager
        L2_3 = L1_3
        L1_3 = L1_3.AsyncOperateStreamLevels
        L3_3 = {}
        L4_3 = "SettlementCutscene"
        L3_3[1] = L4_3
        L4_3 = {}
        L5_3 = false
        L6_3 = nil
        L7_3 = L0_3
        L8_3 = false
        L9_3 = 30
        L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      end
      
      L5_2(L6_2, L7_2)
    else
      L2_2 = _UPVALUE6_
      L3_2 = "SettlementLogic.TryBuildCutSceneCacheFromLoadedLevelAsync failed, reason = "
      L4_2 = _UPVALUE0_.tostring
      L5_2 = A1_2
      L4_2 = L4_2(L5_2)
      L3_2 = L3_2 .. L4_2
      L2_2(L3_2)
    end
    L2_2 = L0_1
    L3_2 = L2_2
    L2_2 = L2_2.Resolve
    L2_2(L3_2)
  end

  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.LevelLoadManager
  L3_1 = L2_1
  L2_1 = L2_1.AsyncOperateStreamLevels
  L4_1 = {}
  L5_1 = "SettlementCutscene"
  L4_1[1] = L5_1
  L5_1 = {}
  L6_1 = true
  L7_1 = nil
  L8_1 = L1_1
  L9_1 = false
  L10_1 = 30
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L3_1 = L0_1
  L2_1 = L0_1.Timeout
  L4_1 = 10
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = L2_1
  L2_1 = L2_1.Always

  function L4_1(A0_2)
    local L1_2, L2_2
    L1_2 = TIMEOUT
    if A0_2 == L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = "SettlementLogic.TryBuildCutSceneCacheFromLoadedLevelAsync timeout"
      L1_2(L2_2)
    end
  end

  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1316-1343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:EnsureSettlementCutSceneCacheAsync]
SettlementLogic.EnsureSettlementCutSceneCacheAsync__L1316_1343 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  if L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "SettlementLogic.EnsureSettlementCutSceneCacheAsync - return existing promise"
    L0_1(L1_1)
    L0_1 = _ENV
    return L0_1
  end
  L0_1 = _UPVALUE2_
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "SettlementLogic.EnsureSettlementCutSceneCacheAsync - already cached"
    L0_1(L1_1)
    L0_1 = _UPVALUE3_.NewResolved
    return L0_1()
  end
  L0_1 = _UPVALUE4_.TryBuildCutSceneCacheFromDataTable
  L0_1()
  L0_1 = _UPVALUE2_
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "SettlementLogic.EnsureSettlementCutSceneCacheAsync - cached by TryBuildCutSceneCacheFromDataTable"
    L0_1(L1_1)
    L0_1 = _UPVALUE3_.NewResolved
    return L0_1()
  end
  L0_1 = _UPVALUE1_
  L1_1 = "SettlementLogic.EnsureSettlementCutSceneCacheAsync - start TryBuildCutSceneCacheFromLoadedLevelAsync"
  L0_1(L1_1)
  L0_1 = _UPVALUE5_
  L0_1 = L0_1()
  _ENV = L0_1
  L2_1 = L0_1
  L1_1 = L0_1.Always

  function L3_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_
    L1_2 = "SettlementLogic.EnsureSettlementCutSceneCacheAsync - async done"
    L0_2(L1_2)
    L0_2 = nil
    _ENV = L0_2
  end

  L1_1(L2_1, L3_1)
  return L0_1
end

-- Original source =?, lines 1347-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:CheckHasLuaOrDataTableConfig]
SettlementLogic.CheckHasLuaOrDataTableConfig = function()
  local L0_1, L1_1
  L0_1 = GetCutSceneFocusLocations
  L0_1 = L0_1()
  L0_1 = L0_1 ~= nil
  return L0_1
end

-- Original source =?, lines 1351-1355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:CheckNeedToEarlyLoadLevel]
SettlementLogic.CheckNeedToEarlyLoadLevel__L1351_1355 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L0_1 = L0_1()
  L1_1 = _UPVALUE1_
  L2_1 = "SettlementLogic.CheckNeedToEarlyLoadLevel"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  return L0_1
end

-- Original source =?, lines 1357-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:ClearLevelSequenceAndFocusLocation]
SettlementLogic.ClearLevelSequenceAndFocusLocation = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic.ClearLevelSequenceAndFocusLocation"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L1_1 = {}
  L0_1.sector2LevelSequence = L1_1
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L1_1 = {}
  L0_1.sector2FocusLocation = L1_1
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L0_1.mapIdTagSector = nil
end

-- Original source =?, lines 1364-1450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnTDMGetMap2CutSceneSector]
SettlementLogic.OnTDMGetMap2CutSceneSector = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L0_1 = L0_1.cutSceneSector
  if L0_1 then
    L0_1 = Module
    L0_1 = L0_1.Settlement
    L0_1 = L0_1.Field
    L0_1 = L0_1.cutSceneSector
    return L0_1
  end
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L1_1 = L0_1
  L0_1 = L0_1.GetSettlementMatchInfo
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "SettlementLogic._OnTDMGetMap2CutSceneSector matchInfo is nil"
    L1_1(L2_1)
    L1_1 = 1
    return L1_1
  end
  L1_1 = L0_1.map_id
  L2_1 = 1
  L3_1 = Server
  L3_1 = L3_1.SettlementServer
  L4_1 = L3_1
  L3_1 = L3_1.GetTDMData
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1 or L4_1
  if L3_1 then
    L5_1 = L3_1
    L4_1 = L3_1.TDMData
    L4_1 = L4_1(L5_1)
  end
  if L4_1 then
    L2_1 = L4_1.cut_scene_sector
  end
  L5_1 = L2_1
  L6_1 = "tdm_cut_scene_sector_default"
  L7_1 = _UPVALUE2_.GetCutSceneFocusLocations
  L7_1 = L7_1()
  if L7_1 then
    L8_1 = Facade
    L8_1 = L8_1.TableManager
    L9_1 = L8_1
    L8_1 = L8_1.GetRowByKey
    L10_1 = "MapID2SectorID"
    L11_1 = L1_1
    L8_1 = L8_1(L9_1, L10_1, L11_1)
    if L8_1 == nil then
      L6_1 = "MapID2SectorID_missing_fallback_cut_scene_sector"
      L9_1 = _UPVALUE1_
      L10_1 = string
      L10_1 = L10_1.format
      L11_1 = "SettlementLogic._OnTDMGetMap2CutSceneSector fail to find cut scene for mapId=%d"
      L12_1 = L1_1
      L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L10_1(L11_1, L12_1)
      L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
      L9_1 = VersionUtil
      L9_1 = L9_1.IsShipping
      L9_1 = L9_1()
      if L9_1 then
        L9_1 = VersionUtil
        L9_1 = L9_1.IsPreRelease
        L9_1 = L9_1()
      end
      if L9_1 then
        L9_1 = string
        L9_1 = L9_1.format
        L10_1 = "【错误】大战场MapId=%d找不到运镜点位，默认使用S1点位，请QA联系LD在大战场结算运镜点位配置.xlsx中配置"
        L11_1 = L1_1
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = Module
        L10_1 = L10_1.CommonTips
        L11_1 = L10_1
        L10_1 = L10_1.ShowSimpleTip
        L12_1 = L9_1
        L13_1 = 20
        L14_1 = false
        L10_1(L11_1, L12_1, L13_1, L14_1)
      end
    else
      L9_1 = L8_1.SectorID
      if 0 < L9_1 then
        L5_1 = L8_1.SectorID
        L6_1 = "MapID2SectorID.SectorID"
      else
        L9_1 = math
        L9_1 = L9_1.clamp
        L10_1 = L2_1
        L11_1 = 1
        L12_1 = #L7_1
        L9_1 = L9_1(L10_1, L11_1, L12_1)
        L5_1 = L9_1
        L6_1 = "MapID2SectorID.cut_scene_sector_clamped_by_focus"
      end
    end
  else
    L8_1 = _UPVALUE3_
    L9_1 = string
    L9_1 = L9_1.format
    L10_1 = "SettlementLogic._OnTDMGetMap2CutSceneSector no lua or datatable config for mapid=%d"
    L11_1 = L1_1
    L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L9_1(L10_1, L11_1)
    L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L8_1 = Module
    L8_1 = L8_1.Settlement
    L8_1 = L8_1.Field
    L8_1 = L8_1.mapIdTagSector
    if L8_1 then
      L8_1 = Module
      L8_1 = L8_1.Settlement
      L8_1 = L8_1.Field
      L5_1 = L8_1.mapIdTagSector
      L6_1 = "mapIdTagSector"
    else
      L8_1 = next
      L9_1 = Module
      L9_1 = L9_1.Settlement
      L9_1 = L9_1.Field
      L9_1 = L9_1.sector2LevelSequence
      L8_1 = L8_1(L9_1)
      if L8_1 then
        L8_1 = table
        L8_1 = L8_1.keys
        L9_1 = Module
        L9_1 = L9_1.Settlement
        L9_1 = L9_1.Field
        L9_1 = L9_1.sector2LevelSequence
        L8_1 = L8_1(L9_1)
        L9_1 = math
        L9_1 = L9_1.max
        L10_1 = table
        L10_1 = L10_1.unpack
        L11_1 = L8_1
        L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L10_1(L11_1)
        L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
        L10_1 = math
        L10_1 = L10_1.min
        L11_1 = table
        L11_1 = L11_1.unpack
        L12_1 = L8_1
        L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L11_1(L12_1)
        L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
        L11_1 = math
        L11_1 = L11_1.clamp
        L12_1 = L5_1
        L13_1 = L10_1
        L14_1 = L9_1
        L11_1 = L11_1(L12_1, L13_1, L14_1)
        L5_1 = L11_1
        L6_1 = "cut_scene_sector_clamped_by_level_sequence_keys"
        L11_1 = _UPVALUE3_
        L12_1 = string
        L12_1 = L12_1.format
        L13_1 = "SettlementLogic._OnTDMGetMap2CutSceneSector cutSceneSector=%d, min=%d, max=%d"
        L14_1 = L2_1
        L15_1 = L10_1
        L16_1 = L9_1
        L12_1, L13_1, L14_1, L15_1, L16_1 = L12_1(L13_1, L14_1, L15_1, L16_1)
        L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
      else
        L6_1 = "cut_scene_sector_without_cache"
        L8_1 = _UPVALUE3_
        L9_1 = string
        L9_1 = L9_1.format
        L10_1 = "SettlementLogic._OnTDMGetMap2CutSceneSector sector2LevelSequence is empty, use cutSceneSector=%d for mapid=%d"
        L11_1 = L5_1
        L12_1 = L1_1
        L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L9_1(L10_1, L11_1, L12_1)
        L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
      end
    end
  end
  L8_1 = _UPVALUE3_
  L9_1 = string
  L9_1 = L9_1.format
  L10_1 = "SettlementLogic._OnTDMGetMap2CutSceneSector finally use curSector=%d for mapid=%d source=%s cutSceneSector=%d mapIdTagSector=%s"
  L11_1 = L5_1
  L12_1 = L1_1
  L13_1 = L6_1
  L14_1 = L2_1
  L15_1 = tostring
  L16_1 = Module
  L16_1 = L16_1.Settlement
  L16_1 = L16_1.Field
  L16_1 = L16_1.mapIdTagSector
  L15_1, L16_1 = L15_1(L16_1)
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  L8_1 = Module
  L8_1 = L8_1.Settlement
  L8_1 = L8_1.Field
  L8_1.cutSceneSector = L5_1
  return L5_1
end

-- Original source =?, lines 1452-1482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:FocusSettlementCutScene]
SettlementLogic.FocusSettlementCutScene = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = setdefault
  L3_1 = A0_1
  L4_1 = 0
  L2_1 = L2_1(L3_1, L4_1)
  A0_1 = L2_1
  L2_1 = _UPVALUE1_.Get
  L3_1 = GetWorld
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L3_1 = Module
  L3_1 = L3_1.Settlement
  L3_1 = L3_1.Field
  L3_1 = L3_1.sector2FocusLocation
  L3_1 = L3_1[A1_1]
  L4_1 = L3_1 ~= nil
  if not L4_1 then
    L5_1 = FVector
    L3_1 = L5_1.ZeroVector
  end
  if not L4_1 then
    L5_1 = _UPVALUE2_
    L6_1 = string
    L6_1 = L6_1.format
    L7_1 = "SettlementLogic.FocusSettlementCutScene fail to find focus location for map_id=%d curSector=%d"
    L8_1 = A0_1
    L9_1 = A1_1
    L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1, L8_1, L9_1)
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
    L5_1 = VersionUtil
    L5_1 = L5_1.IsShipping
    L5_1 = L5_1()
    if L5_1 then
      L5_1 = VersionUtil
      L5_1 = L5_1.IsPreRelease
      L5_1 = L5_1()
    end
    if L5_1 then
      L5_1 = string
      L5_1 = L5_1.format
      L6_1 = "【错误】大战场MapId=%d找不到S%d对应的FocusActor，可能导致运镜场景模糊，请QA联系LD在SettlementCutScene.umap中更正配置"
      L7_1 = A0_1
      L8_1 = A1_1
      L5_1 = L5_1(L6_1, L7_1, L8_1)
      L6_1 = Module
      L6_1 = L6_1.CommonTips
      L7_1 = L6_1
      L6_1 = L6_1.ShowSimpleTip
      L8_1 = L5_1
      L9_1 = 20
      L10_1 = false
      L6_1(L7_1, L8_1, L9_1, L10_1)
    end
  else
    L6_1 = L3_1
    L5_1 = L3_1.IsNearlyZero
    L7_1 = 0.01
    L5_1 = L5_1(L6_1, L7_1)
    if L5_1 then
      L5_1 = _UPVALUE2_
      L6_1 = string
      L6_1 = L6_1.format
      L7_1 = "SettlementLogic.FocusSettlementCutScene find focus location is zero for map_id=%d curSector=%d"
      L8_1 = A0_1
      L9_1 = A1_1
      L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1, L8_1, L9_1)
      L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
      L5_1 = VersionUtil
      L5_1 = L5_1.IsShipping
      L5_1 = L5_1()
      if L5_1 then
        L5_1 = VersionUtil
        L5_1 = L5_1.IsPreRelease
        L5_1 = L5_1()
      end
      if L5_1 then
        L5_1 = string
        L5_1 = L5_1.format
        L6_1 = "【错误】大战场MapId=%d S%d对应的FocusActor位置为原点，可能导致运镜场景模糊，请QA联系LD在SettlementCutScene.umap中更正配置"
        L7_1 = A0_1
        L8_1 = A1_1
        L5_1 = L5_1(L6_1, L7_1, L8_1)
        L6_1 = Module
        L6_1 = L6_1.CommonTips
        L7_1 = L6_1
        L6_1 = L6_1.ShowSimpleTip
        L8_1 = L5_1
        L9_1 = 20
        L10_1 = false
        L6_1(L7_1, L8_1, L9_1, L10_1)
      end
    else
      L5_1 = _UPVALUE3_
      L6_1 = string
      L6_1 = L6_1.format
      L7_1 = "SettlementLogic.FocusSettlementCutScene find focus location for map_id=%d curSector=%d"
      L8_1 = A0_1
      L9_1 = A1_1
      L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1, L8_1, L9_1)
      L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
    end
  end
  L5_1 = _UPVALUE4_.IsUseLevelMemoryOpt
  L5_1 = L5_1()
  if L5_1 then
    L5_1 = GetWorld
    L5_1 = L5_1()
    L5_1 = L5_1.WorldComposition
    L6_1 = L5_1
    L5_1 = L5_1.FlushStreaming
    L7_1 = _UPVALUE5_.Tradeoff
    L8_1 = _UPVALUE6_.Major
    L9_1 = {}
    L10_1 = L3_1
    L9_1[1] = L10_1
    L5_1(L6_1, L7_1, L8_1, L9_1)
  else
    L6_1 = L2_1
    L5_1 = L2_1.SetSceneFocus
    L7_1 = L3_1
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 1484-1528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:BeginSettlementCutScene]
SettlementLogic.BeginSettlementCutScene = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsSkipLoadingLevelsDuringSettlement
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L1_1 = nil
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.SettlementServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSettlementMatchInfo
  L2_1 = L2_1(L3_1)
  L1_1 = L2_1 or L1_1
  if L2_1 then
    L1_1 = L2_1.map_id
  end

  function L2_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Settlement
    L0_2 = L0_2.Field
    L0_2 = L0_2.sector2LevelSequence
    L1_2 = A0_1
    L0_2 = L0_2[L1_2]
    if not L0_2 then
      L1_2 = _UPVALUE2_
      L2_2 = _UPVALUE0_.string
      L2_2 = L2_2.format
      L3_2 = "SettlementLogic.BeginSettlementCutScene fail to find sequence path for mapId=%d curSector=%d"
      L4_2 = _UPVALUE3_
      L5_2 = A0_1
      L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2, L5_2)
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
      L1_2 = _UPVALUE0_.VersionUtil
      L1_2 = L1_2.IsShipping
      L1_2 = L1_2()
      if L1_2 then
        L1_2 = _UPVALUE0_.VersionUtil
        L1_2 = L1_2.IsPreRelease
        L1_2 = L1_2()
        if not L1_2 then
          goto lbl_40
        end
      end
      L1_2 = _UPVALUE0_.string
      L1_2 = L1_2.format
      L2_2 = "【错误】大战场MapId=%d找不到S%d对应的SequenceActor，无法进行结算运镜，请QA联系结算客户端开发人员找对应LD更正配置"
      L3_2 = _UPVALUE3_
      L4_2 = A0_1
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      L2_2 = _UPVALUE0_.Module
      L2_2 = L2_2.CommonTips
      L3_2 = L2_2
      L2_2 = L2_2.ShowSimpleTip
      L4_2 = L1_2
      L5_2 = 20
      L6_2 = false
      L2_2(L3_2, L4_2, L5_2, L6_2)
      ::lbl_40::
      return
    end
    L1_2 = _UPVALUE4_
    L2_2 = _UPVALUE0_.string
    L2_2 = L2_2.format
    L3_2 = "SettlementLogic.BeginSettlementCutScene succeed to find sequence path for mapId=%d curSector=%d"
    L4_2 = _UPVALUE3_
    L5_2 = A0_1
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L1_2 = _UPVALUE0_.GetWorld
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.SpawnActor
    L3_2 = _UPVALUE5_
    L4_2 = _UPVALUE0_.FVector
    L4_2 = L4_2.ZeroVector
    L5_2 = _UPVALUE0_.FRotator
    L5_2 = L5_2.ZeroRotator
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    L2_2 = _UPVALUE0_.isvalid
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = _UPVALUE0_.Module
      L2_2 = L2_2.Settlement
      L2_2 = L2_2.Field
      L2_2.playSeqActor = L1_2
      L2_2 = _UPVALUE6_.ClientOnly
      L1_2.TriggerAuth = L2_2
      L2_2 = _UPVALUE0_.FSoftObjectPath
      L2_2 = L2_2()
      L4_2 = L2_2
      L3_2 = L2_2.SetPath
      L5_2 = L0_2
      L3_2(L4_2, L5_2)
      L1_2.LevelSequence = L2_2
      L1_2.bSetTransformOrigin = true
      L4_2 = L1_2
      L3_2 = L1_2.Play
      L3_2(L4_2)
      L3_2 = L1_2.OnEndSequence
      L4_2 = L3_2
      L3_2 = L3_2.Add
      
      function L5_2()
        local L0_3, L1_3
        L0_3 = _UPVALUE0_.Module
        L0_3 = L0_3.Settlement
        L0_3 = L0_3.Config
        L0_3 = L0_3.Events
        L0_3 = L0_3.evtMPSettlementCutSceneEnd
        L1_3 = L0_3
        L0_3 = L0_3.Invoke
        L0_3(L1_3)
      end
      
      L3_2(L4_2, L5_2)
    else
      L2_2 = _UPVALUE4_
      L3_2 = _UPVALUE0_.string
      L3_2 = L3_2.format
      L4_2 = "SettlementLogic.BeginSettlementCutScene fail to spawn sequence actor for mapId=%d curSector=%d"
      L5_2 = _UPVALUE3_
      L6_2 = A0_1
      L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2)
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
    L2_2 = _UPVALUE0_.Module
    L2_2 = L2_2.Settlement
    L2_2 = L2_2.Field
    L2_2 = L2_2.stubLevelSequenceRes
    L3_2 = L2_2
    L2_2 = L2_2.ClearAllResRefs
    L2_2(L3_2)
  end

  L3_1 = EnsureSettlementCutSceneCacheAsync
  L3_1 = L3_1()
  L4_1 = L3_1
  L3_1 = L3_1.Then

  function L5_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_
    L0_2()
  end

  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1534-1599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:PreloadAchievementIcon]
SettlementLogic.PreloadAchievementIcon = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L1_1 = L0_1
  L0_1 = L0_1.GetTDMData
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.IsHumanMachineRoom
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _UPVALUE1_
      L2_1 = "SettlementLogic.PreloadAchievementIcon blocked because in human machine room."
      L1_1(L2_1)
      return
    end
  end
  L1_1 = L0_1 or L1_1
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.TDMData
    L1_1 = L1_1(L2_1)
  end
  L2_1 = Server
  L2_1 = L2_1.AccountServer
  L3_1 = L2_1
  L2_1 = L2_1.GetPlayerId
  L2_1 = L2_1(L3_1)
  L3_1 = {}
  if L1_1 then
    L4_1 = nil
    L5_1 = nil
    L6_1 = pairs
    L7_1 = L1_1.camp_list
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    for L9_1, L10_1 in L6_1, L7_1, L8_1 do
      L11_1 = pairs
      L12_1 = L10_1.team_list
      L11_1, L12_1, L13_1 = L11_1(L12_1)
      for L14_1, L15_1 in L11_1, L12_1, L13_1 do
        if L4_1 == nil then
          L16_1 = L10_1.is_winner
          if L16_1 == 1 then
            L16_1 = L15_1.team_rank
            if L16_1 == 1 then
              L4_1 = L15_1
              L16_1 = pairs
              L17_1 = L15_1.player_list
              L16_1, L17_1, L18_1 = L16_1(L17_1)
              for L19_1, L20_1 in L16_1, L17_1, L18_1 do
                L21_1 = 1
                L22_1 = _UPVALUE2_.MAX_SHOW_ACHIEVEMENT_NUM
                L23_1 = 1
                for L24_1 = L21_1, L22_1, L23_1 do
                  L25_1 = L20_1.game_achievements
                  L25_1 = L25_1[L24_1]
                  if not L25_1 then
                    break
                  end
                  L25_1 = table
                  L25_1 = L25_1.insert
                  L26_1 = L3_1
                  L27_1 = L20_1.game_achievements
                  L27_1 = L27_1[L24_1]
                  L27_1 = L27_1.id
                  L25_1(L26_1, L27_1)
                end
              end
            end
          end
        end
        L16_1 = ipairs
        L17_1 = L15_1.player_list
        L16_1, L17_1, L18_1 = L16_1(L17_1)
        for L19_1, L20_1 in L16_1, L17_1, L18_1 do
          if L5_1 == nil then
            L21_1 = tostring
            L22_1 = L2_1
            L21_1 = L21_1(L22_1)
            L22_1 = tostring
            L23_1 = L20_1.player_id
            L22_1 = L22_1(L23_1)
            if L21_1 == L22_1 then
              L5_1 = L15_1
              L21_1 = pairs
              L22_1 = L15_1.player_list
              L21_1, L22_1, L23_1 = L21_1(L22_1)
              for L24_1, L25_1 in L21_1, L22_1, L23_1 do
                L26_1 = 1
                L27_1 = _UPVALUE2_.MAX_SHOW_ACHIEVEMENT_NUM
                L28_1 = 1
                for L29_1 = L26_1, L27_1, L28_1 do
                  L30_1 = L25_1.game_achievements
                  L30_1 = L30_1[L29_1]
                  if not L30_1 then
                    break
                  end
                  L30_1 = table
                  L30_1 = L30_1.insert
                  L31_1 = L3_1
                  L32_1 = L25_1.game_achievements
                  L32_1 = L32_1[L29_1]
                  L32_1 = L32_1.id
                  L30_1(L31_1, L32_1)
                end
              end
            end
          end
        end
      end
    end
    L6_1 = table
    L6_1 = L6_1.unique
    L7_1 = L3_1
    L8_1 = true
    L6_1 = L6_1(L7_1, L8_1)
    L3_1 = L6_1
  end
  L4_1 = {}
  L5_1 = "SettlementLogic.PreloadAchievementIcon start to load achieve num ="
  L4_1[1] = L5_1
  L5_1 = table
  L5_1 = L5_1.insert
  L6_1 = L4_1
  L7_1 = #L3_1
  L5_1(L6_1, L7_1)
  L5_1 = table
  L5_1 = L5_1.insert
  L6_1 = L4_1
  L7_1 = "achievements:"
  L5_1(L6_1, L7_1)
  L5_1 = ipairs
  L6_1 = L3_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = table
    L10_1 = L10_1.insert
    L11_1 = L4_1
    L12_1 = L9_1
    L10_1(L11_1, L12_1)
  end
  L5_1 = table
  L5_1 = L5_1.concat
  L6_1 = L4_1
  L7_1 = " "
  L5_1 = L5_1(L6_1, L7_1)
  L4_1 = L5_1
  L5_1 = _UPVALUE1_
  L6_1 = L4_1
  L5_1(L6_1)
  L5_1 = Module
  L5_1 = L5_1.Achievement
  L6_1 = L5_1
  L5_1 = L5_1.GetTable
  L5_1 = L5_1(L6_1)
  L6_1 = 0

  function L7_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = _UPVALUE0_
    L2_2 = L2_2 + 1
    _UPVALUE0_ = L2_2
    L2_2 = _UPVALUE0_
    L3_2 = _UPVALUE1_
    L3_2 = #L3_2
    if L2_2 == L3_2 then
      L2_2 = _UPVALUE2_
      L3_2 = "SettlementLogic.PreloadAchievementIcon succeed to load achieve num ="
      L4_2 = _UPVALUE0_
      L2_2(L3_2, L4_2)
    end
  end

  L8_1 = ipairs
  L9_1 = L3_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = L5_1[L12_1]
    if L13_1 then
      L13_1 = L5_1[L12_1]
      L13_1 = L13_1.IconPath
      if L13_1 ~= "" then
        L13_1 = ResImageUtil
        L13_1 = L13_1.StaticAsyncLoadImgObjByPath
        L14_1 = L5_1[L12_1]
        L14_1 = L14_1.IconPath
        L15_1 = true
        L16_1 = L7_1
        L13_1(L14_1, L15_1, L16_1)
      end
    end
  end
  return L3_1
end

-- Original source =?, lines 1601-1614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:PreloadLevelSequenceResource]
SettlementLogic.PreloadLevelSequenceResource__L1601_1614 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = _ENV
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE1_._OnTDMGetMap2CutSceneSector
  L0_1 = L0_1()
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Settlement
  L1_1 = L1_1.Field
  L1_1 = L1_1.sector2LevelSequence
  L1_1 = L1_1[L0_1]
  if L1_1 then
    function L2_1()
      local L0_2, L1_2, L2_2, L3_2
      
      L0_2 = _UPVALUE0_
      L1_2 = "SettlementLogic.PreloadLevelSequenceResource "
      L2_2 = _UPVALUE1_
      L3_2 = " loaded"
      L1_2 = L1_2 .. L2_2 .. L3_2
      L0_2(L1_2)
    end
    
    L3_1 = _UPVALUE2_.Facade
    L3_1 = L3_1.ResourceManager
    L4_1 = L3_1
    L3_1 = L3_1.AsyncLoadResource
    L5_1 = _UPVALUE2_.Module
    L5_1 = L5_1.Settlement
    L5_1 = L5_1.Field
    L5_1 = L5_1.stubLevelSequenceRes
    L6_1 = L1_1
    L7_1 = L2_1
    L3_1(L4_1, L5_1, L6_1, L7_1)
  end
end

-- Original source =?, lines 1616-1638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:CachePlayerTitleInfoFromPlayerState]
SettlementLogic.CachePlayerTitleInfoFromPlayerState = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetPlayerState
  L0_1 = L0_1(L1_1)
  L1_1 = isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "SettlementLogic.CachePlayerTitleInfoFromPlayerState playerState is invalid"
    L1_1(L2_1)
    return
  end
  L1_1 = L0_1.MemberInfoList
  L3_1 = L1_1
  L2_1 = L1_1.Num
  L2_1 = L2_1(L3_1)
  L3_1 = 0
  L4_1 = L2_1 - 1
  L5_1 = 1
  for L6_1 = L3_1, L4_1, L5_1 do
    L8_1 = L1_1
    L7_1 = L1_1.Get
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    L8_1 = isvalid
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L8_1 = isvalid
      L9_1 = L7_1.PS
      L8_1 = L8_1(L9_1)
      if L8_1 then
        L8_1 = L7_1.PS
        L9_1 = L8_1
        L8_1 = L8_1.GetCurPlayerTitleInfo
        L8_1 = L8_1(L9_1)
        L9_1 = Module
        L9_1 = L9_1.Settlement
        L9_1 = L9_1.Field
        L9_1 = L9_1.playerUin2TitleInfo
        L10_1 = L7_1.PlayerUin
        L11_1 = {}
        L12_1 = L8_1.PlayerTitle
        L11_1.PlayerTitle = L12_1
        L12_1 = L8_1.RankAdcode
        L11_1.RankAdcode = L12_1
        L12_1 = L8_1.RankNo
        L11_1.RankNo = L12_1
        L12_1 = L8_1.BattlePassLevel
        L11_1.BattlePassLevel = L12_1
        L9_1[L10_1] = L11_1
      end
    end
  end
  L3_1 = _UPVALUE2_
  L4_1 = "SettlementLogic.CachePlayerTitleInfoFromPlayerState playerNum="
  L5_1 = table
  L5_1 = L5_1.nums
  L6_1 = Module
  L6_1 = L6_1.Settlement
  L6_1 = L6_1.Field
  L6_1 = L6_1.playerUin2TitleInfo
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L5_1(L6_1)
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
end

-- Original source =?, lines 1643-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_SettlementEnterSpectateMode]
SettlementLogic.SettlementEnterSpectateMode = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic._SettlementEnterSpectateMode"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Get
  L1_1 = _UPVALUE2_.GetWorld
  L1_1, L2_1, L3_1, L4_1, L5_1, L6_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1)
  if L0_1 then
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.Settlement
    L2_1 = L1_1
    L1_1 = L1_1.HideSettlementBackgroundVideo
    L1_1(L2_1)
    L1_1 = _UPVALUE3_.ExecuteConsoleCommand
    L2_1 = _UPVALUE2_.GetGameInstance
    L2_1 = L2_1()
    L3_1 = "Slate.EnableOptInGame 1"
    L4_1 = nil
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = _UPVALUE2_.GetWorld
    L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    L1_1.IsSpectateUnderFPP = false
    L2_1 = L0_1
    L1_1 = L0_1.LuaInspectTeam
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = _ENV
      L3_1 = "SettlementLogic._SettlementEnterSpectateMode Success"
      L2_1(L3_1)
      L2_1 = _UPVALUE2_.Facade
      L2_1 = L2_1.GameFlowManager
      L3_1 = L2_1
      L2_1 = L2_1.RemoveHUDState
      L4_1 = "GHS_GlobalHideAllHUD"
      L5_1 = false
      L6_1 = true
      L2_1(L3_1, L4_1, L5_1, L6_1)
      L2_1 = _UPVALUE2_.Facade
      L2_1 = L2_1.GameFlowManager
      L3_1 = L2_1
      L2_1 = L2_1.RemoveHUDState
      L4_1 = "GHS_Settlement"
      L5_1 = false
      L6_1 = true
      L2_1(L3_1, L4_1, L5_1, L6_1)
      L2_1 = _UPVALUE2_.Facade
      L2_1 = L2_1.SoundManager
      L3_1 = L2_1
      L2_1 = L2_1.PlayUIAudioEvent
      L4_1 = _UPVALUE2_.DFMAudioRes
      L4_1 = L4_1.IngameSoundOn
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE2_.Facade
      L2_1 = L2_1.SoundManager
      L3_1 = L2_1
      L2_1 = L2_1.StopUIAudioEvent
      L4_1 = _UPVALUE2_.DFMAudioRes
      L4_1 = L4_1.MusicSOLSettlementWin
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE2_.Facade
      L2_1 = L2_1.SoundManager
      L3_1 = L2_1
      L2_1 = L2_1.StopUIAudioEvent
      L4_1 = _UPVALUE2_.DFMAudioRes
      L4_1 = L4_1.MusicSOLSettlementLose
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE2_.Facade
      L2_1 = L2_1.SoundManager
      L3_1 = L2_1
      L2_1 = L2_1.StopUIAudioEvent
      L4_1 = _UPVALUE2_.DFMAudioRes
      L4_1 = L4_1.UISettlementNumberLoop
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE2_.Facade
      L2_1 = L2_1.SoundManager
      L3_1 = L2_1
      L2_1 = L2_1.StopUIAudioEvent
      L4_1 = _UPVALUE2_.DFMAudioRes
      L4_1 = L4_1.UISettlementBarLoop
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE2_.IsHD
      L2_1 = L2_1()
      if L2_1 then
        L2_1 = _UPVALUE2_.Module
        L2_1 = L2_1.CommonBar
        L3_1 = L2_1
        L2_1 = L2_1.ShowTopBar
        L2_1(L3_1)
      end
      L2_1 = _ENV
      L3_1 = "SettlementLogic._SettlementEnterSpectateMode Enter"
      L2_1(L3_1)
      L2_1 = _UPVALUE2_.GetGameInstance
      L2_1 = L2_1()
      L3_1 = _UPVALUE5_.Get
      L4_1 = L2_1
      L3_1 = L3_1(L4_1)
      L3_1 = L3_1.OnPlayerExitSpectateMode
      L4_1 = L3_1
      L3_1 = L3_1.Clear
      L3_1(L4_1)
      L3_1 = _UPVALUE5_.Get
      L4_1 = L2_1
      L3_1 = L3_1(L4_1)
      L3_1 = L3_1.OnPlayerExitSpectateMode
      L4_1 = L3_1
      L3_1 = L3_1.Add
      L5_1 = _UPVALUE6_._SettlementExitSpectateMode
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE2_.Facade
      L3_1 = L3_1.UIManager
      L4_1 = L3_1
      L3_1 = L3_1.SaveBlackBoxWithTransition
      L3_1(L4_1)
      L3_1 = true
      return L3_1
    end
  else
    L1_1 = _UPVALUE7_
    L2_1 = "settlementMgrIns is nil!"
    L1_1(L2_1)
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 1681-1697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_SettlementExitSpectateMode]
SettlementLogic.SettlementExitSpectateMode = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic._SettlementExitSpectateMode"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.bInSettlement
  if L0_1 then
    L0_1 = _UPVALUE2_.IsHD
    L0_1 = L0_1()
    if not L0_1 then
      L0_1 = _UPVALUE2_.Module
      L0_1 = L0_1.SystemSetting
      L1_1 = L0_1
      L0_1 = L0_1.CloseMainPanel
      L0_1(L1_1)
    end
    L0_1 = _UPVALUE3_.ExecuteConsoleCommand
    L1_1 = _UPVALUE2_.GetGameInstance
    L1_1 = L1_1()
    L2_1 = "Slate.EnableOptInGame 0"
    L3_1 = nil
    L0_1(L1_1, L2_1, L3_1)
    L0_1 = _UPVALUE2_.Facade
    L0_1 = L0_1.GameFlowManager
    L1_1 = L0_1
    L0_1 = L0_1.AddHUDState
    L2_1 = "GHS_GlobalHideAllHUD"
    L3_1 = nil
    L4_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1)
    L0_1 = _UPVALUE2_.Facade
    L0_1 = L0_1.GameFlowManager
    L1_1 = L0_1
    L0_1 = L0_1.AddHUDState
    L2_1 = "GHS_Settlement"
    L3_1 = nil
    L4_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1)
    L0_1 = _UPVALUE2_.Facade
    L0_1 = L0_1.SoundManager
    L1_1 = L0_1
    L0_1 = L0_1.PlayUIAudioEvent
    L2_1 = _UPVALUE2_.DFMAudioRes
    L2_1 = L2_1.IngameSoundOff
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE2_.Facade
    L0_1 = L0_1.UIManager
    L1_1 = L0_1
    L0_1 = L0_1.RecoverBlackBoxWithTransition
    L2_1 = nil
    L3_1 = nil
    L0_1(L1_1, L2_1, L3_1)
    L0_1 = _ENV
    L1_1 = "SettlementLogic._OnPlayerExitSpectateMode Exit"
    L0_1(L1_1)
    L0_1 = _UPVALUE2_.Module
    L0_1 = L0_1.Settlement
    L1_1 = L0_1
    L0_1 = L0_1.ShowSettlementBackgroundVideo
    L0_1(L1_1)
    L0_1 = _UPVALUE4_.Get
    L1_1 = _UPVALUE2_.GameInst
    L0_1 = L0_1(L1_1)
    L0_1 = L0_1.OnPlayerExitSpectateMode
    L1_1 = L0_1
    L0_1 = L0_1.Clear
    L0_1(L1_1)
  end
end

-- Original source =?, lines 1703-1731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnEliminationReplayEnter]
SettlementLogic.OnEliminationReplayEnter = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic._OnEliminationReplayEnter"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.GetReplaySubsystem
  L0_1 = L0_1()
  if L0_1 then
    L1_1 = _ENV
    L2_1 = "SettlementLogic._OnEliminationReplayEnter Success"
    L1_1(L2_1)
    L1_1 = _UPVALUE2_.ShowEmptyStackUI
    L1_1()
    L1_1 = _UPVALUE3_.Module
    L1_1 = L1_1.Settlement
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.SetSOLEliminationReplay
    L3_1 = true
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Module
    L1_1 = L1_1.Settlement
    L2_1 = L1_1
    L1_1 = L1_1.HideSettlementBackgroundVideo
    L1_1(L2_1)
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.RemoveHUDState
    L3_1 = "GHS_GlobalHideAllHUD"
    L4_1 = false
    L5_1 = true
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.RemoveHUDState
    L3_1 = "GHS_Settlement"
    L4_1 = false
    L5_1 = true
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.SoundManager
    L2_1 = L1_1
    L1_1 = L1_1.PlayUIAudioEvent
    L3_1 = _UPVALUE3_.DFMAudioRes
    L3_1 = L3_1.IngameSoundOn
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.SoundManager
    L2_1 = L1_1
    L1_1 = L1_1.StopUIAudioEvent
    L3_1 = _UPVALUE3_.DFMAudioRes
    L3_1 = L3_1.MusicSOLSettlementWin
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.SoundManager
    L2_1 = L1_1
    L1_1 = L1_1.StopUIAudioEvent
    L3_1 = _UPVALUE3_.DFMAudioRes
    L3_1 = L3_1.MusicSOLSettlementLose
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.SoundManager
    L2_1 = L1_1
    L1_1 = L1_1.StopUIAudioEvent
    L3_1 = _UPVALUE3_.DFMAudioRes
    L3_1 = L3_1.UISettlementNumberLoop
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.SoundManager
    L2_1 = L1_1
    L1_1 = L1_1.StopUIAudioEvent
    L3_1 = _UPVALUE3_.DFMAudioRes
    L3_1 = L3_1.UISettlementBarLoop
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.IsHD
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE3_.Module
      L1_1 = L1_1.CommonBar
      L2_1 = L1_1
      L1_1 = L1_1.CloseBottomBar
      L1_1(L2_1)
    end
    L2_1 = L0_1
    L1_1 = L0_1.PlayLastKillCamReplay
    L1_1(L2_1)
    L1_1 = _UPVALUE3_.Module
    L1_1 = L1_1.Settlement
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtEliminationReplayEnd
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = _UPVALUE2_._OnEliminationReplayEnd
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.SaveBlackBoxWithTransition
    L1_1(L2_1)
  else
    L1_1 = _ENV
    L2_1 = "azhengzheng:ReplaySubsystem is nil!"
    L1_1(L2_1)
  end
end

-- Original source =?, lines 1733-1760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_OnEliminationReplayEnd]
SettlementLogic.OnEliminationReplayEnd = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "SettlementLogic._OnEliminationReplayEnd"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.isvalid
  L1_1 = _UPVALUE1_.GetWorld
  L1_1 = L1_1()
  L1_1 = L1_1.WorldComposition
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = _UPVALUE1_.GetWorld
    L0_1 = L0_1()
    L0_1 = L0_1.WorldComposition
    L1_1 = L0_1
    L0_1 = L0_1.UseStreamingSettings
    L2_1 = "Iris_Entry"
    L3_1 = {}
    L0_1(L1_1, L2_1, L3_1)
    L0_1 = _UPVALUE2_.ForceGC
    L0_1()
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Settlement
    L0_1 = L0_1.Field
    L1_1 = L0_1
    L0_1 = L0_1.SetCurMapIsUnload
    L2_1 = true
    L3_1 = true
    L0_1(L1_1, L2_1, L3_1)
  end
  L0_1 = _UPVALUE1_.IsHD
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.SystemSetting
    L1_1 = L0_1
    L0_1 = L0_1.CloseMainPanel
    L0_1(L1_1)
  else
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.CommonBar
    L1_1 = L0_1
    L0_1 = L0_1.ShowBottomBar
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.AddHUDState
  L2_1 = "GHS_GlobalHideAllHUD"
  L3_1 = nil
  L4_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.AddHUDState
  L2_1 = "GHS_Settlement"
  L3_1 = nil
  L4_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.SoundManager
  L1_1 = L0_1
  L0_1 = L0_1.PlayUIAudioEvent
  L2_1 = _UPVALUE1_.DFMAudioRes
  L2_1 = L2_1.IngameSoundOff
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.RecoverBlackBoxWithTransition
  L2_1 = nil
  L3_1 = nil
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L1_1 = L0_1
  L0_1 = L0_1.ShowSettlementBackgroundVideo
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtEliminationReplayEnd
  L1_1 = L0_1
  L0_1 = L0_1.RemoveAllListener
  L0_1(L1_1)
  L0_1 = _UPVALUE3_.CloseEmptyStackUI
  L0_1()
end

-- Original source =?, lines 1762-1764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:ShowEmptyStackUI]
SettlementLogic.ShowEmptyStackUI = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.AsyncShowUI
  L3_1 = UIName2ID
  L3_1 = L3_1.EmptyStackUI
  L1_1 = L1_1(L2_1, L3_1)
  L0_1.emptyStackUIHandle = L1_1
end

-- Original source =?, lines 1766-1772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:CloseEmptyStackUI]
SettlementLogic.CloseEmptyStackUI = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L0_1 = L0_1.emptyStackUIHandle
  if L0_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
    L1_1 = Module
    L1_1 = L1_1.Settlement
    L1_1 = L1_1.Field
    L1_1.emptyStackUIHandle = nil
  end
end

-- Original source =?, lines 1777-1812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:_SetRaidMapInfo]
SettlementLogic.SetRaidMapInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  if not A0_1 then
    return
  end
  L1_1 = Server
  L1_1 = L1_1.SettlementServer
  L2_1 = L1_1
  L1_1 = L1_1.GetRaidData
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.TeamInfoList
    L2_1 = L2_1(L3_1)
  end
  L3_1 = Server
  L3_1 = L3_1.SettlementServer
  L4_1 = L3_1
  L3_1 = L3_1.GetSettlementMatchInfo
  L3_1 = L3_1(L4_1)
  if L2_1 then
    L4_1 = L2_1[1]
    if L4_1 and L3_1 then
      L5_1 = A0_1
      L4_1 = A0_1.Wnd
      L6_1 = "wtMapNameTB"
      L7_1 = UITextBlock
      L4_1 = L4_1(L5_1, L6_1, L7_1)
      L6_1 = A0_1
      L5_1 = A0_1.Wnd
      L7_1 = "wtMapDifficultyTB"
      L8_1 = UITextBlock
      L5_1 = L5_1(L6_1, L7_1, L8_1)
      L6_1 = Module
      L6_1 = L6_1.GameMode
      L7_1 = L6_1
      L6_1 = L6_1.GetShortMapNameByMatchModeId
      L8_1 = L3_1.mode_info
      L8_1 = L8_1.match_mode_id
      L6_1 = L6_1(L7_1, L8_1)
      L7_1 = ""
      L8_1 = Facade
      L8_1 = L8_1.TableManager
      L9_1 = L8_1
      L8_1 = L8_1.GetTable
      L10_1 = "RaidSettlementLong"
      L8_1 = L8_1(L9_1, L10_1)
      L9_1 = pairs
      L10_1 = L8_1
      L9_1, L10_1, L11_1 = L9_1(L10_1)
      for L12_1, L13_1 in L9_1, L10_1, L11_1 do
        L14_1 = L3_1.map_id
        L15_1 = L13_1.MapID
        if L14_1 == L15_1 then
          L14_1 = L2_1[1]
          L14_1 = L14_1.difficulty
          L15_1 = L13_1.Difficulty
          if L14_1 == L15_1 then
            L7_1 = L13_1.DifficultyDesc
            break
          end
        end
      end
      if L4_1 and L6_1 then
        L10_1 = L4_1
        L9_1 = L4_1.SetText
        L11_1 = L6_1
        L9_1(L10_1, L11_1)
      end
      if L5_1 and L7_1 then
        L10_1 = L5_1
        L9_1 = L5_1.SetText
        L11_1 = L7_1
        L9_1(L10_1, L11_1)
      end
    end
  end
end

-- Original source =?, lines 1816-1851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:IsSkipLoadingLevelsDuringSettlement]
SettlementLogic.IsSkipLoadingLevelsDuringSettlement = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L0_1 = L0_1.bSkipLoadingLevelsDuringSettlement
  if L0_1 then
    L0_1 = true
    return L0_1
  end
  L0_1 = false
  L1_1 = false
  L2_1 = PLATFORM_IOS
  if L2_1 then
  else
    L2_1 = PLATFORM_ANDROID
    if L2_1 then
    else
      L2_1 = IsXSS
      L2_1 = L2_1()
      if L2_1 then
        L0_1 = true
      else
        L0_1 = false
      end
    end
  end
  L2_1 = string
  L2_1 = L2_1.starts_with
  L3_1 = _UPVALUE1_.GetWorldName
  L4_1 = GetWorld
  L4_1 = L4_1()
  L3_1 = L3_1(L4_1)
  L4_1 = "Collapse"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L1_1 = true
  else
    L2_1 = string
    L2_1 = L2_1.starts_with
    L3_1 = _UPVALUE1_.GetWorldName
    L4_1 = GetWorld
    L4_1 = L4_1()
    L3_1 = L3_1(L4_1)
    L4_1 = "Colosseum"
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L1_1 = true
    else
      L2_1 = string
      L2_1 = L2_1.starts_with
      L3_1 = _UPVALUE1_.GetWorldName
      L4_1 = GetWorld
      L4_1 = L4_1()
      L3_1 = L3_1(L4_1)
      L4_1 = "Suez"
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L2_1 = PLATFORM_IOS
        if not L2_1 then
          L2_1 = PLATFORM_ANDROID
          if not L2_1 then
            goto lbl_68
          end
        end
        L1_1 = true
        goto lbl_83
        ::lbl_68::
        L1_1 = true
      else
        L2_1 = string
        L2_1 = L2_1.starts_with
        L3_1 = _UPVALUE1_.GetWorldName
        L4_1 = GetWorld
        L4_1 = L4_1()
        L3_1 = L3_1(L4_1)
        L4_1 = "NavalBattle"
        L2_1 = L2_1(L3_1, L4_1)
        if L2_1 then
          L1_1 = true
        else
          L1_1 = false
        end
      end
    end
  end
  ::lbl_83::
  L2_1 = L0_1 or L2_1
  if L0_1 then
    L2_1 = L1_1
  end
  return L2_1
end

-- Original source =?, lines 1853-1884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:IsUseLevelMemoryOpt]
SettlementLogic.IsUseLevelMemoryOpt = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L0_1 = L0_1.bUseLevelMemoryOpt
  if L0_1 then
    L0_1 = true
    return L0_1
  end
  L0_1 = false
  L1_1 = false
  L2_1 = PLATFORM_IOS
  if L2_1 then
    L2_1 = _UPVALUE1_.GetMemoryTotal
    L2_1 = L2_1()
    L0_1 = L2_1 <= 2
  else
    L2_1 = PLATFORM_ANDROID
    if L2_1 then
      L2_1 = _UPVALUE1_.GetMemoryTotal
      L2_1 = L2_1()
      L0_1 = L2_1 <= 4
    else
      L0_1 = false
    end
  end
  L2_1 = string
  L2_1 = L2_1.starts_with
  L3_1 = _UPVALUE2_.GetWorldName
  L4_1 = GetWorld
  L4_1 = L4_1()
  L3_1 = L3_1(L4_1)
  L4_1 = "Collapse"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L1_1 = true
  else
    L2_1 = string
    L2_1 = L2_1.starts_with
    L3_1 = _UPVALUE2_.GetWorldName
    L4_1 = GetWorld
    L4_1 = L4_1()
    L3_1 = L3_1(L4_1)
    L4_1 = "Suez"
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L2_1 = PLATFORM_IOS
      if not L2_1 then
        L2_1 = PLATFORM_ANDROID
        if not L2_1 then
          goto lbl_62
        end
      end
      L1_1 = true
      goto lbl_65
      ::lbl_62::
      L1_1 = false
    else
      L1_1 = false
    end
  end
  ::lbl_65::
  L2_1 = L0_1 or L2_1
  if L0_1 then
    L2_1 = L1_1
  end
  return L2_1
end

-- Original source =?, lines 1886-1888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:IsTurnOffBackgroundVideo]
SettlementLogic.IsTurnOffBackgroundVideo = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Settlement
  L0_1 = L0_1.Field
  L0_1 = L0_1.bTurnOffBackgroundVideo
  return L0_1
end

-- Original source =?, lines 1890-1910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:FocusTeamViewScenePoint]
SettlementLogic.FocusTeamViewScenePoint = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = Facade
  L1_1 = L1_1.HallSceneManager
  L2_1 = L1_1
  L1_1 = L1_1.GetSceneCtrlByStr
  L3_1 = "Settlement"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L2_1 = {}
    if A0_1 ~= nil and A0_1 ~= 1 then
      L3_1 = L1_1.BaseActor2
      if L3_1 then
        goto lbl_33
      end
    end
    L3_1 = L1_1.BaseActor
    if L3_1 then
      L3_1 = L1_1.BaseActor
      L4_1 = L3_1
      L3_1 = L3_1.K2_GetActorLocation
      L3_1 = L3_1(L4_1)
      L4_1 = UGameplayStatics
      L4_1 = L4_1.RebaseLocalOriginOntoZero
      L5_1 = L1_1.BaseActor
      L6_1 = L3_1
      L4_1 = L4_1(L5_1, L6_1)
      L3_1 = L4_1
      L4_1 = table
      L4_1 = L4_1.insert
      L5_1 = L2_1
      L6_1 = L3_1
      L4_1(L5_1, L6_1)
    end
    ::lbl_33::
    if A0_1 ~= nil and A0_1 ~= 2 then
      L3_1 = L1_1.BaseActor
      if L3_1 then
        goto lbl_57
      end
    end
    L3_1 = L1_1.BaseActor2
    if L3_1 then
      L3_1 = L1_1.BaseActor2
      L4_1 = L3_1
      L3_1 = L3_1.K2_GetActorLocation
      L3_1 = L3_1(L4_1)
      L4_1 = UGameplayStatics
      L4_1 = L4_1.RebaseLocalOriginOntoZero
      L5_1 = L1_1.BaseActor2
      L6_1 = L3_1
      L4_1 = L4_1(L5_1, L6_1)
      L3_1 = L4_1
      L4_1 = table
      L4_1 = L4_1.insert
      L5_1 = L2_1
      L6_1 = L3_1
      L4_1(L5_1, L6_1)
    end
    ::lbl_57::
    L3_1 = #L2_1
    if 0 < L3_1 then
      L3_1 = GetWorld
      L3_1 = L3_1()
      L3_1 = L3_1.WorldComposition
      L4_1 = L3_1
      L3_1 = L3_1.FlushStreaming
      L5_1 = _UPVALUE1_.Tradeoff
      L6_1 = _UPVALUE2_.Major
      L7_1 = L2_1
      L3_1(L4_1, L5_1, L6_1, L7_1)
    end
  end
end

-- Original source =?, lines 1912-1927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.SettlementLogic][string:LoadSettlementConfigLevel]
SettlementLogic.LoadSettlementConfigLevel = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = IsSkipLoadingLevelsDuringSettlement
  L0_1 = L0_1()
  if L0_1 then
    return
  end
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.SettlementServer
  L1_1 = L0_1
  L0_1 = L0_1.GetTDMData
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.IsCommanderGame
    L1_1 = L1_1(L2_1)
    if L1_1 then
      return
    end
  end
  L1_1 = _UPVALUE2_.GetConsoleVariableRefIntValue
  L2_1 = "s.ForceRouteActorInitializeNextFrame"
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE2_.GetConsoleVariableRefIntValue
  L3_1 = "s.ForceRouteComponentInitializeNextFrame"
  L2_1 = L2_1(L3_1)
  if 0 < L1_1 or 0 < L2_1 then
    L3_1 = _UPVALUE3_.ExecuteConsoleCommand
    L4_1 = _UPVALUE1_.GetGameInstance
    L4_1 = L4_1()
    L5_1 = "s.ForceRouteActorInitializeNextFrame 0"
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE3_.ExecuteConsoleCommand
    L4_1 = _UPVALUE1_.GetGameInstance
    L4_1 = L4_1()
    L5_1 = "s.ForceRouteComponentInitializeNextFrame 0"
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE4_
  L4_1 = L3_1
  L3_1 = L3_1.StartSequence
  L5_1 = 0
  L6_1 = IsUseLevelMemoryOpt
  L6_1 = L6_1()
  L3_1(L4_1, L5_1, L6_1)
end

return SettlementLogic
