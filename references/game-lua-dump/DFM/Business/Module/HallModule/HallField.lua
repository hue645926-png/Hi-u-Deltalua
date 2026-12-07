-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HallModule.HallField
-- Debug sources: @HallField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallField = {}

-- Original source @HallField.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallField][string:Ctor]
HallField.Ctor = function(self)
  self._videoState = nil
  self._mainPanel = nil
end

-- Original source @HallField.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallField][string:SetMainPanel]
HallField.SetMainPanel = function(self, mainPanel)
  self._mainPanel = mainPanel
end

-- Original source @HallField.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallField][string:GetMainPanel]
HallField.GetMainPanel = function(self)
  return self._mainPanel
end

-- Original source @HallField.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallField][string:SetVideoState]
HallField.SetVideoState = function(self, videoState)
  self._videoState = videoState
end

-- Original source @HallField.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallField][string:GetVideoState]
HallField.GetVideoState = function(self)
  return self._videoState
end

return HallField
