-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.RewardField
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardField = {}

-- Original source =?, lines 10-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:Ctor]
RewardField.Ctor = function(A0_1)
  local L1_1
  L1_1 = {}
  A0_1._sysOpenPanelHandleList = L1_1
  L1_1 = {}
  A0_1._showPopUIActionQueue = L1_1
  A0_1._currentPanelHandle = nil
  A0_1._bShowRewardScene = false
  A0_1._bShowTenSceneInMobile = false
  A0_1._bEnablePopUI = true
  L1_1 = {}
  A0_1._bEnableNTFCall = L1_1
  A0_1._bShowRewardScenePure = false
end

-- Original source =?, lines 35-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:OnClearField]
RewardField.OnClearField = function(A0_1)
  local L1_1
  A0_1._bIsLoadng = nil
  A0_1._currentPanelHandle = nil
end

-- Original source =?, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:AddSyetemOpenHandle]
RewardField.AddSyetemOpenHandle = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = A0_1._sysOpenPanelHandleList
  L4_1 = 1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:PopSyetemOpenHandle]
RewardField.PopSyetemOpenHandle = function(A0_1)
  local L1_1, L2_1
  L1_1 = table
  L1_1 = L1_1.remove
  L2_1 = A0_1._sysOpenPanelHandleList
  return L1_1(L2_1)
end

-- Original source =?, lines 53-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:PushShowPopUIAction]
RewardField.PushShowPopUIAction = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = {}
  L3_1.type = A1_1
  L3_1.action = A2_1
  L4_1 = os
  L4_1 = L4_1.clock
  L4_1 = L4_1()
  L3_1.pushTime = L4_1
  L4_1 = _UPVALUE1_
  L5_1 = string
  L5_1 = L5_1.format
  L6_1 = "[dexzhou] RewardField:PushShowPopUIAction type=%s currentHandleValid=%s queueSize=%d actionValid=%s"
  L7_1 = tostring
  L8_1 = A1_1
  L7_1 = L7_1(L8_1)
  L8_1 = tostring
  L9_1 = A0_1._currentPanelHandle
  L9_1 = L9_1 ~= nil
  L8_1 = L8_1(L9_1)
  L9_1 = A0_1._showPopUIActionQueue
  L9_1 = #L9_1
  L10_1 = tostring
  L11_1 = A2_1 ~= nil
  L10_1, L11_1 = L10_1(L11_1)
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L4_1 = table
  L4_1 = L4_1.insert
  L5_1 = A0_1._showPopUIActionQueue
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
  L5_1 = A0_1
  L4_1 = A0_1.SortShowPopUIAction
  L4_1(L5_1)
  L4_1 = A0_1._currentPanelHandle
  if not L4_1 then
    L4_1 = 0.02
    L5_1 = Module
    L5_1 = L5_1.Reward
    L5_1 = L5_1.Config
    L5_1 = L5_1.ESortPopPanelType
    L5_1 = L5_1[A1_1]
    if L5_1 ~= nil then
      L5_1 = Module
      L5_1 = L5_1.Reward
      L5_1 = L5_1.Config
      L5_1 = L5_1.ESortPopPanelType
      L5_1 = L5_1[A1_1]
      L4_1 = L5_1 * 0.002
    end
    L5_1 = Timer
    L5_1 = L5_1.DelayCall
    L6_1 = L4_1
    
    function L7_1()
      local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
      L0_2 = _UPVALUE0_
      L1_2 = string
      L1_2 = L1_2.format
      L2_2 = "[v_dzhanshen] RewardField:PushShowPopUIAction type=%s in delay callback, canPopUp=%s currentHandleValid=%s queueSize=%d"
      L3_2 = tostring
      L4_2 = _UPVALUE2_
      L3_2 = L3_2(L4_2)
      L4_2 = tostring
      L5_2 = A0_1
      L6_2 = L5_2
      L5_2 = L5_2.CheckCanPopUp
      L5_2, L6_2 = L5_2(L6_2)
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = tostring
      L6_2 = A0_1._currentPanelHandle
      L6_2 = L6_2 ~= nil
      L5_2 = L5_2(L6_2)
      L6_2 = A0_1._showPopUIActionQueue
      L6_2 = #L6_2
      L1_2, L2_2, L3_2, L4_2, L5_2, L6_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
      L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2.CheckCanPopUp
      L0_2 = L0_2(L1_2)
      if L0_2 then
        L0_2 = A0_1._currentPanelHandle
        if not L0_2 then
          L0_2 = Facade
          L0_2 = L0_2.UIManager
          L1_2 = L0_2
          L0_2 = L0_2.CloseAllPopUI
          L0_2(L1_2)
          L0_2 = A0_1
          L1_2 = L0_2
          L0_2 = L0_2.PopShowPopUIAction
          L0_2(L1_2)
      end
      else
        L0_2 = _UPVALUE4_
        L1_2 = string
        L1_2 = L1_2.format
        L2_2 = "[dexzhou] RewardField:PushShowPopUIAction type=%s cannot show pop"
        L3_2 = _UPVALUE2_
        L1_2, L2_2, L3_2, L4_2, L5_2, L6_2 = L1_2(L2_2, L3_2)
        L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
      end
    end
    
    L8_1 = A0_1
    L5_1(L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 104-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:PopShowPopUIAction]
