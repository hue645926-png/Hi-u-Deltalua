-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive
-- Debug sources: @CommonSubTabLive.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSubTabLive = {}

-- Original source @CommonSubTabLive.lua, lines 11-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive][string:Ctor]
CommonSubTabLive.Ctor = function(self)
  self._wtSubBtn = self:Wnd("wtSubTabBtn", UIButton)
  self._wtSizeBox = self:Wnd("wtSizeBoxTab", UIWidgetBase)
  self._wtItemSymbol = self:Wnd("wtImage_ItemSymbol", UIImage)
  self._wtTbTabTitle = self:Wnd("wtText_Title", UITextBlock)
  self._wtCanvasClickPlay = self:Wnd("wtCanvasPanel_ClickPlay", UIWidgetBase)
  self._wtImgBottomLine = self:Wnd("wtImage_01", UIImage)
  self._wtSubBtn:OverLoadSound(DFMAudioRes.UITab)
end

-- Original source @CommonSubTabLive.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive][string:OnInitExtraData]
CommonSubTabLive.OnInitExtraData = function(self, tabId)
  self.tabId = tabId
end

-- Original source @CommonSubTabLive.lua, lines 27-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive][string:OnOpen]
CommonSubTabLive.OnOpen = function(self)
end

-- Original source @CommonSubTabLive.lua, lines 33-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive][string:Itf_SetClicked]
CommonSubTabLive.Itf_SetClicked = function(self, bSelected)
  if bSelected then
    UWidgetUtil.SetVisible(self._wtCanvasClickPlay, true)
    self:PlayAnimationForward(self.Click, 1.0, false)
    Timer.DelayCall(0.4, function()
      self:PlayAnimation(self.selected_Loop, 0.0, 0, EUMGSequencePlayMode.PingPong, 1.0, false)
    end, self)
  else
    UWidgetUtil.SetVisible(self._wtCanvasClickPlay, false)
  end
  self:bp_Selected(bSelected)
end

-- Original source @CommonSubTabLive.lua, lines 46-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive][string:Itf_SetIsLastTab]
CommonSubTabLive.Itf_SetIsLastTab = function(self, bLast)
  if bLast then
    self._wtImgBottomLine:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtImgBottomLine:SetVisibility(ESlateVisibility.HitTestInvisible)
  end
end

-- Original source @CommonSubTabLive.lua, lines 57-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive][string:SetItemSymbolByPath]
CommonSubTabLive.SetItemSymbolByPath = function(self, path)
  self._wtItemSymbol:AsyncSetImagePath(path)
  self._wtItemSymbol:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtTbTabTitle:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @CommonSubTabLive.lua, lines 63-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive][string:SetTabTitle]
CommonSubTabLive.SetTabTitle = function(self, titleStr)
  self._wtTbTabTitle:SetText(titleStr)
  self._wtTbTabTitle:SetVisibility(ESlateVisibility.HitTestInvisible)
  self._wtItemSymbol:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @CommonSubTabLive.lua, lines 69-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTabLive.CommonSubTabLive][string:SetTabSize]
CommonSubTabLive.SetTabSize = function(self, width, height)
  if self._wtSizeBox then
    if width then
      self._wtSizeBox:SetWidthOverride(width)
    end
    if height then
      self._wtSizeBox:SetHeightOverride(height)
    end
  end
end

return CommonSubTabLive
