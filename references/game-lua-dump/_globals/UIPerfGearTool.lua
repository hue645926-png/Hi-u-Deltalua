-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIPerfGearTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIPerfGearTool = {}

-- Original source @UIPerfGearTool.lua, lines 7-27.
-- First live path: PRIMARY._G[string:UIPerfGearTool][string:HandlePerfGear_SandBoxMapMainPanel]
UIPerfGearTool.UIPerfGearTool_HandlePerfGear_SandBoxMapMainPanel = function(BgBlur, UIMeshWidget)
  loginfo("UIPerfGearTool.HandlePerfGear_SandBoxMapMainPanel====")
  if IsHD() or IsInEditor() then
    return
  end
  if PerfGearPipelineInst:GetDeviceLevel() <= 3 then
    loginfo("UIPerfGearTool.HandlePerfGear_SandBoxMapMainPanel====Handle    ", BgBlur, UIMeshWidget)
    if BgBlur then
      BgBlur:Collapsed()
    end
    if UIMeshWidget then
      UIMeshWidget:Collapsed()
    end
  end
end

return UIPerfGearTool
