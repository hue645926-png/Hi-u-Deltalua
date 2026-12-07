-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.GuideStruct.GuideDefines
-- Debug source: @GuideDefines.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/GuideStruct/GuideDefines.lua
-- Native chunk: module_bytecode/000049_GuideDefines.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

EPauseGuideUIKey = {
  HDSystemSettingEntrance = "HDSystemSettingEntrace",
  HDSystemSettingMainPanel = "HDSystemSettingMainPanel",
  HDSystemSettingBrightness = "HDSystemSettingBrightness",
  ReportMainPanel = "ReportMainPanel",
  SolSettlementPop = "SolSettlementPop",
  ConfirmWindows = "ConfirmWindows",
  PathOfGrowthLevelUpPanel = "PathOfGrowthLevelUpPanel",
  ReputationLevelupPnael = "ReputationLevelupPnael",
  InventoryReward = "InventoryReward",
  SDKCommonTip = "SDKCommonTips",
  LevelUpUnlockUI = "LevelUpUnlockUI",
  RewardHeroStuffUnlockPanel = "RewardHeroStuffUnlockPanel",
  RewardGestureGainPop = "RewardGestureGainPop",
  RewardStuffGainPop = "RewardStuffGainPop",
  PauseByPopupSequencer = "PauseByPopupSequencer",
  PauseByPlayerReturnLobbyPopup = "PauseByPlayerReturnLobbyPopup",
  PlayerReturnDailyMatchPopup = "PlayerReturnDailyMatchPopup"
}
EPauseGuideIgnoreKey = {
  SolRankSettlement = "SolRankSettlement"
}
EGuideMsgSig = {
  SolSupplyVoucherTryApply = 202504252033,
  BlackSiteMainPanelTabChanged = 202505140010,
  BlackSiteConstructOnHideBegin = 202505151427,
  BlackSiteDeviceProduceOnShowBegin = 202505191637,
  BlackSiteEntranceItemClicked = 202509011640,
  BlackSiteEnterDeviceProduceLineBtnClicked = 202512151515,
  BlackSiteEntrancePreviewBtnClicked = 202512152036,
  PlayerReturnDailyMatchPopupJumpToSolArmedForce = 202505151727,
  PlayerReturnDailyMatchPopupJumpToMpHall = 101505201418,
  TopbarHDTabIndexChanged = 202505161714,
  CollectionRoomPanelOnShowBegin = 202505191745,
  CollectionListPanelOnShowBegin = 202505161748,
  CollectionRoomSwitchFloor = 202603192109,
  EvacuationResultInfoNextFlowClicked = 202505201659,
  SettlementVideoEnd = 202505211850,
  DeathDamageInfoViewOnShow = 202505221237,
  DeathDamageSkillAgainstGuideClicked = 202505241853,
  WeaponUpgradePopOnShowBegin = 202505281551,
  WeaponUpgradePopOnHideBegin = 202505281552,
  WeaponUpgradePopSelectAllClicked = 202505281908,
  WeaponUpgradePopExpCardChanged = 202505281909,
  WeaponUpgradePopUpgradeClicked = 202505282046,
  GunsmithMainUIOnShowBegin = 202505300406,
  ItemMove2PlayerFromDeadBody = 202506180214,
  ItemMove2SafeBoxFromSelfContainer = 202508190737,
  RewardHeroStuffUnlockPanel = 202506211946,
  RewardGestureGainPop = 202506212101,
  RewardStuffGainPop = 202506212120,
  IrisWorldEntryMainPanelBottomBarTabClicked = 202507040302,
  SystemSettingBtnClicked = 202508141615,
  SystemSettingMainSwitchTab = 202508141843,
  SystemSettingSecondLanguageClicked = 202508141853,
  SystemSettingCommunicatePanelTabChanged = 202508261443,
  ChangeSettingCommunicatePanelTabIndex = 202508261714,
  PrepareHallSeasonButtonClicked = 202508191732,
  StageChangeLeave = 202509011630,
  StrategicSelectionSOLMainPanelRefresh = 202510271516,
  AssemblySelectionMainHide = 202508092049,
  AssemblySelectionMainChangeBtnClicked = 202512291430,
  SandBoxMapViewTabChanged = 202512161947,
  RebornGrowthLineMainPanelOnShow = 202512191307,
  RebornGrowthLineInstructionBtnInteracted = 202512191918,
  FriendSelfDynamicPopOnShowBegin = 202512191721,
  ArmedForce_EarlySlotViewClicked = 202601041829,
  ArmedForce_OperationItemClicked = 202603101724,
  HallPrepareRegionHDStartBtnClicked = 202603092136,
  InvitePopView = 202603231605
}
GuideDefines = {}

function GuideDefines.ReloadGuideDefines()
  package.loaded["DFM.Business.DataStruct.GuideStruct.GuideDefines"] = nil
  local oldEPauseGuideUIKey = _G.EPauseGuideUIKey
  local oldEPauseGuideIgnoreKey = _G.EPauseGuideIgnoreKey
  local oldEGuideMsgSig = _G.EGuideMsgSig
  require("DFM.Business.DataStruct.GuideStruct.GuideDefines")
  if oldEGuideMsgSig then
    for k in pairs(oldEGuideMsgSig) do
      oldEGuideMsgSig[k] = nil
    end
    for k, v in pairs(_G.EGuideMsgSig) do
      oldEGuideMsgSig[k] = v
    end
    _G.EGuideMsgSig = oldEGuideMsgSig
  end
  if oldEPauseGuideUIKey then
    for k in pairs(oldEPauseGuideUIKey) do
      oldEPauseGuideUIKey[k] = nil
    end
    for k, v in pairs(_G.EPauseGuideUIKey) do
      oldEPauseGuideUIKey[k] = v
    end
    _G.EPauseGuideUIKey = oldEPauseGuideUIKey
  end
  if oldEPauseGuideIgnoreKey then
    for k in pairs(oldEPauseGuideIgnoreKey) do
      oldEPauseGuideIgnoreKey[k] = nil
    end
    for k, v in pairs(_G.EPauseGuideIgnoreKey) do
      oldEPauseGuideIgnoreKey[k] = v
    end
    _G.EPauseGuideIgnoreKey = oldEPauseGuideIgnoreKey
  end
  return true
end
