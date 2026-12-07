-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtocolProcessingToolClass = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:LuaSendProto].<upvalue:loginfo>
ProtocolProcessingToolClass.LuaSendProto = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:RemoveAllNtfListenerByCaller].<upvalue:logwarning>
ProtocolProcessingToolClass.RemoveAllNtfListenerByCaller = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.ProtocolProcessingToolClass][string:ProtoProcess].<upvalue:logerror>
ProtocolProcessingToolClass.ProtoProcess = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ProtocolProcessingToolClass
