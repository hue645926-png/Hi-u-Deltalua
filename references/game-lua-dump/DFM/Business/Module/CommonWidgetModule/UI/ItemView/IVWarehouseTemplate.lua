-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVWarehouseTemplate = {}

-- Original source =?, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnDoubleClicked].<upvalue:(*no name)>
IVWarehouseTemplate.OnDoubleClicked = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[IVWarehouseTemplate]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 79-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:Ctor]
IVWarehouseTemplate.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  A0_1._shouldRecoveryVisibility = false
  A0_1.bIsShow = false
  A0_1.bIsRefresh = false
  A0_1._bFirstInit = false
  A0_1._bBindCommonItemClickEvent = true
  A0_1._bShowDoubleClickEffectHint = nil
  A0_1._slotParent = nil
  A0_1._bShouldShowDoubleClickHint = true
  A0_1._bShowNewTag = true
  A0_1._bListeningItemMoveEvt = false
  L1_1 = CommonSlotItemView
  A0_1.itemviewMode = L1_1
  A0_1._bUseCustomInteractivityControl = false
  L1_1 = _UPVALUE1_.None
  A0_1._viewSearchState = L1_1
  A0_1._bInTriggerDragState = false
  A0_1._refreshTimestamp = -1
  A0_1.bInMarkSelectionMode = false
  A0_1._bCustomInteractivity = false
  A0_1._bInPermanentHighLight = false
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "wtItemIcon"
  L4_1 = _UPVALUE2_
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtItemIcon = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "wtItemBg"
  L4_1 = _UPVALUE3_
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtItemBg = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "wtItemQuality"
  L4_1 = _UPVALUE4_
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtItemQuality = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFVerticalBox_0"
  L4_1 = _UPVALUE5_.UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtBottomLeftVerticalBox = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFVerticalBox_1"
  L4_1 = _UPVALUE5_.UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtBottomRightVerticalBox = L1_1
  L1_1 = _UPVALUE5_.Module
  L1_1 = L1_1.CommonWidget
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1._GetCompPositionInfo
  L3_1 = A0_1.itemviewMode
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = L1_1[3]
  L3_1 = L1_1[4]
  L4_1 = _UPVALUE6_.SlotAsCanvasSlot
  L5_1 = A0_1._wtBottomLeftVerticalBox
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE6_.SlotAsCanvasSlot
  L6_1 = A0_1._wtBottomRightVerticalBox
  L5_1 = L5_1(L6_1)
  if L2_1 and L4_1 then
    L6_1 = _UPVALUE7_
    L6_1 = L6_1()
    L7_1 = _UPVALUE5_.FVector2D
    L8_1 = L2_1.Anchors
    L8_1 = L8_1.Minimum
    L8_1 = L8_1.X
    L9_1 = L2_1.Anchors
    L9_1 = L9_1.Minimum
    L9_1 = L9_1.Y
    L7_1 = L7_1(L8_1, L9_1)
    L6_1.Minimum = L7_1
    L7_1 = _UPVALUE5_.FVector2D
    L8_1 = L2_1.Anchors
    L8_1 = L8_1.Maximum
    L8_1 = L8_1.X
    L9_1 = L2_1.Anchors
    L9_1 = L9_1.Maximum
    L9_1 = L9_1.Y
    L7_1 = L7_1(L8_1, L9_1)
    L6_1.Maximum = L7_1
    L8_1 = L4_1
    L7_1 = L4_1.SetAnchors
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
    L8_1 = L4_1
    L7_1 = L4_1.SetOffsets
    L9_1 = _UPVALUE5_.FMargin
    L10_1 = L2_1.Offset
    L10_1 = L10_1.Left
    L11_1 = L2_1.Offset
    L11_1 = L11_1.Top
    L12_1 = L2_1.Offset
    L12_1 = L12_1.Right
    L13_1 = L2_1.Offset
    L13_1 = L13_1.Bottom
    L9_1, L10_1, L11_1, L12_1, L13_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    L8_1 = L4_1
    L7_1 = L4_1.SetAlignment
    L9_1 = _UPVALUE5_.FVector2D
    L10_1 = L2_1.Alignment
    L10_1 = L10_1.X
    L11_1 = L2_1.Alignment
    L11_1 = L11_1.Y
    L9_1, L10_1, L11_1, L12_1, L13_1 = L9_1(L10_1, L11_1)
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  end
  if L3_1 and L5_1 then
    L6_1 = _UPVALUE7_
    L6_1 = L6_1()
    L7_1 = _UPVALUE5_.FVector2D
    L8_1 = L3_1.Anchors
    L8_1 = L8_1.Minimum
    L8_1 = L8_1.X
    L9_1 = L3_1.Anchors
    L9_1 = L9_1.Minimum
    L9_1 = L9_1.Y
    L7_1 = L7_1(L8_1, L9_1)
    L6_1.Minimum = L7_1
    L7_1 = _UPVALUE5_.FVector2D
    L8_1 = L3_1.Anchors
    L8_1 = L8_1.Maximum
    L8_1 = L8_1.X
    L9_1 = L3_1.Anchors
    L9_1 = L9_1.Maximum
    L9_1 = L9_1.Y
    L7_1 = L7_1(L8_1, L9_1)
    L6_1.Maximum = L7_1
    L8_1 = L5_1
    L7_1 = L5_1.SetAnchors
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
    L8_1 = L5_1
    L7_1 = L5_1.SetOffsets
    L9_1 = _UPVALUE5_.FMargin
    L10_1 = L3_1.Offset
    L10_1 = L10_1.Left
    L11_1 = L3_1.Offset
    L11_1 = L11_1.Top
    L12_1 = L3_1.Offset
    L12_1 = L12_1.Right
    L13_1 = L3_1.Offset
    L13_1 = L13_1.Bottom
    L9_1, L10_1, L11_1, L12_1, L13_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    L8_1 = L5_1
    L7_1 = L5_1.SetAlignment
    L9_1 = _UPVALUE5_.FVector2D
    L10_1 = L3_1.Alignment
    L10_1 = L10_1.X
    L11_1 = L3_1.Alignment
    L11_1 = L11_1.Y
    L9_1, L10_1, L11_1, L12_1, L13_1 = L9_1(L10_1, L11_1)
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  end
  L7_1 = A0_1
  L6_1 = A0_1.Wnd
  L8_1 = "wtBottomLeftIconText"
  L9_1 = _UPVALUE8_
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  A0_1._wtBottomLeftIconText = L6_1
  L6_1 = A0_1._wtBottomLeftIconText
  L7_1 = L6_1
  L6_1 = L6_1.SetComponentPos
  L8_1 = _UPVALUE9_.BottomLeft
  L6_1(L7_1, L8_1)
  L7_1 = A0_1
  L6_1 = A0_1.Wnd
  L8_1 = "wtBottomLeftIconText_1"
  L9_1 = _UPVALUE8_
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  A0_1._wtBottomLeftIconText2 = L6_1
  L6_1 = A0_1._wtBottomLeftIconText2
  L7_1 = L6_1
  L6_1 = L6_1.SetComponentPos
  L8_1 = _UPVALUE9_.BottomLeft
  L6_1(L7_1, L8_1)
  L7_1 = A0_1
  L6_1 = A0_1.Wnd
  L8_1 = "wtBottomRightIconText"
  L9_1 = _UPVALUE8_
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  A0_1._wtBottomRightIconText = L6_1
  L6_1 = A0_1._wtBottomRightIconText
  L7_1 = L6_1
  L6_1 = L6_1.SetComponentPos
  L8_1 = _UPVALUE9_.BottomRight
  L6_1(L7_1, L8_1)
  L7_1 = A0_1
  L6_1 = A0_1.Wnd
  L8_1 = "wtBottomRightIconText_1"
  L9_1 = _UPVALUE8_
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  A0_1._wtBottomRightIconText2 = L6_1
  L6_1 = A0_1._wtBottomRightIconText2
  L7_1 = L6_1
  L6_1 = L6_1.SetComponentPos
  L8_1 = _UPVALUE9_.BottomRight
  L6_1(L7_1, L8_1)
  L6_1 = _UPVALUE5_.UIUtil
  L6_1 = L6_1.WndTipsAnchor
  L7_1 = A0_1
  L8_1 = "wtDFTipsAnchor"
  L9_1 = A0_1._OnHovered
  L10_1 = A0_1._OnUnhovered
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
  A0_1._wtDFTipsAnchor = L6_1
  L7_1 = A0_1
  L6_1 = A0_1.RegisterComponent
  L8_1 = _UPVALUE10_.ItemIcon
  L9_1 = A0_1._wtItemIcon
  L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1.RegisterComponent
  L8_1 = _UPVALUE10_.ItemBg
  L9_1 = A0_1._wtItemBg
  L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1.RegisterComponent
  L8_1 = _UPVALUE10_.ItemQuality
  L9_1 = A0_1._wtItemQuality
  L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1.RegisterComponent
  L8_1 = _UPVALUE10_.BottomLeftIconText
  L9_1 = A0_1._wtBottomLeftIconText
  L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1.RegisterComponent
  L8_1 = _UPVALUE10_.BottomLeftIconText2
  L9_1 = A0_1._wtBottomLeftIconText2
  L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1.RegisterComponent
  L8_1 = _UPVALUE10_.BottomRightIconText
  L9_1 = A0_1._wtBottomRightIconText
  L6_1(L7_1, L8_1, L9_1)
  L7_1 = A0_1
  L6_1 = A0_1.RegisterComponent
  L8_1 = _UPVALUE10_.BottomRightIconText2
  L9_1 = A0_1._wtBottomRightIconText2
  L6_1(L7_1, L8_1, L9_1)
  L6_1 = A0_1._wtBottomRightIconText
  L7_1 = L6_1
  L6_1 = L6_1.SetCompOrder
  L8_1 = _UPVALUE11_.DefaultOrder
  L6_1(L7_1, L8_1)
  L6_1 = A0_1._wtBottomRightIconText2
  L7_1 = L6_1
  L6_1 = L6_1.SetCompOrder
  L8_1 = _UPVALUE11_.DefaultOrder
  L6_1(L7_1, L8_1)
  A0_1._coolDownTimer = nil
  A0_1._coolDownTimestamp = nil
  L7_1 = A0_1
  L6_1 = A0_1._InitDefaultInteractive
  L6_1(L7_1)
  L7_1 = A0_1
  L6_1 = A0_1._PreloadComponents
  L6_1(L7_1)
  A0_1._lastEffectiveDoubleClickTime = 0
  L6_1 = {}
  A0_1._timers = L6_1
  L6_1 = _UPVALUE5_.IsHD
  L6_1 = L6_1()
  if L6_1 then
    L7_1 = A0_1
    L6_1 = A0_1.SetCppValue
    L8_1 = "bHandleClickMid"
    L9_1 = true
    L6_1(L7_1, L8_1, L9_1)
    L7_1 = A0_1
    L6_1 = A0_1.SetCppValue
    L8_1 = "bIsFocusable"
    L9_1 = true
    L6_1(L7_1, L8_1, L9_1)
  end
  A0_1._wtSingleHoldKeyTip = nil
  L7_1 = A0_1
  L6_1 = A0_1.Wnd
  L8_1 = "DFImage_Corners"
  L9_1 = _UPVALUE5_.UIImage
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  A0_1._wtDFImage_Corners = L6_1
end

-- Original source =?, lines 183-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:Destroy]
IVWarehouseTemplate.Destroy = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = UIUtil
  L1_1 = L1_1.RemoveTipsAnchorEvent
  L2_1 = A0_1._wtDFTipsAnchor
  L1_1(L2_1)
  L1_1 = Facade
  L1_1 = L1_1.ModuleManager
  L2_1 = L1_1
  L1_1 = L1_1.IsModuleValid
  L3_1 = "CommonWidget"
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.CommonWidget
    L2_1 = L1_1
    L1_1 = L1_1.UnregisterItemView
    L3_1 = A0_1
    L1_1(L2_1, L3_1)
  end
  L1_1 = _UPVALUE1_.bEnableHighlightFraming
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.LuaFramingManager
    if L1_1 then
      L1_1 = Facade
      L1_1 = L1_1.LuaFramingManager
      L2_1 = L1_1
      L1_1 = L1_1.CancelAllFrameTasks
      L3_1 = A0_1
      L1_1(L2_1, L3_1)
    end
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveEvent
    L3_1 = "OnFocusReceivedEvent"
    L1_1(L2_1, L3_1)
    L2_1 = A0_1
    L1_1 = A0_1.RemoveEvent
    L3_1 = "OnFocusLostEvent"
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 203-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_PreloadComponents]
IVWarehouseTemplate.PreloadComponents = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = CheckRunWarehouseLogic
  L1_1 = L1_1()
  if L1_1 then
  else
    L2_1 = A0_1
    L1_1 = A0_1.PreloadComponent
    L3_1 = _UPVALUE1_.TopLeftIconText
    L4_1 = _UPVALUE2_.UIName2ID
    L4_1 = L4_1.IVTextIconComponent
    L5_1 = _UPVALUE3_.TopLeft
    L6_1 = _UPVALUE4_.Order1
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  end
end

-- Original source =?, lines 212-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnObjectPoolFreed]
IVWarehouseTemplate.OnObjectPoolFreed = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1
  L1_1 = A0_1.ShowOrHideCommonHoverBg
  L3_1 = false
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1._CancelBulletCoolDownTimer
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = CheckRunWarehouseLogic
  L1_1 = L1_1()
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.GetComponent
    L3_1 = _UPVALUE1_.UseAnim
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.HideUsingTips
      L2_1(L3_1)
    end
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = _UPVALUE1_.SearchAnim
    L5_1 = false
    L6_1 = true
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = _UPVALUE2_.ItemBase
    L2_1 = L2_1.EViewSearchState
    L2_1 = L2_1.None
    A0_1._viewSearchState = L2_1
  end
  L1_1 = A0_1.bUsedByEquipmentRental
  if L1_1 then
    L1_1 = _UPVALUE3_.OnClicked
    A0_1.OnClicked = L1_1
    L1_1 = _UPVALUE3_.OnImmediateClicked
    A0_1.OnImmediateClicked = L1_1
    L1_1 = _UPVALUE2_.IsHD
    L1_1 = L1_1()
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.SetCppValue
      L3_1 = "bHandleClickR"
      L4_1 = true
      L1_1(L2_1, L3_1, L4_1)
    end
    A0_1._fPostRefreshFunc = nil
    A0_1.bUsedByEquipmentRental = nil
  end
  L2_1 = A0_1
  L1_1 = A0_1.GetItemIconComponent
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.SetParentSlot
    L4_1 = nil
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 256-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnOpen]
IVWarehouseTemplate.OnOpen = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1._bBindCommonItemClickEvent
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.AddLuaEvent
    L3_1 = Events
    L3_1 = L3_1.evtItemSetSelected
    L4_1 = A0_1.SetSelected
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L2_1 = A0_1
    L1_1 = A0_1.AddLuaEvent
    L3_1 = Events
    L3_1 = L3_1.evtInGameItemSelected
    L4_1 = A0_1.SetSelected
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Events
  L3_1 = L3_1.evtPostItemMultiSelected
  L4_1 = A0_1._OnSetMultiSelected
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Events
  L3_1 = L3_1.evtItemOperaModeChanged
  L4_1 = A0_1._OnItemOperaModeChanged
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.InventoryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtItemMarkStatusChanged
  L4_1 = A0_1._OnItemMarkStatusChanged
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Events
  L3_1 = L3_1.evtNotifyItemHighlight
  L4_1 = A0_1._OnNotifyItemHighlight
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Inventory
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtShowEquipCompareIcon
  L4_1 = A0_1._ShowCompareIcon
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.ItemDetail
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtItemDetailPanelClosed
  L4_1 = A0_1._HideCompareIcon
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Looting
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtPlayerItemMarkingInfoArrayChange
  L4_1 = A0_1._OnPlayerItemMarkingInfoArrayChange
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Looting
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtMarkSelectionModeChange
  L4_1 = A0_1._OnMarkSelectionModeChange
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.CommonWidget
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtGlobalItemDrop
  L4_1 = A0_1.OnDragEnd
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.CommonWidget
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtGlobalItemDragCancelled
  L4_1 = A0_1.OnDragEnd
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.CollectionRoom
  L3_1 = L3_1.Config
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnClickedDIYGrid
  L4_1 = A0_1.CheckItemCanBePutInDIYCabinet
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE2_.Events
  L3_1 = L3_1.evtDisableSellModeMouseMove
  L4_1 = A0_1.OnDisableSellModeMouseMove
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L2_1 = A0_1
    L1_1 = A0_1.Event
    L3_1 = "OnMouseEnterEvent"
    L4_1 = A0_1._OnMouseEnterEvent
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L2_1 = A0_1
    L1_1 = A0_1.Event
    L3_1 = "OnMouseLeaveEvent"
    L4_1 = A0_1._OnMouseLeaveEvent
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.Event
    L3_1 = "OnFocusReceivedEvent"
    L4_1 = A0_1._OnFocusReceived
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L2_1 = A0_1
    L1_1 = A0_1.Event
    L3_1 = "OnFocusLostEvent"
    L4_1 = A0_1._OnFocusLost
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L2_1 = A0_1
    L1_1 = A0_1.AddLuaEvent
    L3_1 = Events
    L3_1 = L3_1.evtGlobalHoverItemViewUseAnim
    L4_1 = A0_1._OnGlobalHoverItemViewUseAnim
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L2_1 = A0_1
    L1_1 = A0_1.AddLuaEvent
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Looting
    L3_1 = L3_1.Config
    L3_1 = L3_1.Events
    L3_1 = L3_1.evtAutoLootStateChange
    L4_1 = A0_1._OnAutoLootStateChange
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 297-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnClose]
IVWarehouseTemplate.OnClose = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.RemoveAllLuaEvent
  L1_1(L2_1)
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = A0_1._keyRegister
    if L1_1 then
      L1_1 = A0_1._keyRegister
      L2_1 = L1_1
      L1_1 = L1_1.RemoveAllListeners
      L1_1(L2_1)
      A0_1._keyRegister = nil
    end
  end
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.ClearAllSubUI
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1._CancelBulletCoolDownTimer
  L3_1 = true
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.ClearGlobalRegisterComponents
  L1_1(L2_1)
end

-- Original source =?, lines 310-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnShowBegin]
IVWarehouseTemplate.OnShowBegin = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = CheckRunWarehouseLogic
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = A0_1.item
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.CheckSearchState
      L3_1 = nil
      L4_1 = true
      L1_1(L2_1, L3_1, L4_1)
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1.EnableComponent
  L3_1 = _UPVALUE1_.TipMask
  L4_1 = false
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 318-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnShow]
IVWarehouseTemplate.OnShow = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Events
  L3_1 = L3_1.evtHighLightItem
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = A0_1.bHandleClickR
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.SetCursor
      L3_1 = _UPVALUE2_.Menu
      L1_1(L2_1, L3_1)
    else
      L2_1 = A0_1
      L1_1 = A0_1.SetCursor
      L3_1 = _UPVALUE2_.Hand
      L1_1(L2_1, L3_1)
    end
    L2_1 = A0_1
    L1_1 = A0_1._CheckMouseCursor
    L1_1(L2_1)
    A0_1._bOnFocused = false
  end
  L1_1 = A0_1._bListeningItemMoveEvt
  if not L1_1 then
    L1_1 = A0_1.item
    if L1_1 then
      L1_1 = A0_1.item
      L2_1 = L1_1
      L1_1 = L1_1.IsBullet
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = A0_1.item
        L2_1 = L1_1
        L1_1 = L1_1.IsEquipped
        L1_1 = L1_1(L2_1)
        if not L1_1 then
          A0_1._bListeningItemMoveEvt = true
          L2_1 = A0_1
          L1_1 = A0_1.RefreshComponent
          L3_1 = _UPVALUE3_.BottomLeftIconText2
          L1_1(L2_1, L3_1)
          L2_1 = A0_1
          L1_1 = A0_1.AddLuaEvent
          L3_1 = _UPVALUE1_.Server
          L3_1 = L3_1.InventoryServer
          L3_1 = L3_1.Events
          L3_1 = L3_1.evtItemMove
          L4_1 = A0_1._OnItemMoved
          L5_1 = A0_1
          L1_1(L2_1, L3_1, L4_1, L5_1)
          L2_1 = A0_1
          L1_1 = A0_1.AddLuaEvent
          L3_1 = _UPVALUE1_.Server
          L3_1 = L3_1.LootingServer
          L3_1 = L3_1.Events
          L3_1 = L3_1.evtLootingItemMove
          L4_1 = A0_1._OnItemMoved
          L5_1 = A0_1
          L1_1(L2_1, L3_1, L4_1, L5_1)
        end
      end
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.LitePackage
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtDownloadManagerNtfModuleDownloadResult
  L4_1 = A0_1.OnPakDownloadResult
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 343-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnHide]
IVWarehouseTemplate.OnHide = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._bListeningItemMoveEvt
  if L1_1 then
    A0_1._bListeningItemMoveEvt = false
    L2_1 = A0_1
    L1_1 = A0_1.RemoveLuaEvent
    L3_1 = Server
    L3_1 = L3_1.InventoryServer
    L3_1 = L3_1.Events
    L3_1 = L3_1.evtItemMove
    L1_1(L2_1, L3_1)
    L2_1 = A0_1
    L1_1 = A0_1.RemoveLuaEvent
    L3_1 = Server
    L3_1 = L3_1.LootingServer
    L3_1 = L3_1.Events
    L3_1 = L3_1.evtLootingItemMove
    L1_1(L2_1, L3_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1.ClearGlobalRegisterComponents
  L1_1(L2_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    A0_1._bOnFocused = false
  end
end

-- Original source =?, lines 359-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:FindOrAdd]
IVWarehouseTemplate.FindOrAdd = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L7_1 = A0_1
  L6_1 = A0_1.GetComponent
  L8_1 = A1_1
  L6_1 = L6_1(L7_1, L8_1)
  if not L6_1 and A5_1 then
    L7_1 = bUseIVCompPool
    if L7_1 then
      L7_1 = _UPVALUE1_.Module
      L7_1 = L7_1.CommonWidget
      L8_1 = L7_1
      L7_1 = L7_1.ObtainIVComp
      L9_1 = A2_1
      L7_1 = L7_1(L8_1, L9_1)
      L6_1 = L7_1
      L7_1 = A0_1.itemviewPanel
      L8_1 = L7_1
      L7_1 = L7_1.AddChild
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
      if L6_1 then
        L8_1 = A0_1
        L7_1 = A0_1.AddComponentAtPosition2
        L9_1 = A1_1
        L10_1 = L6_1
        L11_1 = A3_1
        L12_1 = A4_1
        L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
        L8_1 = L6_1
        L7_1 = L6_1.SetComponentPos
        L9_1 = A3_1
        L7_1(L8_1, L9_1)
        L7_1 = A0_1.item
        if L7_1 then
          L8_1 = L6_1
          L7_1 = L6_1.BindItem
          L9_1 = A0_1.item
          L7_1(L8_1, L9_1)
        end
      else
        L7_1 = _UPVALUE2_
        L8_1 = "[IVWarehouseTemplate]: uiIns is nil, please check"
        L7_1(L8_1)
      end
  end
  else
    L7_1 = _UPVALUE3_.FindOrAdd
    L8_1 = A0_1
    L9_1 = A1_1
    L10_1 = A2_1
    L11_1 = A3_1
    L12_1 = A4_1
    L13_1 = A5_1
    L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    L6_1 = L7_1
  end
  return L6_1
end

-- Original source =?, lines 381-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:EnableComponent]
IVWarehouseTemplate.EnableComponent = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = setdefault
  L5_1 = A3_1
  L6_1 = false
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  L5_1 = A0_1
  L4_1 = A0_1.GetComponent
  L6_1 = A1_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = isinvalid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    return L4_1
  end
  if not A2_1 and A3_1 then
    L5_1 = _UPVALUE1_.bUseIVCompPool
    if L5_1 then
      L6_1 = L4_1
      L5_1 = L4_1.EnableComponent
      L7_1 = A2_1
      L5_1(L6_1, L7_1)
      L5_1 = A0_1.itemviewPanel
      L6_1 = L5_1
      L5_1 = L5_1.RemoveChild
      L7_1 = L4_1
      L5_1(L6_1, L7_1)
      L5_1 = Module
      L5_1 = L5_1.CommonWidget
      L6_1 = L5_1
      L5_1 = L5_1.FreeIVComp
      L7_1 = L4_1
      L8_1 = L4_1.UINavID
      L5_1(L6_1, L7_1, L8_1)
      L5_1 = A0_1._itemComponents
      L5_1[A1_1] = nil
  end
  else
    L5_1 = _UPVALUE2_.EnableComponent
    L6_1 = A0_1
    L7_1 = A1_1
    L8_1 = A2_1
    L9_1 = A3_1
    L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
    L4_1 = L5_1
  end
  return L4_1
end

-- Original source =?, lines 399-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:GetTipsAnchor]
IVWarehouseTemplate.GetTipsAnchor = function(A0_1)
  local L1_1
  L1_1 = A0_1._wtDFTipsAnchor
  return L1_1
end

-- Original source =?, lines 404-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnInitExtraData]
IVWarehouseTemplate.OnInitExtraData = function(A0_1, A1_1)
  local L2_1
  if not A1_1 then
    return
  end
  L2_1 = A1_1.bBindCommonItemClickEvent
  if L2_1 ~= nil then
    L2_1 = A1_1.bBindCommonItemClickEvent
    A0_1._bBindCommonItemClickEvent = L2_1
  end
end

