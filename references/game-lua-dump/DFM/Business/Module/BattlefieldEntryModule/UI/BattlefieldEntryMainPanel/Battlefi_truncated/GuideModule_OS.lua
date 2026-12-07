-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>
-- Debug sources: @GuideModule_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Battlefi_truncated = {}

-- Original source @GuideModule_OS.lua, lines 691-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnAnimFinished].<upvalue:_GetMpMainInAnim>
Battlefi_truncated.OnAnimFinished = function(panel)
  if not panel then
    return nil
  end
  return panel.WBP_Hall_Battle_Main_in or panel.WBP_Hall_Battle_Main_In
end

-- Original source @GuideModule_OS.lua, lines 866-878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:OnAnimFinished]
Battlefi_truncated.OnAnimFinished__L866_878 = function(self, anim)
  local mainIn = _GetMpMainInAnim(self)
  local bMainInDone = mainIn and anim == mainIn
  if bMainInDone and self.WBP_Hall_Battle_Main_In ~= mainIn then
    self.WBP_Hall_Battle_Main_In = mainIn
  end
  if bMainInDone then
    BattlefieldEntryConfig.evtMainPanelShowAnimFinish:Invoke()
  end
  if origOnAnimFinished then
    origOnAnimFinished(self, anim)
  end
end

-- Original source @GuideModule_OS.lua, lines 891-897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Battlefi<truncated>][string:_OnLayerBinaryKeyReset]
Battlefi_truncated.OnLayerBinaryKeyReset = function(self)
  _bMpMainInAnimStarted = true
  loginfo("[GuideModule_OS] mp main in anim play requested")
  if origLayerReset then
    origLayerReset(self)
  end
end

return Battlefi_truncated
