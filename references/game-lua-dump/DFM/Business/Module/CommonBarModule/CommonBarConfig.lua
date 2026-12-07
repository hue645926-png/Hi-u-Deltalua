-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.CommonBarConfig
-- Debug sources: =?, @CommonBarConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarConfig = {}

-- Original source =?, lines 243-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:1][string:reddotTrieTabRegItem][string:reddotDataConfigWithStyleList][number:1][string:reddotStyle][string:fPlaceOperation]
CommonBarConfig.reddotDataConfigWithStyleList_reddotStyle_fPlaceOperation = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = import
  L2_1 = "Anchors"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L2_1 = L2_1()
  L3_1 = FVector2D
  L4_1 = 1
  L5_1 = 0
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.Minimum = L3_1
  L3_1 = FVector2D
  L4_1 = 1
  L5_1 = 0
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.Maximum = L3_1
  L3_1 = A0_1.Slot
  L5_1 = L3_1
  L4_1 = L3_1.SetAnchors
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
  L5_1 = L3_1
  L4_1 = L3_1.SetPosition
  L6_1 = FVector2D
  L7_1 = 0
  L8_1 = 0
  L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L5_1 = L3_1
  L4_1 = L3_1.SetAlignment
  L6_1 = FVector2D
  L7_1 = 1
  L8_1 = 0
  L6_1, L7_1, L8_1 = L6_1(L7_1, L8_1)
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source @CommonBarConfig.lua, lines 750-752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:1][string:checkShowFunc]
CommonBarConfig.MobileTopLeftTabInfo_checkShowFunc = function()
  return Module.LiveRadio:GetIsShowEntrance()
end

-- Original source @CommonBarConfig.lua, lines 754-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:1][string:openFunc]
CommonBarConfig.MobileTopLeftTabInfo_openFunc = function()
  Module.LiveRadio:ShowMainPanel()
end

-- Original source @CommonBarConfig.lua, lines 776-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:3][string:checkShowFunc]
CommonBarConfig.MobileTopLeftTabInfo_checkShowFunc__L776_778 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActWeChatWelfare) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 780-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:3][string:openFunc]
CommonBarConfig.MobileTopLeftTabInfo_openFunc__L780_783 = function()
  Module.OpActWeChatWelfare:OpenWeChatWelfarePage()
end

-- Original source @CommonBarConfig.lua, lines 796-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:4][string:checkShowFunc]
CommonBarConfig.MobileTopLeftTabInfo_checkShowFunc__L796_798 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActQQChannel) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 800-803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:4][string:openFunc]
CommonBarConfig.MobileTopLeftTabInfo_openFunc__L800_803 = function()
  Module.OpActQQChannel:OpenQQChannelPage()
end

-- Original source @CommonBarConfig.lua, lines 816-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:5][string:checkShowFunc]
CommonBarConfig.MobileTopLeftTabInfo_checkShowFunc__L816_818 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemMicroOfficialWeb) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 819-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:5][string:openFunc]
CommonBarConfig.MobileTopLeftTabInfo_openFunc__L819_832 = function()
  local nowClcikTime = Facade.ClockManager:GetLocalTimestamp()
  if nowClcikTime - Module.Gamelet:GetMicroOfficialClickTime() < 0.5 then
    return
  end
  Module.Gamelet:SetMicroOfficialClickTime(nowClcikTime)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local ret = Module.Gamelet:ShowGameletStackCB("5831", "{ \"from\":\"actccenter\", \"type\":\"\", " .. "\"armedForceMode\":" .. tostring(armedForceMode) .. "}")
  if ret < 0 then
    Module.CommonTips:ShowSimpleTip(Module.Gamelet.Config.Loc.MicroOfficialWebNoReady)
  end
end

-- Original source @CommonBarConfig.lua, lines 856-858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:2][string:checkShowFunc]
CommonBarConfig.MobileTopLeftTabInfo_checkShowFunc__L856_858 = function()
  return Module.LiveRadio:GetIsH5ShowEntrance()
end

-- Original source @CommonBarConfig.lua, lines 860-862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopLeftTabInfo][number:2][string:openFunc]
CommonBarConfig.MobileTopLeftTabInfo_openFunc__L860_862 = function()
  Module.LiveRadio:OnOpenUrl()
