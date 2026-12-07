-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMissionComponent
-- Debug sources: @IVMissionComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVMissionComponent = {}

-- Original source @IVMissionComponent.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMissionComponent][string:Ctor]
IVMissionComponent.Ctor = function(self)
end

-- Original source @IVMissionComponent.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMissionComponent][string:RefreshComponent]
IVMissionComponent.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
end

-- Original source @IVMissionComponent.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMissionComponent][string:SetMissionIcon]
IVMissionComponent.SetMissionIcon = function(self)
  self:SetType(0)
end

-- Original source @IVMissionComponent.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMissionComponent][string:PlayOnce]
IVMissionComponent.PlayOnce = function(self, AnimPlayCount)
  AnimPlayCount = setdefault(AnimPlayCount, 1)
  self:PlayWidgetAnim(self.WBP_Itemview_Favorite_PlayOnce, AnimPlayCount)
end

-- Original source @IVMissionComponent.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMissionComponent][string:PlayLoop]
IVMissionComponent.PlayLoop = function(self)
  self:PlayWidgetAnim(self.WBP_Itemview_Favorite_loop, 0)
end

-- Original source @IVMissionComponent.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMissionComponent][string:IsPlayingPlayOnceAnim]
IVMissionComponent.IsPlayingPlayOnceAnim = function(self)
  return self:IsAnimationPlaying(self.WBP_Itemview_Favorite_PlayOnce)
end

return IVMissionComponent
