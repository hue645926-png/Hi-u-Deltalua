-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MicroOfficialWebModule.MicroOfficialWebModule
-- Debug sources: @MicroOfficialWebModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MicroOfficialWebModule = {}

-- Original source @MicroOfficialWebModule.lua, lines 10-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MicroOfficialWebModule.MicroOfficialWebModule][string:Ctor]
MicroOfficialWebModule.Ctor = function(self)
end

-- Original source @MicroOfficialWebModule.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MicroOfficialWebModule.MicroOfficialWebModule][string:OnDestroyModule]
MicroOfficialWebModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @MicroOfficialWebModule.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MicroOfficialWebModule.MicroOfficialWebModule][string:OnGameFlowChangeLeave]
MicroOfficialWebModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @MicroOfficialWebModule.lua, lines 67-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MicroOfficialWebModule.MicroOfficialWebModule][string:OnLoadingFrontend2Game]
MicroOfficialWebModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

return MicroOfficialWebModule