RewardField.PopShowPopUIAction = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L6_1 = A0_1
  L5_1 = A0_1.CheckCanPopUp
  L5_1 = L5_1(L6_1)
  L6_1 = _ENV
  L7_1 = _UPVALUE1_.string
  L7_1 = L7_1.format
  L8_1 = "[dexzhou] PopShowPopUIAction  bStopPopup=%s, bAlreadyClosed=%s, bCanPopUp=%s"
  L9_1 = A2_1
  L10_1 = A3_1
  L11_1 = L5_1
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
  L8_1 = A1_1
  L9_1 = A4_1
  L6_1(L7_1, L8_1, L9_1)
  L6_1 = A0_1._bIsLoadng
  if L6_1 == true then
    L6_1 = _UPVALUE2_
    L7_1 = _UPVALUE1_.string
    L7_1 = L7_1.format
    L8_1 = "[dexzhou] RewardField:PopShowPopUIAction blocked by loading state currentHandle=%s queueSize=%d stopPopup=%s alreadyClosed=%s callerUIIns=%s"
    L9_1 = _UPVALUE1_.tostring
    L10_1 = A0_1._currentPanelHandle
    L9_1 = L9_1(L10_1)
    L10_1 = A0_1._showPopUIActionQueue
    L10_1 = #L10_1
    L11_1 = _UPVALUE1_.tostring
    L12_1 = A2_1
    L11_1 = L11_1(L12_1)
    L12_1 = _UPVALUE1_.tostring
    L13_1 = A3_1
    L12_1 = L12_1(L13_1)
    L13_1 = _UPVALUE1_.tostring
    L14_1 = A4_1
    L13_1, L14_1, L15_1, L16_1 = L13_1(L14_1)
    L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L6_1 = nil
    return L6_1
  end
  if A4_1 then
    L6_1 = _UPVALUE1_.isvalid
    L7_1 = A0_1._currentPanelHandle
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L6_1 = _UPVALUE1_.type
      L7_1 = A0_1._currentPanelHandle
      L6_1 = L6_1(L7_1)
      if L6_1 ~= "boolean" then
        L6_1 = A0_1._currentPanelHandle
        L7_1 = L6_1
        L6_1 = L6_1.GetUIIns
        L6_1 = L6_1(L7_1)
        if L6_1 and L6_1 == A4_1 then
          L7_1 = _UPVALUE2_
          L8_1 = _UPVALUE1_.string
          L8_1 = L8_1.format
          L9_1 = "[dexzhou] RewardField:PopShowPopUIAction callerUIIns matched current panel, skip currentHandle=%s queueSize=%d stopPopup=%s alreadyClosed=%s"
          L10_1 = _UPVALUE1_.tostring
          L11_1 = A0_1._currentPanelHandle
          L10_1 = L10_1(L11_1)
          L11_1 = A0_1._showPopUIActionQueue
          L11_1 = #L11_1
          L12_1 = _UPVALUE1_.tostring
          L13_1 = A2_1
          L12_1 = L12_1(L13_1)
          L13_1 = _UPVALUE1_.tostring
          L14_1 = A3_1
          L13_1, L14_1, L15_1, L16_1 = L13_1(L14_1)
          L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
          L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
          L7_1 = nil
          return L7_1
        end
      end
    end
  end
  if L5_1 and A2_1 ~= true then
    if not A1_1 then
      L6_1 = A0_1._showPopUIActionQueue
      L6_1 = #L6_1
      if not (0 < L6_1) then
        goto lbl_287
      end
    end
    if not A1_1 then
      L6_1 = _UPVALUE1_.table
      L6_1 = L6_1.remove
      L7_1 = A0_1._showPopUIActionQueue
      L8_1 = 1
      L6_1 = L6_1(L7_1, L8_1)
      A1_1 = L6_1
    end
    L6_1 = _ENV
    L7_1 = _UPVALUE1_.string
    L7_1 = L7_1.format
    L8_1 = "[dexzhou] RewardField:PopShowPopUIAction type=%s remainingQueue=%d pushElapsed=%s"
    L9_1 = _UPVALUE1_.tostring
    L10_1 = A1_1.type
    L9_1 = L9_1(L10_1)
    L10_1 = A0_1._showPopUIActionQueue
    L10_1 = #L10_1
    L11_1 = A1_1.pushTime
    if L11_1 then
      L11_1 = _UPVALUE1_.string
      L11_1 = L11_1.format
      L12_1 = "%.3fs"
      L13_1 = _UPVALUE1_.os
      L13_1 = L13_1.clock
      L13_1 = L13_1()
      L14_1 = A1_1.pushTime
      L13_1 = L13_1 - L14_1
      L11_1 = L11_1(L12_1, L13_1)
      if L11_1 then
        goto lbl_119
      end
    end
    L11_1 = "N/A"
    ::lbl_119::
    L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
    L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    if A1_1 then
      L6_1 = A1_1.action
      if L6_1 then
        A0_1._bIsLoadng = true
        L6_1 = A1_1.action
        L7_1 = _UPVALUE1_.Module
        L7_1 = L7_1.Reward
        L7_1 = L7_1.Config
        L7_1 = L7_1.Events
        L7_1 = L7_1.evtShowReward
        L8_1 = L7_1
        L7_1 = L7_1.Invoke
        L9_1 = true
        L7_1(L8_1, L9_1)
        L7_1 = A0_1._currentPanelHandle
        if not L7_1 then
          A0_1._currentPanelHandle = true
        end
        if not A3_1 then
          L7_1 = _UPVALUE1_.isvalid
          L8_1 = A0_1._currentPanelHandle
          L7_1 = L7_1(L8_1)
          if L7_1 then
            L7_1 = _UPVALUE1_.type
            L8_1 = A0_1._currentPanelHandle
            L7_1 = L7_1(L8_1)
            if L7_1 ~= "boolean" then
              L7_1 = _UPVALUE1_.Facade
              L7_1 = L7_1.UIManager
              L8_1 = L7_1
              L7_1 = L7_1.CloseUIByHandle
              L9_1 = A0_1._currentPanelHandle
              L7_1(L8_1, L9_1)
            end
          end
        end
        A0_1._bIsLoadng = false
        L7_1 = _UPVALUE1_.Module
        L7_1 = L7_1.CommonBar
        L8_1 = L7_1
        L7_1 = L7_1.SetTopRenderOpacity
        L9_1 = 0
        L7_1(L8_1, L9_1)
        L7_1 = L6_1
        L7_1 = L7_1()
        if L7_1 then
          A0_1._currentPanelHandle = L7_1
        else
          L8_1 = _UPVALUE2_
          L9_1 = _UPVALUE1_.string
          L9_1 = L9_1.format
          L10_1 = "[dexzhou] RewardField:PopShowPopUIAction popAction returned nil type=%s currentHandle=%s queueSize=%d stopPopup=%s alreadyClosed=%s"
          L11_1 = _UPVALUE1_.tostring
          L12_1 = A1_1.type
          L11_1 = L11_1(L12_1)
          L12_1 = _UPVALUE1_.tostring
          L13_1 = A0_1._currentPanelHandle
          L12_1 = L12_1(L13_1)
          L13_1 = A0_1._showPopUIActionQueue
          L13_1 = #L13_1
          L14_1 = _UPVALUE1_.tostring
          L15_1 = A2_1
          L14_1 = L14_1(L15_1)
          L15_1 = _UPVALUE1_.tostring
          L16_1 = A3_1
          L15_1, L16_1 = L15_1(L16_1)
          L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
          L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
        end
        L8_1 = _UPVALUE1_.UGameplayStatics
        L8_1 = L8_1.GetPlayerController
        L9_1 = _UPVALUE1_.GetWorld
        L9_1 = L9_1()
        L10_1 = 0
        L8_1 = L8_1(L9_1, L10_1)
        L9_1 = _UPVALUE1_.isvalid
        L10_1 = L8_1
        L9_1 = L9_1(L10_1)
        if L9_1 then
          L9_1 = L8_1.PlayerStopRequest
          if L9_1 then
            L10_1 = L8_1
            L9_1 = L8_1.PlayerStopRequest
            L9_1(L10_1)
            L10_1 = L8_1
            L9_1 = L8_1.SetClientDisableProcessPlayerInput
            L11_1 = true
            L12_1 = "RewardShowPopUI"
            L9_1(L10_1, L11_1, L12_1)
        end
        else
          L9_1 = _UPVALUE2_
          L10_1 = _UPVALUE1_.string
          L10_1 = L10_1.format
          L11_1 = "[dexzhou] RewardField:PopShowPopUIAction disable input skipped localCtrlValid=%s hasPlayerStopRequest=%s type=%s currentHandle=%s"
          L12_1 = _UPVALUE1_.tostring
          L13_1 = _UPVALUE1_.isvalid
          L14_1 = L8_1
          L13_1, L14_1, L15_1, L16_1 = L13_1(L14_1)
          L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1)
          L13_1 = _UPVALUE1_.tostring
          L14_1 = L8_1 or L14_1
          if L8_1 then
            L14_1 = L8_1.PlayerStopRequest
            L14_1 = L14_1 ~= nil
          end
          L13_1 = L13_1(L14_1)
          L14_1 = _UPVALUE1_.tostring
          L15_1 = A1_1.type
          L14_1 = L14_1(L15_1)
          L15_1 = _UPVALUE1_.tostring
          L16_1 = A0_1._currentPanelHandle
          L15_1, L16_1 = L15_1(L16_1)
          L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
          L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
        end
        return
      end
    end
    L6_1 = _UPVALUE2_
    L7_1 = _UPVALUE1_.string
    L7_1 = L7_1.format
    L8_1 = "[dexzhou] RewardField:PopShowPopUIAction invalid actionInfo type=%s actionValid=%s queueSize=%d stopPopup=%s alreadyClosed=%s"
    L9_1 = _UPVALUE1_.tostring
    L10_1 = A1_1 or L10_1
    if A1_1 then
      L10_1 = A1_1.type
    end
    L9_1 = L9_1(L10_1)
    L10_1 = _UPVALUE1_.tostring
    L11_1 = A1_1 or L11_1
    if A1_1 then
      L11_1 = A1_1.action
      L11_1 = L11_1 ~= nil
    end
    L10_1 = L10_1(L11_1)
    L11_1 = A0_1._showPopUIActionQueue
    L11_1 = #L11_1
    L12_1 = _UPVALUE1_.tostring
    L13_1 = A2_1
    L12_1 = L12_1(L13_1)
    L13_1 = _UPVALUE1_.tostring
    L14_1 = A3_1
    L13_1, L14_1, L15_1, L16_1 = L13_1(L14_1)
    L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  else
    L6_1 = _UPVALUE2_
    L7_1 = _UPVALUE1_.string
    L7_1 = L7_1.format
    L8_1 = "[dexzhou] RewardField:PopShowPopUIAction fallback cleanup canPopUp=%s stopPopup=%s currentHandle=%s queueSize=%d alreadyClosed=%s"
    L9_1 = _UPVALUE1_.tostring
    L11_1 = A0_1
    L10_1 = A0_1.CheckCanPopUp
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L10_1(L11_1)
    L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L10_1 = _UPVALUE1_.tostring
    L11_1 = A2_1
    L10_1 = L10_1(L11_1)
    L11_1 = _UPVALUE1_.tostring
    L12_1 = A0_1._currentPanelHandle
    L11_1 = L11_1(L12_1)
    L12_1 = A0_1._showPopUIActionQueue
    L12_1 = #L12_1
    L13_1 = _UPVALUE1_.tostring
    L14_1 = A3_1
    L13_1, L14_1, L15_1, L16_1 = L13_1(L14_1)
    L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  end
  ::lbl_287::
  L6_1 = _UPVALUE1_.Module
  L6_1 = L6_1.CommonBar
  L7_1 = L6_1
  L6_1 = L6_1.SetTopRenderOpacity
  L8_1 = 1
  L6_1(L7_1, L8_1)
  if not A3_1 then
    L6_1 = _UPVALUE1_.isvalid
    L7_1 = A0_1._currentPanelHandle
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L6_1 = _UPVALUE1_.type
      L7_1 = A0_1._currentPanelHandle
      L6_1 = L6_1(L7_1)
      if L6_1 ~= "boolean" then
        L6_1 = _UPVALUE1_.Facade
        L6_1 = L6_1.UIManager
        L7_1 = L6_1
        L6_1 = L6_1.CloseUIByHandle
        L8_1 = A0_1._currentPanelHandle
        L6_1(L7_1, L8_1)
      end
    end
  end
  A0_1._currentPanelHandle = nil
  L6_1 = _UPVALUE1_.UGameplayStatics
  L6_1 = L6_1.GetPlayerController
  L7_1 = _UPVALUE1_.GetWorld
  L7_1 = L7_1()
  L8_1 = 0
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = _UPVALUE1_.isvalid
  L8_1 = L6_1
  L7_1 = L7_1(L8_1)
  if L7_1 then
    L7_1 = L6_1.PlayerStopRequest
    if L7_1 then
      L8_1 = L6_1
      L7_1 = L6_1.SetClientDisableProcessPlayerInput
      L9_1 = false
      L10_1 = "RewardShowPopUI"
      L7_1(L8_1, L9_1, L10_1)
  end
  else
    L7_1 = _UPVALUE2_
    L8_1 = _UPVALUE1_.string
    L8_1 = L8_1.format
    L9_1 = "[dexzhou] RewardField:PopShowPopUIAction restore input skipped localCtrlValid=%s hasPlayerStopRequest=%s stopPopup=%s alreadyClosed=%s queueSize=%d"
    L10_1 = _UPVALUE1_.tostring
    L11_1 = _UPVALUE1_.isvalid
    L12_1 = L6_1
    L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L11_1(L12_1)
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L11_1 = _UPVALUE1_.tostring
    L12_1 = L6_1 or L12_1
    if L6_1 then
      L12_1 = L6_1.PlayerStopRequest
      L12_1 = L12_1 ~= nil
    end
    L11_1 = L11_1(L12_1)
    L12_1 = _UPVALUE1_.tostring
    L13_1 = A2_1
    L12_1 = L12_1(L13_1)
    L13_1 = _UPVALUE1_.tostring
    L14_1 = A3_1
    L13_1 = L13_1(L14_1)
    L14_1 = A0_1._showPopUIActionQueue
    L14_1 = #L14_1
    L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  end
  L7_1 = _UPVALUE1_.Module
  L7_1 = L7_1.Reward
  L7_1 = L7_1.Config
  L7_1 = L7_1.Events
  L7_1 = L7_1.evtShowReward
  L8_1 = L7_1
  L7_1 = L7_1.Invoke
  L9_1 = false
  L7_1(L8_1, L9_1)
  A0_1._bIsLoadng = false
