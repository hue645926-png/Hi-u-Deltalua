-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LogUtil = {}

-- Original source @LogUtil.lua, lines 25-30.
-- First live path: PRIMARY._G[string:LogUtil][string:updateLogCategoryCurLevel]
LogUtil.LogUtil_updateLogCategoryCurLevel = function()
  for _, category in pairs(ELuaLogCategory) do
    local curLevel = ULuautils.GetLogCurVerbosity(category)
    LogCategoryLevelDict[category] = curLevel
  end
end

-- Original source @LogUtil.lua, lines 32-38.
-- First live path: PRIMARY._G[string:checkLogOutputLevel]
LogUtil.checkLogOutputLevel = function(category, level)
  category = setdefault(category, ELuaLogCategory.LuaTemp)
  if level <= LogCategoryLevelDict[category] then
    return true
  end
  return false
end

-- Original source @LogUtil.lua, lines 44-60.
-- First live path: PRIMARY._G[string:LogUtil][string:LogMsgBox].<upvalue:cppLogInfo>
LogUtil.LogUtil_LogMsgBox = function(logLevel, str, category)
  if string.len(str) > 1023999 then
    return
  end
  category = setdefault(category, ELuaLogCategory.LuaTemp)
  if NEED_LOG_GLOBAL then
    ULuautils.LuaLogByCategory(logLevel, str, category)
  end
end

-- Original source @LogUtil.lua, lines 62-69.
-- First live path: PRIMARY._G[string:LogUtil][string:LogByCategory].<upvalue:fastLog>.<upvalue:getLogTraceCall>
LogUtil.LogUtil_LogByCategory = function(logLevel)
  return 0
end

-- Original source @LogUtil.lua, lines 73-81.
-- First live path: PRIMARY._G[string:LogUtil][string:LogByCategory].<upvalue:fastLog>
LogUtil.LogUtil_LogByCategory__L73_81 = function(logLevel, category, ...)
  if not NEED_LOG_GLOBAL then
    return
  end
  category = setdefault(category, ELuaLogCategory.LuaTemp)
  local traceCall = getLogTraceCall(logLevel)
  ULuaLogWrapper.FastLuaLogByCategory(logLevel, category, traceCall, ...)
end

-- Original source @LogUtil.lua, lines 85-93.
-- First live path: PRIMARY._G[string:LogUtil][string:LogFormat].<upvalue:fastLogFormat>
LogUtil.LogUtil_LogFormat = function(logLevel, category, format, ...)
  if not NEED_LOG_GLOBAL then
    return
  end
  category = setdefault(category, ELuaLogCategory.LuaTemp)
  local traceCall = getLogTraceCall(logLevel)
  ULuaLogWrapper.FastLuaFormatLogByCategory(logLevel, category, traceCall, format, ...)
end

-- Original source @LogUtil.lua, lines 101-104.
-- First live path: PRIMARY._G[string:LogUtil][string:ClearLog].<upvalue:GetLuaLogPath>
LogUtil.LogUtil_ClearLog = function()
  local LogPath = FPaths.ProjectSavedDir() .. "LuaLogs/lualog.txt"
  return LogPath
end

-- Original source @LogUtil.lua, lines 106-110.
-- First live path: PRIMARY._G[string:LogUtil][string:WriteToFile]
LogUtil.LogUtil_WriteToFile = function(Str, Path)
  Path = Path or GetLuaLogPath()
end

-- Original source @LogUtil.lua, lines 117-123.
-- First live path: PRIMARY._G[string:LogUtil][string:SetBlacklist]
LogUtil.LogUtil_SetBlacklist = function(blacklist)
  for _, fileName in ipairs(blacklist) do
    local code = fileName .. ".lua"
    logFileBlacklist[code] = true
  end
end

-- Original source @LogUtil.lua, lines 132-149.
-- First live path: PRIMARY._G[string:LogUtil][string:GetCallingPosition]
LogUtil.LogUtil_GetCallingPosition = function(stacklevel)
  local cacheFuncInfo = debug.getinfo(stacklevel)
  local callPosition = string.match(cacheFuncInfo.short_src, ".*/(.*)")
  local category
  local callPositionStr = string.format("[%s : %d]", callPosition, cacheFuncInfo.currentline)
  local bInBlacklist = logFileBlacklist[callPosition] or false
  return callPositionStr, bInBlacklist, category
