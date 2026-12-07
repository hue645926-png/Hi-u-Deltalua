-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapArenaMainView = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnHide].<upvalue:loginfo>
SandBoxMapArenaMainView.OnHide = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:_TryCreateSOLChallengeRewardEntrance].<upvalue:logwarning>
SandBoxMapArenaMainView.TryCreateSOLChallengeRewardEntrance = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Arena.SandBoxMapArenaMainView][string:OnRegisterSuccess].<upvalue:logerror>
SandBoxMapArenaMainView.OnRegisterSuccess = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return SandBoxMapArenaMainView
