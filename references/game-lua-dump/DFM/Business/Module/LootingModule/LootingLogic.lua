-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.LootingLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingLogic = {}

-- Original source =?, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenPickupPanel].<upvalue:(*no name)>
LootingLogic.OpenPickupPanel = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Looting
  L0_1 = L0_1.Field
  return L0_1
end

-- Original source =?, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:_OnOpenHealthPanel].<upvalue:(*no name)>
LootingLogic.OnOpenHealthPanel = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[LootingLogic]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 74-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:PreCreateUIs]
LootingLogic.PreCreateUIs = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L2_1 = L2_1()
  L3_1 = L2_1
  L2_1 = L2_1.SetCurrentLootUIState
  L4_1 = _UPVALUE1_.ELootUIState
  L4_1 = L4_1.None
  L2_1(L3_1, L4_1)
  L2_1 = _ENV
  L2_1 = L2_1()
  L2_1.bIsPreCreatingUI = true
  L2_1 = _UPVALUE2_.IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE3_.PreCreateUIs_HD
    L3_1 = A0_1
    L4_1 = A1_1
    return L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE4_
  L3_1 = "LootingLogic.PreCreateUIs"
  L2_1(L3_1)
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckMainFlowSOL
  L4_1 = _UPVALUE2_.Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.GetCurrentGameFlow
  L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  if L2_1 then
    L2_1 = _ENV
    L2_1 = L2_1()
    L2_1.bIsCreatingUIForCollectionRoom = true
  end

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L1_2 = _UPVALUE0_
    L2_2 = "LootingLogic.PreCreateUIs fOnPanelMainLoaded"
    L1_2(L2_2)
    L1_2 = _ENV
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.SetMainPanel
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.OnSwitchTab
    L3_2 = _UPVALUE2_.ESOLSelectPanel
    L3_2 = L3_2.Bag
    L1_2(L2_2, L3_2)
    L1_2 = _ENV
    L1_2 = L1_2()
    L1_2 = L1_2.bIsCreatingUIForCollectionRoom
    if not L1_2 then
      L1_2 = _UPVALUE3_.IsLogicLowMemoryDevice
      L1_2 = L1_2()
      if not L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.OnSwitchTab
        L3_2 = _UPVALUE2_.ESOLSelectPanel
        L3_2 = L3_2.Health
        L1_2(L2_2, L3_2)
      end
    end
    L1_2 = _UPVALUE4_.Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.ForceCheckPendingUIParents
    L1_2(L2_2)
    L1_2 = _UPVALUE5_.IsInTestMap
    L1_2 = L1_2()
    if L1_2 then
      L1_2 = _UPVALUE4_.Timer
      L1_2 = L1_2.DelayCall
      L2_2 = 0
      L3_2 = A0_2.Hide
      L4_2 = A0_2
      L5_2 = true
      L6_2 = true
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.Hide
      L3_2 = true
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
    end
    L1_2 = _ENV
    L1_2 = L1_2()
    L1_2.bIsCreatingUIForCollectionRoom = false
    L1_2 = A0_1
    if L1_2 then
      L1_2 = _UPVALUE4_.Module
      L1_2 = L1_2.Preload
      L2_2 = L1_2
      L1_2 = L1_2.NotifyAsyncTaskDone
      L3_2 = A0_1
      L1_2(L2_2, L3_2)
    end
    L1_2 = _UPVALUE7_
    if L1_2 then
      L1_2 = _UPVALUE7_
      L1_2()
    end
  end

  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = _UPVALUE2_.UIName2ID
  L5_1 = L5_1.MobileBagPanel
  L6_1 = L2_1
  L7_1 = nil
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  L4_1 = _ENV
  L4_1 = L4_1()
  L5_1 = L4_1
  L4_1 = L4_1.SetMainPanelHandle
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 120-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:PreCreateUIs_HD]
LootingLogic.PreCreateUIs_HD = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "LootingLogic.PreCreateUIs_HD"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckMainFlowSOL
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.GetCurrentGameFlow
  L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  if L2_1 then
    L2_1 = _UPVALUE2_
    L2_1 = L2_1()
    L2_1.bIsCreatingUIForCollectionRoom = true
  end

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L1_2 = _ENV
    L2_2 = "LootingLogic.PreCreateUIs_HD fOnMainPanelHDLoaded"
    L1_2(L2_2)
    L1_2 = _UPVALUE1_
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.SetMainPanel
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE2_.Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.ForceCheckPendingUIParents
    L1_2(L2_2)
    L1_2 = _UPVALUE3_.IsInTestMap
    L1_2 = L1_2()
    if L1_2 then
      L1_2 = _UPVALUE2_.Timer
      L1_2 = L1_2.DelayCall
      L2_2 = 0
      L3_2 = A0_2.Hide
      L4_2 = A0_2
      L5_2 = true
      L6_2 = true
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.Hide
      L3_2 = true
      L4_2 = true
      L1_2(L2_2, L3_2, L4_2)
    end
    L1_2 = _UPVALUE1_
    L1_2 = L1_2()
    L1_2.bIsCreatingUIForCollectionRoom = false
    L1_2 = A0_1
    if L1_2 then
      L1_2 = _UPVALUE2_.Module
      L1_2 = L1_2.Preload
      L2_2 = L1_2
      L1_2 = L1_2.NotifyAsyncTaskDone
      L3_2 = A0_1
      L1_2(L2_2, L3_2)
    end
    L1_2 = _UPVALUE5_
    if L1_2 then
      L1_2 = _UPVALUE5_
      L1_2()
    end
  end

  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.AsyncShowUI
  L5_1 = _UPVALUE1_.UIName2ID
  L5_1 = L5_1.LootingMainView_HD
  L6_1 = L2_1
  L7_1 = nil
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE2_
  L4_1 = L4_1()
  L5_1 = L4_1
  L4_1 = L4_1.SetMainPanelHandle
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE4_.PreloadCharacterCaptureEnv
  L4_1()
end

-- Original source =?, lines 151-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:PreloadCharacterCaptureEnv]
LootingLogic.PreloadCharacterCaptureEnv = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.CheckIsInFrontEnd
  L0_1 = L0_1(L1_1)
  if L0_1 then
    return
  end
  L0_1 = _UPVALUE1_
  L1_1 = "PreloadCharacterCaptureEnv"
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.Get
  L1_1 = GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L2_1 = L0_1
  L1_1 = L0_1.LoadCaptureEnv
  L3_1 = Module
  L3_1 = L3_1.CommonWidget
  L3_1 = L3_1.Config
  L3_1 = L3_1.DEFAULT_CAPTURE_ENV_PATH_GAME
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 162-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:HandleOtherHUD].<upvalue:(*no name)>
LootingLogic.HandleOtherHUD = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = GetHUD
  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1 = L2_1()
  L3_1 = 0
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_.isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.IsUseNewHUDFramework
  L2_1 = L2_1(L3_1)
  if L2_1 then
    if A0_1 then
      L2_1 = _UPVALUE1_.IsHD
      L2_1 = L2_1()
      if L2_1 then
        L2_1 = _UPVALUE1_.Facade
        L2_1 = L2_1.GameFlowManager
        L3_1 = L2_1
        L2_1 = L2_1.IsInSpectateMode
        L2_1 = L2_1(L3_1)
        if not L2_1 then
          L3_1 = L1_1
          L2_1 = L1_1.MoveToNewLayer
          L4_1 = "LocalPlayerInfo"
          L5_1 = _UPVALUE2_.LargePopup
          L6_1 = 10
          L2_1(L3_1, L4_1, L5_1, L6_1)
        end
        L3_1 = L1_1
        L2_1 = L1_1.MoveToNewLayer
        L4_1 = "BuffAndStaminaViewHD"
        L5_1 = _UPVALUE2_.LargePopup
        L6_1 = 40
        L2_1(L3_1, L4_1, L5_1, L6_1)
      end
      L3_1 = L1_1
      L2_1 = L1_1.MoveToNewLayer
      L4_1 = "ScreenEffectMainHud"
      L5_1 = _UPVALUE2_.LargePopup
      L6_1 = 5
      L2_1(L3_1, L4_1, L5_1, L6_1)
    else
      L2_1 = _UPVALUE1_.IsHD
      L2_1 = L2_1()
      if L2_1 then
        L3_1 = L1_1
        L2_1 = L1_1.ResetToDefaultLayer
        L4_1 = "LocalPlayerInfo"
        L2_1(L3_1, L4_1)
        L3_1 = L1_1
        L2_1 = L1_1.ResetToDefaultLayer
        L4_1 = "BuffAndStaminaViewHD"
        L2_1(L3_1, L4_1)
      end
      L3_1 = L1_1
      L2_1 = L1_1.ResetToDefaultLayer
      L4_1 = "ScreenEffectMainHud"
      L2_1(L3_1, L4_1)
    end
  else
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.GetLayerControllerByType
    L4_1 = _UPVALUE1_.EUILayer
    L4_1 = L4_1.HUD
    L2_1 = L2_1(L3_1, L4_1)
    L4_1 = L2_1
    L3_1 = L2_1.GetHudByName
    L5_1 = "BuffAndStaminaViewPC"
    L3_1 = L3_1(L4_1, L5_1)
    if A0_1 then
      L4_1 = _UPVALUE1_.IsHD
      L4_1 = L4_1()
      if L4_1 then
        L4_1 = _UPVALUE1_.isvalid
        L5_1 = L3_1
        L4_1 = L4_1(L5_1)
        if L4_1 then
          L4_1 = _UPVALUE1_.isvalid
          L6_1 = L3_1
          L5_1 = L3_1.GetCppInst
          L5_1, L6_1, L7_1 = L5_1(L6_1)
          L4_1 = L4_1(L5_1, L6_1, L7_1)
          if L4_1 then
            L5_1 = L2_1
            L4_1 = L2_1.OnMovePanelToLayer
            L6_1 = "BuffAndStaminaViewPC"
            L7_1 = _UPVALUE1_.EHUDBaseZorder
            L7_1 = L7_1.LargePopup
            L4_1(L5_1, L6_1, L7_1)
          end
        end
        L5_1 = L1_1
        L4_1 = L1_1.MovePanelToLayer
        L6_1 = "LocalPlayerInfo"
        L7_1 = _UPVALUE3_.Zorder_LargePopup
        L4_1(L5_1, L6_1, L7_1)
      end
      L5_1 = L1_1
      L4_1 = L1_1.MovePanelToLayer
      L6_1 = "ScreenEffectMainHud"
      L7_1 = _UPVALUE3_.Zorder_LargePopup
      L4_1(L5_1, L6_1, L7_1)
    else
      L4_1 = _UPVALUE1_.IsHD
      L4_1 = L4_1()
      if L4_1 then
        L4_1 = _UPVALUE1_.isvalid
        L5_1 = L3_1
        L4_1 = L4_1(L5_1)
        if L4_1 then
          L4_1 = _UPVALUE1_.isvalid
          L6_1 = L3_1
          L5_1 = L3_1.GetCppInst
          L5_1, L6_1, L7_1 = L5_1(L6_1)
          L4_1 = L4_1(L5_1, L6_1, L7_1)
          if L4_1 then
            L5_1 = L2_1
            L4_1 = L2_1.OnMovePanelToLayer
            L6_1 = "BuffAndStaminaViewPC"
            L7_1 = _UPVALUE1_.EHUDBaseZorder
            L7_1 = L7_1.Common
            L4_1(L5_1, L6_1, L7_1)
          end
        end
        L5_1 = L1_1
        L4_1 = L1_1.MovePanelToLayer
        L6_1 = "LocalPlayerInfo"
        L7_1 = _UPVALUE3_.Zorder_Common
        L4_1(L5_1, L6_1, L7_1)
      end
      L5_1 = L1_1
      L4_1 = L1_1.MovePanelToLayer
      L6_1 = "ScreenEffectMainHud"
      L7_1 = _UPVALUE3_.Zorder_ScreenEffect
      L4_1(L5_1, L6_1, L7_1)
    end
  end
end

-- Original source =?, lines 208-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:HandleOtherHUD]
LootingLogic.HandleOtherHUD__L208_273 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = Facade
  L1_1 = L1_1.LuaFramingManager
  L2_1 = L1_1
  L1_1 = L1_1.RegisterFrameTask
  L3_1 = _UPVALUE1_
  L4_1 = nil
  L5_1 = {}
  L6_1 = A0_1
  L5_1[1] = L6_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.IsUseNewHUDFramework
  L1_1 = L1_1(L2_1)
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 then
    if L1_1 then
      L2_1 = Facade
      L2_1 = L2_1.GameFlowManager
      L3_1 = L2_1
      L2_1 = L2_1.GetNewHUDManager
      L2_1 = L2_1(L3_1)
      if not L2_1 then
        goto lbl_68
      end
      L4_1 = L2_1
      L3_1 = L2_1.GetHudControllerByName
      L5_1 = "LocalPlayerInfo"
      L3_1 = L3_1(L4_1, L5_1)
      if not L3_1 then
        goto lbl_68
      end
      L5_1 = L3_1
      L4_1 = L3_1.SetRenderOpacity
      if A0_1 then
        L6_1 = _UPVALUE2_.PLAYER_INFO_IN_BAG_OPACITY
        if L6_1 then
          goto lbl_38
        end
      end
      L6_1 = 1
      ::lbl_38::
      L4_1(L5_1, L6_1)
    else
      L2_1 = _UPVALUE3_.GetHUD
      L3_1 = GetWorld
      L3_1 = L3_1()
      L4_1 = 0
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L4_1 = L2_1
        L3_1 = L2_1.GetPanel
        L5_1 = "LocalPlayerInfo"
        L3_1 = L3_1(L4_1, L5_1)
        if L3_1 then
          L4_1 = L3_1[1]
          if L4_1 then
            L4_1 = L3_1[1]
            L4_1 = L4_1.SetRenderOpacity
            if L4_1 then
              L4_1 = L3_1[1]
              L5_1 = L4_1
              L4_1 = L4_1.SetRenderOpacity
              if A0_1 then
                L6_1 = _UPVALUE2_.PLAYER_INFO_IN_BAG_OPACITY
                if L6_1 then
                  goto lbl_67
                end
              end
              L6_1 = 1
              ::lbl_67::
              L4_1(L5_1, L6_1)
            end
          end
        end
      end
    end
  end
  ::lbl_68::
  L2_1 = _UPVALUE4_
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.IsStrictSOLMode
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE3_.GetHUD
    L3_1 = GetGameInstance
    L3_1 = L3_1()
    L4_1 = 0
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = isvalid
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 and L1_1 then
      L3_1 = Facade
      L3_1 = L3_1.GameFlowManager
      L4_1 = L3_1
      L3_1 = L3_1.GetNewHUDManager
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L5_1 = L3_1
        L4_1 = L3_1.GetHudControllerByName
        L6_1 = "SettlementHudNew"
        L4_1 = L4_1(L5_1, L6_1)
        if L4_1 then
          L5_1 = L4_1.OnLootingUIShowOrHide
          if L5_1 then
            if A0_1 then
              L5_1 = Facade
              L5_1 = L5_1.GameFlowManager
              L6_1 = L5_1
              L5_1 = L5_1.IsInSpectateMode
              L5_1 = L5_1(L6_1)
              if L5_1 then
                L5_1 = _UPVALUE5_
                L5_1 = L5_1()
                L5_1.bNeedRecoverSpectateUI = true
                L6_1 = L4_1
                L5_1 = L4_1.OnLootingUIShowOrHide
                L7_1 = A0_1
                L5_1(L6_1, L7_1)
              end
            else
              L5_1 = _UPVALUE5_
              L5_1 = L5_1()
              L5_1 = L5_1.bNeedRecoverSpectateUI
              if L5_1 then
                L5_1 = _UPVALUE5_
                L5_1 = L5_1()
                L5_1.bNeedRecoverSpectateUI = false
                L6_1 = L4_1
                L5_1 = L4_1.OnLootingUIShowOrHide
                L7_1 = A0_1
                L5_1(L6_1, L7_1)
              end
            end
          end
        end
      end
      L4_1 = IsHD
      L4_1 = L4_1()
      if not L4_1 then
        if A0_1 then
          L4_1 = Facade
          L4_1 = L4_1.GameFlowManager
          L5_1 = L4_1
          L4_1 = L4_1.IsInSpectateMode
          L4_1 = L4_1(L5_1)
          if L4_1 then
            L4_1 = _UPVALUE5_
            L4_1 = L4_1()
            L4_1.bHasMoveToNewPlayer = true
            L5_1 = L2_1
            L4_1 = L2_1.MoveToNewLayer
            L6_1 = "SystemSettingButton"
            L7_1 = _UPVALUE6_.LargePopup
            L8_1 = 10
            L4_1(L5_1, L6_1, L7_1, L8_1)
            L5_1 = L2_1
            L4_1 = L2_1.RemoveHudOrState
            L6_1 = "SystemSettingButton"
            L7_1 = false
            L8_1 = false
            L4_1(L5_1, L6_1, L7_1, L8_1)
            L5_1 = L2_1
            L4_1 = L2_1.AddHudOrState
            L6_1 = "SystemSettingButton"
            L7_1 = nil
            L8_1 = false
            L4_1(L5_1, L6_1, L7_1, L8_1)
          end
        else
          L4_1 = _UPVALUE5_
          L4_1 = L4_1()
          L4_1 = L4_1.bHasMoveToNewPlayer
          if L4_1 then
            L4_1 = _UPVALUE5_
            L4_1 = L4_1()
            L4_1.bHasMoveToNewPlayer = false
            L5_1 = L2_1
            L4_1 = L2_1.ResetToDefaultLayer
            L6_1 = "SystemSettingButton"
            L4_1(L5_1, L6_1)
            L5_1 = L2_1
            L4_1 = L2_1.RemoveHudOrState
            L6_1 = "SystemSettingButton"
            L7_1 = false
            L8_1 = false
            L4_1(L5_1, L6_1, L7_1, L8_1)
            L5_1 = L2_1
            L4_1 = L2_1.AddHudOrState
            L6_1 = "SystemSettingButton"
            L7_1 = nil
            L8_1 = false
            L4_1(L5_1, L6_1, L7_1, L8_1)
          end
        end
      end
    end
  end
end

-- Original source =?, lines 276-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:InternalOpenMainPanelMobile]
LootingLogic.InternalOpenMainPanelMobile = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = HandleOtherHUD
  L4_1 = true
  L3_1(L4_1)
  L3_1 = _UPVALUE1_.ReportLuaUIShow
  L4_1 = "LootingMainPanel"
  L3_1(L4_1)
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.EnableLifeFunctionFraming
  L5_1 = true
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.LuaFramingManager
  L4_1 = L3_1
  L3_1 = L3_1.UpdateFrameBudgetByCfg
  L5_1 = _UPVALUE2_.EFrameBudgetConfig
  L5_1 = L5_1.LootPanel
  L6_1 = true
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE3_
  L3_1 = L3_1()
  L4_1 = L3_1
  L3_1 = L3_1.GetMainPanel
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_.isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = _UPVALUE3_
    L4_1 = L4_1()
    L5_1 = L4_1
    L4_1 = L4_1.GetMainPanelHandle
    L4_1 = L4_1(L5_1)
    if not L4_1 then
      function L5_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2
        
        L1_2 = _UPVALUE0_.Facade
        L1_2 = L1_2.GameFlowManager
        L2_2 = L1_2
        L1_2 = L1_2.AddHUDState
        L3_2 = "GHS_RealOpenBag"
        L4_2 = nil
        L5_2 = true
        L1_2(L2_2, L3_2, L4_2, L5_2)
        L1_2 = _UPVALUE1_.bIsInCollectionRoom
        if not L1_2 then
          L1_2 = _UPVALUE0_.Module
          L1_2 = L1_2.Looting
          L2_2 = L1_2
          L1_2 = L1_2.IsCreatingUIForCollectionRoom
          L1_2 = L1_2(L2_2)
          if not L1_2 then
            goto lbl_24
          end
        end
        L1_2 = _UPVALUE0_.Facade
        L1_2 = L1_2.GameFlowManager
        L2_2 = L1_2
        L1_2 = L1_2.AddHUDState
        L3_2 = "GHS_CollectionRoomOpenBag"
        L4_2 = nil
        L5_2 = true
        L1_2(L2_2, L3_2, L4_2, L5_2)
        ::lbl_24::
        L1_2 = _UPVALUE2_
        L1_2 = L1_2()
        L2_2 = L1_2
        L1_2 = L1_2.SetMainPanel
        L3_2 = A0_2
        L1_2(L2_2, L3_2)
        L2_2 = A0_2
        L1_2 = A0_2.InitView
        L3_2 = A0_1
        L1_2(L2_2, L3_2)
        L1_2 = A0_1
        L2_2 = A0_2.tabType
        if L1_2 == L2_2 then
          L1_2 = A0_1
          L2_2 = _UPVALUE4_.ESOLSelectPanel
          L2_2 = L2_2.Bag
          if L1_2 == L2_2 then
            L2_2 = A0_2
            L1_2 = A0_2.PlayLootingAnimIn
            L1_2(L2_2)
          end
        end
        L1_2 = _UPVALUE0_.REGION_OVERSEAS
        if L1_2 then
          L1_2 = _OverseaRookieOnLootOpen
          L1_2()
        end
      end
      
      L6_1 = _UPVALUE2_.Facade
      L6_1 = L6_1.UIManager
      L7_1 = L6_1
      L6_1 = L6_1.AsyncShowUI
      L8_1 = _UPVALUE2_.UIName2ID
      L8_1 = L8_1.MobileBagPanel
      L9_1 = L5_1
      L10_1 = nil
      L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
      L4_1 = L6_1
      L6_1 = _UPVALUE3_
      L6_1 = L6_1()
      L7_1 = L6_1
      L6_1 = L6_1.SetMainPanelHandle
      L8_1 = L4_1
      L6_1(L7_1, L8_1)
      L6_1 = _UPVALUE2_.Facade
      L6_1 = L6_1.UIManager
      L7_1 = L6_1
      L6_1 = L6_1.EnableLifeFunctionFraming
      L8_1 = false
      L6_1(L7_1, L8_1)
    end
  else
    L4_1 = _UPVALUE2_.Facade
    L4_1 = L4_1.GameFlowManager
    L5_1 = L4_1
    L4_1 = L4_1.AddHUDState
    L6_1 = "GHS_RealOpenBag"
    L7_1 = nil
    L8_1 = true
    L4_1(L5_1, L6_1, L7_1, L8_1)
    L4_1 = _UPVALUE4_.bIsInCollectionRoom
    if not L4_1 then
      L4_1 = _UPVALUE2_.Module
      L4_1 = L4_1.Looting
      L5_1 = L4_1
      L4_1 = L4_1.IsCreatingUIForCollectionRoom
      L4_1 = L4_1(L5_1)
      if not L4_1 then
        goto lbl_78
      end
    end
    L4_1 = _UPVALUE2_.Facade
    L4_1 = L4_1.GameFlowManager
    L5_1 = L4_1
    L4_1 = L4_1.AddHUDState
    L6_1 = "GHS_CollectionRoomOpenBag"
    L7_1 = nil
    L8_1 = true
    L4_1(L5_1, L6_1, L7_1, L8_1)
    ::lbl_78::
    L5_1 = L3_1
    L4_1 = L3_1.Show
    L4_1(L5_1)
    L5_1 = L3_1
    L4_1 = L3_1.InitView
    L6_1 = A0_1
    L4_1(L5_1, L6_1)
    L4_1 = L3_1.tabType
    if A0_1 == L4_1 then
      L4_1 = _UPVALUE5_.ESOLSelectPanel
      L4_1 = L4_1.Bag
      if A0_1 == L4_1 then
        L5_1 = L3_1
        L4_1 = L3_1.PlayLootingAnimIn
        L4_1(L5_1)
      end
    end
    L4_1 = _UPVALUE2_.REGION_OVERSEAS
    if L4_1 then
      L4_1 = _OverseaRookieOnLootOpen
      L4_1()
    end
    L4_1 = _UPVALUE2_.Facade
    L4_1 = L4_1.UIManager
    L5_1 = L4_1
    L4_1 = L4_1.EnableLifeFunctionFraming
    L6_1 = false
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 334-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:InternalOpenMainPanelHD]
LootingLogic.InternalOpenMainPanelHD = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = HandleOtherHUD
  L4_1 = true
  L3_1(L4_1)
  L3_1 = _UPVALUE1_
  L3_1 = L3_1()
  L4_1 = L3_1
  L3_1 = L3_1.GetMainPanel
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_.isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = _UPVALUE1_
    L4_1 = L4_1()
    L5_1 = L4_1
    L4_1 = L4_1.GetMainPanelHandle
    L4_1 = L4_1(L5_1)
    if not L4_1 then
      function L5_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2
        
        L1_2 = _UPVALUE0_
        L1_2 = L1_2()
        L2_2 = L1_2
        L1_2 = L1_2.SetMainPanel
        L3_2 = A0_2
        L1_2(L2_2, L3_2)
        L2_2 = A0_2
        L1_2 = A0_2.InitPanel
        L3_2 = _UPVALUE1_
        L4_2 = _UPVALUE2_
        L1_2(L2_2, L3_2, L4_2)
        L2_2 = A0_2
        L1_2 = A0_2.SetTab
        L3_2 = A0_1
        L3_2 = L3_2 - 1
        L1_2(L2_2, L3_2)
        L1_2 = _UPVALUE4_.REGION_OVERSEAS
        if L1_2 then
          L1_2 = _OverseaRookieOnLootOpen
          L1_2()
        end
      end
      
      L6_1 = _UPVALUE2_.Facade
      L6_1 = L6_1.UIManager
      L7_1 = L6_1
      L6_1 = L6_1.AsyncShowUI
      L8_1 = _UPVALUE2_.UIName2ID
      L8_1 = L8_1.LootingMainView_HD
      L9_1 = L5_1
      L10_1 = nil
      L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
      L4_1 = L6_1
      L6_1 = _UPVALUE1_
      L6_1 = L6_1()
      L7_1 = L6_1
      L6_1 = L6_1.SetMainPanelHandle
      L8_1 = L4_1
      L6_1(L7_1, L8_1)
    end
  else
    L5_1 = L3_1
    L4_1 = L3_1.InitPanel
    L6_1 = A1_1
    L7_1 = A2_1
    L4_1(L5_1, L6_1, L7_1)
    L5_1 = L3_1
    L4_1 = L3_1.SetTab
    L6_1 = A0_1 - 1
    L4_1(L5_1, L6_1)
    L5_1 = L3_1
    L4_1 = L3_1.Show
    L4_1(L5_1)
    L4_1 = _UPVALUE2_.REGION_OVERSEAS
    if L4_1 then
      L4_1 = _OverseaRookieOnLootOpen
      L4_1()
    end
  end
