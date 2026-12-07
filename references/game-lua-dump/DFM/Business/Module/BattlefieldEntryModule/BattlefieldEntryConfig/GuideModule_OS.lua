-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldEntryConfig = {}

-- Original source @GuideModule_OS.lua, lines 995-1005.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig][string:evtMainPanelOpen][string:_registry_map_][function:function: 0000000165088DA0].<key>
BattlefieldEntryConfig.evtMainPanelOpen_registry_map = function()
  if IsHD() then
    _InstallMpPrepareRegionLayoutHook()
  end
  _bMpMainShowAnimFinished = false
  _bMpMainInAnimStarted = false
  _bMpStartWeakClickLayoutRefreshDone = false
  _mpStartWeakClickRefreshGen = _mpStartWeakClickRefreshGen + 1
  loginfo("[GuideModule_OS] mp main panel open, reset anim finish gate")
  _StartMpMainInAnimPoll()
end

-- Original source @GuideModule_OS.lua, lines 1006-1008.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryConfig][string:evtMainPanelShowAnimFinish][string:_registry_map_][function:function: 0000000165196220].<key>
BattlefieldEntryConfig.evtMainPanelShowAnimFinish_registry_map = function()
  _MarkMpMainShowAnimFinished("evt")
end

return BattlefieldEntryConfig
