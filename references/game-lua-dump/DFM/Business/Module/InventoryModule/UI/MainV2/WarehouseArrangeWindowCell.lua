-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell
-- Debug sources: @WarehouseArrangeWindowCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseArrangeWindowCell = {}

-- Original source @WarehouseArrangeWindowCell.lua, lines 18-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:Ctor]
WarehouseArrangeWindowCell.Ctor = function(self)
  self._sortClassID = 0
  self._selectCallbackWrap = nil
  self._checkCallbackWrap = nil
  self._bChecked = false
  self._bSelected = false
  self._wtIcon = self:Wnd("wtIcon", UIImage)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtDragArea = self:Wnd("wtDragArea", WarehouseArrangeWindowCellDragArea)
  self._wtBtnRight = self:Wnd("wtBtnRight", UIButton)
  self._wtBtnRight:Event("OnClicked", self._OnBtnRightClicked, self)
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:OnHide]
WarehouseArrangeWindowCell.OnHide = function(self)
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:GetSortClassID]
WarehouseArrangeWindowCell.GetSortClassID = function(self)
  return self._sortClassID
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 62-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:SetSelected]
WarehouseArrangeWindowCell.SetSelected = function(self, bSelected)
  self._bSelected = bSelected
  self:SetCppValue("BP_bSelected", bSelected)
  self:BP_RefreshStyle()
  if self._selectCallbackWrap then
    self._selectCallbackWrap(self, bSelected)
  end
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 72-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:SetChecked]
WarehouseArrangeWindowCell.SetChecked = function(self, bChecked)
  self._bChecked = bChecked
  self:SetCppValue("BP_bChecked", bChecked)
  self:BP_RefreshStyle()
  if self._checkCallbackWrap then
    self._checkCallbackWrap(self, bChecked)
  end
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:BindSelectCallback]
WarehouseArrangeWindowCell.BindSelectCallback = function(self, callback, caller)
  self._selectCallbackWrap = CreateCallBack(callback, caller)
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:BindCheckCallback]
WarehouseArrangeWindowCell.BindCheckCallback = function(self, callback, caller)
  self._checkCallbackWrap = CreateCallBack(callback, caller)
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 90-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:GetDragArea]
WarehouseArrangeWindowCell.GetDragArea = function(self)
  return self._wtDragArea
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 94-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:Init]
WarehouseArrangeWindowCell.Init = function(self, sortClassID)
  self._sortClassID = sortClassID
  self._wtDragArea:Init(sortClassID)
  local sortClsTable = Facade.TableManager:GetTable("DepositSortClass")
  local row = sortClsTable[tostring(sortClassID)]
  if row then
    self._wtTitle:SetText(row.ClassName)
    self._wtIcon:AsyncSetImagePath(row.ClassIconPath)
  end
  local bChecked = Server.InventoryServer:CheckIsExtenstionFirstType(self._sortClassID)
  self:SetChecked(bChecked)
end

-- Original source @WarehouseArrangeWindowCell.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.MainV2.WarehouseArrangeWindowCell][string:_OnBtnRightClicked]
WarehouseArrangeWindowCell.OnBtnRightClicked = function(self)
  self:SetChecked(not self._bChecked)
end

return WarehouseArrangeWindowCell