end

-- Original source @LogUtil.lua, lines 151-156.
-- First live path: PRIMARY._G[string:LogUtil][string:ClearLog]
LogUtil.LogUtil_ClearLog__L151_156 = function(Path)
  Path = Path or GetLuaLogPath()
end

-- Original source @LogUtil.lua, lines 160-165.
-- First live path: PRIMARY._G[string:LogUtil][string:TracebackInternal]
LogUtil.LogUtil_TracebackInternal = function()
  local str = ""
  str = str .. "*****RunningThread******:\n"
  str = str .. debug.traceback(coroutine.running(), "", 3) .. "\n"
  return str
end

-- Original source @LogUtil.lua, lines 168-181.
-- First live path: PRIMARY._G[string:LogUtil][string:CatStrForLog]
LogUtil.LogUtil_CatStrForLog = function(...)
  local str = ""
  local temp = {
    ...
  }
  local length = select("#", ...)
  for i = 1, length do
    local atom = temp[i]
    if atom ~= nil then
      str = str .. tostring(atom) .. "  "
    end
  end
  return str
end

-- Original source @LogUtil.lua, lines 186-194.
-- First live path: PRIMARY._G[string:LogUtil][string:LogScreen]
LogUtil.LogUtil_LogScreen = function(...)
  local str = LogUtil.CatStrForLog(...)
  if GetGameInstance and GetGameInstance() then
    UKismetSystemLibrary.PrintString(GetGameInstance(), str, true, true, FLinearColor.Green, 2)
  end
  str = "[" .. tostring(os.date()) .. "] " .. str
  str = str .. "\n"
  ULuautils.log(str)
end

-- Original source @LogUtil.lua, lines 198-204.
-- First live path: PRIMARY._G[string:LogUtil][string:LogMsgBox]
LogUtil.LogUtil_LogMsgBox__L198_204 = function(...)
  local str = LogUtil.CatStrForLog(...)
  local prefix = LogUtil.GetCallingPosition(4)
  cppLogInfo(ELogLevel.Error, prefix .. str)
  LogUtil.OnLogMsgBox:Invoke(str)
end

-- Original source @LogUtil.lua, lines 208-210.
-- First live path: PRIMARY._G[string:LogUtil][string:Log]
LogUtil.LogUtil_Log = function(StackLevel, LogLevel, ...)
  fastLog(LogLevel, nil, ...)
end

-- Original source @LogUtil.lua, lines 212-214.
-- First live path: PRIMARY._G[string:LogUtil][string:LogByCategory]
LogUtil.LogUtil_LogByCategory__L212_214 = function(StackLevel, LogLevel, category, ...)
  fastLog(LogLevel, category, ...)
end

-- Original source @LogUtil.lua, lines 216-218.
-- First live path: PRIMARY._G[string:LogUtil][string:LogFormat]
LogUtil.LogUtil_LogFormat__L216_218 = function(LogLevel, category, FormatStr, ...)
  fastLogFormat(LogLevel, nil, FormatStr, ...)
end

-- Original source @LogUtil.lua, lines 233-235.
-- First live path: PRIMARY._G[string:LogUtil][string:LogFatal]
LogUtil.LogUtil_LogFatal = function(...)
  LogUtil.Log(4, ELogLevel.Fatal, ...)
end

-- Original source @LogUtil.lua, lines 237-240.
-- First live path: PRIMARY._G[string:LogUtil][string:LogTraceback]
LogUtil.LogUtil_LogTraceback = function(...)
  LogUtil.Log(4, ELogLevel.Warning, ...)
  LogUtil.Log(4, ELogLevel.Warning, LogUtil.TracebackInternal())
end

-- Original source @LogUtil.lua, lines 248-274.
-- First live path: PRIMARY._G[string:LogUtil][string:LogTable]
LogUtil.LogUtil_LogTable = function(t, bTrick, stackLevel)
  if IsProfilerStart() then
    return
  end
  stackLevel = setdefault(stackLevel, 4)
  if t then
    local str = require("DFM.YxFramework.Plugin.Inspect.Inspect")(t)
    if bTrick then
      LogUtil.Log(stackLevel, ELogLevel.Log, str)
    elseif string.len(str) > 8192 then
      LogUtil.Log(stackLevel, ELogLevel.Log, "Not Allow to print large table")
    else
      LogUtil.Log(stackLevel, ELogLevel.Log, str)
    end
  else
    LogUtil.Log(4, ELogLevel.Log, "The table is nil!")
  end