-- Original source =?, lines 414-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnDoubleClickLogic]
IVWarehouseTemplate.OnDoubleClickLogic = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.IsInMultiSelectedMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L2_1 = L1_1
    L1_1 = L1_1.NeedSearchByLocalPlayer
    L1_1 = L1_1(L2_1)
    if L1_1 then
      return
    end
  end
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.IsAuctionMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.Events
    L1_1 = L1_1.evtItemClickedByAuction
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L3_1 = A0_1
    L1_1(L2_1, L3_1)
    return
  end
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
    if L1_1 then
      L1_1 = A0_1.item
      L1_1 = L1_1.InSlot
      L2_1 = L1_1.SlotType
      L3_1 = _UPVALUE2_.CheckRunWarehouseLogic
      L3_1 = L3_1()
      if L3_1 then
        L3_1 = Module
        L3_1 = L3_1.Inventory
        L3_1 = L3_1.Config
        L3_1 = L3_1.SlotsNotAllowOperate
        if L3_1 then
          goto lbl_53
        end
      end
      L3_1 = Module
      L3_1 = L3_1.Looting
      L3_1 = L3_1.Config
      L3_1 = L3_1.SlotsNotAllowOperate
      ::lbl_53::
      L4_1 = L3_1[L2_1]
      if L4_1 then
        L4_1 = _UPVALUE3_
        L5_1 = "IVWarehouseTemplate:_OnDoubleClickLogic blocked"
        L6_1 = A0_1.item
        L6_1 = L6_1.id
        L7_1 = L2_1
        L4_1(L5_1, L6_1, L7_1)
        return
      end
      L4_1 = _UPVALUE2_.CheckRunWarehouseLogic
      L4_1 = L4_1()
      if not L4_1 then
        L5_1 = L1_1
        L4_1 = L1_1.HasItem
        L6_1 = A0_1.item
        L4_1 = L4_1(L5_1, L6_1)
        if not L4_1 then
          L4_1 = _UPVALUE3_
          L5_1 = "IVWarehouseTemplate:_OnDoubleClickLogic blocked"
          L6_1 = A0_1.item
          L6_1 = L6_1.name
          L7_1 = A0_1.item
          L7_1 = L7_1.gid
          L4_1(L5_1, L6_1, L7_1)
          return
        end
      end
    end
  end
  L1_1 = ItemMoveCmd
  L1_1 = L1_1.RecordMoveOperation
  L2_1 = ItemMoveCmd
  L2_1 = L2_1.EFromOperation
  L2_1 = L2_1.ItemViewDoubleClick
  L1_1(L2_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE4_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = A0_1.item
      L1_1 = L1_1.InSlot
      if L1_1 then
        L1_1 = Module
        L1_1 = L1_1.Inventory
        L2_1 = L1_1
        L1_1 = L1_1.GetNavNextTarget
        L3_1 = A0_1.item
        L1_1 = L1_1(L2_1, L3_1)
        _UPVALUE5_.nextTargetItem = L1_1
        _UPVALUE5_.bIsQuickCarry = true
      end
    end
  end
  L1_1 = Facade
  L1_1 = L1_1.ClockManager
  L2_1 = L1_1
  L1_1 = L1_1.GetLocalTimestamp
  L1_1 = L1_1(L2_1)
  L2_1 = Module
  L2_1 = L2_1.CommonWidget
  L3_1 = L2_1
  L2_1 = L2_1.SetLastItemDoubleClickTimestamp
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Events
  L2_1 = L2_1.evtItemDoubleClicked
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A0_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 464-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:IsNotAllowOperateInCollectionRoom]
IVWarehouseTemplate.IsNotAllowOperateInCollectionRoom = function(A0_1)
  local L1_1, L2_1
  L1_1 = CheckRunCollectionRoomLootingLogic
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1.item
    if L1_1 then
      L1_1 = A0_1.item
      L1_1 = L1_1.InSlot
      if L1_1 then
        L1_1 = A0_1.item
        L1_1 = L1_1.InSlot
        L1_1 = L1_1.SlotType
        L2_1 = _UPVALUE1_.SlotsAllowOperateInCollectionRoom
        L2_1 = L2_1[L1_1]
        if not L2_1 then
          L2_1 = true
          return L2_1
        end
      end
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 477-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:IsNotAllowOperateInKeyManagement]
IVWarehouseTemplate.IsNotAllowOperateInKeyManagement = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetLayerControllerByType
  L3_1 = EUILayer
  L3_1 = L3_1.Pop
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.TryGetLastPopUI
    L2_1 = L2_1(L3_1)
  end
  if L2_1 then
    L3_1 = L2_1._cname
    if L3_1 == "KeyChainManagerMain" then
      L3_1 = true
      return L3_1
    end
  end
end

-- Original source =?, lines 486-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnClicked]
IVWarehouseTemplate.OnClicked = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.Inventory
  L2_1 = L1_1
  L1_1 = L1_1.GetMultiState
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.Inventory
    L2_1 = L1_1
    L1_1 = L1_1.SetMultiState
    L3_1 = false
    L1_1(L2_1, L3_1)
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1._OnClickLogic
  L1_1(L2_1)
end

-- Original source =?, lines 495-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:MultiDragging]
IVWarehouseTemplate.MultiDragging = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1._OnClickLogic
  L2_1(L3_1)
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = Module
    L2_1 = L2_1.Inventory
    L3_1 = L2_1
    L2_1 = L2_1.SetMultiState
    L4_1 = true
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 722-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnClickedR]
IVWarehouseTemplate.OnClickedR = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = A0_1
  L3_1 = A0_1.IsNotAllowOperateInCollectionRoom
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L4_1 = A0_1
  L3_1 = A0_1.IsNotAllowOperateInKeyManagement
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L3_1 = Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.IsInOBMode
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L3_1 = A0_1.item
  if not L3_1 then
    return
  end
  L4_1 = A0_1
  L3_1 = A0_1.IsNotCompletedSearched
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.CheckItemHaveTeammateBindCondition
  L4_1 = A0_1.item
  L3_1, L4_1 = L3_1(L4_1)
  L5_1 = Module
  L5_1 = L5_1.CommonWidget
  L6_1 = L5_1
  L5_1 = L5_1.IsInMultiSelectedMode
  L5_1 = L5_1(L6_1)
  if L5_1 then
  else
    L5_1 = Module
    L5_1 = L5_1.CommonWidget
    L6_1 = L5_1
    L5_1 = L5_1.IsAuctionMode
    L5_1 = L5_1(L6_1)
    if L5_1 then
    elseif L3_1 then
      L5_1 = _UPVALUE1_.ETeammateBindConditionType
      L5_1 = L5_1.SelfTeammateBind
      if L4_1 == L5_1 then
        L5_1 = Module
        L5_1 = L5_1.CommonTips
        L6_1 = L5_1
        L5_1 = L5_1.ShowSimpleTip
        L7_1 = Module
        L7_1 = L7_1.CommonWidget
        L7_1 = L7_1.Config
        L7_1 = L7_1.Loc
        L7_1 = L7_1.TeammateBindingItemTip
        L5_1(L6_1, L7_1)
      else
        L5_1 = _UPVALUE1_.ETeammateBindConditionType
        L5_1 = L5_1.HaveTeammateBind
        if L4_1 == L5_1 then
          L5_1 = Module
          L5_1 = L5_1.CommonTips
          L6_1 = L5_1
          L5_1 = L5_1.ShowSimpleTip
          L7_1 = Module
          L7_1 = L7_1.CommonWidget
          L7_1 = L7_1.Config
          L7_1 = L7_1.Loc
          L7_1 = L7_1.TeammateBindingContainerExistsTip
          L5_1(L6_1, L7_1)
        else
          L5_1 = _UPVALUE1_.ETeammateBindConditionType
          L5_1 = L5_1.HaveTeammateBindAdapter
          if L4_1 == L5_1 then
            L5_1 = Module
            L5_1 = L5_1.CommonTips
            L6_1 = L5_1
            L5_1 = L5_1.ShowSimpleTip
            L7_1 = Module
            L7_1 = L7_1.CommonWidget
            L7_1 = L7_1.Config
            L7_1 = L7_1.Loc
            L7_1 = L7_1.TeammateBindingWeaponExistsTip
            L5_1(L6_1, L7_1)
          end
        end
      end
    else
      L5_1 = A0_1.item
      L6_1 = L5_1
      L5_1 = L5_1.IsInUsing
      L5_1 = L5_1(L6_1)
      if L5_1 then
        L5_1 = Module
        L5_1 = L5_1.CommonTips
        L6_1 = L5_1
        L5_1 = L5_1.ShowSimpleTip
        L7_1 = Module
        L7_1 = L7_1.Looting
        L7_1 = L7_1.Config
        L7_1 = L7_1.Loc
        L7_1 = L7_1.LootingFail_ItemBeingUsed
        L5_1(L6_1, L7_1)
      else
        L6_1 = A2_1
        L5_1 = A2_1.GetScreenSpacePosition
        L5_1 = L5_1(L6_1)
        L6_1 = _UPVALUE2_.Events
        L6_1 = L6_1.evtItemClickedRight
        L7_1 = L6_1
        L6_1 = L6_1.Invoke
        L8_1 = A0_1
        L9_1 = L5_1
        L6_1(L7_1, L8_1, L9_1)
      end
    end
  end
end

-- Original source =?, lines 758-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnClickedMid]
IVWarehouseTemplate.OnClickedMid = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = bIsInCollectionRoom
  if not L3_1 then
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.IsInOBMode
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L4_1 = A0_1
  L3_1 = A0_1.IsNotAllowOperateInCollectionRoom
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L4_1 = A0_1
  L3_1 = A0_1.IsNotCompletedSearched
  L3_1 = L3_1(L4_1)
  if L3_1 then
    return
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.Looting
  L4_1 = L3_1
  L3_1 = L3_1.CheckItemMarkable
  L5_1 = A0_1.item
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.Looting
    L4_1 = L3_1
    L3_1 = L3_1.ToggleItemMarkedByLooting
    L5_1 = A0_1.item
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE1_.IsHD
  L3_1 = L3_1()
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1._IsUsingGamepad
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.CommonWidget
      L5_1 = L4_1
      L4_1 = L4_1.IsInSwapingItem
      L4_1 = L4_1(L5_1)
      if L4_1 == false then
        L5_1 = A0_1
        L4_1 = A0_1._OnDoubleClickLogic
        L4_1(L5_1)
        L4_1 = _UPVALUE1_.Module
        L4_1 = L4_1.CommonWidget
        L5_1 = L4_1
        L4_1 = L4_1.BeginToFocusItemView
        L6_1 = A0_1.item
        L4_1(L5_1, L6_1)
      end
    end
  end
end

-- Original source =?, lines 784-830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnImmediateClicked]
IVWarehouseTemplate.OnImmediateClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1
  L1_1 = A0_1.IsNotAllowOperateInCollectionRoom
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = false
    return L1_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.IsNotCompletedSearched
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = CheckIsLootingOrDepositoryOrSettlement
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = true
    return L1_1
  end
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "IVWarehouseTemplate:OnImmediateClicked"
    L3_1 = A0_1.item
    L3_1 = L3_1.name
    L4_1 = A0_1.item
    L4_1 = L4_1.gid
    L1_1(L2_1, L3_1, L4_1)
  end
  L1_1 = true
  L2_1 = _UPVALUE2_.IsHD
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE3_.Events
    L2_1 = L2_1.evtIVImmediateClicked
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L4_1 = A0_1
    L2_1 = L2_1(L3_1, L4_1)
    L1_1 = L2_1
    if not L1_1 then
      L3_1 = A0_1
      L2_1 = A0_1._SetSelected
      L4_1 = false
      L2_1(L3_1, L4_1)
    end
  end
  if L1_1 then
    L2_1 = CheckRunSingleClickMoveItemLogic
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = GetCurrentSingleClickMoveItem
      L2_1 = L2_1()
      if L2_1 then
        L3_1 = A0_1.item
        L3_1 = L3_1.InSlot
        if L3_1 then
          L3_1 = _UPVALUE2_.Facade
          L3_1 = L3_1.UIManager
          L4_1 = L3_1
          L3_1 = L3_1.GetCurrentStackUIId
          L3_1 = L3_1(L4_1)
          L4_1 = _UPVALUE2_.UIName2ID
          L4_1 = L4_1.WarehouseMain
          if L3_1 == L4_1 then
            L3_1 = A0_1.item
            L3_1 = L3_1.InSlot
            L3_1 = L3_1.SlotType
            L4_1 = _UPVALUE2_.ESlotType
            L4_1 = L4_1.SafeBox
            if L3_1 ~= L4_1 then
              L4_1 = _UPVALUE2_.ESlotType
              L4_1 = L4_1.MeleeWeapon
              if L3_1 ~= L4_1 then
                goto lbl_94
              end
            end
            L4_1 = _UPVALUE2_.Module
            L4_1 = L4_1.CommonWidget
            L5_1 = L4_1
            L4_1 = L4_1.SetSingleClickItem
            L6_1 = L2_1
            L4_1(L5_1, L6_1)
            L5_1 = A0_1
            L4_1 = A0_1._TriggerSingleClickMove
            L4_1 = L4_1(L5_1)
            if not L4_1 then
              L4_1 = _UPVALUE2_.Module
              L4_1 = L4_1.CommonWidget
              L5_1 = L4_1
              L4_1 = L4_1.SetSingleClickItem
              L6_1 = L2_1
              L4_1(L5_1, L6_1)
            end
            L4_1 = false
            return L4_1
          end
        end
      end
      ::lbl_94::
      if L2_1 then
        L3_1 = _UPVALUE2_.Module
        L3_1 = L3_1.CommonWidget
        L4_1 = L3_1
        L3_1 = L3_1.SetSingleClickItem
        L5_1 = L2_1
        L3_1(L4_1, L5_1)
      else
        L3_1 = _UPVALUE2_.Module
        L3_1 = L3_1.CommonWidget
        L4_1 = L3_1
        L3_1 = L3_1.SetSingleClickItem
        L5_1 = A0_1.item
        L3_1(L4_1, L5_1)
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 832-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnMouseEnterEvent]
IVWarehouseTemplate.OnMouseEnterEvent = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.ShowOrHideCommonHoverBg
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.item
  if not L1_1 then
    return
  end
  L1_1 = CheckRunWarehouseLogic
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
    if L1_1 then
      L1_1 = _UPVALUE1_.Server
      L1_1 = L1_1.ArmedForceServer
      L2_1 = L1_1
      L1_1 = L1_1.CheckIsRentalStatus
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = _UPVALUE1_.Server
        L1_1 = L1_1.ArmedForceServer
        L2_1 = L1_1
        L1_1 = L1_1.IsRentalReferenceSlot
        L3_1 = A0_1.item
        L3_1 = L3_1.InSlot
        L3_1 = L3_1.SlotType
        L1_1 = L1_1(L2_1, L3_1)
        if L1_1 then
          return
        end
      end
    end
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.CommonWidget
  L1_1 = L1_1.Field
  L2_1 = A0_1.item
  L1_1.curHoverItem = L2_1
  L1_1 = _UPVALUE2_.Events
  L1_1 = L1_1.evtIVMouseEnter
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 846-850.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnMouseLeaveEvent]
IVWarehouseTemplate.OnMouseLeaveEvent = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.ShowOrHideCommonHoverBg
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L1_1 = L1_1.Field
  L1_1.curHoverItem = nil
  L1_1 = _UPVALUE1_.Events
  L1_1 = L1_1.evtIVMouseLeave
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 868-870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:ShowTip]
IVWarehouseTemplate.ShowTip = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Events
  L1_1 = L1_1.evtIVShowHoverTips
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 872-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:HideTip]
IVWarehouseTemplate.HideTip = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Events
  L1_1 = L1_1.evtIVHideHoverTips
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 876-901.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnDoubleClicked]
IVWarehouseTemplate.OnDoubleClicked__L876_901 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1
  L1_1 = A0_1.IsNotAllowOperateInCollectionRoom
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.IsInOBMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "IVWarehouseTemplate:OnDoubleClicked"
    L3_1 = A0_1.item
    L3_1 = L3_1.name
    L4_1 = A0_1.item
    L4_1 = L4_1.gid
    L1_1(L2_1, L3_1, L4_1)
  end
  A0_1.isDoubleClicked = true
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.PopSingleClickItem
  L1_1(L2_1)
  L1_1 = TimeUtil
  L1_1 = L1_1.GetCurrentTimeMillis
  L1_1 = L1_1()
  L2_1 = A0_1._lastEffectiveDoubleClickTime
  if 0 < L2_1 then
    L2_1 = A0_1._lastEffectiveDoubleClickTime
    L2_1 = L1_1 - L2_1
    if L2_1 < 0.3 then
      L3_1 = _UPVALUE2_
      L4_1 = "IVWarehouseTemplate:OnDoubleClicked blocked because last diffTime ="
      L5_1 = L2_1
      L3_1(L4_1, L5_1)
      return
    end
  end
  A0_1._lastEffectiveDoubleClickTime = L1_1
  L2_1 = Module
  L2_1 = L2_1.ItemDetail
  L3_1 = L2_1
  L2_1 = L2_1.PopCloseInfo
  L2_1(L3_1)
  L2_1 = LogAnalysisTool
  L2_1 = L2_1.DoSendItemOperateReport
  L3_1 = ItemOperateActionMethod
  L3_1 = L3_1.ItemOperateActionMethod_DoubleClick
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1._OnDoubleClickLogic
  L2_1(L3_1)
end

-- Original source =?, lines 904-1022.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnDragDetected]
IVWarehouseTemplate.OnDragDetected = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L5_1 = A0_1
  L4_1 = A0_1.IsNotAllowOperateInCollectionRoom
  L4_1 = L4_1(L5_1)
  if L4_1 then
    return
  end
  L4_1 = Module
  L4_1 = L4_1.CommonWidget
  L5_1 = L4_1
  L4_1 = L4_1.IsInMultiSelectedMode
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = _UPVALUE1_.Events
    L4_1 = L4_1.evtSellModeMouseMoveStart
    L5_1 = L4_1
    L4_1 = L4_1.Invoke
    L6_1 = true
    L7_1 = A0_1
    L4_1(L5_1, L6_1, L7_1)
    return
  end
  L5_1 = A0_1
  L4_1 = A0_1.IsNotCompletedSearched
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = _UPVALUE2_.IsGamepad
    L4_1 = L4_1()
    if L4_1 then
      L4_1 = _UPVALUE3_.ExitSwapItemMode
      L4_1()
    end
    return
  end
  L4_1 = Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.IsInOBMode
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = _UPVALUE2_.IsGamepad
    L4_1 = L4_1()
    if L4_1 then
      L4_1 = _UPVALUE3_.ExitSwapItemMode
      L4_1()
    end
    return
  end
  L4_1 = Module
  L4_1 = L4_1.CommonWidget
  L5_1 = L4_1
  L4_1 = L4_1.PopSingleClickItem
  L4_1(L5_1)
  L4_1 = A0_1.item
  if not L4_1 then
    L4_1 = _UPVALUE2_.IsGamepad
    L4_1 = L4_1()
    if L4_1 then
      L4_1 = _UPVALUE3_.ExitSwapItemMode
      L4_1()
    end
    return
  end
  L4_1 = A0_1.item
  if L4_1 then
    L4_1 = A0_1.item
    L4_1 = L4_1.InSlot
    if L4_1 then
      L4_1 = A0_1.item
      L4_1 = L4_1.InSlot
      L4_1 = L4_1.SlotType
      if L4_1 then
        L4_1 = IsHD
        L4_1 = L4_1()
        if not L4_1 then
          L4_1 = _UPVALUE4_.CheckRunWarehouseLogic
          L4_1 = L4_1()
          if L4_1 then
            L4_1 = Module
            L4_1 = L4_1.Inventory
            L4_1 = L4_1.Config
            L4_1 = L4_1.SlotsNotAllowDragForMobile
            L5_1 = A0_1.item
            L5_1 = L5_1.InSlot
            L5_1 = L5_1.SlotType
            L5_1 = L4_1[L5_1]
            if L5_1 then
              return
            end
          end
        end
      end
    end
  end
  L4_1 = LogAnalysisTool
  L4_1 = L4_1.DoSendItemOperateReport
  L5_1 = ItemOperateActionMethod
  L5_1 = L5_1.ItemOperateActionMethod_Drag
  L4_1(L5_1)
  L5_1 = A0_1
  L4_1 = A0_1.SetNormalState
  L6_1 = true
  L4_1(L5_1, L6_1)
  L4_1 = Module
  L4_1 = L4_1.CommonWidget
  L5_1 = L4_1
  L4_1 = L4_1.CheckItemMultiSelected
  L6_1 = A0_1.item
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = Module
  L5_1 = L5_1.CommonWidget
  L6_1 = L5_1
  L5_1 = L5_1.IsInMultiSelectedMode
  L5_1 = L5_1(L6_1)
  if L5_1 and not L4_1 then
    L5_1 = nil
    return L5_1
  end
  L5_1 = _UPVALUE4_.CheckRunWarehouseLogic
  L5_1 = L5_1()
  if not L5_1 then
    L5_1 = A0_1.item
    L6_1 = L5_1
    L5_1 = L5_1.GetFeature
    L7_1 = EFeatureType
    L7_1 = L7_1.Key
    L5_1 = L5_1(L6_1, L7_1)
    if L5_1 then
      L5_1 = A0_1.item
      L5_1 = L5_1.InSlot
      if L5_1 then
        L5_1 = A0_1.item
        L5_1 = L5_1.InSlot
        L5_1 = L5_1.SlotType
        L6_1 = ESlotType
        L6_1 = L6_1.KeyChainContainer
        if L5_1 == L6_1 then
          L5_1 = Module
          L5_1 = L5_1.CommonTips
          L6_1 = L5_1
          L5_1 = L5_1.ShowSimpleTip
          L7_1 = Module
          L7_1 = L7_1.Looting
          L7_1 = L7_1.Config
          L7_1 = L7_1.Loc
          L7_1 = L7_1.KeyChainNotAllowedToMoveOutTip
          L5_1(L6_1, L7_1)
          L5_1 = _UPVALUE2_.IsGamepad
          L5_1 = L5_1()
          if L5_1 then
            L5_1 = _UPVALUE3_.ExitSwapItemMode
            L5_1()
          end
          L5_1 = nil
          return L5_1
        end
      end
    end
  end
  L5_1 = Module
  L5_1 = L5_1.CommonWidget
  L6_1 = L5_1
  L5_1 = L5_1.GetOrCreateDragItemView
  L5_1 = L5_1(L6_1)
  A0_1._bDraging = true
  L7_1 = A0_1
  L6_1 = A0_1.GetCachedGeometry
  L6_1 = L6_1(L7_1)
  L8_1 = L6_1
  L7_1 = L6_1.GetLocalSize
  L7_1 = L7_1(L8_1)
  L8_1 = Module
  L8_1 = L8_1.CommonWidget
  L9_1 = L8_1
  L8_1 = L8_1.IsInMultiSelectedMode
  L8_1 = L8_1(L9_1)
  if L8_1 then
    L9_1 = L5_1
    L8_1 = L5_1.SetMultipleItems
    L10_1 = Module
    L10_1 = L10_1.CommonWidget
    L11_1 = L10_1
    L10_1 = L10_1.GetSelectedItems
    L10_1 = L10_1(L11_1)
    L10_1 = #L10_1
    L11_1 = L7_1.X
    L12_1 = L7_1.Y
    L8_1(L9_1, L10_1, L11_1, L12_1)
  else
    L9_1 = L5_1
    L8_1 = L5_1.SetItem
    L10_1 = A0_1.item
    L11_1 = L7_1.X
    L12_1 = L7_1.Y
    L13_1 = A3_1
    L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
  end
  A3_1.WidgetReference = A0_1
  A3_1.DefaultDragVisual = L5_1
  L8_1 = _UPVALUE5_
  L9_1 = "TestNTBug-DragItemgid:"
  L10_1 = A0_1.item
  L10_1 = L10_1.gid
  L11_1 = " self:"
  L9_1 = L9_1 .. L10_1 .. L11_1
  L10_1 = A0_1
  L8_1(L9_1, L10_1)
  L9_1 = A0_1
  L8_1 = A0_1.GetComponent
  L10_1 = _UPVALUE6_.ItemIcon
  L8_1 = L8_1(L9_1, L10_1)
  L10_1 = L8_1
  L9_1 = L8_1.SetRenderOpacity
  L11_1 = _UPVALUE7_.DRAG_ITEM_RENDER_OPACITY
  L9_1(L10_1, L11_1)
  L9_1 = {}
  _UPVALUE8_ = L9_1
  L9_1 = pairs
  L10_1 = A0_1._itemComponents
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = _UPVALUE6_.ItemIcon
    if L12_1 ~= L14_1 then
      L15_1 = L13_1
      L14_1 = L13_1.GetVisibility
      L14_1 = L14_1(L15_1)
      L15_1 = ESlateVisibility
      L15_1 = L15_1.Collapsed
      L14_1 = L14_1 ~= L15_1
      _UPVALUE8_[L12_1] = L14_1
      L15_1 = L13_1
      L14_1 = L13_1.EnableComponent
      L16_1 = false
      L14_1(L15_1, L16_1)
    end
  end
  L9_1 = IsHD
  L9_1 = L9_1()
  if L9_1 then
    L9_1 = _UPVALUE2_.IsGamepad
    L9_1 = L9_1()
    if L9_1 then
      L9_1 = _UPVALUE3_.SetCurrentDragItem
      L10_1 = A0_1.item
      L9_1(L10_1)
      L9_1 = _UPVALUE5_
      L10_1 = "---InventoryNavManager:Set Start Item as: "
      L11_1 = A0_1.item
      L11_1 = L11_1.name
      L12_1 = "---"
      L9_1(L10_1, L11_1, L12_1)
      L9_1 = A0_1._RotateItemShortcut
      if L9_1 then
        L10_1 = A0_1
        L9_1 = A0_1.RemoveInputActionBinding
        L11_1 = A0_1._RotateItemShortcut
        L9_1(L10_1, L11_1)
        A0_1._RotateItemShortcut = nil
      end
      L9_1 = A0_1._RotateItemShortcut
      if L9_1 == nil then
        L10_1 = A0_1
        L9_1 = A0_1.AddInputActionBinding
        L11_1 = "RotateItemOnDrag_Gamepad"
        L12_1 = EInputEvent
        L12_1 = L12_1.IE_Pressed
        L13_1 = _UPVALUE3_.RotateDragedItem
        L14_1 = A0_1
        L15_1 = EDisplayInputActionPriority
        L15_1 = L15_1.UI_Stack
        L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
        A0_1._RotateItemShortcut = L9_1
      end
      L9_1 = _UPVALUE3_.MarkDragEndCleanupContext
      L10_1 = A0_1._RotateItemShortcut
      L9_1(L10_1)
      L9_1 = _UPVALUE9_.SetForceHideSelectorRoot
      L10_1 = true
      L9_1(L10_1)
      L9_1 = IsHD
      L9_1 = L9_1()
      if L9_1 then
        L9_1 = _UPVALUE2_.IsGamepad
        L9_1 = L9_1()
        if L9_1 then
          L9_1 = hasdestroy
          L10_1 = A0_1
          L9_1 = L9_1(L10_1)
          if not L9_1 then
            L9_1 = Module
            L9_1 = L9_1.Inventory
            L10_1 = L9_1
            L9_1 = L9_1.SetIsYMode
            L11_1 = true
            L9_1(L10_1, L11_1)
            L10_1 = A0_1
            L9_1 = A0_1.AddBlankNavTarget
            L9_1(L10_1)
            L9_1 = Module
            L9_1 = L9_1.Inventory
            L9_1 = L9_1.Config
            L9_1 = L9_1.Events
            L9_1 = L9_1.evtShouldUseItemOnDraggingSummary
            L10_1 = L9_1
            L9_1 = L9_1.Invoke
            L11_1 = true
            L9_1(L10_1, L11_1)
          end
        end
      end
    end
  end
  L9_1 = _UPVALUE10_.PlayDragAudio
  L10_1 = A0_1.item
  L10_1 = L10_1.id
  L9_1(L10_1)
  return A3_1
