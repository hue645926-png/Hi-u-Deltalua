-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonIconEntryItem
-- Debug sources: @CommonIconEntryItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonIconEntryItem = {}

-- Original source @CommonIconEntryItem.lua, lines 16-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIconEntryItem][string:Ctor]
CommonIconEntryItem.Ctor = function(self)
  self._wtDescTxt = self:Wnd("Text_01", UITextBlock)
  self._wtBtn = self:Wnd("DFButton_IconEntry", UIButton)
  self._wtBtn:Event("OnClicked", self._OnBtnClick, self)
  self._wtReddotPanel = self:Wnd("wredDotTipsWidget", UIWidgetBase)
  self._wtReddot = Module.ReddotTrie:CreateReddotIns(self._wtReddot)
end

-- Original source @CommonIconEntryItem.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIconEntryItem][string:OnOpen]
CommonIconEntryItem.OnOpen = function(self)
end

-- Original source @CommonIconEntryItem.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIconEntryItem][string:OnClose]
CommonIconEntryItem.OnClose = function(self)
  self._wtReddot = nil
  self._fClickCallBack = nil
end

-- Original source @CommonIconEntryItem.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIconEntryItem][string:_OnBtnClick]
CommonIconEntryItem.OnBtnClick = function(self)
  if self._fClickCallBack then
    self._fClickCallBack()
  end
end

-- Original source @CommonIconEntryItem.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIconEntryItem][string:SetText]
CommonIconEntryItem.SetText = function(self, text)
  self._wtDescTxt:SetText(tostring(text))
end

-- Original source @CommonIconEntryItem.lua, lines 50-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIconEntryItem][string:ShowRedDot]
CommonIconEntryItem.ShowRedDot = function(self, bShow)
  if bShow then
    self._wtReddot:SetReddotVisible(true, EReddotType.Normal)
  else
    self._wtReddot:SetReddotVisible(false)
  end
end

-- Original source @CommonIconEntryItem.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIconEntryItem][string:SetBtnClickCallBack]
CommonIconEntryItem.SetBtnClickCallBack = function(self, fClickCallBack)
  self._fClickCallBack = fClickCallBack
end

return CommonIconEntryItem