end

-- Original source @LogUtil.lua, lines 283-289.
-- First live path: PRIMARY._G[string:logframe]
LogUtil.logframe = function(...)
  if VersionUtil and not VersionUtil.IsShipping() then
    LogUtil.LogByCategory(4, ELogLevel.Log, ELuaLogCategory.LuaFManager, "[DFFramework]", ...)
  else
    LogUtil.LogByCategory(4, ELogLevel.Log, ELuaLogCategory.LuaMCommonUILibrary, "[DFFramework]", ...)
  end
end

-- Original source @LogUtil.lua, lines 291-293.
-- First live path: PRIMARY._G[string:loginfo]
LogUtil.loginfo = function(...)
  LogUtil.Log(4, ELogLevel.Log, ...)
end

-- Original source @LogUtil.lua, lines 295-297.
-- First live path: PRIMARY._G[string:logwarning]
LogUtil.logwarning = function(...)
  LogUtil.Log(4, ELogLevel.Warning, ...)
end

-- Original source @LogUtil.lua, lines 299-301.
-- First live path: PRIMARY._G[string:logerror]
LogUtil.logerror = function(...)
  LogUtil.Log(4, ELogLevel.Error, ...)
end

-- Original source @LogUtil.lua, lines 303-305.
-- First live path: PRIMARY._G[string:logkey]
LogUtil.logkey = function(...)
  LogUtil.Log(4, ELogLevel.Error, "DFMKeyRouter", ...)
end

-- Original source @LogUtil.lua, lines 307-309.
-- First live path: PRIMARY._G[string:loginfoByCategory]
LogUtil.loginfoByCategory = function(category, ...)
  LogUtil.LogByCategory(4, ELogLevel.Log, category, ...)
end

-- Original source @LogUtil.lua, lines 311-313.
-- First live path: PRIMARY._G[string:logwarningByCategory]
LogUtil.logwarningByCategory = function(category, ...)
  LogUtil.LogByCategory(4, ELogLevel.Warning, category, ...)
end

-- Original source @LogUtil.lua, lines 315-317.
-- First live path: PRIMARY._G[string:logerrorByCategory]
LogUtil.logerrorByCategory = function(category, ...)
  LogUtil.LogByCategory(4, ELogLevel.Error, category, ...)
end

-- Original source @LogUtil.lua, lines 319-321.
-- First live path: PRIMARY._G[string:logstack]
LogUtil.logstack = function()
  logerror(debug.traceback())
end

-- Original source @LogUtil.lua, lines 323-325.
-- First live path: PRIMARY._G[string:logcstack]
LogUtil.logcstack = function()
  ULAI.PrintCStack()
end

-- Original source @LogUtil.lua, lines 327-330.
-- First live path: PRIMARY._G[string:logformat]
LogUtil.logformat = function(formatStr, ...)
  LogUtil.LogFormat(ELogLevel.Log, nil, formatStr, ...)
end

-- Original source @LogUtil.lua, lines 332-334.
-- First live path: PRIMARY._G[string:logformaterr]
LogUtil.logformaterr = function(formatStr, ...)
  LogUtil.LogFormat(ELogLevel.Error, nil, formatStr, ...)
end

-- Original source @LogUtil.lua, lines 336-340.
-- First live path: PRIMARY._G[string:logbox]
LogUtil.logbox = function(...)
  LogUtil.Log(4, ELogLevel.Error, ...)
  LogUtil.LogMsgBox(...)
end

-- Original source @LogUtil.lua, lines 342-344.
-- First live path: PRIMARY._G[string:logtable]
LogUtil.logtable = function(t, bTrick)
  LogUtil.LogTable(t, bTrick, 5)
end

-- Original source @LogUtil.lua, lines 346-351.
-- First live path: PRIMARY._G[string:FormatValue]
LogUtil.FormatValue = function(val)
  if type(val) == "string" then
    return string.format("%q", val)
  end
  return tostring(val)
end

