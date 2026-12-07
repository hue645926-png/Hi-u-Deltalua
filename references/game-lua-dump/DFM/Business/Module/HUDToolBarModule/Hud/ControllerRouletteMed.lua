-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ControllerRouletteMed = {}

-- Original source =?, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:OnRouleteeSelectItemChange].<upvalue:(*no name)>
ControllerRouletteMed.OnRouleteeSelectItemChange = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[ControllerRouleteeMed]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 28-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:OnShow].<upvalue:(*no name)>
ControllerRouletteMed.OnShow = function()
  local L0_1, L1_1, L2_1
  L0_1 = UGameplayStatics
  L0_1 = L0_1.GetGameState
  L1_1 = GetWorld
  L1_1, L2_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L1_1 = L0_1.CheckInReplayWorld
    if L1_1 ~= nil then
      L2_1 = L0_1
      L1_1 = L0_1.CheckInReplayWorld
      return L1_1(L2_1)
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 36-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:Ctor]
ControllerRouletteMed.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = ERouletteType
  L1_1 = L1_1.Med
  A0_1.rouletteType = L1_1
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE2_
    if L1_1 ~= nil then
      L1_1 = A0_1.OnChangeRouletteHUDStateHandler
      if L1_1 == nil then
        L1_1 = _UPVALUE1_.print
        L2_1 = "[MedRoulette]"
        L3_1 = "Add OnChangeRouletteHUDStateHandler"
        L1_1(L2_1, L3_1)
        L1_1 = _UPVALUE1_.CreateCallBack
        L2_1 = A0_1.HDTickRoulette
        L3_1 = A0_1
        L1_1 = L1_1(L2_1, L3_1)
        L2_1 = _UPVALUE2_.Get
        L3_1 = A0_1.world
        L2_1 = L2_1(L3_1)
        L2_1 = L2_1.OnChangeRouletteHUDState
        L3_1 = L2_1
        L2_1 = L2_1.Add
        L4_1 = L1_1
        L2_1 = L2_1(L3_1, L4_1)
        A0_1.OnChangeRouletteHUDStateHandler = L2_1
      end
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "RouletteMedBtn"
  L4_1 = _UPVALUE1_.UIButton
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtRouletteMedBtn = L1_1
  L1_1 = _UPVALUE1_.FVector2D
  L2_1 = 0
  L3_1 = -160
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._WatchFightOffset = L1_1
  L1_1 = A0_1.BPWatchFightOffset
  if L1_1 then
    L1_1 = A0_1.BPWatchFightOffset
    A0_1._WatchFightOffset = L1_1
  end
  A0_1._bHasRouletteOpened = false
  A0_1._GamepadFactor = 0
  A0_1.hasConfirmShowSelf = false
end

-- Original source =?, lines 81-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:Destroy]
ControllerRouletteMed.Destroy = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "ControllerRouletteMedHud:Destroy()"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE2_
    if L1_1 ~= nil then
      L1_1 = A0_1.OnChangeRouletteHUDStateHandler
      if L1_1 ~= nil then
        L1_1 = _UPVALUE1_.print
        L2_1 = "[MedRoulette]"
        L3_1 = "Remove OnChangeRouletteHUDStateHandler"
        L1_1(L2_1, L3_1)
        L1_1 = _UPVALUE1_.GetWorld
        L1_1 = L1_1()
        L2_1 = _UPVALUE1_.isvalid
        L3_1 = L1_1
        L2_1 = L2_1(L3_1)
        if L2_1 then
          L2_1 = _UPVALUE2_.Get
          L3_1 = L1_1
          L2_1 = L2_1(L3_1)
          L2_1 = L2_1.OnChangeRouletteHUDState
          L3_1 = L2_1
          L2_1 = L2_1.Remove
          L4_1 = A0_1.OnChangeRouletteHUDStateHandler
          L2_1(L3_1, L4_1)
        end
        A0_1.OnChangeRouletteHUDStateHandler = nil
      end
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1._ReleaseUpdateTimer
  L1_1(L2_1)
  L1_1 = _UPVALUE3_.Destroy
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 102-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:OnOpen]
ControllerRouletteMed.OnOpen = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "ControllerRouletteMedHud:OnOpen()"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.OnOpen
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = A0_1.timerHandle
  if not L1_1 then
    L1_1 = _UPVALUE2_.Timer
    L1_1 = L1_1.DelayCallSomeTimes
    L2_1 = 1
    L3_1 = 0
    L4_1 = A0_1.Update
    L5_1 = A0_1
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
    A0_1.timerHandle = L1_1
  end
end

