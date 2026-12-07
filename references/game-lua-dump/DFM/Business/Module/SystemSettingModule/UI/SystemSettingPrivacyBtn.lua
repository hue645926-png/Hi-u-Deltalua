-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacyBtn
-- Debug sources: @SystemSettingPrivacyBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingPrivacyBtn = {}

-- Original source @SystemSettingPrivacyBtn.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacyBtn][string:Ctor]
SystemSettingPrivacyBtn.Ctor = function(self)
  self._wtCultureText = self:Wnd("CultureText", UITextBlock)
  self._wtBtn = self:Wnd("Button_231", UIButton)
  self._wtBtn:Event("OnClicked", self.OnItemClicked, self)
  self._callBack = nil
  self._url = nil
  self._checkVisibilityFunc = nil
end

-- Original source @SystemSettingPrivacyBtn.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacyBtn][string:OnOpen]
SystemSettingPrivacyBtn.OnOpen = function(self)
end

-- Original source @SystemSettingPrivacyBtn.lua, lines 28-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacyBtn][string:SetInfo]
SystemSettingPrivacyBtn.SetInfo = function(self, info)
  self._wtCultureText:SetText(info.Text)
  self._callBack = info.callback
  self._url = info.url
  self._Visibility = setdefault(info.Visibility, true)
  self:CheckVisibility()
end

-- Original source @SystemSettingPrivacyBtn.lua, lines 36-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacyBtn][string:OnItemClicked]
SystemSettingPrivacyBtn.OnItemClicked = function(self)
  if self._url then
    Module.GCloudSDK:OpenUrl(self._url)
    return
  end
  if self._callBack then
    self._callBack()
  end
end

-- Original source @SystemSettingPrivacyBtn.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacyBtn][string:CheckVisibility]
SystemSettingPrivacyBtn.CheckVisibility = function(self)
  if not self._Visibility then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @SystemSettingPrivacyBtn.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacyBtn][string:SetTxt]
SystemSettingPrivacyBtn.SetTxt = function(self, txt)
  self._wtCultureText:SetText(txt)
end

return SystemSettingPrivacyBtn
