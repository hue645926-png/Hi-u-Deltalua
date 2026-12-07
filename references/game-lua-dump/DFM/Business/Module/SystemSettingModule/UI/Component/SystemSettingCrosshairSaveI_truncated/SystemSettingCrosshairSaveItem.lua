-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSaveI<truncated>
-- Debug sources: @SystemSettingCrosshairSaveItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingCrosshairSaveI_truncated = {}

-- Original source @SystemSettingCrosshairSaveItem.lua, lines 17-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSaveI<truncated>][string:Ctor]
SystemSettingCrosshairSaveI_truncated.Ctor = function(self)
  self._wtName = self:Wnd("DFTextBlock_73", UITextBlock)
  self._wtCompSelected = self:Wnd("WBP_SlotCompSelected", IVSelectedComponent)
  self:Wnd("DFButton_84", UIButton):Event("OnClicked", self._OnSlotSelected, self)
  self._slotIndex = 0
  if IsHD() then
  end
  self:BP_SetColorTable("ColorCrosshair")
end

-- Original source @SystemSettingCrosshairSaveItem.lua, lines 38-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSaveI<truncated>][string:OnClose]
SystemSettingCrosshairSaveI_truncated.OnClose = function(self)
  if IsHD() then
  end
end

-- Original source @SystemSettingCrosshairSaveItem.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSaveI<truncated>][string:OnHide]
SystemSettingCrosshairSaveI_truncated.OnHide = function(self)
end

-- Original source @SystemSettingCrosshairSaveItem.lua, lines 62-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSaveI<truncated>][string:InitData]
SystemSettingCrosshairSaveI_truncated.InitData = function(self, name, slotIndex, desiredSlotIndex, fOnSelected)
  self.name = name
  self._slotIndex = slotIndex
  self.setting = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, slotIndex)
  self._OnSelected = fOnSelected
  self:RefreshView()
  if slotIndex == desiredSlotIndex then
    self:_OnSlotSelected()
  end
end

-- Original source @SystemSettingCrosshairSaveItem.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSaveI<truncated>][string:SetSelected]
SystemSettingCrosshairSaveI_truncated.SetSelected = function(self, bSelected)
  self._wtCompSelected:EnableComponent(bSelected)
end

-- Original source @SystemSettingCrosshairSaveItem.lua, lines 78-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSaveI<truncated>][string:RefreshView]
SystemSettingCrosshairSaveI_truncated.RefreshView = function(self)
  self._wtName:SetText(self.name)
  local imageIndex = self.setting and self.setting.CustomCrossHairCategory or -1
  local colorIndex = self.setting and self.setting.CustomCrossHairColor or -1
  loginfo("SystemSettingCrosshairSaveItem:RefreshView", imageIndex, colorIndex)
  self:BP_SetImageIndexAndColor(imageIndex, colorIndex)
end

-- Original source @SystemSettingCrosshairSaveItem.lua, lines 94-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingCrosshairSaveI<truncated>][string:_OnSlotSelected]
SystemSettingCrosshairSaveI_truncated.OnSlotSelected = function(self)
  self._OnSelected(self._slotIndex)
end

return SystemSettingCrosshairSaveI_truncated