-- Original source =?, lines 113-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:Update]
ControllerRouletteMed.Update = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = isvalid
  L3_1 = A0_1.__cppinst
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "[ROULETTE RESCUE] Update() __cppinst 已失效（疑似 ReleaseMemory 未走 OnClose/Destroy），取消兜底定时器避免僵尸 tick"
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1._ReleaseUpdateTimer
    L2_1(L3_1)
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1._IsRouletteStuck
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "[ROULETTE RESCUE] detected stuck roulette, force closing. bCanClickRouletee="
    L4_1 = tostring
    L5_1 = A0_1.bCanClickRouletee
    L4_1 = L4_1(L5_1)
    L5_1 = " IsMPMode="
    L6_1 = tostring
    L7_1 = _UPVALUE2_
    L8_1 = L7_1
    L7_1 = L7_1.Get
    L7_1 = L7_1(L8_1)
    L8_1 = L7_1
    L7_1 = L7_1.IsMPMode
    L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L7_1(L8_1)
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    L7_1 = " IsHD="
    L8_1 = tostring
    L9_1 = IsHD
    L9_1, L10_1, L11_1, L12_1, L13_1 = L9_1()
    L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
    L9_1 = " lastBOpen="
    L10_1 = tostring
    L11_1 = A0_1._lastBOpen
    L10_1 = L10_1(L11_1)
    L11_1 = " TouchIndex="
    L12_1 = tostring
    L13_1 = _UPVALUE3_.TouchIndex
    L12_1, L13_1 = L12_1(L13_1)
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    L3_1 = A0_1
    L2_1 = A0_1._ToggleDragState
    L4_1 = false
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 139-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_IsRouletteStuck]
ControllerRouletteMed.IsRouletteStuck = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1._bInDragState
    if L1_1 then
      L1_1 = A0_1._lastBOpen
      L1_1 = L1_1 == false
      return L1_1
    end
  end
  L1_1 = _UPVALUE1_.GetRouletteMainPanel
  L1_1 = L1_1()
  L2_1 = A0_1.HasMouseCapture
  if not L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "[ROULETTE RESCUE] ControllerRouletteMedHud:_IsRouletteStuck() relies on HasMouseCapture, but self.HasMouseCapture is nil!"
    L2_1(L3_1)
    L2_1 = false
    return L2_1
  end
  L3_1 = A0_1
  L2_1 = A0_1.HasMouseCapture
  L2_1 = L2_1(L3_1)
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L2_1 = L1_1.IsInShowState
    if L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.IsInShowState
      L2_1 = not L2_1 and L2_1
    end
  end
  return L2_1
end

-- Original source =?, lines 153-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:OnClose]
ControllerRouletteMed.OnClose = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "ControllerRouletteMedHud:OnClose()"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.OnClose
  L2_1 = A0_1
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._ReleaseUpdateTimer
  L1_1(L2_1)
end

-- Original source =?, lines 160-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_ReleaseUpdateTimer]
ControllerRouletteMed.ReleaseUpdateTimer = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.timerHandle
  if L1_1 then
    L1_1 = Timer
    L1_1 = L1_1.CancelDelay
    L2_1 = A0_1.timerHandle
    L1_1(L2_1)
    A0_1.timerHandle = nil
  end
end

-- Original source =?, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_GetRootBtn]
ControllerRouletteMed.GetRootBtn = function(A0_1)
  local L1_1
  L1_1 = A0_1._wtRouletteMedBtn
  return L1_1
end

