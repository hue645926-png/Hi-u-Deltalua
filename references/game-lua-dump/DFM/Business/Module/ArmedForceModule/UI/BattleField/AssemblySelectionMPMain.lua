-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.BattleField.AssemblySelectionMPMain
-- Debug source: =?
-- Virtual source path: C:/Delta Force/Delta Force/DeltaForce/Saved/LuaSource/»¹²ñ½ª¬¶±º¬¬ñ²°»ª³ºñ¾­²º»¹°­¼º²°»ª³ºñª¶ñ½¾««³º¹¶º³»ñ¾¬¬º²½³¦¬º³º¼«¶°±²¯²¾¶±ñ³ª¾
-- Native chunk: module_bytecode/000208__.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1
L0_1 = GenLocalLogFunc
L1_1 = ELuaLogCategory
L1_1 = L1_1.LuaMArmedForce
L0_1, L1_1, L2_1 = L0_1(L1_1)
L3_1 = require
L4_1 = "DFM.StandaloneLua.BusinessTool.ItemHelperTool"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "DFM.Business.Module.ArmedForceModule.Data.AssemblySelectionDataStruct"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceDataLogic"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "DFM.Business.Module.ArmedForceModule.Logic.Equipment.HandleEquipLogic"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataLogic"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "DFM.Business.DataStruct.UIDataStruct.TabUIContentData"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "DFM.Business.Module.ItemDetailModule.UI.ItemDetailView"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithSolutionShareUIParam"
L14_1 = L14_1(L15_1)
L15_1 = import
L16_1 = "EButtonState"
L15_1 = L15_1(L16_1)
L16_1 = L7_1.EIVWarehouseTempComponent
L17_1 = L7_1.EIVSlotPos
L18_1 = L7_1.EIVCompOrder
L19_1 = import
L20_1 = "DFMGameHudDelegates"
L19_1 = L19_1(L20_1)
L20_1 = GetGameInstance
L20_1 = L20_1()
L21_1 = import
L22_1 = "ECheckButtonState"
L21_1 = L21_1(L22_1)
ECheckButtonState = L21_1
L21_1 = import
L22_1 = "WidgetLayoutLibrary"
L21_1 = L21_1(L22_1)
L22_1 = import
L23_1 = "Anchors"
L22_1 = L22_1(L23_1)
L23_1 = import
L24_1 = "Margin"
L23_1 = L23_1(L24_1)
L24_1 = ui
L25_1 = "AssemblySelectionMPMain"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "DFM.StandaloneLua.BusinessTool.LogAnalysis.LogAnalysisTool"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig"
L27_1 = L27_1(L28_1)
L28_1 = L27_1.Enum
L29_1 = require
L30_1 = "DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool"
L29_1 = L29_1(L30_1)
L30_1 = require
L31_1 = "DFM.StandaloneLua.BusinessTool.StructTool.ItemMatchConditionTool"
L30_1 = L30_1(L31_1)
L31_1 = L29_1.ECompLockReason
L32_1 = import
L33_1 = "EGPUINavGroupTransSimpleStrategy"
L32_1 = L32_1(L33_1)
L33_1 = require
L34_1 = "DFM.YxFramework.Util.WidgetUtil"
L33_1 = L33_1(L34_1)
L34_1 = import
L35_1 = "EGPUINavWidgetFocusedAction"
L34_1 = L34_1(L35_1)
L35_1 = import
L36_1 = "HallMainDisplayCtrl"
L35_1 = L35_1(L36_1)
L36_1 = require
L37_1 = "DFM.Business.Module.CollectionModule.CollectionConfig"
L36_1 = L36_1(L37_1)
L37_1 = require
L38_1 = "DFM.Business.Module.CollectionModule.Logic.CollectionLogic"
L37_1 = L37_1(L38_1)
L38_1 = Module
L38_1 = L38_1.ArmedForce
L38_1 = L38_1.Config
L39_1 = Module
L39_1 = L39_1.ArmedForce
L39_1 = L39_1.Field

function L40_1(...)
  local L0_2, L1_2, L2_2
  L0_2 = L0_1
  L1_2 = "[AssemblySelectionMPMain]"
  L2_2 = ...
  L0_2(L1_2, L2_2)
end

L41_1 = 10

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2._curProcessSlotType = nil
  A0_2._curProcessSlot = nil
  A0_2._curProcessSlotGroup = nil
  L1_2 = {}
  A0_2._weaponPresetDataList = L1_2
  A0_2._weaponPresetIndex = 1
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "CanvasPanel_0"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtCanvasRoot = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFCanvasPanel_1"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtImportSchemeCanvas = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_DFCommonButtonV3S1"
  L4_2 = DFCommonButtonOnly
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtImportSchemeBtn = L1_2
  L1_2 = A0_2._wtImportSchemeBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnClicked"
  L4_2 = A0_2.OnImportSchemeBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFCanvasPanel_0"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtUpBtnCanvasRoot = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFNamedSlot_220"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtUpBtnRoot = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "SelectionAssemblyDroDownBox"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtDropdownRoot = L1_2
  L1_2 = UIUtil
  L1_2 = L1_2.WndWaterfallScrollBox
  L2_2 = A0_2
  L3_2 = "wtWaterFallList"
  L4_2 = A0_2._OnGetItemCount
  L5_2 = A0_2._OnProcessItemWidget
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2._wtWaterFallList = L1_2
  L1_2 = A0_2._wtWaterFallList
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnProcessItemsUpdateFinished"
  L4_2 = A0_2._OnProcessItemsUpdateFinished
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFBorder_1"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtWaterFallListBorder = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "BtnPan1"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtBtnPan1 = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_CommonButtonV1S1"
  L4_2 = DFCommonButtonOnly
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtOperaBtn = L1_2
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnClicked"
  L4_2 = A0_2.OnProcessBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnDeClicked"
  L4_2 = A0_2.OnProcessBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_CommonButtonV1S2_1"
  L4_2 = DFCommonButtonOnly
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtChangeBtn = L1_2
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnClicked"
  L4_2 = A0_2.OnAssemblyBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnDeClicked"
  L4_2 = A0_2.OnAssemblyBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnFocusReceivedEvent"
  L4_2 = A0_2.OnAssemblyBtnFocusReceived
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnFocusLostEvent"
  L4_2 = A0_2.OnAssemblyBtnFocusLost
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "BtnPan2"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtBtnPan2 = L1_2
  L1_2 = A0_2._wtBtnPan2
  L2_2 = L1_2
  L1_2 = L1_2.Collapsed
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "CommonButtonV1S_3"
  L4_2 = DFCommonButtonOnly
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtBuleprintBuyBtn = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "wtBuleprintProductCanvas"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtBuleprintProductCanvas = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "wtBuleprintProductBar"
  L4_2 = UIProgressBar
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtBuleprintProductBar = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFTextBlock_79"
  L4_2 = UITextBlock
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtBuleprintProductCoolDownText = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_CommonIconButton"
  L4_2 = DFCommonButtonOnly
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtCommonButtonIcon = L1_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    L1_2 = A0_2._wtCommonButtonIcon
    L2_2 = L1_2
    L1_2 = L1_2.Event
    L3_2 = "OnClicked"
    L4_2 = A0_2.OnRandomClicked
    L5_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_ItemDetailView_Streamline"
  L4_2 = _UPVALUE1_
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtItemViewStreamline = L1_2
  L1_2 = A0_2._wtItemViewStreamline
  if L1_2 then
    L1_2 = A0_2._wtItemViewStreamline
    L2_2 = L1_2
    L1_2 = L1_2.SetWeaponDetailIsHideBtn
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._wtItemViewStreamline
    L2_2 = L1_2
    L1_2 = L1_2.SetShowWeaponDetailCheckBox
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._wtItemViewStreamline
    L2_2 = L1_2
    L1_2 = L1_2.Wnd
    L3_2 = "wScrollBoxContent"
    L4_2 = UIWidgetBase
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    A0_2._wtItemViewStreamline_ScrollBox = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "Download_Panel"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtDownloadPanel = L1_2
  L1_2 = A0_2._wtDownloadPanel
  L2_2 = L1_2
  L1_2 = L1_2.Collapsed
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_CommonDownload"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtDownloadWidget = L1_2
  L1_2 = A0_2._wtDownloadWidget
  L2_2 = L1_2
  L1_2 = L1_2.Collapsed
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.MultiWnd
  L3_2 = "WBP_AssemblyMapNeed"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = {}
  A0_2._wtUnLockTipsList = L2_2
  L2_2 = 1
  L3_2 = 2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.Wnd
    L8_2 = "WBP_AssemblyMapNeed_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L9_2 = UIWidgetBase
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = L6_2
    L7_2 = L6_2.Collapsed
    L7_2(L8_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2._wtUnLockTipsList
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2._wtOperaBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetRenderOpacity
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtChangeBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetRenderOpacity
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = DFHD_LUA
  if L2_2 == 1 then
    L2_2 = Module
    L2_2 = L2_2.CommonBar
    L3_2 = L2_2
    L2_2 = L2_2.RegStackUITopBarStyle
    L4_2 = A0_2
    L5_2 = Module
    L5_2 = L5_2.CommonBar
    L5_2 = L5_2.Config
    L5_2 = L5_2.TopBarStyle
    L5_2 = L5_2.DefaultSecondary
    L2_2(L3_2, L4_2, L5_2)
  end
  A0_2.cacheSubIdx = 1
  L2_2 = IsHD
  L2_2 = L2_2()
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2._InitHallMainDisplayCtrl
    L2_2(L3_2)
    A0_2._bCameraStartRotation = false
    L2_2 = FVector2D
    L3_2 = 0
    L4_2 = 0
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._RotationVec = L2_2
    L2_2 = _UPVALUE2_.IsGamepad
    L2_2 = L2_2()
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.SetCppValue
      L4_2 = "WantedInputMode"
      L5_2 = EGPInputModeType
      L5_2 = L5_2.UIOnly
      L2_2(L3_2, L4_2, L5_2)
    else
      L3_2 = A0_2
      L2_2 = A0_2.SetCppValue
      L4_2 = "WantedInputMode"
      L5_2 = EGPInputModeType
      L5_2 = L5_2.GameAndUI
      L2_2(L3_2, L4_2, L5_2)
    end
  end
  A0_2._bFocusWaterFallNavGroup = false
  L3_2 = A0_2
  L2_2 = A0_2.Wnd
  L4_2 = "DFSizeBox_1"
  L5_2 = UIWidgetBase
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._wtExchangeTips = L2_2
  L2_2 = A0_2._wtExchangeTips
  L3_2 = L2_2
  L2_2 = L2_2.Collapsed
  L2_2(L3_2)
  L2_2 = {}
  A0_2._realWeaponTypeList = L2_2
  L2_2 = CreateCallBack
  L3_2 = A0_2.OnWidgetClicked
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._onWidgetClickedCB = L2_2
  L2_2 = CreateCallBack
  L3_2 = A0_2.OnPresetCheckedTabIndexChanged
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._onPresetCheckedTabIndexChangedCB = L2_2
end

L24_1.Ctor = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Facade
  L3_2 = L3_2.UIManager
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtStackUIChanged
  L4_2 = A0_2.OnStackViewChange
  L5_2 = A0_2
  L6_2 = false
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.InventoryServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtArmedPropSkinUpdate
  L4_2 = A0_2.OnArmedPropSkinUpdate
  L5_2 = A0_2
  L6_2 = false
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = _UPVALUE1_.evtAssemblySelectionDataListGenerated
  L4_2 = A0_2.OnAssemblySelectionDataListGenerated
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.HeroServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtMPUsedHeroIdChanged
  L4_2 = A0_2._OnHeroUsed
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.EquipmentServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtSelectionChangeFinished
  L4_2 = A0_2.OnSelectionChangeFinished
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtOnMeleeWeaponDataChanged
  L4_2 = A0_2.OnMeleeWeaponDataChanged
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.Gunsmith
  L3_2 = L3_2.Config
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtParseCodeEquipItemChanged
  L4_2 = A0_2.OnParseCodeEquipItemChanged
  L5_2 = A0_2
  L6_2 = false
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.LitePackage
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtDownloadManagerNtfModuleDownloadResult
  L4_2 = A0_2._OnDownloadeFinishedCheck
  L5_2 = A0_2
  L6_2 = false
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.CollectionServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtCollectionRandomSkinPoolUpdate
  L4_2 = A0_2._OnRandomSkinPoolChanged
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.CollectionServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtCollectionRandomSkinPoolToggled
  L4_2 = A0_2._OnRandomSkinPoolChanged
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddLuaEvent
    L3_2 = A0_2._wtItemViewStreamline
    L3_2 = L3_2.evtOnMouseEnter
    L4_2 = A0_2._OnMouseEnterItemView
    L5_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2)
  end
end

L24_1.RegisterEventListeners = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = _UPVALUE0_.evtAssemblySelectionDataListGenerated
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Server
  L3_2 = L3_2.InventoryServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtArmedPropSkinUpdate
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Server
  L3_2 = L3_2.HeroServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtMPUsedHeroIdChanged
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Server
  L3_2 = L3_2.EquipmentServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtSelectionChangeFinished
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtOnMeleeWeaponDataChanged
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Module
  L3_2 = L3_2.Gunsmith
  L3_2 = L3_2.Config
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtParseCodeEquipItemChanged
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Module
  L3_2 = L3_2.LitePackage
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtDownloadManagerNtfModuleDownloadResult
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Server
  L3_2 = L3_2.CollectionServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtCollectionRandomSkinPoolUpdate
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Server
  L3_2 = L3_2.CollectionServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtCollectionRandomSkinPoolToggled
  L1_2(L2_2, L3_2)
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveLuaEvent
    L3_2 = A0_2._wtItemViewStreamline
    L3_2 = L3_2.evtOnMouseEnter
    L1_2(L2_2, L3_2)
  end
  L1_2 = Facade
  L1_2 = L1_2.HallSceneManager
  L2_2 = L1_2
  L1_2 = L1_2.GetSceneCtrlBySubStage
  L3_2 = ESubStage
  L3_2 = L3_2.MainFlowLobby
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = isvalid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L1_2.OnWindowActive
    L3_2 = L2_2
    L2_2 = L2_2.Add
    L4_2 = CreateCPlusCallBack
    L5_2 = A0_2.OnGameFronted
    L6_2 = A0_2
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    A0_2.activeHandle = L2_2
  end
end

L24_1.UnRegisterEventListeners = L42_1

function L42_1(A0_2)
  local L1_2
end

L24_1.OnOpen = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._bRandomBtnMode
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2._ExitRandomBtnMode
    L1_2(L2_2)
  end
  L1_2 = hasdestroy
  L2_2 = A0_2._redDotIns
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = Module
    L1_2 = L1_2.ReddotTrie
    L2_2 = L1_2
    L1_2 = L1_2.UnRegisterDynamicReddot
    L3_2 = EReddotTrieObserverType
    L3_2 = L3_2.Collection
    L4_2 = ECollectionDynamicDataType
    L4_2 = L4_2.WeaponSkin
    L5_2 = A0_2._redDotIns
    L1_2(L2_2, L3_2, L4_2, L5_2)
  end
  A0_2._redDotIns = nil
  L2_2 = A0_2
  L1_2 = A0_2.RemoveAllLuaEvent
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurPropSlotSubType
  L3_2 = 0
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurSelectedSlot
  L3_2 = nil
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurOperaAssemblySelectionDataIdx
  L3_2 = nil
  L1_2(L2_2, L3_2)
  L1_2 = Facade
  L1_2 = L1_2.UIManager
  L2_2 = L1_2
  L1_2 = L1_2.ClearSubUIByParent
  L3_2 = A0_2
  L4_2 = A0_2._wtDropdownRoot
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = Facade
  L1_2 = L1_2.UIManager
  L2_2 = L1_2
  L1_2 = L1_2.ClearSubUIByParent
  L3_2 = A0_2
  L4_2 = A0_2._wtUpBtnRoot
  L1_2(L2_2, L3_2, L4_2)
end

L24_1.OnClose = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.InitData_OnActivate
  L1_2(L2_2)
end

L24_1.OnActivate = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.InitData_OnShowBegin
  L1_2(L2_2)
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2._EnableNavigation
    L3_2 = true
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2._InitShortcuts
    L1_2(L2_2)
  end
end

L24_1.OnShowBegin = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._wtPresetDownBoxInsId
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.ClosePresetDownBox
    L1_2(L2_2)
    L1_2 = Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.RemoveSubUI
    L3_2 = A0_2
    L4_2 = UIName2ID
    L4_2 = L4_2.CommonItemViewDropDownBox
    L5_2 = A0_2._wtPresetDownBoxInsId
    L1_2(L2_2, L3_2, L4_2, L5_2)
    A0_2._wtPresetDownBoxInsId = nil
  end
  L1_2 = A0_2._wtWaterFallList
  L2_2 = L1_2
  L1_2 = L1_2.RecycleAllItem
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.RestoreData_OnDeactivate
  L1_2(L2_2)
end

L24_1.OnDeactivate = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.RestoreData_OnHideBegin
  L1_2(L2_2)
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2._EnableNavigation
    L3_2 = false
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2._RemoveShortcuts
    L1_2(L2_2)
  end
  L1_2 = Facade
  L1_2 = L1_2.HallSceneManager
  L2_2 = L1_2
  L1_2 = L1_2.GetSceneCtrlBySubStage
  L3_2 = ESubStage
  L3_2 = L3_2.MainFlowLobby
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = isvalid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.activeHandle
    if L2_2 then
      L2_2 = L1_2.OnWindowActive
      L3_2 = L2_2
      L2_2 = L2_2.Remove
      L4_2 = A0_2.activeHandle
      L2_2(L3_2, L4_2)
      A0_2.activeHandle = nil
    end
  end
end

L24_1.OnHideBegin = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.RegisterEventListeners
  L1_2(L2_2)
  A0_2._bClose = false
  A0_2._bUpdatingRandomPool = false
  L2_2 = A0_2
  L1_2 = A0_2.InitBySlotClicked
  L3_2 = A0_2._curProcessSlotType
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurOperaAssemblySelectionDataIdx
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.DoSelectCommonItem
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = Module
  L2_2 = L2_2.CommonBar
  L3_2 = L2_2
  L2_2 = L2_2.SetTopBarVisible
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = Module
  L2_2 = L2_2.CommonBar
  L3_2 = L2_2
  L2_2 = L2_2.SetCurrencyVisible
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L24_1.InitData_OnShowBegin = L42_1

function L42_1(A0_2)
  local L1_2
end

L24_1.InitData_OnActivate = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.UnRegisterEventListeners
  L1_2(L2_2)
  L1_2 = A0_2._wtBulletPopView
  if L1_2 then
    L1_2 = A0_2._wtBulletPopView
    L2_2 = L1_2
    L1_2 = L1_2.Collapsed
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2._RemoveWeaponBoxBtn
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2._RemoveWeaponLvBtn
  L1_2(L2_2)
  A0_2._bClose = true
  L1_2 = A0_2._wtImportSchemeCanvas
  L2_2 = L1_2
  L1_2 = L1_2.Collapsed
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurSelectedSlot
  L3_2 = nil
  L1_2(L2_2, L3_2)
end

L24_1.RestoreData_OnHideBegin = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.cacheSubIdx = 1
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurSelectSkinID
  L3_2 = nil
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurPropSlotSubType
  L3_2 = 0
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurSelectedSlot
  L3_2 = nil
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurOperaAssemblySelectionDataIdx
  L3_2 = nil
  L1_2(L2_2, L3_2)
end

L24_1.RestoreData_OnDeactivate = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Config
  L1_2 = L1_2.evtOnAssemblySelectionMPMainShow
  L2_2 = L1_2
  L1_2 = L1_2.Invoke
  L3_2 = A0_2._curProcessSlotType
  L1_2(L2_2, L3_2)
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    L1_2 = UIUtil
    L1_2 = L1_2.AddScrollBoxClickStopScroll
    L2_2 = A0_2._wtWaterFallList
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    A0_2._buttonDownHandle = L1_2
  end
  L1_2 = Module
  L1_2 = L1_2.Gunsmith
  L2_2 = L1_2
  L1_2 = L1_2.TryParseShareCodeByClipboard
  L3_2 = ESlotGroup
  L3_2 = L3_2.MPApply
  L1_2(L2_2, L3_2)
end

L24_1.OnShow = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Config
  L1_2 = L1_2.evtOnAssemblySelectionMPMainHide
  L2_2 = L1_2
  L1_2 = L1_2.Invoke
  L1_2(L2_2)
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    L1_2 = A0_2._buttonDownHandle
    if L1_2 then
      L1_2 = UIUtil
      L1_2 = L1_2.RemoveScrollBoxClickStopScroll
      L2_2 = A0_2._buttonDownHandle
      L1_2(L2_2)
      A0_2._buttonDownHandle = nil
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.ReleaseTimer
  L1_2(L2_2)
end

L24_1.OnHide = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = setdefault
  L4_2 = A2_2
  L5_2 = ESlotGroup
  L5_2 = L5_2.Player
  L3_2 = L3_2(L4_2, L5_2)
  A2_2 = L3_2
  A0_2._curProcessSlotType = A1_2
  A0_2._curProcessSlotGroup = A2_2
  L3_2 = Module
  L3_2 = L3_2.CommonBar
  L4_2 = L3_2
  L3_2 = L3_2.RegStackUITopBarTitle
  L5_2 = A0_2
  L6_2 = string
  L6_2 = L6_2.format
  L7_2 = _UPVALUE1_.Loc
  L7_2 = L7_2.SelectTitle
  L8_2 = Module
  L8_2 = L8_2.Inventory
  L8_2 = L8_2.Config
  L8_2 = L8_2.SlotNameMapping
  L9_2 = Server
  L9_2 = L9_2.InventoryServer
  L10_2 = L9_2
  L9_2 = L9_2.GetSlot
  L11_2 = A0_2._curProcessSlotType
  L12_2 = A0_2._curProcessSlotGroup
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L9_2 = L9_2.SlotType
  L8_2 = L8_2[L9_2]
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

L24_1.OnInitExtraData = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.WBP_AssemblyFirearmsMain_in
  if A1_2 == L2_2 then
    L2_2 = _UPVALUE0_.evtSelectionEquipMainOpenFinish
    L3_2 = L2_2
    L2_2 = L2_2.Invoke
    L2_2(L3_2)
  end
end

L24_1.OnAnimFinished = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._wtBtnPan1
  L2_2 = L1_2
  L1_2 = L1_2.SelfHitTestInvisible
  L1_2(L2_2)
end

L24_1.OnMPPresetPageChanged = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetAssemblySelectionDataList
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L24_1._OnGetItemCount = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Field
  L4_2 = L3_2
  L3_2 = L3_2.GetAssemblySelectionDataList
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[A1_2]
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.Visible
    L5_2(L6_2)
    L6_2 = A2_2
    L5_2 = A2_2.InitSelectionData
    L7_2 = L4_2
    L8_2 = A1_2
    L9_2 = ESlotGroup
    L9_2 = L9_2.MPApply
    L10_2 = A0_2._onWidgetClickedCB
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = IsHD
    L5_2 = L5_2()
    if L5_2 then
      L5_2 = A0_2._bFocusWaterFallNavGroup
      if L5_2 then
        L5_2 = Module
        L5_2 = L5_2.ArmedForce
        L5_2 = L5_2.Field
        L6_2 = L5_2
        L5_2 = L5_2.GetCurOperaAssemblySelectionDataIdx
        L5_2 = L5_2(L6_2)
        if A1_2 == L5_2 then
          L6_2 = _UPVALUE1_.SetUserFocusToWidget
          L7_2 = A2_2
          L8_2 = true
          L6_2(L7_2, L8_2)
        end
      end
    end
  else
    L6_2 = A2_2
    L5_2 = A2_2.Collapsed
    L5_2(L6_2)
  end