end

-- Original source =?, lines 369-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:InternalCloseMainPanelMobile].<upvalue:(*no name)>
LootingLogic.InternalCloseMainPanelMobile = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = REGION_OVERSEAS
  if L0_1 then
    L0_1 = _UPVALUE1_._OverseaRookieOnLootClose
    L0_1()
  end
  L0_1 = _UPVALUE1_.HandleOtherHUD
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE2_
  L0_1 = L0_1()
  L1_1 = {}
  L0_1.hasShowForbiddenToCarryOut = L1_1
  L0_1 = _UPVALUE2_
  L0_1 = L0_1()
  L1_1 = L0_1
  L0_1 = L0_1.GetMainPanel
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.Hide
    L1_1(L2_1)
  else
    L1_1 = _UPVALUE2_
    L1_1 = L1_1()
    L2_1 = L1_1
    L1_1 = L1_1.GetMainPanelHandle
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.CancelLoadProcess
      L2_1(L3_1)
      L2_1 = _UPVALUE2_
      L2_1 = L2_1()
      L3_1 = L2_1
      L2_1 = L2_1.SetMainPanelHandle
      L4_1 = nil
      L2_1(L3_1, L4_1)
    end
  end
end

-- Original source =?, lines 388-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:InternalCloseMainPanelMobile]
LootingLogic.InternalCloseMainPanelMobile__L388_397 = function()
  local L0_1, L1_1
  L0_1 = ReportLuaUIClose
  L1_1 = "LootingMainPanel"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.LuaFramingManager
  L1_1 = L0_1
  L0_1 = L0_1.FlushAll
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.LuaFramingManager
  L1_1 = L0_1
  L0_1 = L0_1.ResetFrameBudget
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.CommonWidget
  L1_1 = L0_1
  L0_1 = L0_1.CancelSimulateDrag
  L0_1(L1_1)
  L0_1 = _UPVALUE2_
  L0_1()
end

-- Original source =?, lines 400-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:InternalCloseMainPanelHD]
LootingLogic.InternalCloseMainPanelHD = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L0_1()
end

-- Original source =?, lines 405-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CheckLootStateValid]
LootingLogic.CheckLootStateValid = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = _ENV
  L0_1 = L0_1()
  L1_1 = L0_1
  L0_1 = L0_1.GetMainPanel
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _ENV
    L1_1 = L1_1()
    L2_1 = L1_1
    L1_1 = L1_1.GetMainPanelHandle
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = _UPVALUE2_
      L3_1 = "LootingLogic.CheckLootStateValid blocked because mainPanel is loading"
      L2_1(L3_1)
      L2_1 = false
      return L2_1
    end
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Looting
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentLootUIState
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE3_.ELootUIState
  L2_1 = L2_1.None
  if L1_1 ~= L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "LootingLogic.CheckLootStateValid lootState="
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetIsInGameControlInited
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "LootingLogic.CheckLootStateValid GetIsInGameControlInited failed"
    L2_1(L3_1)
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.IsInSpectateMode
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "LootingLogic.CheckLootStateValid blocked because bIsLiveSpectating = true"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE4_
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.GetGPCharacter
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.IsDead
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L4_1 = L2_1
      L3_1 = L2_1.IsImpendingDeath
      L3_1 = L3_1(L4_1)
      if not L3_1 then
        goto lbl_77
      end
    end
    L3_1 = _UPVALUE2_
    L4_1 = "LootingLogic.CheckLootStateValid character IsDead or IsImpendingDeath"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  ::lbl_77::
  L3_1 = _UPVALUE1_.ipairs
  L4_1 = _UPVALUE3_.HUD_NAMES_TO_STOP_LOOT
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE1_.Facade
    L8_1 = L8_1.GameFlowManager
    L9_1 = L8_1
    L8_1 = L8_1.HasHUDState
    L10_1 = L7_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L8_1 = _UPVALUE2_
      L9_1 = "LootingLogic.CheckLootStateValid has hudstate to stop loot"
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
      return
    end
  end
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 448-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenMainPanel]
LootingLogic.OpenMainPanel = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "LootingLogic.OpenMainPanel"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.IsInSpectateMode
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = _ENV
      L2_1 = "LootingLogic.OpenMainPanel IsInSpectateMode"
      L1_1(L2_1)
      return
    end
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.IsInOBMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.OBOpenLootPanel
    L2_1 = true
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE2_.CheckLootStateValid
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE3_
  L1_1 = L1_1()
  L2_1 = L1_1
  L1_1 = L1_1.SetCurrentLootUIState
  L3_1 = _UPVALUE4_.ELootUIState
  L3_1 = L3_1.LootBag
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.UKismetSystemLibrary
    L1_1 = L1_1.GetConsoleVariableIntValue
    L2_1 = "r.SSR.Quality"
    L1_1 = L1_1(L2_1)
    _UPVALUE5_ = L1_1
    L1_1 = _UPVALUE1_.UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = _UPVALUE1_.GetGameInstance
    L2_1 = L2_1()
    L3_1 = "r.SSR.Quality 0"
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE3_
  L1_1 = L1_1()
  L2_1 = _UPVALUE6_.GetServerTimeSeconds
  L3_1 = _UPVALUE1_.GetGameInstance
  L3_1 = L3_1()
  L2_1 = L2_1(L3_1)
  L1_1.openBagTime = L2_1
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.LootingServer
  L2_1 = L1_1
  L1_1 = L1_1.HasFetchPlayerItems
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.LootingServer
    L2_1 = L1_1
    L1_1 = L1_1.FetchPlayerItems
    L3_1 = false
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE3_
  L1_1 = L1_1()
  L1_1.bIsPreCreatingUI = false
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE2_.InternalOpenMainPanelHD
    L2_1 = A0_1
    L1_1(L2_1)
  else
    L1_1 = _UPVALUE2_.InternalOpenMainPanelMobile
    L2_1 = A0_1
    L1_1(L2_1)
  end
end

-- Original source =?, lines 487-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenBagView]
LootingLogic.OpenBagView = function()
  local L0_1, L1_1
  L0_1 = OpenMainPanel
  L1_1 = _UPVALUE1_.ESOLSelectPanel
  L1_1 = L1_1.Bag
  L0_1(L1_1)
end

-- Original source =?, lines 491-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenHealthView]
LootingLogic.OpenHealthView = function()
  local L0_1, L1_1
  L0_1 = OpenMainPanel
  L1_1 = _UPVALUE1_.ESOLSelectPanel
  L1_1 = L1_1.Health
  L0_1(L1_1)
end

-- Original source =?, lines 495-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenScoreBoardView]
LootingLogic.OpenScoreBoardView = function()
  local L0_1, L1_1
  L0_1 = OpenMainPanel
  L1_1 = _UPVALUE1_.ESOLSelectPanel
  L1_1 = L1_1.Score
  L0_1(L1_1)
end

-- Original source =?, lines 499-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:InternalCloseMainPanel]
LootingLogic.InternalCloseMainPanel = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = StopAutoLoot
  L1_1 = _UPVALUE1_.Loc
  L1_1 = L1_1.BreakAutoLoot
  L0_1(L1_1)
  L0_1 = _UPVALUE2_
  L0_1 = L0_1()
  L1_1 = L0_1
  L0_1 = L0_1.SetCurrentLootUIState
  L2_1 = _UPVALUE1_.ELootUIState
  L2_1 = L2_1.None
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_
  L0_1 = L0_1()
  L0_1.bHasScrollToSearchedItem = false
  L0_1 = _UPVALUE3_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE3_.UKismetSystemLibrary
    L0_1 = L0_1.ExecuteConsoleCommand
    L1_1 = _UPVALUE3_.GetGameInstance
    L1_1 = L1_1()
    L2_1 = "r.SSR.Quality "
    L3_1 = _UPVALUE4_
    L2_1 = L2_1 .. L3_1
    L0_1(L1_1, L2_1)
  end
  L0_1 = _UPVALUE3_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE5_.InternalCloseMainPanelHD
    L0_1()
  else
    L0_1 = _UPVALUE5_.InternalCloseMainPanelMobile
    L0_1()
  end
end

-- Original source =?, lines 515-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CloseBagView]
LootingLogic.CloseBagView = function()
  local L0_1, L1_1
  L0_1 = Module
  L0_1 = L0_1.Looting
  L1_1 = L0_1
  L0_1 = L0_1.StopAllLoots
  L0_1(L1_1)
end

-- Original source =?, lines 519-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OBOpenLootPanel]
LootingLogic.OBOpenLootPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = setdefault
  L2_1 = A0_1
  L3_1 = false
  L1_1 = L1_1(L2_1, L3_1)
  A0_1 = L1_1
  L1_1 = _UPVALUE1_
  L2_1 = "LootingLogic.OBOpenLootPanel"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = EGameFlowStageType
  L2_1 = L2_1.Game
  if L1_1 ~= L2_1 then
    L2_1 = EGameFlowStageType
    L2_1 = L2_1.GameSettlement
    if L1_1 ~= L2_1 then
      L2_1 = _UPVALUE2_
      L3_1 = string
      L3_1 = L3_1.format
      L4_1 = "LootingLogic.OBOpenLootPanel blocked because curGameFlow == %d"
      L5_1 = L1_1
      L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L3_1(L4_1, L5_1)
      L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
      return
    end
  end
  L2_1 = _UPVALUE3_
  L2_1 = L2_1()
  L3_1 = L2_1
  L2_1 = L2_1.IsLootPanelOrBag
  L2_1 = L2_1(L3_1)
  if L2_1 then
    return
  end
  L2_1 = _UPVALUE4_.Get
  L3_1 = GetWorld
  L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L2_1 = L2_1.bIsOBFreeCamera
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "LootingLogic.OBOpenLootPanel blocked because is in OBFreeCamera mode"
    L2_1(L3_1)
    return
  end
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetOBOrLocalPlayerState
  L2_1 = L2_1(L3_1)
  L3_1 = isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = L2_1.PlayerMatchInfo
    L3_1 = L3_1.bMatchOver
    if L3_1 then
      L3_1 = _UPVALUE1_
      L4_1 = "LootingLogic.OBOpenLootPanel blocked because player is match over"
      L3_1(L4_1)
      return
    end
  end
  L3_1 = ipairs
  L4_1 = _UPVALUE5_.HUD_NAMES_TO_STOP_LOOT
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = Facade
    L8_1 = L8_1.GameFlowManager
    L9_1 = L8_1
    L8_1 = L8_1.HasHUDState
    L10_1 = L7_1
    L8_1 = L8_1(L9_1, L10_1)
    if L8_1 then
      L8_1 = _UPVALUE1_
      L9_1 = "LootingLogic.OBOpenLootPanel has hudstate to stop loot"
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
      return
    end
  end
  L3_1 = _UPVALUE3_
  L3_1 = L3_1()
  L4_1 = L3_1
  L3_1 = L3_1.GetMainPanel
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE3_
    L3_1 = L3_1()
    L4_1 = L3_1
    L3_1 = L3_1.GetMainPanelHandle
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = _UPVALUE6_.PreCreateUIs
      L4_1 = nil
      
      function L5_1()
        local L0_2, L1_2, L2_2
        L0_2 = Facade
        L0_2 = L0_2.GameFlowManager
        L1_2 = L0_2
        L0_2 = L0_2.GetOBInvMgr
        L0_2 = L0_2(L1_2)
        L1_2 = _UPVALUE1_
        L1_2 = L1_2()
        L2_2 = L1_2
        L1_2 = L1_2.GetMainPanel
        L1_2 = L1_2(L2_2)
        if L1_2 and L0_2 then
          L1_2 = L0_2.bIsOpenBag
          if L1_2 then
            L1_2 = Facade
            L1_2 = L1_2.GameFlowManager
            L2_2 = L1_2
            L1_2 = L1_2.IsInSpectateMode
            L1_2 = L1_2(L2_2)
            if not L1_2 then
              L1_2 = Server
              L1_2 = L1_2.LootingServer
              L2_2 = L1_2
              L1_2 = L1_2.GetCurrentOBPickupType
              L1_2 = L1_2(L2_2)
              if not L1_2 then
                goto lbl_30
              end
            end
            L1_2 = _UPVALUE2_.OBOpenLootPanel
            L1_2()
          end
        end
        ::lbl_30::
      end
      
      L3_1(L4_1, L5_1)
    end
    return
  end
  L3_1 = Server
  L3_1 = L3_1.LootingServer
  L4_1 = L3_1
  L3_1 = L3_1.GetCurrentOBPickupType
  L3_1 = L3_1(L4_1)
  L4_1 = Server
  L4_1 = L4_1.LootingServer
  L5_1 = L4_1
  L4_1 = L4_1.GetCurrentOBLootObj
  L4_1 = L4_1(L5_1)
  L5_1 = Server
  L5_1 = L5_1.LootingServer
  L6_1 = L5_1
  L5_1 = L5_1.SetCurrentSelectorData
  L7_1 = {}
  L7_1.type = L3_1
  L8_1 = {}
  L9_1 = L4_1
  L8_1[1] = L9_1
  L7_1.interactors = L8_1
  L5_1(L6_1, L7_1)
  if L4_1 then
    L5_1 = _UPVALUE3_
    L5_1 = L5_1()
    L6_1 = L5_1
    L5_1 = L5_1.SetCurrentLootUIState
    L7_1 = _UPVALUE5_.ELootUIState
    L7_1 = L7_1.LootPanel
    L5_1(L6_1, L7_1)
  else
    L5_1 = _UPVALUE3_
    L5_1 = L5_1()
    L6_1 = L5_1
    L5_1 = L5_1.SetCurrentLootUIState
    L7_1 = _UPVALUE5_.ELootUIState
    L7_1 = L7_1.LootBag
    L5_1(L6_1, L7_1)
  end
  L5_1 = _UPVALUE3_
  L5_1 = L5_1()
  L5_1.bOBIsActivelyOpenBag = A0_1
  L5_1 = {}
  L6_1 = L4_1
  L5_1[1] = L6_1
  L6_1 = _UPVALUE3_
  L6_1 = L6_1()
  L6_1 = L6_1.bHasFullUpdateOBData
  if not L6_1 then
    L6_1 = Server
    L6_1 = L6_1.LootingServer
    L7_1 = L6_1
    L6_1 = L6_1.FetchPlayerItems
    L8_1 = false
    L6_1(L7_1, L8_1)
    if L3_1 then
      L6_1 = Server
      L6_1 = L6_1.LootingServer
      L7_1 = L6_1
      L6_1 = L6_1.FullUpdateOBLootingData
      L6_1(L7_1)
    end
    L6_1 = _UPVALUE3_
    L6_1 = L6_1()
    L6_1.bHasFullUpdateOBData = true
  end
  L6_1 = _UPVALUE3_
  L6_1 = L6_1()
  L6_1.bIsPreCreatingUI = false
  L6_1 = IsHD
  L6_1 = L6_1()
  if L6_1 then
    L6_1 = _UPVALUE6_.InternalOpenMainPanelHD
    L7_1 = _UPVALUE5_.ESOLSelectPanel
    L7_1 = L7_1.Bag
    L8_1 = L3_1
    L9_1 = L5_1
    L6_1(L7_1, L8_1, L9_1)
  else
    L6_1 = _UPVALUE6_.InternalOpenMainPanelMobile
    L7_1 = _UPVALUE5_.ESOLSelectPanel
    L7_1 = L7_1.Bag
    L8_1 = L3_1
    L9_1 = L5_1
    L6_1(L7_1, L8_1, L9_1)
  end
end

-- Original source =?, lines 585-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GPMReportOpenLoot]
LootingLogic.GPMReportOpenLoot = function(A0_1)
  local L1_1, L2_1
  if A0_1 then
    L1_1 = _ENV
    L2_1 = "GPMReportOpenLoot true"
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.BeginExtTag
    L2_1 = "EXCLUDE_OpenBag"
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.BeginExclude
    L1_1()
  else
    L1_1 = _ENV
    L2_1 = "GPMReportOpenLoot false"
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.EndExtTag
    L2_1 = "EXCLUDE_OpenBag"
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.EndExclude
    L1_1()
  end
end

-- Original source =?, lines 604-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:_OnToggleLootPanelAction]
LootingLogic.OnToggleLootPanelAction = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "_OnToggleLootPanelAction"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.IsInSpectateMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _ENV
    L2_1 = "_OnToggleLootPanelAction blocked because bIsLiveSpectating = true"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE2_
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.GetGamePlayerMode
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE3_[L1_1]
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE4_
  L2_1 = L2_1()
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentLootUIState
  L2_1 = L2_1(L3_1)
  L3_1 = _ENV
  L4_1 = "_OnToggleLootPanelAction"
  L5_1 = _UPVALUE1_.enum2string
  L6_1 = _UPVALUE5_.ELootUIState
  L7_1 = L2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = _UPVALUE5_.ELootUIState
  L3_1 = L3_1.None
  if L2_1 == L3_1 then
    L3_1 = _UPVALUE6_.OpenMainPanel
    L4_1 = A0_1
    L3_1(L4_1)
  else
    L3_1 = _UPVALUE5_.ELootUIState
    L3_1 = L3_1.LootSearch
    if L2_1 == L3_1 then
    else
      L3_1 = _UPVALUE1_.Module
      L3_1 = L3_1.Looting
      L4_1 = L3_1
      L3_1 = L3_1.StopAllLoots
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 627-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:_OnOpenHealthPanel]
LootingLogic.OnOpenHealthPanel__L627_639 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = _ENV
  L1_1 = "_OnOpenHealthPanel"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.GetGamePlayerMode
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE2_[L0_1]
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE3_
  L1_1 = L1_1()
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentLootUIState
  L1_1 = L1_1(L2_1)
  L2_1 = _ENV
  L3_1 = "_OnOpenHealthPanel"
  L4_1 = _UPVALUE4_.enum2string
  L5_1 = _UPVALUE5_.ELootUIState
  L6_1 = L1_1
  L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1)
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE5_.ELootUIState
  L2_1 = L2_1.None
  if L1_1 == L2_1 then
    L2_1 = _UPVALUE6_.OpenMainPanel
    L3_1 = _UPVALUE5_.ESOLSelectPanel
    L3_1 = L3_1.Health
    L2_1(L3_1)
  end
end

-- Original source =?, lines 641-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:MarkBoxHasSearched]
LootingLogic.MarkBoxHasSearched = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = isvalid
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.GetCharacterInventoryMgr
    L1_1 = L1_1(L2_1)
    L2_1 = isvalid
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = _UPVALUE1_.GetObjectUniqueID
      L3_1 = A0_1
      L2_1 = L2_1(L3_1)
      L4_1 = L1_1
      L3_1 = L1_1.TryMarkBoxHasSearched
      L5_1 = L2_1
      L3_1(L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 651-707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenPickupPanel]
LootingLogic.OpenPickupPanel__L651_707 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = CheckLootStateValid
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  L2_1 = GetLootSelectorData
  L3_1 = A1_1
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.LootingServer
  L4_1 = L3_1
  L3_1 = L3_1.SetCurrentSelectorData
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.EGamePickupType
  L3_1 = L3_1.SceneBox
  if A1_1 ~= L3_1 then
    L3_1 = _UPVALUE1_.EGamePickupType
    L3_1 = L3_1.DropContainer
    if A1_1 ~= L3_1 then
      goto lbl_30
    end
  end
  L3_1 = TlogBoxSearchData
  L4_1 = A0_1[1]
  L3_1(L4_1)
  L3_1 = MarkBoxHasSearched
  L4_1 = A0_1[1]
  L3_1(L4_1)
  goto lbl_40
  ::lbl_30::
  L3_1 = _UPVALUE1_.EGamePickupType
  L3_1 = L3_1.NearbyDeadBody
  if A1_1 == L3_1 then
    L3_1 = TlogDeadbodySearchData
    L4_1 = A0_1[1]
    L3_1(L4_1)
    L3_1 = MarkBoxHasSearched
    L4_1 = A0_1[1]
    L3_1(L4_1)
  end
  ::lbl_40::
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.LootingServer
  L4_1 = L3_1
  L3_1 = L3_1.InitPickupDatas
  L5_1 = A1_1
  L6_1 = A0_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE2_
  L3_1 = L3_1()
  L4_1 = L3_1
  L3_1 = L3_1.SetCurrentLootUIState
  L5_1 = _UPVALUE3_.ELootUIState
  L5_1 = L5_1.LootPanel
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_
  L3_1 = L3_1()
  L4_1 = L3_1
  L3_1 = L3_1.SetCurSearchingBox
  L5_1 = nil
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE1_.UKismetSystemLibrary
    L3_1 = L3_1.GetConsoleVariableIntValue
    L4_1 = "r.SSR.Quality"
    L3_1 = L3_1(L4_1)
    _UPVALUE4_ = L3_1
    L3_1 = _UPVALUE1_.UKismetSystemLibrary
    L3_1 = L3_1.ExecuteConsoleCommand
    L4_1 = _UPVALUE1_.GetGameInstance
    L4_1 = L4_1()
    L5_1 = "r.SSR.Quality 0"
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE2_
  L3_1 = L3_1()
  L4_1 = _UPVALUE5_.GetServerTimeSeconds
  L5_1 = _UPVALUE1_.GetGameInstance
  L5_1, L6_1, L7_1 = L5_1()
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  L3_1.openBagTime = L4_1
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.LootingServer
  L4_1 = L3_1
  L3_1 = L3_1.HasFetchPlayerItems
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = _UPVALUE1_.Server
    L3_1 = L3_1.LootingServer
    L4_1 = L3_1
    L3_1 = L3_1.FetchPlayerItems
    L5_1 = false
    L3_1(L4_1, L5_1)
  end
  L3_1 = nil
  L4_1 = _UPVALUE1_.EGamePickupType
  L4_1 = L4_1.NearbyDeadBody
  if A1_1 == L4_1 then
    L4_1 = _UPVALUE1_.ESlotGroup
    L3_1 = L4_1.DeadBody
  else
    L4_1 = _UPVALUE1_.EGamePickupType
    L4_1 = L4_1.DropContainer
    if A1_1 ~= L4_1 then
      L4_1 = _UPVALUE1_.EGamePickupType
      L4_1 = L4_1.SceneBox
      if A1_1 ~= L4_1 then
        goto lbl_108
      end
    end
    L4_1 = _UPVALUE1_.ESlotGroup
    L3_1 = L4_1.Nearby
  end
  ::lbl_108::
  L4_1 = _UPVALUE2_
  L4_1 = L4_1()
  L4_1.bIsPreCreatingUI = false
  L4_1 = _UPVALUE1_.IsHD
  L4_1 = L4_1()
  if L4_1 then
    L4_1 = InternalOpenMainPanelHD
    L5_1 = _UPVALUE3_.ESOLSelectPanel
    L5_1 = L5_1.Bag
    L6_1 = A1_1
    L7_1 = A0_1
    L4_1(L5_1, L6_1, L7_1)
  else
    L4_1 = InternalOpenMainPanelMobile
    L5_1 = _UPVALUE3_.ESOLSelectPanel
    L5_1 = L5_1.Bag
    L6_1 = A1_1
    L7_1 = A0_1
    L4_1(L5_1, L6_1, L7_1)
  end
  L4_1 = GetInteratorComponent
  L4_1 = L4_1()
  if L4_1 then
    L5_1 = _UPVALUE6_
    L6_1 = "LootingLogic.OpenPickupPanel set interatorComponent.bCurrentInteractUIIsOpened to true"
    L5_1(L6_1)
    L4_1.bCurrentInteractUIIsOpened = true
  end
  L5_1 = #A0_1
  if 0 < L5_1 then
    L5_1 = ClientReportLootInteraction
    L6_1 = A0_1[1]
    L5_1(L6_1)
  end
end

-- Original source =?, lines 709-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:TlogBoxSearchData]
LootingLogic.TlogBoxSearchData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = _UPVALUE1_.DontNeed
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = pb
  L2_1 = L2_1.PlayerBoxSearchBebavior
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1.BoxID
  L2_1.SearchBoxID = L3_1
  L3_1 = Server
  L3_1 = L3_1.MatchServer
  L4_1 = L3_1
  L3_1 = L3_1.GetDsRoomId
  L3_1 = L3_1(L4_1)
  L2_1.RoomID = L3_1
  L4_1 = A0_1
  L3_1 = A0_1.GetSubPickups
  L5_1 = {}
  L3_1 = L3_1(L4_1, L5_1)
  L5_1 = L3_1
  L4_1 = L3_1.Num
  L4_1 = L4_1(L5_1)
  L2_1.ItemNum = L4_1
  L4_1 = {}
  L5_1 = ipairs
  L6_1 = L3_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE2_.ToUint64
    L11_1 = L9_1.ItemId
    L10_1 = L10_1(L11_1)
    L11_1 = _UPVALUE3_.GetItemConfigById
    L12_1 = L10_1
    L11_1 = L11_1(L12_1)
    L12_1 = table
    L12_1 = L12_1.insert
    L13_1 = L4_1
    if L11_1 then
      L14_1 = L11_1.Quality
      if L14_1 then
        goto lbl_43
      end
    end
    L14_1 = 0
    ::lbl_43::
    L12_1(L13_1, L14_1)
  end
  L5_1 = table
  L5_1 = L5_1.concat
  L6_1 = L4_1
  L7_1 = ","
  L5_1 = L5_1(L6_1, L7_1)
  L2_1.ItemQuality = L5_1
  L2_1.SearchResult = A1_1
  L5_1 = _UPVALUE4_
  if L5_1 ~= nil then
    L5_1 = _UPVALUE4_
    L6_1 = L5_1
    L5_1 = L5_1.GetSdkCoreData
    L5_1 = L5_1(L6_1)
    L2_1.SecReportData = L5_1
  end
  L5_1 = LogAnalysisTool
  L5_1 = L5_1.AddTglog
  L6_1 = L2_1
  L5_1(L6_1)
