-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Logic.GuideUILogic
-- Debug sources: @GuideUILogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideUILogic = {}

-- Original source @GuideUILogic.lua, lines 8-8.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideUILogic][string:GetGuideSubWBPPath].<upvalue:log>
GuideUILogic.GetGuideSubWBPPath = function(...)
  loginfo("[GuideSubUIManager]", ...)
end

-- Original source @GuideUILogic.lua, lines 9-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideUILogic][string:CreateUI].<upvalue:warn>
GuideUILogic.CreateUI = function(...)
  logwarning("[GuideSubUIManager]", ...)
end

-- Original source @GuideUILogic.lua, lines 19-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideUILogic][string:GetGuideSubWBPPath]
GuideUILogic.GetGuideSubWBPPath__L19_33 = function(subWbpTable)
  if not subWbpTable or not subWbpTable.WBPPath then
    return nil
  end
  if GuideConfig_OS then
    local osPath = GuideConfig_OS.ResolvePopWBPPath(subWbpTable.WBPName)
    if osPath then
      local softPath = FSoftObjectPath()
      softPath:SetPath(osPath)
      log("GetGuideSubWBPPath OS override", subWbpTable.WBPName, osPath)
      return softPath
    end
  end
  return subWbpTable.WBPPath
end

-- Original source @GuideUILogic.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideUILogic][string:GetGuideSubWBPClassPath]
GuideUILogic.GetGuideSubWBPClassPath = function(subWbpTable)
  local softPath = Logic.GetGuideSubWBPPath(subWbpTable)
  if softPath and softPath.AssetPathName and softPath.AssetPathName ~= "" then
    return softPath.AssetPathName .. "_C"
  end
  return nil
end

-- Original source @GuideUILogic.lua, lines 48-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideUILogic][string:GetPopWindowStub]
GuideUILogic.GetPopWindowStub = function()
  if Logic.stubPopWindow then
    return Logic.stubPopWindow
  end
  log("Creating GuideDisplayResStub stub")
  Logic.stubPopWindow = ResStub:NewIns("GuideDisplayResStub")
  return Logic.stubPopWindow
end

-- Original source @GuideUILogic.lua, lines 64-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Logic.GuideUILogic][string:CreateUI]
GuideUILogic.CreateUI__L64_109 = function(ownerIns, widgetSoftObjectPath, onCreateFinished)
  if hasdestroy(ownerIns) then
    warn("CreateUI failed, ownerIns has been destroyed")
    return
  end
  if hasdestroy(widgetSoftObjectPath) or not widgetSoftObjectPath.AssetPathName then
    warn("CreateUI failed, widgetSoftObjectPath is invalid", widgetSoftObjectPath)
    return
  end
  local widgetClassPath = widgetSoftObjectPath.AssetPathName .. "_C"

  local function onLoadFinished(mapPath2ResIns)
    loginfo("Asset Load Finished", widgetClassPath)
    local wbpClassRes = mapPath2ResIns[widgetClassPath]
    if hasdestroy(wbpClassRes) then
      warn("CreateUI failed, widgetSoftObjectPath is invalid", widgetSoftObjectPath)
      return
    end
    if hasdestroy(ownerIns.__cppinst) then
      warn("CreateUI failed, ownerIns has been destroyed")
      return
    end
    local userWidget = UWidgetBlueprintLibrary.Create(ownerIns.__cppinst, wbpClassRes, nil)
    if onCreateFinished then
      onCreateFinished(userWidget)
    end
  end

  local stub = Logic.GetPopWindowStub()
  if hasdestroy(stub) then
    warn("try get stub faield")
  end
  Facade.ResourceManager:AsyncLoadResource(stub, widgetClassPath, onLoadFinished, nil)
end

return GuideUILogic
