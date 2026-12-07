-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbySOLChallengeModule = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:OnSubStageChangeEnter].<upvalue:loginfo>
LobbySOLChallengeModule.OnSubStageChangeEnter = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:ReEnterSOLChallengeFlow].<upvalue:logwarning>
LobbySOLChallengeModule.ReEnterSOLChallengeFlow = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.LobbySOLChallengeModule][string:GetNextMatchMode].<upvalue:logerror>
LobbySOLChallengeModule.GetNextMatchMode = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return LobbySOLChallengeModule