-- Original source =?, lines 183-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:HDTickRoulette]
ControllerRouletteMed.HDTickRoulette = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  A0_1._lastBOpen = A2_1
  L5_1 = A0_1.bEnableTick
  if not L5_1 then
    return
  end
  if A1_1 ~= 1 then
    return
  end
  L5_1 = _ENV
  L6_1 = "ControllerRouleteeMed:HDTickRoulette(), bOpen="
  L7_1 = _UPVALUE1_.tostring
  L8_1 = A2_1
  L7_1 = L7_1(L8_1)
  L8_1 = " bWannaUseRouletteProps="
  L9_1 = _UPVALUE1_.tostring
  L10_1 = A3_1
  L9_1 = L9_1(L10_1)
  L10_1 = " PressedCountSec="
  L11_1 = A4_1
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L6_1 = A0_1
  L5_1 = A0_1._CheckShouldTriggerRoulette
  L5_1 = L5_1(L6_1)
  if not L5_1 then
    L5_1 = A0_1._bInDragState
    if L5_1 and not A2_1 then
      L6_1 = A0_1
      L5_1 = A0_1._ToggleDragState
      L7_1 = false
      L5_1(L6_1, L7_1)
      A0_1._bHasRouletteOpened = false
    end
    L6_1 = A0_1
    L5_1 = A0_1._HandleClickLogic
    L5_1(L6_1)
    return
  end
  L5_1 = _UPVALUE1_.UWidgetLayoutLibrary
  L5_1 = L5_1.GetViewportSize
  L6_1 = A0_1.world
  L5_1 = L5_1(L6_1)
  A0_1.ViewportSize = L5_1
  L5_1 = _UPVALUE1_.UWidgetLayoutLibrary
  L5_1 = L5_1.GetViewportScale
  L6_1 = A0_1.world
  L5_1 = L5_1(L6_1)
  A0_1.ViewportScale = L5_1
  L5_1 = _UPVALUE1_.FVector2D
  L6_1 = A0_1.ViewportSize
  L6_1 = L6_1.X
  L6_1 = L6_1 // 2
  L7_1 = A0_1.ViewportSize
  L7_1 = L7_1.Y
  L7_1 = L7_1 // 2
  L5_1 = L5_1(L6_1, L7_1)
  A0_1.ScreenCenter = L5_1
  L5_1 = _UPVALUE1_.UWidgetLayoutLibrary
  L5_1 = L5_1.GetMousePositionOnViewport
  L6_1 = A0_1.world
  L5_1 = L5_1(L6_1)
  L6_1 = A0_1.ViewportScale
  L5_1 = L5_1 * L6_1
  A0_1.MouseLoc = L5_1
  L5_1 = _UPVALUE1_.math
  L5_1 = L5_1.min
  L6_1 = A0_1.ViewportSize
  L6_1 = L6_1.X
  L7_1 = A0_1.ViewportSize
  L7_1 = L7_1.Y
  L5_1 = L5_1(L6_1, L7_1)
  L5_1 = L5_1 / 2
  L6_1 = _UPVALUE1_.math
  L6_1 = L6_1.clamp
  L7_1 = A0_1.InnerRadiusPerc
  L8_1 = 0
  L9_1 = 1
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  L6_1 = L6_1 * L5_1
  A0_1._innerRadius = L6_1
  L6_1 = _UPVALUE1_.math
  L6_1 = L6_1.clamp
  L7_1 = A0_1.OuterRadiusPerc
  L8_1 = 0
  L9_1 = 1
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  L6_1 = L6_1 * L5_1
  A0_1._outerRadius = L6_1
  L6_1 = _UPVALUE1_.math
  L6_1 = L6_1.max
  L7_1 = A0_1._outerRadius
  L8_1 = A0_1._innerRadius
  L6_1 = L6_1(L7_1, L8_1)
  A0_1._outerRadius = L6_1
  L6_1 = A0_1.bDebugInEditor
  if L6_1 then
    L6_1 = _UPVALUE1_.IsInEditor
    L6_1 = L6_1()
    if L6_1 then
      L6_1 = _UPVALUE2_.UpdateRoulettePanelDebug
      L7_1 = A0_1.MouseLoc
      L8_1 = A0_1.ViewportScale
      L7_1 = L7_1 / L8_1
      L8_1 = A0_1._innerRadius
      L9_1 = A0_1._outerRadius
      L10_1 = A2_1
      L6_1(L7_1, L8_1, L9_1, L10_1)
    end
  end
  L6_1 = _UPVALUE1_.IsHD
  L6_1 = L6_1()
  if L6_1 then
    L6_1 = _UPVALUE3_.GetCurrentInputType
    L7_1 = _UPVALUE1_.GetGameInstance
    L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L7_1()
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    L7_1 = _UPVALUE4_.Gamepad
    L6_1 = L6_1 == L7_1
  end
  if A2_1 then
    L7_1 = A0_1._bInDragState
    if L7_1 then
      A0_1._bHasRouletteOpened = true
      if L6_1 then
        L7_1 = A0_1._roulettleStickOffset
        L8_1 = L7_1
        L7_1 = L7_1.GetSafeNormal
        L9_1 = 1.0E-6
        L7_1 = L7_1(L8_1, L9_1)
        A0_1._GamepadFactor = 1.0
        L8_1 = _UPVALUE2_.NotifyPalettePanel
        L9_1 = L7_1
        L10_1 = A0_1._GamepadFactor
        L8_1(L9_1, L10_1)
      else
        L7_1 = A0_1.MouseLoc
        L8_1 = A0_1.ScreenCenter
        L7_1 = L7_1 - L8_1
        L9_1 = L7_1
        L8_1 = L7_1.Size
        L8_1 = L8_1(L9_1)
        L10_1 = L7_1
        L9_1 = L7_1.GetSafeNormal
        L11_1 = 1.0E-6
        L9_1 = L9_1(L10_1, L11_1)
        L10_1 = A0_1.ScreenCenter
        L11_1 = A0_1._outerRadius
        if L8_1 > L11_1 then
          L11_1 = A0_1._outerRadius
          L11_1 = L9_1 * L11_1
          L10_1 = L10_1 + L11_1
          L8_1 = A0_1._outerRadius
        end
        L11_1 = A0_1._innerRadius
        if L8_1 < L11_1 then
          L11_1 = A0_1._innerRadius
          L11_1 = L9_1 * L11_1
          L10_1 = L10_1 + L11_1
          L8_1 = A0_1._innerRadius
        end
        L11_1 = A0_1.ScreenCenter
        if L10_1 ~= L11_1 then
          L12_1 = A0_1
          L11_1 = A0_1._ApplyCursorPosition
          L13_1 = L10_1
          L11_1(L12_1, L13_1)
        end
        L11_1 = _UPVALUE2_.NotifyPalettePanel
        L12_1 = L9_1
        L13_1 = A0_1._innerRadius
        L13_1 = L8_1 / L13_1
        L11_1(L12_1, L13_1)
      end
    else
      L7_1 = A0_1.TimeNeededPressToShowRoulette
      if A4_1 >= L7_1 then
        L8_1 = A0_1
        L7_1 = A0_1._PrepareGeometryData
        L7_1(L8_1)
        L8_1 = A0_1
        L7_1 = A0_1._ToggleDragState
        L9_1 = true
        L7_1(L8_1, L9_1)
        L7_1 = _UPVALUE2_.GetPalettePanelCurSelectedIndexHD
        L8_1 = _UPVALUE5_.ERouletteType
        L8_1 = L8_1.Med
        L7_1, L8_1 = L7_1(L8_1)
        L9_1 = A0_1._outerRadius
        L10_1 = A0_1.ShowMouseRatio
        L9_1 = L9_1 * L10_1
        L10_1 = A0_1._innerRadius
        L11_1 = A0_1.ShowMouseRatio
        L11_1 = 1 - L11_1
        L10_1 = L10_1 * L11_1
        L9_1 = L9_1 + L10_1
        L11_1 = A0_1
        L10_1 = A0_1._ApplyCursorPosition
        L12_1 = A0_1.ScreenCenter
        L13_1 = L8_1 * L9_1
        L12_1 = L12_1 + L13_1
        L10_1(L11_1, L12_1)
      end
    end
  else
    L8_1 = A0_1
    L7_1 = A0_1._ToggleDragState
    L9_1 = false
    L7_1(L8_1, L9_1)
    L7_1 = A0_1._bHasRouletteOpened
    if L6_1 then
      L8_1 = A0_1._bHasRouletteOpened
      if L8_1 then
        L8_1 = A0_1._GamepadFactor
        if 0 < L8_1 and A3_1 then
          L8_1 = _UPVALUE2_.NotifyPalettePanelSearchDone
          L9_1 = true
          L8_1(L9_1)
        else
          L8_1 = _UPVALUE2_.NotifyPanelWithoutUsing
          L8_1()
        end
      end
    end
    if A3_1 then
      L8_1 = _UPVALUE2_.NotifyPalettePanelSearchDone
      L9_1 = L7_1
      L8_1(L9_1)
    elseif not L7_1 then
      L8_1 = _UPVALUE2_.NotifyPanelWithoutUsing
      L8_1()
    end
    A0_1._bHasRouletteOpened = false
  end
