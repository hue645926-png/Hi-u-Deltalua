-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerBtn
-- Debug sources: @CommonTipsPlayerBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsPlayerBtn = {}

-- Original source @CommonTipsPlayerBtn.lua, lines 13-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerBtn][string:Ctor]
CommonTipsPlayerBtn.Ctor = function(self)
  self._wtBtnText = self:Wnd("TextBlock_189", UITextBlock)
  self._wtBtnImage = self:Wnd("Image_1011", UIImage)
  self._wtBtn = self:Wnd("DFMButton_328", UIButton)
end

-- Original source @CommonTipsPlayerBtn.lua, lines 22-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerBtn][string:SetBtn]
CommonTipsPlayerBtn.SetBtn = function(self, text, image, func)
  self._wtBtnText:SetText(text)
  self._wtBtnImage:AsyncSetImagePath(image, true)
  self._func = func
  self:BindBtnEvent()
end

-- Original source @CommonTipsPlayerBtn.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerBtn][string:SetImageStyle]
CommonTipsPlayerBtn.SetImageStyle = function(self, styleName)
  self._wtBtnImage:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName(styleName))
end

-- Original source @CommonTipsPlayerBtn.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerBtn][string:BindBtnEvent]
CommonTipsPlayerBtn.BindBtnEvent = function(self)
  self._wtBtn:Event("OnClicked", self._OnBtnClick, self)
end

-- Original source @CommonTipsPlayerBtn.lua, lines 37-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerBtn][string:_OnBtnClick]
CommonTipsPlayerBtn.OnBtnClick = function(self)
  if self._func then
    loginfo("CommonTipsPlayerBtn:_OnBtnClick")
    self._func()
  else
    loginfo("CommonTipsPlayerBtn:_OnBtnClick CallBack Is nil")
  end
end

-- Original source @CommonTipsPlayerBtn.lua, lines 46-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerBtn][string:OnOpen]
CommonTipsPlayerBtn.OnOpen = function(self)
end

-- Original source @CommonTipsPlayerBtn.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerBtn][string:OnClose]
CommonTipsPlayerBtn.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return CommonTipsPlayerBtn
