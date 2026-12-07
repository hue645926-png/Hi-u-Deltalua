-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GVoiceModule.Logic.GVoiceUILogic
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GVoiceUILogic = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceUILogic][string:UpdatePanelPosition].<upvalue:log>.<upvalue:loginfo>
GVoiceUILogic.UpdatePanelPosition = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return GVoiceUILogic
