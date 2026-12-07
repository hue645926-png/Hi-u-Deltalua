-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PreloadLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreloadLogic = {}

-- Original source @PreloadLogic.lua, lines 229-241.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:63][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask = function(task)
  local uiNameID = rawget(UIName2ID, uiName)
  local taskInstance = task
  local list = {}
  fRecursiveGetUIScript(uiNameID, list)
  for _, path in ipairs(list) do
    fPreloadScriptInternal(path)
  end
  safecall(fOnLoadFinCallback, caller, uiName, true, taskInstance)
end

-- Original source @PreloadLogic.lua, lines 249-251.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:23][string:fTask].<upvalue:fLoadFinCallback>
PreloadLogic.Field_allPreloadTasks_fTask__L249_251 = function()
  safecall(fOnLoadFinCallback, caller, uiName, true, taskInstance)
end

-- Original source @PreloadLogic.lua, lines 253-265.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:23][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask__L253_265 = function(task)
  local uiNameID = rawget(UIName2ID, uiName)
  taskInstance = task
  local list = {}
  fRecursiveGetUIScript(uiNameID, list)
  for _, path in ipairs(list) do
    fPreloadScriptInternal(path)
  end
  Facade.UIManager:PreloadPermanentUIAsset(uiNameID, fLoadFinCallback, caller)
end

-- Original source @PreloadLogic.lua, lines 272-284.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:32][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask__L272_284 = function(task)
  local hudName2ID = rawget(HUDName2ID, hudName)
  local hudTable = HUDTable[hudName2ID]
  local list = {}
  for _, id in ipairs(hudTable.HUDConfigIDs) do
    fRecursiveGetUIScript(id, list)
  end
  for _, path in ipairs(list) do
    fPreloadScriptInternal(path)
  end
end

-- Original source @PreloadLogic.lua, lines 292-309.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:10][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask__L292_309 = function(task)
  local moduleUIPrefix = string.format(ResourcePath.BUSINESS_MODULE, moduleName)
  local list = {}
  local moduleConfPath = string.format(ResourcePath.BUSINESS_MODULE_CONF, moduleName, moduleName)
  require(moduleConfPath)
  for id, uiConfig in pairs(UITable) do
    local luaPath = uiConfig.LuaPath
    if luaPath and string.starts_with(luaPath, moduleUIPrefix) then
      fRecursiveGetUIScript(id, list)
    end
  end
  for _, path in ipairs(list) do
    fPreloadScriptInternal(path)
  end
end

-- Original source @PreloadLogic.lua, lines 317-329.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:38][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask__L317_329 = function(task)
  local list = {}
  for id, uiConfig in pairs(UITable) do
    local luaPath = uiConfig.LuaPath
    if luaPath and string.starts_with(luaPath, pathPrefix) then
      fRecursiveGetUIScript(id, list)
    end
  end
  for _, path in ipairs(list) do
    fPreloadScriptInternal(path)
  end
end

-- Original source @PreloadLogic.lua, lines 378-388.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:1][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask__L378_388 = function(task)
  if subUIDynamicList and subUIDynamicList[uiName] then
    local UINavID = UIName2ID[uiName]
    if UINavID then
      local uiSettings = UITable[UINavID]
      if uiSettings.UILayer and uiSettings.UILayer == EUILayer.Sub then
        Facade.UIManager:UpdateDynamicSubUIIdListById(UINavID, subUIDynamicList[uiName])
      end
    end
  end
end

-- Original source @PreloadLogic.lua, lines 459-463.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:33][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask__L459_463 = function(task)
  for _, path in ipairs(PreloadConfig.PreloadAssets.LuaScripts) do
    fPreloadScriptInternal(path)
  end
end

-- Original source @PreloadLogic.lua, lines 488-492.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:42][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask__L488_492 = function(task)
  for _, path in ipairs(PreloadConfig.PreloadAssets.SOLLuaScripts) do
    fPreloadScriptInternal(path)
  end
end

-- Original source @PreloadLogic.lua, lines 505-521.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:63][string:fTask].<upvalue:fOnLoadFinCallback>
PreloadLogic.Field_allPreloadTasks_fTask__L505_521 = function(uiName, bResult, task)
end

-- Original source @PreloadLogic.lua, lines 550-554.
-- First live path: PRIMARY._G[string:Module][string:Preload][string:Field][string:_allPreloadTasks][number:74][string:fTask]
PreloadLogic.Field_allPreloadTasks_fTask__L550_554 = function(task)
  for _, path in ipairs(PreloadConfig.PreloadAssets.MPLuaScripts) do
    fPreloadScriptInternal(path)
  end
end

return PreloadLogic
