-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatActionPanel = {}

-- Original source =?, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:HideInParentPanel].<upvalue:(*no name)>
ChatActionPanel.HideInParentPanel = function(A0_1)
  local L1_1
  if A0_1 then
    L1_1 = A0_1._ActionPanel
    return L1_1
  end
end

-- Original source =?, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:ToggleFromMobileEntryInParentPanel].<upvalue:(*no name)>
ChatActionPanel.ToggleFromMobileEntryInParentPanel = function(A0_1)
  local L1_1
  if A0_1 then
    L1_1 = A0_1._ActionPanelEntryButton
    if not L1_1 then
      L1_1 = A0_1._wtActionBtn
    end
    return L1_1
  end
end

-- Original source =?, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:CanToggleMobileEntryInParentPanel].<upvalue:(*no name)>
ChatActionPanel.CanToggleMobileEntryInParentPanel = function(A0_1)
  local L1_1
  if A0_1 then
    L1_1 = A0_1._ActionPanelHallButton
    if not L1_1 then
      L1_1 = A0_1._wtHallBtn
    end
    return L1_1
  end
end

-- Original source =?, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:Ctor]
ChatActionPanel.Ctor = function(A0_1)
  local L1_1
  A0_1._mMouseButtonDownRecordCount = 0
end

-- Original source =?, lines 40-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:CreateForChatPanel]
ChatActionPanel.CreateForChatPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = {}
  L2_1._parentPanel = A0_1
  L2_1._parent = A0_1
  L2_1._actionCheckbox = A1_1
  L2_1._useHostExecutionAction = true
  L2_1._bOpenedFromChatPanel = false
  L2_1._mCurSelectedIndex = 0
  L3_1 = {}
  L2_1._mActionDataList = L3_1
  L3_1 = {}
  L2_1._mActionItemMap = L3_1
  L2_1._mMouseButtonDownRecordCount = 0
  L3_1 = setmetatable
  L4_1 = L2_1
  L5_1 = {}
  L6_1 = _UPVALUE1_
  L5_1.__index = L6_1
  L3_1(L4_1, L5_1)

  function L3_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2
    L3_2 = A0_2._parentPanel
    L4_2 = L3_2
    L3_2 = L3_2.Wnd
    L5_2 = A1_2
    L6_2 = A2_2
    return L3_2(L4_2, L5_2, L6_2)
  end

  L2_1.Wnd = L3_1

  function L3_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2
    L3_2 = A0_2._parentPanel
    L4_2 = L3_2
    L3_2 = L3_2.MultiWnd
    L5_2 = A1_2
    L6_2 = A2_2
    return L3_2(L4_2, L5_2, L6_2)
  end

  L2_1.MultiWnd = L3_1
  L4_1 = L2_1
  L3_1 = L2_1._InitActionPanelWidgets
  L3_1(L4_1)
  L3_1 = isvalid
  L4_1 = L2_1._wtExecutionAction
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = nil
    return L3_1
  end
  return L2_1
end

-- Original source =?, lines 69-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:GetOrCreateInParentPanel]
ChatActionPanel.GetOrCreateInParentPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  if not A0_1 then
    L2_1 = nil
    return L2_1
  end
  L2_1 = A0_1._ActionPanel
  if not L2_1 then
    L2_1 = CreateForChatPanel
    L3_1 = A0_1
    L4_1 = A1_1
    L2_1 = L2_1(L3_1, L4_1)
    A0_1._ActionPanel = L2_1
  end
  L2_1 = A0_1._ActionPanel
  return L2_1
end

-- Original source =?, lines 82-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:ToggleInParentPanel]
ChatActionPanel.ToggleInParentPanel = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  if not A0_1 then
    L4_1 = false
    L5_1 = false
    L6_1 = false
    L7_1 = nil
    return L4_1, L5_1, L6_1, L7_1
  end
  if A2_1 == false then
    L4_1 = A0_1._ActionPanel
    if not L4_1 then
      L4_1 = false
      L5_1 = false
      L6_1 = false
      L7_1 = nil
      return L4_1, L5_1, L6_1, L7_1
    end
  end
  L4_1 = GetOrCreateInParentPanel
  L5_1 = A0_1
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  if not L4_1 then
    L5_1 = false
    L6_1 = false
    L7_1 = false
    L8_1 = nil
    return L5_1, L6_1, L7_1, L8_1
  end
  L6_1 = L4_1
  L5_1 = L4_1.IsActionPanelVisible
  L5_1 = L5_1(L6_1)
  L6_1 = L5_1 or L6_1
  if L5_1 then
    L7_1 = L4_1
    L6_1 = L4_1.IsOpenedFromChatPanel
    L6_1 = L6_1(L7_1)
  end
  L8_1 = L4_1
  L7_1 = L4_1.ToggleActionPanel
  L9_1 = A2_1
  L10_1 = A3_1
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  L8_1 = L7_1
  L9_1 = L5_1
  L10_1 = L6_1
  L11_1 = L4_1
  return L8_1, L9_1, L10_1, L11_1
