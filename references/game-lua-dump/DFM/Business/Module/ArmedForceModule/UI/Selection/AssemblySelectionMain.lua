-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblySelectionMain = {}

-- Original source =?, lines 52-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:Ctor]
AssemblySelectionMain.Ctor = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  A0_1._curProcessSlotType = nil
  A0_1._curProcessSlot = nil
  A0_1._curProcessSlotGroup = nil
  L1_1 = {}
  A0_1._weaponPresetDataList = L1_1
  A0_1._weaponPresetIndex = 1
  A0_1._canShowExchangeTips = true
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "CanvasPanel_0"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtCanvasRoot = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFCanvasPanel_1"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtImportSchemeCanvas = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "WBP_DFCommonButtonV3S1"
  L4_1 = DFCommonButtonOnly
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtImportSchemeBtn = L1_1
  L1_1 = A0_1._wtImportSchemeBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnClicked"
  L4_1 = A0_1.OnImportSchemeBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "SelectionAssemblyDroDownBox"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtTopRightRoot = L1_1
  L1_1 = UIUtil
  L1_1 = L1_1.WndWaterfallScrollBox
  L2_1 = A0_1
  L3_1 = "wtWaterFallList"
  L4_1 = A0_1._OnGetItemCount
  L5_1 = A0_1._OnProcessItemWidget
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
  A0_1._wtWaterFallList = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFBorder_1"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtWaterFallListBorder = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "BtnPan1"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtBtnPan1 = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "WBP_CommonButtonV1S1"
  L4_1 = DFCommonButtonOnly
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtOperaBtn = L1_1
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnClicked"
  L4_1 = A0_1.OnProcessBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnDeClicked"
  L4_1 = A0_1.OnProcessBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1._CancelProcessing
  L3_1 = assemblySelectionData
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "RemoveBtn"
  L4_1 = DFCommonButtonOnly
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtRemoveBtn = L1_1
  L1_1 = A0_1._wtRemoveBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnClicked"
  L4_1 = A0_1.OnProcessBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtRemoveBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnDeClicked"
  L4_1 = A0_1.OnProcessBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "WBP_CommonButtonV1S2_1"
  L4_1 = DFCommonButtonOnly
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtAuxiliaryBtn = L1_1
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnClicked"
  L4_1 = A0_1.OnAssemblyBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnDeClicked"
  L4_1 = A0_1.OnAssemblyBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.Wnd
    L3_1 = "WBP_CommonIconButton_PC"
    L4_1 = DFCommonButtonOnly
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1._wtDurabilityBtn = L1_1
    L1_1 = A0_1._wtDurabilityBtn
    L2_1 = L1_1
    L1_1 = L1_1.Event
    L3_1 = "OnClicked"
    L4_1 = A0_1.OnDurabilityBtnClicked
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L2_1 = A0_1
    L1_1 = A0_1.Wnd
    L3_1 = "WBP_CommonKeyIconBox_110"
    L4_1 = UIWidgetBase
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1._wtInputKey = L1_1
    L1_1 = A0_1._wtInputKey
    L2_1 = L1_1
    L1_1 = L1_1.SetOnlyDisplayOnGamepad
    L3_1 = true
    L1_1(L2_1, L3_1)
    L1_1 = A0_1._wtInputKey
    L2_1 = L1_1
    L1_1 = L1_1.InitByDisplayInputActionName
    L3_1 = "Assembly_Purchase_Diff_Durability_Gamepad"
    L4_1 = true
    L5_1 = 0
    L6_1 = true
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  else
    L2_1 = A0_1
    L1_1 = A0_1.Wnd
    L3_1 = "WBP_CommonIconButton_Mobile"
    L4_1 = DFCommonButtonOnly
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1._wtDurabilityBtn = L1_1
    L1_1 = A0_1._wtDurabilityBtn
    L2_1 = L1_1
    L1_1 = L1_1.Event
    L3_1 = "OnClicked"
    L4_1 = A0_1.OnDurabilityBtnClicked
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFSizeBox_1"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtExchangeTips = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "BtnPan2"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtBtnPan2 = L1_1
  L1_1 = A0_1._wtBtnPan2
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "CommonButtonV1S_3"
  L4_1 = DFCommonButtonOnly
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtBuleprintBuyBtn = L1_1
  L1_1 = A0_1._wtBuleprintBuyBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnClicked"
  L4_1 = A0_1.OnBuleprintBuyBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtBuleprintBuyBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnDeClicked"
  L4_1 = A0_1.OnBuleprintBuyBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "wtBuleprintProductCanvas"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtBuleprintProductCanvas = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "wtBuleprintProductBar"
  L4_1 = UIProgressBar
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtBuleprintProductBar = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "DFTextBlock_79"
  L4_1 = UITextBlock
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtBuleprintProductCoolDownText = L1_1
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "WBP_CommonIconButton"
  L4_1 = DFCommonButtonOnly
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtCommonButtonIcon = L1_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = A0_1._wtCommonButtonIcon
    L2_1 = L1_1
    L1_1 = L1_1.Event
    L3_1 = "OnClicked"
    L4_1 = A0_1.OnRandomClicked
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "WBP_ItemDetailView_Streamline"
  L4_1 = LuaUIBaseView
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtItemViewStreamline = L1_1
  L1_1 = A0_1._wtItemViewStreamline
  if L1_1 then
    L1_1 = A0_1._wtItemViewStreamline
    L2_1 = L1_1
    L1_1 = L1_1.SetWeaponDetailIsHideBtn
    L3_1 = true
    L1_1(L2_1, L3_1)
    L1_1 = A0_1._wtItemViewStreamline
    L2_1 = L1_1
    L1_1 = L1_1.SetShowWeaponDetailCheckBox
    L3_1 = false
    L1_1(L2_1, L3_1)
  end
  L1_1 = {}
  A0_1._wtUnLockTipsList = L1_1
  L1_1 = 1
  L2_1 = 2
  L3_1 = 1
  for L4_1 = L1_1, L2_1, L3_1 do
    L6_1 = A0_1
    L5_1 = A0_1.Wnd
    L7_1 = "WBP_AssemblyMapNeed_"
    L8_1 = L4_1
    L7_1 = L7_1 .. L8_1
    L8_1 = UIWidgetBase
    L5_1 = L5_1(L6_1, L7_1, L8_1)
    L7_1 = L5_1
    L6_1 = L5_1.Collapsed
    L6_1(L7_1)
    L6_1 = table
    L6_1 = L6_1.insert
    L7_1 = A0_1._wtUnLockTipsList
    L8_1 = L5_1
    L6_1(L7_1, L8_1)
  end
  L1_1 = UIUtil
  L1_1 = L1_1.WndTipsAnchor
  L2_1 = A0_1._wtUnLockTipsList
  L2_1 = L2_1[2]
  L3_1 = "wtDFTipsAnchor"
  L4_1 = A0_1._ShowComparePriceTips
  L5_1 = A0_1._CloseComparePriceTips
  L6_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  A0_1._wtDFTipsAnchor = L1_1
  L1_1 = UIUtil
  L1_1 = L1_1.WndTipsAnchor
  L2_1 = A0_1._wtUnLockTipsList
  L2_1 = L2_1[1]
  L3_1 = "wtDFTipsAnchor"
  L4_1 = A0_1._ShowDurabilityTips
  L5_1 = A0_1._CloseDurabilityTips
  L6_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  A0_1._wtDFTipsAnchor1 = L1_1
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.SetRenderOpacity
  L3_1 = 0
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtRemoveBtn
  L2_1 = L1_1
  L1_1 = L1_1.SetRenderOpacity
  L3_1 = 0
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.Hidden
  L1_1(L2_1)
  A0_1._scrollStopHandle = nil
  L1_1 = DFHD_LUA
  if L1_1 == 1 then
    L1_1 = Module
    L1_1 = L1_1.CommonBar
    L2_1 = L1_1
    L1_1 = L1_1.RegStackUITopBarStyle
    L3_1 = A0_1
    L4_1 = Module
    L4_1 = L4_1.CommonBar
    L4_1 = L4_1.Config
    L4_1 = L4_1.TopBarStyle
    L4_1 = L4_1.DefaultSecondary
    L1_1(L2_1, L3_1, L4_1)
  end
  L1_1 = {}
  A0_1._fetchAdapterTimerHandles = L1_1
  L1_1 = {}
  A0_1._bFetchAdapterCD = L1_1
  A0_1._bRefreshBtnFromAuctionRes = false
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = FVector2D
    L2_1 = 0
    L3_1 = 0
    L1_1 = L1_1(L2_1, L3_1)
    A0_1._RotationVec = L1_1
    L1_1 = A0_1._wtItemViewStreamline
    L2_1 = L1_1
    L1_1 = L1_1.Wnd
    L3_1 = "wScrollBoxContent"
    L4_1 = UIWidgetBase
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1._wtItemViewStreamline_ScrollBox = L1_1
    L2_1 = A0_1
    L1_1 = A0_1._InitHallMainDisplayCtrl
    L1_1(L2_1)
  end
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "Download_Panel"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtDownloadPanel = L1_1
  L1_1 = A0_1._wtDownloadPanel
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.Wnd
  L3_1 = "WBP_CommonDownload"
  L4_1 = UIWidgetBase
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1._wtDownloadWidget = L1_1
  L1_1 = {}
  A0_1._realWeaponTypeList = L1_1
  A0_1._hasPlayDurabilityAnim = false
  L1_1 = CreateCallBack
  L2_1 = A0_1.OnWidgetClicked
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._onWidgetClickedCB = L1_1
  L1_1 = CreateCallBack
  L2_1 = A0_1.OnPresetCheckedTabIndexChanged
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  A0_1._onPresetCheckedTabIndexChangedCB = L1_1
end

-- Original source =?, lines 171-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnHideBegin]
AssemblySelectionMain.OnHideBegin = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.ReleaseTimer
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.RestoreData
  L1_1(L2_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._DisableNavigation
    L1_1(L2_1)
    L2_1 = A0_1
    L1_1 = A0_1._RemoveShortcuts
    L1_1(L2_1)
  end
  L1_1 = Facade
  L1_1 = L1_1.HallSceneManager
  L2_1 = L1_1
  L1_1 = L1_1.GetSceneCtrlBySubStage
  L3_1 = ESubStage
  L3_1 = L3_1.MainFlowLobby
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L2_1 = A0_1.activeHandle
    if L2_1 then
      L2_1 = L1_1.OnWindowActive
      L3_1 = L2_1
      L2_1 = L2_1.Remove
      L4_1 = A0_1.activeHandle
      L2_1(L3_1, L4_1)
      A0_1.activeHandle = nil
    end
  end
end

-- Original source =?, lines 192-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnClose]
AssemblySelectionMain.OnClose = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._bRandomBtnMode
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._ExitRandomBtnMode
    L1_1(L2_1)
  end
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.ClearSubUIByParent
  L3_1 = A0_1
  L4_1 = A0_1._wtTopRightRoot
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetCurPropSlotSubType
  L3_1 = 0
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetCurSelectedSlot
  L3_1 = nil
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetCurOperaAssemblySelectionDataIdx
  L3_1 = nil
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L2_1 = L1_1
  L1_1 = L1_1.SetAssemblyCompletePropInfo
  L3_1 = nil
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetlimitGroupDataMap
  L3_1 = {}
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.UnRegisterEventListeners
  L1_1(L2_1)
end

-- Original source =?, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnActivate]
AssemblySelectionMain.OnActivate = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.RegisterEventListeners
  L1_1(L2_1)
end

-- Original source =?, lines 210-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnDeactivate]
AssemblySelectionMain.OnDeactivate = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1._wtPresetDownBoxInsId
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.ClosePresetDownBox
    L1_1(L2_1)
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.RemoveSubUI
    L3_1 = A0_1
    L4_1 = UIName2ID
    L4_1 = L4_1.CommonItemViewDropDownBox
    L5_1 = A0_1._wtPresetDownBoxInsId
    L1_1(L2_1, L3_1, L4_1, L5_1)
    A0_1._wtPresetDownBoxInsId = nil
  end
  L1_1 = A0_1._wtWaterFallList
  L2_1 = L1_1
  L1_1 = L1_1.RecycleAllItem
  L1_1(L2_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetCurPropSlotSubType
  L3_1 = 0
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetCurSelectedSlot
  L3_1 = nil
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetCurOperaAssemblySelectionDataIdx
  L3_1 = nil
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L2_1 = L1_1
  L1_1 = L1_1.SetAssemblyCompletePropInfo
  L3_1 = nil
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.SetlimitGroupDataMap
  L3_1 = {}
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.ResetFetchAdapterTimers
  L1_1(L2_1)
  L2_1 = A0_1
  L1_1 = A0_1.UnRegisterEventListeners
  L1_1(L2_1)
end

-- Original source =?, lines 226-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnShowBegin]
AssemblySelectionMain.OnShowBegin = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.InitBySlotClicked
  L3_1 = A0_1._curProcessSlotType
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.InitData
  L1_1(L2_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Config
  L1_1 = L1_1.evtAssemblySelectionMainShow
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._EnableNavigation
    L1_1(L2_1)
  end
  A0_1._hasPlayDurabilityAnim = false
end

-- Original source =?, lines 242-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnShow]
AssemblySelectionMain.OnShow = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = UIUtil
    L1_1 = L1_1.AddScrollBoxClickStopScroll
    L2_1 = A0_1._wtWaterFallList
    L3_1 = A0_1
    L1_1 = L1_1(L2_1, L3_1)
    A0_1._scrollStopHandle = L1_1
  end
  L1_1 = Server
  L1_1 = L1_1.ShopServer
  L2_1 = L1_1
  L1_1 = L1_1.SetLimitClicker
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.LobbySOLChallenge
  L2_1 = L1_1
  L1_1 = L1_1.CheckInSOLChallengeMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = ESlotGroup
    L1_1 = L1_1.SOLChallenge
    if L1_1 then
      goto lbl_28
    end
  end
  L1_1 = ESlotGroup
  L1_1 = L1_1.Player
  ::lbl_28::
  L2_1 = Module
  L2_1 = L2_1.Gunsmith
  L3_1 = L2_1
  L2_1 = L2_1.TryParseShareCodeByClipboard
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 251-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnHide]
AssemblySelectionMain.OnHide = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.ReleaseTimer
  L1_1(L2_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = A0_1._scrollStopHandle
    if L1_1 then
      L1_1 = UIUtil
      L1_1 = L1_1.RemoveScrollBoxClickStopScroll
      L2_1 = A0_1._scrollStopHandle
      L1_1(L2_1)
      A0_1._scrollStopHandle = nil
    end
  end
  L1_1 = Server
  L1_1 = L1_1.ShopServer
  L2_1 = L1_1
  L1_1 = L1_1.SetLimitClicker
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.Guide
  L2_1 = L1_1
  L1_1 = L1_1.SendMsg
  L3_1 = EGuideMsgSig
  L3_1 = L3_1.AssemblySelectionMainHide
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 261-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnInitExtraData]
AssemblySelectionMain.OnInitExtraData = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L3_1 = Module
  L3_1 = L3_1.LobbySOLChallenge
  L4_1 = L3_1
  L3_1 = L3_1.CheckInSOLChallengeMode
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = ESlotGroup
    L3_1 = L3_1.SOLChallenge
    if L3_1 then
      goto lbl_13
    end
  end
  L3_1 = ESlotGroup
  L3_1 = L3_1.Player
  ::lbl_13::
  L4_1 = setdefault
  L5_1 = A2_1
  L6_1 = L3_1
  L4_1 = L4_1(L5_1, L6_1)
  A2_1 = L4_1
  L5_1 = A0_1
  L4_1 = A0_1._CancelProcessing
  L6_1 = assemblySelectionData
  L4_1(L5_1, L6_1)
  A0_1._curProcessSlotType = A1_1
  A0_1._curProcessSlotGroup = A2_1
  L4_1 = Module
  L4_1 = L4_1.CommonBar
  L5_1 = L4_1
  L4_1 = L4_1.RegStackUITopBarTitle
  L6_1 = A0_1
  L7_1 = string
  L7_1 = L7_1.format
  L8_1 = _UPVALUE1_.Loc
  L8_1 = L8_1.SelectTitle
  L9_1 = Module
  L9_1 = L9_1.Inventory
  L9_1 = L9_1.Config
  L9_1 = L9_1.SlotNameMapping
  L10_1 = Server
  L10_1 = L10_1.InventoryServer
  L11_1 = L10_1
  L10_1 = L10_1.GetSlot
  L12_1 = A0_1._curProcessSlotType
  L13_1 = A0_1._curProcessSlotGroup
  L10_1 = L10_1(L11_1, L12_1, L13_1)
  L10_1 = L10_1.SlotType
  L9_1 = L9_1[L10_1]
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L7_1(L8_1, L9_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  L4_1 = A0_1._wtDownloadWidget
  L5_1 = L4_1
  L4_1 = L4_1.SelfHitTestInvisible
  L4_1(L5_1)
end

-- Original source =?, lines 280-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnAnimFinished]
AssemblySelectionMain.OnAnimFinished = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1.WBP_AssemblyFirearmsMain_in
  if A1_1 == L2_1 then
    L2_1 = Module
    L2_1 = L2_1.ArmedForce
    L2_1 = L2_1.Config
    L2_1 = L2_1.evtSelectionEquipMainOpenFinish
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L2_1(L3_1)
  end
end

-- Original source =?, lines 291-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:RegisterEventListeners]
AssemblySelectionMain.RegisterEventListeners = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtPostUpdateDeposData
  L4_1 = A0_1.OnPostUpdateDeposData
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.EquipmentServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSelectionChangeFinished
  L4_1 = A0_1.OnSelectionChangeFinished
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtItemRepaireSuccess
  L4_1 = A0_1.OnItemInfoUpdate
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtAssemblySelectionDataListGenerated
  L4_1 = A0_1.OnAssemblySelectionDataListGenerated
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtPresetFitSampleItem
  L4_1 = A0_1._OnPresetFitSampleItem
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.HeroServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSOLUsedHeroIdChanged
  L4_1 = A0_1._OnHeroUsed
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.AuctionServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnCSAuctionGetSaleListBatchRes
  L4_1 = A0_1._OnCSAuctionGetSaleListBatchRes
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtInventoryFetchFinished
  L4_1 = A0_1.OnInventoryFetchFinished
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Module
  L3_1 = L3_1.LitePackage
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtDownloadManagerNtfModuleDownloadResult
  L4_1 = A0_1._OnDownloadeFinishedCheck
  L5_1 = A0_1
  L6_1 = false
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.CollectionServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtCollectionRandomSkinPoolUpdate
  L4_1 = A0_1._OnRandomSkinPoolChanged
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = Server
  L3_1 = L3_1.CollectionServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtCollectionRandomSkinPoolToggled
  L4_1 = A0_1._OnRandomSkinPoolChanged
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.AddLuaEvent
    L3_1 = A0_1._wtItemViewStreamline
    L3_1 = L3_1.evtOnMouseEnter
    L4_1 = A0_1._OnMouseEnterItemView
    L5_1 = A0_1
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  L1_1 = Facade
  L1_1 = L1_1.HallSceneManager
  L2_1 = L1_1
  L1_1 = L1_1.GetSceneCtrlBySubStage
  L3_1 = ESubStage
  L3_1 = L3_1.MainFlowLobby
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
  end
end

-- Original source =?, lines 316-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:UnRegisterEventListeners]
AssemblySelectionMain.UnRegisterEventListeners = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtPostUpdateDeposData
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.EquipmentServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSelectionChangeFinished
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtItemRepaireSuccess
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtAssemblySelectionDataListGenerated
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtPresetFitSampleItem
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.HeroServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtSOLUsedHeroIdChanged
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.AuctionServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnCSAuctionGetSaleListBatchRes
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.InventoryServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtInventoryFetchFinished
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Module
  L3_1 = L3_1.LitePackage
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtDownloadManagerNtfModuleDownloadResult
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.CollectionServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtCollectionRandomSkinPoolUpdate
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.RemoveLuaEvent
  L3_1 = Server
  L3_1 = L3_1.CollectionServer
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtCollectionRandomSkinPoolToggled
  L1_1(L2_1, L3_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveLuaEvent
    L3_1 = A0_1._wtItemViewStreamline
    L3_1 = L3_1.evtOnMouseEnter
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 336-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnGetItemCount]
AssemblySelectionMain.OnGetItemCount = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetAssemblySelectionDataList
  L1_1 = L1_1(L2_1)
  L2_1 = #L1_1
  if not L2_1 then
    L2_1 = 0
  end
  return L2_1
end

-- Original source =?, lines 341-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnProcessItemWidget]
AssemblySelectionMain.OnProcessItemWidget = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.GetAssemblySelectionDataList
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1[A1_1]
  if L4_1 then
    L6_1 = A2_1
    L5_1 = A2_1.Visible
    L5_1(L6_1)
    L6_1 = A2_1
    L5_1 = A2_1.InitSelectionData
    L7_1 = L4_1
    L8_1 = A1_1
    L9_1 = A0_1._curProcessSlotGroup
    L10_1 = A0_1._onWidgetClickedCB
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  else
    L6_1 = A2_1
    L5_1 = A2_1.Collapsed
    L5_1(L6_1)
  end
end

-- Original source =?, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:RefreshAllItems]
AssemblySelectionMain.RefreshAllItems = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._wtWaterFallList
  L2_1 = L1_1
  L1_1 = L1_1.RefreshAllItems
  L1_1(L2_1)
end

-- Original source =?, lines 357-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnRandomSkinPoolChanged]
AssemblySelectionMain.OnRandomSkinPoolChanged = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1.RefreshAllItems
  L1_1(L2_1)
end

-- Original source =?, lines 362-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnAssemblySelectionDataListGenerated]
AssemblySelectionMain.OnAssemblySelectionDataListGenerated = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1
  L1_1 = A0_1._InternalSetDownloadPanel
  L3_1 = false
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtNavGroup
  if L1_1 then
    L1_1 = A0_1._wtNavGroup
    L2_1 = L1_1
    L1_1 = L1_1.SetFocusRecoveryEnabled
    L3_1 = false
    L1_1(L2_1, L3_1)
  end
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.SetRenderOpacity
  L3_1 = 0
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtRemoveBtn
  L2_1 = L1_1
  L1_1 = L1_1.SetRenderOpacity
  L3_1 = 0
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.Hidden
  L1_1(L2_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetAssemblySelectionDataList
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = next
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._SetLimitGroupDataMap
      L4_1 = L1_1
      L2_1(L3_1, L4_1)
  end
  else
    L2_1 = Facade
    L2_1 = L2_1.HallSceneManager
    L3_1 = L2_1
    L2_1 = L2_1.CallSceneCtrlFunctionBySubstage
    L4_1 = ESubStage
    L4_1 = L4_1.HallMain
    L5_1 = "ResetDisplayItem"
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = Facade
    L2_1 = L2_1.HallSceneManager
    L3_1 = L2_1
    L2_1 = L2_1.CallSceneCtrlFunctionBySubstage
    L4_1 = ESubStage
    L4_1 = L4_1.HallMain
    L5_1 = "ResetDisplayWeapon"
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = A0_1._wtBtnPan1
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
    L2_1 = A0_1._wtBtnPan2
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
    L2_1 = A0_1._wtItemViewStreamline
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
  end
  L2_1 = Timer
  L2_1 = L2_1.DelayCall
  L3_1 = 0

  function L4_1()
    local L0_2, L1_2, L2_2
    L0_2 = A0_1._wtWaterFallList
    L1_2 = L0_2
    L0_2 = L0_2.RefreshAllItems
    L0_2(L1_2)
    L0_2 = A0_1._wtNavGroup
    if L0_2 then
      L0_2 = A0_1._wtNavGroup
      L1_2 = L0_2
      L0_2 = L0_2.SetFocusRecoveryEnabled
      L2_2 = true
      L0_2(L1_2, L2_2)
    end
    L0_2 = IsBuildRegionCN
    L0_2 = L0_2()
    if not L0_2 then
      L0_2 = Timer
      L0_2 = L0_2.DelayCall
      L1_2 = 0
      
      function L2_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_1._wtWaterFallList
        L1_3 = L0_3
        L0_3 = L0_3.RefreshAllItems
        L0_3(L1_3)
        L0_3 = A0_1._wtNavGroup
        if L0_3 then
          L0_3 = A0_1._wtNavGroup
          L1_3 = L0_3
          L0_3 = L0_3.SetFocusRecoveryEnabled
          L2_3 = true
          L0_3(L1_3, L2_3)
        end
      end
      
      L0_2(L1_2, L2_2)
    end
  end

  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurPropSlotSubType
  L2_1 = L2_1(L3_1)
  L3_1 = nil
  L4_1 = _UPVALUE1_.IsSOLArmedForceSlotType
  L5_1 = A0_1._curProcessSlotType
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L4_1 = Timer
    L4_1 = L4_1.DelayCall
    L5_1 = 0.2
    
    function L6_1(A0_2)
      local L1_2, L2_2
      L2_2 = A0_2
      L1_2 = A0_2.SelectFirstItem
      L1_2(L2_2)
    end
    
    L7_1 = A0_1
    L4_1(L5_1, L6_1, L7_1)
  else
    L4_1 = Timer
    L4_1 = L4_1.DelayCall
    L5_1 = 0.2
    
    function L6_1(A0_2)
      local L1_2, L2_2
      L2_2 = A0_2
      L1_2 = A0_2.SelectFirstItem
      L1_2(L2_2)
    end
    
    L7_1 = A0_1
    L4_1(L5_1, L6_1, L7_1)
  end
end

-- Original source =?, lines 418-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:SelectFirstItem]
AssemblySelectionMain.SelectFirstItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = -1
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetAssemblySelectionDataList
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = #L2_1
    if L3_1 == 0 then
      L1_1 = -1
    else
      L3_1 = _UPVALUE1_.IsSOLArmedForceSlotType
      L4_1 = A0_1._curProcessSlotType
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L1_1 = 1
      else
        L3_1 = A0_1._curProcessSlot
        L4_1 = L3_1
        L3_1 = L3_1.IsBulletSlot
        L3_1 = L3_1(L4_1)
        if L3_1 then
          L3_1 = A0_1._curProcessSlot
          L4_1 = L3_1
          L3_1 = L3_1.GetEquipItem
          L3_1 = L3_1(L4_1)
          if L3_1 then
            L4_1 = Module
            L4_1 = L4_1.ArmedForce
            L4_1 = L4_1.Field
            L5_1 = L4_1
            L4_1 = L4_1.GetAssemblySelectionDataByTypeAndId
            L6_1 = _UPVALUE2_.ESelectionDataType
            L6_1 = L6_1.GItemData
            L7_1 = L3_1.id
            L4_1 = L4_1(L5_1, L6_1, L7_1)
            L5_1 = Module
            L5_1 = L5_1.ArmedForce
            L5_1 = L5_1.Field
            L6_1 = L5_1
            L5_1 = L5_1.GetAssemblySelectionDataIdx
            L7_1 = L4_1
            L5_1 = L5_1(L6_1, L7_1)
            if L5_1 then
              L1_1 = L5_1
            end
          else
            L1_1 = 1
          end
        else
          L3_1 = Module
          L3_1 = L3_1.ArmedForce
          L3_1 = L3_1.Field
          L4_1 = L3_1
          L3_1 = L3_1.GetCurOperaAssemblySelectionDataIdx
          L3_1 = L3_1(L4_1)
          if L3_1 then
            L4_1 = A0_1._wtWaterFallList
            L5_1 = L4_1
            L4_1 = L4_1.ScrollToIndex
            L6_1 = L3_1
            L4_1(L5_1, L6_1)
            L1_1 = L3_1
          else
            L4_1 = _UPVALUE1_.IsSOLWeaponSlotType
            L5_1 = A0_1._curProcessSlot
            L5_1 = L5_1.SlotType
            L4_1 = L4_1(L5_1)
            if L4_1 then
              L4_1 = A0_1._curProcessSlot
              L5_1 = L4_1
              L4_1 = L4_1.GetEquipItem
              L4_1 = L4_1(L5_1)
              if L4_1 then
                L1_1 = 1
              else
                L4_1 = ipairs
                L5_1 = L2_1
                L4_1, L5_1, L6_1 = L4_1(L5_1)
                for L7_1, L8_1 in L4_1, L5_1, L6_1 do
                  L10_1 = L8_1
                  L9_1 = L8_1.GetIsGoodsData
                  L9_1 = L9_1(L10_1)
                  if not L9_1 then
                    L10_1 = L8_1
                    L9_1 = L8_1.GetIsDeposData
                    L9_1 = L9_1(L10_1)
                    if not L9_1 then
                      goto lbl_97
                    end
                    L10_1 = L8_1
                    L9_1 = L8_1.GetRepresentativeItem
                    L9_1 = L9_1(L10_1)
                    L10_1 = L9_1
                    L9_1 = L9_1.IsEquipped
                    L9_1 = L9_1(L10_1)
                    if L9_1 then
                      goto lbl_97
                    end
                  end
                  L1_1 = L7_1
                  do break end
                  ::lbl_97::
                  if L1_1 == -1 then
                    L1_1 = 1
                  end
                end
              end
            else
              L1_1 = 1
            end
          end
        end
      end
    end
  else
    L1_1 = -1
  end
  if L1_1 <= 0 then
    L4_1 = A0_1
    L3_1 = A0_1._InternalSetDownloadPanel
    L5_1 = false
    L3_1(L4_1, L5_1)
  end
  L4_1 = A0_1
  L3_1 = A0_1.DoSelectCommonItem
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
  L3_1 = IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _UPVALUE3_.FocusWidgetByProxy
    L4_1 = A0_1._wtNavGroup
    L5_1 = {}
    L6_1 = L1_1
    L5_1[1] = L6_1
    L6_1 = true
    L3_1(L4_1, L5_1, L6_1)
  end
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Config
  L3_1 = L3_1.evtOnAssemblySelectionMainSelectFirstItemDone
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L3_1(L4_1)
end