end

-- Original source =?, lines 1025-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnDragEnd]
IVWarehouseTemplate.OnDragEnd = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1._bDraging
  if L1_1 then
    A0_1._bDraging = false
    L2_1 = A0_1
    L1_1 = A0_1.GetItemIconComponent
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.SetRenderOpacity
      L4_1 = 1
      L2_1(L3_1, L4_1)
    end
    L2_1 = pairs
    L3_1 = A0_1._itemComponents
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _UPVALUE1_.ItemIcon
      if L5_1 ~= L7_1 then
        L7_1 = _UPVALUE2_[L5_1]
        if L7_1 then
          L8_1 = L6_1
          L7_1 = L6_1.EnableComponent
          L9_1 = true
          L7_1(L8_1, L9_1)
        end
      end
    end
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE3_.ConsumeDragEndCleanup
    L2_1 = operation
    L1_1(L2_1)
  else
    L1_1 = _UPVALUE3_.SetCurrentDragItem
    L2_1 = nil
    L1_1(L2_1)
  end
  A0_1._RotateItemShortcut = nil
end

-- Original source =?, lines 1052-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnLongPressed]
IVWarehouseTemplate.OnLongPressed = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = A0_1.bHandleDrag
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.CommonWidget
    L2_1 = L1_1
    L1_1 = L1_1.IsAuctionMode
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L1_1 = Module
      L1_1 = L1_1.CommonWidget
      L2_1 = L1_1
      L1_1 = L1_1.GetItemOperMode
      L1_1 = L1_1(L2_1)
      L2_1 = EItemOperaMode
      L2_1 = L2_1.SellMode
      if L1_1 ~= L2_1 then
        L2_1 = A0_1
        L1_1 = A0_1.SetCppValue
        L3_1 = "DragMode"
        L4_1 = _UPVALUE1_.Normal
        L1_1(L2_1, L3_1, L4_1)
        L2_1 = A0_1
        L1_1 = A0_1.SetCppValue
        L3_1 = "MaxDragPointSampleNum"
        L4_1 = 0
        L1_1(L2_1, L3_1, L4_1)
        L2_1 = A0_1
        L1_1 = A0_1.SetTriggerDragState
        L1_1(L2_1)
        A0_1.isLongPress = true
        L1_1 = IsHD
        L1_1 = L1_1()
        if L1_1 then
          L1_1 = _UPVALUE2_.IsGamepad
          L1_1 = L1_1()
          if L1_1 then
            L2_1 = A0_1
            L1_1 = A0_1.SetSkipDragStartDistanceCheck
            L3_1 = true
            L1_1(L2_1, L3_1)
        end
        else
          L1_1 = _UPVALUE3_.SetSelected
          L2_1 = A0_1
          L3_1 = nil
          L4_1 = false
          L5_1 = nil
          L6_1 = nil
          L7_1 = true
          L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1074-1092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SimLongPressedIMM]
IVWarehouseTemplate.SimLongPressedIMM = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1.bHandleDrag
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.SetCppValue
    L3_1 = "DragMode"
    L4_1 = _UPVALUE1_.Normal
    L1_1(L2_1, L3_1, L4_1)
    L2_1 = A0_1
    L1_1 = A0_1.SetCppValue
    L3_1 = "MaxDragPointSampleNum"
    L4_1 = 0
    L1_1(L2_1, L3_1, L4_1)
    L2_1 = A0_1
    L1_1 = A0_1.SetTriggerDragState
    L1_1(L2_1)
    A0_1.isLongPress = true
    L1_1 = IsHD
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = _UPVALUE2_.IsGamepad
      L1_1 = L1_1()
      if L1_1 then
        L2_1 = A0_1
        L1_1 = A0_1.SetSkipDragStartDistanceCheck
        L3_1 = true
        L1_1(L2_1, L3_1)
    end
    else
      L1_1 = _UPVALUE3_.SetSelected
      L2_1 = A0_1
      L3_1 = nil
      L4_1 = false
      L5_1 = nil
      L6_1 = nil
      L7_1 = true
      L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
    end
  end
end

-- Original source =?, lines 1098-1102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnNativeOnTouchEnded]
IVWarehouseTemplate.OnNativeOnTouchEnded = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L4_1 = A0_1
  L3_1 = A0_1.SetNormalState
  L5_1 = true
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.MouseUpSetSelected
  L3_1(L4_1)
end

-- Original source =?, lines 1104-1109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnNativeOnTouchStarted]
IVWarehouseTemplate.OnNativeOnTouchStarted = function(A0_1, A1_1, A2_1)
end

-- Original source =?, lines 1112-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnNativeOnMouseButtonUp]
IVWarehouseTemplate.OnNativeOnMouseButtonUp = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = IsTouchOrLMBEvent
  L4_1 = A2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.SetNormalState
    L5_1 = true
    L3_1(L4_1, L5_1)
    L4_1 = A0_1
    L3_1 = A0_1.MouseUpSetSelected
    L3_1(L4_1)
  end
end

-- Original source =?, lines 1134-1162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:InitItem]
IVWarehouseTemplate.InitItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  A0_1._lastEffectiveDoubleClickTime = 0
  L2_1 = A0_1.item
  if L2_1 ~= A1_1 then
    A0_1._refreshTimestamp = -1
    if A1_1 then
      L2_1 = Module
      L2_1 = L2_1.CommonWidget
      L3_1 = L2_1
      L2_1 = L2_1.RegisterItemView
      L4_1 = A0_1
      L2_1(L3_1, L4_1)
    else
      L2_1 = Module
      L2_1 = L2_1.CommonWidget
      L3_1 = L2_1
      L2_1 = L2_1.UnregisterItemView
      L4_1 = A0_1
      L2_1(L3_1, L4_1)
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.UseOriginalSkin
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.InitItem
  L3_1 = A0_1
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = A1_1 or L2_1
  if A1_1 then
    L3_1 = A1_1
    L2_1 = A1_1.IsBullet
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = A1_1
      L2_1 = A1_1.IsEquipped
      L2_1 = L2_1(L3_1)
      L2_1 = not L2_1
    end
  end
  if L2_1 then
    L3_1 = A0_1._bListeningItemMoveEvt
    if not L3_1 then
      L4_1 = A0_1
      L3_1 = A0_1.IsInShowState
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L3_1 = A0_1._bListeningItemMoveEvt
        if not L3_1 then
          A0_1._bListeningItemMoveEvt = true
          L4_1 = A0_1
          L3_1 = A0_1.AddLuaEvent
          L5_1 = Server
          L5_1 = L5_1.InventoryServer
          L5_1 = L5_1.Events
          L5_1 = L5_1.evtItemMove
          L6_1 = A0_1._OnItemMoved
          L7_1 = A0_1
          L3_1(L4_1, L5_1, L6_1, L7_1)
          L4_1 = A0_1
          L3_1 = A0_1.AddLuaEvent
          L5_1 = Server
          L5_1 = L5_1.LootingServer
          L5_1 = L5_1.Events
          L5_1 = L5_1.evtLootingItemMove
          L6_1 = A0_1._OnItemMoved
          L7_1 = A0_1
          L3_1(L4_1, L5_1, L6_1, L7_1)
        end
      end
  end
  elseif not L2_1 then
    L3_1 = A0_1._bListeningItemMoveEvt
    if L3_1 then
      A0_1._bListeningItemMoveEvt = false
      L4_1 = A0_1
      L3_1 = A0_1.RemoveLuaEvent
      L5_1 = Server
      L5_1 = L5_1.InventoryServer
      L5_1 = L5_1.Events
      L5_1 = L5_1.evtItemMove
      L3_1(L4_1, L5_1)
      L4_1 = A0_1
      L3_1 = A0_1.RemoveLuaEvent
      L5_1 = Server
      L5_1 = L5_1.LootingServer
      L5_1 = L5_1.Events
      L5_1 = L5_1.evtLootingItemMove
      L3_1(L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 1165-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetSelected]
IVWarehouseTemplate.SetSelected = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = false
  if A1_1 then
    L4_1 = A0_1.item
    if L4_1 == A1_1 and A2_1 then
      L3_1 = true
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1._SetSelected
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1182-1212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckShouldRefresh]
IVWarehouseTemplate.CheckShouldRefresh = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1.item
  if not L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = CheckRunWarehouseLogic
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = true
    return L2_1
  else
    L2_1 = A0_1.item
    L2_1 = L2_1.bNeedRefresh
    if L2_1 then
      L2_1 = true
      return L2_1
    end
    L2_1 = A0_1.item
    L2_1 = L2_1.modifyTimeStamp
    L3_1 = A0_1._refreshTimestamp
    L2_1 = L2_1 > L3_1
    if not L2_1 then
      L3_1 = _UPVALUE1_.Module
      L3_1 = L3_1.CommonWidget
      L4_1 = L3_1
      L3_1 = L3_1.IsSwitchWeightMode
      L3_1 = L3_1(L4_1)
      L2_1 = L3_1
    end
    if not L2_1 then
      L3_1 = A0_1._shouldRefreshByAutoLootChange
      if L3_1 then
        L3_1 = true
        return L3_1
      end
    end
    if not L2_1 then
      L3_1 = A0_1.item
      if L3_1 then
        L3_1 = A0_1.item
        L3_1 = L3_1.InSlot
        if L3_1 then
          L3_1 = A0_1.item
          L3_1 = L3_1.InSlot
          L3_1 = L3_1.SlotType
          L4_1 = _UPVALUE1_.ESlotType
          L4_1 = L4_1.SafeBox
          if L3_1 == L4_1 then
            L3_1 = _UPVALUE1_.Module
            L3_1 = L3_1.Looting
            L4_1 = L3_1
            L3_1 = L3_1.GetCachedSafeBoxSkinID
            L3_1 = L3_1(L4_1)
            if L3_1 == 0 then
              L3_1 = _UPVALUE1_.Module
              L3_1 = L3_1.Looting
              L4_1 = L3_1
              L3_1 = L3_1.GetSafeBoxSkinID
              L3_1 = L3_1(L4_1)
              if L3_1 ~= 0 then
                L4_1 = _UPVALUE1_.Module
                L4_1 = L4_1.Looting
                L5_1 = L4_1
                L4_1 = L4_1.SetCachedSafeBoxSkinID
                L6_1 = L3_1
                L4_1(L5_1, L6_1)
                L2_1 = true
              end
            end
          end
        end
      end
    end
    return L2_1
  end
end

-- Original source =?, lines 1214-1244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:RefreshView]
IVWarehouseTemplate.RefreshView = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = false
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = A0_1._bInTriggerDragState
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.SetNormalState
    L4_1 = true
    L2_1(L3_1, L4_1)
  end
  if not A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.CheckShouldRefresh
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L2_1 = _UPVALUE1_.CheckRunWarehouseLogic
      L2_1 = L2_1()
      if not L2_1 then
        L2_1 = A0_1._viewSearchState
        L3_1 = _UPVALUE2_.None
        if L2_1 == L3_1 then
          L3_1 = A0_1
          L2_1 = A0_1._CheckItemMarked
          L2_1(L3_1)
          L3_1 = A0_1
          L2_1 = A0_1._CheckIVExposureComponent
          L4_1 = true
          L2_1(L3_1, L4_1)
        end
      end
      return
    end
  end
  L2_1 = A0_1.item
  L2_1 = L2_1.modifyTimeStamp
  A0_1._refreshTimestamp = L2_1
  A0_1._bDraging = false
  A0_1._bInPermanentHighLight = false
  L3_1 = A0_1
  L2_1 = A0_1._InitialSetupComponents
  L2_1(L3_1)
  L2_1 = _UPVALUE3_.RefreshView
  L3_1 = A0_1
  L2_1(L3_1)
end

-- Original source =?, lines 1246-1250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetSlotParent]
IVWarehouseTemplate.SetSlotParent = function(A0_1, A1_1)
  local L2_1, L3_1
  A0_1._slotParent = A1_1
  L3_1 = A0_1
  L2_1 = A0_1.SyncSlotParentInteractive
  L2_1(L3_1)
end

-- Original source =?, lines 1252-1263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetOrRecoverType]
IVWarehouseTemplate.SetOrRecoverType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = nil
  if A1_1 then
    L3_1 = SlotAsVerticalBoxSlot
    L4_1 = A0_1._wtBottomRightIconText
    L3_1 = L3_1(L4_1)
    L2_1 = L3_1
    L4_1 = L2_1
    L3_1 = L2_1.SetPadding
    L5_1 = _UPVALUE1_.FMargin
    L6_1 = -8
    L7_1 = -2
    L8_1 = 0
    L9_1 = 0
    L5_1, L6_1, L7_1, L8_1, L9_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
    L3_1 = A0_1._wtItemBg
    L4_1 = L3_1
    L3_1 = L3_1.Settype
    L5_1 = 3
    L3_1(L4_1, L5_1)
  else
    L3_1 = SlotAsVerticalBoxSlot
    L4_1 = A0_1._wtBottomRightIconText
    L3_1 = L3_1(L4_1)
    L2_1 = L3_1
    L4_1 = L2_1
    L3_1 = L2_1.SetPadding
    L5_1 = _UPVALUE1_.FMargin
    L6_1 = -8
    L7_1 = -2
    L8_1 = 0
    L9_1 = 0
    L5_1, L6_1, L7_1, L8_1, L9_1 = L5_1(L6_1, L7_1, L8_1, L9_1)
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
    L3_1 = A0_1._wtItemBg
    L4_1 = L3_1
    L3_1 = L3_1.Settype
    L5_1 = 0
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 1303-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:PlayClick2ExchangeAnim]
IVWarehouseTemplate.PlayClick2ExchangeAnim = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.GetCommonItemHighlight
  L3_1 = true
  L1_1 = L1_1(L2_1, L3_1)
  L3_1 = L1_1
  L2_1 = L1_1.EnableComponent
  L4_1 = true
  L2_1(L3_1, L4_1)
  L3_1 = L1_1
  L2_1 = L1_1.PlayClick2ExchangeAnim
  L2_1(L3_1)
end

-- Original source =?, lines 1311-1314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetPermanentHighLight]
IVWarehouseTemplate.SetPermanentHighLight = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.ToggleHighlightComponent
  L4_1 = A1_1
  L5_1 = true
  L2_1(L3_1, L4_1, L5_1)
  A0_1._bInPermanentHighLight = A1_1
end

-- Original source =?, lines 1316-1318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:IsInPermanentHighLight]
IVWarehouseTemplate.IsInPermanentHighLight = function(A0_1)
  local L1_1
  L1_1 = A0_1._bInPermanentHighLight
  return L1_1
end

-- Original source =?, lines 1324-1330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:ToggleHighlightComponent]
IVWarehouseTemplate.ToggleHighlightComponent = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L5_1 = bEnableHighlightFraming
  if L5_1 then
    L5_1 = _UPVALUE1_.Facade
    L5_1 = L5_1.LuaFramingManager
    L6_1 = L5_1
    L5_1 = L5_1.RegisterFrameTask
    L7_1 = A0_1.ToggleHighlightComponent_Internal
    L8_1 = A0_1
    L9_1 = {}
    L10_1 = A1_1
    L11_1 = A2_1
    L12_1 = A3_1
    L13_1 = A4_1
    L9_1[1] = L10_1
    L9_1[2] = L11_1
    L9_1[3] = L12_1
    L9_1[4] = L13_1
    L10_1 = nil
    L11_1 = _UPVALUE1_.EFrameTaskPriority
    L11_1 = L11_1.Medium
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    return
  end
  L6_1 = A0_1
  L5_1 = A0_1.ToggleHighlightComponent_Internal
  L7_1 = A1_1
  L8_1 = A2_1
  L9_1 = A3_1
  L10_1 = A4_1
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 1332-1365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:ToggleHighlightComponent_Internal]
IVWarehouseTemplate.ToggleHighlightComponent_Internal = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1
  L5_1 = A0_1._viewSearchState
  L6_1 = None
  if L5_1 ~= L6_1 then
    return
  end
  L5_1 = _UPVALUE1_.hasdestroy
  L6_1 = A0_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    return
  end
  if A1_1 then
    L6_1 = A0_1
    L5_1 = A0_1.GetCommonItemHighlight
    L7_1 = true
    L5_1 = L5_1(L6_1, L7_1)
    L7_1 = L5_1
    L6_1 = L5_1.EnableComponent
    L8_1 = true
    L6_1(L7_1, L8_1)
    if A2_1 then
      if A3_1 then
        L7_1 = L5_1
        L6_1 = L5_1.SetDoubleValid
        L6_1(L7_1)
      else
        L7_1 = L5_1
        L6_1 = L5_1.SetCommonValid
        L6_1(L7_1)
      end
      if A4_1 then
        L7_1 = L5_1
        L6_1 = L5_1.PlayBreathAnim
        L6_1(L7_1)
      end
    elseif A3_1 then
      L7_1 = L5_1
      L6_1 = L5_1.SetDoubleInvalid
      L6_1(L7_1)
    else
      L7_1 = L5_1
      L6_1 = L5_1.SetCommonInvalid
      L6_1(L7_1)
    end
    L7_1 = A0_1
    L6_1 = A0_1.EnableComponent
    L8_1 = _UPVALUE2_.ItemQuality
    L9_1 = false
    L6_1(L7_1, L8_1, L9_1)
  else
    L6_1 = A0_1
    L5_1 = A0_1.EnableComponent
    L7_1 = _UPVALUE2_.ItemHighlight
    L8_1 = false
    L9_1 = true
    L5_1(L6_1, L7_1, L8_1, L9_1)
    L6_1 = A0_1
    L5_1 = A0_1.EnableComponent
    L7_1 = _UPVALUE2_.ItemQuality
    L8_1 = true
    L5_1(L6_1, L7_1, L8_1)
    L6_1 = A0_1
    L5_1 = A0_1.RefreshComponent
    L7_1 = _UPVALUE2_.ItemQuality
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 1367-1374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:IsSetInValidHighLight]
IVWarehouseTemplate.IsSetInValidHighLight = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GetComponent
  L3_1 = ItemHighlight
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.IsSetInValid
    return L2_1(L3_1)
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 1376-1382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckNeedPermanentHighLight]
IVWarehouseTemplate.CheckNeedPermanentHighLight = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.GetCurDragDropInfo
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.item
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.CheckNeedPermanentHighLight
      L4_1 = L1_1.item
      L5_1 = true
      L2_1(L3_1, L4_1, L5_1)
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.CheckItemCanBePutInDIYCabinet
  L4_1 = Module
  L4_1 = L4_1.CollectionRoom
  L5_1 = L4_1
  L4_1 = L4_1.GetDIYCurCabinetInfo
  L4_1, L5_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1384-1389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckNeedPermanentHighLight]
IVWarehouseTemplate.CheckNeedPermanentHighLight__L1384_1389 = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L4_1 = A0_1
  L3_1 = A0_1.CheckWeaponAmmoMatchHighlight
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L4_1 = A0_1
  L3_1 = A0_1.CheckWeaponAdapterMatchHighlight
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L4_1 = A0_1
  L3_1 = A0_1.CheckPokerBoxMatchHighlight
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
  L4_1 = A0_1
  L3_1 = A0_1.CheckItemCanBePutInEquippedContainer
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1392-1436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckWeaponAmmoMatchHighlight]
IVWarehouseTemplate.CheckWeaponAmmoMatchHighlight = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L3_1 = A0_1.item
  if not L3_1 or not A1_1 then
    return
  end
  L3_1 = Server
  L3_1 = L3_1.CollectionRoomServer
  L4_1 = L3_1
  L3_1 = L3_1.IsItemOnCabinet
  L5_1 = A0_1.item
  L5_1 = L5_1.gid
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.SetPermanentHighLight
    L5_1 = false
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = A0_1.item
  if L3_1 then
    L3_1 = A0_1.item
    L3_1 = L3_1.id
    if L3_1 then
      goto lbl_27
    end
  end
  L3_1 = 0
  ::lbl_27::
  L4_1 = _UPVALUE1_
  L5_1 = L4_1
  L4_1 = L4_1.IsMatchWeapon
  L6_1 = L3_1
  L7_1 = A1_1.id
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  if L4_1 then
    if A2_1 then
      L5_1 = 0
      L6_1 = 0
      L7_1 = _UPVALUE2_.CheckRunWarehouseLogic
      L7_1 = L7_1()
      if L7_1 then
        L7_1 = _UPVALUE3_.GetWeaponBulletNumAndCapacity
        L8_1 = A0_1.item
        L9_1 = L8_1
        L8_1 = L8_1.GetRawPropInfo
        L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L8_1(L9_1)
        L7_1, L8_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
        L6_1 = L8_1
        L5_1 = L7_1
      else
        L7_1 = A0_1.item
        L8_1 = L7_1
        L7_1 = L7_1.GetFeature
        L9_1 = EFeatureType
        L9_1 = L9_1.Weapon
        L7_1 = L7_1(L8_1, L9_1)
        if L7_1 then
          L9_1 = L7_1
          L8_1 = L7_1.GetWeaponCurAmmoNum
          L8_1 = L8_1(L9_1)
          L5_1 = L8_1
          L9_1 = L7_1
          L8_1 = L7_1.GetWeaponClipSize
          L8_1 = L8_1(L9_1)
          L6_1 = L8_1
        end
      end
      if L5_1 == L6_1 then
        L7_1 = Module
        L7_1 = L7_1.CommonWidget
        L8_1 = L7_1
        L7_1 = L7_1.GetCurDragDropInfo
        L7_1 = L7_1(L8_1)
        if L7_1 then
          L8_1 = L7_1.bSimulation
          if L8_1 then
            goto lbl_78
          end
        end
        L9_1 = A0_1
        L8_1 = A0_1.SetPermanentHighLight
        L10_1 = false
        L8_1(L9_1, L10_1)
        return
      end
      ::lbl_78::
      L7_1 = _UPVALUE2_.CheckItemHaveTeammateBindCondition
      L8_1 = A0_1.item
      L7_1, L8_1 = L7_1(L8_1)
      L9_1 = _UPVALUE2_.CheckItemHaveTeammateBindCondition
      L10_1 = A1_1
      L9_1, L10_1 = L9_1(L10_1)
      L11_1 = A0_1.item
      L11_1 = L11_1.InSlot
      if L11_1 then
        L11_1 = A0_1.item
        L11_1 = L11_1.InSlot
        L12_1 = L11_1
        L11_1 = L11_1.CheckVipContainerIsExpired
        L11_1 = L11_1(L12_1)
      end
      if L7_1 or L9_1 or L11_1 then
        L13_1 = A0_1
        L12_1 = A0_1.SetPermanentHighLight
        L14_1 = false
        L12_1(L13_1, L14_1)
      else
        L13_1 = A0_1
        L12_1 = A0_1.SetPermanentHighLight
        L14_1 = true
        L12_1(L13_1, L14_1)
      end
    else
      L6_1 = A0_1
      L5_1 = A0_1.SetPermanentHighLight
      L7_1 = false
      L5_1(L6_1, L7_1)
    end
  else
  end
end

-- Original source =?, lines 1441-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckPokerBoxMatchHighlight]
IVWarehouseTemplate.CheckPokerBoxMatchHighlight = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = A0_1.item
  if not L3_1 or not A1_1 then
    return
  end
  L3_1 = A0_1.item
  L4_1 = L3_1
  L3_1 = L3_1.IsPokerBox
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L4_1 = A1_1
  L3_1 = A1_1.IsPoker
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = CheckPutPokerToBoxAvailable
  L4_1 = A1_1
  L5_1 = A0_1.item
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = _UPVALUE1_.ELoadAmmoResult
  L4_1 = L4_1.Success
  L4_1 = L3_1 == L4_1
  if L4_1 then
    if A2_1 then
      L6_1 = A0_1
      L5_1 = A0_1.SetPermanentHighLight
      L7_1 = true
      L5_1(L6_1, L7_1)
    else
      L6_1 = A0_1
      L5_1 = A0_1.SetPermanentHighLight
      L7_1 = false
      L5_1(L6_1, L7_1)
    end
  else
  end
end

-- Original source =?, lines 1470-1504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckWeaponAdapterMatchHighlight]
IVWarehouseTemplate.CheckWeaponAdapterMatchHighlight = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L3_1 = A0_1.item
  if not L3_1 or not A1_1 then
    return
  end
  L3_1 = A0_1.item
  L3_1 = L3_1.itemMainType
  L4_1 = EItemType
  L4_1 = L4_1.Receiver
  if L3_1 ~= L4_1 then
    return
  end
  L3_1 = A1_1.itemMainType
  L4_1 = EItemType
  L4_1 = L4_1.Adapter
  if L3_1 ~= L4_1 then
    return
  end
  L3_1 = Module
  L3_1 = L3_1.FastEquip
  L4_1 = L3_1
  L3_1 = L3_1.CheckFastEquip
  L5_1 = A1_1
  L6_1 = A0_1.item
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = _UPVALUE1_.CheckRunWarehouseLogic
  L4_1 = L4_1()
  if L4_1 then
    L4_1 = Server
    L4_1 = L4_1.ArmedForceServer
    L5_1 = L4_1
    L4_1 = L4_1.CheckIsRentalStatus
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = A0_1.item
      L4_1 = L4_1.InSlot
      if L4_1 then
        L4_1 = Server
        L4_1 = L4_1.ArmedForceServer
        L5_1 = L4_1
        L4_1 = L4_1.IsRentalReferenceSlot
        L6_1 = A0_1.item
        L6_1 = L6_1.InSlot
        L6_1 = L6_1.SlotType
        L4_1 = L4_1(L5_1, L6_1)
      end
    end
  end
  if L3_1 and not L4_1 then
    if A2_1 then
      L5_1 = _UPVALUE2_.CheckWeaponHasAvailableEmptyAdapterSocket
      L6_1 = A0_1.item
      L7_1 = L6_1
      L6_1 = L6_1.GetRawDescObj
      L6_1 = L6_1(L7_1)
      L7_1 = A1_1.id
      L5_1 = L5_1(L6_1, L7_1)
      if not L5_1 then
        L5_1 = Module
        L5_1 = L5_1.CommonWidget
        L6_1 = L5_1
        L5_1 = L5_1.GetCurDragDropInfo
        L5_1 = L5_1(L6_1)
        if L5_1 then
          L6_1 = L5_1.bSimulation
          if L6_1 then
            goto lbl_74
          end
        end
        L7_1 = A0_1
        L6_1 = A0_1.SetPermanentHighLight
        L8_1 = false
        L6_1(L7_1, L8_1)
        return
      end
      ::lbl_74::
      L5_1 = _UPVALUE1_.CheckItemHaveTeammateBindCondition
      L6_1 = A0_1.item
      L5_1, L6_1 = L5_1(L6_1)
      L7_1 = _UPVALUE1_.CheckItemHaveTeammateBindCondition
      L8_1 = A1_1
      L7_1, L8_1 = L7_1(L8_1)
      L9_1 = A0_1.item
      L9_1 = L9_1.InSlot
      if L9_1 then
        L9_1 = A0_1.item
        L9_1 = L9_1.InSlot
        L10_1 = L9_1
        L9_1 = L9_1.CheckVipContainerIsExpired
        L9_1 = L9_1(L10_1)
      end
      if L5_1 or L7_1 or L9_1 then
        L11_1 = A0_1
        L10_1 = A0_1.SetPermanentHighLight
        L12_1 = false
        L10_1(L11_1, L12_1)
      else
        L11_1 = A0_1
        L10_1 = A0_1.SetPermanentHighLight
        L12_1 = true
        L10_1(L11_1, L12_1)
      end
    else
      L6_1 = A0_1
      L5_1 = A0_1.SetPermanentHighLight
      L7_1 = false
      L5_1(L6_1, L7_1)
    end
  else
  end