end

-- Original source =?, lines 732-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:TlogDeadbodySearchData]
LootingLogic.TlogDeadbodySearchData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = _UPVALUE1_.DontNeed
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = pb
  L2_1 = L2_1.PlayerDeadbodySearchBebavior
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L4_1 = A0_1
  L3_1 = A0_1.GetLootingCharacterOwner
  L3_1 = L3_1(L4_1)
  L4_1 = isvalid
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L5_1 = L3_1
    L4_1 = L3_1.IsRobotAI
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L2_1.SearchDeadbodyType = 3
    else
      L5_1 = L3_1
      L4_1 = L3_1.IsAILab
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L2_1.SearchDeadbodyType = 2
      else
        L2_1.SearchDeadbodyType = 1
      end
    end
  else
    L2_1.SearchDeadbodyType = 3
  end
  L5_1 = A0_1
  L4_1 = A0_1.GetSubPickups
  L6_1 = {}
  L4_1 = L4_1(L5_1, L6_1)
  L6_1 = L4_1
  L5_1 = L4_1.Num
  L5_1 = L5_1(L6_1)
  L2_1.ItemNum = L5_1
  L5_1 = {}
  L6_1 = ipairs
  L7_1 = L4_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = _UPVALUE2_.ToUint64
    L12_1 = L10_1.ItemId
    L11_1 = L11_1(L12_1)
    L12_1 = _UPVALUE3_.GetItemConfigById
    L13_1 = L11_1
    L12_1 = L12_1(L13_1)
    L13_1 = table
    L13_1 = L13_1.insert
    L14_1 = L5_1
    if L12_1 then
      L15_1 = L12_1.Quality
      if L15_1 then
        goto lbl_58
      end
    end
    L15_1 = 0
    ::lbl_58::
    L13_1(L14_1, L15_1)
  end
  L6_1 = table
  L6_1 = L6_1.concat
  L7_1 = L5_1
  L8_1 = ","
  L6_1 = L6_1(L7_1, L8_1)
  L2_1.ItemQuality = L6_1
  L6_1 = _UPVALUE4_
  if L6_1 ~= nil then
    L6_1 = _UPVALUE4_
    L7_1 = L6_1
    L6_1 = L6_1.GetSdkCoreData
    L6_1 = L6_1(L7_1)
    L2_1.SecReportData = L6_1
  end
  L6_1 = Server
  L6_1 = L6_1.MatchServer
  L7_1 = L6_1
  L6_1 = L6_1.GetDsRoomId
  L6_1 = L6_1(L7_1)
  L2_1.RoomID = L6_1
  L6_1 = LogAnalysisTool
  L6_1 = L6_1.AddTglog
  L7_1 = L2_1
  L6_1(L7_1)
end

-- Original source =?, lines 766-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:ClosePickupPanel]
LootingLogic.ClosePickupPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = setdefault
  L2_1 = A0_1
  L3_1 = true
  L1_1 = L1_1(L2_1, L3_1)
  A0_1 = L1_1
  L1_1 = _UPVALUE1_.GetInteratorComponent
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "LootingLogic.ClosePickupPanel set interatorComponent.bCurrentInteractUIIsOpened to false"
    L2_1(L3_1)
    L1_1.bCurrentInteractUIIsOpened = false
    L3_1 = L1_1
    L2_1 = L1_1.CleanHookPotentialActor
    L2_1(L3_1)
  end
  if A0_1 then
    L2_1 = _UPVALUE1_.InternalCloseMainPanel
    L2_1()
  end
  L2_1 = _UPVALUE3_.Play_LootItemSearchStop
  L2_1()
  L2_1 = Server
  L2_1 = L2_1.LootingServer
  L3_1 = L2_1
  L2_1 = L2_1.SetCurrentSelectorData
  L4_1 = nil
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 799-898.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenDetailPanel]
LootingLogic.OpenDetailPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
  L1_1 = CheckRunWarehouseLogic
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L2_1 = A0_1.item
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Looting
  L4_1 = L3_1
  L3_1 = L3_1.IsInAutoLootState
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = L2_1.InSlot
    L4_1 = L3_1
    L3_1 = L3_1.GetSlotGroup
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE1_.ESlotGroup
    L4_1 = L4_1.Player
    if L3_1 == L4_1 then
      L3_1 = L2_1.InSlot
      L4_1 = L3_1
      L3_1 = L3_1.GetSlotGroup
      L3_1 = L3_1(L4_1)
      L4_1 = _UPVALUE1_.ESlotGroup
      L4_1 = L4_1.Player
      if L3_1 ~= L4_1 then
        goto lbl_42
      end
      L3_1 = L2_1.InSlot
      L3_1 = L3_1.SlotType
      L3_1 = _UPVALUE2_[L3_1]
      if not L3_1 then
        goto lbl_42
      end
    end
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.CommonTips
    L4_1 = L3_1
    L3_1 = L3_1.ShowSimpleTip
    L5_1 = _UPVALUE1_.Module
    L5_1 = L5_1.Looting
    L5_1 = L5_1.Config
    L5_1 = L5_1.Loc
    L5_1 = L5_1.NotAllowedOperateInAutoLoot
    L3_1(L4_1, L5_1)
    return
  end
  ::lbl_42::
  L4_1 = L2_1
  L3_1 = L2_1.GetFeature
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.GetFeatureType
  L4_1 = L4_1(L5_1)
  L5_1 = nil
  L6_1 = _UPVALUE1_.Module
  L6_1 = L6_1.ItemDetail
  L7_1 = L6_1
  L6_1 = L6_1.CanOpenFoldDetail
  L6_1 = L6_1(L7_1)
  if L6_1 then
    L6_1 = _UPVALUE3_.CreateFoldDetailBtns
    L7_1 = L2_1
    L6_1 = L6_1(L7_1)
    L5_1 = L6_1
  else
    L6_1 = _UPVALUE3_.CreateCommonDetailBtns
    L7_1 = L2_1
    L6_1 = L6_1(L7_1)
    L5_1 = L6_1
  end
  L6_1 = _UPVALUE3_.CreateTransItemBtnList
  L7_1 = L2_1
  L6_1 = L6_1(L7_1)
  L7_1 = true
  L8_1 = _UPVALUE1_.EFeatureType
  L8_1 = L8_1.Equipment
  if L4_1 == L8_1 then
    L9_1 = L2_1
    L8_1 = L2_1.IsEquipped
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L9_1 = L3_1
      L8_1 = L3_1.IsKeyChain
      L8_1 = L8_1(L9_1)
      if L8_1 then
        L7_1 = false
      end
    end
  end
  if L7_1 then
    L8_1 = #L5_1
    L7_1 = 0 < L8_1
  end
  if L7_1 then
    L8_1 = _UPVALUE3_.IsInteractingShopStation
    L8_1 = L8_1()
    L7_1 = not L8_1
  end

  function L8_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L2_2 = A0_2
    L1_2 = A0_2.GetParentWidget
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = _UPVALUE0_.Module
      L2_2 = L2_2.Looting
      L3_2 = L2_2
      L2_2 = L2_2.DoSelectItem
      L4_2 = L1_2
      L5_2 = false
      L2_2(L3_2, L4_2, L5_2)
    end
  end

  L9_1 = true
  L10_1 = false
  L11_1 = A0_1
  L12_1 = _UPVALUE1_.EFeatureType
  L12_1 = L12_1.Weapon
  if L4_1 == L12_1 then
    L12_1 = _UPVALUE4_
    L12_1 = L12_1()
    L13_1 = L12_1
    L12_1 = L12_1.GetMainPanel
    L12_1 = L12_1(L13_1)
    if L12_1 then
      L13_1 = L12_1.GetBagPanel
      if L13_1 then
        L14_1 = L12_1
        L13_1 = L12_1.GetBagPanel
        L13_1 = L13_1(L14_1)
      end
      if L13_1 then
        A0_1 = L13_1
        L9_1 = false
        L10_1 = true
      end
    end
  end

  function L12_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = _UPVALUE0_
    if not L1_2 then
      L1_2 = _UPVALUE1_.IsHD
      L1_2 = L1_2()
      if not L1_2 then
        goto lbl_11
      end
    end
    L2_2 = A0_2
    L1_2 = A0_2.IgnoreWidgetOnBtnUp
    L3_2 = _UPVALUE2_
    L1_2(L2_2, L3_2)
    ::lbl_11::
    L2_2 = A0_2
    L1_2 = A0_2.SetCustomClosePanelLogic
    L3_2 = _UPVALUE3_
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE1_.Module
    L1_2 = L1_2.ItemDetail
    L2_2 = L1_2
    L1_2 = L1_2.CanOpenFoldDetail
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.SetHideInDraging
      L3_2 = true
      L1_2(L2_2, L3_2)
      L2_2 = A0_2
      L1_2 = A0_2.SetAdapterDragState
      L3_2 = true
      L1_2(L2_2, L3_2)
      L2_2 = A0_2
      L1_2 = A0_2.SetAdapterFastUnequipState
      L3_2 = true
      L1_2(L2_2, L3_2)
      L2_2 = A0_2
      L1_2 = A0_2.SetAdapterTipsShowButtonState
      L3_2 = true
      L1_2(L2_2, L3_2)
      L2_2 = A0_2
      L1_2 = A0_2.UpdateDetailViewPosition
      L3_2 = A0_1
      L4_2 = 20
      L5_2 = _UPVALUE0_
      L6_2 = _UPVALUE1_.Module
      L6_2 = L6_2.ItemDetail
      L6_2 = L6_2.Config
      L6_2 = L6_2.ENewTipsAlignDirect
      L6_2 = L6_2.Right
      L7_2 = _UPVALUE5_
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    end
  end

  L13_1 = _UPVALUE1_.Module
  L13_1 = L13_1.ItemDetail
  L14_1 = L13_1
  L13_1 = L13_1.OpenItemDetailPanel
  L15_1 = L2_1
  L16_1 = A0_1
  L17_1 = true
  L18_1 = L7_1
  L19_1 = L5_1
  L20_1 = nil
  L21_1 = L12_1
  L22_1 = nil
  L23_1 = nil
  L24_1 = nil
  L25_1 = L6_1
  L26_1 = nil
  L27_1 = true
  L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1)
end

-- Original source =?, lines 900-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CloseDetailPanel]
LootingLogic.CloseDetailPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  if A0_1 then
    L1_1 = Module
    L1_1 = L1_1.ItemDetail
    L2_1 = L1_1
    L1_1 = L1_1.CloseAllItemDetailSubDetailPanelHandle
    L1_1(L2_1)
  end
  L1_1 = Module
  L1_1 = L1_1.ItemDetail
  L2_1 = L1_1
  L1_1 = L1_1.CloseItemDetailPanel
  L3_1 = nil
  L4_1 = nil
  L5_1 = false
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 907-926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CreateBtnsForSpecialProps]
LootingLogic.CreateBtnsForSpecialProps = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = {}
  L2_1 = HasInspectButton
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.insert
    L3_1 = L1_1
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.ItemDetail
    L4_1 = L4_1.Config
    L4_1 = L4_1.ButtonType
    L4_1 = L4_1.Inspect
    L2_1(L3_1, L4_1)
  end
  L2_1 = HasSpecialInspectButton
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.insert
    L3_1 = L1_1
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.ItemDetail
    L4_1 = L4_1.Config
    L4_1 = L4_1.ButtonType
    L4_1 = L4_1.SpecialInspect
    L2_1(L3_1, L4_1)
  end
  L2_1 = HasFootballButtons
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.insert
    L3_1 = L1_1
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.ItemDetail
    L4_1 = L4_1.Config
    L4_1 = L4_1.ButtonType
    L4_1 = L4_1.InspectFootball
    L2_1(L3_1, L4_1)
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.insert
    L3_1 = L1_1
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.ItemDetail
    L4_1 = L4_1.Config
    L4_1 = L4_1.ButtonType
    L4_1 = L4_1.CreateFootballGoal
    L2_1(L3_1, L4_1)
  end
  L2_1 = HasDeployVehicleButton
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_.table
    L2_1 = L2_1.insert
    L3_1 = L1_1
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.ItemDetail
    L4_1 = L4_1.Config
    L4_1 = L4_1.ButtonType
    L4_1 = L4_1.DeployVehicle
    L2_1(L3_1, L4_1)
  end
  return L1_1
end

-- Original source =?, lines 929-1198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CreateCommonDetailBtns]
LootingLogic.CreateCommonDetailBtns = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
  L1_1 = A0_1.InSlot
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L2_1 = L1_1.SlotType
  end
  L3_1 = ESlotType
  L3_1 = L3_1.SafeBox
  if L2_1 == L3_1 then
    L3_1 = _UPVALUE1_.GetSafeBoxSkinID
    L3_1 = L3_1()
    if L3_1 ~= 0 then
      L4_1 = _UPVALUE2_.GetItemConfigById
      L5_1 = L3_1
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L5_1 = L4_1.bHighValueItemNeedInspection
        if L5_1 then
          L5_1 = {}
          L6_1 = Module
          L6_1 = L6_1.ItemDetail
          L6_1 = L6_1.Config
          L6_1 = L6_1.ButtonType
          L6_1 = L6_1.InspectSafeBox
          L5_1[1] = L6_1
          return L5_1
        end
      end
    end
  end
  L3_1 = SpecialPropsSlots
  if L3_1 then
    L3_1 = table
    L3_1 = L3_1.contains
    L4_1 = SpecialPropsSlots
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L3_1 = _UPVALUE1_.CreateBtnsForSpecialProps
      L4_1 = A0_1
      return L3_1(L4_1)
    end
  end
  L3_1 = _UPVALUE3_.SlotsNotAllowOperate
  L3_1 = L3_1[L2_1]
  if L3_1 then
    L3_1 = {}
    return L3_1
  end
  L3_1 = {}

  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = setdefault
    L3_2 = A1_2
    L4_2 = false
    L2_2 = L2_2(L3_2, L4_2)
    A1_2 = L2_2
    L2_2 = simpleclone
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L2_2.isRec = A1_2
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = _UPVALUE1_
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end

  L5_1 = A0_1.InSlot
  if L5_1 then
    L5_1 = A0_1.InSlot
    L5_1 = L5_1.SlotType
    L6_1 = ESlotType
    L6_1 = L6_1.NearbyPickups
    if L5_1 ~= L6_1 then
      L5_1 = L4_1
      L6_1 = Module
      L6_1 = L6_1.ItemDetail
      L6_1 = L6_1.Config
      L6_1 = L6_1.ButtonType
      L6_1 = L6_1.Drop
      L5_1(L6_1)
    end
  end
  L5_1 = A0_1.num
  if 1 < L5_1 then
    L5_1 = L4_1
    L6_1 = _UPVALUE1_.GetButtonType
    L6_1 = L6_1()
    L6_1 = L6_1.Split
    L5_1(L6_1)
  end
  L5_1 = false
  L6_1 = false
  L7_1 = false
  L8_1 = false
  L9_1 = false
  L10_1 = false
  L11_1 = false
  L12_1 = false
  L13_1 = false
  L14_1 = false
  L15_1 = false
  L16_1 = false
  L17_1 = false
  L18_1 = nil
  L19_1 = false
  L21_1 = A0_1
  L20_1 = A0_1.GetFeature
  L20_1 = L20_1(L21_1)
  L22_1 = L20_1
  L21_1 = L20_1.GetFeatureType
  L21_1 = L21_1(L22_1)
  L22_1 = EFeatureType
  L22_1 = L22_1.Default
  if L21_1 == L22_1 then
    L23_1 = L20_1
    L22_1 = L20_1.IsArchiveItem
    L22_1 = L22_1(L23_1)
    L5_1 = L22_1
    L23_1 = L20_1
    L22_1 = L20_1.IsNarrativeProps
    L22_1 = L22_1(L23_1)
    L6_1 = L22_1
    L23_1 = L20_1
    L22_1 = L20_1.IsTreasureMap
    L22_1 = L22_1(L23_1)
    L13_1 = L22_1
    L23_1 = L20_1
    L22_1 = L20_1.IsRedEnvelope
    L22_1 = L22_1(L23_1)
    L19_1 = L22_1
  else
    L22_1 = EFeatureType
    L22_1 = L22_1.Key
    if L21_1 == L22_1 then
      L7_1 = true
    else
      L22_1 = EFeatureType
      L22_1 = L22_1.Health
      if L21_1 == L22_1 then
        L23_1 = L20_1
        L22_1 = L20_1.IsMedicine
        L22_1 = L22_1(L23_1)
        L8_1 = L22_1
      else
        L22_1 = EFeatureType
        L22_1 = L22_1.Weapon
        if L21_1 == L22_1 then
          L23_1 = L20_1
          L22_1 = L20_1.IsWeapon
          L22_1 = L22_1(L23_1)
          L9_1 = L22_1
        else
          L22_1 = EFeatureType
          L22_1 = L22_1.Adapter
          if L21_1 == L22_1 then
            L23_1 = L20_1
            L22_1 = L20_1.IsAdapter
            L22_1 = L22_1(L23_1)
            L17_1 = L22_1
          else
            L22_1 = EFeatureType
            L22_1 = L22_1.WeaponPerk
            if L21_1 == L22_1 then
              L10_1 = true
              L23_1 = L20_1
              L22_1 = L20_1.IsPerkOnWeapon
              L22_1 = L22_1(L23_1)
              L11_1 = L22_1
            else
              L22_1 = EFeatureType
              L22_1 = L22_1.GadgetItem
              if L21_1 == L22_1 then
                L12_1 = true
              else
                L22_1 = EFeatureType
                L22_1 = L22_1.Equipment
                if L21_1 == L22_1 then
                  L23_1 = L20_1
                  L22_1 = L20_1.IsExtendItem
                  L22_1 = L22_1(L23_1)
                  if L22_1 then
                    L14_1 = true
                  end
                  L23_1 = L20_1
                  L22_1 = L20_1.IsSafeBox
                  L22_1 = L22_1(L23_1)
                  L16_1 = L22_1
                  L23_1 = L20_1
                  L22_1 = L20_1.IsKeyChain
                  L22_1 = L22_1(L23_1)
                  L18_1 = L22_1
                else
                  L22_1 = EFeatureType
                  L22_1 = L22_1.Bullet
                  if L21_1 == L22_1 then
                    L15_1 = true
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L22_1 = _UPVALUE1_.HasDeployVehicleButton
  L23_1 = A0_1
  L22_1 = L22_1(L23_1)
  if L1_1 then
    L24_1 = L1_1
    L23_1 = L1_1.GetSlotGroup
    L23_1 = L23_1(L24_1)
    L24_1 = Server
    L24_1 = L24_1.LootingServer
    L25_1 = L24_1
    L24_1 = L24_1.GetSelfSlotGroup
    L24_1 = L24_1(L25_1)
    if L23_1 == L24_1 then
      L25_1 = A0_1
      L24_1 = A0_1.IsEquipped
      L24_1 = L24_1(L25_1)
      if L24_1 then
        if L9_1 then
        elseif L15_1 then
        elseif L22_1 then
        else
          L25_1 = A0_1
          L24_1 = A0_1.IsUsableItem
          L24_1 = L24_1(L25_1)
          if L24_1 then
            L24_1 = table
            L24_1 = L24_1.insert
            L25_1 = L3_1
            L26_1 = Module
            L26_1 = L26_1.ItemDetail
            L26_1 = L26_1.Config
            L26_1 = L26_1.ButtonType
            L26_1 = L26_1.Use
            L24_1(L25_1, L26_1)
          end
        end
        L24_1 = L1_1.SlotType
        L25_1 = ESlotType
        L25_1 = L25_1.MeleeWeapon
        if L24_1 ~= L25_1 then
          L25_1 = L1_1
          L24_1 = L1_1.IsEquipSlot
          L24_1 = L24_1(L25_1)
          if L24_1 then
            L24_1 = table
            L24_1 = L24_1.insert
            L25_1 = L3_1
            L26_1 = _UPVALUE1_.GetButtonType
            L26_1 = L26_1()
            L26_1 = L26_1.UnEquip
            L24_1(L25_1, L26_1)
          end
        end
      elseif L14_1 then
      elseif L15_1 then
      elseif L18_1 then
      elseif L17_1 then
        L24_1 = Module
        L24_1 = L24_1.Inventory
        L25_1 = L24_1
        L24_1 = L24_1.CheckIsEquippedWeapon
        L26_1 = A0_1
        L24_1 = L24_1(L25_1, L26_1)
        if L24_1 then
          L24_1 = table
          L24_1 = L24_1.insert
          L25_1 = L3_1
          L26_1 = Module
          L26_1 = L26_1.ItemDetail
          L26_1 = L26_1.Config
          L26_1 = L26_1.ButtonType
          L26_1 = L26_1.EquipAdapter
          L24_1(L25_1, L26_1)
        else
          L24_1 = table
          L24_1 = L24_1.insert
          L25_1 = L3_1
          L26_1 = Module
          L26_1 = L26_1.ItemDetail
          L26_1 = L26_1.Config
          L26_1 = L26_1.ButtonType
          L26_1 = L26_1.EquipAdapterGrey
          L24_1(L25_1, L26_1)
        end
      else
        L25_1 = A0_1
        L24_1 = A0_1.IsUsableItem
        L24_1 = L24_1(L25_1)
        if L24_1 then
          if L7_1 then
          elseif L22_1 then
          elseif L12_1 then
            L24_1 = table
            L24_1 = L24_1.insert
            L25_1 = L3_1
            L26_1 = Module
            L26_1 = L26_1.ItemDetail
            L26_1 = L26_1.Config
            L26_1 = L26_1.ButtonType
            L26_1 = L26_1.Use
            L24_1(L25_1, L26_1)
          elseif L8_1 then
            L24_1 = table
            L24_1 = L24_1.insert
            L25_1 = L3_1
            L26_1 = Module
            L26_1 = L26_1.ItemDetail
            L26_1 = L26_1.Config
            L26_1 = L26_1.ButtonType
            L26_1 = L26_1.Use
            L24_1(L25_1, L26_1)
          else
            L24_1 = table
            L24_1 = L24_1.insert
            L25_1 = L3_1
            L26_1 = Module
            L26_1 = L26_1.ItemDetail
            L26_1 = L26_1.Config
            L26_1 = L26_1.ButtonType
            L26_1 = L26_1.Use
            L24_1(L25_1, L26_1)
          end
        else
          L25_1 = A0_1
          L24_1 = A0_1.IsEquipableItem
          L24_1 = L24_1(L25_1)
          if L24_1 then
            L24_1 = table
            L24_1 = L24_1.insert
            L25_1 = L3_1
            L26_1 = Module
            L26_1 = L26_1.ItemDetail
            L26_1 = L26_1.Config
            L26_1 = L26_1.ButtonType
            L26_1 = L26_1.Equip
            L24_1(L25_1, L26_1)
          elseif L5_1 then
          elseif L19_1 then
            L24_1 = _UPVALUE4_.bIsInCollectionRoom
            if not L24_1 then
              L24_1 = table
              L24_1 = L24_1.insert
              L25_1 = L3_1
              L26_1 = Module
              L26_1 = L26_1.ItemDetail
              L26_1 = L26_1.Config
              L26_1 = L26_1.ButtonType
              L26_1 = L26_1.SendRedEnvelope
              L24_1(L25_1, L26_1)
            end
          end
        end
      end
    elseif L14_1 then
      L24_1 = IsHD
      L24_1 = L24_1()
      if L24_1 then
        L24_1 = table
        L24_1 = L24_1.insert
        L25_1 = L3_1
        L26_1 = Module
        L26_1 = L26_1.ItemDetail
        L26_1 = L26_1.Config
        L26_1 = L26_1.ButtonType
        L26_1 = L26_1.PickUp
        L24_1(L25_1, L26_1)
      end
    elseif L15_1 then
      L24_1 = IsHD
      L24_1 = L24_1()
      if L24_1 then
        L24_1 = table
        L24_1 = L24_1.insert
        L25_1 = L3_1
        L26_1 = Module
        L26_1 = L26_1.ItemDetail
        L26_1 = L26_1.Config
        L26_1 = L26_1.ButtonType
        L26_1 = L26_1.PickUp
        L24_1(L25_1, L26_1)
      end
    elseif L5_1 then
      L24_1 = IsHD
      L24_1 = L24_1()
      if L24_1 then
        L24_1 = table
        L24_1 = L24_1.insert
        L25_1 = L3_1
        L26_1 = Module
        L26_1 = L26_1.ItemDetail
        L26_1 = L26_1.Config
        L26_1 = L26_1.ButtonType
        L26_1 = L26_1.PickUp
        L24_1(L25_1, L26_1)
      end
    else
      L25_1 = A0_1
      L24_1 = A0_1.IsUsableItem
      L24_1 = L24_1(L25_1)
      if L24_1 then
        if not L22_1 then
          L24_1 = table
          L24_1 = L24_1.insert
          L25_1 = L3_1
          L26_1 = Module
          L26_1 = L26_1.ItemDetail
          L26_1 = L26_1.Config
          L26_1 = L26_1.ButtonType
          L26_1 = L26_1.Use
          L24_1(L25_1, L26_1)
        end
        L24_1 = IsHD
        L24_1 = L24_1()
        if L24_1 then
          L24_1 = table
          L24_1 = L24_1.insert
          L25_1 = L3_1
          L26_1 = Module
          L26_1 = L26_1.ItemDetail
          L26_1 = L26_1.Config
          L26_1 = L26_1.ButtonType
          L26_1 = L26_1.PickUp
          L24_1(L25_1, L26_1)
        end
      elseif L17_1 then
        L24_1 = Module
        L24_1 = L24_1.Inventory
        L25_1 = L24_1
        L24_1 = L24_1.CheckIsEquippedWeapon
        L26_1 = A0_1
        L24_1 = L24_1(L25_1, L26_1)
        if L24_1 then
          L24_1 = table
          L24_1 = L24_1.insert
          L25_1 = L3_1
          L26_1 = Module
          L26_1 = L26_1.ItemDetail
          L26_1 = L26_1.Config
          L26_1 = L26_1.ButtonType
          L26_1 = L26_1.EquipAdapter
          L24_1(L25_1, L26_1)
        else
          L24_1 = table
          L24_1 = L24_1.insert
          L25_1 = L3_1
          L26_1 = Module
          L26_1 = L26_1.ItemDetail
          L26_1 = L26_1.Config
          L26_1 = L26_1.ButtonType
          L26_1 = L26_1.EquipAdapterGrey
          L24_1(L25_1, L26_1)
        end
        L24_1 = IsHD
        L24_1 = L24_1()
        if L24_1 then
          L24_1 = table
          L24_1 = L24_1.insert
          L25_1 = L3_1
          L26_1 = Module
          L26_1 = L26_1.ItemDetail
          L26_1 = L26_1.Config
          L26_1 = L26_1.ButtonType
          L26_1 = L26_1.PickUp
          L24_1(L25_1, L26_1)
        end
      else
        L25_1 = A0_1
        L24_1 = A0_1.IsEquipableItem
        L24_1 = L24_1(L25_1)
        if L24_1 then
          function L24_1(A0_2)
            local L1_2, L2_2, L3_2
            
            if A0_2 then
              L1_2 = IsHD
              L1_2 = L1_2()
              if L1_2 then
                L1_2 = table
                L1_2 = L1_2.insert
                L2_2 = _UPVALUE1_
                L3_2 = Module
                L3_2 = L3_2.ItemDetail
                L3_2 = L3_2.Config
                L3_2 = L3_2.ButtonType
                L3_2 = L3_2.PickUp
                L1_2(L2_2, L3_2)
              end
              L1_2 = _UPVALUE2_
              L2_2 = Module
              L2_2 = L2_2.ItemDetail
              L2_2 = L2_2.Config
              L2_2 = L2_2.ButtonType
              L2_2 = L2_2.Equip
              L3_2 = true
              L1_2(L2_2, L3_2)
            else
              L1_2 = IsHD
              L1_2 = L1_2()
              if L1_2 then
                L1_2 = table
                L1_2 = L1_2.insert
                L2_2 = _UPVALUE1_
                L3_2 = Module
                L3_2 = L3_2.ItemDetail
                L3_2 = L3_2.Config
                L3_2 = L3_2.ButtonType
                L3_2 = L3_2.PickUp
                L1_2(L2_2, L3_2)
              end
              L1_2 = _UPVALUE2_
              L2_2 = Module
              L2_2 = L2_2.ItemDetail
              L2_2 = L2_2.Config
              L2_2 = L2_2.ButtonType
              L2_2 = L2_2.Equip
              L1_2(L2_2)
            end
          end
          
          L26_1 = A0_1
          L25_1 = A0_1.GetFeatureType
          L25_1 = L25_1(L26_1)
          L26_1 = EFeatureType
          L26_1 = L26_1.Weapon
          if L25_1 == L26_1 then
            L25_1 = Server
            L25_1 = L25_1.InventoryServer
            L26_1 = L25_1
            L25_1 = L25_1.GetEquipmentEmptySlot
            L27_1 = A0_1
            L25_1 = L25_1(L26_1, L27_1)
            if L25_1 then
              L26_1 = L24_1
              L27_1 = true
              L26_1(L27_1)
            else
              L26_1 = L24_1
              L27_1 = false
              L26_1(L27_1)
            end
          else
            L26_1 = A0_1
            L25_1 = A0_1.GetFeatureType
            L25_1 = L25_1(L26_1)
            L26_1 = EFeatureType
            L26_1 = L26_1.Equipment
            if L25_1 ~= L26_1 then
              goto lbl_605
            end
            L26_1 = A0_1
            L25_1 = A0_1.GetFeature
            L25_1 = L25_1(L26_1)
            L26_1 = Server
            L26_1 = L26_1.InventoryServer
            L27_1 = L26_1
            L26_1 = L26_1.GetEquipmentDefaultSlot
            L28_1 = A0_1
            L26_1 = L26_1(L27_1, L28_1)
            L28_1 = L26_1
            L27_1 = L26_1.GetEquipItem
            L27_1 = L27_1(L28_1)
            if L27_1 then
              L29_1 = L27_1
              L28_1 = L27_1.GetFeature
              L30_1 = EFeatureType
              L30_1 = L30_1.Equipment
              L28_1 = L28_1(L29_1, L30_1)
              if L28_1 then
                goto lbl_516
              end
            end
            L28_1 = nil
            ::lbl_516::
            if not L27_1 or not L28_1 then
              L29_1 = L24_1
              L30_1 = true
              L29_1(L30_1)
            else
              L30_1 = L25_1
              L29_1 = L25_1.IsContainerItem
              L29_1 = L29_1(L30_1)
              if L29_1 then
                L29_1 = L24_1
                L31_1 = L25_1
                L30_1 = L25_1.GetContainerSize
                L30_1 = L30_1(L31_1)
                L32_1 = L28_1
                L31_1 = L28_1.GetContainerSize
                L31_1 = L31_1(L32_1)
                L30_1 = L30_1 > L31_1
                L29_1(L30_1)
              else
                L30_1 = L25_1
                L29_1 = L25_1.IsHelmet
                L29_1 = L29_1(L30_1)
                if not L29_1 then
                  L30_1 = L25_1
                  L29_1 = L25_1.IsBreastPlate
                  L29_1 = L29_1(L30_1)
                end
                if L29_1 then
                  L29_1 = _UPVALUE4_.CheckTriggerReplaceArmor
                  L30_1 = A0_1
                  L31_1 = L26_1
                  L29_1 = L29_1(L30_1, L31_1)
                  L30_1 = L24_1
                  L31_1 = L29_1
                  L30_1(L31_1)
                end
              end
            end
          end
        elseif L6_1 or L13_1 then
          L24_1 = IsHD
          L24_1 = L24_1()
          if L24_1 then
            L24_1 = table
            L24_1 = L24_1.insert
            L25_1 = L3_1
            L26_1 = Module
            L26_1 = L26_1.ItemDetail
            L26_1 = L26_1.Config
            L26_1 = L26_1.ButtonType
            L26_1 = L26_1.PickUp
            L24_1(L25_1, L26_1)
          end
        else
          L24_1 = IsHD
          L24_1 = L24_1()
          if L24_1 then
            L24_1 = table
            L24_1 = L24_1.insert
            L25_1 = L3_1
            L26_1 = Module
            L26_1 = L26_1.ItemDetail
            L26_1 = L26_1.Config
            L26_1 = L26_1.ButtonType
            L26_1 = L26_1.PickUp
            L24_1(L25_1, L26_1)
          end
        end
      end
    end
  elseif L10_1 and L11_1 then
    function L23_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2
      
      L1_2 = _UPVALUE0_.UnEquipPerkFromPerkItem
      L2_2 = A0_2
      L3_2 = _UPVALUE1_.GetSuitableSlot
      L4_2 = A0_2
      L3_2, L4_2 = L3_2(L4_2)
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = Module
      L1_2 = L1_2.ItemDetail
      L2_2 = L1_2
      L1_2 = L1_2.CloseItemDetailPanel
      L1_2(L2_2)
    end
    
    L24_1 = {}
    L24_1.fOnClick = L23_1
    L25_1 = Module
    L25_1 = L25_1.Inventory
    L25_1 = L25_1.Config
    L25_1 = L25_1.Loc
    L25_1 = L25_1.SelectionUnEquipPerkBtnText
    L24_1.txt = L25_1
    L25_1 = table
    L25_1 = L25_1.insert
    L26_1 = L3_1
    L27_1 = L24_1
    L25_1(L26_1, L27_1)
  end
  ::lbl_605::
  L23_1 = _UPVALUE1_.HasInspectButton
  L24_1 = A0_1
  L23_1 = L23_1(L24_1)
  if L23_1 then
    L23_1 = table
    L23_1 = L23_1.insert
    L24_1 = L3_1
    L25_1 = Module
    L25_1 = L25_1.ItemDetail
    L25_1 = L25_1.Config
    L25_1 = L25_1.ButtonType
    L25_1 = L25_1.Inspect
    L23_1(L24_1, L25_1)
  end
  L23_1 = _UPVALUE1_.HasSpecialInspectButton
  L24_1 = A0_1
  L23_1 = L23_1(L24_1)
  if L23_1 then
    L23_1 = table
    L23_1 = L23_1.insert
    L24_1 = L3_1
    L25_1 = Module
    L25_1 = L25_1.ItemDetail
    L25_1 = L25_1.Config
    L25_1 = L25_1.ButtonType
    L25_1 = L25_1.SpecialInspect
    L23_1(L24_1, L25_1)
  end
  L23_1 = _UPVALUE1_.HasFootballButtons
  L24_1 = A0_1
  L23_1 = L23_1(L24_1)
  if L23_1 then
    L23_1 = table
    L23_1 = L23_1.insert
    L24_1 = L3_1
    L25_1 = Module
    L25_1 = L25_1.ItemDetail
    L25_1 = L25_1.Config
    L25_1 = L25_1.ButtonType
    L25_1 = L25_1.InspectFootball
    L23_1(L24_1, L25_1)
    L23_1 = table
    L23_1 = L23_1.insert
    L24_1 = L3_1
    L25_1 = Module
    L25_1 = L25_1.ItemDetail
    L25_1 = L25_1.Config
    L25_1 = L25_1.ButtonType
    L25_1 = L25_1.CreateFootballGoal
    L23_1(L24_1, L25_1)
  end
  L23_1 = _UPVALUE1_.HasDeployVehicleButton
  L24_1 = A0_1
  L23_1 = L23_1(L24_1)
  if L23_1 then
    L23_1 = table
    L23_1 = L23_1.insert
    L24_1 = L3_1
    L25_1 = Module
    L25_1 = L25_1.ItemDetail
    L25_1 = L25_1.Config
    L25_1 = L25_1.ButtonType
    L25_1 = L25_1.DeployVehicle
    L23_1(L24_1, L25_1)
  end
  L23_1 = _UPVALUE1_.HasPlayPokerButton
  L24_1 = A0_1
  L23_1 = L23_1(L24_1)
  if L23_1 then
    L23_1 = table
    L23_1 = L23_1.insert
    L24_1 = L3_1
    L25_1 = Module
    L25_1 = L25_1.ItemDetail
    L25_1 = L25_1.Config
    L25_1 = L25_1.ButtonType
    L25_1 = L25_1.PlayPoker
    L23_1(L24_1, L25_1)
  end
  return L3_1
