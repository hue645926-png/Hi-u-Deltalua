-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIManager_UECallLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_UECallLogic = {}

-- Original source @UIManager_UECallLogic.lua, lines 17-19.
-- First live path: PRIMARY._G[string:OpenUIFromCpp]
UIManager_UECallLogic.OpenUIFromCpp = function(uiConfigName, ...)
  Facade.UIManager:AsyncShowUI(UIName2ID[uiConfigName], ...)
end

-- Original source @UIManager_UECallLogic.lua, lines 22-33.
-- First live path: PRIMARY._G[string:GetViewLuaPath]
UIManager_UECallLogic.GetViewLuaPath = function(cppClsName)
  local cacheUISettings = Facade.UIManager.cacheUISettings
  if cacheUISettings then
    local bpClassName = UIUtil.GetCppClsNameByBPPath(cacheUISettings.BPPath)
    if cppClsName == bpClassName then
      return cacheUISettings.LuaPath
    end
  end
  local classpath = UIUtil.GetLuaClassByCppClsName(cppClsName) or DEFAULT_CLASS_PATH
  return classpath
end

-- Original source @UIManager_UECallLogic.lua, lines 37-44.
-- First live path: PRIMARY._G[string:UECall_SetLayerVisibleByLayerType]
UIManager_UECallLogic.UECall_SetLayerVisibleByLayerType = function(layerType, bVisible)
  if table.contains(EUILayer, layerType) then
    logframe("UIManager:UECall_SetLayerInVisible(layerType, bVisible) Success", layerType, bVisible, MapUILayer2Name[layerType])
    Facade.UIManager:SetLayerVisible(layerType, bVisible)
  else
    logframe("UIManager:UECall_SetLayerInVisible(layerType, bVisible) Failure, layerType is not match EUILayer")
  end
end

-- Original source @UIManager_UECallLogic.lua, lines 48-56.
-- First live path: PRIMARY._G[string:UECall_SetLayerVisibleByELuaUILayer]
UIManager_UECallLogic.UECall_SetLayerVisibleByELuaUILayer = function(eLuaUILayer, bVisible)
  local layerType = tonumber(eLuaUILayer)
  if table.contains(EUILayer, layerType) then
    logframe("UIManager:UECall_SetLayerInVisible(layerType, bVisible) Success", layerType, bVisible, MapUILayer2Name[layerType])
    Facade.UIManager:SetLayerVisible(layerType, bVisible)
  else
    logframe("UIManager:UECall_SetLayerInVisible(layerType, bVisible) Failure, layerType is not match EUILayer")
  end
end

-- Original source @UIManager_UECallLogic.lua, lines 58-66.
-- First live path: PRIMARY._G[string:UECall_GetLayerCanvasByLayerType]
UIManager_UECallLogic.UECall_GetLayerCanvasByLayerType = function(layerType)
  if table.contains(EUILayer, layerType) then
    logframe("UIManager:UECall_GetLayerCanvasByLayerType(layerType) Success", layerType, MapUILayer2Name[layerType])
    local operaLayerRoot = Facade.UIManager:GetLayerContainer(layerType)
    return operaLayerRoot
  else
    logframe("UIManager:UECall_GetLayerCanvasByLayerType(layerType) Failure, layerType is not match EUILayer")
  end
end

-- Original source @UIManager_UECallLogic.lua, lines 68-77.
-- First live path: PRIMARY._G[string:UECall_GetLayerCanvasByELuaUILayer]
UIManager_UECallLogic.UECall_GetLayerCanvasByELuaUILayer = function(eLuaUILayer)
  local layerType = tonumber(eLuaUILayer)
  if table.contains(EUILayer, layerType) then
    logframe("UIManager:UECall_GetLayerCanvasByLayerType(layerType) Success", layerType, MapUILayer2Name[layerType])
    local operaLayerRoot = Facade.UIManager:GetLayerContainer(layerType)
    return operaLayerRoot
  else
    logframe("UIManager:UECall_GetLayerCanvasByLayerType(layerType) Failure, layerType is not match EUILayer")
  end
end

-- Original source @UIManager_UECallLogic.lua, lines 81-89.
-- First live path: PRIMARY._G[string:SetLayerInVisibleTest]
UIManager_UECallLogic.SetLayerInVisibleTest = function()
  local i = 0
  for _, layerType in pairs(EUILayer) do
    i = i + 1
    Timer.DelayCall(2 * i, function()
      Facade.UIManager:SetLayerVisible(layerType, false)
    end)
  end
end

-- Original source @UIManager_UECallLogic.lua, lines 91-99.
-- First live path: PRIMARY._G[string:SetLayerVisibleTest]
UIManager_UECallLogic.SetLayerVisibleTest = function()
  local i = 0
  for _, layerType in pairs(EUILayer) do
    i = i + 1
    Timer.DelayCall(2 * i, function()
      Facade.UIManager:SetLayerVisible(layerType, true)
    end)
  end
end

return UIManager_UECallLogic
