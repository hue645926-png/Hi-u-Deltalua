-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Module.ModuleManager
-- Debug sources: @ModuleManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleManager = {}

-- Original source @ModuleManager.lua, lines 26-31.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:Ctor]
ModuleManager.Ctor = function(self)
  self._moduleInsMap = {}
  self._modNameInOrderList = {}
  self:InitModuleManager()
end

-- Original source @ModuleManager.lua, lines 34-44.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:ModuleInitFailHandle]
ModuleManager.ModuleInitFailHandle = function(moduleName)
  local errTip = "所依赖的Module初始化失败,请检查" .. moduleName
  local errStr = errTip .. "   " .. debug.traceback_slow()
  errStr = errStr .. "\n" .. inspectlocal(1)
  logerror(errStr)
  xpcall_err_handle_lua(errStr)
  return true
end

-- Original source @ModuleManager.lua, lines 46-58.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:UpdateModuleLoaded]
ModuleManager.UpdateModuleLoaded = function(moduleName, moduleIns, bLoaded, bRecord)
  bLoaded = setdefault(bRecord, true)
  bRecord = setdefault(bRecord, true)
  if bLoaded then
    rawset(Module, moduleName, moduleIns)
    if bRecord then
      ModuleUtility.AddCurFlowLoadCountByName(moduleIns.moduleName)
    end
  else
    rawset(Module, moduleName, nil)
  end
end

-- Original source @ModuleManager.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:InitModuleManager].<upvalue:fLoadModule>
ModuleManager.InitModuleManager = function(moduleIns, moduleName)
  moduleIns:LoadModule()
  ModuleManager.UpdateModuleLoaded(moduleName, moduleIns, true, true)
end

-- Original source @ModuleManager.lua, lines 66-100.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:InitModuleManager]
ModuleManager.InitModuleManager__L66_100 = function(self)
  setmetatable(Module, {
    __index = function(t, moduleName)
      local moduleIns = self._moduleInsMap[moduleName]
      if moduleIns then
        if not moduleIns.bLoad and not moduleIns.bPauseLoading then
          pcall(fLoadModule, moduleIns, moduleName)
        end
      else
        logerror("没有预先声明的模块： 【" .. moduleName .. "】!", debug.traceback())
        return setmetatable({}, {
          __index = function(mod, value)
            return setmetatable({}, {
              __call = function(value, ...)
                local function xperrhandle()
                  ModuleManager.ModuleInitFailHandle(moduleName)
                end
                
                return xpcall(nil, xperrhandle, ...)
              end
            })
          end
        })
      end
      return moduleIns
    end
  })
end

-- Original source @ModuleManager.lua, lines 108-135.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:InitModule]
ModuleManager.InitModule = function(self, moduleName, bLazy, bAutoLoading, ...)
  bAutoLoading = setdefault(bAutoLoading, false)
  if string.starts_with(moduleName, "Common") then
    bLazy = setdefault(bLazy, false)
  else
    bLazy = setdefault(bLazy, true)
  end
  local fullModuleName = ManagerUtil.GetFullModuleName(moduleName)
  if rawget(self._moduleInsMap, moduleName) then
    logwarning("----------Module Init--------------Exist", moduleName, "Duplicate Module Name, please dont init module with same name", debug.traceback())
    return self._moduleInsMap[moduleName]
  end
  local modulePath = ManagerUtil.GetModulePathByName(moduleName)
  local moduleCls = require(modulePath)
  local moduleIns = moduleCls:Get(moduleName)
  assertlog(moduleIns._cname == fullModuleName, "Please check class cname!!!", moduleIns._cname, modulePath)
  self._moduleInsMap[moduleName] = moduleIns
  logframe("[ LoadingAndRes Debug ] ----------Module Init--------------", moduleName, ", bLazy: ", bLazy, ", bAutoLoading: ", tostring(bAutoLoading))
  moduleIns:Init(bLazy, bAutoLoading, ...)
  table.insert(self._modNameInOrderList, moduleName)
  return moduleIns
end