-- Original source =?, lines 500-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:InitBySlotClicked]
AssemblySelectionMain.InitBySlotClicked = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = A1_1
  L5_1 = A0_1._curProcessSlotGroup
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SetCurSelectedSlot
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  A0_1._curProcessSlot = L2_1
  A0_1._selectedItemSlotType = A1_1
  L4_1 = A0_1
  L3_1 = A0_1.InitOperationTypeBySlot
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.InitSubTabsBySlot
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 511-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:InitOperationTypeBySlot]
AssemblySelectionMain.InitOperationTypeBySlot = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A1_1
  L2_1 = A1_1.IsMedicineSlot
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = A1_1
    L2_1 = A1_1.IsBulletSlot
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_17
    end
  end
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetCurOperationType
  L4_1 = _UPVALUE1_.ESelectionOperationType
  L4_1 = L4_1.Batch
  L2_1(L3_1, L4_1)
  goto lbl_24
  ::lbl_17::
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetCurOperationType
  L4_1 = _UPVALUE1_.ESelectionOperationType
  L4_1 = L4_1.Single
  L2_1(L3_1, L4_1)
  ::lbl_24::
end

-- Original source =?, lines 520-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:InitSubTabsBySlot]
AssemblySelectionMain.InitSubTabsBySlot = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L2_1 = IsHD
  L2_1 = L2_1()
  if not L2_1 then
    L3_1 = A1_1
    L2_1 = A1_1.IsWeaponSlot
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = A1_1
      L2_1 = A1_1.GetSelfSlotConfig
      L2_1 = L2_1(L3_1)
      L3_1 = L2_1
      L2_1 = L2_1.IsSOLMeleeWeaponSlot
      L2_1 = L2_1(L3_1)
      if not L2_1 then
        L3_1 = A0_1
        L2_1 = A0_1.Bp_SetType
        L4_1 = 0
        L2_1(L3_1, L4_1)
    end
  end
  else
    L3_1 = A0_1
    L2_1 = A0_1.Bp_SetType
    L4_1 = 1
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE1_.IsSOLWeaponSlotType
  L3_1 = A0_1._curProcessSlotType
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = nil
    L3_1 = nil
    L4_1 = nil
    L5_1 = nil
    L7_1 = A1_1
    L6_1 = A1_1.IsMainWeaponSlot
    L6_1 = L6_1(L7_1)
    if L6_1 then
      function L6_1(A0_2)
        local L1_2, L2_2
        
        L1_2 = _UPVALUE0_.TabWeaponTypeList
        L1_2 = L1_2[A0_2]
        if not L1_2 then
          L1_2 = 0
        end
        L2_2 = ItemConfig
        L2_2 = L2_2.EWeaponItemType
        L2_2 = L2_2.Pistol
        L2_2 = L1_2 ~= L2_2
        return L2_2
      end
      
      L2_1 = L6_1
      L6_1 = _UPVALUE3_.GenTabListWithAll
      L7_1 = L2_1
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      L5_1 = L8_1
      L4_1 = L7_1
      L3_1 = L6_1
    else
      function L6_1(A0_2)
        local L1_2, L2_2
        
        L1_2 = _UPVALUE0_.TabWeaponTypeList
        L1_2 = L1_2[A0_2]
        if not L1_2 then
          L1_2 = 0
        end
        L2_2 = L1_2 == 0
        return L2_2
      end
      
      L2_1 = L6_1
      L6_1 = _UPVALUE3_.GenTabListWithAll
      L7_1 = L2_1
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      L5_1 = L8_1
      L4_1 = L7_1
      L3_1 = L6_1
    end
    L6_1 = 1
    L7_1 = Module
    L7_1 = L7_1.ArmedForce
    L7_1 = L7_1.Field
    L8_1 = L7_1
    L7_1 = L7_1.GetCurPropSlotSubType
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L8_1 = table
      L8_1 = L8_1.find
      L9_1 = L5_1
      
      function L10_1(A0_2, A1_2)
        local L2_2
        L2_2 = _UPVALUE0_
        L2_2 = A0_2 == L2_2
        return L2_2
      end
      
      L8_1, L9_1 = L8_1(L9_1, L10_1)
      if L9_1 then
        L6_1 = L9_1
      end
    end
    A0_1._realWeaponTypeList = L5_1
    L8_1 = Module
    L8_1 = L8_1.CommonBar
    L9_1 = L8_1
    L8_1 = L8_1.RegStackUITopBarTabGroupRegInfo
    L10_1 = A0_1
    L11_1 = {}
    L11_1.tabTxtList = L3_1
    L11_1.imgPathList = L4_1
    L12_1 = SafeCallBack
    L13_1 = A0_1._OnMainTabClicked
    L14_1 = A0_1
    L12_1 = L12_1(L13_1, L14_1)
    L11_1.fCallbackIns = L12_1
    L12_1 = FVector2D
    L13_1 = 1904
    L14_1 = 96
    L12_1 = L12_1(L13_1, L14_1)
    L11_1.tabGroupSize = L12_1
    L12_1 = FMargin
    L13_1 = 0
    L14_1 = 0
    L15_1 = 16
    L16_1 = 0
    L12_1 = L12_1(L13_1, L14_1, L15_1, L16_1)
    L11_1.tabSpaceMargin = L12_1
    L11_1.defalutIdx = L6_1
    L8_1(L9_1, L10_1, L11_1)
    L8_1 = A0_1._wtPresetDownBoxInsId
    if L8_1 then
      L8_1 = Facade
      L8_1 = L8_1.UIManager
      L9_1 = L8_1
      L8_1 = L8_1.AddSubUI
      L10_1 = A0_1
      L11_1 = UIName2ID
      L11_1 = L11_1.CommonItemViewDropDownBox
      L12_1 = A0_1._wtTopRightRoot
      L13_1 = A0_1._wtPresetDownBoxInsId
      L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
    else
      L8_1 = Facade
      L8_1 = L8_1.UIManager
      L9_1 = L8_1
      L8_1 = L8_1.AddSubUI
      L10_1 = A0_1
      L11_1 = UIName2ID
      L11_1 = L11_1.CommonItemViewDropDownBox
      L12_1 = A0_1._wtTopRightRoot
      L8_1, L9_1 = L8_1(L9_1, L10_1, L11_1, L12_1)
      A0_1._wtPresetDownBoxInsId = L9_1
      L10_1 = getfromweak
      L11_1 = L8_1
      L10_1 = L10_1(L11_1)
      if L10_1 then
        L11_1 = {}
        L12_1 = Module
        L12_1 = L12_1.ArmedForce
        L12_1 = L12_1.Config
        L12_1 = L12_1.Loc
        L12_1 = L12_1.DropDownBoxTitle
        L11_1.tabName = L12_1
        L12_1 = UIName2ID
        L12_1 = L12_1.CommonItemViewDropDownItem
        L11_1.subUINavID = L12_1
        L11_1.caller = A0_1
        L12_1 = A0_1.OnGetPresetCount
        L11_1.fOnGetPresetCount = L12_1
        L12_1 = A0_1.OnPresetProcessTabItemWidget
        L11_1.fOnPresetProcessTabItemWidget = L12_1
        L12_1 = A0_1.OnCheckedBoxStateChangedNative
        L11_1.fOnCheckedBoxStateChangedNative = L12_1
        L13_1 = L10_1
        L12_1 = L10_1.InitDownBox
        L14_1 = L11_1
        L12_1(L13_1, L14_1)
        L12_1 = IsHD
        L12_1 = L12_1()
        if L12_1 then
          L12_1 = L10_1.EnableDropDownShortcut
          if L12_1 then
            L13_1 = L10_1
            L12_1 = L10_1.EnableDropDownShortcut
            L14_1 = true
            L12_1(L13_1, L14_1)
          end
        end
      end
    end
    L8_1 = A0_1._wtImportSchemeCanvas
    L9_1 = L8_1
    L8_1 = L8_1.SelfHitTestInvisible
    L8_1(L9_1)
  else
    L2_1 = Module
    L2_1 = L2_1.CommonBar
    L3_1 = L2_1
    L2_1 = L2_1.RegStackUITopBarTabGroupRegInfo
    L4_1 = A0_1
    L5_1 = {}
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = {}
    A0_1._realWeaponTypeList = L2_1
    L3_1 = A0_1
    L2_1 = A0_1._OnMainTabClicked
    L4_1 = 0
    L2_1(L3_1, L4_1)
    L2_1 = A0_1._wtImportSchemeCanvas
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
  end
end

-- Original source =?, lines 603-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnMainTabClicked]
AssemblySelectionMain.OnMainTabClicked = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SetCurOperaAssemblySelectionDataIdx
  L5_1 = nil
  L3_1(L4_1, L5_1)
  L3_1 = A0_1._realWeaponTypeList
  L3_1 = L3_1[A1_1]
  if not L3_1 then
    L3_1 = 0
  end
  L5_1 = A0_1
  L4_1 = A0_1.InitDataBySlotClicked
  L6_1 = A0_1._curProcessSlot
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 620-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:InitDataBySlotClicked]
AssemblySelectionMain.InitDataBySlotClicked = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = IsSOLWeaponSlotType
  L4_1 = A0_1._curProcessSlotType
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE1_.GenTotalAssemblySelectionDataList
  L5_1 = A1_1
  L6_1 = A2_1
  L7_1 = A0_1._curProcessSlotGroup
  L8_1 = L3_1
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
  L5_1 = _UPVALUE2_
  L6_1 = _UPVALUE3_.string
  L6_1 = L6_1.format
  L7_1 = "AssemblySelectionMain:InitDataBySlotClicked selectionDataList groupId = %s, num = %s"
  L8_1 = A0_1._curProcessSlotGroup
  if L4_1 then
    L9_1 = _UPVALUE3_.table
    L9_1 = L9_1.nums
    L10_1 = L4_1
    L9_1 = L9_1(L10_1)
    if L9_1 then
      goto lbl_24
    end
  end
  L9_1 = 0
  ::lbl_24::
  L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1, L8_1, L9_1)
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  L5_1 = _UPVALUE3_.Module
  L5_1 = L5_1.ArmedForce
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.SetAssemblySelectionDataList
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 633-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:RestoreData]
AssemblySelectionMain.RestoreData = function(A0_1)
  local L1_1, L2_1
  A0_1._bClose = true
  L1_1 = A0_1._wtImportSchemeCanvas
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L1_1 = A0_1._wtExchangeTips
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
end

-- Original source =?, lines 640-672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:InitData]
AssemblySelectionMain.InitData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  A0_1._bClose = false
  A0_1._bUpdatingRandomPool = false
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurOperaAssemblySelectionDataIdx
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.IsSOLWeaponSlotType
  L3_1 = A0_1._curProcessSlotType
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = Module
    L2_1 = L2_1.ArmedForce
    L3_1 = L2_1
    L2_1 = L2_1.GetAssemblyCompletePropInfo
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = Timer
      L3_1 = L3_1.DelayCall
      L4_1 = 0
      
      function L5_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = Module
        L0_2 = L0_2.CommonBar
        L1_2 = L0_2
        L0_2 = L0_2.CheckTopTabGroup
        L2_2 = 1
        L3_2 = true
        L4_2 = 2
        L0_2(L1_2, L2_2, L3_2, L4_2)
        L0_2 = A0_1
        L1_2 = L0_2
        L0_2 = L0_2.ParseAssemblyCompletePropInfoIdx
        L2_2 = _UPVALUE2_
        L0_2 = L0_2(L1_2, L2_2)
        if L0_2 then
          _UPVALUE3_ = L0_2
        end
        L1_2 = _UPVALUE3_
        if L1_2 then
          L1_2 = A0_1._wtWaterFallList
          L2_2 = L1_2
          L1_2 = L1_2.ScrollToIndex
          L3_2 = _UPVALUE3_
          L1_2(L2_2, L3_2)
          L1_2 = A0_1
          L2_2 = L1_2
          L1_2 = L1_2.DoSelectCommonItem
          L3_2 = _UPVALUE3_
          L1_2(L2_2, L3_2)
        end
      end
      
      L6_1 = A0_1
      L3_1(L4_1, L5_1, L6_1)
      return
    end
  end
  if L1_1 then
    L2_1 = Timer
    L2_1 = L2_1.DelayCall
    L3_1 = 0
    
    function L4_1()
      local L0_2, L1_2, L2_2
      L0_2 = A0_1._wtWaterFallList
      L1_2 = L0_2
      L0_2 = L0_2.ScrollToIndex
      L2_2 = _UPVALUE1_
      L0_2(L1_2, L2_2)
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2.DoSelectCommonItem
      L2_2 = _UPVALUE1_
      L0_2(L1_2, L2_2)
    end
    
    L5_1 = A0_1
    L2_1(L3_1, L4_1, L5_1)
  end
  L2_1 = Module
  L2_1 = L2_1.CommonBar
  L3_1 = L2_1
  L2_1 = L2_1.SetTopBarVisible
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = Module
  L2_1 = L2_1.CommonBar
  L3_1 = L2_1
  L2_1 = L2_1.SetCurrencyVisible
  L4_1 = true
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 675-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:ParseAssemblyCompletePropInfoIdx]
AssemblySelectionMain.ParseAssemblyCompletePropInfoIdx = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if not A1_1 then
    L2_1 = _ENV
    L3_1 = "AssemblySelectionMain:ParseAssemblyCompletePropInfoIdx assemblyCompletePropInfo is nil!!!"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.ArmedForce
  L3_1 = L2_1
  L2_1 = L2_1.SetAssemblyCompletePropInfo
  L4_1 = nil
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetAssemblySelectionDataList
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = _UPVALUE1_.ipairs
    L4_1 = L2_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = L7_1
      L8_1 = L7_1.GetIsDeposData
      L8_1 = L8_1(L9_1)
      if L8_1 then
        L9_1 = L7_1
        L8_1 = L7_1.GetRepresentativeItem
        L8_1 = L8_1(L9_1)
        L9_1 = L8_1
        L8_1 = L8_1.GetRawPropInfo
        L8_1 = L8_1(L9_1)
        L8_1 = L8_1.gid
        L9_1 = A1_1.gid
        if L8_1 == L9_1 then
          return L6_1
        end
      end
    end
  end
end

-- Original source =?, lines 695-708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnWidgetClicked]
AssemblySelectionMain.OnWidgetClicked = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if not A1_1 then
    return
  end
  L2_1 = print
  L3_1 = "AssemblySelectionMain:OnWidgetClicked"
  L4_1 = Module
  L4_1 = L4_1.ArmedForce
  L4_1 = L4_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.GetCurOperaAssemblySelectionDataIdx
  L4_1 = L4_1(L5_1)
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurOperaAssemblySelectionDataIdx
  L2_1 = L2_1(L3_1)
  if L2_1 == A1_1 then
    L2_1 = Module
    L2_1 = L2_1.ArmedForce
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetCurPropSlotSubType
    L2_1 = L2_1(L3_1)
    if L2_1 == 0 then
      goto lbl_38
    end
  end
  A0_1._canShowExchangeTips = true
  L3_1 = A0_1
  L2_1 = A0_1.DoSelectCommonItem
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = Module
  L2_1 = L2_1.Guide
  L2_1 = L2_1.Config
  L2_1 = L2_1.EGuideEvent
  L2_1 = L2_1.evtGuideClick
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  ::lbl_38::
end

-- Original source =?, lines 849-893.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_EnterRandomBtnMode]
AssemblySelectionMain.EnterRandomBtnMode = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A0_1._bRandomBtnMode
  if not L2_1 then
    L2_1 = A0_1._wtOperaBtn
    L3_1 = L2_1
    L2_1 = L2_1.RemoveEvent
    L4_1 = "OnClicked"
    L2_1(L3_1, L4_1)
    L2_1 = A0_1._wtOperaBtn
    L3_1 = L2_1
    L2_1 = L2_1.RemoveEvent
    L4_1 = "OnDeClicked"
    L2_1(L3_1, L4_1)
    L2_1 = A0_1._wtAuxiliaryBtn
    L3_1 = L2_1
    L2_1 = L2_1.RemoveEvent
    L4_1 = "OnClicked"
    L2_1(L3_1, L4_1)
    L2_1 = A0_1._wtAuxiliaryBtn
    L3_1 = L2_1
    L2_1 = L2_1.RemoveEvent
    L4_1 = "OnDeClicked"
    L2_1(L3_1, L4_1)
    L2_1 = A0_1._wtOperaBtn
    L3_1 = L2_1
    L2_1 = L2_1.Event
    L4_1 = "OnClicked"
    L5_1 = A0_1._OnRandomSetDefaultBtnClicked
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = A0_1._wtOperaBtn
    L3_1 = L2_1
    L2_1 = L2_1.Event
    L4_1 = "OnDeClicked"
    L5_1 = A0_1._OnRandomSetDefaultBtnClicked
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = A0_1._wtAuxiliaryBtn
    L3_1 = L2_1
    L2_1 = L2_1.Event
    L4_1 = "OnClicked"
    L5_1 = A0_1._OnRandomEditBtnClicked
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = A0_1._wtAuxiliaryBtn
    L3_1 = L2_1
    L2_1 = L2_1.Event
    L4_1 = "OnDeClicked"
    L5_1 = A0_1._OnRandomEditBtnClicked
    L6_1 = A0_1
    L2_1(L3_1, L4_1, L5_1, L6_1)
    L2_1 = Server
    L2_1 = L2_1.CollectionServer
    if L2_1 then
      L2_1 = Server
      L2_1 = L2_1.CollectionServer
      L2_1 = L2_1.Events
      if L2_1 then
        L3_1 = A0_1
        L2_1 = A0_1.AddLuaEvent
        L4_1 = Server
        L4_1 = L4_1.CollectionServer
        L4_1 = L4_1.Events
        L4_1 = L4_1.evtCollectionRandomSkinPoolToggled
        L5_1 = A0_1._RefreshRandomSetDefaultBtnState
        L6_1 = A0_1
        L2_1(L3_1, L4_1, L5_1, L6_1)
        A0_1._bRandomPoolToggledRegistered = true
      end
    end
    A0_1._bRandomBtnMode = true
  end
  L2_1 = A0_1._wtBtnPan1
  L3_1 = L2_1
  L2_1 = L2_1.SelfHitTestInvisible
  L2_1(L3_1)
  L2_1 = A0_1._wtBtnPan2
  L3_1 = L2_1
  L2_1 = L2_1.Collapsed
  L2_1(L3_1)
  L2_1 = A0_1._wtRemoveBtn
  L3_1 = L2_1
  L2_1 = L2_1.Hidden
  L2_1(L3_1)
  L2_1 = IsHD
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = A0_1._wtCommonButtonIcon
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
  end
  L2_1 = A0_1._wtOperaBtn
  L3_1 = L2_1
  L2_1 = L2_1.Visible
  L2_1(L3_1)
  L2_1 = A0_1._wtOperaBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetRenderOpacity
  L4_1 = 1
  L2_1(L3_1, L4_1)
  L2_1 = A0_1._wtOperaBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetMainTitle
  L4_1 = Module
  L4_1 = L4_1.Gunsmith
  L4_1 = L4_1.Config
  L4_1 = L4_1.Loc
  L4_1 = L4_1.GunsmithSkinDefaultMainUIButtenAllEquipText
  L2_1(L3_1, L4_1)
  L2_1 = A0_1._wtAuxiliaryBtn
  L3_1 = L2_1
  L2_1 = L2_1.SelfHitTestInvisible
  L2_1(L3_1)
  L2_1 = A0_1._wtAuxiliaryBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetRenderOpacity
  L4_1 = 1
  L2_1(L3_1, L4_1)
  L2_1 = A0_1._wtAuxiliaryBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetIsEnabledStyle
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = A0_1._wtAuxiliaryBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetMainTitle
  L4_1 = _UPVALUE1_.Loc
  L4_1 = L4_1.ManageRandomSkinPool
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1._RefreshRandomSetDefaultBtnState
  L2_1(L3_1)
end

-- Original source =?, lines 896-923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ExitRandomBtnMode]
AssemblySelectionMain.ExitRandomBtnMode = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1._bRandomBtnMode
  if not L1_1 then
    return
  end
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.RemoveEvent
  L3_1 = "OnClicked"
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.RemoveEvent
  L3_1 = "OnDeClicked"
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.RemoveEvent
  L3_1 = "OnClicked"
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.RemoveEvent
  L3_1 = "OnDeClicked"
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnClicked"
  L4_1 = A0_1.OnProcessBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnDeClicked"
  L4_1 = A0_1.OnProcessBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnClicked"
  L4_1 = A0_1.OnAssemblyBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.Event
  L3_1 = "OnDeClicked"
  L4_1 = A0_1.OnAssemblyBtnClicked
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.SetIsEnabledStyle
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._bRandomPoolToggledRegistered
  if L1_1 then
    L1_1 = Server
    L1_1 = L1_1.CollectionServer
    if L1_1 then
      L1_1 = Server
      L1_1 = L1_1.CollectionServer
      L1_1 = L1_1.Events
      if L1_1 then
        L2_1 = A0_1
        L1_1 = A0_1.RemoveLuaEvent
        L3_1 = Server
        L3_1 = L3_1.CollectionServer
        L3_1 = L3_1.Events
        L3_1 = L3_1.evtCollectionRandomSkinPoolToggled
        L4_1 = A0_1._RefreshRandomSetDefaultBtnState
        L5_1 = A0_1
        L1_1(L2_1, L3_1, L4_1, L5_1)
        A0_1._bRandomPoolToggledRegistered = false
      end
    end
  end
  A0_1._bRandomBtnMode = false
end

-- Original source =?, lines 926-936.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RefreshRandomSetDefaultBtnState]
AssemblySelectionMain.RefreshRandomSetDefaultBtnState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._bRandomBtnMode
  if not L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.Collection
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsMeleeRandomPoolEnabled
  L1_1 = L1_1(L2_1)
  L2_1 = A0_1._wtOperaBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetIsEnabledStyle
  L4_1 = not L1_1
  L2_1(L3_1, L4_1)
  L2_1 = A0_1._wtWaterFallList
  if L2_1 then
    L2_1 = A0_1._wtWaterFallList
    L3_1 = L2_1
    L2_1 = L2_1.RefreshAllItems
    L2_1(L3_1)
  end
end

-- Original source =?, lines 939-954.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnRandomSetDefaultBtnClicked]
AssemblySelectionMain.OnRandomSetDefaultBtnClicked = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._bClose
  if L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.Collection
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsMeleeRandomPoolEnabled
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.Collection
  L2_1 = L1_1
  L1_1 = L1_1.CheckAreAnyMeleeSkinsInRandomPool
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.ShowSimpleTip
    L3_1 = _UPVALUE1_.Loc
    L3_1 = L3_1.RandomSkinPoolEmptyFixedTip
    L1_1(L2_1, L3_1)
    return
  end
  L1_1 = Module
  L1_1 = L1_1.Collection
  L2_1 = L1_1
  L1_1 = L1_1.EnableRandomMeleeSkin
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.CommonTips
  L2_1 = L1_1
  L1_1 = L1_1.ShowSimpleTip
  L3_1 = _UPVALUE1_.Loc
  L3_1 = L3_1.BatchUpdateRandomSkinPoolTip
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1._DoOperateCallback
  L1_1(L2_1)
end

-- Original source =?, lines 957-962.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnRandomEditBtnClicked]
AssemblySelectionMain.OnRandomEditBtnClicked = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._bClose
  if L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.Collection
  L2_1 = L1_1
  L1_1 = L1_1.OpenRandomMeleeSkinUI
  L1_1(L2_1)
end

-- Original source =?, lines 965-997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RefreshRandomIconBtn]
AssemblySelectionMain.RefreshRandomIconBtn = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.isRandom
    if not L2_1 then
      goto lbl_20
    end
  end
  L2_1 = A0_1._wtCommonButtonIcon
  L3_1 = L2_1
  L2_1 = L2_1.Collapsed
  L2_1(L3_1)
  do return end
  ::lbl_20::
  L3_1 = L1_1
  L2_1 = L1_1.GetRepresentativeItem
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.id
    if L3_1 ~= 18100000002 then
      goto lbl_31
    end
  end
  L3_1 = A0_1._wtCommonButtonIcon
  L4_1 = L3_1
  L3_1 = L3_1.Collapsed
  L3_1(L4_1)
  do return end
  ::lbl_31::
  L3_1 = _UPVALUE1_.CheckIsMeleeRandomPoolEnabled
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = A0_1._wtCommonButtonIcon
    L4_1 = L3_1
    L3_1 = L3_1.Collapsed
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE2_.GetSkinIDFromPropinfo
  L5_1 = L2_1
  L4_1 = L2_1.GetRawPropInfo
  L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
  if not L3_1 or L3_1 == 0 then
    L4_1 = A0_1._wtCommonButtonIcon
    L5_1 = L4_1
    L4_1 = L4_1.Collapsed
    L4_1(L5_1)
    return
  end
  L4_1 = A0_1._wtCommonButtonIcon
  L5_1 = L4_1
  L4_1 = L4_1.AsyncSetImageIconPathAllState
  L6_1 = _UPVALUE1_.CheckIsMeleeSkinInRandomPool
  L7_1 = L3_1
  L6_1 = L6_1(L7_1)
  if L6_1 then
    L6_1 = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_02.CommonHall_Random_02'"
    if L6_1 then
      goto lbl_62
    end
  end
  L6_1 = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_01.CommonHall_Random_01'"
  ::lbl_62::
  L4_1(L5_1, L6_1)
  L4_1 = A0_1._wtCommonButtonIcon
  L5_1 = L4_1
  L4_1 = L4_1.SelfHitTestInvisible
  L4_1(L5_1)
end

-- Original source =?, lines 1000-1024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnRandomClicked]
AssemblySelectionMain.OnRandomClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1._bClose
  if L1_1 then
    return
  end
  L1_1 = A0_1._bUpdatingRandomPool
  if L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.isRandom
    if not L2_1 then
      goto lbl_20
    end
  end
  do return end
  ::lbl_20::
  L3_1 = L1_1
  L2_1 = L1_1.GetRepresentativeItem
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.id
    if L3_1 ~= 18100000002 then
      goto lbl_28
    end
  end
  do return end
  ::lbl_28::
  L3_1 = _UPVALUE1_.GetSkinIDFromPropinfo
  L5_1 = L2_1
  L4_1 = L2_1.GetRawPropInfo
  L4_1, L5_1 = L4_1(L5_1)
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 or L3_1 == 0 then
    return
  end
  L4_1 = _UPVALUE2_.CheckIsMeleeSkinInRandomPool
  L5_1 = L3_1
  L4_1 = L4_1(L5_1)
  if L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1._RemoveFromRandomSkinPool
    L4_1(L5_1)
  else
    L5_1 = A0_1
    L4_1 = A0_1._AddToRandomSkinPool
    L4_1(L5_1)
  end
end

-- Original source =?, lines 1027-1053.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_AddToRandomSkinPool]
AssemblySelectionMain.AddToRandomSkinPool = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1._bUpdatingRandomPool
  if L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.isRandom
    if not L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.GetRepresentativeItem
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L3_1 = _UPVALUE1_.GetSkinIDFromPropinfo
        L5_1 = L2_1
        L4_1 = L2_1.GetRawPropInfo
        L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1(L5_1)
        L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
        if L3_1 and L3_1 ~= 0 then
          L4_1 = CreateCallBack
          
          function L5_1(A0_2, A1_2)
            local L2_2, L3_2, L4_2
            L2_2 = A1_2.result
            if L2_2 == 0 then
              L2_2 = Module
              L2_2 = L2_2.CommonTips
              L3_2 = L2_2
              L2_2 = L2_2.ShowSimpleTip
              L4_2 = _UPVALUE1_.Loc
              L4_2 = L4_2.AddedToRandomSkinPoolTip
              L2_2(L3_2, L4_2)
              L2_2 = IsHD
              L2_2 = L2_2()
              if L2_2 then
                L3_2 = A0_2
                L2_2 = A0_2._InitShortcuts
                L2_2(L3_2)
              else
                L3_2 = A0_2
                L2_2 = A0_2._RefreshRandomIconBtn
                L2_2(L3_2)
              end
            end
            A0_2._bUpdatingRandomPool = false
          end
          
          L6_1 = A0_1
          L4_1 = L4_1(L5_1, L6_1)
          A0_1._bUpdatingRandomPool = true
          L5_1 = _UPVALUE3_.UpdateRandomMeleeSkin
          L6_1 = L3_1
          L7_1 = true
          L8_1 = L4_1
          L5_1(L6_1, L7_1, L8_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1056-1082.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RemoveFromRandomSkinPool]
