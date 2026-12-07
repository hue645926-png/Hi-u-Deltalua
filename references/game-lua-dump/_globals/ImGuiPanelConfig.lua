-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ImGuiPanelConfig.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ImGuiPanelConfig = {}

-- Original source @ImGuiPanelConfig.lua, lines 39-40.
-- First live path: PRIMARY._G[string:ImGuiPanelCls].<upvalue:LuaPanelBase>[string:OnDisablePanel]
ImGuiPanelConfig.ImGuiPanelCls_OnDisablePanel = function(self)
end

-- Original source @ImGuiPanelConfig.lua, lines 49-51.
-- First live path: PRIMARY._G[string:ImGuiPanelCls]
ImGuiPanelConfig.ImGuiPanelCls = function(panelName)
  return class(panelName, LuaPanelBase, true)
end

return ImGuiPanelConfig
