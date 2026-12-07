-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HallModule.Logic.HallLogic
-- Debug sources: @HallLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallLogic = {}

-- Original source @HallLogic.lua, lines 11-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallLogic][string:CloseMainPanelProcess]
HallLogic.CloseMainPanelProcess = function()
  local hallViewIns = Module.Hall.Field:GetMainPanel()
  if hallViewIns then
    Facade.UIManager:CloseUI(hallViewIns)
    Module.Hall.Field:SetMainPanel(nil)
  end
end

-- Original source @HallLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallLogic][string:GetStateInfo].<upvalue:JoinTeamVoice>
HallLogic.GetStateInfo = function()
end

-- Original source @HallLogic.lua, lines 22-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallLogic][string:ShowMainPanelProcess]
HallLogic.ShowMainPanelProcess = function(bQuitFromGame)
  local function OnLoadUIFin(ui)
    print("CSStateReconnectMatchReq OnLoadUIFin OpenConfirmWindow")
    
    Module.Hall.Field:SetMainPanel(ui)
    if Server.AccountServer:IsPlayerInGame() and bQuitFromGame == false then
    elseif Module.Login:GetTestAutoLoginMatch() then
      HallLogic.QuickMatch3C(Module.Login:GetTestMatchId())
      return
    end
  end

  HallLogic.CloseMainPanelProcess()
  Facade.ConfigManager:SetBoolean("LoadHallFromLogin", true)
  Facade.ConfigManager:Flush()

  local function f()
    Facade.UIManager:AsyncShowUI(UIName2ID.HallView, OnLoadUIFin, nil)
  end

  HallLogic.GetStateInfo(f)
  Server.AccountServer:ResetPlayerStateCode()
end

-- Original source @HallLogic.lua, lines 44-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallLogic][string:QuickMatch3C]
HallLogic.QuickMatch3C = function(matchId)
end

-- Original source @HallLogic.lua, lines 47-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HallModule.Logic.HallLogic][string:GetStateInfo]
HallLogic.GetStateInfo__L47_63 = function(fCallback)
  Server.AccountServer:GetStateInfo(function()
    if Server.AccountServer:IsInTeam() then
      local teamId = Server.TeamServer:GetTeamId()
      Server.TeamServer:UpdateTeamInfos(teamId, JoinTeamVoice)
    elseif Server.TeamServer:IsInTeam() then
      Server.TeamServer:UpdateTeamInfos(nil, JoinTeamVoice)
    end
    if fCallback then
      fCallback()
    end
  end)
end

return HallLogic