end

-- Original source =?, lines 299-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:GetLocalController]
ControllerRouletteMed.GetLocalController = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.localCtrl
  if L1_1 == nil then
    L1_1 = _ENV
    L2_1 = L1_1
    L1_1 = L1_1.Get
    L1_1 = L1_1(L2_1)
    L2_1 = L1_1
    L1_1 = L1_1.GetGPPlayerController
    L1_1 = L1_1(L2_1)
    A0_1.localCtrl = L1_1
  end
  L1_1 = A0_1.localCtrl
  return L1_1
end

-- Original source =?, lines 307-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_ApplyCursorPosition]
ControllerRouletteMed.ApplyCursorPosition = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = math
  L2_1 = L2_1.floor
  L3_1 = A1_1.X
  L2_1 = L2_1(L3_1)
  A1_1.X = L2_1
  L2_1 = math
  L2_1 = L2_1.floor
  L3_1 = A1_1.Y
  L2_1 = L2_1(L3_1)
  A1_1.Y = L2_1
  L3_1 = A0_1
  L2_1 = A0_1.GetLocalController
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.SetMouseLocation
    L5_1 = A1_1.X
    L6_1 = A1_1.Y
    L3_1(L4_1, L5_1, L6_1)
  end
  A0_1.MouseLoc = A1_1
end

-- Original source =?, lines 317-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:Imp_OnStartLocalFocus]
ControllerRouletteMed.Imp_OnStartLocalFocus = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Get
  L3_1 = _UPVALUE1_.GetWorld
  L3_1, L4_1, L5_1, L6_1, L7_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  L2_1 = L2_1.bIsLiveSpectating
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.HUDToolBar
  L3_1 = L3_1.Field
  L3_1.bIsLiveSpectating = L2_1
  L3_1 = _UPVALUE1_.isvalid
  L4_1 = A0_1._useItemMgr
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = A0_1._OnCurrentRouleteeSelectItemChangeHandle
    if L3_1 then
      L3_1 = A0_1._useItemMgr
      L3_1 = L3_1.OnRouleteeSelectItemChange
      L4_1 = L3_1
      L3_1 = L3_1.Remove
      L5_1 = A0_1._OnCurrentRouleteeSelectItemChangeHandle
      L3_1(L4_1, L5_1)
      A0_1._OnCurrentRouleteeSelectItemChangeHandle = nil
    end
  end
  L3_1 = _UPVALUE2_
  L4_1 = "ControllerRouleteeMed Imp_OnStartLocalFocus "
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  if L2_1 then
    L3_1 = _UPVALUE1_.DFHD_LUA
    if L3_1 == 1 then
      L4_1 = A0_1
      L3_1 = A0_1.InitWithSpectating
      L5_1 = A1_1
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE1_.isvalid
      L4_1 = A0_1._wtRouletteMedBtn
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L3_1 = A0_1._wtRouletteMedBtn
        L3_1 = L3_1.SetRenderTranslation
        if L3_1 then
          L3_1 = _UPVALUE3_
          L3_1 = L3_1()
          if L3_1 then
            L3_1 = A0_1._wtRouletteMedBtn
            L4_1 = L3_1
            L3_1 = L3_1.SetRenderTranslation
            L5_1 = _UPVALUE1_.FVector2D
            L6_1 = 0
            L7_1 = 0
            L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
            L3_1(L4_1, L5_1, L6_1, L7_1)
          else
            L3_1 = A0_1._wtRouletteMedBtn
            L4_1 = L3_1
            L3_1 = L3_1.SetRenderTranslation
            L5_1 = A0_1._WatchFightOffset
            L3_1(L4_1, L5_1)
          end
        end
      end
      A0_1._cacheChar = A1_1
  end
  else
    L3_1 = _UPVALUE1_.isvalid
    L4_1 = A0_1._wtRouletteMedBtn
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = A0_1._wtRouletteMedBtn
      L3_1 = L3_1.SetRenderTranslation
      if L3_1 then
        L3_1 = A0_1._wtRouletteMedBtn
        L4_1 = L3_1
        L3_1 = L3_1.SetRenderTranslation
        L5_1 = _UPVALUE1_.FVector2D
        L6_1 = 0
        L7_1 = 0
        L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
        L3_1(L4_1, L5_1, L6_1, L7_1)
      end
    end
    L3_1 = _UPVALUE1_.isvalid
    L4_1 = A0_1._cacheChar
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = _UPVALUE4_.Get
      L4_1 = A0_1._cacheChar
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L4_1 = _UPVALUE1_.isvalid
        L5_1 = A0_1._OnItemHealthRecommendStateChangeHandle
        L4_1 = L4_1(L5_1)
        if L4_1 then
          L4_1 = L3_1.OnItemHealthRecommendIdChange
          L5_1 = L4_1
          L4_1 = L4_1.Remove
          L6_1 = A0_1._OnItemHealthRecommendStateChangeHandle
          L4_1(L5_1, L6_1)
          A0_1._OnItemHealthRecommendStateChangeHandle = nil
        end
      end
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.HUDToolBar
      L4_1 = L4_1.Field
      L5_1 = L4_1
      L4_1 = L4_1.UnbindCharacterDirtyDelegates
      L4_1(L5_1)
    end
    A0_1._cacheChar = A1_1
    if A1_1 then
      L3_1 = _UPVALUE4_.Get
      L4_1 = A1_1
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L4_1 = L3_1.OnItemHealthRecommendIdChange
        L5_1 = L4_1
        L4_1 = L4_1.Add
        L6_1 = _UPVALUE5_._OnItemHealthRecommendStateChange
        L4_1 = L4_1(L5_1, L6_1)
        A0_1._OnItemHealthRecommendStateChangeHandle = L4_1
      end
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.HUDToolBar
      L4_1 = L4_1.Field
      L5_1 = L4_1
      L4_1 = L4_1.BindCharacterDirtyDelegates
      L6_1 = A1_1
      L4_1(L5_1, L6_1)
    end
    L3_1 = _UPVALUE5_.OnPlayerItemsFetched
    L3_1()
  end
