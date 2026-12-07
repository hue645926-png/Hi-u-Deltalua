-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.Log
-- Debug source: @Log.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/Log.lua
-- Native chunk: module_bytecode/000032_Log.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local Log = {}
local LogContext = {}
Log.ELogSeverity = {
  Info = 1,
  Warning = 2,
  Error = 3,
  Fatal = 4
}

function Log.ArgsToString(...)
  local logText = ""
  local logArgs = {
    ...
  }
  for _, item in ipairs(logArgs) do
    logText = logText .. tostring(item)
  end
  return logText
end

function Log.Indent(str, n, bMultiline)
  n = n or 0
  bMultiline = bMultiline == nil and true or bMultiline
  str = string.rep("    ", n) .. str
  if bMultiline then
    str = string.gsub(str, "\n", [[

    ]])
  end
  return str
end

function Log.StrSplit(str, delim)
  local result = {}
  local begin = 1
  local delimPos = string.find(str, delim, begin, true)
  while delimPos do
    table.insert(result, string.sub(str, begin, delimPos - 1))
    begin = delimPos + 1
    delimPos = string.find(str, delim, begin, true)
  end
  table.insert(result, string.sub(str, begin, #str))
  return result
end

function Log.CreateLogContext(prefix, infoImpl, optWarningImpl, optErrorImpl, optFatalImpl)
  local obj = {}
  setmetatable(obj, {__index = LogContext})
  obj:Init(prefix, {
    infoImpl,
    optWarningImpl,
    optErrorImpl,
    optFatalImpl
  })
  return obj
end

function LogContext:Init(prefix, logSeverityImplTable)
  assert(logSeverityImplTable[1], "Log implementation for ELogSeverity.Info MUST be provided.")
  self.logSeverityImpl = logSeverityImplTable
  self.prefix = prefix or ""
  self.maxVerbosity = math.maxinteger
  self.minSeverity = Log.ELogSeverity.Info
  self.shouldSplitLines = true
  self.indentDepth = 0
  self.logScopes = {}
end

function LogContext:FindImplOfSeverity(severity)
  for i = severity, 1, -1 do
    if self.logSeverityImpl[i] ~= nil then
      return self.logSeverityImpl[i]
    end
  end
  return self.logSeverityImpl[1]
end

function LogContext:_DoLog(severity, verbosity, ...)
  severity = severity or Log.ELogSeverity.Info
  verbosity = verbosity or 0
  if severity < self.minSeverity then
    return
  end
  if verbosity > self.maxVerbosity then
    return
  end
  local logImpl = self:FindImplOfSeverity(severity)
  local logString = Log.ArgsToString(...)
  local logLines = self.shouldSplitLines and Log.StrSplit(logString, "\n") or {logString}
  for i, line in ipairs(logLines) do
    local addPlusMarkAfterFirstLine = 1 < i and "+" or ""
    logImpl(self.prefix .. " " .. addPlusMarkAfterFirstLine .. Log.Indent(line, self.indentDepth))
  end
end

function LogContext:Log(severity, verbosity, ...)
  self:OutputSavedScopes(severity, verbosity)
  self:_DoLog(severity, verbosity, ...)
end

function LogContext:OutputSavedScopes(severity, verbosity)
  severity = severity or Log.ELogSeverity.Info
  verbosity = verbosity or 0
  if severity < self.minSeverity then
    return
  end
  if verbosity > self.maxVerbosity then
    return
  end
  local lastOutputDoneScope = 0
  for i = #self.logScopes, 1, -1 do
    local scopeInfo = self.logScopes[i]
    if scopeInfo.outputDone then
      lastOutputDoneScope = i
      break
    end
  end
  for i = lastOutputDoneScope + 1, #self.logScopes do
    local scopeInfo = self.logScopes[i]
    scopeInfo.severity = severity
    scopeInfo.verbosity = verbosity
    self:_DoLog(severity, verbosity, "[LOG SCOPE] ", scopeInfo.scopeStr)
    scopeInfo.outputDone = true
    self.indentDepth = self.indentDepth + 1
  end
end

function LogContext:EnterScope(severity, verbosity, ...)
  local scopeStr
  if #{
    ...
  } == 0 then
    scopeStr = ""
  else
    scopeStr = Log.ArgsToString(...)
  end
  local scopeInfo = {
    severity = severity,
    verbosity = verbosity,
    scopeStr = scopeStr,
    outputDone = false
  }
  table.insert(self.logScopes, scopeInfo)
  local handle = {
    ExitScope = function()
      self:ExitScope()
    end
  }
  severity = severity or Log.ELogSeverity.Info
  verbosity = verbosity or 0
  if severity < self.minSeverity then
    return
  end
  if verbosity > self.maxVerbosity then
    return
  end
  self:OutputSavedScopes(severity, verbosity)
  return handle
end

function LogContext:ExitScope()
  if #self.logScopes == 0 then
    return
  end
  local scopeInfo = table.remove(self.logScopes, #self.logScopes)
  if scopeInfo.outputDone then
    self.indentDepth = self.indentDepth - 1
    self:Log(scopeInfo.severity, scopeInfo.verbosity, "[LOG EXIT] ", scopeInfo.scopeStr)
  end
end

function LogContext:LogCurrentScopes(severity, verbosity)
  severity = severity or Log.ELogSeverity.Info
  verbosity = verbosity or 0
  if severity < self.minSeverity then
    return
  end
  if verbosity > self.maxVerbosity then
    return
  end
  self:Log(severity, verbosity, "[SHOWING LOG SCOPES]")
  for idx, scopeInfo in ipairs(self.logScopes) do
    self:Log(severity, verbosity, "|\t " .. tostring(idx) .. "." .. (scopeInfo.scopeStr ~= "" and scopeInfo.scopeStr or "(anonymous scope)"))
  end
  self:Log(severity, verbosity, "[END LOG SCOPES]")
end

function LogContext:Info(...)
  self:Log(Log.ELogSeverity.Info, 1, ...)
end

function LogContext:Warning(...)
  self:Log(Log.ELogSeverity.Warning, 1, ...)
end

function LogContext:Error(...)
  self:Log(Log.ELogSeverity.Error, 1, ...)
end

function LogContext:Fatal(...)
  self:Log(Log.ELogSeverity.Fatal, 1, ...)
end

function LogContext:InfoScope(...)
  self:EnterScope(Log.ELogSeverity.Info, 1, ...)
end

function LogContext:WarningScope(...)
  self:EnterScope(Log.ELogSeverity.Warning, 1, ...)
end

function LogContext:ErrorScope(...)
  self:EnterScope(Log.ELogSeverity.Error, 1, ...)
end

function LogContext:FatalScope(...)
  self:EnterScope(Log.ELogSeverity.Fatal, 1, ...)
end

function LogContext:MakeLogFunc(severity, verbosity)
  return function(...)
    self:Log(severity, verbosity, ...)
  end
end

function LogContext:MakeScopeFunc(severity, verbosity)
  return function(...)
    self:EnterScope(severity, verbosity, ...)
  end
end

function LogContext:ErrIf(bError, ...)
  if bError then
    self:Error(...)
  end
end

function LogContext:WarnIf(bWarn, ...)
  if bWarn then
    self:Warning(...)
  end
end

return Log
