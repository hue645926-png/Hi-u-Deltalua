-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.WeaponAttributeDisplayItem
-- Debug sources: @WeaponAttributeDisplayItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponAttributeDisplayItem = {}

-- Original source @WeaponAttributeDisplayItem.lua, lines 9-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponAttributeDisplayItem][string:Ctor]
WeaponAttributeDisplayItem.Ctor = function(self)
  self._wName = self:Wnd("TextBlock_2", UITextBlock)
  self._wValue = self:Wnd("TextBlock_73", UITextBlock)
end

-- Original source @WeaponAttributeDisplayItem.lua, lines 14-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponAttributeDisplayItem][string:UpdateView]
WeaponAttributeDisplayItem.UpdateView = function(self, displayName, value, needValue)
  local needValue = setdefault(needValue, 0)
  self._wName:SetText(displayName)
  self._wValue:SetText(math.floor(value))
  self._wtProgressBar:SetPercent(value / 100)
  if not (0 < needValue) or value < needValue then
  else
  end
end

return WeaponAttributeDisplayItem
