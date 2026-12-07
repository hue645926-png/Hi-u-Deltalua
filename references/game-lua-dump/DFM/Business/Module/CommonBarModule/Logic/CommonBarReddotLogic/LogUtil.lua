-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarReddotLogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:RegReddotTrie].<upvalue:loginfo>
CommonBarReddotLogic.RegReddotTrie = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:UpdateReddotTrieByGroup].<upvalue:logwarning>
CommonBarReddotLogic.UpdateReddotTrieByGroup = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarReddotLogic][string:ClearReddotProxyListByGroup].<upvalue:logerror>
CommonBarReddotLogic.ClearReddotProxyListByGroup = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return CommonBarReddotLogic
