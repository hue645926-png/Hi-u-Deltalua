-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutBasePanel
-- Debug sources: @VehicleLayoutBasePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleLayoutBasePanel = {}

-- Original source @VehicleLayoutBasePanel.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutBasePanel][string:Ctor]
VehicleLayoutBasePanel.Ctor = function(self)
  self._wtButtonStylePanel = self:Wnd("CanvasPanel_Buttonstyle", UIWidgetBase)
  self._wtGliderStylePanel = self:Wnd("CanvasPanel_GliderStyle", UIWidgetBase)
  self._wtJoyStickStylePanel = self:Wnd("CanvasPanel_JoyStickStyle", UIWidgetBase)
end

-- Original source @VehicleLayoutBasePanel.lua, lines 17-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.CustomLayout.VehicleLayoutBasePanel][string:SwitchLayout]
VehicleLayoutBasePanel.SwitchLayout = function(self, vehicleMode)
  self._wtButtonStylePanel:Collapsed()
  self._wtGliderStylePanel:Collapsed()
  self._wtJoyStickStylePanel:Collapsed()
  if vehicleMode == EVehicleMode.Button then
    self._curLayoutName = "ButtonStyle"
    self._wtButtonStylePanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  elseif vehicleMode == EVehicleMode.Glider then
    self._curLayoutName = "GliderStyle"
    self._wtGliderStylePanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  elseif vehicleMode == EVehicleMode.JoyStick then
    self._curLayoutName = "JoyStickStyle"
    self._wtJoyStickStylePanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

return VehicleLayoutBasePanel