end

-- Original source =?, lines 103-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:ShowInParentPanel]
ChatActionPanel.ShowInParentPanel = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = GetOrCreateInParentPanel
  L4_1 = A0_1
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L5_1 = L3_1
    L4_1 = L3_1.ShowActionPanel
    L6_1 = A2_1
    L4_1(L5_1, L6_1)
  end
  return L3_1
end

-- Original source =?, lines 112-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:HideInParentPanel]
ChatActionPanel.HideInParentPanel__L112_117 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = _ENV
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L5_1 = L3_1
    L4_1 = L3_1.HideActionPanel
    L6_1 = A1_1
    L7_1 = A2_1
    L4_1(L5_1, L6_1, L7_1)
  end
end

-- Original source =?, lines 120-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:DestroyInParentPanel]
ChatActionPanel.DestroyInParentPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    return
  end
  L3_1 = L1_1
  L2_1 = L1_1.HideActionPanel
  L4_1 = false
  L5_1 = false
  L2_1(L3_1, L4_1, L5_1)
  L3_1 = L1_1
  L2_1 = L1_1.OnClose
  L2_1(L3_1)
  A0_1._ActionPanel = nil
end

-- Original source =?, lines 132-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:InitMobileEntryInParentPanel]
ChatActionPanel.InitMobileEntryInParentPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  if A0_1 then
    L2_1 = IsHD
    L2_1 = L2_1()
    if not L2_1 then
      L2_1 = isvalid
      L3_1 = A1_1
      L2_1 = L2_1(L3_1)
      if L2_1 then
        goto lbl_13
      end
    end
  end
  do return end
  ::lbl_13::
  A0_1._ActionPanelHallButton = A1_1
  L3_1 = A1_1
  L2_1 = A1_1.Wnd
  L4_1 = "wtVoiceBtn_1"
  L5_1 = UIButton
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  A0_1._ActionPanelEntryButton = L2_1
  L3_1 = A0_1
  L2_1 = A0_1.AddLuaEvent
  L4_1 = Module
  L4_1 = L4_1.Chat
  L4_1 = L4_1.Config
  L4_1 = L4_1.evtChatHallActionSwitch
  L5_1 = CreateCallBack

  function L6_1(A0_2)
    local L1_2, L2_2
    L1_2 = _UPVALUE0_.ToggleFromMobileEntryInParentPanel
    L2_2 = A0_2
    L1_2(L2_2)
  end

  L7_1 = A0_1
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 146-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:TriggerSwitchInParentPanel]
ChatActionPanel.TriggerSwitchInParentPanel = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.Chat
  L1_1 = L1_1.Config
  L1_1 = L1_1.evtChatHallActionSwitch
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
end

-- Original source =?, lines 151-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:ToggleFromMobileEntryInParentPanel]
ChatActionPanel.ToggleFromMobileEntryInParentPanel__L151_159 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = CanToggleMobileEntryInParentPanel
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L3_1 = ToggleInParentPanel
  L4_1 = A0_1
  L5_1 = L2_1
  L6_1 = A1_1
  L7_1 = false
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  L4_1 = L3_1 == true
  return L4_1
end

-- Original source =?, lines 162-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:CanToggleMobileEntryInParentPanel]
ChatActionPanel.CanToggleMobileEntryInParentPanel__L162_181 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 or not A0_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = _UPVALUE1_
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L3_1 = A0_1
  L2_1 = A0_1.IsVisible
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = isvalid
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_27
    end
    L3_1 = L1_1
    L2_1 = L1_1.IsVisible
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_27
    end
  end
  L2_1 = false
  do return L2_1 end
  ::lbl_27::
  L2_1 = Server
  L2_1 = L2_1.SDKInfoServer
  L3_1 = L2_1
  L2_1 = L2_1.GetShouldBlockGAMinorChat
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckAnyBlockUIIsLoading
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 184-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:ShowFromMobileEntryInParentPanel]
ChatActionPanel.ShowFromMobileEntryInParentPanel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = ShowInParentPanel
  L2_1 = A0_1
  L3_1 = _UPVALUE1_
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = false
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 189-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:IsVisibleInParentPanel]
ChatActionPanel.IsVisibleInParentPanel = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.IsActionPanelVisible
    L2_1 = L2_1(L3_1)
    L2_1 = L2_1 == true
  end
  return L2_1
end

-- Original source =?, lines 195-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:IsUnderScreenPositionInParentPanel]
ChatActionPanel.IsUnderScreenPositionInParentPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.IsUnderScreenLocation
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    L3_1 = L3_1 == true
  end
  return L3_1
end

