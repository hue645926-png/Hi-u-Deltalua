-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LocalizeFontModule.LocalizeFontModule
-- Debug sources: @LocalizeFontModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LocalizeFontModule = {}

-- Original source @LocalizeFontModule.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.LocalizeFontModule][string:Ctor]
LocalizeFontModule.Ctor = function(self)
end

-- Original source @LocalizeFontModule.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.LocalizeFontModule][string:OnLoadingFrontend2Game]
LocalizeFontModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @LocalizeFontModule.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LocalizeFontModule.LocalizeFontModule][string:CharacterIsExistInFont]
LocalizeFontModule.CharacterIsExistInFont = function(self, str)
  return LocalizeFontLogic.CheckCharInFont("Body0_20pt", str)
end

return LocalizeFontModule
