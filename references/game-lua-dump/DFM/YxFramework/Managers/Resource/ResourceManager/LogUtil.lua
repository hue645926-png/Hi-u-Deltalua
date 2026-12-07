-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Resource.ResourceManager
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ResourceManager = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:HttpLoadResources].<upvalue:loginfo>
ResourceManager.HttpLoadResources = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Resource.ResourceManager][string:CancelLoadByBatchId].<upvalue:logerror>
ResourceManager.CancelLoadByBatchId = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return ResourceManager
