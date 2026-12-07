-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisWorldEntr_truncated = {}

-- Original source =?, lines 10-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:Install]
IrisWorldEntr_truncated.Install = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  if A0_1 then
    L1_1 = _installed
    if not L1_1 then
      goto lbl_7
    end
  end
  do return end
  ::lbl_7::
  _installed = true
  L1_1 = _UPVALUE1_.EnsureLobbyDeferGatesInstalled
  L1_1()
  L1_1 = A0_1.OnShow
  L2_1 = _UPVALUE1_.WrapOnShow
  L3_1 = A0_1
  L4_1 = "sol_panel"
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_.WrapScreenMaterialLoadedComplete
  L3_1 = A0_1
  L4_1 = "sol_panel"
  L5_1 = A0_1.OnScreenMaterialLoadedComplete
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.InstallHallMainInOpacityGuard
  L3_1 = A0_1
  L4_1 = "WBP_Hal_SOL_Main_in"
  L5_1 = "sol"
  L6_1 = _UPVALUE3_.UIName2ID
  L6_1 = L6_1.IrisWorldEntryMainPanel
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE4_
  L3_1 = "[IrisWorldEntryMainPanel_OS] Install done (V2 defer until scene_ready)"
  L2_1(L3_1)
end

-- Original source =?, lines 350-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnShow]
IrisWorldEntr_truncated.OnShow = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = TryBeginDeferOnShow
  L2_1 = A0_1
  L3_1 = _UPVALUE1_
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE3_
  if L1_1 then
    L1_1 = _UPVALUE3_
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE4_
  L2_1 = _UPVALUE1_
  L3_1 = "OnShow done"
  L4_1 = "mask="
  L5_1 = _UPVALUE5_
  L5_1 = L5_1()
  L6_1 = "defer="
  L7_1 = _UPVALUE6_.tostring
  L8_1 = A0_1._osDeferMaskRelease
  if not L8_1 then
    L8_1 = false
  end
  L7_1 = L7_1(L8_1)
  L8_1 = "gates="
  L9_1 = _UPVALUE7_
  L10_1 = A0_1
  L9_1, L10_1 = L9_1(L10_1)
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 367-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnScreenMaterialLoadedComplete]
IrisWorldEntr_truncated.OnScreenMaterialLoadedComplete = function(A0_1)
  local L1_1, L2_1
  L1_1 = NotifyScreenMaterialReady
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = A0_1
    L1_1(L2_1)
  end
end

-- Original source =?, lines 660-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnLayerBinaryKeyReset].<upvalue:(*no name)>
IrisWorldEntr_truncated.OnLayerBinaryKeyReset = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentStackUI
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = getfromweak
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_13
    end
  end
  L2_1 = nil
  ::lbl_13::
  L3_1 = L2_1 == A0_1
  return L3_1
end

-- Original source =?, lines 667-674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnAnimFinished].<upvalue:(*no name)>
IrisWorldEntr_truncated.OnAnimFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L1_1 = A0_1[L1_1]
  if L1_1 then
    return L1_1
  end
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.gsub
  L4_1 = "_in$"
  L5_1 = "_In"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = A0_1[L2_1]
  return L3_1
end

-- Original source =?, lines 676-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnAnimFinished].<upvalue:(*no name)>
IrisWorldEntr_truncated.OnAnimFinished__L676_696 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = IsMobileV2Login
  L3_1 = L3_1()
  if L3_1 and A0_1 then
    L3_1 = _UPVALUE1_.hasdestroy
    L4_1 = A0_1
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      goto lbl_14
    end
  end
  L3_1 = false
  do return L3_1 end
  ::lbl_14::
  L3_1 = A0_1._OS_SnappingHallMainIn
  if L3_1 then
    L3_1 = false
    return L3_1
  end
  if not A2_1 then
    L3_1 = A0_1._OS_HallMainInSnapped
    if L3_1 then
      L3_1 = false
      return L3_1
    end
  end
  L3_1 = _UPVALUE2_
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = L3_1.GetEndTime
    if L4_1 then
      L4_1 = A0_1.PlayWidgetAnimAt
      if L4_1 then
        goto lbl_39
      end
    end
  end
  L4_1 = false
  do return L4_1 end
  ::lbl_39::
  A0_1._OS_SnappingHallMainIn = true
  L5_1 = A0_1
  L4_1 = A0_1.PlayWidgetAnimAt
  L6_1 = L3_1
  L8_1 = L3_1
  L7_1 = L3_1.GetEndTime
  L7_1, L8_1, L9_1 = L7_1(L8_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  A0_1._OS_HallMainInSnapped = true
  A0_1._OS_SnappingHallMainIn = false
  L4_1 = _UPVALUE3_
  L5_1 = "[HALL-INANIM-GUARD]"
  L6_1 = _UPVALUE4_
  L7_1 = "snap Main_in to end, reason="
  L8_1 = _UPVALUE1_.tostring
  L9_1 = A1_1
  L8_1, L9_1 = L8_1(L9_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  L4_1 = true
  return L4_1
end

-- Original source =?, lines 700-711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:_OnLayerBinaryKeyReset]
IrisWorldEntr_truncated.OnLayerBinaryKeyReset__L700_711 = function(A0_1, ...)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsMobileV2Login
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = A0_1
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L1_1 = _UPVALUE2_
      L2_1 = "[HALL-INANIM-GUARD]"
      L3_1 = _UPVALUE3_
      L4_1 = "skip Main_in, not stack top"
      L1_1(L2_1, L3_1, L4_1)
      return
    end
  end
  L1_1 = IsMobileV2Login
  L1_1 = L1_1()
  if L1_1 then
    A0_1._OS_HallMainInSnapped = false
  end
  L1_1 = _UPVALUE4_
  if L1_1 then
    L1_1 = _UPVALUE4_
    L2_1 = A0_1
    L3_1, L4_1 = ...
    return L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 715-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.IrisWorldEntryMainPanel.IrisWorldEntr<truncated>][string:OnAnimFinished]
IrisWorldEntr_truncated.OnAnimFinished__L715_728 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1._OS_SnappingHallMainIn
  if L2_1 then
    return
  end
  L2_1 = _ENV
  if L2_1 then
    L2_1 = _ENV
    L3_1 = A0_1
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE1_.IsMobileV2Login
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = A0_1
    L2_1 = L2_1(L3_1)
    if L2_1 and A1_1 == L2_1 then
      L3_1 = _UPVALUE3_
      L4_1 = A0_1
      L5_1 = "OnAnimFinished"
      L6_1 = false
      L3_1(L4_1, L5_1, L6_1)
    end
  end
end

return IrisWorldEntr_truncated
