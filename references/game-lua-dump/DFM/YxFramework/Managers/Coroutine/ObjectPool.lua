-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Coroutine.ObjectPool
-- Debug sources: @ObjectPool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ObjectPool = {}

-- Original source @ObjectPool.lua, lines 12-29.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:SetClassPoolable]
ObjectPool.SetClassPoolable = function(cls, bReinitialize)
  function cls:__fPoolCreate()
    return self:NewIns()
  end

  function cls:PoolObtain()
    local obj = self.__pool:Obtain()
    if self.__bReinitialize then
      obj:Initialize()
    end
    return obj
  end

  function cls:PoolFree(ins)
    self.__pool:Free(ins)
  end

  cls.__bReinitialize = bReinitialize
  cls.__pool = ObjectPool.Create(cls.__fPoolCreate, cls)
end

-- Original source @ObjectPool.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:CleanAllPool].<upvalue:log>
ObjectPool.CleanAllPool = function(...)
  loginfo("[CoObjectPool]", ...)
end

-- Original source @ObjectPool.lua, lines 36-40.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Create]
ObjectPool.Create = function(createFunc, caller, preCreateNum)
  local newPool = ObjectPool:New()
  newPool:Init(createFunc, caller, preCreateNum)
  return newPool
end

-- Original source @ObjectPool.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Ctor]
ObjectPool.Ctor = function(self)
  self._cacheObjects = {}
  G_Object_POOL_Count = G_Object_POOL_Count + 1
  G_OBJECT_POOL_MAP[self] = true
end

-- Original source @ObjectPool.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Destroy]
ObjectPool.Destroy = function(self)
  G_Object_POOL_Count = G_Object_POOL_Count - 1
  G_OBJECT_POOL_MAP[self] = nil
end

-- Original source @ObjectPool.lua, lines 53-66.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Init]
ObjectPool.Init = function(self, fCreateFunc, caller, preCreateNum)
  self._fCreateFunc = fCreateFunc
  self._caller = caller
  self.fPreloadCallback = nil
  self.targetPreloadNum = 0
  if caller ~= nil then
    self._caller_name = self._caller._cname
  end
  if preCreateNum then
    self:Preload(preCreateNum)
  end
end

-- Original source @ObjectPool.lua, lines 68-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Preload]
ObjectPool.Preload = function(self, num, bFraming, fPreloadCallback)
  if fPreloadCallback then
    self.fPreloadCallback = fPreloadCallback
  end
  self.targetPreloadNum = num
  for i = 1, num do
    if bFraming then
      Facade.LuaFramingManager:RegisterFrameTask(self._PreloadOne, self)
    else
      self:_PreloadOne()
    end
  end
end

-- Original source @ObjectPool.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Num]
ObjectPool.Num = function(self)
  return #self._cacheObjects
end

-- Original source @ObjectPool.lua, lines 87-112.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Obtain]
ObjectPool.Obtain = function(self, ...)
  local cacheNum = #self._cacheObjects
  local ins
  local bCheckValid = true
  if cacheNum == 0 then
    bCheckValid = false
    ins = self._fCreateFunc(self._caller)
  else
    ins = self._cacheObjects[cacheNum]
    self._cacheObjects[cacheNum] = nil
    self:_OnRemoveFromPool(ins)
  end
  if bCheckValid and hasdestroy(ins) then
    return self:Obtain(...)
  end
  return ins
end

-- Original source @ObjectPool.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Free]
ObjectPool.Free = function(self, ins)
  self:_InternalFree(ins, true)
end

-- Original source @ObjectPool.lua, lines 118-123.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:Clean]
ObjectPool.Clean = function(self)
  for index, value in ipairs(self._cacheObjects) do
    self:_InternalFree(value, false)
  end
  table.clear(self._cacheObjects)
end

-- Original source @ObjectPool.lua, lines 125-132.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:CleanAllPool]
ObjectPool.CleanAllPool__L125_132 = function()
  for k, v in pairs(G_OBJECT_POOL_MAP) do
    if v ~= nil then
      k:Clean()
      log("ObjectPool.CleanAllPool", k, v, k._caller_name)
    end
  end
end

-- Original source @ObjectPool.lua, lines 134-150.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:_PreloadOne]
ObjectPool.PreloadOne = function(self)
  local newIns = self._fCreateFunc(self._caller)
  if newIns then
    self:_OnAddToPool(newIns)
    self.targetPreloadNum = self.targetPreloadNum - 1
    self:_CheckPreloadDone()
    logerror("ObjectPool:_PreloadOne", newIns, newIns._cname, self.targetPreloadNum)
  else
    self.targetPreloadNum = 0
    self:_CheckPreloadDone()
    logerror("ObjectPool:_PreloadOne failed, stop others")
  end
end

-- Original source @ObjectPool.lua, lines 152-158.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:_CheckPreloadDone]
ObjectPool.CheckPreloadDone = function(self)
  if self.targetPreloadNum == 0 and self.fPreloadCallback then
    self.fPreloadCallback()
  end
end

-- Original source @ObjectPool.lua, lines 160-176.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:_InternalFree]
ObjectPool.InternalFree = function(self, ins, bCache)
  if hasdestroy(ins) then
    return
  end
  if bCache then
    self:_OnAddToPool(ins)
  end
  if ins.OnObjectPoolFreed then
    ins:OnObjectPoolFreed()
  end
  if not bCache then
    releaseobject(ins)
  end
end

-- Original source @ObjectPool.lua, lines 178-181.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:_OnAddToPool]
ObjectPool.OnAddToPool = function(self, ins)
  safecall(ins.AddSluaRef, ins)
  table.insert(self._cacheObjects, ins)
end

-- Original source @ObjectPool.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:_OnRemoveFromPool]
ObjectPool.OnRemoveFromPool = function(self, ins)
  safecall(ins.RemoveSluaRef, ins)
end

return ObjectPool
