-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReputationModule.Logic.ReputationLogic
-- Debug sources: @ReputationLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReputationLogic = {}

-- Original source @ReputationLogic.lua, lines 18-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Logic.ReputationLogic][string:ShowMainPanelProcess]
ReputationLogic.ShowMainPanelProcess = function(...)
end

-- Original source @ReputationLogic.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Logic.ReputationLogic][string:OnMainPanelCreateFinished]
ReputationLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Reputation.Field:SetMainPanel(uiIns)
end

-- Original source @ReputationLogic.lua, lines 40-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReputationModule.Logic.ReputationLogic][string:CloseMainPanelProcess]
ReputationLogic.CloseMainPanelProcess = function()
end

return ReputationLogic
