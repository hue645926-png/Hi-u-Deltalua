-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PostLaunchModule.PostLaunchField
-- Debug sources: @PostLaunchField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PostLaunchField = {}

-- Original source @PostLaunchField.lua, lines 12-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:Ctor]
PostLaunchField.Ctor = function(self)
  self.currentStageIndex = 1
  self.nextStageIndex = 1
  self.shouldPrecompileAll = false
  self.cachedPSOPrecompileState = EPSOCachePrecompileState.Uninitialized
  self.confirmWindowIns = nil
  self.finishedStages = {}
end

-- Original source @PostLaunchField.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:SetShouldPrecompileAll]
PostLaunchField.SetShouldPrecompileAll = function(self, bshouldPrecompileAll)
  self.shouldPrecompileAll = bshouldPrecompileAll
end

-- Original source @PostLaunchField.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:GetShouldPrecompileAll]
PostLaunchField.GetShouldPrecompileAll = function(self)
  return self.shouldPrecompileAll
end

-- Original source @PostLaunchField.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:SetPSOPrecompileState]
PostLaunchField.SetPSOPrecompileState = function(self, PSOPrecompileState)
  self.cachedPSOPrecompileState = PSOPrecompileState
end

-- Original source @PostLaunchField.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:GetPSOPrecompileState]
PostLaunchField.GetPSOPrecompileState = function(self)
  return self.cachedPSOPrecompileState
end

-- Original source @PostLaunchField.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:SetConfirmWindowIns]
PostLaunchField.SetConfirmWindowIns = function(self, Ins)
  self.confirmWindowIns = Ins
end

-- Original source @PostLaunchField.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:GetConfirmWindowIns]
PostLaunchField.GetConfirmWindowIns = function(self)
  return self.confirmWindowIns
end

-- Original source @PostLaunchField.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:IsStageFinished]
PostLaunchField.IsStageFinished = function(self, inStage)
  return table.contains(self.finishedStages, inStage)
end

-- Original source @PostLaunchField.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:MarkStageFinish]
PostLaunchField.MarkStageFinish = function(self, inStage)
  if not table.contains(self.finishedStages, inStage) then
    table.insert(self.finishedStages, inStage)
  end
end

-- Original source @PostLaunchField.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:ResetFinishedStages]
PostLaunchField.ResetFinishedStages = function(self)
  self.finishedStages = {}
end

-- Original source @PostLaunchField.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PostLaunchModule.PostLaunchField][string:IsPSOCachePrecompileDone]
PostLaunchField.IsPSOCachePrecompileDone = function(self)
  return self.cachedPSOPrecompileState == EPSOCachePrecompileState.PrecompiledAll
end

return PostLaunchField