end

-- Original source =?, lines 1204-1477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CreateFoldDetailBtns]
LootingLogic.CreateFoldDetailBtns = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1
  L1_1 = A0_1.InSlot
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L2_1 = L1_1.SlotType
  end
  L3_1 = ESlotType
  L3_1 = L3_1.SafeBox
  if L2_1 == L3_1 then
    L3_1 = _UPVALUE1_.GetSafeBoxSkinID
    L3_1 = L3_1()
    if L3_1 ~= 0 then
      L4_1 = _UPVALUE2_.GetItemConfigById
      L5_1 = L3_1
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L5_1 = L4_1.bHighValueItemNeedInspection
        if L5_1 then
          L5_1 = {}
          L6_1 = Module
          L6_1 = L6_1.ItemDetail
          L6_1 = L6_1.Config
          L6_1 = L6_1.ButtonType
          L6_1 = L6_1.InspectSafeBox
          L5_1[1] = L6_1
          return L5_1
        end
      end
    end
  end
  L3_1 = _UPVALUE3_.SlotsNotAllowOperate
  L3_1 = L3_1[L2_1]
  if L3_1 then
    L3_1 = {}
    return L3_1
  end
  L3_1 = {}

  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = setdefault
    L3_2 = A1_2
    L4_2 = false
    L2_2 = L2_2(L3_2, L4_2)
    A1_2 = L2_2
    L2_2 = simpleclone
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L2_2.isRec = A1_2
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = _UPVALUE1_
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end

  L5_1 = false
  L6_1 = false
  L7_1 = false
  L8_1 = false
  L9_1 = false
  L10_1 = false
  L11_1 = false
  L12_1 = false
  L13_1 = false
  L14_1 = false
  L15_1 = false
  L16_1 = false
  L17_1 = false
  L18_1 = false
  L19_1 = false
  L20_1 = false
  L21_1 = false
  L22_1 = false
  L23_1 = false
  L24_1 = false
  L25_1 = false
  L26_1 = false
  L27_1 = false
  L29_1 = A0_1
  L28_1 = A0_1.GetFeature
  L28_1 = L28_1(L29_1)
  L30_1 = L28_1
  L29_1 = L28_1.GetFeatureType
  L29_1 = L29_1(L30_1)
  L30_1 = EFeatureType
  L30_1 = L30_1.Default
  if L29_1 == L30_1 then
    L31_1 = L28_1
    L30_1 = L28_1.IsArchiveItem
    L30_1 = L30_1(L31_1)
    L5_1 = L30_1
    L31_1 = L28_1
    L30_1 = L28_1.IsNarrativeProps
    L30_1 = L30_1(L31_1)
    L6_1 = L30_1
    L31_1 = L28_1
    L30_1 = L28_1.IsTreasureMap
    L30_1 = L30_1(L31_1)
    L13_1 = L30_1
    L31_1 = L28_1
    L30_1 = L28_1.IsPlayerArchiveItem
    L30_1 = L30_1(L31_1)
    L21_1 = L30_1
    L31_1 = L28_1
    L30_1 = L28_1.IsCollectableItem
    L30_1 = L30_1(L31_1)
    L20_1 = L30_1
  else
    L30_1 = EFeatureType
    L30_1 = L30_1.Reward
    if L29_1 == L30_1 then
      L31_1 = L28_1
      L30_1 = L28_1.IsUndecipheredBrick
      L30_1 = L30_1(L31_1)
      L26_1 = L30_1
      L31_1 = L28_1
      L30_1 = L28_1.IsSpecialBrick
      L30_1 = L30_1(L31_1)
      L27_1 = L30_1
    else
      L30_1 = EFeatureType
      L30_1 = L30_1.Key
      if L29_1 == L30_1 then
        L7_1 = true
      else
        L30_1 = EFeatureType
        L30_1 = L30_1.Health
        if L29_1 == L30_1 then
          L31_1 = L28_1
          L30_1 = L28_1.IsMedicine
          L30_1 = L30_1(L31_1)
          L8_1 = L30_1
        else
          L30_1 = EFeatureType
          L30_1 = L30_1.Weapon
          if L29_1 == L30_1 then
            L31_1 = L28_1
            L30_1 = L28_1.IsWeapon
            L30_1 = L30_1(L31_1)
            L9_1 = L30_1
          else
            L30_1 = EFeatureType
            L30_1 = L30_1.Adapter
            if L29_1 == L30_1 then
              L31_1 = L28_1
              L30_1 = L28_1.IsAdapter
              L30_1 = L30_1(L31_1)
              L17_1 = L30_1
            else
              L30_1 = EFeatureType
              L30_1 = L30_1.WeaponPerk
              if L29_1 == L30_1 then
                L10_1 = true
                L31_1 = L28_1
                L30_1 = L28_1.IsPerkOnWeapon
                L30_1 = L30_1(L31_1)
                L11_1 = L30_1
              else
                L30_1 = EFeatureType
                L30_1 = L30_1.GadgetItem
                if L29_1 == L30_1 then
                  L12_1 = true
                else
                  L30_1 = EFeatureType
                  L30_1 = L30_1.Equipment
                  if L29_1 == L30_1 then
                    L31_1 = L28_1
                    L30_1 = L28_1.IsExtendItem
                    L30_1 = L30_1(L31_1)
                    if L30_1 then
                      L14_1 = true
                    end
                    L31_1 = L28_1
                    L30_1 = L28_1.IsSafeBox
                    L30_1 = L30_1(L31_1)
                    L16_1 = L30_1
                    L31_1 = L28_1
                    L30_1 = L28_1.IsKeyChain
                    L30_1 = L30_1(L31_1)
                    L18_1 = L30_1
                    L31_1 = L28_1
                    L30_1 = L28_1.IsBreastPlate
                    L30_1 = L30_1(L31_1)
                    L22_1 = L30_1
                    L31_1 = L28_1
                    L30_1 = L28_1.IsHelmet
                    L30_1 = L30_1(L31_1)
                    L23_1 = L30_1
                    L31_1 = L28_1
                    L30_1 = L28_1.IsBag
                    L30_1 = L30_1(L31_1)
                    L24_1 = L30_1
                    L31_1 = L28_1
                    L30_1 = L28_1.IsChestHanging
                    L30_1 = L30_1(L31_1)
                    L25_1 = L30_1
                  else
                    L30_1 = EFeatureType
                    L30_1 = L30_1.Bullet
                    if L29_1 == L30_1 then
                      L15_1 = true
                    else
                      L30_1 = EFeatureType
                      L30_1 = L30_1.Health
                      if L29_1 == L30_1 then
                        L19_1 = true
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
  end
  L30_1 = A0_1 or L30_1
  if A0_1 then
    L30_1 = A0_1.InSlot
    if L30_1 then
      L30_1 = A0_1.InSlot
      L31_1 = L30_1
      L30_1 = L30_1.GetSlotGroup
      L30_1 = L30_1(L31_1)
      L31_1 = ESlotGroup
      L31_1 = L31_1.Player
      L30_1 = L30_1 == L31_1
    end
  end
  L31_1 = Server
  L31_1 = L31_1.LootingServer
  L32_1 = L31_1
  L31_1 = L31_1.GetCurrentInteractorType
  L31_1 = L31_1(L32_1)
  if not L31_1 then
    L31_1 = false
  end
  if L31_1 then
    if L30_1 then
      L32_1 = Module
      L32_1 = L32_1.ItemDetail
      L32_1 = L32_1.Config
      L32_1 = L32_1.ButtonType
      L32_1 = L32_1.Move
      if L32_1 then
        goto lbl_219
      end
    end
    L32_1 = Module
    L32_1 = L32_1.ItemDetail
    L32_1 = L32_1.Config
    L32_1 = L32_1.ButtonType
    L32_1 = L32_1.PickUp
    if L32_1 then
      goto lbl_219
    end
  end
  L32_1 = nil
  ::lbl_219::
  if L1_1 then
    L34_1 = L1_1
    L33_1 = L1_1.GetSlotGroup
    L33_1 = L33_1(L34_1)
    if L17_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = L32_1
      L34_1(L35_1, L36_1)
    elseif L15_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = L32_1
      L34_1(L35_1, L36_1)
    elseif L7_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = L32_1
      L34_1(L35_1, L36_1)
    elseif L20_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = L32_1
      L34_1(L35_1, L36_1)
    elseif L26_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = L32_1
      L34_1(L35_1, L36_1)
    elseif L27_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = L32_1
      L34_1(L35_1, L36_1)
    end
    L34_1 = ESlotGroup
    L34_1 = L34_1.Player
    if L33_1 == L34_1 then
      L35_1 = A0_1
      L34_1 = A0_1.IsEquipped
      L34_1 = L34_1(L35_1)
      if L34_1 then
        if L9_1 then
        elseif L15_1 then
        else
          L35_1 = A0_1
          L34_1 = A0_1.IsUsableItem
          L34_1 = L34_1(L35_1)
          if L34_1 then
          end
        end
        L34_1 = L1_1.SlotType
        L35_1 = ESlotType
        L35_1 = L35_1.MeleeWeapon
        if L34_1 ~= L35_1 then
          L35_1 = L1_1
          L34_1 = L1_1.IsEquipSlot
          L34_1 = L34_1(L35_1)
          if L34_1 then
            L34_1 = table
            L34_1 = L34_1.insert
            L35_1 = L3_1
            L36_1 = _UPVALUE1_.GetButtonType
            L36_1 = L36_1()
            L36_1 = L36_1.UnEquip
            L34_1(L35_1, L36_1)
          end
        end
      elseif L14_1 then
      elseif L17_1 then
      elseif L15_1 then
      elseif L7_1 then
      elseif L20_1 then
      elseif L26_1 then
      elseif L27_1 then
      elseif L18_1 then
      else
        L35_1 = A0_1
        L34_1 = A0_1.IsUsableItem
        L34_1 = L34_1(L35_1)
        if L34_1 then
          if L7_1 then
          elseif L12_1 then
          else
            if L8_1 then
              L34_1 = table
              L34_1 = L34_1.insert
              L35_1 = L3_1
              L36_1 = Module
              L36_1 = L36_1.ItemDetail
              L36_1 = L36_1.Config
              L36_1 = L36_1.ButtonType
              L36_1 = L36_1.Use
              L34_1(L35_1, L36_1)
            else
            end
          end
        else
          L35_1 = A0_1
          L34_1 = A0_1.IsEquipableItem
          L34_1 = L34_1(L35_1)
          if L34_1 then
            L34_1 = table
            L34_1 = L34_1.insert
            L35_1 = L3_1
            L36_1 = Module
            L36_1 = L36_1.ItemDetail
            L36_1 = L36_1.Config
            L36_1 = L36_1.ButtonType
            L36_1 = L36_1.Equip
            L34_1(L35_1, L36_1)
          end
        end
      end
      if L9_1 or L22_1 or L23_1 or L24_1 or L25_1 then
        L34_1 = #L3_1
        if L34_1 == 0 then
          L34_1 = Server
          L34_1 = L34_1.InventoryServer
          L35_1 = L34_1
          L34_1 = L34_1.GetEquipmentEmptySlot
          L36_1 = A0_1
          L34_1 = L34_1(L35_1, L36_1)
          if L34_1 then
            L35_1 = L4_1
            L36_1 = Module
            L36_1 = L36_1.ItemDetail
            L36_1 = L36_1.Config
            L36_1 = L36_1.ButtonType
            L36_1 = L36_1.Equip
            L37_1 = true
            L35_1(L36_1, L37_1)
          else
            L35_1 = L4_1
            L36_1 = Module
            L36_1 = L36_1.ItemDetail
            L36_1 = L36_1.Config
            L36_1 = L36_1.ButtonType
            L36_1 = L36_1.Replace
            L37_1 = true
            L35_1(L36_1, L37_1)
          end
        end
        if L9_1 then
          L34_1 = Server
          L34_1 = L34_1.CollectionRoomServer
          L35_1 = L34_1
          L34_1 = L34_1.IsItemOnCabinet
          L36_1 = A0_1.gid
          L34_1 = L34_1(L35_1, L36_1)
          if not L34_1 then
            L34_1 = _UPVALUE4_.GetWeaponBulletNumAndCapacity
            L36_1 = A0_1
            L35_1 = A0_1.GetRawPropInfo
            L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1 = L35_1(L36_1)
            L34_1, L35_1 = L34_1(L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1)
            if 0 < L34_1 then
              L36_1 = L4_1
              L37_1 = Module
              L37_1 = L37_1.ItemDetail
              L37_1 = L37_1.Config
              L37_1 = L37_1.ButtonType
              L37_1 = L37_1.UnEquipBullet
              L36_1(L37_1)
            else
              L36_1 = L4_1
              L37_1 = Module
              L37_1 = L37_1.ItemDetail
              L37_1 = L37_1.Config
              L37_1 = L37_1.ButtonType
              L37_1 = L37_1.Drop
              L36_1(L37_1)
            end
          end
        end
      end
    elseif L14_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = L32_1
      L34_1(L35_1, L36_1)
    elseif L17_1 then
    elseif L15_1 then
    elseif L7_1 then
    elseif L20_1 then
    elseif L26_1 then
    elseif L27_1 then
    elseif L8_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = Module
      L36_1 = L36_1.ItemDetail
      L36_1 = L36_1.Config
      L36_1 = L36_1.ButtonType
      L36_1 = L36_1.Use
      L34_1(L35_1, L36_1)
    elseif L5_1 then
      L34_1 = table
      L34_1 = L34_1.insert
      L35_1 = L3_1
      L36_1 = L32_1
      L34_1(L35_1, L36_1)
    else
      L35_1 = A0_1
      L34_1 = A0_1.IsUsableItem
      L34_1 = L34_1(L35_1)
      if L34_1 then
        L34_1 = table
        L34_1 = L34_1.insert
        L35_1 = L3_1
        L36_1 = L32_1
        L34_1(L35_1, L36_1)
      else
        L35_1 = A0_1
        L34_1 = A0_1.IsEquipableItem
        L34_1 = L34_1(L35_1)
        if L34_1 then
          L35_1 = A0_1
          L34_1 = A0_1.GetFeatureType
          L34_1 = L34_1(L35_1)
          L35_1 = EFeatureType
          L35_1 = L35_1.Weapon
          if L34_1 == L35_1 then
            L34_1 = Server
            L34_1 = L34_1.InventoryServer
            L35_1 = L34_1
            L34_1 = L34_1.GetEquipmentEmptySlot
            L36_1 = A0_1
            L34_1 = L34_1(L35_1, L36_1)
            if L34_1 then
              L35_1 = L4_1
              L36_1 = Module
              L36_1 = L36_1.ItemDetail
              L36_1 = L36_1.Config
              L36_1 = L36_1.ButtonType
              L36_1 = L36_1.Equip
              L37_1 = true
              L35_1(L36_1, L37_1)
            else
              L35_1 = L4_1
              L36_1 = Module
              L36_1 = L36_1.ItemDetail
              L36_1 = L36_1.Config
              L36_1 = L36_1.ButtonType
              L36_1 = L36_1.Replace
              L37_1 = true
              L35_1(L36_1, L37_1)
            end
            L35_1 = _UPVALUE4_.GetWeaponBulletNumAndCapacity
            L37_1 = A0_1
            L36_1 = A0_1.GetRawPropInfo
            L36_1, L37_1, L38_1, L39_1, L40_1, L41_1 = L36_1(L37_1)
            L35_1, L36_1 = L35_1(L36_1, L37_1, L38_1, L39_1, L40_1, L41_1)
            if 0 < L35_1 then
              L37_1 = Server
              L37_1 = L37_1.CollectionRoomServer
              L38_1 = L37_1
              L37_1 = L37_1.IsItemOnCabinet
              L39_1 = A0_1.gid
              L37_1 = L37_1(L38_1, L39_1)
              if not L37_1 then
                L37_1 = L4_1
                L38_1 = Module
                L38_1 = L38_1.ItemDetail
                L38_1 = L38_1.Config
                L38_1 = L38_1.ButtonType
                L38_1 = L38_1.UnEquipBullet
                L37_1(L38_1)
            end
            else
              L37_1 = L4_1
              L38_1 = Module
              L38_1 = L38_1.ItemDetail
              L38_1 = L38_1.Config
              L38_1 = L38_1.ButtonType
              L38_1 = L38_1.Drop
              L37_1(L38_1)
            end
          else
            L35_1 = A0_1
            L34_1 = A0_1.GetFeatureType
            L34_1 = L34_1(L35_1)
            L35_1 = EFeatureType
            L35_1 = L35_1.Equipment
            if L34_1 ~= L35_1 then
              goto lbl_657
            end
            L35_1 = A0_1
            L34_1 = A0_1.GetFeature
            L34_1 = L34_1(L35_1)
            L35_1 = Server
            L35_1 = L35_1.InventoryServer
            L36_1 = L35_1
            L35_1 = L35_1.GetEquipmentDefaultSlot
            L37_1 = A0_1
            L35_1 = L35_1(L36_1, L37_1)
            L37_1 = L35_1
            L36_1 = L35_1.GetEquipItem
            L36_1 = L36_1(L37_1)
            if L36_1 then
              L38_1 = L36_1
              L37_1 = L36_1.GetFeature
              L39_1 = EFeatureType
              L39_1 = L39_1.Equipment
              L37_1 = L37_1(L38_1, L39_1)
              if L37_1 then
                goto lbl_576
              end
            end
            L37_1 = nil
            ::lbl_576::
            if not L36_1 or not L37_1 then
              L38_1 = L4_1
              L39_1 = Module
              L39_1 = L39_1.ItemDetail
              L39_1 = L39_1.Config
              L39_1 = L39_1.ButtonType
              L39_1 = L39_1.Equip
              L40_1 = true
              L38_1(L39_1, L40_1)
            else
              L39_1 = L34_1
              L38_1 = L34_1.IsContainerItem
              L38_1(L39_1)
              L38_1 = clone
              L39_1 = Module
              L39_1 = L39_1.ItemDetail
              L39_1 = L39_1.Config
              L39_1 = L39_1.ButtonType
              L39_1 = L39_1.Equip
              L38_1 = L38_1(L39_1)
              L39_1 = Module
              L39_1 = L39_1.ItemDetail
              L39_1 = L39_1.Config
              L39_1 = L39_1.ButtonType
              L39_1 = L39_1.Replace
              L39_1 = L39_1.btnType
              L38_1.btnType = L39_1
              L39_1 = Module
              L39_1 = L39_1.ItemDetail
              L39_1 = L39_1.Config
              L39_1 = L39_1.ButtonType
              L39_1 = L39_1.Replace
              L39_1 = L39_1.txt
              L38_1.txt = L39_1
              L39_1 = Module
              L39_1 = L39_1.ItemDetail
              L39_1 = L39_1.Config
              L39_1 = L39_1.pcRightIconList
              L39_1 = L39_1.Replace
              L38_1.pcRightIcon = L39_1
              L39_1 = L4_1
              L40_1 = L38_1
              L41_1 = true
              L39_1(L40_1, L41_1)
            end
          end
        elseif L6_1 or L13_1 then
          L34_1 = table
          L34_1 = L34_1.insert
          L35_1 = L3_1
          L36_1 = L32_1
          L34_1(L35_1, L36_1)
        else
          L34_1 = table
          L34_1 = L34_1.insert
          L35_1 = L3_1
          L36_1 = L32_1
          L34_1(L35_1, L36_1)
        end
      end
    end
  elseif L10_1 and L11_1 then
    function L33_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2
      
      L1_2 = _UPVALUE0_.UnEquipPerkFromPerkItem
      L2_2 = A0_2
      L3_2 = _UPVALUE1_.GetSuitableSlot
      L4_2 = A0_2
      L3_2, L4_2 = L3_2(L4_2)
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = Module
      L1_2 = L1_2.ItemDetail
      L2_2 = L1_2
      L1_2 = L1_2.CloseItemDetailPanel
      L1_2(L2_2)
    end
    
    L34_1 = {}
    L34_1.fOnClick = L33_1
    L35_1 = Module
    L35_1 = L35_1.Inventory
    L35_1 = L35_1.Config
    L35_1 = L35_1.Loc
    L35_1 = L35_1.SelectionUnEquipPerkBtnText
    L34_1.txt = L35_1
    L35_1 = table
    L35_1 = L35_1.insert
    L36_1 = L3_1
    L37_1 = L34_1
    L35_1(L36_1, L37_1)
  end
  ::lbl_657::
  L33_1 = A0_1.InSlot
  if L33_1 then
    L33_1 = A0_1.InSlot
    L34_1 = L33_1
    L33_1 = L33_1.GetSlotGroup
    L33_1 = L33_1(L34_1)
    L34_1 = ESlotGroup
    L34_1 = L34_1.Nearby
    if L33_1 ~= L34_1 and not L9_1 then
      L33_1 = L4_1
      L34_1 = Module
      L34_1 = L34_1.ItemDetail
      L34_1 = L34_1.Config
      L34_1 = L34_1.ButtonType
      L34_1 = L34_1.Drop
      L33_1(L34_1)
    end
  end
  return L3_1