end

-- Original source @CommonBarConfig.lua, lines 887-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:1][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActWeChatPrivilege) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 890-893.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:1][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc = function()
  Module.OpActWeChatPrivilege:ShowMainPanel()
end

-- Original source @CommonBarConfig.lua, lines 906-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:2][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L906_908 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActWeChatGameHub) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 909-911.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:2][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L909_911 = function()
  Module.OpActWeChatGameHub:OpenWeChatGameHubPage()
end

-- Original source @CommonBarConfig.lua, lines 924-926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:3][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L924_926 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActWeChatVideoChannel) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 942-944.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:4][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L942_944 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActQQPrivilege) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 945-948.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:4][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L945_948 = function()
  Module.OpActQQPrivilege:OpenQQPrivilegePage()
end

-- Original source @CommonBarConfig.lua, lines 961-963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:5][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L961_963 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActQQBonusCenter) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 964-967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:5][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L964_967 = function()
  Module.OpActQQBonusCenter:OpenQQBonusCenterPage()
end

-- Original source @CommonBarConfig.lua, lines 980-982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:6][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L980_982 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActQQGameHub) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 983-986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:6][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L983_986 = function()
  Module.OpActQQGameHub:OpenQQGameHubPage()
end

-- Original source @CommonBarConfig.lua, lines 999-1001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:7][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L999_1001 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemCustomerService) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1002-1006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:7][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L1002_1006 = function()
  local CustomerServicesEntranceType = import("ECustomerServicesEntranceType")
  Module.CustomerServices:OpenEntrance(CustomerServicesEntranceType.MainPage)
end

-- Original source @CommonBarConfig.lua, lines 1010-1013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:7][string:customCheckFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_customCheckFunc = function()
  local CustomerServicesEntranceType = import("ECustomerServicesEntranceType")
  return not Module.CustomerServices:CheckEntranceEnable(CustomerServicesEntranceType.MainPage)
end

-- Original source @CommonBarConfig.lua, lines 1023-1025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:8][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L1023_1025 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActXYClub) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1026-1028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:8][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L1026_1028 = function()
  Module.OpActXYClub:OpenXinYueClub()
end

-- Original source @CommonBarConfig.lua, lines 1041-1043.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:9][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L1041_1043 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActMinorProtection) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1044-1047.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:9][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L1044_1047 = function()
  Module.OpActMinorProtection:OpenMinorProtectionPage()
end

-- Original source @CommonBarConfig.lua, lines 1060-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:10][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L1060_1062 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActPerks) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1063-1066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:10][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L1063_1066 = function()
  Module.OpActPerks:OpenPerksPage()
end

-- Original source @CommonBarConfig.lua, lines 1079-1083.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:11][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L1079_1083 = function()
  local switch = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemOpActXunYouClub) ~= EFirstLockResult.Disappear
  return switch and Module.NetworkBusiness:IsXunYouEnabled()
end

-- Original source @CommonBarConfig.lua, lines 1084-1086.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:11][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L1084_1086 = function()
  Module.OpActXunYouClub:OpenXunYouClub()
end

-- Original source @CommonBarConfig.lua, lines 1099-1101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:12][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L1099_1101 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemWechatMiniProgram) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1102-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:12][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L1102_1104 = function()
  Module.OpActMiniProgram:OpenMiniProgramPage()
end

-- Original source @CommonBarConfig.lua, lines 1125-1127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:13][string:checkShowFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_checkShowFunc__L1125_1127 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemVideoInspect) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1128-1130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopMoreDrawTabInfo][number:13][string:openFunc]
CommonBarConfig.MobileTopMoreDrawTabInfo_openFunc__L1128_1130 = function()
  Module.VideoInspect:ShowVideoInspectPanel()
end

-- Original source @CommonBarConfig.lua, lines 1162-1170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:1][string:checkShowFunc]
CommonBarConfig.MobileTopDrawTabInfo_checkShowFunc = function()
  local locSkipGuideStr = UGameVersionUtils.GetLauncherParamsByKey("customRoom")
  if locSkipGuideStr == "yes" then
    return true
  end
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  local switchId = Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) and SwitchSystemID.SwitchSystemSOLRoom or SwitchSystemID.SwitchSystemMPRoom
  return Module.ModuleSwitcher:CheckModuleSwitcher(switchId) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1172-1174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:1][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc = function()
  Module.Room:ShowSelectRoomPanel()
end

-- Original source @CommonBarConfig.lua, lines 1175-1177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:1][string:openFaildFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFaildFunc = function()
  Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.CommingSoon)
