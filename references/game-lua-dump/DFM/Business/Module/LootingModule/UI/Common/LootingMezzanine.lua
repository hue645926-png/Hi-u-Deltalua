-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine
-- Debug sources: @LootingMezzanine.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingMezzanine = {}

-- Original source @LootingMezzanine.lua, lines 8-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine][string:Ctor]
LootingMezzanine.Ctor = function(self)
  self._timer = nil
  self._parent = nil
end

-- Original source @LootingMezzanine.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine][string:OnInitExtraData]
LootingMezzanine.OnInitExtraData = function(self, parent)
  self._parent = parent
end

-- Original source @LootingMezzanine.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine][string:OnHide]
LootingMezzanine.OnHide = function(self)
  loginfo("LootingMezzanine:OnHide")
  self:StopAnimIn()
end

-- Original source @LootingMezzanine.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine][string:Destroy]
LootingMezzanine.Destroy = function(self)
  self._parent = nil
end

-- Original source @LootingMezzanine.lua, lines 27-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine][string:OnAnimFinished]
LootingMezzanine.OnAnimFinished = function(self, anim)
  loginfo("LootingMezzanine:OnAnimFinished", anim)
  if anim == self.Anim_in then
    self:StopAnimIn()
  end
end

-- Original source @LootingMezzanine.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine][string:PlayAnimIn]
LootingMezzanine.PlayAnimIn = function(self)
  loginfo("LootingMezzanine:PlayAnimIn")
  self:PlayWidgetAnim(self.Anim_in)
  Facade.SoundManager:PlayUIAudioEvent("RelinkInterlayerSearchStart")
  self:CancelTimer()
  self._timer = Timer.DelayCall(self.Anim_in:GetEndTime(), LootingMezzanine.StopAnimIn, self)
end

-- Original source @LootingMezzanine.lua, lines 42-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine][string:StopAnimIn]
LootingMezzanine.StopAnimIn = function(self)
  loginfo("LootingMezzanine:StopAnimIn")
  self:CancelTimer()
  self:StopAllAnimations()
  Facade.SoundManager:PlayUIAudioEvent("RelinkInterlayerSearchStop")
  if self._parent then
    self._parent:RemoveLootingMezzanine()
    self._parent = nil
  end
end

-- Original source @LootingMezzanine.lua, lines 53-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Common.LootingMezzanine][string:CancelTimer]
LootingMezzanine.CancelTimer = function(self)
  if self._timer then
    Timer.CancelDelay(self._timer)
    self._timer = nil
  end
end

return LootingMezzanine
