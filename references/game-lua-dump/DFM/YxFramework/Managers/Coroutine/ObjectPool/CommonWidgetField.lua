-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Coroutine.ObjectPool
-- Debug sources: @CommonWidgetField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ObjectPool = {}

-- Original source @CommonWidgetField.lua, lines 199-202.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:CleanAllPool].<upvalue:G_OBJECT_POOL_MAP>[table:table: 00000003402747C0].<key>[string:_fCreateFunc]
ObjectPool.CleanAllPool_fCreateFunc = function(caller)
  logwarning("[ ItemViewComp - AliveCount Debug ] CommonWidgetField:CreateIVCompPoolIfNotExist(compNavID)", caller, compNavID)
  return Facade.UIManager:CreateSubUIBindOwner(caller, compNavID)
end

-- Original source @CommonWidgetField.lua, lines 223-228.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Coroutine.ObjectPool][string:CleanAllPool].<upvalue:G_OBJECT_POOL_MAP>[table:table: 00000000E7B28E80].<key>[string:fPreloadCallback]
ObjectPool.CleanAllPool_fPreloadCallback = function()
  loginfo(string.format("CommonWidgetField:PreloadIVComp Preload done, NavID=%d, num=%d, bFraming=%s", compNavID, num, bFraming and "TRUE" or "FALSE"))
  if task then
    Module.Preload:NotifyAsyncTaskDone(task)
  end
end

return ObjectPool