end

-- Original source =?, lines 366-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:InitWithSpectating]
ControllerRouletteMed.InitWithSpectating = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "ControllerRouleteeMed InitWithSpectating "
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.isvalid
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _UPVALUE2_.Get
    L3_1 = A1_1
    L2_1 = L2_1(L3_1)
    A0_1._useItemMgr = L2_1
    L2_1 = _UPVALUE1_.isvalid
    L3_1 = A0_1._useItemMgr
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = _ENV
      L3_1 = "ControllerRouleteeMed InitWithSpectating "
      L4_1 = A0_1._useItemMgr
      L4_1 = L4_1.CurrentRouleteeSelectItemInfo
      L2_1(L3_1, L4_1)
      L3_1 = A0_1
      L2_1 = A0_1.OnRouleteeSelectItemChange
      L4_1 = A0_1._useItemMgr
      L4_1 = L4_1.CurrentRouleteeSelectItemInfo
      L2_1(L3_1, L4_1)
      L2_1 = A0_1._useItemMgr
      L2_1 = L2_1.OnRouleteeSelectItemChange
      L3_1 = L2_1
      L2_1 = L2_1.Add
      L4_1 = _UPVALUE1_.CreateCPlusCallBack
      L5_1 = A0_1.OnRouleteeSelectItemChange
      L6_1 = A0_1
      L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1)
      L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
      A0_1._OnCurrentRouleteeSelectItemChangeHandle = L2_1
    end
  end
end

-- Original source =?, lines 380-391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:OnRouleteeSelectItemChange]
ControllerRouletteMed.OnRouleteeSelectItemChange__L380_391 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Module
  L2_1 = L2_1.HUDToolBar
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurSelectMedkitItemWrap
  L2_1 = L2_1(L3_1)
  if L2_1 ~= nil then
    L3_1 = L2_1.gid
    L4_1 = A1_1.ItemGid
    if L3_1 == L4_1 then
      L4_1 = L2_1
      L3_1 = L2_1.InitByLiveSpectating
      L5_1 = A1_1
      L3_1(L4_1, L5_1)
  end
  else
    L3_1 = _UPVALUE1_
    L4_1 = L3_1
    L3_1 = L3_1.NewIns
    L3_1 = L3_1(L4_1)
    L5_1 = L3_1
    L4_1 = L3_1.InitByLiveSpectating
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
    L2_1 = L3_1
  end
  L3_1 = _UPVALUE2_
  L4_1 = "OnRouleteeSelectItemChange RepData "
  L5_1 = A1_1.ItemGid
  L4_1 = L4_1 .. L5_1
  L3_1(L4_1)
end

