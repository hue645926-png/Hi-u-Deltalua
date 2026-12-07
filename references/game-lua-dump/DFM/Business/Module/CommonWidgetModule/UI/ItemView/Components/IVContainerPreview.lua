-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVContainerPreview
-- Debug sources: @IVContainerPreview.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVContainerPreview = {}

-- Original source @IVContainerPreview.lua, lines 19-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVContainerPreview][string:Ctor]
IVContainerPreview.Ctor = function(self)
  self._bindSlot = nil
  self.UNIT_LENGTH = 16
  self._wtRootSizeBox = self:Wnd("wtRootSizeBox", UIWidgetBase)
  self._wtGridImg = self:Wnd("wtGridImg", UIImage)
  self._gridDynamicMaterial = self._wtGridImg:GetDynamicMaterial()
end

-- Original source @IVContainerPreview.lua, lines 29-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVContainerPreview][string:Destroy]
IVContainerPreview.Destroy = function(self)
  if isvalid(self._maskTex) then
    ULuaExtension.DeleteTransientTexture(self._maskTex)
    self._maskTex = nil
  end
end

-- Original source @IVContainerPreview.lua, lines 36-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVContainerPreview][string:RefreshComponent]
IVContainerPreview.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  self._bindSlot = self._item.InSlot
  if self._bindSlot and self._bindSlot:IsEquipContainerSlot() and self._bindSlot.SlotType ~= ESlotType.KeyChain then
    self:_UpdateGrid()
  else
    self:Collapsed()
  end
end

-- Original source @IVContainerPreview.lua, lines 49-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVContainerPreview][string:_CreateMaskTex]
IVContainerPreview.CreateMaskTex = function(self, length, height)
  if self._maskTex then
    ULuaExtension.DeleteTransientTexture(self._maskTex)
    self._maskTex = nil
  end
  if 0 < length and 0 < height then
    self._maskTex = ULuaExtension.CreateTransientTexture(length, height)
  end
  return self._maskTex
end

-- Original source @IVContainerPreview.lua, lines 61-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVContainerPreview][string:_UpdateGrid]
IVContainerPreview.UpdateGrid = function(self)
  local containerSlotType = self._bindSlot:GetContainerSlotType()
  local containerSlot = Server.InventoryServer:GetSlot(containerSlotType, self._bindSlot:GetSlotGroup())
  local length = containerSlot.Length
  local height = containerSlot.Width
  self._wtRootSizeBox:SetWidthOverride(length * IVContainerPreview.UNIT_SIZE)
  self._wtRootSizeBox:SetHeightOverride(height * IVContainerPreview.UNIT_SIZE)
  local gridData = {}
  local occupyData = {}
  for i = 1, height do
    for j = 1, length do
      table.insert(gridData, 0)
      if containerSlot:IsPosOccupied(j - 1, i - 1, 1, 1) then
        table.insert(occupyData, 0)
      else
        table.insert(occupyData, 1)
      end
    end
  end
  self:_CreateMaskTex(length, height)
  if self._maskTex then
    ULuaExtension.SetVectorDataToTexture2D(self._maskTex, length, height, gridData, occupyData)
    self._gridDynamicMaterial:SetTextureParameterValue("ParamTexture", self._maskTex)
    self._gridDynamicMaterial:SetScalarParameterValue("col", length)
    self._gridDynamicMaterial:SetScalarParameterValue("row", height)
    self._wtGridImg:SelfHitTestInvisible()
  else
    self._wtGridImg:Collapsed()
  end
end

return IVContainerPreview
