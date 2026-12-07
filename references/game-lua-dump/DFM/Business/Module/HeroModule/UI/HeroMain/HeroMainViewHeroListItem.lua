-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroListItem
-- Debug sources: @HeroMainViewHeroListItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroMainViewHeroListItem = {}

-- Original source @HeroMainViewHeroListItem.lua, lines 10-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroListItem][string:Ctor]
HeroMainViewHeroListItem.Ctor = function(self)
  loginfo("HeroMainViewHeroListItem:Ctor")
  self._wtHeroItemWrapBox = self:Wnd("DFWrapBox_74", UIWidgetBase)
  self._wtTitleName = self:Wnd("DFTextBlock_46", UITextBlock)
  self._wtImgLine = self:Wnd("DFImage_39", UIImage)
  self._wtHeroItemWrapBox:ClearChildren()
end

-- Original source @HeroMainViewHeroListItem.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroListItem][string:OnClose]
HeroMainViewHeroListItem.OnClose = function(self)
  loginfo("HeroMainViewHeroListItem:OnClose")
  Facade.UIManager:ClearSubUIByParent(self, self._wtHeroItemWrapBox)
end

-- Original source @HeroMainViewHeroListItem.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroListItem][string:SetTitle]
HeroMainViewHeroListItem.SetTitle = function(self, title)
  loginfo("HeroMainViewHeroListItem:SetTitle", title)
  self._wtTitleName:SetText(title)
end

-- Original source @HeroMainViewHeroListItem.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroListItem][string:HideTitle]
HeroMainViewHeroListItem.HideTitle = function(self)
  self._wtTitleName:Collapsed()
  self._wtImgLine:Collapsed()
end

-- Original source @HeroMainViewHeroListItem.lua, lines 33-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroListItem][string:AddHeroItem]
HeroMainViewHeroListItem.AddHeroItem = function(self, instId)
  loginfo("HeroMainViewHeroListItem:AddHeroItem", instId)
  local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.HeroMainViewHeroItem, self._wtHeroItemWrapBox, instId)
  return getfromweak(weakIns)
end

-- Original source @HeroMainViewHeroListItem.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroListItem][string:GetHeroItem]
HeroMainViewHeroListItem.GetHeroItem = function(self, instId)
  loginfo("HeroMainViewHeroListItem:GetHeroItem", instId)
  local weakIns = Facade.UIManager:GetSubUI(self, UIName2ID.HeroMainViewHeroItem, instId)
  return getfromweak(weakIns)
end

-- Original source @HeroMainViewHeroListItem.lua, lines 45-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroMain.HeroMainViewHeroListItem][string:GetInnerSlotPadding]
HeroMainViewHeroListItem.GetInnerSlotPadding = function(self)
  loginfo("HeroMainViewHeroListItem:GetInnerSlotPadding")
  return self._wtHeroItemWrapBox.InnerSlotPadding
end

return HeroMainViewHeroListItem
