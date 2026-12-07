-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaDebugTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaDebugTool = {}

-- Original source @LuaDebugTool.lua, lines 4-6.
-- First live path: PRIMARY._G[string:debug_replacefunc].<upvalue:log>
LuaDebugTool.debug_replacefunc = function(...)
  logerror("[LUA DEBUG]", ...)
end

-- Original source @LuaDebugTool.lua, lines 8-10.
-- First live path: PRIMARY._G[string:debug_replacefunc].<upvalue:logtraceback>
LuaDebugTool.debug_replacefunc__L8_10 = function(level)
  log(debug.traceback(coroutine.running(), "", level + 1))
end

-- Original source @LuaDebugTool.lua, lines 12-20.
-- First live path: PRIMARY._G[string:debug_autolog].<upvalue:logcall>
LuaDebugTool.debug_autolog = function(self, funcName, func, ...)
  if type(self) == "table" and self[funcName] == func then
    log(self._cname, "Call", funcName, ...)
  else
    log("Call", funcName, self, ...)
  end
end

-- Original source @LuaDebugTool.lua, lines 22-30.
-- First live path: PRIMARY._G[string:debug_autolog].<upvalue:logreturn>
LuaDebugTool.debug_autolog__L22_30 = function(self, funcName, func, ...)
  if type(self) == "table" and self[funcName] == func then
    log(self._cname, "Return", funcName, ...)
  else
    log("Return", funcName, self, ...)
  end
end

-- Original source @LuaDebugTool.lua, lines 33-61.
-- First live path: PRIMARY._G[string:debug_replacefunc].<upvalue:travel_G_replace_function>
LuaDebugTool.debug_replacefunc__L33_61 = function(mapping)
  local visited = {}

  local function f(t)
    if type(t) ~= "function" and type(t) ~= "table" or visited[t] or protection[t] then
      return
    end
    visited[t] = true
    if type(t) == "table" then
      local changeIndexs = {}
      if t ~= nil then
        for k, v in pairs(t) do
          f(k)
          f(v)
          if type(v) == "function" then
            local map = mapping[v]
            if map then
              t[k] = map
            end
          end
        end
      end
    end
  end

  f(_G)
  local registryTable = debug.getregistry()
  f(registryTable)
end

-- Original source @LuaDebugTool.lua, lines 63-91.
-- First live path: PRIMARY._G[string:debug_getbyclass].<upvalue:travel_G_find_value_by_condtion>
LuaDebugTool.debug_getbyclass = function(fCondition)
  local found = {}
  local visited = {}

  local function f(t)
    if type(t) ~= "function" and type(t) ~= "table" or visited[t] or protection[t] then
      return
    end
    visited[t] = true
    if type(t) == "table" then
      local changeIndexs = {}
      if t ~= nil then
        for k, v in pairs(t) do
          f(k)
          f(v)
          if fCondition(v) and not found[v] then
            found[v] = true
          end
        end
      end
    end
  end

  f(_G)
  local registryTable = debug.getregistry()
  f(registryTable)
  return table.keys(found)
end

-- Original source @LuaDebugTool.lua, lines 93-109.
-- First live path: PRIMARY._G[string:debug_replacefunc].<upvalue:check_is_parent_func>
LuaDebugTool.debug_replacefunc__L93_109 = function(cls, func)
  local parent = cls._parentclass
  if not parent then
    return false
  end
  if cls ~= parent then
    for k, v in pairs(parent) do
      if v == func then
        return true
      end
    end
  end
  return false
end

-- Original source @LuaDebugTool.lua, lines 113-119.
-- First live path: PRIMARY._G[string:debug_luapanda]
LuaDebugTool.debug_luapanda = function(on)
  if on then
    require("DFM.YxFramework.Plugin.LuaPanda.LuaPanda").start("127.0.0.1", 8818)
  else
    require("DFM.YxFramework.Plugin.LuaPanda.LuaPanda").stopAttach()
  end
end

-- Original source @LuaDebugTool.lua, lines 121-127.
-- First live path: PRIMARY._G[string:debug_luapanda_with_host]
LuaDebugTool.debug_luapanda_with_host = function(on, host, port)
  if on then
    require("DFM.YxFramework.Plugin.LuaPanda.LuaPanda").start(host, port)
  else
    require("DFM.YxFramework.Plugin.LuaPanda.LuaPanda").stopAttach()
  end
