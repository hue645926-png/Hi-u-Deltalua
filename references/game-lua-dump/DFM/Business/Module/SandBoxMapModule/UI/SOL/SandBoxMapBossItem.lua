-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SOL.SandBoxMapBossItem
-- Debug sources: @SandBoxMapBossItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapBossItem = {}

-- Original source @SandBoxMapBossItem.lua, lines 9-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.SandBoxMapBossItem][string:Ctor]
SandBoxMapBossItem.Ctor = function(self)
  self._wtBossBtn = self:Wnd("DFButton_0", UIButton)
  self._wtBossBtn:Event("OnClicked", self.OnBossClicked, self)
  self._wtLockImage = self:Wnd("DFImage_Lock", UIWidgetBase)
  self._bIsLocked = true
  self._bossType = 0
  self._selected = false
end

-- Original source @SandBoxMapBossItem.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.SandBoxMapBossItem][string:BindClickEvent]
SandBoxMapBossItem.BindClickEvent = function(self, fCallback, caller)
  self._fCallback = fCallback
  self._caller = caller
end

-- Original source @SandBoxMapBossItem.lua, lines 23-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.SandBoxMapBossItem][string:OnBossClicked]
SandBoxMapBossItem.OnBossClicked = function(self)
  if self._selected then
    return
  end
  if self._fCallback and self._caller then
    self._fCallback(self._caller, self._bossType, self._bIsLocked)
  end
end

-- Original source @SandBoxMapBossItem.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.SandBoxMapBossItem][string:SetLocked]
SandBoxMapBossItem.SetLocked = function(self, bLocked)
  self._bIsLocked = bLocked
  if bLocked then
    self._wtLockImage:SelfHitTestInvisible()
  else
    self._wtLockImage:Collapsed()
  end
end

-- Original source @SandBoxMapBossItem.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.SandBoxMapBossItem][string:GetIsLocked]
SandBoxMapBossItem.GetIsLocked = function(self)
  return self._bIsLocked
end

-- Original source @SandBoxMapBossItem.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.SandBoxMapBossItem][string:SetBossType]
SandBoxMapBossItem.SetBossType = function(self, bossType)
  self._bossType = bossType
end

-- Original source @SandBoxMapBossItem.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.SandBoxMapBossItem][string:SetSelect]
SandBoxMapBossItem.SetSelect = function(self, bSelect, bNeedEffect)
  self._selected = bSelect
  self:SetIsSelected(bSelect and bNeedEffect)
end

return SandBoxMapBossItem
