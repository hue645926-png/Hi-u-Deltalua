-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionModule.UI.CollectionMysticalSkinBtn
-- Debug sources: @CollectionMysticalSkinBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionMysticalSkinBtn = {}

-- Original source @CollectionMysticalSkinBtn.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMysticalSkinBtn][string:Ctor]
CollectionMysticalSkinBtn.Ctor = function(self)
  self._wtBtn = self:Wnd("wtBtn", UIButton)
  self._wtTitleTxt = self:Wnd("wtTitleTxt", UITextBlock)
  self._wtIcon = self:Wnd("wtIcon", UIImage)
end

-- Original source @CollectionMysticalSkinBtn.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMysticalSkinBtn][string:OnInitExtraData]
CollectionMysticalSkinBtn.OnInitExtraData = function(self)
end

-- Original source @CollectionMysticalSkinBtn.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMysticalSkinBtn][string:SetInfo]
CollectionMysticalSkinBtn.SetInfo = function(self, title, iconPath)
  self._wtTitleTxt:SetText(title or "")
  self._wtIcon:AsyncSetImagePath(tostring(iconPath or ""))
end

-- Original source @CollectionMysticalSkinBtn.lua, lines 26-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionModule.UI.CollectionMysticalSkinBtn][string:Event]
CollectionMysticalSkinBtn.Event = function(self, delegateName, fCallback, caller, ...)
  if self._wtBtn then
    self._wtBtn:Event(delegateName, fCallback, caller, ...)
  end
end

return CollectionMysticalSkinBtn