end

-- Original source @LuaDebugTool.lua, lines 129-135.
-- First live path: PRIMARY._G[string:debug_luapanda_as_server]
LuaDebugTool.debug_luapanda_as_server = function(on)
  if on then
    require("DFM.YxFramework.Plugin.LuaPanda.LuaPanda").startServer("0.0.0.0", 8818)
  else
    require("DFM.YxFramework.Plugin.LuaPanda.LuaPanda").stopAttach()
  end
end

-- Original source @LuaDebugTool.lua, lines 137-209.
-- First live path: PRIMARY._G[string:debug_autolog]
LuaDebugTool.debug_autolog__L137_209 = function(cls, funcList, bTraceback)
  bTraceback = setdefault("bTraceback", true)
  if type(cls) ~= "table" then
    return
  end
  if not funcList then
    return
  end
  local cache = auto_log_cache[cls]
  if not cache then
    auto_log_cache[cls] = {}
    cache = auto_log_cache[cls]
  end
  local mapping = {}
  for _, funcName in ipairs(funcList) do
    if cache[funcName] then
    else
      cache[funcName] = true
      local fOld = cls[funcName]
      if fOld then
        if check_is_parent_func(cls, fOld) then
          local function fWrap(self, ...)
            if self == cls or self._meta_ == cls then
              logcall(self, funcName, fWrap, ...)
              
              if bTraceback then
                logtraceback(2)
              end
              local a, b, c = fOld(self, ...)
              logreturn(self, funcName, fWrap, a, b, c)
              return a, b, c
            else
              return fOld(self, ...)
            end
          end
          
          cls[funcName] = fWrap
        else
          local function fWrap(self, ...)
            logcall(self, funcName, fWrap, ...)
            
            if bTraceback then
              logtraceback(2)
            end
            local a, b, c = fOld(self, ...)
            logreturn(self, funcName, fWrap, a, b, c)
            return a, b, c
          end
          
          cls[funcName] = fWrap
        end
        mapping[fOld] = cls[funcName]
      else
        do
          local function fWrap(self, ...)
            logcall(self, funcName, fWrap, ...)
            
            if bTraceback then
              logtraceback(2)
            end
            local func = self:GetCppInst()[funcName]
            local a, b, c = func(self, ...)
            logreturn(self, funcName, fWrap, a, b, c)
            return a, b, c
          end
          
          cls[funcName] = fWrap
        end
      end
    end
  end
  travel_G_replace_function(mapping)
end

-- Original source @LuaDebugTool.lua, lines 213-279.
-- First live path: PRIMARY._G[string:debug_replacefunc]
LuaDebugTool.debug_replacefunc__L213_279 = function(cls, funcName, fNew, bTraceback)
  bTraceback = setdefault("bTraceback", true)
  local cache = replace_cache[cls]
  if not cache then
    replace_cache[cls] = {}
    cache = replace_cache[cls]
    protection[cache] = true
  end
  local fOld = cls[funcName]
  local fRealOld = fOld
  local bHasReplace = false
  for old, new in pairs(cache) do
    if new == fOld then
      bHasReplace = true
      fRealOld = old
      cache[fRealOld] = nil
      break
    end
  end
  local mapping = {}
  if check_is_parent_func(cls, fOld) then
    local function fWrapNew(self, ...)
      if self == cls or self._meta_ == cls then
        if bTraceback then
          logtraceback(2)
        end
        return fNew(self, ...)
      else
        return fOld(self, ...)
      end
    end
    
    mapping[fOld] = fWrapNew
    cache[fRealOld] = fWrapNew
  else
    local function fWrapNew(self, ...)
      if bTraceback then
        logtraceback(2)
      end
      return fNew(self, ...)
    end
    
    mapping[fOld] = fWrapNew
    cache[fRealOld] = fWrapNew
  end
  if bHasReplace then
    local thread = coroutine.running()
    for i = 1, math.huge do
      local n, v = debug.getlocal(thread, 2, i)
      if not n then
        break
      end
      if v == fOld then
        log("RealOld", fRealOld)
        debug.setlocal(thread, 2, i, fRealOld)
      end
    end
  end
  travel_G_replace_function(mapping)
