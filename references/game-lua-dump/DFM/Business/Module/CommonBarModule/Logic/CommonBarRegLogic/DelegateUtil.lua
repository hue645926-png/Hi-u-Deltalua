-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic
-- Debug sources: @DelegateUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarRegLogic = {}

-- Original source @DelegateUtil.lua, lines 47-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarRegLogic][string:RegStackUITopBarTabGroupRegInfoProcess].<upvalue:mapUIIns2TabGroupRegInfo>[table:table: 00000002079FE280][string:fCallbackIns]
CommonBarRegLogic.RegStackUITopBarTabGroupRegInfoProcess_fCallbackIns = function(...)
  local args = {
    ...
  }
  local len_exec = select("#", ...)
  for i = 1, len_exec do
    callDelegate.parameters[i + len_origin] = args[i]
  end

  local function trucall()
    callDelegate.result = callDelegate:Do(unpack(callDelegate.parameters, 1, len_origin + len_exec))
  end

  trycall(trucall)
  return callDelegate.result
end

return CommonBarRegLogic
