-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VideoInspectModule.Logic.VideoInspectLogic
-- Debug sources: @VideoInspectLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoInspectLogic = {}

-- Original source @VideoInspectLogic.lua, lines 12-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.Logic.VideoInspectLogic][string:ShowMainPanelProcess]
VideoInspectLogic.ShowMainPanelProcess = function(...)
end

-- Original source @VideoInspectLogic.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.Logic.VideoInspectLogic][string:OnMainPanelCreateFinished]
VideoInspectLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.VideoInspect.Field:SetMainPanel(uiIns)
end

-- Original source @VideoInspectLogic.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.Logic.VideoInspectLogic][string:CloseMainPanelProcess]
VideoInspectLogic.CloseMainPanelProcess = function()
end

return VideoInspectLogic