end

-- Original source @LuaDebugTool.lua, lines 281-302.
-- First live path: PRIMARY._G[string:debug_getbyclass]
LuaDebugTool.debug_getbyclass__L281_302 = function(cls)
  if type(cls) == "table" then
  elseif type(cls) == "string" then
    local function fFindClsByName(v)
      return type(v) == "table" and rawget(v, "__ismeta") == true and rawget(v, "_cname") == cls
    end
    
    local clss = travel_G_find_value_by_condtion(fFindClsByName)
    if #clss == 1 then
      cls = clss[1]
    else
      return
    end
  else
    return
  end

  local function fCondition(v)
    return type(v) == "table" and rawget(v, "_meta_") == cls
  end

  return travel_G_find_value_by_condtion(fCondition)
end

-- Original source @LuaDebugTool.lua, lines 304-329.
-- First live path: PRIMARY._G[string:debug_auto_cpp_func_stack]
LuaDebugTool.debug_auto_cpp_func_stack = function(moduleName, clsName, funcName, bPrintStack, bShowTipWhenCall)
  bPrintStack = setdefault(bPrintStack, false)
  bShowTipWhenCall = setdefault(bShowTipWhenCall, false)
  local flag = 3
  local stubFuncName = string.format("%s_%s_%s", moduleName, clsName, funcName)
  _G[stubFuncName] = function(...)
    local txt = string.format("%s is called!!! Params: ", stubFuncName)
    local params = {
      ...
    }
    for i, v in ipairs(params) do
      txt = txt .. string.format("%d:%s ", i, tostring(v))
    end
    log(txt)
    if bPrintStack then
      logcstack()
      logstack()
    end
    if bShowTipWhenCall then
      Module.CommonTips:ShowSimpleTip(txt)
    end
  end
  local UMetaDorianManager = import("MetaDorianManager")
  UMetaDorianManager.AddHotfixFunction(moduleName, string.format("%s::%s", clsName, funcName), flag)
end

-- Original source @LuaDebugTool.lua, lines 331-341.
-- First live path: PRIMARY._G[string:debug_getupvalue_by_name]
LuaDebugTool.debug_getupvalue_by_name = function(f, name)
  assert(type(f) == "function" and type(name) == "string")
  for i = 1, math.maxinteger do
    local k, v = debug.getupvalue(f, i)
    if not k then
      break
    end
    if k == name then
      return v
    end
  end
  return nil
end

-- Original source @LuaDebugTool.lua, lines 343-354.
-- First live path: PRIMARY._G[string:debug_setupvalue_by_name]
LuaDebugTool.debug_setupvalue_by_name = function(f, name, value)
  assert(type(f) == "function" and type(name) == "string")
  for i = 1, math.maxinteger do
    local k, v = debug.getupvalue(f, i)
    if not k then
      break
    end
    if k == name then
      debug.setupvalue(f, i, value)
      break
    end
  end
end

-- Original source @LuaDebugTool.lua, lines 356-387.
-- First live path: PRIMARY._G[string:debug_autolog_test]
LuaDebugTool.debug_autolog_test = function()
  local cls = require("DFM.Business.Module.ChatModule.UI.ChatMsgWidget")
  local list = {
    "Test",
    "OnShow",
    "OnClose",
    "RegisterCppSubSystemDelegate",
    "UnRegisterCppSubSystemDelegate",
    "_OnRefreshSelectMsgState",
    "_OnGameHUDStateChanged"
  }
  debug_autolog(cls, list, true)
  local cls2 = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
  local list2 = {
    "CheckRunWarehouseLogic"
  }
  debug_autolog(cls2, list2, true)
  local cls = require("DFM.Business.Module.ChatModule.UI.ChatMsgWidget")
  local fOld = cls.OnShow

  local function fNew(self)
    log("Call New Function", self)
    fOld(self)
    log("Hello World.")
  end

  debug_replacefunc(cls, "OnShow", fNew, true)
  local cls = require("DFM.Business.Module.ChatModule.UI.ChatMsgWidget")
  local uis = debug_getbyclass(cls)
  local ui = uis[1]
  log(ui)
  local uis = debug_getbyclass("ChatMsgWidget")
  local ui = uis[1]
  log(ui)
end

return LuaDebugTool