-- Original source =?, lines 201-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_InitActionPanelWidgets]
ChatActionPanel.InitActionPanelWidgets = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "ExecutionAction"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtExecutionAction = L1_1
  L1_1 = UIUtil
  L1_1 = L1_1.WndWaterfallScrollBox
  L2_1 = A0_1
  L3_1 = "DFWaterfallScrollView_97"
  L4_1 = A0_1._OnGetItemCount
  L5_1 = A0_1._OnProcessItemWidget
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._wtActionWaterFall = L1_1
  L1_1 = A0_1._mCurSelectedIndex
  if not L1_1 then
    L1_1 = 0
  end
  A0_1._mCurSelectedIndex = L1_1
  L1_1 = A0_1._mActionDataList
  if not L1_1 then
    L1_1 = {}
  end
  A0_1._mActionDataList = L1_1
  L1_1 = A0_1._mActionItemMap
  if not L1_1 then
    L1_1 = {}
  end
  A0_1._mActionItemMap = L1_1
end

-- Original source =?, lines 215-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:OnInitExtraData]
ChatActionPanel.OnInitExtraData = function(A0_1, A1_1, A2_1)
  A0_1._parent = A1_1
  A0_1._actionCheckbox = A2_1
end

-- Original source =?, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:SetActionSelectedCallback]
ChatActionPanel.SetActionSelectedCallback = function(A0_1, A1_1)
  A0_1._onActionSelected = A1_1
end

-- Original source =?, lines 227-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_DispatchActionSelected]
ChatActionPanel.DispatchActionSelected = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L4_1 = A0_1._onActionSelected
  if L4_1 then
    L4_1 = A0_1._onActionSelected
    L5_1 = A1_1
    L6_1 = A2_1
    L7_1 = A3_1
    L8_1 = A0_1
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
    L4_1 = L4_1 ~= false
    return L4_1
  end
  L4_1 = A0_1._parentPanel
  if not L4_1 then
    L4_1 = A0_1._parent
  end
  if L4_1 then
    L5_1 = L4_1.OnChatActionSelected
    if L5_1 then
      L6_1 = L4_1
      L5_1 = L4_1.OnChatActionSelected
      L7_1 = A1_1
      L8_1 = A2_1
      L9_1 = A3_1
      L10_1 = A0_1
      L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
      L5_1 = L5_1 ~= false
      return L5_1
    end
  end
  L5_1 = false
  return L5_1
end

-- Original source =?, lines 241-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_ResetWidgetRenderState]
ChatActionPanel.ResetWidgetRenderState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = isvalid
  L3_1 = A1_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = A1_1.StopAllAnimations
  if L2_1 then
    L3_1 = A1_1
    L2_1 = A1_1.StopAllAnimations
    L2_1(L3_1)
  end
  L2_1 = A1_1.SetRenderOpacity
  if L2_1 then
    L3_1 = A1_1
    L2_1 = A1_1.SetRenderOpacity
    L4_1 = 1.0
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 257-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_ResetActionPanelRenderState]
ChatActionPanel.ResetActionPanelRenderState = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1._ResetWidgetRenderState
  L3_1 = A0_1._wtExecutionAction
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1._ResetWidgetRenderState
  L3_1 = A0_1._wtActionWaterFall
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 263-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_RegisterMouseButtonDownEvent]
ChatActionPanel.RegisterMouseButtonDownEvent = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._mMouseButtonDownRecordCount
  if 0 < L1_1 then
    return
  end
  L1_1 = A0_1._OnMouseButtonDownEventHandle
  if not L1_1 then
    L1_1 = UDFMGameHudDelegates
    L1_1 = L1_1.Get
    L2_1 = GetGameInstance
    L2_1, L3_1, L4_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L1_1 = L1_1.OnHandleMouseButtonDownEvent
    L2_1 = L1_1
    L1_1 = L1_1.Add
    L3_1 = A0_1._OnMouseButtonDown
    L4_1 = A0_1
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1._OnMouseButtonDownEventHandle = L1_1
    L1_1 = A0_1._mMouseButtonDownRecordCount
    L1_1 = L1_1 + 1
    A0_1._mMouseButtonDownRecordCount = L1_1
  end
end

-- Original source =?, lines 276-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_UnregisterMouseButtonDownEvent]
ChatActionPanel.UnregisterMouseButtonDownEvent = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._mMouseButtonDownRecordCount
  if L1_1 <= 0 then
    return
  end
  L1_1 = A0_1._OnMouseButtonDownEventHandle
  if L1_1 then
    L1_1 = UDFMGameHudDelegates
    L1_1 = L1_1.Get
    L2_1 = GetGameInstance
    L2_1, L3_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1)
    L1_1 = L1_1.OnHandleMouseButtonDownEvent
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = A0_1._OnMouseButtonDownEventHandle
    L1_1(L2_1, L3_1)
    A0_1._OnMouseButtonDownEventHandle = nil
    L1_1 = A0_1._mMouseButtonDownRecordCount
    L1_1 = L1_1 - 1
    A0_1._mMouseButtonDownRecordCount = L1_1
  end
end

