-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SubscribeModule.SubscribeModule
-- Debug sources: @SubscribeModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubscribeModule = {}

-- Original source @SubscribeModule.lua, lines 11-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeModule][string:Ctor]
SubscribeModule.Ctor = function(self)
end

-- Original source @SubscribeModule.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeModule][string:OnInitModule]
SubscribeModule.OnInitModule = function(self)
  SubscribeLogic.OnInitModule()
end

-- Original source @SubscribeModule.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeModule][string:OnDestroyModule]
SubscribeModule.OnDestroyModule = function(self)
  SubscribeLogic.OnDestroyModule()
end

-- Original source @SubscribeModule.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeModule][string:OnGameFlowChangeLeave]
SubscribeModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @SubscribeModule.lua, lines 69-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeModule][string:OnLoadingFrontend2Game]
SubscribeModule.OnLoadingFrontend2Game = function(self, gameFlowType)
end

-- Original source @SubscribeModule.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeModule][string:CheckGameEventStatus]
SubscribeModule.CheckGameEventStatus = function(self, eventID, callbackFunction)
  SubscribeLogic.CheckGameEventStatus(eventID, callbackFunction)
end

-- Original source @SubscribeModule.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.SubscribeModule][string:SubscribeGameEvent]
SubscribeModule.SubscribeGameEvent = function(self, eventID, callbackFunction)
  SubscribeLogic.SubscribeGameEvent(eventID, callbackFunction)
end

return SubscribeModule
