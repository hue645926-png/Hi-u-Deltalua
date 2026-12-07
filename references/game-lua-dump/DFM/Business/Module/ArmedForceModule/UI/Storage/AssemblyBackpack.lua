-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack
-- Debug sources: @AssemblyBackpack.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyBackpack = {}

-- Original source @AssemblyBackpack.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:Ctor]
AssemblyBackpack.Ctor = function(self)
  self._wtMainScrollBox = self:Wnd("wtMainScrollBox", UIScrollBox)
  self._wtUpMask = self:Wnd("wtUpMask", CommonDragDropMask)
  self._wtDownMask = self:Wnd("wtDownMask", CommonDragDropMask)
  self:_InitAutoScrollWidget()
end

-- Original source @AssemblyBackpack.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:OnClose]
AssemblyBackpack.OnClose = function(self)
end

-- Original source @AssemblyBackpack.lua, lines 31-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:OnShow]
AssemblyBackpack.OnShow = function(self)
  if self._wtUpMask then
    self._wtUpMask:Collapsed()
  end
  if self._wtDownMask then
    self._wtDownMask:Collapsed()
  end
  if self._autoScrollWidget then
    self._autoScrollWidget:EnableComponent(true)
  end
end

-- Original source @AssemblyBackpack.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:OnHide]
AssemblyBackpack.OnHide = function(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:EnableComponent(false)
  end
end

-- Original source @AssemblyBackpack.lua, lines 48-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:Destroy]
AssemblyBackpack.Destroy = function(self)
  if self._autoScrollWidget then
    self._autoScrollWidget:Release()
    self._autoScrollWidget = nil
  end
end

-- Original source @AssemblyBackpack.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:OnDragLeave]
AssemblyBackpack.OnDragLeave = function(self, inDragDropEvent, operation)
  Module.ArmedForce.Config.evtOnDragLeaveAssemblyBackpack:Invoke(true)
end

-- Original source @AssemblyBackpack.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:OnDragEnter]
AssemblyBackpack.OnDragEnter = function(self, inDragDropEvent, operation)
  Module.ArmedForce.Config.evtOnDragLeaveAssemblyBackpack:Invoke(false)
end

-- Original source @AssemblyBackpack.lua, lines 76-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:_InitAutoScrollWidget]
AssemblyBackpack.InitAutoScrollWidget = function(self)
  local param = {}
  param.upMask = self._wtUpMask
  param.downMask = self._wtDownMask
  param.scrollSpeed = DFMGlobalConst.GetDepositConstNumber("AutoScrollSpeed", InventoryConfig.AUTO_SCROLL_SPEED)
  param.bindScrollBox = self._wtMainScrollBox
  param.scrollCaller = self
  self._autoScrollWidget = Module.CommonWidget:CreateScrollComponent(param, self)
  local LootingConfig = Module.Looting.Config
  self._autoScrollWidget:SetConstantAccelerationMode(LootingConfig.SCROLL_ACCELERATION, LootingConfig.SCROLL_MIN_SPEED, LootingConfig.SCROLL_MAX_SPEED)
end

-- Original source @AssemblyBackpack.lua, lines 92-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:_navUpAutoScroll]
AssemblyBackpack.navUpAutoScroll = function(self, bShow)
  if bShow then
    self._wtUpMask:Visible()
  else
    self._wtUpMask:Collapsed()
  end
end

-- Original source @AssemblyBackpack.lua, lines 100-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Storage.AssemblyBackpack][string:_navDownAutoScroll]
AssemblyBackpack.navDownAutoScroll = function(self, bShow)
  if bShow then
    self._wtDownMask:Visible()
  else
    self._wtDownMask:Collapsed()
  end
end

return AssemblyBackpack