AssemblySelectionMain.RemoveFromRandomSkinPool = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = A0_1._bUpdatingRandomPool
  if L1_1 then
    return
  end
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.isRandom
    if not L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.GetRepresentativeItem
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L3_1 = _UPVALUE1_.GetSkinIDFromPropinfo
        L5_1 = L2_1
        L4_1 = L2_1.GetRawPropInfo
        L4_1, L5_1, L6_1, L7_1, L8_1 = L4_1(L5_1)
        L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
        if L3_1 and L3_1 ~= 0 then
          L4_1 = CreateCallBack
          
          function L5_1(A0_2, A1_2)
            local L2_2, L3_2, L4_2
            L2_2 = A1_2.result
            if L2_2 == 0 then
              L2_2 = Module
              L2_2 = L2_2.CommonTips
              L3_2 = L2_2
              L2_2 = L2_2.ShowSimpleTip
              L4_2 = _UPVALUE1_.Loc
              L4_2 = L4_2.RemovedFromRandomSkinPoolTip
              L2_2(L3_2, L4_2)
              L2_2 = IsHD
              L2_2 = L2_2()
              if L2_2 then
                L3_2 = A0_2
                L2_2 = A0_2._InitShortcuts
                L2_2(L3_2)
              else
                L3_2 = A0_2
                L2_2 = A0_2._RefreshRandomIconBtn
                L2_2(L3_2)
              end
            end
            A0_2._bUpdatingRandomPool = false
          end
          
          L6_1 = A0_1
          L4_1 = L4_1(L5_1, L6_1)
          A0_1._bUpdatingRandomPool = true
          L5_1 = _UPVALUE3_.UpdateRandomMeleeSkin
          L6_1 = L3_1
          L7_1 = false
          L8_1 = L4_1
          L5_1(L6_1, L7_1, L8_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1085-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:ClosePresetDownBox]
AssemblySelectionMain.ClosePresetDownBox = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = A0_1._wtPresetDownBoxInsId
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.GetSubUI
    L3_1 = A0_1
    L4_1 = UIName2ID
    L4_1 = L4_1.CommonItemViewDropDownBox
    L5_1 = A0_1._wtPresetDownBoxInsId
    L1_1, L2_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
    L3_1 = getfromweak
    L4_1 = L1_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L5_1 = L3_1
      L4_1 = L3_1.RefreshTab
      L4_1(L5_1)
      L5_1 = L3_1
      L4_1 = L3_1.IsChecked
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L6_1 = L3_1
        L5_1 = L3_1.SwitchCheckButtonState
        L7_1 = ECheckButtonState
        L7_1 = L7_1.Unchecked
        L5_1(L6_1, L7_1)
      end
    end
  end
  L1_1 = A0_1._wtImportSchemeCanvas
  L2_1 = L1_1
  L1_1 = L1_1.SelfHitTestInvisible
  L1_1(L2_1)
end

-- Original source =?, lines 1100-1109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnProcessBtnClicked]
AssemblySelectionMain.OnProcessBtnClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1._bClose
  if not L1_1 then
    L1_1 = Module
    L1_1 = L1_1.ArmedForce
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.GetCurAssemblySelectionData
    L1_1 = L1_1(L2_1)
    L2_1 = Module
    L2_1 = L2_1.ArmedForce
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetCurOperationType
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE1_.ESelectionOperationType
    L3_1 = L3_1.Batch
    if L2_1 == L3_1 then
      L3_1 = A0_1
      L2_1 = A0_1._DoProcessBatch
      L4_1 = L1_1
      L2_1(L3_1, L4_1)
    else
      L3_1 = A0_1
      L2_1 = A0_1._DoProcessSingle
      L4_1 = L1_1
      L2_1(L3_1, L4_1)
    end
  end
end

-- Original source =?, lines 1111-1147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnImportSchemeBtnClicked]
AssemblySelectionMain.OnImportSchemeBtnClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = IsSOLWeaponSlotType
  L2_1 = A0_1._curProcessSlotType
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.ArmedForce
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.GetCurOperaAssemblySelectionDataIdx
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = _UPVALUE1_.Module
      L2_1 = L2_1.ArmedForce
      L2_1 = L2_1.Field
      L3_1 = L2_1
      L2_1 = L2_1.GetAssemblySelectionDataByIdx
      L4_1 = L1_1
      L2_1 = L2_1(L3_1, L4_1)
      if L2_1 then
        L4_1 = L2_1
        L3_1 = L2_1.GetCurWeaponPresetData
        L3_1 = L3_1(L4_1)
        if L3_1 then
          L4_1 = nil
          L5_1 = A0_1._weaponPresetIndex
          if 1 < L5_1 then
            L5_1 = L3_1.presetPropInfo
            if L5_1 then
              L4_1 = L3_1.presetPropInfo
          end
          else
            L6_1 = L2_1
            L5_1 = L2_1.GetRepresentativeItem
            L5_1 = L5_1(L6_1)
            if L5_1 then
              L7_1 = L5_1
              L6_1 = L5_1.GetRawPropInfo
              L6_1 = L6_1(L7_1)
              if L6_1 then
                goto lbl_43
                L4_1 = L6_1 or L4_1
              end
            end
            L4_1 = nil
          end
          ::lbl_43::
          if L4_1 then
            L5_1 = {}
            L6_1 = _UPVALUE1_.deepcopy
            L7_1 = L5_1
            L8_1 = L4_1
            L6_1(L7_1, L8_1)
            L6_1 = _UPVALUE2_.CreateParam4AssemblySOL
            L7_1 = L5_1
            L6_1 = L6_1(L7_1)
            L7_1 = _UPVALUE1_.Module
            L7_1 = L7_1.Gunsmith
            L8_1 = L7_1
            L7_1 = L7_1.OpenSolutionShareUI
            L9_1 = L6_1
            L7_1(L8_1, L9_1)
          else
            L5_1 = _UPVALUE3_
            L6_1 = "AssemblySelectionMain:OnImportSchemeBtnClicked weaponItem or propInfo is nil!!!"
            L7_1 = A0_1._curProcessSlotType
            L8_1 = L1_1
            L9_1 = A0_1._weaponPresetIndex
            L5_1(L6_1, L7_1, L8_1, L9_1)
          end
        else
          L4_1 = _UPVALUE3_
          L5_1 = "AssemblySelectionMain:OnImportSchemeBtnClicked is curWeaponPresetData is nil!!!"
          L6_1 = A0_1._curProcessSlotType
          L7_1 = L1_1
          L8_1 = A0_1._weaponPresetIndex
          L4_1(L5_1, L6_1, L7_1, L8_1)
        end
      else
        L3_1 = _UPVALUE3_
        L4_1 = "AssemblySelectionMain:OnImportSchemeBtnClicked assemblySelectionData is nil!!!"
        L5_1 = A0_1._curProcessSlotType
        L6_1 = L1_1
        L3_1(L4_1, L5_1, L6_1)
      end
    else
      L2_1 = _UPVALUE3_
      L3_1 = "AssemblySelectionMain:OnImportSchemeBtnClicked posIdx is nil!!!"
      L4_1 = A0_1._curProcessSlotType
      L2_1(L3_1, L4_1)
    end
  else
    L1_1 = _UPVALUE3_
    L2_1 = "AssemblySelectionMain:OnImportSchemeBtnClicked is not SOLWeaponSlotType!!!"
    L3_1 = A0_1._curProcessSlotType
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 1149-1151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_DoProcessBatch]
AssemblySelectionMain.DoProcessBatch = function(A0_1, A1_1)
end

-- Original source =?, lines 1154-1261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_DoOutfitProcess]
AssemblySelectionMain.DoOutfitProcess = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = A0_1._curProcessSlot
  L3_1 = L2_1
  L2_1 = L2_1.GetEquipItem
  L2_1 = L2_1(L3_1)
  L4_1 = A1_1
  L3_1 = A1_1.GetRepresentativeItem
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L5_1 = A0_1
    L4_1 = A0_1._CheckCurWeaponFit
    L6_1 = true
    L4_1 = L4_1(L5_1, L6_1)
    if not L4_1 then
      L5_1 = A0_1
      L4_1 = A0_1._CancelProcessing
      L6_1 = A1_1
      L4_1(L5_1, L6_1)
      return
    end
    L4_1 = A1_1.bSample
    L5_1 = CreateCallBack
    L6_1 = A0_1._DoOperateCallback
    L7_1 = A0_1
    L5_1 = L5_1(L6_1, L7_1)
    L6_1 = Module
    L6_1 = L6_1.ArmedForce
    L6_1 = L6_1.Field
    L7_1 = L6_1
    L6_1 = L6_1.GetCurOperationOutfitEquipPositionBySlotType
    L8_1 = A0_1._curProcessSlotType
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = _UPVALUE1_.IsSOLWeaponSlotType
    L8_1 = A0_1._curProcessSlotType
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L8_1 = A1_1
      L7_1 = A1_1.IsOriginalPropInfo
      L7_1 = L7_1(L8_1)
      L9_1 = A1_1
      L8_1 = A1_1.GetCurWeaponPresetData
      L8_1 = L8_1(L9_1)
      if L4_1 then
        if L7_1 then
          L9_1 = {}
          L6_1.load_props = L9_1
          L9_1 = _UPVALUE2_.DoUnEquipItemLocally
          L10_1 = L2_1
          L11_1 = A0_1._curProcessSlot
          L9_1(L10_1, L11_1)
        else
          if L8_1 then
            L9_1 = L8_1.presetPropInfo
            if L9_1 then
              L9_1 = {}
              L10_1 = deepcopy
              L11_1 = L9_1
              L12_1 = L8_1.presetPropInfo
              L10_1(L11_1, L12_1)
              L10_1 = {}
              L11_1 = L9_1
              L10_1[1] = L11_1
              L6_1.load_props = L10_1
            end
          end
          L9_1 = _UPVALUE2_.DoPlaceItemLocally
          L10_1 = L3_1
          L11_1 = A0_1._curProcessSlot
          L9_1(L10_1, L11_1)
        end
      else
        if L8_1 then
          L9_1 = L8_1.presetPropInfo
          if L9_1 then
            L9_1 = {}
            L10_1 = deepcopy
            L11_1 = L9_1
            L12_1 = L8_1.presetPropInfo
            L10_1(L11_1, L12_1)
            L10_1 = {}
            L11_1 = L9_1
            L10_1[1] = L11_1
            L6_1.load_props = L10_1
          elseif L7_1 then
            L9_1 = _UPVALUE3_.PresetRow_to_PropInfo
            L10_1 = _UPVALUE3_.GetPreviewGunItemIdFromRecId
            L11_1 = L3_1.id
            L10_1, L11_1, L12_1 = L10_1(L11_1)
            L9_1 = L9_1(L10_1, L11_1, L12_1)
            L10_1 = {}
            L11_1 = L9_1
            L10_1[1] = L11_1
            L6_1.load_props = L10_1
          end
        end
        L9_1 = _UPVALUE2_.DoPlaceItemLocally
        L10_1 = L3_1
        L11_1 = A0_1._curProcessSlot
        L9_1(L10_1, L11_1)
      end
    else
      L7_1 = A0_1._curProcessSlot
      L8_1 = L7_1
      L7_1 = L7_1.IsEquipSlot
      L7_1 = L7_1(L8_1)
      if L7_1 then
        if L4_1 then
          L7_1 = {}
          L6_1.load_props = L7_1
          L7_1 = _UPVALUE2_.DoUnEquipItemLocally
          L8_1 = L2_1
          L9_1 = A0_1._curProcessSlot
          L7_1(L8_1, L9_1)
        else
          L7_1 = nil
          L8_1 = A0_1._curProcessSlotType
          L9_1 = ESlotType
          L9_1 = L9_1.BreastPlate
          if L8_1 ~= L9_1 then
            L8_1 = A0_1._curProcessSlotType
            L9_1 = ESlotType
            L9_1 = L9_1.Helmet
            if L8_1 ~= L9_1 then
              goto lbl_171
            end
          end
          L8_1 = Server
          L8_1 = L8_1.AuctionServer
          L9_1 = L8_1
          L8_1 = L8_1.GetArmorDurability
          L10_1 = L3_1.id
          L11_1 = 1
          L8_1 = L8_1(L9_1, L10_1, L11_1)
          L7_1 = L8_1
          if L7_1 == nil or L7_1 == 0 then
            L8_1 = Server
            L8_1 = L8_1.ComparePriceServer
            if L8_1 then
              L8_1 = Server
              L8_1 = L8_1.ComparePriceServer
              L9_1 = L8_1
              L8_1 = L8_1.GetIsInAuctionFailover
              L8_1 = L8_1(L9_1)
              if L8_1 then
                L8_1 = _UPVALUE1_.GetSubTypeById
                L9_1 = L3_1.id
                L8_1 = L8_1(L9_1)
                L9_1 = nil
                L10_1 = EEquipmentType
                L10_1 = L10_1.Helmet
                if L8_1 == L10_1 then
                  L10_1 = _UPVALUE4_.GetHelmetArmorFunctionById
                  L11_1 = L3_1.id
                  L10_1 = L10_1(L11_1)
                  L9_1 = L10_1
                else
                  L10_1 = EEquipmentType
                  L10_1 = L10_1.BreastPlate
                  if L8_1 == L10_1 then
                    L10_1 = _UPVALUE4_.GetBodyArmorFunctionById
                    L11_1 = L3_1.id
                    L10_1 = L10_1(L11_1)
                    L9_1 = L10_1
                  end
                end
                if L9_1 then
                  L10_1 = L9_1.MaxDurability
                  if L10_1 then
                    L7_1 = L9_1.MaxDurability
                  end
                end
              end
            end
          end
          ::lbl_171::
          L8_1 = {}
          L9_1 = L3_1.id
          L8_1.id = L9_1
          L9_1 = L3_1.num
          L8_1.num = L9_1
          L9_1 = GetGid
          L9_1 = L9_1()
          L8_1.gid = L9_1
          L8_1.health = L7_1
          L8_1.health_max = L7_1
          L9_1 = {}
          L10_1 = L8_1
          L9_1[1] = L10_1
          L6_1.load_props = L9_1
          L9_1 = _UPVALUE2_.DoPlaceItemLocally
          L10_1 = L3_1
          L11_1 = A0_1._curProcessSlot
          L9_1(L10_1, L11_1)
        end
        L7_1 = _UPVALUE5_.UpdateOutfitEquipPosition
        L8_1 = L6_1
        L9_1 = false
        L7_1(L8_1, L9_1)
      end
    end
    L7_1 = L5_1
    L7_1()
  end
end

-- Original source =?, lines 1313-1350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_DoSecondaryWeaponProcess]
AssemblySelectionMain.DoSecondaryWeaponProcess = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L2_1 = Server
  L2_1 = L2_1.InventoryServer
  L3_1 = L2_1
  L2_1 = L2_1.GetSlot
  L4_1 = ESlotType
  L4_1 = L4_1.MeleeWeapon
  L5_1 = Server
  L5_1 = L5_1.ArmedForceServer
  L6_1 = L5_1
  L5_1 = L5_1.GetCurSlotGroupId
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L5_1(L6_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  L4_1 = L2_1
  L3_1 = L2_1.GetEquipItem
  L3_1 = L3_1(L4_1)
  L4_1 = Module
  L4_1 = L4_1.ArmedForce
  L4_1 = L4_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.GetCurAssemblySelectionData
  L4_1 = L4_1(L5_1)
  L6_1 = L4_1
  L5_1 = L4_1.GetRepresentativeItem
  L5_1 = L5_1(L6_1)
  L6_1 = Module
  L6_1 = L6_1.ArmedForce
  L6_1 = L6_1.Field
  L7_1 = L6_1
  L6_1 = L6_1.GetMapMeleeId2SkinInfoList
  L6_1 = L6_1(L7_1)
  L7_1 = L5_1.id
  L7_1 = L6_1[L7_1]
  L9_1 = L5_1
  L8_1 = L5_1.Get_PropInfo_Weapon_SkinID
  L8_1 = L8_1(L9_1)
  L9_1 = table
  L9_1 = L9_1.find
  L10_1 = L7_1

  function L11_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = A0_2.meleeSkinId
    L3_2 = _UPVALUE0_
    L2_2 = L2_2 == L3_2
    return L2_2
  end

  L9_1 = L9_1(L10_1, L11_1)
  L10_1 = L3_1 or L10_1
  if L3_1 then
    L10_1 = L3_1.id
    L11_1 = L5_1.id
    L10_1 = L10_1 == L11_1
  end
  if L9_1 then
    L11_1 = L9_1.bUnlock
    if L11_1 then
      if L10_1 then
        L11_1 = Module
        L11_1 = L11_1.Collection
        L12_1 = L11_1
        L11_1 = L11_1.CheckIsMeleeRandomPoolEnabled
        L11_1 = L11_1(L12_1)
        if L11_1 then
          L11_1 = Module
          L11_1 = L11_1.Collection
          L12_1 = L11_1
          L11_1 = L11_1.EnableRandomMeleeSkin
          L13_1 = false
          L11_1(L12_1, L13_1)
          L12_1 = A0_1
          L11_1 = A0_1._DoOperateCallback
          L11_1(L12_1)
          return
        end
        L12_1 = A0_1
        L11_1 = A0_1._CancelProcessing
        L13_1 = A1_1
        L11_1(L12_1, L13_1)
        L11_1 = Module
        L11_1 = L11_1.CommonTips
        L12_1 = L11_1
        L11_1 = L11_1.ShowSimpleTip
        L13_1 = string
        L13_1 = L13_1.format
        L14_1 = Module
        L14_1 = L14_1.ArmedForce
        L14_1 = L14_1.Config
        L14_1 = L14_1.Loc
        L14_1 = L14_1.MeleeWeaponEquipped
        L15_1 = L5_1.name
        L13_1, L14_1, L15_1 = L13_1(L14_1, L15_1)
        L11_1(L12_1, L13_1, L14_1, L15_1)
        return
      else
        L11_1 = CreateCallBack
        L12_1 = A0_1._DoOperateCallback
        L13_1 = A0_1
        L11_1 = L11_1(L12_1, L13_1)
        L12_1 = Module
        L12_1 = L12_1.Collection
        L13_1 = L12_1
        L12_1 = L12_1.CheckIsMeleeRandomPoolEnabled
        L12_1 = L12_1(L13_1)
        if L12_1 then
          L12_1 = Module
          L12_1 = L12_1.Collection
          L13_1 = L12_1
          L12_1 = L12_1.EnableRandomMeleeSkin
          L14_1 = false
          L12_1(L13_1, L14_1)
        end
        L12_1 = _UPVALUE1_.HandleSelectionDataProcessByMeleeWeapon
        L13_1 = L4_1
        L14_1 = A0_1._curProcessSlot
        L15_1 = L11_1
        L12_1(L13_1, L14_1, L15_1)
      end
  end
  else
    L12_1 = A0_1
    L11_1 = A0_1._CancelProcessing
    L13_1 = A1_1
    L11_1(L12_1, L13_1)
    L11_1 = Module
    L11_1 = L11_1.CommonTips
    L12_1 = L11_1
    L11_1 = L11_1.ShowSimpleTip
    L13_1 = string
    L13_1 = L13_1.format
    L14_1 = Module
    L14_1 = L14_1.ArmedForce
    L14_1 = L14_1.Config
    L14_1 = L14_1.Loc
    L14_1 = L14_1.MeleeWeaponIsLocked
    L15_1 = L5_1.name
    L13_1, L14_1, L15_1 = L13_1(L14_1, L15_1)
    L11_1(L12_1, L13_1, L14_1, L15_1)
    return
  end
end

-- Original source =?, lines 1353-1554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_DoMainWeaponProcess]
AssemblySelectionMain.DoMainWeaponProcess = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L2_1 = Module
  L2_1 = L2_1.LobbySOLChallenge
  L3_1 = L2_1
  L2_1 = L2_1.CheckInSOLChallengeMode
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = ESlotGroup
    L2_1 = L2_1.SOLChallenge
    if L2_1 then
      goto lbl_13
    end
  end
  L2_1 = ESlotGroup
  L2_1 = L2_1.Player
  ::lbl_13::
  L4_1 = A1_1
  L3_1 = A1_1.GetIsDeposData
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L4_1 = A1_1
    L3_1 = A1_1.GetRepresentativeItem
    L3_1 = L3_1(L4_1)
    L3_1 = L3_1.InSlot
  end
  L5_1 = A1_1
  L4_1 = A1_1.GetGoods
  L4_1 = L4_1(L5_1)
  L6_1 = A1_1
  L5_1 = A1_1.GetBlackSiteProduct
  L5_1 = L5_1(L6_1)
  if L3_1 then
    L7_1 = A1_1
    L6_1 = A1_1.GetRepresentativeItem
    L6_1 = L6_1(L7_1)
    if L6_1 then
      goto lbl_37
    end
  end
  if L4_1 then
    L7_1 = L4_1
    L6_1 = L4_1.GetItem
    L6_1 = L6_1(L7_1)
    if L6_1 then
      goto lbl_37
    end
  end
  L6_1 = nil
  ::lbl_37::
  L7_1 = Module
  L7_1 = L7_1.ArmedForce
  L8_1 = L7_1
  L7_1 = L7_1.CheckWeaponItemIsFitCurrentArm
  L9_1 = L6_1
  L7_1 = L7_1(L8_1, L9_1)
  L9_1 = A1_1
  L8_1 = A1_1.IsWeaponPresetNeedBuy
  L8_1 = L8_1(L9_1)
  L10_1 = A1_1
  L9_1 = A1_1.IsOriginalPropInfo
  L9_1 = L9_1(L10_1)
  L11_1 = A0_1
  L10_1 = A0_1._CheckCurWeaponFit
  L12_1 = true
  L10_1 = L10_1(L11_1, L12_1)
  if not L10_1 then
    L11_1 = A0_1
    L10_1 = A0_1._CancelProcessing
    L12_1 = A1_1
    L10_1(L11_1, L12_1)
    return
  end
  if L3_1 then
    if L6_1 then
      L11_1 = L6_1
      L10_1 = L6_1.IsEquipped
      L10_1 = L10_1(L11_1)
      if L10_1 then
        L11_1 = L6_1.InSlot
        L11_1 = L11_1.SlotType
        L12_1 = A0_1._curProcessSlot
        L12_1 = L12_1.SlotType
        if L11_1 ~= L12_1 then
          L11_1 = _UPVALUE1_.CheckExpired
          L12_1 = L6_1
          L11_1 = L11_1(L12_1)
          if L11_1 then
            L12_1 = CreateCallBack
            L13_1 = A0_1._DoOperateCallback
            L14_1 = A0_1
            L12_1 = L12_1(L13_1, L14_1)
            L13_1 = _UPVALUE2_.DoUnEquipItem
            L14_1 = L6_1
            L13_1(L14_1)
            L13_1 = Server
            L13_1 = L13_1.InventoryServer
            L14_1 = L13_1
            L13_1 = L13_1.SyncInventoryChanged
            L15_1 = L12_1
            L13_1(L14_1, L15_1)
            return
          end
          
          function L12_1()
            local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
            L0_2 = CreateCallBack
            L1_2 = A0_1._DoOperateCallback
            L2_2 = A0_1
            L0_2 = L0_2(L1_2, L2_2)
            L1_2 = _UPVALUE2_
            if L1_2 then
              L1_2 = L0_2
              L1_2()
            else
              L1_2 = _UPVALUE3_
              L2_2 = L1_2
              L1_2 = L1_2.GetCurWeaponPresetData
              L1_2 = L1_2(L2_2)
              if L1_2 then
                L2_2 = L1_2.presetPropInfo
                if L2_2 then
                  L2_2 = _UPVALUE4_
                  if not L2_2 then
                    L2_2 = Server
                    L2_2 = L2_2.InventoryServer
                    L3_2 = L2_2
                    L2_2 = L2_2.GetSlot
                    L4_2 = A0_1._curProcessSlot
                    L4_2 = L4_2.SlotType
                    L2_2 = L2_2(L3_2, L4_2)
                    L4_2 = L2_2
                    L3_2 = L2_2.GetEquipItem
                    L3_2 = L3_2(L4_2)
                    if L3_2 then
                      L4_2 = _UPVALUE5_.DoAssembleGunReq
                      L5_2 = L3_2
                      L6_2 = L1_2.presetPropInfo
                      L7_2 = A0_1._curProcessSlot
                      L7_2 = L7_2.SlotType
                      L8_2 = _UPVALUE6_
                      L9_2 = L0_2
                      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
                    end
                  else
                    L2_2 = A0_1
                    L3_2 = L2_2
                    L2_2 = L2_2._CheckWeaponCanBuy
                    L4_2 = _UPVALUE3_
                    L2_2 = L2_2(L3_2, L4_2)
                    if L2_2 then
                      L2_2 = _UPVALUE5_.DoWeaponCheapBuyBatch
                      L3_2 = _UPVALUE3_
                      L4_2 = A0_1._curProcessSlot
                      L5_2 = L0_2
                      L2_2(L3_2, L4_2, L5_2)
                    end
                  end
                end
              end
            end
          end
          
          L13_1 = _UPVALUE2_.DoPlaceItem
          L14_1 = L6_1
          L15_1 = A0_1._curProcessSlot
          L13_1 = L13_1(L14_1, L15_1)
          if L13_1 then
            L13_1 = Server
            L13_1 = L13_1.InventoryServer
            L14_1 = L13_1
            L13_1 = L13_1.SyncInventoryChanged
            L15_1 = L12_1
            L13_1(L14_1, L15_1)
          else
            L14_1 = A0_1
            L13_1 = A0_1._CancelProcessing
            L15_1 = A1_1
            L13_1(L14_1, L15_1)
          end
          return
        elseif not L9_1 then
          if L8_1 then
            L12_1 = A0_1
            L11_1 = A0_1._CheckWeaponCanBuy
            L13_1 = A1_1
            L11_1 = L11_1(L12_1, L13_1)
            if L11_1 then
              L11_1 = CreateCallBack
              L12_1 = A0_1._DoOperateCallback
              L13_1 = A0_1
              L11_1 = L11_1(L12_1, L13_1)
              L12_1 = _UPVALUE3_.DoWeaponCheapBuyBatch
              L13_1 = A1_1
              L14_1 = A0_1._curProcessSlot
              L15_1 = L11_1
              L12_1(L13_1, L14_1, L15_1)
            end
            return
          else
            L12_1 = A1_1
            L11_1 = A1_1.GetCurWeaponPresetData
            L11_1 = L11_1(L12_1)
            if L11_1 then
              L12_1 = L11_1.presetPropInfo
              if L12_1 then
                L12_1 = CreateCallBack
                L13_1 = A0_1._DoOperateCallback
                L14_1 = A0_1
                L12_1 = L12_1(L13_1, L14_1)
                L13_1 = Server
                L13_1 = L13_1.InventoryServer
                L14_1 = L13_1
                L13_1 = L13_1.GetSlot
                L15_1 = A0_1._curProcessSlot
                L15_1 = L15_1.SlotType
                L13_1 = L13_1(L14_1, L15_1)
                L15_1 = L13_1
                L14_1 = L13_1.GetEquipItem
                L14_1 = L14_1(L15_1)
                if L14_1 then
                  L15_1 = _UPVALUE3_.DoAssembleGunReq
                  L16_1 = L14_1
                  L17_1 = L11_1.presetPropInfo
                  L18_1 = A0_1._curProcessSlot
                  L18_1 = L18_1.SlotType
                  L19_1 = L2_1
                  L20_1 = L12_1
                  L15_1(L16_1, L17_1, L18_1, L19_1, L20_1)
                end
              end
            end
            return
          end
        else
          L11_1 = CreateCallBack
          L12_1 = A0_1._DoOperateCallback
          L13_1 = A0_1
          L11_1 = L11_1(L12_1, L13_1)
          L12_1 = _UPVALUE2_.DoUnEquipItem
          L13_1 = L6_1
          L12_1(L13_1)
          L12_1 = Server
          L12_1 = L12_1.InventoryServer
          L13_1 = L12_1
          L12_1 = L12_1.SyncInventoryChanged
          L14_1 = L11_1
          L12_1(L13_1, L14_1)
          return
        end
      elseif not L7_1 then
        L12_1 = A0_1
        L11_1 = A0_1._CancelProcessing
        L13_1 = A1_1
        L11_1(L12_1, L13_1)
        L11_1 = Module
        L11_1 = L11_1.CommonTips
        L12_1 = L11_1
        L11_1 = L11_1.ShowSimpleTip
        L13_1 = _UPVALUE4_.Loc
        L13_1 = L13_1.NotMatchArm
        L11_1(L12_1, L13_1)
        return
      elseif not L9_1 then
        if L8_1 then
          L12_1 = A0_1
          L11_1 = A0_1._CheckWeaponCanBuy
          L13_1 = A1_1
          L11_1 = L11_1(L12_1, L13_1)
          if L11_1 then
            L11_1 = CreateCallBack
            L12_1 = A0_1._DoOperateCallback
            L13_1 = A0_1
            L11_1 = L11_1(L12_1, L13_1)
            L12_1 = _UPVALUE3_.DoWeaponCheapBuyBatch
            L13_1 = A1_1
            L14_1 = A0_1._curProcessSlot
            L15_1 = L11_1
            L12_1(L13_1, L14_1, L15_1)
          end
          return
        else
          function L11_1()
            local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
            
            L0_2 = _UPVALUE0_
            L1_2 = L0_2
            L0_2 = L0_2.GetCurWeaponPresetData
            L0_2 = L0_2(L1_2)
            if L0_2 then
              L1_2 = L0_2.presetPropInfo
              if L1_2 then
                L1_2 = CreateCallBack
                L2_2 = A0_1._DoOperateCallback
                L3_2 = A0_1
                L1_2 = L1_2(L2_2, L3_2)
                L2_2 = Server
                L2_2 = L2_2.InventoryServer
                L3_2 = L2_2
                L2_2 = L2_2.GetSlot
                L4_2 = A0_1._curProcessSlot
                L4_2 = L4_2.SlotType
                L2_2 = L2_2(L3_2, L4_2)
                L4_2 = L2_2
                L3_2 = L2_2.GetEquipItem
                L3_2 = L3_2(L4_2)
                if L3_2 then
                  L4_2 = _UPVALUE3_.DoAssembleGunReq
                  L5_2 = L3_2
                  L6_2 = L0_2.presetPropInfo
                  L7_2 = A0_1._curProcessSlot
                  L7_2 = L7_2.SlotType
                  L8_2 = A0_1._curProcessSlotGroup
                  L9_2 = L1_2
                  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
                end
              end
            end
          end
          
          L12_1 = _UPVALUE2_.DoPlaceItem
          L13_1 = L6_1
          L14_1 = A0_1._curProcessSlot
          L12_1 = L12_1(L13_1, L14_1)
          if L12_1 then
            L12_1 = Server
            L12_1 = L12_1.InventoryServer
            L13_1 = L12_1
            L12_1 = L12_1.SyncInventoryChanged
            L14_1 = L11_1
            L12_1(L13_1, L14_1)
          else
            L13_1 = A0_1
            L12_1 = A0_1._CancelProcessing
            L14_1 = A1_1
            L12_1(L13_1, L14_1)
          end
          return
        end
      else
        L11_1 = _UPVALUE1_.CheckExpired
        L12_1 = L6_1
        L11_1, L12_1 = L11_1(L12_1)
        if L11_1 and L12_1 then
          L13_1 = Module
          L13_1 = L13_1.CommonTips
          L14_1 = L13_1
          L13_1 = L13_1.ShowSimpleTip
          L15_1 = Module
          L15_1 = L15_1.ArmedForce
          L15_1 = L15_1.Config
          L15_1 = L15_1.Loc
          L15_1 = L15_1.PartExpiredNoEquipBtnText
          L13_1(L14_1, L15_1)
          L14_1 = A0_1
          L13_1 = A0_1._CancelProcessing
          L15_1 = A1_1
          L13_1(L14_1, L15_1)
          return
        end
        L13_1 = CreateCallBack
        L14_1 = A0_1._DoOperateCallback
        L15_1 = A0_1
        L13_1 = L13_1(L14_1, L15_1)
        L14_1 = _UPVALUE2_.DoPlaceItem
        L15_1 = L6_1
        L16_1 = A0_1._curProcessSlot
        L14_1 = L14_1(L15_1, L16_1)
        if L14_1 then
          L14_1 = Server
          L14_1 = L14_1.InventoryServer
          L15_1 = L14_1
          L14_1 = L14_1.SyncInventoryChanged
          L16_1 = L13_1
          L14_1(L15_1, L16_1)
        else
          L15_1 = A0_1
          L14_1 = A0_1._CancelProcessing
          L16_1 = A1_1
          L14_1(L15_1, L16_1)
        end
        return
      end
      L12_1 = A0_1
      L11_1 = A0_1._DoOperateCallback
      L11_1(L12_1)
    end
  elseif L4_1 then
    L11_1 = L4_1
    L10_1 = L4_1.GetIsUnlock
    L10_1 = L10_1(L11_1)
    if L10_1 then
      if L9_1 then
        L11_1 = L4_1
        L10_1 = L4_1.GetIsSufficient
        L10_1 = L10_1(L11_1)
        if not L10_1 then
          L11_1 = A0_1
          L10_1 = A0_1._CancelProcessing
          L12_1 = A1_1
          L10_1(L11_1, L12_1)
          L10_1 = Module
          L10_1 = L10_1.CommonTips
          L11_1 = L10_1
          L10_1 = L10_1.ShowSimpleTip
          L12_1 = Module
          L12_1 = L12_1.ArmedForce
          L12_1 = L12_1.Config
          L12_1 = L12_1.Loc
          L12_1 = L12_1.ShopItemSoldOut
          L10_1(L11_1, L12_1)
          return
        end
        if not L7_1 then
          L11_1 = A0_1
          L10_1 = A0_1._CancelProcessing
          L12_1 = A1_1
          L10_1(L11_1, L12_1)
          L10_1 = Module
          L10_1 = L10_1.CommonTips
          L11_1 = L10_1
          L10_1 = L10_1.ShowSimpleTip
          L12_1 = _UPVALUE4_.Loc
          L12_1 = L12_1.NotMatchArm
          L10_1(L11_1, L12_1)
        else
          L10_1 = {}
          L12_1 = L4_1
          L11_1 = L4_1.GetItemId
          L11_1 = L11_1(L12_1)
          L10_1.id = L11_1
          L10_1.num = 1
          L11_1 = A0_1._curProcessSlotType
          L10_1.targetSlotType = L11_1
          L12_1 = L4_1
          L11_1 = L4_1.GetMinPrice
          L11_1, L12_1, L13_1 = L11_1(L12_1)
          L14_1 = Server
          L14_1 = L14_1.InventoryServer
          L15_1 = L14_1
          L14_1 = L14_1.GetPlayerCurrencyNum
          L16_1 = L13_1
          L14_1 = L14_1(L15_1, L16_1)
          if L12_1 > L14_1 then
            L16_1 = A0_1
            L15_1 = A0_1._CancelProcessing
            L17_1 = A1_1
            L15_1(L16_1, L17_1)
            L15_1 = Module
            L15_1 = L15_1.CommonTips
            L16_1 = L15_1
            L15_1 = L15_1.ShowSimpleTip
            L17_1 = ServerTipCode
            L17_1 = L17_1.MaintainanceFail
            L15_1(L16_1, L17_1)
            return
          end
          L15_1 = CreateCallBack
          L16_1 = A0_1._DoOperateCallback
          L17_1 = A0_1
          L15_1 = L15_1(L16_1, L17_1)
          L16_1 = LogAnalysisTool
          L16_1 = L16_1.SetPresetPriceFluctuationFlowValueByStr
          L17_1 = "PresetScene"
          L18_1 = PresetScene
          L18_1 = L18_1.PresetScene_Weapon
          L16_1(L17_1, L18_1)
          L16_1 = Module
          L16_1 = L16_1.ComparePrice
          L17_1 = L16_1
          L16_1 = L16_1.DoCheapBuyBatch
          L18_1 = {}
          L19_1 = L10_1
          L18_1[1] = L19_1
          L19_1 = CSCheapBuyScene
          L19_1 = L19_1.CheapBuyScene_PresetEquipment
          L20_1 = L15_1
          L16_1(L17_1, L18_1, L19_1, L20_1)
        end
      else
        L11_1 = A0_1
        L10_1 = A0_1._CheckWeaponCanBuy
        L12_1 = A1_1
        L10_1 = L10_1(L11_1, L12_1)
        if L10_1 then
          L10_1 = CreateCallBack
          L11_1 = A0_1._DoOperateCallback
          L12_1 = A0_1
          L10_1 = L10_1(L11_1, L12_1)
          L11_1 = _UPVALUE3_.DoWeaponCheapBuyBatch
          L12_1 = A1_1
          L13_1 = A0_1._curProcessSlot
          L14_1 = L10_1
          L11_1(L12_1, L13_1, L14_1)
        end
      end
    else
      L11_1 = A0_1
      L10_1 = A0_1._CancelProcessing
      L12_1 = A1_1
      L10_1(L11_1, L12_1)
      L10_1 = string
      L10_1 = L10_1.format
      L11_1 = Module
      L11_1 = L11_1.Shop
      L11_1 = L11_1.Config
      L11_1 = L11_1.Loc
      L11_1 = L11_1.NotUnlockTip
      L12_1 = L6_1.name
      L10_1 = L10_1(L11_1, L12_1)
      L11_1 = Module
      L11_1 = L11_1.CommonTips
      L12_1 = L11_1
      L11_1 = L11_1.ShowSimpleTip
      L13_1 = L10_1
      L11_1(L12_1, L13_1)
    end
  elseif L5_1 then
    L10_1 = Module
    L10_1 = L10_1.BlackSite
    L11_1 = L10_1
    L10_1 = L10_1.CheckItemUnlockByID
    L12_1 = L5_1.id
    L10_1 = L10_1(L11_1, L12_1)
    if not L10_1 then
      L12_1 = A0_1
      L11_1 = A0_1._CancelProcessing
      L13_1 = A1_1
      L11_1(L12_1, L13_1)
      L11_1 = string
      L11_1 = L11_1.format
      L12_1 = Module
      L12_1 = L12_1.Shop
      L12_1 = L12_1.Config
      L12_1 = L12_1.Loc
      L12_1 = L12_1.NotUnlockTip
      L13_1 = L5_1.name
      L11_1 = L11_1(L12_1, L13_1)
      L12_1 = Module
      L12_1 = L12_1.CommonTips
      L13_1 = L12_1
      L12_1 = L12_1.ShowSimpleTip
      L14_1 = L11_1
      L12_1(L13_1, L14_1)
      return
    end
    L11_1 = Module
    L11_1 = L11_1.BlackSite
    L12_1 = L11_1
    L11_1 = L11_1.Jump
    L13_1 = tonumber
    L14_1 = L10_1
    L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L13_1(L14_1)
    L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
    L12_1 = A0_1
    L11_1 = A0_1._CancelProcessing
    L13_1 = A1_1
    L11_1(L12_1, L13_1)
  end
