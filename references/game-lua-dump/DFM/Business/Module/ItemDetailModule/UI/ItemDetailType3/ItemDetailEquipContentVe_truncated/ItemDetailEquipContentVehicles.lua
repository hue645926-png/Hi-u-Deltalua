-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentVe<truncated>
-- Debug sources: @ItemDetailEquipContentVehicles.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipContentVe_truncated = {}

-- Original source @ItemDetailEquipContentVehicles.lua, lines 13-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentVe<truncated>][string:Ctor]
ItemDetailEquipContentVe_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtVehiclesPanel = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtLevelBar = self:Wnd("DFProgressBar_130", UIProgressBar)
  self._wtVehiclesLevel = self:Wnd("DFTextBlock", UITextBlock)
  self._wtProgressText = self:Wnd("TextBlock_21", UITextBlock)
  self._wtProgressText:SelfHitTestInvisible()
  self._wtDesc = self:Wnd("wDesc", UITextBlock)
  if self._wtDesc then
    self._wtDesc:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailEquipContentVehicles.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentVe<truncated>][string:Reset]
ItemDetailEquipContentVe_truncated.Reset = function(self)
  self._wtVehiclesPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @ItemDetailEquipContentVehicles.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentVe<truncated>][string:SetItem]
ItemDetailEquipContentVe_truncated.SetItem = function(self, item)
  self._itemInfo = item
  self:_SetVehiclesDetail()
end

-- Original source @ItemDetailEquipContentVehicles.lua, lines 37-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentVe<truncated>][string:_SetVehiclesDetail]
ItemDetailEquipContentVe_truncated.SetVehiclesDetail = function(self)
  local VehicleData = Server.VehicleServer:GetMPVehicleUnLockedInfoByID(self._itemInfo.id)
  if not VehicleData or not VehicleData.unlock then
    self._wtVehiclesPanel:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  self._wtVehiclesPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtVehiclesLevel:SetText(tostring(VehicleData.level))
  if VehicleData.next_level_exp ~= 0 then
    self._wtLevelBar:SetPercent(math.min(1, VehicleData.relative_exp / VehicleData.next_level_exp))
    self._wtProgressText:SetText(string.format("%d/%d", VehicleData.relative_exp, VehicleData.next_level_exp))
  else
    self._wtLevelBar:SetPercent(1)
    self._wtProgressText:SetText(string.format("%d/%d", VehicleData.relative_exp, VehicleData.relative_exp))
  end
end

return ItemDetailEquipContentVe_truncated