-- Original source @ModuleManager.lua, lines 141-152.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:OnGameFlowChangeLeave]
ModuleManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:ModuleResUnloadStrategy(gameFlowType)
  for k, v in pairs(self._moduleInsMap) do
    if v.GameFlowChangeLeave then
      trycall(v.GameFlowChangeLeave, v, gameFlowType)
    end
  end
end

-- Original source @ModuleManager.lua, lines 155-167.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:OnGameFlowChangeEnter]
ModuleManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  self:ModuleResLoadStrategy(gameFlowType)
  for k, v in pairs(self._moduleInsMap) do
    if v.GameFlowChangeEnter then
      trycall(v.GameFlowChangeEnter, v, gameFlowType)
    end
  end
end

-- Original source @ModuleManager.lua, lines 169-176.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:OnLoadingLogin2Frontend]
ModuleManager.OnLoadingLogin2Frontend = function(self, gameFlowType)
  loginfo("[ LoadingAndRes Debug ] ------------- ModuleManager:OnLoadingLogin2Frontend(gameFlowType) 准备加载")
  for k, v in pairs(self._moduleInsMap) do
    if v.LoadingLogin2Frontend then
      trycall(v.LoadingLogin2Frontend, v, gameFlowType)
    end
  end
end

-- Original source @ModuleManager.lua, lines 178-185.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:OnLoadingFrontend2Game]
ModuleManager.OnLoadingFrontend2Game = function(self, gameFlowType)
  loginfo("[ LoadingAndRes Debug ] ------------- ModuleManager:OnLoadingFrontend2Game(gameFlowType) 准备加载")
  for k, v in pairs(self._moduleInsMap) do
    if v.LoadingFrontend2Game then
      trycall(v.LoadingFrontend2Game, v, gameFlowType)
    end
  end
end

-- Original source @ModuleManager.lua, lines 187-194.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:OnLoadingGame2Frontend]
ModuleManager.OnLoadingGame2Frontend = function(self, gameFlowType)
  loginfo("[ LoadingAndRes Debug ] ------------- ModuleManager:OnLoadingGame2Frontend(gameFlowType) 准备加载")
  for k, v in pairs(self._moduleInsMap) do
    if v.LoadingGame2Frontend then
      trycall(v.LoadingGame2Frontend, v, gameFlowType)
    end
  end
end

-- Original source @ModuleManager.lua, lines 196-205.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:DestroyModule]
ModuleManager.DestroyModule = function(self, moduleName)
  table.removebyvalue(self._modNameInOrderList, moduleName)
  rawset(Module, moduleName, nil)
  local moduleIns = self._moduleInsMap[moduleName]
  if moduleIns then
    moduleIns:Release()
    self._moduleInsMap[moduleName] = nil
    logwarning("[ ModuleManager Debug ] ------------- ModuleManager:DestroyModule(moduleName) 卸载此模块", moduleName)
  end
end

-- Original source @ModuleManager.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:Destroy]
ModuleManager.Destroy = function(self)
  self:_DestroyModules()
end

-- Original source @ModuleManager.lua, lines 211-226.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:_DestroyModules]
ModuleManager.DestroyModules = function(self)
  for i = -#self._modNameInOrderList, -1 do
    local order = -i
    local moduleName = self._modNameInOrderList[order]
    local moduleIns = self._moduleInsMap[moduleName]
    if moduleIns then
      moduleIns:Release()
    end
  end
  self._moduleInsMap = {}
  local mMetatable = getmetatable(Module)
  Module = {}
  setmetatable(Module, mMetatable)
  self._modNameInOrderList = {}
end

-- Original source @ModuleManager.lua, lines 234-249.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:CallModuleFunction]
ModuleManager.CallModuleFunction = function(self, moduleName, funcName, ...)
  if moduleName then
    local moduleIns = Module[moduleName]
    if moduleIns then
      if moduleIns[funcName] then
        return moduleIns[funcName](moduleIns, ...)
      else
        error("module:" .. moduleName .. " function isnt exist! function name is:" .. funcName)
      end
    else
      error("module isnt exist!" .. moduleName)
    end
  else
    error("ModuleManager:CallModuleFunction(moduleName, funcName, ...) moduleName is nil, funcName:" .. funcName .. "  " .. debug.traceback())
  end
