-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompBlurUI
-- Debug sources: @BackgroundCompBlurUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BackgroundCompBlurUI = {}

-- Original source @BackgroundCompBlurUI.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompBlurUI][string:Ctor]
BackgroundCompBlurUI.Ctor = function(self)
  self._wtBgBlur = self:Wnd("DFBackgroundBlur_BG", UIWidgetBase)
end

-- Original source @BackgroundCompBlurUI.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompBlurUI][string:SetBlurStrength]
BackgroundCompBlurUI.SetBlurStrength = function(self, blurStrength)
  self._wtBgBlur:SetBlurStrength(blurStrength)
end

-- Original source @BackgroundCompBlurUI.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundCompBlurUI][string:OnHideBegin]
BackgroundCompBlurUI.OnHideBegin = function(self)
end

return BackgroundCompBlurUI
