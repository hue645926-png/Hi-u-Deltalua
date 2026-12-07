-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.StoryDialogModule.StoryDialogModule
-- Debug sources: @StoryDialogModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StoryDialogModule = {}

-- Original source @StoryDialogModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoryDialogModule.StoryDialogModule][string:Ctor]
StoryDialogModule.Ctor = function(self)
end

-- Original source @StoryDialogModule.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoryDialogModule.StoryDialogModule][string:OnDestroyModule]
StoryDialogModule.OnDestroyModule = function(self)
  self:CloseStoryDialogPanel()
end

-- Original source @StoryDialogModule.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoryDialogModule.StoryDialogModule][string:OnGameFlowChangeLeave]
StoryDialogModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    self:CloseStoryDialogPanel()
  end
end

-- Original source @StoryDialogModule.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoryDialogModule.StoryDialogModule][string:OpenStoryDialogPanel]
StoryDialogModule.OpenStoryDialogPanel = function(self, dialogId, fCloseCallback)
  local dialogPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.StoryDialogPanel, nil, nil, dialogId, fCloseCallback)
  Module.StoryDialog.Field:SetDialogMainHandle(dialogPanelHandle)
end

-- Original source @StoryDialogModule.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.StoryDialogModule.StoryDialogModule][string:CloseStoryDialogPanel]
StoryDialogModule.CloseStoryDialogPanel = function(self)
  local dialogPanelHandle = Module.StoryDialog.Field:GetDialogMainHandle()
  if dialogPanelHandle then
    Facade.UIManager:CloseUIByHandle(dialogPanelHandle)
    Module.StoryDialog.Field:SetDialogMainHandle(nil)
  end
end

return StoryDialogModule
