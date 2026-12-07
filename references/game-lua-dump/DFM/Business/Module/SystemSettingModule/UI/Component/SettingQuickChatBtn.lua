-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SettingQuickChatBtn
-- Debug sources: @SettingQuickChatBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettingQuickChatBtn = {}

-- Original source @SettingQuickChatBtn.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingQuickChatBtn][string:Ctor]
SettingQuickChatBtn.Ctor = function(self)
  self._parent = nil
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtCheckBtn = self:Wnd("wtCheckBtn", UIButton)
  self._wtCheckBtn:Event("OnClicked", self._OnAddClick, self)
end

-- Original source @SettingQuickChatBtn.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingQuickChatBtn][string:OnInitExtraData]
SettingQuickChatBtn.OnInitExtraData = function(self, parent, txt, index)
  self._index = index
  self._parent = parent
  self._wtTitle:SetText(txt)
end

-- Original source @SettingQuickChatBtn.lua, lines 23-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingQuickChatBtn][string:_OnAddClick]
SettingQuickChatBtn.OnAddClick = function(self)
  if self._parent._txtNum < 8 then
    self._parent:AddUseChat(self._index)
    self:SetType(0, true)
  else
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.UseCommunicateMax)
  end
end

-- Original source @SettingQuickChatBtn.lua, lines 32-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingQuickChatBtn][string:SetType]
SettingQuickChatBtn.SetType = function(self, index, isUse)
  self:SetCppValue("BpType", index)
  self:SetCppValue("BpSelected", isUse)
  self:BP_SetStyle()
end

-- Original source @SettingQuickChatBtn.lua, lines 38-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SettingQuickChatBtn][string:OnOpen]
SettingQuickChatBtn.OnOpen = function(self)
end

return SettingQuickChatBtn