-- Original source =?, lines 290-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_InitializeGamepadFeature]
ChatActionPanel.InitializeGamepadFeature = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L1_1 = isvalid
  L2_1 = A0_1._wtActionWaterFall
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = isvalid
    L2_1 = A0_1._wtExecutionAction
    L1_1 = L1_1(L2_1)
    if L1_1 then
      goto lbl_21
    end
  end
  do return end
  ::lbl_21::
  L1_1 = A0_1._actionScrollNavGroup
  if not L1_1 then
    L1_1 = _UPVALUE1_.RegisterNavigationGroup
    L2_1 = A0_1._wtActionWaterFall
    L3_1 = A0_1._wtExecutionAction
    L4_1 = "Hittest"
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1._actionScrollNavGroup = L1_1
    L1_1 = A0_1._actionScrollNavGroup
    if L1_1 then
      L1_1 = A0_1._actionScrollNavGroup
      L2_1 = L1_1
      L1_1 = L1_1.AddNavWidgetToArray
      L3_1 = A0_1._wtActionWaterFall
      L1_1(L2_1, L3_1)
      L1_1 = A0_1._actionScrollNavGroup
      L2_1 = L1_1
      L1_1 = L1_1.SetScrollRecipient
      L3_1 = A0_1._wtActionWaterFall
      L1_1(L2_1, L3_1)
      L1_1 = A0_1._actionScrollNavGroup
      L2_1 = L1_1
      L1_1 = L1_1.MarkIsStackControlGroup
      L1_1(L2_1)
    end
  end
  L1_1 = A0_1._actionScrollNavGroup
  if L1_1 then
    L1_1 = _UPVALUE1_.TryFocusDefaultWidgetByGroup
    L2_1 = A0_1._actionScrollNavGroup
    L1_1(L2_1)
  end
end

-- Original source =?, lines 314-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_DisableGamepadFeature]
ChatActionPanel.DisableGamepadFeature = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._actionScrollNavGroup
  if not L1_1 then
    return
  end
  L1_1 = isvalid
  L2_1 = A0_1._wtExecutionAction
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.RemoveNavigationGroup
    L2_1 = A0_1._wtExecutionAction
    L1_1(L2_1)
  else
    L1_1 = _UPVALUE1_.RemoveOneNavigationGroup
    L2_1 = A0_1._actionScrollNavGroup
    L1_1(L2_1)
  end
  A0_1._actionScrollNavGroup = nil
end

-- Original source =?, lines 328-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:OnShow]
ChatActionPanel.OnShow = function(A0_1)
  local L1_1, L2_1
  L1_1 = isvalid
  L2_1 = A0_1._wtExecutionAction
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1._wtExecutionAction
    L2_1 = L1_1
    L1_1 = L1_1.SelfHitTestInvisible
    L1_1(L2_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1._RegisterMouseButtonDownEvent
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._ResetActionPanelRenderState
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RefreshActionData
  L1_1(L2_1)
end

-- Original source =?, lines 339-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:ToggleActionPanel]
ChatActionPanel.ToggleActionPanel = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L4_1 = A0_1
  L3_1 = A0_1.IsActionPanelVisible
  L3_1 = L3_1(L4_1)
  L4_1 = not L3_1
  if A1_1 ~= nil then
    L4_1 = A1_1 == true
  end
  if L4_1 == L3_1 then
    return L4_1
  end
  if L4_1 then
    L6_1 = A0_1
    L5_1 = A0_1.ShowActionPanel
    L7_1 = A2_1
    L5_1(L6_1, L7_1)
  else
    L6_1 = A0_1
    L5_1 = A0_1.HideActionPanel
    L5_1(L6_1)
  end
  return L4_1
end

-- Original source =?, lines 360-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:ShowActionPanel]
ChatActionPanel.ShowActionPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.IsActionPanelVisible
  L2_1 = L2_1(L3_1)
  L3_1 = A1_1 == true
  A0_1._bOpenedFromChatPanel = L3_1
  L4_1 = A0_1
  L3_1 = A0_1.OnShow
  L3_1(L4_1)
  if not L2_1 then
    L4_1 = A0_1
    L3_1 = A0_1.PlaySwitchAnim
    L5_1 = true
    L3_1(L4_1, L5_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1._InitializeGamepadFeature
  L3_1(L4_1)
end

-- Original source =?, lines 373-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:HideActionPanel]
ChatActionPanel.HideActionPanel = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L4_1 = A0_1
  L3_1 = A0_1.IsActionPanelVisible
  L3_1 = L3_1(L4_1)
  L5_1 = A0_1
  L4_1 = A0_1.IsOpenedFromChatPanel
  L4_1 = L4_1(L5_1)
  if not A1_1 then
    A0_1._bOpenedFromChatPanel = false
  end
  L6_1 = A0_1
  L5_1 = A0_1.OnHide
  L5_1(L6_1)
  if L3_1 and A2_1 ~= false then
    L6_1 = A0_1
    L5_1 = A0_1.PlaySwitchAnim
    L7_1 = false
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 388-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:IsActionPanelVisible]
ChatActionPanel.IsActionPanelVisible = function(A0_1)
  local L1_1, L2_1
  L1_1 = isvalid
  L2_1 = A0_1._wtExecutionAction
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1._wtExecutionAction
    L2_1 = L1_1
    L1_1 = L1_1.IsVisible
    L1_1 = L1_1(L2_1)
  end
  return L1_1
