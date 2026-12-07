-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine .
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.SaveGame.SaveGameManager
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SaveGameManager = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.SaveGame.SaveGameManager][string:Ctor].<upvalue:loginfo>
SaveGameManager.Ctor = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return SaveGameManager
