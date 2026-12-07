-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.DFHD.AssemblyHDPresetMainPanel
-- Debug source: =?
-- Virtual source path: C:/Delta Force/Delta Force/DeltaForce/Saved/LuaSource/»¹²ñ½ª¬¶±º¬¬ñ²°»ª³ºñ¾­²º»¹°­¼º²°»ª³ºñª¶ñ»¹·»ñ¾¬¬º²½³¦·»¯­º¬º«²¾¶±¯¾±º³ñ³ª¾
-- Native chunk: module_bytecode/000221__.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = GenLocalLogFunc
L1_1 = ELuaLogCategory
L1_1 = L1_1.LuaMArmedForce
L0_1, L1_1, L2_1 = L0_1(L1_1)
L3_1 = require
L4_1 = "DFM.YxFramework.Util.WidgetUtil"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceApplyLogic"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "DFM.StandaloneLua.BusinessTool.CurrencyHelperTool"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "DFM.Business.Module.InventoryModule.UI.Common.WarehouseContainerPanel_HD"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "DFM.Business.Module.ArmedForceModule.Logic.QuickOperation.QuickOperationLogic"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.OutfitDataLogic"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "DFM.Business.Module.InventoryModule.Logic.InventoryNavManager"
L13_1 = L13_1(L14_1)
L14_1 = import
L15_1 = "EDescendantScrollDestination"
L14_1 = L14_1(L15_1)
L15_1 = import
L16_1 = "EGPUINavWidgetFocusedAction"
L15_1 = L15_1(L16_1)
L16_1 = import
L17_1 = "DFNavigationSelectorBase"
L16_1 = L16_1(L17_1)
L17_1 = import
L18_1 = "GPInputDelegates"
L17_1 = L17_1(L18_1)
L18_1 = import
L19_1 = "EGPInputType"
L18_1 = L18_1(L19_1)
L19_1 = import
L20_1 = "EGPUINavGroupTransSimpleStrategy"
L19_1 = L19_1(L20_1)
L20_1 = ui
L21_1 = "AssemblyHDPresetMainPanel"
L20_1 = L20_1(L21_1)
L21_1 = Module
L21_1 = L21_1.ArmedForce
L21_1 = L21_1.Config
L22_1 = Module
L22_1 = L22_1.CommonWidget
L22_1 = L22_1.Config
L22_1 = L22_1.EIVWarehouseTempComponent
L23_1 = Module
L23_1 = L23_1.CommonWidget
L23_1 = L23_1.Config
L23_1 = L23_1.EIVSlotPos
L24_1 = Module
L24_1 = L24_1.CommonWidget
L24_1 = L24_1.Config
L24_1 = L24_1.EIVCompOrder
L25_1 = import
L26_1 = "EMouseCursor"
L25_1 = L25_1(L26_1)

function L26_1(...)
  local L0_2, L1_2, L2_2
  L0_2 = L0_1
  L1_2 = "[AssemblyHDPresetMainPanel]"
  L2_2 = ...
  L0_2(L1_2, L2_2)
end

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2._curPriceValue = 0
  A0_2._bApplyAll = true
  L1_2 = {}
  A0_2._myMainTabGroupDataList = L1_2
  L1_2 = {}
  A0_2._customMainTabGroupDataList = L1_2
  A0_2._curOutfitID = nil
  L1_2 = {}
  A0_2._fetchOutfitDataTimerHandles = L1_2
  L1_2 = {}
  A0_2._bFetchOutfitDataCD = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "MainRoot"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtMainRoot = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "DFTextBlock"
  L4_2 = UITextBlock
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtMyPlanTitle = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "wtNotInteractive"
  L4_2 = UIImage
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtNotInteractive = L1_2
  L2_2 = A0_2
  L1_2 = A0_2._InitContainerSlotViews
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2._DisabelHoverTipsFocus
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "wtCustomDFCommonMainTabList"
  L4_2 = DFCommonMainTabList
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtMyDFCommonMainTabList = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "wtSystemDFCommonMainTabList"
  L4_2 = DFCommonMainTabList
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtCustomDFCommonMainTabList = L1_2
  L1_2 = A0_2._wtMyDFCommonMainTabList
  L2_2 = L1_2
  L1_2 = L1_2.SetDefaultFocus
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._wtCustomDFCommonMainTabList
  L2_2 = L1_2
  L1_2 = L1_2.SetDefaultFocus
  L3_2 = false
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.Wnd
  L3_2 = "WBP_AssemblyMapNeed"
  L4_2 = UIWidgetBase
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtAssemblyMapNeed = L1_2
  L1_2 = A0_2._wtAssemblyMapNeed
  L2_2 = L1_2
  L1_2 = L1_2.Wnd
  L3_2 = "wtCommonCheckInstruction"
  L4_2 = DFCheckBoxOnly
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._wtCheckInstruction = L1_2
  L1_2 = CreateCallBack
  L2_2 = A0_2._OnCheckHovered
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = CreateCallBack
  L3_2 = A0_2._OnCheckUnhovered
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = UIUtil
  L3_2 = L3_2.WndTipsAnchor
  L4_2 = A0_2._wtAssemblyMapNeed
  L5_2 = "wtDFTipsAnchor"
  L6_2 = L1_2
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2._wtDFTipsAnchor = L3_2
  L3_2 = IsHD
  L3_2 = L3_2()
  if L3_2 then
    L3_2 = A0_2._wtCheckInstruction
    L4_2 = L3_2
    L3_2 = L3_2.Event
    L5_2 = "OnCheckStateChanged"
    L6_2 = A0_2._OnCheckStateChanged
    L7_2 = A0_2
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.Wnd
  L5_2 = "WBP_CommonButtonV1S1"
  L6_2 = DFCommonButtonOnly
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2._wtConfirmBtn = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.SetInteractive
  L5_2 = false
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.Wnd
  L5_2 = "WBP_DFCommonButtonV1S2"
  L6_2 = DFCommonButtonOnly
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2._wtSavedPlanBtn = L3_2
  L3_2 = A0_2._wtSavedPlanBtn
  L4_2 = L3_2
  L3_2 = L3_2.Event
  L5_2 = "OnClicked"
  L6_2 = A0_2._OnSavedPlanBtnClicked
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2._wtSavedPlanBtn
  L4_2 = L3_2
  L3_2 = L3_2.Event
  L5_2 = "OnDeClicked"
  L6_2 = A0_2._OnSavedPlanBtnDeClicked
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.Wnd
  L5_2 = "WBP_CommonButtonV3S1_1"
  L6_2 = DFCommonButtonOnly
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2._wtMedicineOperationBtn = L3_2
  L3_2 = A0_2._wtMedicineOperationBtn
  L4_2 = L3_2
  L3_2 = L3_2.Event
  L5_2 = "OnClicked"
  L6_2 = A0_2._OnMedicineOperationBtnClicked
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2._wtMedicineOperationBtn
  L4_2 = L3_2
  L3_2 = L3_2.Event
  L5_2 = "OnHovered"
  L6_2 = A0_2._OnHoveredMedicineOperationBtn
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2._wtMedicineOperationBtn
  L4_2 = L3_2
  L3_2 = L3_2.Event
  L5_2 = "OnUnHovered"
  L6_2 = A0_2._OnUnHoveredMedicineOperationBtn
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.Wnd
  L5_2 = "WBP_CommonButtonV3S1_2"
  L6_2 = DFCommonButtonOnly
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2._wtBulletOperationBtn = L3_2
  L3_2 = A0_2._wtBulletOperationBtn
  L4_2 = L3_2
  L3_2 = L3_2.Event
  L5_2 = "OnClicked"
  L6_2 = A0_2._OnBulletOperationBtnClicked
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2._wtBulletOperationBtn
  L4_2 = L3_2
  L3_2 = L3_2.Event
  L5_2 = "OnHovered"
  L6_2 = A0_2._OnHoveredBulletOperationBtn
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2._wtBulletOperationBtn
  L4_2 = L3_2
  L3_2 = L3_2.Event
  L5_2 = "OnUnHovered"
  L6_2 = A0_2._OnUnHoveredBulletOperationBtn
  L7_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.Wnd
  L5_2 = "WBP_WeightButton"
  L6_2 = WeightButton
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2._wtWeightBtn = L3_2
  L3_2 = Module
  L3_2 = L3_2.CommonBar
  L4_2 = L3_2
  L3_2 = L3_2.RegStackUITopBarStyle
  L5_2 = A0_2
  L6_2 = Module
  L6_2 = L6_2.CommonBar
  L6_2 = L6_2.Config
  L6_2 = L6_2.TopBarStyle
  L6_2 = L6_2.DefaultSecondary
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = Module
  L3_2 = L3_2.CommonBar
  L4_2 = L3_2
  L3_2 = L3_2.RegStackUITopBarTitle
  L5_2 = A0_2
  L6_2 = Module
  L6_2 = L6_2.ArmedForce
  L6_2 = L6_2.Config
  L6_2 = L6_2.Loc
  L6_2 = L6_2.PresetTitle
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = IsHD
  L3_2 = L3_2()
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.MultiWnd
    L5_2 = "WBP_AssemblyEquipSlotView"
    L3_2 = L3_2(L4_2, L5_2)
    A0_2._wtSlotViews = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.Wnd
    L5_2 = "CanvasPanel_1"
    L6_2 = UIWidgetBase
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2._wtCustomNavCanvas = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.Wnd
    L5_2 = "DFCanvasPanel_100"
    L6_2 = UIWidgetBase
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2._wtCustomNavCanvas_Buttons = L3_2
  end
  L3_2 = {}
  A0_2._expiredSlots = L3_2
  A0_2._bExistExpiredEquipment = false
  A0_2._bExistExpiredProp = false
  A0_2._bEmptyPlan = false
  A0_2._showDisassembleTips = false
end

L20_1.Ctor = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtApplyOutfitFinished
  L4_2 = A0_2._OnApplyOutfitFinished
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtApplyOutfitError
  L4_2 = A0_2._evtApplyOutfitError
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtUpdateOutfitEquipPosition
  L4_2 = A0_2._OnRefreshBtnState
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtPresetFitSampleItem
  L4_2 = A0_2._OnPresetFitSampleItem
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.PresetServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtCustomOutfitNameUpdate
  L4_2 = A0_2.RefreshCustomTabName
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.PresetServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtCustomOutfitUpdate
  L4_2 = A0_2.RefreshCustomOutfit
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtPresetFitSampleItemFinished
  L4_2 = A0_2._OnPresetFitSampleItemFinished
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtInputSummaryListChanged
  L4_2 = A0_2.SetInputSummary
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.evtOnEquipItemExpiredChanged
  L4_2 = A0_2._HandleOnEquipItemExpiredChanged
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2._curOutfitID = nil
  L2_2 = A0_2
  L1_2 = A0_2.GenLiveTabList
  L1_2(L2_2)
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.SetCurSlotGroupId
  L3_2 = ESlotGroup
  L3_2 = L3_2.OutFit
  L1_2(L2_2, L3_2)
end

L20_1.OnOpen = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._curOutfitID = nil
  L2_2 = A0_2
  L1_2 = A0_2.GenLiveTabList
  L1_2(L2_2)
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.SetCurSlotGroupId
  L3_2 = ESlotGroup
  L3_2 = L3_2.OutFit
  L1_2(L2_2, L3_2)
end

L20_1.OnActivate = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Module
  L1_2 = L1_2.CommonTips
  L2_2 = L1_2
  L1_2 = L1_2.CloseStrongTip
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.ResetFetchOutfitDataTimers
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.ClearMapPos2InvPresetItemData
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.ClearMapPos2FitPresetData
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.ClearCurOperationOutfit
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.ClearCurOperationOutfitID
  L1_2(L2_2)
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.CheckIsRentalStatus
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = Server
    L1_2 = L1_2.ArmedForceServer
    L2_2 = L1_2
    L1_2 = L1_2.SetCurSlotGroupId
    L3_2 = ESlotGroup
    L3_2 = L3_2.MainRental
    L1_2(L2_2, L3_2)
  else
    L1_2 = Module
    L1_2 = L1_2.LobbySOLChallenge
    L2_2 = L1_2
    L1_2 = L1_2.CheckInSOLChallengeMode
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = Server
      L1_2 = L1_2.ArmedForceServer
      L2_2 = L1_2
      L1_2 = L1_2.SetCurSlotGroupId
      L3_2 = ESlotGroup
      L3_2 = L3_2.SOLChallenge
      L1_2(L2_2, L3_2)
    else
      L1_2 = Server
      L1_2 = L1_2.ArmedForceServer
      L2_2 = L1_2
      L1_2 = L1_2.SetCurSlotGroupId
      L3_2 = ESlotGroup
      L3_2 = L3_2.Player
      L1_2(L2_2, L3_2)
    end
  end
  L1_2 = Server
  L1_2 = L1_2.InventoryServer
  L2_2 = L1_2
  L1_2 = L1_2.ClearSlotGroup
  L3_2 = ESlotGroup
  L3_2 = L3_2.OutFit
  L1_2(L2_2, L3_2)
end

L20_1.OnDeactivate = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Module
  L1_2 = L1_2.CommonTips
  L2_2 = L1_2
  L1_2 = L1_2.CloseStrongTip
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.ResetFetchOutfitDataTimers
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveAllLuaEvent
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.ClearMapPos2InvPresetItemData
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.ClearMapPos2FitPresetData
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.ClearCurOperationOutfit
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.ClearCurOperationOutfitID
  L1_2(L2_2)
  L1_2 = Server
  L1_2 = L1_2.InventoryServer
  L2_2 = L1_2
  L1_2 = L1_2.ClearSlotGroup
  L3_2 = ESlotGroup
  L3_2 = L3_2.OutFit
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.CleanWarehouseIVPoolByType
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.EAssemblyWarehouseIVPoolType
  L3_2 = L3_2.Preset
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.ReleaseTimer
  L1_2(L2_2)
end

