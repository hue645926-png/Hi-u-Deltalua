-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SettingDesc
-- Debug sources: @SettingDesc.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingDesc = {}

-- Original source @SettingDesc.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SettingDesc][string:Ctor]
SettingDesc.Ctor = function(self)
  self:Collapsed()
  self._wtDescTxt = self:Wnd("DFTextBlock_36", UITextBlock)
end

-- Original source @SettingDesc.lua, lines 15-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SettingDesc][string:OnInitExtraData]
SettingDesc.OnInitExtraData = function(self, Desc, parent)
  self._wtDescTxt:SetText(Desc)
  self._parent = parent
  self._wtSizeBox = self:Wnd("wItembindTips", UIWidgetBase)
  self:_UpdateTipsPos()
end

-- Original source @SettingDesc.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SettingDesc][string:OnOpen]
SettingDesc.OnOpen = function(self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self.OnMouseButtonDown, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSystemSettingMainUIClose, self.OnMouseButtonDown, self)
end

-- Original source @SettingDesc.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SettingDesc][string:OnMouseButtonDown]
SettingDesc.OnMouseButtonDown = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SettingDesc.lua, lines 34-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SettingDesc][string:OnClose]
SettingDesc.OnClose = function(self)
  self._parent._wtDescBtn:Visible()
  self._parent._wtDescBtn:Wnd("DFCheckBox_Icon", UICheckBox):SetIsChecked(false, false)
  if self._buttonDownHandle then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
  end
end

-- Original source @SettingDesc.lua, lines 42-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SettingDesc][string:_UpdateTipsPos]
SettingDesc.UpdateTipsPos = function(self)
  self._wtSizeBox.Slot:SetAlignment(LuaGlobalConst.TOP_LEFT_VECTOR)
  UIUtil.AttachWidgetTo(self, self._wtSizeBox, self._parent._wtDescBtn, nil, LuaGlobalConst.TOP_LEFT_VECTOR, LuaGlobalConst.TOP_RIGHT_VECTOR)
  Timer.DelayCall(0.05, function()
    UIUtil.CorrectPositionInViewport(self._wtSizeBox, nil, true)
    self:Visible()
  end)
end

return SettingDesc
