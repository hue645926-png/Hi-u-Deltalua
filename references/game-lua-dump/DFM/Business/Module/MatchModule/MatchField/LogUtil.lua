-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MatchModule.MatchField
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MatchField = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.MatchField][string:Ctor].<upvalue:logwarning>
MatchField.Ctor = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return MatchField
