-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomLayoutAttachPanel = {}

-- Original source =?, lines 13-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:Ctor]
CustomLayoutAttachPanel.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "BtnSizeScroll"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtScrollBtnSize = L1_1
  L1_1 = A0_1._wtScrollBtnSize
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "PreValueCommit"
  L4_1 = A0_1._OnBtnSizeValuePreCommit
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtScrollBtnSize
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "ValueChange"
  L4_1 = A0_1._OnBtnSizeValueChange
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtScrollBtnSize
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "ValueCommit"
  L4_1 = A0_1._OnBtnSizeValueCommit
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "OpacityScroll"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtScrollOpacity = L1_1
  L1_1 = A0_1._wtScrollOpacity
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "ValueChange"
  L4_1 = A0_1._OnOpacityValueChange
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtScrollOpacity
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "ValueCommit"
  L4_1 = A0_1._OnOpacityValueCommit
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "CheckBox_Forbid"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtForbid = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "CheckBox_Forbid"
  L4_1 = DFCheckBoxWithText
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtForbid = L1_1
  L1_1 = A0_1._wtForbid
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnCheckStateChanged"
  L4_1 = A0_1._BtnForbidChange
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "CheckBox_Turn"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtTurn = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "CheckBox_Turn"
  L4_1 = DFCheckBoxWithText
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtTurn = L1_1
  L1_1 = A0_1._wtTurn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnCheckStateChanged"
  L4_1 = A0_1._BtnTurnChange
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 36-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:SetCheckBoxForegroundWhite]
CustomLayoutAttachPanel.SetCheckBoxForegroundWhite = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if not A1_1 then
    return
  end
  L2_1 = A1_1.GetCppInst
  if L2_1 then
    L3_1 = A1_1
    L2_1 = A1_1.GetCppInst
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_12
    end
  end
  L2_1 = A1_1
  ::lbl_12::
  if not L2_1 then
    return
  end
  L3_1 = import
  L4_1 = "SlateColor"
  L3_1 = L3_1(L4_1)
  L4_1 = L2_1.WidgetStyle
  if not L4_1 then
    return
  end
  L5_1 = L3_1
  L6_1 = FLinearColor
  L7_1 = 1
  L8_1 = 1
  L9_1 = 1
  L10_1 = 1
  L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
  L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  L4_1.ForegroundColor = L5_1
  L2_1.WidgetStyle = L4_1
  L5_1 = L2_1.InvalidateLayoutAndVolatility
  if L5_1 then
    L6_1 = L2_1
    L5_1 = L2_1.InvalidateLayoutAndVolatility
    L5_1(L6_1)
  end
end

-- Original source =?, lines 61-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:OnShow]
CustomLayoutAttachPanel.OnShow = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = A0_1._wtForbid
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.SetCheckBoxForegroundWhite
      L3_1 = A0_1._wtForbid
      L3_1 = L3_1._wtCheckBox
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 69-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:OnOpen]
CustomLayoutAttachPanel.OnOpen = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1.OnSelectDragBtn
  L2_1 = L1_1
  L1_1 = L1_1.Clear
  L1_1(L2_1)
  L1_1 = A0_1.OnSelectDragBtn
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = CreateCPlusCallBack
  L4_1 = A0_1._OnSelectDragBtn
  L5_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1, L5_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.Collapsed
  L1_1(L2_1)
end

-- Original source =?, lines 75-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_OnSelectDragBtn]
CustomLayoutAttachPanel.OnSelectDragBtn = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = Module
  L2_1 = L2_1.SystemSetting
  L2_1 = L2_1.Config
  L2_1 = L2_1.Event
  L2_1 = L2_1.evtAttachNewDragBtn
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if not A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.Collapsed
    L2_1(L3_1)
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1.SelfHitTestInvisible
  L2_1(L3_1)
  L2_1 = A1_1.Scale
  L4_1 = A1_1
  L3_1 = A1_1.GetRenderOpacity
  L3_1 = L3_1(L4_1)
  L4_1 = A0_1._wtScrollBtnSize
  L5_1 = L4_1
  L4_1 = L4_1.ResetValue
  L6_1 = L2_1
  L7_1 = 0.5
  L8_1 = 3.0
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = A0_1._wtScrollOpacity
  L5_1 = L4_1
  L4_1 = L4_1.ResetValue
  L6_1 = L3_1
  L7_1 = 0.07
  L8_1 = 1.0
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = A0_1.CurAttachDragBtn
  L4_1 = L4_1.LimitScale
  if L4_1 then
    L4_1 = A0_1._wtScrollBtnSize
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = false
    L4_1(L5_1, L6_1)
  else
    L4_1 = A0_1._wtScrollBtnSize
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = true
    L4_1(L5_1, L6_1)
  end
  L4_1 = A0_1.CurAttachDragBtn
  L4_1 = L4_1.LimitRenderOpacity
  if L4_1 then
    L4_1 = A0_1._wtScrollOpacity
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = false
    L4_1(L5_1, L6_1)
  else
    L4_1 = A0_1._wtScrollOpacity
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = true
    L4_1(L5_1, L6_1)
  end
  L4_1 = A0_1.CurAttachDragBtn
  L4_1 = L4_1.LimitYMove
  if L4_1 then
    L4_1 = A0_1.MoveUpBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = false
    L4_1(L5_1, L6_1)
    L4_1 = A0_1.MoveDownBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = false
    L4_1(L5_1, L6_1)
  else
    L4_1 = A0_1.MoveUpBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = true
    L4_1(L5_1, L6_1)
    L4_1 = A0_1.MoveDownBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = true
    L4_1(L5_1, L6_1)
  end
  L4_1 = A0_1.CurAttachDragBtn
  L4_1 = L4_1.LimitXMove
  if L4_1 then
    L4_1 = A0_1.MoveLeftBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = false
    L4_1(L5_1, L6_1)
    L4_1 = A0_1.MoveRightBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = false
    L4_1(L5_1, L6_1)
  else
    L4_1 = A0_1.MoveLeftBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = true
    L4_1(L5_1, L6_1)
    L4_1 = A0_1.MoveRightBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabled
    L6_1 = true
    L4_1(L5_1, L6_1)
  end
  L4_1 = A0_1.CurAttachDragBtn
  L4_1 = L4_1.bIsForbidable
  if L4_1 then
    L4_1 = A0_1._wtForbid
    L5_1 = L4_1
    L4_1 = L4_1.Visible
    L4_1(L5_1)
  else
    L4_1 = A0_1._wtForbid
    L5_1 = L4_1
    L4_1 = L4_1.Collapsed
    L4_1(L5_1)
  end
  L4_1 = A0_1._wtForbid
  L5_1 = L4_1
  L4_1 = L4_1.SetIsChecked
  L6_1 = A0_1.CurAttachDragBtn
  L7_1 = L6_1
  L6_1 = L6_1.GetIsForbid
  L6_1 = L6_1(L7_1)
  L7_1 = false
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 132-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_OnBtnSizeValuePreCommit]
CustomLayoutAttachPanel.OnBtnSizeValuePreCommit = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = UWidgetLayoutLibrary
  L2_1 = L2_1.SlotAsCanvasSlot
  L3_1 = A0_1.CurAttachDragBtn
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.GetPosition
    L3_1 = L3_1(L4_1)
    A0_1._btnOldOffset = L3_1
  end
