-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PopupSequencerModule.PopupSequencerLogic
-- Debug sources: @PopupSequencerLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PopupSequencerLogic = {}

-- Original source @PopupSequencerLogic.lua, lines 24-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerLogic][string:_AdvanceSequence]
PopupSequencerLogic.AdvanceSequence = function(timingID, extraParam, sequence, sequenceEndPromise, allResults)
  allResults = allResults or {
    reply = EPopupReply.Continue,
    resultsByOrder = {},
    resultsByID = {}
  }
  local itemToShow
  while 0 < #sequence do
    local item = table.remove(sequence, 1)
    if PopupSequencerLogic._IsCurrentlyAllowed(item) then
      itemToShow = item
      break
    end
  end
  if not itemToShow then
    sequenceEndPromise:Resolve(allResults)
    return
  end
  local token = TokenGen:Get()
  local interruptPromise = Promise:NewIns(function()
  end)
  Module.PopupSequencer._pendingInterruptPromises[token] = interruptPromise
  interruptPromise.__interruptEvents = Table.Exchange(itemToShow.interruptEvents)
  interruptPromise.__popupProviderID = itemToShow.id
  local popupPromise = itemToShow.fPopup(timingID, extraParam, Module.PopupSequencer._pendingInterruptPromises[token])
  popupPromise = Promise.ConvertLegacy(popupPromise)
  if not popupPromise then
    popupPromise = Promise:NewIns(function()
    end)
    popupPromise:Resolve({
      reply = EPopupReply.Continue
    })
  end
  Module.PopupSequencer._pendingPopupPromises[token] = popupPromise
  if itemToShow.pauseGuide then
    Module.Guide:OnPauseGuideUI(EPauseGuideUIKey.PauseByPopupSequencer, true)
  end
  popupPromise:Then(function(result)
    if itemToShow.pauseGuide then
      Module.Guide:OnPauseGuideUI(EPauseGuideUIKey.PauseByPopupSequencer, false)
    end
    result = result or {
      reply = EPopupReply.Continue
    }
    if not result.reply then
      result.reply = EPopupReply.Continue
    end
    result.id = itemToShow.id
    logwarning("[PopupSequencer] ", itemToShow.id, " reply = ", PopupReplyStr[result.reply])
    Module.PopupSequencer._pendingPopupPromises[token] = nil
    Module.PopupSequencer._pendingInterruptPromises[token] = nil
    allResults.reply = result.reply
    table.insert(allResults.resultsByOrder, result)
    allResults.resultsByID[itemToShow.id] = result
    if result.reply == EPopupReply.Continue then
      PopupSequencerLogic._AdvanceSequence(timingID, extraParam, sequence, sequenceEndPromise, allResults)
    else
      sequenceEndPromise:Resolve(allResults)
    end
  end)
end

-- Original source @PopupSequencerLogic.lua, lines 95-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PopupSequencerModule.PopupSequencerLogic][string:_IsCurrentlyAllowed]
PopupSequencerLogic.IsCurrentlyAllowed = function(popupProvider)
  logwarning("[PopupSequencer] _IsCurrentlyAllowed - ", popupProvider.id)
  for _, conditionID in pairs(popupProvider.cancelConditions) do
    local shouldCancel = false
    if Module.PopupSequencer._conditionProvider[conditionID] and Module.PopupSequencer._conditionProvider[conditionID]() then
      shouldCancel = true
    end
    logwarning("[PopupSequencer]      ", conditionID, " = ", shouldCancel)
    if shouldCancel then
      return false
    end
  end
  return true
end

return PopupSequencerLogic
