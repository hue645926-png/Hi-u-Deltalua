-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Module.ModuleUtility
-- Debug sources: @ModuleUtility.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleUtility = {}

-- Original source @ModuleUtility.lua, lines 22-28.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:AddCurFlowLoadCountByName]
ModuleUtility.AddCurFlowLoadCountByName = function(moduleName, step)
  if ModuleUtility._CheckIsCommonModule(moduleName) then
    return
  end
  step = setdefault(step, 1)
  ModuleUtility._curFlowModName2Count[moduleName] = countstep(ModuleUtility._curFlowModName2Count[moduleName], step)
end

-- Original source @ModuleUtility.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:GetCurFlowLoadCountByName]
ModuleUtility.GetCurFlowLoadCountByName = function(moduleName)
  return ModuleUtility._curFlowModName2Count[moduleName]
end

-- Original source @ModuleUtility.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:ClearAllLoadCount]
ModuleUtility.ClearAllLoadCount = function()
  ModuleUtility._curFlowModName2Count = {}
end

-- Original source @ModuleUtility.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:GetAllLoadCount]
ModuleUtility.GetAllLoadCount = function()
  return ModuleUtility._curFlowModName2Count
end

-- Original source @ModuleUtility.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:RegAsCommonModule]
ModuleUtility.RegAsCommonModule = function(moduleName)
  ModuleUtility._mapModName2bCommon[moduleName] = true
end

-- Original source @ModuleUtility.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:RegAsNotLazyModule]
ModuleUtility.RegAsNotLazyModule = function(moduleName)
  ModuleUtility._mapModName2bNotLazy[moduleName] = true
end

-- Original source @ModuleUtility.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:_CheckIsCommonModule]
ModuleUtility.CheckIsCommonModule = function(moduleName)
  return ModuleUtility._mapModName2bCommon[moduleName] or false
end

-- Original source @ModuleUtility.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:_CheckIsNotLazyModule]
ModuleUtility.CheckIsNotLazyModule = function(moduleName)
  return ModuleUtility._mapModName2bNotLazy[moduleName] or false
end

-- Original source @ModuleUtility.lua, lines 62-97.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:GetNotUnloadModuleNameMap]
ModuleUtility.GetNotUnloadModuleNameMap = function(gameFlowType)
  gameFlowType = setdefault(gameFlowType, Facade.GameFlowManager:GetCurrentGameFlow())
  local moduleInfoList = Facade.SaveGameManager:GetModuleInfoList(gameFlowType)
  local mapModuleName2Unload = {}
  if next(moduleInfoList) or next(ModuleUtility._mapModName2bCommon) or next(ModuleUtility._mapModName2bNotLazy) then
    for moduleName, _ in pairs(ModuleUtility._mapModName2bCommon) do
      mapModuleName2Unload[moduleName] = true
    end
    for moduleName, _ in pairs(ModuleUtility._mapModName2bNotLazy) do
      mapModuleName2Unload[moduleName] = true
    end
    local maxLength = math.min(MAX_FLOW_MODULE_AUTO_LOAD_NUM, #moduleInfoList)
    local findCount = 0
    for i = 1, #moduleInfoList do
      if maxLength > findCount then
        local moduleName = moduleInfoList[i].moduleName
        local utility = moduleInfoList[i].utility
        if utility >= MIN_FLOW_MODULE_REF_UTILITY and not mapModuleName2Unload[moduleName] then
          mapModuleName2Unload[moduleName] = true
          findCount = findCount + 1
        end
      else
        break
      end
    end
  end
  ModuleUtility.cacheMapModuleName2Unload = mapModuleName2Unload
  return mapModuleName2Unload
end

-- Original source @ModuleUtility.lua, lines 99-102.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Module.ModuleUtility][string:CheckIstNotUnloadModule]
ModuleUtility.CheckIstNotUnloadModule = function(moduleName, gameFlowType)
  local mapModuleName2NotUnload = next(ModuleUtility.cacheMapModuleName2Unload) and ModuleUtility.cacheMapModuleName2Unload or ModuleUtility.GetNotUnloadModuleNameMap(gameFlowType)
  return ModuleUtility._mapModName2bCommon[moduleName] or mapModuleName2NotUnload[moduleName]
end

return ModuleUtility
