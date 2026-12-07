-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLChallengeInfo = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:OnShow].<upvalue:loginfo>
SOLChallengeInfo.OnShow = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:SetWaittingSettlement].<upvalue:logwarning>
SOLChallengeInfo.SetWaittingSettlement = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return SOLChallengeInfo
