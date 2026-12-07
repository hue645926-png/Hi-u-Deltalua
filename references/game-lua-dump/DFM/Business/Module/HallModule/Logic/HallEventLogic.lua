-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HallModule.Logic.HallEventLogic
-- Debug sources: @HallEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallEventLogic = {}

-- Original source @HallEventLogic.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallEventLogic][string:AddHallListeners]
HallEventLogic.AddHallListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:AddListener(HallEventLogic.OnTopBarBasisViewReady_Hall)
end

-- Original source @HallEventLogic.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallEventLogic][string:RemoveHallListeners]
HallEventLogic.RemoveHallListeners = function()
  Module.CommonBar.Config.evtOnCommonBarBasisViewReady:RemoveListener(HallEventLogic.OnTopBarBasisViewReady_Hall)
end

-- Original source @HallEventLogic.lua, lines 18-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallEventLogic][string:OnTopBarBasisViewReady_Hall]
HallEventLogic.OnTopBarBasisViewReady_Hall = function(uiIns)
  loginfo("HallEventLogic fEnterStacks")
  if Module.IrisSafeHouse:GetIsInIrisWorld() then
    Module.IrisSafeHouse:SetIsInIrisWorld(false)
  else
    local bQuitFromGame = false
    local preGameFlowType = Facade.GameFlowManager:GetPreGameFlow()
    if preGameFlowType == EGameFlowStageType.Game or preGameFlowType == EGameFlowStageType.GameToLobby then
      bQuitFromGame = true
    end
    HallLogic.ShowMainPanelProcess(bQuitFromGame)
  end
end

-- Original source @HallEventLogic.lua, lines 33-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallEventLogic][string:OnEnterLobbyProcess]
HallEventLogic.OnEnterLobbyProcess = function()
  if GlobalConfig.CLEAR_LOG_WHEN_START then
    LogUtil.ClearLog()
  end

  local function fEnterStacks()
    if Module.IrisSafeHouse:GetIsInIrisWorld() then
      Module.IrisSafeHouse:SetIsInIrisWorld(false)
    else
      local bQuitFromGame = false
      local preGameFlowType = Facade.GameFlowManager:GetPreGameFlow()
      if preGameFlowType == EGameFlowStageType.Game or preGameFlowType == EGameFlowStageType.GameToLobby then
        bQuitFromGame = true
      end
      HallLogic.ShowMainPanelProcess(bQuitFromGame)
    end
  end

  if DFHD_LUA == 1 then
    Module.CommonBar:ShowBottomBar(function()
    end)
  end
  Module.CommonBar:ShowTopBar(fEnterStacks)
end

-- Original source @HallEventLogic.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallEventLogic][string:OnLeaveLobbyProcess]
HallEventLogic.OnLeaveLobbyProcess = function()
  HallLogic.CloseMainPanelProcess()
end

return HallEventLogic
