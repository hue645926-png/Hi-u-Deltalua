-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaErrorTipsTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaErrorTipsTool = {}

-- Original source @LuaErrorTipsTool.lua, lines 21-23.
-- First live path: PRIMARY._G[string:xpcall_err_handle_lua].<upvalue:fShouldAttachLog>.<upvalue:fCheckErrHasReportWithLog>
LuaErrorTipsTool.xpcall_err_handle_lua = function(err)
  return luaErrSet_AttachLog[err] ~= nil
end

-- Original source @LuaErrorTipsTool.lua, lines 25-30.
-- First live path: PRIMARY._G[string:xpcall_err_handle_lua].<upvalue:fRecordErrHasReportWithLog>
LuaErrorTipsTool.xpcall_err_handle_lua__L25_30 = function(err)
  luaErrSet_AttachLog[err] = true
  local t = table.keys(luaErrSet_AttachLog)
  Facade.ConfigManager:SetArray(LUA_ERROR_SET_ATTACH_LOG_KEY, t)
end

-- Original source @LuaErrorTipsTool.lua, lines 32-58.
-- First live path: PRIMARY._G[string:xpcall_err_handle_lua].<upvalue:fShouldAttachLog>
LuaErrorTipsTool.xpcall_err_handle_lua__L32_58 = function(err)
  if not bGlobalAttachLog or not bShouldAttachLog then
    return false
  end
  local uiManager = Facade.UIManager
  if not uiManager then
    return false
  end
  if uiManager:GetIsLowMemoryState() then
    return false
  end
  local gameFlowManager = Facade.GameFlowManager
  if not gameFlowManager then
    return false
  end
  if not gameFlowManager:CheckIsInFrontEnd() then
    return false
  end
  if fCheckErrHasReportWithLog(err) then
    return false
  end
  return true
end

-- Original source @LuaErrorTipsTool.lua, lines 60-77.
-- First live path: PRIMARY._G[string:InitLuaErrorReport]
LuaErrorTipsTool.InitLuaErrorReport = function()
  local bAttachLog = Facade.ConfigManager:GetBoolean(LUA_ERROR_ATTACH_LOG_KEY)
  if bAttachLog == nil then
    local rand = math.random(1, LUA_ERROR_ATTACH_LOG_PERCENT)
    logframe(string.format("InitLuaErrorReport rand=%d percent=%d", rand, LUA_ERROR_ATTACH_LOG_PERCENT))
    bAttachLog = rand == 1
  end
  if bDebugAllaysReportLuaError then
    bAttachLog = true
  end
  logframe("InitLuaErrorReport bAttachLog", bAttachLog)
  bShouldAttachLog = bAttachLog
  if bShouldAttachLog then
    luaErrSet_AttachLog = Facade.ConfigManager:GetArray(LUA_ERROR_SET_ATTACH_LOG_KEY, {})
    logframe(string.format("InitLuaErrorReport luaErrSet_AttachLog size=%d", #luaErrSet_AttachLog))
  end
end

-- Original source @LuaErrorTipsTool.lua, lines 79-109.
-- First live path: PRIMARY._G[string:xpcall_err_handle_lua]
LuaErrorTipsTool.xpcall_err_handle_lua__L79_109 = function(err, stack)
  stack = stack or CallDebugTraceBack(coroutine.running(), err, 2)
  local errStackLog = stack
  if logerror then
    logerror("LUA:ERROR " .. errStackLog)
  else
    print("LUA:ERROR " .. errStackLog)
  end
  if not bLuaShutingDown and not luaErrSet[err] then
    luaErrSet[err] = true
    local bAttachLog = fShouldAttachLog(err)
    if bAttachLog then
      fRecordErrHasReportWithLog(err)
    end
    UDFMCrashSight.ReportLuaException(stack, bAttachLog)
    if ULuaExtension.GetLuaErrTipsFlag() then
      ULuaExtension.LuaErrTipsWithoutFrameWork(errStackLog)
    end
  end
end

return LuaErrorTipsTool
