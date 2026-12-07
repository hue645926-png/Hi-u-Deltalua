-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelTypeCheckCell
-- Debug sources: @SystemSettingPanelTypeCheckCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingPanelTypeCheckCell = {}

-- Original source @SystemSettingPanelTypeCheckCell.lua, lines 14-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelTypeCheckCell][string:Ctor]
SystemSettingPanelTypeCheckCell.Ctor = function(self)
  self._sortClassID = 0
  self._checkCallbackWrap = nil
  self._bChecked = false
  self._bSelected = false
  self._wtIcon = self:Wnd("wtIcon", UIImage)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtCheckBtn = self:Wnd("wtCheckBtn", UIButton)
  self._wtCheckBtn:Event("OnCheckStateChanged", self._OnCheckBtnClicked, self)
end

-- Original source @SystemSettingPanelTypeCheckCell.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelTypeCheckCell][string:GetSortClassID]
SystemSettingPanelTypeCheckCell.GetSortClassID = function(self)
  return self._sortClassID
end

-- Original source @SystemSettingPanelTypeCheckCell.lua, lines 31-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelTypeCheckCell][string:SetChecked]
SystemSettingPanelTypeCheckCell.SetChecked = function(self, bChecked)
  self._bChecked = bChecked
  if self._checkCallbackWrap then
    self._checkCallbackWrap(self, bChecked)
  end
end

-- Original source @SystemSettingPanelTypeCheckCell.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelTypeCheckCell][string:BindCheckCallback]
SystemSettingPanelTypeCheckCell.BindCheckCallback = function(self, callback, caller)
  self._checkCallbackWrap = CreateCallBack(callback, caller)
end

-- Original source @SystemSettingPanelTypeCheckCell.lua, lines 43-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelTypeCheckCell][string:Init]
SystemSettingPanelTypeCheckCell.Init = function(self, sortClassID)
  self._sortClassID = sortClassID
  local sortClsTable = Facade.TableManager:GetTable("DepositSortClass")
  local row = sortClsTable[tostring(sortClassID)]
  if row then
    self._wtTitle:SetText(row.ClassName)
    self._wtIcon:AsyncSetImagePath(row.ClassIconPath)
  end
  local bChecked = Server.InventoryServer:CheckIsExtenstionFirstType(self._sortClassID)
  self._wtCheckBtn:SetIsChecked(bChecked, false)
  self:SetChecked(bChecked)
end

-- Original source @SystemSettingPanelTypeCheckCell.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPanelTypeCheckCell][string:_OnCheckBtnClicked]
SystemSettingPanelTypeCheckCell.OnCheckBtnClicked = function(self, isCheck)
  self:SetChecked(isCheck)
end

return SystemSettingPanelTypeCheckCell