end

-- Original source =?, lines 393-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:IsOpenedFromChatPanel]
ChatActionPanel.IsOpenedFromChatPanel = function(A0_1)
  local L1_1
  L1_1 = A0_1._bOpenedFromChatPanel
  L1_1 = L1_1 == true
  return L1_1
end

-- Original source =?, lines 398-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:IsUnderScreenLocation]
ChatActionPanel.IsUnderScreenLocation = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.IsActionPanelVisible
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetActionPanelGeometry
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L3_1 = USlateBlueprintLibrary
    L3_1 = L3_1.IsUnderLocation
    L4_1 = L2_1
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    L3_1 = L3_1 == true
  end
  return L3_1
end

-- Original source =?, lines 408-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:IsUnderEntryButtonScreenLocation]
ChatActionPanel.IsUnderEntryButtonScreenLocation = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = isvalid
  L3_1 = A0_1._actionCheckbox
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = A0_1._actionCheckbox
  L3_1 = L2_1
  L2_1 = L2_1.GetCachedGeometry
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L3_1 = USlateBlueprintLibrary
    L3_1 = L3_1.IsUnderLocation
    L4_1 = L2_1
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    L3_1 = L3_1 == true
  end
  return L3_1
end

-- Original source =?, lines 418-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_OnMouseButtonDown]
ChatActionPanel.OnMouseButtonDown = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L3_1 = A0_1
  L2_1 = A0_1.IsActionPanelVisible
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L3_1 = A1_1
  L2_1 = A1_1.GetScreenSpacePosition
  L2_1 = L2_1(L3_1)
  L4_1 = A0_1
  L3_1 = A0_1.IsUnderScreenLocation
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.IsUnderEntryButtonScreenLocation
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    if not L3_1 then
      goto lbl_19
    end
  end
  do return end
  ::lbl_19::
  L3_1 = A0_1._parentPanel
  if L3_1 then
    L3_1 = A0_1._parentPanel
    L3_1 = L3_1.CloseActionPanel
    if L3_1 then
      L3_1 = A0_1._parentPanel
      L4_1 = L3_1
      L3_1 = L3_1.CloseActionPanel
      L5_1 = true
      L3_1(L4_1, L5_1)
  end
  else
    L4_1 = A0_1
    L3_1 = A0_1.HideActionPanel
    L5_1 = nil
    L6_1 = true
    L3_1(L4_1, L5_1, L6_1)
  end
end

-- Original source =?, lines 436-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_PlayHostSwitchAnimation]
ChatActionPanel.PlayHostSwitchAnimation = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1._parentPanel
  if L2_1 and A1_1 then
    L3_1 = L2_1.PlayAnimation
    if L3_1 then
      goto lbl_11
    end
  end
  L3_1 = false
  do return L3_1 end
  ::lbl_11::
  L4_1 = L2_1
  L3_1 = L2_1.PlayAnimation
  L5_1 = A1_1
  L6_1 = 0
  L7_1 = 1
  L8_1 = EUMGSequencePlayMode
  L8_1 = L8_1.Forward
  L9_1 = 1
  L10_1 = false
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 447-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:PlaySwitchAnim]
ChatActionPanel.PlaySwitchAnim = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1._parentPanel
  if not L2_1 then
    return
  end
  if A1_1 then
    L3_1 = L2_1.WBP_Chat_ChatPanel_switch_01
    if L3_1 then
      goto lbl_11
    end
  end
  L3_1 = L2_1.WBP_Chat_ChatPanel_switch_02
  ::lbl_11::
  L5_1 = A0_1
  L4_1 = A0_1._PlayHostSwitchAnimation
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 459-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:GetActionPanelGeometry]
ChatActionPanel.GetActionPanelGeometry = function(A0_1)
  local L1_1, L2_1
  L1_1 = isvalid
  L2_1 = A0_1._wtExecutionAction
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1._wtExecutionAction
    L2_1 = L1_1
    L1_1 = L1_1.GetCachedGeometry
    return L1_1(L2_1)
  end
end

-- Original source =?, lines 466-471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_RefreshActionData]
ChatActionPanel.RefreshActionData = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._LoadActionData
  L1_1(L2_1)
  L1_1 = isvalid
  L2_1 = A0_1._wtActionWaterFall
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1._wtActionWaterFall
    L2_1 = L1_1
    L1_1 = L1_1.RefreshAllItems
    L1_1(L2_1)
  end
end

