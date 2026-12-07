-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonUILibraryModule.Logic.CommonUILibraryLogic
-- Debug sources: @CommonUILibraryLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonUILibraryLogic = {}

-- Original source @CommonUILibraryLogic.lua, lines 18-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.Logic.CommonUILibraryLogic][string:ShowMainPanelProcess]
CommonUILibraryLogic.ShowMainPanelProcess = function(...)
end

-- Original source @CommonUILibraryLogic.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.Logic.CommonUILibraryLogic][string:OnMainPanelCreateFinished]
CommonUILibraryLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.CommonUILibrary.Field:SetMainPanel(uiIns)
end

-- Original source @CommonUILibraryLogic.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonUILibraryModule.Logic.CommonUILibraryLogic][string:CloseMainPanelProcess]
CommonUILibraryLogic.CloseMainPanelProcess = function()
end

return CommonUILibraryLogic