end

-- Original source =?, lines 1557-1574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_CheckWeaponCanBuy]
AssemblySelectionMain.CheckWeaponCanBuy = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = A1_1
  L2_1 = A1_1.GetWeaponPresetAllCost
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  if L4_1 then
    L5_1 = Server
    L5_1 = L5_1.InventoryServer
    L6_1 = L5_1
    L5_1 = L5_1.GetPlayerCurrencyNum
    L7_1 = L3_1
    L5_1 = L5_1(L6_1, L7_1)
    if 0 < L2_1 and L2_1 > L5_1 then
      L6_1 = Module
      L6_1 = L6_1.CommonTips
      L7_1 = L6_1
      L6_1 = L6_1.ShowSimpleTip
      L8_1 = ServerTipCode
      L8_1 = L8_1.MaintainanceFail
      L6_1(L7_1, L8_1)
      L7_1 = A0_1
      L6_1 = A0_1._CancelProcessing
      L8_1 = A1_1
      L6_1(L7_1, L8_1)
      L6_1 = false
      return L6_1
    end
  else
    L5_1 = Module
    L5_1 = L5_1.CommonTips
    L6_1 = L5_1
    L5_1 = L5_1.ShowSimpleTip
    L7_1 = Module
    L7_1 = L7_1.ArmedForce
    L7_1 = L7_1.Config
    L7_1 = L7_1.Loc
    L7_1 = L7_1.ShopItemSoldOut
    L5_1(L6_1, L7_1)
    L6_1 = A0_1
    L5_1 = A0_1._CancelProcessing
    L7_1 = A1_1
    L5_1(L6_1, L7_1)
    L5_1 = false
    return L5_1
  end
  L5_1 = true
  return L5_1
end

-- Original source =?, lines 1577-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_DoEquipmentProcess]
AssemblySelectionMain.DoEquipmentProcess = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L3_1 = A1_1
  L2_1 = A1_1.GetIsDeposData
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = A1_1
    L2_1 = A1_1.GetRepresentativeItem
    L2_1 = L2_1(L3_1)
    L2_1 = L2_1.InSlot
  end
  L4_1 = A1_1
  L3_1 = A1_1.GetGoods
  L3_1 = L3_1(L4_1)
  L5_1 = A1_1
  L4_1 = A1_1.GetBlackSiteProduct
  L4_1 = L4_1(L5_1)
  if L2_1 then
    L6_1 = A1_1
    L5_1 = A1_1.GetRepresentativeItem
    L5_1 = L5_1(L6_1)
    if L5_1 then
      goto lbl_25
    end
  end
  if L3_1 then
    L6_1 = L3_1
    L5_1 = L3_1.GetItem
    L5_1 = L5_1(L6_1)
    if L5_1 then
      goto lbl_25
    end
  end
  L5_1 = nil
  ::lbl_25::
  if L2_1 then
    if L5_1 then
      L6_1 = CreateCallBack
      L7_1 = A0_1._DoOperateCallback
      L8_1 = A0_1
      L6_1 = L6_1(L7_1, L8_1)
      L8_1 = L5_1
      L7_1 = L5_1.IsEquipped
      L7_1 = L7_1(L8_1)
      if L7_1 then
        L8_1 = _UPVALUE1_.DoUnEquipItem
        L9_1 = L5_1
        L8_1(L9_1)
        L8_1 = Server
        L8_1 = L8_1.InventoryServer
        L9_1 = L8_1
        L8_1 = L8_1.SyncInventoryChanged
        L10_1 = L6_1
        L8_1(L9_1, L10_1)
        return
      else
        L8_1 = _UPVALUE1_.DoPlaceItem
        L9_1 = L5_1
        L10_1 = A0_1._curProcessSlot
        L8_1 = L8_1(L9_1, L10_1)
        if L8_1 then
          L8_1 = Server
          L8_1 = L8_1.InventoryServer
          L9_1 = L8_1
          L8_1 = L8_1.SyncInventoryChanged
          L10_1 = L6_1
          L8_1(L9_1, L10_1)
        else
          L9_1 = A0_1
          L8_1 = A0_1._CancelProcessing
          L10_1 = A1_1
          L8_1(L9_1, L10_1)
        end
        return
      end
      L9_1 = A0_1
      L8_1 = A0_1._DoOperateCallback
      L8_1(L9_1)
    end
  elseif L3_1 then
    L7_1 = L3_1
    L6_1 = L3_1.GetIsUnlock
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L7_1 = L3_1
      L6_1 = L3_1.GetIsSufficient
      L6_1 = L6_1(L7_1)
      if not L6_1 then
        L7_1 = A0_1
        L6_1 = A0_1._CancelProcessing
        L8_1 = A1_1
        L6_1(L7_1, L8_1)
        L6_1 = Module
        L6_1 = L6_1.CommonTips
        L7_1 = L6_1
        L6_1 = L6_1.ShowSimpleTip
        L8_1 = Module
        L8_1 = L8_1.ArmedForce
        L8_1 = L8_1.Config
        L8_1 = L8_1.Loc
        L8_1 = L8_1.ShopItemSoldOut
        L6_1(L7_1, L8_1)
        return
      end
      L6_1 = Server
      L6_1 = L6_1.ArmedForceServer
      L7_1 = L6_1
      L6_1 = L6_1.GetArmorPref
      L9_1 = L3_1
      L8_1 = L3_1.GetItemId
      L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L8_1(L9_1)
      L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
      L8_1 = L3_1
      L7_1 = L3_1.GetIsSufficient
      L9_1 = L6_1
      L7_1 = L7_1(L8_1, L9_1)
      if not L7_1 then
        L8_1 = L3_1
        L7_1 = L3_1.GetDurabilitylvlBySufficient
        L7_1 = L7_1(L8_1)
        L6_1 = L7_1
      end
      L7_1 = {}
      L9_1 = L3_1
      L8_1 = L3_1.GetItemId
      L8_1 = L8_1(L9_1)
      L7_1.id = L8_1
      L7_1.num = 1
      L8_1 = A0_1._curProcessSlotType
      L7_1.targetSlotType = L8_1
      L7_1.durabilitylvl = L6_1
      L9_1 = L3_1
      L8_1 = L3_1.GetMinPrice
      L8_1, L9_1, L10_1 = L8_1(L9_1)
      L11_1 = Server
      L11_1 = L11_1.InventoryServer
      L12_1 = L11_1
      L11_1 = L11_1.GetPlayerCurrencyNum
      L13_1 = L10_1
      L11_1 = L11_1(L12_1, L13_1)
      if L9_1 > L11_1 then
        L13_1 = A0_1
        L12_1 = A0_1._CancelProcessing
        L14_1 = A1_1
        L12_1(L13_1, L14_1)
        L12_1 = Module
        L12_1 = L12_1.CommonTips
        L13_1 = L12_1
        L12_1 = L12_1.ShowSimpleTip
        L14_1 = ServerTipCode
        L14_1 = L14_1.MaintainanceFail
        L12_1(L13_1, L14_1)
        return
      end
      L12_1 = CreateCallBack
      L13_1 = A0_1._DoOperateCallback
      L14_1 = A0_1
      L12_1 = L12_1(L13_1, L14_1)
      L13_1 = nil
      L14_1 = A0_1._curProcessSlotType
      L15_1 = ESlotType
      L15_1 = L15_1.BreastPlate
      if L14_1 == L15_1 then
        L14_1 = PresetScene
        L13_1 = L14_1.PresetScene_BreastPlate
      else
        L14_1 = A0_1._curProcessSlotType
        L15_1 = ESlotType
        L15_1 = L15_1.Bag
        if L14_1 == L15_1 then
          L14_1 = PresetScene
          L13_1 = L14_1.PresetScene_Bag
        else
          L14_1 = A0_1._curProcessSlotType
          L15_1 = ESlotType
          L15_1 = L15_1.ChestHanging
          if L14_1 == L15_1 then
            L14_1 = PresetScene
            L13_1 = L14_1.PresetScene_ChestHanging
          else
            L14_1 = A0_1._curProcessSlotType
            L15_1 = ESlotType
            L15_1 = L15_1.Helmet
            if L14_1 == L15_1 then
              L14_1 = PresetScene
              L13_1 = L14_1.PresetScene_Helmet
            end
          end
        end
      end
      if L13_1 then
        L14_1 = LogAnalysisTool
        L14_1 = L14_1.SetPresetPriceFluctuationFlowValueByStr
        L15_1 = "PresetScene"
        L16_1 = L13_1
        L14_1(L15_1, L16_1)
      end
      L14_1 = Module
      L14_1 = L14_1.ComparePrice
      L15_1 = L14_1
      L14_1 = L14_1.DoCheapBuyBatch
      L16_1 = {}
      L17_1 = L7_1
      L16_1[1] = L17_1
      L17_1 = CSCheapBuyScene
      L17_1 = L17_1.CheapBuyScene_PresetEquipment
      L18_1 = L12_1
      L14_1(L15_1, L16_1, L17_1, L18_1)
    else
      L7_1 = A0_1
      L6_1 = A0_1._CancelProcessing
      L8_1 = A1_1
      L6_1(L7_1, L8_1)
      L6_1 = string
      L6_1 = L6_1.format
      L7_1 = Module
      L7_1 = L7_1.Shop
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.NotUnlockTip
      L8_1 = L5_1.name
      L6_1 = L6_1(L7_1, L8_1)
      L7_1 = Module
      L7_1 = L7_1.CommonTips
      L8_1 = L7_1
      L7_1 = L7_1.ShowSimpleTip
      L9_1 = L6_1
      L7_1(L8_1, L9_1)
    end
  elseif L4_1 then
    L6_1 = Module
    L6_1 = L6_1.BlackSite
    L7_1 = L6_1
    L6_1 = L6_1.CheckItemUnlockByID
    L8_1 = L4_1.id
    L6_1 = L6_1(L7_1, L8_1)
    if not L6_1 then
      L8_1 = A0_1
      L7_1 = A0_1._CancelProcessing
      L9_1 = A1_1
      L7_1(L8_1, L9_1)
      L7_1 = string
      L7_1 = L7_1.format
      L8_1 = Module
      L8_1 = L8_1.Shop
      L8_1 = L8_1.Config
      L8_1 = L8_1.Loc
      L8_1 = L8_1.NotUnlockTip
      L9_1 = L4_1.name
      L7_1 = L7_1(L8_1, L9_1)
      L8_1 = Module
      L8_1 = L8_1.CommonTips
      L9_1 = L8_1
      L8_1 = L8_1.ShowSimpleTip
      L10_1 = L7_1
      L8_1(L9_1, L10_1)
      return
    end
    L7_1 = Module
    L7_1 = L7_1.BlackSite
    L8_1 = L7_1
    L7_1 = L7_1.Jump
    L9_1 = tonumber
    L10_1 = L6_1
    L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L9_1(L10_1)
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
    L8_1 = A0_1
    L7_1 = A0_1._CancelProcessing
    L9_1 = A1_1
    L7_1(L8_1, L9_1)
  end
end

-- Original source =?, lines 1681-1730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_DoProcessSingle]
AssemblySelectionMain.DoProcessSingle = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1._bProcessing
  if L2_1 then
    L2_1 = Module
    L2_1 = L2_1.CommonTips
    L3_1 = L2_1
    L2_1 = L2_1.ShowSimpleTip
    L4_1 = Module
    L4_1 = L4_1.ArmedForce
    L4_1 = L4_1.Config
    L4_1 = L4_1.Loc
    L4_1 = L4_1.ClickTooSoonPleaseWait
    L2_1(L3_1, L4_1)
    return
  end
  if not A1_1 then
    return
  end
  L2_1 = A0_1._curProcessSlotGroup
  L3_1 = ESlotGroup
  L3_1 = L3_1.OutFit
  if L2_1 == L3_1 then
    L3_1 = A0_1
    L2_1 = A0_1._DoOutfitProcess
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
    return
  else
    L2_1 = Module
    L2_1 = L2_1.Range
    L3_1 = L2_1
    L2_1 = L2_1.IsRangeSlot
    L4_1 = A0_1._curProcessSlotGroup
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._DoSafeHouseRangeProcess
      L4_1 = A1_1
      L2_1(L3_1, L4_1)
      return
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1.ReleaseTimer
  L2_1(L3_1)
  A0_1._bProcessing = true
  L2_1 = A0_1._wtOperaBtn
  L3_1 = L2_1
  L2_1 = L2_1.SetIsEnabledStyle
  L4_1 = false
  L2_1(L3_1, L4_1)
  L2_1 = Timer
  L2_1 = L2_1.DelayCall
  L3_1 = 15

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = A0_2._bProcessing
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = "AssemblySelectionMain:_DoProcessSingle 耗时15秒还未处理完配装"
      L1_2(L2_2)
      A0_2._bProcessing = false
      L1_2 = A0_2._wtOperaBtn
      L2_2 = L1_2
      L1_2 = L1_2.SetIsEnabledStyle
      L3_2 = true
      L1_2(L2_2, L3_2)
    end
  end

  L5_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  A0_1._processingTimerHandle = L2_1
  L2_1 = A0_1._curProcessSlot
  L3_1 = L2_1
  L2_1 = L2_1.GetSelfSlotConfig
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.IsSOLMeleeWeaponSlot
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1._DoSecondaryWeaponProcess
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
    return
  end
  L2_1 = A0_1._curProcessSlot
  L3_1 = L2_1
  L2_1 = L2_1.GetSelfSlotConfig
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.IsSOLWeaponSlot
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = A0_1._curProcessSlot
    L3_1 = L2_1
    L2_1 = L2_1.GetSelfSlotConfig
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1
    L2_1 = L2_1.IsPistrolSlot
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_81
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1._DoMainWeaponProcess
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  do return end
  ::lbl_81::
  L2_1 = A0_1._curProcessSlot
  L3_1 = L2_1
  L2_1 = L2_1.IsEquipSlot
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1._DoEquipmentProcess
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
    return
  end
end

-- Original source =?, lines 1732-1737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:ReleaseTimer]
AssemblySelectionMain.ReleaseTimer = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._processingTimerHandle
  if L1_1 then
    L1_1 = Timer
    L1_1 = L1_1.CancelDelay
    L2_1 = A0_1._processingTimerHandle
    L1_1(L2_1)
    A0_1._processingTimerHandle = nil
  end
end

-- Original source =?, lines 1739-1751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_CancelProcessing]
AssemblySelectionMain.CancelProcessing = function(A0_1, A1_1)
  local L2_1, L3_1
  A0_1._bProcessing = false
  if A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.OnFreshBtnState
    L2_1(L3_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1.ReleaseTimer
  L2_1(L3_1)
end

-- Original source =?, lines 1753-1764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_DoOperateCallback]
AssemblySelectionMain.DoOperateCallback = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 then
    L2_1 = type
    L3_1 = A1_1
    L2_1 = L2_1(L3_1)
    if L2_1 ~= "boolean" then
      L2_1 = A1_1.result
      if L2_1 ~= 0 then
        L2_1 = Facade
        L2_1 = L2_1.ProtoManager
        L3_1 = L2_1
        L2_1 = L2_1.ManuelHandleErrCode
        L4_1 = A1_1
        L2_1(L3_1, L4_1)
      end
    end
  end
  L3_1 = A0_1
  L2_1 = A0_1._CancelProcessing
  L4_1 = assemblySelectionData
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.evtProcessBtnClicked
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  L2_1 = LogAnalysisTool
  L2_1 = L2_1.DoSendPresetPriceFluctuationFlowLog
  L2_1()
  L2_1 = Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentStackUI
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.UINavID
    L4_1 = UIName2ID
    L4_1 = L4_1.AssemblySelectionMain
    if L3_1 == L4_1 then
      L3_1 = Facade
      L3_1 = L3_1.UIManager
      L4_1 = L3_1
      L3_1 = L3_1.CloseUI
      L5_1 = A0_1
      L3_1(L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 1766-1772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnCloseCallback]
AssemblySelectionMain.OnCloseCallback = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L4_1 = A0_1
  L3_1 = A0_1._OnCommonItemClicked
  L5_1 = A1_1
  L3_1(L4_1, L5_1)
  if A2_1 then
    L3_1 = A0_1._wtUnLockTipsList
    L3_1 = L3_1[1]
    if L3_1 then
      L3_1 = A0_1._wtUnLockTipsList
      L3_1 = L3_1[1]
      L4_1 = L3_1
      L3_1 = L3_1.PlayAnimation
      L5_1 = A0_1._wtUnLockTipsList
      L5_1 = L5_1[1]
      L5_1 = L5_1.Durability_in
      L6_1 = 0
      L7_1 = 1
      L8_1 = EUMGSequencePlayMode
      L8_1 = L8_1.Forward
      L9_1 = 1
      L10_1 = false
      L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
    end
  end
end

-- Original source =?, lines 1774-1782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnPresetFitSampleItem]
AssemblySelectionMain.OnPresetFitSampleItem = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1._curProcessSlot
  if L2_1 then
    L2_1 = A0_1._curProcessSlot
    L2_1 = L2_1.SlotType
    if L2_1 == A1_1 then
      L3_1 = A0_1
      L2_1 = A0_1.InitBySlotClicked
      L4_1 = A0_1._curProcessSlotType
      L2_1(L3_1, L4_1)
      L2_1 = Module
      L2_1 = L2_1.ArmedForce
      L2_1 = L2_1.Field
      L3_1 = L2_1
      L2_1 = L2_1.GetCurOperaAssemblySelectionDataIdx
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L4_1 = A0_1
        L3_1 = A0_1.DoSelectCommonItem
        L5_1 = L2_1
        L3_1(L4_1, L5_1)
      end
    end
  end
end

-- Original source =?, lines 1784-1795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnDurabilityBtnClicked]
AssemblySelectionMain.OnDurabilityBtnClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    return
  end
  L2_1 = A0_1._curProcessSlotType
  L3_1 = ESlotType
  L3_1 = L3_1.BreastPlate
  if L2_1 ~= L3_1 then
    L2_1 = A0_1._curProcessSlotType
    L3_1 = ESlotType
    L3_1 = L3_1.Helmet
    if L2_1 ~= L3_1 then
      goto lbl_37
    end
  end
  L2_1 = CreateCallBack
  L3_1 = A0_1._DoOperateCallback
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = CreateCallBack
  L4_1 = A0_1._OnCloseCallback
  L5_1 = A0_1
  L3_1 = L3_1(L4_1, L5_1)
  L5_1 = A0_1
  L4_1 = A0_1._CancelProcessing
  L6_1 = L1_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE1_.DoSelectArmorDurability
  L5_1 = L1_1
  L6_1 = A0_1._curProcessSlotType
  L7_1 = A0_1
  L8_1 = L2_1
  L9_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  ::lbl_37::
end

