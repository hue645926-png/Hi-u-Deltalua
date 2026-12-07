-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.UI.FastEquipSubItemView
-- Debug sources: @FastEquipSubItemView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipSubItemView = {}

-- Original source @FastEquipSubItemView.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipSubItemView][string:Ctor]
FastEquipSubItemView.Ctor = function(self)
  self._wtSelectedFlag = self:Wnd("G_Common_SelectedBox_First", UIWidgetBase)
  self.bSubItemView = true
end

-- Original source @FastEquipSubItemView.lua, lines 17-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipSubItemView][string:OnClicked]
FastEquipSubItemView.OnClicked = function(self)
end

-- Original source @FastEquipSubItemView.lua, lines 27-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipSubItemView][string:RefreshSelectView]
FastEquipSubItemView.RefreshSelectView = function(self, bSelect)
  if bSelect then
    self._wtSelectedFlag:SelfHitTestInvisible()
  else
    self._wtSelectedFlag:Collapsed()
  end
end

return FastEquipSubItemView