end

-- Original source =?, lines 1507-1552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckItemCanBePutInEquippedContainer]
IVWarehouseTemplate.CheckItemCanBePutInEquippedContainer = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L3_1 = A0_1.item
  if not L3_1 or not A1_1 then
    return
  end
  L3_1 = A0_1.item
  L4_1 = L3_1
  L3_1 = L3_1.IsEquipped
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = A0_1.item
  L3_1 = L3_1.InSlot
  if L3_1 ~= nil then
    L5_1 = L3_1
    L4_1 = L3_1.IsEquipContainerSlot
    L4_1 = L4_1(L5_1)
    if L4_1 then
      goto lbl_22
    end
  end
  do return end
  ::lbl_22::
  L4_1 = Module
  L4_1 = L4_1.CommonWidget
  L5_1 = L4_1
  L4_1 = L4_1.GetCurDragDropInfo
  L4_1 = L4_1(L5_1)
  if A2_1 and L4_1 and L3_1 then
    L6_1 = L3_1
    L5_1 = L3_1.GetEquipItem
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = Server
      L5_1 = L5_1.InventoryServer
      L6_1 = L5_1
      L5_1 = L5_1.GetSlot
      L8_1 = L3_1
      L7_1 = L3_1.GetContainerSlotType
      L7_1 = L7_1(L8_1)
      L9_1 = L3_1
      L8_1 = L3_1.GetSlotGroup
      L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L8_1(L9_1)
      L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
      L6_1 = L4_1.item
      L6_1 = L6_1.InSlot
      if L6_1 == L5_1 then
        L7_1 = A0_1
        L6_1 = A0_1.SetPermanentHighLight
        L8_1 = false
        L6_1(L7_1, L8_1)
        return
      end
      L6_1 = A0_1.item
      L7_1 = L6_1
      L6_1 = L6_1.GetFeature
      L8_1 = EFeatureType
      L8_1 = L8_1.Equipment
      L6_1 = L6_1(L7_1, L8_1)
      L8_1 = A1_1
      L7_1 = A1_1.GetFeature
      L9_1 = EFeatureType
      L9_1 = L9_1.Equipment
      L7_1 = L7_1(L8_1, L9_1)
      if L6_1 and L7_1 then
        L9_1 = L6_1
        L8_1 = L6_1.IsBag
        L8_1 = L8_1(L9_1)
        if L8_1 then
          L9_1 = L7_1
          L8_1 = L7_1.IsBag
          L8_1 = L8_1(L9_1)
          if L8_1 then
            L9_1 = A0_1
            L8_1 = A0_1.SetPermanentHighLight
            L10_1 = false
            L8_1(L9_1, L10_1)
            return
          end
        end
        L9_1 = L6_1
        L8_1 = L6_1.IsChestHanging
        L8_1 = L8_1(L9_1)
        if L8_1 then
          L9_1 = L7_1
          L8_1 = L7_1.IsChestHanging
          L8_1 = L8_1(L9_1)
          if L8_1 then
            L9_1 = A0_1
            L8_1 = A0_1.SetPermanentHighLight
            L10_1 = false
            L8_1(L9_1, L10_1)
            return
          end
        end
      else
        L9_1 = L6_1
        L8_1 = L6_1.IsKeyChain
        L8_1 = L8_1(L9_1)
        if not L8_1 then
          L9_1 = L6_1
          L8_1 = L6_1.IsSafeBox
          L8_1 = L8_1(L9_1)
          if not L8_1 then
            goto lbl_106
          end
        end
        L9_1 = L6_1
        L8_1 = L6_1.GetExpiredStatus
        L8_1 = L8_1(L9_1)
        if L8_1 then
          L9_1 = A0_1
          L8_1 = A0_1.SetPermanentHighLight
          L10_1 = false
          L8_1(L9_1, L10_1)
          return
        end
      end
      ::lbl_106::
      L9_1 = L3_1
      L8_1 = L3_1.GetContainerSlotType
      L8_1 = L8_1(L9_1)
      L9_1 = Server
      L9_1 = L9_1.InventoryServer
      L10_1 = L9_1
      L9_1 = L9_1.GetSlot
      L11_1 = L8_1
      L13_1 = L3_1
      L12_1 = L3_1.GetSlotGroup
      L12_1, L13_1 = L12_1(L13_1)
      L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
      L10_1 = table
      L10_1 = L10_1.contains
      L11_1 = L4_1.allAvailableSlots
      L12_1 = L9_1
      L10_1 = L10_1(L11_1, L12_1)
      if L10_1 then
        L12_1 = A0_1
        L11_1 = A0_1.SetPermanentHighLight
        L13_1 = true
        L11_1(L12_1, L13_1)
      else
        L12_1 = A0_1
        L11_1 = A0_1.SetPermanentHighLight
        L13_1 = false
        L11_1(L12_1, L13_1)
      end
  end
  else
    L6_1 = A0_1
    L5_1 = A0_1.SetPermanentHighLight
    L7_1 = false
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 1554-1568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:PlayDropDownAnim]
IVWarehouseTemplate.PlayDropDownAnim = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1.item
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.GetComponent
    L3_1 = ItemQuality
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.PlayQualityAnim
      L2_1(L3_1)
    end
    L3_1 = A0_1
    L2_1 = A0_1.GetComponent
    L4_1 = ItemIcon
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L4_1 = L2_1
      L3_1 = L2_1.PlayLootAnim
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 1571-1589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckItemCanBePutInDIYCabinet]
IVWarehouseTemplate.CheckItemCanBePutInDIYCabinet = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if A1_1 then
    L2_1 = A0_1.item
    if not L2_1 then
      goto lbl_15
    end
    L2_1 = A0_1.item
    L3_1 = L2_1
    L2_1 = L2_1.IsCollectionCabinetItem
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_15
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.SetPermanentHighLight
  L4_1 = false
  L2_1(L3_1, L4_1)
  do return end
  ::lbl_15::
  L2_1 = Module
  L2_1 = L2_1.CollectionRoom
  L3_1 = L2_1
  L2_1 = L2_1.CheckCabinetCanPutInItem
  L4_1 = A0_1.item
  L5_1 = A1_1
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  if L2_1 then
    L4_1 = A0_1
    L3_1 = A0_1.ToggleHighlightComponent
    L5_1 = true
    L6_1 = true
    L7_1 = false
    L8_1 = true
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
    L3_1 = Timer
    L3_1 = L3_1.DelayCall
    L4_1 = 0.8
    
    function L5_1()
      local L0_2, L1_2, L2_2
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2.SetPermanentHighLight
      L2_2 = false
      L0_2(L1_2, L2_2)
      L0_2 = Module
      L0_2 = L0_2.CollectionRoom
      L1_2 = L0_2
      L0_2 = L0_2.SetCurCabinetInfo
      L2_2 = nil
      L0_2(L1_2, L2_2)
    end
    
    L3_1(L4_1, L5_1)
  else
    L4_1 = A0_1
    L3_1 = A0_1.SetPermanentHighLight
    L5_1 = false
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 1600-1602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:StopHighlightItem]
IVWarehouseTemplate.StopHighlightItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1
  L1_1 = A0_1.EnableComponent
  L3_1 = ItemHighlight
  L4_1 = false
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1604-1615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:FadeOut]
IVWarehouseTemplate.FadeOut = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = A0_1.WBP_SlotItemView
  L3_1 = L1_1
  L2_1 = L1_1.PlayAnimation
  L4_1 = L1_1.Slot_Icon_out
  L5_1 = 0
  L6_1 = 1
  L7_1 = EUMGSequencePlayMode
  L7_1 = L7_1.Forward
  L8_1 = 1
  L9_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = L1_1
  L2_1 = L1_1.PlayAnimation
  L4_1 = L1_1.Slot_Border_out
  L5_1 = 0
  L6_1 = 1
  L7_1 = EUMGSequencePlayMode
  L7_1 = L7_1.Forward
  L8_1 = 1
  L9_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = L1_1
  L2_1 = L1_1.PlayAnimation
  L4_1 = L1_1.Slot_L1_out
  L5_1 = 0
  L6_1 = 1
  L7_1 = EUMGSequencePlayMode
  L7_1 = L7_1.Forward
  L8_1 = 1
  L9_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = L1_1
  L2_1 = L1_1.PlayAnimation
  L4_1 = L1_1.Slot_L0_out
  L5_1 = 0
  L6_1 = 1
  L7_1 = EUMGSequencePlayMode
  L7_1 = L7_1.Forward
  L8_1 = 1
  L9_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = L1_1
  L2_1 = L1_1.PlayAnimation
  L4_1 = L1_1.Slot_R1_out
  L5_1 = 0
  L6_1 = 1
  L7_1 = EUMGSequencePlayMode
  L7_1 = L7_1.Forward
  L8_1 = 1
  L9_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = L1_1
  L2_1 = L1_1.PlayAnimation
  L4_1 = L1_1.Slot_R0_out
  L5_1 = 0
  L6_1 = 1
  L7_1 = EUMGSequencePlayMode
  L7_1 = L7_1.Forward
  L8_1 = 1
  L9_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = L1_1
  L2_1 = L1_1.PlayAnimation
  L4_1 = L1_1.Slot_Mask_out
  L5_1 = 0
  L6_1 = 1
  L7_1 = EUMGSequencePlayMode
  L7_1 = L7_1.Forward
  L8_1 = 1
  L9_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1617-1619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetShouldShowDoubleClickHint]
IVWarehouseTemplate.SetShouldShowDoubleClickHint = function(A0_1, A1_1)
  A0_1._bShouldShowDoubleClickHint = A1_1
end

-- Original source =?, lines 1621-1678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckSearchState]
IVWarehouseTemplate.CheckSearchState = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L3_1 = setdefault
  L4_1 = A2_1
  L5_1 = false
  L3_1 = L3_1(L4_1, L5_1)
  A2_1 = L3_1
  L3_1 = false
  if A1_1 then
    L3_1 = A1_1
  else
    L4_1 = A0_1.item
    L5_1 = L4_1
    L4_1 = L4_1.GetSearchState
    L4_1 = L4_1(L5_1)
    L3_1 = L4_1
  end
  L4_1 = A0_1._viewSearchState
  if L4_1 ~= L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = string
    L5_1 = L5_1.format
    L6_1 = "IVWarehouseTemplate:CheckSearchState item=(name=%s gid=%d) search state from %d to %d"
    L7_1 = A0_1.item
    L7_1 = L7_1.name
    L8_1 = A0_1.item
    L8_1 = L8_1.instanceId
    L9_1 = A0_1._viewSearchState
    L10_1 = L3_1
    L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  end
  L4_1 = A0_1.item
  L5_1 = L4_1
  L4_1 = L4_1.IsInNeedSearchSlot
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = A0_1.item
    L4_1 = L4_1.searchDoneStamp
    L5_1 = A0_1.item
    L5_1 = L5_1.modifyTimeStamp
    L4_1 = L4_1 == L5_1
  end
  if not L4_1 then
    L5_1 = A0_1.item
    L5_1 = L5_1.searchDoneStamp
    L6_1 = A0_1.item
    L6_1 = L6_1.modifyTimeStamp
    if L5_1 ~= L6_1 then
      goto lbl_64
    end
  end
  L5_1 = A0_1.item
  L5_1.searchDoneStamp = -1
  ::lbl_64::
  A0_1._viewSearchState = L3_1
  L5_1 = _UPVALUE2_.None
  if L3_1 ~= L5_1 then
    if not A2_1 then
      L5_1 = pairs
      L6_1 = A0_1._itemComponents
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L10_1 = _UPVALUE3_.SearchAnim
        if L8_1 ~= L10_1 then
          L11_1 = A0_1
          L10_1 = A0_1.EnableComponent
          L12_1 = L8_1
          L13_1 = false
          L10_1(L11_1, L12_1, L13_1)
        end
      end
    end
    L6_1 = A0_1
    L5_1 = A0_1.FindOrAdd
    L7_1 = _UPVALUE3_.SearchAnim
    L8_1 = UIName2ID
    L8_1 = L8_1.IVSearchAnimComponent
    L9_1 = _UPVALUE4_.Extra
    L10_1 = _UPVALUE5_.SuperHigh
    L11_1 = true
    L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L7_1 = L5_1
    L6_1 = L5_1.EnableComponent
    L8_1 = true
    L6_1(L7_1, L8_1)
    L7_1 = L5_1
    L6_1 = L5_1.SetWaitingStatus
    L6_1(L7_1)
    L6_1 = _UPVALUE2_.Searching
    if L3_1 ~= L6_1 then
      L6_1 = _UPVALUE2_.SearchingByTeammate
    end
    if L3_1 == L6_1 then
      L7_1 = L5_1
      L6_1 = L5_1.SetSearchingStatus
      L6_1(L7_1)
      L7_1 = L5_1
      L6_1 = L5_1.PlaySerachAnim
      L6_1(L7_1)
      L6_1 = Module
      L6_1 = L6_1.Looting
      L7_1 = L6_1
      L6_1 = L6_1.Play_LootItemSearchStart
      L6_1(L7_1)
    end
  else
    L5_1 = pairs
    L6_1 = A0_1._itemComponents
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = _UPVALUE3_.SearchAnim
      if L8_1 == L10_1 then
        L11_1 = A0_1
        L10_1 = A0_1.EnableComponent
        L12_1 = L8_1
        L13_1 = false
        L14_1 = true
        L10_1(L11_1, L12_1, L13_1, L14_1)
      elseif not A2_1 then
        L11_1 = A0_1
        L10_1 = A0_1.EnableComponent
        L12_1 = L8_1
        L13_1 = true
        L10_1(L11_1, L12_1, L13_1)
      end
    end
    if L4_1 then
      L6_1 = A0_1
      L5_1 = A0_1.PlaySearchDoneAnim
      L5_1(L6_1)
    end
  end
  L5_1 = A0_1._viewSearchState
  L6_1 = _UPVALUE2_.None
  L5_1 = L5_1 == L6_1
  return L5_1
end

-- Original source =?, lines 1680-1682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:IsNotCompletedSearched]
IVWarehouseTemplate.IsNotCompletedSearched = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._viewSearchState
  L2_1 = None
  L1_1 = L1_1 ~= L2_1
  return L1_1
end

-- Original source =?, lines 1684-1712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:PlaySearchDoneAnim]
IVWarehouseTemplate.PlaySearchDoneAnim = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1
  L1_1 = A0_1.GetComponent
  L3_1 = ItemQuality
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.PlaySearchDoneAnim
    L2_1(L3_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1.GetComponent
  L4_1 = ItemIcon
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.PlaySearchDoneAnim
    L3_1(L4_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetComponent
  L5_1 = SearchAnim
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L5_1 = L3_1
    L4_1 = L3_1.FinishSearchAnim
    L4_1(L5_1)
  end
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Looting
  L5_1 = L4_1
  L4_1 = L4_1.Play_LootItemSearchStop
  L4_1(L5_1)
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.Looting
  L5_1 = L4_1
  L4_1 = L4_1.Play_LootItemShow
  L6_1 = A0_1.item
  L6_1 = L6_1.quality
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1714-1723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SyncSlotParentInteractive]
IVWarehouseTemplate.SyncSlotParentInteractive = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = A0_1._slotParent
  if L1_1 then
    L1_1 = A0_1._slotParent
    L2_1 = L1_1
    L1_1 = L1_1.GetItemInteractive
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = pairs
      L3_1 = L1_1
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        L8_1 = A0_1
        L7_1 = A0_1.SetCppValue
        L9_1 = L5_1
        L10_1 = L6_1
        L7_1(L8_1, L9_1, L10_1)
      end
    end
  end
end

-- Original source =?, lines 1725-1736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:ChangeItemViewMode]
IVWarehouseTemplate.ChangeItemViewMode = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1.itemviewMode
  if A1_1 ~= L2_1 then
    A0_1.itemviewMode = A1_1
    L3_1 = A0_1
    L2_1 = A0_1.RegisterComponent
    L4_1 = ItemIcon
    L5_1 = A0_1._wtItemIcon
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.RegisterComponent
    L4_1 = ItemBg
    L5_1 = A0_1._wtItemBg
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.RegisterComponent
    L4_1 = ItemQuality
    L5_1 = A0_1._wtItemQuality
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.RegisterComponent
    L4_1 = BottomLeftIconText
    L5_1 = A0_1._wtBottomLeftIconText
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.RegisterComponent
    L4_1 = BottomLeftIconText2
    L5_1 = A0_1._wtBottomLeftIconText2
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.RegisterComponent
    L4_1 = BottomRightIconText
    L5_1 = A0_1._wtBottomRightIconText
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.RegisterComponent
    L4_1 = BottomRightIconText2
    L5_1 = A0_1._wtBottomRightIconText2
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 1739-1745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:UseCustomInteractivityControl]
IVWarehouseTemplate.UseCustomInteractivityControl = function(A0_1, A1_1)
  local L2_1, L3_1
  A0_1._bUseCustomInteractivityControl = A1_1
  if not A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1._CheckInteractive
    L2_1(L3_1)
  end
end

-- Original source =?, lines 1754-1806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_InitialSetupComponents]
IVWarehouseTemplate.InitialSetupComponents = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = CheckRunWarehouseLogic
  L1_1 = L1_1()
  if not L1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.CheckSearchState
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      return
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.EnableComponent
  L4_1 = _UPVALUE1_.ItemQuality
  L5_1 = true
  L2_1(L3_1, L4_1, L5_1)
  L3_1 = A0_1
  L2_1 = A0_1.EnableComponent
  L4_1 = _UPVALUE1_.ItemIcon
  L5_1 = true
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.CommonWidget
  L3_1 = L2_1
  L2_1 = L2_1.CheckItemSingleSelect
  L4_1 = A0_1.item
  L2_1 = L2_1(L3_1, L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.SetSelected
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.StopHighlightItem
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckAllBottomLeftIconTexts
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckTopLeftTwoLineText
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckBottomRightIconText
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckBottomRightIconText2
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckShowMask
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckInteractive
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckItemUseAnim
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckMouseCursor
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._ShowCompareIcon
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._ShowItemTips
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.CheckIsShowDownLoadComp
  L3_1(L4_1)
  if not L1_1 then
    L3_1 = CheckRunCollectionRoomLootingLogic
    L3_1 = L3_1()
    if not L3_1 then
      goto lbl_64
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1._CheckBottomRightSellPrice
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckMultiMode
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckItemCanSell
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckTopRightIconText
  L3_1(L4_1)
  ::lbl_64::
  if not L1_1 then
    L4_1 = A0_1
    L3_1 = A0_1._CheckItemMarked
    L3_1(L4_1)
    L4_1 = A0_1
    L3_1 = A0_1._CheckItemMarkedByLooting
    L3_1(L4_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1._CheckNeedPermanentHighLight
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckScrollAndHighLight
  L3_1(L4_1)
  L3_1 = _UPVALUE2_.IsHD
  L3_1 = L3_1()
  if not L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.ShowOrHideCommonHoverBg
    L5_1 = false
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 1808-1819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckScrollAndHighLight]
IVWarehouseTemplate.CheckScrollAndHighLight = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.GetItemScrollCmd
  L1_1, L2_1 = L1_1(L2_1)
  L3_1 = A0_1.item
  if L3_1 then
    L3_1 = A0_1.item
    if L3_1 == L1_1 then
      L3_1 = isvalid
      L4_1 = L2_1
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L4_1 = L2_1
        L3_1 = L2_1.EndInertialScrolling
        L3_1(L4_1)
        L4_1 = L2_1
        L3_1 = L2_1.ScrollWidgetIntoView
        L5_1 = A0_1
        L6_1 = true
        L7_1 = _UPVALUE1_.IntoView
        L3_1(L4_1, L5_1, L6_1, L7_1)
        L3_1 = L2_1.OnScrollEnd
        L4_1 = L3_1
        L3_1 = L3_1.Add
        
        function L5_1()
          local L0_2, L1_2
          L0_2 = A0_1
          L1_2 = L0_2
          L0_2 = L0_2.HighlightItem
          L0_2(L1_2)
          L0_2 = Module
          L0_2 = L0_2.CommonWidget
          L1_2 = L0_2
          L0_2 = L0_2.RemoveItemScrollCmd
          L0_2(L1_2)
        end
        
        L3_1 = L3_1(L4_1, L5_1)
        L4_1 = Module
        L4_1 = L4_1.CommonWidget
        L5_1 = L4_1
        L4_1 = L4_1.SetScrollEndHandle
        L6_1 = L3_1
        L4_1(L5_1, L6_1)
      end
    end
  end
end

-- Original source =?, lines 1821-1845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_InitDefaultInteractive]
IVWarehouseTemplate.InitDefaultInteractive = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = SyncWarehouseIVInteractive
  L2_1 = A0_1
  L3_1 = true
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.SyncSlotParentInteractive
  L1_1(L2_1)
end

-- Original source =?, lines 1858-1912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckBottomRightIconText]
IVWarehouseTemplate.CheckBottomRightIconText = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = A0_1.item
  if not L2_1 then
    return
  end
  L2_1 = Module
  L2_1 = L2_1.CommonWidget
  L3_1 = L2_1
  L2_1 = L2_1.GetIsItemShowPrice
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1.item
  if L3_1 then
    L3_1 = A0_1.item
    L4_1 = L3_1
    L3_1 = L3_1.IsWeapon
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = _UPVALUE1_.CheckRunCollectionRoomLootingLogic
      L3_1 = L3_1()
    end
  end
  if L2_1 or L3_1 then
    L5_1 = A0_1
    L4_1 = A0_1.EnableComponent
    L6_1 = _UPVALUE2_.BottomRightIconText
    L7_1 = false
    L4_1(L5_1, L6_1, L7_1)
  else
    L5_1 = A0_1
    L4_1 = A0_1.EnableComponent
    L6_1 = _UPVALUE2_.BottomRightIconText
    L7_1 = true
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = A0_1.item
    L5_1 = L4_1
    L4_1 = L4_1.GetFeature
    L4_1 = L4_1(L5_1)
    L5_1 = A0_1.item
    L6_1 = L5_1
    L5_1 = L5_1.GetFeatureType
    L5_1 = L5_1(L6_1)
    L6_1 = Module
    L6_1 = L6_1.CommonWidget
    L7_1 = L6_1
    L6_1 = L6_1.GetIsItemShowWeight
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L6_1 = A0_1._wtBottomRightIconText
      L7_1 = L6_1
      L6_1 = L6_1.SetStyle
      L8_1 = _UPVALUE3_.EIVIconTextStyle
      L8_1 = L8_1.Weight
      L6_1(L7_1, L8_1)
    else
      L6_1 = EFeatureType
      L6_1 = L6_1.Weapon
      if L5_1 == L6_1 then
        L6_1 = A0_1.item
        L7_1 = L6_1
        L6_1 = L6_1.IsCollectionCabinetItem
        L6_1 = L6_1(L7_1)
        if not L6_1 then
          L6_1 = A0_1._wtBottomRightIconText
          L7_1 = L6_1
          L6_1 = L6_1.SetStyle
          L8_1 = _UPVALUE3_.EIVIconTextStyle
          L8_1 = L8_1.WeaponAmmo
          L6_1(L7_1, L8_1)
        end
      else
        L6_1 = EFeatureType
        L6_1 = L6_1.Equipment
        if L5_1 == L6_1 then
          L6_1 = L4_1
          L8_1 = L6_1
          L7_1 = L6_1.IsHelmet
          L7_1 = L7_1(L8_1)
          if not L7_1 then
            L8_1 = L6_1
            L7_1 = L6_1.IsBreastPlate
            L7_1 = L7_1(L8_1)
            if not L7_1 then
              goto lbl_84
            end
          end
          L7_1 = A0_1._wtBottomRightIconText
          L8_1 = L7_1
          L7_1 = L7_1.SetStyle
          L9_1 = _UPVALUE3_.EIVIconTextStyle
          L9_1 = L9_1.Durability
          L7_1(L8_1, L9_1)
          goto lbl_174
          ::lbl_84::
          L8_1 = L6_1
          L7_1 = L6_1.IsBag
          L7_1 = L7_1(L8_1)
          if not L7_1 then
            L8_1 = L6_1
            L7_1 = L6_1.IsChestHanging
            L7_1 = L7_1(L8_1)
            if not L7_1 then
              goto lbl_98
            end
          end
          L7_1 = A0_1._wtBottomRightIconText
          L8_1 = L7_1
          L7_1 = L7_1.SetStyle
          L9_1 = _UPVALUE3_.EIVIconTextStyle
          L9_1 = L9_1.BagCapacityExtend
          L7_1(L8_1, L9_1)
          goto lbl_174
          ::lbl_98::
          L8_1 = L6_1
          L7_1 = L6_1.IsSafeBox
          L7_1 = L7_1(L8_1)
          if not L7_1 then
            L8_1 = L6_1
            L7_1 = L6_1.IsKeyChain
            L7_1 = L7_1(L8_1)
            if not L7_1 then
              goto lbl_112
            end
          end
          L7_1 = A0_1._wtBottomRightIconText
          L8_1 = L7_1
          L7_1 = L7_1.SetStyle
          L9_1 = _UPVALUE3_.EIVIconTextStyle
          L9_1 = L9_1.Countdown
          L7_1(L8_1, L9_1)
          goto lbl_174
          ::lbl_112::
          L7_1 = A0_1._wtBottomRightIconText
          L8_1 = L7_1
          L7_1 = L7_1.SetStyle
          L9_1 = _UPVALUE3_.EIVIconTextStyle
          L9_1 = L9_1.None
          L7_1(L8_1, L9_1)
        else
          L6_1 = EFeatureType
          L6_1 = L6_1.Health
          if L5_1 == L6_1 then
            L6_1 = L4_1
            if L6_1 then
              L8_1 = L6_1
              L7_1 = L6_1.GetDurabilityMaxValue
              L7_1 = L7_1(L8_1)
              if 0 < L7_1 then
                L7_1 = A0_1._wtBottomRightIconText
                L8_1 = L7_1
                L7_1 = L7_1.SetStyle
                L9_1 = _UPVALUE3_.EIVIconTextStyle
                L9_1 = L9_1.UseNum
                L7_1(L8_1, L9_1)
            end
            else
              L7_1 = A0_1._wtBottomRightIconText
              L8_1 = L7_1
              L7_1 = L7_1.SetStyle
              L9_1 = _UPVALUE3_.EIVIconTextStyle
              L9_1 = L9_1.Stack
              L7_1(L8_1, L9_1)
            end
          else
            L6_1 = EFeatureType
            L6_1 = L6_1.Default
            if L5_1 == L6_1 then
              L7_1 = L4_1
              L6_1 = L4_1.IsRedEnvelope
              L6_1 = L6_1(L7_1)
              if L6_1 then
                L6_1 = A0_1._wtBottomRightIconText
                L7_1 = L6_1
                L6_1 = L6_1.SetStyle
                L8_1 = _UPVALUE3_.EIVIconTextStyle
                L8_1 = L8_1.RedEnvelope
                L6_1(L7_1, L8_1)
            end
            else
              L6_1 = EFeatureType
              L6_1 = L6_1.Default
              if L5_1 == L6_1 then
                L7_1 = L4_1
                L6_1 = L4_1.IsPokerBoxItem
                L6_1 = L6_1(L7_1)
                if L6_1 then
                  L6_1 = A0_1._wtBottomRightIconText
                  L7_1 = L6_1
                  L6_1 = L6_1.SetStyle
                  L8_1 = _UPVALUE3_.EIVIconTextStyle
                  L8_1 = L8_1.PokerBox
                  L6_1(L7_1, L8_1)
              end
              else
                L6_1 = A0_1._wtBottomRightIconText
                L7_1 = L6_1
                L6_1 = L6_1.SetStyle
                L8_1 = _UPVALUE3_.EIVIconTextStyle
                L8_1 = L8_1.Stack
                L6_1(L7_1, L8_1)
              end
            end
          end
        end
      end
    end
    ::lbl_174::
    if A1_1 then
      L7_1 = A0_1
      L6_1 = A0_1.RefreshComponent
      L8_1 = _UPVALUE2_.BottomRightIconText
      L6_1(L7_1, L8_1)
    end
  end
