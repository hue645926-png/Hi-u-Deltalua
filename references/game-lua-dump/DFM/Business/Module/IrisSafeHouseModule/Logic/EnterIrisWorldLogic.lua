-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.EnterIrisWorldLogic
-- Debug sources: @EnterIrisWorldLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EnterIrisWorldLogic = {}

-- Original source @EnterIrisWorldLogic.lua, lines 19-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.EnterIrisWorldLogic][string:EnterIrisWorld]
EnterIrisWorldLogic.EnterIrisWorld = function(spotGroup, bNewLocalDS, bReqDSA)
  if spotGroup == nil then
    spotGroup = 0
  end
  if bNewLocalDS == nil then
    bNewLocalDS = 1
  end
  if bReqDSA == nil then
    bReqDSA = 1
  end
  Server.IrisSafeHouseServer.bWaitEnterIrisWorld = true
  Server.IrisSafeHouseServer.irisStartSpot = spotGroup
  if bReqDSA == 1 then
  else
    EnterIrisWorldLogic.EnterIrisWorldNoDSA(spotGroup, bNewLocalDS)
  end
end

-- Original source @EnterIrisWorldLogic.lua, lines 39-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.EnterIrisWorldLogic][string:EnterIrisWorldNoDSA]
EnterIrisWorldLogic.EnterIrisWorldNoDSA = function(spotGroup, bNewLocalDS)
  local map_name = "Iris_Entry"
  local out_port = 18888
  local project_path = UBlueprintPathsLibrary.GetProjectFilePath()
  local Params = string.format("%s %s -game -server -log PORT=%d", project_path, map_name, out_port)
  local url = string.format("%s:%d?PlayerId=%s?ModularWeapon=%s?MapId=%s?SpotGroup=%d", "127.0.0.1", out_port, Server.AccountServer:GetPlayerId(), 0, 24, spotGroup)
  Server.IrisSafeHouseServer.bWaitEnterIrisWorld = true
  if bNewLocalDS == 1 and _WITH_EDITOR then
    UGPGameplayStatics.StartLocalDS(Params)
  end
  EnterIrisWorldLogic.PendingEnterIrisWorld()
  Module.IrisSafeHouse.Config.flowEvtToEnterIrisWorld:Invoke(url, url, "Loading2Game")
end

-- Original source @EnterIrisWorldLogic.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.EnterIrisWorldLogic][string:EnterIrisWorldWithMatching]
EnterIrisWorldLogic.EnterIrisWorldWithMatching = function()
  Server.TeamServer:SendTeamMatching()
end

-- Original source @EnterIrisWorldLogic.lua, lines 70-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.EnterIrisWorldLogic][string:PendingEnterIrisWorld]
EnterIrisWorldLogic.PendingEnterIrisWorld = function()
  Server.IrisSafeHouseServer.bWaitEnterIrisWorld = false
  Module.Map:DestroyMapHUD()
  Server.IrisSafeHouseServer.bInIrisWorld = true
end

-- Original source @EnterIrisWorldLogic.lua, lines 81-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.EnterIrisWorldLogic][string:OpenReconnectWindow]
EnterIrisWorldLogic.OpenReconnectWindow = function()
  local bInGame = Server.AccountServer:IsPlayerInGame()
  if bInGame then
    Module.Reconnect:OpenReconnectPanel()
  else
    logwarning("EnterIrisWorldLogic IsInPickHeroStage", Server.AccountServer:IsInPickHeroStage())
    if Server.AccountServer:IsInPickHeroStage() then
      Server.MatchServer:ReqReconnectPickHeroStage()
    elseif Module.Login:GetTestAutoLoginMatch() then
      Module.Login:SetTestAutoLoginMatch(false)
      EnterIrisWorldLogic.QuickMatch3C()
    else
      Server.MatchServer:EndMatching()
    end
  end
end

-- Original source @EnterIrisWorldLogic.lua, lines 99-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.EnterIrisWorldLogic][string:QuickMatch3C]
EnterIrisWorldLogic.QuickMatch3C = function()
  local matchGameMode = Module.Login:GetTestAutoLoginMatchGameMode()
  local param = Module.Login:GetTestAutoLoginParam()
  if matchGameMode and not table.isempty(param) then
    if matchGameMode == MatchGameMode.WorldGameMode then
      if not Server.GameModeServer:CheckAutomationLogin(param[1], param[2]) then
        Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.AutomationLoginFailed, 2)
        return
      end
      local ret, targetMatchMode = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(param[1], param[2])
      if ret == 0 and not Server.TeamServer:IsInTeam() then
        Server.GameModeServer:SetMatchMode(targetMatchMode)
        Server.GameModeServer:SetMatchModes({targetMatchMode})
        Server.GameModeServer:SetMainMode(matchGameMode)
        Server.GameModeServer:SetSubMode(param[2])
        Server.GameModeServer:SetMapID(targetMatchMode.map_id)
      end
    elseif matchGameMode == MatchGameMode.TDMGameMode then
      local mapInfo = Server.GameModeServer:GetAutomationLoginForMP(param[1], param[2])
      if mapInfo then
        Server.GameModeServer:SetMatchMode(mapInfo.mode)
        Server.GameModeServer:SetMatchModes({
          mapInfo.mode
        })
        Server.GameModeServer:SetMainMode(matchGameMode)
        Server.GameModeServer:SetSubMode(mapInfo.mode.sub_mode)
        Server.GameModeServer:SetMapID(mapInfo.mode.map_id)
      else
        Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.AutomationLoginFailed, 2)
        return
      end
    end
    Timer.DelayCall(7, function()
      EnterIrisWorldLogic.SendPersonMatching()
    end)
  end
end

-- Original source @EnterIrisWorldLogic.lua, lines 139-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.EnterIrisWorldLogic][string:SendPersonMatching]
EnterIrisWorldLogic.SendPersonMatching = function()
end

return EnterIrisWorldLogic
