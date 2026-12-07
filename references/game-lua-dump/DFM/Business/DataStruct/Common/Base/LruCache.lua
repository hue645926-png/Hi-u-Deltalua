-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Base.LruCache
-- Debug source: @LruCache.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Base/LruCache.lua
-- Native chunk: module_bytecode/000033_LruCache.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local LruCache = {}

function LruCache.New(poolSize, fOnCacheMiss)
  local obj = setmetatable({}, {__index = LruCache})
  obj:Init(poolSize, fOnCacheMiss)
  return obj
end

function LruCache:Init(poolSize, fOnCacheMiss)
  self.data = {}
  self.maxSize = poolSize
  self.size = 0
  self.fOnCacheMiss = fOnCacheMiss
  self._newest = nil
  self._oldest = nil
  self._itemIndex = {}
end

function LruCache:Get(key)
  if self._itemIndex[key] then
    return self._itemIndex[key].data
  else
    self:_CreateItem(key, self.fOnCacheMiss(key))
    self:_Cleanup()
    return self._itemIndex[key].data
  end
end

function LruCache:Set(key, value)
  if self._itemIndex[key] then
    self._itemIndex[key].data = value
  else
    self:_CreateItem(key, value)
    self:_Cleanup()
  end
end

function LruCache:Invalidate(key)
  local item = self._itemIndex[key]
  if item then
    self:_PopItem(item)
  end
end

function LruCache:_PopItem(item)
  if not item then
    return
  end
  if item.next then
    item.next.prev = item.prev
    if item.prev == nil then
      self._newest = item.next
    end
  end
  if item.prev then
    item.prev.next = item.next
    if item.next == nil then
      self._oldest = item.prev
    end
  end
  self.size = self.size - 1
  self._itemIndex[item.key] = nil
end

function LruCache:_CreateItem(key, data)
  local item = {
    data = data,
    key = key,
    prev = nil,
    next = self._newest
  }
  if self._newest then
    self._newest.prev = item
    self._newest = item
  else
    self._newest = item
    self._oldest = item
  end
  self.size = self.size + 1
  self._itemIndex[key] = item
end

function LruCache:_Cleanup()
  while self.size > self.maxSize do
    self:_PopItem(self._oldest)
  end
end

function LruCache:Clear()
  self.data = {}
  self.size = 0
  self._newest = nil
  self._oldest = nil
  self._itemIndex = {}
end

return LruCache