end

-- Original source =?, lines 1480-1654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CreateTransItemBtnList]
LootingLogic.CreateTransItemBtnList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
  L1_1 = A0_1.InSlot
  if not L1_1 then
    return
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = {}
    return L1_1
  end
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.IsInOBMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = {}
    return L1_1
  end
  L1_1 = A0_1.InSlot
  L1_1 = L1_1.SlotType
  L2_1 = ESlotType
  L2_1 = L2_1.SafeBox
  if L1_1 ~= L2_1 then
    L1_1 = A0_1.InSlot
    L1_1 = L1_1.SlotType
    L2_1 = ESlotType
    L2_1 = L2_1.KeyChain
    if L1_1 ~= L2_1 then
      goto lbl_33
    end
  end
  L1_1 = {}
  do return L1_1 end
  ::lbl_33::
  L1_1 = {}
  L2_1 = false
  L3_1 = false
  L4_1 = false
  L5_1 = false
  L6_1 = false
  L8_1 = A0_1
  L7_1 = A0_1.GetFeature
  L7_1 = L7_1(L8_1)
  L9_1 = L7_1
  L8_1 = L7_1.GetFeatureType
  L8_1 = L8_1(L9_1)
  L9_1 = false
  L10_1 = false
  L11_1 = false
  L12_1 = false
  L13_1 = false
  L14_1 = false
  L15_1 = false
  L16_1 = false
  L17_1 = false
  L18_1 = EFeatureType
  L18_1 = L18_1.Equipment
  if L8_1 == L18_1 then
    L19_1 = L7_1
    L18_1 = L7_1.IsKeyChain
    L18_1 = L18_1(L19_1)
    L9_1 = L18_1
    L19_1 = L7_1
    L18_1 = L7_1.IsChestHanging
    L18_1 = L18_1(L19_1)
    L14_1 = L18_1
    L19_1 = L7_1
    L18_1 = L7_1.IsHelmet
    L18_1 = L18_1(L19_1)
    L15_1 = L18_1
    L19_1 = L7_1
    L18_1 = L7_1.IsBreastPlate
    L18_1 = L18_1(L19_1)
    L16_1 = L18_1
    L19_1 = L7_1
    L18_1 = L7_1.IsBag
    L18_1 = L18_1(L19_1)
    L17_1 = L18_1
  else
    L18_1 = EFeatureType
    L18_1 = L18_1.Reward
    if L8_1 == L18_1 then
      L19_1 = L7_1
      L18_1 = L7_1.IsBlindBox
      L18_1 = L18_1(L19_1)
      L3_1 = L18_1
      L19_1 = L7_1
      L18_1 = L7_1.IsRandomGift
      L18_1 = L18_1(L19_1)
      L6_1 = L18_1
    else
      L18_1 = EFeatureType
      L18_1 = L18_1.Default
      if L8_1 == L18_1 then
        L19_1 = L7_1
        L18_1 = L7_1.IsCollectableItem
        L18_1 = L18_1(L19_1)
        L13_1 = L18_1
      else
        L18_1 = EFeatureType
        L18_1 = L18_1.Weapon
        if L8_1 == L18_1 then
          L19_1 = L7_1
          L18_1 = L7_1.IsWeapon
          L18_1 = L18_1(L19_1)
          L4_1 = L18_1
          L19_1 = L7_1
          L18_1 = L7_1.IsPoorWeapon
          L18_1 = L18_1(L19_1)
          L5_1 = L18_1
        else
          L18_1 = EFeatureType
          L18_1 = L18_1.Adapter
          if L8_1 == L18_1 then
            L19_1 = L7_1
            L18_1 = L7_1.IsAdapter
            L18_1 = L18_1(L19_1)
            L2_1 = L18_1
          else
            L18_1 = EFeatureType
            L18_1 = L18_1.Bullet
            if L8_1 == L18_1 then
              L10_1 = true
            else
              L18_1 = EFeatureType
              L18_1 = L18_1.Health
              if L8_1 == L18_1 then
                L12_1 = true
              else
                L18_1 = EFeatureType
                L18_1 = L18_1.Key
                if L8_1 == L18_1 then
                  L11_1 = true
                end
              end
            end
          end
        end
      end
    end
  end

  function L18_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_.bIsInCollectionRoom
    if L1_2 then
      L1_2 = Module
      L1_2 = L1_2.ItemDetail
      L1_2 = L1_2.Config
      L1_2 = L1_2.TransBtnType
      L1_2 = L1_2.ToCardBag
      if A0_2 == L1_2 then
        return
      end
      L1_2 = Module
      L1_2 = L1_2.ItemDetail
      L1_2 = L1_2.Config
      L1_2 = L1_2.TransBtnType
      L1_2 = L1_2.ToSafebox
      if A0_2 == L1_2 then
        return
      end
    end
    L1_2 = {}
    L2_2 = A0_1
    L1_2.item = L2_2
    L1_2.transBtnType = A0_2
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = _UPVALUE3_
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end

  L19_1 = A0_1.InSlot
  L20_1 = L19_1
  L19_1 = L19_1.GetSlotGroup
  L19_1 = L19_1(L20_1)
  L20_1 = _UPVALUE1_.GetSelfSlotGroup
  L20_1 = L20_1()
  L19_1 = L19_1 == L20_1
  L20_1 = A0_1.InSlot
  L20_1 = L20_1.SlotType
  L21_1 = ESlotType
  L21_1 = L21_1.ChestHangingContainer
  L20_1 = L20_1 == L21_1 and L20_1
  L21_1 = A0_1.InSlot
  L21_1 = L21_1.SlotType
  L22_1 = ESlotType
  L22_1 = L22_1.Pocket
  L21_1 = L21_1 == L22_1 and L21_1
  L22_1 = A0_1.InSlot
  L22_1 = L22_1.SlotType
  L23_1 = ESlotType
  L23_1 = L23_1.BagContainer
  L22_1 = L22_1 == L23_1 and L22_1
  L23_1 = A0_1.InSlot
  L23_1 = L23_1.SlotType
  L24_1 = ESlotType
  L24_1 = L24_1.SafeBoxContainer
  L23_1 = L23_1 == L24_1 and L23_1
  L24_1 = Server
  L24_1 = L24_1.InventoryServer
  L25_1 = L24_1
  L24_1 = L24_1.GetBagItem
  L24_1 = L24_1(L25_1)
  L25_1 = true
  L26_1 = SpecialPropsSlots
  if L26_1 then
    L26_1 = table
    L26_1 = L26_1.contains
    L27_1 = SpecialPropsSlots
    L28_1 = A0_1.InSlot
    L28_1 = L28_1.SlotType
    L26_1 = L26_1(L27_1, L28_1)
    if L26_1 then
      L25_1 = false
  end
  elseif L4_1 or L5_1 then
    if not L20_1 and not L21_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToChestOrPocket
      L26_1(L27_1)
    end
    if not L22_1 and L24_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToBag
      L26_1(L27_1)
    end
  elseif L11_1 then
    L26_1 = A0_1.InSlot
    L26_1 = L26_1.SlotType
    L27_1 = ESlotType
    L27_1 = L27_1.KeyChainContainer
    if L26_1 == L27_1 then
      L25_1 = false
    else
      if not L20_1 and not L21_1 then
        L26_1 = L18_1
        L27_1 = Module
        L27_1 = L27_1.ItemDetail
        L27_1 = L27_1.Config
        L27_1 = L27_1.TransBtnType
        L27_1 = L27_1.ToChestOrPocket
        L26_1(L27_1)
      end
      if not L22_1 and L24_1 then
        L26_1 = L18_1
        L27_1 = Module
        L27_1 = L27_1.ItemDetail
        L27_1 = L27_1.Config
        L27_1 = L27_1.TransBtnType
        L27_1 = L27_1.ToBag
        L26_1(L27_1)
      end
      if not L23_1 then
        L26_1 = L18_1
        L27_1 = Module
        L27_1 = L27_1.ItemDetail
        L27_1 = L27_1.Config
        L27_1 = L27_1.TransBtnType
        L27_1 = L27_1.ToSafebox
        L26_1(L27_1)
      end
    end
  elseif L2_1 then
    if not L20_1 and not L21_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToChestOrPocket
      L26_1(L27_1)
    end
    if not L22_1 and L24_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToBag
      L26_1(L27_1)
    end
  elseif L10_1 or L12_1 or L13_1 then
    if not L20_1 and not L21_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToChestOrPocket
      L26_1(L27_1)
    end
    if not L22_1 and L24_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToBag
      L26_1(L27_1)
    end
    if not L23_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToSafebox
      L26_1(L27_1)
    end
  elseif L14_1 then
    L26_1 = A0_1.InSlot
    L26_1 = L26_1.SlotType
    L27_1 = ESlotType
    L27_1 = L27_1.ChestHanging
    if (L26_1 ~= L27_1 or not L19_1) and not L20_1 and not L21_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToChestOrPocket
      L26_1(L27_1)
    end
    if not L22_1 and L24_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToBag
      L26_1(L27_1)
    end
  elseif L17_1 then
    if not L20_1 and not L21_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToChestOrPocket
      L26_1(L27_1)
    end
    L26_1 = A0_1.InSlot
    L26_1 = L26_1.SlotType
    L27_1 = ESlotType
    L27_1 = L27_1.Bag
    if (L26_1 ~= L27_1 or not L19_1) and not L22_1 and L24_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToBag
      L26_1(L27_1)
    end
  elseif L15_1 or L16_1 then
    if not L20_1 and not L21_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToChestOrPocket
      L26_1(L27_1)
    end
    if not L22_1 and L24_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToBag
      L26_1(L27_1)
    end
  elseif L3_1 or L6_1 then
    if not L20_1 and not L21_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToChestOrPocket
      L26_1(L27_1)
    end
    if not L22_1 and L24_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToBag
      L26_1(L27_1)
    end
  else
    if not L20_1 and not L21_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToChestOrPocket
      L26_1(L27_1)
    end
    if not L22_1 and L24_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToBag
      L26_1(L27_1)
    end
    if not L23_1 then
      L26_1 = L18_1
      L27_1 = Module
      L27_1 = L27_1.ItemDetail
      L27_1 = L27_1.Config
      L27_1 = L27_1.TransBtnType
      L27_1 = L27_1.ToSafebox
      L26_1(L27_1)
    end
  end
  if L25_1 then
    L26_1 = A0_1.InSlot
    if L26_1 then
      L26_1 = A0_1.InSlot
      L27_1 = L26_1
      L26_1 = L26_1.GetSlotGroup
      L26_1 = L26_1(L27_1)
      L27_1 = ESlotGroup
      L27_1 = L27_1.Nearby
      if L26_1 ~= L27_1 then
        L26_1 = L18_1
        L27_1 = Module
        L27_1 = L27_1.ItemDetail
        L27_1 = L27_1.Config
        L27_1 = L27_1.TransBtnType
        L27_1 = L27_1.ToRemove
        L26_1(L27_1)
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 1656-1753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenSimpleBtnListPanel]
LootingLogic.OpenSimpleBtnListPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L2_1 = A0_1.item
  L3_1 = CreateCommonDetailBtns
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1
  L5_1 = {}
  L3_1 = L5_1
  L5_1 = _UPVALUE1_.ipairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE1_.table
    L10_1 = L10_1.insert
    L11_1 = L3_1
    L12_1 = 1
    L13_1 = L9_1
    L10_1(L11_1, L12_1, L13_1)
  end

  function L5_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    
    function L0_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = _UPVALUE0_
      L0_3 = L0_3()
      L0_3.simpleBtnListPanelItem = nil
      L0_3 = A0_1
      if L0_3 then
        L0_3 = _UPVALUE2_.Module
        L0_3 = L0_3.Looting
        L1_3 = L0_3
        L0_3 = L0_3.DoSelectItem
        L2_3 = A0_1
        L3_3 = false
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = _UPVALUE2_.Module
        L0_3 = L0_3.Looting
        L0_3 = L0_3.Field
        L0_3 = L0_3.onCloseSimpleBtnListPanelCallback
        if L0_3 then
          L0_3 = _UPVALUE2_.Module
          L0_3 = L0_3.Looting
          L0_3 = L0_3.Field
          L0_3 = L0_3.onCloseSimpleBtnListPanelCallback
          L0_3()
          L0_3 = _UPVALUE2_.Module
          L0_3 = L0_3.Looting
          L0_3 = L0_3.Field
          L0_3.onCloseSimpleBtnListPanelCallback = nil
        end
      end
    end
    
    L1_2 = _UPVALUE0_
    L1_2 = L1_2()
    L2_2 = _UPVALUE3_
    L1_2.simpleBtnListPanelItem = L2_2
    L1_2 = {}
    L2_2 = A0_1
    L1_2.itemWidget = L2_2
    L2_2 = _UPVALUE2_.Module
    L2_2 = L2_2.ItemDetail
    L3_2 = L2_2
    L2_2 = L2_2.OpenSimpleBtnListPanel
    L4_2 = _UPVALUE3_
    L5_2 = _UPVALUE4_
    L6_2 = _UPVALUE5_
    L7_2 = L0_2
    L8_2 = nil
    L9_2 = L1_2
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  end

  L7_1 = L2_1
  L6_1 = L2_1.GetFeature
  L8_1 = _UPVALUE1_.EFeatureType
  L8_1 = L8_1.Key
  L6_1 = L6_1(L7_1, L8_1)
  if L6_1 then
    L6_1 = L2_1.InSlot
    if L6_1 then
      L6_1 = L2_1.InSlot
      L7_1 = L6_1
      L6_1 = L6_1.IsKeyContainerSlot
      L6_1 = L6_1(L7_1)
      if L6_1 then
        L6_1 = _UPVALUE1_.table
        L6_1 = L6_1.insert
        L7_1 = L3_1
        L8_1 = _UPVALUE1_.Module
        L8_1 = L8_1.ItemDetail
        L8_1 = L8_1.Config
        L8_1 = L8_1.ButtonType
        L8_1 = L8_1.LabelMark
        L6_1(L7_1, L8_1)
        L6_1 = L5_1
        L6_1()
        return
      end
    end
  end
  L6_1 = L2_1.num
  if 1 < L6_1 then
    L6_1 = _UPVALUE1_.table
    L6_1 = L6_1.insert
    L7_1 = L3_1
    L8_1 = GetButtonType
    L8_1 = L8_1()
    L8_1 = L8_1.FastSplit
    L6_1(L7_1, L8_1)
  end
  L6_1 = _UPVALUE1_.ipairs
  L7_1 = L3_1
  L6_1, L7_1, L8_1 = L6_1(L7_1)
  for L9_1, L10_1 in L6_1, L7_1, L8_1 do
    L11_1 = L10_1.btnType
    L12_1 = _UPVALUE1_.Module
    L12_1 = L12_1.ItemDetail
    L12_1 = L12_1.Config
    L12_1 = L12_1.ButtonType
    L12_1 = L12_1.Equip
    L12_1 = L12_1.btnType
    if L11_1 == L12_1 then
      L11_1 = _UPVALUE1_.clone
      L12_1 = _UPVALUE1_.Module
      L12_1 = L12_1.ItemDetail
      L12_1 = L12_1.Config
      L12_1 = L12_1.ButtonType
      L12_1 = L12_1.Equip
      L11_1 = L11_1(L12_1)
      L12_1 = _UPVALUE1_.Module
      L12_1 = L12_1.ItemDetail
      L12_1 = L12_1.Config
      L12_1 = L12_1.ButtonType
      L12_1 = L12_1.Replace
      L12_1 = L12_1.btnType
      L11_1.btnType = L12_1
      L12_1 = _UPVALUE1_.Module
      L12_1 = L12_1.ItemDetail
      L12_1 = L12_1.Config
      L12_1 = L12_1.ButtonType
      L12_1 = L12_1.Replace
      L12_1 = L12_1.txt
      L11_1.txt = L12_1
      L12_1 = _UPVALUE1_.Module
      L12_1 = L12_1.ItemDetail
      L12_1 = L12_1.Config
      L12_1 = L12_1.pcRightIconList
      L12_1 = L12_1.Replace
      L11_1.pcRightIcon = L12_1
      L13_1 = L2_1
      L12_1 = L2_1.GetFeature
      L14_1 = _UPVALUE1_.EFeatureType
      L14_1 = L14_1.Weapon
      L12_1 = L12_1(L13_1, L14_1)
      if L12_1 then
        L12_1 = _UPVALUE1_.Server
        L12_1 = L12_1.InventoryServer
        L13_1 = L12_1
        L12_1 = L12_1.GetSlot
        L14_1 = _UPVALUE1_.ESlotType
        L14_1 = L14_1.MainWeaponLeft
        L15_1 = _UPVALUE1_.ESlotGroup
        L15_1 = L15_1.Player
        L12_1 = L12_1(L13_1, L14_1, L15_1)
        L13_1 = _UPVALUE1_.Server
        L13_1 = L13_1.InventoryServer
        L14_1 = L13_1
        L13_1 = L13_1.GetSlot
        L15_1 = _UPVALUE1_.ESlotType
        L15_1 = L15_1.MainWeaponRight
        L16_1 = _UPVALUE1_.ESlotGroup
        L16_1 = L16_1.Player
        L13_1 = L13_1(L14_1, L15_1, L16_1)
        if L12_1 then
          L15_1 = L12_1
          L14_1 = L12_1.GetEquipItem
          L14_1 = L14_1(L15_1)
          if L14_1 and L13_1 then
            L15_1 = L13_1
            L14_1 = L13_1.GetEquipItem
            L14_1 = L14_1(L15_1)
            if L14_1 then
              L3_1[L9_1] = L11_1
            end
          end
        end
      else
        L13_1 = L2_1
        L12_1 = L2_1.IsEquipableItem
        L12_1 = L12_1(L13_1)
        if L12_1 then
          L12_1 = _UPVALUE1_.Server
          L12_1 = L12_1.InventoryServer
          L13_1 = L12_1
          L12_1 = L12_1.GetEquipmentDefaultSlot
          L14_1 = L2_1
          L15_1 = _UPVALUE1_.ESlotGroup
          L15_1 = L15_1.Player
          L12_1 = L12_1(L13_1, L14_1, L15_1)
          L14_1 = L12_1
          L13_1 = L12_1.GetEquipItem
          L13_1 = L13_1(L14_1)
          if L13_1 then
            L3_1[L9_1] = L11_1
          end
        end
      end
    end
  end
  L6_1 = _UPVALUE1_.Server
  L6_1 = L6_1.LootingServer
  L7_1 = L6_1
  L6_1 = L6_1.GetCurrentSelectorData
  L6_1 = L6_1(L7_1)
  if L6_1 and L2_1 then
    L6_1 = L2_1.InSlot
    if L6_1 then
      L6_1 = L2_1.InSlot
      L7_1 = L6_1
      L6_1 = L6_1.GetSlotGroup
      L6_1 = L6_1(L7_1)
      L7_1 = _UPVALUE1_.ESlotGroup
      L7_1 = L7_1.Player
      if L6_1 == L7_1 then
        L6_1 = L2_1.InSlot
        L7_1 = L6_1
        L6_1 = L6_1.IsEquipableSlot
        L6_1 = L6_1(L7_1)
        if not L6_1 then
          L6_1 = _UPVALUE1_.table
          L6_1 = L6_1.insert
          L7_1 = L3_1
          L8_1 = GetButtonType
          L8_1 = L8_1()
          L8_1 = L8_1.Move
          L6_1(L7_1, L8_1)
        end
      end
    end
  end
  L7_1 = L2_1
  L6_1 = L2_1.GetFeature
  L6_1 = L6_1(L7_1)
  L8_1 = L6_1
  L7_1 = L6_1.GetFeatureType
  L7_1 = L7_1(L8_1)
  L8_1 = _UPVALUE1_.EFeatureType
  L8_1 = L8_1.Weapon
  L9_1 = L6_1
  L8_1 = L6_1.IsWeapon
  L8_1 = L7_1 == L8_1 and L8_1
  if L8_1 then
    L9_1 = _UPVALUE1_.Server
    L9_1 = L9_1.CollectionRoomServer
    L10_1 = L9_1
    L9_1 = L9_1.IsItemOnCabinet
    L11_1 = L2_1.gid
    L9_1 = L9_1(L10_1, L11_1)
    if not L9_1 then
      L10_1 = L6_1
      L9_1 = L6_1.GetRawDescObj
      L9_1 = L9_1(L10_1)
      L11_1 = L9_1
      L10_1 = L9_1.GetCurrentAmmoItemId
      L10_1 = L10_1(L11_1)
      if L10_1 and L10_1 ~= 0 then
        L11_1 = _UPVALUE1_.table
        L11_1 = L11_1.insert
        L12_1 = L3_1
        L13_1 = _UPVALUE1_.Module
        L13_1 = L13_1.ItemDetail
        L13_1 = L13_1.Config
        L13_1 = L13_1.ButtonType
        L13_1 = L13_1.UnEquipBullet
        L11_1(L12_1, L13_1)
      end
    end
  end
  L9_1 = _UPVALUE1_.table
  L9_1 = L9_1.insert
  L10_1 = L3_1
  L11_1 = _UPVALUE1_.Module
  L11_1 = L11_1.ItemDetail
  L11_1 = L11_1.Config
  L11_1 = L11_1.ButtonType
  L11_1 = L11_1.OpenDetailPanel
  L9_1(L10_1, L11_1)
  L9_1 = _UPVALUE1_.Module
  L9_1 = L9_1.ItemDetail
  L10_1 = L9_1
  L9_1 = L9_1.IsShowLabelMarkBtn
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  if L9_1 then
    L9_1 = _UPVALUE1_.table
    L9_1 = L9_1.insert
    L10_1 = L3_1
    L11_1 = _UPVALUE1_.Module
    L11_1 = L11_1.ItemDetail
    L11_1 = L11_1.Config
    L11_1 = L11_1.ButtonType
    L11_1 = L11_1.LabelMark
    L9_1(L10_1, L11_1)
  end
  L9_1 = L5_1
  L9_1()