-- Original source =?, lines 475-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:OnHide]
ChatActionPanel.OnHide = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._UnregisterMouseButtonDownEvent
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._DisableGamepadFeature
  L1_1(L2_1)
  L1_1 = isvalid
  L2_1 = A0_1._wtExecutionAction
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1._wtExecutionAction
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
  end
  L1_1 = {}
  A0_1._mActionItemMap = L1_1
end

-- Original source =?, lines 485-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:OnClose]
ChatActionPanel.OnClose = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._UnregisterMouseButtonDownEvent
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._DisableGamepadFeature
  L1_1(L2_1)
  A0_1._bOpenedFromChatPanel = false
  L1_1 = {}
  A0_1._mActionDataList = L1_1
  L1_1 = {}
  A0_1._mActionItemMap = L1_1
  A0_1._mActionItemLuaBindMap = nil
end

-- Original source =?, lines 495-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_LoadActionData]
ChatActionPanel.LoadActionData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = {}
  A0_1._mActionDataList = L1_1
  L1_1 = {}
  A0_1._mActionItemMap = L1_1
  L1_1 = GetAllAnimShowData
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L3_1 = A0_1
  L2_1 = A0_1._GetCurrentActionHeroId
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L3_1 = _UPVALUE1_.tostring
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L4_1 = {}
  L5_1 = {}

  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    if A0_2 then
      L1_2 = A0_2.AnimShowID
      if L1_2 then
        L1_2 = A0_2.AnimShowImage
        if L1_2 then
          goto lbl_10
        end
      end
    end
    do return end
    ::lbl_10::
    L1_2 = A0_2.IsUseLobby
    if not L1_2 then
      return
    end
    L1_2 = A0_1
    L2_2 = L1_2
    L1_2 = L1_2._IsActionOwnedAndUnlocked
    L3_2 = _UPVALUE1_
    L4_2 = A0_2.AnimShowID
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    if not L1_2 then
      L1_2 = _UPVALUE2_.loginfo
      L2_2 = "[ChatActionPanel] filter out not-owned/locked action animShowID=%s heroId=%s"
      L3_2 = _UPVALUE2_.tostring
      L4_2 = A0_2.AnimShowID
      L3_2 = L3_2(L4_2)
      L4_2 = _UPVALUE3_
      L1_2(L2_2, L3_2, L4_2)
      return
    end
    L1_2 = _UPVALUE2_.tostring
    L2_2 = A0_2.AnimShowID
    L1_2 = L1_2(L2_2)
    L2_2 = _UPVALUE4_[L1_2]
    if L2_2 then
      return
    end
    _UPVALUE4_[L1_2] = true
    L2_2 = _UPVALUE2_.table
    L2_2 = L2_2.insert
    L3_2 = _UPVALUE5_
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
  end

  L7_1 = _UPVALUE1_.Module
  L7_1 = L7_1.Hero
  L8_1 = L7_1
  L7_1 = L7_1.GetAllAccessoryByType
  L9_1 = L2_1
  L10_1 = _UPVALUE2_.AnimShow
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  L8_1 = FindCommonElements
  L9_1 = L7_1 or L9_1
  if not L7_1 then
    L9_1 = {}
  end
  L10_1 = L1_1
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = _UPVALUE1_.ipairs
  L10_1 = L8_1 or L10_1
  if not L8_1 then
    L10_1 = {}
  end
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = L6_1
    L15_1 = L13_1
    L14_1(L15_1)
  end
  L9_1 = _UPVALUE1_.Module
  L9_1 = L9_1.JumpRoute
  if L9_1 then
    L9_1 = _UPVALUE1_.Module
    L9_1 = L9_1.JumpRoute
    L9_1 = L9_1.FiltterDataByDisplayType
    if L9_1 then
      L9_1 = _UPVALUE1_.Module
      L9_1 = L9_1.JumpRoute
      L9_1 = L9_1.FiltterDataByDisplayType
      L10_1 = _UPVALUE1_.Module
      L10_1 = L10_1.JumpRoute
      L10_1 = L10_1.Config
      L10_1 = L10_1.RouteModuleDefines
      L10_1 = L10_1.Hero
      
      function L11_1(A0_2)
        local L1_2
        L1_2 = A0_2.AnimShowID
        return L1_2
      end
      
      L12_1 = L5_1
      L9_1 = L9_1(L10_1, L11_1, L12_1)
      L5_1 = L9_1
    end
  end
  if L5_1 then
    L9_1 = #L5_1
    if L9_1 ~= 0 then
      goto lbl_71
    end
  end
  do return end
  ::lbl_71::
  A0_1._mActionDataList = L5_1
  L9_1 = _UPVALUE1_.table
  L9_1 = L9_1.sort
  L10_1 = A0_1._mActionDataList

  function L11_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2
    L2_2 = A0_2.Level
    if not L2_2 then
      L2_2 = 0
    end
    L3_2 = A1_2.Level
    if not L3_2 then
      L3_2 = 0
    end
    if L2_2 ~= L3_2 then
      L4_2 = L2_2 > L3_2
      return L4_2
    end
    L4_2 = _UPVALUE0_.tostring
    L5_2 = A0_2.AnimShowID
    L4_2 = L4_2(L5_2)
    L5_2 = _UPVALUE0_.tostring
    L6_2 = A1_2.AnimShowID
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 < L5_2
    return L4_2
  end

  L9_1(L10_1, L11_1)
