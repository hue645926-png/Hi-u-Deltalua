-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PopupSequencerModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PopupSequencerModule = {}

-- Original source @PopupSequencerModule.lua, lines 144-146.
-- First live path: PRIMARY._G[string:Module][string:PopupSequencer][string:_conditionProvider][string:Guide]
PopupSequencerModule.PopupSequencer_conditionProvider_Guide = function()
  return Module.Guide:IsGuidingOrWaitGuide()
end

-- Original source @PopupSequencerModule.lua, lines 151-153.
-- First live path: PRIMARY._G[string:Module][string:PopupSequencer][string:_conditionProvider][string:ForcedGuide]
PopupSequencerModule.PopupSequencer_conditionProvider_ForcedGuide = function()
  return Module.Guide:IsForcedGuideActive()
end

-- Original source @PopupSequencerModule.lua, lines 158-161.
-- First live path: PRIMARY._G[string:Module][string:PopupSequencer][string:_conditionProvider][string:ImportantGuide]
PopupSequencerModule.PopupSequencer_conditionProvider_ImportantGuide = function()
  return false
end

-- Original source @PopupSequencerModule.lua, lines 166-168.
-- First live path: PRIMARY._G[string:Module][string:PopupSequencer][string:_conditionProvider][string:SOLChallengeMode]
PopupSequencerModule.PopupSequencer_conditionProvider_SOLChallengeMode = function()
  return Module.LobbySOLChallenge:CheckInSOLChallengeMode()
end

return PopupSequencerModule
