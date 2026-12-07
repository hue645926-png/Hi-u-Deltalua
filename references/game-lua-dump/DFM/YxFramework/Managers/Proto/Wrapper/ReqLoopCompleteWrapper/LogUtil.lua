-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReqLoopCompleteWrapper = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper][string:_OnCompleteWrapperHandleReqLoop].<upvalue:loginfo>
ReqLoopCompleteWrapper.OnCompleteWrapperHandleReqLoop = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper][string:LoopRequest].<upvalue:logwarning>
ReqLoopCompleteWrapper.LoopRequest = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return ReqLoopCompleteWrapper
