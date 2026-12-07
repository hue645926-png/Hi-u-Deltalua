-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @Singleton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Singleton = {}

-- Original source @Singleton.lua, lines 6-12.
-- First live path: PRIMARY._G[string:Singleton][string:Ins]
Singleton.Singleton_Ins = function(self, ...)
  local meta = self._meta_
  if meta._ins == nil then
    meta._ins = setmetatable({}, self)
  end
  return meta._ins
end

-- Original source @Singleton.lua, lines 20-32.
-- First live path: PRIMARY._G[string:Singleton][string:Get]
Singleton.Singleton_Get = function(self, ...)
  local meta = self._meta_
  if rawget(meta, "_ins") == nil then
    local ins = setmetatable({}, self)
    rawset(ins, "_meta_", self)
    rawset(ins, "_has_destroy_", false)
    rawset(ins, "_cname", self._cname)
    rawset(meta, "_ins", ins)
    ins:Initialize(...)
  end
  return meta._ins
end

-- Original source @Singleton.lua, lines 34-36.
-- First live path: PRIMARY._G[string:Singleton][string:GetRaw]
Singleton.Singleton_GetRaw = function(self)
  return rawget(self._meta_, "_ins")
end

-- Original source @Singleton.lua, lines 40-50.
-- First live path: PRIMARY._G[string:Singleton][string:Release]
Singleton.Singleton_Release = function(self, ...)
  if self:IsRelease() then
    return
  end
  local meta = self._meta_
  if rawget(meta, "_ins") then
    intern_destroy(meta, meta._ins, ...)
    rawset(meta, "_ins", nil)
    rawset(meta, "_has_destroy_", true)
  end
end

-- Original source @Singleton.lua, lines 52-54.
-- First live path: PRIMARY._G[string:Singleton][string:Destroy]
Singleton.Singleton_Destroy = function(self)
  rawset(self, "_has_destroy_", true)
end

return Singleton
