-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper
-- Debug sources: @BaseHudWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BaseHudWrapper = {}

-- Original source @BaseHudWrapper.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Ctor]
BaseHudWrapper.Ctor = function(self)
  rawset(self, "_bIgnoreWorldForceGc", true)
end

-- Original source @BaseHudWrapper.lua, lines 15-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:SubUIListToSubUIIDs]
BaseHudWrapper.SubUIListToSubUIIDs = function(subUIArray)
  local subUIIDs = {}
  for _, uiName in pairs(subUIArray) do
    local uiNavId = UIName2ID[uiName]
    loginfo("ABaseHUDWrapper:SubUIListToSubUIIDs uiName and id", uiName, " ", uiNavId)
    if uiNavId and UITable[uiNavId] then
      table.insert(subUIIDs, UIName2ID[uiName])
    else
      logwarning("[DynamicSubUIList Log] ---- ABaseHUDWrapper.SubUIListToSubUIIDs uiNavId 不存在UITable配置", uiNavId)
    end
  end
  return subUIIDs
end

-- Original source @BaseHudWrapper.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_ShowLuaPanelWithSubUIList]
BaseHudWrapper.Imp_ShowLuaPanelWithSubUIList = function(self, PanelConfigName, PanelOwner, SubUIList)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  loginfo("[DynamicSubUIList Log] ---- ABaseHUDWrapper:Imp_ShowLuaPanelWithSubUIList ", PanelConfigName)
  if hudLayerController then
    hudLayerController:ShowHudByName(PanelConfigName, PanelOwner, ABaseHUDWrapper.SubUIListToSubUIIDs(SubUIList))
  end
end

-- Original source @BaseHudWrapper.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_CreateLuaPanelWithSubUIList]
BaseHudWrapper.Imp_CreateLuaPanelWithSubUIList = function(self, PanelConfigName, PanelOwner, SubUIList)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  loginfo("[DynamicSubUIList Log] ---- ABaseHUDWrapper:Imp_CreateLuaPanelWithSubUIList ", PanelConfigName)
  if hudLayerController then
    hudLayerController:CreateHudByName(PanelConfigName, PanelOwner, ABaseHUDWrapper.SubUIListToSubUIIDs(SubUIList))
  end
end

-- Original source @BaseHudWrapper.lua, lines 46-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_OnShowPanel]
BaseHudWrapper.Imp_OnShowPanel = function(self, PanelConfigName, PanelOwner)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  loginfo("ABaseHUDWrapper:Imp_OnShowPanel ", PanelConfigName, " ", hudLayerController)
  if hudLayerController then
    hudLayerController:ShowHudByName(PanelConfigName, PanelOwner)
  end
end

-- Original source @BaseHudWrapper.lua, lines 54-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_OnHidePanel]
BaseHudWrapper.Imp_OnHidePanel = function(self, PanelConfigName)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  loginfo("ABaseHUDWrapper:Imp_OnHidePanel ", PanelConfigName, " ", hudLayerController)
  if hudLayerController then
    hudLayerController:HideHudByName(PanelConfigName)
  end
end

-- Original source @BaseHudWrapper.lua, lines 62-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_CreatePanel]
BaseHudWrapper.Imp_CreatePanel = function(self, PanelConfigName)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    hudLayerController:CreateHudByName(PanelConfigName)
  end
end

-- Original source @BaseHudWrapper.lua, lines 69-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_OnDestroyPanel]
BaseHudWrapper.Imp_OnDestroyPanel = function(self, PanelConfigName)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    hudLayerController:DestroyHudByName(PanelConfigName)
  end
end

-- Original source @BaseHudWrapper.lua, lines 76-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_GetLuaPanel]
BaseHudWrapper.Imp_GetLuaPanel = function(self, PanelConfigName)
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    return hudLayerController:GetHudByName(PanelConfigName)
  end
end

-- Original source @BaseHudWrapper.lua, lines 83-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_GetAllLuaPanelName]
BaseHudWrapper.Imp_GetAllLuaPanelName = function(self)
  local luaPanelNames = {}
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    for _, uiID in pairs(hudLayerController._baseConfigs.HUDConfigIDs) do
      if uiID and UITable[uiID] then
        local hudName = UITable[uiID].HUDName
        if hudName and not table.contains(luaPanelNames, hudName) then
          table.insert(luaPanelNames, hudName)
        end
      end
    end
    for _, uiID in pairs(hudLayerController._hudConfigs.HUDConfigIDs) do
      if uiID and UITable[uiID] then
        local hudName = UITable[uiID].HUDName
        if hudName and not table.contains(luaPanelNames, hudName) then
          table.insert(luaPanelNames, hudName)
        end
      end
    end
  end
  return luaPanelNames
end

-- Original source @BaseHudWrapper.lua, lines 109-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_GetLuaPanelDesc]
BaseHudWrapper.Imp_GetLuaPanelDesc = function(self, LuaPanelName)
  local Desc = "None"
  local hudLayerController = Facade.UIManager:GetLayerControllerByType(EUILayer.HUD)
  if hudLayerController then
    for _, uiID in pairs(hudLayerController._baseConfigs.HUDConfigIDs) do
      if uiID and UITable[uiID] and UITable[uiID].HUDName == LuaPanelName then
        Desc = UITable[uiID].Desc
      end
    end
    for _, uiID in pairs(hudLayerController._hudConfigs.HUDConfigIDs) do
      if uiID and UITable[uiID] and UITable[uiID].HUDName == LuaPanelName then
        Desc = UITable[uiID].Desc
      end
    end
  end
  Desc = Desc or "None"
  return Desc
end

-- Original source @BaseHudWrapper.lua, lines 137-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Imp_AddToRoot]
BaseHudWrapper.Imp_AddToRoot = function(self, uiIns, uiLayer, zOrder)
  Facade.UIManager:AddToFrameRoot(uiIns, zOrder, uiLayer)
end

-- Original source @BaseHudWrapper.lua, lines 145-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.Wrapper.BaseHudWrapper][string:Destroy]
BaseHudWrapper.Destroy = function(self)
end

return BaseHudWrapper
