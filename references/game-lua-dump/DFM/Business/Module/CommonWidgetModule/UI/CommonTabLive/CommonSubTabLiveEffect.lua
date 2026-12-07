-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect
-- Debug sources: @CommonSubTabLiveEffect.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSubTabLiveEffect = {}

-- Original source @CommonSubTabLiveEffect.lua, lines 13-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:Ctor]
CommonSubTabLiveEffect.Ctor = function(self)
  self._wtSubBtn = self:Wnd("wtSubTabBtn", UIButton)
  self._wtSubBtn:Event("OnHovered", self._OnSubTabHovered, self)
  self._wtSubBtn:Event("OnUnhovered", self._OnSubTabUnhoverd, self)
  self._wtSubBtn:Event("OnReleased", self._OnSubTabReleased, self)
  self._wtSizeBox = self:Wnd("wtSizeBoxTab", UIWidgetBase)
  self._wtItemSymbol = self:Wnd("wtImage_ItemSymbol", UIImage)
  self._wtTbTabTitle = self:Wnd("wtText_Title", UITextBlock)
  self._wtCanvasClickPlay = self:Wnd("wtCanvasPanel_ClickPlay", UIWidgetBase)
  self._wtCanvasHoverPlay = self:Wnd("DFCanvasPanel_hoverPlay", UIWidgetBase)
  self._wtImgBottomLine = self:Wnd("wtImage_01", UIImage)
  self:SetIsLocked(false)
  self._bSelected = self.bpIsSelected or false
  self._wtSubBtn:OverLoadSound(DFMAudioRes.UITab)
end

-- Original source @CommonSubTabLiveEffect.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:OnInitExtraData]
CommonSubTabLiveEffect.OnInitExtraData = function(self, tabId)
  self.tabId = tabId
end

-- Original source @CommonSubTabLiveEffect.lua, lines 36-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:OnOpen]
CommonSubTabLiveEffect.OnOpen = function(self)
end

-- Original source @CommonSubTabLiveEffect.lua, lines 39-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:_OnSubTabHovered]
CommonSubTabLiveEffect.OnSubTabHovered = function(self)
  if not self._bSelected then
    UWidgetUtil.SetVisible(self._wtCanvasHoverPlay, true)
    self:StopAllAnimations()
    self:PlayWidgetAnim(self.WBP_CommonSubTabLiveS2_hovered)
  else
    UWidgetUtil.SetVisible(self._wtCanvasHoverPlay, false)
  end
end

-- Original source @CommonSubTabLiveEffect.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:_OnSubTabReleased]
CommonSubTabLiveEffect.OnSubTabReleased = function(self)
  UWidgetUtil.SetVisible(self._wtCanvasHoverPlay, false)
end

-- Original source @CommonSubTabLiveEffect.lua, lines 57-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:OnAnimFinished]
CommonSubTabLiveEffect.OnAnimFinished = function(self, anim)
  if anim == self.WBP_CommonSubTabLiveS2_hovered then
  elseif anim == self.WBP_CommonSubTabLiveS2_unhovered then
    UWidgetUtil.SetVisible(self._wtCanvasHoverPlay, false)
  elseif anim == self.WBP_CommonSubTabLiveS2_uncheckedUp then
    UWidgetUtil.SetVisible(self._wtCanvasHoverPlay, false)
  end
end

-- Original source @CommonSubTabLiveEffect.lua, lines 68-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:Itf_SetClicked]
CommonSubTabLiveEffect.Itf_SetClicked = function(self, bSelected)
  if bSelected then
    UWidgetUtil.SetVisible(self._wtCanvasClickPlay, true)
    UWidgetUtil.SetVisible(self._wtCanvasHoverPlay, false)
    self:StopAllAnimations()
    self:PlayWidgetAnim(self.WBP_CommonSubTabLiveS2_uncheckedUp)
  else
    UWidgetUtil.SetVisible(self._wtCanvasClickPlay, false)
  end
  self:bp_Selected(bSelected)
  self._bSelected = bSelected
end

-- Original source @CommonSubTabLiveEffect.lua, lines 81-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:Itf_SetIsLastTab]
CommonSubTabLiveEffect.Itf_SetIsLastTab = function(self, bLast)
  if bLast then
    self._wtImgBottomLine:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtImgBottomLine:SetVisibility(ESlateVisibility.HitTestInvisible)
  end
end

-- Original source @CommonSubTabLiveEffect.lua, lines 92-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:SetItemSymbolByPath]
CommonSubTabLiveEffect.SetItemSymbolByPath = function(self, path)
  self._wtItemSymbol:AsyncSetImagePath(path)
  self._wtItemSymbol:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtTbTabTitle:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @CommonSubTabLiveEffect.lua, lines 98-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:SetTabTitle]
CommonSubTabLiveEffect.SetTabTitle = function(self, titleStr)
  self._wtTbTabTitle:SetText(titleStr)
  self._wtTbTabTitle:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtItemSymbol:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @CommonSubTabLiveEffect.lua, lines 104-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:SetTabSize]
CommonSubTabLiveEffect.SetTabSize = function(self, width, height)
  if self._wtSizeBox then
    if width then
      self._wtSizeBox:SetWidthOverride(width)
    end
    if height then
      self._wtSizeBox:SetHeightOverride(height)
    end
  end
end

-- Original source @CommonSubTabLiveEffect.lua, lines 115-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLiveEffect][string:SetIsLocked]
CommonSubTabLiveEffect.SetIsLocked = function(self, bLocked)
  self.bLocked = bLocked
  if self.BP_SetIsLocked then
    self:BP_SetIsLocked(bLocked)
  end
end

return CommonSubTabLiveEffect