-- Original source @LogUtil.lua, lines 353-374.
-- First live path: PRIMARY._G[string:_InnerFormatTable]
LogUtil.InnerFormatTable = function(t, curLayer, maxLayer, needMeta)
  if maxLayer < curLayer then
    return "<table too deep>" .. tostring(t)
  end
  local str = ""
  if type(t) == "table" then
    for k, v in pairs(t) do
      if k ~= "_meta_" or needMeta then
        local tab = string.rep("\t", curLayer)
        if type(v) == "table" then
          str = str .. tab .. string.format("[%s] = {", FormatValue(k)) .. "\n"
          str = str .. FormatTable(v, curLayer + 1, maxLayer, needMeta) .. tab .. "}\n"
        else
          str = str .. tab .. string.format("[%s] = %s", FormatValue(k), FormatValue(v)) .. ",\n"
        end
      end
    end
  else
    str = str .. tostring(t) .. "\n"
  end
  return str
end

-- Original source @LogUtil.lua, lines 376-380.
-- First live path: PRIMARY._G[string:FormatTable]
LogUtil.FormatTable = function(t, maxLayer, needMeta)
  maxLayer = maxLayer or 3
  needMeta = setdefault(needMeta, false)
  return _InnerFormatTable(t, 0, maxLayer, needMeta)
end

-- Original source @LogUtil.lua, lines 382-385.
-- First live path: PRIMARY._G[string:_LogByCategoryAndLevel]
LogUtil.LogByCategoryAndLevel = function(level, category, ...)
  LogUtil.LogByCategory(5, level, category, ...)
end

-- Original source @LogUtil.lua, lines 387-404.
-- First live path: PRIMARY._G[string:GenLocalLogFunc]
LogUtil.GenLocalLogFunc = function(category)
  local function loginfo(...)
    if checkLogOutputLevel(category, ELogLevel.Display) then
      _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
    end
  end

  local function logwarning(...)
    if checkLogOutputLevel(category, ELogLevel.Warning) then
      _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
    end
  end

  local function logerror(...)
    if checkLogOutputLevel(category, ELogLevel.Error) then
      _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
    end
  end

  return loginfo, logwarning, logerror
end

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY._G[string:Co_PreloadItemIdAndCategoryCache].<upvalue:(*no name)>
LogUtil.Co_PreloadItemIdAndCategoryCache = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.debug.registry[number:56].<upvalue:logwarning>
LogUtil.logwarning__L393_397 = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY._G[string:TryGetPort].<upvalue:logerror>
LogUtil.TryGetPort = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 418-420.
-- First live path: PRIMARY._G[string:toggleLuaLog].<upvalue:emptyfunc>
LogUtil.toggleLuaLog = function()
end

-- Original source @LogUtil.lua, lines 421-459.
-- First live path: PRIMARY._G[string:toggleLuaLog]
LogUtil.toggleLuaLog__L421_459 = function(bToggle)
  if bToggle == 1 or bToggle == true then
    bLuaLogOn = true
    loginfo = oldLogInfo
    logframe = oldLogFrame
    logwarning = oldLogWarning
    logerror = oldLogError
    LogUtil.LogTable = oldLogTable
    loginfo = oldLogInfo
    logerror = oldLogError
    lyl_ = oldLogInfo
    print = oldLogInfo
    loginfoByCategory = oldLogInfoCategory
    logwarningByCategory = oldLogWarningCategory
    logerrorByCategory = oldLogErrorCategory
    _LogByCategoryAndLevel = oldLogByCategoryAndLevel
  else
    bLuaLogOn = false
    loginfo = emptyfunc
    logframe = emptyfunc
    logwarning = emptyfunc
    logerror = emptyfunc
    LogUtil.LogTable = emptyfunc
    loginfo = emptyfunc
    logerror = emptyfunc
    lyl_ = emptyfunc
    print = emptyfunc
    loginfoByCategory = emptyfunc
    logwarningByCategory = emptyfunc
    logerrorByCategory = emptyfunc
    _LogByCategoryAndLevel = emptyfunc
  end
end

-- Original source @LogUtil.lua, lines 461-463.
-- First live path: PRIMARY._G[string:isLuaLogOn]
LogUtil.isLuaLogOn = function()
  return bLuaLogOn
end

return LogUtil
