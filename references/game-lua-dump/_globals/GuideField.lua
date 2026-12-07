-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GuideField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideField = {}

-- Original source @GuideField.lua, lines 41-41.
-- First live path: PRIMARY._G[string:Module][string:Guide][string:Field][string:LastDsRoomIdOnDeathDamageInfoView][string:Get]
GuideField.Field_LastDsRoomIdOnDeathDamageInfoView_Get = function(obj)
  return obj._value
end

-- Original source @GuideField.lua, lines 42-42.
-- First live path: PRIMARY._G[string:Module][string:Guide][string:Field][string:LastDsRoomIdOnDeathDamageInfoView][string:Set]
GuideField.Field_LastDsRoomIdOnDeathDamageInfoView_Set = function(obj, value)
  obj._value = value
end

-- Original source @GuideField.lua, lines 43-43.
-- First live path: PRIMARY._G[string:Module][string:Guide][string:Field][string:LastDsRoomIdOnDeathDamageInfoView][string:Reset]
GuideField.Field_LastDsRoomIdOnDeathDamageInfoView_Reset = function(obj)
  obj._value = type(default) == "table" and simpleclone(default) or default
end

-- Original source @GuideField.lua, lines 58-58.
-- First live path: PRIMARY._G[string:Module][string:Guide][string:Field][string:ClientSkipGuides][string:Get]
GuideField.Field_ClientSkipGuides_Get = function(obj, key)
  return obj._value[key]
end

-- Original source @GuideField.lua, lines 59-59.
-- First live path: PRIMARY._G[string:Module][string:Guide][string:Field][string:ClientSkipGuides][string:Set]
GuideField.Field_ClientSkipGuides_Set = function(obj, key, value)
  obj._value[key] = value
end

-- Original source @GuideField.lua, lines 60-60.
-- First live path: PRIMARY._G[string:Module][string:Guide][string:Field][string:ClientSkipGuides][string:Reset]
GuideField.Field_ClientSkipGuides_Reset = function(obj)
  obj._value = simpleclone(default)
end

return GuideField