end

-- Original source @CommonBarConfig.lua, lines 1188-1190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:2][string:checkShowFunc]
CommonBarConfig.MobileTopDrawTabInfo_checkShowFunc__L1188_1190 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemCollection) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1191-1203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:2][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1191_1203 = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyCollection)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyCollection)
    end
  else
    LogAnalysisTool.SignButtonClicked(10030008)
  end
  Module.Collection:ShowMainPanel()
end

-- Original source @CommonBarConfig.lua, lines 1204-1205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:2][string:openFaildFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFaildFunc__L1204_1205 = function()
end

-- Original source @CommonBarConfig.lua, lines 1223-1225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:3][string:checkShowFunc]
CommonBarConfig.MobileTopDrawTabInfo_checkShowFunc__L1223_1225 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemMarket) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1226-1238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:3][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1226_1238 = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyMarket)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyMarket)
    end
  else
  end
  Module.Market:ShowMainPanel()
end

-- Original source @CommonBarConfig.lua, lines 1239-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:3][string:openFaildFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFaildFunc__L1239_1246 = function()
  local moduleInfo = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleMarket)
  if moduleInfo and moduleInfo.unlocktips then
    Module.CommonTips:ShowSimpleTip(moduleInfo.unlocktips)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.CommingSoon)
  end
end

-- Original source @CommonBarConfig.lua, lines 1255-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:4][string:checkShowFunc]
CommonBarConfig.MobileTopDrawTabInfo_checkShowFunc__L1255_1257 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemStore) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1258-1270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:4][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1258_1270 = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyStore)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyStore)
    end
  else
    LogAnalysisTool.SignButtonClicked(10010004)
  end
  Module.Store:ShowMainPanel(0, 0, 1)
end

-- Original source @CommonBarConfig.lua, lines 1271-1278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:4][string:openFaildFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFaildFunc__L1271_1278 = function()
  local moduleInfo = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleShop)
  if moduleInfo and moduleInfo.unlocktips then
    Module.CommonTips:ShowSimpleTip(moduleInfo.unlocktips)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.CommingSoon)
  end
end

-- Original source @CommonBarConfig.lua, lines 1296-1298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:5][string:checkShowFunc]
CommonBarConfig.MobileTopDrawTabInfo_checkShowFunc__L1296_1298 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemBattlePass) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1299-1317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:5][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1299_1317 = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyBattlePass)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyBattlePass)
    end
  else
  end
  if armedForceMode == EArmedForceMode.SOL then
    Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain, Module.BattlePass.Field.eBPOriginType.SOL)
  elseif armedForceMode == EArmedForceMode.MP then
    Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain, Module.BattlePass.Field.eBPOriginType.MP)
  else
    Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain)
  end
end

-- Original source @CommonBarConfig.lua, lines 1318-1325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:5][string:openFaildFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFaildFunc__L1318_1325 = function()
  local moduleInfo = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleBattlePass)
  if moduleInfo and moduleInfo.unlocktips then
    Module.CommonTips:ShowSimpleTip(moduleInfo.unlocktips)
  else
    Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.CommingSoon)
  end
end

-- Original source @CommonBarConfig.lua, lines 1343-1345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:6][string:checkShowFunc]
CommonBarConfig.MobileTopDrawTabInfo_checkShowFunc__L1343_1345 = function()
  return Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemActivity) ~= EFirstLockResult.Disappear
end

-- Original source @CommonBarConfig.lua, lines 1346-1359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:6][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1346_1359 = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyActivity)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyActivity)
    end
  else
  end
  Module.Activity:ShowActivityPanel()
end

-- Original source @CommonBarConfig.lua, lines 1382-1384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:7][string:checkShowFunc]
CommonBarConfig.MobileTopDrawTabInfo_checkShowFunc__L1382_1384 = function()
  return true
end

-- Original source @CommonBarConfig.lua, lines 1385-1397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:7][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1385_1397 = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyFriend)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyFriend)
    end
  else
    LogAnalysisTool.SignButtonClicked(10120011)
  end
  Module.Mail:ShowFriendPanel()
