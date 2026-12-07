-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.NetworkControlModule.NetworkControlModule
-- Debug sources: @NetworkControlModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NetworkControlModule = {}

-- Original source @NetworkControlModule.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:Ctor]
NetworkControlModule.Ctor = function(self)
end

-- Original source @NetworkControlModule.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:OnInitModule]
NetworkControlModule.OnInitModule = function(self)
  NetworkControlLogic.OnInitModule()
end

-- Original source @NetworkControlModule.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:OnDestroyModule]
NetworkControlModule.OnDestroyModule = function(self)
  NetworkControlLogic.OnDestoryModule()
end

-- Original source @NetworkControlModule.lua, lines 49-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:OnGameFlowChangeLeave]
NetworkControlModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @NetworkControlModule.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:OnGameFlowChangeEnter]
NetworkControlModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.LobbyToGame then
    NetworkControlLogic.ReleaseNetworkControl(NetworkControlLogic.GetCurrentNetworkControlType())
  end
end

-- Original source @NetworkControlModule.lua, lines 68-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:OnLoadingLogin2Frontend]
NetworkControlModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @NetworkControlModule.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:RequestNetworkControl]
NetworkControlModule.RequestNetworkControl = function(self, networkControlType, seconds)
  seconds = seconds or 10
  NetworkControlLogic.RequestNetworkControl(networkControlType, seconds)
end

-- Original source @NetworkControlModule.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:ReleaseNetworkControl]
NetworkControlModule.ReleaseNetworkControl = function(self, networkControlType)
  NetworkControlLogic.ReleaseNetworkControl(networkControlType)
end

-- Original source @NetworkControlModule.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:GetCurrentNetworkControlType]
NetworkControlModule.GetCurrentNetworkControlType = function(self)
  return NetworkControlLogic.GetCurrentNetworkControlType()
end

-- Original source @NetworkControlModule.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:ShouldControlNetworkOrNot]
NetworkControlModule.ShouldControlNetworkOrNot = function(self)
  return NetworkControlLogic.ShouldControlNetworkOrNot()
end

-- Original source @NetworkControlModule.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.NetworkControlModule.NetworkControlModule][string:GetNetworkControlEvent]
NetworkControlModule.GetNetworkControlEvent = function(self)
  return NetworkControlLogic.GetNetworkControlEvent()
end

return NetworkControlModule
