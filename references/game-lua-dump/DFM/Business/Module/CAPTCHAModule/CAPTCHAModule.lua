-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CAPTCHAModule.CAPTCHAModule
-- Debug sources: @CAPTCHAModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CAPTCHAModule = {}

-- Original source @CAPTCHAModule.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAModule][string:Ctor]
CAPTCHAModule.Ctor = function(self)
end

-- Original source @CAPTCHAModule.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAModule][string:OnInitModule]
CAPTCHAModule.OnInitModule = function(self)
  CAPTCHALogic.OnInitModule()
end

-- Original source @CAPTCHAModule.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAModule][string:OnDestroyModule]
CAPTCHAModule.OnDestroyModule = function(self)
  CAPTCHALogic.OnDestroyModule()
end

-- Original source @CAPTCHAModule.lua, lines 63-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAModule][string:OnLoadingFrontend2Game]
CAPTCHAModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @CAPTCHAModule.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CAPTCHAModule.CAPTCHAModule][string:ShowCAPTCHA]
CAPTCHAModule.ShowCAPTCHA = function(self, scene_id)
  CAPTCHALogic.ShowCAPTCHA(scene_id)
end

return CAPTCHAModule