end

L24_1._OnProcessItemWidget = L42_1

function L42_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = A0_2._wtNavGroup
    if A1_2 == L2_2 then
      A0_2._bFocusWaterFallNavGroup = true
    end
  end
end

L24_1.OnNavGroupFocusReceivedEvent = L42_1

function L42_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = A0_2._wtNavGroup
    if A1_2 == L2_2 then
      A0_2._bFocusWaterFallNavGroup = false
    end
  end
end

L24_1.OnNavGroupFocusLostEvent = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = _UPVALUE0_
  L2_2 = "AssemblySelectionMPMain:OnGameFronted 应用被激活（回到前台）"
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.Gunsmith
  L2_2 = L1_2
  L1_2 = L1_2.TryParseShareCodeByClipboard
  L3_2 = ESlotGroup
  L3_2 = L3_2.MPApply
  L1_2(L2_2, L3_2)
end

L24_1.OnGameFronted = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetAssemblySelectionDataList
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Field
  L4_2 = L3_2
  L3_2 = L3_2.GetCurSelectedSlot
  L3_2 = L3_2(L4_2)
  if not (0 < L2_2) or L3_2 ~= nil then
  else
  end
end

L24_1._OnProcessItemsUpdateFinished = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._wtWaterFallList
  L2_2 = L1_2
  L1_2 = L1_2.RefreshAllItems
  L1_2(L2_2)
end

L24_1.RefreshAllItems = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.RefreshAllItems
  L1_2(L2_2)
end

L24_1._OnRandomSkinPoolChanged = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Timer
  L1_2 = L1_2.DelayCall
  L2_2 = 0
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._wtWaterFallList
    L1_3 = L0_3
    L0_3 = L0_3.RefreshAllItems
    L0_3(L1_3)
    L0_3 = Module
    L0_3 = L0_3.ArmedForce
    L0_3 = L0_3.Field
    L1_3 = L0_3
    L0_3 = L0_3.GetCurOperaAssemblySelectionDataIdx
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.DoSelectCommonItem
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
    end
  end
  
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
end