end

-- Original source =?, lines 1914-1955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckBottomRightIconText2]
IVWarehouseTemplate.CheckBottomRightIconText2 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_1._wtBottomRightIconText2
    L2_2 = L1_2
    L1_2 = L1_2.SetStyle
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    L1_2 = A0_1
    L2_2 = L1_2
    L1_2 = L1_2.EnableComponent
    L3_2 = BottomRightIconText2
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_1._wtBottomRightIconText2
    L2_2 = L1_2
    L1_2 = L1_2.RefreshComponent
    L1_2(L2_2)
  end

  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L3_1 = L2_1
    L2_1 = L2_1.IsBullet
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = _UPVALUE1_.CheckRunWarehouseLogic
      L2_1 = L2_1()
      if L2_1 then
        goto lbl_96
      end
      L2_1 = _UPVALUE1_.bIsInCollectionRoom
      if L2_1 then
        goto lbl_96
      end
      L2_1 = A0_1.item
      L3_1 = L2_1
      L2_1 = L2_1.GetRemainingCooldown
      L2_1 = L2_1(L3_1)
      if not (0 < L2_1) then
        goto lbl_96
      end
      L3_1 = L1_1
      L4_1 = _UPVALUE2_.EIVIconTextStyle
      L4_1 = L4_1.BulletCoolDown
      L3_1(L4_1)
      L3_1 = A0_1.item
      L3_1 = L3_1.InSlot
      if L3_1 then
        L3_1 = A0_1.item
        L3_1 = L3_1.InSlot
        L3_1 = L3_1.SlotType
        L4_1 = _UPVALUE3_.ESlotType
        L4_1 = L4_1.SafeBoxContainer
        if L3_1 == L4_1 then
          L4_1 = A0_1
          L3_1 = A0_1._CancelBulletCoolDownTimer
          L3_1(L4_1)
      end
      else
        L3_1 = A0_1.item
        L4_1 = L3_1
        L3_1 = L3_1.GetCooldownEndTimestamp
        L3_1 = L3_1(L4_1)
        L4_1 = A0_1._coolDownTimestamp
        if L4_1 == L3_1 then
          L4_1 = A0_1._coolDownTimer
          if L4_1 then
            goto lbl_60
          end
        end
        L5_1 = A0_1
        L4_1 = A0_1._CancelBulletCoolDownTimer
        L4_1(L5_1)
        L4_1 = _UPVALUE3_.Timer
        L4_1 = L4_1.DelayCall
        L5_1 = L2_1
        L6_1 = A0_1._CancelBulletCoolDownTimer
        L7_1 = A0_1
        L8_1 = true
        L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
        A0_1._coolDownTimer = L4_1
        A0_1._coolDownTimestamp = L3_1
      end
      ::lbl_60::
      return
    else
      L2_1 = A0_1.item
      L3_1 = L2_1
      L2_1 = L2_1.IsWeapon
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = _UPVALUE3_.Module
        L2_1 = L2_1.CommonWidget
        L3_1 = L2_1
        L2_1 = L2_1.GetIsItemShowPrice
        L2_1 = L2_1(L3_1)
        L3_1 = _UPVALUE1_.CheckRunCollectionRoomLootingLogic
        L3_1 = L3_1()
        if not L2_1 and not L3_1 then
          L4_1 = A0_1.item
          L5_1 = L4_1
          L4_1 = L4_1.IsCollectionCabinetItem
          L4_1 = L4_1(L5_1)
          if not L4_1 then
            L4_1 = _UPVALUE4_.HasDualClipMagByPropinfo
            L5_1 = A0_1.item
            L6_1 = L5_1
            L5_1 = L5_1.GetRawPropInfo
            L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1)
            L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
            if L4_1 then
              L6_1 = A0_1
              L5_1 = A0_1._CancelBulletCoolDownTimer
              L5_1(L6_1)
              L5_1 = L1_1
              L6_1 = _UPVALUE2_.EIVIconTextStyle
              L6_1 = L6_1.SubWeaponAmmo
              L5_1(L6_1)
              return
            end
          end
        end
      end
    end
  end
  ::lbl_96::
  L3_1 = A0_1
  L2_1 = A0_1._CancelBulletCoolDownTimer
  L4_1 = true
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1957-1967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CancelBulletCoolDownTimer]
IVWarehouseTemplate.CancelBulletCoolDownTimer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = false
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = A0_1._coolDownTimer
  if L2_1 then
    L2_1 = Timer
    L2_1 = L2_1.CancelDelay
    L3_1 = A0_1._coolDownTimer
    L2_1(L3_1)
    A0_1._coolDownTimer = nil
  end
  A0_1._coolDownTimestamp = 0
  if A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = _UPVALUE1_.BottomRightIconText2
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 1969-2057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckShowDoubleClickHint]
IVWarehouseTemplate.CheckShowDoubleClickHint = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = A0_1
  L1_1 = A0_1.EnableComponent
  L3_1 = TipMask
  L4_1 = false
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1.CancelDelayDisableCompTimer
  L3_1 = TipMask
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.bHandleDoubleClick
  if L1_1 then
    L1_1 = A0_1._bShouldShowDoubleClickHint
    if L1_1 then
      goto lbl_16
    end
  end
  L1_1 = false
  do return L1_1 end
  ::lbl_16::
  L1_1 = _UPVALUE1_.CheckIsDIYCabinetPanel
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE1_.CheckIsWeaponRackPanel
    L1_1 = L1_1()
    if not L1_1 then
      goto lbl_26
    end
  end
  L1_1 = false
  do return L1_1 end
  ::lbl_26::
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.IsInMultiSelectedMode
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = A0_1._bShowDoubleClickEffectHint
    if L1_1 ~= false then
      L1_1 = _UPVALUE2_.Module
      L1_1 = L1_1.CommonWidget
      L2_1 = L1_1
      L1_1 = L1_1.GetIsItemShowDoubleClickHint
      L1_1 = L1_1(L2_1)
      if L1_1 ~= false then
        goto lbl_43
      end
    end
  end
  L1_1 = false
  do return L1_1 end
  ::lbl_43::
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.CommonWidget
    L2_1 = L1_1
    L1_1 = L1_1.CheckItemSingleSelect
    L3_1 = A0_1.item
    L1_1 = L1_1(L2_1, L3_1)
    if not L1_1 then
      L1_1 = _UPVALUE2_.Module
      L1_1 = L1_1.CommonWidget
      L2_1 = L1_1
      L1_1 = L1_1.CheckItemInGameSelect
      L3_1 = A0_1.item
      L1_1 = L1_1(L2_1, L3_1)
      if not L1_1 then
        goto lbl_62
      end
    end
  end
  L1_1 = false
  do return L1_1 end
  ::lbl_62::
  L1_1 = A0_1.item
  L1_1 = L1_1.InSlot
  if not L1_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.CommonWidget
  L3_1 = L2_1
  L2_1 = L2_1.IsAuctionMode
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = _UPVALUE1_.CheckRunWarehouseLogic
  L2_1 = L2_1()
  L3_1 = nil
  if L2_1 then
    L4_1 = A0_1.item
    L5_1 = L4_1
    L4_1 = L4_1.IsInDepository
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = A0_1.item
      L5_1 = L4_1
      L4_1 = L4_1.GetFeature
      L6_1 = _UPVALUE2_.EFeatureType
      L6_1 = L6_1.Equipment
      L4_1 = L4_1(L5_1, L6_1)
      L5_1 = A0_1.item
      L6_1 = L5_1
      L5_1 = L5_1.IsEquipableItem
      L5_1 = L5_1(L6_1)
      if not L5_1 then
        if not L4_1 then
          goto lbl_108
        end
        L6_1 = L4_1
        L5_1 = L4_1.IsExtendItem
        L5_1 = L5_1(L6_1)
        if not L5_1 then
          goto lbl_108
        end
      end
      L5_1 = _UPVALUE2_.Module
      L5_1 = L5_1.Inventory
      L5_1 = L5_1.Config
      L5_1 = L5_1.Loc
      L3_1 = L5_1.DoubleClick2Equip
      goto lbl_197
      ::lbl_108::
      L5_1 = _UPVALUE2_.Module
      L5_1 = L5_1.Inventory
      L5_1 = L5_1.Config
      L5_1 = L5_1.Loc
      L3_1 = L5_1.DoubleClick2Carry
    else
      L4_1 = L1_1.SlotType
      L5_1 = _UPVALUE2_.ESlotType
      L5_1 = L5_1.SafeBox
      if L4_1 ~= L5_1 then
        L4_1 = L1_1.SlotType
        L5_1 = _UPVALUE2_.ESlotType
        L5_1 = L5_1.KeyChain
        if L4_1 == L5_1 then
        else
          L4_1 = A0_1.item
          L5_1 = L4_1
          L4_1 = L4_1.IsEquipped
          L4_1 = L4_1(L5_1)
          if L4_1 then
            L4_1 = _UPVALUE2_.Module
            L4_1 = L4_1.Inventory
            L4_1 = L4_1.Config
            L4_1 = L4_1.Loc
            L3_1 = L4_1.DoubleClick2UnEquip
          else
            L4_1 = _UPVALUE2_.Module
            L4_1 = L4_1.Inventory
            L4_1 = L4_1.Config
            L4_1 = L4_1.Loc
            L3_1 = L4_1.DoubleClick2BackToDepos
          end
        end
      end
    end
  else
    L4_1 = A0_1.item
    if L4_1 then
      L4_1 = A0_1.item
      L4_1 = L4_1.InSlot
      if L4_1 then
        L4_1 = A0_1.item
        L4_1 = L4_1.InSlot
        L5_1 = L4_1
        L4_1 = L4_1.IsKeyContainerSlot
        L4_1 = L4_1(L5_1)
        if L4_1 then
          L4_1 = false
          return L4_1
        end
        L4_1 = A0_1.item
        L4_1 = L4_1.InSlot
        L4_1 = L4_1.SlotType
        L5_1 = _UPVALUE2_.ESlotType
        L5_1 = L5_1.KeyChain
        if L4_1 ~= L5_1 then
          L4_1 = A0_1.item
          L4_1 = L4_1.InSlot
          L4_1 = L4_1.SlotType
          L5_1 = _UPVALUE2_.ESlotType
          L5_1 = L5_1.SafeBox
          if L4_1 ~= L5_1 then
            goto lbl_173
          end
        end
        L4_1 = false
        return L4_1
      end
    end
    ::lbl_173::
    L4_1 = _UPVALUE2_.Server
    L4_1 = L4_1.LootingServer
    L5_1 = L4_1
    L4_1 = L4_1.GetCurrentSelectorData
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L6_1 = L1_1
      L5_1 = L1_1.GetSlotGroup
      L5_1 = L5_1(L6_1)
      L6_1 = _UPVALUE2_.ESlotGroup
      L6_1 = L6_1.Player
      if L5_1 == L6_1 then
        L6_1 = _UPVALUE2_.Module
        L6_1 = L6_1.Inventory
        L6_1 = L6_1.Config
        L6_1 = L6_1.Loc
        L3_1 = L6_1.DoubleClick2Remove
      else
        L6_1 = _UPVALUE2_.Module
        L6_1 = L6_1.Inventory
        L6_1 = L6_1.Config
        L6_1 = L6_1.Loc
        L3_1 = L6_1.DoubleClick2PickUp
      end
    else
    end
  end
  ::lbl_197::
  if L3_1 then
    L5_1 = A0_1
    L4_1 = A0_1.FindOrAdd
    L6_1 = TipMask
    L7_1 = _UPVALUE2_.UIName2ID
    L7_1 = L7_1.IVTipMaskComponent
    L8_1 = _UPVALUE3_.MaskLayer
    L9_1 = nil
    L10_1 = true
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
    L6_1 = A0_1
    L5_1 = A0_1.EnableComponent
    L7_1 = TipMask
    L8_1 = true
    L5_1(L6_1, L7_1, L8_1)
    if L4_1 then
      L6_1 = A0_1
      L5_1 = A0_1.SetDelayDisableCompTimer
      L7_1 = TipMask
      L9_1 = L4_1
      L8_1 = L4_1.PlayTipOnce
      L10_1 = L3_1
      L8_1 = L8_1(L9_1, L10_1)
      L9_1 = true
      L5_1(L6_1, L7_1, L8_1, L9_1)
    end
    L5_1 = true
    return L5_1
  else
    L4_1 = false
    return L4_1
  end
end

-- Original source =?, lines 2075-2125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CheckIsShowDownLoadComp]
IVWarehouseTemplate.CheckIsShowDownLoadComp = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.id
    if L1_1 then
      goto lbl_9
    end
  end
  L1_1 = nil
  ::lbl_9::
  if not L1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = TopRightDownload
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L2_1 = L2_1.itemMainType
  end
  L3_1 = _UPVALUE1_.EItemType
  L3_1 = L3_1.Weapon
  L3_1 = L2_1 == L3_1
  if not L3_1 then
    L5_1 = A0_1
    L4_1 = A0_1.EnableComponent
    L6_1 = TopRightDownload
    L7_1 = false
    L4_1(L5_1, L6_1, L7_1)
    return
  end
  L4_1 = true
  L5_1 = {}
  L6_1 = A0_1.item
  if L6_1 then
    L6_1 = A0_1.item
    L6_1 = L6_1.GetRawDescObj
    if L6_1 then
      L6_1 = A0_1.item
      L7_1 = L6_1
      L6_1 = L6_1.GetRawDescObj
      L6_1 = L6_1(L7_1)
      if L6_1 then
        goto lbl_53
      end
    end
  end
  L6_1 = nil
  ::lbl_53::
  if L6_1 then
    L7_1 = _UPVALUE2_.GetAllEquippedPartItemIDs
    L8_1 = L6_1
    L7_1 = L7_1(L8_1)
    if L7_1 then
      goto lbl_61
    end
  end
  L7_1 = nil
  ::lbl_61::
  if L7_1 then
    L8_1 = _UPVALUE1_.ipairs
    L9_1 = L7_1
    L8_1, L9_1, L10_1 = L8_1(L9_1)
    for L11_1, L12_1 in L8_1, L9_1, L10_1 do
      L13_1 = _UPVALUE1_.table
      L13_1 = L13_1.insert
      L14_1 = L5_1
      L15_1 = L12_1
      L13_1(L14_1, L15_1)
    end
  end
  L8_1 = _UPVALUE1_.table
  L8_1 = L8_1.insert
  L9_1 = L5_1
  L10_1 = L1_1
  L8_1(L9_1, L10_1)
  L8_1 = _UPVALUE1_.LiteDownloadManager
  L9_1 = L8_1
  L8_1 = L8_1.GetModuleStateInfoByItemIDs
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = _UPVALUE1_.pairs
  L10_1 = L8_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    if L13_1 ~= 1 then
      L4_1 = false
      break
    end
  end
  if L4_1 then
    L10_1 = A0_1
    L9_1 = A0_1.EnableComponent
    L11_1 = TopRightDownload
    L12_1 = false
    L9_1(L10_1, L11_1, L12_1)
    return
  end
  L10_1 = A0_1
  L9_1 = A0_1.FindOrAdd
  L11_1 = TopRightDownload
  L12_1 = _UPVALUE1_.UIName2ID
  L12_1 = L12_1.IVTextIconComponent
  L13_1 = _UPVALUE3_.TopRight
  L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
  L11_1 = L9_1
  L10_1 = L9_1.SetStyle
  L12_1 = _UPVALUE4_.EIVIconTextStyle
  L12_1 = L12_1.WeaponDownload
  L10_1(L11_1, L12_1)
  L11_1 = A0_1
  L10_1 = A0_1.EnableComponent
  L12_1 = TopRightDownload
  L13_1 = true
  L10_1(L11_1, L12_1, L13_1)
end

-- Original source =?, lines 2127-2176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckTopRightWeaponBP]
IVWarehouseTemplate.CheckTopRightWeaponBP = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L2_1 = L1_1
    L1_1 = L1_1.GetFeature
    L3_1 = EFeatureType
    L3_1 = L3_1.Weapon
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      goto lbl_12
    end
  end
  L1_1 = nil
  ::lbl_12::
  if not L1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = _UPVALUE1_.TopRightWeaponBP
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetWeaponSkinID
  L4_1 = A0_1.item
  L4_1 = L4_1.gid
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 ~= 0 then
    L4_1 = A0_1
    L3_1 = A0_1.FindOrAdd
    L5_1 = _UPVALUE1_.TopRightWeaponBP
    L6_1 = UIName2ID
    L6_1 = L6_1.IVWeaponBPComponent
    L7_1 = _UPVALUE2_.TopRight
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
    L5_1 = L3_1
    L4_1 = L3_1.SetWeaponSkinID
    L6_1 = L2_1
    L4_1(L5_1, L6_1)
    L5_1 = L3_1
    L4_1 = L3_1.SetShowStyle
    L6_1 = _UPVALUE3_.EIVWeaponBPShowStyle
    L6_1 = L6_1.EquippedBp
    L4_1(L5_1, L6_1)
    L5_1 = A0_1
    L4_1 = A0_1.EnableComponent
    L6_1 = _UPVALUE1_.TopRightWeaponBP
    L7_1 = true
    L4_1(L5_1, L6_1, L7_1)
  else
    L4_1 = A0_1
    L3_1 = A0_1.EnableComponent
    L5_1 = _UPVALUE1_.TopRightWeaponBP
    L6_1 = false
    L3_1(L4_1, L5_1, L6_1)
  end
end

-- Original source =?, lines 2178-2185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckTopLeftItemName]
IVWarehouseTemplate.CheckTopLeftItemName = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L2_1 = L1_1
    L1_1 = L1_1.GetFeatureType
    L1_1 = L1_1(L2_1)
    if L1_1 then
      goto lbl_11
    end
  end
  L1_1 = EFeatureType
  L1_1 = L1_1.None
  ::lbl_11::
  L2_1 = EFeatureType
  L2_1 = L2_1.Weapon
  if L1_1 ~= L2_1 then
    L2_1 = EFeatureType
    L2_1 = L2_1.Bullet
    if L1_1 ~= L2_1 then
      goto lbl_22
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1._CheckTopLeftTwoLineText
  L2_1(L3_1)
  goto lbl_24
  ::lbl_22::
  L3_1 = A0_1
  L2_1 = A0_1._CheckTopLeftIconText
  L2_1(L3_1)
  ::lbl_24::
end

-- Original source =?, lines 2187-2211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckTopLeftIconText]
IVWarehouseTemplate.CheckTopLeftIconText = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L2_1 = L1_1
    L1_1 = L1_1.GetFeatureType
    L1_1 = L1_1(L2_1)
    if L1_1 then
      goto lbl_11
    end
  end
  L1_1 = EFeatureType
  L1_1 = L1_1.None
  ::lbl_11::
  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L2_1 = L2_1.InSlot
    if L2_1 then
      goto lbl_19
    end
  end
  L2_1 = nil
  ::lbl_19::
  L3_1 = A0_1.item
  if L3_1 then
    L3_1 = A0_1.item
    L3_1 = L3_1.shortName
    if L3_1 then
      goto lbl_27
    end
  end
  L3_1 = ""
  ::lbl_27::
  L4_1 = A0_1.item
  if L4_1 then
    L4_1 = Server
    L4_1 = L4_1.InventoryServer
    L5_1 = L4_1
    L4_1 = L4_1.GetWeaponSkinID
    L6_1 = A0_1.item
    L6_1 = L6_1.gid
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 then
      goto lbl_39
    end
  end
  L4_1 = nil
  ::lbl_39::
  L5_1 = true
  if L2_1 then
    L7_1 = L2_1
    L6_1 = L2_1.IsEquipableSlot
    L6_1 = L6_1(L7_1)
    L5_1 = not L6_1
  end
  if not L5_1 then
    L7_1 = A0_1
    L6_1 = A0_1.EnableComponent
    L8_1 = _UPVALUE1_.TopLeftIconText
    L9_1 = false
    L6_1(L7_1, L8_1, L9_1)
    return
  end
  if L2_1 then
    L6_1 = L2_1.SlotType
    L7_1 = ESlotType
    L7_1 = L7_1.SafeBox
    if L6_1 == L7_1 then
      L7_1 = A0_1
      L6_1 = A0_1.FindOrAdd
      L8_1 = _UPVALUE1_.TopLeftIconText
      L9_1 = UIName2ID
      L9_1 = L9_1.IVTextIconComponent
      L10_1 = _UPVALUE2_.TopLeft
      L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
      L8_1 = L6_1
      L7_1 = L6_1.SetStyle
      L9_1 = _UPVALUE3_.EIVIconTextStyle
      L9_1 = L9_1.IsEquippedSafebox
      L7_1(L8_1, L9_1)
      L8_1 = A0_1
      L7_1 = A0_1.EnableComponent
      L9_1 = _UPVALUE1_.TopLeftIconText
      L10_1 = true
      L7_1(L8_1, L9_1, L10_1)
  end
  else
    L7_1 = A0_1
    L6_1 = A0_1.EnableComponent
    L8_1 = _UPVALUE1_.TopLeftIconText
    L9_1 = false
    L6_1(L7_1, L8_1, L9_1)
  end
end

-- Original source =?, lines 2213-2236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckTopLeftTwoLineText]
IVWarehouseTemplate.CheckTopLeftTwoLineText = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
    if L1_1 then
      goto lbl_9
    end
  end
  L1_1 = nil
  ::lbl_9::
  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L2_1 = L2_1.shortName
    if L2_1 then
      goto lbl_17
    end
  end
  L2_1 = ""
  ::lbl_17::
  L3_1 = A0_1.item
  if L3_1 then
    L3_1 = Server
    L3_1 = L3_1.InventoryServer
    L4_1 = L3_1
    L3_1 = L3_1.GetWeaponSkinID
    L5_1 = A0_1.item
    L5_1 = L5_1.gid
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      goto lbl_29
    end
  end
  L3_1 = nil
  ::lbl_29::
  L4_1 = true
  if L1_1 then
    L6_1 = L1_1
    L5_1 = L1_1.IsMainWeaponSlot
    L5_1 = L5_1(L6_1)
    L6_1 = L1_1
    L5_1 = L1_1.IsEquipSafeBoxAndKeyChain
    L5_1 = L5_1(L6_1)
    L5_1 = A0_1.item
    L6_1 = L5_1
    L5_1 = L5_1.IsCollectionCabinetItem
    L5_1 = L5_1(L6_1)
    L4_1 = not L5_1 and L4_1
  end
  if L4_1 then
    L5_1 = string
    L5_1 = L5_1.isempty
    L6_1 = L2_1
    L5_1 = L5_1(L6_1)
    if not L5_1 then
      L5_1 = nil
      L6_1 = A0_1.item
      if L6_1 then
        L6_1 = A0_1.item
        L6_1 = L6_1.shortNameSec
        if L6_1 then
          goto lbl_64
          L5_1 = L6_1 or L5_1
        end
      end
      L5_1 = ""
      ::lbl_64::
      L7_1 = A0_1
      L6_1 = A0_1.FindOrAdd
      L8_1 = _UPVALUE1_.TopLeftTwoLineText
      L9_1 = UIName2ID
      L9_1 = L9_1.IVTwoLinesTitleComponent
      L10_1 = _UPVALUE2_.Top
      L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
      L8_1 = L6_1
      L7_1 = L6_1.SetTwoLineText
      L9_1 = L2_1
      L10_1 = L5_1
      L7_1(L8_1, L9_1, L10_1)
      L8_1 = A0_1
      L7_1 = A0_1.EnableComponent
      L9_1 = _UPVALUE1_.TopLeftTwoLineText
      L10_1 = true
      L7_1(L8_1, L9_1, L10_1)
  end
  else
    L6_1 = A0_1
    L5_1 = A0_1.EnableComponent
    L7_1 = _UPVALUE1_.TopLeftTwoLineText
    L8_1 = false
    L5_1(L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 2238-2300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckAllBottomLeftIconTexts]
