-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideEvtLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideEvtLogic = {}

-- Original source =?, lines 69-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnServerStopAllGuide].<upvalue:(*no name)>
GuideEvtLogic.OnServerStopAllGuide = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[GuideEvtLogic]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideMsg].<upvalue:origOnGuideMsg>.<upvalue:(*no name)>[string:case]
GuideEvtLogic.OnGuideMsg_case = function(A0_1, A1_1)
  local L2_1
  L2_1 = functions
  L2_1[A0_1] = A1_1
  L2_1 = _ENV
  return L2_1
end

-- Original source =?, lines 78-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideMsg].<upvalue:origOnGuideMsg>.<upvalue:(*no name)>[string:default]
GuideEvtLogic.OnGuideMsg_default = function(A0_1)
  local L1_1
  defaultFunction = A0_1
  L1_1 = _ENV
  return L1_1
end

-- Original source =?, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGameFlowChangeLeave]
GuideEvtLogic.OnGameFlowChangeLeave = function(A0_1)
  local L1_1
end

-- Original source =?, lines 83-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideMsg].<upvalue:origOnGuideMsg>.<upvalue:(*no name)>[string:process]
GuideEvtLogic.OnGuideMsg_process = function(A0_1, ...)
  local L1_1, L2_1, L3_1
  _input = A0_1
  L1_1 = functions
  L1_1 = L1_1[A0_1]
  if L1_1 then
    L2_1 = L1_1
    L3_1 = ...
    return L2_1(L3_1)
  else
    L2_1 = defaultFunction
    if L2_1 then
      L2_1 = defaultFunction
      L3_1 = ...
      return L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 85-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGameFlowChangeEnter]
GuideEvtLogic.OnGameFlowChangeEnter = function(A0_1)
  local L1_1
  L1_1 = EGameFlowStageType
  L1_1 = L1_1.Game
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE1_._DoGuideSolPlayerFreeOperate
    L1_1()
  end
end

-- Original source =?, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideMsg].<upvalue:origOnGuideMsg>.<upvalue:(*no name)>[string:getCallBack]
GuideEvtLogic.OnGuideMsg_getCallBack = function(A0_1)
  local L1_1
  L1_1 = functions
  L1_1 = L1_1[A0_1]
  return L1_1
end

-- Original source =?, lines 92-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:BindInGameEvents]
GuideEvtLogic.BindInGameEvents = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = EGameFlowStageType
  L1_1 = L1_1.Game
  if L0_1 ~= L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "BindInGameEvents -> try bind not in game stage"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE2_.BindInGameEvents_Generic
  L1_1()
  L1_1 = _UPVALUE3_.IsSOLMode
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE2_.BindInGameEvents_SOL
    L1_1()
  else
    L1_1 = _UPVALUE3_.IsMpMode
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE2_.BindInGameEvents_MP
      L1_1()
    end
  end
end

-- Original source =?, lines 96-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideMsg].<upvalue:origOnGuideMsg>.<upvalue:(*no name)>[string:match]
GuideEvtLogic.OnGuideMsg_match = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = functions
  L1_1 = _input
  L0_1 = L0_1[L1_1]
  if L0_1 then
    L1_1 = L0_1
    L2_1 = ...
    return L1_1(L2_1)
  else
    L1_1 = defaultFunction
    if L1_1 then
      L1_1 = defaultFunction
      L2_1 = ...
      return L1_1(L2_1)
    end
  end
end

-- Original source =?, lines 105-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideMsg].<upvalue:origOnGuideMsg>.<upvalue:(*no name)>[string:_check]
GuideEvtLogic.OnGuideMsg_check = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = pairs
  L2_1 = _UPVALUE1_.functions
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = assert
    L7_1 = type
    L8_1 = L5_1
    L7_1 = L7_1(L8_1)
    L7_1 = L7_1 == "function"
    L8_1 = "GuideLogic.switch: case must be a function"
    L6_1(L7_1, L8_1)
  end
end

-- Original source =?, lines 111-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:UnBindInGameEvents]
GuideEvtLogic.UnBindInGameEvents = function()
  local L0_1, L1_1
  L0_1 = UnBindInGameEvents_Generic
  L0_1()
  L0_1 = UnBindInGameEvents_SOL
  L0_1()
  L0_1 = UnBindInGameEvents_MP
  L0_1()
end

-- Original source =?, lines 122-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:BindInGameEvents_Generic]
GuideEvtLogic.BindInGameEvents_Generic = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = UE
  L0_1 = L0_1.BaseHUD
  L0_1 = L0_1.GetHUD
  L1_1 = GetWorld
  L1_1 = L1_1()
  L2_1 = 0
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = hasdestroy
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "BindInGameEvents_Generic -> baseHud has destroy"
    L1_1(L2_1)
  end
  L2_1 = L0_1
  L1_1 = L0_1.IsUseNewHudFramework
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = UE
    L2_1 = L2_1.BaseHUD
    L2_1 = L2_1.GetHudMananger
    L3_1 = GetWorld
    L3_1 = L3_1()
    L4_1 = 0
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = _UPVALUE2_
    L4_1 = "bind hud manager event:"
    L5_1 = tostring
    L6_1 = L2_1
    L5_1, L6_1 = L5_1(L6_1)
    L3_1(L4_1, L5_1, L6_1)
    L3_1 = L2_1.OnHUDStateModified
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _UPVALUE3_._OnHudStateModified
    L3_1(L4_1, L5_1)
  end
  L2_1 = bHasBindInGameEvents_Generic
  if L2_1 then
    return
  end
  bHasBindInGameEvents_Generic = true
  L2_1 = _UPVALUE2_
  L3_1 = "BindInGameEvents_Generic"
  L2_1(L3_1)
  L2_1 = GetGameInstance
  L2_1 = L2_1()
  L3_1 = _UPVALUE4_.Get
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnGuidePlayerDied
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _UPVALUE3_._OnPlayerDied
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE5_.Get
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnClientPlayerMatchOver
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _UPVALUE3_._OnPlayerDied
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 152-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:UnBindInGameEvents_Generic]
GuideEvtLogic.UnBindInGameEvents_Generic = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = UE
  L0_1 = L0_1.BaseHUD
  L0_1 = L0_1.GetHUD
  L1_1 = GetWorld
  L1_1 = L1_1()
  L2_1 = 0
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = hasdestroy
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "UnBindInGameEvents_Generic -> baseHud has destroy"
    L1_1(L2_1)
  else
    L2_1 = L0_1
    L1_1 = L0_1.IsUseNewHudFramework
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = L0_1.NewHudManager
      L3_1 = _UPVALUE2_
      L4_1 = "unbind hud manager event:"
      L5_1 = tostring
      L6_1 = L2_1
      L5_1, L6_1 = L5_1(L6_1)
      L3_1(L4_1, L5_1, L6_1)
      L3_1 = hasdestroy
      L4_1 = L2_1
      L3_1 = L3_1(L4_1)
      if not L3_1 then
        L3_1 = L2_1.OnHUDStateModified
        L4_1 = L3_1
        L3_1 = L3_1.Remove
        L5_1 = _UPVALUE3_._OnHudStateModified
        L3_1(L4_1, L5_1)
      end
    end
  end
  L1_1 = bHasBindInGameEvents_Generic
  if not L1_1 then
    return
  end
  bHasBindInGameEvents_Generic = false
  L1_1 = _UPVALUE2_
  L2_1 = "UnBindInGameEvents_Generic"
  L1_1(L2_1)
  L1_1 = GetGameInstance
  L1_1 = L1_1()
  L2_1 = _UPVALUE4_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnGuidePlayerDied
  L3_1 = L2_1
  L2_1 = L2_1.Remove
  L4_1 = _UPVALUE3_._OnPlayerDied
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE5_.Get
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.OnClientPlayerMatchOver
  L3_1 = L2_1
  L2_1 = L2_1.Remove
  L4_1 = _UPVALUE3_._OnPlayerDied
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 183-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:BindInGameEvents_SOL]
GuideEvtLogic.BindInGameEvents_SOL = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = bHasBindInGameEvents_SOL
  if L0_1 then
    return
  end
  bHasBindInGameEvents_SOL = true
  L0_1 = _UPVALUE1_
  L1_1 = "BindInGameEvents_SOL"
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.GetGameInstance
  L0_1 = L0_1()
  L1_1 = _UPVALUE3_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnGuideRemindEscape
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnGuideRemindEscape
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Looting
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtCarryItemFail
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = _OnLootingCarryItemFail
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Looting
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnInvMgrRepData
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = _OnInventoryManagerRepData
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.SOLMatchUrgenDisplayBegin
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnGameCutDownShow
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnLocalPlayerEnterExitPOI
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnLocalPlayerEnterExitPOI
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnSOLMapExitInfoShow
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnSOLMapExitInfoShow
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnSelectMapTarget
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnTryMarkMap
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnInteractionPanelInteractorsChanged
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnInteractionPanelInteractorsChanged
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnInteractionPanelVisibilityChanged
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnInteractionPanelVisibilityChanged
  L1_1(L2_1, L3_1)

  function L1_1()
    local L0_2, L1_2, L2_2
    L0_2 = _UPVALUE0_.Get
    L1_2 = L0_1
    L0_2 = L0_2(L1_2)
    L0_2 = L0_2.OnBroadcastHudConsumeMsg
    L1_2 = L0_2
    L0_2 = L0_2.Remove
    L2_2 = _OnBroadcastHudConsumeMsg
    L0_2(L1_2, L2_2)
  end

  _Unregister_OnBroadcastHudConsumeMsg = L1_1
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnBroadcastHudConsumeMsg
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnBroadcastHudConsumeMsg
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnGuideHUDMsg
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _OnGuideHUDMsg
  L1_1(L2_1, L3_1)

  function L1_1()
    local L0_2, L1_2, L2_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.CommonWidget
    L0_2 = L0_2.Config
    L0_2 = L0_2.Events
    L0_2 = L0_2.evtOnCommonSlotViewItemAdded
    L1_2 = L0_2
    L0_2 = L0_2.AddListener
    L2_2 = _OnCommonSlotViewItemAdded
    L0_2(L1_2, L2_2)
  end

  BindSlotItemAddedEvt = L1_1
  L1_1 = _UPVALUE6_.CheckMeetGuideStageStartCondition
  L2_1 = _UPVALUE7_.EGuideStage
  L2_1 = L2_1.solNewPlayerLevel_FreeSafeBoxLooting
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "BindInGameEvents_SOL -> register OnCommonSlotViewItemAdded for solNewPlayerLevel_FreeSafeBoxLooting"
    L1_1(L2_1)
    L1_1 = BindSlotItemAddedEvt
    L1_1()
  end
  L1_1 = _UPVALUE2_.DFHD_LUA
  if L1_1 == 1 then
  else
    L1_1 = _UPVALUE3_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnGuideRaidPlayerFreeOperate
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = _OnGuideRaidPlayerFreeOperate
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnTryMarkMap
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = _OnTryMarkMap
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnMarkDetailOpen
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = _OnMarkDetailOpen
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.PlayerCombatStateNotify
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = _OnCombatStateUpdate
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnTaskSelected
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = _OnTaskSelected
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnGamePickupBoxOperationBegin
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = _OnBeginLootSearch
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnGamePickupDeadBodyOperationBegin
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = _OnBeginLootSearch
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE7_.EGuideEvent
    L1_1 = L1_1.evtLootBtnShow
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = _OnLootBtnShow
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.Looting
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtUseItemInGame
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = _OnItemUseInGame
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.Looting
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtLootEachItemSearchDone
    L2_1 = L1_1
    L1_1 = L1_1.AddListener
    L3_1 = _OnLootEachDone
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE5_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnAllMapIconCreatedCompeted
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = _OnBigMapIconLoadFinished
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 210-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_Unregister_OnBroadcastHudConsumeMsg]
GuideEvtLogic.Unregister_OnBroadcastHudConsumeMsg = function()
  local L0_1, L1_1, L2_1
  L0_1 = Get
  L1_1 = _UPVALUE1_
  L0_1 = L0_1(L1_1)
  L0_1 = L0_1.OnBroadcastHudConsumeMsg
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnBroadcastHudConsumeMsg
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 216-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:BindSlotItemAddedEvt]
GuideEvtLogic.BindSlotItemAddedEvt = function()
  local L0_1, L1_1, L2_1
  L0_1 = Module
  L0_1 = L0_1.CommonWidget
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnCommonSlotViewItemAdded
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE1_._OnCommonSlotViewItemAdded
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 246-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:UnBindInGameEvents_SOL]
GuideEvtLogic.UnBindInGameEvents_SOL = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = bHasBindInGameEvents_SOL
  if not L0_1 then
    return
  end
  bHasBindInGameEvents_SOL = false
  L0_1 = _UPVALUE1_
  L1_1 = "UnbindInGameEvents_SOL"
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.GetGameInstance
  L0_1 = L0_1()
  L1_1 = RemoveInGameGuideDelegate_SOL
  L1_1()
  L1_1 = _UPVALUE3_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnGuideRemindEscape
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnGuideRemindEscape
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnLocalPlayerEnterExitPOI
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnLocalPlayerEnterExitPOI
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_.get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnSOLMapExitInfoShow
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnSOLMapExitInfoShow
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Looting
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtCarryItemFail
  L2_1 = L1_1
  L1_1 = L1_1.RemoveListener
  L3_1 = _OnLootingCarryItemFail
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Looting
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnInvMgrRepData
  L2_1 = L1_1
  L1_1 = L1_1.RemoveListener
  L3_1 = _OnInventoryManagerRepData
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.SOLMatchUrgenDisplayBegin
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnGameCutDownShow
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnSelectMapTarget
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnTryMarkMap
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnInteractionPanelVisibilityChanged
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnInteractionPanelVisibilityChanged
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnBroadcastHudConsumeMsg
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnBroadcastHudConsumeMsg
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnInteractionPanelInteractorsChanged
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnInteractionPanelInteractorsChanged
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE5_.Get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnGuideHUDMsg
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnGuideHUDMsg
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_.get
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  L1_1 = L1_1.OnSOLMapExitInfoShow
  L2_1 = L1_1
  L1_1 = L1_1.Remove
  L3_1 = _OnSOLMapExitInfoShow
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.CommonWidget
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnCommonSlotViewItemAdded
  L2_1 = L1_1
  L1_1 = L1_1.RemoveListener
  L3_1 = _OnCommonSlotViewItemAdded
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.DFHD_LUA
  if L1_1 == 1 then
  else
    L1_1 = _UPVALUE3_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnGuideRaidPlayerFreeOperate
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = _OnGuideRaidPlayerFreeOperate
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnTryMarkMap
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = _OnTryMarkMap
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnMarkDetailOpen
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = _OnMarkDetailOpen
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.PlayerCombatStateNotify
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = _OnCombatStateUpdate
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE4_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnTaskSelected
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = _OnTaskSelected
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnGamePickupBoxOperationBegin
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = _OnBeginLootSearch
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnGamePickupDeadBodyOperationBegin
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = _OnBeginLootSearch
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE6_.EGuideEvent
    L1_1 = L1_1.evtLootBtnShow
    L2_1 = L1_1
    L1_1 = L1_1.RemoveListener
    L3_1 = _OnLootBtnShow
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.Looting
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtUseItemInGame
    L2_1 = L1_1
    L1_1 = L1_1.RemoveListener
    L3_1 = _OnItemUseInGame
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.Looting
    L1_1 = L1_1.Config
    L1_1 = L1_1.Events
    L1_1 = L1_1.evtLootEachItemSearchDone
    L2_1 = L1_1
    L1_1 = L1_1.RemoveListener
    L3_1 = _OnLootEachDone
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE5_.Get
    L2_1 = L0_1
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.OnAllMapIconCreatedCompeted
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = _OnBigMapIconLoadFinished
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 303-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:BindInGameEvents_MP]
GuideEvtLogic.BindInGameEvents_MP = function()
  local L0_1, L1_1
  L0_1 = bHasBindInGameEvents_MP
  if L0_1 then
    return
  end
  bHasBindInGameEvents_MP = true
  L0_1 = _UPVALUE1_
  L1_1 = "BindInGameEvents_MP"
  L0_1(L1_1)
end

-- Original source =?, lines 311-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:UnBindInGameEvents_MP]
GuideEvtLogic.UnBindInGameEvents_MP = function()
  local L0_1, L1_1
  L0_1 = bHasBindInGameEvents_MP
  if not L0_1 then
    return
  end
  bHasBindInGameEvents_MP = false
  L0_1 = _UPVALUE1_
  L1_1 = "UnBindInGameEvents_MP"
  L0_1(L1_1)
end

-- Original source =?, lines 326-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_ClearEventHandles]
GuideEvtLogic.ClearEventHandles = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = pairs
  L1_1 = _UPVALUE1_._eventHandleMaps
  L0_1, L1_1, L2_1 = L0_1(L1_1)
  for L3_1, L4_1 in L0_1, L1_1, L2_1 do
    L6_1 = L3_1
    L5_1 = L3_1.Remove
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
  end
  L0_1 = {}
  _UPVALUE1_._eventHandleMaps = L0_1
end

-- Original source =?, lines 336-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:eventRouters]
GuideEvtLogic.eventRouters = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1
  L0_1 = {}
  L1_1 = {}
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Config
  L2_1 = L2_1.evtSlotViewClicked
  L3_1 = _UPVALUE1_._OnSlotViewClicked
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L2_1 = {}
  L3_1 = _UPVALUE2_.EGuideEvent
  L3_1 = L3_1.evtGuideEnd
  L4_1 = _UPVALUE1_._OnGuideEnd
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L3_1 = {}
  L4_1 = _UPVALUE2_.EGuideEvent
  L4_1 = L4_1.evtGuideEnd
  L5_1 = _UPVALUE1_._OnGuideEndReport
  L3_1[1] = L4_1
  L3_1[2] = L5_1
  L4_1 = {}
  L5_1 = _UPVALUE2_.EGuideEvent
  L5_1 = L5_1.evtGuideNewPlayerStageUpdate
  L6_1 = _UPVALUE1_._OnGuideUpdate
  L4_1[1] = L5_1
  L4_1[2] = L6_1
  L5_1 = {}
  L6_1 = _UPVALUE2_.EGuideEvent
  L6_1 = L6_1.evtGuideClick
  L7_1 = _UPVALUE1_._OnGuideClick
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L6_1 = {}
  L7_1 = _UPVALUE2_.EGuideEvent
  L7_1 = L7_1.evtOnGuideMsg
  L8_1 = _UPVALUE1_.OnGuideMsg
  L6_1[1] = L7_1
  L6_1[2] = L8_1
  L7_1 = {}
  L8_1 = _UPVALUE2_.EGuideEvent
  L8_1 = L8_1.evtLootingAiTagChanged
  L9_1 = _UPVALUE1_._OnLootingAiTagChanged
  L7_1[1] = L8_1
  L7_1[2] = L9_1
  L8_1 = {}
  L9_1 = Module
  L9_1 = L9_1.Reconnect
  L9_1 = L9_1.Config
  L9_1 = L9_1.Events
  L9_1 = L9_1.evtOnCancelReconnectMatchBtnClicked
  L10_1 = _UPVALUE1_._OnCancelReconnetBtnClick
  L8_1[1] = L9_1
  L8_1[2] = L10_1
  L9_1 = {}
  L10_1 = Module
  L10_1 = L10_1.Reconnect
  L10_1 = L10_1.Config
  L10_1 = L10_1.Events
  L10_1 = L10_1.evtOnCancelReconnectMatchRes
  L11_1 = _UPVALUE1_._OnCancelReconnetRes_Reflow
  L9_1[1] = L10_1
  L9_1[2] = L11_1
  L10_1 = {}
  L11_1 = Server
  L11_1 = L11_1.SettlementServer
  L11_1 = L11_1.Events
  L11_1 = L11_1.evtSettlementPreStart
  L12_1 = _UPVALUE1_._OnSettlementPreStart
  L10_1[1] = L11_1
  L10_1[2] = L12_1
  L11_1 = {}
  L12_1 = Server
  L12_1 = L12_1.SettlementServer
  L12_1 = L12_1.Events
  L12_1 = L12_1.evtNoExceptionSettlement
  L13_1 = _UPVALUE1_._OnNoExceptionSettlement
  L11_1[1] = L12_1
  L11_1[2] = L13_1
  L12_1 = {}
  L13_1 = Module
  L13_1 = L13_1.Settlement
  L13_1 = L13_1.Config
  L13_1 = L13_1.Events
  L13_1 = L13_1.evtNotSeeExceptionSettlement
  L14_1 = _UPVALUE1_._OnNoExceptionSettlement
  L12_1[1] = L13_1
  L12_1[2] = L14_1
  L13_1 = {}
  L14_1 = Server
  L14_1 = L14_1.SettlementServer
  L14_1 = L14_1.Events
  L14_1 = L14_1.evtSettlementUILoadFinished
  L15_1 = _UPVALUE1_._OnSettlementUIOpenFinished
  L13_1[1] = L14_1
  L13_1[2] = L15_1
  L14_1 = {}
  L15_1 = Module
  L15_1 = L15_1.Settlement
  L15_1 = L15_1.Config
  L15_1 = L15_1.Events
  L15_1 = L15_1.evtSkillTutorialClicked
  L16_1 = _UPVALUE1_._OnSettlementSkillTutorialClicked
  L14_1[1] = L15_1
  L14_1[2] = L16_1
  L15_1 = {}
  L16_1 = LuaGlobalEvents
  L16_1 = L16_1.evtStageChangeLeave
  L17_1 = _UPVALUE1_._OnStageChangeLeave
  L15_1[1] = L16_1
  L15_1[2] = L17_1
  L16_1 = {}
  L17_1 = Module
  L17_1 = L17_1.CommonBar
  L17_1 = L17_1.Config
  L17_1 = L17_1.evtTabIndexChanged
  L18_1 = _UPVALUE1_._OnCommonBarTabIndexChanged
  L16_1[1] = L17_1
  L16_1[2] = L18_1
  L17_1 = {}
  L18_1 = Module
  L18_1 = L18_1.IrisSafeHouse
  L18_1 = L18_1.Config
  L18_1 = L18_1.evtSafeHouseHUDOpenAnimFinish
  L19_1 = _UPVALUE1_._OnSafeHouseHUDOpenFinished
  L17_1[1] = L18_1
  L17_1[2] = L19_1
  L18_1 = {}
  L19_1 = Module
  L19_1 = L19_1.IrisSafeHouse
  L19_1 = L19_1.Config
  L19_1 = L19_1.evtIrisWorldEntryOnHideBegin
  L20_1 = _UPVALUE1_._OnIrisWorldEntryOnHideBegin
  L18_1[1] = L19_1
  L18_1[2] = L20_1
  L19_1 = {}
  L20_1 = Module
  L20_1 = L20_1.IrisSafeHouse
  L20_1 = L20_1.Config
  L20_1 = L20_1.evtGoBtnClicked
  L21_1 = _UPVALUE1_._OnGoSolBtnClicked
  L19_1[1] = L20_1
  L19_1[2] = L21_1
  L20_1 = {}
  L21_1 = Module
  L21_1 = L21_1.IrisSafeHouse
  L21_1 = L21_1.Config
  L21_1 = L21_1.evtReadyBtnClicked
  L22_1 = _UPVALUE1_._OnReadySolBtnClicked
  L20_1[1] = L21_1
  L20_1[2] = L22_1
  L21_1 = {}
  L22_1 = Module
  L22_1 = L22_1.Inventory
  L22_1 = L22_1.Config
  L22_1 = L22_1.Events
  L22_1 = L22_1.evtWareHouseMainOpenFinish
  L23_1 = _UPVALUE1_._OnWarehouseMainShow
  L21_1[1] = L22_1
  L21_1[2] = L23_1
  L22_1 = {}
  L23_1 = Module
  L23_1 = L23_1.Inventory
  L23_1 = L23_1.Config
  L23_1 = L23_1.Events
  L23_1 = L23_1.evtWareHouseMainOnHideBegin
  L24_1 = _UPVALUE1_._OnWareHouseMainHideBegin
  L22_1[1] = L23_1
  L22_1[2] = L24_1
  L23_1 = {}
  L24_1 = Module
  L24_1 = L24_1.Inventory
  L24_1 = L24_1.Config
  L24_1 = L24_1.Events
  L24_1 = L24_1.evtRepairWindowRepairBtnClick
  L25_1 = _UPVALUE1_._OnRepairWindowRepairBtnClick
  L23_1[1] = L24_1
  L23_1[2] = L25_1
  L24_1 = {}
  L25_1 = Module
  L25_1 = L25_1.Inventory
  L25_1 = L25_1.Config
  L25_1 = L25_1.Events
  L25_1 = L25_1.evtRepairWindowRepairFailedByNoEnoughCurrency
  L26_1 = _UPVALUE1_._OnRepairWindowRepairFailedByNoEnoughCurrency
  L24_1[1] = L25_1
  L24_1[2] = L26_1
  L25_1 = {}
  L26_1 = Module
  L26_1 = L26_1.Inventory
  L26_1 = L26_1.Config
  L26_1 = L26_1.Events
  L26_1 = L26_1.evtRepairWindowShowBegin
  L27_1 = _UPVALUE1_._OnRepairWindowShowBegin
  L25_1[1] = L26_1
  L25_1[2] = L27_1
  L26_1 = {}
  L27_1 = Module
  L27_1 = L27_1.Inventory
  L27_1 = L27_1.Config
  L27_1 = L27_1.Events
  L27_1 = L27_1.evtRepairWindowHideBegin
  L28_1 = _UPVALUE1_._OnRepairWindowHideBegin
  L26_1[1] = L27_1
  L26_1[2] = L28_1
  L27_1 = {}
  L28_1 = Module
  L28_1 = L28_1.Inventory
  L28_1 = L28_1.Config
  L28_1 = L28_1.Events
  L28_1 = L28_1.evtWareHouseWithTabExtArrangeBtnPressed
  L29_1 = _UPVALUE1_._OnWareHouseWithTabExtArrangeBtnPressed
  L27_1[1] = L28_1
  L27_1[2] = L29_1
  L28_1 = {}
  L29_1 = Module
  L29_1 = L29_1.ItemDetail
  L29_1 = L29_1.Config
  L29_1 = L29_1.evtItemDetailBtnCreateFinish
  L30_1 = _UPVALUE1_._OnItemDetailBtnCreateFinish
  L28_1[1] = L29_1
  L28_1[2] = L30_1
  L29_1 = {}
  L30_1 = Module
  L30_1 = L30_1.ItemDetail
  L30_1 = L30_1.Config
  L30_1 = L30_1.evtItemDetailPanelTryOpen
  L31_1 = _UPVALUE1_._OnItemDetailPanelTryOpen
  L29_1[1] = L30_1
  L29_1[2] = L31_1
  L30_1 = {}
  L31_1 = Module
  L31_1 = L31_1.ItemDetail
  L31_1 = L31_1.Config
  L31_1 = L31_1.evtItemDetailSellClicked
  L32_1 = _UPVALUE1_._OnItemDetailSellClicked
  L30_1[1] = L31_1
  L30_1[2] = L32_1
  L31_1 = {}
  L32_1 = Module
  L32_1 = L32_1.Auction
  L32_1 = L32_1.Config
  L32_1 = L32_1.Events
  L32_1 = L32_1.evtAuctionOnShelfUncountableSellOpen
  L33_1 = _UPVALUE1_._OnAuctionOnShelfUncountableSellOpen
  L31_1[1] = L32_1
  L31_1[2] = L33_1
  L32_1 = {}
  L33_1 = Module
  L33_1 = L33_1.Looting
  L33_1 = L33_1.Config
  L33_1 = L33_1.Events
  L33_1 = L33_1.evtOpenLootingUI
  L34_1 = _UPVALUE1_._OnGuideLooting
  L32_1[1] = L33_1
  L32_1[2] = L34_1
  L33_1 = {}
  L34_1 = Module
  L34_1 = L34_1.Looting
  L34_1 = L34_1.Config
  L34_1 = L34_1.Events
  L34_1 = L34_1.evtCloseLootingUI
  L35_1 = _UPVALUE1_._OnLootingClose
  L33_1[1] = L34_1
  L33_1[2] = L35_1
  L34_1 = {}
  L35_1 = Module
  L35_1 = L35_1.Settlement
  L35_1 = L35_1.Config
  L35_1 = L35_1.Events
  L35_1 = L35_1.evtEvacuateTrophyViewLoadFinish
  L36_1 = _UPVALUE1_._OnEvacuateTrophyShow
  L34_1[1] = L35_1
  L34_1[2] = L36_1
  L35_1 = {}
  L36_1 = Module
  L36_1 = L36_1.Quest
  L36_1 = L36_1.Config
  L36_1 = L36_1.evtQuestChapterLoadFinish
  L37_1 = _UPVALUE1_._OnQuestChapterShow
  L35_1[1] = L36_1
  L35_1[2] = L37_1
  L36_1 = {}
  L37_1 = Module
  L37_1 = L37_1.Shop
  L37_1 = L37_1.Config
  L37_1 = L37_1.evtShopChooseOpenFinish
  L38_1 = _UPVALUE1_._OnShopChooseShow
  L36_1[1] = L37_1
  L36_1[2] = L38_1
  L37_1 = {}
  L38_1 = Module
  L38_1 = L38_1.Auction
  L38_1 = L38_1.Config
  L38_1 = L38_1.Events
  L38_1 = L38_1.evtAuctionSellAuctionFail
  L39_1 = _UPVALUE1_._OnAuctionSellAuctionFail
  L37_1[1] = L38_1
  L37_1[2] = L39_1
  L38_1 = {}
  L39_1 = Module
  L39_1 = L39_1.Auction
  L39_1 = L39_1.Config
  L39_1 = L39_1.Events
  L39_1 = L39_1.evtAuctionSellAuctionClicked
  L40_1 = _UPVALUE1_._OnAuctionSellAuctionClicked
  L38_1[1] = L39_1
  L38_1[2] = L40_1
  L39_1 = {}
  L40_1 = Module
  L40_1 = L40_1.Auction
  L40_1 = L40_1.Config
  L40_1 = L40_1.Events
  L40_1 = L40_1.evtAuctionSellOpen
  L41_1 = _UPVALUE1_._OnAuctionSellOpen
  L39_1[1] = L40_1
  L39_1[2] = L41_1
  L40_1 = {}
  L41_1 = Module
  L41_1 = L41_1.Auction
  L41_1 = L41_1.Config
  L41_1 = L41_1.Events
  L41_1 = L41_1.evtAuctionSellHide
  L42_1 = _UPVALUE1_._OnAuctionSellHide
  L40_1[1] = L41_1
  L40_1[2] = L42_1
  L41_1 = {}
  L42_1 = Module
  L42_1 = L42_1.Auction
  L42_1 = L42_1.Config
  L42_1 = L42_1.Events
  L42_1 = L42_1.evtAuctionRealSellAuctionClicked
  L43_1 = _UPVALUE1_._OnAuctionRealSellAuctionClicked
  L41_1[1] = L42_1
  L41_1[2] = L43_1
  L42_1 = {}
  L43_1 = Module
  L43_1 = L43_1.Auction
  L43_1 = L43_1.Config
  L43_1 = L43_1.Events
  L43_1 = L43_1.evtAuctionShelveClose
  L44_1 = _UPVALUE1_._OnAuctionShelveClose
  L42_1[1] = L43_1
  L42_1[2] = L44_1
  L43_1 = {}
  L44_1 = Module
  L44_1 = L44_1.Reward
  L44_1 = L44_1.Config
  L44_1 = L44_1.Events
  L44_1 = L44_1.evtPathOfGrowthLevelUpPanelOpen
  L45_1 = _UPVALUE1_._OnPathOfGrowthLevelUpPanelOpen
  L43_1[1] = L44_1
  L43_1[2] = L45_1
  L44_1 = {}
  L45_1 = Server
  L45_1 = L45_1.RoleInfoServer
  L45_1 = L45_1.Events
  L45_1 = L45_1.evtSeasonLevelUpdate
  L46_1 = _UPVALUE1_._OnLevelChanged
  L44_1[1] = L45_1
  L44_1[2] = L46_1
  L45_1 = {}
  L46_1 = Module
  L46_1 = L46_1.BattlefieldEntry
  L46_1 = L46_1.Config
  L46_1 = L46_1.evtMainPanelShowBegin
  L47_1 = _UPVALUE1_._OnMpMainPanelShowBegin
  L45_1[1] = L46_1
  L45_1[2] = L47_1
  L46_1 = {}
  L47_1 = Module
  L47_1 = L47_1.BattlefieldEntry
  L47_1 = L47_1.Config
  L47_1 = L47_1.evtMainPanelOpen
  L48_1 = _UPVALUE1_._OnMpMainUIOpen
  L46_1[1] = L47_1
  L46_1[2] = L48_1
  L47_1 = {}
  L48_1 = Module
  L48_1 = L48_1.BattlefieldEntry
  L48_1 = L48_1.Config
  L48_1 = L48_1.evtMainPanelHide
  L49_1 = _UPVALUE1_._OnMpMainUIHide
  L47_1[1] = L48_1
  L47_1[2] = L49_1
  L48_1 = {}
  L49_1 = Module
  L49_1 = L49_1.BattlefieldEntry
  L49_1 = L49_1.Config
  L49_1 = L49_1.evtMainPanelShowAnimFinish
  L50_1 = _UPVALUE1_._OnMpMainUIOpenFinished
  L48_1[1] = L49_1
  L48_1[2] = L50_1
  L49_1 = {}
  L50_1 = Module
  L50_1 = L50_1.BattlefieldEntry
  L50_1 = L50_1.Config
  L50_1 = L50_1.evtStartClicked
  L51_1 = _UPVALUE1_._OnMpStartClicked
  L49_1[1] = L50_1
  L49_1[2] = L51_1
  L50_1 = {}
  L51_1 = Module
  L51_1 = L51_1.BattlefieldEntry
  L51_1 = L51_1.Config
  L51_1 = L51_1.evtModeSelectorOnShowBegin
  L52_1 = _UPVALUE1_._OnBattlefieldEntryModeSelectorShowBegin
  L50_1[1] = L51_1
  L50_1[2] = L52_1
  L0_1[1] = L1_1
  L0_1[2] = L2_1
  L0_1[3] = L3_1
  L0_1[4] = L4_1
  L0_1[5] = L5_1
  L0_1[6] = L6_1
  L0_1[7] = L7_1
  L0_1[8] = L8_1
  L0_1[9] = L9_1
  L0_1[10] = L10_1
  L0_1[11] = L11_1
  L0_1[12] = L12_1
  L0_1[13] = L13_1
  L0_1[14] = L14_1
  L0_1[15] = L15_1
  L0_1[16] = L16_1
  L0_1[17] = L17_1
  L0_1[18] = L18_1
  L0_1[19] = L19_1
  L0_1[20] = L20_1
  L0_1[21] = L21_1
  L0_1[22] = L22_1
  L0_1[23] = L23_1
  L0_1[24] = L24_1
  L0_1[25] = L25_1
  L0_1[26] = L26_1
  L0_1[27] = L27_1
  L0_1[28] = L28_1
  L0_1[29] = L29_1
  L0_1[30] = L30_1
  L0_1[31] = L31_1
  L0_1[32] = L32_1
  L0_1[33] = L33_1
  L0_1[34] = L34_1
  L0_1[35] = L35_1
  L0_1[36] = L36_1
  L0_1[37] = L37_1
  L0_1[38] = L38_1
  L0_1[39] = L39_1
  L0_1[40] = L40_1
  L0_1[41] = L41_1
  L0_1[42] = L42_1
  L0_1[43] = L43_1
  L0_1[44] = L44_1
  L0_1[45] = L45_1
  L0_1[46] = L46_1
  L0_1[47] = L47_1
  L0_1[48] = L48_1
  L0_1[49] = L49_1
  L0_1[50] = L50_1
  L1_1 = {}
  L2_1 = Module
  L2_1 = L2_1.Auction
  L2_1 = L2_1.Config
  L2_1 = L2_1.Events
  L2_1 = L2_1.evtAuctionOpenFinishHD
  L3_1 = _UPVALUE1_._OnAuctionShow
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L2_1 = {}
  L3_1 = Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.events
  L3_1 = L3_1.evtTipsRecordFetchDataFinished
  L4_1 = _UPVALUE1_._OnTipsRecordInitFinished
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L3_1 = {}
  L4_1 = Server
  L4_1 = L4_1.GuideServer
  L4_1 = L4_1.Events
  L4_1 = L4_1.evtWaitServerGuideDataStateUpdate
  L5_1 = _UPVALUE1_._SetInputStateAllPlatform
  L3_1[1] = L4_1
  L3_1[2] = L5_1
  L4_1 = {}
  L5_1 = Server
  L5_1 = L5_1.GuideServer
  L5_1 = L5_1.Events
  L5_1 = L5_1.evtSkipAllGuide
  L6_1 = _UPVALUE1_._OnServerSkipAllGuide
  L4_1[1] = L5_1
  L4_1[2] = L6_1
  L5_1 = {}
  L6_1 = Server
  L6_1 = L6_1.GuideServer
  L6_1 = L6_1.Events
  L6_1 = L6_1.evtStopAllGuide
  L7_1 = _UPVALUE1_._OnServerStopAllGuide
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L6_1 = {}
  L7_1 = Module
  L7_1 = L7_1.SandBoxMap
  L7_1 = L7_1.Config
  L7_1 = L7_1.evtSandBoxShowBegin
  L8_1 = _UPVALUE1_._OnSandBoxMapShowBegin
  L6_1[1] = L7_1
  L6_1[2] = L8_1
  L7_1 = {}
  L8_1 = Module
  L8_1 = L8_1.SandBoxMap
  L8_1 = L8_1.Config
  L8_1 = L8_1.evtSandBoxHideBegin
  L9_1 = _UPVALUE1_._OnSandBoxMapHideBegin
  L7_1[1] = L8_1
  L7_1[2] = L9_1
  L8_1 = {}
  L9_1 = Module
  L9_1 = L9_1.SandBoxMap
  L9_1 = L9_1.Config
  L9_1 = L9_1.evtOnUnlockAnimFinished
  L10_1 = _UPVALUE1_._OnSandBoxUnlockAnimFInished
  L8_1[1] = L9_1
  L8_1[2] = L10_1
  L9_1 = {}
  L10_1 = Module
  L10_1 = L10_1.SandBoxMap
  L10_1 = L10_1.Config
  L10_1 = L10_1.evtSandBoxShow
  L11_1 = _UPVALUE1_._OnSandBoxMapShow
  L9_1[1] = L10_1
  L9_1[2] = L11_1
  L10_1 = {}
  L11_1 = Module
  L11_1 = L11_1.SandBoxMap
  L11_1 = L11_1.Config
  L11_1 = L11_1.evtClickSandBoxTarget
  L12_1 = _UPVALUE1_._OnClickSandBoxTarget
  L10_1[1] = L11_1
  L10_1[2] = L12_1
  L11_1 = {}
  L12_1 = Module
  L12_1 = L12_1.SandBoxMap
  L12_1 = L12_1.Config
  L12_1 = L12_1.evtSOLConfirmBtnClicked
  L13_1 = _UPVALUE1_._OnSandBoxConfirmBtnClicked
  L11_1[1] = L12_1
  L11_1[2] = L13_1
  L12_1 = {}
  L13_1 = Module
  L13_1 = L13_1.SandBoxMap
  L13_1 = L13_1.Config
  L13_1 = L13_1.evtStrategicSelectionSOLMainPanelRefresh
  L14_1 = _UPVALUE1_._OnStrategicSelectionSOLMainPanelRefresh
  L12_1[1] = L13_1
  L12_1[2] = L14_1
  L13_1 = {}
  L14_1 = Module
  L14_1 = L14_1.SandBoxMap
  L14_1 = L14_1.Config
  L14_1 = L14_1.evtPostRefreshPanel
  L15_1 = _UPVALUE1_._OnSandBoxPostRefreshPanel
  L13_1[1] = L14_1
  L13_1[2] = L15_1
  L14_1 = {}
  L15_1 = Module
  L15_1 = L15_1.SandBoxMap
  L15_1 = L15_1.Config
  L15_1 = L15_1.evtStrategicSelectionSOLSubModeChange
  L16_1 = _UPVALUE1_._OnSandBoxStrategicSelectionSOLSubModeChange
  L14_1[1] = L15_1
  L14_1[2] = L16_1
  L15_1 = {}
  L16_1 = Module
  L16_1 = L16_1.SandBoxMap
  L16_1 = L16_1.Config
  L16_1 = L16_1.evtStrategicSelectionSOLActionFileOnShowBegin
  L17_1 = _UPVALUE1_._OnSandBoxStrategicSelectionSOLActionFileOnShowBegin
  L15_1[1] = L16_1
  L15_1[2] = L17_1
  L16_1 = {}
  L17_1 = Module
  L17_1 = L17_1.SandBoxMap
  L17_1 = L17_1.Config
  L17_1 = L17_1.evtStrategicSelectionSOLActionFileOnHideBegin
  L18_1 = _UPVALUE1_._OnSandBoxStrategicSelectionSOLActionFileOnHideBegin
  L16_1[1] = L17_1
  L16_1[2] = L18_1
  L17_1 = {}
  L18_1 = Module
  L18_1 = L18_1.SandBoxMap
  L18_1 = L18_1.Config
  L18_1 = L18_1.evtOnStrategicSelectionMapDownloadBtnClicked
  L19_1 = _UPVALUE1_._OnStrategicSelectionMapDownloadBtnClicked
  L17_1[1] = L18_1
  L17_1[2] = L19_1
  L18_1 = {}
  L19_1 = Module
  L19_1 = L19_1.CommonTips
  L19_1 = L19_1.Config
  L19_1 = L19_1.Events
  L19_1 = L19_1.evtCommonWindowOpenNeedPauseGuide
  L20_1 = _UPVALUE1_._OnOpenPauseGuideUI
  L18_1[1] = L19_1
  L18_1[2] = L20_1
  L19_1 = {}
  L20_1 = Module
  L20_1 = L20_1.CommonTips
  L20_1 = L20_1.Config
  L20_1 = L20_1.Events
  L20_1 = L20_1.evtCommonWindowCloseNeedPauseGuide
  L21_1 = _UPVALUE1_._OnClosePauseGuideUI
  L19_1[1] = L20_1
  L19_1[2] = L21_1
  L20_1 = {}
  L21_1 = Module
  L21_1 = L21_1.SystemSetting
  L21_1 = L21_1.Config
  L21_1 = L21_1.Event
  L21_1 = L21_1.evtSystemSettingHDEntraceOnShowBegin
  L22_1 = _UPVALUE1_._OnSystemSettingHDEntranceOnShowBegin
  L20_1[1] = L21_1
  L20_1[2] = L22_1
  L21_1 = {}
  L22_1 = Module
  L22_1 = L22_1.SystemSetting
  L22_1 = L22_1.Config
  L22_1 = L22_1.Event
  L22_1 = L22_1.evtSystemSettingHDEntranceOnHideBegin
  L23_1 = _UPVALUE1_._OnSystemSettingHDEntranceOnHideBegin
  L21_1[1] = L22_1
  L21_1[2] = L23_1
  L22_1 = {}
  L23_1 = Module
  L23_1 = L23_1.SystemSetting
  L23_1 = L23_1.Config
  L23_1 = L23_1.Event
  L23_1 = L23_1.evtSettingMainShowBeginHD
  L24_1 = _UPVALUE1_._OnSettingMainShowBeginHD
  L22_1[1] = L23_1
  L22_1[2] = L24_1
  L23_1 = {}
  L24_1 = Module
  L24_1 = L24_1.SystemSetting
  L24_1 = L24_1.Config
  L24_1 = L24_1.Event
  L24_1 = L24_1.evtSettingMainHideHD
  L25_1 = _UPVALUE1_._OnSettingMainHideHD
  L23_1[1] = L24_1
  L23_1[2] = L25_1
  L24_1 = {}
  L25_1 = Module
  L25_1 = L25_1.SystemSetting
  L25_1 = L25_1.Config
  L25_1 = L25_1.Event
  L25_1 = L25_1.evtSettingBrightnessShowHD
  L26_1 = _UPVALUE1_._OnSettingBrightnessShowHD
  L24_1[1] = L25_1
  L24_1[2] = L26_1
  L25_1 = {}
  L26_1 = Module
  L26_1 = L26_1.SystemSetting
  L26_1 = L26_1.Config
  L26_1 = L26_1.Event
  L26_1 = L26_1.evtSettingBrightnessHideHD
  L27_1 = _UPVALUE1_._OnSettingBrightnessHideHD
  L25_1[1] = L26_1
  L25_1[2] = L27_1
  L26_1 = {}
  L27_1 = Module
  L27_1 = L27_1.SystemSetting
  L27_1 = L27_1.Config
  L27_1 = L27_1.Event
  L27_1 = L27_1.evtSystemSettingMainUIOpen
  L28_1 = _UPVALUE1_._OnSystemSettingMainUIOpen
  L26_1[1] = L27_1
  L26_1[2] = L28_1
  L27_1 = {}
  L28_1 = Module
  L28_1 = L28_1.SystemSetting
  L28_1 = L28_1.Config
  L28_1 = L28_1.Event
  L28_1 = L28_1.evtSystemSettingMainUIClose
  L29_1 = _UPVALUE1_._OnSystemSettingMainUIClose
  L27_1[1] = L28_1
  L27_1[2] = L29_1
  L28_1 = {}
  L29_1 = Module
  L29_1 = L29_1.ArmedForce
  L29_1 = L29_1.Config
  L29_1 = L29_1.evtArmedForceMainShow
  L30_1 = _UPVALUE1_._OnArmedForceMainBeginShow
  L28_1[1] = L29_1
  L28_1[2] = L30_1
  L29_1 = {}
  L30_1 = Module
  L30_1 = L30_1.ArmedForce
  L30_1 = L30_1.Config
  L30_1 = L30_1.evtArmedForceMainHide
  L31_1 = _UPVALUE1_._OnArmedForceMainHide
  L29_1[1] = L30_1
  L29_1[2] = L31_1
  L30_1 = {}
  L31_1 = Module
  L31_1 = L31_1.ArmedForce
  L31_1 = L31_1.Config
  L31_1 = L31_1.evtArmedForceQuickOperationOpen
  L32_1 = _UPVALUE1_._OnArmedForceQuickOperationOpenBegin
  L30_1[1] = L31_1
  L30_1[2] = L32_1
  L31_1 = {}
  L32_1 = Module
  L32_1 = L32_1.ArmedForce
  L32_1 = L32_1.Config
  L32_1 = L32_1.evtArmedForceQuickOperationTryOpen
  L33_1 = _UPVALUE1_._OnAssemblyQuickOperationTryOpen
  L31_1[1] = L32_1
  L31_1[2] = L33_1
  L32_1 = {}
  L33_1 = Module
  L33_1 = L33_1.ArmedForce
  L33_1 = L33_1.Config
  L33_1 = L33_1.evtAssemblySquadPickOpenFinish
  L34_1 = _UPVALUE1_._OnAssemblySquadPickOpenFinish
  L32_1[1] = L33_1
  L32_1[2] = L34_1
  L33_1 = {}
  L34_1 = Module
  L34_1 = L34_1.ArmedForce
  L34_1 = L34_1.Config
  L34_1 = L34_1.evtAssemblySquadPickHeroClicked
  L35_1 = _UPVALUE1_._OnAssemblySquadPickHeroClicked
  L33_1[1] = L34_1
  L33_1[2] = L35_1
  L34_1 = {}
  L35_1 = Module
  L35_1 = L35_1.ArmedForce
  L35_1 = L35_1.Config
  L35_1 = L35_1.evtOnOperationItemAddClicked
  L36_1 = _UPVALUE1_._OnArmedForceOperationItemClicked
  L34_1[1] = L35_1
  L34_1[2] = L36_1
  L35_1 = {}
  L36_1 = Module
  L36_1 = L36_1.Login
  L36_1 = L36_1.Config
  L36_1 = L36_1.Events
  L36_1 = L36_1.evtOnGatewayKickPlayer
  L37_1 = _UPVALUE1_._OnGatewayKickPlayer
  L35_1[1] = L36_1
  L35_1[2] = L37_1
  L36_1 = {}
  L37_1 = Server
  L37_1 = L37_1.ModuleUnlockServer
  L37_1 = L37_1.Events
  L37_1 = L37_1.evtSwitchMoudleUnlock
  L38_1 = _UPVALUE1_._OnEvtSwitchMoudleUnlock
  L36_1[1] = L37_1
  L36_1[2] = L38_1
  L37_1 = {}
  L38_1 = Module
  L38_1 = L38_1.Settlement
  L38_1 = L38_1.Config
  L38_1 = L38_1.Events
  L38_1 = L38_1.evtContinueClicked
  L39_1 = _UPVALUE1_._OnEvacuateContinueClicked
  L37_1[1] = L38_1
  L37_1[2] = L39_1
  L38_1 = {}
  L39_1 = Server
  L39_1 = L39_1.LootingServer
  L39_1 = L39_1.Events
  L39_1 = L39_1.evtLootingItemMove
  L40_1 = _UPVALUE1_._OnLootingItemMove
  L38_1[1] = L39_1
  L38_1[2] = L40_1
  L39_1 = {}
  L40_1 = Module
  L40_1 = L40_1.CommonWidget
  L40_1 = L40_1.Config
  L40_1 = L40_1.Events
  L40_1 = L40_1.evtGlobalItemDragStart
  L41_1 = _UPVALUE1_._OnItemDragStart
  L39_1[1] = L40_1
  L39_1[2] = L41_1
  L40_1 = {}
  L41_1 = Module
  L41_1 = L41_1.CommonWidget
  L41_1 = L41_1.Config
  L41_1 = L41_1.Events
  L41_1 = L41_1.evtGlobalItemDragCancelled
  L42_1 = _UPVALUE1_._OnItemDragCancelled
  L40_1[1] = L41_1
  L40_1[2] = L42_1
  L41_1 = {}
  L42_1 = Server
  L42_1 = L42_1.MatchServer
  L42_1 = L42_1.Events
  L42_1 = L42_1.evtBeginSeamless
  L43_1 = _UPVALUE1_._OnBeginSeamless
  L41_1[1] = L42_1
  L41_1[2] = L43_1
  L42_1 = {}
  L43_1 = Module
  L43_1 = L43_1.CommonWidget
  L43_1 = L43_1.Config
  L43_1 = L43_1.Events
  L43_1 = L43_1.evtGlobalItemDrop
  L44_1 = _UPVALUE1_._OnItemDrop
  L42_1[1] = L43_1
  L42_1[2] = L44_1
  L43_1 = {}
  L44_1 = DFMGlobalEvents
  L44_1 = L44_1.evtBusinessShutDown
  L45_1 = _UPVALUE1_._OnLuaBusinessShutDown
  L43_1[1] = L44_1
  L43_1[2] = L45_1
  L44_1 = {}
  L45_1 = Facade
  L45_1 = L45_1.ProtoManager
  L45_1 = L45_1.Events
  L45_1 = L45_1.evtOnRelayConnected
  L46_1 = _UPVALUE1_._OnConnectSuccess
  L44_1[1] = L45_1
  L44_1[2] = L46_1
  L45_1 = {}
  L46_1 = Facade
  L46_1 = L46_1.UIManager
  L46_1 = L46_1.Events
  L46_1 = L46_1.evtStackUIChanged
  L47_1 = _UPVALUE1_._OnStackUIChanged
  L45_1[1] = L46_1
  L45_1[2] = L47_1
  L46_1 = {}
  L47_1 = Facade
  L47_1 = L47_1.UIManager
  L47_1 = L47_1.Events
  L47_1 = L47_1.evtPopUIChanged
  L48_1 = _UPVALUE1_._OnPopUIChanged
  L46_1[1] = L47_1
  L46_1[2] = L48_1
  L47_1 = {}
  L48_1 = Module
  L48_1 = L48_1.Inventory
  L48_1 = L48_1.Config
  L48_1 = L48_1.Events
  L48_1 = L48_1.evtOnBatchSellWindowShow
  L49_1 = _UPVALUE1_._OnBatchSellWindowShow
  L47_1[1] = L48_1
  L47_1[2] = L49_1
  L48_1 = {}
  L49_1 = Module
  L49_1 = L49_1.Inventory
  L49_1 = L49_1.Config
  L49_1 = L49_1.Events
  L49_1 = L49_1.evtTrySale
  L50_1 = _UPVALUE1_._OnTrySale
  L48_1[1] = L49_1
  L48_1[2] = L50_1
  L49_1 = {}
  L50_1 = Module
  L50_1 = L50_1.Inventory
  L50_1 = L50_1.Config
  L50_1 = L50_1.Events
  L50_1 = L50_1.evtWarehouseEquipSlotViewOnDrop
  L51_1 = _UPVALUE1_._OnWarehouseEquipSlotViewOnDrop
  L49_1[1] = L50_1
  L49_1[2] = L51_1
  L50_1 = {}
  L51_1 = Module
  L51_1 = L51_1.Settlement
  L51_1 = L51_1.Config
  L51_1 = L51_1.Events
  L51_1 = L51_1.evtExpUpShow
  L52_1 = _UPVALUE1_._OnMpExpUpShow
  L50_1[1] = L51_1
  L50_1[2] = L52_1
  L0_1[51] = L1_1
  L0_1[52] = L2_1
  L0_1[53] = L3_1
  L0_1[54] = L4_1
  L0_1[55] = L5_1
  L0_1[56] = L6_1
  L0_1[57] = L7_1
  L0_1[58] = L8_1
  L0_1[59] = L9_1
  L0_1[60] = L10_1
  L0_1[61] = L11_1
  L0_1[62] = L12_1
  L0_1[63] = L13_1
  L0_1[64] = L14_1
  L0_1[65] = L15_1
  L0_1[66] = L16_1
  L0_1[67] = L17_1
  L0_1[68] = L18_1
  L0_1[69] = L19_1
  L0_1[70] = L20_1
  L0_1[71] = L21_1
  L0_1[72] = L22_1
  L0_1[73] = L23_1
  L0_1[74] = L24_1
  L0_1[75] = L25_1
  L0_1[76] = L26_1
  L0_1[77] = L27_1
  L0_1[78] = L28_1
  L0_1[79] = L29_1
  L0_1[80] = L30_1
  L0_1[81] = L31_1
  L0_1[82] = L32_1
  L0_1[83] = L33_1
  L0_1[84] = L34_1
  L0_1[85] = L35_1
  L0_1[86] = L36_1
  L0_1[87] = L37_1
  L0_1[88] = L38_1
  L0_1[89] = L39_1
  L0_1[90] = L40_1
  L0_1[91] = L41_1
  L0_1[92] = L42_1
  L0_1[93] = L43_1
  L0_1[94] = L44_1
  L0_1[95] = L45_1
  L0_1[96] = L46_1
  L0_1[97] = L47_1
  L0_1[98] = L48_1
  L0_1[99] = L49_1
  L0_1[100] = L50_1
  L1_1 = {}
  L2_1 = Module
  L2_1 = L2_1.Settlement
  L2_1 = L2_1.Config
  L2_1 = L2_1.Events
  L2_1 = L2_1.evtWeaponExpShow
  L3_1 = _UPVALUE1_._OnMpWeaponExpUpShow
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L2_1 = {}
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtOnMpPresetPanelShow
  L4_1 = _UPVALUE1_._OnMpPresetPanelShow
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L3_1 = {}
  L4_1 = Module
  L4_1 = L4_1.ArmedForce
  L4_1 = L4_1.Config
  L4_1 = L4_1.evtOnMpPresetPanelHide
  L5_1 = _UPVALUE1_._OnMpPresetPanelHide
  L3_1[1] = L4_1
  L3_1[2] = L5_1
  L4_1 = {}
  L5_1 = Module
  L5_1 = L5_1.ArmedForce
  L5_1 = L5_1.Config
  L5_1 = L5_1.evtAssemblyMainPanelRentalBtnClicked
  L6_1 = _UPVALUE1_._OnAssemblyMainPanelRentalBtnClicked
  L4_1[1] = L5_1
  L4_1[2] = L6_1
  L5_1 = {}
  L6_1 = Module
  L6_1 = L6_1.ArmedForce
  L6_1 = L6_1.Config
  L6_1 = L6_1.evtOnAssemblySelectionMPMainShow
  L7_1 = _UPVALUE1_._OnAssemblySelectionMPMainShow
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L6_1 = {}
  L7_1 = Module
  L7_1 = L7_1.ArmedForce
  L7_1 = L7_1.Config
  L7_1 = L7_1.evtOnAssemblySelectionMPMainHide
  L8_1 = _UPVALUE1_._OnAssemblySelectionMPMainHide
  L6_1[1] = L7_1
  L6_1[2] = L8_1
  L7_1 = {}
  L8_1 = Module
  L8_1 = L8_1.ArmedForce
  L8_1 = L8_1.Config
  L8_1 = L8_1.evtAssemblySelectionMainShow
  L9_1 = _UPVALUE1_._OnAssemblySelectionMainShow
  L7_1[1] = L8_1
  L7_1[2] = L9_1
  L8_1 = {}
  L9_1 = Module
  L9_1 = L9_1.ArmedForce
  L9_1 = L9_1.Config
  L9_1 = L9_1.evtPostAssemblySelectionRefreshEquipmentBtnState
  L10_1 = _UPVALUE1_._OnPostAssemblySelectionRefreshEquipmentBtnState
  L8_1[1] = L9_1
  L8_1[2] = L10_1
  L9_1 = {}
  L10_1 = Module
  L10_1 = L10_1.ArmedForce
  L10_1 = L10_1.Config
  L10_1 = L10_1.evtOnAssemblySelectionMainSelectFirstItemDone
  L11_1 = _UPVALUE1_._OnAssemblySelectionMainSelectFirstItemDone
  L9_1[1] = L10_1
  L9_1[2] = L11_1
  L10_1 = {}
  L11_1 = Module
  L11_1 = L11_1.ArmedForce
  L11_1 = L11_1.Config
  L11_1 = L11_1.evtAssemblyRentalMainPanelOnShowBegin
  L12_1 = _UPVALUE1_._OnAssemblyRentalMainPanelOnShowBegin
  L10_1[1] = L11_1
  L10_1[2] = L12_1
  L11_1 = {}
  L12_1 = Module
  L12_1 = L12_1.ArmedForce
  L12_1 = L12_1.Config
  L12_1 = L12_1.evtAssemblyRentalMainPanelOnHideBegin
  L13_1 = "_OnAssemblyRentalMainPanelOnHideBegin"
  L13_1 = _UPVALUE1_[L13_1]
  L11_1[1] = L12_1
  L11_1[2] = L13_1
  L12_1 = {}
  L13_1 = Module
  L13_1 = L13_1.ArmedForce
  L13_1 = L13_1.Config
  L14_1 = "evtOnWeaponUpgradeBtnClicked"
  L13_1 = L13_1[L14_1]
  L14_1 = "_OnWeaponUpgradeBtnClicked"
  L14_1 = _UPVALUE1_[L14_1]
  L12_1[1] = L13_1
  L12_1[2] = L14_1
  L13_1 = {}
  L14_1 = Module
  L15_1 = "Gunsmith"
  L14_1 = L14_1[L15_1]
  L14_1 = L14_1.Config
  L14_1 = L14_1.Events
  L15_1 = "evtOnWeaponUpgradeUIShow"
  L14_1 = L14_1[L15_1]
  L15_1 = "_OnWeaponUpgradeUIShow"
  L15_1 = _UPVALUE1_[L15_1]
  L13_1[1] = L14_1
  L13_1[2] = L15_1
  L14_1 = {}
  L15_1 = Module
  L16_1 = "Gunsmith"
  L15_1 = L15_1[L16_1]
  L15_1 = L15_1.Config
  L15_1 = L15_1.Events
  L16_1 = "evtOnWeaponUpgradeUIHide"
  L15_1 = L15_1[L16_1]
  L16_1 = "_OnWeaponUpgradeUIHide"
  L16_1 = _UPVALUE1_[L16_1]
  L14_1[1] = L15_1
  L14_1[2] = L16_1
  L15_1 = {}
  L16_1 = Module
  L17_1 = "Gunsmith"
  L16_1 = L16_1[L17_1]
  L16_1 = L16_1.Config
  L16_1 = L16_1.Events
  L17_1 = "evtOnWeaponUpgradePanelBtnClicked"
  L16_1 = L16_1[L17_1]
  L17_1 = "_OnWeaponUpgradePanelBtnClicked"
  L17_1 = _UPVALUE1_[L17_1]
  L15_1[1] = L16_1
  L15_1[2] = L17_1
  L16_1 = {}
  L17_1 = Module
  L18_1 = "Gunsmith"
  L17_1 = L17_1[L18_1]
  L17_1 = L17_1.Config
  L17_1 = L17_1.Events
  L18_1 = "evtOnWeaponUpgradeSuccessShow"
  L17_1 = L17_1[L18_1]
  L18_1 = "_OnWeaponUpgradeSuccessShow"
  L18_1 = _UPVALUE1_[L18_1]
  L16_1[1] = L17_1
  L16_1[2] = L18_1
  L17_1 = {}
  L18_1 = Module
  L19_1 = "Gunsmith"
  L18_1 = L18_1[L19_1]
  L18_1 = L18_1.Config
  L18_1 = L18_1.Events
  L19_1 = "evtOnWeaponUpgradeSuccessHide"
  L18_1 = L18_1[L19_1]
  L19_1 = "_OnWeaponUpgradeSuccessHide"
  L19_1 = _UPVALUE1_[L19_1]
  L17_1[1] = L18_1
  L17_1[2] = L19_1
  L18_1 = {}
  L19_1 = Module
  L20_1 = "Gunsmith"
  L19_1 = L19_1[L20_1]
  L19_1 = L19_1.Config
  L19_1 = L19_1.Events
  L20_1 = "evtGunsmithUpgradeItemOperated"
  L19_1 = L19_1[L20_1]
  L20_1 = "_OnGunsmithUpgradeItemOperated"
  L20_1 = _UPVALUE1_[L20_1]
  L18_1[1] = L19_1
  L18_1[2] = L20_1
  L19_1 = {}
  L20_1 = Module
  L21_1 = "Gunsmith"
  L20_1 = L20_1[L21_1]
  L20_1 = L20_1.Config
  L20_1 = L20_1.Events
  L21_1 = "evtOnUseItemBtnClicked"
  L20_1 = L20_1[L21_1]
  L21_1 = "_OnUseItemBtnClicked"
  L21_1 = _UPVALUE1_[L21_1]
  L19_1[1] = L20_1
  L19_1[2] = L21_1
  L20_1 = {}
  L21_1 = Module
  L22_1 = "Gunsmith"
  L21_1 = L21_1[L22_1]
  L21_1 = L21_1.Config
  L21_1 = L21_1.Events
  L22_1 = "evtOnWeaponUpgradeSuccessPanelSelectAllClicked"
  L21_1 = L21_1[L22_1]
  L22_1 = "_OnWeaponUpgradeSuccessPanelBtnClicked"
  L22_1 = _UPVALUE1_[L22_1]
  L20_1[1] = L21_1
  L20_1[2] = L22_1
  L21_1 = {}
  L22_1 = Module
  L22_1 = L22_1.ArmedForce
  L22_1 = L22_1.Config
  L23_1 = "evtOnAssemblyWeaponClicked"
  L22_1 = L22_1[L23_1]
  L23_1 = "_OnAssemblyWeaponClicked"
  L23_1 = _UPVALUE1_[L23_1]
  L21_1[1] = L22_1
  L21_1[2] = L23_1
  L22_1 = {}
  L23_1 = Module
  L23_1 = L23_1.ArmedForce
  L23_1 = L23_1.Config
  L24_1 = "evtAssemblySelectionRepairBtnClicked"
  L23_1 = L23_1[L24_1]
  L24_1 = "_OnAssemblySelectionRepairBtnClicked"
  L24_1 = _UPVALUE1_[L24_1]
  L22_1[1] = L23_1
  L22_1[2] = L24_1
  L23_1 = {}
  L24_1 = Module
  L24_1 = L24_1.ArmedForce
  L24_1 = L24_1.Config
  L25_1 = "evtArmedForceSureBtnClicked"
  L24_1 = L24_1[L25_1]
  L25_1 = "_OnArmedForceSureBtnClicked"
  L25_1 = _UPVALUE1_[L25_1]
  L23_1[1] = L24_1
  L23_1[2] = L25_1
  L24_1 = {}
  L25_1 = Module
  L25_1 = L25_1.Settlement
  L25_1 = L25_1.Config
  L25_1 = L25_1.Events
  L26_1 = "evtBeginMpSettlementPop"
  L25_1 = L25_1[L26_1]
  L26_1 = "_OnBeginMpSettlementPop"
  L26_1 = _UPVALUE1_[L26_1]
  L24_1[1] = L25_1
  L24_1[2] = L26_1
  L25_1 = {}
  L26_1 = Module
  L26_1 = L26_1.Settlement
  L26_1 = L26_1.Config
  L26_1 = L26_1.Events
  L27_1 = "evtEndMpSettlementPop"
  L26_1 = L26_1[L27_1]
  L27_1 = "_OnEndMpSettlementPop"
  L27_1 = _UPVALUE1_[L27_1]
  L25_1[1] = L26_1
  L25_1[2] = L27_1
  L26_1 = {}
  L27_1 = Module
  L27_1 = L27_1.Settlement
  L27_1 = L27_1.Config
  L27_1 = L27_1.Events
  L28_1 = "evtBeginSolSettlementPop"
  L27_1 = L27_1[L28_1]
  L28_1 = "_OnBeginSolSettlementPop"
  L28_1 = _UPVALUE1_[L28_1]
  L26_1[1] = L27_1
  L26_1[2] = L28_1
  L27_1 = {}
  L28_1 = Module
  L28_1 = L28_1.Settlement
  L28_1 = L28_1.Config
  L28_1 = L28_1.Events
  L29_1 = "evtEndSolSettlementPop"
  L28_1 = L28_1[L29_1]
  L29_1 = "_OnEndSolSettlementPop"
  L29_1 = _UPVALUE1_[L29_1]
  L27_1[1] = L28_1
  L27_1[2] = L29_1
  L28_1 = {}
  L29_1 = Module
  L29_1 = L29_1.Settlement
  L29_1 = L29_1.Config
  L29_1 = L29_1.Events
  L30_1 = "evtEndAllSettlementPop"
  L29_1 = L29_1[L30_1]
  L30_1 = "_OnEndAllSettlementPop"
  L30_1 = _UPVALUE1_[L30_1]
  L28_1[1] = L29_1
  L28_1[2] = L30_1
  L29_1 = {}
  L30_1 = Module
  L30_1 = L30_1.Settlement
  L30_1 = L30_1.Config
  L30_1 = L30_1.Events
  L31_1 = "evtEndWeaponUpgradePop"
  L30_1 = L30_1[L31_1]
  L31_1 = "_OnEndWeaponUpgradePop"
  L31_1 = _UPVALUE1_[L31_1]
  L29_1[1] = L30_1
  L29_1[2] = L31_1
  L30_1 = {}
  L31_1 = Module
  L31_1 = L31_1.Reward
  L31_1 = L31_1.Config
  L31_1 = L31_1.Events
  L32_1 = "evtOpenLevelUpUI"
  L31_1 = L31_1[L32_1]
  L32_1 = "_OnOpenLevelUpUI"
  L32_1 = _UPVALUE1_[L32_1]
  L30_1[1] = L31_1
  L30_1[2] = L32_1
  L31_1 = {}
  L32_1 = Module
  L32_1 = L32_1.Reward
  L32_1 = L32_1.Config
  L32_1 = L32_1.Events
  L33_1 = "evtCloseLevelUpUI"
  L32_1 = L32_1[L33_1]
  L33_1 = "_OnCloseLevelUpUI"
  L33_1 = _UPVALUE1_[L33_1]
  L31_1[1] = L32_1
  L31_1[2] = L33_1
  L32_1 = {}
  L33_1 = Module
  L34_1 = "GCloudSDK"
  L33_1 = L33_1[L34_1]
  L33_1 = L33_1.Config
  L33_1 = L33_1.Events
  L34_1 = "evtSDKCommonTipOpen"
  L33_1 = L33_1[L34_1]
  L34_1 = "_OnSDKCommonTipOpen"
  L34_1 = _UPVALUE1_[L34_1]
  L32_1[1] = L33_1
  L32_1[2] = L34_1
  L33_1 = {}
  L34_1 = Module
  L35_1 = "GCloudSDK"
  L34_1 = L34_1[L35_1]
  L34_1 = L34_1.Config
  L34_1 = L34_1.Events
  L35_1 = "evtSDKCommonTipClose"
  L34_1 = L34_1[L35_1]
  L35_1 = "_OnSDKCommonTipClose"
  L35_1 = _UPVALUE1_[L35_1]
  L33_1[1] = L34_1
  L33_1[2] = L35_1
  L34_1 = {}
  L35_1 = Module
  L36_1 = "Tournament"
  L35_1 = L35_1[L36_1]
  L35_1 = L35_1.Config
  L36_1 = "evtTournamentMainUIShow"
  L35_1 = L35_1[L36_1]
  L36_1 = "_OnTournamentMainUIShow"
  L36_1 = _UPVALUE1_[L36_1]
  L34_1[1] = L35_1
  L34_1[2] = L36_1
  L35_1 = {}
  L36_1 = Module
  L37_1 = "Tournament"
  L36_1 = L36_1[L37_1]
  L36_1 = L36_1.Config
  L37_1 = "evtOpenRankRewardPanelBtnClicked"
  L36_1 = L36_1[L37_1]
  L37_1 = "_OnOpenRankRewardPanelBtnClicked"
  L37_1 = _UPVALUE1_[L37_1]
  L35_1[1] = L36_1
  L35_1[2] = L37_1
  L36_1 = {}
  L37_1 = Module
  L37_1 = L37_1.Settlement
  L37_1 = L37_1.Config
  L37_1 = L37_1.Events
  L38_1 = "evtMpRankSettlementShow"
  L37_1 = L37_1[L38_1]
  L38_1 = "_OnMpRankSettlementShow"
  L38_1 = _UPVALUE1_[L38_1]
  L36_1[1] = L37_1
  L36_1[2] = L38_1
  L37_1 = {}
  L38_1 = Module
  L38_1 = L38_1.Settlement
  L38_1 = L38_1.Config
  L38_1 = L38_1.Events
  L39_1 = "evtMpRankSettlementInAnimFin"
  L38_1 = L38_1[L39_1]
  L39_1 = "_OnMpRankSettlementInAnimFin"
  L39_1 = _UPVALUE1_[L39_1]
  L37_1[1] = L38_1
  L37_1[2] = L39_1
  L38_1 = {}
  L39_1 = Module
  L39_1 = L39_1.Settlement
  L39_1 = L39_1.Config
  L39_1 = L39_1.Events
  L40_1 = "evtMpRankSettlementClose"
  L39_1 = L39_1[L40_1]
  L40_1 = "_OnMpRankSettlementClose"
  L40_1 = _UPVALUE1_[L40_1]
  L38_1[1] = L39_1
  L38_1[2] = L40_1
  L39_1 = {}
  L40_1 = Module
  L40_1 = L40_1.Settlement
  L40_1 = L40_1.Config
  L40_1 = L40_1.Events
  L41_1 = "evtSolRankSettlementShow"
  L40_1 = L40_1[L41_1]
  L41_1 = "_OnSolRankSettlementShow"
  L41_1 = _UPVALUE1_[L41_1]
  L39_1[1] = L40_1
  L39_1[2] = L41_1
  L40_1 = {}
  L41_1 = Module
  L41_1 = L41_1.Settlement
  L41_1 = L41_1.Config
  L41_1 = L41_1.Events
  L42_1 = "evtSolRankSettlementClose"
  L41_1 = L41_1[L42_1]
  L42_1 = "_OnSolRankSettlementClose"
  L42_1 = _UPVALUE1_[L42_1]
  L40_1[1] = L41_1
  L40_1[2] = L42_1
  L41_1 = {}
  L42_1 = Module
  L42_1 = L42_1.Settlement
  L42_1 = L42_1.Config
  L42_1 = L42_1.Events
  L43_1 = "evtEvacuationResultInfoOnShowBegin"
  L42_1 = L42_1[L43_1]
  L43_1 = "_OnEvacuationResultInfoOnShowBegin"
  L43_1 = _UPVALUE1_[L43_1]
  L41_1[1] = L42_1
  L41_1[2] = L43_1
  L42_1 = {}
  L43_1 = Module
  L44_1 = "Hero"
  L43_1 = L43_1[L44_1]
  L43_1 = L43_1.Config
  L43_1 = L43_1.Events
  L44_1 = "evtOnHeroItemClicked"
  L43_1 = L43_1[L44_1]
  L44_1 = "_OnHeroItemClicked"
  L44_1 = _UPVALUE1_[L44_1]
  L42_1[1] = L43_1
  L42_1[2] = L44_1
  L43_1 = {}
  L44_1 = Module
  L45_1 = "Hero"
  L44_1 = L44_1[L45_1]
  L44_1 = L44_1.Config
  L44_1 = L44_1.Events
  L45_1 = "evtOnHeroViewSkillBtnClicked"
  L44_1 = L44_1[L45_1]
  L45_1 = "_OnHeroViewSkillBtnClicked"
  L45_1 = _UPVALUE1_[L45_1]
  L43_1[1] = L44_1
  L43_1[2] = L45_1
  L44_1 = {}
  L45_1 = Module
  L46_1 = "Hero"
  L45_1 = L45_1[L46_1]
  L45_1 = L45_1.Config
  L45_1 = L45_1.Events
  L46_1 = "evtOnHeroTopSkillPanelShow"
  L45_1 = L45_1[L46_1]
  L46_1 = "_OnHeroTopSkillPanelShow"
  L46_1 = _UPVALUE1_[L46_1]
  L44_1[1] = L45_1
  L44_1[2] = L46_1
  L45_1 = {}
  L46_1 = Module
  L47_1 = "Hero"
  L46_1 = L46_1[L47_1]
  L46_1 = L46_1.Config
  L46_1 = L46_1.Events
  L47_1 = "evtOnHeroTopSkillPanelClose"
  L46_1 = L46_1[L47_1]
  L47_1 = "_OnHeroTopSkillPanelClose"
  L47_1 = _UPVALUE1_[L47_1]
  L45_1[1] = L46_1
  L45_1[2] = L47_1
  L46_1 = {}
  L47_1 = Module
  L48_1 = "Hero"
  L47_1 = L47_1[L48_1]
  L47_1 = L47_1.Config
  L47_1 = L47_1.Events
  L48_1 = "evtOnHeroShowSkillBtnClicked"
  L47_1 = L47_1[L48_1]
  L48_1 = "_OnHeroShowSkillBtnClicked"
  L48_1 = _UPVALUE1_[L48_1]
  L46_1[1] = L47_1
  L46_1[2] = L48_1
  L47_1 = {}
  L48_1 = Server
  L49_1 = "HeroServer"
  L48_1 = L48_1[L49_1]
  L48_1 = L48_1.Events
  L49_1 = "evtSOLUsedHeroIdChanged"
  L48_1 = L48_1[L49_1]
  L49_1 = "_OnSOLUsedHeroIdChanged"
  L49_1 = _UPVALUE1_[L49_1]
  L47_1[1] = L48_1
  L47_1[2] = L49_1
  L48_1 = {}
  L49_1 = Module
  L50_1 = "Hero"
  L49_1 = L49_1[L50_1]
  L49_1 = L49_1.Config
  L49_1 = L49_1.Events
  L50_1 = "evtHeroSkillVideoPanelShow"
  L49_1 = L49_1[L50_1]
  L50_1 = "_OnHeroSkillVideoPanelShow"
  L50_1 = _UPVALUE1_[L50_1]
  L48_1[1] = L49_1
  L48_1[2] = L50_1
  L49_1 = {}
  L50_1 = Module
  L51_1 = "Hero"
  L50_1 = L50_1[L51_1]
  L50_1 = L50_1.Config
  L50_1 = L50_1.Events
  L51_1 = "evtHeroListTopPanelOnShowBegin"
  L50_1 = L50_1[L51_1]
  L51_1 = "_OnHeroListTopPanelOnShowBegin"
  L51_1 = _UPVALUE1_[L51_1]
  L49_1[1] = L50_1
  L49_1[2] = L51_1
  L50_1 = {}
  L51_1 = Module
  L52_1 = "Ranking"
  L51_1 = L51_1[L52_1]
  L51_1 = L51_1.Config
  L52_1 = "evtRankMainPanelShow"
  L51_1 = L51_1[L52_1]
  L52_1 = "_OnRankMainPanelShow"
  L52_1 = _UPVALUE1_[L52_1]
  L50_1[1] = L51_1
  L50_1[2] = L52_1
  L0_1[101] = L1_1
  L0_1[102] = L2_1
  L0_1[103] = L3_1
  L0_1[104] = L4_1
  L0_1[105] = L5_1
  L0_1[106] = L6_1
  L0_1[107] = L7_1
  L0_1[108] = L8_1
  L0_1[109] = L9_1
  L0_1[110] = L10_1
  L0_1[111] = L11_1
  L0_1[112] = L12_1
  L0_1[113] = L13_1
  L0_1[114] = L14_1
  L0_1[115] = L15_1
  L0_1[116] = L16_1
  L0_1[117] = L17_1
  L0_1[118] = L18_1
  L0_1[119] = L19_1
  L0_1[120] = L20_1
  L0_1[121] = L21_1
  L0_1[122] = L22_1
  L0_1[123] = L23_1
  L0_1[124] = L24_1
  L0_1[125] = L25_1
  L0_1[126] = L26_1
  L0_1[127] = L27_1
  L0_1[128] = L28_1
  L0_1[129] = L29_1
  L0_1[130] = L30_1
  L0_1[131] = L31_1
  L0_1[132] = L32_1
  L0_1[133] = L33_1
  L0_1[134] = L34_1
  L0_1[135] = L35_1
  L0_1[136] = L36_1
  L0_1[137] = L37_1
  L0_1[138] = L38_1
  L0_1[139] = L39_1
  L0_1[140] = L40_1
  L0_1[141] = L41_1
  L0_1[142] = L42_1
  L0_1[143] = L43_1
  L0_1[144] = L44_1
  L0_1[145] = L45_1
  L0_1[146] = L46_1
  L0_1[147] = L47_1
  L0_1[148] = L48_1
  L0_1[149] = L49_1
  L0_1[150] = L50_1
  L1_1 = {}
  L2_1 = Module
  L3_1 = "Ranking"
  L2_1 = L2_1[L3_1]
  L2_1 = L2_1.Config
  L3_1 = "evtRankMainPanelClose"
  L2_1 = L2_1[L3_1]
  L3_1 = "_OnRankMainPanelClose"
  L3_1 = _UPVALUE1_[L3_1]
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L2_1 = {}
  L3_1 = Module
  L4_1 = "Ranking"
  L3_1 = L3_1[L4_1]
  L3_1 = L3_1.Config
  L4_1 = "evtRankRewardBtnClicked"
  L3_1 = L3_1[L4_1]
  L4_1 = "_OnRankRewardBtnClicked"
  L4_1 = _UPVALUE1_[L4_1]
  L2_1[1] = L3_1
  L2_1[2] = L4_1
  L3_1 = {}
  L4_1 = Module
  L5_1 = "BlackSite"
  L4_1 = L4_1[L5_1]
  L4_1 = L4_1.Config
  L4_1 = L4_1.Events
  L5_1 = "evtBlackSiteMainUIOpen"
  L4_1 = L4_1[L5_1]
  L5_1 = "_OnBlackSiteMainUIOpen"
  L5_1 = _UPVALUE1_[L5_1]
  L3_1[1] = L4_1
  L3_1[2] = L5_1
  L4_1 = {}
  L5_1 = Module
  L6_1 = "BlackSite"
  L5_1 = L5_1[L6_1]
  L5_1 = L5_1.Config
  L5_1 = L5_1.Events
  L6_1 = "evtBlackSiteMainUIClose"
  L5_1 = L5_1[L6_1]
  L6_1 = "_OnBlackSiteMainUIClose"
  L6_1 = _UPVALUE1_[L6_1]
  L4_1[1] = L5_1
  L4_1[2] = L6_1
  L5_1 = {}
  L6_1 = Module
  L7_1 = "BlackSite"
  L6_1 = L6_1[L7_1]
  L6_1 = L6_1.Config
  L6_1 = L6_1.Events
  L7_1 = "evtBlackSiteUpgradeUIOpen"
  L6_1 = L6_1[L7_1]
  L7_1 = "_OnBlackSiteUpgradeUIOpen"
  L7_1 = _UPVALUE1_[L7_1]
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L6_1 = {}
  L7_1 = Module
  L8_1 = "BlackSite"
  L7_1 = L7_1[L8_1]
  L7_1 = L7_1.Config
  L7_1 = L7_1.Events
  L8_1 = "evtBlackSiteUpgradeConditionsUIOnShowBegin"
  L7_1 = L7_1[L8_1]
  L8_1 = "_OnBlackSiteUpgradeConditionsUIOnShowBegin"
  L8_1 = _UPVALUE1_[L8_1]
  L6_1[1] = L7_1
  L6_1[2] = L8_1
  L7_1 = {}
  L8_1 = Module
  L9_1 = "BlackSite"
  L8_1 = L8_1[L9_1]
  L8_1 = L8_1.Config
  L8_1 = L8_1.Events
  L9_1 = "evtBlackSiteUpgradeUIHideBegin"
  L8_1 = L8_1[L9_1]
  L9_1 = "_OnBlackSiteUpgradeHideBegin"
  L9_1 = _UPVALUE1_[L9_1]
  L7_1[1] = L8_1
  L7_1[2] = L9_1
  L8_1 = {}
  L9_1 = Module
  L10_1 = "BlackSite"
  L9_1 = L9_1[L10_1]
  L9_1 = L9_1.Config
  L9_1 = L9_1.Events
  L10_1 = "evtBlackSiteUpgradeItemClicked"
  L9_1 = L9_1[L10_1]
  L10_1 = "_OnBlackSiteUpgradeItemClicked"
  L10_1 = _UPVALUE1_[L10_1]
  L8_1[1] = L9_1
  L8_1[2] = L10_1
  L9_1 = {}
  L10_1 = Module
  L11_1 = "BlackSite"
  L10_1 = L10_1[L11_1]
  L10_1 = L10_1.Config
  L10_1 = L10_1.Events
  L11_1 = "evtBlackSiteConstructUIOpen"
  L10_1 = L10_1[L11_1]
  L11_1 = "_OnBlackSiteConstructUIOpen"
  L11_1 = _UPVALUE1_[L11_1]
  L9_1[1] = L10_1
  L9_1[2] = L11_1
  L10_1 = {}
  L11_1 = Module
  L12_1 = "BlackSite"
  L11_1 = L11_1[L12_1]
  L11_1 = L11_1.Config
  L11_1 = L11_1.Events
  L12_1 = "evtBlackSiteProduceUIOpen"
  L11_1 = L11_1[L12_1]
  L12_1 = "_OnBlackSiteProduceUIOpen"
  L12_1 = _UPVALUE1_[L12_1]
  L10_1[1] = L11_1
  L10_1[2] = L12_1
  L11_1 = {}
  L12_1 = Module
  L13_1 = "BlackSite"
  L12_1 = L12_1[L13_1]
  L12_1 = L12_1.Config
  L12_1 = L12_1.Events
  L13_1 = "evtBlackSiteProduceUIHideBegin"
  L12_1 = L12_1[L13_1]
  L13_1 = "_OnBlackSiteProduceUIHideBegin"
  L13_1 = _UPVALUE1_[L13_1]
  L11_1[1] = L12_1
  L11_1[2] = L13_1
  L12_1 = {}
  L13_1 = Module
  L14_1 = "BlackSite"
  L13_1 = L13_1[L14_1]
  L13_1 = L13_1.Config
  L13_1 = L13_1.Events
  L14_1 = "evtBlackSiteProduceOpenDevice"
  L13_1 = L13_1[L14_1]
  L14_1 = "_OnBlackSiteProduceOpenDevice"
  L14_1 = _UPVALUE1_[L14_1]
  L12_1[1] = L13_1
  L12_1[2] = L14_1
  L13_1 = {}
  L14_1 = Module
  L15_1 = "BlackSite"
  L14_1 = L14_1[L15_1]
  L14_1 = L14_1.Config
  L14_1 = L14_1.Events
  L15_1 = "evtBlackSiteEntranceItemClicked"
  L14_1 = L14_1[L15_1]
  L15_1 = "_OnBlackSiteEntranceItemClicked"
  L15_1 = _UPVALUE1_[L15_1]
  L13_1[1] = L14_1
  L13_1[2] = L15_1
  L14_1 = {}
  L15_1 = Module
  L16_1 = "BlackSite"
  L15_1 = L15_1[L16_1]
  L15_1 = L15_1.Config
  L15_1 = L15_1.Events
  L16_1 = "evtBlackSiteConditionsUpgradeBtnClicked"
  L15_1 = L15_1[L16_1]
  L16_1 = "_OnBlackSiteConditionsUpgradeBtnClicked"
  L16_1 = _UPVALUE1_[L16_1]
  L14_1[1] = L15_1
  L14_1[2] = L16_1
  L15_1 = {}
  L16_1 = Module
  L17_1 = "Market"
  L16_1 = L16_1[L17_1]
  L16_1 = L16_1.Config
  L16_1 = L16_1.Events
  L17_1 = "evtMarketMainPanelTabChanged"
  L16_1 = L16_1[L17_1]
  L17_1 = "_OnMarketMainPanelTabChanged"
  L17_1 = _UPVALUE1_[L17_1]
  L15_1[1] = L16_1
  L15_1[2] = L17_1
  L16_1 = {}
  L17_1 = Module
  L18_1 = "Market"
  L17_1 = L17_1[L18_1]
  L17_1 = L17_1.Config
  L17_1 = L17_1.Events
  L18_1 = "evtMarketSkinPageOnShowBegin"
  L17_1 = L17_1[L18_1]
  L18_1 = "_OnMarketSkinPageOnShowBegin"
  L18_1 = _UPVALUE1_[L18_1]
  L16_1[1] = L17_1
  L16_1[2] = L18_1
  L17_1 = {}
  L18_1 = Module
  L19_1 = "Market"
  L18_1 = L18_1[L19_1]
  L18_1 = L18_1.Config
  L18_1 = L18_1.Events
  L19_1 = "evtMarketSkinPageOnHideBegin"
  L18_1 = L18_1[L19_1]
  L19_1 = "_OnMarketSkinPageOnHideBegin"
  L19_1 = _UPVALUE1_[L19_1]
  L17_1[1] = L18_1
  L17_1[2] = L19_1
  L18_1 = {}
  L19_1 = Module
  L19_1 = L19_1.Quest
  L19_1 = L19_1.Config
  L20_1 = "evtQuestMainPanelOnHideBegin"
  L19_1 = L19_1[L20_1]
  L20_1 = "_OnQuestMainPanelOnHideBegin"
  L20_1 = _UPVALUE1_[L20_1]
  L18_1[1] = L19_1
  L18_1[2] = L20_1
  L19_1 = {}
  L20_1 = Server
  L21_1 = "InventoryServer"
  L20_1 = L20_1[L21_1]
  L20_1 = L20_1.Events
  L21_1 = "evtItemMove"
  L20_1 = L20_1[L21_1]
  L21_1 = "_OnInventoryItemMove"
  L21_1 = _UPVALUE1_[L21_1]
  L19_1[1] = L20_1
  L19_1[2] = L21_1
  L20_1 = {}
  L21_1 = Server
  L22_1 = "InventoryServer"
  L21_1 = L21_1[L22_1]
  L21_1 = L21_1.Events
  L22_1 = "evtItemRepaireSuccess"
  L21_1 = L21_1[L22_1]
  L22_1 = "_OnItemRepaireSuccess"
  L22_1 = _UPVALUE1_[L22_1]
  L20_1[1] = L21_1
  L20_1[2] = L22_1
  L21_1 = {}
  L22_1 = Module
  L23_1 = "Collection"
  L22_1 = L22_1[L23_1]
  L22_1 = L22_1.Config
  L22_1 = L22_1.Events
  L23_1 = "evtOnCollectionMainPanelTabIndexChanged"
  L22_1 = L22_1[L23_1]
  L23_1 = "_OnCollectionMainPanelTabIndexChanged"
  L23_1 = _UPVALUE1_[L23_1]
  L21_1[1] = L22_1
  L21_1[2] = L23_1
  L22_1 = {}
  L23_1 = Module
  L24_1 = "Collection"
  L23_1 = L23_1[L24_1]
  L23_1 = L23_1.Config
  L23_1 = L23_1.Events
  L24_1 = "evtOnCollectionMainPanelTertiaryTabIndexChanged"
  L23_1 = L23_1[L24_1]
  L24_1 = "_OnCollectionMainPanelTertiaryTabIndexChanged"
  L24_1 = _UPVALUE1_[L24_1]
  L22_1[1] = L23_1
  L22_1[2] = L24_1
  L23_1 = {}
  L24_1 = Module
  L25_1 = "Collection"
  L24_1 = L24_1[L25_1]
  L24_1 = L24_1.Config
  L24_1 = L24_1.Events
  L25_1 = "evtHangingPageItemClicked"
  L24_1 = L24_1[L25_1]
  L25_1 = "_OnCollectionHangingPageItemClicked"
  L25_1 = _UPVALUE1_[L25_1]
  L23_1[1] = L24_1
  L23_1[2] = L25_1
  L24_1 = {}
  L25_1 = Module
  L26_1 = "GameMode"
  L25_1 = L25_1[L26_1]
  L25_1 = L25_1.Config
  L26_1 = "evtOnPreDoSwitchModeOperation"
  L25_1 = L25_1[L26_1]
  L26_1 = "_OnPreDoSwitchModeOperation"
  L26_1 = _UPVALUE1_[L26_1]
  L24_1[1] = L25_1
  L24_1[2] = L26_1
  L25_1 = {}
  L26_1 = Module
  L27_1 = "Social"
  L26_1 = L26_1[L27_1]
  L26_1 = L26_1.Config
  L26_1 = L26_1.Events
  L27_1 = "evtOnInvitePopViewOnShowBegin"
  L26_1 = L26_1[L27_1]
  L27_1 = "_OnInvitePopViewOnShowBegin"
  L27_1 = _UPVALUE1_[L27_1]
  L25_1[1] = L26_1
  L25_1[2] = L27_1
  L26_1 = {}
  L27_1 = Module
  L28_1 = "Store"
  L27_1 = L27_1[L28_1]
  L27_1 = L27_1.Config
  L28_1 = "evtActivityMandelDrawOnlyOnShowBegin"
  L27_1 = L27_1[L28_1]
  L28_1 = "_OnActivityMandelDrawOnlyOnShowBegin"
  L28_1 = _UPVALUE1_[L28_1]
  L26_1[1] = L27_1
  L26_1[2] = L28_1
  L0_1[151] = L1_1
  L0_1[152] = L2_1
  L0_1[153] = L3_1
  L0_1[154] = L4_1
  L0_1[155] = L5_1
  L0_1[156] = L6_1
  L0_1[157] = L7_1
  L0_1[158] = L8_1
  L0_1[159] = L9_1
  L0_1[160] = L10_1
  L0_1[161] = L11_1
  L0_1[162] = L12_1
  L0_1[163] = L13_1
  L0_1[164] = L14_1
  L0_1[165] = L15_1
  L0_1[166] = L16_1
  L0_1[167] = L17_1
  L0_1[168] = L18_1
  L0_1[169] = L19_1
  L0_1[170] = L20_1
  L0_1[171] = L21_1
  L0_1[172] = L22_1
  L0_1[173] = L23_1
  L0_1[174] = L24_1
  L0_1[175] = L25_1
  L0_1[176] = L26_1
  L1_1 = "IsHD"
  L1_1 = _ENV[L1_1]
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = "table"
    L1_1 = _ENV[L1_1]
    L2_1 = "append"
    L1_1 = L1_1[L2_1]
    L2_1 = L0_1
    L3_1 = {}
    L4_1 = {}
    L5_1 = Server
    L5_1 = L5_1.MatchServer
    L5_1 = L5_1.Events
    L6_1 = "evtRealBoarding"
    L5_1 = L5_1[L6_1]
    L6_1 = "_OnRealBoarding"
    L6_1 = _UPVALUE1_[L6_1]
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L5_1 = {}
    L6_1 = Module
    L6_1 = L6_1.IrisSafeHouse
    L6_1 = L6_1.Config
    L7_1 = "evtTopBarFinished"
    L6_1 = L6_1[L7_1]
    L7_1 = "_OnTopBarFinished"
    L7_1 = _UPVALUE1_[L7_1]
    L5_1[1] = L6_1
    L5_1[2] = L7_1
    L6_1 = {}
    L7_1 = Module
    L7_1 = L7_1.BattlefieldEntry
    L7_1 = L7_1.Config
    L8_1 = "evtTopBarFinished"
    L7_1 = L7_1[L8_1]
    L8_1 = "_OnMPTopBarFinished"
    L8_1 = _UPVALUE1_[L8_1]
    L6_1[1] = L7_1
    L6_1[2] = L8_1
    L7_1 = {}
    L8_1 = Module
    L8_1 = L8_1.IrisSafeHouse
    L8_1 = L8_1.Config
    L9_1 = "evtTopBarSafehouseBeforeUnInit"
    L8_1 = L8_1[L9_1]
    L9_1 = "_OnTopBarSafehouseBeforeUnInit"
    L9_1 = _UPVALUE1_[L9_1]
    L7_1[1] = L8_1
    L7_1[2] = L9_1
    L8_1 = {}
    L9_1 = Module
    L9_1 = L9_1.BattlefieldEntry
    L9_1 = L9_1.Config
    L10_1 = "evtTopBarMpBeforeUnInit"
    L9_1 = L9_1[L10_1]
    L10_1 = "_OnTopBarMpBeforeUnInit"
    L10_1 = _UPVALUE1_[L10_1]
    L8_1[1] = L9_1
    L8_1[2] = L10_1
    L9_1 = {}
    L10_1 = Module
    L10_1 = L10_1.IrisSafeHouse
    L10_1 = L10_1.Config
    L11_1 = "evtFinishEnterSafeHouse"
    L10_1 = L10_1[L11_1]
    L11_1 = "_RealEnterSafeHouse"
    L11_1 = _UPVALUE1_[L11_1]
    L9_1[1] = L10_1
    L9_1[2] = L11_1
    L3_1[1] = L4_1
    L3_1[2] = L5_1
    L3_1[3] = L6_1
    L3_1[4] = L7_1
    L3_1[5] = L8_1
    L3_1[6] = L9_1
    L1_1(L2_1, L3_1)
  else
    L1_1 = "table"
    L1_1 = _ENV[L1_1]
    L2_1 = "append"
    L1_1 = L1_1[L2_1]
    L2_1 = L0_1
    L3_1 = {}
    L4_1 = {}
    L5_1 = _UPVALUE2_.EGuideEvent
    L6_1 = "evtGuideShowInsuranceTips"
    L5_1 = L5_1[L6_1]
    L6_1 = "_OnGuideShowInsuranceTips"
    L6_1 = _UPVALUE1_[L6_1]
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L5_1 = {}
    L6_1 = _UPVALUE2_.EGuideEvent
    L7_1 = "evtCancelGotoInsurance"
    L6_1 = L6_1[L7_1]
    L7_1 = "_OnGuideCancelGotoInsurance"
    L7_1 = _UPVALUE1_[L7_1]
    L5_1[1] = L6_1
    L5_1[2] = L7_1
    L6_1 = {}
    L7_1 = Module
    L7_1 = L7_1.ArmedForce
    L7_1 = L7_1.Config
    L8_1 = "evtArmedForceMainOpenFinish"
    L7_1 = L7_1[L8_1]
    L8_1 = "_OnArmedForceMainShow"
    L8_1 = _UPVALUE1_[L8_1]
    L6_1[1] = L7_1
    L6_1[2] = L8_1
    L7_1 = {}
    L8_1 = Module
    L8_1 = L8_1.ArmedForce
    L8_1 = L8_1.Config
    L9_1 = "evtSelectionEquipMainOpenFinish"
    L8_1 = L8_1[L9_1]
    L9_1 = "_OnSelectionEquipShow"
    L9_1 = _UPVALUE1_[L9_1]
    L7_1[1] = L8_1
    L7_1[2] = L9_1
    L8_1 = {}
    L9_1 = Module
    L9_1 = L9_1.IrisSafeHouse
    L9_1 = L9_1.Config
    L10_1 = "evtSafeHouseHUDOpenAnimStart"
    L9_1 = L9_1[L10_1]
    L10_1 = "_OnSafeHouseHUDOpenStart"
    L10_1 = _UPVALUE1_[L10_1]
    L8_1[1] = L9_1
    L8_1[2] = L10_1
    L9_1 = {}
    L10_1 = Module
    L10_1 = L10_1.IrisSafeHouse
    L10_1 = L10_1.Config
    L11_1 = "evtPrepareBtnClicked"
    L10_1 = L10_1[L11_1]
    L11_1 = "_OnPrepareBtnClicked"
    L11_1 = _UPVALUE1_[L11_1]
    L9_1[1] = L10_1
    L9_1[2] = L11_1
    L10_1 = {}
    L11_1 = Module
    L11_1 = L11_1.Inventory
    L11_1 = L11_1.Config
    L11_1 = L11_1.Events
    L12_1 = "evtWarehouseExpansionOpenFinish"
    L11_1 = L11_1[L12_1]
    L12_1 = "_OnWarehouseExpansionShow"
    L12_1 = _UPVALUE1_[L12_1]
    L10_1[1] = L11_1
    L10_1[2] = L12_1
    L11_1 = {}
    L12_1 = Module
    L12_1 = L12_1.IrisSafeHouse
    L12_1 = L12_1.Config
    L13_1 = "evtSyncMainOpenFinish"
    L12_1 = L12_1[L13_1]
    L13_1 = "_OnevtSyncMainShow"
    L13_1 = _UPVALUE1_[L13_1]
    L11_1[1] = L12_1
    L11_1[2] = L13_1
    L12_1 = {}
    L13_1 = Module
    L13_1 = L13_1.IrisSafeHouse
    L13_1 = L13_1.Config
    L14_1 = "evtSyncMainOpenStart"
    L13_1 = L13_1[L14_1]
    L14_1 = "_OnevtSyncMainShowStart"
    L14_1 = _UPVALUE1_[L14_1]
    L12_1[1] = L13_1
    L12_1[2] = L14_1
    L13_1 = {}
    L14_1 = Module
    L14_1 = L14_1.CommonWidget
    L14_1 = L14_1.Config
    L14_1 = L14_1.Events
    L15_1 = "evtItemDoubleClicked"
    L14_1 = L14_1[L15_1]
    L15_1 = "_OnItemDoubleClick"
    L15_1 = _UPVALUE1_[L15_1]
    L13_1[1] = L14_1
    L13_1[2] = L15_1
    L14_1 = {}
    L15_1 = Module
    L15_1 = L15_1.IrisSafeHouse
    L15_1 = L15_1.Config
    L16_1 = "evtSyncWarehouseBtnClicked"
    L15_1 = L15_1[L16_1]
    L16_1 = "_OnSyncWarehouseBtnClicked"
    L16_1 = _UPVALUE1_[L16_1]
    L14_1[1] = L15_1
    L14_1[2] = L16_1
    L15_1 = {}
    L16_1 = Module
    L16_1 = L16_1.IrisSafeHouse
    L16_1 = L16_1.Config
    L17_1 = "evtSyncQuestBtnClicked"
    L16_1 = L16_1[L17_1]
    L17_1 = "_OnSyncQuestBtnClicked"
    L17_1 = _UPVALUE1_[L17_1]
    L15_1[1] = L16_1
    L15_1[2] = L17_1
    L16_1 = {}
    L17_1 = Module
    L17_1 = L17_1.Quest
    L17_1 = L17_1.Config
    L18_1 = "evtQuestChapterBtnClicked"
    L17_1 = L17_1[L18_1]
    L18_1 = "_OnQuestChapterBtnClicked"
    L18_1 = _UPVALUE1_[L18_1]
    L16_1[1] = L17_1
    L16_1[2] = L18_1
    L17_1 = {}
    L18_1 = Module
    L18_1 = L18_1.Quest
    L18_1 = L18_1.Config
    L19_1 = "evtQuestItemLoadFinish"
    L18_1 = L18_1[L19_1]
    L19_1 = "_OnQuestItemShow"
    L19_1 = _UPVALUE1_[L19_1]
    L17_1[1] = L18_1
    L17_1[2] = L19_1
    L18_1 = {}
    L19_1 = Module
    L19_1 = L19_1.Quest
    L19_1 = L19_1.Config
    L20_1 = "evtQuestDetailBtnClicked"
    L19_1 = L19_1[L20_1]
    L20_1 = "_OnQuestDetailBtnClicked"
    L20_1 = _UPVALUE1_[L20_1]
    L18_1[1] = L19_1
    L18_1[2] = L20_1
    L19_1 = {}
    L20_1 = Module
    L20_1 = L20_1.Quest
    L20_1 = L20_1.Config
    L21_1 = "evtQuestDetailLoadFinish"
    L20_1 = L20_1[L21_1]
    L21_1 = "_OnQuestDetailShow"
    L21_1 = _UPVALUE1_[L21_1]
    L19_1[1] = L20_1
    L19_1[2] = L21_1
    L20_1 = {}
    L21_1 = Module
    L21_1 = L21_1.Quest
    L21_1 = L21_1.Config
    L22_1 = "evtQuestStateChange"
    L21_1 = L21_1[L22_1]
    L22_1 = "_OnQuestStateChange"
    L22_1 = _UPVALUE1_[L22_1]
    L20_1[1] = L21_1
    L20_1[2] = L22_1
    L21_1 = {}
    L22_1 = Module
    L22_1 = L22_1.ArmedForce
    L22_1 = L22_1.Config
    L23_1 = "evtArmedForceWarehouseBtnClicked"
    L22_1 = L22_1[L23_1]
    L23_1 = "_OnArmedForceWarehouseBtnClicked"
    L23_1 = _UPVALUE1_[L23_1]
    L21_1[1] = L22_1
    L21_1[2] = L23_1
    L22_1 = {}
    L23_1 = Module
    L23_1 = L23_1.IrisSafeHouse
    L23_1 = L23_1.Config
    L24_1 = "evtSyncShopBtnClicked"
    L23_1 = L23_1[L24_1]
    L24_1 = "_OnSyncShopBtnClicked"
    L24_1 = _UPVALUE1_[L24_1]
    L22_1[1] = L23_1
    L22_1[2] = L24_1
    L23_1 = {}
    L24_1 = Module
    L24_1 = L24_1.Shop
    L24_1 = L24_1.Config
    L25_1 = "evtShopSpecMerchanBtnClicked"
    L24_1 = L24_1[L25_1]
    L25_1 = "_OnShopSpecMerchanBtnClicked"
    L25_1 = _UPVALUE1_[L25_1]
    L23_1[1] = L24_1
    L23_1[2] = L25_1
    L24_1 = {}
    L25_1 = Module
    L25_1 = L25_1.Shop
    L25_1 = L25_1.Config
    L26_1 = "evtShopMainOpenFinish"
    L25_1 = L25_1[L26_1]
    L26_1 = "_OnShopMainShow"
    L26_1 = _UPVALUE1_[L26_1]
    L24_1[1] = L25_1
    L24_1[2] = L26_1
    L25_1 = {}
    L26_1 = Module
    L26_1 = L26_1.Inventory
    L26_1 = L26_1.Config
    L26_1 = L26_1.Events
    L27_1 = "evtWareHouseTransferEnd"
    L26_1 = L26_1[L27_1]
    L27_1 = "_OnWareHouseTransferEnd"
    L27_1 = _UPVALUE1_[L27_1]
    L25_1[1] = L26_1
    L25_1[2] = L27_1
    L26_1 = {}
    L27_1 = Module
    L28_1 = "GCloudSDK"
    L27_1 = L27_1[L28_1]
    L27_1 = L27_1.Config
    L27_1 = L27_1.Events
    L28_1 = "evtHopeMainUIOpen"
    L27_1 = L27_1[L28_1]
    L28_1 = _UPVALUE1_._OnOpenPauseGuideUI
    L26_1[1] = L27_1
    L26_1[2] = L28_1
    L27_1 = {}
    L28_1 = Module
    L29_1 = "GCloudSDK"
    L28_1 = L28_1[L29_1]
    L28_1 = L28_1.Config
    L28_1 = L28_1.Events
    L29_1 = "evtHopeMainUIClose"
    L28_1 = L28_1[L29_1]
    L29_1 = _UPVALUE1_._OnClosePauseGuideUI
    L27_1[1] = L28_1
    L27_1[2] = L29_1
    L28_1 = {}
    L29_1 = Module
    L29_1 = L29_1.Shop
    L29_1 = L29_1.Config
    L30_1 = "evtSelectedSItemChanged"
    L29_1 = L29_1[L30_1]
    L30_1 = "_OnShopItemSelected"
    L30_1 = _UPVALUE1_[L30_1]
    L28_1[1] = L29_1
    L28_1[2] = L30_1
    L29_1 = {}
    L30_1 = Module
    L30_1 = L30_1.Settlement
    L30_1 = L30_1.Config
    L30_1 = L30_1.Events
    L31_1 = "evtEvacuateWinViewLoadFinish"
    L30_1 = L30_1[L31_1]
    L31_1 = "_OnEvacuateWinViewShow"
    L31_1 = _UPVALUE1_[L31_1]
    L29_1[1] = L30_1
    L29_1[2] = L31_1
    L30_1 = {}
    L31_1 = Module
    L31_1 = L31_1.ItemDetail
    L31_1 = L31_1.Config
    L32_1 = "evtItemDetailInputBoxBtnClicked"
    L31_1 = L31_1[L32_1]
    L32_1 = "_OnItemDetailSliderBtnClicked"
    L32_1 = _UPVALUE1_[L32_1]
    L30_1[1] = L31_1
    L30_1[2] = L32_1
    L31_1 = {}
    L32_1 = Module
    L32_1 = L32_1.ItemDetail
    L32_1 = L32_1.Config
    L33_1 = "evtItemDetailPanelIsFoldChange"
    L32_1 = L32_1[L33_1]
    L33_1 = "_OnItemDetailPanelIsFoldChange"
    L33_1 = _UPVALUE1_[L33_1]
    L31_1[1] = L32_1
    L31_1[2] = L33_1
    L32_1 = {}
    L33_1 = Module
    L33_1 = L33_1.Reward
    L33_1 = L33_1.Config
    L33_1 = L33_1.Events
    L34_1 = "evtOpenRewardPanel"
    L33_1 = L33_1[L34_1]
    L34_1 = "_OnRewardOpen"
    L34_1 = _UPVALUE1_[L34_1]
    L32_1[1] = L33_1
    L32_1[2] = L34_1
    L33_1 = {}
    L34_1 = Module
    L34_1 = L34_1.Reward
    L34_1 = L34_1.Config
    L34_1 = L34_1.Events
    L35_1 = "evtCloseRewardPanel"
    L34_1 = L34_1[L35_1]
    L35_1 = "_OnRewardClose"
    L35_1 = _UPVALUE1_[L35_1]
    L33_1[1] = L34_1
    L33_1[2] = L35_1
    L34_1 = {}
    L35_1 = Module
    L35_1 = L35_1.ArmedForce
    L35_1 = L35_1.Config
    L36_1 = "evtProcessBtnClicked"
    L35_1 = L35_1[L36_1]
    L36_1 = "_OnArmedForceProcessBtnClicked"
    L36_1 = _UPVALUE1_[L36_1]
    L34_1[1] = L35_1
    L34_1[2] = L36_1
    L35_1 = {}
    L36_1 = Module
    L37_1 = "Report"
    L36_1 = L36_1[L37_1]
    L36_1 = L36_1.Config
    L37_1 = "evtReportMainPanelOpen"
    L36_1 = L36_1[L37_1]
    L37_1 = "_OnReportMainPanelOpen"
    L37_1 = _UPVALUE1_[L37_1]
    L35_1[1] = L36_1
    L35_1[2] = L37_1
    L36_1 = {}
    L37_1 = Module
    L38_1 = "Report"
    L37_1 = L37_1[L38_1]
    L37_1 = L37_1.Config
    L38_1 = "evtReportMainPanelClose"
    L37_1 = L37_1[L38_1]
    L38_1 = "_OnReportMainPanelClose"
    L38_1 = _UPVALUE1_[L38_1]
    L36_1[1] = L37_1
    L36_1[2] = L38_1
    L37_1 = {}
    L38_1 = Server
    L39_1 = "ShopServer"
    L38_1 = L38_1[L39_1]
    L38_1 = L38_1.Events
    L39_1 = "evtShopItemReGenerated"
    L38_1 = L38_1[L39_1]
    L39_1 = "_OnShopItemReGenerated"
    L39_1 = _UPVALUE1_[L39_1]
    L37_1[1] = L38_1
    L37_1[2] = L39_1
    L38_1 = {}
    L39_1 = Server
    L40_1 = "QuestServer"
    L39_1 = L39_1[L40_1]
    L39_1 = L39_1.Events
    L40_1 = "evtQuestAcceptSuccess"
    L39_1 = L39_1[L40_1]
    L40_1 = "_OnQuestAcceptSuccess"
    L40_1 = _UPVALUE1_[L40_1]
    L38_1[1] = L39_1
    L38_1[2] = L40_1
    L39_1 = {}
    L40_1 = Server
    L41_1 = "QuestServer"
    L40_1 = L40_1[L41_1]
    L40_1 = L40_1.Events
    L41_1 = "evtQuestGetReward"
    L40_1 = L40_1[L41_1]
    L41_1 = "_OnQuestGetReward"
    L41_1 = _UPVALUE1_[L41_1]
    L39_1[1] = L40_1
    L39_1[2] = L41_1
    L40_1 = {}
    L41_1 = Module
    L41_1 = L41_1.ArmedForce
    L41_1 = L41_1.Config
    L42_1 = "evtAssemblySquadPickClose"
    L41_1 = L41_1[L42_1]
    L42_1 = "_OnAssemblySquadPickClose"
    L42_1 = _UPVALUE1_[L42_1]
    L40_1[1] = L41_1
    L40_1[2] = L42_1
    L41_1 = {}
    L42_1 = Module
    L42_1 = L42_1.ArmedForce
    L42_1 = L42_1.Config
    L43_1 = "evtOnAssemblySelectionOutAnimBegin"
    L42_1 = L42_1[L43_1]
    L43_1 = "_OnAssemblySelectionOutAnimBegin"
    L43_1 = _UPVALUE1_[L43_1]
    L41_1[1] = L42_1
    L41_1[2] = L43_1
    L42_1 = {}
    L43_1 = Module
    L43_1 = L43_1.ArmedForce
    L43_1 = L43_1.Config
    L44_1 = "evtAssemblySquadPickConfirmClicked"
    L43_1 = L43_1[L44_1]
    L44_1 = "_OnAssemblySquadPickConfirmClicked"
    L44_1 = _UPVALUE1_[L44_1]
    L42_1[1] = L43_1
    L42_1[2] = L44_1
    L43_1 = {}
    L44_1 = Module
    L44_1 = L44_1.SandBoxMap
    L44_1 = L44_1.Config
    L45_1 = "evtConfrimTarget"
    L44_1 = L44_1[L45_1]
    L45_1 = "_OnSandBoxConfrimTarget"
    L45_1 = _UPVALUE1_[L45_1]
    L43_1[1] = L44_1
    L43_1[2] = L45_1
    L44_1 = {}
    L45_1 = Module
    L45_1 = L45_1.SandBoxMap
    L45_1 = L45_1.Config
    L46_1 = "evtDetailInAniFinished"
    L45_1 = L45_1[L46_1]
    L46_1 = "_OnSandBoxDetailShowFinished"
    L46_1 = _UPVALUE1_[L46_1]
    L44_1[1] = L45_1
    L44_1[2] = L46_1
    L45_1 = {}
    L46_1 = Module
    L46_1 = L46_1.ArmedForce
    L46_1 = L46_1.Config
    L47_1 = "evtSubViewChanged"
    L46_1 = L46_1[L47_1]
    L47_1 = "_OnAssemblySubViewChanged"
    L47_1 = _UPVALUE1_[L47_1]
    L45_1[1] = L46_1
    L45_1[2] = L47_1
    L46_1 = {}
    L47_1 = Module
    L47_1 = L47_1.ArmedForce
    L47_1 = L47_1.Config
    L48_1 = "evtArmedForceQuickOperationOpenFinish"
    L47_1 = L47_1[L48_1]
    L48_1 = "_OnAssemblyMedicineOpenFinish"
    L48_1 = _UPVALUE1_[L48_1]
    L46_1[1] = L47_1
    L46_1[2] = L48_1
    L47_1 = {}
    L48_1 = Module
    L48_1 = L48_1.ArmedForce
    L48_1 = L48_1.Config
    L49_1 = "evtArmedForceQuickOperationConfirmClicked"
    L48_1 = L48_1[L49_1]
    L49_1 = "_OnAssemblyMedicineConfirmClicked"
    L49_1 = _UPVALUE1_[L49_1]
    L47_1[1] = L48_1
    L47_1[2] = L49_1
    L48_1 = {}
    L49_1 = Module
    L49_1 = L49_1.Settlement
    L49_1 = L49_1.Config
    L49_1 = L49_1.Events
    L50_1 = "evtEvacuateExpViewOpen"
    L49_1 = L49_1[L50_1]
    L50_1 = "_OnEvacuateExpViewOpen"
    L50_1 = _UPVALUE1_[L50_1]
    L48_1[1] = L49_1
    L48_1[2] = L50_1
    L49_1 = {}
    L50_1 = Module
    L50_1 = L50_1.ItemDetail
    L50_1 = L50_1.Config
    L51_1 = "evtItemDetailSellResult"
    L50_1 = L50_1[L51_1]
    L51_1 = "_OnItemSellResult"
    L51_1 = _UPVALUE1_[L51_1]
    L49_1[1] = L50_1
    L49_1[2] = L51_1
    L50_1 = {}
    L51_1 = Module
    L51_1 = L51_1.CommonTips
    L51_1 = L51_1.Config
    L51_1 = L51_1.Events
    L52_1 = "evtCommonWindowOpenFinish"
    L51_1 = L51_1[L52_1]
    L52_1 = "_OnCommonWindowOpenFinish"
    L52_1 = _UPVALUE1_[L52_1]
    L50_1[1] = L51_1
    L50_1[2] = L52_1
    L51_1 = {}
    L52_1 = Server
    L53_1 = "InventoryServer"
    L52_1 = L52_1[L53_1]
    L52_1 = L52_1.Events
    L53_1 = "evtPostSortMultiPos"
    L52_1 = L52_1[L53_1]
    L53_1 = "_OnInventorySorted"
    L53_1 = _UPVALUE1_[L53_1]
    L51_1[1] = L52_1
    L51_1[2] = L53_1
    L52_1 = {}
    L53_1 = Module
    L53_1 = L53_1.IrisSafeHouse
    L53_1 = L53_1.Config
    L54_1 = "evtModeHallOpenAnimFinish"
    L53_1 = L53_1[L54_1]
    L54_1 = "_OnModeHallOpenAnimFinish"
    L54_1 = _UPVALUE1_[L54_1]
    L52_1[1] = L53_1
    L52_1[2] = L54_1
    L53_1 = {}
    L54_1 = Module
    L54_1 = L54_1.IrisSafeHouse
    L54_1 = L54_1.Config
    L55_1 = "evtModeHallClose"
    L54_1 = L54_1[L55_1]
    L55_1 = "_OnModeHallClose"
    L55_1 = _UPVALUE1_[L55_1]
    L53_1[1] = L54_1
    L53_1[2] = L55_1
    L3_1[1] = L4_1
    L3_1[2] = L5_1
    L3_1[3] = L6_1
    L3_1[4] = L7_1
    L3_1[5] = L8_1
    L3_1[6] = L9_1
    L3_1[7] = L10_1
    L3_1[8] = L11_1
    L3_1[9] = L12_1
    L3_1[10] = L13_1
    L3_1[11] = L14_1
    L3_1[12] = L15_1
    L3_1[13] = L16_1
    L3_1[14] = L17_1
    L3_1[15] = L18_1
    L3_1[16] = L19_1
    L3_1[17] = L20_1
    L3_1[18] = L21_1
    L3_1[19] = L22_1
    L3_1[20] = L23_1
    L3_1[21] = L24_1
    L3_1[22] = L25_1
    L3_1[23] = L26_1
    L3_1[24] = L27_1
    L3_1[25] = L28_1
    L3_1[26] = L29_1
    L3_1[27] = L30_1
    L3_1[28] = L31_1
    L3_1[29] = L32_1
    L3_1[30] = L33_1
    L3_1[31] = L34_1
    L3_1[32] = L35_1
    L3_1[33] = L36_1
    L3_1[34] = L37_1
    L3_1[35] = L38_1
    L3_1[36] = L39_1
    L3_1[37] = L40_1
    L3_1[38] = L41_1
    L3_1[39] = L42_1
    L3_1[40] = L43_1
    L3_1[41] = L44_1
    L3_1[42] = L45_1
    L3_1[43] = L46_1
    L3_1[44] = L47_1
    L3_1[45] = L48_1
    L3_1[46] = L49_1
    L3_1[47] = L50_1
    L3_1[48] = L51_1
    L3_1[49] = L52_1
    L3_1[50] = L53_1
    L4_1 = {}
    L5_1 = Module
    L5_1 = L5_1.IrisSafeHouse
    L5_1 = L5_1.Config
    L6_1 = "evtModeHallChangeMode"
    L5_1 = L5_1[L6_1]
    L6_1 = "_OnModeHallChangeMode"
    L6_1 = _UPVALUE1_[L6_1]
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L5_1 = {}
    L6_1 = Module
    L6_1 = L6_1.Login
    L6_1 = L6_1.Config
    L6_1 = L6_1.Events
    L7_1 = "evtOnRegisterSuccess"
    L6_1 = L6_1[L7_1]
    L7_1 = "_OnRenameFinished"
    L7_1 = _UPVALUE1_[L7_1]
    L5_1[1] = L6_1
    L5_1[2] = L7_1
    L6_1 = {}
    L7_1 = Module
    L7_1 = L7_1.Reward
    L7_1 = L7_1.Config
    L7_1 = L7_1.Events
    L8_1 = "evtOpenUnlockUI"
    L7_1 = L7_1[L8_1]
    L8_1 = "_OnUnlockUIOpen"
    L8_1 = _UPVALUE1_[L8_1]
    L6_1[1] = L7_1
    L6_1[2] = L8_1
    L7_1 = {}
    L8_1 = Module
    L8_1 = L8_1.Reward
    L8_1 = L8_1.Config
    L8_1 = L8_1.Events
    L9_1 = "evtCloseUnlockUI"
    L8_1 = L8_1[L9_1]
    L9_1 = "_OnUnlockUIClose"
    L9_1 = _UPVALUE1_[L9_1]
    L7_1[1] = L8_1
    L7_1[2] = L9_1
    L8_1 = {}
    L9_1 = Module
    L9_1 = L9_1.Login
    L9_1 = L9_1.Config
    L9_1 = L9_1.Events
    L10_1 = "evtOnRegisterFinish"
    L9_1 = L9_1[L10_1]
    L10_1 = "_OnRegisterFinish"
    L10_1 = _UPVALUE1_[L10_1]
    L8_1[1] = L9_1
    L8_1[2] = L10_1
    L9_1 = {}
    L10_1 = Module
    L10_1 = L10_1.BattlefieldEntry
    L10_1 = L10_1.Config
    L11_1 = "evtOnVedioPlayStart"
    L10_1 = L10_1[L11_1]
    L11_1 = "_OnMpVedioPlayStart"
    L11_1 = _UPVALUE1_[L11_1]
    L9_1[1] = L10_1
    L9_1[2] = L11_1
    L10_1 = {}
    L11_1 = Module
    L11_1 = L11_1.BattlefieldEntry
    L11_1 = L11_1.Config
    L12_1 = "evtOnVedioPlayEnd"
    L11_1 = L11_1[L12_1]
    L12_1 = "_OnMpVedioPlayEnd"
    L12_1 = _UPVALUE1_[L12_1]
    L10_1[1] = L11_1
    L10_1[2] = L12_1
    L11_1 = {}
    L12_1 = Module
    L12_1 = L12_1.BattlefieldEntry
    L12_1 = L12_1.Config
    L13_1 = "evtOnConfirmModeBtnClick"
    L12_1 = L12_1[L13_1]
    L13_1 = "_OnMpConfirmModeBtnClick"
    L13_1 = _UPVALUE1_[L13_1]
    L11_1[1] = L12_1
    L11_1[2] = L13_1
    L12_1 = {}
    L13_1 = Module
    L13_1 = L13_1.BattlefieldEntry
    L13_1 = L13_1.Config
    L14_1 = "evtSelectModeUIOpen"
    L13_1 = L13_1[L14_1]
    L14_1 = "_OnMpSelectModeUIOpen"
    L14_1 = _UPVALUE1_[L14_1]
    L12_1[1] = L13_1
    L12_1[2] = L14_1
    L13_1 = {}
    L14_1 = Module
    L14_1 = L14_1.BattlefieldEntry
    L14_1 = L14_1.Config
    L15_1 = "evtSelectModeUIShowAnimFinish"
    L14_1 = L14_1[L15_1]
    L15_1 = "_OnMpSelectModeUIShowAnimFinish"
    L15_1 = _UPVALUE1_[L15_1]
    L13_1[1] = L14_1
    L13_1[2] = L15_1
    L14_1 = {}
    L15_1 = Module
    L15_1 = L15_1.Shop
    L15_1 = L15_1.Config
    L16_1 = "evtSelectedDepartmentIdChanged"
    L15_1 = L15_1[L16_1]
    L16_1 = "_OnSelectedDepartmentIdChanged"
    L16_1 = _UPVALUE1_[L16_1]
    L14_1[1] = L15_1
    L14_1[2] = L16_1
    L3_1[51] = L4_1
    L3_1[52] = L5_1
    L3_1[53] = L6_1
    L3_1[54] = L7_1
    L3_1[55] = L8_1
    L3_1[56] = L9_1
    L3_1[57] = L10_1
    L3_1[58] = L11_1
    L3_1[59] = L12_1
    L3_1[60] = L13_1
    L3_1[61] = L14_1
    L1_1(L2_1, L3_1)
  end
  return L0_1
end

-- Original source =?, lines 637-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:BindLuaEventsGlobal].<upvalue:origBind>
GuideEvtLogic.BindLuaEventsGlobal = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = bHasBindGlobalEvents
  if L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "BindLuaEventsGlobal -> already bind"
    L0_1(L1_1)
    return
  end
  L0_1 = _UPVALUE1_
  L1_1 = "BindLuaEventsGlobal -> start binding"
  L0_1(L1_1)
  bHasBindGlobalEvents = true
  L0_1 = _UPVALUE2_.ipairs
  L1_1 = eventRouters
  L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L1_1()
  L0_1, L1_1, L2_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  for L3_1, L4_1 in L0_1, L1_1, L2_1 do
    L5_1 = L4_1[1]
    L6_1 = L4_1[2]
    L7_1 = L4_1[3]
    if L7_1 then
      L8_1 = L7_1.bDisable
      if L8_1 then
        goto lbl_28
      end
    end
    L9_1 = L5_1
    L8_1 = L5_1.AddListener
    L10_1 = L6_1
    L8_1(L9_1, L10_1)
    ::lbl_28::
  end
  L0_1 = _UPVALUE2_.GetGameInstance
  L0_1 = L0_1()
  L1_1 = _UPVALUE2_.Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetHUDLayerController
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.evtOnBeforeHUDStateChanged
  L3_1 = L2_1
  L2_1 = L2_1.AddListener
  L4_1 = _OnHudStateChanged
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE3_.GetGameLoadingManager
  L3_1 = _UPVALUE2_.GetGameInstance
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L4_1 = L2_1
  L3_1 = L2_1.EnableNewDFLoading
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE4_.OnGPLoadingViewVisible
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnLoadingViewVisible
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE4_.OnGPLoadingViewClosed
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnLoadingViewClosed
    L3_1(L4_1, L5_1)
  else
    L3_1 = L2_1.OnLoadingViewVisible
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnLoadingViewVisible
    L3_1(L4_1, L5_1)
    L3_1 = L2_1.OnLoadingViewClosed
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnLoadingViewClosed
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE5_.Get
  L4_1 = _UPVALUE2_.GetWorld
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L3_1 = L3_1.OnSeamlessSequencePreSpawn
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _OnSeamlessSequencePreSpawn
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE6_.Get
  L4_1 = L0_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnGuideSolPlayerFreeOperate
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _OnGuideSolPlayerFreeOperate
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE6_.Get
  L4_1 = L0_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnSeamlessEnterFirstSeqStart
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _OnSeamlessEnterFirstSeqStart
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE6_.Get
  L4_1 = L0_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnIrisEnterStageChange
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _OnIrisEnterStageChange
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE7_.Get
  L4_1 = L0_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnStartLocalFocus
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _OnStartLocalFocus
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE7_.Get
  L4_1 = L0_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnStopLocalFocus
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _OnStopLocalFocus
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.DFHD_LUA
  if L3_1 == 1 then
    L3_1 = _UPVALUE8_.Get
    L4_1 = L0_1
    L3_1 = L3_1(L4_1)
    L3_1 = L3_1.OnInputTypeChanged
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnInputTypeChanged
    L3_1(L4_1, L5_1)
  else
    L3_1 = _UPVALUE9_.Get
    L4_1 = _UPVALUE2_.GetGameInstance
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1()
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
    L3_1 = L3_1.OnFoldStatusChanged
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnFoldStatusChanged
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE2_.IsInEditor
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE10_.Get
    L3_1 = L3_1()
    L3_1 = L3_1.OnNotifyLuaResolutionResized
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnNotifyResolutionResized
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 688-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:UnBindLuaEventsGlobal]
GuideEvtLogic.UnBindLuaEventsGlobal = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L0_1 = bHasBindGlobalEvents
  if not L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "UnBindLuaEventsGlobal: Not bound, skipping."
    L0_1(L1_1)
    return
  end
  bHasBindGlobalEvents = false
  L0_1 = _UPVALUE1_
  L1_1 = "UnBindLuaEventsGlobal"
  L0_1(L1_1)
  L0_1 = eventRouters
  L0_1 = L0_1()
  L1_1 = #L0_1
  L2_1 = 1
  L3_1 = -1
  for L4_1 = L1_1, L2_1, L3_1 do
    L5_1 = L0_1[L4_1]
    L6_1 = L5_1[1]
    L7_1 = L5_1[2]
    L8_1 = L5_1[3]
    L10_1 = L6_1
    L9_1 = L6_1.RemoveListener
    L11_1 = L7_1
    L9_1(L10_1, L11_1)
  end
  L1_1 = _UPVALUE2_.Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetHUDLayerController
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.evtOnBeforeHUDStateChanged
  L3_1 = L2_1
  L2_1 = L2_1.RemoveListener
  L4_1 = _OnHudStateChanged
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.GetGameInstance
  L2_1 = L2_1()
  L3_1 = _UPVALUE3_.GetGameLoadingManager
  L4_1 = _UPVALUE2_.GetGameInstance
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L4_1()
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L5_1 = L3_1
  L4_1 = L3_1.EnableNewDFLoading
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = _UPVALUE4_.OnGPLoadingViewVisible
    L5_1 = L4_1
    L4_1 = L4_1.Remove
    L6_1 = _OnLoadingViewVisible
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE4_.OnGPLoadingViewClosed
    L5_1 = L4_1
    L4_1 = L4_1.Remove
    L6_1 = _OnLoadingViewClosed
    L4_1(L5_1, L6_1)
  else
    L4_1 = L3_1.OnLoadingViewVisible
    L5_1 = L4_1
    L4_1 = L4_1.Remove
    L6_1 = _OnLoadingViewVisible
    L4_1(L5_1, L6_1)
    L4_1 = L3_1.OnLoadingViewClosed
    L5_1 = L4_1
    L4_1 = L4_1.Remove
    L6_1 = _OnLoadingViewClosed
    L4_1(L5_1, L6_1)
  end
  L4_1 = _UPVALUE5_.Get
  L5_1 = _UPVALUE2_.GetWorld
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L5_1()
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L4_1 = L4_1.OnSeamlessSequencePreSpawn
  L5_1 = L4_1
  L4_1 = L4_1.Remove
  L6_1 = _OnSeamlessSequencePreSpawn
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE6_.Get
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L4_1 = L4_1.OnGuideSolPlayerFreeOperate
  L5_1 = L4_1
  L4_1 = L4_1.Remove
  L6_1 = _OnGuideSolPlayerFreeOperate
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE6_.Get
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L4_1 = L4_1.OnSeamlessEnterFirstSeqStart
  L5_1 = L4_1
  L4_1 = L4_1.Remove
  L6_1 = _OnSeamlessEnterFirstSeqStart
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE6_.Get
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L4_1 = L4_1.OnIrisEnterStageChange
  L5_1 = L4_1
  L4_1 = L4_1.Remove
  L6_1 = _OnIrisEnterStageChange
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE7_.Get
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L4_1 = L4_1.OnStartLocalFocus
  L5_1 = L4_1
  L4_1 = L4_1.Remove
  L6_1 = _OnStartLocalFocus
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE7_.Get
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  L4_1 = L4_1.OnStopLocalFocus
  L5_1 = L4_1
  L4_1 = L4_1.Remove
  L6_1 = _OnStopLocalFocus
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE2_.DFHD_LUA
  if L4_1 == 1 then
    L4_1 = _UPVALUE8_.Get
    L5_1 = L2_1
    L4_1 = L4_1(L5_1)
    L4_1 = L4_1.OnInputTypeChanged
    L5_1 = L4_1
    L4_1 = L4_1.Remove
    L6_1 = _OnInputTypeChanged
    L4_1(L5_1, L6_1)
  else
    L4_1 = _UPVALUE9_.Get
    L5_1 = _UPVALUE2_.GetGameInstance
    L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L5_1()
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L4_1 = L4_1.OnFoldStatusChanged
    L5_1 = L4_1
    L4_1 = L4_1.Remove
    L6_1 = _OnFoldStatusChanged
    L4_1(L5_1, L6_1)
  end
  L4_1 = _UPVALUE2_.IsInEditor
  L4_1 = L4_1()
  if L4_1 then
    L4_1 = _UPVALUE10_.Get
    L4_1 = L4_1()
    L4_1 = L4_1.OnNotifyLuaResolutionResized
    L5_1 = L4_1
    L4_1 = L4_1.Remove
    L6_1 = _OnNotifyResolutionResized
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 742-779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:AddInGameGuideDelegate_SOL]
GuideEvtLogic.AddInGameGuideDelegate_SOL = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = bHasRegisterSolGameGuideDelegate
  if L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.GetLocalFocusCharacterBase
  L2_1 = _UPVALUE2_.GetWorld
  L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE2_.isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE3_
    L3_1 = "RegisterSolGameGuideDelegate character is invalid"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE4_.IsSubClassOf
  L3_1 = L1_1
  L4_1 = _UPVALUE5_
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L2_1 = _UPVALUE3_
    L3_1 = "RegisterSolGameGuideDelegate character is not ADFMCharacter"
    L2_1(L3_1)
    return
  end
  L3_1 = L1_1
  L2_1 = L1_1.GetComponentByClass
  L4_1 = _UPVALUE6_
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE2_.isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    cacheHealthCom = L2_1
    L3_1 = L2_1.OwnerHelmetArmorChanged
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnHelmetArmorChanged
    L3_1(L4_1, L5_1)
    L3_1 = L2_1.OwnerArmorChanged
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnArmorInfoChanged
    L3_1(L4_1, L5_1)
    L3_1 = L2_1.OwnerHealthChanged
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnCharacterHealthChange
    L3_1(L4_1, L5_1)
    L3_1 = L2_1.OwnerIsAliveStateChanged
    L4_1 = L3_1
    L3_1 = L3_1.Add
    L5_1 = _OnCharacterIsAliveStateChanged
    L3_1(L4_1, L5_1)
  end
  L3_1 = L1_1.OnClientNotifyAddBuff
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _OnClientNotifyAddBuff
  L3_1(L4_1, L5_1)
  L3_1 = L1_1.OnClientNotifyRemoveBuff
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = _OnClientNotifyRemoveBuff
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.HUDToolBar
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L4_1 = L3_1.evtOnRouletteMain_PC_AnimShow
  L5_1 = L4_1
  L4_1 = L4_1.AddListener
  L6_1 = _OnRouletteMain_PC_AnimShow
  L4_1(L5_1, L6_1)
  bHasRegisterSolGameGuideDelegate = true
end

-- Original source =?, lines 781-815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:RemoveInGameGuideDelegate_SOL]
GuideEvtLogic.RemoveInGameGuideDelegate_SOL = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = bHasRegisterSolGameGuideDelegate
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.GetLocalFocusCharacterBase
  L2_1 = _UPVALUE2_.GetWorld
  L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE2_.isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE3_.IsSubClassOf
  L3_1 = L1_1
  L4_1 = _UPVALUE4_
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    return
  end
  L3_1 = L1_1
  L2_1 = L1_1.GetComponentByClass
  L4_1 = _UPVALUE5_
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE2_.isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = L2_1.OwnerHelmetArmorChanged
    L4_1 = L3_1
    L3_1 = L3_1.Remove
    L5_1 = _OnHelmetArmorChanged
    L3_1(L4_1, L5_1)
    L3_1 = L2_1.OwnerArmorChanged
    L4_1 = L3_1
    L3_1 = L3_1.Remove
    L5_1 = _OnArmorInfoChanged
    L3_1(L4_1, L5_1)
    L3_1 = L2_1.OwnerHealthChanged
    L4_1 = L3_1
    L3_1 = L3_1.Remove
    L5_1 = _OnCharacterHealthChange
    L3_1(L4_1, L5_1)
    L3_1 = L2_1.OwnerIsAliveStateChanged
    L4_1 = L3_1
    L3_1 = L3_1.Remove
    L5_1 = _OnCharacterIsAliveStateChanged
    L3_1(L4_1, L5_1)
  end
  L3_1 = L1_1.OnClientNotifyAddBuff
  L4_1 = L3_1
  L3_1 = L3_1.Remove
  L5_1 = _OnClientNotifyAddBuff
  L3_1(L4_1, L5_1)
  L3_1 = L1_1.OnClientNotifyRemoveBuff
  L4_1 = L3_1
  L3_1 = L3_1.Remove
  L5_1 = _OnClientNotifyRemoveBuff
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.HUDToolBar
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L4_1 = L3_1.evtOnRouletteMain_PC_AnimShow
  L5_1 = L4_1
  L4_1 = L4_1.RemoveListener
  L6_1 = _OnRouletteMain_PC_AnimShow
  L4_1(L5_1, L6_1)
  bHasRegisterSolGameGuideDelegate = false
end

-- Original source =?, lines 824-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideRaidPlayerFreeOperate]
GuideEvtLogic.OnGuideRaidPlayerFreeOperate = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnGuideRaidPlayerFreeOperate"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
  L2_1 = _UPVALUE2_.EGuideStage
  L2_1 = L2_1.raidInfoIntro
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE3_.table
    L1_1 = L1_1.insert
    L2_1 = L0_1
    L3_1 = _UPVALUE2_.TableGuideStageConfig
    L4_1 = _UPVALUE2_.EGuideStage
    L4_1 = L4_1.raidInfoIntro
    L3_1 = L3_1[L4_1]
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE1_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 833-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_DoGuideSolPlayerFreeOperate]
GuideEvtLogic.DoGuideSolPlayerFreeOperate = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_DoGuideSolPlayerFreeOperate"
  L0_1(L1_1)

  function L0_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = {}
    L1_2 = _UPVALUE0_.IsGameAndSolMode
    L1_2 = L1_2()
    if L1_2 then
      L1_2 = _UPVALUE0_.TryInsertIfMeetGuideStageStartCondition
      L2_2 = L0_2
      L3_2 = _UPVALUE1_.EGuideStage
      L3_2 = L3_2.solScriptMatchMap
      L1_2(L2_2, L3_2)
      L1_2 = _UPVALUE0_.TryInsertIfMeetGuideStageStartCondition
      L2_2 = L0_2
      L3_2 = _UPVALUE1_.EGuideStage
      L3_2 = L3_2.solResourcePoint
      L1_2(L2_2, L3_2)
    end
    L1_2 = _UPVALUE0_.TryStartGuideStage
    L2_2 = L0_2
    L1_2(L2_2)
  end

  L1_1 = _UPVALUE3_.Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.RequestSolMatchCountInfo
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE3_.Module
  L1_1 = L1_1.Guide
  L2_1 = L1_1
  L1_1 = L1_1.ProcessInGame
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.IsGameAndSolMode
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.TryStartTimerForGuideInGame
    L1_1()
    L1_1 = _UPVALUE4_.AddInGameGuideDelegate_SOL
    L1_1()
  end
end

-- Original source =?, lines 862-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideRemindEscape]
GuideEvtLogic.OnGuideRemindEscape = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnGuideRemindEscape"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
  L2_1 = _UPVALUE2_.EGuideStage
  L2_1 = L2_1.solEscapeMark
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE3_.table
    L1_1 = L1_1.insert
    L2_1 = L0_1
    L3_1 = _UPVALUE2_.TableGuideStageConfig
    L4_1 = _UPVALUE2_.EGuideStage
    L4_1 = L4_1.solEscapeMark
    L3_1 = L3_1[L4_1]
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE1_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 875-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideRemindEscapeSimple]
GuideEvtLogic.OnGuideRemindEscapeSimple = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnGuideRemindEscapeSimple"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
  L2_1 = _UPVALUE2_.EGuideStage
  L2_1 = L2_1.solEscapeTime
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE3_.table
    L1_1 = L1_1.insert
    L2_1 = L0_1
    L3_1 = _UPVALUE2_.TableGuideStageConfig
    L4_1 = _UPVALUE2_.EGuideStage
    L4_1 = L4_1.solEscapeTime
    L3_1 = L3_1[L4_1]
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE3_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurGuideStage
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE3_.Module
  L2_1 = L2_1.Guide
  L3_1 = L2_1
  L2_1 = L2_1.IsGuiding
  L2_1 = L2_1(L3_1)
  if L2_1 and L1_1 then
    L2_1 = _UPVALUE2_.EGuideStage
    L2_1 = L2_1.solEscapeTime
    if L1_1 == L2_1 then
      L2_1 = _UPVALUE3_.Module
      L2_1 = L2_1.Guide
      L3_1 = L2_1
      L2_1 = L2_1.StopAllGuide
      L4_1 = true
      L2_1(L3_1, L4_1)
    end
  end
  L2_1 = _UPVALUE1_.TryStartGuideStage
  L3_1 = L0_1
  L2_1(L3_1)
end

-- Original source =?, lines 894-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideShowInsuranceTips]
GuideEvtLogic.OnGuideShowInsuranceTips = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnGuideShowInsuranceTips"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
  L2_1 = _UPVALUE2_.EGuideStage
  L2_1 = L2_1.gotoInsurance
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE3_.table
    L1_1 = L1_1.insert
    L2_1 = L0_1
    L3_1 = _UPVALUE2_.TableGuideStageConfig
    L4_1 = _UPVALUE2_.EGuideStage
    L4_1 = L4_1.gotoInsurance
    L3_1 = L3_1[L4_1]
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE1_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 916-919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideCancelGotoInsurance]
GuideEvtLogic.OnGuideCancelGotoInsurance = function()
  local L0_1, L1_1
  L0_1 = OnGuideOpenSafehouse
  L1_1 = "_OnGuideCancelGotoInsurance"
  L0_1(L1_1)
end

-- Original source =?, lines 921-934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideStartMpGame]
GuideEvtLogic.OnGuideStartMpGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "_OnGuideStartMpGame"
  L1_1(L2_1)
  L1_1 = {}
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GameModeServer
  L2_1 = L2_1.EnumGroupID
  L2_1 = L2_1.CLASSIC
  if A0_1 == L2_1 then
    L2_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L3_1 = _UPVALUE3_.EGuideStage
    L3_1 = L3_1.mpInfoIntro
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = _UPVALUE1_.table
      L2_1 = L2_1.insert
      L3_1 = L1_1
      L4_1 = _UPVALUE3_.TableGuideStageConfig
      L5_1 = _UPVALUE3_.EGuideStage
      L5_1 = L5_1.mpInfoIntro
      L4_1 = L4_1[L5_1]
      L2_1(L3_1, L4_1)
    end
  else
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.GameModeServer
    L2_1 = L2_1.EnumGroupID
    L2_1 = L2_1.OFFDEF
    if A0_1 == L2_1 then
      L2_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
      L3_1 = _UPVALUE3_.EGuideStage
      L3_1 = L3_1.mpOffdefIntro
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = _UPVALUE1_.table
        L2_1 = L2_1.insert
        L3_1 = L1_1
        L4_1 = _UPVALUE3_.TableGuideStageConfig
        L5_1 = _UPVALUE3_.EGuideStage
        L5_1 = L5_1.mpOffdefIntro
        L4_1 = L4_1[L5_1]
        L2_1(L3_1, L4_1)
      end
    end
  end
  L2_1 = _UPVALUE2_.TryStartGuideStage
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 998-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideLooting]
GuideEvtLogic.OnGuideLooting = function()
  local L0_1, L1_1, L2_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtOpenLootingBagUI
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.LootingServer
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentSelectorData
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L1_1 = EGuideEvent
    L1_1 = L1_1.evtOpenBagWithoutLooting
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
    L1_1 = _UPVALUE2_
    L2_1 = "none loot data -> check helth and armor"
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.IsHD
    L1_1 = L1_1()
    if L1_1 then
    else
      L1_1 = _UPVALUE1_._checkBackpackRepairGuide
      L1_1()
    end
    return
  end
  L1_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
  L2_1 = EGuideStage
  L2_1 = L2_1.lootingGuide
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
    L2_1 = EGuideStage
    L2_1 = L2_1.lootingDeadBody
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      goto lbl_41
    end
  end
  L1_1 = _UPVALUE4_._TryStartTutorialLevelLootingGuide
  L2_1 = 1
  L1_1(L2_1)
  ::lbl_41::
end

-- Original source =?, lines 1037-1102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_TryStartTutorialLevelLootingGuide]
GuideEvtLogic.TryStartTutorialLevelLootingGuide = function(A0_1)
  local L1_1, L2_1, L3_1
  if A0_1 == 1 then
    L1_1 = Timer
    L1_1 = L1_1.DelayCall
    L2_1 = 0.6
    
    function L3_1()
      local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
      L0_2 = Server
      L0_2 = L0_2.LootingServer
      L1_2 = L0_2
      L0_2 = L0_2.GetCurrentSelectorData
      L0_2 = L0_2(L1_2)
      if not L0_2 then
        L1_2 = _UPVALUE1_
        L2_2 = "looting guide no loot data"
        L1_2(L2_2)
        return
      end
      L1_2 = Module
      L1_2 = L1_2.Guide
      L1_2 = L1_2.Field
      L1_2 = L1_2.lootingInGameOpenState
      if L1_2 == false then
        L1_2 = _UPVALUE1_
        L2_2 = "looting guide: lootingInGameOpenState == false, register frame task wait for open"
        L1_2(L2_2)
        return
      end
      L1_2 = {}
      L2_2 = L0_2.type
      L3_2 = Module
      L3_2 = L3_2.Guide
      L3_2 = L3_2.Field
      L3_2 = L3_2.lootingAiIndexInGame
      L4_2 = _UPVALUE2_
      L5_2 = "looting guide: pickupType = "
      L6_2 = L2_2
      L7_2 = " index = "
      L8_2 = L3_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = IsInEditor
      L4_2 = L4_2()
      if L4_2 and L3_2 == 0 then
        L4_2 = _UPVALUE3_.CheckMeetGuideStageStartCondition
        L5_2 = _UPVALUE4_.EGuideStage
        L5_2 = L5_2.lootingDeadBody
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L4_2 = 1
          if L4_2 then
            goto lbl_49
            L3_2 = L4_2 or L3_2
          end
        end
        L3_2 = 2
      end
      ::lbl_49::
      L4_2 = EGamePickupType
      L4_2 = L4_2.NearbyDeadBody
      if L2_2 == L4_2 then
        if L3_2 == 1 then
          L4_2 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
          L5_2 = L1_2
          L6_2 = _UPVALUE4_.EGuideStage
          L6_2 = L6_2.lootingDeadBody
          L4_2(L5_2, L6_2)
        elseif L3_2 == 2 then
          L4_2 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
          L5_2 = L1_2
          L6_2 = _UPVALUE4_.EGuideStage
          L6_2 = L6_2.lootingGuide
          L4_2(L5_2, L6_2)
        end
      end
      L4_2 = _UPVALUE3_.TryStartGuideStage
      L5_2 = L1_2
      L4_2(L5_2)
    end
    
    L1_1(L2_1, L3_1)
  elseif A0_1 == 2 then
    L1_1 = Timer
    L1_1 = L1_1.DelayCall
    L2_1 = 0.1
    
    function L3_1()
      local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
      L0_2 = Server
      L0_2 = L0_2.LootingServer
      L1_2 = L0_2
      L0_2 = L0_2.GetCurrentSelectorData
      L0_2 = L0_2(L1_2)
      if not L0_2 then
        L1_2 = _UPVALUE1_
        L2_2 = "looting guide no loot data"
        L1_2(L2_2)
        return
      end
      L1_2 = Module
      L1_2 = L1_2.Guide
      L1_2 = L1_2.Field
      L1_2 = L1_2.lootingInGameOpenState
      if L1_2 == false then
        L1_2 = _UPVALUE1_
        L2_2 = "looting guide: lootingInGameOpenState == false, register frame task wait for open"
        L1_2(L2_2)
        return
      end
      L1_2 = {}
      L2_2 = L0_2.type
      L3_2 = _UPVALUE2_
      L4_2 = "looting guide: pickupType = "
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
      L3_2 = EGamePickupType
      L3_2 = L3_2.SceneBox
      if L2_2 == L3_2 then
        L3_2 = _UPVALUE3_.CheckMeetGuideStageStartCondition
        L4_2 = _UPVALUE4_.EGuideStage
        L4_2 = L4_2.solNewPlayerLevel_FreeSafeBoxLooting
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = _UPVALUE5_.CanStartNewPlayerLevelFreeSafeBoxLootingGuide
          L4_2 = L0_2
          L3_2 = L3_2(L4_2)
          if L3_2 then
            L3_2 = table
            L3_2 = L3_2.insert
            L4_2 = L1_2
            L5_2 = _UPVALUE4_.TableGuideStageConfig
            L6_2 = _UPVALUE4_.EGuideStage
            L6_2 = L6_2.solNewPlayerLevel_FreeSafeBoxLooting
            L5_2 = L5_2[L6_2]
            L3_2(L4_2, L5_2)
          end
        end
      end
      L3_2 = _UPVALUE3_.TryStartGuideStage
      L4_2 = L1_2
      L3_2(L4_2)
    end
    
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 1119-1119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_ProcessHDTopBarHighlight].<upvalue:(*no name)>.<upvalue:(*no name)>[string:defaultFunction]
GuideEvtLogic.ProcessHDTopBarHighlight_defaultFunction = function()
  local L0_1, L1_1
  L0_1 = true
  return L0_1
end

-- Original source =?, lines 1121-1154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_ProcessHDTopBarHighlight].<upvalue:(*no name)>
GuideEvtLogic.ProcessHDTopBarHighlight = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = UIName2ID
  L2_1 = L2_1.BlackSiteEntrance
  if A1_1 ~= L2_1 then
    L2_1 = UIName2ID
    L2_1 = L2_1.BlackSiteMainPanel
    if A1_1 ~= L2_1 then
      goto lbl_11
    end
  end
  L2_1 = false
  do return L2_1 end
  ::lbl_11::
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckMainFlowSOL
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_.IsGuiding
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetCurGuideStage
    L2_1 = L2_1(L3_1)
    L3_1 = table
    L3_1 = L3_1.contains
    L4_1 = {}
    L5_1 = -1
    L6_1 = _UPVALUE2_.EGuideStage
    L6_1 = L6_1.newPlayerGuideStage1
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L3_1 = false
      return L3_1
    end
    L3_1 = table
    L3_1 = L3_1.contains
    L4_1 = _UPVALUE3_
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L3_1 = false
      return L3_1
    end
  end
  L2_1 = ipairs
  L3_1 = _UPVALUE3_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
    L8_1 = L6_1
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L7_1 = _UPVALUE4_.process
      L8_1 = L6_1
      L7_1 = L7_1(L8_1)
      if L7_1 == true then
        L7_1 = true
        return L7_1
      end
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 1157-1190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_ProcessHDTopBarHighlight]
GuideEvtLogic.ProcessHDTopBarHighlight__L1157_1190 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentStackUIId
  L1_1 = L1_1(L2_1)
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckMainFlowSOL
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.GetCurrentStackUIId
    L2_1 = L2_1(L3_1)
    L3_1 = UIName2ID
    L3_1 = L3_1.SystemSettingMainView
    if L2_1 == L3_1 then
      return
    end
    L2_1 = _UPVALUE1_.IsTopbarEnable
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE1_.IsTopbarVisible
      L2_1 = L2_1()
      if L2_1 then
        L2_1 = IsHD
        L2_1 = L2_1()
        if L2_1 then
          L2_1 = _UPVALUE1_.IsWarehouseOpened
          L2_1 = L2_1()
          if not L2_1 then
            L2_1 = Module
            L2_1 = L2_1.Guide
            L3_1 = L2_1
            L2_1 = L2_1.OpenGuideHDWeakClickUI
            L4_1 = 148
            L2_1(L3_1, L4_1)
          else
            L2_1 = Module
            L2_1 = L2_1.Guide
            L3_1 = L2_1
            L2_1 = L2_1.CloseGuideHDWeakClickUI
            L4_1 = 148
            L2_1(L3_1, L4_1)
          end
          L2_1 = _UPVALUE2_
          L3_1 = A0_1
          L4_1 = L1_1
          L2_1 = L2_1(L3_1, L4_1)
          if L2_1 then
            L2_1 = _UPVALUE1_.ToggleTopbarBlackSiteAnim
            L3_1 = true
            L2_1(L3_1)
          else
            L2_1 = _UPVALUE1_.ToggleTopbarBlackSiteAnim
            L3_1 = false
            L2_1(L3_1)
          end
        end
      end
    end
  else
    L2_1 = EGameFlowStageType
    L2_1 = L2_1.Lobby
    if A0_1 == L2_1 then
    end
  end
end

-- Original source =?, lines 1220-1222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPopUIChanged]
GuideEvtLogic.OnPopUIChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = EGuideEvent
  L2_1 = L2_1.evtPopUIChanged
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1224-1308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideEnd]
GuideEvtLogic.OnGuideEnd = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = HandleStructTutorialEnd
  L3_1 = A0_1
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.IsPS5Family
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = _UPVALUE1_.IsXboxSeries
    L2_1 = L2_1()
    if not L2_1 then
      goto lbl_33
    end
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Config
  L2_1 = L2_1.EGuideStage
  L2_1 = L2_1.solMarkEarnings
  if A0_1 == L2_1 then
    L2_1 = _UPVALUE1_.import
    L3_1 = "DFMAchievementsManager"
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1.Get
    L4_1 = _UPVALUE1_.GetWorld
    L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1()
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    if L3_1 then
      L5_1 = L3_1
      L4_1 = L3_1.GrantAchievementByConfigIndex
      L6_1 = 1
      L7_1 = 100
      L4_1(L5_1, L6_1, L7_1)
    end
  end
  ::lbl_33::
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1.inGameWaitPlayQueue
  L3_1 = #L3_1
  if 0 < L3_1 then
    L3_1 = TryStartGuideStage
    L4_1 = L2_1.inGameWaitPlayQueue
    L3_1(L4_1)
    L3_1 = {}
    L2_1.inGameWaitPlayQueue = L3_1
  end
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.AccountServer
  L4_1 = L3_1
  L3_1 = L3_1.IsPlayerInGame
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.CheckMainFlowSOL
  L5_1 = _UPVALUE1_.Facade
  L5_1 = L5_1.GameFlowManager
  L6_1 = L5_1
  L5_1 = L5_1.GetCurrentGameFlow
  L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  if L3_1 then
    L3_1 = _UPVALUE2_.OnGuideOpenSafehouse
    L3_1()
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.UIManager
    L4_1 = L3_1
    L3_1 = L3_1.GetLayerControllerByType
    L5_1 = _UPVALUE1_.EUILayer
    L5_1 = L5_1.Stack
    L3_1 = L3_1(L4_1, L5_1)
    L5_1 = L3_1
    L4_1 = L3_1.GetCurrentViewId
    L4_1 = L4_1(L5_1)
    L6_1 = L3_1
    L5_1 = L3_1.GetCurrentView
    L5_1 = L5_1(L6_1)
    L6_1 = _UPVALUE1_.DFHD_LUA
    if L6_1 ~= 1 then
      goto lbl_132
    end
    if not L4_1 or not L5_1 then
      return
    end
    L7_1 = L5_1
    L6_1 = L5_1.IsInHideState
    L6_1 = L6_1(L7_1)
    if not L6_1 then
      L7_1 = L5_1
      L6_1 = L5_1.IsInHideBeginState
      L6_1 = L6_1(L7_1)
      if not L6_1 then
        goto lbl_91
      end
    end
    do return end
    ::lbl_91::
    L6_1 = _UPVALUE1_.UIName2ID
    L6_1 = L6_1.WarehouseMain
    if L4_1 == L6_1 then
      L6_1 = _UPVALUE2_._TryStartWarehouseGuide
      L7_1 = "_OnGuideEnd"
      L8_1 = {}
      L8_1.endGuideStageId = A0_1
      L6_1(L7_1, L8_1)
    else
      L6_1 = _UPVALUE1_.UIName2ID
      L6_1 = L6_1.AssemblyHDMainPanel
      if L4_1 == L6_1 then
        L6_1 = _UPVALUE2_._TryStartArmedForceMainGuide
        L7_1 = "_OnGuideEnd"
        L6_1(L7_1)
      else
        L6_1 = _UPVALUE1_.UIName2ID
        L6_1 = L6_1.SandBoxMapView
        if L4_1 == L6_1 then
          L6_1 = _UPVALUE2_._TryStartSandBoxGuide
          L6_1()
        end
      end
    end
  else
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.GetCurrentGameFlow
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE1_.EGameFlowStageType
    L4_1 = L4_1.Lobby
    if L3_1 == L4_1 then
      L3_1 = _UPVALUE3_.EGuideStage
      L3_1 = L3_1.mpExpUp
      if A0_1 == L3_1 then
        L3_1 = _UPVALUE2_._TryStartMpMainGuide
        L4_1 = "OnGuideEnd"
        L5_1 = A0_1
        L3_1(L4_1, L5_1)
      end
    end
  end
  ::lbl_132::
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Config
  L3_1 = L3_1.EGuideEvent
  L3_1 = L3_1.evtPostOnGuideEnd
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = A0_1
  L6_1 = A1_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1312-1328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideUpdate]
GuideEvtLogic.OnGuideUpdate = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "_OnGuideUpdate"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.AccountServer
  L4_1 = L3_1
  L3_1 = L3_1.IsPlayerInGame
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.CheckMainFlowSOL
  L5_1 = _UPVALUE1_.Facade
  L5_1 = L5_1.GameFlowManager
  L6_1 = L5_1
  L5_1 = L5_1.GetCurrentGameFlow
  L5_1, L6_1 = L5_1(L6_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if not L3_1 then
    return
  end
  L3_1 = _UPVALUE2_.OnGuideOpenSafehouse
  L3_1()
end

-- Original source =?, lines 1330-1333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideClick]
GuideEvtLogic.OnGuideClick = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnGuideClicked "
  L2_1 = ...
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.gdEvtOnGuideClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 1336-1346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPlayerReturnDailyMatchPopupJumpToMpHall]
GuideEvtLogic.OnPlayerReturnDailyMatchPopupJumpToMpHall = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Server
  L0_1 = L0_1.AccountServer
  L1_1 = L0_1
  L0_1 = L0_1.IsInTeam
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_
  L2_1 = "_OnPlayerReturnDailyMatchPopupJumpToMpHall"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  if L0_1 then
    return
  end
  L1_1 = {}
  L2_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
  L3_1 = L1_1
  L4_1 = _UPVALUE3_.EGuideStage
  L4_1 = L4_1.mpReflowBeginMatchPulling
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.TryStartGuideStage
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 1348-1353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCollectionListPanelOnShowBegin]
GuideEvtLogic.OnCollectionListPanelOnShowBegin = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnCollectionListPanelOnShowBegin"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.TryInsertIfMeetGuideStageStartCondition
  L2_1 = L0_1
  L3_1 = _UPVALUE2_.EGuideStage
  L3_1 = L3_1.solBlackSiteGameplay_CollectionBook
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 1355-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEvacuationResultInfoNextFlowClicked]
GuideEvtLogic.OnEvacuationResultInfoNextFlowClicked = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = GetMatchCount
  L1_1 = _UPVALUE1_.MatchGameRule
  L1_1 = L1_1.SOLGameRule
  L0_1 = L0_1(L1_1)
  L1_1 = IsNewPlayerMatchFinish
  L1_1 = L1_1()
  L2_1 = _UPVALUE2_
  L3_1 = "_OnEvacuationResultInfoNextFlowClicked"
  L4_1 = L0_1
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
  if L1_1 then
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.GCloudSDK
    L3_1 = L2_1
    L2_1 = L2_1.OnNewPlayerGuideEndReport
    L2_1(L3_1)
  end
end

-- Original source =?, lines 1367-1392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnDeathDamageInfoViewOnOpen]
GuideEvtLogic.OnDeathDamageInfoViewOnOpen = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "_OnDeathDamageInfoViewOnOpen"
  L3_1 = A0_1
  L4_1 = _UPVALUE1_.IsHD
  L4_1, L5_1, L6_1, L7_1 = L4_1()
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  if not A0_1 then
    return
  end
  L1_1 = false
  L2_1 = _UPVALUE2_.NeedSkillAgainstGuide
  L2_1 = L2_1()
  if L2_1 then
    L3_1 = _UPVALUE3_.ProcessCurrentMatchSkillDataFlow
    L3_1 = L3_1()
    L1_1 = L3_1
  end
  L3_1 = _ENV
  L4_1 = "bNeedSkillAgainstGuide = "
  L5_1 = L2_1
  L6_1 = " bRecordUpdate = "
  L7_1 = L1_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = _UPVALUE1_.IsHD
  L3_1 = L3_1()
  if L3_1 and L2_1 and L1_1 then
    L3_1 = _UPVALUE3_.GetFirstAvailableSkillAgainstEntry
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = {}
      L4_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
      L5_1 = L3_1
      L6_1 = _UPVALUE4_.EGuideStage
      L6_1 = L6_1.solSkillAgainst
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE3_.TryStartGuideStage
      L5_1 = L3_1
      L4_1(L5_1)
    end
  end
end

-- Original source =?, lines 1396-1399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLootingAiTagChanged]
GuideEvtLogic.OnLootingAiTagChanged = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnLootingAiTagChanged"
  L0_1(L1_1)
end

-- Original source =?, lines 1402-1412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCancelReconnetBtnClick]
GuideEvtLogic.OnCancelReconnetBtnClick = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnCancelReconnetBtnClick"
  L0_1(L1_1)
  do return end
  L0_1 = _UPVALUE1_.GetCurNewPlayerGuideStage
  L0_1 = L0_1()
  L1_1 = _UPVALUE2_.EGuideStage
  L1_1 = L1_1.newPlayerGuideStage1
  if L0_1 == L1_1 then
    L0_1 = _UPVALUE3_.Module
    L0_1 = L0_1.Reconnect
    L0_1 = L0_1.Config
    L0_1 = L0_1.Events
    L0_1 = L0_1.evtOnCancelReconnectMatchRes
    L1_1 = L0_1
    L0_1 = L0_1.AddListener
    L2_1 = _UPVALUE4_._OnCancelReconnetRes
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE1_.SetOnlyShowGuideState
    L1_1 = true
    L2_1 = _UPVALUE2_.EGuideShowUIFlag
    L2_1 = L2_1.Reconnect
    L0_1(L1_1, L2_1)
  end
end

-- Original source =?, lines 1414-1425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCancelReconnetRes]
GuideEvtLogic.OnCancelReconnetRes = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnCancelReconnetRes"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Reconnect
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnCancelReconnectMatchRes
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnCancelReconnetRes
  L0_1(L1_1, L2_1)

  function L0_1()
    local L0_2, L1_2, L2_2, L3_2
    
    function L0_2()
      local L0_3, L1_3, L2_3
      L0_3 = _UPVALUE0_.SetOnlyShowGuideState
      L1_3 = false
      L2_3 = _UPVALUE1_.EGuideShowUIFlag
      L2_3 = L2_3.Reconnect
      L0_3(L1_3, L2_3)
      L0_3 = _UPVALUE2_.OnGuideOpenSafehouse
      L0_3()
    end
    
    L1_2 = _UPVALUE3_.Server
    L1_2 = L1_2.GuideServer
    L2_2 = L1_2
    L1_2 = L1_2.RequestSolMatchCountInfo
    L3_2 = L0_2
    L1_2(L2_2, L3_2)
  end

  L1_1 = _UPVALUE1_.Timer
  L1_1 = L1_1.DelayCall
  L2_1 = 1
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1427-1440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCancelReconnetRes_Reflow]
GuideEvtLogic.OnCancelReconnetRes_Reflow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Module
  L0_1 = L0_1.PlayerReturn
  L0_1 = L0_1._restartNewPlayerMatchServerFlag
  L1_1 = Server
  L1_1 = L1_1.MatchServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMatchModeInfo
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L2_1 = L1_1.match_mode_id
    L3_1 = Server
    L3_1 = L3_1.GuideServer
    L3_1 = L3_1.NewPlayerGuideMatchModeId
    L2_1 = L2_1 == L3_1
  end
  L3_1 = _UPVALUE1_
  L4_1 = "_OnCancelReconnetRes_Reflow"
  L5_1 = L0_1
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
  if true == L0_1 then
    L3_1 = Timer
    L3_1 = L3_1.DelayCall
    L4_1 = 2.5
    
    function L5_1()
      local L0_2, L1_2
      L0_2 = _UPVALUE0_
      L1_2 = "OnCancelReconnetRes_Reflow, delay fetch"
      L0_2(L1_2)
      L0_2 = Module
      L0_2 = L0_2.PlayerReturn
      L1_2 = L0_2
      L0_2 = L0_2.FetchRestartNewPlayerMatchServerFlag
      L0_2(L1_2)
    end
    
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 1448-1727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideOpenSafehouse]
GuideEvtLogic.OnGuideOpenSafehouse = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
  L1_1 = _ENV
  L2_1 = "OnGuideOpenSafehouse "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.GuideServer
    L1_1 = L1_1.FlagPCEnableGuideIn3dSafeHouse
    if L1_1 then
      L1_1 = _ENV
      L2_1 = "OnGuideOpenSafehouse, FlagPCEnableGuideIn3dSafeHouse is true"
      L1_1(L2_1)
    else
      L1_1 = _UPVALUE2_.IsTopbarEnable
      L1_1 = L1_1()
      if not L1_1 then
        L1_1 = _ENV
        L2_1 = "IsTopbarEnable, false"
        L1_1(L2_1)
        return
      end
    end
  else
    L1_1 = _UPVALUE2_.CheckSafeHouseIsTop
    L1_1 = L1_1()
    if not L1_1 then
      L1_1 = _ENV
      L2_1 = "CheckSafeHouseIsTop, is not top ui"
      L1_1(L2_1)
      return
    end
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetPreGameFlow
  L2_1 = L2_1(L3_1)
  L3_1 = _ENV
  L4_1 = "OnGuideOpenSafehouse curGF, lastGF"
  L5_1 = L1_1
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.CheckMainFlowSOL
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L3_1 = _ENV
    L4_1 = "OnGuideOpenSafehouse, not in safehouse game flow"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.IrisSafeHouse
  L4_1 = L3_1
  L3_1 = L3_1.IsEnteringSafeHouse
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE3_
    L4_1 = "OnGuideOpenSafehouse Entering SafeHouse, wait next entry"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Ranking
  L4_1 = L3_1
  L3_1 = L3_1.GetIsShowingSeasonRestartWindow
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE3_
    L4_1 = "OnGuideOpenSafehouse, season restart window is showing"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.GetCurrentSubStage
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE1_.ESubStage
  L4_1 = L4_1.HallMatch
  if L3_1 == L4_1 then
    L4_1 = _UPVALUE3_
    L5_1 = "OnGuideOpenSafehouse cur stage is match"
    L4_1(L5_1)
    return
  end
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.UIManager
  L5_1 = L4_1
  L4_1 = L4_1.GetCurrentStackUIId
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE1_.Facade
  L5_1 = L5_1.UIManager
  L6_1 = L5_1
  L5_1 = L5_1.GetLastStackUIId
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE1_.UIName2ID
  L6_1 = L6_1.GetNameByID
  L7_1 = L5_1
  L6_1 = L6_1(L7_1)
  L7_1 = _UPVALUE1_.UIName2ID
  L7_1 = L7_1.IrisWorldEntryMainPanel
  L7_1 = L4_1 == L7_1
  L8_1 = _UPVALUE1_.Module
  L8_1 = L8_1.Guide
  L8_1 = L8_1.Field
  L8_1 = L8_1.bSolSettlementPopEnd
  L9_1 = _UPVALUE2_.GetMatchCount
  L10_1 = _UPVALUE1_.MatchGameRule
  L10_1 = L10_1.SOLGameRule
  L9_1 = L9_1(L10_1)
  L10_1 = _UPVALUE1_.Module
  L10_1 = L10_1.ArmedForce
  L11_1 = L10_1
  L10_1 = L10_1.HasOutfitFlowFlag
  L10_1 = L10_1(L11_1)
  L11_1 = _ENV
  L12_1 = _UPVALUE1_.string
  L12_1 = L12_1.format
  L13_1 = "OnGuideOpenSafehouse, curStackUIId = %s, lastStackUI = [%d %s], bSolSettlementPopEnd= %s, bInSafeHouseMainPanel= %s, solMatchCount= %d, bCompleteAssemble= %s"
  L14_1 = L4_1
  L15_1 = L5_1
  L16_1 = L6_1
  L17_1 = L8_1
  L18_1 = L7_1
  L19_1 = L9_1
  L20_1 = L10_1
  L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
  L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
  L11_1 = _UPVALUE4_._ProcessHDTopBarHighlight
  L12_1 = L1_1
  L11_1(L12_1)
  L11_1 = _UPVALUE1_.Server
  L11_1 = L11_1.GuideServer
  L12_1 = L11_1
  L11_1 = L11_1.IsRetryReflowNewPlayerMatch
  L11_1 = L11_1(L12_1)
  if L11_1 then
    L11_1 = _UPVALUE1_.Server
    L11_1 = L11_1.GuideServer
    L11_1 = L11_1.FlagEnableGuide
    if L11_1 then
      L11_1 = _UPVALUE1_.Module
      L11_1 = L11_1.Guide
      L11_1 = L11_1.Field
      L11_1 = L11_1.bEnteringNewPlayerMatch
      if not L11_1 then
        L11_1 = _ENV
        L12_1 = "OnGuideOpenSafehouse, consume intentReflowAgain -> BeginNewPlayerMatch_ReflowSupport"
        L11_1(L12_1)
        L11_1 = _UPVALUE1_.Server
        L11_1 = L11_1.GuideServer
        L12_1 = L11_1
        L11_1 = L11_1.ConsumeRetryReflowNewPlayerMatch
        L11_1(L12_1)
        L11_1 = _UPVALUE1_.Module
        L11_1 = L11_1.Guide
        L12_1 = L11_1
        L11_1 = L11_1.BeginReflowNewPlayerMatch
        L11_1(L12_1)
        return
    end
    else
      L11_1 = _UPVALUE3_
      L12_1 = "OnGuideOpenSafehouse, intentReflowAgain dropped, FlagEnableGuide="
      L13_1 = _UPVALUE1_.Server
      L13_1 = L13_1.GuideServer
      L13_1 = L13_1.FlagEnableGuide
      L14_1 = "bEnteringNewPlayerMatch="
      L15_1 = _UPVALUE1_.Module
      L15_1 = L15_1.Guide
      L15_1 = L15_1.Field
      L15_1 = L15_1.bEnteringNewPlayerMatch
      L11_1(L12_1, L13_1, L14_1, L15_1)
      L11_1 = _UPVALUE1_.Server
      L11_1 = L11_1.GuideServer
      L12_1 = L11_1
      L11_1 = L11_1.ConsumeRetryReflowNewPlayerMatch
      L11_1(L12_1)
    end
  end
  L11_1 = {}
  L12_1 = _UPVALUE2_.GetCurNewPlayerGuideStageNotForce
  L12_1 = L12_1()
  L13_1 = _ENV
  L14_1 = "notForceStageList"
  L15_1 = #L12_1
  if L12_1 then
    L16_1 = _UPVALUE1_.table
    L16_1 = L16_1.concat
    L17_1 = L12_1
    L18_1 = ","
    L16_1 = L16_1(L17_1, L18_1)
    if L16_1 then
      goto lbl_198
    end
  end
  L16_1 = ""
  ::lbl_198::
  L13_1(L14_1, L15_1, L16_1)
  if L8_1 then
    L13_1 = _UPVALUE1_.ipairs
    L14_1 = L12_1 or L14_1
    if not L12_1 then
      L14_1 = {}
    end
    L13_1, L14_1, L15_1 = L13_1(L14_1)
    for L16_1, L17_1 in L13_1, L14_1, L15_1 do
      L18_1 = _UPVALUE2_.IsSolFailGuide
      L19_1 = L17_1
      L18_1 = L18_1(L19_1)
      if L18_1 then
        L18_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
        L19_1 = L11_1
        L20_1 = L17_1
        L18_1(L19_1, L20_1)
      end
    end
  end
  L13_1 = _UPVALUE1_.IsHD
  L13_1 = L13_1()
  if not L13_1 and L7_1 then
    L13_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L14_1 = L11_1
    L15_1 = _UPVALUE5_.EGuideStage
    L15_1 = L15_1.solBlackSiteUpgrade_WareHouse
    L13_1(L14_1, L15_1)
    L13_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L14_1 = L11_1
    L15_1 = _UPVALUE5_.EGuideStage
    L15_1 = L15_1.solBlackSiteProduce_Bullet
    L13_1(L14_1, L15_1)
    L13_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L14_1 = _UPVALUE5_.EGuideStage
    L14_1 = L14_1.solBlackSiteUpgrade_AmorPlatform
    L13_1 = L13_1(L14_1)
    if L13_1 then
      L13_1 = _UPVALUE6_.CanStartSolBlackSiteUpgradeAmorPlatformGuide
      L13_1 = L13_1()
      if L13_1 then
        L13_1 = _UPVALUE1_.table
        L13_1 = L13_1.insert
        L14_1 = L11_1
        L15_1 = _UPVALUE5_.TableGuideStageConfig
        L16_1 = _UPVALUE5_.EGuideStage
        L16_1 = L16_1.solBlackSiteUpgrade_AmorPlatform
        L15_1 = L15_1[L16_1]
        L13_1(L14_1, L15_1)
      end
    end
    L13_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L14_1 = _UPVALUE5_.EGuideStage
    L14_1 = L14_1.solBlackSiteProduce_Amor
    L13_1 = L13_1(L14_1)
    if L13_1 then
      L13_1 = _UPVALUE6_.CanStartSolBlackSiteProduceAmorGuide
      L13_1 = L13_1()
      if L13_1 then
        L13_1 = _UPVALUE1_.table
        L13_1 = L13_1.insert
        L14_1 = L11_1
        L15_1 = _UPVALUE5_.TableGuideStageConfig
        L16_1 = _UPVALUE5_.EGuideStage
        L16_1 = L16_1.solBlackSiteProduce_Amor
        L15_1 = L15_1[L16_1]
        L13_1(L14_1, L15_1)
      end
    end
    L13_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L14_1 = _UPVALUE5_.EGuideStage
    L14_1 = L14_1.solBlackSiteUpgrade_CollectionRoom
    L13_1 = L13_1(L14_1)
    if L13_1 then
      L13_1 = _UPVALUE6_.CanStartSolBlackSiteUpgradeCollectionRoomGuide
      L13_1 = L13_1()
      if L13_1 then
        L13_1 = _UPVALUE1_.table
        L13_1 = L13_1.insert
        L14_1 = L11_1
        L15_1 = _UPVALUE5_.TableGuideStageConfig
        L16_1 = _UPVALUE5_.EGuideStage
        L16_1 = L16_1.solBlackSiteUpgrade_CollectionRoom
        L15_1 = L15_1[L16_1]
        L13_1(L14_1, L15_1)
      end
    end
    L13_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L14_1 = _UPVALUE5_.EGuideStage
    L14_1 = L14_1.solBlackSiteGameplay_CollectionRoom
    L13_1 = L13_1(L14_1)
    if L13_1 then
      L13_1 = _UPVALUE6_.CanStartSolBlackSiteGameplayCollectionRoomGuide
      L13_1 = L13_1()
      if L13_1 then
        L13_1 = _UPVALUE1_.table
        L13_1 = L13_1.insert
        L14_1 = L11_1
        L15_1 = _UPVALUE5_.TableGuideStageConfig
        L16_1 = _UPVALUE5_.EGuideStage
        L16_1 = L16_1.solBlackSiteGameplay_CollectionRoom
        L15_1 = L15_1[L16_1]
        L13_1(L14_1, L15_1)
      else
      end
    end
  end
  if L7_1 and A0_1 and A0_1 == "_OnSafeHouseHUDOpenFinished" then
    L13_1 = _UPVALUE1_.UIName2ID
    L13_1 = L13_1.SandBoxMapView
    if L5_1 ~= L13_1 then
      L13_1 = _UPVALUE1_.UIName2ID
      L13_1 = L13_1.AssemblyMainPanel
      if L5_1 ~= L13_1 then
        L13_1 = _UPVALUE1_.UIName2ID
        L13_1 = L13_1.AssemblyHDMainPanel
        if L5_1 ~= L13_1 then
          goto lbl_407
        end
      end
    end
    L13_1 = false
    L14_1 = _UPVALUE1_.Server
    L14_1 = L14_1.GameModeServer
    L15_1 = L14_1
    L14_1 = L14_1.GetMatchMode
    L14_1 = L14_1(L15_1)
    if L14_1 then
      L15_1 = L14_1.match_mode_id
      if L15_1 then
        L15_1 = _UPVALUE1_.Server
        L15_1 = L15_1.GameModeServer
        L16_1 = L15_1
        L15_1 = L15_1.CheckMatchModeIsLocked
        L17_1 = L14_1.match_mode_id
        L15_1 = L15_1(L16_1, L17_1)
        L13_1 = not L15_1
    end
    else
      L15_1 = _UPVALUE7_
      L16_1 = "GetCurrentSelectedMapModeLockReason: matchMode.match_mode_id is invalid"
      L15_1(L16_1)
    end
    if L13_1 then
      L15_1 = _UPVALUE1_.Server
      L15_1 = L15_1.GameModeServer
      L16_1 = L15_1
      L15_1 = L15_1.IsArena
      L15_1 = L15_1(L16_1)
      if L15_1 then
        L15_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
        L16_1 = L11_1
        L17_1 = _UPVALUE5_.EGuideStage
        L17_1 = L17_1.arenaIntro
        L15_1(L16_1, L17_1)
      else
        L15_1 = _UPVALUE1_.Server
        L15_1 = L15_1.GameModeServer
        L16_1 = L15_1
        L15_1 = L15_1.IsRaid
        L15_1 = L15_1(L16_1)
        if L15_1 then
          L15_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
          L16_1 = L11_1
          L17_1 = _UPVALUE5_.EGuideStage
          L17_1 = L17_1.solRaidIntro
          L15_1(L16_1, L17_1)
        else
          L15_1 = _UPVALUE1_.Server
          L15_1 = L15_1.GameModeServer
          L16_1 = L15_1
          L15_1 = L15_1.CheckMatchModeIsNightMode
          L15_1 = L15_1(L16_1)
          if L15_1 then
            L15_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
            L16_1 = L11_1
            L17_1 = _UPVALUE5_.EGuideStage
            L17_1 = L17_1.solNightFight
            L15_1(L16_1, L17_1)
          else
            L15_1 = L14_1.map_id
            L16_1 = _ENV
            L17_1 = "matchMode.map_id ="
            L18_1 = L15_1
            L16_1(L17_1, L18_1)
            if L15_1 == 8802 or L15_1 == 8803 then
              L16_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
              L17_1 = L11_1
              L18_1 = _UPVALUE5_.EGuideStage
              L18_1 = L18_1.solTidePrison
              L16_1(L17_1, L18_1)
            elseif L15_1 == 8901 or L15_1 == 8902 then
              L16_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
              L17_1 = L11_1
              L18_1 = _UPVALUE5_.EGuideStage
              L18_1 = L18_1.solNuclearStation
              L16_1(L17_1, L18_1)
            end
          end
        end
      end
    end
  end
  ::lbl_407::
  L13_1 = _UPVALUE1_.IsHD
  L13_1 = L13_1()
  if L13_1 then
    if L7_1 then
      L13_1 = _UPVALUE2_.CheckSafeHouseIsTop
      L13_1 = L13_1()
      if L13_1 then
        L13_1 = _ENV
        L14_1 = "CheckSafeHouseIsTop, is top ui"
        L13_1(L14_1)
        L13_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
        L14_1 = L11_1
        L15_1 = _UPVALUE5_.EGuideStage
        L15_1 = L15_1.solRank
        L13_1(L14_1, L15_1)
      end
    end
  else
    L13_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L14_1 = L11_1
    L15_1 = _UPVALUE5_.EGuideStage
    L15_1 = L15_1.solRank
    L13_1(L14_1, L15_1)
  end
  if L7_1 then
    L13_1 = _UPVALUE1_.EGameFlowStageType
    L13_1 = L13_1.GameToSafeHouse
    if L2_1 == L13_1 then
      L13_1 = _UPVALUE1_.IsHD
      L13_1 = L13_1()
      if L13_1 then
      else
        L13_1 = _UPVALUE1_.Server
        L13_1 = L13_1.SettlementServer
        L14_1 = L13_1
        L13_1 = L13_1.GetCachedSOLData
        L13_1 = L13_1(L14_1)
        L14_1 = _UPVALUE6_.CanStartSolSettlementGuide
        L15_1 = L13_1
        L14_1 = L14_1(L15_1)
        if L14_1 then
          L14_1 = L13_1 or L14_1
          if L13_1 then
            L15_1 = L13_1
            L14_1 = L13_1.EndGameType
            L14_1 = L14_1(L15_1)
          end
          L15_1 = L13_1 or L15_1
          if L13_1 then
            L15_1 = L13_1.EscapeResultType
            if L15_1 then
              L16_1 = L13_1
              L15_1 = L13_1.EscapeResultType
              L15_1 = L15_1(L16_1)
            end
          end
          L16_1 = _ENV
          L17_1 = "OnGuideOpenSafehouse, endGameType = "
          L18_1 = L14_1
          L19_1 = " escapeGameType = "
          L20_1 = L15_1
          L16_1(L17_1, L18_1, L19_1, L20_1)
          L16_1 = _UPVALUE1_.EGspPlayerGameStatusType
          L16_1 = L16_1.kGspPlayerGameStatusTypeQuitGame
          if L14_1 == L16_1 then
          else
            L16_1 = _UPVALUE1_.EGspPlayerResultType
            L16_1 = L16_1.kGspPlayerResultEscaped
            if L15_1 == L16_1 then
              L16_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
              L17_1 = L11_1
              L18_1 = _UPVALUE5_.EGuideStage
              L18_1 = L18_1.solFirstEvacuationSuccess
              L16_1(L17_1, L18_1)
            else
              L16_1 = _UPVALUE1_.EGspPlayerResultType
              L16_1 = L16_1.kGspPlayerResultKilled
              if L15_1 == L16_1 then
                L16_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
                L17_1 = L11_1
                L18_1 = _UPVALUE5_.EGuideStage
                L18_1 = L18_1.solFirstEvacuationFailed
                L16_1(L17_1, L18_1)
              else
                L16_1 = _UPVALUE1_.EGspPlayerResultType
                L16_1 = L16_1.kGspPlayerResultMissing
                if L15_1 == L16_1 then
                  L16_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
                  L17_1 = L11_1
                  L18_1 = _UPVALUE5_.EGuideStage
                  L18_1 = L18_1.solFirstEvacuationFailedByTimeout
                  L16_1(L17_1, L18_1)
                end
              end
            end
          end
        end
      end
    end
  end
  if L7_1 then
    L13_1 = _UPVALUE1_.EGameFlowStageType
    L13_1 = L13_1.GameToSafeHouse
    if L2_1 == L13_1 then
      L13_1 = _UPVALUE1_.IsHD
      L13_1 = L13_1()
      if L13_1 then
        L13_1 = _UPVALUE2_.OnSkillAgainstVideoStepEnd
        L13_1()
      else
        L13_1 = _UPVALUE6_.NeedSkillAgainstGuide
        L13_1 = L13_1()
        if L13_1 then
          L13_1 = _UPVALUE2_.GetFirstAvailableSkillAgainstEntry
          L13_1 = L13_1()
          if L13_1 ~= nil then
            L13_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
            L14_1 = L11_1
            L15_1 = _UPVALUE5_.EGuideStage
            L15_1 = L15_1.solSkillAgainstPopWindow
            L13_1(L14_1, L15_1)
          end
        end
      end
    end
  end
  if L8_1 and L7_1 then
    L13_1 = _UPVALUE1_.Server
    L13_1 = L13_1.SettlementServer
    L14_1 = L13_1
    L13_1 = L13_1.GetCachedSOLData
    L13_1 = L13_1(L14_1)
    L14_1 = L13_1 or L14_1
    if L13_1 then
      L15_1 = L13_1
      L14_1 = L13_1.GetMatchInfo
      L14_1 = L14_1(L15_1)
    end
    L15_1 = L14_1 or L15_1
    if L14_1 then
      L15_1 = L14_1.mode_info
      if L15_1 then
        L15_1 = L14_1.mode_info
        L15_1 = L15_1.reborn_boss_type
        L15_1 = L15_1 == 1
      end
    end
    L16_1 = L13_1 or L16_1
    if L13_1 then
      L17_1 = L13_1
      L16_1 = L13_1.PlayerInfo
      L16_1 = L16_1(L17_1)
    end
    L17_1 = L16_1 or L17_1
    if L16_1 then
      L17_1 = L16_1.basic_info
      if L17_1 then
        L17_1 = L16_1.basic_info
        L17_1 = L17_1.hero_id
      end
    end
    L18_1 = _ENV
    L19_1 = "bRebornBossTypeSaeed="
    L20_1 = L15_1
    L21_1 = " heroID="
    L22_1 = _UPVALUE1_.tostring
    L23_1 = L17_1
    L22_1, L23_1 = L22_1(L23_1)
    L18_1(L19_1, L20_1, L21_1, L22_1, L23_1)
    if L15_1 then
      L18_1 = _UPVALUE1_.table
      L18_1 = L18_1.contains
      L19_1 = {}
      L20_1 = 88000000042
      L21_1 = 88000000043
      L22_1 = 88000000044
      L19_1[1] = L20_1
      L19_1[2] = L21_1
      L19_1[3] = L22_1
      L20_1 = L17_1
      L18_1 = L18_1(L19_1, L20_1)
      if not L18_1 then
        L18_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
        L19_1 = L11_1
        L20_1 = _UPVALUE5_.EGuideStage
        L20_1 = L20_1.solRealBossSaeed
        L18_1(L19_1, L20_1)
      end
    end
    L18_1 = _UPVALUE2_.HandleStructTutorialStart
    L19_1 = L11_1
    L20_1 = _UPVALUE5_.EGuideStructTutorialStage
    L20_1 = L20_1.HallView
    L18_1(L19_1, L20_1)
  end
  if L7_1 then
    L13_1 = _UPVALUE1_.Server
    L13_1 = L13_1.GuideServer
    L14_1 = L13_1
    L13_1 = L13_1.IsNewPlayerMatchFinished
    L13_1 = L13_1(L14_1)
    if L13_1 and L9_1 == 1 then
      if not L10_1 then
        L13_1 = _UPVALUE1_.Server
        L13_1 = L13_1.GameModeServer
        L14_1 = L13_1
        L13_1 = L13_1.GetMapID
        L13_1 = L13_1(L14_1)
        if L13_1 == 80 then
          L13_1 = _UPVALUE7_
          L14_1 = "invalid map id, reset match mode"
          L13_1(L14_1)
          L13_1 = _UPVALUE1_.Server
          L13_1 = L13_1.GameModeServer
          L14_1 = L13_1
          L13_1 = L13_1.ResetMatchMode
          L13_1(L14_1)
        end
      end
      L13_1 = _UPVALUE1_.IsHD
      L13_1 = L13_1()
      if L13_1 then
        L13_1 = _UPVALUE2_.IsWarehouseOpened
        L13_1 = L13_1()
        L14_1 = _ENV
        L15_1 = "bWarehouseOpened="
        L16_1 = L13_1
        L14_1(L15_1, L16_1)
        if L13_1 then
          if not L10_1 then
            L14_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
            L15_1 = L11_1
            L16_1 = _UPVALUE5_.EGuideStage
            L16_1 = L16_1.solStartAnotherGame
            L14_1(L15_1, L16_1)
          else
            L14_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
            L15_1 = L11_1
            L16_1 = _UPVALUE5_.EGuideStage
            L16_1 = L16_1.solStartAnotherGameProcess
            L14_1(L15_1, L16_1)
          end
        end
      end
    end
  end
  L13_1 = _UPVALUE1_.Server
  L13_1 = L13_1.GuideServer
  L14_1 = L13_1
  L13_1 = L13_1.IsNewPlayerMatchFinished
  L13_1 = L13_1(L14_1)
  if L13_1 then
    L13_1 = _UPVALUE2_.TryStartGuideStage
    L14_1 = L11_1
    L13_1(L14_1)
  end
  L13_1 = _UPVALUE2_.GetNextNewPlayerGuideStage
  L13_1 = L13_1()
  if L13_1 then
    L13_1 = _ENV
    L14_1 = "StartNewPlayerGuideInFrontEnd"
    L13_1(L14_1)
    L13_1 = _UPVALUE1_.Module
    L13_1 = L13_1.Guide
    L14_1 = L13_1
    L13_1 = L13_1.StartNewPlayerGuideInFrontEnd
    L13_1(L14_1)
  end
end

-- Original source =?, lines 1730-1733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTryMarkMap]
GuideEvtLogic.OnTryMarkMap = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnTryMarkMap"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtGuideTryMarkMap
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1736-1748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnInteractionPanelVisibilityChanged]
GuideEvtLogic.OnInteractionPanelVisibilityChanged = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1 = L1_1.interactionPanelShowState
  if A0_1 ~= L1_1 then
    L1_1 = Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1.interactionPanelShowState = A0_1
    L1_1 = _UPVALUE1_
    L2_1 = "_OnInteractionPanelVisibilityChanged"
    L3_1 = A0_1
    L1_1(L2_1, L3_1)
  end
  if A0_1 == 1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtGuideInteractionPanelShow
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  elseif A0_1 == 0 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtGuideInteractionPanelHide
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
end

-- Original source =?, lines 1750-1753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnInteractionPanelInteractorsChanged]
GuideEvtLogic.OnInteractionPanelInteractorsChanged = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnInteractionPanelInteractorsChanged"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideInteractionPanelInteractorsChanged
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 1756-1799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideHUDMsg]
GuideEvtLogic.OnGuideHUDMsg = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "_OnGuideHUDMsg"
  L4_1 = A0_1
  L5_1 = _UPVALUE1_.table
  L5_1 = L5_1.concat
  L6_1 = A1_1
  L7_1 = ", "
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  L2_1 = {}
  if A0_1 == "SOLBigMapHUD_TipsBoxShow" then
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L3_1.mapHudTipsBoxShowState = true
    L3_1 = false
    L4_1 = A1_1[1]
    if L4_1 ~= "invalid" then
      L4_1 = _UPVALUE1_.tonumber
      L5_1 = A1_1[1]
      L4_1 = L4_1(L5_1)
      L5_1 = _UPVALUE1_.ESlateVisibility
      L5_1 = L5_1.Visible
      if L4_1 ~= L5_1 then
        L5_1 = _UPVALUE1_.ESlateVisibility
        L5_1 = L5_1.SelfHitTestInvisible
        if L4_1 ~= L5_1 then
          L5_1 = _UPVALUE1_.ESlateVisibility
          L5_1 = L5_1.HitTestInvisible
          if L4_1 ~= L5_1 then
            goto lbl_38
          end
        end
      end
      L3_1 = true
      goto lbl_41
      ::lbl_38::
      L3_1 = false
    else
      L3_1 = false
    end
    ::lbl_41::
    if L3_1 then
      L4_1 = _UPVALUE1_.Facade
      L4_1 = L4_1.UIManager
      L5_1 = L4_1
      L4_1 = L4_1.PreloadLoadingUIAssetList
      L6_1 = {}
      L7_1 = _UPVALUE1_.UIName2ID
      L7_1 = L7_1.GuideHDPopWindowUI
      L6_1[1] = L7_1
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
      L5_1 = L2_1
      L6_1 = _UPVALUE3_.EGuideStage
      L6_1 = L6_1.solPlayerEvacuationPointInstruct
      L4_1(L5_1, L6_1)
    else
    end
  elseif A0_1 == "SOLBigMapHUD_TipsBoxHide" then
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Guide
    L3_1 = L3_1.Field
    L3_1.mapHudTipsBoxShowState = false
  end
  L3_1 = _UPVALUE3_.EGuideEvent
  L3_1 = L3_1.evtOnGuideMsg
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = A0_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.TryStartGuideStage
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 1804-1822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCommonSlotViewItemAdded]
GuideEvtLogic.OnCommonSlotViewItemAdded = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = hasdestroy
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = hasdestroy
    L4_1 = A1_1
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = hasdestroy
      L4_1 = A2_1
      L3_1 = L3_1(L4_1)
      if not L3_1 then
        goto lbl_23
      end
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "_OnCommonSlotViewItemAdded, input arguments invalid"
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  do return end
  ::lbl_23::
  L3_1 = hasdestroy
  L4_1 = A1_1.InSlot
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "_OnCommonSlotViewItemAdded, item.InSlot is invalid"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE2_.GetNewPlayerLevelSafeBoxLootItems
  L3_1, L4_1 = L3_1()
  L5_1 = _UPVALUE3_
  L6_1 = "_OnCommonSlotViewItemAdded"
  L7_1 = A1_1.id
  L8_1 = A2_1.ItemSlot
  L8_1 = L8_1.SlotType
  L9_1 = L3_1
  L5_1(L6_1, L7_1, L8_1, L9_1)
  L5_1 = A2_1.ItemSlot
  L5_1 = L5_1.SlotType
  L6_1 = ESlotType
  L6_1 = L6_1.NearbyContainer
  if L5_1 == L6_1 then
    L5_1 = A1_1.id
    if L5_1 ~= L3_1 then
      L5_1 = A1_1.id
      if L5_1 ~= L4_1 then
        goto lbl_56
      end
    end
    L5_1 = _UPVALUE4_._TryStartTutorialLevelLootingGuide
    L6_1 = 2
    L5_1(L6_1)
  end
  ::lbl_56::
end

-- Original source =?, lines 1825-1903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSOLMapExitInfoShow]
GuideEvtLogic.OnSOLMapExitInfoShow = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  if not A0_1 then
    L1_1 = _ENV
    L2_1 = "_OnSOLMapExitInfoShow playerExit or playerExit.ExitOpenConfig is nil"
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1 = L1_1.LastEvacuationPointGuideType
    L2_1 = L1_1
    L1_1 = L1_1.Set
    L3_1 = nil
    L1_1(L2_1, L3_1)
    return
  end
  L1_1 = _UPVALUE2_.EGuideEvent
  L1_1 = L1_1.evtGuideClick
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = "BigMapPlayerExitInstructionBtn"
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.import
  L2_1 = "EExitConditionType"
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.import
  L3_1 = "EExitOpenType"
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1.ExitOpenConfig
  L3_1 = L3_1.ExitOpenType
  L4_1 = A0_1.ExitConditionConfig
  L4_1 = L4_1.ExitConditionType
  L5_1 = _UPVALUE3_
  L6_1 = "_OnSOLMapExitInfoShow"
  L7_1 = L4_1
  L8_1 = L3_1
  L5_1(L6_1, L7_1, L8_1)
  L5_1 = _UPVALUE2_.EEvacuationPointType
  L5_1 = L5_1.None
  L6_1 = 1
  L7_1 = 1
  L8_1 = 1
  for L9_1 = L6_1, L7_1, L8_1 do
    L10_1 = L1_1.Payment
    if L4_1 == L10_1 then
      L10_1 = _UPVALUE2_.EEvacuationPointType
      L5_1 = L10_1.Pay
      break
    end
    L10_1 = L2_1.Random
    if L3_1 == L10_1 then
      L10_1 = _UPVALUE2_.EEvacuationPointType
      L5_1 = L10_1.Random
      break
    end
    L10_1 = L1_1.EquipmentLimit
    if L4_1 == L10_1 then
      L10_1 = _UPVALUE1_.import
      L11_1 = "EExitConditionEquipmentType"
      L10_1 = L10_1(L11_1)
      L11_1 = _UPVALUE1_.import
      L12_1 = "EExitConditionEquipmentState"
      L11_1 = L11_1(L12_1)
      L12_1 = A0_1.ExitConditionConfig
      L12_1 = L12_1.ExitConditionEquipmentEntry
      L12_1 = L12_1.ExitConditionEquipment
      L13_1 = A0_1.ExitConditionConfig
      L13_1 = L13_1.ExitConditionEquipmentEntry
      L13_1 = L13_1.ExitConditionEquipmentState
      L14_1 = _UPVALUE3_
      L15_1 = "_OnSOLMapExitInfoShow equipment limit"
      L16_1 = L12_1
      L17_1 = L13_1
      L14_1(L15_1, L16_1, L17_1)
      L14_1 = L11_1.Empty
      if L13_1 == L14_1 then
        L14_1 = L10_1.Bag
        if L12_1 == L14_1 then
          L14_1 = _UPVALUE2_.EEvacuationPointType
          L5_1 = L14_1.DropBag
          break
        end
      end
    end
    L10_1 = L1_1.RoleLoadLimit
    if L4_1 == L10_1 then
      L10_1 = _UPVALUE2_.EEvacuationPointType
      L5_1 = L10_1.WeightLimit
      break
    end
    L10_1 = L2_1.Switch
    if L3_1 == L10_1 then
      L10_1 = _UPVALUE2_.EEvacuationPointType
      L5_1 = L10_1.Switcher
      break
    end
  end
  L6_1 = _UPVALUE3_
  L7_1 = "_OnSOLMapExitInfoShow guide evacuationType"
  L8_1 = L5_1
  L6_1(L7_1, L8_1)
  L6_1 = _UPVALUE2_.EEvacuationPointType2PopWindowId
  L6_1 = L6_1[L5_1]
  if not L6_1 then
    L7_1 = _ENV
    L8_1 = "_OnSOLMapExitInfoShow popWindowId is nil"
    L7_1(L8_1)
    return
  end
  L7_1 = _UPVALUE1_.IsHD
  L7_1 = L7_1()
  if L7_1 then
    L7_1 = _UPVALUE1_.Module
    L7_1 = L7_1.Guide
    L7_1 = L7_1.Field
    L7_1 = L7_1.LastEvacuationPointGuideType
    L8_1 = L7_1
    L7_1 = L7_1.Set
    L9_1 = L5_1
    L7_1(L8_1, L9_1)
    L7_1 = {}
    L8_1 = _UPVALUE4_.TryInsertIfMeetGuideStageStartCondition
    L9_1 = L7_1
    L10_1 = _UPVALUE2_.EGuideStage
    L10_1 = L10_1.solPlayerEvacuationPointInstructPopWindow
    L8_1(L9_1, L10_1)
    L8_1 = _UPVALUE4_.TryStartGuideStage
    L9_1 = L7_1
    L8_1(L9_1)
  else
    function L7_1()
      local L0_2, L1_2
      
      L0_2 = _UPVALUE0_.LogAnalysisTool
      L0_2 = L0_2.DoSendGuideEvacuationPointInstructReportLog
      L1_2 = _UPVALUE1_
      L0_2(L1_2)
    end
    
    L8_1 = _UPVALUE1_.Module
    L8_1 = L8_1.Guide
    L9_1 = L8_1
    L8_1 = L8_1.OpenGuidePopWindowUI
    L10_1 = L6_1
    L11_1 = L7_1
    L8_1(L9_1, L10_1, L11_1)
  end
end

-- Original source =?, lines 1906-1928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBroadcastHudConsumeMsg]
GuideEvtLogic.OnBroadcastHudConsumeMsg = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = Server
  L1_1 = L1_1.GuideServer
  L1_1 = L1_1.mapGuideStageId2StructTutorialId
  L2_1 = _UPVALUE1_.EGuideStage
  L2_1 = L2_1.tSolLootDeadBodyTips
  L1_1 = L1_1[L2_1]
  if not L1_1 then
    return
  end
  L2_1 = {}
  L3_1 = A0_1.BrocastType
  L4_1 = _UPVALUE2_.KillInfo
  if L3_1 == L4_1 then
    L3_1 = _UPVALUE3_
    L4_1 = "_OnReceiveBroadcastMsgs KillInfo"
    L5_1 = A0_1.Name1
    L6_1 = A0_1.Name1Uin
    L7_1 = A0_1.Name2
    L8_1 = A0_1.Name2Uin
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    L3_1 = _UPVALUE3_
    L4_1 = "__OnReceiveBroadcastMsgs temp: "
    L5_1 = A0_1.KillInfo
    L5_1 = L5_1.VictimIsPlayer
    L6_1 = A0_1.KillInfo
    L6_1 = L6_1.VictimIsRobotAI
    L7_1 = A0_1.KillInfo
    L7_1 = L7_1.VictimIsBossAI
    L8_1 = A0_1.KillInfo
    L8_1 = L8_1.VictimIsAILAB
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    L3_1 = A0_1.KillInfo
    L3_1 = L3_1.KillerUin
    L4_1 = Facade
    L4_1 = L4_1.GameFlowManager
    L5_1 = L4_1
    L4_1 = L4_1.GetPlayerUin
    L4_1 = L4_1(L5_1)
    if L3_1 == L4_1 then
      L3_1 = A0_1.KillInfo
      L3_1 = L3_1.VictimIsPlayer
      if L3_1 == false then
        L3_1 = A0_1.KillInfo
        L3_1 = L3_1.VictimIsRobotAI
        if L3_1 == false then
          L3_1 = _UPVALUE4_.TryInsertIfMeetGuideStageStartCondition
          L4_1 = L2_1
          L5_1 = _UPVALUE1_.EGuideStage
          L5_1 = L5_1.tSolLootDeadBodyTips
          L3_1(L4_1, L5_1)
        end
      end
    end
  end
  L3_1 = _UPVALUE4_.TryStartGuideStage
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 1933-1951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLocalPlayerEnterExitPOI]
GuideEvtLogic.OnLocalPlayerEnterExitPOI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = {}
  if not A1_1 then
    L3_1 = _ENV
    L4_1 = "_OnLocalPlayerEnterExitPOI POITriggerActorPtr is nil"
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Field
  L3_1 = L3_1.IrisEnterStageState
  L4_1 = L3_1
  L3_1 = L3_1.Get
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.current
  L4_1 = _UPVALUE2_
  L5_1 = "_OnLocalPlayerEnterExitPOI"
  L6_1 = A0_1
  L7_1 = A1_1.POILevelType
  L8_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  if A0_1 then
    L4_1 = A1_1.POILevelType
    L5_1 = _UPVALUE3_.POILevel1
    if L4_1 > L5_1 then
      L4_1 = _UPVALUE4_.Finish
      if L3_1 == L4_1 then
        L4_1 = _UPVALUE5_.CheckMeetGuideStageStartCondition
        L5_1 = _UPVALUE6_.EGuideStage
        L5_1 = L5_1.solPOI
        L4_1 = L4_1(L5_1)
        if L4_1 then
          L4_1 = _UPVALUE1_.table
          L4_1 = L4_1.insert
          L5_1 = L2_1
          L6_1 = _UPVALUE6_.TableGuideStageConfig
          L7_1 = _UPVALUE6_.EGuideStage
          L7_1 = L7_1.solPOI
          L6_1 = L6_1[L7_1]
          L4_1(L5_1, L6_1)
        end
      end
    end
  end
  L4_1 = _UPVALUE5_.TryStartGuideStage
  L5_1 = L2_1
  L4_1(L5_1)
end

-- Original source =?, lines 1953-1956.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMarkDetailOpen]
GuideEvtLogic.OnMarkDetailOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMarkDetailOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideMarkDetailOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 1958-1965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPlayerDied]
GuideEvtLogic.OnPlayerDied = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnPlayerDie"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.DoStopAllGuide
  L0_1()
  L0_1 = _UPVALUE1_.StopTimerForGuideInGame
  L0_1()
  L0_1 = _UPVALUE2_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ClearInGameInfo
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.CloseGuidePopWindowUI
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.CloseGuideHDPopTipsUI
  L0_1(L1_1)
end

-- Original source =?, lines 1968-1974.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnFoldStatusChanged]
GuideEvtLogic.OnFoldStatusChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "_OnFoldStatusChanged"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurGuideData
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.OnFoldStatusChanged
    if L3_1 then
      L4_1 = L2_1
      L3_1 = L2_1.OnFoldStatusChanged
      L5_1 = A0_1
      L6_1 = A1_1
      L3_1(L4_1, L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 1976-1979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnNotifyResolutionResized]
GuideEvtLogic.OnNotifyResolutionResized = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "_OnNotifyResolutionResized"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.OnNotifyResolutionResized
  L3_1 = A0_1
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1983-2077.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnHudStateChanged]
GuideEvtLogic.OnHudStateChanged = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Config
  L1_1 = L1_1.bDebugHudState
  if L1_1 then
    L1_1 = {}
    L2_1 = ipairs
    L3_1 = A0_1.states
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = math
      L7_1 = L7_1.log
      L8_1 = L6_1
      L9_1 = 2
      L7_1 = L7_1(L8_1, L9_1)
      L1_1[L5_1] = L7_1
    end
    L2_1 = print
    L3_1 = "State log values:"
    L4_1 = table
    L4_1 = L4_1.concat
    L5_1 = L1_1
    L6_1 = ", "
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1(L5_1, L6_1)
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  end
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L3_1 = A0_1
  L2_1 = A0_1.HasState
  L4_1 = _UPVALUE1_.GHS_OpenMap
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE2_.EGuideEvent
    L2_1 = L2_1.evtGuideMiniMapOpen
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L2_1(L3_1)
    L2_1 = _UPVALUE3_.SetPopTipsInGameVisibility
    L3_1 = "miniMap"
    L4_1 = false
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE3_.SetPopButtonInGameVisibility
    L3_1 = "miniMap"
    L4_1 = false
    L2_1(L3_1, L4_1)
    L1_1.miniMapInGameOpenState = true
  else
    L2_1 = L1_1.miniMapInGameOpenState
    if L2_1 then
      L2_1 = _UPVALUE2_.EGuideEvent
      L2_1 = L2_1.evtGuideMiniMapClose
      L3_1 = L2_1
      L2_1 = L2_1.Invoke
      L2_1(L3_1)
      L2_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L3_1 = "miniMap"
      L4_1 = true
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L3_1 = "miniMap"
      L4_1 = true
      L2_1(L3_1, L4_1)
      L1_1.miniMapInGameOpenState = false
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.HasState
  L4_1 = _UPVALUE1_.GHS_RealOpenBag
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE3_.SetPopTipsInGameVisibility
    L3_1 = "looting"
    L4_1 = false
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE3_.SetPopButtonInGameVisibility
    L3_1 = "looting"
    L4_1 = false
    L2_1(L3_1, L4_1)
    L1_1.lootingInGameOpenState = true
  else
    L2_1 = L1_1.lootingInGameOpenState
    if L2_1 then
      L2_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L3_1 = "looting"
      L4_1 = true
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L3_1 = "looting"
      L4_1 = true
      L2_1(L3_1, L4_1)
      L1_1.lootingInGameOpenState = false
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.HasState
  L4_1 = _UPVALUE1_.GHS_SOLCaptureView
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE3_.SetPopTipsInGameVisibility
    L3_1 = "solCaptureView"
    L4_1 = false
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE3_.SetPopButtonInGameVisibility
    L3_1 = "solCaptureView"
    L4_1 = false
    L2_1(L3_1, L4_1)
    L1_1.solCaptureInGameOpenState = true
  else
    L2_1 = L1_1.solCaptureInGameOpenState
    if L2_1 then
      L2_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L3_1 = "solCaptureView"
      L4_1 = true
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L3_1 = "solCaptureView"
      L4_1 = true
      L2_1(L3_1, L4_1)
      L1_1.solCaptureInGameOpenState = false
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.HasState
  L4_1 = _UPVALUE1_.GHS_TeamInfoDetail
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE3_.SetPopTipsInGameVisibility
    L3_1 = "teamInfoDetail"
    L4_1 = false
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE3_.SetPopButtonInGameVisibility
    L3_1 = "teamInfoDetail"
    L4_1 = false
    L2_1(L3_1, L4_1)
    L1_1.teamInfoDetailInGameOpenState = true
  else
    L2_1 = L1_1.teamInfoDetailInGameOpenState
    if L2_1 then
      L2_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L3_1 = "teamInfoDetail"
      L4_1 = true
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L3_1 = "teamInfoDetail"
      L4_1 = true
      L2_1(L3_1, L4_1)
      L1_1.teamInfoDetailInGameOpenState = false
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.HasState
  L4_1 = _UPVALUE1_.GHS_LoadingHideAllHUD
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L3_1 = L1_1.loadingHideAllState
    if not L3_1 then
      L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L4_1 = "loading"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopWindowInGameVisibility
      L4_1 = "loading"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L4_1 = "loading"
      L5_1 = false
      L3_1(L4_1, L5_1)
      L1_1.loadingHideAllState = true
  end
  elseif not L2_1 then
    L3_1 = L1_1.loadingHideAllState
    if L3_1 then
      L3_1 = _UPVALUE3_.SetPopTipsInGameVisibility
      L4_1 = "loading"
      L5_1 = true
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopWindowInGameVisibility
      L4_1 = "loading"
      L5_1 = true
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE3_.SetPopButtonInGameVisibility
      L4_1 = "loading"
      L5_1 = true
      L3_1(L4_1, L5_1)
      L1_1.loadingHideAllState = false
    end
  end
  L3_1 = _UPVALUE3_.IsSOLMode
  L3_1 = L3_1()
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.HasState
    L5_1 = _UPVALUE1_.GHS_LiveSpectate
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L3_1 = L1_1.solDyingViewState
      if not L3_1 then
        L1_1.solDyingViewState = true
        L3_1 = {}
        L4_1 = DFHD_LUA
        if L4_1 == 1 then
          L4_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
          L5_1 = _UPVALUE2_.EGuideStage
          L5_1 = L5_1.solFirstDying
          L4_1 = L4_1(L5_1)
          if L4_1 then
            L4_1 = _UPVALUE4_
            L5_1 = L4_1
            L4_1 = L4_1.Get
            L4_1 = L4_1(L5_1)
            L5_1 = L4_1
            L4_1 = L4_1.GetGPCharacter
            L4_1 = L4_1(L5_1)
            if L4_1 then
              L6_1 = L4_1
              L5_1 = L4_1.IsCanBeRescue
              L7_1 = false
              L8_1 = true
              L9_1 = false
              L10_1 = false
              L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
              if L5_1 then
                L5_1 = table
                L5_1 = L5_1.insert
                L6_1 = L3_1
                L7_1 = _UPVALUE2_.TableGuideStageConfig
                L8_1 = _UPVALUE2_.EGuideStage
                L8_1 = L8_1.solFirstDying
                L7_1 = L7_1[L8_1]
                L5_1(L6_1, L7_1)
              end
            end
          end
        else
          L4_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
          L5_1 = _UPVALUE2_.EGuideStage
          L5_1 = L5_1.solFirstDying
          L4_1 = L4_1(L5_1)
          if L4_1 then
            L4_1 = _UPVALUE4_
            L5_1 = L4_1
            L4_1 = L4_1.Get
            L4_1 = L4_1(L5_1)
            L5_1 = L4_1
            L4_1 = L4_1.GetGPCharacter
            L4_1 = L4_1(L5_1)
            if L4_1 then
              L6_1 = L4_1
              L5_1 = L4_1.IsCanBeRescue
              L7_1 = false
              L8_1 = true
              L9_1 = false
              L10_1 = false
              L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
              if L5_1 then
                L5_1 = table
                L5_1 = L5_1.insert
                L6_1 = L3_1
                L7_1 = _UPVALUE2_.TableGuideStageConfig
                L8_1 = _UPVALUE2_.EGuideStage
                L8_1 = L8_1.solFirstDying
                L7_1 = L7_1[L8_1]
                L5_1(L6_1, L7_1)
              end
            end
          end
        end
        L4_1 = _UPVALUE3_.TryStartGuideStage
        L5_1 = L3_1
        L4_1(L5_1)
      end
    else
      L3_1 = L1_1.solDyingViewState
      if L3_1 then
        L1_1.solDyingViewState = false
      end
    end
  end
end

-- Original source =?, lines 2220-2229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSystemSettingHDEntranceOnShowBegin]
GuideEvtLogic.OnSystemSettingHDEntranceOnShowBegin = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnEscShowBeginHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EPauseGuideUIKey
  L0_1 = L0_1.HDSystemSettingEntrance
  L1_1 = _UPVALUE2_.SetPopTipsInGameVisibility
  L2_1 = L0_1
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.SetPopButtonInGameVisibility
  L2_1 = L0_1
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.AddPauseGuideUINum
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2231-2238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSystemSettingHDEntranceOnHideBegin]
GuideEvtLogic.OnSystemSettingHDEntranceOnHideBegin = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnEscHideHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EPauseGuideUIKey
  L0_1 = L0_1.HDSystemSettingEntrance
  L1_1 = _UPVALUE2_.SetPopTipsInGameVisibility
  L2_1 = L0_1
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.SetPopButtonInGameVisibility
  L2_1 = L0_1
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ReducePauseGuideUINum
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2240-2254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSettingMainShowBeginHD]
GuideEvtLogic.OnSettingMainShowBeginHD = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnSettingMainShowBeginHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnSystemSettingMainUIOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.EPauseGuideUIKey
  L0_1 = L0_1.HDSystemSettingMainPanel
  L1_1 = _UPVALUE3_.SetPopTipsInGameVisibility
  L2_1 = L0_1
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE3_.SetPopButtonInGameVisibility
  L2_1 = L0_1
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurGuideData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetGuideCfg
    L2_1 = L2_1(L3_1)
    L2_1 = L2_1.GuideStageId
    L3_1 = _UPVALUE1_.EGuideStage
    L3_1 = L3_1.mpPeakLeague
    if L2_1 == L3_1 then
  end
  else
    L2_1 = _UPVALUE2_.Module
    L2_1 = L2_1.Guide
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.AddPauseGuideUINum
    L4_1 = L0_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 2256-2263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSettingMainHideHD]
GuideEvtLogic.OnSettingMainHideHD = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnSettingMainHideHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EPauseGuideUIKey
  L0_1 = L0_1.HDSystemSettingMainPanel
  L1_1 = _UPVALUE2_.SetPopTipsInGameVisibility
  L2_1 = L0_1
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.SetPopButtonInGameVisibility
  L2_1 = L0_1
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ReducePauseGuideUINum
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2265-2273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSettingBrightnessShowHD]
GuideEvtLogic.OnSettingBrightnessShowHD = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnSettingBrightnessShowHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EPauseGuideUIKey
  L0_1 = L0_1.HDSystemSettingBrightness
  L1_1 = _UPVALUE2_.SetPopTipsInGameVisibility
  L2_1 = L0_1
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.SetPopButtonInGameVisibility
  L2_1 = L0_1
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.AddPauseGuideUINum
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2275-2282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSettingBrightnessHideHD]
GuideEvtLogic.OnSettingBrightnessHideHD = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnSettingBrightnessHideHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EPauseGuideUIKey
  L0_1 = L0_1.HDSystemSettingBrightness
  L1_1 = _UPVALUE2_.SetPopTipsInGameVisibility
  L2_1 = L0_1
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.SetPopButtonInGameVisibility
  L2_1 = L0_1
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ReducePauseGuideUINum
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2284-2287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDetailOpen]
GuideEvtLogic.OnItemDetailOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnItemDetailOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideItemDetailOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2289-2304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLootingClose]
GuideEvtLogic.OnLootingClose = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtCloseLootingBagUI
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetCurGuideId
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.GetGuideCfg
    L3_1 = L0_1
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L2_1 = L1_1.GuideStageId
      L3_1 = EGuideStage
      L3_1 = L3_1.lootingGuide
      if L2_1 ~= L3_1 then
        L2_1 = L1_1.GuideStageId
        L3_1 = EGuideStage
        L3_1 = L3_1.lootingDeadBody
        if L2_1 ~= L3_1 then
          goto lbl_33
        end
      end
      L2_1 = _UPVALUE2_.DoForceEndGuideStage
      L3_1 = L1_1.GuideStageId
      L2_1(L3_1)
    end
  end
  ::lbl_33::
end

-- Original source =?, lines 2307-2311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRewardOpen]
GuideEvtLogic.OnRewardOpen = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnRewardOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.AddPauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.InventoryReward
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_.EGuideEvent
  L0_1 = L0_1.evtOpenInventoryReward
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2313-2317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRewardClose]
GuideEvtLogic.OnRewardClose = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnRewardClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ReducePauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.InventoryReward
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_.EGuideEvent
  L0_1 = L0_1.evtCloseInventoryReward
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2319-2322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnOpenLevelUpUI]
GuideEvtLogic.OnOpenLevelUpUI = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnOpenLevelUpUI "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.AddPauseGuideUINum
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2324-2327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnReportMainPanelOpen]
GuideEvtLogic.OnReportMainPanelOpen = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnReportMainPanelOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.AddPauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.ReportMainPanel
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 2329-2332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnReportMainPanelClose]
GuideEvtLogic.OnReportMainPanelClose = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnReportMainPanelClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ReducePauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.ReportMainPanel
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 2334-2337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCloseLevelUpUI]
GuideEvtLogic.OnCloseLevelUpUI = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnCloseLevelUpUI"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ReducePauseGuideUINum
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2339-2342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnOpenPauseGuideUI]
GuideEvtLogic.OnOpenPauseGuideUI = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnOpenPauseGuideUI "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.AddPauseGuideUINum
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2344-2347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnClosePauseGuideUI]
GuideEvtLogic.OnClosePauseGuideUI = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnClosePauseGuideUI"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ReducePauseGuideUINum
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2349-2352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnShopItemReGenerated]
GuideEvtLogic.OnShopItemReGenerated = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnShopItemReGenerated"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtShopItemRefresh
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2354-2357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnArmedForceProcessBtnClicked]
GuideEvtLogic.OnArmedForceProcessBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnArmedForceProcessBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnArmedForceProcessBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2359-2362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnUIOpenFinished]
GuideEvtLogic.OnUIOpenFinished = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnUIOpenFinish"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtGuideUIOpenFinish
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2364-2380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTipsRecordInitFinished]
GuideEvtLogic.OnTipsRecordInitFinished = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnTipsRecordInitFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TipsRecordServer
  L1_1 = L0_1
  L0_1 = L0_1.GetBoolean
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.TipsRecordServer
  L2_1 = L2_1.keys
  L2_1 = L2_1.GuideSkipAllGuide
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.SkipAllGuide
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.GuideServer
  L0_1 = L0_1.ForceSkipGuide
  if L0_1 then
    L0_1 = _UPVALUE1_.Server
    L0_1 = L0_1.GuideServer
    L1_1 = L0_1
    L0_1 = L0_1.SkipNewPlayerGuide
    L0_1(L1_1)
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L0_1.waitPlayGuide = nil
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.SkipAllGuide
    L0_1(L1_1)
    L0_1 = _UPVALUE1_.Server
    L0_1 = L0_1.TipsRecordServer
    L1_1 = L0_1
    L0_1 = L0_1.SetBoolean
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.TipsRecordServer
    L2_1 = L2_1.keys
    L2_1 = L2_1.GuideSkipAllGuide
    L3_1 = true
    L0_1(L1_1, L2_1, L3_1)
  end
  L0_1 = _UPVALUE2_.DumpFinishedGuideStage
  L0_1()
  L0_1 = _UPVALUE2_.UpdateGuideInGameData
  L0_1()
end

-- Original source =?, lines 2382-2395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnServerSkipAllGuide]
GuideEvtLogic.OnServerSkipAllGuide = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnServerSkipAllGuide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.IsInEditor
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.StopAllGuide
    L2_1 = true
    L0_1(L1_1, L2_1)
    L0_1 = _UPVALUE1_.Server
    L0_1 = L0_1.GuideServer
    L1_1 = L0_1
    L0_1 = L0_1.SkipNewPlayerGuide
    L0_1(L1_1)
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L0_1.waitPlayGuide = nil
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.SkipAllGuide
    L0_1(L1_1)
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L1_1 = L0_1
    L0_1 = L0_1.ClearCurShowUIState
    L0_1(L1_1)
    L0_1 = _UPVALUE1_.Server
    L0_1 = L0_1.TipsRecordServer
    L1_1 = L0_1
    L0_1 = L0_1.SetBoolean
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.TipsRecordServer
    L2_1 = L2_1.keys
    L2_1 = L2_1.GuideSkipAllGuide
    L3_1 = true
    L0_1(L1_1, L2_1, L3_1)
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.StopLoadingViewControl
    L2_1 = "GuideEvtLogic._OnServerSkipAllGuide"
    L0_1(L1_1, L2_1)
  else
    L0_1 = _ENV
    L1_1 = "_OnServerSkipAllGuide NOT EDITOR!!!"
    L0_1(L1_1)
  end
end

-- Original source =?, lines 2397-2400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnServerStopAllGuide]
GuideEvtLogic.OnServerStopAllGuide__L2397_2400 = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnServerStopAllGuide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.StopAllGuide
  L2_1 = true
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 2402-2405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_SetInputStateAllPlatform]
GuideEvtLogic.SetInputStateAllPlatform = function()
  local L0_1, L1_1
  L0_1 = SetInputStateAllPlatform
  L0_1()
end

-- Original source =?, lines 2407-2410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxUnlockAnimFInished]
GuideEvtLogic.OnSandBoxUnlockAnimFInished = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxUnlockAnimFInished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_._TryStartSandBoxGuide
  L0_1()
end

-- Original source =?, lines 2412-2415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxMapShow]
GuideEvtLogic.OnSandBoxMapShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxMapShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSandBoxOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2417-2421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxMapShowBegin]
GuideEvtLogic.OnSandBoxMapShowBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxMapShowBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSandBoxOpenBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._TryStartSandBoxGuide
  L0_1()
end

-- Original source =?, lines 2423-2469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_TryStartSandBoxGuide]
GuideEvtLogic.TryStartSandBoxGuide = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = {}
  L1_1 = Server
  L1_1 = L1_1.GuideServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMatchCount
  L3_1 = MatchGameRule
  L3_1 = L3_1.SOLGameRule
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 == 1 then
    L1_1 = Module
    L1_1 = L1_1.SandBoxMap
    L2_1 = L1_1
    L1_1 = L1_1.GetSandBoxMapUtil
    L1_1 = L1_1(L2_1)
    
    function L2_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2, L5_2, L6_2
      L2_2 = Server
      L2_2 = L2_2.GameModeServer
      L3_2 = L2_2
      L2_2 = L2_2.GetWorldEntranceInfoByMapID
      L4_2 = A0_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L3_2 = _UPVALUE1_.IsTargetPointLocked
        L4_2 = L2_2
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L4_2 = Module
          L4_2 = L4_2.SandBoxMap
          L5_2 = L4_2
          L4_2 = L4_2.PlayGuideAnim
          L6_2 = A1_2
          L4_2(L5_2, L6_2)
          L4_2 = true
          return L4_2
        end
      end
      L3_2 = false
      return L3_2
    end
    
    L3_1 = 1
    L4_1 = 1
    L5_1 = 1
    for L6_1 = L3_1, L4_1, L5_1 do
      L7_1 = L2_1
      L8_1 = 2201
      L9_1 = 2
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 then
        goto lbl_45
      end
      L7_1 = L2_1
      L8_1 = 1901
      L9_1 = 1
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 then
        goto lbl_45
      end
      L7_1 = L2_1
      L8_1 = 8101
      L9_1 = 5
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 then
        goto lbl_45
      end
      L7_1 = L2_1
      L8_1 = 3902
      L9_1 = 3
      L7_1 = L7_1(L8_1, L9_1)
      if L7_1 then
        goto lbl_45
      end
    end
  end
  ::lbl_45::
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.IsWarehouseOpened
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = Module
    L1_1 = L1_1.Guide
    L2_1 = L1_1
    L1_1 = L1_1.OpenGuideHDWeakClickUI
    L3_1 = 148
    L1_1(L2_1, L3_1)
  else
    L1_1 = Module
    L1_1 = L1_1.Guide
    L2_1 = L1_1
    L1_1 = L1_1.CloseGuideHDWeakClickUI
    L3_1 = 148
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE1_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 2471-2474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxMapHideBegin]
GuideEvtLogic.OnSandBoxMapHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxMapHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSandBoxHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2476-2485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnArmedForceMainShow]
GuideEvtLogic.OnArmedForceMainShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnArmedForceMainShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtArmedForceOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2487-2490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSelectionEquipShow]
GuideEvtLogic.OnSelectionEquipShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSelectionEquipShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSelectionEquipOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2492-2526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSafeHouseHUDOpenFinished]
GuideEvtLogic.OnSafeHouseHUDOpenFinished = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnSafeHouseHUDOpenFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSafeHouseHUDOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.OnGuideOpenSafehouse
  L1_1 = "_OnSafeHouseHUDOpenFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE3_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE4_.IsWarehouseOpened
    L0_1 = L0_1()
    if not L0_1 then
      L0_1 = _UPVALUE3_.Module
      L0_1 = L0_1.Guide
      L1_1 = L0_1
      L0_1 = L0_1.OpenGuideHDWeakClickUI
      L2_1 = 148
      L0_1(L1_1, L2_1)
    end
    
    function L0_1()
      local L0_2, L1_2, L2_2, L3_2
      L0_2 = _UPVALUE0_.Facade
      L0_2 = L0_2.GameFlowManager
      L1_2 = L0_2
      L0_2 = L0_2.CheckMainFlowSOL
      L2_2 = _UPVALUE0_.Facade
      L2_2 = L2_2.GameFlowManager
      L3_2 = L2_2
      L2_2 = L2_2.GetCurrentGameFlow
      L2_2, L3_2 = L2_2(L3_2)
      L0_2 = L0_2(L1_2, L2_2, L3_2)
      if not L0_2 then
        return
      end
      L0_2 = _UPVALUE1_.IsInSubStage3dSafehouse
      L0_2 = L0_2()
      if not L0_2 then
        L0_2 = _UPVALUE1_.IsInSubStageRange
        L0_2 = L0_2()
        if not L0_2 then
          goto lbl_24
        end
      end
      L0_2 = _UPVALUE2_
      L1_2 = "_OnSafeHouseHUDOpenFinished delay, sub stage invalid"
      L0_2(L1_2)
      do return end
      ::lbl_24::
      L0_2 = _UPVALUE1_.IsWarehouseOpened
      L0_2 = L0_2()
      if not L0_2 then
        L0_2 = _UPVALUE0_.Module
        L0_2 = L0_2.Guide
        L1_2 = L0_2
        L0_2 = L0_2.OpenGuideHDWeakClickUI
        L2_2 = 148
        L0_2(L1_2, L2_2)
      end
    end
    
    L1_1 = _UPVALUE3_.Timer
    L1_1 = L1_1.DelayCall
    L2_1 = 1
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 2528-2531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnIrisWorldEntryOnHideBegin]
GuideEvtLogic.OnIrisWorldEntryOnHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnIrisWorldEntryOnHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Config
  L0_1 = L0_1.EGuideEvent
  L0_1 = L0_1.evtIrisWorldEntryOnHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2533-2536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSafeHouseHUDOpenStart]
GuideEvtLogic.OnSafeHouseHUDOpenStart = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSafeHouseHUDOpenStart"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSafeHouseHUDOpenStart
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2538-2541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPrepareBtnClicked]
GuideEvtLogic.OnPrepareBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnPrepareBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtNewPlayerGuidePrepare
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2543-2546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWarehouseExpansionShow]
GuideEvtLogic.OnWarehouseExpansionShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWarehouseExpansionShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideWarehouseExpansionOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2548-2551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnevtSyncMainShow]
GuideEvtLogic.OnevtSyncMainShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnevtSyncMainShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSyncMainOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2553-2556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnevtSyncMainShowStart]
GuideEvtLogic.OnevtSyncMainShowStart = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnevtSyncMainShowStart"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSyncMainOpenStart
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2558-2575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAuctionShow]
GuideEvtLogic.OnAuctionShow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnAuctionShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAuctionOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE2_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE3_.IsAuctionUnlockBuy
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
      L2_1 = _UPVALUE1_.EGuideStage
      L2_1 = L2_1.auctionUnlockBuy
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = _UPVALUE2_.table
        L1_1 = L1_1.insert
        L2_1 = L0_1
        L3_1 = _UPVALUE1_.TableGuideStageConfig
        L4_1 = _UPVALUE1_.EGuideStage
        L4_1 = L4_1.auctionUnlockBuy
        L3_1 = L3_1[L4_1]
        L1_1(L2_1, L3_1)
    end
    else
      L1_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
      L2_1 = _UPVALUE1_.EGuideStage
      L2_1 = L2_1.auctionLockBuy
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = _UPVALUE2_.table
        L1_1 = L1_1.insert
        L2_1 = L0_1
        L3_1 = _UPVALUE1_.TableGuideStageConfig
        L4_1 = _UPVALUE1_.EGuideStage
        L4_1 = L4_1.auctionLockBuy
        L3_1 = L3_1[L4_1]
        L1_1(L2_1, L3_1)
      else
      end
    end
  end
  L1_1 = _UPVALUE3_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 2579-2582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSlotViewClicked]
GuideEvtLogic.OnSlotViewClicked = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "_OnSlotViewClicked"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.EGuideEvent
  L2_1 = L2_1.evtGuideSlotViewClicked
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2584-2587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDoubleClick]
GuideEvtLogic.OnItemDoubleClick = function()
  local L0_1, L1_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtGuideItemDoubleClick
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2589-2594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDragStart]
GuideEvtLogic.OnItemDragStart = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "_OnItemDragStart"
  L5_1 = A0_1.item
  L6_1 = A0_1.item
  L6_1 = L6_1.id
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.GetMainTypeById
  L4_1 = A0_1.item
  L4_1 = L4_1.id
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_.EGuideEvent
  L4_1 = L4_1.evtGuideItemDragStart
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 2596-2599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDragCancelled]
GuideEvtLogic.OnItemDragCancelled = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnItemDragCancelled"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideItemDragCancelled
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2601-2604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDrop]
GuideEvtLogic.OnItemDrop = function()
  local L0_1, L1_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtGuideItemDragCancelled
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2606-2615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWarehouseMainShow]
GuideEvtLogic.OnWarehouseMainShow = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnWarehouseMainShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideWareHouseMainOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE2_.Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.CloseGuideHDWeakClickUI
    L2_1 = 148
    L0_1(L1_1, L2_1)
  end
  L0_1 = _UPVALUE3_._TryStartWarehouseGuide
  L1_1 = "_OnWarehouseMainShow"
  L0_1(L1_1)
end

-- Original source =?, lines 2617-2620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWareHouseMainHideBegin]
GuideEvtLogic.OnWareHouseMainHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWareHouseMainHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtWareHouseMainHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2622-2625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRepairWindowRepairBtnClick]
GuideEvtLogic.OnRepairWindowRepairBtnClick = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "_OnItemRepairPanelRepairBtnClicked"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtRepairWindowRepairBtnClick
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 2627-2630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRepairWindowRepairFailedByNoEnoughCurrency]
GuideEvtLogic.OnRepairWindowRepairFailedByNoEnoughCurrency = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRepairWindowRepairFailedByNoEnoughCurrency"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtRepairWindowRepairFailedByNoEnoughCurrency
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2632-2635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRepairWindowShowBegin]
GuideEvtLogic.OnRepairWindowShowBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRepairWindowShowBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtRepairWindowShowBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2637-2640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRepairWindowHideBegin]
GuideEvtLogic.OnRepairWindowHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRepairWindowHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtRepairWindowHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2642-2645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWareHouseWithTabExtArrangeBtnPressed]
GuideEvtLogic.OnWareHouseWithTabExtArrangeBtnPressed = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWareHouseWithTabExtArrangeBtnPressed"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtWareHouseWithTabExtArrangeBtnPressed
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2648-2664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCollectionMainPanelTabIndexChanged]
GuideEvtLogic.OnCollectionMainPanelTabIndexChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = _ENV
  L3_1 = "_OnCollectionMainPanelTabIndexChanged"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Collection
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetTabInfo
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1[A0_1]
  L3_1 = L3_1.mainTabId
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Collection
  L4_1 = L4_1.Config
  L4_1 = L4_1.CollectionTabId2Info
  L5_1 = L4_1[L3_1]
  L6_1 = {}
  L7_1 = L5_1.uiNavID
  L8_1 = _UPVALUE1_.UIName2ID
  L8_1 = L8_1.CollectionMandelBrickPagePanel
  if L7_1 == L8_1 then
    L7_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L8_1 = L6_1
    L9_1 = _UPVALUE3_.EGuideStage
    L9_1 = L9_1.mandelBrick
    L7_1(L8_1, L9_1)
  end
  L7_1 = _UPVALUE2_.TryStartGuideStage
  L8_1 = L6_1
  L7_1(L8_1)
end

-- Original source =?, lines 2666-2686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCollectionMainPanelTertiaryTabIndexChanged]
GuideEvtLogic.OnCollectionMainPanelTertiaryTabIndexChanged = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = _ENV
  L4_1 = "_OnCollectionMainPanelTertiaryTabIndexChanged"
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Collection
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.GetTabInfo
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1[A0_1]
  L4_1 = L4_1.mainTabId
  L5_1 = _UPVALUE1_.Module
  L5_1 = L5_1.Collection
  L5_1 = L5_1.Config
  L5_1 = L5_1.CollectionTabId2Info
  L6_1 = L5_1[L4_1]
  L7_1 = {}
  L8_1 = L6_1.uiNavID
  L9_1 = _UPVALUE1_.UIName2ID
  L9_1 = L9_1.CollectionsPageContainer
  if L8_1 == L9_1 then
    L8_1 = L6_1.tertiaryUiNavIDs
    if L8_1 then
      L8_1 = L6_1.tertiaryUiNavIDs
      L8_1 = L8_1[A1_1]
      L9_1 = _UPVALUE1_.UIName2ID
      L9_1 = L9_1.CollectionMysticalSkinWorkshopPagePanel
      if L8_1 == L9_1 then
        L9_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
        L10_1 = L7_1
        L11_1 = _UPVALUE3_.EGuideStage
        L11_1 = L11_1.mysticalWorkshop
        L9_1(L10_1, L11_1)
      else
        L9_1 = _UPVALUE1_.UIName2ID
        L9_1 = L9_1.CollectionMysticalPendantWorkshopPagePanel
        if L8_1 == L9_1 then
          L9_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
          L10_1 = L7_1
          L11_1 = _UPVALUE3_.EGuideStage
          L11_1 = L11_1.mysticalWorkShopHanging
          L9_1(L10_1, L11_1)
        end
      end
    end
  end
  L8_1 = _UPVALUE2_.TryStartGuideStage
  L9_1 = L7_1
  L8_1(L9_1)
end

-- Original source =?, lines 2688-2694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCollectionHangingPageItemClicked]
GuideEvtLogic.OnCollectionHangingPageItemClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "_OnCollectionHangingPageItemClicked"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = {}
  L2_1 = _UPVALUE1_.TryInsertIfMeetGuideStageStartCondition
  L3_1 = L1_1
  L4_1 = _UPVALUE2_.EGuideStage
  L4_1 = L4_1.mysticalHanging
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.TryStartGuideStage
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 2696-2708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPreDoSwitchModeOperation]
GuideEvtLogic.OnPreDoSwitchModeOperation = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "_OnPreDoSwitchModeOperation"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.EGuideEvent
  L2_1 = L2_1.evtOnPreDoSwitchModeOperation
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.Guide
  L3_1 = L2_1
  L2_1 = L2_1.StopAllGuide
  L4_1 = true
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2709-2730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnInvitePopViewOnShowBegin]
GuideEvtLogic.OnInvitePopViewOnShowBegin = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnInvitePopViewOnShowBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.OnGuideMsg
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.InvitePopView
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.StopAllGuide
  L2_1 = true
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 2732-2738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnActivityMandelDrawOnlyOnShowBegin]
GuideEvtLogic.OnActivityMandelDrawOnlyOnShowBegin = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnActivityMandelDrawOnlyOnShowBegin"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.TryInsertIfMeetGuideStageStartCondition
  L2_1 = L0_1
  L3_1 = _UPVALUE2_.EGuideStage
  L3_1 = L3_1.turingBrickIntro
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 2740-2743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemRepaireSuccess]
GuideEvtLogic.OnItemRepaireSuccess = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "_OnItemRepaireSuccess"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtItemRepaireSuccess
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 2745-2775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_TryStartWarehouseGuide]
GuideEvtLogic.TryStartWarehouseGuide = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = {}
  L3_1 = IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
    L4_1 = _UPVALUE2_.EGuideStage
    L4_1 = L4_1.firstOpenInventory
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE2_.TableGuideStageConfig
      L6_1 = _UPVALUE2_.EGuideStage
      L6_1 = L6_1.firstOpenInventory
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L4_1 = L3_1
  L3_1 = L3_1.GetMainWarehousePercent
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE3_
  L5_1 = "_TryStartWarehouseGuide, mainWarehousePercent: "
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
  if 0.9 < L3_1 then
    L4_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
    L5_1 = _UPVALUE2_.EGuideStage
    L5_1 = L5_1.solQuickSort
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = table
      L4_1 = L4_1.insert
      L5_1 = L2_1
      L6_1 = _UPVALUE2_.TableGuideStageConfig
      L7_1 = _UPVALUE2_.EGuideStage
      L7_1 = L7_1.solQuickSort
      L6_1 = L6_1[L7_1]
      L4_1(L5_1, L6_1)
    else
      L4_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
      L5_1 = _UPVALUE2_.EGuideStage
      L5_1 = L5_1.solWarehouseFull
      L4_1 = L4_1(L5_1)
      if L4_1 then
        if A0_1 == "_OnGuideEnd" then
          L4_1 = A1_1.endGuideStageId
          L5_1 = _UPVALUE2_.EGuideStage
          L5_1 = L5_1.solQuickSort
          if L4_1 == L5_1 then
            L4_1 = _UPVALUE3_
            L5_1 = "wait next time full"
            L4_1(L5_1)
        end
        else
          L4_1 = table
          L4_1 = L4_1.insert
          L5_1 = L2_1
          L6_1 = _UPVALUE2_.TableGuideStageConfig
          L7_1 = _UPVALUE2_.EGuideStage
          L7_1 = L7_1.solWarehouseFull
          L6_1 = L6_1[L7_1]
          L4_1(L5_1, L6_1)
        end
      end
    end
  end
  L4_1 = _UPVALUE1_.CheckMeetGuideStageStartCondition
  L5_1 = _UPVALUE2_.EGuideStage
  L5_1 = L5_1.solDoorKey
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = _UPVALUE4_.IsWarehouseContainDoorKey
    L4_1 = L4_1()
    if L4_1 then
      L4_1 = table
      L4_1 = L4_1.insert
      L5_1 = L2_1
      L6_1 = _UPVALUE2_.TableGuideStageConfig
      L7_1 = _UPVALUE2_.EGuideStage
      L7_1 = L7_1.solDoorKey
      L6_1 = L6_1[L7_1]
      L4_1(L5_1, L6_1)
    end
  end
  L4_1 = _UPVALUE1_.TryStartGuideStage
  L5_1 = L2_1
  L4_1(L5_1)
end

-- Original source =?, lines 2778-2825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_TryStartArmedForceMainGuide]
GuideEvtLogic.TryStartArmedForceMainGuide = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = {}
  L3_1 = IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = Module
    L3_1 = L3_1.ArmedForce
    L4_1 = L3_1
    L3_1 = L3_1.GetEquipWeaponCount
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE1_
    L5_1 = "GuideEvtLogic._TryStartArmedForceMainGuide, gunCount: "
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    if 0 < L3_1 then
      L4_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
      L5_1 = L2_1
      L6_1 = _UPVALUE3_.EGuideStage
      L6_1 = L6_1.armedForceBulletOpen
      L4_1(L5_1, L6_1)
    end
    L4_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L5_1 = L2_1
    L6_1 = _UPVALUE3_.EGuideStage
    L6_1 = L6_1.armedForceMedicineOpen
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L5_1 = _UPVALUE3_.EGuideStage
    L5_1 = L5_1.armedForceTwoGun
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = _UPVALUE4_.CheckHaveTwoWeapon
      L4_1 = L4_1()
      if L4_1 then
        L4_1 = table
        L4_1 = L4_1.insert
        L5_1 = L2_1
        L6_1 = _UPVALUE3_.TableGuideStageConfig
        L7_1 = _UPVALUE3_.EGuideStage
        L7_1 = L7_1.armedForceTwoGun
        L6_1 = L6_1[L7_1]
        L4_1(L5_1, L6_1)
      end
    end
    L4_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L5_1 = _UPVALUE3_.EGuideStage
    L5_1 = L5_1.solArmedForceArmorLowDurability
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = _UPVALUE4_.NeedLowAmorDurabilityGuide
      L5_1 = _UPVALUE3_.guideArmedForceArmorDurabilityPercent
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L4_1 = table
        L4_1 = L4_1.insert
        L5_1 = L2_1
        L6_1 = _UPVALUE3_.TableGuideStageConfig
        L7_1 = _UPVALUE3_.EGuideStage
        L7_1 = L7_1.solArmedForceArmorLowDurability
        L6_1 = L6_1[L7_1]
        L4_1(L5_1, L6_1)
      end
    end
  end
  L3_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
  L4_1 = _UPVALUE3_.EGuideStage
  L4_1 = L4_1.solSupplyVoucher
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE4_.CanStartSolSupplyVoucherGuide
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE3_.TableGuideStageConfig
      L6_1 = _UPVALUE3_.EGuideStage
      L6_1 = L6_1.solSupplyVoucher
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = Server
  L3_1 = L3_1.ArmedForceServer
  L4_1 = L3_1
  L3_1 = L3_1.CheckIsRentalStatus
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L4_1 = L2_1
    L5_1 = _UPVALUE3_.EGuideStage
    L5_1 = L5_1.armedForceAuctionUnlock
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
  L4_1 = _UPVALUE3_.EGuideStage
  L4_1 = L4_1.solArmedForceArmorLowMaxDurability
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE4_.NeedAmorLowMaxPriorityGuide
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE3_.TableGuideStageConfig
      L6_1 = _UPVALUE3_.EGuideStage
      L6_1 = L6_1.solArmedForceArmorLowMaxDurability
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE2_.HandleStructTutorialStart
  L4_1 = L2_1
  L5_1 = _UPVALUE3_.EGuideStructTutorialStage
  L5_1 = L5_1.AssemblyView
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.TryStartGuideStage
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 2827-2840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnInventorySorted]
GuideEvtLogic.OnInventorySorted = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnInventorySorted"
  L0_1(L1_1)
end

-- Original source =?, lines 2842-2869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnInventoryItemMove]
GuideEvtLogic.OnInventoryItemMove = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  if A0_1 then
    L1_1 = A0_1.item
    if L1_1 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  L1_1 = A0_1.OldLoc
  L2_1 = A0_1.NewLoc
  if L1_1 and L2_1 then
    L3_1 = L2_1.ItemSlot
    if L3_1 then
      L3_1 = L2_1.ItemSlot
      L3_1 = L3_1.SlotType
      if L3_1 then
        L3_1 = L1_1.ItemSlot
        L3_1 = L3_1.SlotType
        if L3_1 then
          goto lbl_25
        end
      end
    end
  end
  do return end
  ::lbl_25::
  L3_1 = L2_1.ItemSlot
  L4_1 = L3_1
  L3_1 = L3_1.GetSlotGroup
  L3_1 = L3_1(L4_1)
  L4_1 = L1_1.ItemSlot
  L5_1 = L4_1
  L4_1 = L4_1.GetSlotGroup
  L4_1 = L4_1(L5_1)
  L5_1 = ESlotGroup
  L5_1 = L5_1.Player
  if L3_1 == L5_1 then
    L5_1 = ESlotGroup
    L5_1 = L5_1.Player
    if L4_1 == L5_1 then
      L5_1 = L1_1.ItemSlot
      L5_1 = L5_1.SlotType
      L6_1 = ESlotType
      L6_1 = L6_1.BreastPlate
      if L5_1 == L6_1 then
        L5_1 = _UPVALUE1_.EGuideEvent
        L5_1 = L5_1.evtUnquipBreastPlate
        L6_1 = L5_1
        L5_1 = L5_1.Invoke
        L5_1(L6_1)
      else
        L5_1 = L1_1.ItemSlot
        L5_1 = L5_1.SlotType
        L6_1 = ESlotType
        L6_1 = L6_1.Helmet
        if L5_1 == L6_1 then
          L5_1 = _UPVALUE1_.EGuideEvent
          L5_1 = L5_1.evtUnEquipHelmet
          L6_1 = L5_1
          L5_1 = L5_1.Invoke
          L5_1(L6_1)
        end
      end
    end
  end
end

-- Original source =?, lines 2871-2874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSyncWarehouseBtnClicked]
GuideEvtLogic.OnSyncWarehouseBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSyncWarehouseBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideSyncWarehouseBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2876-2895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestChapterShow]
GuideEvtLogic.OnQuestChapterShow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnQuestChapterShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideQuestChapterLoadFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE2_.Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.CloseGuideHDWeakClickUI
    L2_1 = 149
    L0_1(L1_1, L2_1)
    L0_1 = {}
    L1_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
    L2_1 = _UPVALUE1_.EGuideStage
    L2_1 = L2_1.firstOpenQuest
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _UPVALUE2_.table
      L1_1 = L1_1.insert
      L2_1 = L0_1
      L3_1 = _UPVALUE1_.TableGuideStageConfig
      L4_1 = _UPVALUE1_.EGuideStage
      L4_1 = L4_1.firstOpenQuest
      L3_1 = L3_1[L4_1]
      L1_1(L2_1, L3_1)
    end
    L1_1 = _UPVALUE3_.TryStartGuideStage
    L2_1 = L0_1
    L1_1(L2_1)
  else
  end
end

-- Original source =?, lines 2897-2900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSyncQuestBtnClicked]
GuideEvtLogic.OnSyncQuestBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSyncQuestBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideSyncQuestBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2902-2905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestChapterBtnClicked]
GuideEvtLogic.OnQuestChapterBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnQuestChapterBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideQuestChapterBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2907-2910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestItemShow]
GuideEvtLogic.OnQuestItemShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnQuestItemShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideQuestItemLoadFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2912-2915.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestDetailBtnClicked]
GuideEvtLogic.OnQuestDetailBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnQuestDetailBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideQuestDetailBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2917-2920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestDetailShow]
GuideEvtLogic.OnQuestDetailShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnQuestDetailShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideQuestDetailLoadFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2922-2925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestStateChange]
GuideEvtLogic.OnQuestStateChange = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnQuestStateChange"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideQuestStateChange
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2927-2930.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnArmedForceSureBtnClicked]
GuideEvtLogic.OnArmedForceSureBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnArmedForceSureBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideArmedForceSureBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2932-2947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWareHouseTransferEnd]
GuideEvtLogic.OnWareHouseTransferEnd = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "_OnWareHouseTransferEnd"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtGuideWareHouseTransferEnd
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtContinueClicked
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 2949-2952.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnArmedForceWarehouseBtnClicked]
GuideEvtLogic.OnArmedForceWarehouseBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnArmedForceWarehouseBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideArmedForceWarehouseBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2954-2957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSyncShopBtnClicked]
GuideEvtLogic.OnSyncShopBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSyncShopBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideSyncShopBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2959-2968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnShopChooseShow]
GuideEvtLogic.OnShopChooseShow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnShopChooseShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideShopChooseOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
  L2_1 = _UPVALUE1_.EGuideStage
  L2_1 = L2_1.firstOpenShop
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE3_.table
    L1_1 = L1_1.insert
    L2_1 = L0_1
    L3_1 = _UPVALUE1_.TableGuideStageConfig
    L4_1 = _UPVALUE1_.EGuideStage
    L4_1 = L4_1.firstOpenShop
    L3_1 = L3_1[L4_1]
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE2_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 2970-2973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnShopSpecMerchanBtnClicked]
GuideEvtLogic.OnShopSpecMerchanBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnShopSpecMerchanBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideShopSpecMerchanBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2975-2978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnShopMainShow]
GuideEvtLogic.OnShopMainShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnShopMainShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideShopMainOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2980-2983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGoSolBtnClicked]
GuideEvtLogic.OnGoSolBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnGoSolBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideGoSolBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2985-2988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnReadySolBtnClicked]
GuideEvtLogic.OnReadySolBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnReadySolBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGuideGoSolBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2990-3001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAuctionSellOpen]
GuideEvtLogic.OnAuctionSellOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAuctionSellOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAuctionSellOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.DFHD_LUA
  if L0_1 == 1 then
  else
  end
end

-- Original source =?, lines 3003-3006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAuctionSellHide]
GuideEvtLogic.OnAuctionSellHide = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAuctionSellHide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAuctionSellHide
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3008-3013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnShopItemSelected]
GuideEvtLogic.OnShopItemSelected = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "_OnShopItemSelected"
  L1_1(L2_1)
  if A0_1 then
    L1_1 = _UPVALUE1_.EGuideEvent
    L1_1 = L1_1.evtGuideShopItemSelect
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
end

-- Original source =?, lines 3015-3018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDetailSliderBtnClicked]
GuideEvtLogic.OnItemDetailSliderBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnItemDetailSliderBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtItemDetailSliderBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3020-3023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDetailPanelIsFoldChange]
GuideEvtLogic.OnItemDetailPanelIsFoldChange = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnItemDetailPanelIsFoldChange"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtItemDetailPanelIsFoldChange
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3026-3034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEvacuateTrophyShow]
GuideEvtLogic.OnEvacuateTrophyShow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnEvacuateTrophyShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtEvacuateTrophyViewLoadFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
  L2_1 = _UPVALUE1_.EGuideStage
  L2_1 = L2_1.solMarkEarnings
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE3_.table
    L1_1 = L1_1.insert
    L2_1 = L0_1
    L3_1 = _UPVALUE1_.TableGuideStageConfig
    L4_1 = _UPVALUE1_.EGuideStage
    L4_1 = L4_1.solMarkEarnings
    L3_1 = L3_1[L4_1]
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE2_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 3038-3041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEvacuateWinViewShow]
GuideEvtLogic.OnEvacuateWinViewShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnEvacuateWinViewShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnEvacuateWinViewOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3044-3077.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEvacuationResultInfoOnShowBegin]
GuideEvtLogic.OnEvacuationResultInfoOnShowBegin = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = _ENV
  L1_1 = "_OnEvacuationResultInfoOnShowBegin"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.SettlementServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSettlementMatchInfo
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.SettlementServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSOLData
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.EndGameInfo
    L3_1 = L3_1(L4_1)
  end
  if not L1_1 or not L3_1 then
    L4_1 = _UPVALUE2_
    L5_1 = "_OnEvacuationResultInfoOnShowBegin, settlementInfo or endGameInfo is nil"
    L4_1(L5_1)
    return
  end
  L4_1 = _UPVALUE1_.IsHD
  L4_1 = L4_1()
  if L4_1 then
    L4_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
    L5_1 = _UPVALUE4_.EGuideStage
    L5_1 = L5_1.solSettlementVideoHD
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = _UPVALUE1_.Server
      L4_1 = L4_1.SettlementServer
      L5_1 = L4_1
      L4_1 = L4_1.GetCachedSOLData
      L4_1 = L4_1(L5_1)
      L5_1 = _UPVALUE5_.CanStartSolSettlementGuide
      L6_1 = L4_1
      L5_1 = L5_1(L6_1)
      if L5_1 then
        L5_1 = _UPVALUE1_.table
        L5_1 = L5_1.insert
        L6_1 = L0_1
        L7_1 = _UPVALUE4_.TableGuideStageConfig
        L8_1 = _UPVALUE4_.EGuideStage
        L8_1 = L8_1.solSettlementVideoHD
        L7_1 = L7_1[L8_1]
        L5_1(L6_1, L7_1)
      else
      end
    end
  end
  L4_1 = _UPVALUE3_.HandleStructTutorialStart
  L5_1 = L0_1
  L6_1 = _UPVALUE4_.EGuideStructTutorialStage
  L6_1 = L6_1.SettlementView
  L7_1 = {}
  L7_1.endGameInfo = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE3_.TryStartGuideStage
  L5_1 = L0_1
  L4_1(L5_1)
end

-- Original source =?, lines 3081-3091.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLootBtnShow]
GuideEvtLogic.OnLootBtnShow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnLootBtnShow"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TipsRecordServer
  L2_1 = L1_1
  L1_1 = L1_1.GetBoolean
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.TipsRecordServer
  L3_1 = L3_1.keys
  L3_1 = L3_1.GuideLootBtnClickedInGame
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L1_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L2_1 = _UPVALUE3_.EGuideStage
    L2_1 = L2_1.lootBtnGuide
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _UPVALUE1_.table
      L1_1 = L1_1.insert
      L2_1 = L0_1
      L3_1 = _UPVALUE3_.TableGuideStageConfig
      L4_1 = _UPVALUE3_.EGuideStage
      L4_1 = L4_1.lootBtnGuide
      L3_1 = L3_1[L4_1]
      L1_1(L2_1, L3_1)
    end
  end
  L1_1 = _UPVALUE2_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 3160-3171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPlayerKill]
GuideEvtLogic.OnPlayerKill = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "_OnPlayerKill"
  L3_1 = A0_1.TakerIsPlayer
  L4_1 = A0_1.TakerIsAILAB
  L5_1 = A0_1.TakerIsRobotAI
  L6_1 = A0_1.TakerIsAIBOSS
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L1_1 = {}
  L2_1 = A0_1.TakerIsPlayer
  if not L2_1 then
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.GuideServer
    L2_1 = L2_1.mapGuideStageId2StructTutorialId
    L3_1 = _UPVALUE2_.EGuideStage
    L3_1 = L3_1.tSolLootDeadBodyTips
    L2_1 = L2_1[L3_1]
    if L2_1 then
      L3_1 = _UPVALUE1_.table
      L3_1 = L3_1.insert
      L4_1 = L1_1
      L5_1 = _UPVALUE2_.TableGuideStageConfig
      L6_1 = _UPVALUE2_.EGuideStage
      L6_1 = L6_1.tSolLootDeadBodyTips
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L2_1 = _UPVALUE3_.TryStartGuideStage
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 3231-3264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemUseInGame]
GuideEvtLogic.OnItemUseInGame = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnItemUseInGame"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.table
  L1_1 = L1_1.contains
  L2_1 = _UPVALUE2_.MedOperationItems
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtUseMedOperationSetItems
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.table
  L1_1 = L1_1.contains
  L2_1 = _UPVALUE2_.RouletteAddHpMedList
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtUseItemAddHp
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.table
    L1_1 = L1_1.contains
    L2_1 = _UPVALUE2_.RouletteAddDEFMedList
    L3_1 = A0_1
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = _UPVALUE2_.EGuideEvent
      L1_1 = L1_1.evtUseItemAddArmor
      L2_1 = L1_1
      L1_1 = L1_1.Invoke
      L1_1(L2_1)
    end
  else
    L1_1 = _UPVALUE1_.table
    L1_1 = L1_1.contains
    L2_1 = _UPVALUE2_.OnlyAmorRepairItemIds
    L3_1 = A0_1
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = _UPVALUE2_.EGuideEvent
      L1_1 = L1_1.evtUseItemAddArmor
      L2_1 = L1_1
      L1_1 = L1_1.Invoke
      L1_1(L2_1)
    end
    L1_1 = _UPVALUE1_.table
    L1_1 = L1_1.contains
    L2_1 = _UPVALUE2_.OnlyHelmetAmorRepairItemIds
    L3_1 = A0_1
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = _UPVALUE2_.EGuideEvent
      L1_1 = L1_1.evtUseItemAddArmor
      L2_1 = L1_1
      L1_1 = L1_1.Invoke
      L1_1(L2_1)
    end
  end
  L1_1 = _UPVALUE1_.table
  L1_1 = L1_1.contains
  L2_1 = _UPVALUE2_.RouletteLegAddHpMedList
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtUseItemCureHurtLeg
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.table
  L1_1 = L1_1.contains
  L2_1 = _UPVALUE2_.RouletteHandAddHpMedList
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtUseItemCureHurtArm
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.table
  L1_1 = L1_1.contains
  L2_1 = _UPVALUE2_.RouletteHeadAddHpMedList
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtUseItemCureHurtHead
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.table
  L1_1 = L1_1.contains
  L2_1 = _UPVALUE2_.RouletteChestAddHpMedList
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtUseItemCureHurtChest
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
end

-- Original source =?, lines 3266-3269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLootEachDone]
GuideEvtLogic.OnLootEachDone = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnLootEachDone"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtLootSearchDone
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3304-3313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCombatStateUpdate]
GuideEvtLogic.OnCombatStateUpdate = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnCombatStateUpdate"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1.bInCombat = A0_1
  if A0_1 then
    L1_1 = _UPVALUE2_._InCombatState
    L1_1()
  else
    L1_1 = _UPVALUE2_._OutCombatState
    L1_1()
  end
end

-- Original source =?, lines 3315-3326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_InCombatState]
GuideEvtLogic.InCombatState = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = IsGuiding
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.Guide
    L0_1 = L0_1.Field
    L2_1 = L0_1
    L1_1 = L0_1.GetCurGuideId
    L1_1 = L1_1(L2_1)
    L3_1 = L0_1
    L2_1 = L0_1.GetGuideCfg
    L4_1 = L1_1
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = CheckGuideNeedNotInCombat
    L4_1 = L2_1.GuideStageId
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = DoStopAllGuide
      L3_1()
    end
    L3_1 = TryStopGuideStep
    L4_1 = _UPVALUE2_.EStopStepCondition
    L4_1 = L4_1.InCombat
    L3_1(L4_1)
  end
end

-- Original source =?, lines 3328-3361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OutCombatState]
GuideEvtLogic.OutCombatState = function()
  local L0_1, L1_1, L2_1
  L0_1 = isvalid
  L1_1 = _UPVALUE1_.cacheHealthCom
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    return
  end
  L0_1 = {}
  L1_1 = _UPVALUE2_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 3363-3371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnNoExceptionSettlement]
GuideEvtLogic.OnNoExceptionSettlement = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnNoExceptionSettlement"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.SetWaitSettlementState
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.GetNextNewPlayerGuideStage
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_.GetCurNewPlayerGuideStageNotForce
    L0_1 = L0_1()
    L0_1 = #L0_1
    if L0_1 <= 0 then
      return
    end
  end
  L0_1 = _UPVALUE2_.OnGuideOpenSafehouse
  L0_1()
end

-- Original source =?, lines 3373-3381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSettlementUIOpenFinished]
GuideEvtLogic.OnSettlementUIOpenFinished = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSettlementUIOpenFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.SetWaitSettlementState
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.GetNextNewPlayerGuideStage
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_.GetCurNewPlayerGuideStageNotForce
    L0_1 = L0_1()
    L0_1 = #L0_1
    if L0_1 <= 0 then
      return
    end
  end
  L0_1 = _UPVALUE2_.OnGuideOpenSafehouse
  L0_1()
end

-- Original source =?, lines 3383-3393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSettlementSkillTutorialClicked]
GuideEvtLogic.OnSettlementSkillTutorialClicked = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnSettlementSkillTutorialClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnGuideMsg
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L2_1 = _UPVALUE2_.EGuideMsgSig
  L2_1 = L2_1.DeathDamageSkillAgainstGuideClicked
  L0_1(L1_1, L2_1)
  L0_1 = {}
  L1_1 = _UPVALUE3_.NeedSkillAgainstGuide
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE4_.GetFirstAvailableSkillAgainstEntry
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE4_.TryInsertIfMeetGuideStageStartCondition
      L2_1 = L0_1
      L3_1 = _UPVALUE1_.EGuideStage
      L3_1 = L3_1.solSkillAgainstPopWindow
      L1_1(L2_1, L3_1)
    end
  end
  L1_1 = _UPVALUE4_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 3395-3398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCommonBarTabIndexChanged]
GuideEvtLogic.OnCommonBarTabIndexChanged = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnCommonBarTabIndexChanged"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtCommonBarTabIndexChanged
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3400-3403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnStageChangeLeave]
GuideEvtLogic.OnStageChangeLeave = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "_OnStageChangeLeave"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Guide
  L2_1 = L1_1
  L1_1 = L1_1.SendMsg
  L3_1 = _UPVALUE1_.EGuideMsgSig
  L3_1 = L3_1.StageChangeLeave
  L4_1 = A0_1
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 3406-3436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnClickSandBoxTarget]
GuideEvtLogic.OnClickSandBoxTarget = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "_OnClickSandBoxTarget"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.SandBoxMap
  L2_1 = L1_1
  L1_1 = L1_1.GetSandBoxMapUtil
  L1_1 = L1_1(L2_1)

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
    L1_2 = _UPVALUE0_.ipairs
    L2_2 = A0_2
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = _UPVALUE0_.Server
      L6_2 = L6_2.GameModeServer
      L7_2 = L6_2
      L6_2 = L6_2.GetWorldEntranceInfoByMapID
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L7_2 = _UPVALUE1_.IsTargetPointLocked
        L8_2 = L6_2
        L7_2 = L7_2(L8_2)
        if not L7_2 then
          L8_2 = _UPVALUE2_.EGuideEvent
          L8_2 = L8_2.evtOnSandboxItemClicked
          L9_2 = L8_2
          L8_2 = L8_2.Invoke
          L8_2(L9_2)
          L8_2 = _UPVALUE0_.Module
          L8_2 = L8_2.Guide
          L9_2 = L8_2
          L8_2 = L8_2.SendGuideSpecLog
          L10_2 = _UPVALUE0_.Module
          L10_2 = L10_2.Guide
          L10_2 = L10_2.Config
          L10_2 = L10_2.ESpecCommonEventLogId
          L10_2 = L10_2.FirstMapItemClicked
          L11_2 = true
          L8_2(L9_2, L10_2, L11_2)
          L8_2 = true
          return L8_2
        end
      end
    end
    L1_2 = false
    return L1_2
  end

  if A0_1 == 2 then
    L3_1 = L2_1
    L4_1 = {}
    L5_1 = 1901
    L6_1 = 1902
    L7_1 = 1911
    L8_1 = 1912
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L4_1[3] = L7_1
    L4_1[4] = L8_1
    L3_1(L4_1)
  elseif A0_1 == 3 then
    L3_1 = L2_1
    L4_1 = {}
    L5_1 = 2201
    L6_1 = 2202
    L7_1 = 2211
    L8_1 = 2212
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L4_1[3] = L7_1
    L4_1[4] = L8_1
    L3_1(L4_1)
  elseif A0_1 == 6 then
    L3_1 = L2_1
    L4_1 = {}
    L5_1 = 8101
    L6_1 = 8102
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L3_1(L4_1)
  elseif A0_1 == 4 then
    L3_1 = L2_1
    L4_1 = {}
    L5_1 = 3901
    L6_1 = 3902
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L3_1(L4_1)
  end
end

-- Original source =?, lines 3438-3441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSystemSettingMainUIOpen]
GuideEvtLogic.OnSystemSettingMainUIOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSystemSettingMainUIOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnSystemSettingMainUIOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3442-3445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSystemSettingMainUIClose]
GuideEvtLogic.OnSystemSettingMainUIClose = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSystemSettingMainUIClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnSystemSettingMainUIClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3449-3452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBeginLootSearch]
GuideEvtLogic.OnBeginLootSearch = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBeginLootSearch"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.RemoveSelfTick
  L0_1(L1_1)
end

-- Original source =?, lines 3454-3459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnArmedForceMainBeginShow]
GuideEvtLogic.OnArmedForceMainBeginShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnArmedForceMainBeginShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtArmedForceMainShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._TryStartArmedForceMainGuide
  L1_1 = "_OnArmedForceMainBeginShow"
  L0_1(L1_1)
end

-- Original source =?, lines 3461-3464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnArmedForceMainHide]
GuideEvtLogic.OnArmedForceMainHide = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnArmedForceMainHide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtArmedForceMainHide
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3466-3469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestAcceptSuccess]
GuideEvtLogic.OnQuestAcceptSuccess = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnQuestAcceptSuccess"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtQuestAcceptSuccess
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3471-3474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestGetReward]
GuideEvtLogic.OnQuestGetReward = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnQuestGetReward"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtQuestGetReward
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3476-3496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySquadPickOpenFinish]
GuideEvtLogic.OnAssemblySquadPickOpenFinish = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_
  L2_1 = "_OnAssemblySquadPickOpenFinish"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.EGuideEvent
  L1_1 = L1_1.evtAssemblySquadPickOpenFinish
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
  L1_1 = _UPVALUE3_.StopGuideNotFirst
  L1_1()
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
  else
    L1_1 = EGameFlowStageType
    L1_1 = L1_1.LobbyToGame
    if L0_1 ~= L1_1 then
      L1_1 = EGameFlowStageType
      L1_1 = L1_1.Lobby
      if L0_1 ~= L1_1 then
        goto lbl_46
      end
    end
    L1_1 = {}
    L2_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
    L3_1 = _UPVALUE2_.EGuideStage
    L3_1 = L3_1.mpSelectHero
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = table
      L2_1 = L2_1.insert
      L3_1 = L1_1
      L4_1 = _UPVALUE2_.TableGuideStageConfig
      L5_1 = _UPVALUE2_.EGuideStage
      L5_1 = L5_1.mpSelectHero
      L4_1 = L4_1[L5_1]
      L2_1(L3_1, L4_1)
    end
    L2_1 = _UPVALUE3_.TryStartGuideStage
    L3_1 = L1_1
    L2_1(L3_1)
  end
  ::lbl_46::
end

-- Original source =?, lines 3498-3501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySquadPickHeroClicked]
GuideEvtLogic.OnAssemblySquadPickHeroClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblySquadPickHeroClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAssemblySquadPickHeroClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3503-3521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnArmedForceOperationItemClicked]
GuideEvtLogic.OnArmedForceOperationItemClicked = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A1_1 then
    L2_1 = -1
    L3_1 = -1
    L4_1 = -1
    L5_1 = A1_1.item
    if L5_1 then
      L5_1 = A1_1.item
      L2_1 = L5_1.id
      if L2_1 then
        L5_1 = GetMainTypeById
        L6_1 = L2_1
        L5_1 = L5_1(L6_1)
        L3_1 = L5_1
        L5_1 = GetSubTypeById
        L6_1 = L2_1
        L5_1 = L5_1(L6_1)
        L4_1 = L5_1
      end
    end
    L5_1 = _UPVALUE1_
    L6_1 = "_OnArmedForceOperationItemClicked"
    L7_1 = A0_1
    L8_1 = A1_1
    L5_1(L6_1, L7_1, L8_1)
    L5_1 = _UPVALUE2_.OnGuideMsg
    L6_1 = _UPVALUE3_.EGuideMsgSig
    L6_1 = L6_1.ArmedForce_OperationItemClicked
    L7_1 = L3_1
    L8_1 = L4_1
    L9_1 = L2_1
    L10_1 = A0_1
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  else
    L2_1 = _UPVALUE2_.OnGuideMsg
    L3_1 = _UPVALUE3_.EGuideMsgSig
    L3_1 = L3_1.ArmedForce_OperationItemClicked
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 3523-3526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySquadPickClose]
GuideEvtLogic.OnAssemblySquadPickClose = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblySquadPickClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAssemblySquadPickClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3528-3531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySquadPickConfirmClicked]
GuideEvtLogic.OnAssemblySquadPickConfirmClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblySquadPickConfirmClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAssemblySquadPickConfirmClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3533-3536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxConfrimTarget]
GuideEvtLogic.OnSandBoxConfrimTarget = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxConfrimTarget"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtConfrimTarget
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3538-3546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySubViewChanged]
GuideEvtLogic.OnAssemblySubViewChanged = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnAssemblySubViewChanged"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 3548-3551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblyMedicineOpenFinish]
GuideEvtLogic.OnAssemblyMedicineOpenFinish = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblyMedicineOpenFinish"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtArmedForceQuickOperationOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3553-3556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblyQuickOperationTryOpen]
GuideEvtLogic.OnAssemblyQuickOperationTryOpen = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblyQuickOperationTryOpen"
  L2_1 = ...
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtArmedForceQuickOperationTryOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 3558-3561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblyMedicineConfirmClicked]
GuideEvtLogic.OnAssemblyMedicineConfirmClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblyMedicineConfirmClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtArmedForceQuickOperationConfirmClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3563-3566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEvacuateContinueClicked]
GuideEvtLogic.OnEvacuateContinueClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnEvacuateContinueClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtContinueClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3568-3571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEvacuateExpViewOpen]
GuideEvtLogic.OnEvacuateExpViewOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnEvacuateExpViewOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtEvacuateExpViewOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3573-3583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDetailPanelTryOpen]
GuideEvtLogic.OnItemDetailPanelTryOpen = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtItemDetailPanelTryOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.EGameFlowStageType
  L1_1 = L1_1.Game
  if L0_1 ~= L1_1 then
    L1_1 = {}
    L2_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L3_1 = L1_1
    L4_1 = EGuideStage
    L4_1 = L4_1.solItemDetailFold
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE2_.TryStartGuideStage
    L3_1 = L1_1
    L2_1(L3_1)
  end
end

-- Original source =?, lines 3585-3588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDetailBtnCreateFinish]
GuideEvtLogic.OnItemDetailBtnCreateFinish = function()
  local L0_1, L1_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtItemDetailBtnCreateFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3590-3593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemDetailSellClicked]
GuideEvtLogic.OnItemDetailSellClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnItemDetailSellClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtItemDetailSellClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3595-3598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCommonWindowOpenFinish]
GuideEvtLogic.OnCommonWindowOpenFinish = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnCommonWindowOpenFinish"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtCommonWindowOpenFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3600-3603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnItemSellResult]
GuideEvtLogic.OnItemSellResult = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnItemSellResult"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtItemDetailSellResult
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3605-3608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestObjectionStateChanged]
GuideEvtLogic.OnQuestObjectionStateChanged = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = _ENV
  L4_1 = "_OnQuestObjectionStateChanged"
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = _UPVALUE1_.EGuideEvent
  L3_1 = L3_1.evtQuestObjectionFinished
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L3_1(L4_1)
end

-- Original source =?, lines 3610-3613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTaskSelected]
GuideEvtLogic.OnTaskSelected = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnTaskSelected"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnTaskSelected
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3615-3618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBigMapIconLoadFinished]
GuideEvtLogic.OnBigMapIconLoadFinished = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBigMapIconLoadFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnBigMapItemLoadFinished
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3633-3636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnModeHallOpenAnimFinish]
GuideEvtLogic.OnModeHallOpenAnimFinish = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnModeHallOpenAnimFinish"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtModeHallOpenAnimFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3638-3641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnModeHallClose]
GuideEvtLogic.OnModeHallClose = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnModeHallClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtModeHallClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3643-3646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnModeHallChangeMode]
GuideEvtLogic.OnModeHallChangeMode = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnModeHallChangeMode"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtModeHallChangeMode
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3648-3651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRenameFinished]
GuideEvtLogic.OnRenameFinished = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRenameFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtRenameFinished
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3653-3657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnUnlockUIOpen]
GuideEvtLogic.OnUnlockUIOpen = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnUnlockUIOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.AddPauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.LevelUpUnlockUI
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_.EGuideEvent
  L0_1 = L0_1.evtUnlockUIOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3659-3663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnUnlockUIClose]
GuideEvtLogic.OnUnlockUIClose = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnUnlockUIClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ReducePauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.LevelUpUnlockUI
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_.EGuideEvent
  L0_1 = L0_1.evtUnlockUIClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3665-3668.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRegisterFinish]
GuideEvtLogic.OnRegisterFinish = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRegisterFinish"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnRegisterFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3671-3684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpMainUIOpenFinished]
GuideEvtLogic.OnMpMainUIOpenFinished = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetLastStackUIId
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_
  L2_1 = "_OnMpMainUIOpenFinished"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.EGuideEvent
  L1_1 = L1_1.evtMpMainPanelShowAnimFinish
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
  L1_1 = UIName2ID
  L1_1 = L1_1.BattlefieldModeSelector
  if L0_1 ~= L1_1 then
    return
  end
  L1_1 = {}
  L2_1 = _UPVALUE3_.FillMPModeGuide
  L3_1 = L1_1
  L2_1(L3_1)
  L2_1 = _UPVALUE4_.TryStartGuideStage
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 3686-3689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpStartClicked]
GuideEvtLogic.OnMpStartClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpStartClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtStartClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3691-3693.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBattlefieldEntryModeSelectorShowBegin]
GuideEvtLogic.OnBattlefieldEntryModeSelectorShowBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBattlefieldEntryModeSelectorShowBegin"
  L0_1(L1_1)
end

-- Original source =?, lines 3695-3701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpMainUIOpen].<upvalue:trunkOpen>
GuideEvtLogic.OnMpMainUIOpen = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnMpMainUIOpen"
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Field
  L2_1 = L2_1.bMpSettlementPopEnd
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L0_1 = L0_1.bMpSettlementPopEnd
  if L0_1 then
    L0_1 = {}
    L1_1 = _UPVALUE2_
    L2_1 = _UPVALUE3_.EGuideStage
    L2_1 = L2_1.mpDesc
    L1_1(L2_1)
  end
end

-- Original source =?, lines 3703-3750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpMainPanelShowBegin].<upvalue:trunkShowBegin>
GuideEvtLogic.OnMpMainPanelShowBegin = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = Server
  L0_1 = L0_1.GuideServer
  L1_1 = L0_1
  L0_1 = L0_1.GetMatchCount
  L2_1 = MatchGameRule
  L2_1 = L2_1.TDMClassGameRule
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = "_OnMpMainPanelShowBegin curMpCount"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  if 0 < L0_1 then
    L1_1 = _UPVALUE2_._TryStartMpMainGuide
    L2_1 = "OnMainPanelShowBegin"
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
    return
  end
  if L0_1 == 0 then
    L1_1 = _UPVALUE3_.bMa2MpPrePullMatchCount
    if L1_1 then
    else
      function L1_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2
        
        L1_2 = _UPVALUE0_
        L2_2 = "_OnMpMainPanelShowBegin _afterUpdateMp"
        L3_2 = A0_2
        L1_2(L2_2, L3_2)
        if A0_2 == 0 then
          L1_2 = _UPVALUE1_.SetOnlyShowGuideState
          L2_2 = false
          L3_2 = _UPVALUE2_.EGuideShowUIFlag
          L3_2 = L3_2.MpWaitGameNum
          L1_2(L2_2, L3_2)
          L1_2 = Facade
          L1_2 = L1_2.GameFlowManager
          L2_2 = L1_2
          L1_2 = L1_2.GetCurrentGameFlow
          L1_2 = L1_2(L2_2)
          L2_2 = EGameFlowStageType
          L2_2 = L2_2.Lobby
          if L1_2 ~= L2_2 then
            L1_2 = _UPVALUE4_
            L2_2 = "_OnMpMainPanelShowBegin _afterUpdateMp not in lobby, cur game flow"
            L3_2 = Facade
            L3_2 = L3_2.GameFlowManager
            L4_2 = L3_2
            L3_2 = L3_2.GetCurrentGameFlow
            L3_2, L4_2 = L3_2(L4_2)
            L1_2(L2_2, L3_2, L4_2)
            return
          end
          L1_2 = _UPVALUE5_._TryStartMpMainGuide
          L2_2 = "OnMainPanelShowBegin"
          L1_2(L2_2)
        elseif 0 < A0_2 then
          L1_2 = _UPVALUE1_.SetOnlyShowGuideState
          L2_2 = false
          L3_2 = _UPVALUE2_.EGuideShowUIFlag
          L3_2 = L3_2.MpWaitGameNum
          L1_2(L2_2, L3_2)
          L1_2 = _UPVALUE6_
          L2_2 = "_OnMpMainPanelShowBegin _afterUpdateMp, res not valid"
          L3_2 = A0_2
          L1_2(L2_2, L3_2)
        else
          L1_2 = _UPVALUE1_.SetOnlyShowGuideState
          L2_2 = false
          L3_2 = _UPVALUE2_.EGuideShowUIFlag
          L3_2 = L3_2.MpWaitGameNum
          L1_2(L2_2, L3_2)
          L1_2 = _UPVALUE4_
          L2_2 = "_OnMpMainPanelShowBegin _afterUpdateMp, res not valid"
          L3_2 = A0_2
          L1_2(L2_2, L3_2)
        end
      end
      
      L2_1 = _UPVALUE4_.SetOnlyShowGuideState
      L3_1 = true
      L4_1 = _UPVALUE3_.EGuideShowUIFlag
      L4_1 = L4_1.MpWaitGameNum
      L2_1(L3_1, L4_1)
      L2_1 = Timer
      L2_1 = L2_1.DelayCall
      L3_1 = 5
      
      function L4_1()
        local L0_2, L1_2, L2_2
        L0_2 = _UPVALUE0_
        L1_2 = "_OnMpMainPanelShowBegin Timer DelayCall timeout"
        L0_2(L1_2)
        L0_2 = _UPVALUE1_.SetOnlyShowGuideState
        L1_2 = false
        L2_2 = _UPVALUE2_.EGuideShowUIFlag
        L2_2 = L2_2.MpWaitGameNum
        L0_2(L1_2, L2_2)
      end
      
      L2_1 = L2_1(L3_1, L4_1)
      handle = L2_1
      L2_1 = {}
      L3_1 = MatchGameMode
      L3_1 = L3_1.TDMGameMode
      L2_1.game_mode = L3_1
      L2_1.game_rule = 0
      L3_1 = Server
      L3_1 = L3_1.RoleInfoServer
      L4_1 = L3_1
      L3_1 = L3_1.FetchMPSeasonTotalDataByMatchInfo
      L5_1 = L2_1
      L6_1 = nil
      L7_1 = L1_1
      L8_1 = true
      L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    end
  end
end

-- Original source =?, lines 3752-3755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpMainUIHide]
GuideEvtLogic.OnMpMainUIHide = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpMainUIHide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtMainPanelHide
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3757-3760.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpSelectModeUIOpen]
GuideEvtLogic.OnMpSelectModeUIOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpSelectModeUIOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtMpSelectModeUIOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3762-3765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpSelectModeUIShowAnimFinish]
GuideEvtLogic.OnMpSelectModeUIShowAnimFinish = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpSelectModeUIShowAnimFinish"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtMpSelectModeUIShowAnimFinish
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3767-3770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpVedioPlayStart]
GuideEvtLogic.OnMpVedioPlayStart = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpVedioPlayStart"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnMpVedioPlayStart
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3772-3775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpVedioPlayEnd]
GuideEvtLogic.OnMpVedioPlayEnd = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "evtOnMpVedioPlayEnd"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnMpVedioPlayEnd
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3777-3780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpConfirmModeBtnClick]
GuideEvtLogic.OnMpConfirmModeBtnClick = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpConfirmModeBtnClick"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnMpConfirmModeBtnClick
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3782-3785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxDetailShowFinished]
GuideEvtLogic.OnSandBoxDetailShowFinished = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxDetailShowFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtDetailInAniFinished
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3789-3823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnStrategicSelectionSOLMainPanelRefresh]
GuideEvtLogic.OnStrategicSelectionSOLMainPanelRefresh = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  if A3_1 then
    return
  end
  L4_1 = Module
  L4_1 = L4_1.Guide
  L5_1 = L4_1
  L4_1 = L4_1.SendMsg
  L6_1 = EGuideMsgSig
  L6_1 = L6_1.StrategicSelectionSOLMainPanelRefresh
  L7_1 = A0_1.EntranceIdx
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L4_1 = false
  L5_1 = pairs
  L6_1 = {}
  L7_1 = 2
  L8_1 = 1
  L6_1[1] = L7_1
  L6_1[2] = L8_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = A0_1.EntranceIdx
    if L9_1 == L10_1 then
      L4_1 = true
      break
    end
  end
  L5_1 = Server
  L5_1 = L5_1.GameModeServer
  L6_1 = L5_1
  L5_1 = L5_1.GetTargetPointLockReason
  L7_1 = A0_1.EntranceIdx
  L8_1 = MatchSubMode
  L8_1 = L8_1.SOLPMC
  L9_1 = A2_1
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
  L6_1 = MapBoardLockReason
  L6_1 = L6_1.MapOpen
  L6_1 = L5_1 == L6_1
  L7_1 = Server
  L7_1 = L7_1.GameModeServer
  L8_1 = L7_1
  L7_1 = L7_1.GetTargetPointLockReason
  L9_1 = A0_1.EntranceIdx
  L10_1 = MatchSubMode
  L10_1 = L10_1.HighYieldSOLPMC
  L11_1 = A2_1
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
  L8_1 = MapBoardLockReason
  L8_1 = L8_1.MapOpen
  L8_1 = L7_1 == L8_1
  L9_1 = _UPVALUE1_
  L10_1 = "Guide HighYield map:"
  L11_1 = L4_1
  L12_1 = " normal"
  L13_1 = L8_1
  L14_1 = L7_1
  L15_1 = "easy:"
  L16_1 = L5_1
  L17_1 = L6_1
  L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L9_1 = {}
  if L4_1 and L8_1 and L6_1 then
    L10_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L11_1 = L9_1
    L12_1 = _UPVALUE3_.EGuideStage
    L12_1 = L12_1.solStrategySecretOperation
    L10_1(L11_1, L12_1)
  end
  L10_1 = _UPVALUE2_.TryStartGuideStage
  L11_1 = L9_1
  L10_1(L11_1)
end

-- Original source =?, lines 3825-3827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxPostRefreshPanel]
GuideEvtLogic.OnSandBoxPostRefreshPanel = function(A0_1, A1_1, A2_1)
end

-- Original source =?, lines 3829-3843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxStrategicSelectionSOLSubModeChange]
GuideEvtLogic.OnSandBoxStrategicSelectionSOLSubModeChange = function(A0_1, A1_1)
  local L2_1, L3_1
  if not A0_1 then
    L2_1 = MatchSubMode
    L2_1 = L2_1.HighYieldSOLPMC
    if A1_1 == L2_1 then
      L2_1 = _UPVALUE1_.EGuideEvent
      L2_1 = L2_1.evtStrategicSelectionSOLChange2HighYield
      L3_1 = L2_1
      L2_1 = L2_1.Invoke
      L2_1(L3_1)
    else
      L2_1 = MatchSubMode
      L2_1 = L2_1.SOLPMC
      if A1_1 == L2_1 then
        L2_1 = _UPVALUE1_.EGuideEvent
        L2_1 = L2_1.evtStrategicSelectionSOLChange2LowYield
        L3_1 = L2_1
        L2_1 = L2_1.Invoke
        L2_1(L3_1)
      end
    end
  else
    L2_1 = MatchSubMode
    L2_1 = L2_1.HighYieldSOLPMC
    if A1_1 == L2_1 then
      L2_1 = _UPVALUE1_.EGuideEvent
      L2_1 = L2_1.evtStrategicSelectionSOLChange2HighYield
      L3_1 = L2_1
      L2_1 = L2_1.Invoke
      L2_1(L3_1)
    else
      L2_1 = MatchSubMode
      L2_1 = L2_1.ExtremeHighYieldSOLPMC
      if A1_1 == L2_1 then
        L2_1 = _UPVALUE1_.EGuideEvent
        L2_1 = L2_1.evtStrategicSelectionSOLChange2ExtremeHighYield
        L3_1 = L2_1
        L2_1 = L2_1.Invoke
        L2_1(L3_1)
      end
    end
  end
end

-- Original source =?, lines 3845-3848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxStrategicSelectionSOLActionFileOnShowBegin]
GuideEvtLogic.OnSandBoxStrategicSelectionSOLActionFileOnShowBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxStrategicSelectionSOLActionFileOnShowBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSandBoxStrategicSelectionSOLActionFileOnShowBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3850-3853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxStrategicSelectionSOLActionFileOnHideBegin]
GuideEvtLogic.OnSandBoxStrategicSelectionSOLActionFileOnHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxStrategicSelectionSOLActionFileOnHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSandBoxStrategicSelectionSOLActionFileOnHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3855-3857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnStrategicSelectionMapDownloadBtnClicked]
GuideEvtLogic.OnStrategicSelectionMapDownloadBtnClicked = function()
  local L0_1, L1_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtStrategicSelectionMapDownloadBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3861-3865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxConfirmBtnClicked]
GuideEvtLogic.OnSandBoxConfirmBtnClicked = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnSandBoxConfirmBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtSOLConfirmBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.SendGuideSpecLog
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Config
  L2_1 = L2_1.ESpecCommonEventLogId
  L2_1 = L2_1.FirstForrestSelected
  L3_1 = true
  L0_1(L1_1, L2_1, L3_1)
end

-- Original source =?, lines 3867-3870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGuideEndReport]
GuideEvtLogic.OnGuideEndReport = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "_OnGuideEndReport"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.GCloudSDK
  L2_1 = L2_1.OnGuideEndReport
  L3_1 = A0_1
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 3872-3877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBeginSeamless]
GuideEvtLogic.OnBeginSeamless = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBeginSeamless"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtBeginSeamless
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.StopGuideNotFirst
  L0_1()
end

-- Original source =?, lines 3879-3882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRealBoarding]
GuideEvtLogic.OnRealBoarding = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRealBoarding"
  L0_1(L1_1)
  return
end

-- Original source =?, lines 3918-3921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAuctionOnShelfUncountableSellOpen]
GuideEvtLogic.OnAuctionOnShelfUncountableSellOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAuctionOnShelfUncountableSellOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAuctionOnShelfUncountableSellOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3923-3940.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnArmedForceQuickOperationOpenBegin]
GuideEvtLogic.OnArmedForceQuickOperationOpenBegin = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "_OnArmedForceQuickOperationOpenBegin"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = {}
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Config
  L2_1 = L2_1.ESubViewType
  L2_1 = L2_1.Medicine
  if A0_1 == L2_1 then
    L2_1 = _UPVALUE2_.EGuideEvent
    L2_1 = L2_1.evtAssemblyMedicineState
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L2_1(L3_1)
  else
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.ArmedForce
    L2_1 = L2_1.Config
    L2_1 = L2_1.ESubViewType
    L2_1 = L2_1.Bullet
    if A0_1 == L2_1 then
      L2_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
      L3_1 = L1_1
      L4_1 = _UPVALUE2_.EGuideStage
      L4_1 = L4_1.bulletAndArmor
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE2_.EGuideEvent
      L2_1 = L2_1.evtAssemblyBulletState
      L3_1 = L2_1
      L2_1 = L2_1.Invoke
      L2_1(L3_1)
    end
  end
  L2_1 = _UPVALUE3_.TryStartGuideStage
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 3942-3945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAuctionSellAuctionFail]
GuideEvtLogic.OnAuctionSellAuctionFail = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAuctionSellAuctionFail"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAuctionSellAuctionFail
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3947-3950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAuctionSellAuctionClicked]
GuideEvtLogic.OnAuctionSellAuctionClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAuctionSellAuctionClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAuctionSellAuctionClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3952-3955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAuctionRealSellAuctionClicked]
GuideEvtLogic.OnAuctionRealSellAuctionClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAuctionRealSellAuctionClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAuctionRealSellAuctionClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3957-3960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAuctionShelveClose]
GuideEvtLogic.OnAuctionShelveClose = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAuctionShelveClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAuctionShelveClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 3962-3977.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEvtSwitchMoudleUnlock]
GuideEvtLogic.OnEvtSwitchMoudleUnlock = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "_OnEvtSwitchMoudleUnlock"
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.DFHD_LUA
  if L2_1 == 1 then
    L2_1 = _UPVALUE1_.SwitchModuleID
    L2_1 = L2_1.ModuleAuctionSell
    if A0_1 == L2_1 then
      L2_1 = _UPVALUE2_.IsAuctionUnlockSell
      L2_1 = L2_1()
      if L2_1 then
        L2_1 = _UPVALUE1_.Server
        L2_1 = L2_1.GuideServer
        L3_1 = L2_1
        L2_1 = L2_1.IsWaitAuctionUnlock
        L2_1 = L2_1(L3_1)
        if L2_1 then
          L2_1 = _UPVALUE1_.Server
          L2_1 = L2_1.GuideServer
          L3_1 = L2_1
          L2_1 = L2_1.SetGuidePassed
          L4_1 = _UPVALUE3_.WaitAuctionUnlockStage
          L2_1(L3_1, L4_1)
        end
      end
    end
  else
    L2_1 = _UPVALUE1_.SwitchModuleID
    L2_1 = L2_1.ModuleAuctionSell
    if A0_1 == L2_1 then
      L2_1 = _UPVALUE2_.IsAuctionUnlockSell
      L2_1 = L2_1()
      if L2_1 then
        L2_1 = _UPVALUE1_.Server
        L2_1 = L2_1.GuideServer
        L3_1 = L2_1
        L2_1 = L2_1.IsWaitAuctionUnlock
        L2_1 = L2_1(L3_1)
        if L2_1 then
          L2_1 = _UPVALUE1_.Server
          L2_1 = L2_1.GuideServer
          L3_1 = L2_1
          L2_1 = L2_1.SetGuidePassed
          L4_1 = _UPVALUE3_.WaitAuctionUnlockStage
          L2_1(L3_1, L4_1)
        end
      end
    end
  end
end

-- Original source =?, lines 3979-3990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLevelChanged]
GuideEvtLogic.OnLevelChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "_OnLevelChanged"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.DFHD_LUA
  if L2_1 == 1 then
    L2_1 = _UPVALUE2_.IsAuctionUnlockSell
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE1_.Server
      L2_1 = L2_1.GuideServer
      L3_1 = L2_1
      L2_1 = L2_1.IsWaitAuctionUnlock
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = _UPVALUE1_.Server
        L2_1 = L2_1.GuideServer
        L3_1 = L2_1
        L2_1 = L2_1.SetGuidePassed
        L4_1 = _UPVALUE3_.WaitAuctionUnlockStage
        L2_1(L3_1, L4_1)
      end
    end
  else
    L2_1 = _UPVALUE2_.IsAuctionUnlockSell
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE1_.Server
      L2_1 = L2_1.GuideServer
      L3_1 = L2_1
      L2_1 = L2_1.IsWaitAuctionUnlock
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = _UPVALUE1_.Server
        L2_1 = L2_1.GuideServer
        L3_1 = L2_1
        L2_1 = L2_1.SetGuidePassed
        L4_1 = _UPVALUE3_.WaitAuctionUnlockStage
        L2_1(L3_1, L4_1)
      end
    end
  end
end

-- Original source =?, lines 3992-4008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnShowModuleUnlock]
GuideEvtLogic.OnShowModuleUnlock = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "_OnShowModuleUnlock"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)

  function L1_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Guide
    L0_2 = L0_2.CloseGuideDialogUI
    L0_2()
  end

  if A0_1 == 2000 then
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Guide
    L3_1 = L2_1
    L2_1 = L2_1.OpenGuideDialogUI
    L4_1 = 37
    L5_1 = nil
    L6_1 = _UPVALUE1_.IsHD
    L6_1 = L6_1()
    if L6_1 then
      L6_1 = -200
      if L6_1 then
        goto lbl_21
      end
    end
    L6_1 = 0
    ::lbl_21::
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = _UPVALUE1_.Timer
    L2_1 = L2_1.DelayCall
    L3_1 = 5
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Guide
    L3_1 = L2_1
    L2_1 = L2_1.SendGuideSpecLog
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Config
    L4_1 = L4_1.ESpecCommonEventLogId
    L4_1 = L4_1.AuctionVOBuyUnlock
    L2_1(L3_1, L4_1)
  elseif A0_1 == 2001 then
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Guide
    L3_1 = L2_1
    L2_1 = L2_1.OpenGuideDialogUI
    L4_1 = 38
    L5_1 = nil
    L6_1 = _UPVALUE1_.IsHD
    L6_1 = L6_1()
    if L6_1 then
      L6_1 = -200
      if L6_1 then
        goto lbl_52
      end
    end
    L6_1 = 0
    ::lbl_52::
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = _UPVALUE1_.Timer
    L2_1 = L2_1.DelayCall
    L3_1 = 5
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.Guide
    L3_1 = L2_1
    L2_1 = L2_1.SendGuideSpecLog
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.Guide
    L4_1 = L4_1.Config
    L4_1 = L4_1.ESpecCommonEventLogId
    L4_1 = L4_1.AuctionVOSellUnlock
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 4010-4044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPathOfGrowthLevelUpPanelOpen]
GuideEvtLogic.OnPathOfGrowthLevelUpPanelOpen = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = _ENV
  L4_1 = "_OnPathOfGrowthLevelUpPanelOpen"
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  if A2_1 then
    return
  end

  function L3_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_.Module
    L0_2 = L0_2.Guide
    L0_2 = L0_2.CloseGuideDialogUI
    L0_2()
  end

  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.ModuleUnlockServer
  L5_1 = L4_1
  L4_1 = L4_1.GetModuleUnlockInfoById
  L6_1 = 2001
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L5_1 = L4_1.unlock1Type
    if L5_1 == 1 then
      goto lbl_28
    end
  end
  L5_1 = _UPVALUE2_
  L6_1 = "_OnPathOfGrowthLevelUpPanelOpen no unlock info, id:2001 type:"
  L7_1 = L4_1 or L7_1
  if L4_1 then
    L7_1 = L4_1.unlock1Type
  end
  L5_1(L6_1, L7_1)
  do return end
  ::lbl_28::
  L5_1 = L4_1.unlock1Condition
  if A1_1 >= L5_1 then
    L5_1 = L4_1.unlock1Condition
    if A0_1 < L5_1 then
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.Guide
      L6_1 = L5_1
      L5_1 = L5_1.OpenGuideDialogUI
      L7_1 = 38
      L8_1 = nil
      L9_1 = _UPVALUE1_.IsHD
      L9_1 = L9_1()
      if L9_1 then
        L9_1 = 0
        if L9_1 then
          goto lbl_47
        end
      end
      L9_1 = 140
      ::lbl_47::
      L5_1(L6_1, L7_1, L8_1, L9_1)
      L5_1 = _UPVALUE1_.Timer
      L5_1 = L5_1.DelayCall
      L6_1 = 5
      L7_1 = L3_1
      L5_1(L6_1, L7_1)
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.Guide
      L6_1 = L5_1
      L5_1 = L5_1.SendGuideSpecLog
      L7_1 = _UPVALUE1_.Module
      L7_1 = L7_1.Guide
      L7_1 = L7_1.Config
      L7_1 = L7_1.ESpecCommonEventLogId
      L7_1 = L7_1.AuctionVOSellUnlock
      L5_1(L6_1, L7_1)
      return
    end
  end
  L5_1 = _UPVALUE1_.Server
  L5_1 = L5_1.ModuleUnlockServer
  L6_1 = L5_1
  L5_1 = L5_1.GetModuleUnlockInfoById
  L7_1 = 2000
  L5_1 = L5_1(L6_1, L7_1)
  L4_1 = L5_1
  if L4_1 then
    L5_1 = L4_1.unlock1Type
    if L5_1 == 1 then
      goto lbl_81
    end
  end
  L5_1 = _UPVALUE2_
  L6_1 = "_OnPathOfGrowthLevelUpPanelOpen no unlock info, id:2000 type:"
  L7_1 = L4_1 or L7_1
  if L4_1 then
    L7_1 = L4_1.unlock1Type
  end
  L5_1(L6_1, L7_1)
  do return end
  ::lbl_81::
  L5_1 = L4_1.unlock1Condition
  if A1_1 >= L5_1 then
    L5_1 = L4_1.unlock1Condition
    if A0_1 < L5_1 then
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.Guide
      L6_1 = L5_1
      L5_1 = L5_1.OpenGuideDialogUI
      L7_1 = 37
      L8_1 = nil
      L9_1 = _UPVALUE1_.IsHD
      L9_1 = L9_1()
      if L9_1 then
        L9_1 = 0
        if L9_1 then
          goto lbl_100
        end
      end
      L9_1 = 170
      ::lbl_100::
      L5_1(L6_1, L7_1, L8_1, L9_1)
      L5_1 = _UPVALUE1_.Timer
      L5_1 = L5_1.DelayCall
      L6_1 = 5
      L7_1 = L3_1
      L5_1(L6_1, L7_1)
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.Guide
      L6_1 = L5_1
      L5_1 = L5_1.SendGuideSpecLog
      L7_1 = _UPVALUE1_.Module
      L7_1 = L7_1.Guide
      L7_1 = L7_1.Config
      L7_1 = L7_1.ESpecCommonEventLogId
      L7_1 = L7_1.AuctionVOBuyUnlock
      L5_1(L6_1, L7_1)
      return
    end
  end
end

-- Original source =?, lines 4046-4071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnConnectSuccess]
GuideEvtLogic.OnConnectSuccess = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = _ENV
  L1_1 = "_OnConnectSuccess"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnGuideMsg
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L2_1 = "ConnectSuccess"
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.IsGuiding
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE2_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetCurGuideStage
  L0_1 = L0_1(L1_1)
  L1_1 = false
  L2_1 = 1
  L3_1 = 1
  L4_1 = 1
  for L5_1 = L2_1, L3_1, L4_1 do
    L6_1 = _UPVALUE1_.EGuideStage
    L6_1 = L6_1.newPlayerGuideStage3
    if L0_1 == L6_1 then
      L1_1 = true
      break
    end
  end
  if L1_1 then
    L2_1 = _UPVALUE2_.Module
    L2_1 = L2_1.Guide
    L3_1 = L2_1
    L2_1 = L2_1.StopAllGuide
    L4_1 = true
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE3_.DoStartStageGuide
    L3_1 = L0_1
    L2_1(L3_1)
  end
end

-- Original source =?, lines 4073-4076.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLuaBusinessShutDown]
GuideEvtLogic.OnLuaBusinessShutDown = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnLuaBusinessShutDown"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.StopAllGuide
  L0_1(L1_1)
end

-- Original source =?, lines 4078-4081.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGatewayKickPlayer]
GuideEvtLogic.OnGatewayKickPlayer = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnGatewayKickPlayer"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.StopAllGuide
  L0_1(L1_1)
end

-- Original source =?, lines 4084-4136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLootingItemMove]
GuideEvtLogic.OnLootingItemMove = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = A0_1.item
  L2_1 = L1_1.id
  L3_1 = L1_1.itemMainType
  L4_1 = A0_1.Reason
  L5_1 = PropChangeType
  L5_1 = L5_1.Modify
  if L4_1 == L5_1 then
    L5_1 = L1_1
    L4_1 = L1_1.GetLastModifyReason
    L4_1 = L4_1(L5_1)
    L5_1 = _UPVALUE1_.Location
    if L4_1 == L5_1 then
      L4_1 = _UPVALUE2_.EGuideEvent
      L4_1 = L4_1.evtLootingItemMove
      L5_1 = L4_1
      L4_1 = L4_1.Invoke
      L6_1 = L3_1
      L7_1 = L2_1
      L4_1(L5_1, L6_1, L7_1)
    end
  else
    L4_1 = A0_1.Reason
    L5_1 = PropChangeType
    L5_1 = L5_1.Add
    if L4_1 == L5_1 then
      L4_1 = _UPVALUE2_.EGuideEvent
      L4_1 = L4_1.evtLootingItemMove
      L5_1 = L4_1
      L4_1 = L4_1.Invoke
      L6_1 = L3_1
      L7_1 = L2_1
      L4_1(L5_1, L6_1, L7_1)
    else
      L4_1 = A0_1.Reason
      L5_1 = PropChangeType
      L5_1 = L5_1.Del
      if L4_1 == L5_1 then
        L4_1 = _UPVALUE2_.EGuideEvent
        L4_1 = L4_1.evtLootingItemMove
        L5_1 = L4_1
        L4_1 = L4_1.Invoke
        L6_1 = L3_1
        L7_1 = L2_1
        L4_1(L5_1, L6_1, L7_1)
        L4_1 = _UPVALUE2_.EGuideEvent
        L4_1 = L4_1.evtLootingItemDiscard
        L5_1 = L4_1
        L4_1 = L4_1.Invoke
        L6_1 = L3_1
        L7_1 = L2_1
        L4_1(L5_1, L6_1, L7_1)
      else
        L4_1 = A0_1.Reason
        L5_1 = PropChangeType
        L5_1 = L5_1.Move
        if L4_1 == L5_1 then
          L4_1 = _UPVALUE2_.EGuideEvent
          L4_1 = L4_1.evtLootingItemMove
          L5_1 = L4_1
          L4_1 = L4_1.Invoke
          L6_1 = L3_1
          L7_1 = L2_1
          L4_1(L5_1, L6_1, L7_1)
          L4_1 = A0_1.NewLoc
          L4_1 = L4_1.ItemSlot
          L5_1 = A0_1.OldLoc
          L5_1 = L5_1.ItemSlot
          L7_1 = L4_1
          L6_1 = L4_1.GetSlotGroup
          L6_1 = L6_1(L7_1)
          L8_1 = L5_1
          L7_1 = L5_1.GetSlotGroup
          L7_1 = L7_1(L8_1)
          L8_1 = ESlotGroup
          L8_1 = L8_1.Player
          if L6_1 == L8_1 then
            L8_1 = ESlotGroup
            L8_1 = L8_1.DeadBody
            if L7_1 ~= L8_1 then
              L8_1 = ESlotGroup
              L8_1 = L8_1.Nearby
              if L7_1 ~= L8_1 then
                goto lbl_119
              end
            end
            L8_1 = {}
            L9_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
            L10_1 = _UPVALUE2_.EGuideStage
            L10_1 = L10_1.solSafeBox
            L9_1 = L9_1(L10_1)
            if L9_1 then
              L9_1 = _UPVALUE4_.CanStartSafeBoxGuide
              L10_1 = A0_1
              L9_1 = L9_1(L10_1)
              if L9_1 then
                L10_1 = Module
                L10_1 = L10_1.Guide
                L10_1 = L10_1.Field
                L10_1 = L10_1.SafeBoxGuideData
                L11_1 = L10_1
                L10_1 = L10_1.Set
                L12_1 = {}
                L13_1 = A0_1.item
                L13_1 = L13_1.gid
                L12_1.gid = L13_1
                L13_1 = A0_1.NewLoc
                L13_1 = L13_1.ItemSlot
                L13_1 = L13_1.SlotType
                L12_1.slotType = L13_1
                L10_1(L11_1, L12_1)
                L10_1 = table
                L10_1 = L10_1.insert
                L11_1 = L8_1
                L12_1 = _UPVALUE2_.TableGuideStageConfig
                L13_1 = _UPVALUE2_.EGuideStage
                L13_1 = L13_1.solSafeBox
                L12_1 = L12_1[L13_1]
                L10_1(L11_1, L12_1)
              end
            end
            L9_1 = _UPVALUE3_.TryStartGuideStage
            L10_1 = L8_1
            L9_1(L10_1)
            ::lbl_119::
            L8_1 = ESlotGroup
            L8_1 = L8_1.DeadBody
            if L7_1 == L8_1 then
              L8_1 = _UPVALUE2_.EGuideEvent
              L8_1 = L8_1.evtOnGuideMsg
              L9_1 = L8_1
              L8_1 = L8_1.Invoke
              L10_1 = EGuideMsgSig
              L10_1 = L10_1.ItemMove2PlayerFromDeadBody
              L11_1 = L3_1
              L12_1 = L2_1
              L8_1(L9_1, L10_1, L11_1, L12_1)
            else
              L8_1 = ESlotGroup
              L8_1 = L8_1.Player
              if L7_1 == L8_1 then
                L8_1 = L4_1.SlotType
                L9_1 = ESlotType
                L9_1 = L9_1.SafeBoxContainer
                if L8_1 == L9_1 then
                  L8_1 = L5_1.SlotType
                  L9_1 = ESlotType
                  L9_1 = L9_1.SafeBoxContainer
                  if L8_1 ~= L9_1 then
                    L8_1 = _UPVALUE2_.EGuideEvent
                    L8_1 = L8_1.evtOnGuideMsg
                    L9_1 = L8_1
                    L8_1 = L8_1.Invoke
                    L10_1 = EGuideMsgSig
                    L10_1 = L10_1.ItemMove2SafeBoxFromSelfContainer
                    L11_1 = A0_1.item
                    L11_1 = L11_1.id
                    L12_1 = L3_1
                    L8_1(L9_1, L10_1, L11_1, L12_1)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 4144-4147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTopBarFinished]
GuideEvtLogic.OnTopBarFinished = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnTopBarFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtTopBarFinished
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4149-4152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMPTopBarFinished]
GuideEvtLogic.OnMPTopBarFinished = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMPTopBarFinished"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtTopBarFinished
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4154-4162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTopBarSafehouseAfterInit]
GuideEvtLogic.OnTopBarSafehouseAfterInit = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnTopBarSafehouseAfterInit"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.IsWarehouseOpened
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE2_.Module
    L0_1 = L0_1.Guide
    L1_1 = L0_1
    L0_1 = L0_1.OpenGuideHDWeakClickUI
    L2_1 = 148
    L0_1(L1_1, L2_1)
  end
end

-- Original source =?, lines 4164-4168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTopBarSafehouseBeforeUnInit]
GuideEvtLogic.OnTopBarSafehouseBeforeUnInit = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnTopBarSafehouseBeforeUnInit"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.CloseGuideHDWeakClickUI
  L2_1 = 148
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.CloseGuideHDWeakClickUI
  L2_1 = 149
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 4170-4173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTopBarMpBeforeUnInit]
GuideEvtLogic.OnTopBarMpBeforeUnInit = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnTopBarMpBeforeUnInit"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.CloseGuideHDWeakClickUI
  L2_1 = 181
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 4184-4187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGameCutDownShow]
GuideEvtLogic.OnGameCutDownShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnGameCutDownShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_._OnGuideRemindEscapeSimple
  L0_1()
end

-- Original source =?, lines 4190-4193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBatchSellWindowShow]
GuideEvtLogic.OnBatchSellWindowShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBatchSellWindowShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnBatchSellWindowShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4195-4198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTrySale]
GuideEvtLogic.OnTrySale = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnTrySale"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtTrySale
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4200-4203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWarehouseEquipSlotViewOnDrop]
GuideEvtLogic.OnWarehouseEquipSlotViewOnDrop = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "_OnWarehouseEquipSlotViewOnDrop"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtOnWarehouseEquipSlotViewOnDrop
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 4205-4208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBackBtnClicked]
GuideEvtLogic.OnBackBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBackBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtBackBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4210-4225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSelectedDepartmentIdChanged]
GuideEvtLogic.OnSelectedDepartmentIdChanged = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "_OnSelectedDepartmentIdChanged"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 == 2 then
    L1_1 = _UPVALUE1_.EGuideEvent
    L1_1 = L1_1.evtGuideShopChooseOpenFinish
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  elseif A0_1 == 1 then
    L1_1 = _UPVALUE1_.EGuideEvent
    L1_1 = L1_1.evtGuideQuestChapterLoadFinish
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
    L1_1 = _UPVALUE2_.IsHD
    L1_1 = L1_1()
    if L1_1 then
    else
      L1_1 = {}
      L2_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
      L3_1 = _UPVALUE1_.EGuideStage
      L3_1 = L3_1.firstOpenQuest
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = _UPVALUE2_.table
        L2_1 = L2_1.insert
        L3_1 = L1_1
        L4_1 = _UPVALUE1_.TableGuideStageConfig
        L5_1 = _UPVALUE1_.EGuideStage
        L5_1 = L5_1.firstOpenQuest
        L4_1 = L4_1[L5_1]
        L2_1(L3_1, L4_1)
      end
      L2_1 = _UPVALUE3_.TryStartGuideStage
      L3_1 = L1_1
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 4227-4232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpExpUpShow]
GuideEvtLogic.OnMpExpUpShow = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnMpExpUpShow"
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE1_.TryInsertIfMeetGuideStageStartCondition
  L2_1 = L0_1
  L3_1 = _UPVALUE2_.EGuideStage
  L3_1 = L3_1.mpExpUp
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 4234-4236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpWeaponExpUpShow]
GuideEvtLogic.OnMpWeaponExpUpShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpWeaponExpUpShow"
  L0_1(L1_1)
end

-- Original source =?, lines 4238-4248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpPresetPanelShow]
GuideEvtLogic.OnMpPresetPanelShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpPresetPanelShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnMpPresetPanelShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4250-4253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpPresetPanelHide]
GuideEvtLogic.OnMpPresetPanelHide = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpPresetPanelHide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnMpPresetPanelHide
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4256-4259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblyMainPanelRentalBtnClicked]
GuideEvtLogic.OnAssemblyMainPanelRentalBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblyMainPanelRentalBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAssemblyMainPanelRentalBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4262-4274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySelectionMPMainShow]
GuideEvtLogic.OnAssemblySelectionMPMainShow = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnAssemblySelectionMPMainShow"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.ESlotType
    L1_1 = L1_1.MP_MainWeapon
    if A0_1 ~= L1_1 then
      L1_1 = _UPVALUE1_.ESlotType
      L1_1 = L1_1.MP_SecondaryWeapon
      if A0_1 ~= L1_1 then
        goto lbl_21
      end
    end
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtOnAssemblySelectionMPMainShow
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
    ::lbl_21::
    L1_1 = _UPVALUE1_.ESlotType
    L1_1 = L1_1.MP_ArmedForceTDMProp
    if A0_1 == L1_1 then
      L1_1 = _UPVALUE2_.EGuideEvent
      L1_1 = L1_1.evtOnAssemblyMPMainShowArmedforcedItem
      L2_1 = L1_1
      L1_1 = L1_1.Invoke
      L1_1(L2_1)
    end
  else
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtOnAssemblySelectionMPMainShow
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
end

-- Original source =?, lines 4276-4279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySelectionMPMainHide]
GuideEvtLogic.OnAssemblySelectionMPMainHide = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblySelectionMPMainHide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnAssemblySelectionMPMainHide
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4281-4283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySelectionMainShow]
GuideEvtLogic.OnAssemblySelectionMainShow = function()
  local L0_1, L1_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtOnAssemblySelectionMainShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4285-4288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPostAssemblySelectionRefreshEquipmentBtnState]
GuideEvtLogic.OnPostAssemblySelectionRefreshEquipmentBtnState = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnPostAssemblySelectionRefreshBtnState"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnPostAssemblySelectionRefreshEquipmentBtnState
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4290-4293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySelectionMainSelectFirstItemDone]
GuideEvtLogic.OnAssemblySelectionMainSelectFirstItemDone = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSelectFirstItemDone"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnAssemblySelectionMainSelectFirstItemDone
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4296-4307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblyRentalMainPanelOnShowBegin]
GuideEvtLogic.OnAssemblyRentalMainPanelOnShowBegin = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblyRentalMainPanleOnShowBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAssemblyRentalMainPanelOnShowBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = {}
  L1_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
  L2_1 = _UPVALUE1_.EGuideStage
  L2_1 = L2_1.solCustomVoucher
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE3_.CanStartSolCustomVoucherGuide
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE4_.table
      L1_1 = L1_1.insert
      L2_1 = L0_1
      L3_1 = _UPVALUE1_.TableGuideStageConfig
      L4_1 = _UPVALUE1_.EGuideStage
      L4_1 = L4_1.solCustomVoucher
      L3_1 = L3_1[L4_1]
      L1_1(L2_1, L3_1)
    end
  end
  L1_1 = _UPVALUE2_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 4308-4311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblyRentalMainPanelOnHideBegin]
GuideEvtLogic.OnAssemblyRentalMainPanelOnHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblyRentalMainPanleOnHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtAssemblyRentalMainPanelOnHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4313-4316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWeaponUpgradeBtnClicked]
GuideEvtLogic.OnWeaponUpgradeBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWeaponUpgradeBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnWeaponUpgradeBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4318-4325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWeaponUpgradeUIShow]
GuideEvtLogic.OnWeaponUpgradeUIShow = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnWeaponUpgradeUIShow"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 then
    L1_1 = _UPVALUE1_.EGuideEvent
    L1_1 = L1_1.evtOnWeaponUpgradeUIShowLevelMax
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  else
    L1_1 = _UPVALUE1_.EGuideEvent
    L1_1 = L1_1.evtOnWeaponUpgradeUIShow
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
end

-- Original source =?, lines 4327-4330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWeaponUpgradeUIHide]
GuideEvtLogic.OnWeaponUpgradeUIHide = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWeaponUpgradeUIHide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnWeaponUpgradeUIHide
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4332-4335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWeaponUpgradePanelBtnClicked]
GuideEvtLogic.OnWeaponUpgradePanelBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWeaponUpgradePanelBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnWeaponUpgradePanelBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4337-4340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWeaponUpgradeSuccessShow]
GuideEvtLogic.OnWeaponUpgradeSuccessShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWeaponUpgradeSuccessShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnWeaponUpgradeSuccessShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4342-4345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWeaponUpgradeSuccessHide]
GuideEvtLogic.OnWeaponUpgradeSuccessHide = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWeaponUpgradeSuccessHide"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnWeaponUpgradeSuccessHide
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4347-4350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnGunsmithUpgradeItemOperated]
GuideEvtLogic.OnGunsmithUpgradeItemOperated = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnGunsmithUpgradeItemOperated"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtGunsmithUpgradeItemOperated
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4353-4356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnUseItemBtnClicked]
GuideEvtLogic.OnUseItemBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnUseItemBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnUseItemBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4358-4361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnWeaponUpgradeSuccessPanelBtnClicked]
GuideEvtLogic.OnWeaponUpgradeSuccessPanelBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnWeaponUpgradeSuccessPanelBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnWeaponUpgradeSuccessPanelSelectAllClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4363-4366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySelectionOutAnimBegin]
GuideEvtLogic.OnAssemblySelectionOutAnimBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnAssemblySelectionOutAnimBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnAssemblySelectionOutAnimBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4368-4376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblyWeaponClicked]
GuideEvtLogic.OnAssemblyWeaponClicked = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnAssemblyWeaponClicked"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.ESlotType
  L1_1 = L1_1.MP_MainWeapon
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtOnAssemblyMainWeaponClicked
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE2_.EGuideEvent
  L1_1 = L1_1.evtOnAssemblyWeaponClicked
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 4378-4380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnAssemblySelectionRepairBtnClicked]
GuideEvtLogic.OnAssemblySelectionRepairBtnClicked = function()
  local L0_1, L1_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtOnAssemblySelectionRepairBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4383-4393.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBeginMpSettlementPop]
GuideEvtLogic.OnBeginMpSettlementPop = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBeginMpSettlementPop"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.IsHD
  L0_1 = L0_1()
  if L0_1 then
  else
  end
end

-- Original source =?, lines 4395-4405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEndMpSettlementPop]
GuideEvtLogic.OnEndMpSettlementPop = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnEndMpSettlementPop"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtEndMpSettlementPop
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE2_.EGameFlowStageType
  L1_1 = L1_1.Lobby
  if L0_1 == L1_1 then
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1.bMpSettlementPopEnd = true
    L1_1 = _UPVALUE3_._TryStartMpMainGuide
    L2_1 = "OnEndMpSettlementPop"
    L1_1(L2_1)
  end
end

-- Original source =?, lines 4408-4411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBeginSolSettlementPop]
GuideEvtLogic.OnBeginSolSettlementPop = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnBeginSolSettlementPop"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.AddPauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.SolSettlementPop
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 4413-4423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEndSolSettlementPop]
GuideEvtLogic.OnEndSolSettlementPop = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "_OnEndSolSettlementPop"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ReducePauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.SolSettlementPop
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckMainFlowSOL
  L3_1 = L0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1.bSolSettlementPopEnd = true
    L1_1 = _UPVALUE2_.OnGuideOpenSafehouse
    L2_1 = "OnEndSolSettlementPop"
    L1_1(L2_1)
  end
end

-- Original source =?, lines 4425-4428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEndAllSettlementPop]
GuideEvtLogic.OnEndAllSettlementPop = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnEndAllSettlementPop"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.ClearCachedSettlementData
  L0_1()
end

-- Original source =?, lines 4431-4434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSettlementPreStart]
GuideEvtLogic.OnSettlementPreStart = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnSettlementPreStart -> CacheSettlementData"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.CacheSettlementData
  L0_1()
end

-- Original source =?, lines 4437-4440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnEndWeaponUpgradePop]
GuideEvtLogic.OnEndWeaponUpgradePop = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnEndWeaponUpgradePop"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtEndWeaponUpgradePop
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4442-4445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnLootingCarryItemFail]
GuideEvtLogic.OnLootingCarryItemFail = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnLootingCarryItemFail"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtCarryItemFail
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4448-4462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnInventoryManagerRepData]
GuideEvtLogic.OnInventoryManagerRepData = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.GetPlayerGainValue
  L0_1 = L0_1(L1_1)
  L1_1 = Module
  L1_1 = L1_1.Guide
  L1_1 = L1_1.Field
  L1_1 = L1_1.lootingInGameOpenState
  L2_1 = _UPVALUE1_
  L3_1 = "_OnInvMgrRepData cur gain: "
  L4_1 = L0_1
  L5_1 = " bLootUIOpen: "
  L6_1 = L1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = {}
  L3_1 = Module
  L3_1 = L3_1.Guide
  L3_1 = L3_1.Config
  L3_1 = L3_1.SOLEscapeGuide
  L3_1 = L3_1.earnsAmount
  if L0_1 > L3_1 then
    L3_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L4_1 = _UPVALUE3_.EGuideStage
    L4_1 = L4_1.solEscapePath
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE3_.TableGuideStageConfig
      L6_1 = _UPVALUE3_.EGuideStage
      L6_1 = L6_1.solEscapePath
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE2_.TryStartGuideStage
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 4465-4468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSDKCommonTipOpen]
GuideEvtLogic.OnSDKCommonTipOpen = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnSDKCommonTipOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.AddPauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.SDKCommonTip
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 4470-4473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSDKCommonTipClose]
GuideEvtLogic.OnSDKCommonTipClose = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnSDKCommonTipClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ReducePauseGuideUINum
  L2_1 = _UPVALUE1_.EPauseGuideUIKey
  L2_1 = L2_1.SDKCommonTip
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 4478-4520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_TryStartMpMainGuide]
GuideEvtLogic.TryStartMpMainGuide = function(...)
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = _ENV
  L1_1 = "_TryStartMpMainGuide exInfo:"
  L2_1 = (...)
  L3_1 = "plat"
  L4_1 = _UPVALUE1_.IsBuildRegionGA
  L4_1 = L4_1()
  L5_1 = _UPVALUE1_.IsBuildRegionGlobal
  L5_1 = L5_1()
  L6_1 = "IsHD"
  L7_1 = _UPVALUE1_.IsHD
  L7_1 = L7_1()
  L8_1 = "settlementEnd"
  L9_1 = _UPVALUE1_.Module
  L9_1 = L9_1.Guide
  L9_1 = L9_1.Field
  L9_1 = L9_1.bMpSettlementPopEnd
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Tournament
  L1_1 = L0_1
  L0_1 = L0_1.GetIsShowingSeasonRestartWindow
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = _UPVALUE2_
    L1_1 = "_TryStartMpMainGuide: Tournament season restart window is showing, skip"
    L0_1(L1_1)
    return
  end
  L0_1 = {}
  L1_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
  L2_1 = L0_1
  L3_1 = _UPVALUE4_.EGuideStage
  L3_1 = L3_1.mpArmedForceItem
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1 = L1_1.bMpSettlementPopEnd
    if L1_1 then
      L1_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
      L2_1 = L0_1
      L3_1 = _UPVALUE4_.EGuideStage
      L3_1 = L3_1.mpAssembly
      L1_1(L2_1, L3_1)
      L1_1 = _UPVALUE3_.IsMpRankUnlock
      L1_1 = L1_1()
      if L1_1 then
        L1_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
        L2_1 = L0_1
        L3_1 = _UPVALUE4_.EGuideStage
        L3_1 = L3_1.mpRank
        L1_1(L2_1, L3_1)
      end
    end
  else
    L1_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
    L2_1 = L0_1
    L3_1 = _UPVALUE4_.EGuideStage
    L3_1 = L3_1.mpInfoIntro
    L1_1(L2_1, L3_1)
    L1_1 = _UPVALUE3_.IsMpRankUnlock
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
      L2_1 = L0_1
      L3_1 = _UPVALUE4_.EGuideStage
      L3_1 = L3_1.mpRank
      L1_1(L2_1, L3_1)
    end
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L1_1 = L1_1.bMpSettlementPopEnd
    if L1_1 then
      L1_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
      L2_1 = L0_1
      L3_1 = _UPVALUE4_.EGuideStage
      L3_1 = L3_1.mpAssembly
      L1_1(L2_1, L3_1)
      L1_1 = _UPVALUE1_.IsBuildRegionGA
      L1_1 = L1_1()
      if not L1_1 then
        L1_1 = _UPVALUE1_.IsBuildRegionGlobal
        L1_1 = L1_1()
        if not L1_1 then
          goto lbl_110
        end
      end
      L1_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
      L2_1 = _UPVALUE4_.EGuideStage
      L2_1 = L2_1.mpFailedOrQuit
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = _UPVALUE5_.NeedMpQuitOrFailedGuide
        L1_1 = L1_1()
        if L1_1 then
          L1_1 = _UPVALUE1_.table
          L1_1 = L1_1.insert
          L2_1 = L0_1
          L3_1 = _UPVALUE4_.TableGuideStageConfig
          L4_1 = _UPVALUE4_.EGuideStage
          L4_1 = L4_1.mpFailedOrQuit
          L3_1 = L3_1[L4_1]
          L1_1(L2_1, L3_1)
        end
      end
    end
  end
  ::lbl_110::
  L1_1 = _UPVALUE3_.TryStartGuideStage
  L2_1 = L0_1
  L1_1(L2_1)
end

-- Original source =?, lines 4523-4526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnTournamentMainUIShow]
GuideEvtLogic.OnTournamentMainUIShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnTournamentMainUIShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtTournamentMainUIShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4528-4531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnOpenRankRewardPanelBtnClicked]
GuideEvtLogic.OnOpenRankRewardPanelBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnOpenRankRewardPanelBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOpenRankRewardPanelBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4533-4556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpRankSettlementShow]
GuideEvtLogic.OnMpRankSettlementShow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L1_1 = L0_1
  L0_1 = L0_1.GetTDMData
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1 or L1_1
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.TDMData
    L1_1 = L1_1(L2_1)
  end
  L2_1 = false
  if L1_1 then
    L3_1 = L1_1.rank_shields
    if L3_1 then
      L3_1 = next
      L4_1 = L1_1.rank_shields
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L2_1 = true
      end
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "_OnMpRankSettlementShow"
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  if L2_1 then
    L3_1 = DFHD_LUA
    if L3_1 == 1 then
      L3_1 = {}
      L4_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
      L5_1 = _UPVALUE3_.EGuideStage
      L5_1 = L5_1.mpRankScoreSettlement
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L4_1 = table
        L4_1 = L4_1.insert
        L5_1 = L3_1
        L6_1 = _UPVALUE3_.TableGuideStageConfig
        L7_1 = _UPVALUE3_.EGuideStage
        L7_1 = L7_1.mpRankScoreSettlement
        L6_1 = L6_1[L7_1]
        L4_1(L5_1, L6_1)
      end
      L4_1 = _UPVALUE2_.TryStartGuideStage
      L5_1 = L3_1
      L4_1(L5_1)
    else
      L3_1 = {}
      L4_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
      L5_1 = _UPVALUE3_.EGuideStage
      L5_1 = L5_1.mpRankScoreSettlement
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L4_1 = table
        L4_1 = L4_1.insert
        L5_1 = L3_1
        L6_1 = _UPVALUE3_.TableGuideStageConfig
        L7_1 = _UPVALUE3_.EGuideStage
        L7_1 = L7_1.mpRankScoreSettlement
        L6_1 = L6_1[L7_1]
        L4_1(L5_1, L6_1)
      end
      L4_1 = _UPVALUE2_.TryStartGuideStage
      L5_1 = L3_1
      L4_1(L5_1)
    end
  end
end

-- Original source =?, lines 4558-4561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpRankSettlementInAnimFin]
GuideEvtLogic.OnMpRankSettlementInAnimFin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpRankSettlementInAnimFin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtMpRankSettlementInAnimFin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4563-4566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMpRankSettlementClose]
GuideEvtLogic.OnMpRankSettlementClose = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMpRankSettlementClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtMpRankSettlementClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4568-4581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSolRankSettlementShow]
GuideEvtLogic.OnSolRankSettlementShow = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Server
  L0_1 = L0_1.SettlementServer
  L1_1 = L0_1
  L0_1 = L0_1.GetCachedSOLData
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1 or L1_1
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.IsRankShieldTriggered
    L1_1 = L1_1(L2_1)
  end
  L2_1 = _UPVALUE1_
  L3_1 = "_OnSolRankSettlementShow"
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  if L1_1 then
    L2_1 = {}
    L3_1 = _UPVALUE2_.CheckMeetGuideStageStartCondition
    L4_1 = _UPVALUE3_.EGuideStage
    L4_1 = L4_1.solFirstRankProtection
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = Module
      L3_1 = L3_1.Guide
      L3_1 = L3_1.Field
      L4_1 = L3_1
      L3_1 = L3_1.AddIgnorePauseUINum
      L5_1 = EPauseGuideIgnoreKey
      L5_1 = L5_1.SolRankSettlement
      L3_1(L4_1, L5_1)
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE3_.TableGuideStageConfig
      L6_1 = _UPVALUE3_.EGuideStage
      L6_1 = L6_1.solFirstRankProtection
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
    L3_1 = _UPVALUE2_.TryStartGuideStage
    L4_1 = L2_1
    L3_1(L4_1)
  end
end

-- Original source =?, lines 4583-4588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSolRankSettlementClose]
GuideEvtLogic.OnSolRankSettlementClose = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "_OnSolRankSettlementClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Guide
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ReduceIgnorePauseUINum
  L2_1 = _UPVALUE1_.EPauseGuideIgnoreKey
  L2_1 = L2_1.SolRankSettlement
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_.EGuideEvent
  L0_1 = L0_1.evtSolRankSettlementClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4592-4601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMarketMainPanelTabChanged]
GuideEvtLogic.OnMarketMainPanelTabChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "_OnMarketMainPanelTabChanged"
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = {}
  L3_1 = _UPVALUE1_.EMarketSubPageType
  L3_1 = L3_1.MysticalSkin
  if A0_1 == L3_1 then
    L3_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L4_1 = L2_1
    L5_1 = _UPVALUE3_.EGuideStage
    L5_1 = L5_1.mysticalSkin
    L3_1(L4_1, L5_1)
  else
    L3_1 = _UPVALUE1_.EMarketSubPageType
    L3_1 = L3_1.MysticalPendant
    if A0_1 == L3_1 then
      L3_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
      L4_1 = L2_1
      L5_1 = _UPVALUE3_.EGuideStage
      L5_1 = L5_1.mysticalHangingMarket
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE2_.TryStartGuideStage
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 4603-4605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMarketSkinPageOnShowBegin]
GuideEvtLogic.OnMarketSkinPageOnShowBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnMarketSkinPageOnShowBegin"
  L0_1(L1_1)
end

-- Original source =?, lines 4607-4609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnMarketSkinPageOnHideBegin]
GuideEvtLogic.OnMarketSkinPageOnHideBegin = function()
  local L0_1, L1_1
  L0_1 = EGuideEvent
  L0_1 = L0_1.evtMarketSkinHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4611-4614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnQuestMainPanelOnHideBegin]
GuideEvtLogic.OnQuestMainPanelOnHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnQuestMainPanelOnHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtQuestMainPanelHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4617-4636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSOLUsedHeroIdChanged]
GuideEvtLogic.OnSOLUsedHeroIdChanged = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "OnUsedHeroIdChanged"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.CheckMainFlowSOL
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.GetCurrentGameFlow
    L3_1, L4_1, L5_1, L6_1 = L3_1(L4_1)
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    if L1_1 then
      L1_1 = _UPVALUE1_.Facade
      L1_1 = L1_1.GameFlowManager
      L2_1 = L1_1
      L1_1 = L1_1.GetCurrentSubStage
      L1_1 = L1_1(L2_1)
      L2_1 = _UPVALUE1_.ESubStage
      L2_1 = L2_1.HallMatch
      if L1_1 == L2_1 then
        L2_1 = _UPVALUE2_
        L3_1 = "OnGuideOpenSafehouse cur stage is match"
        L2_1(L3_1)
        return
      end
      L2_1 = _UPVALUE3_.HeroSkillGuideHeroId
      if A0_1 == L2_1 then
        L2_1 = {}
        L3_1 = _UPVALUE4_.CheckMeetGuideStageStartCondition
        L4_1 = _UPVALUE3_.EGuideStage
        L4_1 = L4_1.solHeroFirstSelectShepHerdb
        L3_1 = L3_1(L4_1)
        if L3_1 then
          L3_1 = _UPVALUE1_.table
          L3_1 = L3_1.insert
          L4_1 = L2_1
          L5_1 = _UPVALUE3_.TableGuideStageConfig
          L6_1 = _UPVALUE3_.EGuideStage
          L6_1 = L6_1.solHeroFirstSelectShepHerdb
          L5_1 = L5_1[L6_1]
          L3_1(L4_1, L5_1)
        end
        L3_1 = _UPVALUE4_.TryStartGuideStage
        L4_1 = L2_1
        L3_1(L4_1)
      end
    end
  end
end

-- Original source =?, lines 4638-4641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnHeroSkillVideoPanelShow]
GuideEvtLogic.OnHeroSkillVideoPanelShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "OnHeroSkillVideoPanelShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnHeroSkillVideoPanelShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4643-4646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnHeroListTopPanelOnShowBegin]
GuideEvtLogic.OnHeroListTopPanelOnShowBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "OnHeroListTopPanelOnShowBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtHeroListTopPanelOnShowBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4648-4672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnHeroItemClicked]
GuideEvtLogic.OnHeroItemClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "OnHeroItemClicked"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtOnHeroItemClicked
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE1_.HeroSkillGuideHeroId
    if L1_1 ~= A0_1 then
      L1_1 = _UPVALUE1_.EGuideEvent
      L1_1 = L1_1.evtHeroChangeToNonGuideHeroItem
      L2_1 = L1_1
      L1_1 = L1_1.Invoke
      L1_1(L2_1)
    else
    end
  else
    L1_1 = _UPVALUE2_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.CheckMainFlowSOL
    L3_1 = _UPVALUE2_.Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.GetCurrentGameFlow
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
    if L1_1 then
      L1_1 = _UPVALUE1_.HeroSkillGuideHeroId
      if A0_1 == L1_1 then
        L1_1 = {}
        L2_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
        L3_1 = _UPVALUE1_.EGuideStage
        L3_1 = L3_1.solHeroFirstSelectShepHerdb
        L2_1 = L2_1(L3_1)
        if L2_1 then
          L2_1 = _UPVALUE2_.table
          L2_1 = L2_1.insert
          L3_1 = L1_1
          L4_1 = _UPVALUE1_.TableGuideStageConfig
          L5_1 = _UPVALUE1_.EGuideStage
          L5_1 = L5_1.solHeroFirstSelectShepHerdb
          L4_1 = L4_1[L5_1]
          L2_1(L3_1, L4_1)
        end
        L2_1 = _UPVALUE3_.TryStartGuideStage
        L3_1 = L1_1
        L2_1(L3_1)
      end
    end
  end
end

-- Original source =?, lines 4674-4677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnHeroViewSkillBtnClicked]
GuideEvtLogic.OnHeroViewSkillBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnHeroViewSkillBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnHeroViewSkillBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4679-4682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnHeroTopSkillPanelShow]
GuideEvtLogic.OnHeroTopSkillPanelShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnHeroTopSkillPanelShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnHeroTopSkillPanelShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4684-4687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnHeroTopSkillPanelClose]
GuideEvtLogic.OnHeroTopSkillPanelClose = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnHeroTopSkillPanelClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnHeroTopSkillPanelClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4689-4692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnHeroShowSkillBtnClicked]
GuideEvtLogic.OnHeroShowSkillBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnHeroShowSkillBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnHeroShowSkillBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4694-4697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRouletteMain_PC_AnimShow]
GuideEvtLogic.OnRouletteMain_PC_AnimShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRouletteMain_PC_AnimShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtOnRouletteMain_PC_AnimShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4699-4702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRankMainPanelShow]
GuideEvtLogic.OnRankMainPanelShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRankMainPanelShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtRankMainPanelShow
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4704-4707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRankMainPanelClose]
GuideEvtLogic.OnRankMainPanelClose = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRankMainPanelClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtRankMainPanelClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4709-4712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRankRewardBtnClicked]
GuideEvtLogic.OnRankRewardBtnClicked = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRankRewardBtnClicked"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtRankRewardBtnClicked
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4714-4748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteMainUIOpen]
GuideEvtLogic.OnBlackSiteMainUIOpen = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentStackUIId
  L0_1 = L0_1(L1_1)
  L1_1 = Module
  L1_1 = L1_1.BlackSite
  L2_1 = L1_1
  L1_1 = L1_1.GetCurTabIdx
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_
  L3_1 = "_OnBlackSiteMainUIOpen"
  L4_1 = L0_1
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.EGuideEvent
  L2_1 = L2_1.evtBlackSiteMainUIOpen
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  L2_1 = IsHD
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  L2_1 = UIName2ID
  L2_1 = L2_1.BlackSiteMainPanel
  if L0_1 ~= L2_1 then
    return
  end
  L2_1 = {}
  L3_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
  L4_1 = L2_1
  L5_1 = _UPVALUE2_.EGuideStage
  L5_1 = L5_1.solBlackSiteUpgrade_WareHouse
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
  L4_1 = _UPVALUE2_.EGuideStage
  L4_1 = L4_1.solBlackSiteUpgrade_AmorPlatform
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE4_.CanStartSolBlackSiteUpgradeAmorPlatformGuide
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE2_.TableGuideStageConfig
      L6_1 = _UPVALUE2_.EGuideStage
      L6_1 = L6_1.solBlackSiteUpgrade_AmorPlatform
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE3_.TryInsertIfMeetGuideStageStartCondition
  L4_1 = L2_1
  L5_1 = _UPVALUE2_.EGuideStage
  L5_1 = L5_1.solBlackSiteProduce_Bullet
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
  L4_1 = _UPVALUE2_.EGuideStage
  L4_1 = L4_1.solBlackSiteProduce_Amor
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE4_.CanStartSolBlackSiteProduceAmorGuide
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE2_.TableGuideStageConfig
      L6_1 = _UPVALUE2_.EGuideStage
      L6_1 = L6_1.solBlackSiteProduce_Amor
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
  L4_1 = _UPVALUE2_.EGuideStage
  L4_1 = L4_1.solBlackSiteUpgrade_CollectionRoom
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE4_.CanStartSolBlackSiteUpgradeCollectionRoomGuide
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE2_.TableGuideStageConfig
      L6_1 = _UPVALUE2_.EGuideStage
      L6_1 = L6_1.solBlackSiteUpgrade_CollectionRoom
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE3_.CheckMeetGuideStageStartCondition
  L4_1 = _UPVALUE2_.EGuideStage
  L4_1 = L4_1.solBlackSiteGameplay_CollectionRoom
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE4_.CanStartSolBlackSiteGameplayCollectionRoomGuide
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = table
      L3_1 = L3_1.insert
      L4_1 = L2_1
      L5_1 = _UPVALUE2_.TableGuideStageConfig
      L6_1 = _UPVALUE2_.EGuideStage
      L6_1 = L6_1.solBlackSiteGameplay_CollectionRoom
      L5_1 = L5_1[L6_1]
      L3_1(L4_1, L5_1)
    end
  end
  L3_1 = _UPVALUE3_.TryStartGuideStage
  L4_1 = L2_1
  L3_1(L4_1)
end

-- Original source =?, lines 4750-4753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteMainUIClose]
GuideEvtLogic.OnBlackSiteMainUIClose = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBlackSiteMainUIClose"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtBlackSiteMainUIClose
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4755-4762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteUpgradeUIOpen]
GuideEvtLogic.OnBlackSiteUpgradeUIOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBlackSiteUpgradeUIOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtBlackSiteUpgradeUIOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._cbOnBlackSiteUpgradeUIOpen
  if L0_1 then
    L0_1 = _UPVALUE2_._cbOnBlackSiteUpgradeUIOpen
    L0_1()
  end
end

-- Original source =?, lines 4764-4767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteUpgradeHideBegin]
GuideEvtLogic.OnBlackSiteUpgradeHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBlackSiteUpgradeHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtBlackSiteUpgradeUIHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4770-4773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteUpgradeConditionsUIOnShowBegin]
GuideEvtLogic.OnBlackSiteUpgradeConditionsUIOnShowBegin = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnBlackSiteUpgradeConditionsUIOnShowBegin"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtBlackSiteUpgradeConditionsUIOnShowBegin
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 4775-4781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteProduceUIOpen]
GuideEvtLogic.OnBlackSiteProduceUIOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBlackSiteProduceUIOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtBlackSiteProduceUIOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._cbOnBlackSiteProduceUIOpen
  if L0_1 then
    L0_1 = _UPVALUE2_._cbOnBlackSiteProduceUIOpen
    L0_1()
  end
end

-- Original source =?, lines 4783-4786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteProduceUIHideBegin]
GuideEvtLogic.OnBlackSiteProduceUIHideBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBlackSiteProduceUIHideBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtBlackSiteProduceUIHideBegin
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4790-4793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteUpgradeItemClicked]
GuideEvtLogic.OnBlackSiteUpgradeItemClicked = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnBlackSiteUpgradeItemClicked"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtBlackSiteUpgradeItemClicked
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 4795-4798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteConstructUIOpen]
GuideEvtLogic.OnBlackSiteConstructUIOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnBlackSiteConstructUIOpen"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.EGuideEvent
  L0_1 = L0_1.evtBlackSiteConstructUIOpen
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 4803-4810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteProduceOpenDevice]
GuideEvtLogic.OnBlackSiteProduceOpenDevice = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnBlackSiteProduceOpenDevice"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtBlackSiteProduceOpenDevice
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 4812-4819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteEntranceItemClicked]
GuideEvtLogic.OnBlackSiteEntranceItemClicked = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnBlackSiteEntranceItemClicked"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.BlackSiteDefine
  L1_1 = L1_1.EBlackSiteEntranceType
  L1_1 = L1_1.Construct
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtBlackSiteEntranceConstructClicked
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  else
    L1_1 = _UPVALUE2_.EGuideEvent
    L1_1 = L1_1.evtBlackSiteEntranceProduceClicked
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L1_1(L2_1)
  end
end

-- Original source =?, lines 4822-4825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnBlackSiteConditionsUpgradeBtnClicked]
GuideEvtLogic.OnBlackSiteConditionsUpgradeBtnClicked = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnBlackSiteConditionsUpgradeBtnClicked"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.EGuideEvent
  L1_1 = L1_1.evtBlackSiteConditionsUpgradeBtnClicked
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 4827-4830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_RealEnterSafeHouse]
GuideEvtLogic.RealEnterSafeHouse = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_RealEnterSafeHouse"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.OnGuideOpenSafehouse
  L0_1()
end

-- Original source =?, lines 4858-4870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnPlayerReturnDailyMatchPopupJumpToSolArmedForce]
GuideEvtLogic.OnPlayerReturnDailyMatchPopupJumpToSolArmedForce = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Server
  L0_1 = L0_1.AccountServer
  L1_1 = L0_1
  L0_1 = L0_1.IsInTeam
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_
  L2_1 = "_OnPlayerReturnDailyMatchPopupJumpToSolArmedForce"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  if L0_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L2_1 = L1_1
  L1_1 = L1_1.MarkOutfitFlowFlag
  L1_1(L2_1)
  L1_1 = {}
  L2_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
  L3_1 = L1_1
  L4_1 = _UPVALUE3_.EGuideStage
  L4_1 = L4_1.solReflowBeginMatchPulling
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.TryStartGuideStage
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 4872-4879.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRewardHeroStuffUnlockPanelMisc]
GuideEvtLogic.OnRewardHeroStuffUnlockPanelMisc = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnRewardHeroStuffUnlockPanelMisc"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 == "OnOpen" then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.AddPauseGuideUINum
    L3_1 = _UPVALUE1_.EPauseGuideUIKey
    L3_1 = L3_1.RewardHeroStuffUnlockPanel
    L1_1(L2_1, L3_1)
  elseif A0_1 == "OnClose" then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.ReducePauseGuideUINum
    L3_1 = _UPVALUE1_.EPauseGuideUIKey
    L3_1 = L3_1.RewardHeroStuffUnlockPanel
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 4881-4888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRewardGestureGainPopMisc]
GuideEvtLogic.OnRewardGestureGainPopMisc = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnRewardGestureGainPopMisc"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 == "OnOpen" then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.AddPauseGuideUINum
    L3_1 = _UPVALUE1_.EPauseGuideUIKey
    L3_1 = L3_1.RewardGestureGainPop
    L1_1(L2_1, L3_1)
  elseif A0_1 == "OnClose" then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.ReducePauseGuideUINum
    L3_1 = _UPVALUE1_.EPauseGuideUIKey
    L3_1 = L3_1.RewardGestureGainPop
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 4890-4897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRewardStuffGainPopMisc]
GuideEvtLogic.OnRewardStuffGainPopMisc = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnRewardStuffGainPopMisc"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 == "OnOpen" then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.AddPauseGuideUINum
    L3_1 = _UPVALUE1_.EPauseGuideUIKey
    L3_1 = L3_1.RewardStuffGainPop
    L1_1(L2_1, L3_1)
  elseif A0_1 == "OnClose" then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Guide
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.ReducePauseGuideUINum
    L3_1 = _UPVALUE1_.EPauseGuideUIKey
    L3_1 = L3_1.RewardStuffGainPop
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 4899-4912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnSandBoxMapViewTabChanged]
GuideEvtLogic.OnSandBoxMapViewTabChanged = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = _ENV
  L4_1 = "_OnSandBoxMapViewTabChanged"
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = {}
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.SandBoxMap
  L4_1 = L4_1.Config
  L4_1 = L4_1.EModeType
  L4_1 = L4_1.Boss
  if A2_1 == L4_1 then
    L4_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
    L5_1 = L3_1
    L6_1 = _UPVALUE3_.EGuideStage
    L6_1 = L6_1.solRebornMode
    L4_1(L5_1, L6_1)
  else
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.SandBoxMap
    L4_1 = L4_1.Config
    L4_1 = L4_1.EModeType
    L4_1 = L4_1.SOLChallenge
    if A2_1 == L4_1 then
      L4_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
      L5_1 = L3_1
      L6_1 = _UPVALUE3_.EGuideStage
      L6_1 = L6_1.solChallengeMatch
      L4_1(L5_1, L6_1)
    else
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.SandBoxMap
      L4_1 = L4_1.Config
      L4_1 = L4_1.EModeType
      L4_1 = L4_1.PeakRank
      if A2_1 == L4_1 then
        L4_1 = _UPVALUE4_.CanStartSOLPeakLegueGuide
        L4_1 = L4_1()
        if L4_1 then
          L4_1 = _UPVALUE2_.TryInsertIfMeetGuideStageStartCondition
          L5_1 = L3_1
          L6_1 = _UPVALUE3_.EGuideStage
          L6_1 = L6_1.solPeakLegue
          L4_1(L5_1, L6_1)
        end
      end
    end
  end
  L4_1 = _UPVALUE2_.TryStartGuideStage
  L5_1 = L3_1
  L4_1(L5_1)
end

-- Original source =?, lines 4914-4917.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnRebornGrowthLineMainPanelOnShow]
GuideEvtLogic.OnRebornGrowthLineMainPanelOnShow = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnRebornGrowthLineMainPanelOnShow"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  L1_1 = _UPVALUE2_.EGuideStage
  L1_1 = L1_1.solRebornPanel
  L0_1(L1_1)
end

-- Original source =?, lines 4918-4921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnFriendSelfDynamicPopOnShowBegin]
GuideEvtLogic.OnFriendSelfDynamicPopOnShowBegin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "_OnFriendSelfDynamicPopOnShowBegin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  L1_1 = _UPVALUE2_.EGuideStage
  L1_1 = L1_1.playerMovementIntro
  L0_1(L1_1)
end

-- Original source =?, lines 4922-4927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:_OnCollectionRoomSwitchFloor]
GuideEvtLogic.OnCollectionRoomSwitchFloor = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_OnCollectionRoomSwitchFloor"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 == -1 then
    L1_1 = _UPVALUE1_
    L2_1 = _UPVALUE2_.EGuideStage
    L2_1 = L2_1.solWeaponRack
    L1_1(L2_1)
  end
end

-- Original source =?, lines 4933-4949.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:InitMsgDispatcher].<upvalue:origInit>
GuideEvtLogic.InitMsgDispatcher = function()
  local L0_1, L1_1, L2_1
  L0_1 = _UPVALUE1_.switch
  L0_1 = L0_1()
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.PlayerReturnDailyMatchPopupJumpToSolArmedForce
  L2_1 = _UPVALUE3_._OnPlayerReturnDailyMatchPopupJumpToSolArmedForce
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.PlayerReturnDailyMatchPopupJumpToMpHall
  L2_1 = _UPVALUE3_._OnPlayerReturnDailyMatchPopupJumpToMpHall
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.CollectionListPanelOnShowBegin
  L2_1 = _UPVALUE3_._OnCollectionListPanelOnShowBegin
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.EvacuationResultInfoNextFlowClicked
  L2_1 = _UPVALUE3_._OnEvacuationResultInfoNextFlowClicked
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.DeathDamageInfoViewOnShow
  L2_1 = _UPVALUE3_._OnDeathDamageInfoViewOnOpen
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.RewardHeroStuffUnlockPanel
  L2_1 = _UPVALUE3_._OnRewardHeroStuffUnlockPanelMisc
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.RewardGestureGainPop
  L2_1 = _UPVALUE3_._OnRewardGestureGainPopMisc
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.RewardStuffGainPop
  L2_1 = _UPVALUE3_._OnRewardStuffGainPopMisc
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.SandBoxMapViewTabChanged
  L2_1 = _UPVALUE3_._OnSandBoxMapViewTabChanged
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.RebornGrowthLineMainPanelOnShow
  L2_1 = _UPVALUE3_._OnRebornGrowthLineMainPanelOnShow
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.FriendSelfDynamicPopOnShowBegin
  L2_1 = _UPVALUE3_._OnFriendSelfDynamicPopOnShowBegin
  L0_1 = L0_1(L1_1, L2_1)
  L0_1 = L0_1.case
  L1_1 = _UPVALUE2_.EGuideMsgSig
  L1_1 = L1_1.CollectionRoomSwitchFloor
  L2_1 = _UPVALUE3_._OnCollectionRoomSwitchFloor
  L0_1 = L0_1(L1_1, L2_1)
  _ENV = L0_1
end

-- Original source =?, lines 4952-4960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideEvtLogic][string:OnGuideMsg].<upvalue:origOnGuideMsg>
GuideEvtLogic.OnGuideMsg = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = {}
  L2_1, L3_1, L4_1, L5_1, L6_1 = ...
  L1_1[1] = L2_1
  L1_1[2] = L3_1
  L1_1[3] = L4_1
  L1_1[4] = L5_1
  L1_1[5] = L6_1
  L2_1 = _ENV
  L3_1 = "_OnGuideMsg "
  L4_1 = A0_1
  L5_1, L6_1 = ...
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE1_.getCallBack
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1
    L4_1, L5_1, L6_1 = ...
    L3_1(L4_1, L5_1, L6_1)
  end
  L3_1 = _UPVALUE2_.EGuideEvent
  L3_1 = L3_1.gdEvtOnGuideMsg
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = A0_1
  L6_1 = ...
  L3_1(L4_1, L5_1, L6_1)
end

return GuideEvtLogic
