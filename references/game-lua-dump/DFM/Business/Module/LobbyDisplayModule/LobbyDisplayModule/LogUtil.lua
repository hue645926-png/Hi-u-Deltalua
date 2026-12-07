-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyDisplayModule = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:TestPlayActionShow].<upvalue:loginfo>
LobbyDisplayModule.TestPlayActionShow = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyDisplayModule.LobbyDisplayModule][string:TestPlayActionShow].<upvalue:logwarning>
LobbyDisplayModule.TestPlayActionShow__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return LobbyDisplayModule
