-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVBgComponent
-- Debug sources: @IVBgComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVBgComponent = {}

-- Original source @IVBgComponent.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVBgComponent][string:Ctor]
IVBgComponent.Ctor = function(self)
  self._wtItemBg = self:Wnd("wtItemBg", UIImage)
end

-- Original source @IVBgComponent.lua, lines 23-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVBgComponent][string:RefreshComponent]
IVBgComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  self:SetBgType()
end

-- Original source @IVBgComponent.lua, lines 37-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVBgComponent][string:SetBgType]
IVBgComponent.SetBgType = function(self)
  local type
  if self:IsSpecialQuality() then
    type = 0
  elseif self:IsCommonItemView() or self:IsCollectionRoomItemView() then
    type = 1
  elseif self._itemview == Module.CommonWidget.Config.EIVItemViewMode.CommonSlotItemView then
    type = 2
  else
    type = 3
  end
  self:Settype(type)
end

-- Original source @IVBgComponent.lua, lines 52-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVBgComponent][string:SetBGIcon]
IVBgComponent.SetBGIcon = function(self, iconPath)
  self:Settype(4)
end

return IVBgComponent
