-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig
-- Debug sources: @BattlefieldEntryConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldEntryConfig = {}

-- Original source @BattlefieldEntryConfig.lua, lines 560-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig][string:MobileMainPanelTabInfo][number:1][string:openFunc]
BattlefieldEntryConfig.MobileMainPanelTabInfo_openFunc = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyEquipment)
  else
    LogAnalysisTool.SignButtonClicked(1013)
  end
  Module.ArmedForce:ShowMainMPPanel()
end

-- Original source @BattlefieldEntryConfig.lua, lines 568-569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig][string:MobileMainPanelTabInfo][number:1][string:openFaildFunc]
BattlefieldEntryConfig.MobileMainPanelTabInfo_openFaildFunc = function()
end

-- Original source @BattlefieldEntryConfig.lua, lines 578-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig][string:MobileMainPanelTabInfo][number:2][string:openFunc]
BattlefieldEntryConfig.MobileMainPanelTabInfo_openFunc__L578_585 = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyHero)
  else
    LogAnalysisTool.SignButtonClicked(10030003)
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.HeroMainPanel)
end

-- Original source @BattlefieldEntryConfig.lua, lines 616-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig][string:MobileMainPanelTabInfo][number:3][string:openFunc]
BattlefieldEntryConfig.MobileMainPanelTabInfo_openFunc__L616_625 = function()
  if DFHD_LUA == 0 then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyVehicle)
  else
  end
  Module.Vehicle:OpenInspectorMainUI()
end

-- Original source @BattlefieldEntryConfig.lua, lines 637-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig][string:MobileMainPanelTabInfo][number:4][string:openFunc]
BattlefieldEntryConfig.MobileMainPanelTabInfo_openFunc__L637_639 = function()
  Module.Armory:OpenArmoryWindow()
end

return BattlefieldEntryConfig
