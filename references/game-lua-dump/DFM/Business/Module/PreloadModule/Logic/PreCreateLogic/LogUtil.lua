-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreloadModule.Logic.PreCreateLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreCreateLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreloadModule.Logic.PreCreateLogic][string:PreCreateUI_Frontend].<upvalue:log>.<upvalue:loginfo>
PreCreateLogic.PreCreateUI_Frontend = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return PreCreateLogic
