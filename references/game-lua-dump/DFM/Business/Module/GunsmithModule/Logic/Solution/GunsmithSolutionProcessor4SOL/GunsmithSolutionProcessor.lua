-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL
-- Debug sources: @GunsmithSolutionProcessor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSolutionProcessor4SOL = {}

-- Original source @GunsmithSolutionProcessor.lua, lines 41-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:TryProcessSimulateSyncContext4Part]
GunsmithSolutionProcessor4SOL.TryProcessSimulateSyncContext4Part = function(self)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:OnMainUIClosedSyncSolution]
GunsmithSolutionProcessor4SOL.OnMainUIClosedSyncSolution = function(self, groupID)
  GunsmithUIContextLogic.SetUnSycnRangeSolution(false)
end

-- Original source @GunsmithSolutionProcessor.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:HasExtraRangeUnsyncReason]
GunsmithSolutionProcessor4SOL.HasExtraRangeUnsyncReason = function(self)
  return false
end

-- Original source @GunsmithSolutionProcessor.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:GetModelString]
GunsmithSolutionProcessor4SOL.GetModelString = function(self, groupID)
  return Module.Gunsmith.Config.Loc.GunsmithSolutionSaveConfirmUISOLTitle
end

-- Original source @GunsmithSolutionProcessor.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:_PickSuggestionPresetArrayFromConfig]
GunsmithSolutionProcessor4SOL.PickSuggestionPresetArrayFromConfig = function(self, suggestionPresetConfig)
  return suggestionPresetConfig.SOLSuggestionPresetInfos
end

-- Original source @GunsmithSolutionProcessor.lua, lines 377-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:InternalInvokeReceiverPart]
GunsmithSolutionProcessor4SOL.InternalInvokeReceiverPart = function(self, param, socketGUID, itemID)
  param:InvokeFailedCallback(socketGUID, itemID, 0)
  return true
end

-- Original source @GunsmithSolutionProcessor.lua, lines 383-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.Solution.GunsmithSolutionProcessor4SOL][string:ContainsFromInventory]
GunsmithSolutionProcessor4SOL.ContainsFromInventory = function(self, itemID, groupID, index, weaponItemID, skinID)
  return self:_GetItemFromInventory(itemID, groupID, index)
end

return GunsmithSolutionProcessor4SOL
