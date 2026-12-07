-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic
-- Debug sources: @MatchGameFlowLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MatchGameFlowLogic = {}

-- Original source @MatchGameFlowLogic.lua, lines 11-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:EnterGameFlow]
MatchGameFlowLogic.EnterGameFlow = function()
  Server.MatchServer:StopReportFlowInGameTimeOutTimer()
  local req = pb.CSPlayerJoinDsStatusReq:New()
  req.ds_room_id = Server.MatchServer:GetDsRoomId() or 0
  req.match_mode_id = Server.MatchServer:GetMatchId() or 0
  req.status = 2
  req.fail_reason = 4
  req.desc = ""
  req:Request()
  logwarning("MatchGameFlowLogic.EnterGameFlow CSPlayerJoinDsStatusReq_Request", "dsRoomId", req.ds_room_id, "matchModeId", req.match_mode_id, "status", req.status)
end

-- Original source @MatchGameFlowLogic.lua, lines 25-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:AddListeners]
MatchGameFlowLogic.AddListeners = function()
  loginfo("MatchGameFlowLogic.AddListeners")
  Server.MatchServer.Events.evtReEnterSafeHouse:AddListener(MatchGameFlowLogic.OnReEnterSafeHouse)
  Server.MatchServer.Events.evtReEnterBattleField:AddListener(MatchGameFlowLogic.OnReEnterBattleField)
  Server.MatchServer.Events.evtReEnterSOLChallenge:AddListener(MatchGameFlowLogic.OnReEnterSOLChallenge)
end

-- Original source @MatchGameFlowLogic.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:RemoveListeners]
MatchGameFlowLogic.RemoveListeners = function()
  loginfo("MatchGameFlowLogic.RemoveListeners")
  Server.MatchServer.Events.evtReEnterSafeHouse:RemoveListener(MatchGameFlowLogic.OnReEnterSafeHouse)
  Server.MatchServer.Events.evtReEnterBattleField:RemoveListener(MatchGameFlowLogic.OnReEnterBattleField)
  Server.MatchServer.Events.evtReEnterSOLChallenge:RemoveListener(MatchGameFlowLogic.OnReEnterSOLChallenge)
end

-- Original source @MatchGameFlowLogic.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:OnReEnterSafeHouse]
MatchGameFlowLogic.OnReEnterSafeHouse = function()
  loginfo("MatchGameFlowLogic.OnReEnterSafeHouse")
  Module.IrisSafeHouse:ReEnterSafeHouseFlow()
end

-- Original source @MatchGameFlowLogic.lua, lines 44-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:OnReEnterBattleField]
MatchGameFlowLogic.OnReEnterBattleField = function()
  loginfo("MatchGameFlowLogic.OnReEnterBattleField")
  Module.IrisSafeHouse:ReEnterBattleFieldFlow()
end

-- Original source @MatchGameFlowLogic.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:OnReEnterSOLChallenge]
MatchGameFlowLogic.OnReEnterSOLChallenge = function()
  loginfo("MatchGameFlowLogic.OnReEnterSOLChallenge")
  Module.LobbySOLChallenge:ReEnterSOLChallengeFlow()
end

-- Original source @MatchGameFlowLogic.lua, lines 54-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MatchModule.Logic.MatchGameFlowLogic][string:UpdatePlayerStateInfo]
MatchGameFlowLogic.UpdatePlayerStateInfo = function()
  local bIsInReplayWorld = UDFMGameplayBlueprintHelper.IsInReplayWorld()
  loginfo("MatchGameFlowLogic.UpdatePlayerStateInfo bIsInReplayWorld", bIsInReplayWorld)
  if Server.MatchServer:IsGameStateChanged() and not bIsInReplayWorld then
    logerror("MatchGameFlowLogic.UpdatePlayerStateInfo 玩家状态改变 对局已结束")
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(NSLOCTEXT("MatchModule", "Lua_Reconnect_GameFinished", "对局已结束"), nil)
    Server.MatchServer:SetGameStateChanged(false)
  end
end

return MatchGameFlowLogic