end

-- Original source =?, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:CheckCanPopUp]
RewardField.CheckCanPopUp = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._bEnablePopUI
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.MatchServer
    L2_1 = L1_1
    L1_1 = L1_1.GetIsWaitForGotoGame
    L1_1 = L1_1(L2_1)
    L1_1 = Module
    L1_1 = L1_1.BattlefieldEntry
    L2_1 = L1_1
    L1_1 = L1_1.IsPlayingIntro
    L1_1 = L1_1(L2_1)
    L1_1 = not L1_1 and L1_1
  end
  return L1_1
end

-- Original source =?, lines 276-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:SortShowPopUIAction]
RewardField.SortShowPopUIAction = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = nil
  L4_1 = ipairs
  L5_1 = A0_1._showPopUIActionQueue
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L8_1.type
    L10_1 = Module
    L10_1 = L10_1.Reward
    L10_1 = L10_1.Config
    L10_1 = L10_1.EShowPopPanelType
    L10_1 = L10_1.InvestigationBoardCluePop
    if L9_1 == L10_1 then
      L3_1 = L8_1
    else
      L9_1 = Module
      L9_1 = L9_1.Reward
      L9_1 = L9_1.Config
      L9_1 = L9_1.ESortPopPanelType
      L10_1 = L8_1.type
      L9_1 = L9_1[L10_1]
      if L9_1 ~= nil then
        L9_1 = table
        L9_1 = L9_1.insert
        L10_1 = L1_1
        L11_1 = L8_1
        L9_1(L10_1, L11_1)
      else
        L9_1 = table
        L9_1 = L9_1.insert
        L10_1 = L2_1
        L11_1 = L8_1
        L9_1(L10_1, L11_1)
      end
    end
  end
  L4_1 = table
  L4_1 = L4_1.sort
  L5_1 = L1_1

  function L6_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = Module
    L2_2 = L2_2.Reward
    L2_2 = L2_2.Config
    L2_2 = L2_2.ESortPopPanelType
    L3_2 = A0_2.type
    L2_2 = L2_2[L3_2]
    L3_2 = Module
    L3_2 = L3_2.Reward
    L3_2 = L3_2.Config
    L3_2 = L3_2.ESortPopPanelType
    L4_2 = A1_2.type
    L3_2 = L3_2[L4_2]
    L2_2 = L2_2 < L3_2
    return L2_2
  end

  L4_1(L5_1, L6_1)
  L4_1 = table
  L4_1 = L4_1.append
  L5_1 = L1_1
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
  if L3_1 then
    L4_1 = table
    L4_1 = L4_1.insert
    L5_1 = L1_1
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
  A0_1._showPopUIActionQueue = L1_1
