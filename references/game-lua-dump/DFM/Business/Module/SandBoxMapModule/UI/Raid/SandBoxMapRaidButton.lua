-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton
-- Debug sources: @SandBoxMapRaidButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapRaidButton = {}

-- Original source @SandBoxMapRaidButton.lua, lines 9-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:Ctor]
SandBoxMapRaidButton.Ctor = function(self)
  self._wtBtn = self:Wnd("DFButton", UIButton)
  self._wtText = self:Wnd("DFTextBlock_8", UITextBlock)
  self._wtLockIcon = self:Wnd("DFImage", UIImage)
  self._bLocked = false
  self._wtBtn:Event("OnPressed", self.OnPressed, self)
  self._wtBtn:Event("OnReleased", self.OnReleased, self)
  if IsHD() then
    self._wtBtn:Event("OnHovered", self.OnHovered, self)
    self._wtBtn:Event("OnUnhovered", self.OnUnhovered, self)
  end
  self._select = false
  self:SetNormal()
end

-- Original source @SandBoxMapRaidButton.lua, lines 25-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:Event]
SandBoxMapRaidButton.Event = function(self, event, fcallback, Inst, ...)
  if self._wtBtn then
    self._wtBtn:Event(event, fcallback, Inst, ...)
  else
    logerror("[SandBoxMapRaidButton] btn not exist!")
  end
end

-- Original source @SandBoxMapRaidButton.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:OnOpen]
SandBoxMapRaidButton.OnOpen = function(self)
end

-- Original source @SandBoxMapRaidButton.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:SetIsLocked]
SandBoxMapRaidButton.SetIsLocked = function(self, bLock)
  if self._bLocked ~= bLock then
    self._bLocked = bLock
    self:SetNormal()
  end
end

-- Original source @SandBoxMapRaidButton.lua, lines 44-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:ShowReddot]
SandBoxMapRaidButton.ShowReddot = function(self, bShow)
end

-- Original source @SandBoxMapRaidButton.lua, lines 47-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:OnPressed]
SandBoxMapRaidButton.OnPressed = function(self)
  loginfo("[SandBoxMapRaidButton] btn press!")
  if self._select then
    return
  end
  if self._bLocked then
    self:SetType(5)
  else
    self:SetType(2)
  end
end

-- Original source @SandBoxMapRaidButton.lua, lines 59-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:OnReleased]
SandBoxMapRaidButton.OnReleased = function(self)
  loginfo("[SandBoxMapRaidButton] btn release!")
  if self._select then
    return
  end
  self:SetNormal()
end

-- Original source @SandBoxMapRaidButton.lua, lines 67-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:OnHovered]
SandBoxMapRaidButton.OnHovered = function(self)
  loginfo("[SandBoxMapRaidButton] btn hover!")
  if self._select then
    return
  end
  if self._bLocked then
    self:SetType(4)
  else
    self:SetType(1)
  end
end

-- Original source @SandBoxMapRaidButton.lua, lines 79-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:OnUnhovered]
SandBoxMapRaidButton.OnUnhovered = function(self)
  loginfo("[SandBoxMapRaidButton] btn unhover!")
  if self._select then
    return
  end
  self:SetNormal()
end

-- Original source @SandBoxMapRaidButton.lua, lines 87-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:SetNormal]
SandBoxMapRaidButton.SetNormal = function(self)
  loginfo("[SandBoxMapRaidButton] btn set normal!")
  if self._select then
    if self._bLocked then
      self:SetType(7)
    else
      self:SetType(6)
    end
  elseif self._bLocked then
    self:SetType(3)
  else
    self:SetType(0)
  end
end

-- Original source @SandBoxMapRaidButton.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:SetText]
SandBoxMapRaidButton.SetText = function(self, content)
  self._wtText:SetText(content)
end

-- Original source @SandBoxMapRaidButton.lua, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:Select]
SandBoxMapRaidButton.Select = function(self)
  self._select = true
  self:SetNormal()
end

-- Original source @SandBoxMapRaidButton.lua, lines 113-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:Unselect]
SandBoxMapRaidButton.Unselect = function(self)
  self._select = false
  self:SetNormal()
end

-- Original source @SandBoxMapRaidButton.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:SetSubMode]
SandBoxMapRaidButton.SetSubMode = function(self, subMode)
  self._subMode = subMode
end

-- Original source @SandBoxMapRaidButton.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.Raid.SandBoxMapRaidButton][string:GetSubMode]
SandBoxMapRaidButton.GetSubMode = function(self)
  return self._subMode
end

return SandBoxMapRaidButton
