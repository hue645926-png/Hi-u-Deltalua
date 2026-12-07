-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDPSOLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:IsDriverCompatible].<upvalue:loginfo>
LobbyBHDPSOLogic.IsDriverCompatible = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:_IsPSODone].<upvalue:logerror>
LobbyBHDPSOLogic.IsPSODone = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return LobbyBHDPSOLogic
