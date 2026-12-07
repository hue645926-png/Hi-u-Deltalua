-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReconnectModule.ReconnectModule
-- Debug sources: @ReconnectModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReconnectModule = {}

-- Original source @ReconnectModule.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:Ctor].<upvalue:log>
ReconnectModule.Ctor = function(...)
  loginfo("[ReconnectModule]", ...)
end

-- Original source @ReconnectModule.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:Ctor]
ReconnectModule.Ctor__L14_16 = function(self)
  log("ReconnectModule:Ctor")
end

-- Original source @ReconnectModule.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:OnInitModule]
ReconnectModule.OnInitModule = function(self)
  log("ReconnectModule:OnInitModule")
  ReconnectLogic.AddEventListener()
end

-- Original source @ReconnectModule.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:OpenReconnectPanel]
ReconnectModule.OpenReconnectPanel = function(self)
  log("ReconnectModule:OpenReconnectPanel")
  ReconnectLogic.OpenReconnectPanel()
end

-- Original source @ReconnectModule.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:SetReconnectWindowHandle]
ReconnectModule.SetReconnectWindowHandle = function(self, handle)
  logerror("ReconnectModule:SetReconnectWindowHandle", handle)
  Module.Reconnect.Field:SetReconnectWindowHandle(handle)
end

-- Original source @ReconnectModule.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:DirectReconnect]
ReconnectModule.DirectReconnect = function(self)
  log("ReconnectModule:DirectReconnect")
  ReconnectLogic.ConfirmReconnect()
end

-- Original source @ReconnectModule.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:CancelReconnect]
ReconnectModule.CancelReconnect = function(self)
  log("ReconnectModule:CancelReconnect")
  ReconnectLogic.CancelReconnect()
end

-- Original source @ReconnectModule.lua, lines 43-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:TryClearBHDTipViewOnly]
ReconnectModule.TryClearBHDTipViewOnly = function(self)
  log("ReconnectModule:TryClearBHDTipView")
  ReconnectLogic.TryClearBHDTipView()
end

-- Original source @ReconnectModule.lua, lines 49-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:OnGameFlowChangeEnter]
ReconnectModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    Facade.ProtoManager:ResetIngameReconnectState()
  end
end

-- Original source @ReconnectModule.lua, lines 62-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:OnGameFlowChangeLeave]
ReconnectModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    Facade.ProtoManager:ResetSystemReconnectState()
  end
end

-- Original source @ReconnectModule.lua, lines 73-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReconnectModule.ReconnectModule][string:OnDestroyModule]
ReconnectModule.OnDestroyModule = function(self)
  log("ReconnectModule:OnDestroyModule")
  ReconnectLogic.RemoveEventListener()
end

return ReconnectModule
