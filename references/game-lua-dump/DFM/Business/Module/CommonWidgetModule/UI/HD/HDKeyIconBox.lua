-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBox
-- Debug sources: @HDKeyIconBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HDKeyIconBox = {}

-- Original source @HDKeyIconBox.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBox][string:Ctor]
HDKeyIconBox.Ctor = function(self)
  self._shouldRecoveryVisibility = false
end

-- Original source @HDKeyIconBox.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBox][string:OnHide]
HDKeyIconBox.OnHide = function(self)
end

-- Original source @HDKeyIconBox.lua, lines 35-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.HD.HDKeyIconBox][string:InitKeyIcon]
HDKeyIconBox.InitKeyIcon = function(self, inActionName)
  self:SetOnlyDisplayOnGamepad(true)
  self:InitByDisplayInputActionName(inActionName, true, 0, true)
end

return HDKeyIconBox
