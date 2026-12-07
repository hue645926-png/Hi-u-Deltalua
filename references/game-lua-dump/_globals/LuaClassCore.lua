-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaClassCore.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaClassCore = {}

-- Original source @LuaClassCore.lua, lines 52-86.
-- First live path: PRIMARY._G[string:class]
LuaClassCore.class = function(classname, super, use_vtbl_lookup)
  assert(super)
  local cls = {
    __index = __index,
    __gc = __gc,
    __ismeta = true,
    _parentclass = super,
    _cname = classname or "DefaultClass"
  }
  cls._meta_ = cls
  use_vtbl_lookup = setdefault(use_vtbl_lookup, false)
  local actual_use_vtbl = use_vtbl_lookup
  if super then
    local super_vtbl = getmetatable(super)
    if super_vtbl and super_vtbl.__index == class_vtbl_index then
      actual_use_vtbl = true
    end
  end
  actual_use_vtbl = G_ENABLE_VTBL_LOOKUP and actual_use_vtbl
  if actual_use_vtbl then
    local cls_vtbl = {}
    cls_vtbl.__index = class_vtbl_index
    setmetatable(cls, cls_vtbl)
  else
    addfunc(cls, super)
  end
  cls.__vtbl_lookup = actual_use_vtbl
  return cls
end

-- Original source @LuaClassCore.lua, lines 88-90.
-- First live path: PRIMARY._G[string:class_super]
LuaClassCore.class_super = function(t)
  return rawget(t, "_parentclass")
end

-- Original source @LuaClassCore.lua, lines 105-111.
-- First live path: PRIMARY._G[string:singleton]
LuaClassCore.singleton = function(singletonname, super)
  if not super then
    return class(singletonname, LuaSingleton)
  else
    return class(singletonname, super)
  end
end

-- Original source @LuaClassCore.lua, lines 117-123.
-- First live path: PRIMARY._G[string:ui]
LuaClassCore.ui = function(uiname, super)
  if not super then
    return class(uiname, require("DFM.YxFramework.Managers.UI.LuaUIBaseView"), true)
  else
    return class(uiname, super, true)
  end
end

-- Original source @LuaClassCore.lua, lines 126-132.
-- First live path: PRIMARY._G[string:hud]
LuaClassCore.hud = function(uiname, super)
  if not super then
    return class(uiname, require("DFM.YxFramework.Managers.UI.Layer.HUD.LuaUIHUDBaseView"), true)
  else
    return class(uiname, super, true)
  end
end

-- Original source @LuaClassCore.lua, lines 135-141.
-- First live path: PRIMARY._G[string:hudimp]
LuaClassCore.hudimp = function(uiname, super)
  if not super then
    return class(uiname, require("DFM.YxFramework.Managers.UI.Layer.HUD.LuaHUDView"), true)
  else
    return class(uiname, super, true)
  end
end

-- Original source @LuaClassCore.lua, lines 146-152.
-- First live path: PRIMARY._G[string:cpp]
LuaClassCore.cpp = function(cppobjectname, super)
  if not super then
    return class(cppobjectname, LuaCppObject)
  else
    return class(cppobjectname, super)
  end
end

-- Original source @LuaClassCore.lua, lines 158-178.
-- First live path: PRIMARY._G[string:node]
LuaClassCore.node = function(nodename, super)
  local nodeCls = {}
  nodeCls.__index = __index
  nodeCls.__gc = __gcForTable
  nodeCls.__ismeta = true
  nodeCls._parentclass = super
  nodeCls._cname = "DefaultNodeClass"
  nodeCls._meta_ = nodeCls
  addfunc(nodeCls, super)
  return nodeCls
end

-- Original source @LuaClassCore.lua, lines 188-190.
-- First live path: PRIMARY._G[string:updateErrorHandleCache]
LuaClassCore.updateErrorHandleCache = function()
  errorHandler = slua.getErrorHandler()
end

-- Original source @LuaClassCore.lua, lines 192-194.
-- First live path: PRIMARY._G[string:trycall]
LuaClassCore.trycall = function(f, ...)
  return xpcall(f, errorHandler, ...)
end

-- Original source @LuaClassCore.lua, lines 196-207.
-- First live path: PRIMARY._G[string:safecall]
LuaClassCore.safecall = function(func, target, ...)
  if func and type(func) == "function" then
    if target and type(target) == "table" then
      return func(target, ...)
    else
      return func(...)
    end
  else
    logframe("safecall() func isnt valid!" .. tostring(func))
  end
  return nil
end

-- Original source @LuaClassCore.lua, lines 209-239.
-- First live path: PRIMARY._G[string:inspectlocal]
LuaClassCore.inspectlocal = function(layer)
  local thread = coroutine.running()
  local output = ""
  local i = 1
  local name, value, valueType, valueInfo
  while true do
    name, value = debug.getlocal(thread, layer + 2, i)
    if not value or name == "(*temporary)" then
      break
    end
    local valueType = type(value)
    valueInfo = tostring(value)
    if valueType == "table" and value._cname then
      valueInfo = string.format("%s(%s)", valueInfo, value._cname)
    else
      if valueType == "function" then
        local funcInfo = debug.getinfo(value)
        valueInfo = string.format("%s(%s)", valueInfo, funcInfo.source .. ":" .. funcInfo.linedefined)
      else
      end
    end
    output = output .. string.format("[Local Variable %d] Name: %s, Value: %s\n", i, name, valueInfo)
    i = i + 1
  end
  return output
