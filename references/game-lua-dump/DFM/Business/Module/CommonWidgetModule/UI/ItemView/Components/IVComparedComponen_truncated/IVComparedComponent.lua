-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComparedComponen<truncated>
-- Debug sources: @IVComparedComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVComparedComponen_truncated = {}

-- Original source @IVComparedComponent.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComparedComponen<truncated>][string:Ctor]
IVComparedComponen_truncated.Ctor = function(self)
end

-- Original source @IVComparedComponent.lua, lines 20-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComparedComponen<truncated>][string:PlayComponentAnim]
IVComparedComponen_truncated.PlayComponentAnim = function(self)
  self:PlayWidgetAnim(self.WBP_Itemview_Repair_PlayOnce)
end

-- Original source @IVComparedComponent.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVComparedComponen<truncated>][string:SetWidgetType]
IVComparedComponen_truncated.SetWidgetType = function(self, bImprove)
  if bImprove then
    self:SetType(1)
  else
    self:SetType(0)
  end
end

return IVComparedComponen_truncated