IVWarehouseTemplate.CheckAllBottomLeftIconTexts = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = {}
  L2_1 = Module
  L2_1 = L2_1.CommonWidget
  L3_1 = L2_1
  L2_1 = L2_1.GetIsItemShowWeight
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = {}
    L4_1 = _UPVALUE1_.EIVIconTextStyle
    L4_1 = L4_1.StashExpire
    L5_1 = _UPVALUE1_.EIVIconTextStyle
    L5_1 = L5_1.Binding
    L6_1 = _UPVALUE1_.EIVIconTextStyle
    L6_1 = L6_1.Fallout
    L7_1 = _UPVALUE1_.EIVIconTextStyle
    L7_1 = L7_1.SafeboxUnCarryable
    L8_1 = _UPVALUE1_.EIVIconTextStyle
    L8_1 = L8_1.PoorWeapon
    L9_1 = _UPVALUE1_.EIVIconTextStyle
    L9_1 = L9_1.BulletHint
    L3_1[1] = L4_1
    L3_1[2] = L5_1
    L3_1[3] = L6_1
    L3_1[4] = L7_1
    L3_1[5] = L8_1
    L3_1[6] = L9_1
    
    function L4_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
      L1_2 = A0_1.item
      if not L1_2 then
        L1_2 = false
        return L1_2
      end
      L1_2 = _UPVALUE1_.EIVIconTextStyle
      L1_2 = L1_2.StashExpire
      if A0_2 == L1_2 then
        L1_2 = A0_1.item
        if L1_2 then
          L1_2 = A0_1.item
          L1_2 = L1_2.id
        end
        L2_2 = _UPVALUE2_.GetMainTypeById
        L3_2 = L1_2
        L2_2 = L2_2(L3_2)
        L3_2 = EItemType
        L3_2 = L3_2.Receiver
        L3_2 = L2_2 == L3_2
        if L3_2 then
          L4_2 = A0_1.item
          L5_2 = L4_2
          L4_2 = L4_2.GetRawPropInfo
          L4_2 = L4_2(L5_2)
          L5_2 = _UPVALUE4_.HasExpirationPart
          L6_2 = L4_2
          return L5_2(L6_2)
        else
          L4_2 = A0_1.item
          L5_2 = L4_2
          L4_2 = L4_2.IsExpiredItem
          return L4_2(L5_2)
        end
      else
        L1_2 = _UPVALUE1_.EIVIconTextStyle
        L1_2 = L1_2.Binding
        if A0_2 == L1_2 then
          L1_2 = A0_1.item
          L2_2 = L1_2
          L1_2 = L1_2.CheckItemLocked
          L1_2 = L1_2(L2_2)
          if not L1_2 then
            L1_2 = A0_1.item
            L2_2 = L1_2
            L1_2 = L1_2.CheckIsTeammateBind
            L1_2 = L1_2(L2_2)
            if not L1_2 then
              L1_2 = A0_1.item
              L2_2 = L1_2
              L1_2 = L1_2.CheckIsBind
              L1_2 = L1_2(L2_2)
            end
          end
          return L1_2
        else
          L1_2 = _UPVALUE1_.EIVIconTextStyle
          L1_2 = L1_2.Fallout
          if A0_2 == L1_2 then
            L1_2 = A0_1.item
            L2_2 = L1_2
            L1_2 = L1_2.GetFalloutType
            L1_2 = L1_2(L2_2)
            L1_2 = 0 < L1_2
            return L1_2
          else
            L1_2 = _UPVALUE1_.EIVIconTextStyle
            L1_2 = L1_2.SafeboxUnCarryable
            if A0_2 == L1_2 then
              L1_2 = A0_1.item
              L2_2 = L1_2
              L1_2 = L1_2.IsInGameUnCarryableToSafeBoxItem
              return L1_2(L2_2)
            else
              L1_2 = _UPVALUE1_.EIVIconTextStyle
              L1_2 = L1_2.PoorWeapon
              if A0_2 == L1_2 then
                L1_2 = A0_1.item
                L2_2 = L1_2
                L1_2 = L1_2.CheckIsPoorWeapon
                return L1_2(L2_2)
              else
                L1_2 = _UPVALUE1_.EIVIconTextStyle
                L1_2 = L1_2.BulletHint
                if A0_2 == L1_2 then
                  L1_2 = A0_1.item
                  L2_2 = L1_2
                  L1_2 = L1_2.CheckShowBulletHint
                  return L1_2(L2_2)
                end
              end
            end
          end
        end
      end
    end
    
    L5_1 = ipairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = L4_1
      L11_1 = L9_1
      L10_1 = L10_1(L11_1)
      if L10_1 then
        L10_1 = table
        L10_1 = L10_1.insert
        L11_1 = L1_1
        L12_1 = L9_1
        L10_1(L11_1, L12_1)
        L10_1 = #L1_1
        if 2 <= L10_1 then
          break
        end
      end
    end
  end
  L3_1 = {}
  L4_1 = A0_1._wtBottomLeftIconText
  L5_1 = A0_1._wtBottomLeftIconText2
  L3_1[1] = L4_1
  L3_1[2] = L5_1
  L4_1 = ipairs
  L5_1 = L3_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L9_1 = L1_1[L7_1]
    if L9_1 then
      L10_1 = L8_1
      L9_1 = L8_1.SetMainIconToBasicWhite
      L9_1(L10_1)
      L10_1 = L8_1
      L9_1 = L8_1.SetCornerStyle
      L9_1(L10_1)
      L10_1 = L8_1
      L9_1 = L8_1.SetStyle
      L11_1 = L1_1[L7_1]
      L9_1(L10_1, L11_1)
      L10_1 = L8_1
      L9_1 = L8_1.EnableComponent
      L11_1 = true
      L9_1(L10_1, L11_1)
      L10_1 = L8_1
      L9_1 = L8_1.RefreshComponent
      L9_1(L10_1)
    else
      L10_1 = L8_1
      L9_1 = L8_1.EnableComponent
      L11_1 = false
      L9_1(L10_1, L11_1)
    end
  end
end

-- Original source =?, lines 2302-2308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckBottomLeftIconText]
IVWarehouseTemplate.CheckBottomLeftIconText = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.GetIsItemShowWeight
  L1_1 = L1_1(L2_1)
  L2_1 = Module
  L2_1 = L2_1.CommonWidget
  L3_1 = L2_1
  L2_1 = L2_1.GetItemOperMode
  L2_1 = L2_1(L3_1)
  L3_1 = EItemOperaMode
  L3_1 = L3_1.SellMode
  L2_1 = L2_1 == L3_1
  L3_1 = A0_1._wtBottomLeftIconText
  L4_1 = L3_1
  L3_1 = L3_1.EnableComponent
  L5_1 = not L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2310-2372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckFalloutIcon]
IVWarehouseTemplate.CheckFalloutIcon = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = A0_1.item
  if not L1_1 then
    return
  end
  L1_1 = _ENV
  L2_1 = "---_CheckFalloutIcon get item success "
  L3_1 = A0_1.item
  L3_1 = L3_1.name
  L4_1 = "---"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = nil
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCharacter
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.isvalid
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = L2_1
    L3_1 = L2_1.GetComponentByClass
    L5_1 = _UPVALUE2_
    L3_1 = L3_1(L4_1, L5_1)
    L1_1 = L3_1
  end
  L3_1 = _ENV
  L4_1 = "---_CheckFalloutIcon get falloutComp success "
  L5_1 = L1_1
  L6_1 = "---"
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = _UPVALUE1_.isvalid
  L4_1 = L1_1
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    return
  end
  L3_1 = L1_1.FalloutItemIds
  if not L3_1 then
    L3_1 = {}
  end
  L4_1 = L1_1.PickedItemGids
  if not L4_1 then
    L4_1 = {}
  end
  L5_1 = A0_1.item
  L5_1 = L5_1.id
  L6_1 = A0_1.item
  L6_1 = L6_1.gid
  L7_1 = false
  L8_1 = _ENV
  L9_1 = "---_CheckFalloutIcon get falloutItemIds success "
  L10_1 = L3_1
  L11_1 = "---"
  L8_1(L9_1, L10_1, L11_1)
  L8_1 = _ENV
  L9_1 = "---_CheckFalloutIcon get pickedItemGids success "
  L10_1 = L4_1
  L11_1 = "---"
  L8_1(L9_1, L10_1, L11_1)
  L8_1 = _UPVALUE1_.ipairs
  L9_1 = L3_1
  L8_1, L9_1, L10_1 = L8_1(L9_1)
  for L11_1, L12_1 in L8_1, L9_1, L10_1 do
    if L12_1 == L5_1 then
      L7_1 = true
      break
    end
  end
  if not L7_1 then
    return
  end
  L8_1 = false
  L9_1 = _UPVALUE1_.ipairs
  L10_1 = L4_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    if L13_1 == L6_1 then
      L8_1 = true
      break
    end
  end
  L9_1 = ""
  if L8_1 then
    L9_1 = "PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_Radiation_Icon_0102.HUD_Radiation_Icon_0102'"
  else
    L9_1 = "PaperSprite'/Game/UI/UIAtlas/System/HUD/BakedSprite/HUD_Radiation_Icon_0101.HUD_Radiation_Icon_0101'"
  end
  L10_1 = A0_1._wtDFImage_Corners
  if L10_1 then
    L10_1 = _ENV
    L11_1 = "---_CheckFalloutIcon set _wtDFImage_Corners success----"
    L12_1 = L9_1
    L10_1(L11_1, L12_1)
    L10_1 = A0_1._wtDFImage_Corners
    L11_1 = L10_1
    L10_1 = L10_1.AsyncSetImagePath
    L12_1 = L9_1 or L12_1
    if not L9_1 then
      L12_1 = ""
    end
    L13_1 = false
    L10_1(L11_1, L12_1, L13_1)
    L10_1 = A0_1._wtDFImage_Corners
    L11_1 = L10_1
    L10_1 = L10_1.SelfHitTestInvisible
    L10_1(L11_1)
  end
end

-- Original source =?, lines 2411-2417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckIsDamagedItem]
IVWarehouseTemplate.CheckIsDamagedItem = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L2_1 = L1_1
    L1_1 = L1_1.GetFeature
    L3_1 = EFeatureType
    L3_1 = L3_1.Equipment
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      goto lbl_12
    end
  end
  L1_1 = nil
  ::lbl_12::
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.IsHelmet
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.IsBreastPlate
      L2_1 = L2_1(L3_1)
      if not L2_1 then
        goto lbl_28
      end
    end
    L2_1 = L1_1.curDurability
    L2_1 = L2_1 <= 0
    return L2_1
  end
  ::lbl_28::
end

-- Original source =?, lines 2419-2445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckBottomLeftIconText2]
IVWarehouseTemplate.CheckBottomLeftIconText2 = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = A0_1
  L1_1 = A0_1._CheckMultiModeEnabled
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.EnableComponent
    L3_1 = BottomLeftIconText2
    L4_1 = false
    L1_1(L2_1, L3_1, L4_1)
    return
  end
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L2_1 = L1_1
    L1_1 = L1_1.GetFeature
    L3_1 = _UPVALUE1_.EFeatureType
    L3_1 = L3_1.Health
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      goto lbl_21
    end
  end
  L1_1 = nil
  ::lbl_21::
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetDurabilityMaxValue
    L2_1 = L2_1(L3_1)
    if 0 < L2_1 then
      L4_1 = A0_1
      L3_1 = A0_1.FindOrAdd
      L5_1 = BottomLeftIconText2
      L6_1 = _UPVALUE1_.UIName2ID
      L6_1 = L6_1.IVTextIconComponent
      L7_1 = _UPVALUE2_.BottomLeft
      L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
      L5_1 = L3_1
      L4_1 = L3_1.SetStyle
      L6_1 = _UPVALUE3_.EIVIconTextStyle
      L6_1 = L6_1.Custom
      L4_1(L5_1, L6_1)
      L5_1 = A0_1
      L4_1 = A0_1.EnableComponent
      L6_1 = BottomLeftIconText2
      L7_1 = true
      L4_1(L5_1, L6_1, L7_1)
      L5_1 = L1_1
      L4_1 = L1_1.GetDurabilityCurValue
      L4_1 = L4_1(L5_1)
      L5_1 = _UPVALUE1_.string
      L5_1 = L5_1.format
      L6_1 = "%d/%d"
      L7_1 = L4_1
      L8_1 = L2_1
      L5_1 = L5_1(L6_1, L7_1, L8_1)
      L7_1 = L3_1
      L6_1 = L3_1.ShowTextOnly
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
    else
      L4_1 = A0_1
      L3_1 = A0_1.EnableComponent
      L5_1 = BottomLeftIconText2
      L6_1 = false
      L3_1(L4_1, L5_1, L6_1)
    end
  else
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = BottomLeftIconText2
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 2447-2462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckBottomLeftIconText4]
IVWarehouseTemplate.CheckBottomLeftIconText4 = function(A0_1)
  local L1_1
end

-- Original source =?, lines 2464-2477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckBottomRightSellPrice]
IVWarehouseTemplate.CheckBottomRightSellPrice = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = Module
  L2_1 = L2_1.CommonWidget
  L3_1 = L2_1
  L2_1 = L2_1.GetIsItemShowPrice
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1._CheckItemCanSellInMultipleMode
    L2_1 = L2_1(L3_1)
  end
  L3_1 = _UPVALUE1_.CheckRunCollectionRoomLootingLogic
  L3_1 = L3_1()
  if not L3_1 and L2_1 then
    L4_1 = A0_1
    L3_1 = A0_1.FindOrAdd
    L5_1 = _UPVALUE2_.BottomRightSellPrice
    L6_1 = UIName2ID
    L6_1 = L6_1.IVSellPriceComponent
    L7_1 = _UPVALUE3_.BottomRight
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
    L5_1 = A0_1
    L4_1 = A0_1.EnableComponent
    L6_1 = _UPVALUE2_.BottomRightSellPrice
    L7_1 = true
    L4_1(L5_1, L6_1, L7_1)
    if A1_1 then
      L5_1 = A0_1
      L4_1 = A0_1.RefreshComponent
      L6_1 = _UPVALUE2_.BottomRightSellPrice
      L4_1(L5_1, L6_1)
    end
  else
    L4_1 = A0_1
    L3_1 = A0_1.EnableComponent
    L5_1 = _UPVALUE2_.BottomRightSellPrice
    L6_1 = false
    L3_1(L4_1, L5_1, L6_1)
  end
end

-- Original source =?, lines 2479-2490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckItemUseAnim]
IVWarehouseTemplate.CheckItemUseAnim = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1.item
  if not L1_1 then
    return
  end
  L1_1 = A0_1.item
  L2_1 = L1_1
  L1_1 = L1_1.IsInUsing
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.FindOrAdd
    L3_1 = UseAnim
    L4_1 = _UPVALUE1_.UIName2ID
    L4_1 = L4_1.ItemViewUseAnim
    L5_1 = _UPVALUE2_.MaskLayer
    L6_1 = _UPVALUE3_.High
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = UseAnim
    L5_1 = true
    L2_1(L3_1, L4_1, L5_1)
  else
    L2_1 = A0_1
    L1_1 = A0_1.EnableComponent
    L3_1 = UseAnim
    L4_1 = false
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 2492-2654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckShowMask]
IVWarehouseTemplate.CheckShowMask = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L1_1 = false
  L2_1 = A0_1.item
  L3_1 = nil
  L4_1 = true
  L5_1 = false
  L6_1 = bInSettlement
  if L6_1 then
    L6_1 = CheckItemHaveTeammateBindCondition
    L7_1 = A0_1.item
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L1_1 = true
      L4_1 = false
      L5_1 = true
    end
  end
  L6_1 = A0_1._slotParent
  if L6_1 then
    L6_1 = A0_1._slotParent
    L7_1 = L6_1
    L6_1 = L6_1.GetCustomItemMaskLogic
    L6_1 = L6_1(L7_1)
    L3_1 = L6_1
    if L3_1 then
      L6_1 = L3_1
      L7_1 = L2_1
      L6_1, L7_1 = L6_1(L7_1)
      L4_1 = L7_1
      L1_1 = L6_1
      L5_1 = false
    end
  end
  if not L3_1 then
    L6_1 = CheckRunWarehouseLogic
    L6_1 = L6_1()
    if not L6_1 then
      L6_1 = L2_1 or L6_1
      if L2_1 then
        L6_1 = L2_1.InSlot
      end
      if L6_1 then
        L7_1 = _UPVALUE1_.Module
        L7_1 = L7_1.Looting
        L7_1 = L7_1.Config
        L7_1 = L7_1.SlotsNotAllowOperate
        L8_1 = L6_1.SlotType
        L7_1 = L7_1[L8_1]
        if L7_1 then
          L7_1 = L6_1.SlotType
          L8_1 = _UPVALUE1_.ESlotType
          L8_1 = L8_1.KeyChainContainer
          L1_1 = L7_1 ~= L8_1
          if L1_1 then
            L7_1 = L6_1.SlotType
            L8_1 = _UPVALUE1_.ESlotType
            L8_1 = L8_1.SafeBox
            L1_1 = L7_1 ~= L8_1
          end
          if L1_1 then
            L7_1 = L6_1.SlotType
            L8_1 = _UPVALUE1_.ESlotType
            L8_1 = L8_1.KeyChain
            L1_1 = L7_1 ~= L8_1
          end
          if L1_1 then
            L7_1 = _UPVALUE1_.table
            L7_1 = L7_1.contains
            L8_1 = _UPVALUE1_.SpecialPropsSlots
            L9_1 = L6_1.SlotType
            L7_1 = L7_1(L8_1, L9_1)
            L1_1 = not L7_1
          end
          L7_1 = L6_1.SlotType
          L8_1 = _UPVALUE1_.ESlotType
          L8_1 = L8_1.SafeBox
          L7_1 = L6_1.SlotType
          L8_1 = _UPVALUE1_.ESlotType
          L8_1 = L8_1.KeyChain
          L7_1 = _UPVALUE1_.table
          L7_1 = L7_1.contains
          L8_1 = _UPVALUE1_.SpecialPropsSlots
          L9_1 = L6_1.SlotType
          L7_1 = L7_1(L8_1, L9_1)
          L4_1 = L7_1 == L8_1 or L4_1
          L5_1 = false
        end
      end
    end
  end
  if L2_1 then
    L6_1 = L2_1.InSlot
    if L6_1 then
      L6_1 = L2_1.InSlot
      L6_1 = L6_1.SlotType
      L7_1 = _UPVALUE1_.ESlotType
      L7_1 = L7_1.MeleeWeapon
      if L6_1 == L7_1 then
        L6_1 = A0_1.itemviewMode
        L7_1 = _UPVALUE2_.EIVItemViewMode
        L7_1 = L7_1.EquipmentSlotItemView
        if L6_1 ~= L7_1 then
          L6_1 = _UPVALUE1_.Facade
          L6_1 = L6_1.GameFlowManager
          L7_1 = L6_1
          L6_1 = L6_1.CheckIsInFrontEnd
          L6_1 = L6_1(L7_1)
          if not L6_1 then
            L1_1 = true
            L4_1 = false
          end
        end
      end
    end
  end
  L6_1 = CheckRunWarehouseLogic
  L6_1 = L6_1()
  if L6_1 then
    L6_1 = L2_1.InSlot
    if L6_1 then
      L6_1 = _UPVALUE1_.Server
      L6_1 = L6_1.ArmedForceServer
      L7_1 = L6_1
      L6_1 = L6_1.CheckIsRentalStatus
      L6_1 = L6_1(L7_1)
      if L6_1 then
        L6_1 = L2_1.InSlot
        L7_1 = L6_1
        L6_1 = L6_1.GetSlotGroupIsTempRental
        L6_1 = L6_1(L7_1)
        if not L6_1 and L2_1 then
          L6_1 = L2_1.InSlot
          if L6_1 then
            L6_1 = _UPVALUE1_.Server
            L6_1 = L6_1.ArmedForceServer
            L7_1 = L6_1
            L6_1 = L6_1.IsRentalReferenceSlot
            L8_1 = L2_1.InSlot
            L8_1 = L8_1.SlotType
            L6_1 = L6_1(L7_1, L8_1)
            if not L6_1 then
              L6_1 = L2_1.InSlot
              L7_1 = L6_1
              L6_1 = L6_1.IsSOLMeleeWeaponSlot
              L6_1 = L6_1(L7_1)
              if not L6_1 then
                goto lbl_166
              end
            end
            L1_1 = true
            L4_1 = false
          end
        end
      end
    end
  end
  ::lbl_166::
  if L2_1 then
    L6_1 = L2_1.InSlot
    if L6_1 then
      L7_1 = L2_1
      L6_1 = L2_1.GetFeature
      L8_1 = _UPVALUE1_.EFeatureType
      L8_1 = L8_1.Key
      L6_1 = L6_1(L7_1, L8_1)
      if L6_1 then
        L6_1 = L2_1.InSlot
        L7_1 = L6_1
        L6_1 = L6_1.IsKeyContainerSlot
        L6_1 = L6_1(L7_1)
        if L6_1 then
          L4_1 = true
        end
      end
    end
  end
  L6_1 = CheckIsDIYCabinetPanel
  L6_1 = L6_1()
  if L6_1 then
    L6_1 = _UPVALUE3_.GetMainTypeById
    L7_1 = A0_1.item
    L7_1 = L7_1.id
    L6_1 = L6_1(L7_1)
    if L6_1 == 15 then
      L7_1 = A0_1.item
      L8_1 = L7_1
      L7_1 = L7_1.CheckIsBind
      L7_1 = L7_1(L8_1)
      if not L7_1 then
        goto lbl_201
      end
    end
    L1_1 = true
    L4_1 = true
    goto lbl_256
    ::lbl_201::
    L7_1 = false
    L8_1 = _UPVALUE1_.ULuautils
    L8_1 = L8_1.GetUInt64String
    L9_1 = A0_1.item
    L9_1 = L9_1.id
    L8_1 = L8_1(L9_1)
    L9_1 = _UPVALUE4_.GetConstantByName
    L10_1 = "ItemIDBanExemptionPrefix"
    L9_1 = L9_1(L10_1)
    L10_1 = _UPVALUE1_.string
    L10_1 = L10_1.split
    L11_1 = L9_1
    L12_1 = ","
    L10_1 = L10_1(L11_1, L12_1)
    L11_1 = _UPVALUE1_.pairs
    L12_1 = L10_1
    L11_1, L12_1, L13_1 = L11_1(L12_1)
    for L14_1, L15_1 in L11_1, L12_1, L13_1 do
      L16_1 = _UPVALUE1_.string
      L16_1 = L16_1.starts_with
      L17_1 = L8_1
      L18_1 = L15_1
      L16_1 = L16_1(L17_1, L18_1)
      if L16_1 then
        L7_1 = true
        break
      end
    end
    if not L7_1 then
      L11_1 = _UPVALUE4_.GetConstantByName
      L12_1 = "ItemIDBanPrefix"
      L11_1 = L11_1(L12_1)
      L12_1 = _UPVALUE1_.string
      L12_1 = L12_1.split
      L13_1 = L11_1
      L14_1 = ","
      L12_1 = L12_1(L13_1, L14_1)
      L10_1 = L12_1
      L12_1 = _UPVALUE1_.pairs
      L13_1 = L10_1
      L12_1, L13_1, L14_1 = L12_1(L13_1)
      for L15_1, L16_1 in L12_1, L13_1, L14_1 do
        L17_1 = _UPVALUE1_.string
        L17_1 = L17_1.starts_with
        L18_1 = L8_1
        L19_1 = L16_1
        L17_1 = L17_1(L18_1, L19_1)
        if L17_1 then
          L1_1 = true
          L4_1 = true
        end
      end
    end
  end
  ::lbl_256::
  L6_1 = CheckIsWeaponRackPanel
  L6_1 = L6_1()
  if L6_1 then
    L6_1 = A0_1.item
    L7_1 = L6_1
    L6_1 = L6_1.GetFeature
    L8_1 = _UPVALUE1_.EFeatureType
    L8_1 = L8_1.Weapon
    L6_1 = L6_1(L7_1, L8_1)
    if not L6_1 then
      L1_1 = true
      L4_1 = true
    end
  end
  L6_1 = _UPVALUE1_.Module
  L6_1 = L6_1.Looting
  L7_1 = L6_1
  L6_1 = L6_1.IsInAutoLootState
  L6_1 = L6_1(L7_1)
  if L6_1 then
    L6_1 = L2_1.InSlot
    L7_1 = L6_1
    L6_1 = L6_1.GetSlotGroup
    L6_1 = L6_1(L7_1)
    L7_1 = _UPVALUE1_.ESlotGroup
    L7_1 = L7_1.DeadBody
    if L6_1 == L7_1 then
      L1_1 = true
      L4_1 = true
    else
      L6_1 = L2_1.InSlot
      L7_1 = L6_1
      L6_1 = L6_1.GetSlotGroup
      L6_1 = L6_1(L7_1)
      L7_1 = _UPVALUE1_.ESlotGroup
      L7_1 = L7_1.Player
      if L6_1 == L7_1 then
        L6_1 = L2_1.InSlot
        L6_1 = L6_1.SlotType
        L7_1 = _UPVALUE1_.ESlotType
        L7_1 = L7_1.ChestHanging
        if L6_1 ~= L7_1 then
          L7_1 = _UPVALUE1_.ESlotType
          L7_1 = L7_1.Bag
          if L6_1 ~= L7_1 then
            goto lbl_304
          end
        end
        L1_1 = true
        L4_1 = true
      end
    end
    ::lbl_304::
    A0_1._shouldRefreshByAutoLootChange = false
  end
  if L1_1 then
    L6_1 = nil
    if L5_1 then
      L8_1 = A0_1
      L7_1 = A0_1.FindOrAdd
      L9_1 = _UPVALUE5_.TeammateReturnMark
      L10_1 = _UPVALUE1_.UIName2ID
      L10_1 = L10_1.IVReturn
      L11_1 = _UPVALUE6_.MaskLayer
      L12_1 = _UPVALUE7_.MaskLayerOrder
      L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
      L6_1 = L7_1
    else
      L8_1 = A0_1
      L7_1 = A0_1.FindOrAdd
      L9_1 = _UPVALUE5_.GreyMask
      L10_1 = _UPVALUE1_.UIName2ID
      L10_1 = L10_1.IVGreyMask
      L11_1 = _UPVALUE6_.MaskLayer
      L12_1 = _UPVALUE7_.GreyMaskOrder
      L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
      L6_1 = L7_1
    end
    if not L4_1 then
      L8_1 = L6_1
      L7_1 = L6_1.SetDefaultVisibility
      L9_1 = _UPVALUE1_.ESlateVisibility
      L9_1 = L9_1.Visible
      L7_1(L8_1, L9_1)
    else
      L8_1 = L6_1
      L7_1 = L6_1.SetDefaultVisibility
      L9_1 = _UPVALUE1_.ESlateVisibility
      L9_1 = L9_1.SelfHitTestInvisible
      L7_1(L8_1, L9_1)
    end
    L8_1 = A0_1
    L7_1 = A0_1.EnableComponent
    L9_1 = _UPVALUE5_.TeammateReturnMark
    L10_1 = L5_1
    L7_1(L8_1, L9_1, L10_1)
    L8_1 = A0_1
    L7_1 = A0_1.EnableComponent
    L9_1 = _UPVALUE5_.GreyMask
    L10_1 = not L5_1
    L7_1(L8_1, L9_1, L10_1)
    L7_1 = _UPVALUE1_.IsHD
    L7_1 = L7_1()
    if not L7_1 then
      goto lbl_384
    end
    L7_1 = CheckIsDIYCabinetPanel
    L7_1 = L7_1()
    if not L7_1 then
      L7_1 = CheckIsWeaponRackPanel
      L7_1 = L7_1()
      if not L7_1 then
        goto lbl_363
      end
    end
    L8_1 = A0_1
    L7_1 = A0_1.SetCppValue
    L9_1 = "bIsFocusable"
    L10_1 = true
    L7_1(L8_1, L9_1, L10_1)
    goto lbl_384
    ::lbl_363::
    L8_1 = A0_1
    L7_1 = A0_1.SetCppValue
    L9_1 = "bIsFocusable"
    L10_1 = false
    L7_1(L8_1, L9_1, L10_1)
  else
    L7_1 = A0_1
    L6_1 = A0_1.EnableComponent
    L8_1 = _UPVALUE5_.TeammateReturnMark
    L9_1 = false
    L6_1(L7_1, L8_1, L9_1)
    L7_1 = A0_1
    L6_1 = A0_1.EnableComponent
    L8_1 = _UPVALUE5_.GreyMask
    L9_1 = false
    L6_1(L7_1, L8_1, L9_1)
    L6_1 = _UPVALUE1_.IsHD
    L6_1 = L6_1()
    if L6_1 then
      L7_1 = A0_1
      L6_1 = A0_1.SetCppValue
      L8_1 = "bIsFocusable"
      L9_1 = true
      L6_1(L7_1, L8_1, L9_1)
    end
  end
  ::lbl_384::