end

-- Original source =?, lines 575-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_OnGetItemCount]
ChatActionPanel.OnGetItemCount = function(A0_1)
  local L1_1
  L1_1 = A0_1._mActionDataList
  if L1_1 then
    L1_1 = A0_1._mActionDataList
    L1_1 = #L1_1
    if L1_1 then
      goto lbl_9
    end
  end
  L1_1 = 0
  ::lbl_9::
  return L1_1
end

-- Original source =?, lines 580-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_OnProcessItemWidget]
ChatActionPanel.OnProcessItemWidget = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if not A2_1 then
    return
  end
  L3_1 = A1_1
  L4_1 = A0_1._mActionDataList
  if L4_1 then
    L4_1 = A0_1._mActionDataList
    L4_1 = L4_1[L3_1]
  end
  if not L4_1 then
    return
  end
  L5_1 = A0_1._mActionItemMap
  L6_1 = New
  L7_1 = A0_1
  L8_1 = A2_1
  L9_1 = L3_1
  L10_1 = L4_1
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
  L5_1[L3_1] = L6_1
end

-- Original source =?, lines 595-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_GetCurrentActionHeroId]
ChatActionPanel.GetCurrentActionHeroId = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.Hero
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.Hero
    L2_1 = L1_1
    L1_1 = L1_1.GetCurShowHeroId
    L3_1 = false
    L1_1 = L1_1(L2_1, L3_1)
  end
  if L1_1 then
    L2_1 = tostring
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 ~= "0" then
      return L1_1
    end
  end
  L2_1 = Server
  if L2_1 then
    L2_1 = Server
    L2_1 = L2_1.HeroServer
    if L2_1 then
      L2_1 = Server
      L2_1 = L2_1.HeroServer
      L2_1 = L2_1.GetCurUsedHeroId
      if L2_1 then
        L2_1 = Server
        L2_1 = L2_1.HeroServer
        L3_1 = L2_1
        L2_1 = L2_1.GetCurUsedHeroId
        L4_1 = false
        L2_1 = L2_1(L3_1, L4_1)
        L1_1 = L2_1
        if L1_1 then
          L2_1 = tostring
          L3_1 = L1_1
          L2_1 = L2_1(L3_1)
          if L2_1 ~= "0" then
            return L1_1
          end
        end
      end
    end
  end
end

-- Original source =?, lines 610-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_PlayLocalAction]
ChatActionPanel.PlayLocalAction = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  if not A1_1 then
    return
  end
  L2_1 = Module
  if L2_1 then
    L2_1 = Module
    L2_1 = L2_1.LobbyDisplay
    if L2_1 then
      L2_1 = Module
      L2_1 = L2_1.LobbyDisplay
      L2_1 = L2_1.PlayLocalActionShow
      if L2_1 then
        goto lbl_17
      end
    end
  end
  do return end
  ::lbl_17::
  L2_1 = Module
  L2_1 = L2_1.LobbyDisplay
  L3_1 = L2_1
  L2_1 = L2_1.PlayLocalActionShow
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 623-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_OnItemClicked]
ChatActionPanel.OnItemClicked = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = A0_1._mActionDataList
  if L2_1 then
    L2_1 = A0_1._mActionDataList
    L2_1 = L2_1[A1_1]
  end
  if not L2_1 then
    return
  end
  L3_1 = L2_1.AnimShowID
  if not L3_1 then
    return
  end
  A0_1._mCurSelectedIndex = A1_1
  L4_1 = RefreshSelectedItems
  L5_1 = A0_1._mActionItemMap
  L6_1 = A1_1
  L4_1(L5_1, L6_1)
  L5_1 = A0_1
  L4_1 = A0_1._DispatchActionSelected
  L6_1 = L3_1
  L7_1 = L2_1
  L8_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
  if L4_1 then
    return
  end
  L4_1 = _UPVALUE1_.tonumber
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  L6_1 = A0_1
  L5_1 = A0_1._CheckResourceDownloaded
  L7_1 = L4_1
  L5_1 = L5_1(L6_1, L7_1)
  if not L5_1 then
    L6_1 = A0_1
    L5_1 = A0_1._ShowResourceNotDownloadedTips
    L7_1 = L3_1
    L5_1(L6_1, L7_1)
    return
  end
  if L3_1 then
    L5_1 = _UPVALUE2_.DoSendLobbyTeamAnimShowFlow
    L6_1 = L3_1
    L5_1(L6_1)
  end
  L6_1 = A0_1
  L5_1 = A0_1._PlayLocalAction
  L7_1 = L3_1
  L5_1(L6_1, L7_1)
  L5_1 = _UPVALUE1_.tonumber
  L6_1 = L3_1
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE1_.Server
  if L6_1 then
    L6_1 = _UPVALUE1_.Server
    L6_1 = L6_1.TeamServer
    if L6_1 then
      L6_1 = _UPVALUE1_.Server
      L6_1 = L6_1.TeamServer
      L7_1 = L6_1
      L6_1 = L6_1.IsInTeam
      L6_1 = L6_1(L7_1)
      if L6_1 and L5_1 then
        L6_1 = _UPVALUE1_.Server
        L6_1 = L6_1.TeamServer
        L7_1 = L6_1
        L6_1 = L6_1.PlayAnimShowReq
        L8_1 = L5_1
        L6_1(L7_1, L8_1)
      end
    end
  end
  L6_1 = A0_1._parentPanel
  if L6_1 then
    L6_1 = A0_1._parentPanel
    L6_1 = L6_1.CloseActionPanel
    if L6_1 then
      L6_1 = A0_1._parentPanel
      L7_1 = L6_1
      L6_1 = L6_1.CloseActionPanel
      L8_1 = true
      L6_1(L7_1, L8_1)
  end
  else
    L7_1 = A0_1
    L6_1 = A0_1.HideActionPanel
    L6_1(L7_1)
  end
