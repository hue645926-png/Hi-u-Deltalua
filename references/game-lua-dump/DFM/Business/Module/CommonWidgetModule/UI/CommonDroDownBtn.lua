-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonDroDownBtn
-- Debug sources: @CommonDroDownBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonDroDownBtn = {}

-- Original source @CommonDroDownBtn.lua, lines 9-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonDroDownBtn][string:Ctor]
CommonDroDownBtn.Ctor = function(self)
  self._wtSelectedBtn = self:Wnd("Button_163", UIButton)
  self._wtSelectedBtn:Event("OnClicked", self._OnClickBtn, self)
  self._wtTextBlockRight = self:Wnd("TextBlock_467", UITextBlock)
end

-- Original source @CommonDroDownBtn.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonDroDownBtn][string:OnInitExtraData]
CommonDroDownBtn.OnInitExtraData = function(self, index, callBack, parent)
  self._index = index
  self._callBack = callBack
  self._parent = parent
end

-- Original source @CommonDroDownBtn.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonDroDownBtn][string:OnOpen]
CommonDroDownBtn.OnOpen = function(self)
  self:PlayerAnim()
end

-- Original source @CommonDroDownBtn.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonDroDownBtn][string:PlayerAnim]
CommonDroDownBtn.PlayerAnim = function(self)
  self:PlayWidgetAnim(self.WBP_CommonDroDownBox_Btn_in)
end

-- Original source @CommonDroDownBtn.lua, lines 29-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonDroDownBtn][string:SetRightText]
CommonDroDownBtn.SetRightText = function(self, text)
  if isinvalid(self._wtTextBlockRight) then
    return
  end
  self._wtTextBlockRight:SetText(text)
  self._wtTextBlockRight:SetActive(true)
end

-- Original source @CommonDroDownBtn.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonDroDownBtn][string:_OnClickBtn]
CommonDroDownBtn.OnClickBtn = function(self)
  self:SetCppValue("BpSelected", true)
  self:Set_Type()
  self._callBack(self._parent, self._index)
  self._parent._bDorDown = false
  self._parent._index = self._index
end

return CommonDroDownBtn
