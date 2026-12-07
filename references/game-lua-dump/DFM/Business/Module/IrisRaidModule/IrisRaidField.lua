-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisRaidModule.IrisRaidField
-- Debug sources: @IrisRaidField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisRaidField = {}

-- Original source @IrisRaidField.lua, lines 10-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:Ctor]
IrisRaidField.Ctor = function(self)
  self._raidPreview = nil
  self._raidMainView = nil
  self._raidVoteView = nil
  self._raidConditionsView = nil
  self._previewRaidID = 0
  self._currentRaidId = 0
  self._currentRule = 0
  self._currentSpawnPoint = 0
end

-- Original source @IrisRaidField.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:SetCurrentRaidId]
IrisRaidField.SetCurrentRaidId = function(self, RaidEntityID)
  self._currentRaidId = RaidEntityID
end

-- Original source @IrisRaidField.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:GetCurrentRaidId]
IrisRaidField.GetCurrentRaidId = function(self)
  return self._currentRaidId
end

-- Original source @IrisRaidField.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:SetCurrentRule]
IrisRaidField.SetCurrentRule = function(self, rule)
  self._currentRule = rule
end

-- Original source @IrisRaidField.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:GetCurrentRule]
IrisRaidField.GetCurrentRule = function(self)
  return self._currentRule
end

-- Original source @IrisRaidField.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:SetCurrentSpawnPoint]
IrisRaidField.SetCurrentSpawnPoint = function(self, spawnPoint)
  self._currentSpawnPoint = spawnPoint
end

-- Original source @IrisRaidField.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:GetCurrentSpawnPoint]
IrisRaidField.GetCurrentSpawnPoint = function(self)
  return self._currentSpawnPoint
end

-- Original source @IrisRaidField.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:SetPreviewRaidID]
IrisRaidField.SetPreviewRaidID = function(self, RaidID)
  self._previewRaidID = RaidID
end

-- Original source @IrisRaidField.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:GetPreviewRaidID]
IrisRaidField.GetPreviewRaidID = function(self)
  return self._previewRaidID
end

-- Original source @IrisRaidField.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:SetPreiviewPanel]
IrisRaidField.SetPreiviewPanel = function(self, uiIns)
  self._raidPreview = uiIns
end

-- Original source @IrisRaidField.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:GetPreviewPanel]
IrisRaidField.GetPreviewPanel = function(self)
  return self._raidPreview
end

-- Original source @IrisRaidField.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:SetConditionsView]
IrisRaidField.SetConditionsView = function(self, uiIns)
  self._raidConditionsView = uiIns
end

-- Original source @IrisRaidField.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:GetConditionsView]
IrisRaidField.GetConditionsView = function(self)
  return self._raidConditionsView
end

-- Original source @IrisRaidField.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:SetVoteView]
IrisRaidField.SetVoteView = function(self, uiIns)
  self._raidVoteView = uiIns
end

-- Original source @IrisRaidField.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:GetVoteView]
IrisRaidField.GetVoteView = function(self)
  return self._raidVoteView
end

-- Original source @IrisRaidField.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:SetMainView]
IrisRaidField.SetMainView = function(self, uiIns)
  self._raidMainView = uiIns
end

-- Original source @IrisRaidField.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisRaidModule.IrisRaidField][string:GetMainView]
IrisRaidField.GetMainView = function(self)
  return self._raidMainView
end

return IrisRaidField
