-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.UI.RewardBgPanel
-- Debug sources: @RewardBgPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardBgPanel = {}

-- Original source @RewardBgPanel.lua, lines 13-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardBgPanel][string:Ctor]
RewardBgPanel.Ctor = function(self)
  self._wtTitleLabel = self:Wnd("wtTitleText", UITextBlock)
  self._wtSkipBtn = self:Wnd("wtSkipBtn", CommonSkipOverBg)
  self._wtSkipBtn:SetKeepSelfOnClick(true)
  self._wtSkipBtn:BindClickEvent(self._OnSkipBtnClick, self)
  self._fCloseCb = nil
  self._closeCaller = nil
end

-- Original source @RewardBgPanel.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardBgPanel][string:OnInitExtraData]
RewardBgPanel.OnInitExtraData = function(self)
end

-- Original source @RewardBgPanel.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardBgPanel][string:OnOpen]
RewardBgPanel.OnOpen = function(self)
  self:SetCPPValue("WantedInputMode", EGPInputModeType.GameAndUI)
end

-- Original source @RewardBgPanel.lua, lines 31-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardBgPanel][string:_OnSkipBtnClick]
RewardBgPanel.OnSkipBtnClick = function(self)
  if self._fCloseCb ~= nil and type(self._fCloseCb) == GlobalStr.FUNCTION then
    self._fCloseCb(self._closeCaller)
  end
  return {}
end

-- Original source @RewardBgPanel.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardBgPanel][string:SetTitle]
RewardBgPanel.SetTitle = function(self, title)
  if title then
    self._wtTitleLabel:SetText(title)
  end
end

-- Original source @RewardBgPanel.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardBgPanel][string:BindCloseCallback]
RewardBgPanel.BindCloseCallback = function(self, fCloseCb, caller)
  self._fCloseCb = fCloseCb
  self._closeCaller = caller
end

return RewardBgPanel