end

-- Original source =?, lines 669-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_IsActionOwnedAndUnlocked]
ChatActionPanel.IsActionOwnedAndUnlocked = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  if not A1_1 or not A2_1 then
    L3_1 = false
    return L3_1
  end
  L3_1 = Server
  if L3_1 then
    L3_1 = Server
    L3_1 = L3_1.HeroServer
    if L3_1 then
      L3_1 = Server
      L3_1 = L3_1.HeroServer
      L3_1 = L3_1.IsAccessoryUnlocked
      if L3_1 then
        goto lbl_21
      end
    end
  end
  L3_1 = false
  do return L3_1 end
  ::lbl_21::
  L3_1 = Server
  L3_1 = L3_1.HeroServer
  L4_1 = L3_1
  L3_1 = L3_1.IsAccessoryUnlocked
  L5_1 = tostring
  L6_1 = A1_1
  L5_1 = L5_1(L6_1)
  L6_1 = tonumber
  L7_1 = A2_1
  L6_1, L7_1 = L6_1(L7_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = L3_1 == true
  return L3_1
end

-- Original source =?, lines 680-691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_CheckResourceDownloaded]
ChatActionPanel.CheckResourceDownloaded = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if not A1_1 then
    L2_1 = true
    return L2_1
  end
  L2_1 = Module
  if L2_1 then
    L2_1 = Module
    L2_1 = L2_1.ExpansionPackCoordinator
    if L2_1 then
      L2_1 = Module
      L2_1 = L2_1.ExpansionPackCoordinator
      L2_1 = L2_1.GetDownloadCategary
      if L2_1 then
        L2_1 = Module
        L2_1 = L2_1.ExpansionPackCoordinator
        L2_1 = L2_1.IsDownloadedByModuleName
        if L2_1 then
          goto lbl_24
        end
      end
    end
  end
  L2_1 = true
  do return L2_1 end
  ::lbl_24::
  L2_1 = Module
  L2_1 = L2_1.ExpansionPackCoordinator
  L3_1 = L2_1
  L2_1 = L2_1.GetDownloadCategary
  L4_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = Module
  L3_1 = L3_1.ExpansionPackCoordinator
  L4_1 = L3_1
  L3_1 = L3_1.IsDownloadedByModuleName
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1 = true
    if L3_1 then
      goto lbl_40
    end
  end
  L3_1 = false
  ::lbl_40::
  return L3_1
end

-- Original source =?, lines 694-703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatActionPanel][string:_ShowResourceNotDownloadedTips]
ChatActionPanel.ShowResourceNotDownloadedTips = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = loginfo
  L3_1 = "[ChatActionPanel] ResourceNotDownloaded animShowID=%s"
  L4_1 = tostring
  L5_1 = A1_1
  L4_1, L5_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = Module
  if L2_1 then
    L2_1 = Module
    L2_1 = L2_1.CommonTips
    if L2_1 then
      L2_1 = Module
      L2_1 = L2_1.CommonTips
      L2_1 = L2_1.ShowSimpleTip
      if L2_1 then
        goto lbl_20
      end
    end
  end
  do return end
  ::lbl_20::
  L2_1 = _UPVALUE1_.GetCommonText
  L3_1 = "ItemNotDownloaded"
  L4_1 = ECommonTextType
  L4_1 = L4_1.InGame
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 and L2_1 ~= "" then
    L3_1 = Module
    L3_1 = L3_1.CommonTips
    L4_1 = L3_1
    L3_1 = L3_1.ShowSimpleTip
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  end
end

return ChatActionPanel