-- Original source =?, lines 1798-1858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnAssemblyBtnClicked]
AssemblySelectionMain.OnAssemblyBtnClicked = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetIsDeposData
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.GetRepresentativeItem
      L2_1 = L2_1(L3_1)
      if not L2_1 then
        L2_1 = nil
      end
      if L2_1 then
        L3_1 = _UPVALUE1_.CheckExpired
        L4_1 = L2_1
        L3_1, L4_1 = L3_1(L4_1)
        if L3_1 and not L4_1 then
          L5_1 = Module
          L5_1 = L5_1.CommonTips
          L6_1 = L5_1
          L5_1 = L5_1.ShowSimpleTip
          L7_1 = Module
          L7_1 = L7_1.ArmedForce
          L7_1 = L7_1.Config
          L7_1 = L7_1.Loc
          L7_1 = L7_1.WeaponExpiredNoChangedBtnText
          L5_1(L6_1, L7_1)
          return
        end
        L5_1 = L2_1.itemMainType
        L6_1 = EItemType
        L6_1 = L6_1.Receiver
        if L5_1 == L6_1 then
          L6_1 = A0_1
          L5_1 = A0_1._InternalCheckWeaponPartDownload
          L5_1 = L5_1(L6_1)
          if not L5_1 then
            return
          end
          L5_1 = LogAnalysisTool
          L5_1 = L5_1.SignButtonClicked
          L6_1 = _UPVALUE2_.Enum
          L6_1 = L6_1.SOLAssemblyModifiedGun
          L5_1(L6_1)
          L5_1 = Server
          L5_1 = L5_1.ArmedForceServer
          L6_1 = L5_1
          L5_1 = L5_1.GetGroupIDFromUIContext
          L5_1 = L5_1(L6_1)
          L6_1 = require
          L7_1 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam"
          L6_1 = L6_1(L7_1)
          L7_1 = L6_1.SetFromItemBase
          L8_1 = L2_1
          L9_1 = L5_1
          L7_1 = L7_1(L8_1, L9_1)
          L9_1 = L7_1
          L8_1 = L7_1.SetSlotType
          L10_1 = A0_1._curProcessSlotType
          L8_1(L9_1, L10_1)
          L8_1 = Module
          L8_1 = L8_1.Gunsmith
          L9_1 = L8_1
          L8_1 = L8_1.OpenGunsmithMainUI
          L10_1 = L7_1
          L8_1(L9_1, L10_1)
        else
          L5_1 = A0_1._curProcessSlot
          L6_1 = L5_1
          L5_1 = L5_1.IsEquipmentSlot
          L5_1 = L5_1(L6_1)
          if L5_1 then
            L5_1 = LogAnalysisTool
            L5_1 = L5_1.SignButtonClicked
            L6_1 = _UPVALUE2_.Enum
            L6_1 = L6_1.SOLAssemblyRepair
            L5_1(L6_1)
            L6_1 = L2_1
            L5_1 = L2_1.GetFeature
            L7_1 = EFeatureType
            L7_1 = L7_1.Equipment
            L5_1 = L5_1(L6_1, L7_1)
            L7_1 = L5_1
            L6_1 = L5_1.GetDurabilityPercent
            L6_1 = L6_1(L7_1)
            if L6_1 < 1 then
              L6_1 = Module
              L6_1 = L6_1.ArmedForce
              L6_1 = L6_1.Config
              L6_1 = L6_1.evtAssemblySelectionRepairBtnClicked
              L7_1 = L6_1
              L6_1 = L6_1.Invoke
              L6_1(L7_1)
              L6_1 = Module
              L6_1 = L6_1.ItemDetail
              L6_1 = L6_1.Config
              L6_1 = L6_1.ButtonType
              L6_1 = L6_1.Repair
              L7_1 = L6_1.fOnClick
              L8_1 = L2_1
              L7_1(L8_1)
            else
              L6_1 = Module
              L6_1 = L6_1.CommonTips
              L7_1 = L6_1
              L6_1 = L6_1.ShowSimpleTip
              L8_1 = Module
              L8_1 = L8_1.ArmedForce
              L8_1 = L8_1.Config
              L8_1 = L8_1.Loc
              L8_1 = L8_1.NoRepairRequired
              L6_1(L7_1, L8_1)
            end
          end
        end
      end
  end
  else
    L2_1 = A0_1._curProcessSlot
    L3_1 = L2_1
    L2_1 = L2_1.IsEquipSlot
    L2_1 = L2_1(L3_1)
    if L2_1 and L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.GetIsGoodsData
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = {}
        L3_1 = L1_1.itemId
        L2_1.id = L3_1
        L2_1.num = 1
        L3_1 = A0_1._curProcessSlotType
        if not L3_1 then
          L3_1 = ESlotType
          L3_1 = L3_1.None
        end
        L2_1.targetSlotType = L3_1
        L3_1 = CreateCallBack
        L4_1 = A0_1._DoOperateCallback
        L5_1 = A0_1
        L3_1 = L3_1(L4_1, L5_1)
        L4_1 = Module
        L4_1 = L4_1.Shop
        L5_1 = L4_1
        L4_1 = L4_1.CheckBatchExchangeChannel
        L6_1 = {}
        L7_1 = L1_1.itemId
        L6_1[1] = L7_1
        L4_1 = L4_1(L5_1, L6_1)
        if L4_1 then
          function L5_1(A0_2)
            local L1_2, L2_2, L3_2
            
            L1_2 = _UPVALUE0_
            L2_2 = "配装装备兑换结束"
            L3_2 = A0_2
            L1_2(L2_2, L3_2)
            if A0_2 then
              L1_2 = _UPVALUE1_
              L1_2()
            end
          end
          
          A0_1._canShowExchangeTips = false
          L6_1 = A0_1._wtExchangeTips
          L7_1 = L6_1
          L6_1 = L6_1.Collapsed
          L6_1(L7_1)
          L7_1 = A0_1
          L6_1 = A0_1._RefreshBtnByExchangeCheckExchangeChannelCallback
          L8_1 = L4_1
          L9_1 = false
          L6_1(L7_1, L8_1, L9_1)
          L6_1 = Module
          L6_1 = L6_1.Shop
          L7_1 = L6_1
          L6_1 = L6_1.ShowShopPopWindow
          L8_1 = {}
          L9_1 = L2_1
          L8_1[1] = L9_1
          L9_1 = L5_1
          L6_1(L7_1, L8_1, L9_1)
        else
          L5_1 = Module
          L5_1 = L5_1.CommonTips
          L6_1 = L5_1
          L5_1 = L5_1.ShowSimpleTip
          L7_1 = Module
          L7_1 = L7_1.ArmedForce
          L7_1 = L7_1.Config
          L7_1 = L7_1.Loc
          L7_1 = L7_1.NoExchangeChannel
          L5_1(L6_1, L7_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1860-1873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnBuleprintBuyBtnClicked]
AssemblySelectionMain.OnBuleprintBuyBtnClicked = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._bClose
  if not L1_1 then
    L1_1 = Module
    L1_1 = L1_1.ModuleUnlock
    L2_1 = L1_1
    L1_1 = L1_1.IsModuleUnlock
    L3_1 = SwitchModuleID
    L3_1 = L3_1.ModuleAuctionBuy
    L1_1 = L1_1(L2_1, L3_1)
    if L1_1 then
      L1_1 = A0_1._buleprintBuyFromAuction
      if L1_1 then
        L1_1 = Module
        L1_1 = L1_1.ArmedForce
        L1_1 = L1_1.Field
        L2_1 = L1_1
        L1_1 = L1_1.GetCurAssemblySelectionData
        L1_1 = L1_1(L2_1)
        L3_1 = L1_1
        L2_1 = L1_1.GetBItem
        L2_1 = L2_1(L3_1)
      else
        L1_1 = Module
        L1_1 = L1_1.CommonTips
        L2_1 = L1_1
        L1_1 = L1_1.ShowSimpleTip
        L3_1 = Module
        L3_1 = L3_1.ArmedForce
        L3_1 = L3_1.Config
        L3_1 = L3_1.Loc
        L3_1 = L3_1.PullingBlueprintDataWaiting
        L1_1(L2_1, L3_1)
      end
    else
      L1_1 = Module
      L1_1 = L1_1.CommonTips
      L2_1 = L1_1
      L1_1 = L1_1.ShowSimpleTip
      L3_1 = Module
      L3_1 = L3_1.ArmedForce
      L3_1 = L3_1.Config
      L3_1 = L3_1.Loc
      L3_1 = L3_1.UnlockTheAuctionToBuyTips
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 1875-1886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:BuleprintProductBtn]
AssemblySelectionMain.BuleprintProductBtn = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetBItem
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.GetItemConfigById
  L4_1 = L2_1.id
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.Name
  L4_1 = A0_1._bClose
  if not L4_1 then
    L4_1 = A0_1._buleprintProductType
    if L4_1 == 1 then
      L4_1 = Module
      L4_1 = L4_1.CommonTips
      L5_1 = L4_1
      L4_1 = L4_1.ShowSimpleTip
      L6_1 = Module
      L6_1 = L6_1.ArmedForce
      L6_1 = L6_1.Config
      L6_1 = L6_1.Loc
      L6_1 = L6_1.BluePrintIsInCooldown
      L4_1(L5_1, L6_1)
    else
      L4_1 = Module
      L4_1 = L4_1.BlackSite
      L5_1 = L4_1
      L4_1 = L4_1.Jump
      L6_1 = L2_1.id
      L4_1(L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 1888-1910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:SetBuleprintBuyBtnTxt]
AssemblySelectionMain.SetBuleprintBuyBtnTxt = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  A0_1._buleprintBuyFromAuction = A1_1
  A0_1._buleprintBuyTotalPrice = A2_1
  A0_1._buleprintBuycanBuy = A3_1
  A0_1._buleprintBuyCurrencyId = A4_1
  L5_1 = MapCurrencyId2ClientType
  L5_1 = L5_1[A4_1]
  L6_1 = ""
  L7_1 = Server
  L7_1 = L7_1.InventoryServer
  L8_1 = L7_1
  L7_1 = L7_1.GetPlayerCurrencyNum
  L9_1 = L5_1
  L7_1 = L7_1(L8_1, L9_1)
  L8_1 = _UPVALUE1_.GetCurrencyNumFormatStr
  L9_1 = A2_1
  L10_1 = _UPVALUE1_.EKMThousandsType
  L10_1 = L10_1.None
  L8_1 = L8_1(L9_1, L10_1)
  L9_1 = ECurrencyClientType2RichIconTxtV2
  L9_1 = L9_1[L5_1]
  if A2_1 > L7_1 then
    L10_1 = string
    L10_1 = L10_1.format
    L11_1 = Module
    L11_1 = L11_1.ArmedForce
    L11_1 = L11_1.Config
    L11_1 = L11_1.Loc
    L11_1 = L11_1.BluePrintBuyAndEquipLimitedPrice
    L12_1 = L9_1
    L13_1 = L8_1
    L10_1 = L10_1(L11_1, L12_1, L13_1)
    L6_1 = L10_1
  else
    L10_1 = {}
    L10_1.currencyIconTxt = L9_1
    L10_1.PriceStr = L8_1
    L11_1 = StringUtil
    L11_1 = L11_1.Key2StrFormat
    L12_1 = Module
    L12_1 = L12_1.ArmedForce
    L12_1 = L12_1.Config
    L12_1 = L12_1.Loc
    L12_1 = L12_1.BluePrintBuyAndEquip
    L13_1 = L10_1
    L11_1 = L11_1(L12_1, L13_1)
    L6_1 = L11_1
  end
  L10_1 = A0_1._wtBuleprintBuyBtn
  L11_1 = L10_1
  L10_1 = L10_1.SetMainTitle
  L12_1 = L6_1
  L10_1(L11_1, L12_1)
  L10_1 = A0_1._wtBuleprintBuyBtn
  L10_1 = L10_1.wtCommonBtn
  L11_1 = L10_1
  L10_1 = L10_1.SetIsEnabledStyle
  L12_1 = true
  L10_1(L11_1, L12_1)
end

-- Original source =?, lines 1913-1955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnFreshSecondaryWeaponBtnState]
AssemblySelectionMain.OnFreshSecondaryWeaponBtnState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = A0_1._wtBtnPan1
  L2_1 = L1_1
  L1_1 = L1_1.SelfHitTestInvisible
  L1_1(L2_1)
  L1_1 = A0_1._wtBtnPan2
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L1_1 = A0_1._wtRemoveBtn
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L1_1 = A0_1._wtDurabilityBtn
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.Visible
  L1_1(L2_1)
  L1_1 = Server
  L1_1 = L1_1.InventoryServer
  L2_1 = L1_1
  L1_1 = L1_1.GetSlot
  L3_1 = ESlotType
  L3_1 = L3_1.MeleeWeapon
  L4_1 = Server
  L4_1 = L4_1.ArmedForceServer
  L5_1 = L4_1
  L4_1 = L4_1.GetCurSlotGroupId
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L4_1(L5_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetEquipItem
  L2_1 = L2_1(L3_1)
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.GetCurAssemblySelectionData
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.GetRepresentativeItem
  L4_1 = L4_1(L5_1)
  L5_1 = Module
  L5_1 = L5_1.ArmedForce
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.GetMapMeleeId2SkinInfoList
  L5_1 = L5_1(L6_1)
  L6_1 = L4_1.id
  L6_1 = L5_1[L6_1]
  L7_1 = nil
  if L6_1 then
    L9_1 = L4_1
    L8_1 = L4_1.Get_PropInfo_Weapon_SkinID
    L8_1 = L8_1(L9_1)
    L9_1 = table
    L9_1 = L9_1.find
    L10_1 = L6_1
    
    function L11_1(A0_2, A1_2)
      local L2_2, L3_2
      L2_2 = A0_2.meleeSkinId
      L3_2 = _UPVALUE0_
      L2_2 = L2_2 == L3_2
      return L2_2
    end
    
    L9_1 = L9_1(L10_1, L11_1)
    L7_1 = L9_1
  end
  L8_1 = Module
  L8_1 = L8_1.Collection
  L9_1 = L8_1
  L8_1 = L8_1.CheckIsMeleeRandomPoolEnabled
  L8_1 = L8_1(L9_1)
  L9_1 = not L8_1
  if L7_1 then
    L10_1 = L7_1.bUnlock
    if L10_1 then
      if L9_1 then
        L10_1 = A0_1._wtOperaBtn
        L11_1 = L10_1
        L10_1 = L10_1.SetIsEnabledStyle
        L12_1 = false
        L10_1(L11_1, L12_1)
        L10_1 = A0_1._wtOperaBtn
        L11_1 = L10_1
        L10_1 = L10_1.SetMainTitle
        L12_1 = Module
        L12_1 = L12_1.ArmedForce
        L12_1 = L12_1.Config
        L12_1 = L12_1.Loc
        L12_1 = L12_1.SelectionEquippedBtnText
        L10_1(L11_1, L12_1)
      else
        L10_1 = A0_1._wtOperaBtn
        L11_1 = L10_1
        L10_1 = L10_1.SetIsEnabledStyle
        L12_1 = true
        L10_1(L11_1, L12_1)
        L10_1 = A0_1._wtOperaBtn
        L11_1 = L10_1
        L10_1 = L10_1.SetMainTitle
        L12_1 = Module
        L12_1 = L12_1.ArmedForce
        L12_1 = L12_1.Config
        L12_1 = L12_1.Loc
        L12_1 = L12_1.SelectionEquipBtnText
        L10_1(L11_1, L12_1)
      end
  end
  else
    L10_1 = A0_1._wtOperaBtn
    L11_1 = L10_1
    L10_1 = L10_1.SetIsEnabledStyle
    L12_1 = false
    L10_1(L11_1, L12_1)
    L10_1 = A0_1._wtOperaBtn
    L11_1 = L10_1
    L10_1 = L10_1.SetMainTitle
    L12_1 = Module
    L12_1 = L12_1.ArmedForce
    L12_1 = L12_1.Config
    L12_1 = L12_1.Loc
    L12_1 = L12_1.SelectionEquipBtnText
    L10_1(L11_1, L12_1)
  end
  L10_1 = IsHD
  L10_1 = L10_1()
  if not L10_1 then
    L11_1 = A0_1
    L10_1 = A0_1._RefreshRandomIconBtn
    L10_1(L11_1)
  end
end

-- Original source =?, lines 2038-2132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnFreshMainWeaponBtnState]
AssemblySelectionMain.OnFreshMainWeaponBtnState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.SetMainTitle
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Config
  L3_1 = L3_1.Loc
  L3_1 = L3_1.SelectionEquipBtnText
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetRepresentativeItem
  L2_1 = L2_1(L3_1)
  L2_1 = L2_1.InSlot
  if L2_1 then
    L3_1 = L1_1
    L2_1 = L1_1.GetRepresentativeItem
    L2_1 = L2_1(L3_1)
    L2_1 = L2_1.InSlot
    L3_1 = A0_1._curProcessSlot
  end
  L2_1 = L2_1 == L3_1 or L2_1
  L4_1 = L1_1
  L3_1 = L1_1.GetIsDeposData
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L4_1 = L1_1
    L3_1 = L1_1.GetRepresentativeItem
    L3_1 = L3_1(L4_1)
    L3_1 = L3_1.InSlot
  end
  L5_1 = L1_1
  L4_1 = L1_1.IsWeaponPresetNeedBuy
  L4_1 = L4_1(L5_1)
  L6_1 = L1_1
  L5_1 = L1_1.IsOriginalPropInfo
  L5_1 = L5_1(L6_1)
  L7_1 = L1_1
  L6_1 = L1_1.GetRepresentativeItem
  L6_1 = L6_1(L7_1)
  if not L6_1 then
    L6_1 = nil
  end
  if L6_1 then
    L8_1 = L6_1
    L7_1 = L6_1.IsAssemblyItem
    L7_1 = L7_1(L8_1)
    if L7_1 then
      if L3_1 then
        if not L5_1 then
          L7_1 = A0_1._wtAuxiliaryBtn
          L8_1 = L7_1
          L7_1 = L7_1.Collapsed
          L7_1(L8_1)
        else
          L7_1 = _UPVALUE1_.CheckExpired
          L8_1 = L6_1
          L7_1, L8_1 = L7_1(L8_1)
          if L7_1 and not L8_1 then
            L9_1 = A0_1._wtAuxiliaryBtn
            L10_1 = L9_1
            L9_1 = L9_1.SetMainTitle
            L11_1 = Module
            L11_1 = L11_1.ArmedForce
            L11_1 = L11_1.Config
            L11_1 = L11_1.Loc
            L11_1 = L11_1.WeaponChangedBtnText
            L9_1(L10_1, L11_1)
            L9_1 = A0_1._wtAuxiliaryBtn
            L10_1 = L9_1
            L9_1 = L9_1.SelfHitTestInvisible
            L9_1(L10_1)
            L9_1 = A0_1._wtAuxiliaryBtn
            L10_1 = L9_1
            L9_1 = L9_1.SetIsEnabledStyle
            L11_1 = false
            L9_1(L10_1, L11_1)
          else
            L9_1 = A0_1._wtAuxiliaryBtn
            L10_1 = L9_1
            L9_1 = L9_1.SetIsEnabledStyle
            L11_1 = true
            L9_1(L10_1, L11_1)
            L9_1 = A0_1._wtAuxiliaryBtn
            L10_1 = L9_1
            L9_1 = L9_1.SetMainTitle
            L11_1 = Module
            L11_1 = L11_1.ArmedForce
            L11_1 = L11_1.Config
            L11_1 = L11_1.Loc
            L11_1 = L11_1.WeaponChangedBtnText
            L9_1(L10_1, L11_1)
            L9_1 = A0_1._wtAuxiliaryBtn
            L10_1 = L9_1
            L9_1 = L9_1.SelfHitTestInvisible
            L9_1(L10_1)
          end
        end
      else
        L7_1 = A0_1._wtAuxiliaryBtn
        L8_1 = L7_1
        L7_1 = L7_1.Collapsed
        L7_1(L8_1)
      end
  end
  else
    L7_1 = A0_1._wtAuxiliaryBtn
    L8_1 = L7_1
    L7_1 = L7_1.Collapsed
    L7_1(L8_1)
  end
  L7_1 = A0_1._wtDurabilityBtn
  L8_1 = L7_1
  L7_1 = L7_1.Collapsed
  L7_1(L8_1)
  L7_1 = A0_1._wtOperaBtn
  L8_1 = L7_1
  L7_1 = L7_1.Visible
  L7_1(L8_1)
  L7_1 = A0_1._wtRemoveBtn
  L8_1 = L7_1
  L7_1 = L7_1.Collapsed
  L7_1(L8_1)
  if L2_1 then
    if L5_1 then
      L7_1 = A0_1._wtOperaBtn
      L8_1 = L7_1
      L7_1 = L7_1.Collapsed
      L7_1(L8_1)
      L7_1 = A0_1._wtRemoveBtn
      L8_1 = L7_1
      L7_1 = L7_1.Visible
      L7_1(L8_1)
      L7_1 = A0_1._wtRemoveBtn
      L8_1 = L7_1
      L7_1 = L7_1.SetMainTitle
      L9_1 = _UPVALUE2_.Loc
      L9_1 = L9_1.SelectionUnEquipBtnText
      L7_1(L8_1, L9_1)
    elseif not L4_1 then
      L7_1 = A0_1._wtOperaBtn
      L8_1 = L7_1
      L7_1 = L7_1.SetMainTitle
      L9_1 = _UPVALUE2_.Loc
      L9_1 = L9_1.ComplementaryPlanBtnText
      L7_1(L8_1, L9_1)
    end
  else
    L7_1 = Module
    L7_1 = L7_1.ArmedForce
    L8_1 = L7_1
    L7_1 = L7_1.CheckWeaponItemIsFitCurrentArm
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 then
      if L5_1 then
        if L3_1 then
          L8_1 = L6_1.InSlot
          if L8_1 then
            L8_1 = _UPVALUE3_.IsSOLWeaponSlotType
            L9_1 = L6_1.InSlot
            L9_1 = L9_1.SlotType
            L8_1 = L8_1(L9_1)
            if L8_1 then
              L8_1 = L6_1.InSlot
              L8_1 = L8_1.SlotType
              L9_1 = A0_1._curProcessSlot
              L9_1 = L9_1.SlotType
              if L8_1 ~= L9_1 and L5_1 then
                L8_1 = _UPVALUE1_.CheckExpired
                L9_1 = L6_1
                L8_1 = L8_1(L9_1)
                if L8_1 then
                  L9_1 = A0_1._wtOperaBtn
                  L10_1 = L9_1
                  L9_1 = L9_1.Collapsed
                  L9_1(L10_1)
                  L9_1 = A0_1._wtRemoveBtn
                  L10_1 = L9_1
                  L9_1 = L9_1.Visible
                  L9_1(L10_1)
                  L9_1 = A0_1._wtRemoveBtn
                  L10_1 = L9_1
                  L9_1 = L9_1.SetMainTitle
                  L11_1 = _UPVALUE2_.Loc
                  L11_1 = L11_1.SelectionUnEquipBtnText
                  L9_1(L10_1, L11_1)
                else
                  L9_1 = A0_1._wtOperaBtn
                  L10_1 = L9_1
                  L9_1 = L9_1.SetMainTitle
                  L11_1 = _UPVALUE2_.Loc
                  L11_1 = L11_1.SelectionExchangeBtnText
                  L9_1(L10_1, L11_1)
                end
            end
          end
        end
        else
          L8_1 = A0_1._wtOperaBtn
          L9_1 = L8_1
          L8_1 = L8_1.SetMainTitle
          L10_1 = _UPVALUE2_.Loc
          L10_1 = L10_1.SelectionEquipBtnText
          L8_1(L9_1, L10_1)
          if L3_1 and L6_1 then
            L9_1 = L6_1
            L8_1 = L6_1.IsEquipped
            L8_1 = L8_1(L9_1)
            if not L8_1 then
              L8_1 = _UPVALUE1_.CheckExpired
              L9_1 = L6_1
              L8_1, L9_1 = L8_1(L9_1)
              if L8_1 and L9_1 then
                L10_1 = A0_1._wtOperaBtn
                L11_1 = L10_1
                L10_1 = L10_1.SetIsEnabledStyle
                L12_1 = false
                L10_1(L11_1, L12_1)
              end
            end
          end
        end
      elseif not L4_1 then
        L8_1 = A0_1._wtOperaBtn
        L9_1 = L8_1
        L8_1 = L8_1.SetMainTitle
        L10_1 = _UPVALUE2_.Loc
        L10_1 = L10_1.ComplementaryPlanBtnText
        L8_1(L9_1, L10_1)
      end
    else
      L8_1 = _UPVALUE2_.Loc
      L8_1 = L8_1.NotMatchArmBtnText
      L9_1 = A0_1._wtOperaBtn
      L10_1 = L9_1
      L9_1 = L9_1.SetMainTitle
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
  end
  if not L3_1 or L4_1 then
    L8_1 = A0_1
    L7_1 = A0_1._RefreshBtnByWeaponGoodsItem
    L7_1(L8_1)
  else
    L8_1 = A0_1
    L7_1 = A0_1._CheckCurWeaponFit
    L9_1 = false
    L7_1 = L7_1(L8_1, L9_1)
    if not L7_1 then
      L7_1 = A0_1._wtOperaBtn
      L8_1 = L7_1
      L7_1 = L7_1.SetIsEnabledStyle
      L9_1 = false
      L7_1(L8_1, L9_1)
    end
  end
end

