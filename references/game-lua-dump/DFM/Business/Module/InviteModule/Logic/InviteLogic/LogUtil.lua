-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InviteModule.Logic.InviteLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InviteLogic = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.Logic.InviteLogic][string:InviteByWeChat].<upvalue:logerror>
InviteLogic.InviteByWeChat = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return InviteLogic
