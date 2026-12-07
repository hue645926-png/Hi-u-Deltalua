-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig_OS
-- Debug sources: @BattlefieldEntryConfig_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldEntryConfig_OS = {}

-- Original source @BattlefieldEntryConfig_OS.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig_OS][string:ShouldHideMpBottomBarLoadoutTab]
BattlefieldEntryConfig_OS.ShouldHideMpBottomBarLoadoutTab = function()
  return REGION_OVERSEAS and DirectLoginLogic.IsV2() and not IsHD()
end

-- Original source @BattlefieldEntryConfig_OS.lua, lines 17-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig_OS][string:GetMobileMainPanelTabInfo]
BattlefieldEntryConfig_OS.GetMobileMainPanelTabInfo = function(baseTabs)
  if not BattlefieldEntryConfig_OS.ShouldHideMpBottomBarLoadoutTab() then
    return baseTabs
  end
  local filtered = {}
  for _, tab in ipairs(baseTabs) do
    if tab.openUIID ~= UIName2ID.BattleFieldPresetPanel then
      filtered[#filtered + 1] = tab
    end
  end
  loginfo("[BattlefieldEntryConfig_OS] MP v2 bottom bar skip loadout tab, count=", #filtered)
  return filtered
end

return BattlefieldEntryConfig_OS
