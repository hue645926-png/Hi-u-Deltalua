-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CustomerServicesModule.CustomerServicesModule
-- Debug sources: @CustomerServicesModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CustomerServicesModule = {}

-- Original source @CustomerServicesModule.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesModule][string:Ctor]
CustomerServicesModule.Ctor = function(self)
end

-- Original source @CustomerServicesModule.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesModule][string:OnInitModule]
CustomerServicesModule.OnInitModule = function(self)
  CustomerServicesLogic.OnInitModule()
end

-- Original source @CustomerServicesModule.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesModule][string:OnDestroyModule]
CustomerServicesModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @CustomerServicesModule.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesModule][string:OnGameFlowChangeLeave]
CustomerServicesModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @CustomerServicesModule.lua, lines 61-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesModule][string:OnLoadingLogin2Frontend]
CustomerServicesModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @CustomerServicesModule.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesModule][string:CheckEntranceEnable]
CustomerServicesModule.CheckEntranceEnable = function(self, entranceType)
  return CustomerServicesLogic.CheckEntranceEnable(entranceType)
end

-- Original source @CustomerServicesModule.lua, lines 85-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesModule][string:OpenEntrance]
CustomerServicesModule.OpenEntrance = function(self, entranceType)
  CustomerServicesLogic.OpenEntrance(entranceType)
end

-- Original source @CustomerServicesModule.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CustomerServicesModule.CustomerServicesModule][string:DoSomeThing]
CustomerServicesModule.DoSomeThing = function(self, ...)
end

return CustomerServicesModule
