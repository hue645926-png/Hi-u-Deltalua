-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Core.FrameHelper.ImportHelper
-- Debug sources: @ImportHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ImportHelper = {}

-- Original source @ImportHelper.lua, lines 21-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:importClassStandalone]
ImportHelper.importClassStandalone = function(className)
  if ImportHelper.importedClsList[className] == nil then
    local status, res = xpcall(_import, slua.getErrorHandler(), className)
    if not status then
      res = {}
      ImportHelper.TriggerErrBox(className)
    end
    ImportHelper.importedClsList[className] = {cls = res, cnt = 1}
  else
    ImportHelper.importedClsList[className].cnt = ImportHelper.importedClsList[className].cnt + 1
  end
  return ImportHelper.importedClsList[className].cls
end

-- Original source @ImportHelper.lua, lines 35-46.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:importClassEditorOnlyV1]
ImportHelper.importClassEditorOnlyV1 = function(className)
  if ImportHelper.importedClsList[className] == nil then
    local status, res = xpcall(_import, slua.getErrorHandler(), className)
    if not status then
      res = ImportHelper.GenNotFoundCPlusCls(className)
    end
    ImportHelper.importedClsList[className] = {cls = res, cnt = 1}
  else
    ImportHelper.importedClsList[className].cnt = ImportHelper.importedClsList[className].cnt + 1
  end
  return ImportHelper.importedClsList[className].cls
end

-- Original source @ImportHelper.lua, lines 48-62.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:importClassEditorOnlyV2]
ImportHelper.importClassEditorOnlyV2 = function(className)
  if ImportHelper.importedClsList[className] == nil then
    local status, res = xpcall(_import, slua.getErrorHandler(), className)
    local finalRes = {}
    if not status then
      finalRes = ImportHelper.GenNotFoundCPlusCls(className)
    else
      finalRes = ImportHelper.GenCPlusClsAdapter(res, className)
    end
    ImportHelper.importedClsList[className] = {cls = finalRes, cnt = 1}
  else
    ImportHelper.importedClsList[className].cnt = ImportHelper.importedClsList[className].cnt + 1
  end
  return ImportHelper.importedClsList[className].cls
end

-- Original source @ImportHelper.lua, lines 65-93.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:TriggerErrBox]
ImportHelper.TriggerErrBox = function(className, cppFuncName)
  if ImportHelper._lastErrStr[className] then
    return
  end
  ImportHelper._lastErrStr[className] = true
  local errTip = "所依赖的C++类或枚举import失败, 请检查代码或者构建新编辑器"
  if className and cppFuncName then
    errTip = ImportHelper.GenNotFoundErrTip(className, cppFuncName)
  elseif className then
    errTip = ImportHelper.GenImportErrTip(className)
  end
  local errStr = errTip .. "   " .. debug.traceback_slow()
  if logbox then
    logbox(errTip)
    if xpcall_err_handle_lua then
      xpcall_err_handle_lua(errStr)
    end
  else
    errTip = errTip .. "  [此报错不可忽略!!!]"
    print(errTip)
  end
  return true
end

-- Original source @ImportHelper.lua, lines 95-121.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:GenCompatibleMetatable]
ImportHelper.GenCompatibleMetatable = function(className, cppFuncName)
  local function xperrhandle()
    ImportHelper.TriggerErrBox(className, cppFuncName)
  end

  local metatable4compatible = {
    __index = function(cppCls, cppFuncName)
      ImportHelper.TriggerErrBox(className)
      return setmetatable({}, ImportHelper.GenCompatibleMetatable(className, cppFuncName))
    end,
    __call = function(value, ...)
      xpcall(nil, xperrhandle, ...)
      return setmetatable({}, ImportHelper.GenCompatibleMetatable(className, cppFuncName))
    end,
    __concat = function(...)
      xpcall(nil, xperrhandle, ...)
      return ""
    end,
    __tostring = function(...)
      xpcall(nil, xperrhandle, ...)
      return ""
    end,
    __eq = function(...)
      return xpcall(nil, xperrhandle, ...)
    end
  }
  return metatable4compatible
