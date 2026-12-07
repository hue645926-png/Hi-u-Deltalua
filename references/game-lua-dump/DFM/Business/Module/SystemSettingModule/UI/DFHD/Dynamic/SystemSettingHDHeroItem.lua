-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem
-- Debug sources: @SystemSettingHDHeroItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDHeroItem = {}

-- Original source @SystemSettingHDHeroItem.lua, lines 31-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:Ctor]
SystemSettingHDHeroItem.Ctor = function(self)
  self._heroId = nil
  self._wtBtn = self:Wnd("Button_112", UIButton)
  self._wtBtn:Event("OnClicked", self._OnClicked, self)
  self._wtBtn:Event("OnHovered", self._OnMouseEnter, self)
  self._wtBtn:Event("OnUnhovered", self._OnMouseLeave, self)
  self._wtIconImage = self:Wnd("Image_Man", UIImage)
  self._wtArmedIcon = self:Wnd("Img_ArmedIcon", UIImage)
  self._wtOperateImage = self:Wnd("DFImage_154", UIImage)
  self._wtOperateImage:Collapsed()
  self._wtSelectImg = self:Wnd("Img_Select", UIWidgetBase)
  self._wtCompSelected = self:Wnd("WBP_SlotCompSelected", UIWidgetBase)
  self._wtCompSelected:SetCppValue("bSwallowClick", false)
  self:SetIsSelected(false)
  self._wtConfigSaved = self:Wnd("wtConfigSaved", UIWidgetBase)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 138-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:RefreshView]
SystemSettingHDHeroItem.RefreshView = function(self)
  local heroInfo = HeroDataTable[self._heroId]
  if heroInfo then
    if heroInfo.Icon then
      self._wtIconImage:AsyncSetImagePath(heroInfo.Icon)
    end
    self._wtArmedIcon:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    local armedForceInfo = ArmedForceDataTable[tostring(heroInfo.armedForceId)]
    self._wtArmedIcon:AsyncSetImagePath(armedForceInfo.Icon)
  else
    self._wtArmedIcon:SetVisibility(ESlateVisibility.Collapsed)
  end
  self:UpdateSelected()
  self:UpdateConfiged()
end

-- Original source @SystemSettingHDHeroItem.lua, lines 156-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:UpdateSelected]
SystemSettingHDHeroItem.UpdateSelected = function(self)
  local bSelected = Module.SystemSetting.Field:GetCurrentHero() == self._heroId
  self:SetIsSelected(bSelected)
  return bSelected
end

-- Original source @SystemSettingHDHeroItem.lua, lines 162-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:_OnClicked]
SystemSettingHDHeroItem.OnClicked = function(self)
  if self._fCallback then
    self._fCallback(self._heroId)
  end
end

-- Original source @SystemSettingHDHeroItem.lua, lines 187-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:OnNativeOnMouseButtonDown]
SystemSettingHDHeroItem.OnNativeOnMouseButtonDown = function(self, inGeometry, inGestureEvent)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:_OnMouseEnter]
SystemSettingHDHeroItem.OnMouseEnter = function(self, _, _)
  if self._fHoverCallback then
    self._fHoverCallback(self._heroId, true)
  end
  self:PlayWidgetAnimAt(self.UnhoverAni, self.UnhoverAni:GetEndTime())
  self:PlayWidgetAnim(self.HoverAni)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 216-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:_OnMouseLeave]
SystemSettingHDHeroItem.OnMouseLeave = function(self, _, _)
  if self._fHoverCallback then
    self._fHoverCallback(self._heroId, false)
  end
  self:PlayWidgetAnimAt(self.HoverAni, self.HoverAni:GetEndTime())
  self:PlayWidgetAnim(self.UnhoverAni)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 224-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:SetAbandonDefaultSelect]
SystemSettingHDHeroItem.SetAbandonDefaultSelect = function(self, abandonDefaultSelect)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 230-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:SetIsSelected]
SystemSettingHDHeroItem.SetIsSelected = function(self, bSelected)
  if bSelected then
    self._wtSelectImg:SetVisibility(ESlateVisibility.HitTestInvisible)
    self._wtCompSelected:SelfHitTestInvisible()
    self._wtOperateImage:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    self._wtSelectImg:SetVisibility(ESlateVisibility.Collapsed)
    self._wtCompSelected:StopWidgetAnim(self._wtCompSelected.selected)
    self._wtOperateImage:SetVisibility(ESlateVisibility.Collapsed)
    self._wtCompSelected:Collapsed()
  end
end

-- Original source @SystemSettingHDHeroItem.lua, lines 250-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:InitData]
SystemSettingHDHeroItem.InitData = function(self, data)
  self._heroId = data.heroId
  self._fCallback = data.fCallback
  self._fHoverCallback = data.fHoverCallback
  self._fGetIsConfiged = data.fGetIsConfiged
  self._itemIndex = data.index
  self:RefreshView()
end

-- Original source @SystemSettingHDHeroItem.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:GetIndex]
SystemSettingHDHeroItem.GetIndex = function(self)
  return self._itemIndex
end

-- Original source @SystemSettingHDHeroItem.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:GetHeroId]
SystemSettingHDHeroItem.GetHeroId = function(self)
  return self._heroId
end

-- Original source @SystemSettingHDHeroItem.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:SetSelectedExpertIcon]
SystemSettingHDHeroItem.SetSelectedExpertIcon = function(self, armId)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 295-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:SetTempLockIcon]
SystemSettingHDHeroItem.SetTempLockIcon = function(self, Id)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 301-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:PlayHideAnim]
SystemSettingHDHeroItem.PlayHideAnim = function(self, time)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 320-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:ToggleLockMask]
SystemSettingHDHeroItem.ToggleLockMask = function(self, bLocked)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 329-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:_AddAllEvent]
SystemSettingHDHeroItem.AddAllEvent = function(self)
end

-- Original source @SystemSettingHDHeroItem.lua, lines 337-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDHeroItem][string:UpdateConfiged]
SystemSettingHDHeroItem.UpdateConfiged = function(self)
  if self._heroId == "0" then
    self._wtConfigSaved:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  if self._fGetIsConfiged and self._fGetIsConfiged(self._heroId) then
    self._wtConfigSaved:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    self._wtConfigSaved:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return SystemSettingHDHeroItem