end

-- Original source =?, lines 302-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:ClearActionByType]
RewardField.ClearActionByType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = ipairs
  L4_1 = A0_1._showPopUIActionQueue
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.type
    if L8_1 ~= A1_1 then
      L8_1 = table
      L8_1 = L8_1.insert
      L9_1 = L2_1
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
    end
  end
  A0_1._showPopUIActionQueue = L2_1
end

-- Original source =?, lines 313-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:HasActionInQueue]
RewardField.HasActionInQueue = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = ipairs
  L3_1 = A0_1._showPopUIActionQueue
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = L6_1.type
    if L7_1 == A1_1 then
      L7_1 = true
      return L7_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 322-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:HasAnyActionInQueue].<upvalue:(*no name)>
RewardField.HasAnyActionInQueue = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = {}
  L2_1 = ipairs
  L3_1 = A0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L1_1[L6_1] = true
  end
  return L1_1
end

-- Original source =?, lines 371-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:HasAnyActionInQueue]
RewardField.HasAnyActionInQueue__L371_391 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = {}
  L3_1 = ipairs
  L4_1 = A0_1._showPopUIActionQueue
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = L2_1
    L10_1 = L7_1.type
    L8_1(L9_1, L10_1)
  end
  L3_1 = _UPVALUE1_
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L4_1 = ipairs
  L5_1 = L2_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L3_1[L8_1]
    if L9_1 then
      L9_1 = true
      return L9_1
    end
  end
  L4_1 = false
  return L4_1