end

-- Original source =?, lines 2656-2666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckLockIcon]
IVWarehouseTemplate.CheckLockIcon = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
  end
  if L1_1 then
    L2_1 = Module
    L2_1 = L2_1.Inventory
    L2_1 = L2_1.Config
    L2_1 = L2_1.SlotsNotAllowOperate
    L3_1 = L1_1.SlotType
    L2_1 = L2_1[L3_1]
    if L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.GetSlotGroup
      L2_1 = L2_1(L3_1)
      L3_1 = ESlotGroup
      L3_1 = L3_1.Player
      if L2_1 == L3_1 then
        L3_1 = A0_1
        L2_1 = A0_1.FindOrAdd
        L4_1 = _UPVALUE1_.LockIcon
        L5_1 = UIName2ID
        L5_1 = L5_1.IVTextIconComponent
        L6_1 = _UPVALUE2_.BottomLeft
        L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
        L4_1 = L2_1
        L3_1 = L2_1.SetStyle
        L5_1 = _UPVALUE3_.EIVIconTextStyle
        L5_1 = L5_1.LockIcon
        L3_1(L4_1, L5_1)
        L4_1 = A0_1
        L3_1 = A0_1.EnableComponent
        L5_1 = _UPVALUE1_.LockIcon
        L6_1 = true
        L3_1(L4_1, L5_1, L6_1)
    end
  end
  else
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = _UPVALUE1_.LockIcon
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 2668-2680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckSettlement]
IVWarehouseTemplate.CheckSettlement = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Module
  L1_1 = L1_1.Settlement
  L2_1 = L1_1
  L1_1 = L1_1.GetInSettlementing
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1.item
    if L1_1 then
      L1_1 = A0_1.item
      L1_1 = L1_1.InSlot
      if L1_1 then
        goto lbl_15
      end
    end
    L1_1 = nil
    ::lbl_15::
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.IsDepositorySlot
      L2_1 = L2_1(L3_1)
      if not L2_1 then
        L3_1 = A0_1
        L2_1 = A0_1.FindOrAdd
        L4_1 = _UPVALUE1_.SettlementDurability
        L5_1 = UIName2ID
        L5_1 = L5_1.ItemViewDurabilityNew
        L6_1 = _UPVALUE2_.MaskLayer
        L2_1(L3_1, L4_1, L5_1, L6_1)
        L3_1 = A0_1
        L2_1 = A0_1.EnableComponent
        L4_1 = _UPVALUE1_.SettlementDurability
        L5_1 = true
        L2_1(L3_1, L4_1, L5_1)
    end
    else
      L3_1 = A0_1
      L2_1 = A0_1.EnableComponent
      L4_1 = _UPVALUE1_.SettlementDurability
      L5_1 = false
      L2_1(L3_1, L4_1, L5_1)
    end
  else
    L2_1 = A0_1
    L1_1 = A0_1.EnableComponent
    L3_1 = _UPVALUE1_.SettlementDurability
    L4_1 = false
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 2682-2705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckMouseCursor]
IVWarehouseTemplate.CheckMouseCursor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1.item
  if not L1_1 then
    return
  end
  L1_1 = A0_1.item
  L1_1 = L1_1.InSlot
  if not L1_1 then
    return
  end
  L3_1 = L1_1
  L2_1 = L1_1.IsSOLMeleeWeaponSlot
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = Module
    L2_1 = L2_1.CommonWidget
    L3_1 = L2_1
    L2_1 = L2_1.IsAuctionMode
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_23
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.SetCursor
  L4_1 = _UPVALUE1_.Hand
  L2_1(L3_1, L4_1)
  ::lbl_23::
  L3_1 = L1_1
  L2_1 = L1_1.IsEquipContainerSlot
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = A0_1.item
    L3_1 = L2_1
    L2_1 = L2_1.GetFeature
    L2_1 = L2_1(L3_1)
    L3_1 = A0_1.item
    L4_1 = L3_1
    L3_1 = L3_1.GetFeatureType
    L3_1 = L3_1(L4_1)
    L4_1 = EFeatureType
    L4_1 = L4_1.Equipment
    if L3_1 == L4_1 then
      L5_1 = L2_1
      L4_1 = L2_1.IsSafeBox
      L4_1 = L4_1(L5_1)
      if not L4_1 then
        L5_1 = L2_1
        L4_1 = L2_1.IsKeyChain
        L4_1 = L4_1(L5_1)
        if not L4_1 then
          goto lbl_48
        end
      end
      L5_1 = A0_1
      L4_1 = A0_1.SetCursor
      L6_1 = _UPVALUE1_.Hand
      L4_1(L5_1, L6_1)
    end
  end
  ::lbl_48::
  L3_1 = A0_1
  L2_1 = A0_1.IsNotAllowOperateInCollectionRoom
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.SetCursor
    L4_1 = _UPVALUE1_.Default
    L2_1(L3_1, L4_1)
  end
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.IsInOBMode
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.SetCursor
    L4_1 = _UPVALUE1_.Hand
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 2707-2721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_ShowCompareIcon]
IVWarehouseTemplate.ShowCompareIcon = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L5_1 = A0_1
  L4_1 = A0_1.IsInHideBeginState
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.IsInHideState
    L4_1 = L4_1(L5_1)
    if not L4_1 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L4_1 = Module
  L4_1 = L4_1.ItemDetail
  L5_1 = L4_1
  L4_1 = L4_1.GetItemDetailPanelType
  L4_1 = L4_1(L5_1)
  L5_1 = EFeatureType
  L5_1 = L5_1.None
  L4_1 = L4_1 == L5_1
  L5_1 = A0_1.item
  if L5_1 then
    L5_1 = A0_1.item
    L5_1 = L5_1.InSlot
    if L5_1 then
      L5_1 = A0_1.item
      L5_1 = L5_1.InSlot
      L5_1 = L5_1.SlotType
      if L5_1 == A1_1 and not A3_1 then
        L5_1 = A0_1.item
        L5_1 = L5_1.InSlot
        L6_1 = L5_1
        L5_1 = L5_1.GetSlotGroup
        L5_1 = L5_1(L6_1)
        L6_1 = ESlotGroup
        L6_1 = L6_1.Player
        if L5_1 == L6_1 and not L4_1 then
          L6_1 = A0_1
          L5_1 = A0_1.FindOrAdd
          L7_1 = _UPVALUE1_.GetMask
          L8_1 = UIName2ID
          L8_1 = L8_1.IVComparedComponent
          L9_1 = _UPVALUE2_.MaskLayer
          L10_1 = _UPVALUE3_.HighestOrder
          L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
          L7_1 = L5_1
          L6_1 = L5_1.SetWidgetType
          L8_1 = A2_1
          L6_1(L7_1, L8_1)
          L7_1 = A0_1
          L6_1 = A0_1.EnableComponent
          L8_1 = _UPVALUE1_.GetMask
          L9_1 = true
          L6_1(L7_1, L8_1, L9_1)
      end
    end
  end
  else
    L6_1 = A0_1
    L5_1 = A0_1.EnableComponent
    L7_1 = _UPVALUE1_.GetMask
    L8_1 = false
    L5_1(L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 2723-2725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_HideCompareIcon]
IVWarehouseTemplate.HideCompareIcon = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.EnableComponent
  L3_1 = GetMask
  L4_1 = false
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 2815-2825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_ShowItemTips]
IVWarehouseTemplate.ShowItemTips = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._CheckItemMissionNeeded
  L1_1(L2_1)
  L1_1 = CheckRunWarehouseLogic
  L1_1 = L1_1()
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._CheckIVExposureComponent
    L1_1(L2_1)
    L2_1 = A0_1
    L1_1 = A0_1._CheckItemMarked
    L1_1(L2_1)
  else
  end
end

-- Original source =?, lines 2827-2842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckIVExposureComponent]
IVWarehouseTemplate.CheckIVExposureComponent = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = false
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = A0_1.item
  if not L2_1 then
    return
  end
  L2_1 = A0_1.item
  L3_1 = L2_1
  L2_1 = L2_1.IsExposureItem
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.FindOrAdd
    L4_1 = _UPVALUE1_.ExposureItem
    L5_1 = UIName2ID
    L5_1 = L5_1.IVExposureComponent
    L6_1 = _UPVALUE2_.MaskLayer
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
    L3_1 = _UPVALUE3_.GetExposureText
    L4_1 = A0_1.item
    L4_1 = L4_1.id
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = _UPVALUE4_.Loc
      L3_1 = L3_1.ExposurePos
    end
    L5_1 = L2_1
    L4_1 = L2_1.SetText
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    L5_1 = A0_1
    L4_1 = A0_1.EnableComponent
    L6_1 = _UPVALUE1_.ExposureItem
    L7_1 = true
    L4_1(L5_1, L6_1, L7_1)
    L5_1 = L2_1
    L4_1 = L2_1.PlayLoop
    L4_1(L5_1)
  else
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = _UPVALUE1_.ExposureItem
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 2844-2853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckIVForbidenToCarryOut]
IVWarehouseTemplate.CheckIVForbidenToCarryOut = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsItemIDForbiddenToCarryOut
  L2_1 = A0_1.item
  L2_1 = L2_1.id
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Looting
    L2_1 = L1_1
    L1_1 = L1_1.HasShowForbiddenToCarryOut
    L3_1 = A0_1.item
    L3_1 = L3_1.gid
    L1_1 = L1_1(L2_1, L3_1)
    if not L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.FindOrAdd
      L3_1 = _UPVALUE2_.ExposureItem
      L4_1 = _UPVALUE1_.UIName2ID
      L4_1 = L4_1.IVCantCarryOutComponent
      L5_1 = _UPVALUE3_.MaskLayer
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
      L3_1 = A0_1
      L2_1 = A0_1.EnableComponent
      L4_1 = _UPVALUE2_.ExposureItem
      L5_1 = true
      L2_1(L3_1, L4_1, L5_1)
  end
  else
    L2_1 = A0_1
    L1_1 = A0_1.EnableComponent
    L3_1 = _UPVALUE2_.ExposureItem
    L4_1 = false
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 2855-2868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckItemMarked]
IVWarehouseTemplate.CheckItemMarked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
    if L1_1 then
      goto lbl_9
    end
  end
  L1_1 = nil
  ::lbl_9::
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetSlotGroup
    L2_1 = L2_1(L3_1)
    L3_1 = ESlotGroup
    L3_1 = L3_1.Player
    if L2_1 ~= L3_1 then
      L2_1 = Server
      L2_1 = L2_1.InventoryServer
      L3_1 = L2_1
      L2_1 = L2_1.CheckItemMarked
      L4_1 = A0_1.item
      L4_1 = L4_1.id
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L3_1 = A0_1
        L2_1 = A0_1.FindOrAdd
        L4_1 = _UPVALUE1_.ItemMark
        L5_1 = UIName2ID
        L5_1 = L5_1.IVMarkComponent
        L6_1 = _UPVALUE2_.MaskLayer
        L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
        L4_1 = A0_1
        L3_1 = A0_1.EnableComponent
        L5_1 = _UPVALUE1_.ItemMark
        L6_1 = true
        L3_1(L4_1, L5_1, L6_1)
        L4_1 = A0_1
        L3_1 = A0_1.SetDelayDisableCompTimer
        L5_1 = _UPVALUE1_.ItemMark
        L7_1 = L2_1
        L6_1 = L2_1.PlayOnce
        L6_1, L7_1 = L6_1(L7_1)
        L3_1(L4_1, L5_1, L6_1, L7_1)
    end
  end
  else
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = _UPVALUE1_.ItemMark
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.CancelDelayDisableCompTimer
    L4_1 = _UPVALUE1_.ItemMark
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 2870-2880.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckItemMarkedByLooting]
IVWarehouseTemplate.CheckItemMarkedByLooting = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
    if L1_1 then
      goto lbl_9
    end
  end
  L1_1 = nil
  ::lbl_9::
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetSlotGroup
    L2_1 = L2_1(L3_1)
    L3_1 = ESlotGroup
    L3_1 = L3_1.Player
    if L2_1 ~= L3_1 then
      L2_1 = Module
      L2_1 = L2_1.Looting
      L3_1 = L2_1
      L2_1 = L2_1.CheckItemMarkedByLooting
      L4_1 = A0_1.item
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L3_1 = A0_1
        L2_1 = A0_1.FindOrAdd
        L4_1 = _UPVALUE1_.LootingItemMark
        L5_1 = UIName2ID
        L5_1 = L5_1.IVItemMarkComponent
        L6_1 = _UPVALUE2_.MaskLayer
        L7_1 = _UPVALUE3_.MaskLayerOrder
        L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
        L4_1 = A0_1
        L3_1 = A0_1.EnableComponent
        L5_1 = _UPVALUE1_.LootingItemMark
        L6_1 = true
        L3_1(L4_1, L5_1, L6_1)
        L4_1 = A0_1
        L3_1 = A0_1.RefreshComponent
        L5_1 = _UPVALUE1_.LootingItemMark
        L3_1(L4_1, L5_1)
    end
  end
  else
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = _UPVALUE1_.LootingItemMark
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 2882-2912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckItemMissionNeeded]
IVWarehouseTemplate.CheckItemMissionNeeded = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.QuestServer
    L2_1 = L1_1
    L1_1 = L1_1.IsSOLQuestItemButNotDSPickUpProp
    L3_1 = A0_1.item
    L3_1 = L3_1.id
    L4_1 = A0_1.item
    L4_1 = L4_1.bindType
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    if L1_1 then
      L1_1 = A0_1.item
      L2_1 = L1_1
      L1_1 = L1_1.IsCollectionCabinetItem
      L1_1 = L1_1(L2_1)
      if not L1_1 then
        L2_1 = A0_1
        L1_1 = A0_1.FindOrAdd
        L3_1 = _UPVALUE1_.MissionItem
        L4_1 = UIName2ID
        L4_1 = L4_1.IVMissionComponent
        L5_1 = _UPVALUE2_.MaskLayer
        L6_1 = _UPVALUE3_.MaskLayerOrder
        L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
        L3_1 = A0_1
        L2_1 = A0_1.EnableComponent
        L4_1 = _UPVALUE1_.MissionItem
        L5_1 = true
        L2_1(L3_1, L4_1, L5_1)
        L3_1 = L1_1
        L2_1 = L1_1.SetMissionIcon
        L2_1(L3_1)
        L3_1 = L1_1
        L2_1 = L1_1.StopWidgetAnim
        L4_1 = L1_1.WBP_Itemview_Favorite_loop
        L2_1(L3_1, L4_1)
        L2_1 = A0_1.item
        L2_1 = L2_1.InSlot
        if not L2_1 then
          goto lbl_94
        end
        L4_1 = L2_1
        L3_1 = L2_1.GetSlotGroup
        L3_1 = L3_1(L4_1)
        L4_1 = ESlotGroup
        L4_1 = L4_1.Player
        if L3_1 == L4_1 then
          L4_1 = A0_1
          L3_1 = A0_1._CheckMultiModeEnabled
          L3_1 = L3_1(L4_1)
          if L3_1 then
            L4_1 = L1_1
            L3_1 = L1_1.PlayLoop
            L3_1(L4_1)
          else
            L4_1 = A0_1
            L3_1 = A0_1._IsHasBeenShow
            L5_1 = A0_1.item
            L5_1 = L5_1.gid
            L3_1 = L3_1(L4_1, L5_1)
            if L3_1 then
              L4_1 = A0_1
              L3_1 = A0_1.EnableComponent
              L5_1 = _UPVALUE1_.MissionItem
              L6_1 = false
              L3_1(L4_1, L5_1, L6_1)
            else
              L4_1 = L1_1
              L3_1 = L1_1.PlayOnce
              L3_1(L4_1)
            end
          end
        else
          L4_1 = L2_1
          L3_1 = L2_1.GetSlotGroup
          L3_1 = L3_1(L4_1)
          L4_1 = ESlotGroup
          L4_1 = L4_1.Preset
          if L3_1 ~= L4_1 then
            L4_1 = L2_1
            L3_1 = L2_1.GetSlotGroup
            L3_1 = L3_1(L4_1)
            L4_1 = ESlotGroup
            L4_1 = L4_1.OutFit
            if L3_1 ~= L4_1 then
              L3_1 = A0_1.itemviewMode
              L4_1 = _UPVALUE4_.EquipmentSlotItemView
              if L3_1 ~= L4_1 then
                goto lbl_87
              end
            end
          end
          L4_1 = A0_1
          L3_1 = A0_1.EnableComponent
          L5_1 = _UPVALUE1_.MissionItem
          L6_1 = false
          L3_1(L4_1, L5_1, L6_1)
          goto lbl_94
          ::lbl_87::
          L4_1 = L1_1
          L3_1 = L1_1.PlayLoop
          L3_1(L4_1)
        end
    end
  end
  else
    L2_1 = A0_1
    L1_1 = A0_1.EnableComponent
    L3_1 = _UPVALUE1_.MissionItem
    L4_1 = false
    L1_1(L2_1, L3_1, L4_1)
  end
  ::lbl_94::
end

-- Original source =?, lines 2914-2924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_IsHasBeenShow]
IVWarehouseTemplate.IsHasBeenShow = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = Module
  L2_1 = L2_1.Inventory
  L3_1 = L2_1
  L2_1 = L2_1.GetMissionItemArray
  L2_1 = L2_1(L3_1)
  L3_1 = pairs
  L4_1 = L2_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    if L7_1 == A1_1 or L7_1 == nil then
      L8_1 = true
      return L8_1
    end
  end
  L3_1 = table
  L3_1 = L3_1.insert
  L4_1 = L2_1
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  L3_1 = Module
  L3_1 = L3_1.Inventory
  L4_1 = L3_1
  L3_1 = L3_1.SetMissionItemArray
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 2926-2940.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_SetSelected]
IVWarehouseTemplate.SetSelected__L2926_2940 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  if A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.FindOrAdd
    L4_1 = ItemSelected
    L5_1 = _UPVALUE1_.UIName2ID
    L5_1 = L5_1.IVItemSelectedComponent
    L6_1 = _UPVALUE2_.BgLayer
    L7_1 = nil
    L8_1 = true
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
    if not L2_1 then
      L3_1 = _UPVALUE3_
      L4_1 = "selectedComp is nil, pls check"
      L3_1(L4_1)
      return
    end
    L4_1 = L2_1
    L3_1 = L2_1.IsAdjustOffset
    L5_1 = true
    L3_1(L4_1, L5_1)
  end
  L2_1 = A0_1.bHandleClick
  if not L2_1 then
    A1_1 = false
  end
  L3_1 = A0_1
  L2_1 = A0_1.EnableComponent
  L4_1 = ItemSelected
  L5_1 = A1_1
  L6_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 2942-2959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetNormalState]
IVWarehouseTemplate.SetNormalState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  A0_1._bInTriggerDragState = false
  if A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsCustomInteractivity
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._InitDefaultInteractive
      L2_1(L3_1)
      L3_1 = A0_1
      L2_1 = A0_1._CheckInteractive
      L2_1(L3_1)
    end
  end
  L2_1 = A0_1._wtItemIcon
  L3_1 = L2_1
  L2_1 = L2_1.SetRenderScale
  L4_1 = DEFAULT_SCALE
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.DFHD_LUA
  if L2_1 == 1 then
    L2_1 = A0_1.bHandleClickR
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.SetCursor
      L4_1 = _UPVALUE2_.Menu
      L2_1(L3_1, L4_1)
    else
      L3_1 = A0_1
      L2_1 = A0_1.SetCursor
      L4_1 = _UPVALUE2_.Hand
      L2_1(L3_1, L4_1)
    end
    L3_1 = A0_1
    L2_1 = A0_1._CheckMouseCursor
    L2_1(L3_1)
  end
end

-- Original source =?, lines 2961-2983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetTriggerDragState]
IVWarehouseTemplate.SetTriggerDragState = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsGamepad
    L1_1 = L1_1()
    if L1_1 then
    end
  end
  A0_1._bInTriggerDragState = true
  L1_1 = A0_1._wtItemIcon
  L2_1 = L1_1
  L1_1 = L1_1.SetRenderScale
  L3_1 = _UPVALUE2_.TRIGGER_DRAG_SCALE
  L1_1(L2_1, L3_1)
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L2_1 = A0_1
    L1_1 = A0_1.SetCursor
    L3_1 = _UPVALUE3_.GrabHand
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 2986-2991.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnSetMultiSelected]
IVWarehouseTemplate.OnSetMultiSelected = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.GetComponent
  L4_1 = MultiSelectedBox
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    if A1_1 then
      L3_1 = A0_1.item
      if A1_1 ~= L3_1 then
        goto lbl_13
      end
    end
    L4_1 = L2_1
    L3_1 = L2_1.RefreshComponent
    L3_1(L4_1)
  end
  ::lbl_13::
end

-- Original source =?, lines 2994-2996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetSliceRefreshOperaMode]
IVWarehouseTemplate.SetSliceRefreshOperaMode = function(A0_1, A1_1)
  A0_1._bEnableSliceRefreshOperaMode = A1_1
end

-- Original source =?, lines 3000-3014.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnItemOperaModeChanged]
IVWarehouseTemplate.OnItemOperaModeChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1._bEnableSliceRefreshOperaMode
  if L2_1 then
    L2_1 = A0_1._frameRefreshHandle
    if L2_1 then
      L2_1 = Timer
      L2_1 = L2_1.CancelDelay
      L3_1 = A0_1._frameRefreshHandle
      L2_1(L3_1)
      A0_1._frameRefreshHandle = nil
    end
    L2_1 = Timer
    L2_1 = L2_1.DelayCall
    L3_1 = _UPVALUE1_
    L3_1 = L3_1 % 10
    L3_1 = 0.01 * L3_1
    L4_1 = A0_1._OnInternalItemOperaModeChanged
    L5_1 = A0_1
    L6_1 = A1_1
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
    A0_1._frameRefreshHandle = L2_1
    L2_1 = _UPVALUE1_
    L2_1 = L2_1 + 1
    _UPVALUE1_ = L2_1
    L2_1 = _UPVALUE1_
    if 100 < L2_1 then
      L2_1 = 0
      _UPVALUE1_ = L2_1
    end
  else
    L3_1 = A0_1
    L2_1 = A0_1._OnInternalItemOperaModeChanged
    L4_1 = A1_1
    return L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 3017-3044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnInternalItemOperaModeChanged]
IVWarehouseTemplate.OnInternalItemOperaModeChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1._CheckInteractive
  L2_1(L3_1)
  L2_1 = Module
  L2_1 = L2_1.CommonWidget
  L3_1 = L2_1
  L2_1 = L2_1.GetItemOperMode
  L2_1 = L2_1(L3_1)
  L3_1 = EItemOperaMode
  L3_1 = L3_1.SellMode
  L2_1 = L2_1 == L3_1
  L4_1 = A0_1
  L3_1 = A0_1._CheckAllBottomLeftIconTexts
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckBottomRightIconText
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckBottomRightIconText2
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckMultiMode
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckBottomRightSellPrice
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1._CheckItemCanSell
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.RefreshComponent
  L5_1 = _UPVALUE1_.BottomLeftIconText
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.RefreshComponent
  L5_1 = _UPVALUE1_.BottomRightIconText
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.RefreshComponent
  L5_1 = _UPVALUE1_.MultiSelectedBox
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.RefreshComponent
  L5_1 = _UPVALUE1_.BottomRightSellPrice
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.RefreshComponent
  L5_1 = _UPVALUE1_.SoldOutMask
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 3046-3057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckMultiMode]
IVWarehouseTemplate.CheckMultiMode = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.IsInMultiSelectedMode
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.CheckRunCollectionRoomLootingLogic
  L2_1 = L2_1()
  if not L2_1 and L1_1 then
    L3_1 = A0_1
    L2_1 = A0_1._CheckItemCanSellInMultipleMode
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.FindOrAdd
      L4_1 = _UPVALUE2_.MultiSelectedBox
      L5_1 = UIName2ID
      L5_1 = L5_1.IVCheckBoxComponent
      L6_1 = _UPVALUE3_.TopRight
      L7_1 = _UPVALUE4_.HighestOrder
      L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
      L4_1 = A0_1
      L3_1 = A0_1.EnableComponent
      L5_1 = _UPVALUE2_.MultiSelectedBox
      L6_1 = true
      L3_1(L4_1, L5_1, L6_1)
      L4_1 = A0_1
      L3_1 = A0_1.EnableComponent
      L5_1 = _UPVALUE2_.TopRightDownload
      L6_1 = false
      L3_1(L4_1, L5_1, L6_1)
  end
  else
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = _UPVALUE2_.MultiSelectedBox
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.CheckIsShowDownLoadComp
    L2_1(L3_1)
  end
