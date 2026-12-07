-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.Vehicle.Data.VehicleControllerWidgetData
-- Debug sources: @VehicleControllerWidgetData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleControllerWidgetData = {}

-- Original source @VehicleControllerWidgetData.lua, lines 12-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.Data.VehicleControllerWidgetData][string:Ctor]
VehicleControllerWidgetData.Ctor = function(self)
  self.RootPanel = nil
  self.ControllerWidgetHandles = {}
  self.ControllerWidgets = {}
  self.ControllerWidgetMappedInfo = nil
  self.CurrentControllerUIName2ID = nil
end

-- Original source @VehicleControllerWidgetData.lua, lines 21-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.Data.VehicleControllerWidgetData][string:Destroy]
VehicleControllerWidgetData.Destroy = function(self)
  self.RootPanel = nil
  self.SubWidgets = nil
  self.LoadingWidgtHandleInfos = nil
  self.ControllerWidgetMappedInfo = nil
  self.CurrentControllerUIName2ID = nil
end

-- Original source @VehicleControllerWidgetData.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.Data.VehicleControllerWidgetData][string:Init]
VehicleControllerWidgetData.Init = function(self, RootPanel, ControllerWidgetMappedInfo)
  self.RootPanel = RootPanel
  self.ControllerWidgetMappedInfo = ControllerWidgetMappedInfo
  self.CurrentControllerUIName2ID = nil
end

-- Original source @VehicleControllerWidgetData.lua, lines 38-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.Data.VehicleControllerWidgetData][string:RefreshControllerWidgets]
VehicleControllerWidgetData.RefreshControllerWidgets = function(self, ControllerType)
  if self.ControllerWidgetMappedInfo == nil then
    logerror("[VehicleControllerWidgetData] RefreshControllerWidgets Failed, ControllerWidgetMappedInfo is nullptr")
    return
  end
  self.CurrentControllerUIName2ID = self.ControllerWidgetMappedInfo[ControllerType]
  if self.CurrentControllerUIName2ID == nil then
    logerror("[VehicleControllerWidgetData] RefreshControllerWidgets Failed, ControlUIName2ID is nullptr of Type ", ControllerType)
    return
  end
  if self.ControllerWidgets[self.CurrentControllerUIName2ID] == nil and self.ControllerWidgetHandles[self.CurrentControllerUIName2ID] == nil then
    local fOnCreateCallBack = SafeCallBack(function(self, uiIns)
      local UIName2ID = uiIns.UINavID
      self.ControllerWidgets[UIName2ID] = uiIns
      self.ControllerWidgetHandles[UIName2ID] = nil
      if uiIns ~= nil then
        self.RootPanel:AddChild(uiIns)
        local SubWidgetAnchor = FAnchors()
        SubWidgetAnchor.Minimum = FVector2D(0, 0)
        SubWidgetAnchor.Maximum = FVector2D(1, 1)
        uiIns.Slot:SetAnchors(SubWidgetAnchor)
        uiIns.Slot:SetOffsets(FMargin())
        self:RefreshControlWidgetVisible()
      end
    end, self)
    local Handle = Facade.UIManager:AsyncCreateSubUI(self.CurrentControllerUIName2ID, fOnCreateCallBack, nil)
    self.ControllerWidgetHandles[self.CurrentControllerUIName2ID] = Handle
  end
  self:RefreshControlWidgetVisible()
end

-- Original source @VehicleControllerWidgetData.lua, lines 80-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.Data.VehicleControllerWidgetData][string:RefreshControlWidgetVisible]
VehicleControllerWidgetData.RefreshControlWidgetVisible = function(self)
  for key, widget in pairs(self.ControllerWidgets) do
    if widget ~= nil then
      if key == self.CurrentControllerUIName2ID then
        widget:Show()
      else
        widget:Hide()
      end
    end
  end
end

-- Original source @VehicleControllerWidgetData.lua, lines 92-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.Vehicle.Data.VehicleControllerWidgetData][string:HideControllerWidgets]
VehicleControllerWidgetData.HideControllerWidgets = function(self)
  self.CurrentControllerUIName2ID = nil
  for key, handle in pairs(self.ControllerWidgetHandles) do
    if handle ~= nil then
      handle:CancelLoadProcess()
    end
  end
  self.ControllerWidgetHandles = {}
  for key, widget in pairs(self.ControllerWidgets) do
    if widget ~= nil then
      widget:Hide()
    end
  end
end

return VehicleControllerWidgetData
