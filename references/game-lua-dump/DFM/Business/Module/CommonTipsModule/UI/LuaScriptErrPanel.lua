-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.LuaScriptErrPanel
-- Debug sources: @LuaScriptErrPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaScriptErrPanel = {}

-- Original source @LuaScriptErrPanel.lua, lines 10-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.LuaScriptErrPanel][string:Ctor]
LuaScriptErrPanel.Ctor = function(self)
  self._wtTracebackText = self:Wnd("TracebackText", UITextBlock)
  self._wtConfirmBtn = self:Wnd("ConfirmBtn", UIButton)
  self._wtConfirmBtn:Event("OnClicked", self._OnCancelBtnClick, self)
  self._wtCancelBtn = self:Wnd("CancelBtn", UIButton)
  self._wtCancelBtn:Event("OnClicked", self._OnCancelBtnClick, self)
  self._wtCancelBtn = self:Wnd("ConfirmBtn_1", UIButton)
  self._wtCancelBtn:Event("OnClicked", self._OnNoTipsBtnClick, self)
  self._wtConfirmBtn:OverLoadSound(DFMAudioRes.UIConfirm)
  self._wtCancelBtn:OverLoadSound(DFMAudioRes.UICancel)
  self._wtCancelBtn:OverLoadSound(DFMAudioRes.UICancel)
end

-- Original source @LuaScriptErrPanel.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.LuaScriptErrPanel][string:OnInitExtraData]
LuaScriptErrPanel.OnInitExtraData = function(self, tracebackText)
  self._wtTracebackText:SetText(tracebackText)
end

-- Original source @LuaScriptErrPanel.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.LuaScriptErrPanel][string:OnOpen]
LuaScriptErrPanel.OnOpen = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIPopup)
end

-- Original source @LuaScriptErrPanel.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.LuaScriptErrPanel][string:_OnCancelBtnClick]
LuaScriptErrPanel.OnCancelBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @LuaScriptErrPanel.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.LuaScriptErrPanel][string:_OnNoTipsBtnClick]
LuaScriptErrPanel.OnNoTipsBtnClick = function(self)
  CloseModuleType.bIsCloseLuaErrTips = true
  Facade.UIManager:CloseUI(self)
end

return LuaScriptErrPanel