end

-- Original source @ImportHelper.lua, lines 126-138.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:GenNotFoundCPlusCls]
ImportHelper.GenNotFoundCPlusCls = function(className)
  className = className or ImportHelper.debugClsStr
  local res = {}
  local metatable4compatible = ImportHelper.GenCompatibleMetatable(className)

  function metatable4compatible.__index(cppCls, cppFuncName)
    ImportHelper.TriggerErrBox(className, cppFuncName)
    return setmetatable({}, ImportHelper.GenCompatibleMetatable(className, cppFuncName))
  end

  setmetatable(res, metatable4compatible)
  ImportHelper.TriggerErrBox(className)
  return res
end

-- Original source @ImportHelper.lua, lines 140-166.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:GenCPlusClsAdapter]
ImportHelper.GenCPlusClsAdapter = function(res, className)
  local finalRes = {__cppinst = res}
  local metatable4compatible = ImportHelper.GenCompatibleMetatable(className)

  function metatable4compatible.__index(cppCls, cppFuncName)
    if res[cppFuncName] then
      return res[cppFuncName]
    else
      ImportHelper.TriggerErrBox(className, cppFuncName)
      return setmetatable({}, ImportHelper.GenCompatibleMetatable(className, cppFuncName))
    end
  end

  function metatable4compatible.__newindex(cppCls, cppFuncName)
    ImportHelper.TriggerErrBox(className, cppFuncName)
    return setmetatable({}, ImportHelper.GenCompatibleMetatable(className, cppFuncName))
  end

  function metatable4compatible.__call(value, ...)
    return res(...)
  end

  function metatable4compatible.__eq(...)
    return res
  end

  setmetatable(finalRes, metatable4compatible)
  return finalRes
end

-- Original source @ImportHelper.lua, lines 169-179.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:GenImportErrTip]
ImportHelper.GenImportErrTip = function(className)
  className = className or ImportHelper.debugClsStr
  local errTip
  if ImportHelper._cacheClsStr[className] then
    errTip = ImportHelper._cacheClsStr[className]
  else
    errTip = "所依赖的C++类或枚举import失败, 请检查代码或者构建新编辑器： 【" .. className .. "】!"
  end
  ImportHelper._cacheClsStr[className] = errTip
  return errTip
end

-- Original source @ImportHelper.lua, lines 182-196.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:GenNotFoundErrTip]
ImportHelper.GenNotFoundErrTip = function(className, cppFuncName)
  className = className or ImportHelper.debugClsStr
  cppFuncName = cppFuncName or "Construct"
  local errTip
  if ImportHelper._cacheClsFuncStr[className] and ImportHelper._cacheClsFuncStr[className][cppFuncName] then
    errTip = ImportHelper._cacheClsFuncStr[className][cppFuncName]
  else
    local infoStr = className .. ":" .. cppFuncName
    errTip = "所依赖的C++类或枚举不是最新, 无法找到指定类中的: 【" .. infoStr .. "】, 请检查代码或者构建新编辑器"
    ImportHelper._cacheClsFuncStr[className] = {
      [cppFuncName] = errTip
    }
  end
  return errTip
end

-- Original source @ImportHelper.lua, lines 198-202.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:ClearAllCacheStr]
ImportHelper.ClearAllCacheStr = function()
  ImportHelper._cacheClsStr = {}
  ImportHelper._cacheClsFuncStr = {}
  ImportHelper._lastErrStr = {}
end

-- Original source @ImportHelper.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:clearAllClass]
ImportHelper.clearAllClass = function()
  ImportHelper.importedClsList = {}
end

-- Original source @ImportHelper.lua, lines 208-217.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Core.FrameHelper.ImportHelper][string:shrinkClass]
ImportHelper.shrinkClass = function(importedCnt)
  importedCnt = importedCnt or 3
  for k, v in pairs(ImportHelper.importedClsList) do
    if importedCnt >= v.cnt then
      ImportHelper.importedClsList[k] = nil
    else
      v.cnt = v.cnt - importedCnt
    end
  end
end

return ImportHelper
