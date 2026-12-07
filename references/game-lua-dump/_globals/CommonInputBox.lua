-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonInputBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonInputBox = {}

-- Original source @CommonInputBox.lua, lines 10-27.
-- First live path: PRIMARY._G[string:CommonInputBox][string:Ctor]
CommonInputBox.CommonInputBox_Ctor = function(self)
  self._wtFindTxt = self:Wnd("wtInput", UITextBlock)
  self._wtFindTxt:Event("OnTextChanged", self._OnFindTxtChange, self)
  self._wtDelBtn = self:Wnd("DeleteBtn", UIButton)
  self._wtDelBtn:Event("OnClicked", self.OnDelBtnClick, self)
  self._wtDelBtn:Collapsed()
  self._wtFindTxt:Event("OnTextCommitted", self._OnEditableTextCommitted, self)
  self._wtFindBtn = self:Wnd("FindBtn", UIButton)
  self._wtFindBtn:Wnd("DFButton_83", UIButton):Event("OnClicked", self._OnFindBtnClick, self)
  self._callBackFindIns = nil
  self._callBackDelIns = nil
  self._callBackTxtChangeIns = nil
  self._onEditableTextCommittedCallback = nil
  self._bCollapsedOnTextEmpty = true
end

-- Original source @CommonInputBox.lua, lines 29-34.
-- First live path: PRIMARY._G[string:CommonInputBox][string:Destroy]
CommonInputBox.CommonInputBox_Destroy = function(self)
  self._callBackFindIns = nil
  self._callBackDelIns = nil
  self._callBackTxtChangeIns = nil
  self._onEditableTextCommittedCallback = nil
end

-- Original source @CommonInputBox.lua, lines 36-38.
-- First live path: PRIMARY._G[string:CommonInputBox][string:GetText]
CommonInputBox.CommonInputBox_GetText = function(self)
  return self._wtFindTxt:GetText()
end

-- Original source @CommonInputBox.lua, lines 40-42.
-- First live path: PRIMARY._G[string:CommonInputBox][string:SetText]
CommonInputBox.CommonInputBox_SetText = function(self, text)
  return self._wtFindTxt:SetText(text)
end

-- Original source @CommonInputBox.lua, lines 44-50.
-- First live path: PRIMARY._G[string:CommonInputBox][string:SetFindBtnVisible]
CommonInputBox.CommonInputBox_SetFindBtnVisible = function(self, visible)
  if visible then
    self._wtFindBtn:Visible()
  else
    self._wtFindBtn:Collapsed()
  end
end

-- Original source @CommonInputBox.lua, lines 55-56.
-- First live path: PRIMARY._G[string:CommonInputBox][string:OnClose]
CommonInputBox.CommonInputBox_OnClose = function(self)
end

-- Original source @CommonInputBox.lua, lines 58-63.
-- First live path: PRIMARY._G[string:CommonInputBox][string:_OnFindTxtChange]
CommonInputBox.CommonInputBox_OnFindTxtChange = function(self, text)
  self:_HandleOnFindTxtChange(text)
  if self._callBackTxtChangeIns then
    self._callBackTxtChangeIns(text)
  end
end

-- Original source @CommonInputBox.lua, lines 65-76.
-- First live path: PRIMARY._G[string:CommonInputBox][string:_HandleOnFindTxtChange]
CommonInputBox.CommonInputBox_HandleOnFindTxtChange = function(self, text)
  if not string.isempty(text) then
    self._wtDelBtn:Visible()
    return
  end
  if not self._bCollapsedOnTextEmpty then
    return
  end
  self._wtDelBtn:Collapsed()
end

-- Original source @CommonInputBox.lua, lines 78-82.
-- First live path: PRIMARY._G[string:CommonInputBox][string:_OnFindBtnClick]
CommonInputBox.CommonInputBox_OnFindBtnClick = function(self)
  if self._callBackFindIns then
    self._callBackFindIns(self._wtFindTxt:GetText())
  end
end

-- Original source @CommonInputBox.lua, lines 84-93.
-- First live path: PRIMARY._G[string:CommonInputBox][string:_OnEditableTextCommitted]
CommonInputBox.CommonInputBox_OnEditableTextCommitted = function(self, text, commitType)
  if commitType ~= ETextCommit.OnCleared and commitType ~= ETextCommit.OnUserMovedFocus then
    return
  end
  if self._onEditableTextCommittedCallback == nil then
    return
  end
  self._onEditableTextCommittedCallback(text)
end

-- Original source @CommonInputBox.lua, lines 95-100.
-- First live path: PRIMARY._G[string:CommonInputBox][string:OnDelBtnClick]
CommonInputBox.CommonInputBox_OnDelBtnClick = function(self)
  self._wtFindTxt:SetText("")
  if self._callBackDelIns then
    self._callBackDelIns()
  end
end

-- Original source @CommonInputBox.lua, lines 102-104.
-- First live path: PRIMARY._G[string:CommonInputBox][string:SetCollapsedOnTextEmpty]
CommonInputBox.CommonInputBox_SetCollapsedOnTextEmpty = function(self, bCollapsed)
  self._bCollapsedOnTextEmpty = bCollapsed
end

-- Original source @CommonInputBox.lua, lines 106-108.
-- First live path: PRIMARY._G[string:CommonInputBox][string:BindFindClickEvent]
CommonInputBox.CommonInputBox_BindFindClickEvent = function(self, fCallBack, caller, ...)
  self._callBackFindIns = SafeCallBack(fCallBack, caller, ...)
end

-- Original source @CommonInputBox.lua, lines 110-112.
-- First live path: PRIMARY._G[string:CommonInputBox][string:BindDelClickEvent]
CommonInputBox.CommonInputBox_BindDelClickEvent = function(self, fCallBack, caller, ...)
  self._callBackDelIns = SafeCallBack(fCallBack, caller, ...)
end

-- Original source @CommonInputBox.lua, lines 114-116.
-- First live path: PRIMARY._G[string:CommonInputBox][string:BindTxtChangeEvent]
CommonInputBox.CommonInputBox_BindTxtChangeEvent = function(self, fCallBack, caller, ...)
  self._callBackTxtChangeIns = SafeCallBack(fCallBack, caller, ...)
end

-- Original source @CommonInputBox.lua, lines 118-120.
-- First live path: PRIMARY._G[string:CommonInputBox][string:BindOnEditableTextCommittedCallback]
CommonInputBox.CommonInputBox_BindOnEditableTextCommittedCallback = function(self, fcallback, caller)
  self._onEditableTextCommittedCallback = SafeCallBack(fcallback, caller)
end

-- Original source @CommonInputBox.lua, lines 122-124.
-- First live path: PRIMARY._G[string:CommonInputBox][string:SetHintText]
CommonInputBox.CommonInputBox_SetHintText = function(self, text)
  self._wtFindTxt:SetHintText(text)
end

return CommonInputBox
