-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelSortOrderCell
-- Debug sources: @SystemSettingPanelSortOrderCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingPanelSortOrderCell = {}

-- Original source @SystemSettingPanelSortOrderCell.lua, lines 14-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelSortOrderCell][string:Ctor]
SystemSettingPanelSortOrderCell.Ctor = function(self)
  self._sortClassID = 0
  self._selectCallbackWrap = nil
  self._bChecked = false
  self._bSelected = false
  self._wtIcon = self:Wnd("wtIcon", UIImage)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtDragArea = self:Wnd("wtDragArea", Module.CommonWidget:GetDragAreaClass())
end

-- Original source @SystemSettingPanelSortOrderCell.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelSortOrderCell][string:GetSortClassID]
SystemSettingPanelSortOrderCell.GetSortClassID = function(self)
  return self._sortClassID
end

-- Original source @SystemSettingPanelSortOrderCell.lua, lines 30-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelSortOrderCell][string:SetSelected]
SystemSettingPanelSortOrderCell.SetSelected = function(self, bSelected)
  self._bSelected = bSelected
  self:SetCppValue("BpSelected", bSelected)
  self:BP_SetStyle()
  if self._selectCallbackWrap then
    self._selectCallbackWrap(self, bSelected)
  end
end

-- Original source @SystemSettingPanelSortOrderCell.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelSortOrderCell][string:BindSelectCallback]
SystemSettingPanelSortOrderCell.BindSelectCallback = function(self, callback, caller)
  self._selectCallbackWrap = CreateCallBack(callback, caller)
end

-- Original source @SystemSettingPanelSortOrderCell.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelSortOrderCell][string:GetDragArea]
SystemSettingPanelSortOrderCell.GetDragArea = function(self)
  return self._wtDragArea
end

-- Original source @SystemSettingPanelSortOrderCell.lua, lines 48-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelSortOrderCell][string:Init]
SystemSettingPanelSortOrderCell.Init = function(self, sortClassID)
  self._sortClassID = sortClassID
  local sortClsTable = Facade.TableManager:GetTable("DepositSortClass")
  local row = sortClsTable[tostring(sortClassID)]
  if row then
    self._wtTitle:SetText(row.ClassName)
    self._wtIcon:AsyncSetImagePath(row.ClassIconPath)
  end
end

return SystemSettingPanelSortOrderCell
