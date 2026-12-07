-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VehicleModule.VehicleField
-- Debug sources: @VehicleField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleField = {}

-- Original source @VehicleField.lua, lines 15-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleField][string:Ctor]
VehicleField.Ctor = function(self)
  self._enviromentData = VehicleEnvironmentData:NewIns()
  self._uiContext = VehicleUIContext:NewIns()
  self._uiContextProcessors = VehicleUIContextProcessor:NewIns()
  self._modificationTabList = nil
  self._modificationSlotIDList = nil
end

-- Original source @VehicleField.lua, lines 27-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleField][string:OnClearField]
VehicleField.OnClearField = function(self)
end

-- Original source @VehicleField.lua, lines 30-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleField][string:OnDestroyField]
VehicleField.OnDestroyField = function(self)
  releaseobject(self._enviromentData)
  self._enviromentData = nil
  releaseobject(self._uiContext)
  self._uiContext = nil
  releaseobject(self._uiContextProcessors)
  self._uiContextProcessors = nil
  self._modificationTabList = nil
  self._modificationSlotIDList = nil
end

-- Original source @VehicleField.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleField][string:GetEnvironmentData]
VehicleField.GetEnvironmentData = function(self)
  return self._enviromentData
end

-- Original source @VehicleField.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleField][string:GetUIContext]
VehicleField.GetUIContext = function(self)
  return self._uiContext
end

-- Original source @VehicleField.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleField][string:GetUIContextProcessor]
VehicleField.GetUIContextProcessor = function(self)
  return self._uiContextProcessors
end

-- Original source @VehicleField.lua, lines 56-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleField][string:GetModificationTabList]
VehicleField.GetModificationTabList = function(self)
  if self._modificationTabList == nil then
    self._modificationTabList = VehicleHelperTool.GetVehicleModificationTabList()
  end
  return self._modificationTabList
end

-- Original source @VehicleField.lua, lines 63-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VehicleModule.VehicleField][string:GetModificationSlotIDListByTabID]
VehicleField.GetModificationSlotIDListByTabID = function(self, inTabID)
  if inTabID == nil then
    return nil
  end
  if self._modificationSlotIDList == nil then
    self._modificationSlotIDList = {}
  end
  if self._modificationSlotIDList[inTabID] == nil then
    self._modificationSlotIDList[inTabID] = VehicleHelperTool.GetVehicleSlotIDsByTabID(inTabID)
  end
  return self._modificationSlotIDList[inTabID]
end

return VehicleField