end

-- Original source =?, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_OnBtnSizeValueChange]
CustomLayoutAttachPanel.OnBtnSizeValueChange = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.ApplyEditBtnScale
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 143-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_OnBtnSizeValueCommit]
CustomLayoutAttachPanel.OnBtnSizeValueCommit = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = UWidgetLayoutLibrary
  L3_1 = L3_1.SlotAsCanvasSlot
  L4_1 = A0_1.CurAttachDragBtn
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L5_1 = L3_1
    L4_1 = L3_1.GetPosition
    L4_1 = L4_1(L5_1)
    L6_1 = A0_1
    L5_1 = A0_1.SaveBtnScaleChange
    L7_1 = A1_1
    L8_1 = A2_1
    L9_1 = A0_1._btnOldOffset
    L10_1 = L4_1
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  end
  L5_1 = A0_1
  L4_1 = A0_1.ApplyEditBtnScale
  L6_1 = A2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_OnOpacityValueChange]
CustomLayoutAttachPanel.OnOpacityValueChange = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.ApplyEditBtnOpacity
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 156-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_OnOpacityValueCommit]
CustomLayoutAttachPanel.OnOpacityValueCommit = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L4_1 = A0_1
  L3_1 = A0_1.SaveBtnOpacityChange
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 160-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_BtnForbidChange]
CustomLayoutAttachPanel.BtnForbidChange = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1._CanForbid
  L2_1 = L2_1(L3_1)
  if not L2_1 and A1_1 then
    L2_1 = Module
    L2_1 = L2_1.CommonTips
    L3_1 = L2_1
    L2_1 = L2_1.ShowSimpleTip
    L4_1 = Module
    L4_1 = L4_1.SystemSetting
    L4_1 = L4_1.Config
    L4_1 = L4_1.Loc
    L4_1 = L4_1.FireBtnCanNotBothHide
    L2_1(L3_1, L4_1)
    L2_1 = A0_1._wtForbid
    L3_1 = L2_1
    L2_1 = L2_1.SetIsChecked
    L4_1 = false
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L2_1 = A0_1.CurAttachDragBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetIsForbid
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.SaveBtnForbidChange
  L2_1(L3_1)
end

-- Original source =?, lines 170-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_CanForbid]
CustomLayoutAttachPanel.CanForbid = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.CurAttachDragBtn
  L2_1 = L1_1
  L1_1 = L1_1.GetCustomName
  L1_1 = L1_1(L2_1)
  if L1_1 == "DragBtnFire" then
    L3_1 = A0_1
    L2_1 = A0_1.GetLeftFireShow
    return L2_1(L3_1)
  elseif L1_1 == "DragBtnFireLeft" then
    L3_1 = A0_1
    L2_1 = A0_1.GetRightFireShow
    return L2_1(L3_1)
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 180-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:_BtnTurnChange]
CustomLayoutAttachPanel.BtnTurnChange = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1.CurAttachDragBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetIsSteer
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.SaveBtnSteerChange
  L2_1(L3_1)
end

-- Original source =?, lines 185-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.CustomLayoutAttachPanel][string:OnClose]
CustomLayoutAttachPanel.OnClose = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.OnSelectDragBtn
  L2_1 = L1_1
  L1_1 = L1_1.Clear
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.AttachDragBtnPress
  L3_1 = nil
  L1_1(L2_1, L3_1)
end

return CustomLayoutAttachPanel
