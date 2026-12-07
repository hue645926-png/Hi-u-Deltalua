-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMarkComponent
-- Debug sources: @IVMarkComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVMarkComponent = {}

-- Original source @IVMarkComponent.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMarkComponent][string:Ctor]
IVMarkComponent.Ctor = function(self)
end

-- Original source @IVMarkComponent.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMarkComponent][string:RefreshComponent]
IVMarkComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVMarkComponent.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMarkComponent][string:PlayOnce]
IVMarkComponent.PlayOnce = function(self)
  self:PlayWidgetAnim(self.WBP_Itemview_Favorite_PlayOnce)
  return self.WBP_Itemview_Favorite_PlayOnce:GetEndTime()
end

-- Original source @IVMarkComponent.lua, lines 33-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMarkComponent][string:OnWidgetAnimationFinished]
IVMarkComponent.OnWidgetAnimationFinished = function(self, animation)
  if animation == self.WBP_Itemview_Favorite_PlayOnce then
    self:EnableComponent(false)
  end
end

return IVMarkComponent