end

-- Original source =?, lines 393-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetCurrentPopHandle]
RewardField.GetCurrentPopHandle = function(A0_1)
  local L1_1
  L1_1 = A0_1._currentPanelHandle
  return L1_1
end

-- Original source =?, lines 397-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:IsCurrentPopHandleValid]
RewardField.IsCurrentPopHandleValid = function(A0_1)
  local L1_1
  L1_1 = A0_1._currentPanelHandle
  L1_1 = L1_1 ~= nil
  return L1_1
end

-- Original source =?, lines 402-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:EnablePopUI]
RewardField.EnablePopUI = function(A0_1, A1_1)
  A0_1._bEnablePopUI = A1_1
end

-- Original source =?, lines 406-408.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:EnableNTFCall]
RewardField.EnableNTFCall = function(A0_1, A1_1, A2_1)
  local L3_1
  L3_1 = A0_1._bEnableNTFCall
  L3_1[A1_1] = A2_1
end

-- Original source =?, lines 410-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetIsNTFCallEnabled]
RewardField.GetIsNTFCallEnabled = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = pairs
  L3_1 = A0_1._bEnableNTFCall
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L5_1 == A1_1 then
      L7_1 = L6_1 == true
      return L7_1
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 419-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetPendingPopUINum]
RewardField.GetPendingPopUINum = function(A0_1)
  local L1_1
  L1_1 = A0_1._showPopUIActionQueue
  L1_1 = #L1_1
  return L1_1
