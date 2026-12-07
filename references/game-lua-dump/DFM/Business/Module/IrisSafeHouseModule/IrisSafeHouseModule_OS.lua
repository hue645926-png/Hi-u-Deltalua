-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule_OS
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseModule_OS = {}

-- Original source =?, lines 446-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseModule_OS][string:Install]
IrisSafeHouseModule_OS.Install = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1.OnInitModule

  function L2_1(A0_2)
    local L1_2, L2_2
    L1_2 = _UPVALUE0_
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = _ENV
    L2_2 = A0_2
    L1_2(L2_2)
    L1_2 = _UPVALUE2_
    L1_2()
  end

  A0_1.OnInitModule = L2_1
  L2_1 = A0_1.OnGameFlowChangeEnter

  function L3_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = _UPVALUE0_
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = _UPVALUE1_
    L3_2 = A1_2
    L2_2(L3_2)
  end

  A0_1.OnGameFlowChangeEnter = L3_1
  L3_1 = A0_1.ShowModeHallView

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = _UPVALUE0_
    L2_2 = _UPVALUE1_
    L3_2 = "IrisSafeHouseModule:ShowModeHallView wrapped"
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE2_
    L1_2 = L1_2()
    if L1_2 then
      return
    end
    L1_2 = _UPVALUE0_
    L2_2 = _UPVALUE1_
    L3_2 = "IrisSafeHouseModule:ShowModeHallView -> trunk ModeLobbyView"
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE3_
    L2_2 = A0_2
    L1_2(L2_2)
  end

  A0_1.ShowModeHallView = L4_1
  L4_1 = A0_1.CloseModeHallView

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _UPVALUE0_
    L2_2 = "IrisSafeHouseModule:CloseModeHallView() [OS wrap]"
    L1_2(L2_2)
    L1_2 = A0_2.Field
    if not L1_2 then
      return
    end
    L2_2 = nil
    L3_2 = L1_2.GetModeLobbyViewHandle
    if L3_2 then
      L4_2 = L1_2
      L3_2 = L1_2.GetModeLobbyViewHandle
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    else
      L2_2 = L1_2._modeHallViewHandle
    end
    if L2_2 then
      L3_2 = _UPVALUE1_.Facade
      L3_2 = L3_2.UIManager
      L4_2 = L3_2
      L3_2 = L3_2.CloseUIByHandle
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
      L3_2 = L1_2.SetModeLobbyViewHandle
      if L3_2 then
        L4_2 = L1_2
        L3_2 = L1_2.SetModeLobbyViewHandle
        L5_2 = nil
        L3_2(L4_2, L5_2)
      else
        L1_2._modeHallViewHandle = nil
      end
    end
  end

  A0_1.CloseModeHallView = L5_1
  L5_1 = _UPVALUE8_.ShowModeSelectView_OS
  A0_1.ShowModeSelectView_OS = L5_1
  L5_1 = _UPVALUE8_._OnOSMobileModeHallStackChanged
  A0_1._OnOSMobileModeHallStackChanged = L5_1
  L5_1 = _UPVALUE8_._OnOSMobileModeHallTopBarFresh
  A0_1._OnOSMobileModeHallTopBarFresh = L5_1
  L5_1 = _UPVALUE8_._OnOSMobileModeHallShowHideBack
  A0_1._OnOSMobileModeHallShowHideBack = L5_1
  L5_1 = _UPVALUE9_
  L6_1 = "[IrisSafeHouseModule_OS] Install done (ModeLobbyView patches deferred to OnInitModule)"
  L5_1(L6_1)
end

return IrisSafeHouseModule_OS
