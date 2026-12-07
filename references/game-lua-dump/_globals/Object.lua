-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @Object.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Object = {}

-- Original source @Object.lua, lines 15-28.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:IsChildOf]
Object.AirbrushView_Attributeri_IsChildOf = function(self, parent)
  if rawget(self, "_meta_") == nil then
    return false
  end
  local direct_parent = self:Super()
  if direct_parent == parent then
    return true
  elseif direct_parent then
    return direct_parent:IsChildOf(parent)
  else
    return false
  end
end

-- Original source @Object.lua, lines 31-34.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:Super]
Object.AirbrushView_Attributeri_Super = function(self)
  local meta = self._meta_
  return meta and meta._parentclass
end

-- Original source @Object.lua, lines 37-40.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:Class]
Object.AirbrushView_Attributeri_Class = function(self)
  local meta = self._meta_
  return meta
end

-- Original source @Object.lua, lines 42-45.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:ClassName]
Object.AirbrushView_Attributeri_ClassName = function(self)
  local meta = self._meta_
  return meta:ToString()
end

-- Original source @Object.lua, lines 47-49.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:ToString]
Object.AirbrushView_Attributeri_ToString = function(self)
  return self._cname
end

-- Original source @Object.lua, lines 56-65.
-- First live path: PRIMARY._G[string:getInheritChain]
Object.getInheritChain = function(cls)
  local result = cls._cname
  local super = cls._parentclass
  while super do
    result = result .. " -> " .. super._cname
    super = super._parentclass
  end
  return result
end

-- Original source @Object.lua, lines 67-69.
-- First live path: PRIMARY._G[string:toggleRecords]
Object.toggleRecords = function(bToggle)
  bEnableObjRecord = bToggle
end

-- Original source @Object.lua, lines 71-82.
-- First live path: PRIMARY._G[string:dumpRecords]
Object.dumpRecords = function()
  local keys = table.keys(records)
  table.sort(keys, function(lhs, rhs)
    return records[lhs] > records[rhs]
  end)
  loginfo("[Dump all lua object's creation during sample time]")
  loginfo(string.format("%-30s\t%-10s\t%s", "Lua Object Name", "Number", "Inherit Chain"))
  for _, k in ipairs(keys) do
    loginfo(string.format("%-30s\t%-10d\t%s", k._cname, records[k], getInheritChain(k)))
  end
end

-- Original source @Object.lua, lines 84-86.
-- First live path: PRIMARY._G[string:clearRecords]
Object.clearRecords = function()
  records = {}
end

-- Original source @Object.lua, lines 94-111.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:Ins]
Object.AirbrushView_Attributeri_Ins = function(self, ...)
  local newIns = setmetatable({
    _meta_ = self,
    _has_destroy_ = false,
    _cname = self._cname
  }, self)
  return newIns
end

-- Original source @Object.lua, lines 118-122.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:New]
Object.AirbrushView_Attributeri_New = function(self, ...)
  local ins = self:Ins(...)
  ins:Initialize(...)
  return ins
end

-- Original source @Object.lua, lines 124-132.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:NewFromOutIns]
Object.AirbrushView_Attributeri_NewFromOutIns = function(self, ins, ...)
  ins._meta_ = self
  ins._has_destroy_ = false
  ins._cname = self._cname
  setmetatable(ins, self)
  ins:Initialize(...)
  return ins
end

-- Original source @Object.lua, lines 135-142.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:Initialize]
Object.AirbrushView_Attributeri_Initialize = function(self, ...)
  local ctorList = get_ctor_list(self._meta_)
  for _, ctor in ipairs(ctorList) do
    ctor(self, ...)
  end
end

-- Original source @Object.lua, lines 144-146.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:GetCppInst]
Object.AirbrushView_Attributeri_GetCppInst = function(self)
  return self.__cppinst
end

-- Original source @Object.lua, lines 148-153.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:IsRelease]
Object.AirbrushView_Attributeri_IsRelease = function(self)
  if hasdestroy(self) then
    return true
  end
  return false
end

-- Original source @Object.lua, lines 157-184.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:Release]
Object.AirbrushView_Attributeri_Release = function(self)
  if self:IsRelease() then
    return
  end
  local destroyList = get_destroy_list(self._meta_)
  if next(destroyList) then
    for i = -#destroyList, -1 do
      local order = -i
      local destroyFunc = destroyList[order]
      if destroyFunc then
        destroyFunc(self)
      end
    end
  end
  self._has_destroy_ = true
end

-- Original source @Object.lua, lines 186-189.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:SetIsIgnoreWorldForceGc]
Object.AirbrushView_Attributeri_SetIsIgnoreWorldForceGc = function(self, bIgnoreWorldForceGc)
  bIgnoreWorldForceGc = setdefault(bIgnoreWorldForceGc, false)
  rawset(self, "_bIgnoreWorldForceGc", bIgnoreWorldForceGc)
end

-- Original source @Object.lua, lines 192-194.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:GetIsIgnoreWorldForceGc]
Object.AirbrushView_Attributeri_GetIsIgnoreWorldForceGc = function(self)
  return rawget(self, "_bIgnoreWorldForceGc")
end

-- Original source @Object.lua, lines 196-211.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:ForwardClassRawget]
Object.AirbrushView_Attributeri_ForwardClassRawget = function(self, k)
  if self._meta_ == nil then
    return nil
  end
  local ret = rawget(self._meta_, k)
  if ret ~= nil then
    return ret
  end
  local wrapper_meta = rawget(self._meta_, "__meta__")
  if type(wrapper_meta) == "table" then
    return rawget(wrapper_meta, k)
  end
  return nil
end

-- Original source @Object.lua, lines 213-225.
-- First live path: PRIMARY._G[string:AirbrushView_Attributeri][string:ForwardClassRawset]
Object.AirbrushView_Attributeri_ForwardClassRawset = function(self, k, v)
  if self._meta_ == nil then
    return
  end
  local wrapper_meta = rawget(self._meta_, "__meta__")
  if type(wrapper_meta) == "table" then
    rawset(wrapper_meta, k, v)
    return
  end
  rawset(self._meta_, k, v)
end

return Object
