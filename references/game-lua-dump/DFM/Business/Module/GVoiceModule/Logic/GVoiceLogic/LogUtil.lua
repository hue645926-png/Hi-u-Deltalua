-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GVoiceLogic = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_InitVoiceEngine_Debug].<upvalue:(*no name)>
GVoiceLogic.InitVoiceEngine_Debug = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return GVoiceLogic