end

-- Original source =?, lines 1755-1759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CloseSimpleBtnListPanel]
LootingLogic.CloseSimpleBtnListPanel = function(A0_1)
  local L1_1, L2_1
  if A0_1 then
    L1_1 = _ENV
    L1_1 = L1_1()
    L1_1 = L1_1.simpleBtnListPanelItem
    if L1_1 ~= A0_1 then
      goto lbl_12
    end
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.ItemDetail
  L2_1 = L1_1
  L1_1 = L1_1.CloseSimpleBtnListPanel
  L1_1(L2_1)
  ::lbl_12::
end

-- Original source =?, lines 1761-1765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OpenItemSplitPanel]
LootingLogic.OpenItemSplitPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A0_1 then
    L2_1 = A0_1.num
    if 1 < L2_1 then
      L2_1 = Module
      L2_1 = L2_1.ItemDetail
      L3_1 = L2_1
      L2_1 = L2_1.OpenItemSplitPanel
      L4_1 = A0_1
      L5_1 = A1_1
      L2_1(L3_1, L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 1767-1770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetAICharacterNameConfig]
LootingLogic.GetAICharacterNameConfig = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.TableManager
  L2_1 = L1_1
  L1_1 = L1_1.GetTable
  L3_1 = "AICharacterName"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = L1_1[A0_1]
  return L2_1
end

-- Original source =?, lines 1772-1789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:IsScav]
LootingLogic.IsScav = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = UGameplayStatics
  L0_1 = L0_1.GetPlayerController
  L1_1 = GetWorld
  L1_1 = L1_1()
  L2_1 = 0
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L1_1 = false
    L2_1 = false
    return L1_1, L2_1
  end
  L1_1 = L0_1.PlayerState
  if not L1_1 then
    L2_1 = false
    L3_1 = false
    return L2_1, L3_1
  end
  L3_1 = L1_1
  L2_1 = L1_1.GetCharacterModeId
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1 == 2
  if L2_1 then
    L3_1 = L2_1
    L5_1 = L1_1
    L4_1 = L1_1.GetCharacterIsWanted
    L4_1, L5_1 = L4_1(L5_1)
    return L3_1, L4_1, L5_1
  else
    L3_1 = false
    L4_1 = false
    return L3_1, L4_1
  end
end

-- Original source =?, lines 1791-1800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CheckHasEquipAny]
LootingLogic.CheckHasEquipAny = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = ipairs
  L3_1 = A0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = Server
    L7_1 = L7_1.InventoryServer
    L8_1 = L7_1
    L7_1 = L7_1.GetSlot
    L9_1 = L6_1
    L10_1 = A1_1
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L9_1 = L7_1
    L8_1 = L7_1.GetEquipItem
    L8_1 = L8_1(L9_1)
    if L8_1 ~= nil then
      L8_1 = true
      return L8_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 1802-1823.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetDeathReasonTxt]
LootingLogic.GetDeathReasonTxt = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1.BeKilledType
  L2_1 = Loc
  L2_1 = L2_1.DeathKeyword_None
  L3_1 = _UPVALUE1_.EKilledByWeapon
  if L1_1 == L3_1 then
    L3_1 = A0_1.KillerWeaponID
    L4_1 = _UPVALUE2_.GetItemConfigById
    L5_1 = L3_1
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L5_1 = _UPVALUE3_.tostring
      L6_1 = L4_1.Name
      L5_1 = L5_1(L6_1)
      L2_1 = L5_1
    else
      L5_1 = Loc
      L2_1 = L5_1.DeathKeyword_Weapon
    end
    L5_1 = _UPVALUE3_.string
    L5_1 = L5_1.format
    L6_1 = Loc
    L6_1 = L6_1.DeathDescriptionText_KillByPlayer
    L7_1 = A0_1.KillerName
    L8_1 = L2_1
    return L5_1(L6_1, L7_1, L8_1)
  else
    L3_1 = _UPVALUE1_.EkilledByVehicle
    if L1_1 == L3_1 then
      L3_1 = Loc
      L2_1 = L3_1.DeathKeyword_Vehicle
    else
      L3_1 = _UPVALUE1_.EkilledBySelf
      if L1_1 == L3_1 then
        L3_1 = Loc
        L2_1 = L3_1.DeathKeyword_Self
      else
        L3_1 = _UPVALUE1_.EkilledByPoisonGas
        if L1_1 == L3_1 then
          L3_1 = Loc
          L2_1 = L3_1.DeathKeyword_PosionGas
        end
      end
    end
  end
  L3_1 = _UPVALUE3_.string
  L3_1 = L3_1.format
  L4_1 = Loc
  L4_1 = L4_1.DeathDescriptionText
  L5_1 = L2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1896-1913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetLootResultTip]
LootingLogic.GetLootResultTip = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = nil
  L3_1 = A1_1.item
  L4_1 = A1_1.targetLoc
  L5_1 = A1_1.originLoc
  L6_1 = EItemMoveResult_Success
  if A0_1 == L6_1 then
    if L4_1 then
      L6_1 = L4_1.ItemSlot
      if L6_1 then
        L6_1 = L4_1.ItemSlot
        L6_1 = L6_1.SlotType
        L7_1 = _UPVALUE1_.ESlotType
        L7_1 = L7_1.NearbyPickups
        if L6_1 == L7_1 and L5_1 then
          L6_1 = L5_1.ItemSlot
          if L6_1 then
            L6_1 = L5_1.ItemSlot
            L6_1 = L6_1.SlotType
            L7_1 = _UPVALUE1_.ESlotType
            L7_1 = L7_1.NearbyPickups
            if L6_1 ~= L7_1 then
              L6_1 = _UPVALUE1_.string
              L6_1 = L6_1.format
              L7_1 = _UPVALUE2_.Loc
              L7_1 = L7_1.LootingDropItemSuccess
              L8_1 = L3_1.name
              L6_1 = L6_1(L7_1, L8_1)
              L2_1 = L6_1
            end
          end
        end
      end
    end
  else
    L6_1 = _UPVALUE2_.MapItemMoveResult2Tip
    L2_1 = L6_1[A0_1]
  end
  return L2_1
end

-- Original source =?, lines 1915-1921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetInteratorComponent]
LootingLogic.GetInteratorComponent = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCharacter
  L0_1 = L0_1(L1_1)
  L1_1 = isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = L0_1.InteractorComponent
    return L1_1
  end
  L1_1 = nil
  return L1_1
end

-- Original source =?, lines 1923-1929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetItemSearchSpeedRate]
LootingLogic.GetItemSearchSpeedRate = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCharacter
  L0_1 = L0_1(L1_1)
  L1_1 = isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L0_1
    L1_1 = L0_1.GetItemSearchSpeedRate
    return L1_1(L2_1)
  end
  L1_1 = 1
  return L1_1
end

-- Original source =?, lines 1936-1990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetLootSelectorDatas]
LootingLogic.GetLootSelectorDatas = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L0_1 = {}
  L1_1 = GetInteratorComponent
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = _UPVALUE1_.pairs
    L3_1 = L1_1.CurrentPotentialInteractors
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = L6_1.InteractorType
      L8_1 = L6_1.InteractableProxy
      L8_1 = L8_1.Interactor
      L9_1 = _UPVALUE2_.EInteractorType
      L9_1 = L9_1.PickupBox
      if L7_1 == L9_1 then
        if L8_1 == nil then
          goto lbl_114
        end
        L9_1 = {}
        L11_1 = L8_1
        L10_1 = L8_1.IsOpenBox
        L10_1 = L10_1(L11_1)
        if L10_1 then
          L10_1 = _UPVALUE1_.EGamePickupType
          L10_1 = L10_1.SceneBox
          if L10_1 then
            goto lbl_30
          end
        end
        L10_1 = _UPVALUE1_.EGamePickupType
        L10_1 = L10_1.DropContainer
        ::lbl_30::
        L9_1.type = L10_1
        L10_1 = {}
        L11_1 = L8_1
        L10_1[1] = L11_1
        L9_1.interactors = L10_1
        L10_1 = _UPVALUE1_.table
        L10_1 = L10_1.insert
        L11_1 = L0_1
        L12_1 = L9_1
        L10_1(L11_1, L12_1)
      else
        L9_1 = _UPVALUE2_.EInteractorType
        L9_1 = L9_1.Deadbody
        if L7_1 == L9_1 then
          if L8_1 ~= nil then
            L9_1 = {}
            L10_1 = _UPVALUE1_.EGamePickupType
            L10_1 = L10_1.NearbyDeadBody
            L9_1.type = L10_1
            L10_1 = {}
            L11_1 = L8_1
            L10_1[1] = L11_1
            L9_1.interactors = L10_1
            L10_1 = _UPVALUE1_.table
            L10_1 = L10_1.insert
            L11_1 = L0_1
            L12_1 = L9_1
            L10_1(L11_1, L12_1)
          end
        else
          L9_1 = _UPVALUE2_.EInteractorType
          L9_1 = L9_1.NearbyPickup
          if L7_1 == L9_1 then
            L9_1 = {}
            L10_1 = L6_1.isBrunchofItem
            if L10_1 == true then
              L10_1 = _UPVALUE1_.pairs
              L11_1 = L6_1.AllInteractors
              L10_1, L11_1, L12_1 = L10_1(L11_1)
              for L13_1, L14_1 in L10_1, L11_1, L12_1 do
                L15_1 = _UPVALUE1_.table
                L15_1 = L15_1.insert
                L16_1 = L9_1
                L17_1 = L14_1
                L15_1(L16_1, L17_1)
              end
            else
              L10_1 = _UPVALUE1_.table
              L10_1 = L10_1.insert
              L11_1 = L9_1
              L12_1 = L8_1
              L10_1(L11_1, L12_1)
            end
            L10_1 = {}
            L11_1 = _UPVALUE1_.EGamePickupType
            L11_1 = L11_1.NearbyPickups
            L10_1.type = L11_1
            L10_1.interactors = L9_1
            L11_1 = _UPVALUE1_.table
            L11_1 = L11_1.insert
            L12_1 = L0_1
            L13_1 = L10_1
            L11_1(L12_1, L13_1)
          else
            L9_1 = _UPVALUE2_.EInteractorType
            L9_1 = L9_1.ShopStation
            if L7_1 == L9_1 then
              L9_1 = {}
              L10_1 = _UPVALUE1_.EGamePickupType
              L10_1 = L10_1.ShopStation
              L9_1.type = L10_1
              L10_1 = {}
              L11_1 = L8_1
              L10_1[1] = L11_1
              L9_1.interactors = L10_1
              L10_1 = _UPVALUE1_.table
              L10_1 = L10_1.insert
              L11_1 = L0_1
              L12_1 = L9_1
              L10_1(L11_1, L12_1)
            end
          end
        end
      end
      ::lbl_114::
    end
  end
  return L0_1
end

-- Original source =?, lines 1993-2012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetLootSelectorData]
LootingLogic.GetLootSelectorData = function(A0_1, A1_1)
  local L2_1
  L2_1 = {}
  L2_1.type = A0_1
  L2_1.interactors = A1_1
  return L2_1
end

-- Original source =?, lines 2014-2017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:IsInteractingShopStation]
LootingLogic.IsInteractingShopStation = function()
  local L0_1, L1_1, L2_1
  L0_1 = Server
  L0_1 = L0_1.LootingServer
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentSelectorData
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L1_1 = L0_1.type
    L2_1 = EGamePickupType
    L2_1 = L2_1.ShopStation
  end
  L1_1 = L1_1 == L2_1 or L1_1
  return L1_1
end

-- Original source =?, lines 2020-2046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetSuitableSlot]
LootingLogic.GetSuitableSlot = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = nil
  L5_1 = A0_1
  L4_1 = A0_1.GetFeatureType
  L4_1 = L4_1(L5_1)
  if not L3_1 and A2_1 then
    L6_1 = A0_1
    L5_1 = A0_1.IsEquipableItem
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = EFeatureType
      L5_1 = L5_1.Weapon
      if L4_1 == L5_1 then
        L5_1 = Server
        L5_1 = L5_1.InventoryServer
        L6_1 = L5_1
        L5_1 = L5_1.GetEquipmentAvailableSlot
        L7_1 = A0_1
        L8_1 = A1_1
        L5_1 = L5_1(L6_1, L7_1, L8_1)
        L3_1 = L5_1
      else
        L5_1 = EFeatureType
        L5_1 = L5_1.Equipment
        if L4_1 == L5_1 then
          L5_1 = Server
          L5_1 = L5_1.InventoryServer
          L6_1 = L5_1
          L5_1 = L5_1.GetEquipmentEmptySlot
          L7_1 = A0_1
          L8_1 = A1_1
          L5_1 = L5_1(L6_1, L7_1, L8_1)
          L3_1 = L5_1
        else
          L5_1 = EFeatureType
          L5_1 = L5_1.Health
          if L4_1 == L5_1 then
            L5_1 = Server
            L5_1 = L5_1.InventoryServer
            L6_1 = L5_1
            L5_1 = L5_1.GetSlot
            L7_1 = ESlotType
            L7_1 = L7_1.Medicine
            L8_1 = A1_1
            L5_1 = L5_1(L6_1, L7_1, L8_1)
            L7_1 = L5_1
            L6_1 = L5_1.GetEquipItem
            L6_1 = L6_1(L7_1)
            if L6_1 then
              L7_1 = _UPVALUE1_.CheckItemCanCombine
              L8_1 = L6_1
              L9_1 = A0_1
              L7_1 = L7_1(L8_1, L9_1)
              if not L7_1 then
                goto lbl_59
              end
            end
            L3_1 = L5_1
            goto lbl_60
            ::lbl_59::
            L3_1 = nil
          end
        end
      end
    end
  end
  ::lbl_60::
  if not L3_1 then
    L5_1 = _UPVALUE2_.GetItemAvaiableCarrySlot
    L6_1 = A0_1
    L7_1 = A1_1
    L5_1 = L5_1(L6_1, L7_1)
    L3_1 = L5_1
  end
  return L3_1
end

-- Original source =?, lines 2049-2075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:QuickLootItem]
LootingLogic.QuickLootItem = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L5_1 = setdefault
  L6_1 = A4_1
  L7_1 = false
  L5_1 = L5_1(L6_1, L7_1)
  A4_1 = L5_1
  L5_1 = false
  L6_1 = _UPVALUE1_.GetSuitableSlot
  L7_1 = A0_1
  L8_1 = A1_1
  L9_1 = A3_1
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  if L6_1 then
    L7_1 = IsHD
    L7_1 = L7_1()
    if L7_1 then
      L7_1 = _UPVALUE2_.IsGamepad
      L7_1 = L7_1()
      if L7_1 then
        _UPVALUE3_.bEnableScrollToItem = false
      end
    end
    L7_1 = _UPVALUE4_.DoPlaceItem
    L8_1 = A0_1
    L9_1 = L6_1
    L10_1 = A4_1
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L5_1 = L7_1
  elseif A4_1 then
    L7_1 = Facade
    L7_1 = L7_1.GameFlowManager
    L8_1 = L7_1
    L7_1 = L7_1.GetPlayerState
    L7_1 = L7_1(L8_1)
    L8_1 = isvalid
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    if L8_1 then
      L8_1 = L7_1.bJailBreak
      if L8_1 and A0_1 then
        L9_1 = A0_1
        L8_1 = A0_1.IsEquipableItem
        L8_1 = L8_1(L9_1)
        if L8_1 then
          L8_1 = Module
          L8_1 = L8_1.CommonTips
          L9_1 = L8_1
          L8_1 = L8_1.ShowSimpleTip
          L10_1 = Module
          L10_1 = L10_1.Looting
          L10_1 = L10_1.Config
          L10_1 = L10_1.Loc
          L10_1 = L10_1.LootingFail_JailBreakFobidden
          L8_1(L9_1, L10_1)
      end
    end
    else
      L8_1 = Module
      L8_1 = L8_1.Looting
      L9_1 = L8_1
      L8_1 = L8_1.IsInAutoLootState
      L8_1 = L8_1(L9_1)
      if L8_1 then
        L8_1 = LuaGlobalEvents
        L8_1 = L8_1.evtServerShowTip
        L9_1 = L8_1
        L8_1 = L8_1.Invoke
        L10_1 = _UPVALUE5_.Loc
        L10_1 = L10_1.NotAllowedOperateInAutoLoot
        L8_1(L9_1, L10_1)
      else
        L8_1 = Module
        L8_1 = L8_1.CommonTips
        L9_1 = L8_1
        L8_1 = L8_1.ShowSimpleTip
        L10_1 = _UPVALUE5_.Loc
        L10_1 = L10_1.LootingFailNoEnoughSpaceTip
        L8_1(L9_1, L10_1)
      end
    end
  end
  L7_1 = L5_1
  L8_1 = L6_1
  return L7_1, L8_1
end

-- Original source =?, lines 2078-2107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:DiscardOperation]
LootingLogic.DiscardOperation = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = A0_1
  L1_1 = A0_1.TryGetRootGunItem
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = Module
    L2_1 = L2_1.FastEquip
    L3_1 = L2_1
    L2_1 = L2_1.CheckFastUnEquip
    L4_1 = A0_1
    L5_1 = L1_1
    L6_1 = true
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
    if L2_1 then
      L2_1 = Server
      L2_1 = L2_1.InventoryServer
      L3_1 = L2_1
      L2_1 = L2_1.GetSlot
      L4_1 = ESlotType
      L4_1 = L4_1.NearbyPickups
      L5_1 = ESlotGroup
      L5_1 = L5_1.Nearby
      L2_1 = L2_1(L3_1, L4_1, L5_1)
      L3_1 = Module
      L3_1 = L3_1.FastEquip
      L4_1 = L3_1
      L3_1 = L3_1.FastUnEquip
      L5_1 = L1_1
      L6_1 = nil
      L7_1 = A0_1
      L8_1 = nil
      L9_1 = -1
      L10_1 = -1
      L11_1 = 0
      L12_1 = false
      L13_1 = nil
      return L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    end
    L2_1 = false
    return L2_1
  end
  L2_1 = A0_1.InSlot
  if L2_1 == nil then
    L2_1 = false
    return L2_1
  end
  L2_1 = A0_1.InSlot
  L2_1 = L2_1.SlotType
  L3_1 = ESlotType
  L3_1 = L3_1.NearbyPickups
  if L2_1 ~= L3_1 then
    L2_1 = A0_1.InSlot
    L3_1 = L2_1
    L2_1 = L2_1.GetSlotGroup
    L2_1 = L2_1(L3_1)
    L3_1 = ESlotGroup
    L3_1 = L3_1.Nearby
    if L2_1 ~= L3_1 then
      goto lbl_73
    end
    L2_1 = A0_1.InSlot
    L3_1 = L2_1
    L2_1 = L2_1.IsEquipContainerSlot
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_73
    end
  end
  L2_1 = Module
  L2_1 = L2_1.CommonTips
  L3_1 = L2_1
  L2_1 = L2_1.ShowSimpleTip
  L4_1 = Module
  L4_1 = L4_1.Looting
  L4_1 = L4_1.Config
  L4_1 = L4_1.Loc
  L4_1 = L4_1.CannotDiscardedRepeatedly
  L5_1 = 2
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = false
  do return L2_1 end
  ::lbl_73::
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.NearbyPickups
  L5_1 = ESlotGroup
  L5_1 = L5_1.Nearby
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = _UPVALUE1_.DoPlaceItem
  L4_1 = A0_1
  L5_1 = L2_1
  return L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2109-2114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:_ProcessItemUseReason]
LootingLogic.ProcessItemUseReason = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.Looting
  L1_1 = L1_1.Config
  L1_1 = L1_1.MapUseItemResult2Tip
  L1_1 = L1_1[A0_1]
  if L1_1 then
    L2_1 = Module
    L2_1 = L2_1.CommonTips
    L3_1 = L2_1
    L2_1 = L2_1.ShowSimpleTip
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 2116-2124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:ReqEquipWeaponItemById]
LootingLogic.ReqEquipWeaponItemById = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCharacterInventoryMgr
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = false
    return L3_1
  end
  L4_1 = L2_1
  L3_1 = L2_1.AttemptEquipItemByID
  L5_1 = A0_1
  L6_1 = A1_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 2126-2135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:ReqEquipWeaponItemByGid]
LootingLogic.ReqEquipWeaponItemByGid = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCharacterInventoryMgr
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = false
    return L2_1
  end
  L3_1 = L1_1
  L2_1 = L1_1.AttemptEquipItem
  L4_1 = A0_1
  L5_1 = _UPVALUE1_.Attach_None
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.Switch2Weapon
  L3_1 = A0_1
  return L2_1(L3_1)
end

-- Original source =?, lines 2137-2166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:ReqUnEquipAmmoByGunGid]
LootingLogic.ReqUnEquipAmmoByGunGid = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCharacterInventoryMgr
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_.bIsInCollectionRoom
  if L2_1 then
    L2_1 = ELoadAmmoResult
    L2_1 = L2_1.Fail
    return L2_1
  end
  L2_1 = Module
  L2_1 = L2_1.Looting
  L3_1 = L2_1
  L2_1 = L2_1.IsInAutoLootState
  L2_1 = L2_1(L3_1)
  if L2_1 and A0_1 then
    L2_1 = A0_1.InSlot
    if L2_1 then
      L2_1 = A0_1.InSlot
      L3_1 = L2_1
      L2_1 = L2_1.GetSlotGroup
      L2_1 = L2_1(L3_1)
      L3_1 = Server
      L3_1 = L3_1.LootingServer
      L4_1 = L3_1
      L3_1 = L3_1.GetSelfSlotGroup
      L3_1 = L3_1(L4_1)
      if L2_1 ~= L3_1 then
        L2_1 = _UPVALUE2_
        L3_1 = "LootingLogic.ReqUnEquipAmmoByGunGid not allowed in auto loot"
        L2_1(L3_1)
        L2_1 = ELoadAmmoResult
        L2_1 = L2_1.InAutoLoot
        return L2_1
      end
    end
  end
  L2_1 = TimeUtil
  L2_1 = L2_1.GetCurrentTimeMillis
  L2_1 = L2_1()
  L3_1 = _UPVALUE3_
  L3_1 = L3_1()
  L3_1 = L3_1.reqUnEquipAmmoTime
  if 0 < L3_1 then
    L3_1 = _UPVALUE3_
    L3_1 = L3_1()
    L3_1 = L3_1.reqUnEquipAmmoTime
    L3_1 = L2_1 - L3_1
    if L3_1 < 0.3 then
      L3_1 = false
      return L3_1
    end
  end
  L3_1 = _UPVALUE3_
  L3_1 = L3_1()
  L3_1.reqUnEquipAmmoTime = L2_1
  L3_1 = _UPVALUE4_.GetPutInSafeBoxFirstArray
  L4_1 = A0_1.gid
  L3_1 = L3_1(L4_1)
  L5_1 = L1_1
  L4_1 = L1_1.ServerWeaponUnEquipAmmo
  L6_1 = A0_1.gid
  L7_1 = 0
  L8_1 = L3_1
  L9_1 = 0
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  L4_1 = true
  return L4_1
end