L20_1.OnClose = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Module
  L1_2 = L1_2.CommonBar
  L2_2 = L1_2
  L1_2 = L1_2.BindPersistentBackHandler
  L3_2 = A0_2.CloseMainPanel
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = _UPVALUE1_.IsGamepad
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = A0_2._wtNotInteractive
    L2_2 = L1_2
    L1_2 = L1_2.Visible
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ComparePrice
  L3_2 = L3_2.Config
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtFluctuationPopWindowClosed
  L4_2 = A0_2._OnFluctuationPopWindowClosed
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.InventoryServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtLocalMoveResult
  L4_2 = A0_2._OnLocalMoveResult
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Server
  L3_2 = L3_2.AuctionServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtOnCSAuctionGetSaleListBatchRes
  L4_2 = A0_2._OnCSAuctionGetSaleListBatchRes
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = Module
  L3_2 = L3_2.Inventory
  L3_2 = L3_2.Config
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtBottomBarSetting
  L4_2 = A0_2._BottomBarSummaryListChangedByItemView
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = Module
  L1_2 = L1_2.Inventory
  L2_2 = L1_2
  L1_2 = L1_2.SetInvSlotViewType
  L3_2 = Module
  L3_2 = L3_2.Inventory
  L3_2 = L3_2.Config
  L3_2 = L3_2.EInvSlotViewType
  L3_2 = L3_2.Assembly_Preset
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddLuaEvent
  L3_2 = _UPVALUE2_.Events
  L3_2 = L3_2.evtGlobalItemDragStart
  L4_2 = A0_2._OnGlobalItemDragStart
  L5_2 = A0_2
  L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2._curShowTipsIndex = 0
  L1_2 = Module
  L1_2 = L1_2.Inventory
  L2_2 = L1_2
  L1_2 = L1_2.RegisterCommonClickBehavior
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2._ResetContainerSlotViewsContainerSlot
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.UsedCurOperationOutfit
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.RefreshView
  L1_2(L2_2)
  L1_2 = Server
  L1_2 = L1_2.ShopServer
  L2_2 = L1_2
  L1_2 = L1_2.SetLimitClicker
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.SetInputSummary
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2._EnableGamepadFeature
    L1_2(L2_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.BindCommonIVInputLogic
    L1_2(L2_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.SetGamepadSwapItem
    L3_2 = false
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2._EnableInputTypeChangedHandle
    L3_2 = true
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2._EnableSimulatedMouseDragHandle
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.EnableGamepadSwapItem
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.EnableGamepadCarryItemFromPop
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.EnableGamepadItemShortcutKey
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L20_1.OnShowBegin = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Module
  L1_2 = L1_2.CommonBar
  L2_2 = L1_2
  L1_2 = L1_2.BindPersistentBackHandler
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Module
  L3_2 = L3_2.ComparePrice
  L3_2 = L3_2.Config
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtFluctuationPopWindowClosed
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Server
  L3_2 = L3_2.InventoryServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtLocalMoveResult
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = Server
  L3_2 = L3_2.AuctionServer
  L3_2 = L3_2.Events
  L3_2 = L3_2.evtOnCSAuctionGetSaleListBatchRes
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.RemoveLuaEvent
  L3_2 = _UPVALUE1_.Events
  L3_2 = L3_2.evtGlobalItemDragStart
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.Inventory
  L2_2 = L1_2
  L1_2 = L1_2.SetInvSlotViewType
  L3_2 = Module
  L3_2 = L3_2.Inventory
  L3_2 = L3_2.Config
  L3_2 = L3_2.EInvSlotViewType
  L3_2 = L3_2.Default
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.SetInteractive
  L3_2 = false
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.ReleaseTimer
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2._SetAllSlotViewOnHide
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.Inventory
  L2_2 = L1_2
  L1_2 = L1_2.UnregisterCommonClickBehavior
  L1_2(L2_2)
  L1_2 = Server
  L1_2 = L1_2.ShopServer
  L2_2 = L1_2
  L1_2 = L1_2.SetLimitClicker
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2._DisableGamepadFeature
    L1_2(L2_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.UnbindCommonIVInputLogic
    L1_2(L2_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.SetGamepadSwapItem
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.StopFocusItemView
    L1_2(L2_2)
    L1_2 = _UPVALUE2_.DisableDynamicNavConfigsbyWidget
    L2_2 = A0_2
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2._EnableInputTypeChangedHandle
    L3_2 = false
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2._EnableSimulatedMouseDragHandle
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.EnableGamepadSwapItem
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.EnableGamepadCarryItemFromPop
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.EnableGamepadItemShortcutKey
    L3_2 = false
    L1_2(L2_2, L3_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.CloseHoverTips
  L1_2(L2_2)
end

L20_1.OnHideBegin = L27_1

function L27_1(A0_2)
  local L1_2
end

L20_1.OnInitExtraData = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.WBP_AssemblyDefaultMain_in
  if A1_2 == L2_2 then
    L2_2 = A0_2._wtNotInteractive
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
  end
end

L20_1.OnAnimFinished = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  
  function L1_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = A0_3.item
    if L1_3 then
      L2_3 = A0_3
      L1_3 = A0_3.SetCustomInteractivity
      L3_3 = true
      L1_3(L2_3, L3_3)
      L2_3 = A0_3
      L1_3 = A0_3.SetHandleDrag
      L3_3 = false
      L1_3(L2_3, L3_3)
      L2_3 = A0_3
      L1_3 = A0_3.SetHandleDoubleClick
      L3_3 = false
      L1_3(L2_3, L3_3)
      L2_3 = A0_3
      L1_3 = A0_3.SetCppValue
      L3_3 = "bHandleClick"
      L4_3 = false
      L1_3(L2_3, L3_3, L4_3)
      L2_3 = A0_3
      L1_3 = A0_3.SetCppValue
      L3_3 = "bHandleClickR"
      L4_3 = false
      L1_3(L2_3, L3_3, L4_3)
      L2_3 = A0_3
      L1_3 = A0_3.FindOrAdd
      L3_3 = _UPVALUE0_.GreyMask
      L4_3 = UIName2ID
      L4_3 = L4_3.IVGreyMask
      L5_3 = _UPVALUE2_.MaskLayer
      L6_3 = _UPVALUE3_.Order1
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
      if L1_3 then
        L3_3 = A0_3
        L2_3 = A0_3.EnableComponent
        L4_3 = _UPVALUE0_.GreyMask
        L5_3 = true
        L2_3(L3_3, L4_3, L5_3)
        L3_3 = A0_3
        L2_3 = A0_3.SetCursor
        L4_3 = _UPVALUE4_.Default
        L2_3(L3_3, L4_3)
      end
      L2_3 = A0_3.item
      L2_3 = L2_3.bNeedBuy
      if L2_3 then
        L2_3 = Module
        L2_3 = L2_3.ArmedForce
        L2_3 = L2_3.Field
        L3_3 = L2_3
        L2_3 = L2_3.GetMapArmedForceGoods
        L4_3 = A0_3.item
        L4_3 = L4_3.id
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = A0_3.item
        L4_3 = L3_3
        L3_3 = L3_3.GetRawPropInfo
        L3_3 = L3_3(L4_3)
        L4_3 = nil
        if L3_3 then
          L5_3 = Server
          L5_3 = L5_3.AuctionServer
          L6_3 = L5_3
          L5_3 = L5_3.GetArmorDurabilitylvlByDurability
          L7_3 = A0_3.item
          L7_3 = L7_3.id
          L8_3 = L3_3.health_max
          L5_3 = L5_3(L6_3, L7_3, L8_3)
          L4_3 = L5_3
        end
        if L2_3 then
          L6_3 = L2_3
          L5_3 = L2_3.GetIsSufficient
          L7_3 = L4_3
          L5_3 = L5_3(L6_3, L7_3)
          if L5_3 then
            L6_3 = A0_3
            L5_3 = A0_3.EnableComponent
            L7_3 = _UPVALUE0_.SoldOutAbnormal
            L8_3 = false
            L5_3(L6_3, L7_3, L8_3)
        end
        else
          L6_3 = A0_3
          L5_3 = A0_3.FindOrAdd
          L7_3 = _UPVALUE0_.SoldOutAbnormal
          L8_3 = UIName2ID
          L8_3 = L8_3.IVSoldOutAbnormalComponent
          L9_3 = _UPVALUE2_.MaskLayer
          L10_3 = _UPVALUE3_.MaskLayerOrder
          L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
          L7_3 = A0_3
          L6_3 = A0_3.EnableComponent
          L8_3 = _UPVALUE0_.SoldOutAbnormal
          L9_3 = true
          L6_3(L7_3, L8_3, L9_3)
          L7_3 = L5_3
          L6_3 = L5_3.PlayAnimation
          L8_3 = L5_3.Anim_Reminder_Icon_loop
          L9_3 = 0
          L10_3 = 0
          L11_3 = EUMGSequencePlayMode
          L11_3 = L11_3.Forward
          L12_3 = 1
          L13_3 = true
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
        end
      else
        L3_3 = A0_3
        L2_3 = A0_3.EnableComponent
        L4_3 = _UPVALUE0_.SoldOutAbnormal
        L5_3 = false
        L2_3(L3_3, L4_3, L5_3)
      end
    end
  end
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = A0_3.item
    if L1_3 then
      function L1_3()
        local L0_4, L1_4, L2_4
        
        L0_4 = A0_2._curOutfitID
        if L0_4 <= 1 then
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4._OnLeftDecClicked
          L2_4 = A0_3
          L0_4(L1_4, L2_4)
        end
      end
      
      L3_3 = A0_3
      L2_3 = A0_3.SetCustomInteractivity
      L4_3 = true
      L2_3(L3_3, L4_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.SetTipsLogic
      L4_3 = A0_3
      L5_3 = L1_3
      L2_3(L3_3, L4_3, L5_3)
      L2_3 = A0_2._curOutfitID
      if L2_3 <= 1 then
        L3_3 = A0_3
        L2_3 = A0_3.SetHandleDrag
        L4_3 = true
        L2_3(L3_3, L4_3)
      else
        L3_3 = A0_3
        L2_3 = A0_3.SetHandleDrag
        L4_3 = false
        L2_3(L3_3, L4_3)
      end
      L3_3 = A0_3
      L2_3 = A0_3.SetHandleDoubleClick
      L4_3 = false
      L2_3(L3_3, L4_3)
      L3_3 = A0_3
      L2_3 = A0_3.EnableComponent
      L4_3 = _UPVALUE1_.GreyMask
      L5_3 = false
      L2_3(L3_3, L4_3, L5_3)
      L3_3 = A0_3
      L2_3 = A0_3.SetCursor
      L4_3 = _UPVALUE2_.Default
      L2_3(L3_3, L4_3)
      L2_3 = A0_3.item
      L2_3 = L2_3.bNeedBuy
      if L2_3 then
        L2_3 = Module
        L2_3 = L2_3.ArmedForce
        L2_3 = L2_3.Field
        L3_3 = L2_3
        L2_3 = L2_3.GetMapArmedForceGoods
        L4_3 = A0_3.item
        L4_3 = L4_3.id
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = A0_3.item
        L4_3 = L3_3
        L3_3 = L3_3.GetRawPropInfo
        L3_3 = L3_3(L4_3)
        L4_3 = nil
        if L3_3 then
          L5_3 = Server
          L5_3 = L5_3.AuctionServer
          L6_3 = L5_3
          L5_3 = L5_3.GetArmorDurabilitylvlByDurability
          L7_3 = A0_3.item
          L7_3 = L7_3.id
          L8_3 = L3_3.health_max
          L5_3 = L5_3(L6_3, L7_3, L8_3)
          L4_3 = L5_3
        end
        if L2_3 then
          L6_3 = L2_3
          L5_3 = L2_3.GetIsSufficient
          L7_3 = L4_3
          L5_3 = L5_3(L6_3, L7_3)
          if L5_3 then
            L6_3 = A0_3
            L5_3 = A0_3.FindOrAdd
            L7_3 = _UPVALUE1_.NeedBuyIcon
            L8_3 = UIName2ID
            L8_3 = L8_3.IVShoppingCartComponent
            L9_3 = _UPVALUE4_.MaskLayer
            L10_3 = _UPVALUE5_.MaskLayerOrder
            L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
            L7_3 = A0_3
            L6_3 = A0_3.EnableComponent
            L8_3 = _UPVALUE1_.NeedBuyIcon
            L9_3 = true
            L6_3(L7_3, L8_3, L9_3)
            L7_3 = A0_3
            L6_3 = A0_3.EnableComponent
            L8_3 = _UPVALUE1_.SoldOutAbnormal
            L9_3 = false
            L6_3(L7_3, L8_3, L9_3)
        end
        else
          L6_3 = A0_3
          L5_3 = A0_3.FindOrAdd
          L7_3 = _UPVALUE1_.SoldOutAbnormal
          L8_3 = UIName2ID
          L8_3 = L8_3.IVSoldOutAbnormalComponent
          L9_3 = _UPVALUE4_.MaskLayer
          L10_3 = _UPVALUE5_.MaskLayerOrder
          L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
          L7_3 = A0_3
          L6_3 = A0_3.EnableComponent
          L8_3 = _UPVALUE1_.SoldOutAbnormal
          L9_3 = true
          L6_3(L7_3, L8_3, L9_3)
          L7_3 = L5_3
          L6_3 = L5_3.PlayAnimation
          L8_3 = L5_3.Anim_Reminder_Icon_loop
          L9_3 = 0
          L10_3 = 0
          L11_3 = EUMGSequencePlayMode
          L11_3 = L11_3.Forward
          L12_3 = 1
          L13_3 = true
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
          L7_3 = A0_3
          L6_3 = A0_3.EnableComponent
          L8_3 = _UPVALUE1_.NeedBuyIcon
          L9_3 = false
          L6_3(L7_3, L8_3, L9_3)
        end
      else
        L3_3 = A0_3
        L2_3 = A0_3.EnableComponent
        L4_3 = _UPVALUE1_.NeedBuyIcon
        L5_3 = false
        L2_3(L3_3, L4_3, L5_3)
        L3_3 = A0_3
        L2_3 = A0_3.EnableComponent
        L4_3 = _UPVALUE1_.SoldOutAbnormal
        L5_3 = false
        L2_3(L3_3, L4_3, L5_3)
      end
    end
  end
  
  L3_2 = _UPVALUE5_
  L4_2 = "【AssemblyHDPresetMainPanel】管理warehouse对象池 InitContainerSlotViews"
  L3_2(L4_2)
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = Module
    L0_3 = L0_3.ArmedForce
    L0_3 = L0_3.Field
    L1_3 = L0_3
    L0_3 = L0_3.ObtainWarehouseIV
    L2_3 = Module
    L2_3 = L2_3.ArmedForce
    L2_3 = L2_3.Config
    L2_3 = L2_3.EAssemblyWarehouseIVPoolType
    L2_3 = L2_3.Preset
    return L0_3(L1_3, L2_3)
  end
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = Module
    L1_3 = L1_3.ArmedForce
    L1_3 = L1_3.Field
    L2_3 = L1_3
    L1_3 = L1_3.FreeWarehouseIV
    L3_3 = Module
    L3_3 = L3_3.ArmedForce
    L3_3 = L3_3.Config
    L3_3 = L3_3.EAssemblyWarehouseIVPoolType
    L3_3 = L3_3.Preset
    L4_3 = A0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L6_2 = A0_2
  L5_2 = A0_2.Wnd
  L7_2 = "WBP_AssemblyBackpack_PC"
  L8_2 = UIWidgetBase
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2._wtAssemblyBackpack = L5_2
  L5_2 = A0_2._wtAssemblyBackpack
  L6_2 = L5_2
  L5_2 = L5_2.Wnd
  L7_2 = "wtMainScrollBox"
  L8_2 = UIScrollBox
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2._wtMainScrollBox = L5_2
  L5_2 = A0_2._wtAssemblyBackpack
  L6_2 = L5_2
  L5_2 = L5_2.Wnd
  L7_2 = "wtCHContainerView"
  L8_2 = _UPVALUE6_
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2._wtCHContainerView = L5_2
  L5_2 = A0_2._wtCHContainerView
  L6_2 = L5_2
  L5_2 = L5_2.InitContainerSlot
  L7_2 = ESlotType
  L7_2 = L7_2.ChestHangingContainer
  L8_2 = ESlotGroup
  L8_2 = L8_2.OutFit
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2._wtCHContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetEquipSlotView
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.BindPostRefreshFunc
  L7_2 = L1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._wtCHContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetCapacityText
  L5_2 = L5_2(L6_2)
  A0_2._wtChestHangingCapacity = L5_2
  L5_2 = A0_2._wtCHContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetContainerSlotView
  L5_2 = L5_2(L6_2)
  A0_2._wtChestHangingSlotView = L5_2
  L5_2 = A0_2._wtChestHangingSlotView
  L6_2 = L5_2
  L5_2 = L5_2.BindItemViewPostRefreshFunc
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._wtChestHangingSlotView
  L6_2 = L5_2
  L5_2 = L5_2.SetCustomWarehouseIVFromPool
  L7_2 = true
  L8_2 = L3_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2._wtAssemblyBackpack
  L6_2 = L5_2
  L5_2 = L5_2.Wnd
  L7_2 = "wtPocketContainerView"
  L8_2 = _UPVALUE6_
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2._wtPocketContainerView = L5_2
  L5_2 = A0_2._wtPocketContainerView
  L6_2 = L5_2
  L5_2 = L5_2.InitContainerSlot
  L7_2 = ESlotType
  L7_2 = L7_2.Pocket
  L8_2 = ESlotGroup
  L8_2 = L8_2.OutFit
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2._wtPocketContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetCapacityText
  L5_2 = L5_2(L6_2)
  A0_2._wtPocketCapacity = L5_2
  L5_2 = A0_2._wtPocketContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetContainerSlotView
  L5_2 = L5_2(L6_2)
  A0_2._wtPocketSlotView = L5_2
  L5_2 = A0_2._wtPocketSlotView
  L6_2 = L5_2
  L5_2 = L5_2.BindItemViewPostRefreshFunc
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._wtPocketSlotView
  L6_2 = L5_2
  L5_2 = L5_2.SetCustomWarehouseIVFromPool
  L7_2 = true
  L8_2 = L3_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2._wtAssemblyBackpack
  L6_2 = L5_2
  L5_2 = L5_2.Wnd
  L7_2 = "wtBagContainerView"
  L8_2 = _UPVALUE6_
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2._wtBagContainerView = L5_2
  L5_2 = A0_2._wtBagContainerView
  L6_2 = L5_2
  L5_2 = L5_2.InitContainerSlot
  L7_2 = ESlotType
  L7_2 = L7_2.BagContainer
  L8_2 = ESlotGroup
  L8_2 = L8_2.OutFit
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2._wtBagContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetEquipSlotView
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.BindPostRefreshFunc
  L7_2 = L1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._wtBagContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetCapacityText
  L5_2 = L5_2(L6_2)
  A0_2._wtBagCapacity = L5_2
  L5_2 = A0_2._wtBagContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetContainerSlotView
  L5_2 = L5_2(L6_2)
  A0_2._wtBagSlotView = L5_2
  L5_2 = A0_2._wtBagSlotView
  L6_2 = L5_2
  L5_2 = L5_2.BindItemViewPostRefreshFunc
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._wtBagSlotView
  L6_2 = L5_2
  L5_2 = L5_2.SetCustomWarehouseIVFromPool
  L7_2 = true
  L8_2 = L3_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2._wtAssemblyBackpack
  L6_2 = L5_2
  L5_2 = L5_2.Wnd
  L7_2 = "wtSafeBoxContainerView"
  L8_2 = _UPVALUE6_
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2._wtSafeBoxContainerView = L5_2
  L5_2 = A0_2._wtSafeBoxContainerView
  L6_2 = L5_2
  L5_2 = L5_2.InitContainerSlot
  L7_2 = ESlotType
  L7_2 = L7_2.SafeBoxContainer
  L8_2 = ESlotGroup
  L8_2 = L8_2.OutFit
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2._wtSafeBoxContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetEquipSlotView
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.BindPostRefreshFunc
  L7_2 = L1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._wtSafeBoxContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetCapacityText
  L5_2 = L5_2(L6_2)
  A0_2._wtSafeBoxCapacity = L5_2
  L5_2 = A0_2._wtSafeBoxContainerView
  L6_2 = L5_2
  L5_2 = L5_2.GetContainerSlotView
  L5_2 = L5_2(L6_2)
  A0_2._wtSafeBoxSlotView = L5_2
  L5_2 = A0_2._wtSafeBoxSlotView
  L6_2 = L5_2
  L5_2 = L5_2.SetSlotMaxPreviewSize
  L7_2 = 5
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2._wtSafeBoxSlotView
  L6_2 = L5_2
  L5_2 = L5_2.BindItemViewPostRefreshFunc
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._wtSafeBoxSlotView
  L6_2 = L5_2
  L5_2 = L5_2.SetCustomWarehouseIVFromPool
  L7_2 = true
  L8_2 = L3_2
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L20_1._InitContainerSlotViews = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._wtCHContainerView
  L2_2 = L1_2
  L1_2 = L1_2.InitContainerSlot
  L3_2 = ESlotType
  L3_2 = L3_2.ChestHangingContainer
  L4_2 = ESlotGroup
  L4_2 = L4_2.OutFit
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._wtPocketContainerView
  L2_2 = L1_2
  L1_2 = L1_2.InitContainerSlot
  L3_2 = ESlotType
  L3_2 = L3_2.Pocket
  L4_2 = ESlotGroup
  L4_2 = L4_2.OutFit
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._wtBagContainerView
  L2_2 = L1_2
  L1_2 = L1_2.InitContainerSlot
  L3_2 = ESlotType
  L3_2 = L3_2.BagContainer
  L4_2 = ESlotGroup
  L4_2 = L4_2.OutFit
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._wtSafeBoxContainerView
  L2_2 = L1_2
  L1_2 = L1_2.InitContainerSlot
  L3_2 = ESlotType
  L3_2 = L3_2.SafeBoxContainer
  L4_2 = ESlotGroup
  L4_2 = L4_2.OutFit
  L1_2(L2_2, L3_2, L4_2)
end

L20_1._ResetContainerSlotViewsContainerSlot = L27_1

function L27_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    if A0_3 then
      L1_3 = _UPVALUE0_.item
      if not L1_3 then
        goto lbl_277
      end
      L1_3 = _UPVALUE0_.item
      L2_3 = L1_3
      L1_3 = L1_3.IsMedicine
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L1_3 = {}
        L2_3 = _UPVALUE0_.item
        L3_3 = L2_3
        L2_3 = L2_3.GetFeature
        L4_3 = EFeatureType
        L4_3 = L4_3.Health
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = nil
        L5_3 = L2_3
        L4_3 = L2_3.GetDurabilityValue
        L4_3, L5_3 = L4_3(L5_3)
        L7_3 = L2_3
        L6_3 = L2_3.IsArmorMedicine
        L6_3 = L6_3(L7_3)
        if L6_3 then
          L6_3 = string
          L6_3 = L6_3.format
          L7_3 = Module
          L7_3 = L7_3.ArmedForce
          L7_3 = L7_3.Config
          L7_3 = L7_3.Loc
          L7_3 = L7_3.DrugEffectStr
          L8_3 = EDispensingMedicineType
          L8_3 = L8_3.Armor
          L7_3 = L7_3[L8_3]
          L8_3 = L4_3
          L9_3 = L5_3
          L6_3 = L6_3(L7_3, L8_3, L9_3)
          L3_3 = L6_3
        else
          L7_3 = L2_3
          L6_3 = L2_3.IsDragMedicine
          L6_3 = L6_3(L7_3)
          if L6_3 then
            L6_3 = string
            L6_3 = L6_3.format
            L7_3 = Module
            L7_3 = L7_3.ArmedForce
            L7_3 = L7_3.Config
            L7_3 = L7_3.Loc
            L7_3 = L7_3.DrugEffectStr
            L8_3 = EDispensingMedicineType
            L8_3 = L8_3.HP
            L7_3 = L7_3[L8_3]
            L8_3 = L4_3
            L9_3 = L5_3
            L6_3 = L6_3(L7_3, L8_3, L9_3)
            L3_3 = L6_3
          else
            L7_3 = L2_3
            L6_3 = L2_3.IsBUFFMedicine
            L6_3 = L6_3(L7_3)
            if L6_3 then
              L6_3 = string
              L6_3 = L6_3.format
              L7_3 = Module
              L7_3 = L7_3.ArmedForce
              L7_3 = L7_3.Config
              L7_3 = L7_3.Loc
              L7_3 = L7_3.DrugEffectStr
              L8_3 = EDispensingMedicineType
              L8_3 = L8_3.BUFF
              L7_3 = L7_3[L8_3]
              L8_3 = L4_3
              L9_3 = L5_3
              L6_3 = L6_3(L7_3, L8_3, L9_3)
              L3_3 = L6_3
            end
          end
        end
        L6_3 = table
        L6_3 = L6_3.insert
        L7_3 = L1_3
        L8_3 = {}
        L9_3 = UIName2ID
        L9_3 = L9_3.Assembled_CommonMessageTips_V1
        L8_3.id = L9_3
        L9_3 = {}
        L10_3 = _UPVALUE0_.item
        L10_3 = L10_3.name
        L9_3.textContent = L10_3
        L9_3.styleRowId = "C001"
        L8_3.data = L9_3
        L6_3(L7_3, L8_3)
        L6_3 = table
        L6_3 = L6_3.insert
        L7_3 = L1_3
        L8_3 = {}
        L9_3 = UIName2ID
        L9_3 = L9_3.Assembled_CommonMessageTips_DrugOccupancy
        L8_3.id = L9_3
        L9_3 = {}
        L10_3 = string
        L10_3 = L10_3.format
        L11_3 = Module
        L11_3 = L11_3.ArmedForce
        L11_3 = L11_3.Config
        L11_3 = L11_3.Loc
        L11_3 = L11_3.DrugOccupancyStr
        L12_3 = _UPVALUE0_.item
        L12_3 = L12_3.width
        L13_3 = _UPVALUE0_.item
        L13_3 = L13_3.length
        L10_3 = L10_3(L11_3, L12_3, L13_3)
        L9_3.textContent = L10_3
        L10_3 = _UPVALUE0_.item
        L9_3.item = L10_3
        L8_3.data = L9_3
        L6_3(L7_3, L8_3)
        if L3_3 then
          L6_3 = table
          L6_3 = L6_3.insert
          L7_3 = L1_3
          L8_3 = {}
          L9_3 = UIName2ID
          L9_3 = L9_3.Assembled_CommonMessageTips_V2
          L8_3.id = L9_3
          L9_3 = {}
          L9_3.textContent = L3_3
          L9_3.styleRowId = "C002"
          L8_3.data = L9_3
          L6_3(L7_3, L8_3)
        end
        L6_3 = table
        L6_3 = L6_3.insert
        L7_3 = L1_3
        L8_3 = {}
        L9_3 = UIName2ID
        L9_3 = L9_3.Assembled_CommonMessageTips_V2
        L8_3.id = L9_3
        L9_3 = {}
        L10_3 = _UPVALUE0_.item
        L10_3 = L10_3.description
        L9_3.textContent = L10_3
        L9_3.styleRowId = "C002"
        L8_3.data = L9_3
        L6_3(L7_3, L8_3)
        L6_3 = A0_2._curOutfitID
        if L6_3 <= 1 then
          L6_3 = _UPVALUE3_.IsGamepad
          L6_3 = L6_3()
          if not L6_3 then
            L6_3 = table
            L6_3 = L6_3.insert
            L7_3 = L1_3
            L8_3 = {}
            L9_3 = UIName2ID
            L9_3 = L9_3.Assembled_CommonKeyTips_V2
            L8_3.id = L9_3
            L9_3 = {}
            L10_3 = {}
            L11_3 = {}
            L12_3 = _UPVALUE0_.item
            L12_3 = L12_3.bNeedBuy
            if L12_3 then
              L12_3 = "AssemblyQuickOperation_Remove"
              if L12_3 then
                goto lbl_168
              end
            end
            L12_3 = "AssemblyQuickOperation_RemoveToInventory"
            ::lbl_168::
            L11_3.actionName = L12_3
            L10_3[1] = L11_3
            L9_3.summaryList = L10_3
            L8_3.data = L9_3
            L6_3(L7_3, L8_3)
          end
        end
        L6_3 = Module
        L6_3 = L6_3.ArmedForce
        L7_3 = L6_3
        L6_3 = L6_3.ShowAssembledTips
        L8_3 = L1_3
        L9_3 = _UPVALUE0_
        L6_3(L7_3, L8_3, L9_3)
      else
        L1_3 = _UPVALUE0_.item
        L2_3 = L1_3
        L1_3 = L1_3.IsBullet
        L1_3 = L1_3(L2_3)
        if not L1_3 then
          goto lbl_277
        end
        L1_3 = Module
        L1_3 = L1_3.ArmedForce
        L2_3 = L1_3
        L1_3 = L1_3.GetPlayerMatchWeaponByBulletId
        L3_3 = _UPVALUE0_.item
        L3_3 = L3_3.id
        L1_3 = L1_3(L2_3, L3_3)
        L2_3 = _UPVALUE4_.GetBulletHoverTipsContents
        L3_3 = L1_3
        L4_3 = _UPVALUE0_.item
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = table
        L3_3 = L3_3.isempty
        L4_3 = L2_3
        L3_3 = L3_3(L4_3)
        if L3_3 then
          goto lbl_277
        end
        L3_3 = {}
        L4_3 = table
        L4_3 = L4_3.insert
        L5_3 = L3_3
        L6_3 = {}
        L7_3 = UIName2ID
        L7_3 = L7_3.Assembled_CommonMessageTips_V1
        L6_3.id = L7_3
        L7_3 = {}
        L8_3 = _UPVALUE0_.item
        L8_3 = L8_3.name
        L7_3.textContent = L8_3
        L7_3.styleRowId = "C001"
        L6_3.data = L7_3
        L4_3(L5_3, L6_3)
        L4_3 = ipairs
        L5_3 = L2_3
        L4_3, L5_3, L6_3 = L4_3(L5_3)
        for L7_3, L8_3 in L4_3, L5_3, L6_3 do
          L9_3 = table
          L9_3 = L9_3.insert
          L10_3 = L3_3
          L11_3 = {}
          L12_3 = UIName2ID
          L12_3 = L12_3.Assembled_CommonMessageTips_V2
          L11_3.id = L12_3
          L12_3 = {}
          L12_3.textContent = L8_3
          L12_3.styleRowId = "C002"
          L11_3.data = L12_3
          L9_3(L10_3, L11_3)
        end
        L4_3 = A0_2._curOutfitID
        if L4_3 <= 1 then
          L4_3 = _UPVALUE3_.IsGamepad
          L4_3 = L4_3()
          if not L4_3 then
            L4_3 = table
            L4_3 = L4_3.insert
            L5_3 = L3_3
            L6_3 = {}
            L7_3 = UIName2ID
            L7_3 = L7_3.Assembled_CommonKeyTips_V2
            L6_3.id = L7_3
            L7_3 = {}
            L8_3 = {}
            L9_3 = {}
            L10_3 = _UPVALUE0_.item
            L10_3 = L10_3.bNeedBuy
            if L10_3 then
              L10_3 = "AssemblyQuickOperation_Remove"
              if L10_3 then
                goto lbl_259
              end
            end
            L10_3 = "AssemblyQuickOperation_RemoveToInventory"
            ::lbl_259::
            L9_3.actionName = L10_3
            L8_3[1] = L9_3
            L7_3.summaryList = L8_3
            L6_3.data = L7_3
            L4_3(L5_3, L6_3)
          end
        end
        L4_3 = Module
        L4_3 = L4_3.ArmedForce
        L5_3 = L4_3
        L4_3 = L4_3.ShowAssembledTips
        L6_3 = L3_3
        L7_3 = _UPVALUE0_
        L4_3(L5_3, L6_3, L7_3)
        goto lbl_277
      end
    else
      L1_3 = Module
      L1_3 = L1_3.ArmedForce
      L2_3 = L1_3
      L1_3 = L1_3.RemoveAssembledTips
      L3_3 = _UPVALUE0_
      L1_3(L2_3, L3_3)
    end
    ::lbl_277::
  end
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = Module
    L1_3 = L1_3.ArmedForce
    L2_3 = L1_3
    L1_3 = L1_3.RemoveAssembledTips
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
    L2_3 = A0_3
    L1_3 = A0_3.Super
    L1_3 = L1_3(L2_3)
    L1_3 = L1_3.OnHide
    if L1_3 then
      L2_3 = A0_3
      L1_3 = A0_3.Super
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3.OnHide
      L2_3 = A0_3
      L1_3(L2_3)
    end
  end
  
  A1_2.OnHide = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L2_3 = A0_3
    L1_3 = A0_3.Super
    L1_3 = L1_3(L2_3)
    L1_3 = L1_3.OnShow
    if L1_3 then
      L2_3 = A0_3
      L1_3 = A0_3.Super
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3.OnShow
      L2_3 = A0_3
      L1_3(L2_3)
    end
    L1_3 = UWidgetLayoutLibrary
    L1_3 = L1_3.GetMousePositionOnPlatform
    L1_3 = L1_3()
    L2_3 = UIUtil
    L2_3 = L2_3.CheckAbsolutePointInsideWidget
    L3_3 = A0_3
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = _UPVALUE1_
      L4_3 = true
      L3_3(L4_3)
    else
      L3_3 = _UPVALUE1_
      L4_3 = false
      L3_3(L4_3)
    end
  end
  
  A1_2.OnShow = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.IsInHideBeginState
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L2_3 = A0_3
      L1_3 = A0_3.IsInHideState
      L1_3 = L1_3(L2_3)
      if not L1_3 then
        L2_3 = A0_3
        L1_3 = A0_3.IsInShowBeginState
        L1_3 = L1_3(L2_3)
        if not L1_3 then
          goto lbl_14
        end
      end
    end
    do return end
    ::lbl_14::
    L1_3 = _UPVALUE0_
    L2_3 = true
    L1_3(L2_3)
  end
  
  A1_2.ShowTip = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.IsInHideBeginState
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L2_3 = A0_3
      L1_3 = A0_3.IsInHideState
      L1_3 = L1_3(L2_3)
      if not L1_3 then
        L2_3 = A0_3
        L1_3 = A0_3.IsInShowBeginState
        L1_3 = L1_3(L2_3)
        if not L1_3 then
          goto lbl_14
        end
      end
    end
    do return end
    ::lbl_14::
    L1_3 = _UPVALUE0_
    L2_3 = false
    L1_3(L2_3)
  end
  
  A1_2.HideTip = L4_2
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = _UPVALUE0_.Events
    L0_3 = L0_3.evtItemSingleSelected
    L1_3 = L0_3
    L0_3 = L0_3.Invoke
    L2_3 = _UPVALUE1_
    L0_3(L1_3, L2_3)
  end
  
  L6_2 = A1_2
  L5_2 = A1_2.SetCppValue
  L7_2 = "bHandleClick"
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A1_2
  L5_2 = A1_2.BindCustomOnClicked
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.SetCppValue
  L7_2 = "bHandleHover"
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A1_2
  L5_2 = A1_2.SetCppValue
  L7_2 = "bHandleClickR"
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
  
  function L5_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    L3_3 = _UPVALUE0_
    L3_3()
    L3_3 = _UPVALUE1_
    L4_3 = false
    L3_3(L4_3)
  end
  
  A1_2.OnClickedR = L5_2
end

L20_1.SetTipsLogic = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = Facade
  L2_2 = L2_2.SoundManager
  L3_2 = L2_2
  L2_2 = L2_2.PlayUIAudioEvent
  L4_2 = DFMAudioRes
  L4_2 = L4_2.UIItemSelect
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.item
  if not L2_2 then
    return
  end
  _UPVALUE1_.bIsQuickCarry = true
  L3_2 = Module
  L3_2 = L3_2.Inventory
  L4_2 = L3_2
  L3_2 = L3_2.GetNavNextTarget
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  _UPVALUE1_.nextTargetItem = L3_2
  L3_2 = _UPVALUE2_.DecreaseItemProcess
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2.InSlot
    L6_2 = A0_2
    L5_2 = A0_2._GetContainerView
    L7_2 = L4_2.SlotType
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.GetContainerSlotView
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.RemoveItem
    L9_2 = L2_2
    L7_2(L8_2, L9_2)
    L7_2 = Server
    L7_2 = L7_2.InventoryServer
    L8_2 = L7_2
    L7_2 = L7_2.RemoveItemFromList
    L9_2 = L2_2.gid
    L10_2 = ESlotGroup
    L10_2 = L10_2.OutFit
    L7_2(L8_2, L9_2, L10_2)
    L8_2 = L2_2
    L7_2 = L2_2.RemoveSelf
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2._RefreshCapacity
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2._OnRefreshBtnState
    L7_2(L8_2)
    if L2_2 then
      L8_2 = L2_2
      L7_2 = L2_2.IsBullet
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = Module
        L7_2 = L7_2.ArmedForce
        L7_2 = L7_2.Config
        L7_2 = L7_2.evtOutFitBulletNumChanged
        L8_2 = L7_2
        L7_2 = L7_2.Invoke
        L9_2 = L2_2.id
        L7_2(L8_2, L9_2)
      end
    end
    L7_2 = Server
    L7_2 = L7_2.InventoryServer
    L8_2 = L7_2
    L7_2 = L7_2.CalculateAllCarryItemsWeight
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2._CheckContainerItemsExpired
    L7_2(L8_2)
  end
  if L3_2 and L2_2 then
    L4_2 = _UPVALUE1_.bIsQuickCarry
    if L4_2 then
      L4_2 = _UPVALUE1_.FocusByItem
      L5_2 = _UPVALUE1_.nextTargetItem
      L4_2(L5_2)
      _UPVALUE1_.bIsQuickCarry = false
      _UPVALUE1_.nextTargetItem = nil
    end
  end
end

L20_1._OnLeftDecClicked = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = nil
  L3_2 = ESlotType
  L3_2 = L3_2.BagContainer
  if A1_2 == L3_2 then
    L2_2 = A0_2._wtBagContainerView
  else
    L3_2 = ESlotType
    L3_2 = L3_2.ChestHangingContainer
    if A1_2 == L3_2 then
      L2_2 = A0_2._wtCHContainerView
    else
      L3_2 = ESlotType
      L3_2 = L3_2.Pocket
      if A1_2 == L3_2 then
        L2_2 = A0_2._wtPocketContainerView
      else
        L3_2 = ESlotType
        L3_2 = L3_2.SafeBoxContainer
        if A1_2 == L3_2 then
          L2_2 = A0_2._wtSafeBoxContainerView
        end
      end
    end
  end
  return L2_2
end

L20_1._GetContainerView = L27_1

function L27_1(A0_2)
  local L1_2
end

L20_1.RefreshEquipmentItems = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Server
  L2_2 = L2_2.InventoryServer
  L3_2 = L2_2
  L2_2 = L2_2.GetSlot
  L4_2 = A1_2
  L5_2 = ESlotGroup
  L5_2 = L5_2.OutFit
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.IsContainerSlot
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = ESlotType
    L3_2 = L3_2.Pocket
    if A1_2 == L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.InitPocketContainer
      L3_2(L4_2)
    else
      L4_2 = L2_2
      L3_2 = L2_2.GetContainerType
      L3_2 = L3_2(L4_2)
      L4_2 = Server
      L4_2 = L4_2.InventoryServer
      L5_2 = L4_2
      L4_2 = L4_2.GetSlot
      L6_2 = L3_2
      L7_2 = ESlotGroup
      L7_2 = L7_2.OutFit
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = L4_2
      L5_2 = L4_2.GetEquipItem
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L7_2 = L2_2
        L6_2 = L2_2.InitContainerByEquipmentId
        L8_2 = L5_2.id
        L6_2(L7_2, L8_2)
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2._GetContainerView
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.InitContainerSlot
    L6_2 = A1_2
    L7_2 = ESlotGroup
    L7_2 = L7_2.OutFit
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = L3_2
    L4_2 = L3_2.RefreshView
    L4_2(L5_2)
  end
end

L20_1.SetContainerItems = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3._GetContainerView
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L3_3 = L1_3
      L2_3 = L1_3.RefreshCapacity
      L2_3(L3_3)
      L2_3 = Module
      L2_3 = L2_3.ArmedForce
      L2_3 = L2_3.Config
      L2_3 = L2_3.evtOutFitCapacityChanged
      L3_3 = L2_3
      L2_3 = L2_3.Invoke
      L4_3 = A0_3
      L2_3(L3_3, L4_3)
    end
  end
  
  if A1_2 then
    L3_2 = L2_2
    L4_2 = A1_2
    L3_2(L4_2)
  else
    L3_2 = L2_2
    L4_2 = ESlotType
    L4_2 = L4_2.ChestHangingContainer
    L3_2(L4_2)
    L3_2 = L2_2
    L4_2 = ESlotType
    L4_2 = L4_2.Pocket
    L3_2(L4_2)
    L3_2 = L2_2
    L4_2 = ESlotType
    L4_2 = L4_2.BagContainer
    L3_2(L4_2)
    L3_2 = L2_2
    L4_2 = ESlotType
    L4_2 = L4_2.SafeBoxContainer
    L3_2(L4_2)
  end
end

L20_1._RefreshCapacity = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.SetContainerItems
  L3_2 = ESlotType
  L3_2 = L3_2.ChestHangingContainer
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.SetContainerItems
  L3_2 = ESlotType
  L3_2 = L3_2.Pocket
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.SetContainerItems
  L3_2 = ESlotType
  L3_2 = L3_2.BagContainer
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.SetContainerItems
  L3_2 = ESlotType
  L3_2 = L3_2.SafeBoxContainer
  L1_2(L2_2, L3_2)
end

L20_1.RefreshContainerItems = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Server
  L1_2 = L1_2.ArmedForceServer
  L2_2 = L1_2
  L1_2 = L1_2.GetCurSlotGroupId
  L1_2 = L1_2(L2_2)
  L2_2 = ESlotGroup
  L2_2 = L2_2.OutFit
  L1_2 = L1_2 == L2_2
  if L1_2 then
    L2_2 = A0_2._bNotInteractive
    if L2_2 then
      L2_2 = Module
      L2_2 = L2_2.CommonTips
      L3_2 = L2_2
      L2_2 = L2_2.ShowSimpleTip
      L4_2 = Module
      L4_2 = L4_2.ArmedForce
      L4_2 = L4_2.Config
      L4_2 = L4_2.Loc
      L4_2 = L4_2.ClickTooSoonPleaseWait
      L2_2(L3_2, L4_2)
      return
    end
    L2_2 = Facade
    L2_2 = L2_2.ProtoManager
    if L2_2 then
      L2_2 = Facade
      L2_2 = L2_2.ProtoManager
      L3_2 = L2_2
      L2_2 = L2_2.IsConnected
      L2_2 = L2_2(L3_2)
      if not L2_2 then
        L2_2 = _UPVALUE1_
        L3_2 = "AssemblyHDPresetMainPanel:OnBtnProcessClicked 网络已断开，直接返回上一页"
        L2_2(L3_2)
        L3_2 = A0_2
        L2_2 = A0_2.CloseMainPanel
        L2_2(L3_2)
        L2_2 = true
        return L2_2
      end
    end
    L3_2 = A0_2
    L2_2 = A0_2.SetInteractive
    L4_2 = true
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.ReleaseTimer
    L2_2(L3_2)
    L2_2 = Timer
    L2_2 = L2_2.DelayCall
    L3_2 = 8
    
    function L4_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2._bNotInteractive
      if L0_3 then
        L0_3 = _UPVALUE1_
        L1_3 = "AssemblyHDPresetMainPanel:OnBtnProcessClicked 耗时8秒还未处理完配装询价(可能掉线或发生容灾)!!!"
        L0_3(L1_3)
        L0_3 = Module
        L0_3 = L0_3.CommonTips
        L1_3 = L0_3
        L0_3 = L0_3.CloseStrongTip
        L0_3(L1_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.SetInteractive
        L2_3 = false
        L0_3(L1_3, L2_3)
      end
    end
    
    L5_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2._notInteractiveTimerHandle = L2_2
    L3_2 = A0_2
    L2_2 = A0_2._EnquiryBuy
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L0_3 = Module
      L0_3 = L0_3.CommonTips
      L1_3 = L0_3
      L0_3 = L0_3.ShowStrongTip
      L2_3 = Module
      L2_3 = L2_3.ArmedForce
      L2_3 = L2_3.Config
      L2_3 = L2_3.Loc
      L2_3 = L2_3.TheOutfitplanIsBeingImplemented
      L3_3 = A0_2
      L4_3 = true
      L5_3 = 0.1
      
      function L6_3()
        local L0_4, L1_4
        L0_4 = A0_2._bNotInteractive
        return L0_4
      end
      
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.ReleaseTimer
      L0_3(L1_3)
      L0_3 = Timer
      L0_3 = L0_3.DelayCall
      L1_3 = 15
      
      function L2_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_2._bNotInteractive
        if L0_4 then
          L0_4 = _UPVALUE1_
          L1_4 = "AssemblyHDPresetMainPanel:OnBtnProcessClicked 耗时15秒还未处理完推荐配装!!!"
          L0_4(L1_4)
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.SetInteractive
          L2_4 = false
          L0_4(L1_4, L2_4)
        end
      end
      
      L3_3 = A0_2
      L0_3 = L0_3(L1_3, L2_3, L3_3)
      A0_2._notInteractiveTimerHandle = L0_3
      L0_3 = _UPVALUE2_
      L1_3 = "[Hotfix - AssemblyHDPresetMainPanel] OnBtnProcessClicked"
      L0_3(L1_3)
      L0_3 = _UPVALUE3_.ApplyOperationOutfit
      L0_3()
      L0_3 = A0_2._curOutfitID
      if L0_3 < 0 then
        L0_3 = LogAnalysisTool
        L0_3 = L0_3.SetPresetModuleUseValueByStr
        L1_3 = "UseDiyPreset"
        L2_3 = 1
        L0_3(L1_3, L2_3)
      else
        L0_3 = A0_2._curOutfitID
        if L0_3 == 0 then
          L0_3 = LogAnalysisTool
          L0_3 = L0_3.SetPresetModuleUseValueByStr
          L1_3 = "UseLastPreset"
          L2_3 = 1
          L0_3(L1_3, L2_3)
        else
          L0_3 = A0_2._curOutfitID
          if 0 < L0_3 then
            L0_3 = _UPVALUE3_.SendAnalysisData
            L1_3 = Module
            L1_3 = L1_3.ArmedForce
            L1_3 = L1_3.Config
            L1_3 = L1_3.EAnalysisType
            L1_3 = L1_3.Apply
            L2_3 = {}
            L3_3 = A0_2._curOutfitID
            L2_3.OutfitID = L3_3
            L2_3.IsNotModify = 1
            L0_3(L1_3, L2_3)
            L0_3 = A0_2._curOutfitID
            L1_3 = Module
            L1_3 = L1_3.ArmedForce
            L1_3 = L1_3.Config
            L1_3 = L1_3.EPlanLevel
            L1_3 = L1_3.Lv1
            if L0_3 == L1_3 then
              L0_3 = LogAnalysisTool
              L0_3 = L0_3.SetPresetModuleUseValueByStr
              L1_3 = "UseLowPreset"
              L2_3 = 1
              L0_3(L1_3, L2_3)
            else
              L0_3 = A0_2._curOutfitID
              L1_3 = Module
              L1_3 = L1_3.ArmedForce
              L1_3 = L1_3.Config
              L1_3 = L1_3.EPlanLevel
              L1_3 = L1_3.Lv2
              if L0_3 == L1_3 then
                L0_3 = LogAnalysisTool
                L0_3 = L0_3.SetPresetModuleUseValueByStr
                L1_3 = "UseMidPreset"
                L2_3 = 1
                L0_3(L1_3, L2_3)
              else
                L0_3 = A0_2._curOutfitID
                L1_3 = Module
                L1_3 = L1_3.ArmedForce
                L1_3 = L1_3.Config
                L1_3 = L1_3.EPlanLevel
                L1_3 = L1_3.Lv3
                if L0_3 == L1_3 then
                  L0_3 = LogAnalysisTool
                  L0_3 = L0_3.SetPresetModuleUseValueByStr
                  L1_3 = "UseHighPreset"
                  L2_3 = 1
                  L0_3(L1_3, L2_3)
                end
              end
            end
          end
        end
      end
    end
    
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.CloseMainPanel
    L2_2(L3_2)
  end
  L2_2 = true
  return L2_2
end

L20_1.OnBtnProcessClicked = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._notInteractiveTimerHandle
  if L1_2 then
    L1_2 = Timer
    L1_2 = L1_2.CancelDelay
    L2_2 = A0_2._notInteractiveTimerHandle
    L1_2(L2_2)
    A0_2._notInteractiveTimerHandle = nil
  end
end

L20_1.ReleaseTimer = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._bApplyAll
  if L2_2 then
    L2_2 = A0_2._curPriceValue
    L3_2 = _UPVALUE0_
    L4_2 = "[AssemblyHDPresetMainPanel] 应用配装方案 pre价值"
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L3_2 = L3_2.Field
    L4_2 = L3_2
    L3_2 = L3_2.GetCurOperationOutfit
    L3_2 = L3_2(L4_2)
    L4_2 = _UPVALUE2_.DoBatchFetchOutfitData
    L5_2 = L3_2
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = _UPVALUE0_.GetNeedBuyItemsCost
      L0_3 = L0_3()
      L1_3 = _UPVALUE1_
      L2_3 = "[AssemblyHDPresetMainPanel] 应用配装方案 前后总价对比"
      L3_3 = _UPVALUE2_
      L4_3 = L0_3
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = _UPVALUE2_
      if L0_3 <= L1_3 then
        L1_3 = _UPVALUE3_
        L1_3()
      else
        L1_3 = Module
        L1_3 = L1_3.CommonTips
        L2_3 = L1_3
        L1_3 = L1_3.ShowSimpleTip
        L3_3 = Module
        L3_3 = L3_3.ArmedForce
        L3_3 = L3_3.Config
        L3_3 = L3_3.Loc
        L3_3 = L3_3.PriceChangesConfirmPlanPricesTips
        L1_3(L2_3, L3_3)
        L1_3 = _UPVALUE0_.GeneratesOutfitPlanItemDataList
        L1_3 = L1_3()
        L2_3 = Module
        L2_3 = L2_3.ComparePrice
        L3_3 = L2_3
        L2_3 = L2_3.ShowAssmblyPlanConfirmPopWin
        L4_3 = L1_3
        
        function L5_3(A0_4)
          local L1_4, L2_4, L3_4, L4_4
          if A0_4 then
            L1_4 = Server
            L1_4 = L1_4.InventoryServer
            L2_4 = L1_4
            L1_4 = L1_4.GetPlayerCurrencyNum
            L1_4 = L1_4(L2_4)
            L2_4 = L0_3
            if L1_4 < L2_4 then
              L2_4 = A0_2
              L3_4 = L2_4
              L2_4 = L2_4.SetInteractive
              L4_4 = false
              L2_4(L3_4, L4_4)
              L2_4 = Module
              L2_4 = L2_4.CommonTips
              L3_4 = L2_4
              L2_4 = L2_4.ShowSimpleTip
              L4_4 = Module
              L4_4 = L4_4.ArmedForce
              L4_4 = L4_4.Config
              L4_4 = L4_4.Loc
              L4_4 = L4_4.InsufficientCurrencyToUseThisOutfit
              L2_4(L3_4, L4_4)
            else
              L2_4 = _UPVALUE3_
              L2_4()
            end
          else
            L1_4 = A0_2
            L2_4 = L1_4
            L1_4 = L1_4.SetInteractive
            L3_4 = false
            L1_4(L2_4, L3_4)
          end
        end
        
        L2_3(L3_3, L4_3, L5_3)
      end
    end
    
    L4_2(L5_2, L6_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.SetInteractive
    L4_2 = false
    L2_2(L3_2, L4_2)
    L2_2 = Module
    L2_2 = L2_2.CommonTips
    L3_2 = L2_2
    L2_2 = L2_2.ShowSimpleTip
    L4_2 = Module
    L4_2 = L4_2.ArmedForce
    L4_2 = L4_2.Config
    L4_2 = L4_2.Loc
    L4_2 = L4_2.InsufficientCurrencyToUseThisOutfit
    L2_2(L3_2, L4_2)
  end
end

L20_1._EnquiryBuy = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2._CheckExpired
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = Module
    L1_2 = L1_2.CommonTips
    L2_2 = L1_2
    L1_2 = L1_2.ShowSimpleTip
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L3_2 = L3_2.Config
    L3_2 = L3_2.Loc
    L3_2 = L3_2.ExistExpiredInPreset
    L1_2(L2_2, L3_2)
    return
  end
  L1_2 = _UPVALUE1_.OpenSaveSchemeWindow
  L1_2()
end

L20_1._OnSavedPlanBtnClicked = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2._CheckExpired
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = Module
    L1_2 = L1_2.CommonTips
    L2_2 = L1_2
    L1_2 = L1_2.ShowSimpleTip
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L3_2 = L3_2.Config
    L3_2 = L3_2.Loc
    L3_2 = L3_2.ExistExpiredInPreset
    L1_2(L2_2, L3_2)
  else
    L1_2 = Module
    L1_2 = L1_2.CommonTips
    L2_2 = L1_2
    L1_2 = L1_2.ShowSimpleTip
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L3_2 = L3_2.Config
    L3_2 = L3_2.Loc
    L3_2 = L3_2.PleaseEditThePlanBeforeSavingIt
    L1_2(L2_2, L3_2)
  end
end

L20_1._OnSavedPlanBtnDeClicked = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = A0_2._wtSavedPlanBtn
    if L1_2 then
      L1_2 = A0_2._wtSavedPlanBtn
      L2_2 = L1_2
      L1_2 = L1_2.IsVisible
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2._wtSavedPlanBtn
        L2_2 = L1_2
        L1_2 = L1_2.ButtonClick
        L1_2(L2_2)
      end
    end
  end
end

L20_1._ShortcutEventOnSavedPlanBtnDeClicked = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = _UPVALUE0_.RecordOutfitQuickOperationDatas
    L1_3 = Module
    L1_3 = L1_3.ArmedForce
    L1_3 = L1_3.Config
    L1_3 = L1_3.ESubViewType
    L1_3 = L1_3.Medicine
    L0_3(L1_3)
  end
  
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Config
  L2_2 = L2_2.itemHealthtab
  L3_2 = table
  L3_2 = L3_2.keys
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = table
  L4_2 = L4_2.isempty
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = Server
    L4_2 = L4_2.AuctionServer
    L5_2 = L4_2
    L4_2 = L4_2.DoBatchFetchSaleList
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = Module
  L4_2 = L4_2.ArmedForce
  L4_2 = L4_2.Field
  L5_2 = L4_2
  L4_2 = L4_2.SetWaitToFocusItem
  L6_2 = A0_2._wtMedicineOperationBtn
  L4_2(L5_2, L6_2)
  L4_2 = Module
  L4_2 = L4_2.ArmedForce
  L4_2 = L4_2.Config
  L4_2 = L4_2.evtArmedForceQuickOperationTryOpen
  L5_2 = L4_2
  L4_2 = L4_2.Invoke
  L4_2(L5_2)
  L4_2 = Facade
  L4_2 = L4_2.SoundManager
  L5_2 = L4_2
  L4_2 = L4_2.PlayUIAudioEvent
  L6_2 = DFMAudioRes
  L6_2 = L6_2.UIItemQuickOperation
  L4_2(L5_2, L6_2)
  L4_2 = Facade
  L4_2 = L4_2.UIManager
  L5_2 = L4_2
  L4_2 = L4_2.AsyncShowUI
  L6_2 = UIName2ID
  L6_2 = L6_2.AssemblyHDQuickOperationMainView
  L7_2 = nil
  L8_2 = A0_2
  L9_2 = Module
  L9_2 = L9_2.ArmedForce
  L9_2 = L9_2.Config
  L9_2 = L9_2.ESubViewType
  L9_2 = L9_2.Medicine
  L10_2 = L1_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end

L20_1._OnMedicineOperationBtnClicked = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = _UPVALUE0_.RecordOutfitQuickOperationDatas
    L1_3 = Module
    L1_3 = L1_3.ArmedForce
    L1_3 = L1_3.Config
    L1_3 = L1_3.ESubViewType
    L1_3 = L1_3.Bullet
    L0_3(L1_3)
  end
  
  L2_2 = Server
  L2_2 = L2_2.InventoryServer
  L3_2 = L2_2
  L2_2 = L2_2.GetSlot
  L4_2 = ESlotType
  L4_2 = L4_2.MainWeaponLeft
  L5_2 = ESlotGroup
  L5_2 = L5_2.OutFit
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2
  L2_2 = L2_2.GetEquipItem
  L2_2 = L2_2(L3_2)
  L3_2 = Server
  L3_2 = L3_2.InventoryServer
  L4_2 = L3_2
  L3_2 = L3_2.GetSlot
  L5_2 = ESlotType
  L5_2 = L5_2.MainWeaponRight
  L6_2 = ESlotGroup
  L6_2 = L6_2.OutFit
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2
  L3_2 = L3_2.GetEquipItem
  L3_2 = L3_2(L4_2)
  L4_2 = Server
  L4_2 = L4_2.InventoryServer
  L5_2 = L4_2
  L4_2 = L4_2.GetSlot
  L6_2 = ESlotType
  L6_2 = L6_2.Pistrol
  L7_2 = ESlotGroup
  L7_2 = L7_2.OutFit
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2
  L4_2 = L4_2.GetEquipItem
  L4_2 = L4_2(L5_2)
  if not L2_2 and not L3_2 and not L4_2 then
    L5_2 = Module
    L5_2 = L5_2.CommonTips
    L6_2 = L5_2
    L5_2 = L5_2.ShowSimpleTip
    L7_2 = Module
    L7_2 = L7_2.ArmedForce
    L7_2 = L7_2.Config
    L7_2 = L7_2.Loc
    L7_2 = L7_2.NeedToEquipAWeaponFirst
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = {}
  L6_2 = Module
  L6_2 = L6_2.ArmedForce
  L6_2 = L6_2.Config
  L6_2 = L6_2.SlotType2Type
  L7_2 = ESlotType
  L7_2 = L7_2.BulletLeft
  L6_2 = L6_2[L7_2]
  if L6_2 then
    L7_2 = Server
    L7_2 = L7_2.AuctionServer
    L8_2 = L7_2
    L7_2 = L7_2.GetSaleIdListFromType
    L9_2 = L6_2.mainType
    L10_2 = L6_2.subType
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L5_2 = L7_2
  end
  L7_2 = table
  L7_2 = L7_2.isempty
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = Server
    L7_2 = L7_2.AuctionServer
    L8_2 = L7_2
    L7_2 = L7_2.DoBatchFetchSaleList
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = Module
  L7_2 = L7_2.ArmedForce
  L7_2 = L7_2.Field
  L8_2 = L7_2
  L7_2 = L7_2.SetWaitToFocusItem
  L9_2 = A0_2._wtBulletOperationBtn
  L7_2(L8_2, L9_2)
  L7_2 = Module
  L7_2 = L7_2.ArmedForce
  L7_2 = L7_2.Config
  L7_2 = L7_2.evtArmedForceQuickOperationTryOpen
  L8_2 = L7_2
  L7_2 = L7_2.Invoke
  L7_2(L8_2)
  L7_2 = Facade
  L7_2 = L7_2.SoundManager
  L8_2 = L7_2
  L7_2 = L7_2.PlayUIAudioEvent
  L9_2 = DFMAudioRes
  L9_2 = L9_2.UIItemQuickOperation
  L7_2(L8_2, L9_2)
  L7_2 = Facade
  L7_2 = L7_2.UIManager
  L8_2 = L7_2
  L7_2 = L7_2.AsyncShowUI
  L9_2 = UIName2ID
  L9_2 = L9_2.AssemblyHDQuickOperationMainView
  L10_2 = nil
  L11_2 = A0_2
  L12_2 = Module
  L12_2 = L12_2.ArmedForce
  L12_2 = L12_2.Config
  L12_2 = L12_2.ESubViewType
  L12_2 = L12_2.Bullet
  L13_2 = L1_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end

L20_1._OnBulletOperationBtnClicked = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2._InitFilter
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2._CreateTab
  L1_2(L2_2)
end

L20_1.GenLiveTabList = L27_1
L27_1 = {}
L28_1 = Module
L28_1 = L28_1.ArmedForce
L28_1 = L28_1.Config
L28_1 = L28_1.EPlanLevel
L28_1 = L28_1.Lv1
L29_1 = SwitchModuleID
L29_1 = L29_1.ModuleArmedLow
L27_1[L28_1] = L29_1
L28_1 = Module
L28_1 = L28_1.ArmedForce
L28_1 = L28_1.Config
L28_1 = L28_1.EPlanLevel
L28_1 = L28_1.Lv2
L29_1 = SwitchModuleID
L29_1 = L29_1.ModuleArmedMiddle
L27_1[L28_1] = L29_1
L28_1 = Module
L28_1 = L28_1.ArmedForce
L28_1 = L28_1.Config
L28_1 = L28_1.EPlanLevel
L28_1 = L28_1.Lv3
L29_1 = SwitchModuleID
L29_1 = L29_1.ModuleArmedHigh
L27_1[L28_1] = L29_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = Server
  L1_2 = L1_2.PresetServer
  L2_2 = L1_2
  L1_2 = L1_2.GetSOLArmedForceLoadLastEquipment
  L1_2 = L1_2(L2_2)
  L2_2 = false
  L3_2 = table
  L3_2 = L3_2.isempty
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L2_2 = true
  end
  L3_2 = A0_2._wtMyPlanTitle
  L4_2 = L3_2
  L3_2 = L3_2.SelfHitTestInvisible
  L3_2(L4_2)
  L3_2 = A0_2._wtMyDFCommonMainTabList
  L4_2 = L3_2
  L3_2 = L3_2.Visible
  L3_2(L4_2)
  L3_2 = {}
  A0_2._myMainTabGroupDataList = L3_2
  if not L2_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2._myMainTabGroupDataList
    L5_2 = {}
    L5_2.outfitID = 0
    L6_2 = Module
    L6_2 = L6_2.ArmedForce
    L6_2 = L6_2.Config
    L6_2 = L6_2.Loc
    L6_2 = L6_2.LastPresetTitle
    L5_2.keyText = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2._myMainTabGroupDataList
  L5_2 = {}
  L5_2.outfitID = 1
  L6_2 = Module
  L6_2 = L6_2.ArmedForce
  L6_2 = L6_2.Config
  L6_2 = L6_2.Loc
  L6_2 = L6_2.CurrentPresetTitle
  L5_2.keyText = L6_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.BP_SetPosition
  L5_2 = A0_2._myMainTabGroupDataList
  L5_2 = #L5_2
  L3_2(L4_2, L5_2)
  L3_2 = {}
  A0_2._customMainTabGroupDataList = L3_2
  L3_2 = Server
  L3_2 = L3_2.PresetServer
  L4_2 = L3_2
  L3_2 = L3_2.GetSOLArmedForceOutfit
  L3_2 = L3_2(L4_2)
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 then
      L9_2 = L8_2.index
      L9_2 = L9_2 + 1
      L10_2 = L8_2.name
      if L10_2 ~= "" then
        L10_2 = L8_2.name
        if L10_2 then
          goto lbl_84
        end
      end
      L10_2 = string
      L10_2 = L10_2.format
      L11_2 = Module
      L11_2 = L11_2.ArmedForce
      L11_2 = L11_2.Config
      L11_2 = L11_2.Loc
      L11_2 = L11_2.DefaultPlanString
      L12_2 = Module
      L12_2 = L12_2.ArmedForce
      L13_2 = L12_2
      L12_2 = L12_2.Index_To_SchemeIndex
      L14_2 = L8_2.index
      L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      ::lbl_84::
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2._customMainTabGroupDataList
      L13_2 = {}
      L14_2 = -L9_2
      L13_2.outfitID = L14_2
      L13_2.keyText = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2._customMainTabGroupDataList
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.outfitID
    L3_3 = A1_3.outfitID
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
end

L20_1._InitFilter = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._wtMyDFCommonMainTabList
  L2_2 = L1_2
  L1_2 = L1_2.FreshMainTabByDataList
  L3_2 = A0_2._myMainTabGroupDataList
  L4_2 = CreateCallBack
  L5_2 = A0_2._OnProcessMyTab
  L6_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = A0_2._wtMyDFCommonMainTabList
  L2_2 = L1_2
  L1_2 = L1_2.SetCallback
  L3_2 = A0_2._OnCheckedBoxStateChangedNativeByMy
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._wtCustomDFCommonMainTabList
  L2_2 = L1_2
  L1_2 = L1_2.FreshMainTabByDataList
  L3_2 = A0_2._customMainTabGroupDataList
  L4_2 = CreateCallBack
  L5_2 = A0_2._OnProcessCustomTab
  L6_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = A0_2._wtCustomDFCommonMainTabList
  L2_2 = L1_2
  L1_2 = L1_2.SetCallback
  L3_2 = A0_2._OnCheckedBoxStateChangedNativeByCustom
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._wtMyPlanTitle
  L2_2 = L1_2
  L1_2 = L1_2.IsVisible
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._wtMyDFCommonMainTabList
    L2_2 = L1_2
    L1_2 = L1_2.IsVisible
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2._wtMyDFCommonMainTabList
      L2_2 = L1_2
      L1_2 = L1_2.SetTabIndex
      L3_2 = 0
      L1_2(L2_2, L3_2)
      L1_2 = A0_2._wtCustomDFCommonMainTabList
      L2_2 = L1_2
      L1_2 = L1_2.SetTabIndex
      L3_2 = -1
      L4_2 = false
      L1_2(L2_2, L3_2, L4_2)
  end
  else
    L1_2 = A0_2._wtMyDFCommonMainTabList
    L2_2 = L1_2
    L1_2 = L1_2.SetTabIndex
    L3_2 = -1
    L4_2 = false
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2._wtCustomDFCommonMainTabList
    L2_2 = L1_2
    L1_2 = L1_2.SetTabIndex
    L3_2 = 0
    L1_2(L2_2, L3_2)
  end
end

L20_1._CreateTab = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1
  L4_2 = "AssemblyHDPresetMainPanel:_OnProcessMyTab"
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._wtMyDFCommonMainTabList
  L4_2 = L3_2
  L3_2 = L3_2.GetCurSelectedIndex
  L3_2 = L3_2(L4_2)
  if A1_2 == L3_2 and A2_2 then
    L3_2 = _UPVALUE1_.SetUserFocusToWidget
    L4_2 = A2_2
    L5_2 = true
    L3_2(L4_2, L5_2)
  end
end

L20_1._OnProcessMyTab = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1
  L4_2 = "AssemblyHDPresetMainPanel:_OnProcessCustomTab"
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._wtCustomDFCommonMainTabList
  L4_2 = L3_2
  L3_2 = L3_2.GetCurSelectedIndex
  L3_2 = L3_2(L4_2)
  if A1_2 == L3_2 and A2_2 then
    L3_2 = _UPVALUE1_.SetUserFocusToWidget
    L4_2 = A2_2
    L5_2 = true
    L3_2(L4_2, L5_2)
  end
end

L20_1._OnProcessCustomTab = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._wtMyDFCommonMainTabList
  L3_2 = L2_2
  L2_2 = L2_2.SetTabIndex
  L4_2 = -1
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._customMainTabGroupDataList
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.outfitID
    L5_2 = A0_2
    L4_2 = A0_2._OnCheckedBoxStateChangedNative
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L20_1._OnCheckedBoxStateChangedNativeByCustom = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._wtCustomDFCommonMainTabList
  L3_2 = L2_2
  L2_2 = L2_2.SetTabIndex
  L4_2 = -1
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._myMainTabGroupDataList
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.outfitID
    L5_2 = A0_2
    L4_2 = A0_2._OnCheckedBoxStateChangedNative
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L20_1._OnCheckedBoxStateChangedNativeByMy = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._curOutfitID
  if not L2_2 then
    A0_2._curOutfitID = A1_2
    L2_2 = Module
    L2_2 = L2_2.ArmedForce
    L2_2 = L2_2.Field
    L3_2 = L2_2
    L2_2 = L2_2.SetCurOperationOutfitID
    L4_2 = A0_2._curOutfitID
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.GenCurOperationOutfit
    L2_2(L3_2)
  else
    A0_2._curOutfitID = A1_2
    L2_2 = Module
    L2_2 = L2_2.ArmedForce
    L2_2 = L2_2.Field
    L3_2 = L2_2
    L2_2 = L2_2.SetCurOperationOutfitID
    L4_2 = A0_2._curOutfitID
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.GenCurOperationOutfit
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.UsedCurOperationOutfit
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.RefreshView
    L2_2(L3_2)
  end
  L2_2 = _UPVALUE1_.SendAnalysisData
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.EAnalysisType
  L3_2 = L3_2.View
  L4_2 = {}
  L5_2 = A0_2._curOutfitID
  if 0 < L5_2 then
    L5_2 = A0_2._curOutfitID
    if L5_2 then
      goto lbl_41
    end
  end
  L5_2 = 0
  ::lbl_41::
  L4_2.OutfitID = L5_2
  L2_2(L3_2, L4_2)
end

L20_1._OnCheckedBoxStateChangedNative = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = Server
  L2_2 = L2_2.PresetServer
  L3_2 = L2_2
  L2_2 = L2_2.GetSOLArmedForceOutfit
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = Module
    L3_2 = L3_2.ArmedForce
    L4_2 = L3_2
    L3_2 = L3_2.Index_To_SchemeIndex
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = Module
    L4_2 = L4_2.ArmedForce
    L5_2 = L4_2
    L4_2 = L4_2.Index_To_OutfitID
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = table
    L5_2 = L5_2.find
    L6_2 = A0_2._customMainTabGroupDataList
    
    function L7_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.outfitID
      L3_3 = _UPVALUE0_
      L2_3 = L2_3 == L3_3
      return L2_3
    end
    
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L2_2.name
      if L6_2 ~= "" then
        L6_2 = L2_2.name
        if L6_2 then
          goto lbl_36
        end
      end
      L6_2 = Module
      L6_2 = L6_2.ArmedForce
      L6_2 = L6_2.Config
      L6_2 = L6_2.Loc
      L6_2 = L6_2.EmptyPlanString
      ::lbl_36::
      L5_2.keyText = L6_2
      if L4_2 <= 0 then
        L7_2 = L3_2 - 1
        L8_2 = A0_2._wtCustomDFCommonMainTabList
        L9_2 = L8_2
        L8_2 = L8_2.GetTabGroupMainBox
        L8_2 = L8_2(L9_2)
        L9_2 = L8_2
        L8_2 = L8_2.GetItemWidgetByIndex
        L10_2 = L7_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L10_2 = L8_2
          L9_2 = L8_2.SetMainTitle
          L11_2 = L6_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
end

L20_1.RefreshCustomTabName = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._wtCustomDFCommonMainTabList
  L2_2 = L2_2._wtNavGroup
  if L2_2 then
    L2_2 = A0_2._wtCustomDFCommonMainTabList
    L2_2 = L2_2._wtNavGroup
    L3_2 = L2_2
    L2_2 = L2_2.SetFocusRecoveryEnabled
    L4_2 = false
    L2_2(L3_2, L4_2)
  end
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L3_2 = L2_2
  L2_2 = L2_2.Index_To_OutfitID
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._curOutfitID = L2_2
  L2_2 = _UPVALUE1_.SendAnalysisData
  L3_2 = Module
  L3_2 = L3_2.ArmedForce
  L3_2 = L3_2.Config
  L3_2 = L3_2.EAnalysisType
  L3_2 = L3_2.View
  L4_2 = {}
  L5_2 = A0_2._curOutfitID
  if 0 < L5_2 then
    L5_2 = A0_2._curOutfitID
    if L5_2 then
      goto lbl_30
    end
  end
  L5_2 = 0
  ::lbl_30::
  L4_2.OutfitID = L5_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.RefreshCustomTabName
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L3_2 = L2_2
  L2_2 = L2_2.Index_To_SchemeIndex
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 - 1
  L4_2 = _UPVALUE2_.IsGamepad
  L4_2 = L4_2()
  if L4_2 then
    L4_2 = Timer
    L4_2 = L4_2.DelayCall
    L5_2 = 0.02
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2._wtCustomDFCommonMainTabList
      L1_3 = L0_3
      L0_3 = L0_3.GetTabGroupMainBox
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L0_3 = L0_3.GetItemWidgetByIndex
      L2_3 = _UPVALUE1_
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = isvalid
      L2_3 = L0_3
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L1_3 = _UPVALUE3_.SetUserFocusToWidget
        L2_3 = L0_3
        L3_3 = true
        L1_3(L2_3, L3_3)
      end
    end
    
    L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2._wtCustomDFCommonMainTabList
    L5_2 = L4_2
    L4_2 = L4_2.SetTabIndex
    L6_2 = L3_2
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2._wtCustomDFCommonMainTabList
  L4_2 = L4_2._wtNavGroup
  if L4_2 then
    L4_2 = A0_2._wtCustomDFCommonMainTabList
    L4_2 = L4_2._wtNavGroup
    L5_2 = L4_2
    L4_2 = L4_2.SetFocusRecoveryEnabled
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
end

L20_1.RefreshCustomOutfit = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = _UPVALUE0_.OnLocalMoveResult
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2._RefreshCapacity
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2._OnRefreshBtnState
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.GetSourceSlot
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.GetTargetSlot
  L3_2 = L3_2(L4_2)
  if L2_2 and L3_2 then
    L5_2 = L2_2
    L4_2 = L2_2.IsContainerSlot
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.IsContainerSlot
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2._CheckContainerItemsExpired
        L4_2(L5_2)
      end
    end
  end
end

L20_1._OnLocalMoveResult = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2._OnRefreshBtnState
  L1_2(L2_2)
end

L20_1._OnCSAuctionGetSaleListBatchRes = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Server
  L2_2 = L2_2.InventoryServer
  L3_2 = L2_2
  L2_2 = L2_2.GetSlot
  L4_2 = A1_2
  L5_2 = ESlotGroup
  L5_2 = L5_2.OutFit
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.IsContainerSlot
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.IsVisible
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.SetContainerItems
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

L20_1._OnPresetFitSampleItem = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.IsVisible
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RefreshContainerItems
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2._OnRefreshBtnState
    L1_2(L2_2)
  end
end

L20_1._OnPresetFitSampleItemFinished = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = _UPVALUE0_.CheckPresetDataSoldOutAbnormal
  L1_2 = L1_2()
  if L1_2 then
    A0_2._showDisassembleTips = false
    L2_2 = A0_2._wtAssemblyMapNeed
    L3_2 = L2_2
    L2_2 = L2_2.SetType
    L4_2 = 4
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtAssemblyMapNeed
    L3_2 = L2_2
    L2_2 = L2_2.SetMainTitle
    L4_2 = _UPVALUE1_.Loc
    L4_2 = L4_2.SomethingSoldout
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtAssemblyMapNeed
    L3_2 = L2_2
    L2_2 = L2_2.SelfHitTestInvisible
    L2_2(L3_2)
    L2_2 = A0_2._wtAssemblyMapNeed
    L3_2 = L2_2
    L2_2 = L2_2.PlayAnimation
    L4_2 = A0_2._wtAssemblyMapNeed
    L4_2 = L4_2.Anim_AssemblyMapNeed_Icon_loop
    L5_2 = 0
    L6_2 = 0
    L7_2 = EUMGSequencePlayMode
    L7_2 = L7_2.Forward
    L8_2 = 1
    L9_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L2_2 = Module
    L2_2 = L2_2.SystemSetting
    L3_2 = L2_2
    L2_2 = L2_2.GetDisassembleGun
    L2_2 = L2_2(L3_2)
    if L2_2 == nil then
      L3_2 = _UPVALUE3_
      L4_2 = "AssemblyHDPresetMainPanel:_CheckSoldOutAbnormal bCanDisassemble is nil, fallback to true!"
      L3_2(L4_2)
      L2_2 = true
    end
    if not L2_2 then
      A0_2._showDisassembleTips = true
      L3_2 = A0_2._wtAssemblyMapNeed
      L4_2 = L3_2
      L3_2 = L3_2.SetType
      L5_2 = 3
      L3_2(L4_2, L5_2)
      L3_2 = A0_2._wtAssemblyMapNeed
      L4_2 = L3_2
      L3_2 = L3_2.SetMainTitle
      L5_2 = _UPVALUE1_.Loc
      L5_2 = L5_2.NoDisassemble
      L3_2(L4_2, L5_2)
      L3_2 = A0_2._wtAssemblyMapNeed
      L4_2 = L3_2
      L3_2 = L3_2.SelfHitTestInvisible
      L3_2(L4_2)
      L3_2 = A0_2._wtAssemblyMapNeed
      L4_2 = L3_2
      L3_2 = L3_2.PlayAnimation
      L5_2 = A0_2._wtAssemblyMapNeed
      L5_2 = L5_2.Anim_AssemblyMapNeed_Icon_loop
      L6_2 = 0
      L7_2 = 0
      L8_2 = EUMGSequencePlayMode
      L8_2 = L8_2.Forward
      L9_2 = 1
      L10_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    else
      A0_2._showDisassembleTips = false
      L3_2 = A0_2._wtAssemblyMapNeed
      L4_2 = L3_2
      L3_2 = L3_2.Collapsed
      L3_2(L4_2)
      L3_2 = A0_2._wtAssemblyMapNeed
      L4_2 = L3_2
      L3_2 = L3_2.StopAnimation
      L5_2 = A0_2._wtAssemblyMapNeed
      L5_2 = L5_2.Anim_AssemblyMapNeed_Icon_loop
      L3_2(L4_2, L5_2)
    end
  end
end

L20_1._CheckSoldOutAbnormal = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Timer
  L1_2 = L1_2.DelayCall
  L2_2 = 0.2
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.SetInteractive
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.CloseMainPanel
    L0_3(L1_3)
  end
  
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
end

L20_1._OnApplyOutfitFinished = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Timer
  L1_2 = L1_2.DelayCall
  L2_2 = 0.2
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.SetInteractive
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.CloseMainPanel
    L0_3(L1_3)
  end
  
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
end

L20_1._evtApplyOutfitError = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Facade
  L1_2 = L1_2.UIManager
  L2_2 = L1_2
  L1_2 = L1_2.GetCurrentStackUI
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._bNotInteractive
  if not L2_2 and L1_2 then
    L2_2 = L1_2.UINavID
    L3_2 = UIName2ID
    L3_2 = L3_2.AssemblyHDPresetMainPanel
    if L2_2 == L3_2 then
      L2_2 = Facade
      L2_2 = L2_2.UIManager
      L3_2 = L2_2
      L2_2 = L2_2.CloseUI
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
    end
  end
end

L20_1.CloseMainPanel = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.RefreshView
  L1_2(L2_2)
end

L20_1._OnFluctuationPopWindowClosed = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._curOutfitID
  if not L1_2 then
    return
  end
  L1_2 = A0_2._curOutfitID
  if 1 < L1_2 then
    L1_2 = A0_2._curOutfitID
    L1_2 = _UPVALUE0_[L1_2]
    L2_2 = Module
    L2_2 = L2_2.ModuleUnlock
    L3_2 = L2_2
    L2_2 = L2_2.GetModuleUnlockInfoById
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = L2_2.bIsUnlocked
      if not L3_2 then
        L3_2 = Module
        L3_2 = L3_2.CommonTips
        L4_2 = L3_2
        L3_2 = L3_2.ShowSimpleTip
        L5_2 = L2_2.unlocktips
        L3_2(L4_2, L5_2)
      end
    end
    L3_2 = Module
    L3_2 = L3_2.ModuleUnlock
    L4_2 = L3_2
    L3_2 = L3_2.SetButtonModuleUnlock
    L5_2 = A0_2._wtConfirmBtn
    L6_2 = {}
    L6_2.moduleID = L1_2
    L7_2 = A0_2.OnBtnProcessClicked
    L6_2.fOnClickCallback = L7_2
    L6_2.caller = A0_2
    L6_2.bGrey = true
    L6_2.bIntercept = true
    L6_2.bShowUnlockTips = true
    L3_2(L4_2, L5_2, L6_2)
  else
    L1_2 = A0_2._wtConfirmBtn
    L2_2 = L1_2
    L1_2 = L1_2.SetIsEnabledStyle
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._wtConfirmBtn
    L2_2 = L1_2
    L1_2 = L1_2.RemoveEvent
    L3_2 = "OnClicked"
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._wtConfirmBtn
    L2_2 = L1_2
    L1_2 = L1_2.Event
    L3_2 = "OnClicked"
    L4_2 = A0_2.OnBtnProcessClicked
    L5_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = A0_2._wtConfirmBtn
    L2_2 = L1_2
    L1_2 = L1_2.Event
    L3_2 = "OnDeClicked"
    L4_2 = A0_2.OnBtnProcessClicked
    L5_2 = A0_2
    L1_2(L2_2, L3_2, L4_2, L5_2)
  end
end

L20_1.RefreshView = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = _UPVALUE0_.SendAnalysisData
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Config
  L2_2 = L2_2.EAnalysisType
  L2_2 = L2_2.View
  L3_2 = {}
  L4_2 = A0_2._curOutfitID
  if 0 < L4_2 then
    L4_2 = A0_2._curOutfitID
    if L4_2 then
      goto lbl_15
    end
  end
  L4_2 = 0
  ::lbl_15::
  L3_2.OutfitID = L4_2
  L1_2(L2_2, L3_2)
  L1_2 = _UPVALUE0_.GenCurOperationOutfit
  L2_2 = A0_2._curOutfitID
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2._CheckAndFetchOutfitData
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Field
  L3_2 = L2_2
  L2_2 = L2_2.SetCurOperationOutfit
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L20_1.GenCurOperationOutfit = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetCurOperationOutfit
  L1_2 = L1_2(L2_2)
  L2_2 = Timer
  L2_2 = L2_2.DelayCall
  L3_2 = 0
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = _UPVALUE0_.UsedCurOperationOutfit
    L1_3 = _UPVALUE1_
    L2_3 = true
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3._CheckContainerItemsExpired
    L0_3(L1_3)
  end
  
  L5_2 = A0_2
  L2_2(L3_2, L4_2, L5_2)
end

L20_1.UsedCurOperationOutfit = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2._bApplyAll = true
  L1_2 = _UPVALUE0_.GetNeedBuyItemsCost
  L1_2 = L1_2()
  A0_2._curPriceValue = L1_2
  L1_2 = _UPVALUE1_.Loc
  L1_2 = L1_2.UsePlanBtnText
  L2_2 = A0_2._curPriceValue
  if 0 < L2_2 then
    L2_2 = _UPVALUE2_.CheckRunSolChallengeMode
    L2_2 = L2_2()
    if L2_2 then
      L2_2 = ECurrencyClientType
      L2_2 = L2_2.SOLChallengeCoin
      if L2_2 then
        goto lbl_20
      end
    end
    L2_2 = ECurrencyClientType
    L2_2 = L2_2.OnlyUnBind
    ::lbl_20::
    L3_2 = Server
    L3_2 = L3_2.InventoryServer
    L4_2 = L3_2
    L3_2 = L3_2.GetPlayerCurrencyNum
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = _UPVALUE4_.GetCurrencyNumFormatStr
    L5_2 = A0_2._curPriceValue
    L6_2 = _UPVALUE4_.EKMThousandsType
    L6_2 = L6_2.None
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = ECurrencyClientType2RichIconTxtV2
    L5_2 = L5_2[L2_2]
    L6_2 = A0_2._curPriceValue
    if L3_2 < L6_2 then
      A0_2._bApplyAll = false
      L6_2 = string
      L6_2 = L6_2.format
      L7_2 = _UPVALUE1_.Loc
      L7_2 = L7_2.BuyLimitedPriceBtnText
      L8_2 = L5_2
      L9_2 = L4_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L1_2 = L6_2
    else
      L6_2 = {}
      L6_2.currencyIconTxt = L5_2
      L6_2.buyPriceStr = L4_2
      L7_2 = StringUtil
      L7_2 = L7_2.Key2StrFormat
      L8_2 = _UPVALUE1_.Loc
      L8_2 = L8_2.BuyPriceBtnText
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      L1_2 = L7_2
    end
  end
  L2_2 = A0_2._wtConfirmBtn
  L3_2 = L2_2
  L2_2 = L2_2.SetMainTitle
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = IsHD
  L2_2 = L2_2()
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2._InitShortcuts
    L2_2(L3_2)
  end
  L2_2 = A0_2._curOutfitID
  if 1 < L2_2 then
    L2_2 = A0_2._wtSavedPlanBtn
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
  else
    L2_2 = A0_2._wtSavedPlanBtn
    L3_2 = L2_2
    L2_2 = L2_2.Visible
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.CheckIsEmptyPlan
    L2_2 = L2_2(L3_2)
    A0_2._bEmptyPlan = L2_2
    L2_2 = A0_2._wtSavedPlanBtn
    L3_2 = L2_2
    L2_2 = L2_2.SetIsEnabledStyle
    L4_2 = A0_2._bEmptyPlan
    L5_2 = A0_2
    L4_2 = A0_2._CheckExpired
    L4_2 = L4_2(L5_2)
    L4_2 = not L4_2 and L4_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._curOutfitID
  if 1 < L2_2 then
    L2_2 = A0_2._wtMedicineOperationBtn
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtBulletOperationBtn
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
  else
    L2_2 = A0_2._wtMedicineOperationBtn
    L3_2 = L2_2
    L2_2 = L2_2.Visible
    L2_2(L3_2)
    L2_2 = A0_2._wtBulletOperationBtn
    L3_2 = L2_2
    L2_2 = L2_2.Visible
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2._CheckSoldOutAbnormal
  L2_2(L3_2)
end

L20_1._OnRefreshBtnState = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._curOutfitID
  if L1_2 == 1 then
    L1_2 = false
    return L1_2
  end
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L2_2 = L1_2
  L1_2 = L1_2.OutfitID_To_Index
  L3_2 = A0_2._curOutfitID
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Server
  L2_2 = L2_2.PresetServer
  L3_2 = L2_2
  L2_2 = L2_2.GetSOLArmedForceOutfit
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = string
    L3_2 = L3_2.isempty
    L4_2 = L2_2.name
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = false
      return L3_2
  end
  else
    L3_2 = 0
    L4_2 = Module
    L4_2 = L4_2.ArmedForce
    L4_2 = L4_2.Field
    L5_2 = L4_2
    L4_2 = L4_2.GetCurOperationOutfit
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = ipairs
      L6_2 = L4_2.items
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.position
        L11_2 = ESlotType
        L11_2 = L11_2.SafeBox
        if L10_2 ~= L11_2 then
          L10_2 = table
          L10_2 = L10_2.nums
          L11_2 = L9_2.load_props
          L10_2 = L10_2(L11_2)
          L3_2 = L3_2 + L10_2
        end
      end
      L5_2 = L3_2 <= 0
      return L5_2
    else
      L5_2 = true
      return L5_2
    end
  end
end

L20_1.CheckIsEmptyPlan = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2._bNotInteractive = A1_2
  L2_2 = A0_2._bNotInteractive
  if L2_2 then
    L2_2 = A0_2._wtNotInteractive
    L3_2 = L2_2
    L2_2 = L2_2.Visible
    L2_2(L3_2)
    L2_2 = A0_2._wtConfirmBtn
    L3_2 = L2_2
    L2_2 = L2_2.SetIsEnabledStyle
    L4_2 = false
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._wtNotInteractive
    L3_2 = L2_2
    L2_2 = L2_2.Collapsed
    L2_2(L3_2)
    L2_2 = A0_2._wtConfirmBtn
    L3_2 = L2_2
    L2_2 = L2_2.SetIsEnabledStyle
    L4_2 = true
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtConfirmBtn
    L3_2 = L2_2
    L2_2 = L2_2.RemoveEvent
    L4_2 = "OnDeClicked"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._wtConfirmBtn
    L3_2 = L2_2
    L2_2 = L2_2.Event
    L4_2 = "OnDeClicked"
    L5_2 = A0_2.OnBtnProcessClicked
    L6_2 = A0_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L20_1.SetInteractive = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  
  function L1_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3._GetSlotView
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L3_3 = L1_3
      L2_3 = L1_3.GetAllItemViews
      L2_3 = L2_3(L3_3)
      L3_3 = pairs
      L4_3 = L2_3
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L8_3 = L7_3.OnHide
        if L8_3 then
          L9_3 = L7_3
          L8_3 = L7_3.OnHide
          L8_3(L9_3)
        end
      end
    end
  end
  
  L2_2 = L1_2
  L3_2 = ESlotType
  L3_2 = L3_2.ChestHangingContainer
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = ESlotType
  L3_2 = L3_2.Pocket
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = ESlotType
  L3_2 = L3_2.BagContainer
  L2_2(L3_2)
  L2_2 = L1_2
  L3_2 = ESlotType
  L3_2 = L3_2.SafeBoxContainer
  L2_2(L3_2)
end

L20_1._SetAllSlotViewOnHide = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = nil
  L3_2 = ESlotType
  L3_2 = L3_2.BagContainer
  if A1_2 == L3_2 then
    L2_2 = A0_2._wtBagSlotView
  else
    L3_2 = ESlotType
    L3_2 = L3_2.ChestHangingContainer
    if A1_2 == L3_2 then
      L2_2 = A0_2._wtChestHangingSlotView
    else
      L3_2 = ESlotType
      L3_2 = L3_2.Pocket
      if A1_2 == L3_2 then
        L2_2 = A0_2._wtPocketSlotView
      else
        L3_2 = ESlotType
        L3_2 = L3_2.SafeBoxContainer
        if A1_2 == L3_2 then
          L2_2 = A0_2._wtSafeBoxSlotView
        end
      end
    end
  end
  return L2_2
end

L20_1._GetSlotView = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._curOutfitID
  L3_2 = A0_2._bFetchOutfitDataCD
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L3_2 = A0_2._bFetchOutfitDataCD
    L3_2[L2_2] = true
    L3_2 = A0_2._fetchOutfitDataTimerHandles
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L3_2 = Timer
      L3_2 = L3_2.CancelDelay
      L4_2 = A0_2._fetchOutfitDataTimerHandles
      L4_2 = L4_2[L2_2]
      L3_2(L4_2)
    end
    L3_2 = _UPVALUE1_.DoBatchFetchOutfitData
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A0_2._fetchOutfitDataTimerHandles
    L4_2 = Timer
    L4_2 = L4_2.DelayCall
    L5_2 = 3
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2._bFetchOutfitDataCD
      L1_3 = _UPVALUE1_
      L0_3[L1_3] = nil
      L0_3 = A0_2._fetchOutfitDataTimerHandles
      L1_3 = _UPVALUE1_
      L0_3[L1_3] = nil
    end
    
    L7_2 = A0_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2[L2_2] = L4_2
  else
    L3_2 = _UPVALUE2_
    L4_2 = "AssemblyHDPresetMainPanel:_CheckAndFetchOutfitData is CDing"
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L20_1._CheckAndFetchOutfitData = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2._fetchOutfitDataTimerHandles
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = Timer
    L6_2 = L6_2.CancelDelay
    L7_2 = L5_2
    L6_2(L7_2)
  end
  L1_2 = {}
  A0_2._fetchOutfitDataTimerHandles = L1_2
  L1_2 = {}
  A0_2._bFetchOutfitDataCD = L1_2
end

L20_1.ResetFetchOutfitDataTimers = L28_1

function L28_1(A0_2)
  local L1_2
  L1_2 = A0_2._bExistExpiredEquipment
  if not L1_2 then
    L1_2 = A0_2._bExistExpiredProp
  end
  return L1_2
end

L20_1._CheckExpired = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._expiredSlots
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = false
  end
  L4_2 = A0_2._expiredSlots
  L4_2[A1_2] = A2_2
  if L3_2 ~= A2_2 then
    L5_2 = A0_2
    L4_2 = A0_2._RefreshByItemExpired
    L4_2(L5_2)
  end
end

L20_1._HandleOnEquipItemExpiredChanged = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2._bExistExpiredEquipment = false
  L1_2 = pairs
  L2_2 = A0_2._expiredSlots
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L5_2 then
      A0_2._bExistExpiredEquipment = true
      break
    end
  end
  L1_2 = A0_2._wtSavedPlanBtn
  L2_2 = L1_2
  L1_2 = L1_2.SetIsEnabledStyle
  L3_2 = A0_2._bEmptyPlan
  L4_2 = A0_2
  L3_2 = A0_2._CheckExpired
  L3_2 = L3_2(L4_2)
  L3_2 = not L3_2 and L3_2
  L1_2(L2_2, L3_2)
end

L20_1._RefreshByItemExpired = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = ESlotType
  L2_2 = L2_2.ChestHangingContainer
  L3_2 = ESlotType
  L3_2 = L3_2.Pocket
  L4_2 = ESlotType
  L4_2 = L4_2.BagContainer
  L5_2 = ESlotType
  L5_2 = L5_2.SafeBoxContainer
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L2_2 = ESlotGroup
  L2_2 = L2_2.OutFit
  L3_2 = false
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Server
    L9_2 = L9_2.InventoryServer
    L10_2 = L9_2
    L9_2 = L9_2.GetSlot
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.GetItems
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = table
        L11_2 = L11_2.isempty
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        if not L11_2 then
          L11_2 = ipairs
          L12_2 = L10_2
          L11_2, L12_2, L13_2 = L11_2(L12_2)
          for L14_2, L15_2 in L11_2, L12_2, L13_2 do
            L16_2 = _UPVALUE1_.CheckExpired
            L17_2 = L15_2
            L16_2 = L16_2(L17_2)
            if L16_2 then
              L3_2 = true
              break
            end
          end
        end
      end
    end
    if L3_2 then
      break
    end
  end
  A0_2._bExistExpiredProp = L3_2
  L5_2 = A0_2
  L4_2 = A0_2._RefreshByItemExpired
  L4_2(L5_2)
end

L20_1._CheckContainerItemsExpired = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.OnShowDescTips
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.OnHideDescTips
    L2_2(L3_2)
  end
end

L20_1._OnCheckStateChanged = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.hoverHandle
  if L1_2 then
    L1_2 = Module
    L1_2 = L1_2.CommonTips
    L2_2 = L1_2
    L1_2 = L1_2.RemoveAssembledTips
    L3_2 = A0_2.hoverHandle
    L1_2(L2_2, L3_2)
    A0_2.hoverHandle = nil
  end
  L1_2 = Module
  L1_2 = L1_2.CommonTips
  L2_2 = L1_2
  L1_2 = L1_2.ShowAssembledTips
  L3_2 = {}
  L4_2 = {}
  L5_2 = UIName2ID
  L5_2 = L5_2.Assembled_CommonMessageTips_V2
  L4_2.id = L5_2
  L5_2 = {}
  L6_2 = _UPVALUE1_.Loc
  L6_2 = L6_2.NoDisassembleTip
  if not L6_2 then
    L6_2 = ""
  end
  L5_2.textContent = L6_2
  L5_2.styleRowId = "C002"
  L4_2.data = L5_2
  L3_2[1] = L4_2
  L4_2 = A0_2._wtDFTipsAnchor
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.hoverHandle = L1_2
end

L20_1.OnShowDescTips = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.hoverHandle
  if L1_2 then
    L1_2 = A0_2._wtCheckInstruction
    L2_2 = L1_2
    L1_2 = L1_2.SetIsChecked
    L3_2 = false
    L4_2 = false
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = Module
    L1_2 = L1_2.CommonTips
    L2_2 = L1_2
    L1_2 = L1_2.RemoveAssembledTips
    L3_2 = A0_2.hoverHandle
    L4_2 = A0_2._wtDFTipsAnchor
    L1_2(L2_2, L3_2, L4_2)
    A0_2.hoverHandle = nil
  end
end

L20_1.OnHideDescTips = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = _UPVALUE0_
  L3_2 = "AssemblyHDPresetMainPanel:_OnCheckHovered"
  L2_2(L3_2)
  L2_2 = A0_2.hoverHandle
  if L2_2 then
    L2_2 = Module
    L2_2 = L2_2.CommonTips
    L3_2 = L2_2
    L2_2 = L2_2.RemoveAssembledTips
    L4_2 = A0_2.hoverHandle
    L2_2(L3_2, L4_2)
    A0_2.hoverHandle = nil
  end
  L2_2 = Module
  L2_2 = L2_2.CommonTips
  L3_2 = L2_2
  L2_2 = L2_2.ShowAssembledTips
  L4_2 = {}
  L5_2 = {}
  L6_2 = UIName2ID
  L6_2 = L6_2.Assembled_CommonMessageTips_V2
  L5_2.id = L6_2
  L6_2 = {}
  L7_2 = _UPVALUE2_.Loc
  L7_2 = L7_2.NoDisassembleTip
  if not L7_2 then
    L7_2 = ""
  end
  L6_2.textContent = L7_2
  L6_2.styleRowId = "C002"
  L5_2.data = L6_2
  L4_2[1] = L5_2
  L5_2 = A0_2._wtDFTipsAnchor
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.hoverHandle = L2_2
end

L20_1._OnCheckHovered = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = _UPVALUE0_
  L3_2 = "AssemblyHDPresetMainPanel:_OnCheckUnhovered"
  L2_2(L3_2)
  L2_2 = A0_2.hoverHandle
  if L2_2 then
    L2_2 = Module
    L2_2 = L2_2.CommonTips
    L3_2 = L2_2
    L2_2 = L2_2.RemoveAssembledTips
    L4_2 = A0_2.hoverHandle
    L5_2 = A0_2._wtDFTipsAnchor
    L2_2(L3_2, L4_2, L5_2)
    A0_2.hoverHandle = nil
  end
end

L20_1._OnCheckUnhovered = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = _UPVALUE1_.RegisterNavigationGroup
  L2_2 = A0_2._wtMainRoot
  L3_2 = A0_2
  L4_2 = "Hittest"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._NavGroup = L1_2
  L1_2 = A0_2._wtMyDFCommonMainTabList
  L1_2 = L1_2._wtNavGroup
  A0_2._NavGroup_MyProgram = L1_2
  L1_2 = A0_2._NavGroup_MyProgram
  if L1_2 then
    L1_2 = A0_2._NavGroup_MyProgram
    L2_2 = L1_2
    L1_2 = L1_2.SetWidgetFocusedAction
    L3_2 = _UPVALUE2_.OnlyDPadClick
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE1_.BindCustomBoundaryNavRule
    L2_2 = A0_2._NavGroup_MyProgram
    L3_2 = A0_2._CustomBoundaryRule_MyProgram
    L4_2 = A0_2
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2._NavGroup_MyProgram
    L2_2 = L1_2
    L1_2 = L1_2.GetOwnerNavStrategy
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.SetDifferentParentTransStrategy
      L4_2 = _UPVALUE3_.LastFocusedOrHittestOrDistance
      L2_2(L3_2, L4_2)
    end
  end
  L1_2 = A0_2._wtCustomDFCommonMainTabList
  L1_2 = L1_2._wtNavGroup
  A0_2._NavGroup_CustomProgram = L1_2
  L1_2 = A0_2._NavGroup_CustomProgram
  if L1_2 then
    L1_2 = A0_2._NavGroup_CustomProgram
    L2_2 = L1_2
    L1_2 = L1_2.SetWidgetFocusedAction
    L3_2 = _UPVALUE2_.OnlyDPadClick
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE1_.BindCustomBoundaryNavRule
    L2_2 = A0_2._NavGroup_CustomProgram
    L3_2 = A0_2._CustomBoundaryRule_Custom
    L4_2 = A0_2
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2._NavGroup_CustomProgram
    L2_2 = L1_2
    L1_2 = L1_2.GetOwnerNavStrategy
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.SetDifferentParentTransStrategy
      L4_2 = _UPVALUE3_.LastFocusedOrHittestOrDistance
      L2_2(L3_2, L4_2)
    end
  end
  L1_2 = _UPVALUE1_.RegisterNavigationGroup
  L2_2 = A0_2._wtCustomNavCanvas
  L3_2 = A0_2
  L4_2 = "Hittest"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._NavGroup_Equipments = L1_2
  L1_2 = A0_2._NavGroup_Equipments
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2._wtSlotViews
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = A0_2._NavGroup_Equipments
      L7_2 = L6_2
      L6_2 = L6_2.AddNavWidgetToArray
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
    L1_2 = A0_2._NavGroup_Equipments
    L2_2 = L1_2
    L1_2 = L1_2.SetAutoUseRootGeometrySize
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._NavGroup_Equipments
    L2_2 = L1_2
    L1_2 = L1_2.GetOwnerNavStrategy
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.SetDifferentParentTransStrategy
      L4_2 = _UPVALUE3_.LastFocusedOrHittestOrDistance
      L2_2(L3_2, L4_2)
    end
  end
  L1_2 = _UPVALUE1_.RegisterNavigationGroup
  L2_2 = A0_2._wtMainScrollBox
  L3_2 = A0_2
  L4_2 = "Hittest"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._NavGroup_BackPack = L1_2
  L1_2 = A0_2._NavGroup_BackPack
  L1_2 = L1_2.OnNavGroupFocusReceivedEvent
  L2_2 = L1_2
  L1_2 = L1_2.Add
  L3_2 = A0_2._OnEquipWareHouseFocusReceived
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._NavGroup_BackPack
  if L1_2 then
    L1_2 = A0_2._NavGroup_BackPack
    L2_2 = L1_2
    L1_2 = L1_2.AddNavWidgetToArray
    L3_2 = A0_2._wtMainScrollBox
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._NavGroup_BackPack
    L2_2 = L1_2
    L1_2 = L1_2.SetScrollRecipient
    L3_2 = A0_2._wtMainScrollBox
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._NavGroup_BackPack
    L2_2 = L1_2
    L1_2 = L1_2.SetNavSelectorWidgetVisibility
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._NavGroup_BackPack
    L2_2 = L1_2
    L1_2 = L1_2.GetOwnerNavStrategy
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.SetHitPadding
      L4_2 = 4.0
      L2_2(L3_2, L4_2)
      L3_2 = L1_2
      L2_2 = L1_2.SetDifferentParentTransStrategy
      L4_2 = _UPVALUE3_.LastFocusedOrHittestOrDistance
      L2_2(L3_2, L4_2)
    end
  end
  L1_2 = _UPVALUE1_.RegisterNavigationGroup
  L2_2 = A0_2._wtSafeBoxContainerView
  L3_2 = A0_2
  L4_2 = "Hittest"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._NavGroup_SafeBox = L1_2
  L1_2 = A0_2._NavGroup_SafeBox
  L1_2 = L1_2.OnNavGroupFocusReceivedEvent
  L2_2 = L1_2
  L1_2 = L1_2.Add
  L3_2 = A0_2._OnEquipWareHouseFocusReceived
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._NavGroup_SafeBox
  if L1_2 then
    L1_2 = A0_2._NavGroup_SafeBox
    L2_2 = L1_2
    L1_2 = L1_2.AddNavWidgetToArray
    L3_2 = A0_2._wtSafeBoxContainerView
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._NavGroup_SafeBox
    L2_2 = L1_2
    L1_2 = L1_2.SetNavSelectorWidgetVisibility
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._NavGroup_SafeBox
    L2_2 = L1_2
    L1_2 = L1_2.GetOwnerNavStrategy
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.SetHitPadding
      L4_2 = 4.0
      L2_2(L3_2, L4_2)
      L3_2 = L1_2
      L2_2 = L1_2.SetDifferentParentTransStrategy
      L4_2 = _UPVALUE3_.LastFocusedOrHittestOrDistance
      L2_2(L3_2, L4_2)
    end
  end
  L1_2 = _UPVALUE1_.RegisterNavigationGroup
  L2_2 = A0_2._wtCustomNavCanvas_Buttons
  L3_2 = A0_2
  L4_2 = "Hittest"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._NavGroup_Buttons = L1_2
  L1_2 = A0_2._NavGroup_Buttons
  if L1_2 then
    L1_2 = A0_2._NavGroup_Buttons
    L2_2 = L1_2
    L1_2 = L1_2.AddNavWidgetToArray
    L3_2 = A0_2._wtCustomNavCanvas_Buttons
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._NavGroup_Buttons
    L2_2 = L1_2
    L1_2 = L1_2.GetOwnerNavStrategy
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.SetHitPadding
      L4_2 = 4.0
      L2_2(L3_2, L4_2)
      L3_2 = L1_2
      L2_2 = L1_2.SetDifferentParentTransStrategy
      L4_2 = _UPVALUE3_.LastFocusedOrHittestOrDistance
      L2_2(L3_2, L4_2)
    end
  end
  L1_2 = _UPVALUE1_.BuildGroupTree
  L2_2 = A0_2._wtMainRoot
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.ArmedForce
  L1_2 = L1_2.Field
  L2_2 = L1_2
  L1_2 = L1_2.GetWaitToFocusItem
  L1_2 = L1_2(L2_2)
  L2_2 = isvalid
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = _UPVALUE1_.SetUserFocusToWidget
    L3_2 = L1_2
    L4_2 = true
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._wtMyPlanTitle
    L3_2 = L2_2
    L2_2 = L2_2.IsVisible
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2._wtMyDFCommonMainTabList
      L3_2 = L2_2
      L2_2 = L2_2.IsVisible
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = _UPVALUE1_.TryFocusDefaultWidgetByGroup
        L3_2 = A0_2._NavGroup_MyProgram
        L2_2(L3_2)
    end
    else
      L2_2 = _UPVALUE1_.TryFocusDefaultWidgetByGroup
      L3_2 = A0_2._NavGroup_CustomProgram
      L2_2(L3_2)
    end
  end
  L2_2 = Module
  L2_2 = L2_2.ArmedForce
  L2_2 = L2_2.Field
  L3_2 = L2_2
  L2_2 = L2_2.SetWaitToFocusItem
  L4_2 = nil
  L2_2(L3_2, L4_2)
end

L20_1._EnableGamepadFeature = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = _UPVALUE1_.RemoveNavigationGroup
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._NavGroup = nil
  A0_2._NavGroup_Equipments = nil
  A0_2._NavGroup_BackPack = nil
  A0_2._NavGroup_Buttons = nil
  L1_2 = A0_2._NavGroup_MyProgram
  if L1_2 then
    A0_2._NavGroup_MyProgram = nil
  end
  L1_2 = A0_2._NavGroup_CustomProgram
  if L1_2 then
    A0_2._NavGroup_CustomProgram = nil
  end
  L1_2 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2._RemoveShortcuts
  L1_2(L2_2)
end

L20_1._DisableGamepadFeature = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = {}
  L2_2 = ESlotType
  L2_2 = L2_2.ChestHangingContainer
  L3_2 = ESlotType
  L3_2 = L3_2.Pocket
  L4_2 = ESlotType
  L4_2 = L4_2.BagContainer
  L5_2 = ESlotType
  L5_2 = L5_2.SafeBoxContainer
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2._GetContainerView
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.Wnd
      L10_2 = "wtHoverBtn"
      L11_2 = UIWidgetBase
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = L8_2
      L9_2 = L8_2.Wnd
      L11_2 = "DFCheckBox_Icon"
      L12_2 = UICheckBox
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L11_2 = L9_2
        L10_2 = L9_2.SetCppValue
        L12_2 = "IsFocusable"
        L13_2 = false
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
end

L20_1._DisabelHoverTipsFocus = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2._RemoveShortcuts
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.AddInputActionBinding
  L3_2 = "Assembly_Preset_Confirm"
  L4_2 = EInputEvent
  L4_2 = L4_2.IE_Pressed
  L5_2 = A0_2.OnBtnProcessClicked
  L6_2 = A0_2
  L7_2 = EDisplayInputActionPriority
  L7_2 = L7_2.UI_Stack
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2._ConfirmHandle = L1_2
  L1_2 = A0_2._wtConfirmBtn
  L2_2 = L1_2
  L1_2 = L1_2.SetDisplayInputActionWithLongPress
  L3_2 = A0_2._ConfirmHandle
  L4_2 = A0_2
  L5_2 = "Assembly_Preset_Confirm"
  L6_2 = true
  L7_2 = nil
  L8_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L1_2 = A0_2._wtSavedPlanBtn
  L2_2 = L1_2
  L1_2 = L1_2.IsVisible
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.AddInputActionBinding
    L3_2 = "Assembly_SaveOptions_Gamepad"
    L4_2 = EInputEvent
    L4_2 = L4_2.IE_Pressed
    L5_2 = A0_2._ShortcutEventOnSavedPlanBtnDeClicked
    L6_2 = A0_2
    L7_2 = EDisplayInputActionPriority
    L7_2 = L7_2.UI_Stack
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    A0_2._SaveOptionsHandle = L1_2
    L1_2 = A0_2._wtSavedPlanBtn
    L2_2 = L1_2
    L1_2 = L1_2.SetDisplayInputActionWithLongPress
    L3_2 = A0_2._SaveOptionsHandle
    L4_2 = A0_2
    L5_2 = "Assembly_SaveOptions_Gamepad"
    L6_2 = true
    L7_2 = nil
    L8_2 = true
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  L1_2 = {}
  L2_2 = A0_2._wtAssemblyMapNeed
  L3_2 = L2_2
  L2_2 = L2_2.IsVisible
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2._showDisassembleTips
    if L2_2 then
      L2_2 = table
      L2_2 = L2_2.insert
      L3_2 = L1_2
      L4_2 = {}
      L4_2.actionName = "OpenPriceTips_Gamepad"
      L5_2 = A0_2._ToggleTips
      L4_2.func = L5_2
      L4_2.caller = A0_2
      L4_2.bUIOnly = false
      L4_2.bHideIcon = false
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = #L1_2
  if 0 < L2_2 then
    L2_2 = Module
    L2_2 = L2_2.CommonBar
    L3_2 = L2_2
    L2_2 = L2_2.SetBottomBarTempInputSummaryList
    L4_2 = L1_2
    L5_2 = true
    L6_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L20_1._InitShortcuts = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = A0_2._ConfirmHandle
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._ConfirmHandle
    L1_2(L2_2, L3_2)
    A0_2._ConfirmHandle = nil
  end
  L1_2 = A0_2._SaveOptionsHandle
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.RemoveInputActionBinding
    L3_2 = A0_2._SaveOptionsHandle
    L1_2(L2_2, L3_2)
    A0_2._SaveOptionsHandle = nil
  end
  L1_2 = Module
  L1_2 = L1_2.CommonBar
  L2_2 = L1_2
  L1_2 = L1_2.RecoverBottomBarInputSummaryList
  L1_2(L2_2)
end

L20_1._RemoveShortcuts = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.IsInHideBeginState
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.IsInHideState
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L3_2 = A0_2._is_enable_
  if L3_2 then
    L3_2 = A2_2 ~= nil
    L5_2 = A0_2
    L4_2 = A0_2._CheckItemViewCanShowSummaryList
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = {}
    if L3_2 then
      if not L3_2 then
        goto lbl_42
      end
      L6_2 = table
      L6_2 = L6_2.isempty
      L7_2 = A1_2
      L6_2 = L6_2(L7_2)
      if L6_2 then
        goto lbl_42
      end
    end
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L5_2
    L8_2 = {}
    L8_2.actionName = "Assembly_Details_Gamepad"
    L9_2 = A0_2.ShowHoverTips
    L8_2.func = L9_2
    L8_2.caller = A0_2
    L8_2.bUIOnly = false
    L8_2.bHideIcon = false
    L6_2(L7_2, L8_2)
    ::lbl_42::
    if L3_2 and L4_2 then
      function L6_2()
        local L0_3, L1_3, L2_3
        
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3._OnLeftDecClicked
        L2_3 = _UPVALUE1_
        L0_3(L1_3, L2_3)
      end
      
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L5_2
      L9_2 = {}
      L10_2 = A2_2.item
      L10_2 = L10_2.bNeedBuy
      if L10_2 then
        L10_2 = "Assembly_RemoveItemView_Gamepad"
        if L10_2 then
          goto lbl_59
        end
      end
      L10_2 = "Assembly_RemoveItemViewToInventory_Gamepad"
      ::lbl_59::
      L9_2.actionName = L10_2
      L9_2.func = L6_2
      L9_2.caller = A0_2
      L9_2.bUIOnly = false
      L9_2.bHideIcon = false
      L7_2(L8_2, L9_2)
    end
    if (not L3_2 or L4_2) and A1_2 then
      L6_2 = pairs
      L7_2 = A1_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L5_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
    L6_2 = Module
    L6_2 = L6_2.CommonBar
    L7_2 = L6_2
    L6_2 = L6_2.SetBottomBarTempInputSummaryList
    L8_2 = L5_2
    L9_2 = false
    L6_2(L7_2, L8_2, L9_2)
  end
end

L20_1.SetInputSummary = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = false
  if A1_2 then
    L3_2 = A1_2.item
    if L3_2 then
      L3_2 = A1_2.item
      L3_2 = L3_2.InSlot
      if L3_2 then
        L3_2 = A1_2.item
        L3_2 = L3_2.InSlot
        L4_2 = L3_2
        L3_2 = L3_2.IsContainerSlot
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = A0_2._curOutfitID
          if L3_2 <= 1 then
            L2_2 = true
          end
        end
      end
    end
  end
  return L2_2
end

L20_1._CheckItemViewCanShowSummaryList = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.SetInputSummary
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L20_1._BottomBarSummaryListChangedByItemView = L28_1
L28_1 = {}
L29_1 = ESlotType
L29_1 = L29_1.ChestHangingContainer
L30_1 = ESlotType
L30_1 = L30_1.Pocket
L31_1 = ESlotType
L31_1 = L31_1.BagContainer
L32_1 = ESlotType
L32_1 = L32_1.SafeBoxContainer
L28_1[1] = L29_1
L28_1[2] = L30_1
L28_1[3] = L31_1
L28_1[4] = L32_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = A0_2._curShowTipsIndex
  if L1_2 < 4 then
    L2_2 = A0_2
    L1_2 = A0_2._GetContainerView
    L3_2 = A0_2._curShowTipsIndex
    L3_2 = _UPVALUE1_[L3_2]
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L2_2 = L1_2.OnUnHoverTipByGamepad
      if L2_2 then
        L3_2 = L1_2
        L2_2 = L1_2.OnUnHoverTipByGamepad
        L2_2(L3_2)
      end
    end
    L2_2 = A0_2._curShowTipsIndex
    L2_2 = L2_2 + 1
    A0_2._curShowTipsIndex = L2_2
    L3_2 = A0_2
    L2_2 = A0_2._GetContainerView
    L4_2 = A0_2._curShowTipsIndex
    L4_2 = _UPVALUE1_[L4_2]
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = L2_2.OnHoverTipByGamepad
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.OnHoverTipByGamepad
        L3_2(L4_2)
        L3_2 = A0_2._wtMainScrollBox
        if L3_2 then
          L3_2 = A0_2._wtMainScrollBox
          L4_2 = L3_2
          L3_2 = L3_2.ScrollWidgetIntoView
          L5_2 = L2_2
          L6_2 = true
          L7_2 = _UPVALUE2_.IntoView
          L3_2(L4_2, L5_2, L6_2, L7_2)
        end
      end
    end
  else
    L1_2 = A0_2._curShowTipsIndex
    if L1_2 == 4 then
      L2_2 = A0_2
      L1_2 = A0_2.CloseHoverTips
      L1_2(L2_2)
    end
  end
end

L20_1.ShowHoverTips = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = A0_2._curShowTipsIndex
  if L1_2 ~= 0 then
    L2_2 = A0_2
    L1_2 = A0_2._GetContainerView
    L3_2 = A0_2._curShowTipsIndex
    L3_2 = _UPVALUE1_[L3_2]
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L2_2 = L1_2.OnUnHoverTipByGamepad
      if L2_2 then
        L3_2 = L1_2
        L2_2 = L1_2.OnUnHoverTipByGamepad
        L2_2(L3_2)
      end
    end
    A0_2._curShowTipsIndex = 0
  end
end

L20_1.CloseHoverTips = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Module
  L1_2 = L1_2.CommonWidget
  L2_2 = L1_2
  L1_2 = L1_2.IsInSwapingItem
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.SetGamepadSwapItem
    L3_2 = false
    L1_2(L2_2, L3_2)
  end
  L1_2 = Module
  L1_2 = L1_2.Inventory
  L1_2 = L1_2.Config
  L1_2 = L1_2.Events
  L1_2 = L1_2.evtRemoveYModeBlankItemVisibility
  L2_2 = L1_2
  L1_2 = L1_2.Invoke
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.Inventory
  L1_2 = L1_2.Config
  L1_2 = L1_2.Events
  L1_2 = L1_2.evtUpdateFirstRowBlankItemVisibility
  L2_2 = L1_2
  L1_2 = L1_2.Invoke
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = Module
  L1_2 = L1_2.Inventory
  L1_2 = L1_2.Config
  L1_2 = L1_2.Events
  L1_2 = L1_2.evtUpdateAllBlankItemVisibility
  L2_2 = L1_2
  L1_2 = L1_2.Invoke
  L3_2 = false
  L1_2(L2_2, L3_2)
end

L20_1._ExitSwapItemMode = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    return
  end
  if A1_2 then
    L2_2 = A0_2._onNotifyInputTypeChangedHandle
    if not L2_2 then
      L2_2 = _UPVALUE1_.Get
      L3_2 = GetGameInstance
      L3_2, L4_2, L5_2, L6_2 = L3_2()
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = L2_2.OnInputTypeChanged
      L3_2 = L2_2
      L2_2 = L2_2.Add
      L4_2 = CreateCPlusCallBack
      L5_2 = A0_2._HandleInputTypeChanged
      L6_2 = A0_2
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      A0_2._onNotifyInputTypeChangedHandle = L2_2
    end
  else
    L2_2 = A0_2._onNotifyInputTypeChangedHandle
    if L2_2 then
      L2_2 = _UPVALUE1_.Get
      L3_2 = GetGameInstance
      L3_2, L4_2, L5_2, L6_2 = L3_2()
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = L2_2.OnInputTypeChanged
      L3_2 = L2_2
      L2_2 = L2_2.Remove
      L4_2 = A0_2._onNotifyInputTypeChangedHandle
      L2_2(L3_2, L4_2)
      A0_2._onNotifyInputTypeChangedHandle = nil
    end
  end
end

L20_1._EnableInputTypeChangedHandle = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    return
  end
  L2_2 = _UPVALUE1_.Gamepad
  if A1_2 ~= L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2._ExitSwapItemMode
    L2_2(L3_2)
  end
end

L20_1._HandleInputTypeChanged = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = _UPVALUE0_
  L3_2 = "yanmingjing:_EnableSimulatedMouseDragHandle:"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    return
  end
  if A1_2 then
    L2_2 = A0_2._onNotifySimulatedMouseDragHandle
    if not L2_2 then
      L2_2 = _UPVALUE2_.BindSimulatedMouseDragEvent
      L3_2 = A0_2._OnGlobalSwapItem
      L4_2 = A0_2
      L2_2 = L2_2(L3_2, L4_2)
      A0_2._onNotifySimulatedMouseDragHandle = L2_2
    end
  else
    L2_2 = A0_2._onNotifySimulatedMouseDragHandle
    if L2_2 then
      L2_2 = _UPVALUE2_.UnBindSimulatedMouseDragEvent
      L3_2 = A0_2._onNotifySimulatedMouseDragHandle
      L2_2(L3_2)
      A0_2._onNotifySimulatedMouseDragHandle = nil
    end
  end
end

L20_1._EnableSimulatedMouseDragHandle = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = IsHD
  L2_2 = L2_2()
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2._UpdateInputSummaryOnDrag
  L4_2 = A1_2
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = _UPVALUE1_.SetForceHideSelectorRoot
  L3_2 = A1_2
  L2_2(L3_2)
end

L20_1._OnGlobalSwapItem = L29_1

function L29_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = IsHD
  L3_2 = L3_2()
  if not L3_2 then
    return
  end
  if A1_2 then
    L3_2 = {}
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2
    L6_2 = {}
    L6_2.actionName = "SimulateDropItem_Gamepad"
    L7_2 = _UPVALUE1_.StopSimulateMouseDrag
    L6_2.func = L7_2
    L6_2.caller = A0_2
    L6_2.bUIOnly = false
    L6_2.bHideIcon = false
    L4_2(L5_2, L6_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L3_2
    L6_2 = {}
    L6_2.actionName = "WareHouseExitSwapItem"
    L7_2 = A0_2._ExitSwapItemMode
    L6_2.func = L7_2
    L6_2.caller = A0_2
    L6_2.bUIOnly = false
    L6_2.bHideIcon = false
    L4_2(L5_2, L6_2)
    if A2_2 then
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = L3_2
      L6_2 = {}
      L6_2.actionName = "RotateItemOnDrag_Gamepad"
      L7_2 = A0_2.ToggleDragItemSpinByGamepad
      L6_2.func = L7_2
      L6_2.caller = A0_2
      L6_2.bUIOnly = false
      L6_2.bHideIcon = false
      L4_2(L5_2, L6_2)
    end
    L4_2 = Module
    L4_2 = L4_2.CommonBar
    L5_2 = L4_2
    L4_2 = L4_2.SetBottomBarTempInputSummaryList
    L6_2 = L3_2
    L7_2 = true
    L8_2 = true
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
  end
end

L20_1._UpdateInputSummaryOnDrag = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = _UPVALUE0_.DisableDynamicNavConfigsbyWidget
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1._DisableDynamicNavConfig = L29_1

function L29_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = IsHD
  L4_2 = L4_2()
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2._UpdateInputSummaryOnDrag
    L6_2 = true
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = Module
    L4_2 = L4_2.CommonWidget
    L5_2 = L4_2
    L4_2 = L4_2.SetShouldTryFocusPostDrag
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = _UPVALUE1_.EnableDynamicNavConfig
    L5_2 = _UPVALUE1_.EUINavDynamicType
    L5_2 = L5_2.Default
    L6_2 = A0_2
    L4_2(L5_2, L6_2)
  end
end

L20_1._OnGlobalItemDragStart = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L1_2 = Module
  L1_2 = L1_2.CommonWidget
  L2_2 = L1_2
  L1_2 = L1_2.IsInSwapingItem
  L1_2 = L1_2(L2_2)
  if L1_2 == true then
    L1_2 = Module
    L1_2 = L1_2.CommonWidget
    L2_2 = L1_2
    L1_2 = L1_2.ToggleDragItemSpin
    L1_2(L2_2)
  end
end

L20_1.ToggleDragItemSpinByGamepad = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2._DisableDynamicNavConfig
  L1_2(L2_2)
  L1_2 = Module
  L1_2 = L1_2.CommonWidget
  L2_2 = L1_2
  L1_2 = L1_2.GetIsDragging
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = _UPVALUE1_.EnableDynamicNavConfig
    L2_2 = _UPVALUE1_.EUINavDynamicType
    L2_2 = L2_2.Default
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  else
    L1_2 = _UPVALUE1_.EnableDynamicNavConfig
    L2_2 = _UPVALUE1_.EUINavDynamicType
    L2_2 = L2_2.NoA_Direction
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
end

L20_1._OnEquipWareHouseFocusReceived = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = {}
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = L1_2
    L4_2 = {}
    L4_2.actionName = "SelectAndCheckItem"
    L4_2.func = nil
    L4_2.caller = nil
    L4_2.bUIOnly = true
    L4_2.bHideIcon = false
    L2_2(L3_2, L4_2)
    L2_2 = Module
    L2_2 = L2_2.Inventory
    L2_2 = L2_2.Config
    L2_2 = L2_2.Events
    L2_2 = L2_2.evtBottomBarSetting
    L3_2 = L2_2
    L2_2 = L2_2.Invoke
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    L2_2 = _UPVALUE1_.EnableDynamicNavConfig
    L3_2 = _UPVALUE1_.EUINavDynamicType
    L3_2 = L3_2.Default
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
  end
end

L20_1._OnHoveredMedicineOperationBtn = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L20_1._OnUnHoveredMedicineOperationBtn = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = {}
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = L1_2
    L4_2 = {}
    L4_2.actionName = "SelectAndCheckItem"
    L4_2.func = nil
    L4_2.caller = nil
    L4_2.bUIOnly = true
    L4_2.bHideIcon = false
    L2_2(L3_2, L4_2)
    L2_2 = Module
    L2_2 = L2_2.Inventory
    L2_2 = L2_2.Config
    L2_2 = L2_2.Events
    L2_2 = L2_2.evtBottomBarSetting
    L3_2 = L2_2
    L2_2 = L2_2.Invoke
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    L2_2 = _UPVALUE1_.EnableDynamicNavConfig
    L3_2 = _UPVALUE1_.EUINavDynamicType
    L3_2 = L3_2.Default
    L4_2 = A0_2
    L2_2(L3_2, L4_2)
  end
end

L20_1._OnHoveredBulletOperationBtn = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = _UPVALUE1_.DisableDynamicNavConfigsbyWidget
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L20_1._OnUnHoveredBulletOperationBtn = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = EUINavigation
  L2_2 = L2_2.Up
  if A1_2 == L2_2 then
    L2_2 = A0_2._wtCustomDFCommonMainTabList
    L3_2 = L2_2
    L2_2 = L2_2.GetTabGroupMainBox
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.GetItemWidgetByIndex
    L4_2 = A0_2._customMainTabGroupDataList
    L4_2 = #L4_2
    L4_2 = L4_2 - 1
    L2_2 = L2_2(L3_2, L4_2)
    return L2_2
  else
    L2_2 = EUINavigation
    L2_2 = L2_2.Down
    if A1_2 == L2_2 then
      L2_2 = A0_2._wtCustomDFCommonMainTabList
      L3_2 = L2_2
      L2_2 = L2_2.GetTabGroupMainBox
      L2_2 = L2_2(L3_2)
      L3_2 = L2_2
      L2_2 = L2_2.GetItemWidgetByIndex
      L4_2 = 0
      L2_2 = L2_2(L3_2, L4_2)
      return L2_2
    else
      L2_2 = nil
      return L2_2
    end
  end
end

L20_1._CustomBoundaryRule_MyProgram = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = EUINavigation
  L2_2 = L2_2.Down
  if A1_2 == L2_2 then
    L2_2 = nil
    L3_2 = A0_2._wtMyPlanTitle
    L4_2 = L3_2
    L3_2 = L3_2.IsVisible
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A0_2._wtMyDFCommonMainTabList
      L4_2 = L3_2
      L3_2 = L3_2.IsVisible
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = A0_2._wtMyDFCommonMainTabList
        L4_2 = L3_2
        L3_2 = L3_2.GetTabGroupMainBox
        L3_2 = L3_2(L4_2)
        L4_2 = L3_2
        L3_2 = L3_2.GetItemWidgetByIndex
        L5_2 = 0
        L3_2 = L3_2(L4_2, L5_2)
        L2_2 = L3_2
    end
    else
      L3_2 = A0_2._wtCustomDFCommonMainTabList
      L4_2 = L3_2
      L3_2 = L3_2.GetTabGroupMainBox
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2
      L3_2 = L3_2.GetItemWidgetByIndex
      L5_2 = 0
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    end
    return L2_2
  else
    L2_2 = EUINavigation
    L2_2 = L2_2.Up
    if A1_2 == L2_2 then
      L2_2 = nil
      L3_2 = A0_2._wtMyPlanTitle
      L4_2 = L3_2
      L3_2 = L3_2.IsVisible
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = A0_2._wtMyDFCommonMainTabList
        L4_2 = L3_2
        L3_2 = L3_2.IsVisible
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = A0_2._wtMyDFCommonMainTabList
          L4_2 = L3_2
          L3_2 = L3_2.GetTabGroupMainBox
          L3_2 = L3_2(L4_2)
          L4_2 = L3_2
          L3_2 = L3_2.GetItemWidgetByIndex
          L5_2 = A0_2._myMainTabGroupDataList
          L5_2 = #L5_2
          L5_2 = L5_2 - 1
          L3_2 = L3_2(L4_2, L5_2)
          L2_2 = L3_2
      end
      else
        L3_2 = A0_2._wtCustomDFCommonMainTabList
        L4_2 = L3_2
        L3_2 = L3_2.GetTabGroupMainBox
        L3_2 = L3_2(L4_2)
        L4_2 = L3_2
        L3_2 = L3_2.GetItemWidgetByIndex
        L5_2 = A0_2._customMainTabGroupDataList
        L5_2 = #L5_2
        L5_2 = L5_2 - 1
        L3_2 = L3_2(L4_2, L5_2)
        L2_2 = L3_2
      end
      return L2_2
    else
      L2_2 = nil
      return L2_2
    end
  end
end

L20_1._CustomBoundaryRule_Custom = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = IsHD
  L1_2 = L1_2()
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2._OnCheckStateChanged
  L3_2 = A0_2.hoverHandle
  L3_2 = L3_2 == nil
  L1_2(L2_2, L3_2)
end

L20_1._ToggleTips = L29_1
return L20_1