-- Original source =?, lines 393-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_InitLuaEvents]
ControllerRouletteMed.InitLuaEvents = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _InitLuaEvents
  L2_1 = A0_1
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Events
  L3_1 = L3_1.evtOnSelectMedItemWrapChanged
  L4_1 = A0_1._InternalRefresh
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Events
  L3_1 = L3_1.evtOnRefreshMedItemWrap
  L4_1 = A0_1._InternalRefresh
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 401-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:OnShowBegin]
ControllerRouletteMed.OnShowBegin = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE1_
    if L1_1 ~= nil then
      L1_1 = A0_1.OnProcessMedRouletteOperationXHandler
      if L1_1 == nil then
        L1_1 = CreateCallBack
        L2_1 = A0_1._HandleProcessMedRouletteOperationX
        L3_1 = A0_1
        L1_1 = L1_1(L2_1, L3_1)
        L2_1 = _UPVALUE1_.Get
        L3_1 = A0_1.world
        L2_1 = L2_1(L3_1)
        L2_1 = L2_1.OnProcessMedRouletteOperationX
        L3_1 = L2_1
        L2_1 = L2_1.Add
        L4_1 = L1_1
        L2_1 = L2_1(L3_1, L4_1)
        A0_1.OnProcessMedRouletteOperationXHandler = L2_1
      end
      L1_1 = A0_1.OnProcessMedRouletteOperationYHandler
      if L1_1 == nil then
        L1_1 = CreateCallBack
        L2_1 = A0_1._HandleProcessMedRouletteOperationY
        L3_1 = A0_1
        L1_1 = L1_1(L2_1, L3_1)
        L2_1 = _UPVALUE1_.Get
        L3_1 = A0_1.world
        L2_1 = L2_1(L3_1)
        L2_1 = L2_1.OnProcessMedRouletteOperationY
        L3_1 = L2_1
        L2_1 = L2_1.Add
        L4_1 = L1_1
        L2_1(L3_1, L4_1)
      end
    end
    L1_1 = FVector2D
    L2_1 = 0
    L3_1 = 0
    L1_1 = L1_1(L2_1, L3_1)
    A0_1._roulettleStickOffset = L1_1
  end
end

-- Original source =?, lines 417-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:OnHideBegin]
ControllerRouletteMed.OnHideBegin = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE1_
    if L1_1 ~= nil then
      L1_1 = A0_1.OnProcessMedRouletteOperationXHandler
      if L1_1 ~= nil then
        L1_1 = _UPVALUE1_.Get
        L2_1 = A0_1.world
        L1_1 = L1_1(L2_1)
        L1_1 = L1_1.OnProcessMedRouletteOperationX
        L2_1 = L1_1
        L1_1 = L1_1.Remove
        L3_1 = A0_1.OnProcessMedRouletteOperationXHandler
        L1_1(L2_1, L3_1)
        A0_1.OnProcessMedRouletteOperationXHandler = nil
      end
      L1_1 = A0_1.OnProcessMedRouletteOperationYHandler
      if L1_1 ~= nil then
        L1_1 = _UPVALUE1_.Get
        L2_1 = A0_1.world
        L1_1 = L1_1(L2_1)
        L1_1 = L1_1.OnProcessMedRouletteOperationY
        L2_1 = L1_1
        L1_1 = L1_1.Remove
        L3_1 = A0_1.OnProcessMedRouletteOperationYHandler
        L1_1(L2_1, L3_1)
        A0_1.OnProcessMedRouletteOperationYHandler = nil
      end
    end
  end
end

-- Original source =?, lines 436-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:OnShow]
ControllerRouletteMed.OnShow__L436_466 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "ControllerRouleteeMed OnShow"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Get
  L2_1 = _UPVALUE2_.GetWorld
  L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L1_1 = L1_1.bIsLiveSpectating
  L2_1 = _ENV
  L3_1 = "ControllerRouleteeMed OnShow "
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  if L1_1 then
    L2_1 = _UPVALUE2_.DFHD_LUA
    if L2_1 == 1 then
      L2_1 = _UPVALUE2_.isvalid
      L3_1 = A0_1._wtRouletteMedBtn
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = A0_1._wtRouletteMedBtn
        L2_1 = L2_1.SetRenderTranslation
        if L2_1 then
          L2_1 = _UPVALUE3_
          L2_1 = L2_1()
          if L2_1 then
            L2_1 = A0_1._wtRouletteMedBtn
            L3_1 = L2_1
            L2_1 = L2_1.SetRenderTranslation
            L4_1 = _UPVALUE2_.FVector2D
            L5_1 = 0
            L6_1 = 0
            L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1)
            L2_1(L3_1, L4_1, L5_1, L6_1)
          else
            L2_1 = A0_1._wtRouletteMedBtn
            L3_1 = L2_1
            L2_1 = L2_1.SetRenderTranslation
            L4_1 = A0_1._WatchFightOffset
            L2_1(L3_1, L4_1)
          end
        end
      end
  end
  else
    L2_1 = _UPVALUE2_.isvalid
    L3_1 = A0_1._wtRouletteMedBtn
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = A0_1._wtRouletteMedBtn
      L2_1 = L2_1.SetRenderTranslation
      if L2_1 then
        L2_1 = A0_1._wtRouletteMedBtn
        L3_1 = L2_1
        L2_1 = L2_1.SetRenderTranslation
        L4_1 = _UPVALUE2_.FVector2D
        L5_1 = 0
        L6_1 = 0
        L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1)
        L2_1(L3_1, L4_1, L5_1, L6_1)
      end
    end
  end
  L2_1 = _UPVALUE4_.OnShow
  L3_1 = A0_1
  L2_1(L3_1)
  L2_1 = A0_1.hasConfirmShowSelf
  if L2_1 == false then
    A0_1.hasConfirmShowSelf = true
    L2_1 = _UPVALUE2_.Timer
    L2_1 = L2_1.DelayCall
    L3_1 = 2
    
    function L4_1()
      local L0_2, L1_2
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2.HideSelf
      L0_2(L1_2)
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2.ShowSelf
      L0_2(L1_2)
    end
    
    L5_1 = A0_1
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 468-496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_InternalRefresh]
ControllerRouletteMed.InternalRefresh = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _InternalRefresh
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = "ControllerRouleteeMed _InternalRefresh"
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.HUDToolBar
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurSelectMedkitItemWrap
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.CheckIsValid
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE1_
    L4_1 = "ControllerRouleteeMed _InternalRefresh ,current "
    L5_1 = L1_1.id
    L6_1 = " "
    L7_1 = L2_1
    L3_1(L4_1, L5_1, L6_1, L7_1)
  end
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.CheckIsValid
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.IsEmpty
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = _UPVALUE1_
        L3_1 = "ControllerRouleteeMed _RefreshEmpty1"
        L2_1(L3_1)
        L3_1 = A0_1
        L2_1 = A0_1._RefreshEmpty
        L2_1(L3_1)
      else
        L3_1 = L1_1
        L2_1 = L1_1.IsNormalItem
        L2_1 = L2_1(L3_1)
        if L2_1 then
          L2_1 = _UPVALUE1_
          L3_1 = "ControllerRouleteeMed RefreshByMedItem durability"
          L4_1 = L1_1.durability
          L5_1 = L1_1.gid
          L2_1(L3_1, L4_1, L5_1)
          L3_1 = A0_1
          L2_1 = A0_1._RefreshByMedItem
          L5_1 = L1_1
          L4_1 = L1_1.GetNormalItem
          L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1(L5_1)
          L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
        else
          L3_1 = L1_1
          L2_1 = L1_1.IsBatchItem
          L2_1 = L2_1(L3_1)
          if L2_1 then
            L3_1 = A0_1
            L2_1 = A0_1._RefreshByBatchMedItem
            L4_1 = L1_1
            L2_1(L3_1, L4_1)
          else
            L2_1 = _UPVALUE1_
            L3_1 = "ControllerRouleteeMed _RefreshEmpty3"
            L2_1(L3_1)
            L3_1 = A0_1
            L2_1 = A0_1._RefreshEmpty
            L2_1(L3_1)
          end
        end
      end
  end
  else
    L2_1 = _UPVALUE1_
    L3_1 = "ControllerRouleteeMed _RefreshEmpty4"
    L2_1(L3_1)
    L3_1 = A0_1
    L2_1 = A0_1._RefreshEmpty
    L2_1(L3_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1.PlayWidgetAnim
  L4_1 = A0_1.WBP_ControllerRouletteMed_in
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.PlayWidgetAnim
  L4_1 = A0_1.WBP_ControllerRouletteMed_use
  L5_1 = 0
  L6_1 = _UPVALUE2_.EUMGSequencePlayMode
  L6_1 = L6_1.Forward
  L7_1 = 1
  L8_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 499-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_RefreshByMedItem]
