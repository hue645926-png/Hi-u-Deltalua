-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Core.Class.LazyObject
-- Debug sources: @LazyObject.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LazyObject = {}

-- Original source @LazyObject.lua, lines 5-9.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Class.LazyObject][string:CreateLazyObject].<upvalue:lazyObjectMeta>[string:__index].<upvalue:fLazyInit>.<upvalue:fPrintLazyInitPos>
LazyObject.CreateLazyObject_index = function()
  local info = debug.getinfo(4)
  local pos = string.format("LazyObject lazy init %s:%d", info.short_src, info.linedefined)
  loginfo(pos)
end

-- Original source @LazyObject.lua, lines 11-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Class.LazyObject][string:CreateLazyObject].<upvalue:lazyObjectMeta>[string:__index].<upvalue:fLazyInit>
LazyObject.CreateLazyObject_index__L11_30 = function(t, k)
  local fLazyObjInitFunc = t.__fLazyObjInitFunc
  local lazyObjInitParams = t.__lazyObjInitParams
  t.__fLazyObjInitFunc = nil
  t.__lazyObjInitParams = nil
  setmetatable(t, nil)
  local cloneT = clone(t)
  table.clear(t)
  fLazyObjInitFunc(t, table.unpack(lazyObjInitParams))
  for k, v in pairs(cloneT) do
    t[k] = v
  end
  if LazyObject.bPrintDebugMsg then
    fPrintLazyInitPos()
  end
end

-- Original source @LazyObject.lua, lines 32-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Class.LazyObject][string:CreateLazyObject].<upvalue:lazyObjectMeta>[string:__index]
LazyObject.CreateLazyObject_index__L32_36 = function(t, k)
  fLazyInit(t, k)
  return t[k]
end

-- Original source @LazyObject.lua, lines 46-57.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.Class.LazyObject][string:CreateLazyObject]
LazyObject.CreateLazyObject = function(fLazyObjInitFunc, ...)
  assert(type(fLazyObjInitFunc) == "function")
  local lazyObj = setmetatable({}, lazyObjectMeta)
  lazyObj.__fLazyObjInitFunc = fLazyObjInitFunc
  lazyObj.__lazyObjInitParams = {
    ...
  }
  if IsInEditor() then
    lazyObj.__lazy = true
  end
  return lazyObj
end

return LazyObject