L24_1.OnArmedPropSkinUpdate = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2._InternalSetDownloadPanel
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.SetRenderOpacity
  L3_2 = 0
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.SetRenderOpacity
  L3_2 = 0
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetAssemblySelectionDataList
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = next
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
  end
  else
    L2_2 = Facade
    L2_2 = L2_2.HallSceneManager
    L3_2 = L2_2
    L2_2 = L2_2.CallSceneCtrlFunctionBySubstage
    L4_2 = ESubStage
    L4_2 = L4_2.HallMain
    L5_2 = "ResetDisplayItem"
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = Facade
    L2_2 = L2_2.HallSceneManager
    L3_2 = L2_2
    L2_2 = L2_2.CallSceneCtrlFunctionBySubstage
    L4_2 = ESubStage
    L4_2 = L4_2.HallMain
    L5_2 = "ResetDisplayWeapon"
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A0_2._wtBtnPan1
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtBtnPan2
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtItemViewStreamline
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
  end
  L2_2 = Timer
  L2_2 = L2_2.DelayCall
  L3_2 = 0
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2._wtWaterFallList
    L1_3 = L0_3
    L0_3 = L0_3.RefreshAllItems
    L0_3(L1_3)
  end
  
  L5_2 = A0_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Field
  L3_2 = L2_2
  L2_2 = L2_2.GetCurPropSlotSubType
  L2_2 = L2_2(L3_2)
  L3_2 = nil
  L4_2 = _UPVALUE1_.IsMPArmedForceSlotType
  L5_2 = A0_2._curProcessSlotType
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = Timer
    L4_2 = L4_2.DelayCall
    L5_2 = 0.02
    
    function L6_2(A0_3)
      local L1_3, L2_3
      L2_3 = A0_3
      L1_3 = A0_3.SelectFirstItem
      L1_3(L2_3)
    end
    
    L7_2 = A0_2
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = Timer
    L4_2 = L4_2.DelayCall
    L5_2 = 0.02
    
    function L6_2(A0_3)
      local L1_3, L2_3
      L2_3 = A0_3
      L1_3 = A0_3.SelectFirstItem
      L1_3(L2_3)
    end
    
    L7_2 = A0_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L24_1.OnAssemblySelectionDataListGenerated = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = setdefault
  L3_2 = A1_2
  L4_2 = false
  L2_2 = L2_2(L3_2, L4_2)
  A1_2 = L2_2
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Field
  L3_2 = L2_2
  L2_2 = L2_2.GetCurSelectedSlot
  L2_2 = L2_2(L3_2)
  if L2_2 == nil then
    return
  end
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Field
  L4_2 = L3_2
  L3_2 = L3_2.GetAssemblySelectionDataList
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = #L3_2
    if L4_2 == 0 then
      L5_2 = A0_2
      L4_2 = A0_2._InternalSetDownloadPanel
      L6_2 = false
      L4_2(L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2.DoSelectCommonItem
      L6_2 = -1
      L4_2(L5_2, L6_2)
    else
      L4_2 = _UPVALUE1_.IsMPArmedForceSlotType
      L5_2 = A0_2._curProcessSlotType
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.DoSelectCommonItem
        L6_2 = 1
        L4_2(L5_2, L6_2)
      else
        L4_2 = A0_2._curProcessSlot
        L5_2 = L4_2
        L4_2 = L4_2.GetEquipItem
        L4_2 = L4_2(L5_2)
        if not L4_2 then
          L4_2 = L3_2[1]
          L5_2 = L4_2
          L4_2 = L4_2.GetIsDeposData
          L4_2 = L4_2(L5_2)
          if L4_2 then
            L4_2 = _UPVALUE1_.IsMpWeaponSlotType
            L5_2 = A0_2._curProcessSlot
            L5_2 = L5_2.SlotType
            L4_2 = L4_2(L5_2)
            if L4_2 then
              L4_2 = L3_2[1]
              L5_2 = L4_2
              L4_2 = L4_2.GetRepresentativeItem
              L4_2 = L4_2(L5_2)
              L5_2 = L4_2
              L4_2 = L4_2.IsEquipped
              L4_2 = L4_2(L5_2)
              if L4_2 then
                L4_2 = #L3_2
                if 2 <= L4_2 then
                  L4_2 = _UPVALUE2_
                  L5_2 = "AssemblySelectionMPMain:SelectFirstItem 命中规则选中第二条"
                  L4_2(L5_2)
                  L5_2 = A0_2
                  L4_2 = A0_2.DoSelectCommonItem
                  L6_2 = 2
                  L4_2(L5_2, L6_2)
              end
            end
          end
        end
        else
          L4_2 = Module
          L4_2 = L4_2.ArmedForce
          L4_2 = L4_2.Field
          L5_2 = L4_2
          L4_2 = L4_2.GetCurOperaAssemblySelectionDataIdx
          L4_2 = L4_2(L5_2)
          if not A1_2 and L4_2 and 0 < L4_2 then
            L5_2 = #L3_2
            if L4_2 <= L5_2 then
              L6_2 = A0_2
              L5_2 = A0_2.DoSelectCommonItem
              L7_2 = L4_2
              L5_2(L6_2, L7_2)
              return
            end
          end
          L6_2 = A0_2
          L5_2 = A0_2.DoSelectCommonItem
          L7_2 = 1
          L5_2(L6_2, L7_2)
        end
      end
    end
  else
    L5_2 = A0_2
    L4_2 = A0_2._InternalSetDownloadPanel
    L6_2 = false
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.DoSelectCommonItem
    L6_2 = -1
    L4_2(L5_2, L6_2)
  end
end

L24_1.SelectFirstItem = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurPropSlotSubType
  L3_2 = 0
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.SetCurOperaAssemblySelectionDataIdx
  L3_2 = nil
  L1_2(L2_2, L3_2)
  A0_2.cacheSubIdx = 1
end

L24_1.OnParseCodeEquipItemChanged = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.InitBySlotClicked
  L3_2 = A0_2._curProcessSlotType
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurOperaAssemblySelectionDataIdx
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.DoSelectCommonItem
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L24_1.OnMeleeWeaponDataChanged = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.InitBySlotClicked
  L3_2 = A0_2._curProcessSlotType
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RefreshAllItems
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurOperaAssemblySelectionDataIdx
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.DoSelectCommonItem
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L24_1._OnDownloadeFinishedCheck = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Server
  L2_2 = L2_2.InventoryServer
  L3_2 = L2_2
  L2_2 = L2_2.GetSlot
  L4_2 = A1_2
  L5_2 = A0_2._curProcessSlotGroup
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Field
  L4_2 = L3_2
  L3_2 = L3_2.SetCurSelectedSlot
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  A0_2._curProcessSlot = L2_2
  A0_2._selectedItemSlotType = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.InitOperationTypeBySlot
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.InitSubTabsBySlot
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L24_1.InitBySlotClicked = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Field
  L3_2 = L2_2
  L2_2 = L2_2.SetCurOperationType
  L4_2 = _UPVALUE1_.ESelectionOperationType
  L4_2 = L4_2.Single
  L2_2(L3_2, L4_2)
end

L24_1.InitOperationTypeBySlot = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.IsWeaponSlot
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = _UPVALUE1_.IsMainWeaponSlotType
      L3_2 = A1_2.SlotType
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.Bp_SetType
        L4_2 = 0
        L2_2(L3_2, L4_2)
    end
  end
  else
    L3_2 = A0_2
    L2_2 = A0_2.Bp_SetType
    L4_2 = 1
    L2_2(L3_2, L4_2)
  end
  L2_2 = _UPVALUE1_.IsMpWeaponSlotType
  L3_2 = A1_2.SlotType
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = nil
    L3_2 = nil
    L4_2 = nil
    L5_2 = nil
    L6_2 = A1_2.SlotType
    L7_2 = ESlotType
    L7_2 = L7_2.MP_MainWeapon
    if L6_2 == L7_2 then
      function L6_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        
        L1_3 = _UPVALUE0_.TabWeaponTypeList
        L1_3 = L1_3[A0_3]
        if not L1_3 then
          L1_3 = 0
        end
        L2_3 = _UPVALUE1_.CheckIsFitCurMPRuleListEmpty
        L3_3 = A0_2._curProcessSlot
        L4_3 = L1_3
        L2_3 = L2_3(L3_3, L4_3)
        L2_3 = not L2_3
        return L2_3
      end
      
      L2_2 = L6_2
    else
      function L6_2(A0_3)
        local L1_3, L2_3
        
        L1_3 = _UPVALUE0_.TabWeaponTypeList
        L1_3 = L1_3[A0_3]
        if not L1_3 then
          L1_3 = 0
        end
        L2_3 = L1_3 == 0
        return L2_3
      end
      
      L2_2 = L6_2
    end
    L6_2 = _UPVALUE4_.GenTabListWithAll
    L7_2 = L2_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L5_2 = L8_2
    L4_2 = L7_2
    L3_2 = L6_2
    L6_2 = 1
    L7_2 = Module
    L7_2 = L7_2.ArmedForce
    L7_2 = L7_2.Field
    L8_2 = L7_2
    L7_2 = L7_2.GetCurPropSlotSubType
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = table
      L8_2 = L8_2.find
      L9_2 = L5_2
      
      function L10_2(A0_3, A1_3)
        local L2_3
        L2_3 = _UPVALUE0_
        L2_3 = A0_3 == L2_3
        return L2_3
      end
      
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      if L9_2 then
        L6_2 = L9_2
      end
    end
    A0_2._realWeaponTypeList = L5_2
    L8_2 = Module
    L8_2 = L8_2.CommonBar
    L9_2 = L8_2
    L8_2 = L8_2.RegStackUITopBarTabGroupRegInfo
    L10_2 = A0_2
    L11_2 = {}
    L11_2.tabTxtList = L3_2
    L11_2.imgPathList = L4_2
    L12_2 = SafeCallBack
    L13_2 = A0_2._OnMainTabClicked
    L14_2 = A0_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.fCallbackIns = L12_2
    L12_2 = FVector2D
    L13_2 = 1904
    L14_2 = 96
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.tabGroupSize = L12_2
    L12_2 = _UPVALUE5_
    L13_2 = 0
    L14_2 = 0
    L15_2 = 16
    L16_2 = 0
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L11_2.tabSpaceMargin = L12_2
    L12_2 = A0_2.cacheSubIdx
    L11_2.defalutIdx = L12_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = A0_2._wtDFCommonButtonV3S1InsId
    if L8_2 == nil then
      L9_2 = A0_2
      L8_2 = A0_2._OnCreateWeaponLvBtn
      L8_2(L9_2)
    end
    L8_2 = A0_2._wtPresetDownBoxInsId
    if L8_2 == nil then
      L9_2 = A0_2
      L8_2 = A0_2._OnCreateWeaponBoxBtn
      L8_2(L9_2)
    end
  else
    L2_2 = Module
    L2_2 = L2_2.CommonBar
    L3_2 = L2_2
    L2_2 = L2_2.RegStackUITopBarTabGroupRegInfo
    L4_2 = A0_2
    L5_2 = {}
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = {}
    A0_2._realWeaponTypeList = L2_2
    L3_2 = A0_2
    L2_2 = A0_2._OnMainTabClicked
    L4_2 = 0
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.TryVisibleImportScheme
  L2_2(L3_2)
end

L24_1.InitSubTabsBySlot = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2._RemoveWeaponLvBtn
  L1_2(L2_2)
  L1_2 = _UPVALUE0_
  L2_2 = L1_2
  L1_2 = L1_2.NewIns
  L3_2 = 0
  L4_2 = ""
  L5_2 = true
  L6_2 = _UPVALUE1_.UnlockIcon
  L7_2 = true
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = Facade
  L2_2 = L2_2.UIManager
  L3_2 = L2_2
  L2_2 = L2_2.AddSubUI
  L4_2 = A0_2
  L5_2 = UIName2ID
  L5_2 = L5_2.DFCommonButtonV3S1
  L6_2 = A0_2._wtUpBtnRoot
  L7_2 = nil
  L8_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2._wtUpBtnCanvasRoot
  L5_2 = L4_2
  L4_2 = L4_2.SetVisibility
  L6_2 = ESlateVisibility
  L6_2 = L6_2.SelfHitTestInvisible
  L4_2(L5_2, L6_2)
  A0_2._wtDFCommonButtonV3S1InsId = L3_2
  L4_2 = getfromweak
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.AsyncSetImageIconPathAllState
    L7_2 = _UPVALUE1_.AllIcon
    L7_2 = L7_2.UpgradIconPath
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
    L4_2.Size = 1
    L6_2 = L4_2
    L5_2 = L4_2.RemoveEvent
    L7_2 = "OnClicked"
    L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L5_2 = L4_2.RemoveEvent
    L7_2 = "OnDeClicked"
    L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L5_2 = L4_2.Event
    L7_2 = "OnClicked"
    L8_2 = A0_2._OnUpgradeBtnClicked
    L9_2 = A0_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L6_2 = L4_2
    L5_2 = L4_2.Event
    L7_2 = "OnDeClicked"
    L8_2 = A0_2._OnUpgradeBtnClicked
    L9_2 = A0_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = IsHD
    L5_2 = L5_2()
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.RemoveEvent
      L7_2 = "OnFocusReceivedEvent"
      L5_2(L6_2, L7_2)
      L6_2 = L4_2
      L5_2 = L4_2.RemoveEvent
      L7_2 = "OnFocusLostEvent"
      L5_2(L6_2, L7_2)
      L6_2 = L4_2
      L5_2 = L4_2.Event
      L7_2 = "OnFocusReceivedEvent"
      L8_2 = A0_2._OnUpgradeBtnFocusReceived
      L9_2 = A0_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
      L6_2 = L4_2
      L5_2 = L4_2.Event
      L7_2 = "OnFocusLostEvent"
      L8_2 = A0_2._OnUpgradeBtnFocusLost
      L9_2 = A0_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
    end
    L5_2 = IsHD
    L5_2 = L5_2()
    if L5_2 then
      L5_2 = A0_2._Upgrage
      if not L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.AddInputActionBinding
        L7_2 = "Assembly_Upgrage_Gamepad"
        L8_2 = EInputEvent
        L8_2 = L8_2.IE_Pressed
        L9_2 = A0_2._OnUpgradeBtnClicked
        L10_2 = A0_2
        L11_2 = EDisplayInputActionPriority
        L11_2 = L11_2.UI_Stack
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
        A0_2._Upgrage = L5_2
        L6_2 = L4_2
        L5_2 = L4_2.SetDisplayInputAction
        L7_2 = "Assembly_Upgrage_Gamepad"
        L8_2 = true
        L9_2 = nil
        L10_2 = true
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
      end
    end
  end
end

L24_1._OnCreateWeaponLvBtn = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._wtUpBtnCanvasRoot
  L2_2 = L1_2
  L1_2 = L1_2.SetVisibility
  L3_2 = ESlateVisibility
  L3_2 = L3_2.Collapsed
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._wtDFCommonButtonV3S1InsId
  if L1_2 then
    L1_2 = Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.RemoveSubUI
    L3_2 = A0_2
    L4_2 = UIName2ID
    L4_2 = L4_2.DFCommonButtonV3S1
    L5_2 = A0_2._wtDFCommonButtonV3S1InsId
    L1_2(L2_2, L3_2, L4_2, L5_2)
    A0_2._wtDFCommonButtonV3S1InsId = nil
  end
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = A0_2._Upgrage
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.RemoveInputActionBinding
      L3_2 = A0_2._Upgrage
      L1_2(L2_2, L3_2)
      A0_2._Upgrage = nil
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2._OnUpgradeBtnFocusLost
  L1_2(L2_2)
end

L24_1._RemoveWeaponLvBtn = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2._RemoveWeaponBoxBtn
  L1_2(L2_2)
  L1_2 = Facade
  L1_2 = L1_2.UIManager
  L2_2 = L1_2
  L1_2 = L1_2.AddSubUI
  L3_2 = A0_2
  L4_2 = UIName2ID
  L4_2 = L4_2.CommonItemViewDropDownBox
  L5_2 = A0_2._wtDropdownRoot
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2._wtPresetDownBoxInsId = L2_2
  L3_2 = getfromweak
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = Module
    L5_2 = L5_2.ArmedForce
    L5_2 = L5_2.Config
    L5_2 = L5_2.Loc
    L5_2 = L5_2.DropDownBoxTitle
    L4_2.tabName = L5_2
    L5_2 = UIName2ID
    L5_2 = L5_2.CommonItemViewDropDownItem
    L4_2.subUINavID = L5_2
    L4_2.caller = A0_2
    L5_2 = A0_2.OnGetPresetCount
    L4_2.fOnGetPresetCount = L5_2
    L5_2 = A0_2.OnPresetProcessTabItemWidget
    L4_2.fOnPresetProcessTabItemWidget = L5_2
    L5_2 = A0_2.OnCheckedBoxStateChangedNative
    L4_2.fOnCheckedBoxStateChangedNative = L5_2
    L6_2 = L3_2
    L5_2 = L3_2.InitDownBox
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = IsHD
    L5_2 = L5_2()
    if L5_2 then
      L6_2 = L3_2
      L5_2 = L3_2.EnableDropDownShortcut
      L7_2 = true
      L5_2(L6_2, L7_2)
      L6_2 = L3_2
      L5_2 = L3_2.RemoveEvent
      L7_2 = "OnFocusReceivedEvent"
      L5_2(L6_2, L7_2)
      L6_2 = L3_2
      L5_2 = L3_2.RemoveEvent
      L7_2 = "OnFocusLostEvent"
      L5_2(L6_2, L7_2)
      L6_2 = L3_2
      L5_2 = L3_2.Event
      L7_2 = "OnFocusReceivedEvent"
      L8_2 = A0_2._EnbalePresetDownBoxFocus
      L9_2 = A0_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
      L6_2 = L3_2
      L5_2 = L3_2.Event
      L7_2 = "OnFocusLostEvent"
      L8_2 = A0_2._DisablePresetDownBoxFocus
      L9_2 = A0_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
    end
  end
end

L24_1._OnCreateWeaponBoxBtn = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._wtPresetDownBoxInsId
  if L1_2 then
    L1_2 = Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.RemoveSubUI
    L3_2 = A0_2
    L4_2 = UIName2ID
    L4_2 = L4_2.CommonItemViewDropDownBox
    L5_2 = A0_2._wtPresetDownBoxInsId
    L1_2(L2_2, L3_2, L4_2, L5_2)
    A0_2._wtPresetDownBoxInsId = nil
  end
end

L24_1._RemoveWeaponBoxBtn = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.GetRepresentativeItem
    L2_2 = L2_2(L3_2)
    L4_2 = L1_2
    L3_2 = L1_2.CheckIsLocked
    L3_2 = L3_2(L4_2)
    if L2_2 and not L3_2 then
      L5_2 = L2_2
      L4_2 = L2_2.GetFeature
      L6_2 = EFeatureType
      L6_2 = L6_2.Weapon
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 ~= nil then
        L5_2 = _UPVALUE1_.IsMpWeaponSlotType
        L6_2 = A0_2._curProcessSlotType
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = A0_2._wtDFCommonButtonV3S1InsId
          if L5_2 == nil then
            L6_2 = A0_2
            L5_2 = A0_2._OnCreateWeaponLvBtn
            L5_2(L6_2)
          end
          L5_2 = A0_2._wtPresetDownBoxInsId
          if L5_2 == nil then
            L6_2 = A0_2
            L5_2 = A0_2._OnCreateWeaponBoxBtn
            L5_2(L6_2)
          end
          L5_2 = Facade
          L5_2 = L5_2.UIManager
          L6_2 = L5_2
          L5_2 = L5_2.GetSubUI
          L7_2 = A0_2
          L8_2 = UIName2ID
          L8_2 = L8_2.DFCommonButtonV3S1
          L9_2 = A0_2._wtDFCommonButtonV3S1InsId
          L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
          L7_2 = getfromweak
          L8_2 = L5_2
          L7_2 = L7_2(L8_2)
          if L7_2 then
            L9_2 = L4_2
            L8_2 = L4_2.GetWeaponLevel
            L8_2 = L8_2(L9_2)
            L9_2 = StringUtil
            L9_2 = L9_2.SequentialFormat
            L10_2 = _UPVALUE2_.Loc
            L10_2 = L10_2.CurLvText
            L11_2 = L8_2 or L11_2
            if not L8_2 then
              L11_2 = 1
            end
            L9_2 = L9_2(L10_2, L11_2)
            L10_2 = Module
            L10_2 = L10_2.ArmedForce
            L10_2 = L10_2.Field
            L11_2 = L10_2
            L10_2 = L10_2.GetCurAssemblySelectionData
            L10_2 = L10_2(L11_2)
            L11_2 = false
            if L10_2 then
              L13_2 = L10_2
              L12_2 = L10_2.GetRepresentativeItem
              L12_2 = L12_2(L13_2)
              if L12_2 then
                L13_2 = Server
                L13_2 = L13_2.WeaponAssemblyServer
                L14_2 = L13_2
                L13_2 = L13_2.GetWeaponLevelUnLockData
                L15_2 = L12_2.id
                L13_2 = L13_2(L14_2, L15_2)
                if L13_2 and L8_2 then
                  L14_2 = L13_2[L8_2]
                  if L14_2 then
                    L15_2 = L14_2.Exp
                    if L15_2 == 0 then
                      L15_2 = _UPVALUE2_.Loc
                      L9_2 = L15_2.MaxLvText
                      L11_2 = true
                  end
                  else
                    L11_2 = false
                  end
                  L16_2 = L7_2
                  L15_2 = L7_2.SetIsShowIcon
                  L17_2 = false
                  L15_2(L16_2, L17_2)
                end
              end
            end
            L13_2 = L7_2
            L12_2 = L7_2.Visible
            L12_2(L13_2)
            L13_2 = L7_2
            L12_2 = L7_2.SetMainTitle
            L14_2 = L9_2
            L12_2(L13_2, L14_2)
            L13_2 = A0_2
            L12_2 = A0_2._KillingRisingStar
            L14_2 = L7_2
            L15_2 = L2_2
            L16_2 = L11_2
            L12_2(L13_2, L14_2, L15_2, L16_2)
          end
      end
      else
        L5_2 = A0_2._wtDFCommonButtonV3S1InsId
        if L5_2 then
          L6_2 = A0_2
          L5_2 = A0_2._RemoveWeaponLvBtn
          L5_2(L6_2)
        end
        L5_2 = A0_2._wtPresetDownBoxInsId
        if L5_2 then
          L6_2 = A0_2
          L5_2 = A0_2._RemoveWeaponBoxBtn
          L5_2(L6_2)
        end
      end
    else
      L4_2 = A0_2._wtDFCommonButtonV3S1InsId
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2._RemoveWeaponLvBtn
        L4_2(L5_2)
      end
      L4_2 = A0_2._wtPresetDownBoxInsId
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2._RemoveWeaponBoxBtn
        L4_2(L5_2)
      end
    end
  else
    L2_2 = A0_2._wtDFCommonButtonV3S1InsId
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2._RemoveWeaponLvBtn
      L2_2(L3_2)
    end
    L2_2 = A0_2._wtPresetDownBoxInsId
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2._RemoveWeaponBoxBtn
      L2_2(L3_2)
    end
  end
end

L24_1.OnFreshWeaponLvBtn = L42_1

function L42_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A1_2 and A3_2 and A2_2 then
    L5_2 = A2_2
    L4_2 = A2_2.GetFeature
    L6_2 = EFeatureType
    L6_2 = L6_2.Weapon
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.GetStarNum
      L5_2 = L5_2(L6_2)
      if L5_2 == 0 then
        return
      end
      L7_2 = A1_2
      L6_2 = A1_2.SetMainTitle
      L8_2 = L5_2 or L8_2
      if not L5_2 then
        L8_2 = ""
      end
      L6_2(L7_2, L8_2)
      L7_2 = A1_2
      L6_2 = A1_2.AsyncSetImageIconPathAllState
      L8_2 = Module
      L8_2 = L8_2.Gunsmith
      L8_2 = L8_2.Config
      L8_2 = L8_2.IconPaths
      L8_2 = L8_2[1]
      L9_2 = true
      L6_2(L7_2, L8_2, L9_2)
      L7_2 = A1_2
      L6_2 = A1_2.SetIsShowIcon
      L8_2 = true
      L6_2(L7_2, L8_2)
      L6_2 = A1_2.wtCommonBtn
      if L6_2 then
        L6_2 = A1_2.wtCommonBtn
        L6_2 = L6_2.DFImageSizeBox
        if L6_2 then
          L6_2 = Module
          L6_2 = L6_2.Gunsmith
          L6_2 = L6_2.Config
          L6_2 = L6_2.IconPaths
          L6_2 = L6_2[1]
          if L6_2 ~= nil then
            L6_2 = A1_2.wtCommonBtn
            L6_2 = L6_2.DFImageSizeBox
            L7_2 = L6_2
            L6_2 = L6_2.Visible
            L6_2(L7_2)
          else
            L6_2 = A1_2.wtCommonBtn
            L6_2 = L6_2.DFImageSizeBox
            L7_2 = L6_2
            L6_2 = L6_2.Collapsed
            L6_2(L7_2)
          end
        end
      end
    end
  end
end

L24_1._KillingRisingStar = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.cacheSubIdx
  if L3_2 then
    L3_2 = A0_2.cacheSubIdx
    if L3_2 ~= A1_2 then
      L3_2 = Module
      L3_2 = L3_2.ArmedForce
      L3_2 = L3_2.Field
      L4_2 = L3_2
      L3_2 = L3_2.SetCurOperaAssemblySelectionDataIdx
      L5_2 = nil
      L3_2(L4_2, L5_2)
    end
  end
  if A1_2 == 0 then
    A0_2.cacheSubIdx = 1
  else
    A0_2.cacheSubIdx = A1_2
  end
  L3_2 = A0_2._realWeaponTypeList
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = 0
  end
  L5_2 = A0_2
  L4_2 = A0_2.InitDataBySlotClicked
  L6_2 = A0_2._curProcessSlot
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = IsHD
  L4_2 = L4_2()
  if L4_2 then
    L4_2 = Timer
    L4_2 = L4_2.DelayCall
    L5_2 = 0
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = _UPVALUE0_.TryFocusDefaultWidgetByGroup
      L1_3 = A0_2._wtNavGroup
      L0_3(L1_3)
    end
    
    L4_2(L5_2, L6_2)
  end
end

L24_1._OnMainTabClicked = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = _UPVALUE0_.IsMpWeaponSlotType
  L4_2 = A0_2._curProcessSlotType
  L3_2 = L3_2(L4_2)
  L4_2 = _UPVALUE1_.GenMPSelectionDataList
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = Server
  L7_2 = L7_2.ArmedForceServer
  L8_2 = L7_2
  L7_2 = L7_2.GetCurSlotGroupId
  L7_2 = L7_2(L8_2)
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = L0_1
  L6_2 = "AssemblySelectionMPMain:InitDataBySlotClicked selectionDataList num="
  if L4_2 then
    L7_2 = table
    L7_2 = L7_2.nums
    L8_2 = L4_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_24
    end
  end
  L7_2 = 0
  ::lbl_24::
  L5_2(L6_2, L7_2)
  L5_2 = Module
  L5_2 = L5_2.ArmedForce
  L5_2 = L5_2.Field
  L6_2 = L5_2
  L5_2 = L5_2.SetAssemblySelectionDataList
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L24_1.InitDataBySlotClicked = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = print
  L3_2 = "AssemblySelectionMPMain:OnWidgetClicked"
  L4_2 = Module
  L4_2 = L4_2.ArmedForce
  L4_2 = L4_2.Field
  L5_2 = L4_2
  L4_2 = L4_2.GetCurOperaAssemblySelectionDataIdx
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Field
  L3_2 = L2_2
  L2_2 = L2_2.GetCurOperaAssemblySelectionDataIdx
  L2_2 = L2_2(L3_2)
  if L2_2 == A1_2 then
    L2_2 = Module
    L2_2 = L2_2.ArmedForce
    L2_2 = L2_2.Field
    L3_2 = L2_2
    L2_2 = L2_2.GetCurPropSlotSubType
    L2_2 = L2_2(L3_2)
    if L2_2 == 0 then
      goto lbl_34
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.DoSelectCommonItem
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Module
  L2_2 = L2_2.Guide
  L2_2 = L2_2.Config
  L2_2 = L2_2.EGuideEvent
  L2_2 = L2_2.evtGuideClick
  L3_2 = L2_2
  L2_2 = L2_2.Invoke
  L2_2(L3_2)
  ::lbl_34::
end

L24_1.OnWidgetClicked = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._wtDFCommonButtonV3S1InsId
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2._RemoveWeaponLvBtn
    L2_2(L3_2)
  end
  L2_2 = A0_2._wtPresetDownBoxInsId
  if L2_2 == nil then
    L3_2 = A0_2
    L2_2 = A0_2._OnCreateWeaponBoxBtn
    L2_2(L3_2)
  end
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Field
  L3_2 = L2_2
  L2_2 = L2_2.GetAssemblySelectionDataList
  L2_2 = L2_2(L3_2)
  if 0 < A1_2 then
    L3_2 = #L2_2
    if A1_2 <= L3_2 then
      L3_2 = Module
      L3_2 = L3_2.ArmedForce
      L3_2 = L3_2.Field
      L4_2 = L3_2
      L3_2 = L3_2.SetCurOperaAssemblySelectionDataIdx
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
      L3_2 = Module
      L3_2 = L3_2.ArmedForce
      L3_2 = L3_2.Field
      L4_2 = L3_2
      L3_2 = L3_2.GetAssemblySelectionDataByIdx
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L4_2 = A0_2._curProcessSlot
        if L4_2 then
          L4_2 = _UPVALUE1_.IsMpWeaponSlotType
          L5_2 = A0_2._curProcessSlot
          L5_2 = L5_2.SlotType
          L4_2 = L4_2(L5_2)
          if L4_2 then
            L5_2 = L3_2
            L4_2 = L3_2.GetWeaponPresetDataList
            L4_2 = L4_2(L5_2)
            A0_2._weaponPresetDataList = L4_2
            A0_2._weaponPresetIndex = 1
        end
        else
          L4_2 = {}
          A0_2._weaponPresetDataList = L4_2
        end
      else
        L4_2 = _UPVALUE2_
        L5_2 = "AssemblySelectionMPMain:DoSelectCommonItem 数据为空,未刷新选中"
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
      L5_2 = A0_2
      L4_2 = A0_2.OnFreshWeaponLvBtn
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.ClosePresetDownBox
      L4_2(L5_2)
      L4_2 = A0_2._wtItemViewStreamline
      L5_2 = L4_2
      L4_2 = L4_2.SetShowWeaponDetailCheckBox
      L6_2 = false
      L4_2(L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2._OnCommonItemClicked
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
  end
  else
    L3_2 = _UPVALUE2_
    L4_2 = "AssemblySelectionMPMain:DoSelectCommonItem 数组越界,未刷新选中"
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L24_1.DoSelectCommonItem = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = nil
  if A1_2 then
    L3_2 = A1_2.isRandom
    if L3_2 then
      L3_2 = A0_2._wtItemViewStreamline
      L4_2 = L3_2
      L3_2 = L3_2.Collapsed
      L3_2(L4_2)
      L4_2 = A1_2
      L3_2 = A1_2.GetRepresentativeItem
      L3_2 = L3_2(L4_2)
      L4_2 = Module
      L4_2 = L4_2.ArmedForce
      L4_2 = L4_2.Field
      L5_2 = L4_2
      L4_2 = L4_2.OnCurOperaAssemblySelectionItemChanged
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2._EnterRandomBtnMode
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2.IsVisible
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = _UPVALUE1_.evtOutfitSelectionCellClicked
        L5_2 = L4_2
        L4_2 = L4_2.Invoke
        L6_2 = L3_2
        L7_2 = A0_2._curProcessSlotType
        L4_2(L5_2, L6_2, L7_2)
      end
      L4_2 = IsHD
      L4_2 = L4_2()
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2._InitShortcuts
        L4_2(L5_2)
      end
      return
    end
    L3_2 = A0_2._bRandomBtnMode
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2._ExitRandomBtnMode
      L3_2(L4_2)
    end
    L3_2 = A0_2._wtItemViewStreamline
    L4_2 = L3_2
    L3_2 = L3_2.SelfHitTestInvisible
    L3_2(L4_2)
    L3_2 = A0_2._wtItemViewStreamline
    L4_2 = L3_2
    L3_2 = L3_2.PlayAnimation
    L5_2 = A0_2._wtItemViewStreamline
    L5_2 = L5_2.WBP_ItemDetailView_Streamline_in
    L6_2 = 0
    L7_2 = 1
    L8_2 = EUMGSequencePlayMode
    L8_2 = L8_2.Forward
    L9_2 = 1
    L10_2 = false
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L3_2 = A0_2._wtOperaBtn
    L4_2 = L3_2
    L3_2 = L3_2.SetVisibility
    L5_2 = ESlateVisibility
    L5_2 = L5_2.SelfHitTestInvisible
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._wtChangeBtn
    L4_2 = L3_2
    L3_2 = L3_2.SetVisibility
    L5_2 = ESlateVisibility
    L5_2 = L5_2.SelfHitTestInvisible
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._wtOperaBtn
    L4_2 = L3_2
    L3_2 = L3_2.SetRenderOpacity
    L5_2 = 1
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._wtChangeBtn
    L4_2 = L3_2
    L3_2 = L3_2.SetRenderOpacity
    L5_2 = 1
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._curProcessSlot
    if L3_2 then
      L3_2 = _UPVALUE2_.IsMpWeaponSlotType
      L4_2 = A0_2._curProcessSlot
      L4_2 = L4_2.SlotType
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.GenWeaponPresetPropInfo
        L5_2 = A0_2._weaponPresetIndex
        L3_2(L4_2, L5_2)
        L4_2 = A1_2
        L3_2 = A1_2.GetWeaponPresetItem
        L3_2 = L3_2(L4_2)
        L2_2 = L3_2
    end
    else
      L4_2 = A1_2
      L3_2 = A1_2.GetRepresentativeItem
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    end
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L3_2 = L3_2.Field
    L4_2 = L3_2
    L3_2 = L3_2.OnCurOperaAssemblySelectionItemChanged
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._wtItemViewStreamline
    L4_2 = L3_2
    L3_2 = L3_2.UpdateItem
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.FreshItemUIDownloadMask
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    if L2_2 then
      L3_2 = L2_2.rawPropInfo
      if L3_2 then
        L4_2 = ItemBase
        L4_2 = L4_2.GetWeaponSkinIDFromPropInfo
        L5_2 = L3_2
        L4_2 = L4_2(L5_2)
        L5_2 = _UPVALUE3_
        L6_2 = "ArmPropSkinSelectionMPMain:_OnCommonItemClicked UpdateItem"
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
      end
    end
    L3_2 = _UPVALUE1_.evtOutfitSelectionCellClicked
    L4_2 = L3_2
    L3_2 = L3_2.Invoke
    L5_2 = L2_2
    L6_2 = A0_2._curProcessSlotType
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2
    L3_2 = A0_2.OnFreshBtnState
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.OnFreshWeaponLvBtn
    L3_2(L4_2)
    L3_2 = IsHD
    L3_2 = L3_2()
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2._InitShortcuts
      L3_2(L4_2)
    end
  end
end

L24_1._OnCommonItemClicked = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._bRandomBtnMode
  if not L2_2 then
    L2_2 = A0_2._wtOperaBtn
    L3_2 = L2_2
    L2_2 = L2_2.RemoveEvent
    L4_2 = "OnClicked"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtOperaBtn
    L3_2 = L2_2
    L2_2 = L2_2.RemoveEvent
    L4_2 = "OnDeClicked"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtChangeBtn
    L3_2 = L2_2
    L2_2 = L2_2.RemoveEvent
    L4_2 = "OnClicked"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtChangeBtn
    L3_2 = L2_2
    L2_2 = L2_2.RemoveEvent
    L4_2 = "OnDeClicked"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtOperaBtn
    L3_2 = L2_2
    L2_2 = L2_2.Event
    L4_2 = "OnClicked"
    L5_2 = A0_2._OnRandomSetDefaultBtnClicked
    L6_2 = A0_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2._wtOperaBtn
    L3_2 = L2_2
    L2_2 = L2_2.Event
    L4_2 = "OnDeClicked"
    L5_2 = A0_2._OnRandomSetDefaultBtnClicked
    L6_2 = A0_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2._wtChangeBtn
    L3_2 = L2_2
    L2_2 = L2_2.Event
    L4_2 = "OnClicked"
    L5_2 = A0_2._OnRandomEditBtnClicked
    L6_2 = A0_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2._wtChangeBtn
    L3_2 = L2_2
    L2_2 = L2_2.Event
    L4_2 = "OnDeClicked"
    L5_2 = A0_2._OnRandomEditBtnClicked
    L6_2 = A0_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = Server
    L2_2 = L2_2.CollectionServer
    if L2_2 then
      L2_2 = Server
      L2_2 = L2_2.CollectionServer
      L2_2 = L2_2.Events
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.AddLuaEvent
        L4_2 = Server
        L4_2 = L4_2.CollectionServer
        L4_2 = L4_2.Events
        L4_2 = L4_2.evtCollectionRandomSkinPoolToggled
        L5_2 = A0_2._RefreshRandomSetDefaultBtnState
        L6_2 = A0_2
        L2_2(L3_2, L4_2, L5_2, L6_2)
        A0_2._bRandomPoolToggledRegistered = true
      end
    end
    A0_2._bRandomBtnMode = true
  end
  L2_2 = A0_2._wtBtnPan1
  L3_2 = L2_2
  L2_2 = L2_2.SelfHitTestInvisible
  L2_2(L3_2)
  L2_2 = A0_2._wtBtnPan2
  L3_2 = L2_2
  L2_2 = L2_2.Collapsed
  L2_2(L3_2)
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    L2_2 = A0_2._wtCommonButtonIcon
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
  end
  L2_2 = A0_2._wtOperaBtn
  L3_2 = L2_2
  L2_2 = L2_2.Visible
  L2_2(L3_2)
  L2_2 = A0_2._wtOperaBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetRenderOpacity
  L4_2 = 1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtOperaBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetMainTitle
  L4_2 = Module
  L4_2 = L4_2.Gunsmith
  L4_2 = L4_2.Config
  L4_2 = L4_2.Loc
  L4_2 = L4_2.GunsmithSkinDefaultMainUIButtenAllEquipText
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtChangeBtn
  L3_2 = L2_2
  L2_2 = L2_2.SelfHitTestInvisible
  L2_2(L3_2)
  L2_2 = A0_2._wtChangeBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetRenderOpacity
  L4_2 = 1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtChangeBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetIsEnabledStyle
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtChangeBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetMainTitle
  L4_2 = _UPVALUE1_.Loc
  L4_2 = L4_2.ManageRandomSkinPool
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2._RefreshRandomSetDefaultBtnState
  L2_2(L3_2)
end

L24_1._EnterRandomBtnMode = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._bRandomBtnMode
  if not L1_2 then
    return
  end
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.RemoveEvent
  L3_2 = "OnClicked"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.RemoveEvent
  L3_2 = "OnDeClicked"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.RemoveEvent
  L3_2 = "OnClicked"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.RemoveEvent
  L3_2 = "OnDeClicked"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnClicked"
  L4_2 = A0_2.OnProcessBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnDeClicked"
  L4_2 = A0_2.OnProcessBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnClicked"
  L4_2 = A0_2.OnAssemblyBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.Event
  L3_2 = "OnDeClicked"
  L4_2 = A0_2.OnAssemblyBtnClicked
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.SetIsEnabledStyle
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._bRandomPoolToggledRegistered
  if L1_2 then
    L1_2 = Server
    L1_2 = L1_2.CollectionServer
    if L1_2 then
      L1_2 = Server
      L1_2 = L1_2.CollectionServer
      L1_2 = L1_2.Events
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.RemoveLuaEvent
        L3_2 = Server
        L3_2 = L3_2.CollectionServer
        L3_2 = L3_2.Events
        L3_2 = L3_2.evtCollectionRandomSkinPoolToggled
        L4_2 = A0_2._RefreshRandomSetDefaultBtnState
        L5_2 = A0_2
        L1_2(L2_2, L3_2, L4_2, L5_2)
        A0_2._bRandomPoolToggledRegistered = false
      end
    end
  end
  A0_2._bRandomBtnMode = false
end

L24_1._ExitRandomBtnMode = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._bRandomBtnMode
  if not L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.Collection
  L2_2 = L1_2
  L1_2 = L1_2.CheckIsMeleeRandomPoolEnabled
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._wtOperaBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetIsEnabledStyle
  L4_2 = not L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtWaterFallList
  if L2_2 then
    L2_2 = A0_2._wtWaterFallList
    L3_2 = L2_2
    L2_2 = L2_2.RefreshAllItems
    L2_2(L3_2)
  end
end

L24_1._RefreshRandomSetDefaultBtnState = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._bClose
  if L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.Collection
  L2_2 = L1_2
  L1_2 = L1_2.CheckIsMeleeRandomPoolEnabled
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.Collection
  L2_2 = L1_2
  L1_2 = L1_2.CheckAreAnyMeleeSkinsInRandomPool
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = Module
    L1_2 = L1_2.CommonTips
    L2_2 = L1_2
    L1_2 = L1_2.ShowSimpleTip
    L3_2 = _UPVALUE1_.Loc
    L3_2 = L3_2.RandomSkinPoolEmptyFixedTip
    L1_2(L2_2, L3_2)
    return
  end
  L1_2 = Module
  L1_2 = L1_2.Collection
  L2_2 = L1_2
  L1_2 = L1_2.EnableRandomMeleeSkin
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.CommonTips
  L2_2 = L1_2
  L1_2 = L1_2.ShowSimpleTip
  L3_2 = _UPVALUE1_.Loc
  L3_2 = L3_2.BatchUpdateRandomSkinPoolTip
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2._DoOperateCallback
  L1_2(L2_2)
end

L24_1._OnRandomSetDefaultBtnClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._bClose
  if L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.Collection
  L2_2 = L1_2
  L1_2 = L1_2.OpenRandomMeleeSkinUI
  L1_2(L2_2)
end

L24_1._OnRandomEditBtnClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.isRandom
    if not L2_2 then
      goto lbl_20
    end
  end
  L2_2 = A0_2._wtCommonButtonIcon
  L3_2 = L2_2
  L2_2 = L2_2.Collapsed
  L2_2(L3_2)
  do return end
  ::lbl_20::
  L3_2 = L1_2
  L2_2 = L1_2.GetRepresentativeItem
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.id
    if L3_2 ~= 18100000002 then
      goto lbl_31
    end
  end
  L3_2 = A0_2._wtCommonButtonIcon
  L4_2 = L3_2
  L3_2 = L3_2.Collapsed
  L3_2(L4_2)
  do return end
  ::lbl_31::
  L3_2 = _UPVALUE1_.CheckIsMeleeRandomPoolEnabled
  L3_2 = L3_2()
  if not L3_2 then
    L3_2 = A0_2._wtCommonButtonIcon
    L4_2 = L3_2
    L3_2 = L3_2.Collapsed
    L3_2(L4_2)
    return
  end
  L3_2 = _UPVALUE2_.GetSkinIDFromPropinfo
  L5_2 = L2_2
  L4_2 = L2_2.GetRawPropInfo
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if not L3_2 or L3_2 == 0 then
    L4_2 = A0_2._wtCommonButtonIcon
    L5_2 = L4_2
    L4_2 = L4_2.Collapsed
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2._wtCommonButtonIcon
  L5_2 = L4_2
  L4_2 = L4_2.AsyncSetImageIconPathAllState
  L6_2 = _UPVALUE1_.CheckIsMeleeSkinInRandomPool
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_02.CommonHall_Random_02'"
    if L6_2 then
      goto lbl_62
    end
  end
  L6_2 = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_Random_01.CommonHall_Random_01'"
  ::lbl_62::
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._wtCommonButtonIcon
  L5_2 = L4_2
  L4_2 = L4_2.SelfHitTestInvisible
  L4_2(L5_2)
end

L24_1._RefreshRandomIconBtn = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._bClose
  if L1_2 then
    return
  end
  L1_2 = A0_2._bUpdatingRandomPool
  if L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.isRandom
    if not L2_2 then
      goto lbl_20
    end
  end
  do return end
  ::lbl_20::
  L3_2 = L1_2
  L2_2 = L1_2.GetRepresentativeItem
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.id
    if L3_2 ~= 18100000002 then
      goto lbl_28
    end
  end
  do return end
  ::lbl_28::
  L3_2 = _UPVALUE1_.GetSkinIDFromPropinfo
  L5_2 = L2_2
  L4_2 = L2_2.GetRawPropInfo
  L4_2, L5_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 or L3_2 == 0 then
    return
  end
  L4_2 = _UPVALUE2_.CheckIsMeleeSkinInRandomPool
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2._RemoveFromRandomSkinPool
    L4_2(L5_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2._AddToRandomSkinPool
    L4_2(L5_2)
  end
end

L24_1.OnRandomClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._bUpdatingRandomPool
  if L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.isRandom
    if not L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.GetRepresentativeItem
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = _UPVALUE1_.GetSkinIDFromPropinfo
        L5_2 = L2_2
        L4_2 = L2_2.GetRawPropInfo
        L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        if L3_2 and L3_2 ~= 0 then
          L4_2 = CreateCallBack
          
          function L5_2(A0_3, A1_3)
            local L2_3, L3_3, L4_3
            A0_3._bUpdatingRandomPool = false
            if A1_3 then
              L2_3 = A1_3.result
              if L2_3 == 0 then
                L2_3 = Module
                L2_3 = L2_3.CommonTips
                L3_3 = L2_3
                L2_3 = L2_3.ShowSimpleTip
                L4_3 = _UPVALUE1_.Loc
                L4_3 = L4_3.AddedToRandomSkinPoolTip
                L2_3(L3_3, L4_3)
                L2_3 = IsHD
                L2_3 = L2_3()
                if L2_3 then
                  L3_3 = A0_3
                  L2_3 = A0_3._InitShortcuts
                  L2_3(L3_3)
                else
                  L3_3 = A0_3
                  L2_3 = A0_3._RefreshRandomIconBtn
                  L2_3(L3_3)
                end
              end
            end
          end
          
          L6_2 = A0_2
          L4_2 = L4_2(L5_2, L6_2)
          A0_2._bUpdatingRandomPool = true
          L5_2 = _UPVALUE3_.UpdateRandomMeleeSkin
          L6_2 = L3_2
          L7_2 = true
          L8_2 = L4_2
          L5_2(L6_2, L7_2, L8_2)
        end
      end
    end
  end
end

L24_1._AddToRandomSkinPool = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._bUpdatingRandomPool
  if L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.isRandom
    if not L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.GetRepresentativeItem
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = _UPVALUE1_.GetSkinIDFromPropinfo
        L5_2 = L2_2
        L4_2 = L2_2.GetRawPropInfo
        L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        if L3_2 and L3_2 ~= 0 then
          L4_2 = CreateCallBack
          
          function L5_2(A0_3, A1_3)
            local L2_3, L3_3, L4_3
            A0_3._bUpdatingRandomPool = false
            if A1_3 then
              L2_3 = A1_3.result
              if L2_3 == 0 then
                L2_3 = Module
                L2_3 = L2_3.CommonTips
                L3_3 = L2_3
                L2_3 = L2_3.ShowSimpleTip
                L4_3 = _UPVALUE1_.Loc
                L4_3 = L4_3.RemovedFromRandomSkinPoolTip
                L2_3(L3_3, L4_3)
                L2_3 = IsHD
                L2_3 = L2_3()
                if L2_3 then
                  L3_3 = A0_3
                  L2_3 = A0_3._InitShortcuts
                  L2_3(L3_3)
                else
                  L3_3 = A0_3
                  L2_3 = A0_3._RefreshRandomIconBtn
                  L2_3(L3_3)
                end
              end
            end
          end
          
          L6_2 = A0_2
          L4_2 = L4_2(L5_2, L6_2)
          A0_2._bUpdatingRandomPool = true
          L5_2 = _UPVALUE3_.UpdateRandomMeleeSkin
          L6_2 = L3_2
          L7_2 = false
          L8_2 = L4_2
          L5_2(L6_2, L7_2, L8_2)
        end
      end
    end
  end
end

L24_1._RemoveFromRandomSkinPool = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._bClose
  if not L1_2 then
    L1_2 = _UPVALUE0_.evtProcessBtnClicked
    L2_2 = L1_2
    L1_2 = L1_2.Invoke
    L1_2(L2_2)
    L1_2 = Module
    L1_2 = L1_2.ArmedForce
    L1_2 = L1_2.Field
    L2_2 = L1_2
    L1_2 = L1_2.GetCurAssemblySelectionData
    L1_2 = L1_2(L2_2)
    L3_2 = A0_2
    L2_2 = A0_2._DoProcessSingle
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L24_1.OnProcessBtnClicked = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.GetWeaponPresetCompLockReason
  L2_2 = L2_2(L3_2)
  L3_2 = _UPVALUE0_.LevelLock
  if L2_2 == L3_2 then
    L3_2 = Module
    L3_2 = L3_2.CommonTips
    L4_2 = L3_2
    L3_2 = L3_2.ShowSimpleTip
    L5_2 = _UPVALUE2_.Loc
    L5_2 = L5_2.PlanMissingParts
    L3_2(L4_2, L5_2)
  else
    L3_2 = _UPVALUE0_.SkinLock
    if L2_2 == L3_2 then
      L3_2 = Module
      L3_2 = L3_2.CommonTips
      L4_2 = L3_2
      L3_2 = L3_2.ShowSimpleTip
      L5_2 = _UPVALUE2_.Loc
      L5_2 = L5_2.PlanMissingSkinParts
      L3_2(L4_2, L5_2)
    else
      L3_2 = _UPVALUE0_.NotInTable
      if L2_2 == L3_2 then
        L3_2 = VersionUtil
        L3_2 = L3_2.IsShipping
        L3_2 = L3_2()
        if not L3_2 then
          L3_2 = Module
          L3_2 = L3_2.CommonTips
          L4_2 = L3_2
          L3_2 = L3_2.ShowSimpleTip
          L5_2 = _UPVALUE2_.Loc
          L5_2 = L5_2.PlanMissingTableParts
          L3_2(L4_2, L5_2)
        end
      end
    end
  end
end

L24_1._OnProcessMPLockTips = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  if not A1_2 then
    return
  end
  L3_2 = A1_2
  L2_2 = A1_2.CheckIsLocked
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.IsWeaponPresetNeedBuy
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.IsOriginalPropInfo
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.CheckIsDownloaded
  L5_2 = L5_2(L6_2)
  L7_2 = A1_2
  L6_2 = A1_2.GetRepresentativeItem
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = nil
  end
  if L6_2 then
    L7_2 = Module
    L7_2 = L7_2.ArmedForce
    L8_2 = L7_2
    L7_2 = L7_2.CheckWeaponItemIsFitCurrentArm
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L8_2 = Module
      L8_2 = L8_2.CommonTips
      L9_2 = L8_2
      L8_2 = L8_2.ShowSimpleTip
      L10_2 = _UPVALUE1_.Loc
      L10_2 = L10_2.NotMatchArmBtnText
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2._DoOperateCallback
      L8_2(L9_2)
      return
    end
  end
  L7_2 = A1_2.bSample
  if L7_2 then
    L8_2 = A0_2._curProcessSlot
    if L8_2 then
      L8_2 = A0_2._curProcessSlot
      L8_2 = L8_2.SlotType
      L9_2 = ESlotType
      L9_2 = L9_2.MP_MeleeWeapon
      if L8_2 == L9_2 then
        L8_2 = Module
        L8_2 = L8_2.Collection
        L9_2 = L8_2
        L8_2 = L8_2.CheckIsMeleeRandomPoolEnabled
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L8_2 = Module
          L8_2 = L8_2.Collection
          L9_2 = L8_2
          L8_2 = L8_2.EnableRandomMeleeSkin
          L10_2 = false
          L8_2(L9_2, L10_2)
          L9_2 = A0_2
          L8_2 = A0_2._DoOperateCallback
          L8_2(L9_2)
          return
        end
      end
    end
  end
  if L7_2 then
    if L4_2 then
      L8_2 = Module
      L8_2 = L8_2.CommonTips
      L9_2 = L8_2
      L8_2 = L8_2.ShowSimpleTip
      L10_2 = _UPVALUE1_.Loc
      L10_2 = L10_2.UsingMPEquipTip
      L8_2(L9_2, L10_2)
    elseif not L3_2 then
      L8_2 = _UPVALUE2_.HandlePresetDataProcess
      L9_2 = A1_2
      L10_2 = A0_2._curProcessSlot
      L11_2 = A0_2._DoOperateCallback
      L12_2 = A0_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    else
      L9_2 = A0_2
      L8_2 = A0_2._OnProcessMPLockTips
      L10_2 = A1_2
      L8_2(L9_2, L10_2)
    end
  elseif not L2_2 then
    L8_2 = _UPVALUE3_.IsMpWeaponSlotType
    L9_2 = A0_2._curProcessSlot
    L9_2 = L9_2.SlotType
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2._CheckCurWeaponFit
      L10_2 = true
      L11_2 = true
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if not L8_2 then
        return
      end
      if L6_2 then
        L8_2 = _UPVALUE4_.CheckWeaponAndPartExpired
        L9_2 = L6_2
        L8_2, L9_2 = L8_2(L9_2)
        if L9_2 == true then
          L10_2 = Module
          L10_2 = L10_2.CommonTips
          L11_2 = L10_2
          L10_2 = L10_2.ShowSimpleTip
          L12_2 = _UPVALUE1_.Loc
          L12_2 = L12_2.PartExpiredNoEquipBtnText
          L10_2(L11_2, L12_2)
          return
        end
      end
      if L4_2 then
        L8_2 = _UPVALUE2_.HandleMergeDataProcess
        L9_2 = A1_2
        L10_2 = A0_2._curProcessSlot
        L8_2(L9_2, L10_2)
        L9_2 = A0_2
        L8_2 = A0_2._DoOperateCallback
        L8_2(L9_2)
      elseif not L3_2 then
        L8_2 = _UPVALUE2_.HandlePresetDataProcess
        L9_2 = A1_2
        L10_2 = A0_2._curProcessSlot
        L11_2 = A0_2._DoOperateCallback
        L12_2 = A0_2
        L8_2(L9_2, L10_2, L11_2, L12_2)
      else
        L9_2 = A0_2
        L8_2 = A0_2._OnProcessMPLockTips
        L10_2 = A1_2
        L8_2(L9_2, L10_2)
      end
    else
      L8_2 = A0_2._curProcessSlot
      L8_2 = L8_2.SlotType
      L9_2 = ESlotType
      L9_2 = L9_2.MP_MeleeWeapon
      if L8_2 == L9_2 then
        L8_2 = Module
        L8_2 = L8_2.Collection
        L9_2 = L8_2
        L8_2 = L8_2.CheckIsMeleeRandomPoolEnabled
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L8_2 = Module
          L8_2 = L8_2.Collection
          L9_2 = L8_2
          L8_2 = L8_2.EnableRandomMeleeSkin
          L10_2 = false
          L8_2(L9_2, L10_2)
        end
        L9_2 = A0_2
        L8_2 = A0_2._DoMeleeWeaponProcess
        L10_2 = A1_2
        L8_2(L9_2, L10_2)
        L9_2 = A0_2
        L8_2 = A0_2._DoOperateCallback
        L8_2(L9_2)
      else
        L8_2 = _UPVALUE3_.IsMPArmedForceSlotType
        L9_2 = A0_2._curProcessSlotType
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L8_2 = Module
          L8_2 = L8_2.Hero
          L9_2 = L8_2
          L8_2 = L8_2.GetCurShowHeroId
          L8_2 = L8_2(L9_2)
          L9_2 = Server
          L9_2 = L9_2.HeroServer
          L10_2 = L9_2
          L9_2 = L9_2.DoSelectHeroArmedPropReq
          L11_2 = L8_2
          L12_2 = A1_2.itemId
          L13_2 = A0_2._curProcessSlotType
          L9_2(L10_2, L11_2, L12_2, L13_2)
          L10_2 = A0_2
          L9_2 = A0_2._DoOperateCallback
          L9_2(L10_2)
        else
          L8_2 = A0_2._curProcessSlot
          L8_2 = L8_2.SlotType
          L9_2 = ESlotType
          L9_2 = L9_2.MP_ArmedForceTDMProp
          if L8_2 == L9_2 then
            L9_2 = A0_2
            L8_2 = A0_2._DoArmedForceTDMPropProcess
            L10_2 = A1_2
            L8_2(L9_2, L10_2)
            L9_2 = A0_2
            L8_2 = A0_2._DoOperateCallback
            L8_2(L9_2)
          end
        end
      end
    end
    L8_2 = _UPVALUE5_.SignButtonClicked
    L9_2 = _UPVALUE6_.MPSelectionEquip
    L8_2(L9_2)
    L8_2 = _UPVALUE5_.SetSelectionButtonID
    L9_2 = _UPVALUE6_.MPSelectionEquip
    L8_2(L9_2)
    L8_2 = _UPVALUE5_.DoSendSelectionWeaponClickFlowLog
    L8_2()
  else
    L9_2 = A1_2
    L8_2 = A1_2.GetRepresentativeItem
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = false
      L10_2 = Server
      L10_2 = L10_2.ItemUnlockPathServer
      L11_2 = L10_2
      L10_2 = L10_2.GetPreferredItemUnlockPathRegistryItem
      L12_2 = EArmedForceMode
      L12_2 = L12_2.MP
      L13_2 = L8_2.id
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L5_2 then
        if L10_2 then
          L11_2 = L10_2.jumpID
          L12_2 = L10_2.source
          L13_2 = EItemUnlockSources
          L13_2 = L13_2.Activity
          if L12_2 == L13_2 then
            L12_2 = L10_2.activityId
            L13_2 = Module
            L13_2 = L13_2.Jump
            L14_2 = L13_2
            L13_2 = L13_2.JumpByID
            L15_2 = tonumber
            L16_2 = L11_2
            L15_2, L16_2 = L15_2(L16_2)
            L13_2(L14_2, L15_2, L16_2)
            L9_2 = true
          else
            L12_2 = L10_2.source
            L13_2 = EItemUnlockSources
            L13_2 = L13_2.Armory
            if L12_2 == L13_2 then
              L12_2 = Module
              L12_2 = L12_2.Jump
              L13_2 = L12_2
              L12_2 = L12_2.JumpByID
              L14_2 = tonumber
              L15_2 = L11_2
              L14_2, L15_2, L16_2 = L14_2(L15_2)
              L12_2(L13_2, L14_2, L15_2, L16_2)
              L9_2 = true
            end
          end
        end
        if not L9_2 then
          L11_2 = string
          L11_2 = L11_2.format
          L12_2 = Module
          L12_2 = L12_2.Shop
          L12_2 = L12_2.Config
          L12_2 = L12_2.Loc
          L12_2 = L12_2.NotUnlockTip
          L13_2 = L8_2.name
          L11_2 = L11_2(L12_2, L13_2)
          L12_2 = Module
          L12_2 = L12_2.CommonTips
          L13_2 = L12_2
          L12_2 = L12_2.ShowSimpleTip
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      else
        L11_2 = Module
        L11_2 = L11_2.CommonTips
        L12_2 = L11_2
        L11_2 = L11_2.ShowSimpleTip
        L13_2 = _UPVALUE1_.Loc
        L13_2 = L13_2.CannotMPJumpDownloadTip
        L11_2(L12_2, L13_2)
      end
    end
  end
end

L24_1._DoProcessSingle = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = _UPVALUE0_.HandleMergeDataProcess
  L3_2 = A1_2
  L4_2 = A0_2._curProcessSlot
  L2_2(L3_2, L4_2)
end

L24_1._DoMeleeWeaponProcess = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = _UPVALUE0_.HandleMergeDataProcess
  L3_2 = A1_2
  L4_2 = A0_2._curProcessSlot
  L2_2(L3_2, L4_2)
end

L24_1._DoArmedForceTDMPropProcess = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._wtBtnPan1
  L3_2 = L2_2
  L2_2 = L2_2.HitTestInvisible
  L2_2(L3_2)
  L2_2 = Facade
  L2_2 = L2_2.UIManager
  L3_2 = L2_2
  L2_2 = L2_2.GetCurrentStackUI
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.UINavID
    L4_2 = UIName2ID
    L4_2 = L4_2.AssemblySelectionMPMain
    if L3_2 == L4_2 then
      L3_2 = Facade
      L3_2 = L3_2.UIManager
      L4_2 = L3_2
      L3_2 = L3_2.CloseUI
      L5_2 = A0_2
      L3_2(L4_2, L5_2)
    end
  end
end

L24_1._DoOperateCallback = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = Facade
  L3_2 = L3_2.UIManager
  L4_2 = L3_2
  L3_2 = L3_2.GetStackUIByUINavId
  L5_2 = A0_2.UINavID
  L6_2 = false
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = getfromweak
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_15
    end
  end
  L4_2 = nil
  ::lbl_15::
  L5_2 = hasdestroy
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.UINavID
    if A1_2 ~= L5_2 then
      L5_2 = EStackAction
      L5_2 = L5_2.Push
      if A2_2 == L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2._ForceUseCurShowHeroId
        L5_2(L6_2)
      end
    end
  end
end

L24_1.OnStackViewChange = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Module
  L1_2 = L1_2.Hero
  L2_2 = L1_2
  L1_2 = L1_2.GetCurShowHeroId
  L1_2 = L1_2(L2_2)
  L2_2 = Server
  L2_2 = L2_2.HeroServer
  L3_2 = L2_2
  L2_2 = L2_2.GetCurUsedHeroId
  L2_2 = L2_2(L3_2)
  if L1_2 ~= L2_2 then
    L3_2 = Module
    L3_2 = L3_2.Hero
    L4_2 = L3_2
    L3_2 = L3_2.UseHeroById
    L5_2 = L1_2
    L3_2(L4_2, L5_2)
  end
end

L24_1._ForceUseCurShowHeroId = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._bClose
  if not L1_2 then
    L1_2 = Module
    L1_2 = L1_2.ArmedForce
    L1_2 = L1_2.Field
    L2_2 = L1_2
    L1_2 = L1_2.GetCurAssemblySelectionData
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.GetRepresentativeItem
      L2_2 = L2_2(L3_2)
      L4_2 = L1_2
      L3_2 = L1_2.CheckIsLocked
      L3_2 = L3_2(L4_2)
      L5_2 = L1_2
      L4_2 = L1_2.IsOriginalPropInfo
      L4_2 = L4_2(L5_2)
      L6_2 = L1_2
      L5_2 = L1_2.CheckIsDownloaded
      L5_2 = L5_2(L6_2)
      if L2_2 then
        L7_2 = L2_2
        L6_2 = L2_2.IsAssemblyItem
        L6_2 = L6_2(L7_2)
        if L6_2 then
          if not L3_2 then
            L6_2 = _UPVALUE1_.IsMpWeaponSlotType
            L7_2 = A0_2._curProcessSlotType
            L6_2 = L6_2(L7_2)
            if L6_2 then
              L7_2 = A0_2
              L6_2 = A0_2._InternalCheckWeaponPartDownload
              L6_2 = L6_2(L7_2)
              if not L6_2 then
                return
              end
              if L4_2 then
                L6_2 = _UPVALUE2_.CheckWeaponAndPartExpired
                L7_2 = L2_2
                L6_2, L7_2 = L6_2(L7_2)
                if L6_2 == true or L7_2 == true then
                  L8_2 = CreateCallBack
                  
                  function L9_2()
                    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
                    L0_3 = isvalid
                    L1_3 = A0_2
                    L0_3 = L0_3(L1_3)
                    if L0_3 then
                      L0_3 = Module
                      L0_3 = L0_3.Gunsmith
                      L1_3 = L0_3
                      L0_3 = L0_3.ResetWeaponPart
                      L2_3 = _UPVALUE2_.id
                      L3_3 = _UPVALUE2_.gid
                      L4_3 = ESlotGroup
                      L4_3 = L4_3.MPApply
                      
                      function L5_3()
                        local L0_4, L1_4
                        L0_4 = isvalid
                        L1_4 = A0_2
                        L0_4 = L0_4(L1_4)
                        if L0_4 then
                          L0_4 = A0_2
                          L1_4 = L0_4
                          L0_4 = L0_4._DoOperateCallback
                          L0_4(L1_4)
                        end
                      end
                      
                      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
                    end
                  end
                  
                  L10_2 = A0_2
                  L8_2 = L8_2(L9_2, L10_2)
                  L9_2 = CreateCallBack
                  
                  function L10_2()
                    local L0_3, L1_3, L2_3, L3_3, L4_3
                    L0_3 = isvalid
                    L1_3 = A0_2
                    L0_3 = L0_3(L1_3)
                    if L0_3 then
                      L0_3 = require
                      L1_3 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam"
                      L0_3 = L0_3(L1_3)
                      L1_3 = L0_3.SetFromItemBase
                      L2_3 = _UPVALUE2_
                      L3_3 = ESlotGroup
                      L3_3 = L3_3.MPApply
                      L1_3 = L1_3(L2_3, L3_3)
                      L3_3 = L1_3
                      L2_3 = L1_3.SetSlotType
                      L4_3 = A0_2._curProcessSlotType
                      L2_3(L3_3, L4_3)
                      L2_3 = Module
                      L2_3 = L2_3.Gunsmith
                      L3_3 = L2_3
                      L2_3 = L2_3.OpenGunsmithMainUI
                      L4_3 = L1_3
                      L2_3(L3_3, L4_3)
                    end
                  end
                  
                  L11_2 = A0_2
                  L9_2 = L9_2(L10_2, L11_2)
                  L10_2 = Module
                  L10_2 = L10_2.CommonTips
                  L11_2 = L10_2
                  L10_2 = L10_2.ShowConfirmWindow
                  L12_2 = _UPVALUE3_.Loc
                  L12_2 = L12_2.ExpiredWeaponInitConfirm
                  L13_2 = L8_2
                  L14_2 = L9_2
                  L15_2 = _UPVALUE3_.Loc
                  L15_2 = L15_2.ExpiredWeaponInitCancelBtn
                  L16_2 = _UPVALUE3_.Loc
                  L16_2 = L16_2.ExpiredWeaponInitConfirmBtn
                  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
                else
                  L8_2 = require
                  L9_2 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam"
                  L8_2 = L8_2(L9_2)
                  L9_2 = L8_2.SetFromItemBase
                  L10_2 = L2_2
                  L11_2 = ESlotGroup
                  L11_2 = L11_2.MPApply
                  L9_2 = L9_2(L10_2, L11_2)
                  L11_2 = L9_2
                  L10_2 = L9_2.SetSlotType
                  L12_2 = A0_2._curProcessSlotType
                  L10_2(L11_2, L12_2)
                  L10_2 = Module
                  L10_2 = L10_2.Gunsmith
                  L11_2 = L10_2
                  L10_2 = L10_2.OpenGunsmithMainUI
                  L12_2 = L9_2
                  L10_2(L11_2, L12_2)
                end
              else
                L6_2 = require
                L7_2 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam"
                L6_2 = L6_2(L7_2)
                L7_2 = L6_2.SetFromItemBase
                L8_2 = L2_2
                L9_2 = ESlotGroup
                L9_2 = L9_2.MPApply
                L7_2 = L7_2(L8_2, L9_2)
                L9_2 = L7_2
                L8_2 = L7_2.SetSlotType
                L10_2 = A0_2._curProcessSlotType
                L8_2(L9_2, L10_2)
                L8_2 = Module
                L8_2 = L8_2.Gunsmith
                L9_2 = L8_2
                L8_2 = L8_2.OpenGunsmithMainUI
                L10_2 = L7_2
                L8_2(L9_2, L10_2)
              end
            elseif L5_2 then
              if L4_2 then
                L6_2 = require
                L7_2 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam"
                L6_2 = L6_2(L7_2)
                L7_2 = L6_2.SetFromItemBase
                L8_2 = L2_2
                L9_2 = ESlotGroup
                L9_2 = L9_2.MPApply
                L7_2 = L7_2(L8_2, L9_2)
                L9_2 = L7_2
                L8_2 = L7_2.SetSlotType
                L10_2 = A0_2._curProcessSlotType
                L8_2(L9_2, L10_2)
                L8_2 = Module
                L8_2 = L8_2.Gunsmith
                L9_2 = L8_2
                L8_2 = L8_2.OpenGunsmithMainUI
                L10_2 = L7_2
                L8_2(L9_2, L10_2)
              else
                L6_2 = require
                L7_2 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam"
                L6_2 = L6_2(L7_2)
                L7_2 = L6_2.SetFromItemBase
                L8_2 = L2_2
                L9_2 = ESlotGroup
                L9_2 = L9_2.MPApply
                L7_2 = L7_2(L8_2, L9_2)
                L9_2 = L7_2
                L8_2 = L7_2.SetSlotType
                L10_2 = A0_2._curProcessSlotType
                L8_2(L9_2, L10_2)
                L8_2 = Module
                L8_2 = L8_2.Gunsmith
                L9_2 = L8_2
                L8_2 = L8_2.OpenGunsmithMainUI
                L10_2 = L7_2
                L8_2(L9_2, L10_2)
              end
            else
              L6_2 = Module
              L6_2 = L6_2.CommonTips
              L7_2 = L6_2
              L6_2 = L6_2.ShowSimpleTip
              L8_2 = _UPVALUE3_.Loc
              L8_2 = L8_2.CantGoToWeaponAssemblyNeedDownload
              L6_2(L7_2, L8_2)
            end
          else
            L6_2 = Module
            L6_2 = L6_2.CommonTips
            L7_2 = L6_2
            L6_2 = L6_2.ShowSimpleTip
            L8_2 = _UPVALUE3_.Loc
            L8_2 = L8_2.CantGoToWeaponAssembly
            L6_2(L7_2, L8_2)
          end
        else
          L6_2 = A0_2._curProcessSlot
          L6_2 = L6_2.SlotType
          L7_2 = ESlotType
          L7_2 = L7_2.MP_ArmedForceTDMProp
          if L6_2 == L7_2 then
            L6_2 = L2_2.id
            L7_2 = Server
            L7_2 = L7_2.CollectionServer
            L8_2 = L7_2
            L7_2 = L7_2.CheckMPArmPropAnyConfigSkinID
            L9_2 = L6_2
            L7_2 = L7_2(L8_2, L9_2)
            if L7_2 then
              L7_2 = Facade
              L7_2 = L7_2.UIManager
              L8_2 = L7_2
              L7_2 = L7_2.AsyncShowUI
              L9_2 = UIName2ID
              L9_2 = L9_2.ArmPropSkinSelectionMPMain
              L10_2 = nil
              L11_2 = nil
              L12_2 = L6_2
              L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
            end
          end
        end
      end
    else
      L2_2 = _UPVALUE4_
      L3_2 = "AssemblySelectionMPMain:OnAssemblyBtnClicked 报空curSelectedSelectionData = "
      L4_2 = L1_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = _UPVALUE5_.SignButtonClicked
    L3_2 = _UPVALUE6_.MPSelectionAssembly
    L2_2(L3_2)
    L2_2 = _UPVALUE5_.SetSelectionButtonID
    L3_2 = _UPVALUE6_.MPSelectionAssembly
    L2_2(L3_2)
    L2_2 = _UPVALUE5_.DoSendSelectionWeaponClickFlowLog
    L2_2()
  end
  L1_2 = Module
  L1_2 = L1_2.Guide
  L2_2 = L1_2
  L1_2 = L1_2.SendMsg
  L3_2 = EGuideMsgSig
  L3_2 = L3_2.AssemblySelectionMainChangeBtnClicked
  L1_2(L2_2, L3_2)
end

L24_1.OnAssemblyBtnClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if L1_2 == nil then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.CheckIsLocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = Module
    L2_2 = L2_2.CommonTips
    L3_2 = L2_2
    L2_2 = L2_2.ShowSimpleTip
    L4_2 = Module
    L4_2 = L4_2.ArmedForce
    L4_2 = L4_2.Config
    L4_2 = L4_2.Loc
    L4_2 = L4_2.NotUnlockTip
    L2_2(L3_2, L4_2)
  else
    L2_2 = Module
    L2_2 = L2_2.ArmedForce
    L2_2 = L2_2.Config
    L2_2 = L2_2.evtOnWeaponUpgradeBtnClicked
    L3_2 = L2_2
    L2_2 = L2_2.Invoke
    L2_2(L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.GetRepresentativeItem
    L2_2 = L2_2(L3_2)
    L4_2 = L1_2
    L3_2 = L1_2.IsOriginalPropInfo
    L3_2 = L3_2(L4_2)
    if L2_2 then
      L5_2 = L2_2
      L4_2 = L2_2.IsAssemblyItem
      L4_2 = L4_2(L5_2)
      if L4_2 then
        if L3_2 then
          L4_2 = Module
          L4_2 = L4_2.Gunsmith
          L5_2 = L4_2
          L4_2 = L4_2.OpenWeaponUpgradePanel
          L6_2 = L2_2
          L4_2(L5_2, L6_2)
        else
          L4_2 = Module
          L4_2 = L4_2.Gunsmith
          L5_2 = L4_2
          L4_2 = L4_2.OpenWeaponUpgradePanel
          L6_2 = L2_2
          L4_2(L5_2, L6_2)
        end
      end
    end
    L4_2 = Server
    L4_2 = L4_2.ArmedForceServer
    L5_2 = L4_2
    L4_2 = L4_2.GetCurArmedForceMode
    L4_2 = L4_2(L5_2)
    L5_2 = EArmedForceMode
    L5_2 = L5_2.MP
    if L4_2 == L5_2 then
      L5_2 = _UPVALUE1_.SignButtonClicked
      L6_2 = _UPVALUE2_.MPSelectionUpgrade
      L5_2(L6_2)
      L5_2 = _UPVALUE1_.SetSelectionButtonID
      L6_2 = _UPVALUE2_.MPSelectionUpgrade
      L5_2(L6_2)
    else
    end
    L5_2 = _UPVALUE1_.DoSendSelectionWeaponClickFlowLog
    L5_2()
  end
end

L24_1._OnUpgradeBtnClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._timerHandle
  if L1_2 then
    L1_2 = A0_2._timerHandle
    L2_2 = L1_2
    L1_2 = L1_2.Release
    L1_2(L2_2)
    A0_2._timerHandle = nil
  end
end

L24_1.ReleaseTimer = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = _UPVALUE1_
    L3_2 = "AssemblySelectionMPMain:OnFreshMainOrSecondaryWeaponBtnState 报空curSelectedSelectionData="
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = L1_2.bSample
  L4_2 = L1_2
  L3_2 = L1_2.CheckIsLocked
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.IsWeaponPresetNeedBuy
  L4_2 = L4_2(L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.IsOriginalPropInfo
  L5_2 = L5_2(L6_2)
  L7_2 = L1_2
  L6_2 = L1_2.CheckIsDownloaded
  L6_2 = L6_2(L7_2)
  L8_2 = L1_2
  L7_2 = L1_2.GetRepresentativeItem
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = nil
  end
  if L7_2 then
    L9_2 = L7_2
    L8_2 = L7_2.IsAssemblyItem
    L8_2 = L8_2(L9_2)
    if L8_2 then
      if not L3_2 then
        if L5_2 then
          L8_2 = A0_2._wtChangeBtn
          L9_2 = L8_2
          L8_2 = L8_2.Visible
          L8_2(L9_2)
          L8_2 = A0_2._wtChangeBtn
          L9_2 = L8_2
          L8_2 = L8_2.SetMainTitle
          L10_2 = _UPVALUE2_.Loc
          L10_2 = L10_2.GoToWeaponAssembly
          L8_2(L9_2, L10_2)
        elseif not L4_2 then
          L8_2 = A0_2._wtChangeBtn
          L9_2 = L8_2
          L8_2 = L8_2.Collapsed
          L8_2(L9_2)
        else
          L8_2 = A0_2._wtChangeBtn
          L9_2 = L8_2
          L8_2 = L8_2.Collapsed
          L8_2(L9_2)
        end
      else
        L8_2 = A0_2._wtChangeBtn
        L9_2 = L8_2
        L8_2 = L8_2.Collapsed
        L8_2(L9_2)
      end
    else
      L8_2 = A0_2._wtChangeBtn
      L9_2 = L8_2
      L8_2 = L8_2.Collapsed
      L8_2(L9_2)
    end
    L8_2 = A0_2._wtOperaBtn
    L9_2 = L8_2
    L8_2 = L8_2.SetMainTitle
    L10_2 = _UPVALUE2_.Loc
    L10_2 = L10_2.SelectionEquipBtnText
    L8_2(L9_2, L10_2)
    L8_2 = A0_2._wtOperaBtn
    L9_2 = L8_2
    L8_2 = L8_2.Visible
    L8_2(L9_2)
    if L7_2 then
      if not L3_2 then
        if L2_2 then
          if L5_2 then
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.SetIsEnabledStyle
            L10_2 = false
            L8_2(L9_2, L10_2)
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.SetMainTitle
            L10_2 = _UPVALUE2_.Loc
            L10_2 = L10_2.SelectionMPUsingBtnText
            L8_2(L9_2, L10_2)
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.Visible
            L8_2(L9_2)
          elseif not L4_2 then
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.SetIsEnabledStyle
            L10_2 = true
            L8_2(L9_2, L10_2)
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.SetMainTitle
            L10_2 = _UPVALUE2_.Loc
            L10_2 = L10_2.SelectionMPApplyWithAssmblyBtnText
            L8_2(L9_2, L10_2)
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.Visible
            L8_2(L9_2)
          else
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.SetIsEnabledStyle
            L10_2 = false
            L8_2(L9_2, L10_2)
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.SetMainTitle
            L10_2 = _UPVALUE2_.Loc
            L10_2 = L10_2.SelectionMPApplyWithAssmblyBtnText
            L8_2(L9_2, L10_2)
            L8_2 = A0_2._wtOperaBtn
            L9_2 = L8_2
            L8_2 = L8_2.Visible
            L8_2(L9_2)
          end
        else
          L8_2 = Module
          L8_2 = L8_2.ArmedForce
          L9_2 = L8_2
          L8_2 = L8_2.CheckWeaponItemIsFitCurrentArm
          L10_2 = L7_2
          L8_2 = L8_2(L9_2, L10_2)
          if L8_2 then
            if L5_2 then
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.SetIsEnabledStyle
              L11_2 = true
              L9_2(L10_2, L11_2)
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.SetMainTitle
              L11_2 = _UPVALUE2_.Loc
              L11_2 = L11_2.SelectionEquipBtnText
              L9_2(L10_2, L11_2)
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.Visible
              L9_2(L10_2)
            elseif not L4_2 then
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.SetIsEnabledStyle
              L11_2 = true
              L9_2(L10_2, L11_2)
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.SetMainTitle
              L11_2 = _UPVALUE2_.Loc
              L11_2 = L11_2.SelectionMPApplyWithAssmblyBtnText
              L9_2(L10_2, L11_2)
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.Visible
              L9_2(L10_2)
            else
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.SetIsEnabledStyle
              L11_2 = false
              L9_2(L10_2, L11_2)
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.SetMainTitle
              L11_2 = _UPVALUE2_.Loc
              L11_2 = L11_2.SelectionMPApplyWithAssmblyBtnText
              L9_2(L10_2, L11_2)
              L9_2 = A0_2._wtOperaBtn
              L10_2 = L9_2
              L9_2 = L9_2.Visible
              L9_2(L10_2)
            end
          else
            L9_2 = A0_2._wtOperaBtn
            L10_2 = L9_2
            L9_2 = L9_2.SetIsEnabledStyle
            L11_2 = false
            L9_2(L10_2, L11_2)
            L9_2 = _UPVALUE2_.Loc
            L9_2 = L9_2.NotMatchArmBtnText
            L10_2 = A0_2._wtOperaBtn
            L11_2 = L10_2
            L10_2 = L10_2.SetMainTitle
            L12_2 = L9_2
            L10_2(L11_2, L12_2)
            L10_2 = A0_2._wtOperaBtn
            L11_2 = L10_2
            L10_2 = L10_2.Visible
            L10_2(L11_2)
          end
        end
      else
        L9_2 = A0_2
        L8_2 = A0_2.GetUnlockPathBtnText
        L10_2 = L7_2.id
        L8_2, L9_2 = L8_2(L9_2, L10_2)
        L10_2 = A0_2._wtOperaBtn
        L11_2 = L10_2
        L10_2 = L10_2.SetMainTitle
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
        L10_2 = EItemUnlockSources
        L10_2 = L10_2.Activity
        if L9_2 ~= L10_2 then
          L10_2 = EItemUnlockSources
          L10_2 = L10_2.Armory
          if L9_2 ~= L10_2 then
            goto lbl_204
          end
        end
        L10_2 = A0_2._wtOperaBtn
        L11_2 = L10_2
        L10_2 = L10_2.SetIsEnabledStyle
        L12_2 = true
        L10_2(L11_2, L12_2)
        goto lbl_208
        ::lbl_204::
        L10_2 = A0_2._wtOperaBtn
        L11_2 = L10_2
        L10_2 = L10_2.SetIsEnabledStyle
        L12_2 = false
        L10_2(L11_2, L12_2)
        ::lbl_208::
        L10_2 = A0_2._wtOperaBtn
        L11_2 = L10_2
        L10_2 = L10_2.Visible
        L10_2(L11_2)
      end
    end
    L9_2 = A0_2
    L8_2 = A0_2._CheckCurWeaponFit
    L10_2 = false
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L8_2 = A0_2._wtOperaBtn
      L9_2 = L8_2
      L8_2 = L8_2.SetIsEnabledStyle
      L10_2 = false
      L8_2(L9_2, L10_2)
    end
    if not L2_2 then
      L8_2 = _UPVALUE3_.CheckWeaponAndPartExpired
      L9_2 = L7_2
      L8_2, L9_2 = L8_2(L9_2)
      if L8_2 == true or L9_2 == true then
        L10_2 = A0_2._wtOperaBtn
        L11_2 = L10_2
        L10_2 = L10_2.SetIsEnabledStyle
        L12_2 = false
        L10_2(L11_2, L12_2)
      end
    end
  end
end

L24_1.OnFreshMainOrSecondaryWeaponBtnState = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = _UPVALUE1_
    L3_2 = "AssemblySelectionMPMain:OnFreshMeleeWeaponBtnState 报空curSelectedSelectionData="
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = Module
  L2_2 = L2_2.Collection
  L3_2 = L2_2
  L2_2 = L2_2.CheckIsMeleeRandomPoolEnabled
  L2_2 = L2_2(L3_2)
  L3_2 = not L2_2 and L3_2
  L5_2 = L1_2
  L4_2 = L1_2.CheckIsLocked
  L4_2 = L4_2(L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.GetRepresentativeItem
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = nil
  end
  L6_2 = A0_2._wtChangeBtn
  L7_2 = L6_2
  L6_2 = L6_2.Collapsed
  L6_2(L7_2)
  L6_2 = A0_2._wtOperaBtn
  L7_2 = L6_2
  L6_2 = L6_2.Visible
  L6_2(L7_2)
  L6_2 = A0_2._wtOperaBtn
  L7_2 = L6_2
  L6_2 = L6_2.SetMainTitle
  L8_2 = _UPVALUE2_.Loc
  L8_2 = L8_2.SelectionEquipBtnText
  L6_2(L7_2, L8_2)
  if L5_2 then
    if not L4_2 then
      if L3_2 then
        L6_2 = A0_2._wtOperaBtn
        L7_2 = L6_2
        L6_2 = L6_2.SetIsEnabledStyle
        L8_2 = false
        L6_2(L7_2, L8_2)
        L6_2 = A0_2._wtOperaBtn
        L7_2 = L6_2
        L6_2 = L6_2.SetMainTitle
        L8_2 = _UPVALUE2_.Loc
        L8_2 = L8_2.SelectionMPUsingBtnText
        L6_2(L7_2, L8_2)
      else
        L6_2 = Module
        L6_2 = L6_2.ArmedForce
        L7_2 = L6_2
        L6_2 = L6_2.CheckWeaponItemIsFitCurrentArm
        L8_2 = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L7_2 = A0_2._wtOperaBtn
          L8_2 = L7_2
          L7_2 = L7_2.SetIsEnabledStyle
          L9_2 = true
          L7_2(L8_2, L9_2)
          L7_2 = A0_2._wtOperaBtn
          L8_2 = L7_2
          L7_2 = L7_2.SetMainTitle
          L9_2 = _UPVALUE2_.Loc
          L9_2 = L9_2.SelectionEquipBtnText
          L7_2(L8_2, L9_2)
        else
          L7_2 = A0_2._wtOperaBtn
          L8_2 = L7_2
          L7_2 = L7_2.SetIsEnabledStyle
          L9_2 = false
          L7_2(L8_2, L9_2)
          L7_2 = A0_2._wtOperaBtn
          L8_2 = L7_2
          L7_2 = L7_2.SetMainTitle
          L9_2 = _UPVALUE2_.Loc
          L9_2 = L9_2.NotMatchArmBtnText
          L7_2(L8_2, L9_2)
        end
      end
    else
      L7_2 = A0_2
      L6_2 = A0_2.GetUnlockPathBtnText
      L8_2 = L5_2.id
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      L8_2 = A0_2._wtOperaBtn
      L9_2 = L8_2
      L8_2 = L8_2.SetMainTitle
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      L8_2 = EItemUnlockSources
      L8_2 = L8_2.Activity
      if L7_2 ~= L8_2 then
        L8_2 = EItemUnlockSources
        L8_2 = L8_2.Armory
        if L7_2 ~= L8_2 then
          goto lbl_104
        end
      end
      L8_2 = A0_2._wtOperaBtn
      L9_2 = L8_2
      L8_2 = L8_2.SetIsEnabledStyle
      L10_2 = true
      L8_2(L9_2, L10_2)
      goto lbl_108
      ::lbl_104::
      L8_2 = A0_2._wtOperaBtn
      L9_2 = L8_2
      L8_2 = L8_2.SetIsEnabledStyle
      L10_2 = false
      L8_2(L9_2, L10_2)
    end
  end
  ::lbl_108::
  L6_2 = IsHD
  L6_2 = L6_2()
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2._RefreshRandomIconBtn
    L6_2(L7_2)
  end
end

L24_1.OnFreshMeleeWeaponBtnState = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = _UPVALUE1_
    L3_2 = "AssemblySelectionMPMain:OnFreshArmedForceTDMPropBtnState 报空curSelectedSelectionData="
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = L1_2.bSample
  L4_2 = L1_2
  L3_2 = L1_2.CheckIsLocked
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.GetRepresentativeItem
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = nil
  end
  L5_2 = A0_2._wtChangeBtn
  L6_2 = L5_2
  L5_2 = L5_2.Collapsed
  L5_2(L6_2)
  L5_2 = A0_2._wtChangeBtn
  L6_2 = L5_2
  L5_2 = L5_2.SetMainTitle
  L7_2 = _UPVALUE2_.Loc
  L7_2 = L7_2.GoToWeaponAssembly
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._wtOperaBtn
  L6_2 = L5_2
  L5_2 = L5_2.Visible
  L5_2(L6_2)
  L5_2 = A0_2._wtOperaBtn
  L6_2 = L5_2
  L5_2 = L5_2.SetMainTitle
  L7_2 = _UPVALUE2_.Loc
  L7_2 = L7_2.SelectionEquipBtnText
  L5_2(L6_2, L7_2)
  if L4_2 then
    L5_2 = L4_2.id
    L6_2 = Server
    L6_2 = L6_2.CollectionServer
    L7_2 = L6_2
    L6_2 = L6_2.CheckMPArmPropAnyConfigSkinID
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = A0_2._wtChangeBtn
      L7_2 = L6_2
      L6_2 = L6_2.Visible
      L6_2(L7_2)
      L6_2 = A0_2._wtChangeBtn
      L7_2 = L6_2
      L6_2 = L6_2.SetMainTitle
      L8_2 = _UPVALUE2_.Loc
      L8_2 = L8_2.ArmPropCustomBtnText
      L6_2(L7_2, L8_2)
    end
    if not L3_2 then
      if L2_2 then
        L6_2 = A0_2._wtOperaBtn
        L7_2 = L6_2
        L6_2 = L6_2.SetIsEnabledStyle
        L8_2 = false
        L6_2(L7_2, L8_2)
        L6_2 = A0_2._wtOperaBtn
        L7_2 = L6_2
        L6_2 = L6_2.SetMainTitle
        L8_2 = _UPVALUE2_.Loc
        L8_2 = L8_2.SelectionMPUsingBtnText
        L6_2(L7_2, L8_2)
      else
        L6_2 = Module
        L6_2 = L6_2.ArmedForce
        L7_2 = L6_2
        L6_2 = L6_2.CheckWeaponItemIsFitCurrentArm
        L8_2 = L4_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L7_2 = A0_2._wtOperaBtn
          L8_2 = L7_2
          L7_2 = L7_2.SetIsEnabledStyle
          L9_2 = true
          L7_2(L8_2, L9_2)
          L7_2 = A0_2._wtOperaBtn
          L8_2 = L7_2
          L7_2 = L7_2.SetMainTitle
          L9_2 = _UPVALUE2_.Loc
          L9_2 = L9_2.SelectionEquipBtnText
          L7_2(L8_2, L9_2)
        else
          L7_2 = A0_2._wtOperaBtn
          L8_2 = L7_2
          L7_2 = L7_2.SetIsEnabledStyle
          L9_2 = false
          L7_2(L8_2, L9_2)
          L7_2 = A0_2._wtOperaBtn
          L8_2 = L7_2
          L7_2 = L7_2.SetMainTitle
          L9_2 = _UPVALUE2_.Loc
          L9_2 = L9_2.NotMatchArmBtnText
          L7_2(L8_2, L9_2)
        end
      end
    else
      L7_2 = A0_2
      L6_2 = A0_2.GetUnlockPathBtnText
      L8_2 = L4_2.id
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      L8_2 = A0_2._wtOperaBtn
      L9_2 = L8_2
      L8_2 = L8_2.SetMainTitle
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      L8_2 = EItemUnlockSources
      L8_2 = L8_2.Activity
      if L7_2 ~= L8_2 then
        L8_2 = EItemUnlockSources
        L8_2 = L8_2.Armory
        if L7_2 ~= L8_2 then
          goto lbl_116
        end
      end
      L8_2 = A0_2._wtOperaBtn
      L9_2 = L8_2
      L8_2 = L8_2.SetIsEnabledStyle
      L10_2 = true
      L8_2(L9_2, L10_2)
      goto lbl_120
      ::lbl_116::
      L8_2 = A0_2._wtOperaBtn
      L9_2 = L8_2
      L8_2 = L8_2.SetIsEnabledStyle
      L10_2 = false
      L8_2(L9_2, L10_2)
    end
    ::lbl_120::
    L6_2 = A0_2._curProcessSlotType
    L7_2 = ESlotType
    L7_2 = L7_2.MP_ArmedForceTDMProp
    if L6_2 == L7_2 then
      L6_2 = L4_2
      if L6_2 then
        L7_2 = Server
        L7_2 = L7_2.CollectionServer
        L8_2 = L7_2
        L7_2 = L7_2.CheckMPArmPropAnyConfigSkinID
        L9_2 = L6_2.id
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L7_2 = Server
          L7_2 = L7_2.CollectionServer
          L8_2 = L7_2
          L7_2 = L7_2.GetMPArmPropSkinIDList
          L9_2 = L6_2.id
          L7_2 = L7_2(L8_2, L9_2)
          if L7_2 then
            L8_2 = #L7_2
            if 0 < L8_2 then
              L8_2 = CreateCallBack
              
              function L9_2(A0_3, A1_3)
                local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
                L2_3 = ipairs
                L3_3 = _UPVALUE1_
                L2_3, L3_3, L4_3 = L2_3(L3_3)
                for L5_3, L6_3 in L2_3, L3_3, L4_3 do
                  L7_3 = Server
                  L7_3 = L7_3.CollectionServer
                  L8_3 = L7_3
                  L7_3 = L7_3.IsPropWithRedDot
                  L9_3 = L6_3
                  L7_3 = L7_3(L8_3, L9_3)
                  if L7_3 then
                    L7_3 = true
                    return L7_3
                  end
                end
                L2_3 = false
                return L2_3
              end
              
              L10_2 = A0_2
              L8_2 = L8_2(L9_2, L10_2)
              L9_2 = isvalid
              L10_2 = A0_2._redDotIns
              L9_2 = L9_2(L10_2)
              if L9_2 then
                L9_2 = A0_2._redDotIns
                L10_2 = L9_2
                L9_2 = L9_2.GetIsValid
                L9_2 = L9_2(L10_2)
                if L9_2 then
                  L9_2 = Module
                  L9_2 = L9_2.ReddotTrie
                  L10_2 = L9_2
                  L9_2 = L9_2.UpdateDynamicReddot
                  L11_2 = A0_2._wtChangeBtn
                  L12_2 = EReddotTrieObserverType
                  L12_2 = L12_2.Collection
                  L13_2 = ECollectionDynamicDataType
                  L13_2 = L13_2.WeaponSkin
                  L14_2 = A0_2._redDotIns
                  L15_2 = L8_2
                  L16_2 = nil
                  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
              end
              else
                L9_2 = Module
                L9_2 = L9_2.ReddotTrie
                L10_2 = L9_2
                L9_2 = L9_2.RegisterDynamicReddot
                L11_2 = EReddotTrieObserverType
                L11_2 = L11_2.Collection
                L12_2 = ECollectionDynamicDataType
                L12_2 = L12_2.WeaponSkin
                L13_2 = L8_2
                L14_2 = nil
                L15_2 = A0_2._wtChangeBtn
                L16_2 = {}
                L17_2 = EReddotType
                L17_2 = L17_2.Normal
                L16_2[1] = L17_2
                L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
                A0_2._redDotIns = L9_2
              end
            end
          end
        end
      end
    end
  end
end

L24_1.OnFreshArmedForceTDMPropBtnState = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = Module
    L2_2 = L2_2.ArmedForce
    L2_2 = L2_2.Field
    L3_2 = L2_2
    L2_2 = L2_2.GetAssemblySelectionDataListLength
    L2_2 = L2_2(L3_2)
    if L2_2 ~= 0 then
      goto lbl_33
    end
  end
  L2_2 = A0_2._wtBtnPan1
  L3_2 = L2_2
  L2_2 = L2_2.Collapsed
  L2_2(L3_2)
  L2_2 = A0_2._wtBtnPan2
  L3_2 = L2_2
  L2_2 = L2_2.Collapsed
  L2_2(L3_2)
  L2_2 = A0_2._wtItemViewStreamline
  L3_2 = L2_2
  L2_2 = L2_2.Collapsed
  L2_2(L3_2)
  L2_2 = _UPVALUE1_
  L3_2 = "AssemblySelectionMPMain:OnFreshBtnState curSelectedSelectionData is nil! SelectionDataListLength===>"
  L4_2 = Module
  L4_2 = L4_2.ArmedForce
  L4_2 = L4_2.Field
  L5_2 = L4_2
  L4_2 = L4_2.GetAssemblySelectionDataListLength
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  do return end
  ::lbl_33::
  L2_2 = A0_2._wtBtnPan1
  L3_2 = L2_2
  L2_2 = L2_2.SelfHitTestInvisible
  L2_2(L3_2)
  L2_2 = A0_2._wtOperaBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetMainTitle
  L4_2 = _UPVALUE2_.Loc
  L4_2 = L4_2.SelectionEquipBtnText
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtOperaBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetIsEnabledStyle
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtChangeBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetIsEnabledStyle
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wtBtnPan2
  L3_2 = L2_2
  L2_2 = L2_2.Collapsed
  L2_2(L3_2)
  L2_2 = ipairs
  L3_2 = A0_2._wtUnLockTipsList
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.Collapsed
    L7_2(L8_2)
  end
  L2_2 = _UPVALUE3_.IsMpWeaponSlotType
  L3_2 = A0_2._curProcessSlot
  L3_2 = L3_2.SlotType
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.OnFreshMainOrSecondaryWeaponBtnState
    L2_2(L3_2)
  else
    L2_2 = A0_2._curProcessSlot
    L2_2 = L2_2.SlotType
    L3_2 = ESlotType
    L3_2 = L3_2.MP_MeleeWeapon
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.OnFreshMeleeWeaponBtnState
      L2_2(L3_2)
    else
      L2_2 = _UPVALUE3_.IsMPArmedForceSlotType
      L3_2 = A0_2._curProcessSlotType
      L2_2 = L2_2(L3_2)
      if L2_2 then
      else
        L2_2 = A0_2._curProcessSlot
        L2_2 = L2_2.SlotType
        L3_2 = ESlotType
        L3_2 = L3_2.MP_ArmedForceTDMProp
        if L2_2 == L3_2 then
          L3_2 = A0_2
          L2_2 = A0_2.OnFreshArmedForceTDMPropBtnState
          L2_2(L3_2)
        end
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.OnFreshUnlockTips
  L2_2(L3_2)
end

L24_1.OnFreshBtnState = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurAssemblySelectionData
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = _UPVALUE1_
    L3_2 = "AssemblySelectionMPMain:OnFreshUnlockTips 报空curSelectedSelectionData="
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = L1_2.bSample
  L4_2 = L1_2
  L3_2 = L1_2.CheckIsLocked
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.IsWeaponPresetNeedBuy
  L4_2 = L4_2(L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.IsOriginalPropInfo
  L5_2 = L5_2(L6_2)
  L7_2 = L1_2
  L6_2 = L1_2.GetRepresentativeItem
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = nil
  end
  L7_2 = true
  L8_2 = A0_2._wtUnLockTipsList
  L8_2 = L8_2[1]
  if L8_2 and L6_2 then
    L9_2 = A0_2
    L8_2 = A0_2.GetUnlockPathTipsText
    L10_2 = L6_2.id
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = _UPVALUE2_.IsMpWeaponSlotType
    L11_2 = A0_2._curProcessSlot
    L11_2 = L11_2.SlotType
    L10_2 = L10_2(L11_2)
    if L10_2 then
      if L3_2 then
        L10_2 = EItemUnlockSources
        L10_2 = L10_2.Activity
        if L9_2 ~= L10_2 then
          L10_2 = EItemUnlockSources
          L10_2 = L10_2.Armory
          if L9_2 ~= L10_2 then
            L10_2 = Server
            L10_2 = L10_2.InventoryServer
            L11_2 = L10_2
            L10_2 = L10_2.GetMPWeaponLockedInfoById
            L12_2 = L6_2.id
            L10_2 = L10_2(L11_2, L12_2)
            L11_2 = tonumber
            L12_2 = L10_2.level
            L11_2 = L11_2(L12_2)
            if not L11_2 then
              L11_2 = 0
            end
            if 0 < L11_2 then
              L12_2 = StringUtil
              L12_2 = L12_2.SequentialFormat
              L13_2 = _UPVALUE3_.Loc
              L13_2 = L13_2.NotUnlockSelectionText
              L14_2 = L10_2.level
              L12_2 = L12_2(L13_2, L14_2)
              L8_2 = L12_2
            end
          end
        end
        L10_2 = A0_2._wtUnLockTipsList
        L10_2 = L10_2[1]
        L11_2 = L10_2
        L10_2 = L10_2.SetType
        L12_2 = 2
        L10_2(L11_2, L12_2)
      elseif L5_2 then
        L7_2 = false
      elseif L4_2 then
        L10_2 = _UPVALUE3_.Loc
        L8_2 = L10_2.NeedToUpgradeComponents
        L10_2 = A0_2._wtUnLockTipsList
        L10_2 = L10_2[1]
        L11_2 = L10_2
        L10_2 = L10_2.SetType
        L12_2 = 2
        L10_2(L11_2, L12_2)
      else
        L10_2 = _UPVALUE3_.Loc
        L8_2 = L10_2.HadUpgradeComponents
        L10_2 = A0_2._wtUnLockTipsList
        L10_2 = L10_2[1]
        L11_2 = L10_2
        L10_2 = L10_2.SetType
        L12_2 = 2
        L10_2(L11_2, L12_2)
      end
      L10_2 = A0_2._wtUnLockTipsList
      L10_2 = L10_2[1]
      L11_2 = L10_2
      L10_2 = L10_2.SetMainTitle
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      if L7_2 then
        L10_2 = A0_2._wtUnLockTipsList
        L10_2 = L10_2[1]
        L11_2 = L10_2
        L10_2 = L10_2.SelfHitTestInvisible
        L10_2(L11_2)
      else
        L10_2 = A0_2._wtUnLockTipsList
        L10_2 = L10_2[1]
        L11_2 = L10_2
        L10_2 = L10_2.Collapsed
        L10_2(L11_2)
      end
    else
      L10_2 = A0_2._wtUnLockTipsList
      L10_2 = L10_2[1]
      L11_2 = L10_2
      L10_2 = L10_2.Collapsed
      L10_2(L11_2)
    end
  end
end

L24_1.OnFreshUnlockTips = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._wtOperaBtn
  L2_2 = L1_2
  L1_2 = L1_2.SelfHitTestInvisible
  L1_2(L2_2)
  L1_2 = A0_2._wtChangeBtn
  L2_2 = L1_2
  L1_2 = L1_2.SelfHitTestInvisible
  L1_2(L2_2)
end

L24_1.OnSelectionChangeFinished = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2._OnReGenerateMergeInfo
  L1_2(L2_2)
end

L24_1.OnPostUpdateDeposData = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurOperationType
  L1_2 = L1_2(L2_2)
  L2_2 = _UPVALUE1_.ESelectionOperationType
  L2_2 = L2_2.Batch
  if L1_2 == L2_2 then
  end
end

L24_1._OnReGenerateMergeInfo = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L2_2 = Module
    L2_2 = L2_2.ArmedForce
    L2_2 = L2_2.Field
    L3_2 = L2_2
    L2_2 = L2_2.GetCurOperationType
    L2_2 = L2_2(L3_2)
    L3_2 = _UPVALUE1_.ESelectionOperationType
    L3_2 = L3_2.Single
    if L2_2 == L3_2 then
      L2_2 = Module
      L2_2 = L2_2.ArmedForce
      L2_2 = L2_2.Field
      L3_2 = L2_2
      L2_2 = L2_2.GetCurAssemblySelectionData
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L4_2 = L2_2
        L3_2 = L2_2.IsOwnItem
        L5_2 = A1_2
        L3_2 = L3_2(L4_2, L5_2)
        if L3_2 then
          L3_2 = A1_2.CurDurability
          L4_2 = L2_2.durability
          if L3_2 ~= L4_2 then
          end
        end
      end
    end
    L2_2 = Module
    L2_2 = L2_2.ArmedForce
    L2_2 = L2_2.Field
    L3_2 = L2_2
    L2_2 = L2_2.GetCurAssemblySelectionData
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L4_2 = A0_2
      L3_2 = A0_2._OnCommonItemClicked
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
end

L24_1._OnItemDataChanged = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.InitBySlotClicked
  L3_2 = A0_2._curProcessSlotType
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurOperaAssemblySelectionDataIdx
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.DoSelectCommonItem
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L24_1._OnHeroUsed = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._wtWaterFallList
  L3_2 = L2_2
  L2_2 = L2_2.RefreshAllItems
  L2_2(L3_2)
end

L24_1._OnCSAuctionGetSaleListBatchRes = L42_1

function L42_1(A0_2)
  local L1_2
  L1_2 = A0_2._weaponPresetDataList
  L1_2 = #L1_2
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L24_1.OnGetPresetCount = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2 + 1
  L4_2 = A0_2._weaponPresetDataList
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    return
  end
  L6_2 = A2_2
  L5_2 = A2_2.InitData
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A0_2._onPresetCheckedTabIndexChangedCB
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2._weaponPresetIndex
  if L3_2 == L5_2 then
    L6_2 = A2_2
    L5_2 = A2_2.SetSelected
    L7_2 = true
    L5_2(L6_2, L7_2)
  else
    L6_2 = A2_2
    L5_2 = A2_2.SetSelected
    L7_2 = false
    L5_2(L6_2, L7_2)
  end
end

L24_1.OnPresetProcessTabItemWidget = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = Facade
    L2_2 = L2_2.UIManager
    L3_2 = L2_2
    L2_2 = L2_2.GetSubUI
    L4_2 = A0_2
    L5_2 = UIName2ID
    L5_2 = L5_2.DFCommonButtonV3S1
    L6_2 = A0_2._wtDFCommonButtonV3S1InsId
    L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L4_2 = getfromweak
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.Collapsed
      L5_2(L6_2)
    end
    L5_2 = A0_2._wtImportSchemeCanvas
    L6_2 = L5_2
    L5_2 = L5_2.Collapsed
    L5_2(L6_2)
    L5_2 = L0_1
    L6_2 = "AssemblySelectionMPMain:OnCheckedBoxStateChangedNative 打开,隐藏unlockLvBtn和导入方案按钮"
    L5_2(L6_2)
  else
    L2_2 = Facade
    L2_2 = L2_2.UIManager
    L3_2 = L2_2
    L2_2 = L2_2.GetSubUI
    L4_2 = A0_2
    L5_2 = UIName2ID
    L5_2 = L5_2.DFCommonButtonV3S1
    L6_2 = A0_2._wtDFCommonButtonV3S1InsId
    L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L4_2 = getfromweak
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.Visible
      L5_2(L6_2)
    end
    L6_2 = A0_2
    L5_2 = A0_2.TryVisibleImportScheme
    L5_2(L6_2)
    L5_2 = L0_1
    L6_2 = "AssemblySelectionMPMain:OnCheckedBoxStateChangedNative 合上,重新显示unlockLvBtn和尝试显示导入方案按钮"
    L5_2(L6_2)
  end
  L2_2 = _UPVALUE2_.SignButtonClicked
  L3_2 = _UPVALUE3_.MPSelectionPreset
  L2_2(L3_2)
end

L24_1.OnCheckedBoxStateChangedNative = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A1_2 ~= 1 then
    L2_2 = nil
    L3_2 = A0_2._weaponPresetDataList
    L3_2 = L3_2[A1_2]
    if L3_2 then
      L4_2 = L3_2.bOriginal
      if L4_2 then
        L4_2 = Module
        L4_2 = L4_2.ArmedForce
        L4_2 = L4_2.Field
        L5_2 = L4_2
        L4_2 = L4_2.GetCurAssemblySelectionData
        L4_2 = L4_2(L5_2)
        L6_2 = L4_2
        L5_2 = L4_2.GetRepresentativeItem
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L7_2 = L5_2
          L6_2 = L5_2.GetRawPropInfo
          L6_2 = L6_2(L7_2)
          L2_2 = L6_2
        end
      else
        L2_2 = L3_2.propInfo
      end
    end
    if L2_2 and L3_2 then
      L5_2 = A0_2
      L4_2 = A0_2._CheckPropInfoFitIntoSlot
      L6_2 = L2_2
      L7_2 = L3_2.bOriginal
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if not L4_2 then
        return
      end
    end
    if L3_2 then
      L4_2 = L3_2.propInfo
      if L4_2 then
        L4_2 = L3_2.propInfo
        L5_2 = ItemBase
        L6_2 = L5_2
        L5_2 = L5_2.NewIns
        L7_2 = L4_2.id
        L8_2 = L4_2.num
        L9_2 = L4_2.gid
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
        L7_2 = L5_2
        L6_2 = L5_2.SetRawPropInfo
        L8_2 = L4_2
        L6_2(L7_2, L8_2)
        L6_2 = _UPVALUE1_.CheckWeaponAndPartExpired
        L7_2 = L5_2
        L6_2, L7_2 = L6_2(L7_2)
        if L6_2 == true or L7_2 == true then
          L8_2 = Module
          L8_2 = L8_2.CommonTips
          L9_2 = L8_2
          L8_2 = L8_2.ShowSimpleTip
          L10_2 = _UPVALUE2_.Loc
          L10_2 = L10_2.ExpiredPlanCannotUse
          L8_2(L9_2, L10_2)
          return
        end
      end
    end
  end
  L2_2 = A0_2._weaponPresetIndex
  if L2_2 ~= A1_2 then
    L2_2 = A0_2._wtPresetDownBoxInsId
    if L2_2 then
      L2_2 = Facade
      L2_2 = L2_2.UIManager
      L3_2 = L2_2
      L2_2 = L2_2.GetSubUI
      L4_2 = A0_2
      L5_2 = UIName2ID
      L5_2 = L5_2.CommonItemViewDropDownBox
      L6_2 = A0_2._wtPresetDownBoxInsId
      L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      L4_2 = getfromweak
      L5_2 = L2_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = L4_2.ScrollGridBox
        L6_2 = L5_2
        L5_2 = L5_2.GetItemByIndex
        L7_2 = A0_2._weaponPresetIndex
        L7_2 = L7_2 - 1
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L7_2 = L5_2
          L6_2 = L5_2.SetSelected
          L8_2 = false
          L6_2(L7_2, L8_2)
        end
        A0_2._weaponPresetIndex = A1_2
        L6_2 = L4_2.ScrollGridBox
        L7_2 = L6_2
        L6_2 = L6_2.GetItemByIndex
        L8_2 = A0_2._weaponPresetIndex
        L8_2 = L8_2 - 1
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L8_2 = L6_2
          L7_2 = L6_2.SetSelected
          L9_2 = true
          L7_2(L8_2, L9_2)
        end
        L7_2 = Module
        L7_2 = L7_2.ArmedForce
        L7_2 = L7_2.Field
        L8_2 = L7_2
        L7_2 = L7_2.GetCurAssemblySelectionData
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L9_2 = A0_2
          L8_2 = A0_2._OnCommonItemClicked
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
end

L24_1.OnPresetCheckedTabIndexChanged = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = _UPVALUE0_.Loc
  L2_2 = L2_2.NotUnlockSelectionDepos
  L3_2 = Server
  L3_2 = L3_2.ItemUnlockPathServer
  L4_2 = L3_2
  L3_2 = L3_2.GetPreferredItemUnlockPathRegistryItem
  L5_2 = EArmedForceMode
  L5_2 = L5_2.MP
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  if L3_2 then
    L5_2 = L3_2.source
    L6_2 = EItemUnlockSources
    L6_2 = L6_2.Activity
    if L5_2 == L6_2 then
      L5_2 = _UPVALUE0_.Loc
      L2_2 = L5_2.NotUnlock2Jump
      L4_2 = L3_2.source
    else
      L5_2 = L3_2.source
      L6_2 = EItemUnlockSources
      L6_2 = L6_2.Armory
      if L5_2 == L6_2 then
        L5_2 = _UPVALUE0_.Loc
        L2_2 = L5_2.NotUnlock2Jump
        L4_2 = L3_2.source
      end
    end
  end
  L5_2 = L2_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L24_1.GetUnlockPathBtnText = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = _UPVALUE0_.Loc
  L2_2 = L2_2.NotUnlockSelectionDepos
  L3_2 = Server
  L3_2 = L3_2.ItemUnlockPathServer
  L4_2 = L3_2
  L3_2 = L3_2.GetPreferredItemUnlockPathRegistryItem
  L5_2 = EArmedForceMode
  L5_2 = L5_2.MP
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  if L3_2 then
    L5_2 = L3_2.source
    L6_2 = EItemUnlockSources
    L6_2 = L6_2.Activity
    if L5_2 == L6_2 then
      L5_2 = _UPVALUE0_.Loc
      L2_2 = L5_2.NotUnlockSelectionActivity
      L4_2 = L3_2.source
    else
      L5_2 = L3_2.source
      L6_2 = EItemUnlockSources
      L6_2 = L6_2.Armory
      if L5_2 == L6_2 then
        L5_2 = _UPVALUE0_.Loc
        L2_2 = L5_2.NotUnlockSelectionArmory
        L4_2 = L3_2.source
      end
    end
  end
  L5_2 = L2_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L24_1.GetUnlockPathTipsText = L42_1

function L42_1(A0_2, A1_2)
end

L24_1._OnHandleMouseButtonUpEvent = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = _UPVALUE0_.GetParentWidgetByClassName
  L3_2 = A1_2
  L4_2 = "WBP_SelectionAssemblyDeposCell_V1_C"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._wtWaterFallList
  L4_2 = L3_2
  L3_2 = L3_2.GetIndexByItem
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L3_2
  L4_2[1] = L5_2
  return L4_2
end

L24_1._WaterfallFocusProxyMaker = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2[1]
  L3_2 = A0_2._wtWaterFallList
  L4_2 = L3_2
  L3_2 = L3_2.GetItemByIndex
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    return L3_2
  end
  L4_2 = nil
  return L4_2
end

L24_1._WaterfallFocusProxyResolver = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = EUINavigation
  L2_2 = L2_2.Down
  if A1_2 == L2_2 then
    L2_2 = A0_2._wtWaterFallList
    L3_2 = L2_2
    L2_2 = L2_2.ScrollToIndex
    L4_2 = 1
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtWaterFallList
    L3_2 = L2_2
    L2_2 = L2_2.GetItemByIndex
    L4_2 = 1
    L2_2 = L2_2(L3_2, L4_2)
    return L2_2
  else
    L2_2 = EUINavigation
    L2_2 = L2_2.Up
    if A1_2 == L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2._OnGetItemCount
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2._wtWaterFallList
      L4_2 = L3_2
      L3_2 = L3_2.ScrollToIndex
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
      L3_2 = A0_2._wtWaterFallList
      L4_2 = L3_2
      L3_2 = L3_2.GetItemByIndex
      L5_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2)
      return L3_2
    else
      L2_2 = nil
      return L2_2
    end
  end
end

L24_1._CustomBoundaryRule = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    return
  end
  if A1_2 then
    L2_2 = _UPVALUE1_.RegisterNavigationGroup
    L3_2 = A0_2._wtWaterFallList
    L4_2 = A0_2
    L5_2 = "Hittest"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2._wtNavGroup = L2_2
    L2_2 = A0_2._wtNavGroup
    if L2_2 then
      L2_2 = A0_2._wtNavGroup
      L3_2 = L2_2
      L2_2 = L2_2.SetSimulatedClickIsIgnored
      L4_2 = true
      L2_2(L3_2, L4_2)
      L2_2 = A0_2._wtNavGroup
      L3_2 = L2_2
      L2_2 = L2_2.AddNavWidgetToArray
      L4_2 = A0_2._wtWaterFallList
      L2_2(L3_2, L4_2)
      L2_2 = A0_2._wtNavGroup
      L3_2 = L2_2
      L2_2 = L2_2.SetScrollRecipient
      L4_2 = A0_2._wtWaterFallList
      L2_2(L3_2, L4_2)
      L2_2 = A0_2._wtNavGroup
      L3_2 = L2_2
      L2_2 = L2_2.SetWidgetFocusedAction
      L4_2 = _UPVALUE2_.Click
      L2_2(L3_2, L4_2)
      L2_2 = _UPVALUE1_.BindCustomFocusProxy
      L3_2 = A0_2._wtNavGroup
      L4_2 = A0_2._WaterfallFocusProxyMaker
      L5_2 = A0_2._WaterfallFocusProxyResolver
      L6_2 = A0_2
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = _UPVALUE1_.BindCustomBoundaryNavRule
      L3_2 = A0_2._wtNavGroup
      L4_2 = A0_2._CustomBoundaryRule
      L5_2 = A0_2
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = A0_2._wtNavGroup
      L3_2 = L2_2
      L2_2 = L2_2.GetOwnerNavStrategy
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L4_2 = L2_2
        L3_2 = L2_2.SetDifferentParentTransStrategy
        L5_2 = _UPVALUE3_.LastFocusedOrHittestOrDistance
        L3_2(L4_2, L5_2)
      end
    end
    L2_2 = A0_2._wtItemViewStreamline
    L3_2 = L2_2
    L2_2 = L2_2.Wnd
    L4_2 = "_wRealContentSlot"
    L5_2 = UIWidgetBase
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = A0_2._wtNavGroup_RealContentSlot
    if not L3_2 then
      L3_2 = _UPVALUE1_.RegisterNavigationGroup
      L4_2 = L2_2
      L5_2 = A0_2
      L6_2 = "Hittest"
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      A0_2._wtNavGroup_RealContentSlot = L3_2
      L3_2 = A0_2._wtNavGroup_RealContentSlot
      if L3_2 then
        L3_2 = A0_2._wtNavGroup_RealContentSlot
        L4_2 = L3_2
        L3_2 = L3_2.AddNavWidgetToArray
        L5_2 = L2_2
        L3_2(L4_2, L5_2)
        L3_2 = A0_2._wtNavGroup_RealContentSlot
        L4_2 = L3_2
        L3_2 = L3_2.SetScrollRecipient
        L5_2 = A0_2._wtItemViewStreamline_ScrollBox
        L3_2(L4_2, L5_2)
        L3_2 = A0_2._wtNavGroup_RealContentSlot
        L4_2 = L3_2
        L3_2 = L3_2.GetOwnerNavStrategy
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L5_2 = L3_2
          L4_2 = L3_2.SetDifferentParentTransStrategy
          L6_2 = _UPVALUE3_.LastFocusedOrHittestOrDistance
          L4_2(L5_2, L6_2)
        end
      end
    end
    L3_2 = _UPVALUE1_.EnableDynamicNavConfig
    L4_2 = _UPVALUE1_.EUINavDynamicType
    L4_2 = L4_2.NoA_Direction
    L5_2 = A0_2
    L3_2(L4_2, L5_2)
  else
    L2_2 = _UPVALUE1_.RemoveNavigationGroup
    L3_2 = A0_2
    L2_2(L3_2)
    A0_2._wtNavGroup = nil
    A0_2._wtNavGroupPresetDropDown = nil
    A0_2._wtNavGroup_RealContentSlot = nil
    L2_2 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
    L3_2 = A0_2
    L2_2(L3_2)
    L2_2 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
    L3_2 = A0_2._wtItemViewStreamline
    L2_2(L3_2)
  end
end

L24_1._EnableNavigation = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = _UPVALUE0_.DisableDynamicNavConfigsbyWidget
  L2_2 = A0_2
  L1_2(L2_2)
end

L24_1._EnbalePresetDownBoxFocus = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = _UPVALUE0_.EnableDynamicNavConfig
  L2_2 = _UPVALUE0_.EUINavDynamicType
  L2_2 = L2_2.NoA_Direction
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L24_1._DisablePresetDownBoxFocus = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = A0_2._Equip
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddInputActionBinding
    L3_2 = "Assembly_Equip_Gamepad"
    L4_2 = EInputEvent
    L4_2 = L4_2.IE_Pressed
    L5_2 = A0_2._ShortcutEventOnProcessBtnClicked
    L6_2 = A0_2
    L7_2 = EDisplayInputActionPriority
    L7_2 = L7_2.UI_Stack
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    A0_2._Equip = L1_2
    L1_2 = A0_2._wtOperaBtn
    L2_2 = L1_2
    L1_2 = L1_2.SetDisplayInputAction
    L3_2 = "Assembly_Equip_Gamepad"
    L4_2 = true
    L5_2 = nil
    L6_2 = true
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  end
  L1_2 = A0_2._Modification
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddInputActionBinding
    L3_2 = "Assembly_Modification_Gamepad"
    L4_2 = EInputEvent
    L4_2 = L4_2.IE_Pressed
    L5_2 = A0_2._ShortcutEventOnAssemblyBtnClicked
    L6_2 = A0_2
    L7_2 = EDisplayInputActionPriority
    L7_2 = L7_2.UI_Stack
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    A0_2._Modification = L1_2
    L1_2 = A0_2._wtChangeBtn
    L2_2 = L1_2
    L1_2 = L1_2.SetDisplayInputAction
    L3_2 = "Assembly_Modification_Gamepad"
    L4_2 = true
    L5_2 = nil
    L6_2 = true
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  end
  L1_2 = A0_2._WeaponRotation_X
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddAxisInputActionBinding
    L3_2 = "Common_Right_X"
    L4_2 = A0_2._HandleCameraRotation_X
    L5_2 = A0_2
    L6_2 = EDisplayInputActionPriority
    L6_2 = L6_2.UI_Stack
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    A0_2._WeaponRotation_X = L1_2
  end
  L1_2 = A0_2._WeaponRotation_Y
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddAxisInputActionBinding
    L3_2 = "Common_Right_Y"
    L4_2 = A0_2._HandleCameraRotation_Y
    L5_2 = A0_2
    L6_2 = EDisplayInputActionPriority
    L6_2 = L6_2.UI_Stack
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    A0_2._WeaponRotation_Y = L1_2
  end
  L1_2 = A0_2._hImportScheme
  if not L1_2 then
    L1_2 = A0_2._wtImportSchemeCanvas
    L2_2 = L1_2
    L1_2 = L1_2.IsVisible
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.AddInputActionBinding
      L3_2 = "Common_RightStickClick_Gamepad"
      L4_2 = EInputEvent
      L4_2 = L4_2.IE_Pressed
      L5_2 = A0_2._ShortcutEventOnImportSchemeBtnClicked
      L6_2 = A0_2
      L7_2 = EDisplayInputActionPriority
      L7_2 = L7_2.UI_Stack
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
      A0_2._hImportScheme = L1_2
      L1_2 = A0_2._wtImportSchemeBtn
      L2_2 = L1_2
      L1_2 = L1_2.SetDisplayInputAction
      L3_2 = "Common_RightStickClick_Gamepad"
      L4_2 = true
      L5_2 = nil
      L6_2 = true
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    end
  end
  L1_2 = A0_2._hRandomPool
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._hRandomPool
    L1_2(L2_2, L3_2)
    A0_2._hRandomPool = nil
  end
  L1_2 = {}
  L2_2 = A0_2._curProcessSlot
  if L2_2 then
    L2_2 = A0_2._curProcessSlot
    L2_2 = L2_2.SlotType
    L3_2 = ESlotType
    L3_2 = L3_2.MP_MeleeWeapon
    if L2_2 == L3_2 then
      L2_2 = Module
      L2_2 = L2_2.ArmedForce
      L2_2 = L2_2.Field
      L3_2 = L2_2
      L2_2 = L2_2.GetCurAssemblySelectionData
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = L2_2.isRandom
        if not L3_2 then
          L4_2 = L2_2
          L3_2 = L2_2.GetRepresentativeItem
          L3_2 = L3_2(L4_2)
          if L3_2 then
            L4_2 = L3_2.id
            if L4_2 ~= 18100000002 then
              L4_2 = _UPVALUE1_.GetSkinIDFromPropinfo
              L6_2 = L3_2
              L5_2 = L3_2.GetRawPropInfo
              L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
              L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
              if L4_2 and L4_2 ~= 0 then
                L5_2 = _UPVALUE2_.CheckIsMeleeRandomPoolEnabled
                L5_2 = L5_2()
                if L5_2 then
                  L5_2 = _UPVALUE2_.CheckIsMeleeSkinInRandomPool
                  L6_2 = L4_2
                  L5_2 = L5_2(L6_2)
                  if L5_2 then
                    L6_2 = A0_2
                    L5_2 = A0_2.AddInputActionBinding
                    L7_2 = "GunSkin_RemoveFromRandomPool"
                    L8_2 = EInputEvent
                    L8_2 = L8_2.IE_Pressed
                    L9_2 = A0_2._RemoveFromRandomSkinPool
                    L10_2 = A0_2
                    L11_2 = EDisplayInputActionPriority
                    L11_2 = L11_2.UI_Stack
                    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
                    A0_2._hRandomPool = L5_2
                    L5_2 = table
                    L5_2 = L5_2.insert
                    L6_2 = L1_2
                    L7_2 = {}
                    L7_2.actionName = "GunSkin_RemoveFromRandomPool"
                    L8_2 = A0_2._RemoveFromRandomSkinPool
                    L7_2.func = L8_2
                    L7_2.caller = A0_2
                    L7_2.bUIOnly = false
                    L7_2.bHideIcon = false
                    L5_2(L6_2, L7_2)
                  else
                    L6_2 = A0_2
                    L5_2 = A0_2.AddInputActionBinding
                    L7_2 = "GunSkin_AddToRandomPool"
                    L8_2 = EInputEvent
                    L8_2 = L8_2.IE_Pressed
                    L9_2 = A0_2._AddToRandomSkinPool
                    L10_2 = A0_2
                    L11_2 = EDisplayInputActionPriority
                    L11_2 = L11_2.UI_Stack
                    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
                    A0_2._hRandomPool = L5_2
                    L5_2 = table
                    L5_2 = L5_2.insert
                    L6_2 = L1_2
                    L7_2 = {}
                    L7_2.actionName = "GunSkin_AddToRandomPool"
                    L8_2 = A0_2._AddToRandomSkinPool
                    L7_2.func = L8_2
                    L7_2.caller = A0_2
                    L7_2.bUIOnly = false
                    L7_2.bHideIcon = false
                    L5_2(L6_2, L7_2)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L2_2 = Module
  L2_2 = L2_2.CommonBar
  L3_2 = L2_2
  L2_2 = L2_2.SetBottomBarTempInputSummaryList
  L4_2 = L1_2
  L5_2 = false
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L24_1._InitShortcuts = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = A0_2._Upgrage
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._Upgrage
    L1_2(L2_2, L3_2)
    A0_2._Upgrage = nil
  end
  L1_2 = A0_2._Equip
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._Equip
    L1_2(L2_2, L3_2)
    A0_2._Equip = nil
  end
  L1_2 = A0_2._Modification
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._Modification
    L1_2(L2_2, L3_2)
    A0_2._Modification = nil
  end
  L1_2 = A0_2._WeaponRotation_X
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._WeaponRotation_X
    L1_2(L2_2, L3_2)
    A0_2._WeaponRotation_X = nil
  end
  L1_2 = A0_2._WeaponRotation_Y
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._WeaponRotation_Y
    L1_2(L2_2, L3_2)
    A0_2._WeaponRotation_Y = nil
  end
  L1_2 = A0_2._hImportScheme
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._hImportScheme
    L1_2(L2_2, L3_2)
    A0_2._hImportScheme = nil
  end
  L1_2 = A0_2._hRandomPool
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._hRandomPool
    L1_2(L2_2, L3_2)
    A0_2._hRandomPool = nil
  end
end

L24_1._RemoveShortcuts = L42_1

function L42_1(A0_2)
  local L1_2
end

L24_1.OnAssemblyBtnFocusReceived = L42_1

function L42_1(A0_2)
  local L1_2
end

L24_1.OnAssemblyBtnFocusLost = L42_1

function L42_1(A0_2)
  local L1_2
end

L24_1._OnUpgradeBtnFocusReceived = L42_1

function L42_1(A0_2)
  local L1_2
end

L24_1._OnUpgradeBtnFocusLost = L42_1

function L42_1(A0_2)
  local L1_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = false
    return L1_2
  end
end

L24_1.IsBtnGroupFocus = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = A0_2._wtOperaBtn
    if L1_2 then
      L1_2 = A0_2._wtOperaBtn
      L2_2 = L1_2
      L1_2 = L1_2.IsVisible
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.IsBtnGroupFocus
        L1_2 = L1_2(L2_2)
        if not L1_2 then
          L1_2 = A0_2._wtOperaBtn
          L2_2 = L1_2
          L1_2 = L1_2.ButtonClick
          L1_2(L2_2)
        end
      end
    end
  end
end

L24_1._ShortcutEventOnProcessBtnClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = A0_2._wtChangeBtn
    if L1_2 then
      L1_2 = A0_2._wtChangeBtn
      L2_2 = L1_2
      L1_2 = L1_2.IsVisible
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2._wtChangeBtn
        L2_2 = L1_2
        L1_2 = L1_2.ButtonClick
        L1_2(L2_2)
      end
    end
  end
end

L24_1._ShortcutEventOnAssemblyBtnClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = _UPVALUE0_.IsMpWeaponSlotType
  L2_2 = A0_2._curProcessSlotType
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = Module
    L1_2 = L1_2.ArmedForce
    L1_2 = L1_2.Field
    L2_2 = L1_2
    L1_2 = L1_2.GetCurAssemblySelectionData
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.CheckIsLocked
      L2_2 = L2_2(L3_2)
      if not L2_2 then
        L3_2 = A0_2._wtImportSchemeCanvas
        L4_2 = L3_2
        L3_2 = L3_2.SelfHitTestInvisible
        L3_2(L4_2)
      else
        L3_2 = A0_2._wtImportSchemeCanvas
        L4_2 = L3_2
        L3_2 = L3_2.Collapsed
        L3_2(L4_2)
      end
    else
      L2_2 = A0_2._wtImportSchemeCanvas
      L3_2 = L2_2
      L2_2 = L2_2.SelfHitTestInvisible
      L2_2(L3_2)
    end
  else
    L1_2 = A0_2._wtImportSchemeCanvas
    L2_2 = L1_2
    L1_2 = L1_2.Collapsed
    L1_2(L2_2)
  end
end

L24_1.TryVisibleImportScheme = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._wtPresetDownBoxInsId
  if L1_2 then
    L1_2 = Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.GetSubUI
    L3_2 = A0_2
    L4_2 = UIName2ID
    L4_2 = L4_2.CommonItemViewDropDownBox
    L5_2 = A0_2._wtPresetDownBoxInsId
    L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    L3_2 = getfromweak
    L4_2 = L1_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.RefreshTab
      L4_2(L5_2)
      L5_2 = L3_2
      L4_2 = L3_2.IsChecked
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L6_2 = L3_2
        L5_2 = L3_2.SwitchCheckButtonState
        L7_2 = ECheckButtonState
        L7_2 = L7_2.Unchecked
        L5_2(L6_2, L7_2)
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.TryVisibleImportScheme
  L1_2(L2_2)
end

L24_1.ClosePresetDownBox = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = _UPVALUE0_.IsMpWeaponSlotType
  L2_2 = A0_2._curProcessSlotType
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = Module
    L1_2 = L1_2.ArmedForce
    L1_2 = L1_2.Field
    L2_2 = L1_2
    L1_2 = L1_2.GetCurOperaAssemblySelectionDataIdx
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = Module
      L2_2 = L2_2.ArmedForce
      L2_2 = L2_2.Field
      L3_2 = L2_2
      L2_2 = L2_2.GetAssemblySelectionDataByIdx
      L4_2 = L1_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L4_2 = L2_2
        L3_2 = L2_2.GetCurWeaponPresetData
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L4_2 = nil
          L5_2 = A0_2._weaponPresetIndex
          if 1 < L5_2 then
            L5_2 = L3_2.presetPropInfo
            if L5_2 then
              L4_2 = L3_2.presetPropInfo
          end
          else
            L6_2 = L2_2
            L5_2 = L2_2.GetRepresentativeItem
            L5_2 = L5_2(L6_2)
            if L5_2 then
              L7_2 = L5_2
              L6_2 = L5_2.GetRawPropInfo
              L6_2 = L6_2(L7_2)
              if L6_2 then
                goto lbl_43
                L4_2 = L6_2 or L4_2
              end
            end
            L4_2 = nil
          end
          ::lbl_43::
          if L4_2 then
            L5_2 = {}
            L6_2 = deepcopy
            L7_2 = L5_2
            L8_2 = L4_2
            L6_2(L7_2, L8_2)
            L6_2 = _UPVALUE2_.CreateParam4AssemblyMP
            L7_2 = L5_2
            L6_2 = L6_2(L7_2)
            L7_2 = Module
            L7_2 = L7_2.Gunsmith
            L8_2 = L7_2
            L7_2 = L7_2.OpenSolutionShareUI
            L9_2 = L6_2
            L7_2(L8_2, L9_2)
          else
            L5_2 = _UPVALUE3_
            L6_2 = "AssemblySelectionMPMain:OnImportSchemeBtnClicked weaponItem or propInfo is nil!!!"
            L7_2 = A0_2._curProcessSlotType
            L8_2 = L1_2
            L9_2 = A0_2._weaponPresetIndex
            L5_2(L6_2, L7_2, L8_2, L9_2)
          end
        else
          L4_2 = _UPVALUE3_
          L5_2 = "AssemblySelectionMPMain:OnImportSchemeBtnClicked is curWeaponPresetData is nil!!!"
          L6_2 = A0_2._curProcessSlotType
          L7_2 = L1_2
          L8_2 = A0_2._weaponPresetIndex
          L4_2(L5_2, L6_2, L7_2, L8_2)
        end
      else
        L3_2 = _UPVALUE3_
        L4_2 = "AssemblySelectionMPMain:OnImportSchemeBtnClicked assemblySelectionData is nil!!!"
        L5_2 = A0_2._curProcessSlotType
        L6_2 = L1_2
        L3_2(L4_2, L5_2, L6_2)
      end
    else
      L2_2 = _UPVALUE3_
      L3_2 = "AssemblySelectionMPMain:OnImportSchemeBtnClicked posIdx is nil!!!"
      L4_2 = A0_2._curProcessSlotType
      L2_2(L3_2, L4_2)
    end
  else
    L1_2 = _UPVALUE3_
    L2_2 = "AssemblySelectionMPMain:OnImportSchemeBtnClicked is not MpWeaponSlotType!!!"
    L3_2 = A0_2._curProcessSlotType
    L1_2(L2_2, L3_2)
  end
end

L24_1.OnImportSchemeBtnClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = A0_2._wtImportSchemeCanvas
    if L1_2 then
      L1_2 = A0_2._wtImportSchemeCanvas
      L2_2 = L1_2
      L1_2 = L1_2.IsVisible
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2._wtImportSchemeBtn
        if L1_2 then
          L1_2 = A0_2._wtImportSchemeBtn
          L2_2 = L1_2
          L1_2 = L1_2.ButtonClick
          L1_2(L2_2)
        end
      end
    end
  end
end

L24_1._ShortcutEventOnImportSchemeBtnClicked = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = A0_2.HallMainDisplayCtrl
  if not L1_2 then
    L1_2 = _UPVALUE1_.Get
    L2_2 = GetGameInstance
    L2_2 = L2_2()
    L1_2 = L1_2(L2_2)
    A0_2.HallMainDisplayCtrl = L1_2
  end
end

L24_1._InitHallMainDisplayCtrl = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    return
  end
  L2_2 = isvalid
  L3_2 = A0_2.HallMainDisplayCtrl
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = isvalid
    L3_2 = A0_2.HallMainDisplayCtrl
    L3_2 = L3_2.CameraCtrlComponent
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_22
    end
  end
  L2_2 = _UPVALUE1_
  L3_2 = "[HallMainDisplayCtrl][_EnableRotationbyGamepad]"
  L4_2 = "HallMainDisplayCtrl Init Failed!"
  L2_2(L3_2, L4_2)
  do return end
  ::lbl_22::
  if A1_2 then
    L2_2 = A0_2.HallMainDisplayCtrl
    L2_2 = L2_2.CameraCtrlComponent
    L3_2 = L2_2
    L2_2 = L2_2.OnLeftMouseButtonDown
    L2_2(L3_2)
    A0_2._bCameraStartRotation = true
  else
    L2_2 = A0_2.HallMainDisplayCtrl
    L2_2 = L2_2.CameraCtrlComponent
    L3_2 = L2_2
    L2_2 = L2_2.OnLeftMouseButtonUp
    L2_2(L3_2)
    A0_2._bCameraStartRotation = false
  end
end

L24_1._EnableRotationbyGamepad = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._RotationVec
  L2_2.X = A1_2
  L3_2 = A0_2
  L2_2 = A0_2._HandleCameraRotation
  L2_2(L3_2)
end

L24_1._HandleCameraRotation_X = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._RotationVec
  L2_2.Y = A1_2
  L3_2 = A0_2
  L2_2 = A0_2._HandleCameraRotation
  L2_2(L3_2)
end

L24_1._HandleCameraRotation_Y = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = _UPVALUE1_.IsGamepad
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = _UPVALUE1_.IsEquipZero
    L2_2 = A0_2._RotationVec
    L2_2 = L2_2.X
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      goto lbl_29
    end
    L1_2 = _UPVALUE1_.IsEquipZero
    L2_2 = A0_2._RotationVec
    L2_2 = L2_2.Y
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      goto lbl_29
    end
  end
  L1_2 = A0_2._bCameraStartRotation
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2._EnableRotationbyGamepad
    L3_2 = false
    L1_2(L2_2, L3_2)
  end
  do return end
  ::lbl_29::
  L1_2 = A0_2._bCameraStartRotation
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2._EnableRotationbyGamepad
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
  L1_2 = isvalid
  L2_2 = A0_2.HallMainDisplayCtrl
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = isvalid
    L2_2 = A0_2.HallMainDisplayCtrl
    L2_2 = L2_2.CameraCtrlComponent
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = 5
      L2_2 = A0_2.HallMainDisplayCtrl
      L2_2 = L2_2.CameraCtrlComponent
      L3_2 = L2_2
      L2_2 = L2_2.OnRotationByGamepad
      L4_2 = A0_2._RotationVec
      L4_2 = L4_2.X
      L4_2 = L4_2 * L1_2
      L5_2 = A0_2._RotationVec
      L5_2 = L5_2.Y
      L5_2 = L5_2 * L1_2
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L24_1._HandleCameraRotation = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2._curProcessSlotType
  L3_2 = ESlotType
  L3_2 = L3_2.MP_MeleeWeapon
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2._InternalSetDownloadPanel
    L4_2 = false
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A1_2.id
  L3_2 = A1_2.GetRawPropInfo
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.GetRawPropInfo
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2 or L4_2
    if L3_2 then
      L4_2 = _UPVALUE1_.GetSkinIDFromPropinfo
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
    end
    if L4_2 and L4_2 ~= 0 then
      L2_2 = L4_2
    end
  end
  L3_2 = Module
  L3_2 = L3_2.LitePackage
  L4_2 = L3_2
  L3_2 = L3_2.GetDownloadCategary
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1
  L5_2 = "AssemblySelectionMPMain:FreshItemUIDownloadMask itemMainType"
  L6_2 = A1_2.itemMainType
  L7_2 = "queryId"
  L8_2 = L2_2
  L9_2 = "rawId"
  L10_2 = A1_2.id
  L11_2 = "downloadType"
  L12_2 = L3_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  if L3_2 then
    L4_2 = Module
    L4_2 = L4_2.LitePackage
    L5_2 = L4_2
    L4_2 = L4_2.IsDownloadedByModuleName
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1
    L6_2 = "AssemblySelectionMPMain:FreshItemUIDownloadMask"
    L7_2 = "bIsDownload"
    L8_2 = L4_2
    L9_2 = "downloadType"
    L10_2 = L3_2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    if not L4_2 then
      L5_2 = A0_2._commonDownload
      if L5_2 == nil then
        L6_2 = A0_2
        L5_2 = A0_2._InternalAddCommonDownloadSubUI
        L5_2(L6_2)
      end
      L5_2 = getfromweak
      L6_2 = A0_2._commonDownload
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.InitModuleKey
        if L6_2 then
          L7_2 = L5_2
          L6_2 = L5_2.InitModuleKey
          L8_2 = L3_2
          L6_2(L7_2, L8_2)
        end
      end
      L7_2 = A0_2
      L6_2 = A0_2._InternalSetDownloadPanel
      L8_2 = true
      L6_2(L7_2, L8_2)
    else
      L6_2 = A0_2
      L5_2 = A0_2._InternalSetDownloadPanel
      L7_2 = false
      L5_2(L6_2, L7_2)
    end
  else
    L5_2 = A0_2
    L4_2 = A0_2._InternalSetDownloadPanel
    L6_2 = false
    L4_2(L5_2, L6_2)
  end
end

L24_1.FreshItemUIDownloadMask = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = Module
  L1_2 = L1_2.LitePackage
  L2_2 = L1_2
  L1_2 = L1_2.GetRuntimeWeaponPartModuleKey
  L1_2 = L1_2(L2_2)
  L2_2 = Module
  L2_2 = L2_2.ExpansionPackCoordinator
  L3_2 = L2_2
  L2_2 = L2_2.GetModuleStateByModuleName
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2 == 1
  L3_2 = L0_1
  L4_2 = "AssemblySelectionMPMain:_InternalCheckWeaponPartDownload"
  L5_2 = "pakCategory"
  L6_2 = L1_2
  L7_2 = "bIsDownload"
  L8_2 = L2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  if not L2_2 then
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L3_2 = L3_2.Config
    L3_2 = L3_2.Loc
    L3_2 = L3_2.NotDownloadTip
    if L3_2 then
      L3_2 = Module
      L3_2 = L3_2.ArmedForce
      L3_2 = L3_2.Config
      L3_2 = L3_2.Loc
      L3_2 = L3_2.NotDownloadTip
      if L3_2 ~= "" then
        L3_2 = Module
        L3_2 = L3_2.CommonTips
        L4_2 = L3_2
        L3_2 = L3_2.ShowSimpleTip
        L5_2 = Module
        L5_2 = L5_2.ArmedForce
        L5_2 = L5_2.Config
        L5_2 = L5_2.Loc
        L5_2 = L5_2.NotDownloadTip
        L3_2(L4_2, L5_2)
      end
    end
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L3_2 = L3_2.Config
    L3_2 = L3_2.Loc
    L3_2 = L3_2.NeedDownloadTip
    L4_2 = Module
    L4_2 = L4_2.ArmedForce
    L4_2 = L4_2.Config
    L4_2 = L4_2.Loc
    L4_2 = L4_2.ResDownloadTitle
    L5_2 = Module
    L5_2 = L5_2.ArmedForce
    L6_2 = L5_2
    L5_2 = L5_2.ShowWeaponPartNotDownloadTips
    L7_2 = L1_2
    L8_2 = L3_2
    L9_2 = L4_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  return L2_2
end

L24_1._InternalCheckWeaponPartDownload = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2._wtDownloadPanel
    L3_2 = L2_2
    L2_2 = L2_2.SetVisibility
    L4_2 = ESlateVisibility
    L4_2 = L4_2.SelfHitTestInvisible
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._wtDownloadPanel
    L3_2 = L2_2
    L2_2 = L2_2.SetVisibility
    L4_2 = ESlateVisibility
    L4_2 = L4_2.Collapsed
    L2_2(L3_2, L4_2)
  end
end

L24_1._InternalSetDownloadPanel = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = isinvalid
  L2_2 = A0_2._commonDownload
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = Facade
    L1_2 = L1_2.UIManager
    L2_2 = L1_2
    L1_2 = L1_2.AddSubUI
    L3_2 = A0_2
    L4_2 = UIName2ID
    L4_2 = L4_2.LitePackageCommonDownload
    L5_2 = A0_2._wtDownloadPanel
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    A0_2._commonDownload = L1_2
  end
  L1_2 = getfromweak
  L2_2 = A0_2._commonDownload
  L1_2 = L1_2(L2_2)
  L2_2 = isinvalid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.SetUIPositionType
  L4_2 = 1
  L2_2(L3_2, L4_2)
  L2_2 = _UPVALUE1_.SlotAsCanvasSlot
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == nil then
    return
  end
  L3_2 = _UPVALUE2_
  L3_2 = L3_2()
  L4_2 = FVector2D
  L5_2 = 0
  L6_2 = 0
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Minimum = L4_2
  L4_2 = FVector2D
  L5_2 = 1.0
  L6_2 = 1.0
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Maximum = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.SetAnchors
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.SetAlignment
  L6_2 = FVector2D
  L7_2 = 0
  L8_2 = 0
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L2_2
  L4_2 = L2_2.SetOffsets
  L6_2 = _UPVALUE3_
  L7_2 = 0
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end

L24_1._InternalAddCommonDownloadSubUI = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    return
  end
  if A1_2 == true then
    L2_2 = _UPVALUE1_.EnableDynamicNavConfig
    L3_2 = _UPVALUE1_.EUINavDynamicType
    L3_2 = L3_2.Default
    L4_2 = A0_2._wtItemViewStreamline
    L2_2(L3_2, L4_2)
  else
    L2_2 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
    L3_2 = A0_2._wtItemViewStreamline
    L2_2(L3_2)
  end
end

L24_1._OnMouseEnterItemView = L42_1

function L42_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = setdefault
  L6_2 = A1_2
  L7_2 = false
  L5_2 = L5_2(L6_2, L7_2)
  A1_2 = L5_2
  L5_2 = setdefault
  L6_2 = A2_2
  L7_2 = false
  L5_2 = L5_2(L6_2, L7_2)
  A2_2 = L5_2
  L6_2 = A3_2
  L5_2 = A3_2.GetRepresentativeItem
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = nil
  end
  L6_2 = Module
  L6_2 = L6_2.Inventory
  L6_2 = L6_2.Config
  L6_2 = L6_2.SlotNameMapping
  L7_2 = _UPVALUE1_.IsFallbackWeaponItemEnableProcess
  L8_2 = L5_2.InSlot
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = _UPVALUE2_
    L8_2 = "AssemblySelectionMPMain:_CheckCurWeaponCanFallbackFit 被移动槽位不存在Fallback武器,无法单向交换"
    L9_2 = L5_2.name
    L10_2 = A0_2._curProcessSlotType
    L7_2(L8_2, L9_2, L10_2)
    if A2_2 then
      L8_2 = A0_2
      L7_2 = A0_2._CancelProcessing
      L9_2 = A3_2
      L7_2(L8_2, L9_2)
    end
    if A1_2 then
      L7_2 = A0_2._curProcessSlotType
      L8_2 = ESlotType
      L8_2 = L8_2.MainWeaponRight
      L7_2 = A4_2 or L7_2
      if L7_2 ~= L8_2 or not A4_2 then
        L7_2 = A0_2._curProcessSlotType
      end
      L8_2 = Module
      L8_2 = L8_2.CommonTips
      L9_2 = L8_2
      L8_2 = L8_2.ShowSimpleTip
      L10_2 = string
      L10_2 = L10_2.format
      L11_2 = Module
      L11_2 = L11_2.ArmedForce
      L11_2 = L11_2.Config
      L11_2 = L11_2.Loc
      L11_2 = L11_2.OnlyFoldedSwapped
      L12_2 = L6_2[L7_2]
      L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
    L7_2 = false
    return L7_2
  end
  if A1_2 then
    L7_2 = CreateCallBack
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
      L2_3 = Module
      L2_3 = L2_3.ArmedForce
      L2_3 = L2_3.Field
      L3_3 = L2_3
      L2_3 = L2_3.GetCurAssemblySelectionData
      L2_3 = L2_3(L3_3)
      L3_3 = L2_3.bSample
      L5_3 = L2_3
      L4_3 = L2_3.CheckIsLocked
      L4_3 = L4_3(L5_3)
      L6_3 = L2_3
      L5_3 = L2_3.IsWeaponPresetNeedBuy
      L5_3 = L5_3(L6_3)
      L7_3 = L2_3
      L6_3 = L2_3.IsOriginalPropInfo
      L6_3 = L6_3(L7_3)
      L8_3 = L2_3
      L7_3 = L2_3.CheckIsDownloaded
      L7_3 = L7_3(L8_3)
      L8_3 = A1_3.result
      if L8_3 == 0 then
        L8_3 = Module
        L8_3 = L8_3.CommonTips
        L9_3 = L8_3
        L8_3 = L8_3.ShowSimpleTip
        L10_3 = _UPVALUE1_.Loc
        L10_3 = L10_3.WeaponEquippedAnotherOne
        L8_3(L9_3, L10_3)
        if L7_3 then
          if L6_3 then
            L8_3 = _UPVALUE2_
            L9_3 = "[ ArmedForce MP ] _CheckCurWeaponCanFallbackFit 处理开始，准备装备到目标槽位"
            L10_3 = _UPVALUE3_.name
            L11_3 = A0_3._curProcessSlotType
            L11_3 = _UPVALUE4_[L11_3]
            L8_3(L9_3, L10_3, L11_3)
            L8_3 = _UPVALUE5_.HandleMergeDataProcess
            L9_3 = L2_3
            L10_3 = A0_3._curProcessSlot
            L8_3(L9_3, L10_3)
            L9_3 = A0_3
            L8_3 = A0_3._DoOperateCallback
            L8_3(L9_3)
          elseif not L5_3 then
            L8_3 = _UPVALUE2_
            L9_3 = "[ ArmedForce MP ] _CheckCurWeaponCanFallbackFit not bNeedBuy, 应用预设并装备"
            L10_3 = _UPVALUE3_.name
            L11_3 = A0_3._curProcessSlotType
            L11_3 = _UPVALUE4_[L11_3]
            L8_3(L9_3, L10_3, L11_3)
            L8_3 = _UPVALUE5_.HandlePresetDataProcess
            L9_3 = L2_3
            L10_3 = A0_3._curProcessSlot
            L11_3 = A0_3._DoOperateCallback
            L12_3 = A0_3
            L8_3(L9_3, L10_3, L11_3, L12_3)
          else
            L8_3 = L0_1
            L9_3 = "[ ArmedForce MP ] _CheckCurWeaponCanFallbackFit 需要解锁, 处理解锁情况"
            L10_3 = _UPVALUE3_.name
            L11_3 = A0_3._curProcessSlotType
            L11_3 = _UPVALUE4_[L11_3]
            L8_3(L9_3, L10_3, L11_3)
            L9_3 = A0_3
            L8_3 = A0_3._OnProcessMPLockTips
            L10_3 = L2_3
            L8_3(L9_3, L10_3)
          end
        else
          L8_3 = Module
          L8_3 = L8_3.CommonTips
          L9_3 = L8_3
          L8_3 = L8_3.ShowSimpleTip
          L10_3 = _UPVALUE1_.Loc
          L10_3 = L10_3.CannotMPEquipDownloadTip
          L8_3(L9_3, L10_3)
        end
        L8_3 = _UPVALUE2_
        L9_3 = "[ ArmedForce MP ] _CheckCurWeaponCanFallbackFit 结束，后续装备流程正常执行完成"
        L10_3 = _UPVALUE3_.name
        L11_3 = A0_3._curProcessSlotType
        L11_3 = _UPVALUE4_[L11_3]
        L8_3(L9_3, L10_3, L11_3)
      else
        L8_3 = _UPVALUE7_
        L9_3 = "[ ArmedForce MP ] _CheckCurWeaponCanFallbackFit 被移动槽位Fallback武器单向替换失败"
        L10_3 = _UPVALUE3_.name
        L11_3 = A0_3._curProcessSlotType
        L11_3 = _UPVALUE4_[L11_3]
        L8_3(L9_3, L10_3, L11_3)
        L8_3 = _UPVALUE8_
        if L8_3 then
          L9_3 = A0_3
          L8_3 = A0_3._CancelProcessing
          L10_3 = L2_3
          L8_3(L9_3, L10_3)
        end
        L8_3 = _UPVALUE9_
        if L8_3 then
          L8_3 = A0_3._curProcessSlotType
          L9_3 = ESlotType
          L9_3 = L9_3.MainWeaponRight
          if L8_3 == L9_3 then
            L8_3 = _UPVALUE10_
            if L8_3 then
              goto lbl_103
            end
          end
          L8_3 = A0_3._curProcessSlotType
          ::lbl_103::
          L9_3 = Module
          L9_3 = L9_3.CommonTips
          L10_3 = L9_3
          L9_3 = L9_3.ShowSimpleTip
          L11_3 = string
          L11_3 = L11_3.format
          L12_3 = Module
          L12_3 = L12_3.ArmedForce
          L12_3 = L12_3.Config
          L12_3 = L12_3.Loc
          L12_3 = L12_3.OnlyFoldedSwapped
          L13_3 = _UPVALUE4_[L8_3]
          L11_3, L12_3, L13_3 = L11_3(L12_3, L13_3)
          L9_3(L10_3, L11_3, L12_3, L13_3)
        end
      end
    end
    
    L9_2 = A0_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = _UPVALUE1_.HandleEquipFallbackWeaponItemProcess
    L9_2 = L5_2
    L10_2 = L5_2.InSlot
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L9_2 = _UPVALUE4_
      L10_2 = "[ ArmedForce MP ] _CheckCurWeaponCanFallbackFit 被移动槽位Fallback武器单向替换成功"
      L11_2 = L8_2.name
      L12_2 = L6_2[A4_2]
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = false
    return L9_2
  else
    L7_2 = _UPVALUE4_
    L8_2 = "[ ArmedForce MP ] _CheckCurWeaponCanFallbackFit 被移动槽位存在Fallback武器,允许单向交换"
    L9_2 = L5_2.name
    L10_2 = A0_2._curProcessSlotType
    L10_2 = L6_2[L10_2]
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = true
    return L7_2
  end
end

L24_1._CheckCurWeaponCanFallbackFit = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = setdefault
  L4_2 = A2_2
  L5_2 = false
  L3_2 = L3_2(L4_2, L5_2)
  A2_2 = L3_2
  L3_2 = setdefault
  L4_2 = A1_2
  L5_2 = false
  L3_2 = L3_2(L4_2, L5_2)
  A1_2 = L3_2
  L3_2 = _UPVALUE1_.IsMpWeaponSlotType
  L4_2 = A0_2._curProcessSlotType
  L3_2 = L3_2(L4_2)
  L4_2 = Module
  L4_2 = L4_2.ArmedForce
  L4_2 = L4_2.Field
  L5_2 = L4_2
  L4_2 = L4_2.GetCurAssemblySelectionData
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.GetRepresentativeItem
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.IsOriginalPropInfo
  L6_2 = L6_2(L7_2)
  if L3_2 then
    if L5_2 then
      L8_2 = L5_2
      L7_2 = L5_2.GetRawPropInfo
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = _UPVALUE2_.CheckWeaponCanFoldByPropInfo
        L9_2 = L7_2
        L10_2 = A0_2._curProcessSlotType
        L11_2 = false
        L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
        if not L8_2 and L9_2 then
          if A1_2 then
            if A2_2 then
              L11_2 = A0_2
              L10_2 = A0_2._CancelProcessing
              L12_2 = L4_2
              L10_2(L11_2, L12_2)
            end
            L11_2 = A0_2
            L10_2 = A0_2._GetPartsNameStr
            L12_2 = L9_2
            L10_2 = L10_2(L11_2, L12_2)
            L11_2 = ""
            if L6_2 then
              L12_2 = Module
              L12_2 = L12_2.ArmedForce
              L12_2 = L12_2.Config
              L12_2 = L12_2.Loc
              L11_2 = L12_2.UnableToFitIntoPistolSlot
            else
              L12_2 = Module
              L12_2 = L12_2.ArmedForce
              L12_2 = L12_2.Config
              L12_2 = L12_2.Loc
              L11_2 = L12_2.UnableToFitNeedToModify
            end
            L12_2 = Module
            L12_2 = L12_2.CommonTips
            L13_2 = L12_2
            L12_2 = L12_2.ShowSimpleTip
            L14_2 = StringUtil
            L14_2 = L14_2.PluralTextFormat
            L15_2 = L11_2
            L16_2 = {}
            L16_2.PartsName = L10_2
            L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L14_2(L15_2, L16_2)
            L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
          end
          L10_2 = false
          return L10_2
        end
      end
      L8_2 = nil
      L10_2 = L4_2
      L9_2 = L4_2.GetCurWeaponPresetData
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L10_2 = L9_2.bOriginal
        if L10_2 and L5_2 then
          L11_2 = L5_2
          L10_2 = L5_2.GetRawPropInfo
          L10_2 = L10_2(L11_2)
          L8_2 = L10_2
        else
          L8_2 = L9_2.presetPropInfo
        end
      end
      if L8_2 and L9_2 then
        L11_2 = A0_2
        L10_2 = A0_2._CheckPropInfoFitIntoSlot
        L12_2 = L8_2
        L13_2 = L9_2.bOriginal
        L14_2 = A1_2
        L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
        if not L10_2 then
          if A2_2 then
            L11_2 = A0_2
            L10_2 = A0_2._CancelProcessing
            L12_2 = L4_2
            L10_2(L11_2, L12_2)
          end
          L10_2 = false
          return L10_2
        end
      end
      L10_2 = A0_2._curProcessSlot
      L11_2 = L10_2
      L10_2 = L10_2.GetEquipItem
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L12_2 = L4_2
        L11_2 = L4_2.GetIsDeposData
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L11_2 = L5_2.InSlot
          if L11_2 then
            L11_2 = L5_2.InSlot
            L11_2 = L11_2.SlotType
            if L11_2 then
              L12_2 = A0_2._curProcessSlotType
              if L11_2 ~= L12_2 then
                L12_2 = nil
                L13_2 = nil
                L14_2 = nil
                L15_2 = nil
                L16_2 = A0_2._curProcessSlot
                L17_2 = L16_2
                L16_2 = L16_2.CheckItemFitSlot
                L18_2 = L5_2
                L19_2 = true
                L16_2 = L16_2(L17_2, L18_2, L19_2)
                if L16_2 then
                  L16_2 = _UPVALUE2_.CheckWeaponCanFoldByPropInfo
                  L17_2 = L8_2
                  L18_2 = A0_2._curProcessSlotType
                  L19_2 = false
                  L16_2, L17_2 = L16_2(L17_2, L18_2, L19_2)
                  L13_2 = L17_2
                  L12_2 = L16_2
                else
                  L12_2 = false
                end
                if not L12_2 then
                  L16_2 = _UPVALUE3_
                  L17_2 = "AssemblySelectionMPMain:_CheckCurWeaponFit 3交换逻辑匹配中，选中的武器或方案与当前槽位不匹配"
                  L18_2 = L5_2.name
                  L19_2 = A0_2._curProcessSlotType
                  L16_2(L17_2, L18_2, L19_2)
                  if A2_2 then
                    L17_2 = A0_2
                    L16_2 = A0_2._CancelProcessing
                    L18_2 = L4_2
                    L16_2(L17_2, L18_2)
                  end
                  if A1_2 then
                    L16_2 = A0_2._curProcessSlotType
                    L17_2 = ESlotType
                    L17_2 = L17_2.MainWeaponRight
                    L16_2 = L11_2 or L16_2
                    if L16_2 ~= L17_2 or not L11_2 then
                      L16_2 = A0_2._curProcessSlotType
                    end
                    L17_2 = Module
                    L17_2 = L17_2.CommonTips
                    L18_2 = L17_2
                    L17_2 = L17_2.ShowSimpleTip
                    L19_2 = string
                    L19_2 = L19_2.format
                    L20_2 = Module
                    L20_2 = L20_2.ArmedForce
                    L20_2 = L20_2.Config
                    L20_2 = L20_2.Loc
                    L20_2 = L20_2.OnlyFoldedSwapped
                    L21_2 = Module
                    L21_2 = L21_2.Inventory
                    L21_2 = L21_2.Config
                    L21_2 = L21_2.SlotNameMapping
                    L21_2 = L21_2[L16_2]
                    L19_2, L20_2, L21_2 = L19_2(L20_2, L21_2)
                    L17_2(L18_2, L19_2, L20_2, L21_2)
                  end
                  L16_2 = false
                  return L16_2
                end
                L16_2 = L5_2.InSlot
                L17_2 = L16_2
                L16_2 = L16_2.CheckItemFitSlot
                L18_2 = L10_2
                L19_2 = true
                L16_2 = L16_2(L17_2, L18_2, L19_2)
                if L16_2 then
                  L16_2 = _UPVALUE2_.CheckWeaponCanFoldByPropInfo
                  L18_2 = L10_2
                  L17_2 = L10_2.GetRawPropInfo
                  L17_2 = L17_2(L18_2)
                  L18_2 = L11_2
                  L19_2 = false
                  L16_2, L17_2 = L16_2(L17_2, L18_2, L19_2)
                  L15_2 = L17_2
                  L14_2 = L16_2
                else
                  L14_2 = false
                end
                if not L14_2 then
                  L17_2 = A0_2
                  L16_2 = A0_2._CheckCurWeaponCanFallbackFit
                  L18_2 = A1_2
                  L19_2 = A2_2
                  L20_2 = L4_2
                  L21_2 = L11_2
                  return L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)
                end
              end
            end
          end
        end
      end
    else
      L7_2 = false
      return L7_2
    end
  end
  L7_2 = true
  return L7_2
end

L24_1._CheckCurWeaponFit = L42_1

function L42_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = setdefault
  L5_2 = A3_2
  L6_2 = true
  L4_2 = L4_2(L5_2, L6_2)
  A3_2 = L4_2
  if A1_2 then
    L4_2 = _UPVALUE1_.IsMpWeaponSlotType
    L5_2 = A0_2._curProcessSlotType
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = _UPVALUE2_.CheckWeaponCanFoldByPropInfo
      L5_2 = A1_2
      L6_2 = A0_2._curProcessSlotType
      L7_2 = false
      L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
      if not L4_2 and L5_2 then
        if A3_2 then
          L7_2 = A0_2
          L6_2 = A0_2._GetPartsNameStr
          L8_2 = L5_2
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = ""
          if A2_2 then
            L8_2 = Module
            L8_2 = L8_2.ArmedForce
            L8_2 = L8_2.Config
            L8_2 = L8_2.Loc
            L7_2 = L8_2.UnableToFitIntoPistolSlot
          else
            L8_2 = Module
            L8_2 = L8_2.ArmedForce
            L8_2 = L8_2.Config
            L8_2 = L8_2.Loc
            L7_2 = L8_2.UnableToFitNeedToModify
          end
          L8_2 = Module
          L8_2 = L8_2.CommonTips
          L9_2 = L8_2
          L8_2 = L8_2.ShowSimpleTip
          L10_2 = StringUtil
          L10_2 = L10_2.PluralTextFormat
          L11_2 = L7_2
          L12_2 = {}
          L12_2.PartsName = L6_2
          L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
          L8_2(L9_2, L10_2, L11_2, L12_2)
        end
        L6_2 = false
        return L6_2
      end
    end
  end
  L4_2 = true
  return L4_2
end

L24_1._CheckPropInfoFitIntoSlot = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A1_2 then
    L2_2 = {}
    L3_2 = ipairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = _UPVALUE1_.GetItemName
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    L3_2 = table
    L3_2 = L3_2.concat
    L4_2 = L2_2
    L5_2 = CommonConfig
    L5_2 = L5_2.Loc
    L5_2 = L5_2.Comma
    L3_2 = L3_2(L4_2, L5_2)
    return L3_2
  end
  L2_2 = ""
  return L2_2
end

L24_1._GetPartsNameStr = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._bProcessing = false
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.OnFreshBtnState
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.OnFreshWeaponLvBtn
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.ReleaseTimer
  L2_2(L3_2)
end

L24_1._CancelProcessing = L42_1
return L24_1