end

-- Original source @LuaClassCore.lua, lines 241-245.
-- First live path: PRIMARY._G[string:assertlog]
LuaClassCore.assertlog = function(v, ...)
  if not v then
    logbox(...)
  end
end

-- Original source @LuaClassCore.lua, lines 248-257.
-- First live path: PRIMARY._G[string:makeweak].<upvalue:weakmeta>[string:__index]
LuaClassCore.makeweak_index = function(t, k)
  local ins = rawget(t, "__ins_data__")
  if isvalid(ins) then
    return ins[k]
  else
    logerror("[ ReObject Debug ]======================You are trying to access a lua weak ptr that has been freed, please check.")
    LogUtil.LogTraceback()
    return nil
  end
end

-- Original source @LuaClassCore.lua, lines 258-266.
-- First live path: PRIMARY._G[string:makeweak].<upvalue:weakmeta>[string:__newindex]
LuaClassCore.makeweak_newindex = function(t, k, v)
  local ins = rawget(t, "__ins_data__")
  if isvalid(ins) then
    ins[k] = v
  else
    logerror("[ ReObject Debug ]======================You are trying to access a lua weak ptr that has been freed, please check.")
    LogUtil.LogTraceback()
  end
end

-- Original source @LuaClassCore.lua, lines 275-277.
-- First live path: PRIMARY._G[string:makeweak]
LuaClassCore.makeweak = function(ins)
  return setmetatable({__ins_data__ = ins}, weakmeta)
end

-- Original source @LuaClassCore.lua, lines 282-288.
-- First live path: PRIMARY._G[string:getfromweak]
LuaClassCore.getfromweak = function(weak)
  if weak then
    return rawget(weak, "__ins_data__")
  else
    return nil
  end
end

-- Original source @LuaClassCore.lua, lines 290-316.
-- First live path: PRIMARY._G[string:makerecycle]
LuaClassCore.makerecycle = function(ins)
  return setmetatable({
    __ins_data__ = ins,
    gid = rawget(ins, "_re_gid_")
  }, {
    __index = function(t, k)
      local ins = rawget(t, "__ins_data__")
      if ins and rawget(t, "gid") == rawget(ins, "_re_gid_") then
        return ins[k]
      else
        logerror("[ ReObject Debug ]======================You are trying to access a lua var that has been recycled, please check.")
        if k ~= "Release" then
          return nil
        else
          return releaserecycle
        end
      end
    end,
    __newindex = function(t, k, v)
      local ins = rawget(t, "__ins_data__")
      if ins and rawget(t, "gid") == rawget(ins, "_re_gid_") then
        ins[k] = v
      else
        logerror("[ ReObject Debug ]======================You are trying to access a lua var that has been recycled, please check.")
      end
    end
  })
end

-- Original source @LuaClassCore.lua, lines 318-329.
-- First live path: PRIMARY._G[string:getfromrecycle]
LuaClassCore.getfromrecycle = function(recycle)
  if recycle and type(recycle) == "table" then
    local ins = rawget(recycle, "__ins_data__")
    if ins and rawget(recycle, "gid") == rawget(ins, "_re_gid_") then
      return ins
    else
      return nil
    end
  else
    return nil
  end
end

-- Original source @LuaClassCore.lua, lines 331-334.
-- First live path: PRIMARY._G[string:releaserecycle]
LuaClassCore.releaserecycle = function(recycle)
  logwarning("releaserecycle not release")
  recycle = nil
end

-- Original source @LuaClassCore.lua, lines 336-341.
-- First live path: PRIMARY._G[string:reload]
LuaClassCore.reload = function(modname)
  if package.loaded[modname] then
    package.loaded[modname] = nil
  end
  return require(modname)
end

-- Original source @LuaClassCore.lua, lines 343-348.
-- First live path: PRIMARY._G[string:releaseobject]
LuaClassCore.releaseobject = function(object)
  if type(object) ~= GlobalStr.TABLE then
    return
  end
  safecall(object.Release, object)
end

-- Original source @LuaClassCore.lua, lines 350-361.
-- First live path: PRIMARY._G[string:releaseevts]
LuaClassCore.releaseevts = function(evtTable)
  if evtTable and type(evtTable) == GlobalStr.TABLE then
    for k, v in pairs(evtTable) do
      if type(v) == GlobalStr.TABLE and v._cname and v._cname == "LuaEvent" then
        if v._cname == "LuaEvent" then
          v:RemoveAllListener()
        end
        v:Release()
      end
    end
  end
end

-- Original source @LuaClassCore.lua, lines 363-371.
-- First live path: PRIMARY._G[string:tablecleararray]
LuaClassCore.tablecleararray = function(t)
  if t == nil then
    return
  end
  local count = #t
  for i = count, 1, -1 do
    t[i] = nil
  end
end

-- Original source @LuaClassCore.lua, lines 373-378.
-- First live path: PRIMARY._G[string:safesetactive]
LuaClassCore.safesetactive = function(uiInstance, bActive, activeState, deactiveState)
  if uiInstance == nil then
    return
  end
  uiInstance:SetActive(bActive, activeState, deactiveState)
end

-- Original source @LuaClassCore.lua, lines 380-384.
-- First live path: PRIMARY._G[string:allocweaktable]
LuaClassCore.allocweaktable = function()
  local weaktable = {}
  setmetatable(weaktable, weakmeta_kv)
  return weaktable
end

return LuaClassCore
