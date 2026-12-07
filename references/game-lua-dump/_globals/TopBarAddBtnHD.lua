-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @TopBarAddBtnHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarAddBtnHD = {}

-- Original source @TopBarAddBtnHD.lua, lines 15-26.
-- First live path: PRIMARY.debug.registry[number:23409]
TopBarAddBtnHD.TopBarAddBtnHD = function(self)
  Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Friend)
  local topbarGameMode = Module.CommonBar:GetTopbarGameMode()
  if topbarGameMode == 1 then
    LogAnalysisTool.SignButtonClicked(10120014)
    loginfo("[CommonBar] mp click add friend")
  elseif topbarGameMode == 2 then
    LogAnalysisTool.SignButtonClicked(10030032)
    loginfo("[CommonBar] safehouse click add friend")
  end
end

return TopBarAddBtnHD