-- Original source =?, lines 2135-2190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RefreshBtnByWeaponGoodsItem]
AssemblySelectionMain.RefreshBtnByWeaponGoodsItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = Loc
  L1_1 = L1_1.BuyConfirm
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurAssemblySelectionData
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.IsOriginalPropInfo
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L4_1 = Loc
    L1_1 = L4_1.ComplementaryPlanBtnText
    L5_1 = L2_1
    L4_1 = L2_1.GetIsGoodsData
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L5_1 = L2_1
      L4_1 = L2_1.GetGoods
      L4_1 = L4_1(L5_1)
      L6_1 = L4_1
      L5_1 = L4_1.GetUnlockInfos
      L5_1 = L5_1(L6_1)
      L7_1 = A0_1
      L6_1 = A0_1.SetUnlockTips
      L8_1 = L4_1
      L6_1(L7_1, L8_1)
      L7_1 = L4_1
      L6_1 = L4_1.GetMinPrice
      L6_1, L7_1, L8_1 = L6_1(L7_1)
      L10_1 = L4_1
      L9_1 = L4_1.GetIsUnlock
      L9_1 = L9_1(L10_1)
      if L9_1 then
        L10_1 = L4_1
        L9_1 = L4_1.GetIsSufficient
        L9_1 = L9_1(L10_1)
        if not (not L9_1 or L7_1 <= 0) then
          goto lbl_41
        end
      end
      L9_1 = A0_1._wtOperaBtn
      L10_1 = L9_1
      L9_1 = L9_1.SetIsEnabledStyle
      L11_1 = false
      L9_1(L10_1, L11_1)
    end
    ::lbl_41::
    L5_1 = L2_1
    L4_1 = L2_1.GetWeaponPresetAllCost
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    L7_1 = _UPVALUE1_.Server
    L7_1 = L7_1.InventoryServer
    L8_1 = L7_1
    L7_1 = L7_1.GetPlayerCurrencyNum
    L9_1 = L5_1
    L7_1 = L7_1(L8_1, L9_1)
    if not L6_1 then
      L8_1 = A0_1._wtOperaBtn
      L9_1 = L8_1
      L8_1 = L8_1.SetIsEnabledStyle
      L10_1 = false
      L8_1(L9_1, L10_1)
    elseif 0 < L4_1 then
      L8_1 = _UPVALUE2_.GetCurrencyNumFormatStr
      L9_1 = L4_1
      L10_1 = _UPVALUE2_.EKMThousandsType
      L10_1 = L10_1.None
      L8_1 = L8_1(L9_1, L10_1)
      L9_1 = _UPVALUE1_.ECurrencyClientType2RichIconTxtV2
      L9_1 = L9_1[L5_1]
      if L4_1 > L7_1 then
        L10_1 = _UPVALUE1_.string
        L10_1 = L10_1.format
        L11_1 = Loc
        L11_1 = L11_1.ComplementaryPlanAndBuyLimitedPriceBtnText
        L12_1 = L9_1
        L13_1 = L8_1
        L10_1 = L10_1(L11_1, L12_1, L13_1)
        L1_1 = L10_1
      else
        L10_1 = {}
        L10_1.priceIconText = L9_1
        L10_1.priceStr = L8_1
        L11_1 = _UPVALUE1_.StringUtil
        L11_1 = L11_1.Key2StrFormat
        L12_1 = Loc
        L12_1 = L12_1.ComplementaryPlanAndBuyBtnText
        L13_1 = L10_1
        L11_1 = L11_1(L12_1, L13_1)
        L1_1 = L11_1
      end
    end
    L8_1 = A0_1._wtAuxiliaryBtn
    L9_1 = L8_1
    L8_1 = L8_1.Collapsed
    L8_1(L9_1)
    L8_1 = A0_1._wtRemoveBtn
    L9_1 = L8_1
    L8_1 = L8_1.Collapsed
    L8_1(L9_1)
    L8_1 = A0_1._wtOperaBtn
    L9_1 = L8_1
    L8_1 = L8_1.SetMainTitle
    L10_1 = L1_1
    L8_1(L9_1, L10_1)
  else
    L5_1 = L2_1
    L4_1 = L2_1.GetIsGoodsData
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L5_1 = A0_1
      L4_1 = A0_1._RefreshBtnByGoodsItem
      L4_1(L5_1)
    else
      L5_1 = L2_1
      L4_1 = L2_1.GetIsBlackSiteData
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L5_1 = A0_1
        L4_1 = A0_1._RefreshBtnByBlackSite
        L4_1(L5_1)
      end
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1._CheckCurWeaponFit
  L6_1 = false
  L4_1 = L4_1(L5_1, L6_1)
  if not L4_1 then
    L4_1 = A0_1._wtOperaBtn
    L5_1 = L4_1
    L4_1 = L4_1.SetIsEnabledStyle
    L6_1 = false
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 2193-2237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnFreshEquipmentBtnState]
AssemblySelectionMain.OnFreshEquipmentBtnState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetRepresentativeItem
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = nil
  end
  L3_1 = L2_1.InSlot
  if L3_1 then
    L3_1 = L2_1.InSlot
    L4_1 = A0_1._curProcessSlot
  end
  L3_1 = L3_1 == L4_1 or L3_1
  L5_1 = L1_1
  L4_1 = L1_1.GetIsDeposData
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = L2_1.InSlot
  end
  if L4_1 then
    L5_1 = A0_1._curProcessSlot
    L6_1 = L5_1
    L5_1 = L5_1.IsEquipmentSlot
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L5_1 = A0_1._wtAuxiliaryBtn
      L6_1 = L5_1
      L5_1 = L5_1.SetMainTitle
      L7_1 = Module
      L7_1 = L7_1.ArmedForce
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.RepairBtnText
      L5_1(L6_1, L7_1)
      L6_1 = L2_1
      L5_1 = L2_1.GetFeature
      L7_1 = EFeatureType
      L7_1 = L7_1.Equipment
      L5_1 = L5_1(L6_1, L7_1)
      if L5_1 then
        L7_1 = L5_1
        L6_1 = L5_1.GetDurabilityPercent
        L6_1 = L6_1(L7_1)
        if L6_1 < 1 then
          L6_1 = A0_1._wtAuxiliaryBtn
          L7_1 = L6_1
          L6_1 = L6_1.SetIsEnabledStyle
          L8_1 = true
          L6_1(L7_1, L8_1)
      end
      else
        L6_1 = A0_1._wtAuxiliaryBtn
        L7_1 = L6_1
        L6_1 = L6_1.SetIsEnabledStyle
        L8_1 = false
        L6_1(L7_1, L8_1)
      end
      L6_1 = A0_1._wtAuxiliaryBtn
      L7_1 = L6_1
      L6_1 = L6_1.SelfHitTestInvisible
      L6_1(L7_1)
    else
      L5_1 = A0_1._wtAuxiliaryBtn
      L6_1 = L5_1
      L5_1 = L5_1.Collapsed
      L5_1(L6_1)
    end
  end
  L5_1 = A0_1._wtOperaBtn
  L6_1 = L5_1
  L5_1 = L5_1.Visible
  L5_1(L6_1)
  L5_1 = A0_1._wtRemoveBtn
  L6_1 = L5_1
  L5_1 = L5_1.Collapsed
  L5_1(L6_1)
  L5_1 = A0_1._wtDurabilityBtn
  L6_1 = L5_1
  L5_1 = L5_1.Collapsed
  L5_1(L6_1)
  if L3_1 then
    L5_1 = A0_1._wtOperaBtn
    L6_1 = L5_1
    L5_1 = L5_1.Collapsed
    L5_1(L6_1)
    L5_1 = A0_1._wtRemoveBtn
    L6_1 = L5_1
    L5_1 = L5_1.Visible
    L5_1(L6_1)
    L5_1 = A0_1._wtRemoveBtn
    L6_1 = L5_1
    L5_1 = L5_1.SetMainTitle
    L7_1 = _UPVALUE1_.Loc
    L7_1 = L7_1.SelectionUnEquipBtnText
    L5_1(L6_1, L7_1)
  else
    L5_1 = A0_1._wtOperaBtn
    L6_1 = L5_1
    L5_1 = L5_1.SetMainTitle
    L7_1 = _UPVALUE1_.Loc
    L7_1 = L7_1.SelectionEquipBtnText
    L5_1(L6_1, L7_1)
  end
  L6_1 = L1_1
  L5_1 = L1_1.GetIsGoodsData
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L6_1 = A0_1
    L5_1 = A0_1._RefreshBtnByGoodsItem
    L5_1(L6_1)
  else
    L6_1 = L1_1
    L5_1 = L1_1.GetIsBlackSiteData
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L6_1 = A0_1
      L5_1 = A0_1._RefreshBtnByBlackSite
      L5_1(L6_1)
    end
  end
  L5_1 = Module
  L5_1 = L5_1.ArmedForce
  L5_1 = L5_1.Config
  L5_1 = L5_1.evtPostAssemblySelectionRefreshEquipmentBtnState
  L6_1 = L5_1
  L5_1 = L5_1.Invoke
  L7_1 = A0_1._curProcessSlot
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 2240-2292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnFreshBtnState]
AssemblySelectionMain.OnFreshBtnState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = false
  L2_1 = L2_1(L3_1, L4_1)
  A0_1._bRefreshBtnFromAuctionRes = L2_1
  L2_1 = A0_1._bRefreshBtnFromAuctionRes
  if not L2_1 then
    L2_1 = A0_1._wtExchangeTips
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
  end
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurAssemblySelectionData
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = Module
    L3_1 = L3_1.ArmedForce
    L3_1 = L3_1.Field
    L4_1 = L3_1
    L3_1 = L3_1.GetAssemblySelectionDataListLength
    L3_1 = L3_1(L4_1)
    if L3_1 ~= 0 then
      goto lbl_44
    end
  end
  L3_1 = A0_1._wtBtnPan1
  L4_1 = L3_1
  L3_1 = L3_1.Collapsed
  L3_1(L4_1)
  L3_1 = A0_1._wtBtnPan2
  L4_1 = L3_1
  L3_1 = L3_1.Collapsed
  L3_1(L4_1)
  L3_1 = A0_1._wtItemViewStreamline
  L4_1 = L3_1
  L3_1 = L3_1.Collapsed
  L3_1(L4_1)
  L3_1 = _UPVALUE1_
  L4_1 = "AssemblySelectionMain:OnFreshBtnState curSelectedSelectionData is nil! SelectionDataListLength===>"
  L5_1 = Module
  L5_1 = L5_1.ArmedForce
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.GetAssemblySelectionDataListLength
  L5_1, L6_1, L7_1, L8_1, L9_1 = L5_1(L6_1)
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  do return end
  ::lbl_44::
  L3_1 = A0_1._curProcessSlotGroup
  L4_1 = ESlotGroup
  L4_1 = L4_1.OutFit
  if L3_1 ~= L4_1 then
    L3_1 = Module
    L3_1 = L3_1.Range
    L4_1 = L3_1
    L3_1 = L3_1.IsRangeSlot
    L5_1 = A0_1._curProcessSlotGroup
    L3_1 = L3_1(L4_1, L5_1)
    if not L3_1 then
      goto lbl_59
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1.OnFreshCustomBtnState
  L3_1(L4_1)
  do return end
  ::lbl_59::
  L3_1 = A0_1._wtBtnPan1
  L4_1 = L3_1
  L3_1 = L3_1.SelfHitTestInvisible
  L3_1(L4_1)
  L3_1 = A0_1._wtOperaBtn
  L4_1 = L3_1
  L3_1 = L3_1.SetMainTitle
  L5_1 = Module
  L5_1 = L5_1.ArmedForce
  L5_1 = L5_1.Config
  L5_1 = L5_1.Loc
  L5_1 = L5_1.SelectionEquipBtnText
  L3_1(L4_1, L5_1)
  L3_1 = A0_1._wtOperaBtn
  L4_1 = L3_1
  L3_1 = L3_1.SetIsEnabledStyle
  L5_1 = true
  L3_1(L4_1, L5_1)
  L3_1 = A0_1._wtBtnPan2
  L4_1 = L3_1
  L3_1 = L3_1.Collapsed
  L3_1(L4_1)
  L3_1 = ipairs
  L4_1 = A0_1._wtUnLockTipsList
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L9_1 = L7_1
    L8_1 = L7_1.Collapsed
    L8_1(L9_1)
  end
  L3_1 = A0_1._curProcessSlot
  L4_1 = L3_1
  L3_1 = L3_1.GetSelfSlotConfig
  L3_1 = L3_1(L4_1)
  L4_1 = L3_1
  L3_1 = L3_1.IsSOLMeleeWeaponSlot
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.OnFreshSecondaryWeaponBtnState
    L3_1(L4_1)
    return
  end
  L3_1 = _UPVALUE2_.IsSOLWeaponSlotType
  L4_1 = A0_1._curProcessSlotType
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.OnFreshMainWeaponBtnState
    L3_1(L4_1)
    return
  end
  L3_1 = A0_1._curProcessSlot
  L4_1 = L3_1
  L3_1 = L3_1.IsEquipSlot
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.OnFreshEquipmentBtnState
    L3_1(L4_1)
    return
  end
  A0_1._bRefreshBtnFromAuctionRes = false
end

-- Original source =?, lines 2294-2329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RefreshBtnByGoodsItem]
AssemblySelectionMain.RefreshBtnByGoodsItem = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = Loc
  L1_1 = L1_1.BuyConfirm
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurAssemblySelectionData
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.GetGoods
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.GetMinPrice
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.InventoryServer
  L8_1 = L7_1
  L7_1 = L7_1.GetPlayerCurrencyNum
  L9_1 = L6_1
  L7_1 = L7_1(L8_1, L9_1)
  L9_1 = L3_1
  L8_1 = L3_1.GetUnlockInfos
  L8_1 = L8_1(L9_1)
  L10_1 = A0_1
  L9_1 = A0_1.SetUnlockTips
  L11_1 = L3_1
  L9_1(L10_1, L11_1)
  L9_1 = A0_1._curProcessSlot
  L10_1 = L9_1
  L9_1 = L9_1.IsEquipmentSlot
  L9_1 = L9_1(L10_1)
  if L9_1 then
    L9_1 = _UPVALUE1_.Module
    L9_1 = L9_1.LobbySOLChallenge
    L10_1 = L9_1
    L9_1 = L9_1.CheckInSOLChallengeMode
    L9_1 = L9_1(L10_1)
    if not L9_1 then
      L9_1 = A0_1._wtDurabilityBtn
      L10_1 = L9_1
      L9_1 = L9_1.Visible
      L9_1(L10_1)
    end
  end
  L10_1 = L3_1
  L9_1 = L3_1.GetIsUnlock
  L9_1 = L9_1(L10_1)
  if L9_1 then
    L10_1 = L3_1
    L9_1 = L3_1.GetIsSufficient
    L9_1 = L9_1(L10_1)
    if not (not L9_1 or L5_1 <= 0) then
      goto lbl_51
    end
  end
  L9_1 = A0_1._wtOperaBtn
  L10_1 = L9_1
  L9_1 = L9_1.SetIsEnabledStyle
  L11_1 = false
  L9_1(L10_1, L11_1)
  goto lbl_81
  ::lbl_51::
  if 0 < L5_1 then
    L9_1 = _UPVALUE2_.GetCurrencyNumFormatStr
    L10_1 = L5_1
    L11_1 = _UPVALUE2_.EKMThousandsType
    L11_1 = L11_1.None
    L9_1 = L9_1(L10_1, L11_1)
    L10_1 = _UPVALUE1_.ECurrencyClientType2RichIconTxtV2
    L10_1 = L10_1[L6_1]
    if L5_1 > L7_1 then
      L11_1 = _UPVALUE1_.string
      L11_1 = L11_1.format
      L12_1 = Loc
      L12_1 = L12_1.BuyLimitedPriceBtnText
      L13_1 = L10_1
      L14_1 = L9_1
      L11_1 = L11_1(L12_1, L13_1, L14_1)
      L1_1 = L11_1
    else
      L11_1 = {}
      L11_1.currencyIconTxt = L10_1
      L11_1.buyPriceStr = L9_1
      L12_1 = _UPVALUE1_.StringUtil
      L12_1 = L12_1.Key2StrFormat
      L13_1 = Loc
      L13_1 = L13_1.BuyPriceBtnText
      L14_1 = L11_1
      L12_1 = L12_1(L13_1, L14_1)
      L1_1 = L12_1
    end
  end
  ::lbl_81::
  L10_1 = A0_1
  L9_1 = A0_1._RefreshBtnByExchange
  L9_1(L10_1)
  L9_1 = A0_1._wtOperaBtn
  L10_1 = L9_1
  L9_1 = L9_1.SetMainTitle
  L11_1 = L1_1
  L9_1(L10_1, L11_1)
end

-- Original source =?, lines 2331-2344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RefreshBtnByBlackSite]
AssemblySelectionMain.RefreshBtnByBlackSite = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.Visible
  L1_1(L2_1)
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.SetMainTitle
  L3_1 = Loc
  L3_1 = L3_1.GoToBlackSite
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.Collapsed
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurAssemblySelectionData
  L1_1 = L1_1(L2_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetBlackSiteProduct
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.BlackSite
  L4_1 = L3_1
  L3_1 = L3_1.CheckItemUnlockByID
  L5_1 = L2_1.id
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L3_1 = A0_1._wtOperaBtn
    L4_1 = L3_1
    L3_1 = L3_1.SetIsEnabledStyle
    L5_1 = true
    L3_1(L4_1, L5_1)
  else
    L3_1 = A0_1._wtOperaBtn
    L4_1 = L3_1
    L3_1 = L3_1.SetIsEnabledStyle
    L5_1 = false
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 2346-2361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RefreshBtnByExchange]
AssemblySelectionMain.RefreshBtnByExchange = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = A0_1._bRefreshBtnFromAuctionRes
  if not L1_1 then
    L1_1 = A0_1._wtExchangeTips
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
    L1_1 = A0_1._curProcessSlot
    L2_1 = L1_1
    L1_1 = L1_1.IsWeaponSlot
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L1_1 = Module
      L1_1 = L1_1.ArmedForce
      L1_1 = L1_1.Field
      L2_1 = L1_1
      L1_1 = L1_1.GetCurAssemblySelectionData
      L1_1 = L1_1(L2_1)
      L2_1 = {}
      L3_1 = L1_1.itemId
      L2_1.id = L3_1
      L2_1.num = 1
      L3_1 = A0_1._curProcessSlotType
      if not L3_1 then
        L3_1 = ESlotType
        L3_1 = L3_1.MainContainer
      end
      L2_1.targetSlotType = L3_1
      L3_1 = SafeCallBack
      L4_1 = A0_1._RefreshBtnByExchangeCheckExchangeChannelCallback
      L5_1 = A0_1
      L3_1 = L3_1(L4_1, L5_1)
      L4_1 = Module
      L4_1 = L4_1.Shop
      L5_1 = L4_1
      L4_1 = L4_1.CheckExchangeChannel
      L6_1 = {}
      L7_1 = L2_1
      L6_1[1] = L7_1
      L7_1 = L3_1
      L4_1(L5_1, L6_1, L7_1)
    end
  end
end

-- Original source =?, lines 2363-2387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RefreshBtnByExchangeCheckExchangeChannelCallback]
AssemblySelectionMain.RefreshBtnByExchangeCheckExchangeChannelCallback = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  if A1_1 then
    L3_1 = A0_1._wtAuxiliaryBtn
    L4_1 = L3_1
    L3_1 = L3_1.SetMainTitle
    L5_1 = Module
    L5_1 = L5_1.ArmedForce
    L5_1 = L5_1.Config
    L5_1 = L5_1.Loc
    L5_1 = L5_1.ExchangeBtnText
    L3_1(L4_1, L5_1)
    L3_1 = A0_1._wtAuxiliaryBtn
    L4_1 = L3_1
    L3_1 = L3_1.SetIsEnabledStyle
    L5_1 = true
    L3_1(L4_1, L5_1)
    L3_1 = A0_1._wtAuxiliaryBtn
    L4_1 = L3_1
    L3_1 = L3_1.SelfHitTestInvisible
    L3_1(L4_1)
    if A2_1 then
      L3_1 = A0_1._canShowExchangeTips
      if L3_1 then
        L3_1 = A0_1._wtExchangeTips
        L4_1 = L3_1
        L3_1 = L3_1.SelfHitTestInvisible
        L3_1(L4_1)
      end
    end
  else
    L3_1 = A0_1._wtAuxiliaryBtn
    L4_1 = L3_1
    L3_1 = L3_1.Collapsed
    L3_1(L4_1)
  end
end

-- Original source =?, lines 2474-2478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnSelectionChangeFinished]
AssemblySelectionMain.OnSelectionChangeFinished = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._wtOperaBtn
  L2_1 = L1_1
  L1_1 = L1_1.SelfHitTestInvisible
  L1_1(L2_1)
  L1_1 = A0_1._wtAuxiliaryBtn
  L2_1 = L1_1
  L1_1 = L1_1.SelfHitTestInvisible
  L1_1(L2_1)
  L1_1 = A0_1._wtRemoveBtn
  L2_1 = L1_1
  L1_1 = L1_1.SelfHitTestInvisible
  L1_1(L2_1)
end

-- Original source =?, lines 2480-2483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnPostUpdateDeposData]
AssemblySelectionMain.OnPostUpdateDeposData = function(A0_1)
  local L1_1
end

-- Original source =?, lines 2485-2489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnReGenerateMergeInfo]
AssemblySelectionMain.OnReGenerateMergeInfo = function(A0_1)
  local L1_1, L2_1
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurOperationType
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.ESelectionOperationType
  L2_1 = L2_1.Single
  if L1_1 == L2_1 then
    L1_1 = _UPVALUE2_.RefreshCurMergeData
    L2_1 = A0_1._curProcessSlot
    L1_1(L2_1)
  end
end

-- Original source =?, lines 2491-2493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnItemInfoUpdate]
AssemblySelectionMain.OnItemInfoUpdate = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1._OnItemDataChanged
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2495-2498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnItemMoveUpdate]
AssemblySelectionMain.OnItemMoveUpdate = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A1_1.item
  L4_1 = A0_1
  L3_1 = A0_1._OnItemDataChanged
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2500-2514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnItemDataChanged]
AssemblySelectionMain.OnItemDataChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 then
    L2_1 = Module
    L2_1 = L2_1.ArmedForce
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.GetCurAssemblySelectionData
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = Module
      L3_1 = L3_1.ArmedForce
      L3_1 = L3_1.Field
      L4_1 = L3_1
      L3_1 = L3_1.GetCurOperationType
      L3_1 = L3_1(L4_1)
      L4_1 = _UPVALUE1_.ESelectionOperationType
      L4_1 = L4_1.Single
      if L3_1 == L4_1 then
        L4_1 = L2_1
        L3_1 = L2_1.IsOwnItem
        L5_1 = A1_1
        L3_1 = L3_1(L4_1, L5_1)
        if L3_1 then
          L3_1 = A1_1.CurDurability
          L4_1 = L2_1.durability
          if L3_1 ~= L4_1 then
          end
        end
      end
      L4_1 = A0_1
      L3_1 = A0_1._OnCommonItemClicked
      L5_1 = L2_1
      L3_1(L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 2516-2522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnHeroUsed]
AssemblySelectionMain.OnHeroUsed = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.InitBySlotClicked
  L3_1 = A0_1._curProcessSlotType
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.ArmedForce
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetCurOperaAssemblySelectionDataIdx
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.DoSelectCommonItem
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 2524-2537.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnCSAuctionGetSaleListBatchRes]
AssemblySelectionMain.OnCSAuctionGetSaleListBatchRes = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L3_1 = A0_1
  L2_1 = A0_1.IsInHideBeginState
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsInHideState
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.IsInShowBeginState
      L2_1 = L2_1(L3_1)
      if not L2_1 then
        goto lbl_14
      end
    end
  end
  do return end
  ::lbl_14::
  L3_1 = A0_1
  L2_1 = A0_1.OnFreshBtnState
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = IsHD
  L2_1 = L2_1()
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1._InitShortcuts
    L2_1(L3_1)
  end
end

-- Original source =?, lines 2539-2541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnInventoryFetchFinished]
AssemblySelectionMain.OnInventoryFetchFinished = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Module
  L1_1 = L1_1.CommonBar
  L2_1 = L1_1
  L1_1 = L1_1.CheckTopTabGroup
  L3_1 = 1
  L4_1 = true
  L5_1 = 2
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2543-2547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnGameFronted]
AssemblySelectionMain.OnGameFronted = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "AssemblySelectionMain:OnGameFronted 应用被激活（回到前台）"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.LobbySOLChallenge
  L2_1 = L1_1
  L1_1 = L1_1.CheckInSOLChallengeMode
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.ESlotGroup
    L1_1 = L1_1.SOLChallenge
    if L1_1 then
      goto lbl_16
    end
  end
  L1_1 = _UPVALUE1_.ESlotGroup
  L1_1 = L1_1.Player
  ::lbl_16::
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.Gunsmith
  L3_1 = L2_1
  L2_1 = L2_1.TryParseShareCodeByClipboard
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2553-2555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnGetPresetCount]
AssemblySelectionMain.OnGetPresetCount = function(A0_1)
  local L1_1
  L1_1 = A0_1._weaponPresetDataList
  L1_1 = #L1_1
  if not L1_1 then
    L1_1 = 0
  end
  return L1_1
end

-- Original source =?, lines 2556-2569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnPresetProcessTabItemWidget]
AssemblySelectionMain.OnPresetProcessTabItemWidget = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = A1_1 + 1
  L4_1 = A0_1._weaponPresetDataList
  L4_1 = L4_1[L3_1]
  if not L4_1 then
    return
  end
  L6_1 = A2_1
  L5_1 = A2_1.InitData
  L7_1 = L3_1
  L8_1 = L4_1
  L9_1 = A0_1._onPresetCheckedTabIndexChangedCB
  L10_1 = true
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  L5_1 = A0_1._weaponPresetIndex
  if L3_1 == L5_1 then
    L6_1 = A2_1
    L5_1 = A2_1.SetSelected
    L7_1 = true
    L5_1(L6_1, L7_1)
  else
    L6_1 = A2_1
    L5_1 = A2_1.SetSelected
    L7_1 = false
    L5_1(L6_1, L7_1)
  end
end

-- Original source =?, lines 2571-2578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnCheckedBoxStateChangedNative]
AssemblySelectionMain.OnCheckedBoxStateChangedNative = function(A0_1, A1_1)
  local L2_1, L3_1
  if A1_1 then
    L2_1 = A0_1._wtImportSchemeCanvas
    L3_1 = L2_1
    L2_1 = L2_1.Collapsed
    L2_1(L3_1)
  else
    L2_1 = A0_1._wtImportSchemeCanvas
    L3_1 = L2_1
    L2_1 = L2_1.SelfHitTestInvisible
    L2_1(L3_1)
  end
  L2_1 = LogAnalysisTool
  L2_1 = L2_1.SignButtonClicked
  L3_1 = _UPVALUE1_.Enum
  L3_1 = L3_1.SOLSelectionPreset
  L2_1(L3_1)
end

-- Original source =?, lines 2580-2622.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:OnPresetCheckedTabIndexChanged]
AssemblySelectionMain.OnPresetCheckedTabIndexChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A1_1 ~= 1 then
    L2_1 = nil
    L3_1 = A0_1._weaponPresetDataList
    L3_1 = L3_1[A1_1]
    if L3_1 then
      L4_1 = L3_1.bOriginal
      if L4_1 then
        L4_1 = Module
        L4_1 = L4_1.ArmedForce
        L4_1 = L4_1.Field
        L5_1 = L4_1
        L4_1 = L4_1.GetCurAssemblySelectionData
        L4_1 = L4_1(L5_1)
        L6_1 = L4_1
        L5_1 = L4_1.GetRepresentativeItem
        L5_1 = L5_1(L6_1)
        if L5_1 then
          L7_1 = L5_1
          L6_1 = L5_1.GetRawPropInfo
          L6_1 = L6_1(L7_1)
          L2_1 = L6_1
        end
      else
        L2_1 = L3_1.propInfo
      end
    end
    if L2_1 and L3_1 then
      L5_1 = A0_1
      L4_1 = A0_1._CheckPropInfoFitIntoSlot
      L6_1 = L2_1
      L7_1 = L3_1.bOriginal
      L4_1 = L4_1(L5_1, L6_1, L7_1)
      if not L4_1 then
        return
      end
    end
  end
  L2_1 = A0_1._weaponPresetIndex
  if L2_1 ~= A1_1 then
    L2_1 = A0_1._wtPresetDownBoxInsId
    if L2_1 then
      L2_1 = Facade
      L2_1 = L2_1.UIManager
      L3_1 = L2_1
      L2_1 = L2_1.GetSubUI
      L4_1 = A0_1
      L5_1 = UIName2ID
      L5_1 = L5_1.CommonItemViewDropDownBox
      L6_1 = A0_1._wtPresetDownBoxInsId
      L2_1, L3_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
      L4_1 = getfromweak
      L5_1 = L2_1
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L5_1 = L4_1.ScrollGridBox
        L6_1 = L5_1
        L5_1 = L5_1.GetItemByIndex
        L7_1 = A0_1._weaponPresetIndex
        L7_1 = L7_1 - 1
        L5_1 = L5_1(L6_1, L7_1)
        if L5_1 then
          L7_1 = L5_1
          L6_1 = L5_1.SetSelected
          L8_1 = false
          L6_1(L7_1, L8_1)
        end
        A0_1._weaponPresetIndex = A1_1
        L6_1 = L4_1.ScrollGridBox
        L7_1 = L6_1
        L6_1 = L6_1.GetItemByIndex
        L8_1 = A0_1._weaponPresetIndex
        L8_1 = L8_1 - 1
        L6_1 = L6_1(L7_1, L8_1)
        if L6_1 then
          L8_1 = L6_1
          L7_1 = L6_1.SetSelected
          L9_1 = true
          L7_1(L8_1, L9_1)
        end
        L7_1 = Module
        L7_1 = L7_1.ArmedForce
        L7_1 = L7_1.Field
        L8_1 = L7_1
        L7_1 = L7_1.GetCurAssemblySelectionData
        L7_1 = L7_1(L8_1)
        if L7_1 then
          L9_1 = A0_1
          L8_1 = A0_1._OnCommonItemClicked
          L10_1 = L7_1
          L8_1(L9_1, L10_1)
        end
      end
    end
  end
end

-- Original source =?, lines 2624-2636.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnHandleMouseButtonUpEvent]
AssemblySelectionMain.OnHandleMouseButtonUpEvent = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  if A0_1 then
    L3_1 = A0_1
    L2_1 = A0_1.IsRelease
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L2_1 = A0_1._wtPresetDownBoxInsId
      if L2_1 then
        L3_1 = A1_1
        L2_1 = A1_1.GetScreenSpacePosition
        L2_1 = L2_1(L3_1)
        L3_1 = Facade
        L3_1 = L3_1.UIManager
        L4_1 = L3_1
        L3_1 = L3_1.GetSubUI
        L5_1 = A0_1
        L6_1 = UIName2ID
        L6_1 = L6_1.CommonItemViewDropDownBox
        L7_1 = A0_1._wtPresetDownBoxInsId
        L3_1, L4_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
        L5_1 = getfromweak
        L6_1 = L3_1
        L5_1 = L5_1(L6_1)
        if L5_1 then
          L6_1 = UIUtil
          L6_1 = L6_1.CheckAbsolutePointInsideWidget
          L7_1 = L5_1
          L8_1 = L2_1
          L6_1 = L6_1(L7_1, L8_1)
          if not L6_1 then
            L8_1 = L5_1
            L7_1 = L5_1.BP_SwitchCheckButtonState
            L9_1 = ECheckButtonState
            L9_1 = L9_1.Unchecked
            L7_1(L8_1, L9_1)
          end
        end
      end
    end
  end
end

-- Original source =?, lines 2638-2663.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ShowComparePriceTips]
AssemblySelectionMain.ShowComparePriceTips = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1
  L1_1 = A0_1.IsInHideBeginState
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.IsInHideState
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.IsInShowBeginState
      L1_1 = L1_1(L2_1)
      if not L1_1 then
        goto lbl_14
      end
    end
  end
  do return end
  ::lbl_14::
  L1_1 = {}
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurAssemblySelectionData
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_._GetTag
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L4_1 = Module
  L4_1 = L4_1.ArmedForce
  L4_1 = L4_1.Config
  L4_1 = L4_1.SelectionDataTag
  L4_1 = L4_1.Goods
  if L3_1 == L4_1 then
    L4_1 = table
    L4_1 = L4_1.insert
    L5_1 = L1_1
    L6_1 = {}
    L7_1 = Module
    L7_1 = L7_1.ArmedForce
    L7_1 = L7_1.Config
    L7_1 = L7_1.Loc
    L7_1 = L7_1.PriceSourceTips
    L6_1.textContent = L7_1
    L6_1.styleRowId = "C001"
    L4_1(L5_1, L6_1)
  else
    L4_1 = Module
    L4_1 = L4_1.ArmedForce
    L4_1 = L4_1.Config
    L4_1 = L4_1.SelectionDataTag
    L4_1 = L4_1.LimitGroup
    if L3_1 == L4_1 then
      L4_1 = table
      L4_1 = L4_1.insert
      L5_1 = L1_1
      L6_1 = {}
      L7_1 = Module
      L7_1 = L7_1.ArmedForce
      L7_1 = L7_1.Config
      L7_1 = L7_1.Loc
      L7_1 = L7_1.PurchaseLimitTips
      L6_1.textContent = L7_1
      L6_1.styleRowId = "C001"
      L4_1(L5_1, L6_1)
    end
  end
  L4_1 = Module
  L4_1 = L4_1.CommonTips
  L5_1 = L4_1
  L4_1 = L4_1.ShowCommonMessagesWithAnchor
  L6_1 = L1_1
  L7_1 = A0_1._wtDFTipsAnchor
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  A0_1._tipHandle = L4_1
  L4_1 = IsHD
  L4_1 = L4_1()
  if L4_1 then
    A0_1._BPriceTipsIsOpen = true
  end
end

-- Original source =?, lines 2665-2678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_CloseComparePriceTips]
AssemblySelectionMain.CloseComparePriceTips = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.IsInHideBeginState
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.IsInHideState
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.IsInShowBeginState
      L1_1 = L1_1(L2_1)
      if not L1_1 then
        goto lbl_14
      end
    end
  end
  do return end
  ::lbl_14::
  L1_1 = A0_1._tipHandle
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.RemoveCommonMessageWithAnchor
    L3_1 = A0_1._tipHandle
    L4_1 = A0_1._wtDFTipsAnchor
    L1_1(L2_1, L3_1, L4_1)
    A0_1._tipHandle = nil
    L1_1 = IsHD
    L1_1 = L1_1()
    if L1_1 then
      A0_1._BPriceTipsIsOpen = false
    end
  end
end