-- Original source =?, lines 2168-2177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:Switch2Weapon]
LootingLogic.Switch2Weapon = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCharacterInventoryMgr
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.AttemptSwitchWeaponByGid
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
    L2_1 = true
    return L2_1
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 2179-2198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:ReloadWeapon]
LootingLogic.ReloadWeapon = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = GetWeaponWrapper
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.CanChangeClip
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L5_1 = L3_1
    L4_1 = L3_1.GetCarriedAmmoCount
    L4_1 = L4_1(L5_1)
    if L4_1 == 0 then
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.CommonTips
      L6_1 = L5_1
      L5_1 = L5_1.ShowSimpleTip
      L7_1 = _UPVALUE1_.Module
      L7_1 = L7_1.Looting
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.NoAvailableAmmo
      L5_1(L6_1, L7_1)
    else
      L5_1 = _UPVALUE1_.Module
      L5_1 = L5_1.CommonTips
      L6_1 = L5_1
      L5_1 = L5_1.ShowSimpleTip
      L7_1 = _UPVALUE1_.Module
      L7_1 = L7_1.Looting
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.NoNeed2Reload
      L5_1(L6_1, L7_1)
    end
    L5_1 = false
    return L5_1
  end
  L5_1 = L3_1
  L4_1 = L3_1.Reload
  L4_1(L5_1)
  L4_1 = _UPVALUE2_.Events
  L4_1 = L4_1.evtPostReloadWeapon
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = A2_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = true
  return L4_1
end

-- Original source =?, lines 2200-2202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetSearchAudioByQuality]
LootingLogic.GetSearchAudioByQuality = function(A0_1)
  local L1_1
  L1_1 = Module
  L1_1 = L1_1.Looting
  L1_1 = L1_1.Config
  L1_1 = L1_1.MapQuality2SearchAudio
  L1_1 = L1_1[A0_1]
  if not L1_1 then
    L1_1 = Module
    L1_1 = L1_1.Looting
    L1_1 = L1_1.Config
    L1_1 = L1_1.MapQuality2SearchAudio
    L1_1 = L1_1[0]
  end
  return L1_1
end

-- Original source =?, lines 2205-2210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CheckIsRealWeapon]
LootingLogic.CheckIsRealWeapon = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCharacter
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetRealWeapon
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1.WeaponGuid
  L4_1 = A0_1.gid
  L3_1 = L3_1 == L4_1
  return L3_1
end

-- Original source =?, lines 2213-2259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CommonBuildDragDropInfoInLooting].<upvalue:(*no name)>
LootingLogic.CommonBuildDragDropInfoInLooting = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L0_1 = {}
  L1_1 = Server
  L1_1 = L1_1.InventoryServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.MainWeaponLeft
  L4_1 = Server
  L4_1 = L4_1.LootingServer
  L5_1 = L4_1
  L4_1 = L4_1.GetSelfSlotGroup
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L4_1(L5_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.MainWeaponRight
  L5_1 = Server
  L5_1 = L5_1.LootingServer
  L6_1 = L5_1
  L5_1 = L5_1.GetSelfSlotGroup
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L5_1(L6_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L4_1 = L3_1
  L3_1 = L3_1.GetSlot
  L5_1 = ESlotType
  L5_1 = L5_1.Pistrol
  L6_1 = Server
  L6_1 = L6_1.LootingServer
  L7_1 = L6_1
  L6_1 = L6_1.GetSelfSlotGroup
  L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L6_1(L7_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L4_1 = Server
  L4_1 = L4_1.InventoryServer
  L5_1 = L4_1
  L4_1 = L4_1.GetSlot
  L6_1 = ESlotType
  L6_1 = L6_1.Helmet
  L7_1 = Server
  L7_1 = L7_1.LootingServer
  L8_1 = L7_1
  L7_1 = L7_1.GetSelfSlotGroup
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L7_1(L8_1)
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L5_1 = Server
  L5_1 = L5_1.InventoryServer
  L6_1 = L5_1
  L5_1 = L5_1.GetSlot
  L7_1 = ESlotType
  L7_1 = L7_1.BreastPlate
  L8_1 = Server
  L8_1 = L8_1.LootingServer
  L9_1 = L8_1
  L8_1 = L8_1.GetSelfSlotGroup
  L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L8_1(L9_1)
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L6_1 = Server
  L6_1 = L6_1.InventoryServer
  L7_1 = L6_1
  L6_1 = L6_1.GetSlot
  L8_1 = ESlotType
  L8_1 = L8_1.Bag
  L9_1 = Server
  L9_1 = L9_1.LootingServer
  L10_1 = L9_1
  L9_1 = L9_1.GetSelfSlotGroup
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L9_1(L10_1)
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L7_1 = Server
  L7_1 = L7_1.InventoryServer
  L8_1 = L7_1
  L7_1 = L7_1.GetSlot
  L9_1 = ESlotType
  L9_1 = L9_1.ChestHanging
  L10_1 = Server
  L10_1 = L10_1.LootingServer
  L11_1 = L10_1
  L10_1 = L10_1.GetSelfSlotGroup
  L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L10_1(L11_1)
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L8_1 = Server
  L8_1 = L8_1.InventoryServer
  L9_1 = L8_1
  L8_1 = L8_1.GetSlot
  L10_1 = ESlotType
  L10_1 = L10_1.ChestHangingContainer
  L11_1 = Server
  L11_1 = L11_1.LootingServer
  L12_1 = L11_1
  L11_1 = L11_1.GetSelfSlotGroup
  L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L11_1(L12_1)
  L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L9_1 = Server
  L9_1 = L9_1.InventoryServer
  L10_1 = L9_1
  L9_1 = L9_1.GetSlot
  L11_1 = ESlotType
  L11_1 = L11_1.Pocket
  L12_1 = Server
  L12_1 = L12_1.LootingServer
  L13_1 = L12_1
  L12_1 = L12_1.GetSelfSlotGroup
  L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L12_1(L13_1)
  L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L10_1 = Server
  L10_1 = L10_1.InventoryServer
  L11_1 = L10_1
  L10_1 = L10_1.GetSlot
  L12_1 = ESlotType
  L12_1 = L12_1.BagContainer
  L13_1 = Server
  L13_1 = L13_1.LootingServer
  L14_1 = L13_1
  L13_1 = L13_1.GetSelfSlotGroup
  L13_1, L14_1, L15_1, L16_1, L17_1 = L13_1(L14_1)
  L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  L11_1 = Server
  L11_1 = L11_1.InventoryServer
  L12_1 = L11_1
  L11_1 = L11_1.GetSlot
  L13_1 = ESlotType
  L13_1 = L13_1.SafeBoxContainer
  L14_1 = Server
  L14_1 = L14_1.LootingServer
  L15_1 = L14_1
  L14_1 = L14_1.GetSelfSlotGroup
  L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1)
  L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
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
  L1_1 = Server
  L1_1 = L1_1.LootingServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentInteractorType
  L1_1 = L1_1(L2_1)
  L2_1 = EGamePickupType
  L2_1 = L2_1.NearbyDeadBody
  if L1_1 == L2_1 then
    L2_1 = table
    L2_1 = L2_1.append
    L3_1 = L0_1
    L4_1 = {}
    L5_1 = Server
    L5_1 = L5_1.InventoryServer
    L6_1 = L5_1
    L5_1 = L5_1.GetSlot
    L7_1 = ESlotType
    L7_1 = L7_1.MainWeaponLeft
    L8_1 = ESlotGroup
    L8_1 = L8_1.DeadBody
    L5_1 = L5_1(L6_1, L7_1, L8_1)
    L6_1 = Server
    L6_1 = L6_1.InventoryServer
    L7_1 = L6_1
    L6_1 = L6_1.GetSlot
    L8_1 = ESlotType
    L8_1 = L8_1.MainWeaponRight
    L9_1 = ESlotGroup
    L9_1 = L9_1.DeadBody
    L6_1 = L6_1(L7_1, L8_1, L9_1)
    L7_1 = Server
    L7_1 = L7_1.InventoryServer
    L8_1 = L7_1
    L7_1 = L7_1.GetSlot
    L9_1 = ESlotType
    L9_1 = L9_1.Pistrol
    L10_1 = ESlotGroup
    L10_1 = L10_1.DeadBody
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L8_1 = Server
    L8_1 = L8_1.InventoryServer
    L9_1 = L8_1
    L8_1 = L8_1.GetSlot
    L10_1 = ESlotType
    L10_1 = L10_1.Helmet
    L11_1 = ESlotGroup
    L11_1 = L11_1.DeadBody
    L8_1 = L8_1(L9_1, L10_1, L11_1)
    L9_1 = Server
    L9_1 = L9_1.InventoryServer
    L10_1 = L9_1
    L9_1 = L9_1.GetSlot
    L11_1 = ESlotType
    L11_1 = L11_1.BreastPlate
    L12_1 = ESlotGroup
    L12_1 = L12_1.DeadBody
    L9_1 = L9_1(L10_1, L11_1, L12_1)
    L10_1 = Server
    L10_1 = L10_1.InventoryServer
    L11_1 = L10_1
    L10_1 = L10_1.GetSlot
    L12_1 = ESlotType
    L12_1 = L12_1.Bag
    L13_1 = ESlotGroup
    L13_1 = L13_1.DeadBody
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L11_1 = Server
    L11_1 = L11_1.InventoryServer
    L12_1 = L11_1
    L11_1 = L11_1.GetSlot
    L13_1 = ESlotType
    L13_1 = L13_1.ChestHanging
    L14_1 = ESlotGroup
    L14_1 = L14_1.DeadBody
    L11_1 = L11_1(L12_1, L13_1, L14_1)
    L12_1 = Server
    L12_1 = L12_1.InventoryServer
    L13_1 = L12_1
    L12_1 = L12_1.GetSlot
    L14_1 = ESlotType
    L14_1 = L14_1.ChestHangingContainer
    L15_1 = ESlotGroup
    L15_1 = L15_1.DeadBody
    L12_1 = L12_1(L13_1, L14_1, L15_1)
    L13_1 = Server
    L13_1 = L13_1.InventoryServer
    L14_1 = L13_1
    L13_1 = L13_1.GetSlot
    L15_1 = ESlotType
    L15_1 = L15_1.Pocket
    L16_1 = ESlotGroup
    L16_1 = L16_1.DeadBody
    L13_1 = L13_1(L14_1, L15_1, L16_1)
    L14_1 = Server
    L14_1 = L14_1.InventoryServer
    L15_1 = L14_1
    L14_1 = L14_1.GetSlot
    L16_1 = ESlotType
    L16_1 = L16_1.BagContainer
    L17_1 = ESlotGroup
    L17_1 = L17_1.DeadBody
    L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1, L16_1, L17_1)
    L4_1[1] = L5_1
    L4_1[2] = L6_1
    L4_1[3] = L7_1
    L4_1[4] = L8_1
    L4_1[5] = L9_1
    L4_1[6] = L10_1
    L4_1[7] = L11_1
    L4_1[8] = L12_1
    L4_1[9] = L13_1
    L4_1[10] = L14_1
    L4_1[11] = L15_1
    L4_1[12] = L16_1
    L4_1[13] = L17_1
    L2_1(L3_1, L4_1)
  else
    L2_1 = EGamePickupType
    L2_1 = L2_1.SceneBox
    if L1_1 == L2_1 then
      L2_1 = table
      L2_1 = L2_1.append
      L3_1 = L0_1
      L4_1 = {}
      L5_1 = Server
      L5_1 = L5_1.InventoryServer
      L6_1 = L5_1
      L5_1 = L5_1.GetSlot
      L7_1 = ESlotType
      L7_1 = L7_1.NearbyContainer
      L8_1 = ESlotGroup
      L8_1 = L8_1.Nearby
      L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L5_1(L6_1, L7_1, L8_1)
      L4_1[1] = L5_1
      L4_1[2] = L6_1
      L4_1[3] = L7_1
      L4_1[4] = L8_1
      L4_1[5] = L9_1
      L4_1[6] = L10_1
      L4_1[7] = L11_1
      L4_1[8] = L12_1
      L4_1[9] = L13_1
      L4_1[10] = L14_1
      L4_1[11] = L15_1
      L4_1[12] = L16_1
      L4_1[13] = L17_1
      L2_1(L3_1, L4_1)
    else
      L2_1 = EGamePickupType
      L2_1 = L2_1.DropContainer
      if L1_1 == L2_1 then
        L2_1 = table
        L2_1 = L2_1.append
        L3_1 = L0_1
        L4_1 = {}
        L5_1 = Server
        L5_1 = L5_1.InventoryServer
        L6_1 = L5_1
        L5_1 = L5_1.GetSlot
        L7_1 = ESlotType
        L7_1 = L7_1.Bag
        L8_1 = ESlotGroup
        L8_1 = L8_1.Nearby
        L5_1 = L5_1(L6_1, L7_1, L8_1)
        L6_1 = Server
        L6_1 = L6_1.InventoryServer
        L7_1 = L6_1
        L6_1 = L6_1.GetSlot
        L8_1 = ESlotType
        L8_1 = L8_1.BagContainer
        L9_1 = ESlotGroup
        L9_1 = L9_1.Nearby
        L6_1 = L6_1(L7_1, L8_1, L9_1)
        L7_1 = Server
        L7_1 = L7_1.InventoryServer
        L8_1 = L7_1
        L7_1 = L7_1.GetSlot
        L9_1 = ESlotType
        L9_1 = L9_1.ChestHanging
        L10_1 = ESlotGroup
        L10_1 = L10_1.Nearby
        L7_1 = L7_1(L8_1, L9_1, L10_1)
        L8_1 = Server
        L8_1 = L8_1.InventoryServer
        L9_1 = L8_1
        L8_1 = L8_1.GetSlot
        L10_1 = ESlotType
        L10_1 = L10_1.ChestHangingContainer
        L11_1 = ESlotGroup
        L11_1 = L11_1.Nearby
        L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L8_1(L9_1, L10_1, L11_1)
        L4_1[1] = L5_1
        L4_1[2] = L6_1
        L4_1[3] = L7_1
        L4_1[4] = L8_1
        L4_1[5] = L9_1
        L4_1[6] = L10_1
        L4_1[7] = L11_1
        L4_1[8] = L12_1
        L4_1[9] = L13_1
        L4_1[10] = L14_1
        L4_1[11] = L15_1
        L4_1[12] = L16_1
        L4_1[13] = L17_1
        L2_1(L3_1, L4_1)
      else
        L2_1 = EGamePickupType
        L2_1 = L2_1.NearbyPickups
        if L1_1 == L2_1 then
          L2_1 = table
          L2_1 = L2_1.append
          L3_1 = L0_1
          L4_1 = {}
          L5_1 = Server
          L5_1 = L5_1.InventoryServer
          L6_1 = L5_1
          L5_1 = L5_1.GetSlot
          L7_1 = ESlotType
          L7_1 = L7_1.NearbyPickups
          L8_1 = ESlotGroup
          L8_1 = L8_1.Nearby
          L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L5_1(L6_1, L7_1, L8_1)
          L4_1[1] = L5_1
          L4_1[2] = L6_1
          L4_1[3] = L7_1
          L4_1[4] = L8_1
          L4_1[5] = L9_1
          L4_1[6] = L10_1
          L4_1[7] = L11_1
          L4_1[8] = L12_1
          L4_1[9] = L13_1
          L4_1[10] = L14_1
          L4_1[11] = L15_1
          L4_1[12] = L16_1
          L4_1[13] = L17_1
          L2_1(L3_1, L4_1)
        end
      end
    end
  end
  return L0_1
end

-- Original source =?, lines 2262-2327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CommonBuildDragDropInfoInLooting]
LootingLogic.CommonBuildDragDropInfoInLooting__L2262_2327 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L2_1 = {}
  L2_1.item = A0_1
  L2_1.itemPreview = A1_1
  L3_1 = {}
  L2_1.allAvailableSlots = L3_1
  L2_1.defaultTargetSlot = nil
  if not A0_1 then
    return L2_1
  end
  L3_1 = EnableUseCacheToSpeedUp
  L4_1 = true
  L3_1(L4_1)
  L3_1 = {}
  L4_1 = _UPVALUE1_
  L4_1 = L4_1()
  L5_1 = _UPVALUE2_.ItemMoveCmd
  L6_1 = L5_1
  L5_1 = L5_1.NewIns
  L5_1 = L5_1(L6_1)
  L6_1 = A0_1.InSlot
  if L6_1 then
    L6_1 = A0_1.InSlot
    L7_1 = L6_1
    L6_1 = L6_1.GetItemLocation
    L8_1 = A0_1
    L6_1 = L6_1(L7_1, L8_1)
    if L6_1 then
      goto lbl_29
    end
  end
  L6_1 = nil
  ::lbl_29::
  L7_1 = _UPVALUE2_.ItemLocation
  L8_1 = L7_1
  L7_1 = L7_1.PoolObtain
  L7_1 = L7_1(L8_1)
  L8_1 = _UPVALUE2_.pairs
  L9_1 = L4_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L14_1 = L7_1
    L13_1 = L7_1.Reset
    L13_1(L14_1)
    L14_1 = L12_1
    L13_1 = L12_1.CheckItemFitSlot
    L15_1 = A0_1
    L13_1 = L13_1(L14_1, L15_1)
    if L13_1 then
      L13_1 = ShouldCheckEquippedNotEmptyContainer
      L14_1 = A0_1
      L15_1 = L12_1
      L13_1 = L13_1(L14_1, L15_1)
      if L13_1 then
        L14_1 = L7_1
        L13_1 = L7_1.Init
        L15_1 = L12_1
        L16_1 = -1
        L17_1 = -1
        L13_1(L14_1, L15_1, L16_1, L17_1)
      else
        L14_1 = L12_1
        L13_1 = L12_1.IsEquipableSlot
        L13_1 = L13_1(L14_1)
        if L13_1 then
          L14_1 = L7_1
          L13_1 = L7_1.InitEquipLoc
          L15_1 = L12_1
          L13_1(L14_1, L15_1)
        else
          L13_1 = L12_1.SlotType
          L14_1 = _UPVALUE2_.ESlotType
          L14_1 = L14_1.NearbyPickups
          if L13_1 == L14_1 then
            L14_1 = L7_1
            L13_1 = L7_1.InitAnywhereLoc
            L15_1 = L12_1
            L16_1 = A0_1
            L13_1(L14_1, L15_1, L16_1)
          else
            L14_1 = L12_1
            L13_1 = L12_1.TryFindLocationForItem
            L15_1 = A0_1
            L13_1 = L13_1(L14_1, L15_1)
            if L13_1 then
              L15_1 = L7_1
              L14_1 = L7_1.InitFromOtherLocation
              L16_1 = L13_1
              L14_1(L15_1, L16_1)
            else
              L14_1 = TryPlaceItems
              L15_1 = {}
              L16_1 = A0_1
              L15_1[1] = L16_1
              L16_1 = L12_1
              L14_1 = L14_1(L15_1, L16_1)
              if L14_1 then
                L15_1 = L7_1
                L14_1 = L7_1.Init
                L16_1 = L12_1
                L17_1 = -1
                L18_1 = -1
                L14_1(L15_1, L16_1, L17_1, L18_1)
              end
            end
          end
        end
      end
    end
    if L7_1 then
      L13_1 = L7_1.ItemSlot
      if L13_1 then
        if L6_1 then
          L14_1 = L5_1
          L13_1 = L5_1.InitCmd
          L15_1 = A0_1
          L16_1 = L6_1
          L17_1 = L7_1
          L13_1(L14_1, L15_1, L16_1, L17_1)
          L14_1 = L5_1
          L13_1 = L5_1.CheckIsValid
          L15_1 = false
          L13_1 = L13_1(L14_1, L15_1)
          if L13_1 then
            L13_1 = _UPVALUE2_.table
            L13_1 = L13_1.insert
            L14_1 = L3_1
            L15_1 = L12_1
            L13_1(L14_1, L15_1)
          end
        else
          L14_1 = A0_1
          L13_1 = A0_1.GetRootGid
          L13_1 = L13_1(L14_1)
          if L13_1 ~= 0 then
            L13_1 = _UPVALUE2_.table
            L13_1 = L13_1.insert
            L14_1 = L3_1
            L15_1 = L12_1
            L13_1(L14_1, L15_1)
          end
        end
      end
    end
  end
  L8_1 = _UPVALUE2_.ItemLocation
  L9_1 = L8_1
  L8_1 = L8_1.PoolFree
  L10_1 = L7_1
  L8_1(L9_1, L10_1)
  L2_1.allAvailableSlots = L3_1
  L8_1 = SetCacheAvailableSlotsForItem
  L9_1 = A0_1
  L10_1 = L3_1
  L8_1(L9_1, L10_1)
  L8_1 = _UPVALUE3_.GetAutoSnapSlotInLooting
  L9_1 = A0_1
  L8_1 = L8_1(L9_1)
  L2_1.defaultTargetSlot = L8_1
  L8_1 = EnableUseCacheToSpeedUp
  L9_1 = false
  L8_1(L9_1)
  return L2_1
end

-- Original source =?, lines 2329-2351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CheckIsDragFromLeft]
LootingLogic.CheckIsDragFromLeft = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = A0_1.WidgetReference
  if A1_1 then
    L3_1 = UWidgetLayoutLibrary
    L3_1 = L3_1.GetViewportWidgetGeometry
    L4_1 = GetWorld
    L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L4_1()
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
    L5_1 = L3_1
    L4_1 = L3_1.GetLocalSize
    L4_1 = L4_1(L5_1)
    L6_1 = L2_1
    L5_1 = L2_1.GetCachedGeometry
    L5_1 = L5_1(L6_1)
    L7_1 = L5_1
    L6_1 = L5_1.GetAbsolutePositionAtCoordinates
    L8_1 = LuaGlobalConst
    L8_1 = L8_1.CENTER_CENTER_VECTOR
    L6_1 = L6_1(L7_1, L8_1)
    L8_1 = L3_1
    L7_1 = L3_1.AbsoluteToLocal
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    L8_1 = L7_1.X
    L9_1 = L4_1.X
    L9_1 = L9_1 * 0.5
    L8_1 = L8_1 <= L9_1
    return L8_1
  else
    L3_1 = L2_1.item
    if L3_1 then
      L4_1 = L3_1.InSlot
      if L4_1 then
        goto lbl_36
      end
    end
    L4_1 = nil
    ::lbl_36::
    if L4_1 then
      L6_1 = L4_1
      L5_1 = L4_1.GetSlotGroup
      L5_1 = L5_1(L6_1)
      L6_1 = ESlotGroup
      L6_1 = L6_1.Player
      L5_1 = L5_1 == L6_1
      return L5_1
    else
      L5_1 = false
      return L5_1
    end
  end
end

-- Original source =?, lines 2354-2356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OnInteractDetailNotify].<upvalue:(*no name)>
LootingLogic.OnInteractDetailNotify = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L1_1 = L1_1()
  L2_1 = L1_1
  L1_1 = L1_1.SetItemDetailForLootPanel
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2358-2388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OnInteractDetailNotify]
LootingLogic.OnInteractDetailNotify__L2358_2388 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L3_1 = nil
  if A2_1 == 0 or A2_1 == 2 then
    L4_1 = ItemBase
    L5_1 = L4_1
    L4_1 = L4_1.New
    L6_1 = A0_1
    L7_1 = 1
    L8_1 = nil
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
    L3_1 = L4_1
    L3_1.bUseRenderTexture = false
  elseif A2_1 == 1 then
    L4_1 = Server
    L4_1 = L4_1.LootingServer
    L5_1 = L4_1
    L4_1 = L4_1.InitNearbyPickupData
    L6_1 = {}
    L7_1 = A1_1
    L6_1[1] = L7_1
    L4_1 = L4_1(L5_1, L6_1)
    L3_1 = L4_1[1]
    if not L3_1 then
      return
    end
  else
    return
  end
  L4_1 = _UPVALUE1_
  L4_1 = L4_1()
  L5_1 = L4_1
  L4_1 = L4_1.GetItemDetailForLootPanel
  L4_1 = L4_1(L5_1)
  L5_1 = isvalid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if not L5_1 then
    L5_1 = _UPVALUE1_
    L5_1 = L5_1()
    L6_1 = L5_1
    L5_1 = L5_1.GetItemDetailForLootHandle
    L5_1 = L5_1(L6_1)
    if not L5_1 then
      L6_1 = Facade
      L6_1 = L6_1.UIManager
      L7_1 = L6_1
      L6_1 = L6_1.AsyncShowUI
      L8_1 = UIName2ID
      L8_1 = L8_1.ItemDetailForLoot
      L9_1 = _UPVALUE2_
      L10_1 = nil
      L11_1 = L3_1
      L12_1 = A2_1
      L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
      L5_1 = L6_1
      L6_1 = _UPVALUE1_
      L6_1 = L6_1()
      L7_1 = L6_1
      L6_1 = L6_1.SetItemDetailForLootHandle
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
    end
  else
    L6_1 = L4_1
    L5_1 = L4_1.Update
    L7_1 = L3_1
    L8_1 = A2_1
    L5_1(L6_1, L7_1, L8_1)
    L6_1 = L4_1
    L5_1 = L4_1.Show
    L5_1(L6_1)
  end
end

