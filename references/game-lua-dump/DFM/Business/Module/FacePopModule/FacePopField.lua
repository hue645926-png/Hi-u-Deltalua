-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FacePopModule.FacePopField
-- Debug sources: @FacePopField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FacePopField = {}

-- Original source @FacePopField.lua, lines 11-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopField][string:Ctor]
FacePopField.Ctor = function(self)
  self._posterMainPanelHandle = nil
  self._bIsUIOpened = false
  self._bOpeningUI = false
  self._pendingFacepopStage = {}
end

-- Original source @FacePopField.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopField][string:SetIsUIOpenState]
FacePopField.SetIsUIOpenState = function(self, bUIOpened)
  self._bIsUIOpened = bUIOpened or false
end

-- Original source @FacePopField.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopField][string:GetIsUIOpenedVar]
FacePopField.GetIsUIOpenedVar = function(self)
  return self._bIsUIOpened
end

-- Original source @FacePopField.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopField][string:SetMainPanel]
FacePopField.SetMainPanel = function(self, mainPanel)
end

-- Original source @FacePopField.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FacePopModule.FacePopField][string:GetMainPanel]
FacePopField.GetMainPanel = function(self)
end

return FacePopField
