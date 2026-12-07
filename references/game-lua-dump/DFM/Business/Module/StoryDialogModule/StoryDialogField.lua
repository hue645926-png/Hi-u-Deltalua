-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoryDialogModule.StoryDialogField
-- Debug sources: @StoryDialogField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoryDialogField = {}

-- Original source @StoryDialogField.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoryDialogModule.StoryDialogField][string:Ctor]
StoryDialogField.Ctor = function(self)
  self._dialogMainHandle = nil
end

-- Original source @StoryDialogField.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoryDialogModule.StoryDialogField][string:SetDialogMainHandle]
StoryDialogField.SetDialogMainHandle = function(self, dialogMainHandle)
  self._dialogMainHandle = dialogMainHandle
end

-- Original source @StoryDialogField.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoryDialogModule.StoryDialogField][string:GetDialogMainHandle]
StoryDialogField.GetDialogMainHandle = function(self)
  return self._dialogMainHandle
end

return StoryDialogField
