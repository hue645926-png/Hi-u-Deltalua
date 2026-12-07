-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.UseChatBtn
-- Debug sources: @UseChatBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UseChatBtn = {}

-- Original source @UseChatBtn.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.UseChatBtn][string:Ctor]
UseChatBtn.Ctor = function(self)
  self._parent = nil
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtMinusBtn = self:Wnd("wtMinus", UIButton)
  self._wtMinusBtn:Event("OnClicked", self._OnMinusClick, self)
end

-- Original source @UseChatBtn.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.UseChatBtn][string:OnInitExtraData]
UseChatBtn.OnInitExtraData = function(self, parent, txt, index)
  self._index = index
  self._parent = parent
  self:SetChatTxt(txt)
end

-- Original source @UseChatBtn.lua, lines 23-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.UseChatBtn][string:SetChatTxt]
UseChatBtn.SetChatTxt = function(self, txt)
  if txt then
    self._wtTitle:SetText(txt)
    self:SetCppValue("Type", 4)
    self:BP_SetType()
  else
    self:SetCppValue("Type", 0)
    self:BP_SetType()
  end
end

-- Original source @UseChatBtn.lua, lines 34-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.UseChatBtn][string:_OnMinusClick]
UseChatBtn.OnMinusClick = function(self)
  if self._index then
    self._parent:MinusUseChat(self._index)
  end
end

-- Original source @UseChatBtn.lua, lines 40-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.UseChatBtn][string:OnOpen]
UseChatBtn.OnOpen = function(self)
end

-- Original source @UseChatBtn.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.UseChatBtn][string:SetSelected]
UseChatBtn.SetSelected = function(self, isSelect)
  self:SetCppValue("BpSelected", isSelect)
  self:BP_SetStyle(self.Type)
end

-- Original source @UseChatBtn.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.UseChatBtn][string:SetIndex]
UseChatBtn.SetIndex = function(self, index)
  self._index = index
end

return UseChatBtn