-- Original source =?, lines 2680-2702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ShowDurabilityTips]
AssemblySelectionMain.ShowDurabilityTips = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = A0_1
  L1_1 = A0_1.IsInHideBeginState
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.IsInHideState
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.IsInShowBeginState
      L1_1 = L1_1(L2_1)
      if not L1_1 then
        goto lbl_14
      end
    end
  end
  do return end
  ::lbl_14::
  L1_1 = {}
  L2_1 = Module
  L2_1 = L2_1.ArmedForce
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetCurAssemblySelectionData
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_._GetTag
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L4_1 = Module
  L4_1 = L4_1.ArmedForce
  L4_1 = L4_1.Config
  L4_1 = L4_1.SelectionDataTag
  L4_1 = L4_1.Goods
  if L3_1 == L4_1 then
    L5_1 = L2_1
    L4_1 = L2_1.GetGoods
    L4_1 = L4_1(L5_1)
    L5_1 = Module
    L5_1 = L5_1.ArmedForce
    L5_1 = L5_1.Config
    L5_1 = L5_1.Loc
    L5_1 = L5_1.ArmorGrade
    L6_1 = Server
    L6_1 = L6_1.ArmedForceServer
    L7_1 = L6_1
    L6_1 = L6_1.GetArmorPref
    L9_1 = L4_1
    L8_1 = L4_1.GetItemId
    L8_1, L9_1, L10_1, L11_1, L12_1 = L8_1(L9_1)
    L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
    if not L6_1 then
      L6_1 = 1
    end
    L5_1 = L5_1[L6_1]
    L6_1 = table
    L6_1 = L6_1.insert
    L7_1 = L1_1
    L8_1 = {}
    L9_1 = string
    L9_1 = L9_1.format
    L10_1 = Module
    L10_1 = L10_1.ArmedForce
    L10_1 = L10_1.Config
    L10_1 = L10_1.Loc
    L10_1 = L10_1.DurabilitySourceTips
    L11_1 = L5_1
    L12_1 = L5_1
    L9_1 = L9_1(L10_1, L11_1, L12_1)
    L8_1.textContent = L9_1
    L8_1.styleRowId = "C001"
    L6_1(L7_1, L8_1)
  end
  L4_1 = Module
  L4_1 = L4_1.CommonTips
  L5_1 = L4_1
  L4_1 = L4_1.ShowCommonMessagesWithAnchor
  L6_1 = L1_1
  L7_1 = A0_1._wtDFTipsAnchor1
  L4_1 = L4_1(L5_1, L6_1, L7_1)
  A0_1._tipHandle1 = L4_1
  L4_1 = IsHD
  L4_1 = L4_1()
  if L4_1 then
    A0_1._BDurabilityTipsIsOpen = true
  end
end

-- Original source =?, lines 2704-2717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_CloseDurabilityTips]
AssemblySelectionMain.CloseDurabilityTips = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L2_1 = A0_1
  L1_1 = A0_1.IsInHideBeginState
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.IsInHideState
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.IsInShowBeginState
      L1_1 = L1_1(L2_1)
      if not L1_1 then
        goto lbl_14
      end
    end
  end
  do return end
  ::lbl_14::
  L1_1 = A0_1._tipHandle1
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.RemoveCommonMessageWithAnchor
    L3_1 = A0_1._tipHandle1
    L4_1 = A0_1._wtDFTipsAnchor1
    L1_1(L2_1, L3_1, L4_1)
    A0_1._tipHandle1 = nil
    L1_1 = IsHD
    L1_1 = L1_1()
    if L1_1 then
      A0_1._BDurabilityTipsIsOpen = false
    end
  end
end

-- Original source =?, lines 2719-2739.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_CheckAndFetchAdapterList]
AssemblySelectionMain.CheckAndFetchAdapterList = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  if A1_1 then
    L2_1 = Module
    L2_1 = L2_1.LobbySOLChallenge
    L3_1 = L2_1
    L2_1 = L2_1.CheckInSOLChallengeMode
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_1 = A0_1._weaponPresetIndex
  if 1 < L2_1 then
    L3_1 = A0_1._bFetchAdapterCD
    L3_1 = L3_1[L2_1]
    if not L3_1 then
      L3_1 = A0_1._bFetchAdapterCD
      L3_1[L2_1] = true
      L3_1 = A0_1._fetchAdapterTimerHandles
      L3_1 = L3_1[L2_1]
      if L3_1 then
        L3_1 = Timer
        L3_1 = L3_1.CancelDelay
        L4_1 = A0_1._fetchAdapterTimerHandles
        L4_1 = L4_1[L2_1]
        L3_1(L4_1)
      end
      L3_1 = _UPVALUE1_.DoBatchFetchAdapterList
      L4_1 = A1_1
      L3_1(L4_1)
      L3_1 = A0_1._fetchAdapterTimerHandles
      L4_1 = Timer
      L4_1 = L4_1.DelayCall
      L5_1 = 3
      
      function L6_1()
        local L0_2, L1_2
        L0_2 = A0_1._bFetchAdapterCD
        L1_2 = _UPVALUE1_
        L0_2[L1_2] = nil
        L0_2 = A0_1._fetchAdapterTimerHandles
        L1_2 = _UPVALUE1_
        L0_2[L1_2] = nil
      end
      
      L7_1 = A0_1
      L4_1 = L4_1(L5_1, L6_1, L7_1)
      L3_1[L2_1] = L4_1
    else
      L3_1 = _UPVALUE2_
      L4_1 = "AssemblySelectionMain:_CheckAndFetchAdapterList is CDing"
      L5_1 = A1_1.name
      L6_1 = L2_1
      L3_1(L4_1, L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 2741-2747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:ResetFetchAdapterTimers]
AssemblySelectionMain.ResetFetchAdapterTimers = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = pairs
  L2_1 = A0_1._fetchAdapterTimerHandles
  L1_1, L2_1, L3_1 = L1_1(L2_1)
  for L4_1, L5_1 in L1_1, L2_1, L3_1 do
    L6_1 = Timer
    L6_1 = L6_1.CancelDelay
    L7_1 = L5_1
    L6_1(L7_1)
  end
  L1_1 = {}
  A0_1._fetchAdapterTimerHandles = L1_1
  L1_1 = {}
  A0_1._bFetchAdapterCD = L1_1
end

-- Original source =?, lines 2750-2818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_EnableNavigation]
AssemblySelectionMain.EnableNavigation = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1._wtNavGroup
  if not L1_1 then
    L1_1 = _UPVALUE1_.RegisterNavigationGroup
    L2_1 = A0_1._wtWaterFallList
    L3_1 = A0_1
    L4_1 = "Hittest"
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    A0_1._wtNavGroup = L1_1
    L1_1 = A0_1._wtNavGroup
    if L1_1 then
      L1_1 = A0_1._wtNavGroup
      L2_1 = L1_1
      L1_1 = L1_1.SetSimulatedClickIsIgnored
      L3_1 = true
      L1_1(L2_1, L3_1)
      L1_1 = A0_1._wtNavGroup
      L2_1 = L1_1
      L1_1 = L1_1.AddNavWidgetToArray
      L3_1 = A0_1._wtWaterFallList
      L1_1(L2_1, L3_1)
      L1_1 = A0_1._wtNavGroup
      L2_1 = L1_1
      L1_1 = L1_1.SetScrollRecipient
      L3_1 = A0_1._wtWaterFallList
      L1_1(L2_1, L3_1)
      L1_1 = A0_1._wtNavGroup
      L2_1 = L1_1
      L1_1 = L1_1.SetWidgetFocusedAction
      L3_1 = _UPVALUE2_.Click
      L1_1(L2_1, L3_1)
      L1_1 = _UPVALUE1_.BindCustomFocusProxy
      L2_1 = A0_1._wtNavGroup
      L3_1 = A0_1._WaterfallFocusProxyMaker
      L4_1 = A0_1._WaterfallFocusProxyResolver
      L5_1 = A0_1
      L1_1(L2_1, L3_1, L4_1, L5_1)
      L1_1 = _UPVALUE1_.BindCustomBoundaryNavRule
      L2_1 = A0_1._wtNavGroup
      L3_1 = A0_1._CustomBoundaryRule
      L4_1 = A0_1
      L1_1(L2_1, L3_1, L4_1)
      L1_1 = A0_1._wtNavGroup
      L2_1 = L1_1
      L1_1 = L1_1.GetOwnerNavStrategy
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L3_1 = L1_1
        L2_1 = L1_1.SetDifferentParentTransStrategy
        L4_1 = _UPVALUE3_.LastFocusedOrHittestOrDistance
        L2_1(L3_1, L4_1)
      end
    end
    L1_1 = A0_1._wtItemViewStreamline
    L2_1 = L1_1
    L1_1 = L1_1.Wnd
    L3_1 = "_wRealContentSlot"
    L4_1 = UIWidgetBase
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L2_1 = A0_1._wtNavGroup_RealContentSlot
    if not L2_1 then
      L2_1 = _UPVALUE1_.RegisterNavigationGroup
      L3_1 = L1_1
      L4_1 = A0_1
      L5_1 = "Hittest"
      L2_1 = L2_1(L3_1, L4_1, L5_1)
      A0_1._wtNavGroup_RealContentSlot = L2_1
      L2_1 = A0_1._wtNavGroup_RealContentSlot
      if L2_1 then
        L2_1 = A0_1._wtNavGroup_RealContentSlot
        L3_1 = L2_1
        L2_1 = L2_1.AddNavWidgetToArray
        L4_1 = L1_1
        L2_1(L3_1, L4_1)
        L2_1 = A0_1._wtNavGroup_RealContentSlot
        L3_1 = L2_1
        L2_1 = L2_1.SetScrollRecipient
        L4_1 = A0_1._wtItemViewStreamline_ScrollBox
        L2_1(L3_1, L4_1)
        L2_1 = A0_1._wtNavGroup_RealContentSlot
        L3_1 = L2_1
        L2_1 = L2_1.GetOwnerNavStrategy
        L2_1 = L2_1(L3_1)
        if L2_1 then
          L4_1 = L2_1
          L3_1 = L2_1.SetDifferentParentTransStrategy
          L5_1 = _UPVALUE3_.LastFocusedOrHittestOrDistance
          L3_1(L4_1, L5_1)
        end
      end
    end
    L2_1 = _UPVALUE1_.EnableDynamicNavConfig
    L3_1 = _UPVALUE1_.EUINavDynamicType
    L3_1 = L3_1.NoA_Direction
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 2820-2836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_DisableNavigation]
AssemblySelectionMain.DisableNavigation = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1._wtNavGroup
  if L1_1 then
    L1_1 = _UPVALUE1_.RemoveNavigationGroup
    L2_1 = A0_1
    L1_1(L2_1)
    A0_1._wtNavGroup = nil
    A0_1._wtNavGroup_RealContentSlot = nil
  end
  L1_1 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
  L2_1 = A0_1._wtItemViewStreamline
  L1_1(L2_1)
end

-- Original source =?, lines 2838-2843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_WaterfallFocusProxyMaker]
AssemblySelectionMain.WaterfallFocusProxyMaker = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = GetParentWidgetByClassName
  L3_1 = A1_1
  L4_1 = "WBP_SelectionAssemblyDeposCell_V1_C"
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = A0_1._wtWaterFallList
  L4_1 = L3_1
  L3_1 = L3_1.GetIndexByItem
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = {}
  L5_1 = L3_1
  L4_1[1] = L5_1
  return L4_1
end

-- Original source =?, lines 2845-2855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_WaterfallFocusProxyResolver]
AssemblySelectionMain.WaterfallFocusProxyResolver = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A1_1[1]
  L3_1 = A0_1._wtWaterFallList
  L4_1 = L3_1
  L3_1 = L3_1.ScrollToIndexToScreen
  L5_1 = L2_1
  L6_1 = 0.5
  L7_1 = 0.5
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = A0_1._wtWaterFallList
  L4_1 = L3_1
  L3_1 = L3_1.GetItemByIndex
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    return L3_1
  end
  L4_1 = nil
  return L4_1
end

-- Original source =?, lines 2857-2870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_CustomBoundaryRule]
AssemblySelectionMain.CustomBoundaryRule = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = EUINavigation
  L2_1 = L2_1.Down
  if A1_1 == L2_1 then
    L2_1 = A0_1._wtWaterFallList
    L3_1 = L2_1
    L2_1 = L2_1.ScrollToIndex
    L4_1 = 1
    L2_1(L3_1, L4_1)
    L2_1 = A0_1._wtWaterFallList
    L3_1 = L2_1
    L2_1 = L2_1.GetItemByIndex
    L4_1 = 1
    L2_1 = L2_1(L3_1, L4_1)
    return L2_1
  else
    L2_1 = EUINavigation
    L2_1 = L2_1.Up
    if A1_1 == L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1._OnGetItemCount
      L2_1 = L2_1(L3_1)
      L3_1 = A0_1._wtWaterFallList
      L4_1 = L3_1
      L3_1 = L3_1.ScrollToIndex
      L5_1 = L2_1
      L3_1(L4_1, L5_1)
      L3_1 = A0_1._wtWaterFallList
      L4_1 = L3_1
      L3_1 = L3_1.GetItemByIndex
      L5_1 = L2_1
      L3_1 = L3_1(L4_1, L5_1)
      return L3_1
    else
      L2_1 = nil
      return L2_1
    end
  end
end

-- Original source =?, lines 2873-2877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ShortcutEventOnProcessBtnClicked]
AssemblySelectionMain.ShortcutEventOnProcessBtnClicked = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1._wtOperaBtn
    if L1_1 then
      L1_1 = A0_1._wtOperaBtn
      L2_1 = L1_1
      L1_1 = L1_1.IsVisible
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = A0_1._wtOperaBtn
        L2_1 = L1_1
        L1_1 = L1_1.ButtonClick
        L1_1(L2_1)
      end
    end
  end
end

-- Original source =?, lines 2880-2884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ShortcutEventOnImportSchemeBtnClicked]
AssemblySelectionMain.ShortcutEventOnImportSchemeBtnClicked = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1._wtImportSchemeBtn
    if L1_1 then
      L1_1 = A0_1._wtImportSchemeBtn
      L2_1 = L1_1
      L1_1 = L1_1.IsVisible
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = A0_1._wtImportSchemeBtn
        L2_1 = L1_1
        L1_1 = L1_1.ButtonClick
        L1_1(L2_1)
      end
    end
  end
end

-- Original source =?, lines 2886-2890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ShortcutEventOnRemoveBtnClicked]
AssemblySelectionMain.ShortcutEventOnRemoveBtnClicked = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1._wtRemoveBtn
    if L1_1 then
      L1_1 = A0_1._wtRemoveBtn
      L2_1 = L1_1
      L1_1 = L1_1.IsVisible
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = A0_1._wtRemoveBtn
        L2_1 = L1_1
        L1_1 = L1_1.ButtonClick
        L1_1(L2_1)
      end
    end
  end
end

-- Original source =?, lines 2892-2896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ShortcutEventOnAssemblyBtnClicked]
AssemblySelectionMain.ShortcutEventOnAssemblyBtnClicked = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1._wtAuxiliaryBtn
    if L1_1 then
      L1_1 = A0_1._wtAuxiliaryBtn
      L2_1 = L1_1
      L1_1 = L1_1.IsVisible
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = A0_1._wtAuxiliaryBtn
        L2_1 = L1_1
        L1_1 = L1_1.ButtonClick
        L1_1(L2_1)
      end
    end
  end
end

-- Original source =?, lines 2898-2902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ShortcutEventOnDurabilityClicked]
AssemblySelectionMain.ShortcutEventOnDurabilityClicked = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1._wtDurabilityBtn
    if L1_1 then
      L1_1 = A0_1._wtDurabilityBtn
      L2_1 = L1_1
      L1_1 = L1_1.IsVisible
      L1_1 = L1_1(L2_1)
      if L1_1 then
        L1_1 = A0_1._wtDurabilityBtn
        L2_1 = L1_1
        L1_1 = L1_1.ButtonClick
        L1_1(L2_1)
      end
    end
  end
end

-- Original source =?, lines 2905-3002.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_InitShortcuts]
AssemblySelectionMain.InitShortcuts = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L2_1 = A0_1
  L1_1 = A0_1.RemoveInputActionBinding
  L3_1 = A0_1._hEquipOrRemove
  L1_1(L2_1, L3_1)
  A0_1._hEquipOrRemove = nil
  L1_1 = A0_1._hEquipOrRemove
  if not L1_1 then
    L1_1 = A0_1._wtRemoveBtn
    L2_1 = L1_1
    L1_1 = L1_1.IsVisible
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddInputActionBinding
      L3_1 = "Assembly_Equip_Gamepad"
      L4_1 = EInputEvent
      L4_1 = L4_1.IE_Pressed
      L5_1 = A0_1._ShortcutEventOnRemoveBtnClicked
      L6_1 = A0_1
      L7_1 = EDisplayInputActionPriority
      L7_1 = L7_1.UI_Stack
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
      A0_1._hEquipOrRemove = L1_1
      L1_1 = A0_1._wtRemoveBtn
      L2_1 = L1_1
      L1_1 = L1_1.SetDisplayInputAction
      L3_1 = "Assembly_Equip_Gamepad"
      L4_1 = true
      L5_1 = nil
      L6_1 = true
      L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    end
  end
  L1_1 = A0_1._hEquipOrRemove
  if not L1_1 then
    L1_1 = A0_1._wtOperaBtn
    L2_1 = L1_1
    L1_1 = L1_1.IsVisible
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddInputActionBinding
      L3_1 = "Assembly_Equip_Gamepad"
      L4_1 = EInputEvent
      L4_1 = L4_1.IE_Pressed
      L5_1 = A0_1._ShortcutEventOnProcessBtnClicked
      L6_1 = A0_1
      L7_1 = EDisplayInputActionPriority
      L7_1 = L7_1.UI_Stack
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
      A0_1._hEquipOrRemove = L1_1
      L1_1 = A0_1._wtOperaBtn
      L2_1 = L1_1
      L1_1 = L1_1.SetDisplayInputAction
      L3_1 = "Assembly_Equip_Gamepad"
      L4_1 = true
      L5_1 = nil
      L6_1 = true
      L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1.RemoveInputActionBinding
  L3_1 = A0_1._hModification
  L1_1(L2_1, L3_1)
  A0_1._hModification = nil
  L1_1 = A0_1._hModification
  if not L1_1 then
    L1_1 = A0_1._wtAuxiliaryBtn
    L2_1 = L1_1
    L1_1 = L1_1.IsVisible
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddInputActionBinding
      L3_1 = "Assembly_Modification_Gamepad"
      L4_1 = EInputEvent
      L4_1 = L4_1.IE_Pressed
      L5_1 = A0_1._ShortcutEventOnAssemblyBtnClicked
      L6_1 = A0_1
      L7_1 = EDisplayInputActionPriority
      L7_1 = L7_1.UI_Stack
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
      A0_1._hModification = L1_1
      L1_1 = A0_1._wtAuxiliaryBtn
      L2_1 = L1_1
      L1_1 = L1_1.SetDisplayInputAction
      L3_1 = "Assembly_Modification_Gamepad"
      L4_1 = true
      L5_1 = nil
      L6_1 = true
      L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    end
  end
  L1_1 = A0_1._WeaponRotation_X
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.AddAxisInputActionBinding
    L3_1 = "Common_Right_X"
    L4_1 = A0_1._HandleCameraRotation_X
    L5_1 = A0_1
    L6_1 = EDisplayInputActionPriority
    L6_1 = L6_1.UI_Stack
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
    A0_1._WeaponRotation_X = L1_1
  end
  L1_1 = A0_1._wtDurabilityBtn
  L2_1 = L1_1
  L1_1 = L1_1.IsVisible
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = A0_1._hDurability
    if not L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddInputActionBinding
      L3_1 = "Assembly_Purchase_Diff_Durability_Gamepad"
      L4_1 = EInputEvent
      L4_1 = L4_1.IE_Pressed
      L5_1 = A0_1._ShortcutEventOnDurabilityClicked
      L6_1 = A0_1
      L7_1 = EDisplayInputActionPriority
      L7_1 = L7_1.UI_Stack
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
      A0_1._hDurability = L1_1
    end
    L1_1 = A0_1._wtInputKey
    if L1_1 then
      L1_1 = A0_1._wtInputKey
      L2_1 = L1_1
      L1_1 = L1_1.SelfHitTestInvisible
      L1_1(L2_1)
    end
  else
    L1_1 = A0_1._hDurability
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.RemoveInputActionBinding
      L3_1 = A0_1._hDurability
      L1_1(L2_1, L3_1)
      A0_1._hDurability = nil
    end
    L1_1 = A0_1._wtInputKey
    if L1_1 then
      L1_1 = A0_1._wtInputKey
      L2_1 = L1_1
      L1_1 = L1_1.Collapsed
      L1_1(L2_1)
    end
  end
  L1_1 = A0_1._BPriceTipsIsOpen
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._ToggleComparePriceTips
    L1_1(L2_1)
  end
  L1_1 = A0_1._BDurabilityTipsIsOpen
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._ToggleDurabilityTips
    L1_1(L2_1)
  end
  L1_1 = {}
  L2_1 = _UPVALUE1_.IsSOLWeaponSlotType
  L3_1 = A0_1._curProcessSlotType
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = A0_1._wtUnLockTipsList
    L2_1 = #L2_1
    if 2 <= L2_1 then
      L2_1 = A0_1._wtUnLockTipsList
      L2_1 = L2_1[2]
      L3_1 = L2_1
      L2_1 = L2_1.IsVisible
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = table
        L2_1 = L2_1.insert
        L3_1 = L1_1
        L4_1 = {}
        L4_1.actionName = "OpenPriceTips_Gamepad"
        L5_1 = A0_1._ToggleTipsGroup
        L4_1.func = L5_1
        L4_1.caller = A0_1
        L4_1.bUIOnly = false
        L4_1.bHideIcon = false
        L2_1(L3_1, L4_1)
      end
    end
  end
  L2_1 = A0_1._curProcessSlot
  if L2_1 then
    L2_1 = A0_1._curProcessSlot
    L3_1 = L2_1
    L2_1 = L2_1.GetSelfSlotConfig
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1
    L2_1 = L2_1.IsSOLMeleeWeaponSlot
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L2_1 = Module
      L2_1 = L2_1.ArmedForce
      L2_1 = L2_1.Field
      L3_1 = L2_1
      L2_1 = L2_1.GetCurAssemblySelectionData
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L3_1 = L2_1.isRandom
        if not L3_1 then
          L4_1 = L2_1
          L3_1 = L2_1.GetRepresentativeItem
          L3_1 = L3_1(L4_1)
          if L3_1 then
            L4_1 = L3_1.id
            if L4_1 ~= 18100000002 then
              L4_1 = _UPVALUE2_.GetSkinIDFromPropinfo
              L6_1 = L3_1
              L5_1 = L3_1.GetRawPropInfo
              L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1)
              L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
              if L4_1 and L4_1 ~= 0 then
                L5_1 = _UPVALUE3_.CheckIsMeleeRandomPoolEnabled
                L5_1 = L5_1()
                if L5_1 then
                  L5_1 = _UPVALUE3_.CheckIsMeleeSkinInRandomPool
                  L6_1 = L4_1
                  L5_1 = L5_1(L6_1)
                  if L5_1 then
                    L5_1 = table
                    L5_1 = L5_1.insert
                    L6_1 = L1_1
                    L7_1 = {}
                    L7_1.actionName = "GunSkin_RemoveFromRandomPool"
                    L8_1 = A0_1._RemoveFromRandomSkinPool
                    L7_1.func = L8_1
                    L7_1.caller = A0_1
                    L7_1.bUIOnly = false
                    L7_1.bHideIcon = false
                    L5_1(L6_1, L7_1)
                  else
                    L5_1 = table
                    L5_1 = L5_1.insert
                    L6_1 = L1_1
                    L7_1 = {}
                    L7_1.actionName = "GunSkin_AddToRandomPool"
                    L8_1 = A0_1._AddToRandomSkinPool
                    L7_1.func = L8_1
                    L7_1.caller = A0_1
                    L7_1.bUIOnly = false
                    L7_1.bHideIcon = false
                    L5_1(L6_1, L7_1)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L2_1 = A0_1._hImportScheme
  if not L2_1 then
    L2_1 = A0_1._wtImportSchemeCanvas
    L3_1 = L2_1
    L2_1 = L2_1.IsVisible
    L2_1 = L2_1(L3_1)
    if L2_1 then
      L3_1 = A0_1
      L2_1 = A0_1.AddInputActionBinding
      L4_1 = "Common_RightStickClick_Gamepad"
      L5_1 = EInputEvent
      L5_1 = L5_1.IE_Pressed
      L6_1 = A0_1._ShortcutEventOnImportSchemeBtnClicked
      L7_1 = A0_1
      L8_1 = EDisplayInputActionPriority
      L8_1 = L8_1.UI_Stack
      L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
      A0_1._hImportScheme = L2_1
      L2_1 = A0_1._wtImportSchemeBtn
      L3_1 = L2_1
      L2_1 = L2_1.SetDisplayInputAction
      L4_1 = "Common_RightStickClick_Gamepad"
      L5_1 = true
      L6_1 = nil
      L7_1 = true
      L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
    end
  end
  L2_1 = Module
  L2_1 = L2_1.CommonBar
  L3_1 = L2_1
  L2_1 = L2_1.SetBottomBarTempInputSummaryList
  L4_1 = L1_1
  L5_1 = false
  L6_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 3005-3018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ToggleTipsGroup]
AssemblySelectionMain.ToggleTipsGroup = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._wtUnLockTipsList
  L1_1 = L1_1[1]
  L2_1 = L1_1
  L1_1 = L1_1.IsVisible
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._ToggleComparePriceTips
    L1_1(L2_1)
  else
    L1_1 = A0_1._BPriceTipsIsOpen
    if not L1_1 then
      L1_1 = A0_1._BDurabilityTipsIsOpen
      if not L1_1 then
        L2_1 = A0_1
        L1_1 = A0_1._ToggleComparePriceTips
        L1_1(L2_1)
    end
    else
      L1_1 = A0_1._BPriceTipsIsOpen
      if L1_1 then
        L2_1 = A0_1
        L1_1 = A0_1._ToggleComparePriceTips
        L1_1(L2_1)
        L2_1 = A0_1
        L1_1 = A0_1._ToggleDurabilityTips
        L1_1(L2_1)
      else
        L1_1 = A0_1._BDurabilityTipsIsOpen
        if L1_1 then
          L2_1 = A0_1
          L1_1 = A0_1._ToggleDurabilityTips
          L1_1(L2_1)
        end
      end
    end
  end
end

-- Original source =?, lines 3020-3066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_RemoveShortcuts]
AssemblySelectionMain.RemoveShortcuts = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1._hEquipOrRemove
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._hEquipOrRemove
    L1_1(L2_1, L3_1)
    A0_1._hEquipOrRemove = nil
  end
  L1_1 = A0_1._hModification
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._hModification
    L1_1(L2_1, L3_1)
    A0_1._hModification = nil
  end
  L1_1 = A0_1._hDurability
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._hDurability
    L1_1(L2_1, L3_1)
    A0_1._hDurability = nil
  end
  L1_1 = A0_1._ClosePriceTips
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._ClosePriceTips
    L1_1(L2_1, L3_1)
    L2_1 = A0_1
    L1_1 = A0_1._CloseComparePriceTips
    L1_1(L2_1)
    A0_1._ClosePriceTips = nil
  end
  L1_1 = A0_1._CloseDurabilityTipsHandle
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._CloseDurabilityTipsHandle
    L1_1(L2_1, L3_1)
    L2_1 = A0_1
    L1_1 = A0_1._CloseDurabilityTips
    L1_1(L2_1)
    A0_1._CloseDurabilityTipsHandle = nil
  end
  L1_1 = A0_1._WeaponRotation_X
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._WeaponRotation_X
    L1_1(L2_1, L3_1)
    A0_1._WeaponRotation_X = nil
  end
  L1_1 = A0_1._hImportScheme
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.RemoveInputActionBinding
    L3_1 = A0_1._hImportScheme
    L1_1(L2_1, L3_1)
    A0_1._hImportScheme = nil
  end
  L1_1 = Module
  L1_1 = L1_1.CommonBar
  L2_1 = L1_1
  L1_1 = L1_1.RecoverBottomBarInputSummaryList
  L1_1(L2_1)
end

-- Original source =?, lines 3068-3087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ToggleComparePriceTips]
AssemblySelectionMain.ToggleComparePriceTips = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1._BPriceTipsIsOpen
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._ShowComparePriceTips
    L1_1(L2_1)
    L1_1 = A0_1._ClosePriceTips
    if not L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddInputActionBinding
      L3_1 = "Back"
      L4_1 = EInputEvent
      L4_1 = L4_1.IE_Pressed
      L5_1 = A0_1._ToggleComparePriceTips
      L6_1 = A0_1
      L7_1 = EDisplayInputActionPriority
      L7_1 = L7_1.UI_Stack
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
      A0_1._ClosePriceTips = L1_1
    end
  else
    L2_1 = A0_1
    L1_1 = A0_1._CloseComparePriceTips
    L1_1(L2_1)
    L1_1 = A0_1._ClosePriceTips
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.RemoveInputActionBinding
      L3_1 = A0_1._ClosePriceTips
      L1_1(L2_1, L3_1)
      A0_1._ClosePriceTips = nil
    end
  end
end

