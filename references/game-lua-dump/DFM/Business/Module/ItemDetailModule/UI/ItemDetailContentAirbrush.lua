-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAirbrush
-- Debug sources: @ItemDetailContentAirbrush.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentAirbrush = {}

-- Original source @ItemDetailContentAirbrush.lua, lines 13-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAirbrush][string:Ctor]
ItemDetailContentAirbrush.Ctor = function(self)
  self._itemInfo = nil
  self._wtAorbrushBox = self:Wnd("AirbrushVerticalBox", UIWidgetBase)
  self._wtTankCountLabel = self:Wnd("wTankCountLabel", UITextBlock)
  self._wtNitrogenCountLabel = self:Wnd("wNitrogenCountLabel", UITextBlock)
  self._wtTankProcess = self:Wnd("wProcess1", UIWidgetBase)
  self._wtNitrogenProcess = self:Wnd("wProcess2", UIWidgetBase)
end

-- Original source @ItemDetailContentAirbrush.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAirbrush][string:SetItem]
ItemDetailContentAirbrush.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetAirbrushDetail()
end

-- Original source @ItemDetailContentAirbrush.lua, lines 30-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentAirbrush][string:_SetAirbrushDetail]
ItemDetailContentAirbrush.SetAirbrushDetail = function(self)
  local desc = self._itemInfo:GetRawDescObj()
  local weaponFeature = self._itemInfo:GetFeature(EFeatureType.Weapon)
  local airbrushPotInfo = weaponFeature:GetAirbrushPotInfo()
  local widgets = {
    {
      numText = self._wtTankCountLabel,
      progressBar = self._wtTankProcess:Wnd("wProgressBar", UIProgressBar),
      root = self._wtTankProcess
    },
    {
      numText = self._wtNitrogenCountLabel,
      progressBar = self._wtNitrogenProcess:Wnd("wProgressBar", UIProgressBar),
      root = self._wtNitrogenProcess
    }
  }
  self._wtTankProcess:SetVisibility(ESlateVisibility.Collapsed)
  self._wtNitrogenProcess:SetVisibility(ESlateVisibility.Collapsed)
  for i = 1, #airbrushPotInfo do
    local widget
    if airbrushPotInfo[i].IsBurnningPot then
      widget = widgets[1]
    else
      widget = widgets[2]
    end
    self:_SetProcess(airbrushPotInfo[i].UseCnt, airbrushPotInfo[i].MaxUseCnt, widget.numText, widget.progressBar)
    widget.root:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

return ItemDetailContentAirbrush
