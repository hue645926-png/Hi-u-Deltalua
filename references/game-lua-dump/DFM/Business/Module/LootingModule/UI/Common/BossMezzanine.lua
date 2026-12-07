-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.BossMezzanine
-- Debug sources: @BossMezzanine.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BossMezzanine = {}

-- Original source @BossMezzanine.lua, lines 8-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.BossMezzanine][string:Ctor]
BossMezzanine.Ctor = function(self)
  self._timer = nil
  self._parent = nil
end

-- Original source @BossMezzanine.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.BossMezzanine][string:OnInitExtraData]
BossMezzanine.OnInitExtraData = function(self, parent)
  self._parent = parent
end

-- Original source @BossMezzanine.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.BossMezzanine][string:OnHide]
BossMezzanine.OnHide = function(self)
  loginfo("BossMezzanine:OnHide")
  self:StopAnimIn()
end

-- Original source @BossMezzanine.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.BossMezzanine][string:Destroy]
BossMezzanine.Destroy = function(self)
  self._parent = nil
end

-- Original source @BossMezzanine.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.BossMezzanine][string:OnAnimFinished]
BossMezzanine.OnAnimFinished = function(self, anim)
  loginfo("BossMezzanine:OnAnimFinished", anim)
  if anim == self.Anim_in then
    self:StopAnimIn()
  end
end

-- Original source @BossMezzanine.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.BossMezzanine][string:PlayAnimIn]
BossMezzanine.PlayAnimIn = function(self)
  loginfo("BossMezzanine:PlayAnimIn")
  self:PlayWidgetAnim(self.Anim_in)
  self:CancelTimer()
  self._timer = Timer.DelayCall(self.Anim_in:GetEndTime(), BossMezzanine.StopAnimIn, self)
end

-- Original source @BossMezzanine.lua, lines 41-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.BossMezzanine][string:StopAnimIn]
BossMezzanine.StopAnimIn = function(self)
  loginfo("BossMezzanine:StopAnimIn")
  self:CancelTimer()
  self:StopAllAnimations()
  if self._parent then
    self._parent:RemoveLootingMezzanine()
    self._parent = nil
  end
end

-- Original source @BossMezzanine.lua, lines 51-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.BossMezzanine][string:CancelTimer]
BossMezzanine.CancelTimer = function(self)
  if self._timer then
    Timer.CancelDelay(self._timer)
    self._timer = nil
  end
end

return BossMezzanine