end

-- Original source =?, lines 423-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetPendingPopUINumByType]
RewardField.GetPendingPopUINumByType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = 0
  L3_1 = ipairs
  L4_1 = A0_1._showPopUIActionQueue
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.type
    if L8_1 == A1_1 then
      L2_1 = L2_1 + 1
    end
  end
  return L2_1
end

-- Original source =?, lines 433-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:SetShowRewardScene]
RewardField.SetShowRewardScene = function(A0_1, A1_1)
  A0_1._bShowRewardScene = A1_1
end

-- Original source =?, lines 437-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetShowRewardScene]
RewardField.GetShowRewardScene = function(A0_1)
  local L1_1
  L1_1 = A0_1._bShowRewardScene
  return L1_1
end

-- Original source =?, lines 441-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:SetShowRewardScenePure]
RewardField.SetShowRewardScenePure = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = _UPVALUE1_.string
  L3_1 = L3_1.format
  L4_1 = "RewardField:SetShowRewardScenePure bShowRewardScene=%s"
  L5_1 = _UPVALUE1_.tostring
  L6_1 = A1_1
  L5_1, L6_1 = L5_1(L6_1)
  L3_1, L4_1, L5_1, L6_1 = L3_1(L4_1, L5_1, L6_1)
  L2_1(L3_1, L4_1, L5_1, L6_1)
  A0_1._bShowRewardScenePure = A1_1