-- Original source =?, lines 2391-2426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:OnSwitchInteractDetailNotify]
LootingLogic.OnSwitchInteractDetailNotify = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = nil
  if A2_1 == 0 or A2_1 == 2 then
    L4_1 = ItemBase
    L5_1 = L4_1
    L4_1 = L4_1.New
    L6_1 = A0_1
    L7_1 = 1
    L8_1 = nil
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
    L3_1 = L4_1
    L3_1.bUseRenderTexture = false
  elseif A2_1 == 1 then
    L4_1 = Server
    L4_1 = L4_1.LootingServer
    L5_1 = L4_1
    L4_1 = L4_1.InitNearbyPickupData
    L6_1 = {}
    L7_1 = A1_1
    L6_1[1] = L7_1
    L4_1 = L4_1(L5_1, L6_1)
    L3_1 = L4_1[1]
    if not L3_1 then
      return
    end
  else
    return
  end
  L4_1 = _UPVALUE1_
  L4_1 = L4_1()
  L5_1 = L4_1
  L4_1 = L4_1.GetItemDetailForLootPanel
  L4_1 = L4_1(L5_1)
  L5_1 = isvalid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if not L5_1 then
    L5_1 = Facade
    L5_1 = L5_1.UIManager
    L6_1 = L5_1
    L5_1 = L5_1.AsyncShowUI
    L7_1 = UIName2ID
    L7_1 = L7_1.ItemDetailForLoot
    L8_1 = _UPVALUE2_
    L9_1 = nil
    L10_1 = L3_1
    L11_1 = A2_1
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  else
    L5_1 = isvalid
    L6_1 = L4_1._itemDetailHandle
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = L4_1._itemDetailHandle
      L6_1 = L5_1
      L5_1 = L5_1.GetUIIns
      L5_1 = L5_1(L6_1)
      L6_1 = isvalid
      L7_1 = L5_1
      L6_1 = L6_1(L7_1)
      if L6_1 then
        L6_1 = L5_1._curUIState
        L7_1 = LuaUIBaseView
        L7_1 = L7_1.EUIState
        L7_1 = L7_1.Show
        if L6_1 == L7_1 then
          L6_1 = Module
          L6_1 = L6_1.ItemDetail
          L7_1 = L6_1
          L6_1 = L6_1.CloseItemDetailPanel
          L6_1(L7_1)
      end
      else
        L7_1 = L4_1
        L6_1 = L4_1.Update
        L8_1 = L3_1
        L9_1 = A2_1
        L6_1(L7_1, L8_1, L9_1)
      end
    end
  end
end

-- Original source =?, lines 2428-2436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:TryCloseInteractDetailNotify]
LootingLogic.TryCloseInteractDetailNotify = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L0_1 = L0_1()
  L1_1 = L0_1
  L0_1 = L0_1.GetItemDetailForLootPanel
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.isvalid
    L2_1 = L0_1._itemDetailHandle
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = L0_1._itemDetailHandle
      L2_1 = L1_1
      L1_1 = L1_1.GetUIIns
      L1_1 = L1_1(L2_1)
      L2_1 = _UPVALUE1_.isvalid
      L3_1 = L1_1
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = L1_1._curUIState
        L3_1 = _UPVALUE1_.LuaUIBaseView
        L3_1 = L3_1.EUIState
        L3_1 = L3_1.Show
        if L2_1 == L3_1 then
          L2_1 = _UPVALUE1_.Module
          L2_1 = L2_1.ItemDetail
          L3_1 = L2_1
          L2_1 = L2_1.CloseItemDetailPanel
          L2_1(L3_1)
        end
      end
    end
  end
end

-- Original source =?, lines 2438-2446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CloseItemDetailForLootPanel]
LootingLogic.CloseItemDetailForLootPanel = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L0_1 = L0_1()
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.GetItemDetailForLootPanel
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE1_.isvalid
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.HideView
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 2448-2453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:ClientReportLootInteraction]
LootingLogic.ClientReportLootInteraction = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCharacterInventoryMgr
  L1_1 = L1_1(L2_1)
  if L1_1 and A0_1 then
    L3_1 = L1_1
    L2_1 = L1_1.ClientReportLootInteraction
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 2455-2472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CheckFirstPickUpTeamMateItem]
LootingLogic.CheckFirstPickUpTeamMateItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  if not A0_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = A0_1.item
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsTeammateBind
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _ENV
    L1_1 = L1_1()
    L2_1 = L1_1
    L1_1 = L1_1.GetFirstPickUpTeammateItem
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE1_
    L3_1 = "LootingLogic.CheckFirstPickUpTeamMateItem"
    L4_1 = A0_1.item
    L4_1 = L4_1.name
    L5_1 = L1_1
    L2_1(L3_1, L4_1, L5_1)
    if L1_1 then
      L2_1 = A0_1.Reason
      L3_1 = _UPVALUE2_.PropChangeType
      L3_1 = L3_1.Add
      if L2_1 == L3_1 then
        L2_1 = A0_1.NewLoc
        L2_1 = L2_1.ItemSlot
        L3_1 = L2_1
        L2_1 = L2_1.GetSlotGroup
        L2_1 = L2_1(L3_1)
        L3_1 = _UPVALUE2_.ESlotGroup
        L3_1 = L3_1.Player
        if L2_1 == L3_1 then
          L2_1 = _UPVALUE2_.Facade
          L2_1 = L2_1.GameFlowManager
          L3_1 = L2_1
          L2_1 = L2_1.IsInOBMode
          L2_1 = L2_1(L3_1)
          if not L2_1 then
            L2_1 = _UPVALUE2_.Module
            L2_1 = L2_1.CommonTips
            L3_1 = L2_1
            L2_1 = L2_1.ShowSimpleTip
            L4_1 = _UPVALUE2_.Module
            L4_1 = L4_1.Looting
            L4_1 = L4_1.Config
            L4_1 = L4_1.Loc
            L4_1 = L4_1.LootingFirstPickUpTeammateItemTip
            L2_1(L3_1, L4_1)
          end
          L2_1 = _ENV
          L2_1 = L2_1()
          L3_1 = L2_1
          L2_1 = L2_1.SetFirstPickUpTeammateItem
          L4_1 = false
          L2_1(L3_1, L4_1)
          L2_1 = _UPVALUE1_
          L3_1 = "LootingLogic.CheckFirstPickUpTeamMateItem设置了"
          L4_1 = _ENV
          L4_1 = L4_1()
          L5_1 = L4_1
          L4_1 = L4_1.GetFirstPickUpTeammateItem
          L4_1, L5_1 = L4_1(L5_1)
          L2_1(L3_1, L4_1, L5_1)
          L2_1 = true
          return L2_1
        end
      end
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2474-2487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:CheckCurrentMapHasKeyChain]
LootingLogic.CheckCurrentMapHasKeyChain = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = Module
  L0_1 = L0_1.Guide
  L1_1 = L0_1
  L0_1 = L0_1.IsInNewPlayerMatch
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = false
    return L0_1
  end
  L0_1 = Facade
  L0_1 = L0_1.TableManager
  L1_1 = L0_1
  L0_1 = L0_1.GetTable
  L2_1 = "Key/KeyBox"
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_.GetCurrentMapId
  L1_1 = L1_1()
  L2_1 = pairs
  L3_1 = L0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_.CheckKeyIndexMatchCurrentMapId
    L8_1 = L6_1.MapID
    L9_1 = L1_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      L7_1 = true
      return L7_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 2489-2504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetPlayerGainValue]
LootingLogic.GetPlayerGainValue = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = nil
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetOBInvMgr
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L0_1 = L1_1.InventoryRepData
  else
    L2_1 = _UPVALUE1_
    L3_1 = L2_1
    L2_1 = L2_1.Get
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1
    L2_1 = L2_1.GetGPCharacterInventoryMgr
    L2_1 = L2_1(L3_1)
    L3_1 = isvalid
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L0_1 = L2_1.RepData
    end
  end
  if not L0_1 then
    L2_1 = 0
    return L2_1
  end
  L2_1 = math
  L2_1 = L2_1.max
  L3_1 = L0_1.GainValue
  L4_1 = 0
  return L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2506-2521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetPickupCurrency]
LootingLogic.GetPickupCurrency = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = nil
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetOBInvMgr
  L1_1 = L1_1(L2_1)
  L2_1 = isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L0_1 = L1_1.InventoryRepData
  else
    L2_1 = _UPVALUE1_
    L3_1 = L2_1
    L2_1 = L2_1.Get
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1
    L2_1 = L2_1.GetGPCharacterInventoryMgr
    L2_1 = L2_1(L3_1)
    L3_1 = isvalid
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L0_1 = L2_1.RepData
    end
  end
  if not L0_1 then
    L2_1 = 0
    return L2_1
  end
  L2_1 = L0_1.PickupCurrency
  return L2_1
end

-- Original source =?, lines 2523-2545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:ScrollToTargetWidget]
LootingLogic.ScrollToTargetWidget = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = _ENV
    L0_2 = L0_2()
    L0_2 = L0_2.bDisableScrollSearchedItem
    if L0_2 then
      return
    end
    L0_2 = _UPVALUE1_.Module
    L0_2 = L0_2.CommonWidget
    L1_2 = L0_2
    L0_2 = L0_2.SetItemScrollCmd
    L2_2 = _UPVALUE2_
    L3_2 = A0_1
    L0_2(L1_2, L2_2, L3_2)
  end

  L5_1 = A1_1.item
  L6_1 = L5_1
  L5_1 = L5_1.GetLastModifyReason
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE2_.SearchState
  L5_1 = L5_1 == L6_1
  L6_1 = _UPVALUE1_.PropChangeType
  L6_1 = L6_1.Modify
  if A2_1 == L6_1 and L5_1 then
  else
    L6_1 = L4_1
    L6_1()
  end
end

-- Original source =?, lines 2547-2558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:HasInspectButton]
LootingLogic.HasInspectButton = function(A0_1)
  local L1_1, L2_1, L3_1
  if A0_1 then
    L1_1 = A0_1.InSlot
    if L1_1 then
      L1_1 = A0_1.InSlot
      L2_1 = L1_1
      L1_1 = L1_1.GetSlotGroup
      L1_1 = L1_1(L2_1)
      L2_1 = ESlotGroup
      L2_1 = L2_1.Player
      if L1_1 ~= L2_1 then
        L2_1 = ESlotGroup
        L2_1 = L2_1.CollectionRoom
        if L1_1 ~= L2_1 then
          goto lbl_27
        end
      end
      L2_1 = _UPVALUE1_.GetItemConfigById
      L3_1 = A0_1.id
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L3_1 = L2_1.bHighValueItemNeedInspection
        if L3_1 then
          L3_1 = true
          return L3_1
        end
      end
    end
  end
  ::lbl_27::
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2561-2568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:HasDeployVehicleButton]
LootingLogic.HasDeployVehicleButton = function(A0_1)
  local L1_1, L2_1, L3_1
  if A0_1 then
    L1_1 = A0_1.InSlot
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.GetFeature
      L3_1 = EFeatureType
      L3_1 = L3_1.Default
      L1_1 = L1_1(L2_1, L3_1)
      if L1_1 then
        L3_1 = L1_1
        L2_1 = L1_1.IsDeployVehicle
        L2_1 = L2_1(L3_1)
        if L2_1 then
          goto lbl_17
        end
      end
      L2_1 = false
      ::lbl_17::
      return L2_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2570-2581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:HasSpecialInspectButton]
LootingLogic.HasSpecialInspectButton = function(A0_1)
  local L1_1, L2_1, L3_1
  if A0_1 then
    L1_1 = A0_1.InSlot
    if L1_1 then
      L1_1 = A0_1.InSlot
      L2_1 = L1_1
      L1_1 = L1_1.GetSlotGroup
      L1_1 = L1_1(L2_1)
      L2_1 = ESlotGroup
      L2_1 = L2_1.Player
      if L1_1 ~= L2_1 then
        L2_1 = ESlotGroup
        L2_1 = L2_1.CollectionRoom
        if L1_1 ~= L2_1 then
          goto lbl_27
        end
      end
      L2_1 = _UPVALUE1_.GetItemAssetById
      L3_1 = A0_1.id
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L3_1 = L2_1.bUseInspectPro
        if L3_1 then
          L3_1 = true
          return L3_1
        end
      end
    end
  end
  ::lbl_27::
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2584-2597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:HasFootballButtons]
LootingLogic.HasFootballButtons = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = bIsInCollectionRoom
  if L1_1 then
    L1_1 = false
    return L1_1
  end
  if A0_1 then
    L1_1 = A0_1.InSlot
    if L1_1 then
      L1_1 = A0_1.InSlot
      L2_1 = L1_1
      L1_1 = L1_1.GetSlotGroup
      L1_1 = L1_1(L2_1)
      L2_1 = _UPVALUE1_.ESlotGroup
      L2_1 = L2_1.Player
      if L1_1 ~= L2_1 then
        L2_1 = _UPVALUE1_.ESlotGroup
        L2_1 = L2_1.CollectionRoom
        if L1_1 ~= L2_1 then
          goto lbl_31
        end
      end
      L3_1 = A0_1
      L2_1 = A0_1.GetFeature
      L4_1 = _UPVALUE1_.EFeatureType
      L4_1 = L4_1.Default
      L2_1 = L2_1(L3_1, L4_1)
      L3_1 = L2_1 or L3_1
      if L2_1 then
        L4_1 = L2_1
        L3_1 = L2_1.IsFootball
        L3_1 = L3_1(L4_1)
      end
      return L3_1
    end
  end
  ::lbl_31::
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2600-2611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:HasPlayPokerButton]
LootingLogic.HasPlayPokerButton = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = bIsInCollectionRoom
  if L1_1 then
    L1_1 = false
    return L1_1
  end
  if A0_1 then
    L1_1 = A0_1.InSlot
    if L1_1 then
      L1_1 = A0_1.InSlot
      L2_1 = L1_1
      L1_1 = L1_1.GetSlotGroup
      L1_1 = L1_1(L2_1)
      L2_1 = _UPVALUE1_.ESlotGroup
      L2_1 = L2_1.Player
      if L1_1 ~= L2_1 then
        L2_1 = _UPVALUE1_.ESlotGroup
        L2_1 = L2_1.CollectionRoom
        if L1_1 ~= L2_1 then
          goto lbl_31
        end
      end
      L2_1 = A0_1.IsPokerBox
      if L2_1 then
        L3_1 = A0_1
        L2_1 = A0_1.IsPokerBox
        L2_1 = L2_1(L3_1)
        if L2_1 then
          goto lbl_30
        end
      end
      L2_1 = false
      ::lbl_30::
      return L2_1
    end
  end
  ::lbl_31::
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2618-2624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetButtonType]
LootingLogic.GetButtonType = function()
  local L0_1, L1_1
  L0_1 = IsConsole
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = Module
    L0_1 = L0_1.ItemDetail
    L0_1 = L0_1.Config
    L0_1 = L0_1.ButtonTypeConsole
    return L0_1
  else
    L0_1 = Module
    L0_1 = L0_1.ItemDetail
    L0_1 = L0_1.Config
    L0_1 = L0_1.ButtonType
    return L0_1
  end
end

-- Original source =?, lines 2627-2634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetCurSwimOxygenPercent]
LootingLogic.GetCurSwimOxygenPercent = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCharacter
  L0_1 = L0_1(L1_1)
  L1_1 = isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = isvalid
    L2_1 = L0_1.Comboard
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = L0_1.Comboard
      L2_1 = L1_1
      L1_1 = L1_1.GetCurSwimOxygenPercent
      return L1_1(L2_1)
    end
  end
  L1_1 = 1
  return L1_1
end

-- Original source =?, lines 2636-2646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:GetSafeBoxSkinID]
LootingLogic.GetSafeBoxSkinID = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetOBOrLocalPlayerState
  L0_1 = L0_1(L1_1)
  L1_1 = isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = L0_1.SafeBoxSkinID
    if L1_1 ~= 0 then
      L1_1 = L0_1.SafeBoxSkinID
      return L1_1
    end
  end
  L1_1 = 0
  return L1_1
end

-- Original source =?, lines 2648-2662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:MovePanelToLayer]
LootingLogic.MovePanelToLayer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetNewHUDManager
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.GetHudControllerByName
    L5_1 = A0_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L5_1 = L3_1
      L4_1 = L3_1.GetView
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L5_1 = _UPVALUE1_.Get
        L6_1 = GetGameInstance
        L6_1, L7_1, L8_1, L9_1 = L6_1()
        L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
        if L5_1 then
          L6_1 = L5_1.PersistentRootUIView
          if L6_1 then
            L6_1 = L5_1.PersistentRootUIView
            L7_1 = L6_1
            L6_1 = L6_1.MovePanelToLayer
            L8_1 = L4_1
            L9_1 = A1_1
            L6_1(L7_1, L8_1, L9_1)
          end
        end
      end
    end
  end
end

-- Original source =?, lines 2665-2675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:HasFalloutValue]
LootingLogic.HasFalloutValue = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCharacter
  L0_1 = L0_1(L1_1)
  L1_1 = isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L0_1
    L1_1 = L0_1.GetComponentByClass
    L3_1 = _UPVALUE1_
    L1_1 = L1_1(L2_1, L3_1)
    L3_1 = L0_1
    L2_1 = L0_1.GetComponentByClass
    L4_1 = _UPVALUE2_
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = isvalid
    L4_1 = L1_1
    L3_1 = L3_1(L4_1)
    if L3_1 and L2_1 then
      L4_1 = L1_1
      L3_1 = L1_1.GetFalloutValue
      L3_1 = L3_1(L4_1)
      L3_1 = 0 < L3_1
      return L3_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2688-2695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:_OverseaRookieOnLootOpen].<upvalue:(*no name)>
LootingLogic.OverseaRookieOnLootOpen = function(A0_1)
  local L1_1, L2_1, L3_1
  if not A0_1 then
    L1_1 = 0
    return L1_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.GetFeature
  L3_1 = EFeatureType
  L3_1 = L3_1.Equipment
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetGainEquipCapacity
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L2_1 = 0
    end
    return L2_1
  end
  L2_1 = 0
  return L2_1
end

-- Original source =?, lines 2698-2707.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:_OverseaRookieOnLootOpen].<upvalue:(*no name)>
LootingLogic.OverseaRookieOnLootOpen__L2698_2707 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Server
  L1_1 = L1_1.InventoryServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSlot
  L3_1 = A0_1
  L4_1 = ESlotGroup
  L4_1 = L4_1.Player
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetEquipItem
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = _UPVALUE1_
      L4_1 = L2_1
      return L3_1(L4_1)
    end
  end
  L2_1 = 0
  return L2_1
end

-- Original source =?, lines 2710-2775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:_OverseaRookieOnLootOpen]
LootingLogic.OverseaRookieOnLootOpen__L2710_2775 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
  L0_1 = _overseaRookieLootState
  L1_1 = {}
  L0_1.highValueItems = L1_1
  L1_1 = {}
  L0_1.betterEquipItems = L1_1
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.LootingServer
  if not L1_1 then
    return
  end
  L3_1 = L1_1
  L2_1 = L1_1.GetCurrentInteractorType
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L3_1 = nil
  L4_1 = _UPVALUE1_.EGamePickupType
  L4_1 = L4_1.NearbyDeadBody
  if L2_1 == L4_1 then
    L4_1 = _UPVALUE1_.ESlotGroup
    L3_1 = L4_1.DeadBody
  else
    L4_1 = _UPVALUE1_.EGamePickupType
    L4_1 = L4_1.SceneBox
    if L2_1 ~= L4_1 then
      L4_1 = _UPVALUE1_.EGamePickupType
      L4_1 = L4_1.DropContainer
      if L2_1 ~= L4_1 then
        goto lbl_35
      end
    end
    L4_1 = _UPVALUE1_.ESlotGroup
    L3_1 = L4_1.Nearby
    goto lbl_36
    ::lbl_35::
    return
  end
  ::lbl_36::
  L5_1 = L1_1
  L4_1 = L1_1.GetSlotTypesByGroup
  L6_1 = L3_1
  L7_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  if not L4_1 then
    return
  end
  L5_1 = _UPVALUE1_.Facade
  L5_1 = L5_1.GameFlowManager
  L6_1 = L5_1
  L5_1 = L5_1.GetCharacter
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE1_.isvalid
  L7_1 = L5_1
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    return
  end
  L7_1 = L5_1
  L6_1 = L5_1.GetComponentByClass
  L8_1 = _UPVALUE2_
  L6_1 = L6_1(L7_1, L8_1)
  L7_1 = _UPVALUE1_.isvalid
  L8_1 = L6_1
  L7_1 = L7_1(L8_1)
  if not L7_1 then
    return
  end
  L7_1 = {}
  L8_1 = _UPVALUE1_.EEquipmentType
  L8_1 = L8_1.ChestHanging
  L9_1 = _UPVALUE3_
  L10_1 = _UPVALUE1_.ESlotType
  L10_1 = L10_1.ChestHanging
  L9_1 = L9_1(L10_1)
  L7_1[L8_1] = L9_1
  L8_1 = _UPVALUE1_.EEquipmentType
  L8_1 = L8_1.Bag
  L9_1 = _UPVALUE3_
  L10_1 = _UPVALUE1_.ESlotType
  L10_1 = L10_1.Bag
  L9_1 = L9_1(L10_1)
  L7_1[L8_1] = L9_1
  L8_1 = _UPVALUE1_.ipairs
  L9_1 = L4_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    L13_1 = _UPVALUE1_.Server
    L13_1 = L13_1.InventoryServer
    L14_1 = L13_1
    L13_1 = L13_1.GetSlot
    L15_1 = L12_1
    L16_1 = L3_1
    L13_1 = L13_1(L14_1, L15_1, L16_1)
    if L13_1 then
      L14_1 = _UPVALUE1_.ipairs
      L16_1 = L13_1
      L15_1 = L13_1.GetItems_RefConst
      L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1 = L15_1(L16_1)
      L14_1, L15_1, L16_1 = L14_1(L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1)
      for L17_1, L18_1 in L14_1, L15_1, L16_1 do
        if L18_1 then
          L19_1 = L18_1.id
          if L19_1 then
            L19_1 = L18_1.gid
            if L19_1 then
              L19_1 = L18_1.id
              L20_1 = L18_1.gid
              L21_1 = L18_1.quality
              if L21_1 then
                L21_1 = L18_1.quality
                if 5 <= L21_1 then
                  L21_1 = L0_1.highValueItems
                  L21_1 = L21_1[L20_1]
                  if not L21_1 then
                    L21_1 = L0_1.highValueItems
                    L21_1[L20_1] = L19_1
                    L22_1 = L6_1
                    L21_1 = L6_1.ServerNotifyHighValueItemInLoot
                    L23_1 = false
                    L24_1 = L19_1
                    L21_1(L22_1, L23_1, L24_1)
                  end
                end
              end
              L21_1 = L18_1.itemMainType
              L22_1 = _UPVALUE1_.EItemType
              L22_1 = L22_1.Equipment
              if L21_1 == L22_1 then
                L21_1 = L18_1.itemSubType
                L21_1 = L7_1[L21_1]
                if L21_1 then
                  L22_1 = L0_1.betterEquipItems
                  L22_1 = L22_1[L20_1]
                  if not L22_1 then
                    L22_1 = _UPVALUE4_
                    L23_1 = L18_1
                    L22_1 = L22_1(L23_1)
                    if L21_1 < L22_1 then
                      L22_1 = L0_1.betterEquipItems
                      L23_1 = {}
                      L23_1.itemId = L19_1
                      L24_1 = L18_1.itemSubType
                      L23_1.slotType = L24_1
                      L22_1[L20_1] = L23_1
                      L23_1 = L6_1
                      L22_1 = L6_1.ServerNotifyBetterEquipInLoot
                      L24_1 = false
                      L25_1 = L18_1.itemSubType
                      L26_1 = L19_1
                      L22_1(L23_1, L24_1, L25_1, L26_1)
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
end

-- Original source =?, lines 2778-2814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.LootingLogic][string:_OverseaRookieOnLootClose]
LootingLogic.OverseaRookieOnLootClose = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L0_1 = _overseaRookieLootState
  if not L0_1 then
    return
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCharacter
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L3_1 = L1_1
  L2_1 = L1_1.GetComponentByClass
  L4_1 = _UPVALUE2_
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE1_.isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.pairs
  L4_1 = L0_1.highValueItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE1_.Server
    L8_1 = L8_1.InventoryServer
    L9_1 = L8_1
    L8_1 = L8_1.GetItemByGid
    L10_1 = L6_1
    L11_1 = _UPVALUE1_.ESlotGroup
    L11_1 = L11_1.Player
    L8_1 = L8_1(L9_1, L10_1, L11_1)
    if L8_1 then
      L10_1 = L2_1
      L9_1 = L2_1.ServerNotifyHighValueItemInLoot
      L11_1 = true
      L12_1 = L7_1
      L9_1(L10_1, L11_1, L12_1)
    end
  end
  L3_1 = _UPVALUE1_.pairs
  L4_1 = L0_1.betterEquipItems
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.slotType
    L9_1 = L7_1.itemId
    L10_1 = _UPVALUE1_.EEquipmentType
    L10_1 = L10_1.ChestHanging
    if L8_1 == L10_1 then
      L10_1 = _UPVALUE1_.ESlotType
      L10_1 = L10_1.ChestHanging
      if L10_1 then
        goto lbl_59
      end
    end
    L10_1 = _UPVALUE1_.ESlotType
    L10_1 = L10_1.Bag
    ::lbl_59::
    L11_1 = _UPVALUE1_.Server
    L11_1 = L11_1.InventoryServer
    L12_1 = L11_1
    L11_1 = L11_1.GetSlot
    L13_1 = L10_1
    L14_1 = _UPVALUE1_.ESlotGroup
    L14_1 = L14_1.Player
    L11_1 = L11_1(L12_1, L13_1, L14_1)
    if L11_1 then
      L13_1 = L11_1
      L12_1 = L11_1.GetEquipItem
      L12_1 = L12_1(L13_1)
      if L12_1 then
        L13_1 = L12_1.gid
        if L13_1 == L6_1 then
          L14_1 = L2_1
          L13_1 = L2_1.ServerNotifyBetterEquipInLoot
          L15_1 = true
          L16_1 = L8_1
          L17_1 = L9_1
          L13_1(L14_1, L15_1, L16_1, L17_1)
        end
      end
    end
  end
  L3_1 = {}
  L0_1.highValueItems = L3_1
  L3_1 = {}
  L0_1.betterEquipItems = L3_1
end

return LootingLogic
