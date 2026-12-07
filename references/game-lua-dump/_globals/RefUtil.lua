-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @RefUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RefUtil = {}

-- Original source @RefUtil.lua, lines 7-9.
-- First live path: PRIMARY._G[string:__RefUtil][string:DebugCheck_CppInstReleased].<upvalue:error>
RefUtil.RefUtil_DebugCheck_CppInstReleased = function(...)
  logerror("RefUtil", ...)
end

-- Original source @RefUtil.lua, lines 11-21.
-- First live path: PRIMARY._G[string:__RefUtil][string:AddRef]
RefUtil.RefUtil_AddRef = function(obj)
  if type(obj) == "table" then
    obj = rawget(obj, "__cppinst")
  end
  if obj then
    slua.addRef(obj)
    FLuaSimpleBind.DynamicUnrefLuaTable(obj)
  end
end

-- Original source @RefUtil.lua, lines 23-31.
-- First live path: PRIMARY._G[string:__RefUtil][string:RemoveRef]
RefUtil.RefUtil_RemoveRef = function(obj)
  if type(obj) == "table" then
    obj = rawget(obj, "__cppinst")
  end
  if obj then
    slua.removeRef(obj)
  end
end

-- Original source @RefUtil.lua, lines 33-43.
-- First live path: PRIMARY._G[string:__RefUtil][string:HasRef]
RefUtil.RefUtil_HasRef = function(obj)
  if type(obj) == "table" then
    obj = rawget(obj, "__cppinst")
  end
  if obj then
    return slua.hasRef(obj)
  end
  return false
end

-- Original source @RefUtil.lua, lines 45-47.
-- First live path: PRIMARY._G[string:__RefUtil][string:DumpRef]
RefUtil.RefUtil_DumpRef = function()
  slua.dumpRef()
end

-- Original source @RefUtil.lua, lines 49-51.
-- First live path: PRIMARY._G[string:__RefUtil][string:DumpUIRef]
RefUtil.RefUtil_DumpUIRef = function()
  slua.dumpUIRef()
end

-- Original source @RefUtil.lua, lines 53-68.
-- First live path: PRIMARY._G[string:__RefUtil][string:DebugCheck_CppInstReleased]
RefUtil.RefUtil_DebugCheck_CppInstReleased__L53_68 = function(ui, bPauseInDebug)
  if ui.__cppinst and not isvalid(ui.__cppinst) then
    local errorMsg = string.format("RefUtil.DebugCheck_CppInstReleased ui(%s) exists but cppinst destroyed.", rawget(ui, "_debugName") or "null")
    error(errorMsg)
    Module.CommonTips:ShowSimpleTip(errorMsg)
    if LuaPanda and bPauseInDebug then
      LuaPanda.BP()
    end
    return true
  end
  return false
end

return RefUtil
