-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @MossMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossMainPanel = {}

-- Original source @MossMainPanel.lua, lines 561-564.
-- First live path: PRIMARY.debug.registry[number:24581]
MossMainPanel.MossMainPanel = function(self)
  self:PlayAnimation(self.Moss_Loop_holding, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Moss_Hover_Loop)
end

-- Original source @MossMainPanel.lua, lines 566-569.
-- First live path: PRIMARY.debug.registry[number:24583]
MossMainPanel.MossMainPanel__L566_569 = function(self)
  self:StopMossAnim(self.Moss_Loop_holding)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_Moss_Hover_Loop)
end

-- Original source @MossMainPanel.lua, lines 571-577.
-- First live path: PRIMARY.debug.registry[number:24577]
MossMainPanel.MossMainPanel__L571_577 = function(self)
  if IsHD() then
    self:CheckShowMoss(not self._bShowMoss)
  else
    self:CheckShowMoss(not self._bShowMoss)
  end
end

return MossMainPanel
