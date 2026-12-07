-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GPToolManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GPToolManager = {}

-- Original source @GPToolManager.lua, lines 8-16.
-- First live path: PRIMARY._G[string:InitGPTools]
GPToolManager.InitGPTools = function()
  print("--------------Init InitGPTools --------------")
  GPToolManager:AddTool("Logging", "DFM.YxFramework.Plugin.GPTools.GPTLogging", 0)
  GPToolManager:AddTool("[UE]Cmd", "DFM.YxFramework.Plugin.GPTools.GPTUECommand", 0)
  GPToolManager:AddTool("GPQuest", "DFM.YxFramework.Plugin.GPTools.GPTQuest", 0)
  GPToolManager:AddTool("MetaDorian", "DFM.YxFramework.Plugin.GPTools.GPTMetaDorian", 0)
end

return GPToolManager
