-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.UI.FastEquipDragItemView
-- Debug sources: @FastEquipDragItemView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipDragItemView = {}

-- Original source @FastEquipDragItemView.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipDragItemView][string:Ctor]
FastEquipDragItemView.Ctor = function(self)
  self._wtImageIcon = self:Wnd("DragIcon", UIImage)
end

-- Original source @FastEquipDragItemView.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.UI.FastEquipDragItemView][string:SetIcon]
FastEquipDragItemView.SetIcon = function(self, Desc)
  RuntimeIconTool.SetIconByDesc(Desc, self._wtImageIcon)
end

return FastEquipDragItemView
