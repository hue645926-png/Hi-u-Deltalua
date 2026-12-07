-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MossModule.UI.MossMainPanel
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossMainPanel = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:ResetAutoChatTimer].<upvalue:loginfo>
MossMainPanel.ResetAutoChatTimer = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossMainPanel][string:_OnMossCantAnswerPlayEnd].<upvalue:logerror>
MossMainPanel.OnMossCantAnswerPlayEnd = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return MossMainPanel