ControllerRouletteMed.RefreshByMedItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "[_RefreshByMedItem] enter, incoming item.id="
  if A1_1 then
    L4_1 = A1_1.id
    if L4_1 then
      goto lbl_9
    end
  end
  L4_1 = "nil"
  ::lbl_9::
  L5_1 = " cached self.id="
  L6_1 = A0_1.id
  L7_1 = " gid="
  if A1_1 then
    L8_1 = A1_1.gid
    if L8_1 then
      goto lbl_18
    end
  end
  L8_1 = "nil"
  ::lbl_18::
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1 = A0_1.id
  L3_1 = A1_1.id
  if L2_1 ~= L3_1 then
    L2_1 = _ENV
    L3_1 = "[_RefreshByMedItem] self.id ~= item.id, refresh icon. old="
    L4_1 = A0_1.id
    L5_1 = " new="
    L6_1 = A1_1.id
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = A0_1.id
    if L2_1 ~= nil then
      L2_1 = A0_1.id
      if L2_1 ~= 0 then
        L3_1 = A0_1
        L2_1 = A0_1.StartItemRecommendGuide
        L2_1(L3_1)
      end
    end
    L2_1 = A1_1.id
    A0_1.id = L2_1
    L2_1 = A0_1._wtItemIcon
    L3_1 = L2_1
    L2_1 = L2_1.SelfHitTestInvisible
    L2_1(L3_1)
    L2_1 = _UPVALUE1_.SetItemIcon
    L3_1 = A1_1
    L4_1 = A0_1._wtItemIcon
    L2_1(L3_1, L4_1)
  else
    L2_1 = _ENV
    L3_1 = "[_RefreshByMedItem] self.id == item.id, SKIP icon refresh (cached)"
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE2_.DFHD_LUA
  if L2_1 == 1 then
    L2_1 = A0_1._wtNoItemIcon
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1._RefreshCommonInfo
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 522-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_RefreshByBatchMedItem]
ControllerRouletteMed.RefreshByBatchMedItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = A1_1
  L2_1 = A1_1.GetAllMatchItems
  L2_1 = L2_1(L3_1)
  L3_1 = #L2_1
  if L3_1 == 0 then
    L3_1 = DFHD_LUA
    if L3_1 == 1 then
      L3_1 = A0_1._wtNoItemIcon
      L4_1 = L3_1
      L3_1 = L3_1.SelfHitTestInvisible
      L3_1(L4_1)
    end
    L3_1 = A0_1._wtItemIcon
    L4_1 = L3_1
    L3_1 = L3_1.Collapsed
    L3_1(L4_1)
    L3_1 = A0_1._wtItemInfoPanel
    L4_1 = L3_1
    L3_1 = L3_1.Collapsed
    L3_1(L4_1)
    L3_1 = A0_1._wtMaxNum
    L4_1 = L3_1
    L3_1 = L3_1.Collapsed
    L3_1(L4_1)
    L3_1 = _UPVALUE1_
    L4_1 = "ControllerRouleteeMed _RefreshByBatchMedItem _wtItemIcon Collapsed"
    L3_1(L4_1)
  else
    L3_1 = DFHD_LUA
    if L3_1 == 1 then
      L3_1 = A0_1._wtNoItemIcon
      L4_1 = L3_1
      L3_1 = L3_1.Collapsed
      L3_1(L4_1)
    end
    L3_1 = A0_1._wtItemInfoPanel
    L4_1 = L3_1
    L3_1 = L3_1.SelfHitTestInvisible
    L3_1(L4_1)
    L3_1 = A0_1._wtItemIcon
    L4_1 = L3_1
    L3_1 = L3_1.SelfHitTestInvisible
    L3_1(L4_1)
    L3_1 = L2_1[1]
    L4_1 = _UPVALUE2_.SetItemIcon
    L5_1 = L3_1
    L6_1 = A0_1._wtItemIcon
    L4_1(L5_1, L6_1)
    L5_1 = A0_1
    L4_1 = A0_1.StartItemRecommendGuide
    L4_1(L5_1)
    L4_1 = A0_1._wtCurNum
    L5_1 = L4_1
    L4_1 = L4_1.SetText
    L6_1 = tostring
    L7_1 = A1_1.num
    L6_1, L7_1 = L6_1(L7_1)
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = A0_1._wtMaxNum
    L5_1 = L4_1
    L4_1 = L4_1.Collapsed
    L4_1(L5_1)
  end
