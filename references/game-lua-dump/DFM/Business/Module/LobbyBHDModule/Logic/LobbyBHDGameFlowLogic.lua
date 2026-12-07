-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDGameFlowLogic
-- Debug sources: @LobbyBHDGameFlowLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDGameFlowLogic = {}

-- Original source @LobbyBHDGameFlowLogic.lua, lines 9-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDGameFlowLogic][string:EnterGameFlow]
LobbyBHDGameFlowLogic.EnterGameFlow = function()
  Server.MatchServer:StopReportFlowInGameTimeOutTimer()
  local req = pb.CSPlayerJoinDsStatusReq:New()
  req.ds_room_id = Server.MatchServer:GetDsRoomId()
  req.match_mode_id = Server.MatchServer:GetMatchId()
  req.status = 2
  req.fail_reason = 4
  req.desc = ""
  req:Request()
  logwarning("MatchGameFlowLogic.EnterGameFlow CSPlayerJoinDsStatusReq_Request", "dsRoomId", req.ds_room_id, "matchModeId", req.match_mode_id, "status", req.status)
end

return LobbyBHDGameFlowLogic
