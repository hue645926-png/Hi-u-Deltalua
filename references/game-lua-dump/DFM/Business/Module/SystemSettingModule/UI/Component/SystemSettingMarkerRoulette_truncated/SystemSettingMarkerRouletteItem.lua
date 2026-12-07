-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette<truncated>
-- Debug sources: @SystemSettingMarkerRouletteItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingMarkerRoulette_truncated = {}

-- Original source @SystemSettingMarkerRouletteItem.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette<truncated>][string:Ctor]
SystemSettingMarkerRoulette_truncated.Ctor = function(self)
  self._wtIcon = self:Wnd("DFImage_Icon", UIImage)
  self._wtTxt = self:Wnd("DFTextBlock_61", UITextBlock)
  self._wtSelected = self:Wnd("DFButton_0", UIButton)
  self._wtSelected:Event("OnClicked", self.UnSelected, self)
end

-- Original source @SystemSettingMarkerRouletteItem.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette<truncated>][string:OnOpen]
SystemSettingMarkerRoulette_truncated.OnOpen = function(self)
end

-- Original source @SystemSettingMarkerRouletteItem.lua, lines 27-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette<truncated>][string:Init]
SystemSettingMarkerRoulette_truncated.Init = function(self, markerRouletteItem, bSelected, index)
  local newIconPath = markerRouletteItem.MarkerIconPath
  if self._iconPath ~= newIconPath then
    self._iconPath = newIconPath
    self._wtIcon:AsyncSetImagePath(newIconPath)
  end
  self._wtTxt:SetText(markerRouletteItem.MarkerName)
  self.markingLocationType = markerRouletteItem.MarkingLocationType
  self.ID = markerRouletteItem.ID
  self.bSelected = bSelected
  self._selecedIndex = index
  self:CheckIsSelected()
end

-- Original source @SystemSettingMarkerRouletteItem.lua, lines 43-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette<truncated>][string:UpdateSelected]
SystemSettingMarkerRoulette_truncated.UpdateSelected = function(self, bSelected, index)
  if self.bSelected == bSelected and self._selecedIndex == index then
    return
  end
  self.bSelected = bSelected
  self._selecedIndex = index
  self:CheckIsSelected()
end

-- Original source @SystemSettingMarkerRouletteItem.lua, lines 52-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette<truncated>][string:OnDragDetected]
SystemSettingMarkerRoulette_truncated.OnDragDetected = function(self, inGeometry, inDragDropEvent, operation)
  local weakUins = Facade.UIManager:AddSubUI(self, UIName2ID.DragBadgeItemPreview)
  local previewItem = getfromweak(weakUins)
  if previewItem then
    local item = ItemBase:NewIns(self.markingLocationType)
    previewItem.id = self.ID
    previewItem:SetItem(item, self._iconPath)
    if not self._iconPath or self._iconPath == "" then
      previewItem:SetRenderOpacity(0)
    end
  end
  operation.WidgetReference = self
  operation.DefaultDragVisual = previewItem
  return operation
end

-- Original source @SystemSettingMarkerRouletteItem.lua, lines 73-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette<truncated>][string:CheckIsSelected]
SystemSettingMarkerRoulette_truncated.CheckIsSelected = function(self)
  if self.bSelected then
    self._wtSelected:Visible()
    self:SetCppValue("bHandleDrag", false)
  else
    self._wtSelected:Collapsed()
    self:SetCppValue("bHandleDrag", true)
  end
end

-- Original source @SystemSettingMarkerRouletteItem.lua, lines 84-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette<truncated>][string:UnSelected]
SystemSettingMarkerRoulette_truncated.UnSelected = function(self)
  self.bSelected = false
  self._wtSelected:Collapsed()
  self:SetCppValue("bHandleDrag", true)
  Module.SystemSetting.Config.Event.evtOnMarkRoletteUnSelected:Invoke(self.markingLocationType, self._selecedIndex)
end

return SystemSettingMarkerRoulette_truncated
