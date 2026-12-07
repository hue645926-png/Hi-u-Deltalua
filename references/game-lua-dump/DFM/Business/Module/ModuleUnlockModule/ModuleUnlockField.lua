-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField
-- Debug sources: @ModuleUnlockField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleUnlockField = {}

-- Original source @ModuleUnlockField.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField][string:Ctor]
ModuleUnlockField.Ctor = function(self)
  self._mapModuleId2Widgets = {}
end

-- Original source @ModuleUnlockField.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField][string:OnClearField]
ModuleUnlockField.OnClearField = function(self)
end

-- Original source @ModuleUnlockField.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField][string:AddUnlockModuleWidget]
ModuleUnlockField.AddUnlockModuleWidget = function(self, moduleData)
  declare_if_nil(self._mapModuleId2Widgets, moduleData.moduleID, setmetatable({}, weakmeta_key))
  if not self._mapModuleId2Widgets[moduleData.moduleID][moduleData.widget] then
    self._mapModuleId2Widgets[moduleData.moduleID][moduleData.widget] = moduleData
  end
end

-- Original source @ModuleUnlockField.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField][string:RemoveWidgetByModuleID]
ModuleUnlockField.RemoveWidgetByModuleID = function(self, widget, moduleID)
  if self._mapModuleId2Widgets[moduleID] and self._mapModuleId2Widgets[moduleID][widget] then
    self._mapModuleId2Widgets[moduleID][widget] = nil
  end
end

-- Original source @ModuleUnlockField.lua, lines 56-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField][string:GetWidgetInfo]
ModuleUnlockField.GetWidgetInfo = function(self, moduleID, widget)
  declare_if_nil(self._mapModuleId2Widgets, moduleID, setmetatable({}, weakmeta_key))
  if self._mapModuleId2Widgets[moduleID][widget] then
    return self._mapModuleId2Widgets[moduleID][widget]
  end
end

-- Original source @ModuleUnlockField.lua, lines 66-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField][string:GetModuleDataByWidget]
ModuleUnlockField.GetModuleDataByWidget = function(self, widget)
  for moduleID, moduleId2WidgetsList in pairs(self._mapModuleId2Widgets) do
    for wid, moduleData in pairs(moduleId2WidgetsList) do
      if wid == widget then
        return moduleData
      end
    end
  end
end

-- Original source @ModuleUnlockField.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField][string:ResetWidgetsByModuleID]
ModuleUnlockField.ResetWidgetsByModuleID = function(self, moduleID)
  self._mapModuleId2Widgets[moduleID] = nil
end

-- Original source @ModuleUnlockField.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockField][string:GetWidgetForModuleID]
ModuleUnlockField.GetWidgetForModuleID = function(self, moduleID)
  return self._mapModuleId2Widgets[moduleID] or {}
end

return ModuleUnlockField