end

-- Original source =?, lines 446-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetShowRewardScenePure]
RewardField.GetShowRewardScenePure = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = _UPVALUE1_.string
  L2_1 = L2_1.format
  L3_1 = "RewardField:GetShowRewardScenePure bShowRewardScene=%s"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A0_1._bShowRewardScenePure
  L4_1, L5_1 = L4_1(L5_1)
  L2_1, L3_1, L4_1, L5_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._bShowRewardScenePure
  return L1_1
end

-- Original source =?, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetShowTenSceneInMobile]
RewardField.GetShowTenSceneInMobile = function(A0_1)
  local L1_1
  L1_1 = A0_1._bShowTenSceneInMobile
  return L1_1
end

-- Original source =?, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:SetCurrentStackUILevel]
RewardField.SetCurrentStackUILevel = function(A0_1, A1_1)
  A0_1._stackUILevel = A1_1
end

-- Original source =?, lines 459-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetCurrentStackUILevel]
RewardField.GetCurrentStackUILevel = function(A0_1)
  local L1_1
  L1_1 = A0_1._stackUILevel
  return L1_1
end

-- Original source =?, lines 463-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetPopUIActionQueue]
RewardField.GetPopUIActionQueue = function(A0_1)
  local L1_1
  L1_1 = A0_1._showPopUIActionQueue
  return L1_1
end

-- Original source =?, lines 467-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:GetLastStuffActionWrapper]
RewardField.GetLastStuffActionWrapper = function(A0_1)
  local L1_1
  L1_1 = A0_1._lastStuffActionInfo
  return L1_1
end

-- Original source =?, lines 471-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.RewardField][string:SetLastStuffActionWrapper]
RewardField.SetLastStuffActionWrapper = function(A0_1, A1_1)
  A0_1._lastStuffActionInfo = A1_1
end

return RewardField
