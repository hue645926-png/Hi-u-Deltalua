-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DynamicUD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DynamicUD = {}

-- Original source @DynamicUD.lua, lines 3-9.
-- First live path: PRIMARY._G[string:MakeDynamicUDClass].<upvalue:log>
DynamicUD.MakeDynamicUDClass = function(...)
  if loginfo then
    loginfo("[DynamicUD]", ...)
  else
    print("[DynamicUD]", ...)
  end
end

-- Original source @DynamicUD.lua, lines 16-18.
-- First live path: PRIMARY._G[string:MakeDynamicUDClass].<upvalue:backupUDClass>[string:new]
DynamicUD.MakeDynamicUDClass_new = function()
  return {}
end

-- Original source @DynamicUD.lua, lines 19-19.
-- First live path: PRIMARY._G[string:MakeDynamicUDClass].<upvalue:backupUDClass>[string:allow_undefined_field]
DynamicUD.MakeDynamicUDClass_allow_undefined_field = function()
end

-- Original source @DynamicUD.lua, lines 34-42.
-- First live path: PRIMARY._G[string:OverrideClassByDynamicUD].<upvalue:overrideClassMeta>[string:__newindex]
DynamicUD.OverrideClassByDynamicUD_newindex = function(t, k, v)
  if type(k) == "string" and type(v) == "function" then
    local dynamicUDDefine = t.__dynamicUDDefine
    if dynamicUDDefine then
      dynamicUDDefine:add_func(k, v)
    end
  end
  rawset(t, k, v)
end

-- Original source @DynamicUD.lua, lines 62-65.
-- First live path: PRIMARY._G[string:EnableDynamicUD]
DynamicUD.EnableDynamicUD = function(bEnable)
  log("EnableDynamicUD", gEnableDynamicUD, bEnable)
  gEnableDynamicUD = bEnable
end

-- Original source @DynamicUD.lua, lines 67-69.
-- First live path: PRIMARY._G[string:IsDynamicUDEnabled]
DynamicUD.IsDynamicUDEnabled = function()
  return gEnableDynamicUD
end

-- Original source @DynamicUD.lua, lines 71-79.
-- First live path: PRIMARY._G[string:MakeDynamicUDClass]
DynamicUD.MakeDynamicUDClass__L71_79 = function(...)
  if not gEnableDynamicUD or not gEnableRawDynamicUD then
    log("MakeDynamicUDClass not enabled")
    return backupUDClass
  end
  local dynamicUDDefine = NewDynamicUD(...)
  dynamicUDDefine:allow_undefined_field(gEnableUndefinedField)
  return dynamicUDDefine
end

-- Original source @DynamicUD.lua, lines 81-116.
-- First live path: PRIMARY._G[string:OverrideClassByDynamicUD]
DynamicUD.OverrideClassByDynamicUD = function(class2Override, ...)
  if not gEnableDynamicUD or not gEnableOverrideClassByDynamicUD then
    log("OverrideClassByDynamicUD not enabled")
    return
  end
  assert(type(class2Override) == "table")
  assert(getmetatable(class2Override) == nil)
  local parentClass = class2Override._parentclass
  local name = class2Override._cname
  local dynamicUDDefine = NewDynamicUD(name, {
    "_has_destroy_",
    FieldType.Boolean
  }, ...)
  dynamicUDDefine:set_reserve_field("_meta_", class2Override)
  dynamicUDDefine:set_reserve_field("_cname", name)
  dynamicUDDefine:add_func_from_table(class2Override)
  dynamicUDDefine:mark_as_dfclass(true)
  dynamicUDDefine:allow_undefined_field(gEnableUndefinedField)
  class2Override.__dynamicUDDefine = dynamicUDDefine
  setmetatable(class2Override, overrideClassMeta)

  function class2Override:New(...)
    local ins = dynamicUDDefine:new(...)
    return ins
  end

  class2Override.NewIns = class2Override.New
  log(string.format("OverrideClassByDynamicUD UDDefine=%s Class2Override=%s", dynamicUDDefine, class2Override._cname))
  return class2Override
end

return DynamicUD
