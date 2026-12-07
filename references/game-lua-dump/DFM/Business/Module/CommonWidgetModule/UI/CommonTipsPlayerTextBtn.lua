-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn
-- Debug sources: @CommonTipsPlayerTextBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsPlayerTextBtn = {}

-- Original source @CommonTipsPlayerTextBtn.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:Ctor]
CommonTipsPlayerTextBtn.Ctor = function(self)
  self._wtBtnText = self:Wnd("DFTextBlock_BtnName", UITextBlock)
  self._wtBtn = self:Wnd("WBP_DFCommonIconButton", UIButton)
end

-- Original source @CommonTipsPlayerTextBtn.lua, lines 18-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:OnInitExtraData]
CommonTipsPlayerTextBtn.OnInitExtraData = function(self, text, image, func)
  self._image = image
  self.txt = text
  self._wtBtnText:SetText(text)
  self._func = func
  self:BindBtnEvent()
end

-- Original source @CommonTipsPlayerTextBtn.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:BindBtnEvent]
CommonTipsPlayerTextBtn.BindBtnEvent = function(self)
  self._wtBtn:Event("OnClicked", self._OnBtnClick, self)
end

-- Original source @CommonTipsPlayerTextBtn.lua, lines 31-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:_OnBtnClick]
CommonTipsPlayerTextBtn.OnBtnClick = function(self)
  if self._func then
    loginfo("CommonTipsPlayerTextBtn:_OnBtnClick")
    self._func()
  else
    loginfo("CommonTipsPlayerTextBtn:_OnBtnClick CallBack Is nil")
  end
end

-- Original source @CommonTipsPlayerTextBtn.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:SetTips]
CommonTipsPlayerTextBtn.SetTips = function(self)
  self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_48", self._ShowTips, self._HideTips)
end

-- Original source @CommonTipsPlayerTextBtn.lua, lines 44-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:_ShowTips]
CommonTipsPlayerTextBtn.ShowTips = function(self)
  local datas = {}
  table.insert(datas, {
    textContent = self.txt
  })
  self._tipHandle = Module.CommonTips:ShowCommonMessagesWithAnchor(datas, self._wtTipsAnchor)
end

-- Original source @CommonTipsPlayerTextBtn.lua, lines 50-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:_HideTips]
CommonTipsPlayerTextBtn.HideTips = function(self)
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtTipsAnchor)
    self._tipHandle = nil
  end
end

-- Original source @CommonTipsPlayerTextBtn.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:OnOpen]
CommonTipsPlayerTextBtn.OnOpen = function(self)
  self._wtBtn:AsyncSetImageIconPathAllState(self._image, true)
end

-- Original source @CommonTipsPlayerTextBtn.lua, lines 61-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayerTextBtn][string:OnClose]
CommonTipsPlayerTextBtn.OnClose = function(self)
  self:_HideTips()
  self:RemoveAllLuaEvent()
  loginfo("CommonTipsPlayerTextBtn:OnClose")
end

return CommonTipsPlayerTextBtn