-- Original source =?, lines 3089-3108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_ToggleDurabilityTips]
AssemblySelectionMain.ToggleDurabilityTips = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1._BDurabilityTipsIsOpen
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._ShowDurabilityTips
    L1_1(L2_1)
    L1_1 = A0_1._CloseDurabilityTipsHandle
    if not L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.AddInputActionBinding
      L3_1 = "Back"
      L4_1 = EInputEvent
      L4_1 = L4_1.IE_Pressed
      L5_1 = A0_1._ToggleDurabilityTips
      L6_1 = A0_1
      L7_1 = EDisplayInputActionPriority
      L7_1 = L7_1.UI_Stack
      L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
      A0_1._CloseDurabilityTipsHandle = L1_1
    end
  else
    L2_1 = A0_1
    L1_1 = A0_1._CloseDurabilityTips
    L1_1(L2_1)
    L1_1 = A0_1._CloseDurabilityTipsHandle
    if L1_1 then
      L2_1 = A0_1
      L1_1 = A0_1.RemoveInputActionBinding
      L3_1 = A0_1._CloseDurabilityTipsHandle
      L1_1(L2_1, L3_1)
      A0_1._CloseDurabilityTipsHandle = nil
    end
  end
end

-- Original source =?, lines 3110-3120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnMouseEnterItemView]
AssemblySelectionMain.OnMouseEnterItemView = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = IsHD
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  if A1_1 == true then
    L2_1 = _UPVALUE1_.EnableDynamicNavConfig
    L3_1 = _UPVALUE1_.EUINavDynamicType
    L3_1 = L3_1.Default
    L4_1 = A0_1._wtItemViewStreamline
    L2_1(L3_1, L4_1)
  else
    L2_1 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
    L3_1 = A0_1._wtItemViewStreamline
    L2_1(L3_1)
  end
end

-- Original source =?, lines 3122-3130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_InitHallMainDisplayCtrl]
AssemblySelectionMain.InitHallMainDisplayCtrl = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = A0_1.HallMainDisplayCtrl
  if not L1_1 then
    L1_1 = _UPVALUE1_.Get
    L2_1 = GetGameInstance
    L2_1 = L2_1()
    L1_1 = L1_1(L2_1)
    A0_1.HallMainDisplayCtrl = L1_1
  end
end

-- Original source =?, lines 3133-3150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_EnableRotationbyGamepad]
AssemblySelectionMain.EnableRotationbyGamepad = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = IsHD
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  L2_1 = isvalid
  L3_1 = A0_1.HallMainDisplayCtrl
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = isvalid
    L3_1 = A0_1.HallMainDisplayCtrl
    L3_1 = L3_1.CameraCtrlComponent
    L2_1 = L2_1(L3_1)
    if L2_1 then
      goto lbl_22
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = "[HallMainDisplayCtrl][_EnableRotationbyGamepad]"
  L4_1 = "HallMainDisplayCtrl Init Failed!"
  L2_1(L3_1, L4_1)
  do return end
  ::lbl_22::
  if A1_1 then
    L2_1 = A0_1.HallMainDisplayCtrl
    L2_1 = L2_1.CameraCtrlComponent
    L3_1 = L2_1
    L2_1 = L2_1.OnLeftMouseButtonDown
    L2_1(L3_1)
    A0_1._bCameraStartRotation = true
  else
    L2_1 = A0_1.HallMainDisplayCtrl
    L2_1 = L2_1.CameraCtrlComponent
    L3_1 = L2_1
    L2_1 = L2_1.OnLeftMouseButtonUp
    L2_1(L3_1)
    A0_1._bCameraStartRotation = false
  end
end

-- Original source =?, lines 3152-3155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_HandleCameraRotation_X]
AssemblySelectionMain.HandleCameraRotation_X = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1._RotationVec
  L2_1.X = A1_1
  L3_1 = A0_1
  L2_1 = A0_1._HandleCameraRotation
  L2_1(L3_1)
end

-- Original source =?, lines 3157-3160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_HandleCameraRotation_Y]
AssemblySelectionMain.HandleCameraRotation_Y = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = A0_1._RotationVec
  L2_1.Y = A1_1
  L3_1 = A0_1
  L2_1 = A0_1._HandleCameraRotation
  L2_1(L3_1)
end

-- Original source =?, lines 3162-3184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_HandleCameraRotation]
AssemblySelectionMain.HandleCameraRotation = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = _UPVALUE1_.IsGamepad
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.IsEquipZero
    L2_1 = A0_1._RotationVec
    L2_1 = L2_1.X
    L1_1 = L1_1(L2_1)
    if not L1_1 then
      goto lbl_23
    end
  end
  L1_1 = A0_1._bCameraStartRotation
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._EnableRotationbyGamepad
    L3_1 = false
    L1_1(L2_1, L3_1)
  end
  do return end
  ::lbl_23::
  L1_1 = A0_1._bCameraStartRotation
  if not L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1._EnableRotationbyGamepad
    L3_1 = true
    L1_1(L2_1, L3_1)
  end
  L1_1 = isvalid
  L2_1 = A0_1.HallMainDisplayCtrl
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = isvalid
    L2_1 = A0_1.HallMainDisplayCtrl
    L2_1 = L2_1.CameraCtrlComponent
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L1_1 = 5
      L2_1 = A0_1.HallMainDisplayCtrl
      L2_1 = L2_1.CameraCtrlComponent
      L3_1 = L2_1
      L2_1 = L2_1.OnRotationByGamepad
      L4_1 = A0_1._RotationVec
      L4_1 = L4_1.X
      L4_1 = L4_1 * L1_1
      L5_1 = A0_1._RotationVec
      L5_1 = L5_1.Y
      L5_1 = L5_1 * L1_1
      L2_1(L3_1, L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 3187-3281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_CheckCurWeaponFit]
AssemblySelectionMain.CheckCurWeaponFit = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
  L2_1 = setdefault
  L3_1 = A1_1
  L4_1 = false
  L2_1 = L2_1(L3_1, L4_1)
  A1_1 = L2_1
  L2_1 = _UPVALUE1_.IsSOLWeaponSlotType
  L3_1 = A0_1._curProcessSlotType
  L2_1 = L2_1(L3_1)
  L3_1 = Module
  L3_1 = L3_1.ArmedForce
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.GetCurAssemblySelectionData
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.GetRepresentativeItem
  L4_1 = L4_1(L5_1)
  L6_1 = L3_1
  L5_1 = L3_1.IsOriginalPropInfo
  L5_1 = L5_1(L6_1)
  if L2_1 then
    if L4_1 then
      L7_1 = L4_1
      L6_1 = L4_1.GetRawPropInfo
      L6_1 = L6_1(L7_1)
      if L6_1 then
        L7_1 = _UPVALUE2_.CheckWeaponCanFoldByPropInfo
        L8_1 = L6_1
        L9_1 = A0_1._curProcessSlotType
        L7_1, L8_1 = L7_1(L8_1, L9_1)
        if not L7_1 and L8_1 then
          if A1_1 then
            L10_1 = A0_1
            L9_1 = A0_1._GetPartsNameStr
            L11_1 = L8_1
            L9_1 = L9_1(L10_1, L11_1)
            L10_1 = ""
            if L5_1 then
              L11_1 = Module
              L11_1 = L11_1.ArmedForce
              L11_1 = L11_1.Config
              L11_1 = L11_1.Loc
              L10_1 = L11_1.UnableToFitIntoPistolSlot
            else
              L11_1 = Module
              L11_1 = L11_1.ArmedForce
              L11_1 = L11_1.Config
              L11_1 = L11_1.Loc
              L10_1 = L11_1.UnableToFitNeedToModify
            end
            L11_1 = Module
            L11_1 = L11_1.CommonTips
            L12_1 = L11_1
            L11_1 = L11_1.ShowSimpleTip
            L13_1 = StringUtil
            L13_1 = L13_1.PluralTextFormat
            L14_1 = L10_1
            L15_1 = {}
            L15_1.PartsName = L9_1
            L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1 = L13_1(L14_1, L15_1)
            L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
          end
          L9_1 = false
          return L9_1
        end
      end
      L7_1 = nil
      L9_1 = L3_1
      L8_1 = L3_1.GetCurWeaponPresetData
      L8_1 = L8_1(L9_1)
      if L8_1 then
        L9_1 = L8_1.bOriginal
        if L9_1 and L4_1 then
          L10_1 = L4_1
          L9_1 = L4_1.GetRawPropInfo
          L9_1 = L9_1(L10_1)
          L7_1 = L9_1
        else
          L7_1 = L8_1.presetPropInfo
        end
      end
      if L7_1 and L8_1 then
        L10_1 = A0_1
        L9_1 = A0_1._CheckPropInfoFitIntoSlot
        L11_1 = L7_1
        L12_1 = L8_1.bOriginal
        L13_1 = A1_1
        L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
        if not L9_1 then
          L9_1 = false
          return L9_1
        end
      end
      L9_1 = A0_1._curProcessSlot
      L10_1 = L9_1
      L9_1 = L9_1.GetEquipItem
      L9_1 = L9_1(L10_1)
      if L9_1 then
        L11_1 = L3_1
        L10_1 = L3_1.GetIsDeposData
        L10_1 = L10_1(L11_1)
        if L10_1 then
          L10_1 = L4_1.InSlot
          if not L10_1 then
            L10_1 = true
            return L10_1
          end
          L10_1 = L4_1.InSlot
          L10_1 = L10_1.SlotType
          if L10_1 then
            L11_1 = A0_1._curProcessSlotType
            if L10_1 ~= L11_1 then
              L11_1 = nil
              L12_1 = nil
              L13_1 = nil
              L14_1 = nil
              L15_1 = A0_1._curProcessSlot
              L16_1 = L15_1
              L15_1 = L15_1.CheckItemFitSlot
              L17_1 = L4_1
              L18_1 = true
              L15_1 = L15_1(L16_1, L17_1, L18_1)
              if L15_1 then
                L15_1 = _UPVALUE2_.CheckWeaponCanFoldByPropInfo
                L16_1 = L7_1
                L17_1 = A0_1._curProcessSlotType
                L15_1, L16_1 = L15_1(L16_1, L17_1)
                L12_1 = L16_1
                L11_1 = L15_1
              else
                L11_1 = false
              end
              if not L11_1 then
                L15_1 = _UPVALUE3_
                L16_1 = "AssemblySelectionMain:_CheckCurWeaponFit 3交换逻辑匹配中，选中的武器或方案与当前槽位不匹配"
                L17_1 = L4_1.name
                L18_1 = A0_1._curProcessSlotType
                L15_1(L16_1, L17_1, L18_1)
                if A1_1 then
                  L15_1 = A0_1._curProcessSlotType
                  L16_1 = ESlotType
                  L16_1 = L16_1.Pistrol
                  L15_1 = L10_1 or L15_1
                  if L15_1 ~= L16_1 or not L10_1 then
                    L15_1 = A0_1._curProcessSlotType
                  end
                  L16_1 = Module
                  L16_1 = L16_1.CommonTips
                  L17_1 = L16_1
                  L16_1 = L16_1.ShowSimpleTip
                  L18_1 = string
                  L18_1 = L18_1.format
                  L19_1 = Module
                  L19_1 = L19_1.ArmedForce
                  L19_1 = L19_1.Config
                  L19_1 = L19_1.Loc
                  L19_1 = L19_1.OnlyFoldedSwapped
                  L20_1 = Module
                  L20_1 = L20_1.Inventory
                  L20_1 = L20_1.Config
                  L20_1 = L20_1.SlotNameMapping
                  L20_1 = L20_1[L15_1]
                  L18_1, L19_1, L20_1 = L18_1(L19_1, L20_1)
                  L16_1(L17_1, L18_1, L19_1, L20_1)
                end
                L15_1 = false
                return L15_1
              end
              L15_1 = L4_1.InSlot
              L16_1 = L15_1
              L15_1 = L15_1.CheckItemFitSlot
              L17_1 = L9_1
              L18_1 = true
              L15_1 = L15_1(L16_1, L17_1, L18_1)
              if L15_1 then
                L15_1 = _UPVALUE2_.CheckWeaponCanFoldByPropInfo
                L17_1 = L9_1
                L16_1 = L9_1.GetRawPropInfo
                L16_1 = L16_1(L17_1)
                L17_1 = L10_1
                L15_1, L16_1 = L15_1(L16_1, L17_1)
                L14_1 = L16_1
                L13_1 = L15_1
              else
                L13_1 = false
              end
              if not L13_1 then
                L15_1 = _UPVALUE3_
                L16_1 = "AssemblySelectionMain:_CheckCurWeaponFit 3交换逻辑匹配中，原本槽位的武器与被动交换的槽位不匹配"
                L17_1 = L9_1.name
                L18_1 = L10_1
                L15_1(L16_1, L17_1, L18_1)
                if A1_1 then
                  L15_1 = A0_1._curProcessSlotType
                  L16_1 = ESlotType
                  L16_1 = L16_1.Pistrol
                  L15_1 = L10_1 or L15_1
                  if L15_1 ~= L16_1 or not L10_1 then
                    L15_1 = A0_1._curProcessSlotType
                  end
                  L16_1 = Module
                  L16_1 = L16_1.CommonTips
                  L17_1 = L16_1
                  L16_1 = L16_1.ShowSimpleTip
                  L18_1 = string
                  L18_1 = L18_1.format
                  L19_1 = Module
                  L19_1 = L19_1.ArmedForce
                  L19_1 = L19_1.Config
                  L19_1 = L19_1.Loc
                  L19_1 = L19_1.OnlyFoldedSwapped
                  L20_1 = Module
                  L20_1 = L20_1.Inventory
                  L20_1 = L20_1.Config
                  L20_1 = L20_1.SlotNameMapping
                  L20_1 = L20_1[L15_1]
                  L18_1, L19_1, L20_1 = L18_1(L19_1, L20_1)
                  L16_1(L17_1, L18_1, L19_1, L20_1)
                end
                L15_1 = false
                return L15_1
              end
            end
          end
        end
      end
    else
      L6_1 = false
      return L6_1
    end
  end
  L6_1 = true
  return L6_1
end

-- Original source =?, lines 3284-3306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_CheckPropInfoFitIntoSlot]
AssemblySelectionMain.CheckPropInfoFitIntoSlot = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L4_1 = setdefault
  L5_1 = A3_1
  L6_1 = true
  L4_1 = L4_1(L5_1, L6_1)
  A3_1 = L4_1
  if A1_1 then
    L4_1 = _UPVALUE1_.IsSOLWeaponSlotType
    L5_1 = A0_1._curProcessSlotType
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = _UPVALUE2_.CheckWeaponCanFoldByPropInfo
      L5_1 = A1_1
      L6_1 = A0_1._curProcessSlotType
      L4_1, L5_1 = L4_1(L5_1, L6_1)
      if not L4_1 and L5_1 then
        if A3_1 then
          L7_1 = A0_1
          L6_1 = A0_1._GetPartsNameStr
          L8_1 = L5_1
          L6_1 = L6_1(L7_1, L8_1)
          L7_1 = ""
          if A2_1 then
            L8_1 = Module
            L8_1 = L8_1.ArmedForce
            L8_1 = L8_1.Config
            L8_1 = L8_1.Loc
            L7_1 = L8_1.UnableToFitIntoPistolSlot
          else
            L8_1 = Module
            L8_1 = L8_1.ArmedForce
            L8_1 = L8_1.Config
            L8_1 = L8_1.Loc
            L7_1 = L8_1.UnableToFitNeedToModify
          end
          L8_1 = Module
          L8_1 = L8_1.CommonTips
          L9_1 = L8_1
          L8_1 = L8_1.ShowSimpleTip
          L10_1 = StringUtil
          L10_1 = L10_1.PluralTextFormat
          L11_1 = L7_1
          L12_1 = {}
          L12_1.PartsName = L6_1
          L10_1, L11_1, L12_1 = L10_1(L11_1, L12_1)
          L8_1(L9_1, L10_1, L11_1, L12_1)
        end
        L6_1 = false
        return L6_1
      end
    end
  end
  L4_1 = true
  return L4_1
end

-- Original source =?, lines 3308-3319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_GetPartsNameStr]
AssemblySelectionMain.GetPartsNameStr = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  if A1_1 then
    L2_1 = {}
    L3_1 = ipairs
    L4_1 = A1_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L8_1 = _UPVALUE1_.GetItemName
      L9_1 = L7_1
      L8_1 = L8_1(L9_1)
      L9_1 = table
      L9_1 = L9_1.insert
      L10_1 = L2_1
      L11_1 = L8_1
      L9_1(L10_1, L11_1)
    end
    L3_1 = table
    L3_1 = L3_1.concat
    L4_1 = L2_1
    L5_1 = CommonConfig
    L5_1 = L5_1.Loc
    L5_1 = L5_1.Comma
    L3_1 = L3_1(L4_1, L5_1)
    return L3_1
  end
  L2_1 = ""
  return L2_1
end

-- Original source =?, lines 3322-3355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_SetLimitGroupDataMap]
AssemblySelectionMain.SetLimitGroupDataMap = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L2_1 = Module
  L2_1 = L2_1.LobbySOLChallenge
  L3_1 = L2_1
  L2_1 = L2_1.CheckInSOLChallengeMode
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = {}
    L3_1 = ipairs
    L4_1 = A1_1
    L3_1, L4_1, L5_1 = L3_1(L4_1)
    for L6_1, L7_1 in L3_1, L4_1, L5_1 do
      L9_1 = L7_1
      L8_1 = L7_1.GetIsGoodsData
      L8_1 = L8_1(L9_1)
      if L8_1 then
        L9_1 = L7_1
        L8_1 = L7_1.GetGoods
        L8_1 = L8_1(L9_1)
        L10_1 = L7_1
        L9_1 = L7_1.GetArenaShopLimitType
        L9_1 = L9_1(L10_1)
        if 0 < L9_1 then
          L11_1 = L8_1
          L10_1 = L8_1.GetArenaShopGroupInfo
          L10_1, L11_1 = L10_1(L11_1)
          L12_1 = L2_1[L9_1]
          if L12_1 then
            L13_1 = L12_1.usedLimitNum
            if L13_1 == L10_1 then
              L13_1 = L12_1.totalLimitNum
            end
            if L13_1 ~= L11_1 then
              L13_1 = _UPVALUE1_
              L14_1 = "AssemblySelectionMain:OnAssemblySelectionDataListGenerated 处理限购组 数量对不上"
              L15_1 = L12_1.usedLimitNum
              L16_1 = L10_1
              L17_1 = L12_1.totalLimitNum
              L18_1 = L11_1
              L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
              L13_1 = {}
              L13_1.usedLimitNum = L10_1
              L13_1.totalLimitNum = L11_1
              L12_1 = L13_1
              L2_1[L9_1] = L12_1
            end
          else
            L13_1 = {}
            L13_1.usedLimitNum = L10_1
            L13_1.totalLimitNum = L11_1
            L12_1 = L13_1
            L2_1[L9_1] = L12_1
          end
        end
      end
    end
    L3_1 = Module
    L3_1 = L3_1.ArmedForce
    L3_1 = L3_1.Field
    L4_1 = L3_1
    L3_1 = L3_1.SetlimitGroupDataMap
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 3361-3386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_OnDownloadeFinishedCheck]
AssemblySelectionMain.OnDownloadeFinishedCheck = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1
  L4_1 = _ENV
  L5_1 = "AssemblySelectionMain:_OnDownloadeFinishedCheck"
  L6_1 = "self._curProcessSlotType"
  L7_1 = A0_1._curProcessSlotType
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = not A1_1
  if L4_1 == "EquipmentDLC" then
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.ArmedForce
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.GetCurOperaAssemblySelectionDataIdx
    L4_1 = L4_1(L5_1)
    L6_1 = A0_1
    L5_1 = A0_1.InitBySlotClicked
    L7_1 = A0_1._curProcessSlotType
    L5_1(L6_1, L7_1)
    L6_1 = A0_1
    L5_1 = A0_1.RefreshAllItems
    L5_1(L6_1)
    if L4_1 then
      L6_1 = A0_1
      L5_1 = A0_1.DoSelectCommonItem
      L7_1 = L4_1
      L5_1(L6_1, L7_1)
    end
  else
    L4_1 = _UPVALUE1_.REGION_OVERSEAS
    if L4_1 then
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.ArmedForce
      L4_1 = L4_1.Field
      L5_1 = L4_1
      L4_1 = L4_1.GetCurOperaAssemblySelectionDataIdx
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L6_1 = A0_1
        L5_1 = A0_1.DoSelectCommonItem
        L7_1 = L4_1
        L5_1(L6_1, L7_1)
      end
      L5_1 = _UPVALUE2_.IsInRangeTargetMode
      L5_1 = L5_1()
      if L5_1 then
        L5_1 = _UPVALUE2_.FreshRangeWearingEquipmentsAndWeapons
        L5_1()
      else
        L5_1 = _UPVALUE2_.FreshSOLWearingEquipmentsAndWeapons
        L5_1()
      end
    end
  end
end

-- Original source =?, lines 3390-3406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_InternalCheckWeaponPartDownload]
AssemblySelectionMain.InternalCheckWeaponPartDownload = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = Module
  L1_1 = L1_1.LitePackage
  L2_1 = L1_1
  L1_1 = L1_1.GetRuntimeWeaponPartModuleKey
  L1_1 = L1_1(L2_1)
  L2_1 = Module
  L2_1 = L2_1.ExpansionPackCoordinator
  L3_1 = L2_1
  L2_1 = L2_1.GetModuleStateByModuleName
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  L2_1 = L2_1 == 1
  L3_1 = _UPVALUE1_
  L4_1 = "AssemblySelectionMain:_InternalCheckWeaponPartDownload"
  L5_1 = "pakCategory"
  L6_1 = L1_1
  L7_1 = "bIsDownload"
  L8_1 = L2_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  if not L2_1 then
    L3_1 = Module
    L3_1 = L3_1.ArmedForce
    L3_1 = L3_1.Config
    L3_1 = L3_1.Loc
    L3_1 = L3_1.NotDownloadTip
    if L3_1 then
      L3_1 = Module
      L3_1 = L3_1.ArmedForce
      L3_1 = L3_1.Config
      L3_1 = L3_1.Loc
      L3_1 = L3_1.NotDownloadTip
      if L3_1 ~= "" then
        L3_1 = Module
        L3_1 = L3_1.CommonTips
        L4_1 = L3_1
        L3_1 = L3_1.ShowSimpleTip
        L5_1 = Module
        L5_1 = L5_1.ArmedForce
        L5_1 = L5_1.Config
        L5_1 = L5_1.Loc
        L5_1 = L5_1.NotDownloadTip
        L3_1(L4_1, L5_1)
      end
    end
    L3_1 = Module
    L3_1 = L3_1.ArmedForce
    L3_1 = L3_1.Config
    L3_1 = L3_1.Loc
    L3_1 = L3_1.NeedDownloadTip
    L4_1 = Module
    L4_1 = L4_1.ArmedForce
    L4_1 = L4_1.Config
    L4_1 = L4_1.Loc
    L4_1 = L4_1.ResDownloadTitle
    L5_1 = Module
    L5_1 = L5_1.ArmedForce
    L6_1 = L5_1
    L5_1 = L5_1.ShowWeaponPartNotDownloadTips
    L7_1 = L1_1
    L8_1 = L3_1
    L9_1 = L4_1
    L5_1(L6_1, L7_1, L8_1, L9_1)
  end
  return L2_1
end

-- Original source =?, lines 3408-3466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:FreshItemUIDownloadMask]
AssemblySelectionMain.FreshItemUIDownloadMask = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = A0_1._curProcessSlotType
  L3_1 = ESlotType
  L3_1 = L3_1.MeleeWeapon
  if L2_1 == L3_1 then
    L3_1 = A0_1
    L2_1 = A0_1._InternalSetDownloadPanel
    L4_1 = false
    L2_1(L3_1, L4_1)
    return
  end
  L2_1 = REGION_OVERSEAS
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "Ma3 overseas Hotfix test by donniding"
    L2_1(L3_1)
  end
  L2_1 = A1_1.id
  L3_1 = A1_1.GetRawPropInfo
  if L3_1 then
    L4_1 = A1_1
    L3_1 = A1_1.GetRawPropInfo
    L3_1 = L3_1(L4_1)
    L4_1 = L3_1 or L4_1
    if L3_1 then
      L4_1 = _UPVALUE2_.GetSkinIDFromPropinfo
      L5_1 = L3_1
      L4_1 = L4_1(L5_1)
    end
    if L4_1 and L4_1 ~= 0 then
      L2_1 = L4_1
    end
  end
  L3_1 = Module
  L3_1 = L3_1.LitePackage
  L4_1 = L3_1
  L3_1 = L3_1.GetDownloadCategary
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = _UPVALUE3_
  L5_1 = "AssemblySelectionMain:FreshItemUIDownloadMask itemMainType"
  L6_1 = A1_1.itemMainType
  L7_1 = "queryId"
  L8_1 = L2_1
  L9_1 = "rawId"
  L10_1 = A1_1.id
  L11_1 = "downloadType"
  L12_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  if L3_1 then
    L4_1 = Module
    L4_1 = L4_1.LitePackage
    L5_1 = L4_1
    L4_1 = L4_1.IsDownloadedByModuleName
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = _UPVALUE3_
    L6_1 = "AssemblySelectionMain:FreshItemUIDownloadMask"
    L7_1 = "bIsDownload"
    L8_1 = L4_1
    L9_1 = "downloadType"
    L10_1 = L3_1
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
    if not L4_1 then
      L5_1 = A0_1._commonDownload
      if L5_1 == nil then
        L6_1 = A0_1
        L5_1 = A0_1._InternalAddCommonDownloadSubUI
        L5_1(L6_1)
      end
      L5_1 = getfromweak
      L6_1 = A0_1._commonDownload
      L5_1 = L5_1(L6_1)
      if L5_1 then
        L6_1 = L5_1.InitModuleKey
        if L6_1 then
          L7_1 = L5_1
          L6_1 = L5_1.InitModuleKey
          L8_1 = L3_1
          L6_1(L7_1, L8_1)
        end
      end
      L7_1 = A0_1
      L6_1 = A0_1._InternalSetDownloadPanel
      L8_1 = true
      L6_1(L7_1, L8_1)
    else
      L6_1 = A0_1
      L5_1 = A0_1._InternalSetDownloadPanel
      L7_1 = false
      L5_1(L6_1, L7_1)
    end
  else
    L5_1 = A0_1
    L4_1 = A0_1._InternalSetDownloadPanel
    L6_1 = false
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 3468-3474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_InternalSetDownloadPanel]
AssemblySelectionMain.InternalSetDownloadPanel = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  if A1_1 then
    L2_1 = A0_1._wtDownloadPanel
    L3_1 = L2_1
    L2_1 = L2_1.SetVisibility
    L4_1 = ESlateVisibility
    L4_1 = L4_1.SelfHitTestInvisible
    L2_1(L3_1, L4_1)
  else
    L2_1 = A0_1._wtDownloadPanel
    L3_1 = L2_1
    L2_1 = L2_1.SetVisibility
    L4_1 = ESlateVisibility
    L4_1 = L4_1.Collapsed
    L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 3476-3502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblySelectionMain][string:_InternalAddCommonDownloadSubUI]
AssemblySelectionMain.InternalAddCommonDownloadSubUI = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = isvalid
  L2_1 = A0_1._commonDownload
  L1_1 = L1_1(L2_1)
  if L1_1 then
    return
  end
  L1_1 = makeweak
  L3_1 = A0_1
  L2_1 = A0_1.Wnd
  L4_1 = "WBP_CommonDownload"
  L5_1 = LiteCommonDownload
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  A0_1._commonDownload = L1_1
  L1_1 = isinvalid
  L2_1 = A0_1._commonDownload
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.AddSubUI
    L3_1 = A0_1
    L4_1 = UIName2ID
    L4_1 = L4_1.LitePackageCommonDownload
    L5_1 = A0_1._wtDownloadPanel
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
    A0_1._commonDownload = L1_1
    L1_1 = getfromweak
    L2_1 = A0_1._commonDownload
    L1_1 = L1_1(L2_1)
    L2_1 = isinvalid
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 then
      return
    end
    L3_1 = L1_1
    L2_1 = L1_1.SetUIPositionType
    L4_1 = 1
    L2_1(L3_1, L4_1)
    L2_1 = UWidgetLayoutLibrary
    L2_1 = L2_1.SlotAsCanvasSlot
    L3_1 = L1_1
    L2_1 = L2_1(L3_1)
    if L2_1 == nil then
      return
    end
    L3_1 = _UPVALUE1_
    L3_1 = L3_1()
    L4_1 = FVector2D
    L5_1 = 0
    L6_1 = 0
    L4_1 = L4_1(L5_1, L6_1)
    L3_1.Minimum = L4_1
    L4_1 = FVector2D
    L5_1 = 1.0
    L6_1 = 1.0
    L4_1 = L4_1(L5_1, L6_1)
    L3_1.Maximum = L4_1
    L5_1 = L2_1
    L4_1 = L2_1.SetAnchors
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    L5_1 = L2_1
    L4_1 = L2_1.SetAlignment
    L6_1 = FVector2D
    L7_1 = 0
    L8_1 = 0
    L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1, L8_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
    L5_1 = L2_1
    L4_1 = L2_1.SetOffsets
    L6_1 = FMargin
    L7_1 = 0
    L8_1 = 0
    L9_1 = 0
    L10_1 = 0
    L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1, L8_1, L9_1, L10_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  end
end

return AssemblySelectionMain
