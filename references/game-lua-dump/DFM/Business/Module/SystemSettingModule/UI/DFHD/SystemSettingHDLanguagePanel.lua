-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDLanguagePanel
-- Debug sources: @SystemSettingHDLanguagePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDLanguagePanel = {}

-- Original source @SystemSettingHDLanguagePanel.lua, lines 16-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDLanguagePanel][string:Ctor]
SystemSettingHDLanguagePanel.Ctor = function(self)
  self._wtItemPanel = self:Wnd("wtItemPanel", UIWidgetBase)
  self._wtItemTextLanuage = self:Wnd("_wtItemTextLanuage", UIWidgetBase)
end

-- Original source @SystemSettingHDLanguagePanel.lua, lines 24-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDLanguagePanel][string:OnOpen]
SystemSettingHDLanguagePanel.OnOpen = function(self)
  if IsBuildRegionCN() and not IsInEditor() then
    self._wtItemTextLanuage:Collapsed()
  else
    self._wtItemTextLanuage:SelfHitTestInvisible()
  end
  self._wtItemTextLanuage:Collapsed()
end

-- Original source @SystemSettingHDLanguagePanel.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDLanguagePanel][string:OnHide]
SystemSettingHDLanguagePanel.OnHide = function(self)
end

return SystemSettingHDLanguagePanel