end

-- Original source =?, lines 3106-3121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckItemCanSell]
IVWarehouseTemplate.CheckItemCanSell = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = CheckRunCollectionRoomLootingLogic
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.CommonWidget
    L2_1 = L1_1
    L1_1 = L1_1.IsInMultiSelectedMode
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = A0_1.item
      if L1_1 then
        L1_1 = _UPVALUE1_.Server
        L1_1 = L1_1.ShopServer
        L2_1 = L1_1
        L1_1 = L1_1.CheckIsCanRecycle
        L3_1 = A0_1.item
        L3_1 = L3_1.id
        L1_1 = L1_1(L2_1, L3_1)
        if L1_1 then
          L2_1 = A0_1
          L1_1 = A0_1._CheckItemCanSellInMultipleMode
          L1_1 = L1_1(L2_1)
        end
        L3_1 = A0_1
        L2_1 = A0_1.FindOrAdd
        L4_1 = _UPVALUE2_.SoldOutMask
        L5_1 = _UPVALUE1_.UIName2ID
        L5_1 = L5_1.IVGreyMask
        L6_1 = _UPVALUE3_.MaskLayer
        L7_1 = _UPVALUE4_.Order1
        L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
        if not L1_1 then
          L4_1 = L2_1
          L3_1 = L2_1.EnableComponent
          L5_1 = true
          L3_1(L4_1, L5_1)
          L3_1 = false
          return L3_1
        else
          L4_1 = L2_1
          L3_1 = L2_1.EnableComponent
          L5_1 = false
          L3_1(L4_1, L5_1)
          L3_1 = true
          return L3_1
        end
    end
  end
  else
    L2_1 = A0_1
    L1_1 = A0_1.EnableComponent
    L3_1 = _UPVALUE2_.SoldOutMask
    L4_1 = false
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = true
    return L1_1
  end
end

-- Original source =?, lines 3187-3196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckItemNameVisible]
IVWarehouseTemplate.CheckItemNameVisible = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.GetItemOperMode
  L1_1 = L1_1(L2_1)
  L2_1 = EItemOperaMode
  L2_1 = L2_1.SellMode
  if L1_1 == L2_1 then
    L2_1 = A0_1
    L1_1 = A0_1._CheckItemCanSellInMultipleMode
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.EnableComponent
      L3_1 = _UPVALUE1_.TopLeftTwoLineText
      L4_1 = false
      L1_1(L2_1, L3_1, L4_1)
      L2_1 = A0_1
      L1_1 = A0_1.EnableComponent
      L3_1 = _UPVALUE1_.TopLeftIconText
      L4_1 = false
      L1_1(L2_1, L3_1, L4_1)
  end
  else
    L2_1 = A0_1
    L1_1 = A0_1._CheckTopLeftIconText
    L1_1(L2_1)
    L2_1 = A0_1
    L1_1 = A0_1._CheckTopLeftTwoLineText
    L1_1(L2_1)
  end
end

-- Original source =?, lines 3198-3202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnItemMarkStatusChanged]
IVWarehouseTemplate.OnItemMarkStatusChanged = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L2_1 = L2_1.id
    if L2_1 == A1_1 then
      L2_1 = A0_1._wtBottomLeftIconText
      L3_1 = L2_1
      L2_1 = L2_1.RefreshComponent
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 3204-3208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnNotifyItemHighlight]
IVWarehouseTemplate.OnNotifyItemHighlight = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L2_1 = L2_1.gid
    L3_1 = A1_1.gid
    if L2_1 == L3_1 then
      L3_1 = A0_1
      L2_1 = A0_1.HighlightItem
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 3211-3223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnItemMoved]
IVWarehouseTemplate.OnItemMoved = function(A0_1, A1_1)
  local L2_1, L3_1
  L3_1 = A0_1
  L2_1 = A0_1.IsInShowState
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    return
  end
  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L3_1 = L2_1
    L2_1 = L2_1.IsBullet
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = A0_1.item
      L3_1 = L2_1
      L2_1 = L2_1.IsEquipped
      L2_1 = L2_1(L3_1)
      if not L2_1 then
        L2_1 = A1_1.OldLoc
        if L2_1 then
          L2_1 = A1_1.OldLoc
          L2_1 = L2_1.ItemSlot
          L3_1 = L2_1
          L2_1 = L2_1.IsWeaponSlot
          L2_1 = L2_1(L3_1)
          if L2_1 then
            L3_1 = A0_1
            L2_1 = A0_1._CheckAllBottomLeftIconTexts
            L2_1(L3_1)
        end
        else
          L2_1 = A1_1.NewLoc
          if L2_1 then
            L2_1 = A1_1.NewLoc
            L2_1 = L2_1.ItemSlot
            L3_1 = L2_1
            L2_1 = L2_1.IsWeaponSlot
            L2_1 = L2_1(L3_1)
            if L2_1 then
              L3_1 = A0_1
              L2_1 = A0_1._CheckAllBottomLeftIconTexts
              L2_1(L3_1)
            end
          end
        end
      end
    end
  end
end

-- Original source =?, lines 3226-3237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_CheckIsShowSelectedCompByClicked]
IVWarehouseTemplate.CheckIsShowSelectedCompByClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = CheckItemHaveTeammateBindCondition
  L2_1 = A0_1.item
  L1_1 = L1_1(L2_1)
  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L2_1 = L2_1.InSlot
    if L2_1 then
      L2_1 = A0_1.item
      L2_1 = L2_1.InSlot
      L2_1 = L2_1.SlotType
    end
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.CommonWidget
  L4_1 = L3_1
  L3_1 = L3_1.IsInMultiSelectedMode
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = CheckRunWarehouseLogic
    L3_1 = L3_1()
    if L3_1 then
      L3_1 = _UPVALUE1_.Module
      L3_1 = L3_1.CommonWidget
      L4_1 = L3_1
      L3_1 = L3_1.IsAuctionMode
      L3_1 = L3_1(L4_1)
      if not L3_1 and not L1_1 then
        L3_1 = _UPVALUE1_.ESlotType
        L3_1 = L3_1.SafeBox
        if L2_1 ~= L3_1 then
          L3_1 = _UPVALUE1_.ESlotType
          L3_1 = L3_1.KeyChain
          if L2_1 ~= L3_1 then
            L3_1 = _UPVALUE1_.ESlotType
            L3_1 = L3_1.MeleeWeapon
            if L2_1 ~= L3_1 then
              L3_1 = _UPVALUE1_.Server
              L3_1 = L3_1.ArmedForceServer
              L4_1 = L3_1
              L3_1 = L3_1.CheckIsRentalStatus
              L3_1 = L3_1(L4_1)
              if not L3_1 then
                L3_1 = true
                return L3_1
            end
          end
        end
      end
    end
  end
  else
    L3_1 = false
    return L3_1
  end
end

-- Original source =?, lines 3239-3245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnPlayerItemMarkingInfoArrayChange]
IVWarehouseTemplate.OnPlayerItemMarkingInfoArrayChange = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1.item
  if L2_1 then
    L2_1 = A0_1.item
    L2_1 = L2_1.gid
    L2_1 = A1_1[L2_1]
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._CheckItemMarkedByLooting
      L2_1(L3_1)
  end
  else
    L3_1 = A0_1
    L2_1 = A0_1.EnableComponent
    L4_1 = LootingItemMark
    L5_1 = false
    L2_1(L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 3247-3252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnMarkSelectionModeChange]
IVWarehouseTemplate.OnMarkSelectionModeChange = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
  end
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetSlotGroup
    L2_1 = L2_1(L3_1)
    L3_1 = ESlotGroup
    L3_1 = L3_1.Player
    if L2_1 ~= L3_1 then
      L3_1 = A0_1
      L2_1 = A0_1.UpdateInteractiveInMarkSelectionMode
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 3254-3274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:UpdateInteractiveInMarkSelectionMode]
IVWarehouseTemplate.UpdateInteractiveInMarkSelectionMode = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Module
  L1_1 = L1_1.Looting
  L2_1 = L1_1
  L1_1 = L1_1.IsInMarkSelectionMode
  L1_1 = L1_1(L2_1)
  L2_1 = A0_1.bInMarkSelectionMode
  if L2_1 ~= L1_1 then
    A0_1.bInMarkSelectionMode = L1_1
    if L1_1 then
      L3_1 = A0_1
      L2_1 = A0_1.SetCustomInteractivity
      L4_1 = true
      L2_1(L3_1, L4_1)
      L3_1 = A0_1
      L2_1 = A0_1.SetHandleDrag
      L4_1 = false
      L2_1(L3_1, L4_1)
      L3_1 = A0_1
      L2_1 = A0_1.SetHandleDoubleClick
      L4_1 = false
      L2_1(L3_1, L4_1)
      L3_1 = A0_1
      L2_1 = A0_1.SetCppValue
      L4_1 = "bHandleLongPress"
      L5_1 = false
      L2_1(L3_1, L4_1, L5_1)
    else
      L3_1 = A0_1
      L2_1 = A0_1.SetCustomInteractivity
      L4_1 = false
      L2_1(L3_1, L4_1)
      L3_1 = A0_1
      L2_1 = A0_1._InitDefaultInteractive
      L2_1(L3_1)
      L3_1 = A0_1
      L2_1 = A0_1._CheckInteractive
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 3277-3280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:HideBottomIconText]
IVWarehouseTemplate.HideBottomIconText = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._wtBottomLeftIconText
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L1_1 = A0_1._wtBottomRightIconText
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
end

-- Original source =?, lines 3283-3292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:MouseUpSetSelected]
IVWarehouseTemplate.MouseUpSetSelected = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1._CheckIsShowSelectedCompByClicked
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1.isLongPress
    if not L1_1 then
      L1_1 = A0_1.isDoubleClicked
      if not L1_1 then
        L2_1 = A0_1
        L1_1 = A0_1._SetSelected
        L3_1 = true
        L1_1(L2_1, L3_1)
    end
  end
  else
    L1_1 = A0_1.isLongPress
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1._SetSelected
      L3_1 = false
      L1_1(L2_1, L3_1)
    else
      L1_1 = A0_1.isDoubleClicked
      if L1_1 then
        L2_1 = A0_1
        L1_1 = A0_1._SetSelected
        L3_1 = false
        L1_1(L2_1, L3_1)
        A0_1.isDoubleClicked = false
      end
    end
  end
end

-- Original source =?, lines 3295-3297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetCustomInteractivity]
IVWarehouseTemplate.SetCustomInteractivity = function(A0_1, A1_1)
  A0_1._bCustomInteractivity = A1_1
end

-- Original source =?, lines 3299-3301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:IsCustomInteractivity]
IVWarehouseTemplate.IsCustomInteractivity = function(A0_1)
  local L1_1
  L1_1 = A0_1._bCustomInteractivity
  return L1_1
end

-- Original source =?, lines 3303-3313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetPosOrder]
IVWarehouseTemplate.SetPosOrder = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  if A1_1 then
    L4_1 = A0_1
    L3_1 = A0_1.GetComponent
    L5_1 = A1_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L4_1 = SlotAsCanvasSlot
      L5_1 = L3_1
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L6_1 = L4_1
        L5_1 = L4_1.SetZOrder
        L7_1 = A2_1
        L5_1(L6_1, L7_1)
      end
    end
  end
end

-- Original source =?, lines 3315-3317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:GetItemIconComponent]
IVWarehouseTemplate.GetItemIconComponent = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.GetComponent
  L3_1 = ItemIcon
  return L1_1(L2_1, L3_1)
end

-- Original source =?, lines 3320-3326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:GetCommonItemHighlight]
IVWarehouseTemplate.GetCommonItemHighlight = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = A0_1
  L2_1 = A0_1.GetComponent
  L4_1 = ItemHighlight
  L2_1 = L2_1(L3_1, L4_1)
  if not L2_1 and A1_1 then
    L4_1 = A0_1
    L3_1 = A0_1.FindOrAdd
    L5_1 = ItemHighlight
    L6_1 = _UPVALUE1_.UIName2ID
    L6_1 = L6_1.CommonItemHighlight
    L7_1 = _UPVALUE2_.MaskLayer
    L8_1 = _UPVALUE3_.High
    L9_1 = true
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
    L2_1 = L3_1
  end
  return L2_1
end

-- Original source =?, lines 3328-3337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetDelayDisableCompTimer]
IVWarehouseTemplate.SetDelayDisableCompTimer = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = setdefault
  L5_1 = A3_1
  L6_1 = false
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  L4_1 = A0_1._timers
  L4_1 = L4_1[A1_1]
  if L4_1 then
    L4_1 = Timer
    L4_1 = L4_1.CancelDelay
    L5_1 = A0_1._timers
    L5_1 = L5_1[A1_1]
    L4_1(L5_1)
  end
  L4_1 = A0_1._timers
  L5_1 = Timer
  L5_1 = L5_1.DelayCall
  L6_1 = A2_1

  function L7_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = A0_1._timers
    L1_2 = _UPVALUE1_
    L0_2[L1_2] = nil
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.EnableComponent
    L2_2 = _UPVALUE1_
    L3_2 = false
    L4_2 = _UPVALUE2_
    L0_2(L1_2, L2_2, L3_2, L4_2)
  end

  L8_1 = A0_1
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L4_1[A1_1] = L5_1
end

-- Original source =?, lines 3339-3344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CancelDelayDisableCompTimer]
IVWarehouseTemplate.CancelDelayDisableCompTimer = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1._timers
  L2_1 = L2_1[A1_1]
  if L2_1 then
    L2_1 = Timer
    L2_1 = L2_1.CancelDelay
    L3_1 = A0_1._timers
    L3_1 = L3_1[A1_1]
    L2_1(L3_1)
    L2_1 = A0_1._timers
    L2_1[A1_1] = nil
  end
end

-- Original source =?, lines 3346-3354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:ShowOrHideCommonHoverBg]
IVWarehouseTemplate.ShowOrHideCommonHoverBg = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = isvalid
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = isvalid
    L3_1 = A0_1.WBP_CommonHoverBg
    L2_1 = L2_1(L3_1)
    if L2_1 then
      if A1_1 then
        L2_1 = A0_1.WBP_CommonHoverBg
        L3_1 = L2_1
        L2_1 = L2_1.HitTestInvisible
        L2_1(L3_1)
      else
        L2_1 = A0_1.WBP_CommonHoverBg
        L3_1 = L2_1
        L2_1 = L2_1.Collapsed
        L2_1(L3_1)
      end
    end
  end
end

-- Original source =?, lines 3419-3427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_IsUsingGamepad]
IVWarehouseTemplate.IsUsingGamepad = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = _UPVALUE1_.GetCurrentInputType
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE2_.Gamepad
  L2_1 = L1_1 == L2_1
  return L2_1
end

-- Original source =?, lines 3429-3449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnFocusReceived]
IVWarehouseTemplate.OnFocusReceived = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1._InitShortcut
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.SetCurrentFocusItemView
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE2_
  L2_1 = "---InventoryNavManager:Set Start Item as: "
  L3_1 = A0_1.item
  L3_1 = L3_1.name
  L4_1 = "---"
  L1_1(L2_1, L3_1, L4_1)
  A0_1._bOnFocused = true
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
    if L1_1 then
      L1_1 = A0_1.item
      L1_1 = L1_1.InSlot
      L2_1 = L1_1
      L1_1 = L1_1.IsDepositorySlot
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = Timer
        L1_1 = L1_1.DelayCall
        L2_1 = 0
        
        function L3_1()
          local L0_2, L1_2, L2_2, L3_2
          L0_2 = Facade
          L0_2 = L0_2.UIManager
          L1_2 = L0_2
          L0_2 = L0_2.GetCurrentStackUI
          L0_2 = L0_2(L1_2)
          if L0_2 then
            L1_2 = L0_2.CheckAndScrollWarehouseOnFocus
            if L1_2 then
              L2_2 = L0_2
              L1_2 = L0_2.CheckAndScrollWarehouseOnFocus
              L3_2 = A0_1
              L1_2(L2_2, L3_2)
            end
          end
        end
        
        L1_1(L2_1, L3_1)
      end
    end
  end
end

-- Original source =?, lines 3451-3462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnFocusLost]
IVWarehouseTemplate.OnFocusLost = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.ForceStopLongPressTimer
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._RemoveShortcut
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.SetCurrentFocusItemView
  L2_1 = nil
  L1_1(L2_1)
  L1_1 = _UPVALUE2_
  L2_1 = "---InventoryNavManager:Set Start Item as:  nil (BlankItem Focus Lost) ---"
  L1_1(L2_1)
  A0_1._bOnFocused = false
end

-- Original source =?, lines 3465-3505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_InitShortcut]
IVWarehouseTemplate.InitShortcut = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.CheckRunWarehouseLogic
  L1_1 = L1_1()
  if L1_1 == false then
    L1_1 = _UPVALUE2_
    L2_1 = "-TAPD- 148026995 SHE3 HOTFIX"
    L1_1(L2_1)
    L1_1 = A0_1.item
    if L1_1 ~= nil then
      L1_1 = A0_1.item
      L1_1 = L1_1.InSlot
      if L1_1 ~= nil then
        L1_1 = A0_1.item
        L1_1 = L1_1.InSlot
        L1_1 = L1_1.SlotType
        L2_1 = ESlotType
        L2_1 = L2_1.KeyChainContainer
        if L1_1 == L2_1 then
          return
        end
    end
    else
      L1_1 = A0_1.item
      L2_1 = L1_1
      L1_1 = L1_1.GetFeature
      L3_1 = EFeatureType
      L3_1 = L3_1.Key
      L1_1 = L1_1(L2_1, L3_1)
      if L1_1 ~= nil then
        return
      end
    end
  end
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = A0_1.item
    L1_1 = L1_1.InSlot
    if L1_1 then
      L1_1 = A0_1.item
      L1_1 = L1_1.InSlot
      L1_1 = L1_1.SlotType
      L2_1 = ESlotType
      L2_1 = L2_1.KeyChainContainer
      if L1_1 == L2_1 then
        L1_1 = Module
        L1_1 = L1_1.Inventory
        L2_1 = L1_1
        L1_1 = L1_1.CheckKeyChainExpiredStatus
        L1_1 = L1_1(L2_1)
        if L1_1 then
          return
        end
      end
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1.IsNotAllowOperateInKeyManagement
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.CommonWidget
    L2_1 = L1_1
    L1_1 = L1_1.IsEnableGamepadSwapItem
    L1_1 = L1_1(L2_1)
    if L1_1 == true then
      L1_1 = A0_1.bHandleDrag
      if L1_1 == true then
        L1_1 = Module
        L1_1 = L1_1.CommonWidget
        L2_1 = L1_1
        L1_1 = L1_1.IsInSwapingItem
        L1_1 = L1_1(L2_1)
        if not L1_1 then
          L2_1 = A0_1
          L1_1 = A0_1.AddInputActionBinding
          L3_1 = "BeginSwapItem"
          L4_1 = EInputEvent
          L4_1 = L4_1.IE_Pressed
          L5_1 = A0_1._OnBeginSwapItem
          L6_1 = A0_1
          L7_1 = EDisplayInputActionPriority
          L7_1 = L7_1.UI_Pop
          L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
          A0_1._BeginSwapItemShortcut = L1_1
        end
      end
    end
  else
    L1_1 = Module
    L1_1 = L1_1.CommonWidget
    L2_1 = L1_1
    L1_1 = L1_1.IsEnableGamepadSwapItem
    L1_1 = L1_1(L2_1)
    if L1_1 == true then
      L1_1 = A0_1.bHandleDrag
      if L1_1 == true then
        L1_1 = Module
        L1_1 = L1_1.CommonWidget
        L2_1 = L1_1
        L1_1 = L1_1.IsInSwapingItem
        L1_1 = L1_1(L2_1)
        if not L1_1 then
          L2_1 = A0_1
          L1_1 = A0_1.AddInputActionBinding
          L3_1 = "BeginSwapItem"
          L4_1 = EInputEvent
          L4_1 = L4_1.IE_Pressed
          L5_1 = A0_1._OnBeginSwapItem
          L6_1 = A0_1
          L7_1 = EDisplayInputActionPriority
          L7_1 = L7_1.UI_Stack
          L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
          A0_1._BeginSwapItemShortcut = L1_1
        end
      end
    end
  end
end

-- Original source =?, lines 3507-3522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_RemoveShortcut]
IVWarehouseTemplate.RemoveShortcut = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1._BeginSwapItemShortcut
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._BeginSwapItemShortcut
    L1_1(L2_1, L3_1)
    A0_1._BeginSwapItemShortcut = nil
  end
  L1_1 = A0_1._BeginSwapItemShortcutA
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._BeginSwapItemShortcutA
    L1_1(L2_1, L3_1)
    A0_1._BeginSwapItemShortcutA = nil
  end
end

-- Original source =?, lines 3524-3552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnBeginSwapItem]
IVWarehouseTemplate.OnBeginSwapItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1.item
  if L1_1 == nil then
    return
  end
  L1_1 = A0_1.bHandleDrag
  if L1_1 ~= false then
    L1_1 = A0_1.item
    L2_1 = L1_1
    L1_1 = L1_1.IsInUsing
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      goto lbl_19
    end
  end
  do return end
  ::lbl_19::
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.IsInSwapingItem
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.IsNotCompletedSearched
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L1_1 = A0_1.item
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = "_OnBeginSwapItem"
    L1_1(L2_1)
    L1_1 = Module
    L1_1 = L1_1.CommonWidget
    L2_1 = L1_1
    L1_1 = L1_1.SetGamepadSwapItem
    L3_1 = true
    L4_1 = A0_1
    L5_1 = A0_1.item
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L2_1 = A0_1
    L1_1 = A0_1.SimLongPressedIMM
    L1_1(L2_1)
  end
end

-- Original source =?, lines 3554-3561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:AddBlankNavTarget]
IVWarehouseTemplate.AddBlankNavTarget = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.GetViewParent
    L3_1 = true
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L2_1 = L1_1.AddNavBlankItem
      if L2_1 then
        L3_1 = L1_1
        L2_1 = L1_1.AddNavBlankItem
        L4_1 = A0_1
        L2_1(L3_1, L4_1)
      end
    end
  end
end

-- Original source =?, lines 3563-3580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:CarryItemFromPopByGamepad]
IVWarehouseTemplate.CarryItemFromPopByGamepad = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.IsInOBMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1._IsUsingGamepad
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.ItemDetail
  L2_1 = L1_1
  L1_1 = L1_1.CloseAllPopUI
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1._OnDoubleClickLogic
  L1_1(L2_1)
  L1_1 = Module
  L1_1 = L1_1.CommonWidget
  L2_1 = L1_1
  L1_1 = L1_1.SetOpenedPopItemView
  L3_1 = nil
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 3582-3609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnGlobalHoverItemViewUseAnim]
IVWarehouseTemplate.OnGlobalHoverItemViewUseAnim = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1
  L4_1 = IsHD
  L4_1 = L4_1()
  if not L4_1 then
    return
  end
  L5_1 = A0_1
  L4_1 = A0_1._IsUsingGamepad
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    return
  end
  if A2_1 ~= nil then
    L4_1 = A0_1.item
    if L4_1 == A2_1 then
      if A1_1 == true then
        L5_1 = A0_1
        L4_1 = A0_1.HideTip
        L4_1(L5_1)
      else
        L4_1 = A0_1._bOnFocused
        if L4_1 == true and A3_1 == true then
          L4_1 = _UPVALUE1_.SetUserFocusToGameViewport
          L4_1()
          L4_1 = Timer
          L4_1 = L4_1.DelayCall
          L5_1 = 0.1
          
          function L6_1()
            local L0_2, L1_2, L2_2
            L0_2 = A0_1
            L1_2 = L0_2
            L0_2 = L0_2.IsVisible
            L0_2 = L0_2(L1_2)
            if L0_2 == true then
              L0_2 = _UPVALUE1_.SetUserFocusToWidget
              L1_2 = A0_1
              L2_2 = true
              L0_2(L1_2, L2_2)
            end
          end
          
          L4_1(L5_1, L6_1)
        end
      end
    end
  end
end

-- Original source =?, lines 3611-3614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:_OnAutoLootStateChange]
IVWarehouseTemplate.OnAutoLootStateChange = function(A0_1, A1_1)
  local L2_1, L3_1
  A0_1._shouldRefreshByAutoLootChange = true
  L3_1 = A0_1
  L2_1 = A0_1.RefreshView
  L2_1(L3_1)
end

-- Original source =?, lines 3616-3619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetSingleHoldKeyTip]
IVWarehouseTemplate.SetSingleHoldKeyTip = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.RemoveSubUIByParent
  L4_1 = A0_1
  L5_1 = A0_1._wtSingleHoldKeyTip
  L2_1(L3_1, L4_1, L5_1)
  A0_1._wtSingleHoldKeyTip = A1_1
end

-- Original source =?, lines 3626-3629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:ClearGamepadKeyTip]
IVWarehouseTemplate.ClearGamepadKeyTip = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.SetSingleHoldKeyTip
  L3_1 = nil
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 3631-3633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:GetSingleHoldKeyTip]
IVWarehouseTemplate.GetSingleHoldKeyTip = function(A0_1)
  local L1_1
  L1_1 = A0_1._wtSingleHoldKeyTip
  return L1_1
end

-- Original source =?, lines 3636-3638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:SetHandleSellModeMouseMove]
IVWarehouseTemplate.SetHandleSellModeMouseMove = function(A0_1, A1_1)
  A0_1.bHandleMouseMove = A1_1
end

-- Original source =?, lines 3640-3642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnDisableSellModeMouseMove]
IVWarehouseTemplate.OnDisableSellModeMouseMove = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.SetHandleSellModeMouseMove
  L3_1 = false
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 3644-3648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnNativeOnMouseMove]
IVWarehouseTemplate.OnNativeOnMouseMove = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = A0_1.bHandleMouseMove
  if L3_1 then
    L3_1 = Events
    L3_1 = L3_1.evtSellModeMouseMove
    L4_1 = L3_1
    L3_1 = L3_1.Invoke
    L5_1 = A2_1
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 3650-3657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVWarehouseTemplate][string:OnPakDownloadResult]
IVWarehouseTemplate.OnPakDownloadResult = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1
  if A2_1 then
    L5_1 = A0_1
    L4_1 = A0_1.GetComponent
    L6_1 = TopRightDownload
    L4_1 = L4_1(L5_1, L6_1)
    if L4_1 then
      L6_1 = L4_1
      L5_1 = L4_1.RefreshComponent
      L5_1(L6_1)
    end
  end
end

return IVWarehouseTemplate
