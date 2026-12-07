-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PopupSequencerModule.PopupSequencerModule
-- Debug sources: @PopupSequencerModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PopupSequencerModule = {}

-- Original source @PopupSequencerModule.lua, lines 39-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerModule][string:Ctor]
PopupSequencerModule.Ctor = function(self)
  self.InterruptEvents = {
    Guide = "Guide",
    ForcedGuide = "ForcedGuide",
    ImportantGuide = "ImportantGuide",
    SOLChallengeMode = "SOLChallengeMode"
  }
  self.CancelConditions = {
    Guide = "Guide",
    ForcedGuide = "ForcedGuide",
    ImportantGuide = "ImportantGuide"
  }
  self.Timings = {
    LobbyEntrance = "LobbyEntrance"
  }
  self.Providers = {
    PlayerReturnLobbyPopup = "PlayerReturnLobbyPopup",
    PlayerReturnDailyMatchPopup = "PlayerReturnDailyMatchPopup"
  }
  self._popupProvider = {}
  self._conditionProvider = {}
  self._pendingInterruptPromises = {}
  self._pendingPopupPromises = {}
end

-- Original source @PopupSequencerModule.lua, lines 79-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerModule][string:ShowPopup]
PopupSequencerModule.ShowPopup = function(self, providerID, timingID, extraParam)
  return self:DoPopupSequence(timingID, extraParam, {providerID}):Then(function(sequenceResult)
    if sequenceResult and sequenceResult.resultsByOrder then
      return sequenceResult.resultsByOrder[1]
    end
  end)
end

-- Original source @PopupSequencerModule.lua, lines 91-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerModule][string:DoPopupSequence]
PopupSequencerModule.DoPopupSequence = function(self, timingID, extraParam, providerIDs)
  local sequence = {}
  for i, id in ipairs(providerIDs) do
    if self._popupProvider[id] then
      table.insert(sequence, self._popupProvider[id])
    end
  end
  local sequenceEndPromise = Promise:NewIns(function()
  end)
  PopupSequencerLogic._AdvanceSequence(timingID, extraParam, sequence, sequenceEndPromise)
  return sequenceEndPromise
end

-- Original source @PopupSequencerModule.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerModule][string:RegisterCancelCondition]
PopupSequencerModule.RegisterCancelCondition = function(self, condition, fCheck)
  self._conditionProvider[condition] = fCheck
end

-- Original source @PopupSequencerModule.lua, lines 111-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerModule][string:RegisterPopupProvider]
PopupSequencerModule.RegisterPopupProvider = function(self, popupProvider)
  if not popupProvider then
    return
  end
  popupProvider.cancelConditions = popupProvider.cancelConditions or {}
  popupProvider.interruptEvents = popupProvider.interruptEvents or {}
  if popupProvider.pauseGuide == nil then
  end
  popupProvider.pauseGuide = popupProvider.pauseGuide
  popupProvider.priority = popupProvider.priority or 0
  self._popupProvider[popupProvider.id] = popupProvider
end

-- Original source @PopupSequencerModule.lua, lines 121-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerModule][string:NotifyInterruptEvent]
PopupSequencerModule.NotifyInterruptEvent = function(self, eventID)
  logwarning("[PopupSequencer] NotifyInterruptEvent - ", eventID)
  for token, promise in pairs(self._pendingInterruptPromises) do
    if promise.__interruptEvents[eventID] then
      logwarning("[PopupSequencer]     interrupt promise resolved: ", promise.__popupProviderID)
      promise:Resolve(eventID)
      self._pendingInterruptPromises[token] = nil
    end
  end
end

-- Original source @PopupSequencerModule.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerModule][string:RegisterInterruptEvent]
PopupSequencerModule.RegisterInterruptEvent = function(self, evtName)
  self.InterruptEvents[evtName] = evtName
end

-- Original source @PopupSequencerModule.lua, lines 139-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerModule][string:OnInitModule]
PopupSequencerModule.OnInitModule = function(self)
  self:RegisterCancelCondition(self.InterruptEvents.Guide, function()
    return Module.Guide:IsGuidingOrWaitGuide()
  end)
  self:RegisterCancelCondition(self.InterruptEvents.ForcedGuide, function()
    return Module.Guide:IsForcedGuideActive()
  end)
  self:RegisterCancelCondition(self.InterruptEvents.ImportantGuide, function()
    return false
  end)
  self:RegisterCancelCondition(self.InterruptEvents.SOLChallengeMode, function()
    return Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  end)
  local GuideConfig = require("DFM.Business.Module.GuideModule.GuideConfig")
  GuideConfig.EGuideEvent.evtGuideStart:AddListener(function()
    if Module.Guide:IsGuidingOrWaitGuide() then
      self:NotifyInterruptEvent(self.InterruptEvents.Guide)
    end
    if Module.Guide:IsForcedGuideActive() then
      self:NotifyInterruptEvent(self.InterruptEvents.ForcedGuide)
    end
    if false then
      self:NotifyInterruptEvent(self.InterruptEvents.ImportantGuide)
    end
  end, self)
end

return PopupSequencerModule
