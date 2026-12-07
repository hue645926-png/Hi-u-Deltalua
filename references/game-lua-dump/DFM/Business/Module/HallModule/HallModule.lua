-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HallModule.HallModule
-- Debug sources: @HallModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallModule = {}

-- Original source @HallModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:GetVideoState].<upvalue:log>
HallModule.GetVideoState = function(...)
  print("[HallModule]", ...)
end

-- Original source @HallModule.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:SetVideoState]
HallModule.SetVideoState = function(self, state)
  log("HallModule:SetVideoState")
  Module.Hall.Field:SetVideoState(state)
end

-- Original source @HallModule.lua, lines 23-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:GetVideoState]
HallModule.GetVideoState__L23_26 = function(self)
  log("HallModule:GetVideoState", Module.Hall.Field:GetVideoState())
  return Module.Hall.Field:GetVideoState()
end

-- Original source @HallModule.lua, lines 30-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:OnInitModule]
HallModule.OnInitModule = function(self)
end

-- Original source @HallModule.lua, lines 34-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:OnDestroyModule]
HallModule.OnDestroyModule = function(self)
  HallEventLogic.RemoveHallListeners()
  HallLogic.CloseMainPanelProcess()
  self:RemoveAllLuaEvent()
end

-- Original source @HallModule.lua, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:OnGameFlowChangeLeave]
HallModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby and Module.Hall.Field:GetEnable() then
    HallEventLogic.RemoveHallListeners()
    HallEventLogic.OnLeaveLobbyProcess()
  end
end

-- Original source @HallModule.lua, lines 49-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:OnGameFlowChangeEnter]
HallModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby and Module.Hall.Field:GetEnable() then
    HallEventLogic.AddHallListeners()
    HallEventLogic.OnEnterLobbyProcess()
  end
end

-- Original source @HallModule.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:ShowMainPanel]
HallModule.ShowMainPanel = function(self, bQuitFromGame)
  return HallLogic.ShowMainPanelProcess(bQuitFromGame)
end

-- Original source @HallModule.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:IsHallViewLoadReady]
HallModule.IsHallViewLoadReady = function(self)
  return Module.Hall.Field:GetMainPanel()
end

-- Original source @HallModule.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:GetStateInfo]
HallModule.GetStateInfo = function(self, fCallback)
  HallLogic.GetStateInfo(fCallback)
end

-- Original source @HallModule.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.HallModule][string:SetEnabledHallModule]
HallModule.SetEnabledHallModule = function(self, bEnable)
  Module.Hall.Field:SetEnable(bEnable)
end

return HallModule
