-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig
-- Debug sources: @IrisSafeHouseConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHouseConfig = {}

-- Original source @IrisSafeHouseConfig.lua, lines 982-988.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileSOLChallengeMainPanelTabInfo][number:1][string:openFunc]
IrisSafeHouseConfig.MobileSOLChallengeMainPanelTabInfo_openFunc = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyWarehouse)
  end
  Module.Inventory:ShowMainPanel(false)
  IrisSafeHouseConfig.evtSyncWarehouseBtnClicked:Invoke()
end

-- Original source @IrisSafeHouseConfig.lua, lines 989-990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileSOLChallengeMainPanelTabInfo][number:1][string:openFaildFunc]
IrisSafeHouseConfig.MobileSOLChallengeMainPanelTabInfo_openFaildFunc = function()
end

-- Original source @IrisSafeHouseConfig.lua, lines 999-1005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileSOLChallengeMainPanelTabInfo][number:2][string:openFunc]
IrisSafeHouseConfig.MobileSOLChallengeMainPanelTabInfo_openFunc__L999_1005 = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyDepartment)
  end
  Module.Shop:ShowChooseMerchantPanel()
  IrisSafeHouseConfig.evtSyncShopBtnClicked:Invoke()
end

-- Original source @IrisSafeHouseConfig.lua, lines 1008-1010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileSOLChallengeMainPanelTabInfo][number:2][string:customCheckFunc]
IrisSafeHouseConfig.MobileSOLChallengeMainPanelTabInfo_customCheckFunc = function()
  return Server.LobbySOLChallengeServer:CheckIsInAdvanceSettleState() or Server.LobbySOLChallengeServer:CheckCurRoundIsFinished()
end

-- Original source @IrisSafeHouseConfig.lua, lines 1027-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileSOLChallengeMainPanelTabInfo][number:3][string:openFunc]
IrisSafeHouseConfig.MobileSOLChallengeMainPanelTabInfo_openFunc__L1027_1032 = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyHero)
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.HeroMainPanel)
end

-- Original source @IrisSafeHouseConfig.lua, lines 1051-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileSOLChallengeMainPanelTabInfo][number:4][string:openFunc]
IrisSafeHouseConfig.MobileSOLChallengeMainPanelTabInfo_openFunc__L1051_1056 = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbySafeHouse)
  end
  Module.BlackSite:JumpToMainPanelByUIIdx()
end

-- Original source @IrisSafeHouseConfig.lua, lines 1080-1087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileSOLChallengeMainPanelTabInfo][number:5][string:openFunc]
IrisSafeHouseConfig.MobileSOLChallengeMainPanelTabInfo_openFunc__L1080_1087 = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyGunsmith)
  end
  local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
  local uiParam = GunsmithUIParam.DefaultChallenge()
  Module.Gunsmith:OpenInspectorMainUI(uiParam)
end

-- Original source @IrisSafeHouseConfig.lua, lines 1121-1127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileMainPanelTabInfo][number:2][string:openFunc]
IrisSafeHouseConfig.MobileMainPanelTabInfo_openFunc = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyDepartment)
  end
  Module.Shop:OpenChooseDepartmentView()
  IrisSafeHouseConfig.evtSyncShopBtnClicked:Invoke()
end

-- Original source @IrisSafeHouseConfig.lua, lines 1150-1155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileMainPanelTabInfo][number:3][string:openFunc]
IrisSafeHouseConfig.MobileMainPanelTabInfo_openFunc__L1150_1155 = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyAuction)
  end
  Module.Auction:ShowMainPanel()
end

-- Original source @IrisSafeHouseConfig.lua, lines 1230-1237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:MobileMainPanelTabInfo][number:6][string:openFunc]
IrisSafeHouseConfig.MobileMainPanelTabInfo_openFunc__L1230_1237 = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyGunsmith)
  end
  local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
  local uiParam = GunsmithUIParam.SOLDefault()
  Module.Gunsmith:OpenInspectorMainUI(uiParam)
end

-- Original source @IrisSafeHouseConfig.lua, lines 1309-1318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.IrisSafeHouseConfig][string:IsOverseaHallUIEnabled]
IrisSafeHouseConfig.IsOverseaHallUIEnabled = function()
  if not REGION_OVERSEAS or IrisSafeHouseConfig.bUseOverseaHallUI ~= true then
    return false
  end
  local ok, DirectLoginLogic = pcall(require, "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS")
  if ok and DirectLoginLogic.IsV2 then
    return DirectLoginLogic.IsV2()
  end
  return false
end

return IrisSafeHouseConfig