end

-- Original source =?, lines 549-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_RefreshCommonInfo]
ControllerRouletteMed.RefreshCommonInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = _ENV
  L3_1 = "ControllerRouleteeMed _RefreshCommonInfo"
  L2_1(L3_1)
  L2_1 = A1_1.num
  L3_1 = false
  L4_1 = 0
  L5_1 = 0
  L7_1 = A1_1
  L6_1 = A1_1.GetFeature
  L8_1 = _UPVALUE1_.EFeatureType
  L8_1 = L8_1.Health
  L6_1 = L6_1(L7_1, L8_1)
  if L6_1 then
    L8_1 = L6_1
    L7_1 = L6_1.GetDurabilityCurValue
    L7_1 = L7_1(L8_1)
    L4_1 = L7_1
    L8_1 = L6_1
    L7_1 = L6_1.GetDurabilityMaxValue
    L7_1 = L7_1(L8_1)
    L5_1 = L7_1
    L3_1 = L6_1.isDurabilityItem
  end
  L7_1 = A0_1._wtItemIcon
  L8_1 = L7_1
  L7_1 = L7_1.SelfHitTestInvisible
  L7_1(L8_1)
  if L3_1 then
    L7_1 = A0_1._wtItemInfoPanel
    L8_1 = L7_1
    L7_1 = L7_1.SelfHitTestInvisible
    L7_1(L8_1)
    L7_1 = A0_1._wtCurNum
    L8_1 = L7_1
    L7_1 = L7_1.SetText
    L9_1 = _UPVALUE1_.tostring
    L10_1 = L4_1
    L9_1, L10_1 = L9_1(L10_1)
    L7_1(L8_1, L9_1, L10_1)
    L7_1 = A0_1._wtMaxNum
    L8_1 = L7_1
    L7_1 = L7_1.Collapsed
    L7_1(L8_1)
  elseif 0 < L2_1 then
    L7_1 = A0_1._wtMaxNum
    L8_1 = L7_1
    L7_1 = L7_1.Collapsed
    L7_1(L8_1)
    L7_1 = A0_1._wtCurNum
    L8_1 = L7_1
    L7_1 = L7_1.SetText
    L9_1 = _UPVALUE1_.tostring
    L10_1 = L2_1
    L9_1, L10_1 = L9_1(L10_1)
    L7_1(L8_1, L9_1, L10_1)
  else
    L7_1 = A0_1._wtItemInfoPanel
    L8_1 = L7_1
    L7_1 = L7_1.Collapsed
    L7_1(L8_1)
  end
end

-- Original source =?, lines 576-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_HandleClickLogic]
ControllerRouletteMed.HandleClickLogic = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "_HandleClickLogic"
  L1_1(L2_1)
  L1_1 = A0_1.bCanClickRouletee
  if L1_1 == true then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.HUDToolBar
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.GetCurSelectMedkitItemWrap
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE2_.DoUseItemWrap
    L3_1 = L1_1
    L2_1(L3_1)
  end
end

-- Original source =?, lines 586-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:StartItemRecommendGuide]
ControllerRouletteMed.StartItemRecommendGuide = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.IsMPMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.BP_PlayHintAnim
  L1_1(L2_1)
end

-- Original source =?, lines 594-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_HandleProcessMedRouletteOperationX]
ControllerRouletteMed.HandleProcessMedRouletteOperationX = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._roulettleStickOffset
  L2_1.X = A1_1
end

-- Original source =?, lines 598-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.Hud.ControllerRouletteMed][string:_HandleProcessMedRouletteOperationY]
ControllerRouletteMed.HandleProcessMedRouletteOperationY = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1._roulettleStickOffset
  L2_1.Y = A1_1
end

return ControllerRouletteMed
