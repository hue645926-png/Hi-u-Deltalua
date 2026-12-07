-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.GuideConfig
-- Debug sources: @PopupSequencerModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideConfig = {}

-- Original source @PopupSequencerModule.lua, lines 174-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.GuideConfig][string:EGuideEvent][string:evtGuideStart][string:_registry_map_][function:function: 00000003237314E0].<key>
GuideConfig.EGuideEvent_evtGuideStart_registry_map = function()
  if Module.Guide:IsGuidingOrWaitGuide() then
    self:NotifyInterruptEvent(self.InterruptEvents.Guide)
  end
  if Module.Guide:IsForcedGuideActive() then
    self:NotifyInterruptEvent(self.InterruptEvents.ForcedGuide)
  end
  if false then
    self:NotifyInterruptEvent(self.InterruptEvents.ImportantGuide)
  end
end

return GuideConfig