end

-- Original source @ModuleManager.lua, lines 251-261.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:ReloadAllConfigLoc]
ModuleManager.ReloadAllConfigLoc = function(self)
  loginfo("ModuleManager: Begin Reload Config Loc")
  for i = -#self._modNameInOrderList, -1 do
    local order = -i
    local moduleName = self._modNameInOrderList[order]
    local moduleIns = self._moduleInsMap[moduleName]
    if moduleIns and moduleIns.ReloadConfigLoc then
      moduleIns:ReloadConfigLoc()
    end
  end
end

-- Original source @ModuleManager.lua, lines 266-276.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:Reset]
ModuleManager.Reset = function(self)
  loginfo("ModuleManager: Reset UnloadModule All Module")
  for i = -#self._modNameInOrderList, -1 do
    local order = -i
    local moduleName = self._modNameInOrderList[order]
    local moduleIns = self._moduleInsMap[moduleName]
    if moduleIns and moduleIns.UnloadModule and moduleIns.bLoad == true then
      moduleIns:UnloadModule()
    end
  end
end

-- Original source @ModuleManager.lua, lines 283-289.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:IsModuleValid]
ModuleManager.IsModuleValid = function(self, moduleName)
  local moduleIns = self._moduleInsMap[moduleName]
  if moduleIns then
    return moduleIns:IsValid()
  end
  return false
end

-- Original source @ModuleManager.lua, lines 294-308.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:CheckModulePriorCondition]
ModuleManager.CheckModulePriorCondition = function(self, gameFlowType, mapModuleName2NotUnload, resPath, resInst)
  local uiPath = ResPathUtil.ConvertUIBPPathByFullPath(resPath)
  local className = UIBPPath2Cls[uiPath]
  local uiNavId = UIBPCls2ID[className]
  if uiNavId then
    local moduleName = ManagerUtil.ParseUINavID2ModuleName(uiNavId)
    if mapModuleName2NotUnload[moduleName] then
      return false
    else
      return true
    end
  end
  return true
end

-- Original source @ModuleManager.lua, lines 310-324.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:CheckInGameModulePriorCondition]
ModuleManager.CheckInGameModulePriorCondition = function(self, resPath, resInst)
  local uiPath = ResPathUtil.ConvertUIBPPathByFullPath(resPath)
  local className = UIBPPath2Cls[uiPath]
  local uiNavId = UIBPCls2ID[className]
  if uiNavId then
    local moduleName = ManagerUtil.ParseUINavID2ModuleName(uiNavId)
    if moduleName == "HUD" then
      return false
    else
      return true
    end
  end
  return true
end

-- Original source @ModuleManager.lua, lines 326-348.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:ModuleResUnloadStrategy]
ModuleManager.ModuleResUnloadStrategy = function(self, gameFlowType)
  if GF_CheckIsLoadingFlowType(gameFlowType) then
    return
  end
  local curFlowModName2Count = ModuleUtility.GetAllLoadCount()
  Facade.SaveGameManager:SaveModuleInfoToGame(curFlowModName2Count, gameFlowType)
  ModuleUtility.ClearAllLoadCount()
  if not table.contains(GFTypes_LeaveToGame, gameFlowType) then
    local mapModuleName2NotUnload = ModuleUtility.GetNotUnloadModuleNameMap(gameFlowType)
    if next(mapModuleName2NotUnload) then
      return Facade.UIManager:ClearPreloadStubByCondition(CreateCallBack(self.CheckModulePriorCondition, self, gameFlowType, mapModuleName2NotUnload))
    end
  else
    logframe("ModuleResUnloadStrategy ClearPreloadStub 入局全量清理 [局外] UI预加载资源")
    return Facade.UIManager:ClearPreloadStubByCondition(CreateCallBack(self.CheckInGameModulePriorCondition, self))
  end
end

-- Original source @ModuleManager.lua, lines 350-354.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleManager][string:ModuleResLoadStrategy]
ModuleManager.ModuleResLoadStrategy = function(self, gameFlowType)
  if GF_CheckIsLoadingFlowType(gameFlowType) then
    return
  end
end

return ModuleManager
