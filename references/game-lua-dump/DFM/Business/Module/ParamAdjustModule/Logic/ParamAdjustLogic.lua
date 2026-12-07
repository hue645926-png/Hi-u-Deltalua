-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ParamAdjustModule.Logic.ParamAdjustLogic
-- Debug sources: @ParamAdjustLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ParamAdjustLogic = {}

-- Original source @ParamAdjustLogic.lua, lines 18-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.Logic.ParamAdjustLogic][string:ShowMainPanelProcess]
ParamAdjustLogic.ShowMainPanelProcess = function(...)
end

-- Original source @ParamAdjustLogic.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.Logic.ParamAdjustLogic][string:OnMainPanelCreateFinished]
ParamAdjustLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.ParamAdjust.Field:SetMainPanel(uiIns)
end

-- Original source @ParamAdjustLogic.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ParamAdjustModule.Logic.ParamAdjustLogic][string:CloseMainPanelProcess]
ParamAdjustLogic.CloseMainPanelProcess = function()
end

return ParamAdjustLogic