end

-- Original source @CommonBarConfig.lua, lines 1420-1432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:8][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1420_1432 = function()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyMail)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyMail)
    end
  else
    LogAnalysisTool.SignButtonClicked(10120005)
  end
  Module.Mail:ShowMailPanel()
end

-- Original source @CommonBarConfig.lua, lines 1455-1468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:9][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1455_1468 = function()
  Module.Guide:SendMsg(EGuideMsgSig.SystemSettingBtnClicked)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbySetting)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbySetting)
    end
  else
    LogAnalysisTool.SignButtonClicked(10010006)
  end
  Module.SystemSetting:ShowSystemSettingMainView()
end

-- Original source @CommonBarConfig.lua, lines 1479-1483.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:10][string:checkShowFunc]
CommonBarConfig.MobileTopDrawTabInfo_checkShowFunc__L1479_1483 = function()
  return IsBuildRegionCN() and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL
end

-- Original source @CommonBarConfig.lua, lines 1485-1488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:MobileTopDrawTabInfo][number:10][string:openFunc]
CommonBarConfig.MobileTopDrawTabInfo_openFunc__L1485_1488 = function()
  LogAnalysisTool.SignButtonClicked(ButtonIdEnum.EsportsLobbyTopBarEntry)
  Module.Esports:ShowEsportsUI()
end

-- Original source @CommonBarConfig.lua, lines 1516-1518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:PCTopCurrencyLeftInfo][number:1][string:checkShowFunc]
CommonBarConfig.PCTopCurrencyLeftInfo_checkShowFunc = function(curStyle, bShowNetSignal)
  return bShowNetSignal and not IsInEditor() and IsHD() and IsBuildRegionCN()
end

-- Original source @CommonBarConfig.lua, lines 1520-1525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:PCTopCurrencyLeftInfo][number:1][string:openFunc]
CommonBarConfig.PCTopCurrencyLeftInfo_openFunc = function()
  if Module.CommonBar:CheckAnyBlockUI() then
    return
  end
  Module.NetworkBusiness:ShowXunYouSpeedUpWindow()
end

-- Original source @CommonBarConfig.lua, lines 1542-1558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:PCTopCurrencyLeftInfo][number:2][string:checkShowFunc]
CommonBarConfig.PCTopCurrencyLeftInfo_checkShowFunc__L1542_1558 = function(curStyle)
  if curStyle & ETopBarStyleFlag.Cybercafe == 0 then
    return false
  else
    if debugNetbar then
      local debugNetbarLogic = require("DFM.Business.Module.CommonBarModule.Debug.DebugNetbar")
      debugNetbarLogic.Begin()
    end
    local bNetbarPrivilege = Server.RoleInfoServer:IsNetBarPrivilegeValid()
    local bCollegePrivilege = Server.RoleInfoServer:IsCollegePrivilegeValid()
    if debugNetbar then
      local debugNetbarLogic = require("DFM.Business.Module.CommonBarModule.Debug.DebugNetbar")
      debugNetbarLogic.End()
    end
    return bNetbarPrivilege or bCollegePrivilege
  end
end

-- Original source @CommonBarConfig.lua, lines 1595-1609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:PCTopCurrencyLeftInfo][number:3][string:checkShowFunc]
CommonBarConfig.PCTopCurrencyLeftInfo_checkShowFunc__L1595_1609 = function(curStyle)
  if curStyle & ETopBarStyleFlag.Recovery == 0 then
    return false
  else
    local armedForceMode, isInRecoveryState
    if rawget(Server, "ArmedForceServer") then
      armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    end
    if rawget(Server, "RecoveryServer") then
      isInRecoveryState = Server.RecoveryServer:IsInRecoveryState()
    end
    return armedForceMode and isInRecoveryState and armedForceMode == EArmedForceMode.SOL
  end
end

-- Original source @CommonBarConfig.lua, lines 1610-1612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.CommonBarConfig][string:PCTopCurrencyLeftInfo][number:3][string:openFunc]
CommonBarConfig.PCTopCurrencyLeftInfo_openFunc__L1610_1612 = function()
  Module.Recovery:ShowRecoveryPopWindow()
end

return CommonBarConfig
