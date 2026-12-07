-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.MatchServer
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MatchServer = {}

-- Original source =?, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetDsRoomId].<upvalue:(*no name)>
MatchServer.GetDsRoomId = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = print
  L1_1 = "[MatchServer]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 50-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_SetMatchState].<upvalue:(*no name)>
MatchServer.SetMatchState = function(A0_1)
  local L1_1, L2_1
  L1_1 = {}
  L2_1 = InIdle
  L1_1[L2_1] = "InIdle"
  L2_1 = Unprepare
  L1_1[L2_1] = "Unprepare"
  L2_1 = Prepared
  L1_1[L2_1] = "Prepared"
  L2_1 = Matching
  L1_1[L2_1] = "Matching"
  L2_1 = InGame
  L1_1[L2_1] = "InGame"
  L2_1 = WaitForGotoGame
  L1_1[L2_1] = "WaitForGotoGame"
  L2_1 = L1_1[A0_1]
  return L2_1
end

-- Original source =?, lines 87-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:Ctor]
MatchServer.Ctor = function(A0_1)
  local L1_1, L2_1
  L2_1 = A0_1
  L1_1 = A0_1._InitEvents
  L1_1(L2_1)
  L1_1 = InIdle
  A0_1._matchingState = L1_1
  A0_1.bUseLocalDs = false
  A0_1.dsDomain = nil
  A0_1.dsLinkDomain = ""
  A0_1.dsIpList = nil
  A0_1.IsOBPlayer = false
  A0_1.dsIp = 0
  A0_1.dsPort = 0
  A0_1.dsMapId = 0
  A0_1.dsPlayerToken = 0
  A0_1.dsRoomId = 0
  A0_1.campId = -1
  A0_1.dsTeamNum = 0
  A0_1.UseSeamlessTravel = false
  A0_1.matchStartDelay = 0
  L1_1 = {}
  A0_1._matchModeInfo = L1_1
  L2_1 = A0_1
  L1_1 = A0_1._AddListenIrisReady
  L1_1(L2_1)
  A0_1.seqId = 0
  L1_1 = {}
  A0_1.reportIDCRoundTripTimeMap = L1_1
  L1_1 = {}
  A0_1.seqId2AddrMap = L1_1
  L1_1 = {}
  A0_1.seqId2RecvStateMap = L1_1
  A0_1._SafeHouseDSRoomId = -1
  A0_1._SafeHouseDSTeamId = -1
  A0_1._hasReport = false
  A0_1.bGameStateChanged = false
  L1_1 = {}
  A0_1.dsHostInfo = L1_1
  A0_1.matchNtf = nil
  A0_1.lastReconnectPanelConfirmTime = 0
  A0_1._clientGroup = 0
  A0_1._bIsSeamlessTravel = false
  L2_1 = A0_1
  L1_1 = A0_1.SetSafeHouseDSState_Nothing
  L1_1(L2_1)
end

-- Original source =?, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetSafeHouseDSState_ToDS]
MatchServer.SetSafeHouseDSState_ToDS = function(A0_1)
  local L1_1
  L1_1 = NeedEnterDS
  A0_1._SafeHouseDSState = L1_1
end

-- Original source =?, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetSafeHouseDSState_ToStandalone]
MatchServer.SetSafeHouseDSState_ToStandalone = function(A0_1)
  local L1_1
  L1_1 = NeedEnterStandalone
  A0_1._SafeHouseDSState = L1_1
end

-- Original source =?, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetSafeHouseDSState_Nothing]
MatchServer.SetSafeHouseDSState_Nothing = function(A0_1)
  local L1_1
  L1_1 = Nothing
  A0_1._SafeHouseDSState = L1_1
end

-- Original source =?, lines 140-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SafeHouseDSStateIsToDS]
MatchServer.SafeHouseDSStateIsToDS = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._SafeHouseDSState
  L2_1 = NeedEnterDS
  L1_1 = L1_1 == L2_1
  return L1_1
end

-- Original source =?, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SafeHouseDSStateIsToStandalone]
MatchServer.SafeHouseDSStateIsToStandalone = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._SafeHouseDSState
  L2_1 = NeedEnterStandalone
  L1_1 = L1_1 == L2_1
  return L1_1
end

-- Original source =?, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SafeHouseDSStateIsNothing]
MatchServer.SafeHouseDSStateIsNothing = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._SafeHouseDSState
  L2_1 = Nothing
  L1_1 = L1_1 == L2_1
  return L1_1
end

-- Original source =?, lines 152-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ResetSafeHouseDSInfo]
MatchServer.ResetSafeHouseDSInfo = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.SetSafeHouseDSRoomId
  L3_1 = -1
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.SetSafeHouseDSTeamId
  L3_1 = -1
  L1_1(L2_1, L3_1)
  L2_1 = A0_1
  L1_1 = A0_1.SetSafeHouseDSState_Nothing
  L1_1(L2_1)
end

-- Original source =?, lines 158-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetSafeHouseDSTeamId]
MatchServer.GetSafeHouseDSTeamId = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetSafeHouseDSTeamId"
  L3_1 = A0_1._SafeHouseDSTeamId
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._SafeHouseDSTeamId
  return L1_1
end

-- Original source =?, lines 163-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetSafeHouseDSTeamId]
MatchServer.SetSafeHouseDSTeamId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetSafeHouseDSTeamId"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1._SafeHouseDSTeamId = A1_1
end

-- Original source =?, lines 168-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetSafeHouseDSRoomId]
MatchServer.GetSafeHouseDSRoomId = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetSafeHouseDSRoomId"
  L3_1 = A0_1._SafeHouseDSRoomId
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._SafeHouseDSRoomId
  return L1_1
end

-- Original source =?, lines 173-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetSafeHouseDSRoomId]
MatchServer.SetSafeHouseDSRoomId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetSafeHouseDSRoomId"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1._SafeHouseDSRoomId = A1_1
end

-- Original source =?, lines 178-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetDsRoomId]
MatchServer.GetDsRoomId__L178_181 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetDsRoomId:"
  L3_1 = A0_1.dsRoomId
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.dsRoomId
  return L1_1
end

-- Original source =?, lines 183-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetDsRoomId]
MatchServer.SetDsRoomId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetDsRoomId:"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1.dsRoomId = A1_1
end

-- Original source =?, lines 188-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetDsTeamId]
MatchServer.GetDsTeamId = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetDsTeamId:"
  L3_1 = A0_1.dsTeamId
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.dsTeamId
  return L1_1
end

-- Original source =?, lines 193-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetDsTeamId]
MatchServer.SetDsTeamId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetDsTeamId:"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1.dsTeamId = A1_1
end

-- Original source =?, lines 198-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetDsTeamNum]
MatchServer.SetDsTeamNum = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetDsTeamNum:"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1.dsTeamNum = A1_1
end

-- Original source =?, lines 203-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetDsTeamNum]
MatchServer.GetDsTeamNum = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetDsTeamNum:"
  L3_1 = A0_1.dsTeamNum
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.dsTeamNum
  return L1_1
end

-- Original source =?, lines 208-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetDsTeamGVoiceInfo]
MatchServer.SetDsTeamGVoiceInfo = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetDsTeamGVoiceInfo"
  L2_1(L3_1)
  A0_1.dsTeamGVoiceInfo = A1_1
end

-- Original source =?, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetDsTeamGVoiceInfo]
MatchServer.GetDsTeamGVoiceInfo = function(A0_1)
  local L1_1
  L1_1 = A0_1.dsTeamGVoiceInfo
  return L1_1
end

-- Original source =?, lines 217-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetClientGroup]
MatchServer.SetClientGroup = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetClientGroup"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1._clientGroup = A1_1
end

-- Original source =?, lines 222-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetClientGroup]
MatchServer.GetClientGroup = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetClientGroup"
  L3_1 = A0_1._clientGroup
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._clientGroup
  return L1_1
end

-- Original source =?, lines 227-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetDsPlayerName]
MatchServer.GetDsPlayerName = function(A0_1, A1_1)
  local L2_1
  L2_1 = A0_1.dsPlayerNames
  if L2_1 then
    L2_1 = A0_1.dsPlayerNames
    L2_1 = L2_1[A1_1]
    return L2_1
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 234-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetMatchId]
MatchServer.GetMatchId = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetMatchId"
  L3_1 = A0_1.matchId
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.matchId
  return L1_1
end

-- Original source =?, lines 239-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetCampId]
MatchServer.SetCampId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetCampId:"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1.campId = A1_1
end

-- Original source =?, lines 244-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetCampId]
MatchServer.GetCampId = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetCampId"
  L3_1 = A0_1.campId
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.campId
  return L1_1
end

-- Original source =?, lines 249-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetMatchId]
MatchServer.SetMatchId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetMatchId"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1.matchId = A1_1
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.TableManager
  L3_1 = L2_1
  L2_1 = L2_1.GetTable
  L4_1 = "MatchModeDataConfig"
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L3_1 = L2_1[A1_1]
    if L3_1 then
      L3_1 = {}
      L4_1 = L2_1[A1_1]
      L4_1 = L4_1.GameMode
      L3_1.game_mode = L4_1
      L4_1 = L2_1[A1_1]
      L4_1 = L4_1.GameRule
      L3_1.game_rule = L4_1
      L4_1 = L2_1[A1_1]
      L4_1 = L4_1.MatchSubMode
      L3_1.sub_mode = L4_1
      L4_1 = L2_1[A1_1]
      L4_1 = L4_1.TeamMode
      L3_1.team_mode = L4_1
      L4_1 = L2_1[A1_1]
      L4_1 = L4_1.RaidID
      L3_1.raid_id = L4_1
      L4_1 = L2_1[A1_1]
      L4_1 = L4_1.MapID
      L3_1.map_id = L4_1
      L3_1.match_mode_id = A1_1
      L5_1 = A0_1
      L4_1 = A0_1.SetMatchModeInfo
      L6_1 = L3_1
      L4_1(L5_1, L6_1)
    else
      L3_1 = _UPVALUE2_
      L4_1 = "MatchServer:SetMatchId, configRow is nil!!!"
      L3_1(L4_1)
    end
  else
    L3_1 = _UPVALUE2_
    L4_1 = "MatchServer:SetMatchId, matchModeDataConfig is nil!!!"
    L3_1(L4_1)
  end
end

-- Original source =?, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetRoomMemberInfos]
MatchServer.SetRoomMemberInfos = function(A0_1, A1_1)
  A0_1._roomMemberInfos = A1_1
end

-- Original source =?, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetRoomMemberInfos]
MatchServer.GetRoomMemberInfos = function(A0_1)
  local L1_1
  L1_1 = A0_1._roomMemberInfos
  return L1_1
end

-- Original source =?, lines 283-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetBossType]
MatchServer.SetBossType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetBossType"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1._bossType = A1_1
end

-- Original source =?, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetBossType]
MatchServer.GetBossType = function(A0_1)
  local L1_1
  L1_1 = A0_1._bossType
  return L1_1
end

-- Original source =?, lines 292-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetEvacuationPointConfigId]
MatchServer.SetEvacuationPointConfigId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetEvacuationPointConfigId"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1._EvacuationPointConfigId = A1_1
end

-- Original source =?, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetEvacuationPointConfigId]
MatchServer.GetEvacuationPointConfigId = function(A0_1)
  local L1_1
  L1_1 = A0_1._EvacuationPointConfigId
  return L1_1
end

-- Original source =?, lines 301-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetPrepareJoinMatchNtf]
MatchServer.SetPrepareJoinMatchNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetPrepareJoinMatchNtf"
  L4_1 = A1_1 or L4_1
  if A1_1 then
    L4_1 = A1_1.ds_room_id
  end
  L2_1(L3_1, L4_1)
  A0_1._prepareJoinMatchNtf = A1_1
end

-- Original source =?, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetPrepareJoinMatchNtf]
MatchServer.GetPrepareJoinMatchNtf = function(A0_1)
  local L1_1
  L1_1 = A0_1._prepareJoinMatchNtf
  return L1_1
end

-- Original source =?, lines 310-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:OnLobbyJoinMatch]
MatchServer.OnLobbyJoinMatch = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L3_1 = A0_1
  L2_1 = A0_1.StopReportFlowInGameTimeOutTimer
  L2_1(L3_1)
  L2_1 = Timer
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = 300
  L2_1 = L2_1(L3_1, L4_1)
  A0_1.waitTimer = L2_1
  L2_1 = A0_1.waitTimer
  L3_1 = L2_1
  L2_1 = L2_1.AddListener
  L4_1 = A0_1.ReportFlowInGameTimeOut
  L5_1 = A0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = A0_1.waitTimer
  L3_1 = L2_1
  L2_1 = L2_1.Start
  L2_1(L3_1)
end

-- Original source =?, lines 317-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ReportFlowInGameTimeOut]
MatchServer.ReportFlowInGameTimeOut = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = pb
  L1_1 = L1_1.CSPlayerJoinDsStatusReq
  L2_1 = L1_1
  L1_1 = L1_1.New
  L1_1 = L1_1(L2_1)
  L2_1 = Server
  L2_1 = L2_1.MatchServer
  L3_1 = L2_1
  L2_1 = L2_1.GetDsRoomId
  L2_1 = L2_1(L3_1)
  L1_1.ds_room_id = L2_1
  L2_1 = A0_1._matchId
  L1_1.match_mode_id = L2_1
  L1_1.status = 3
  L1_1.fail_reason = 4
  L2_1 = tostring
  L3_1 = ServerTipCode
  L3_1 = L3_1.MatchJoinTimeOut
  L2_1 = L2_1(L3_1)
  L1_1.desc = L2_1
  L3_1 = L1_1
  L2_1 = L1_1.Request
  L2_1(L3_1)
  L2_1 = _UPVALUE1_
  L3_1 = "MatchServer:ReportFlowInGameFaild CSPlayerJoinDsStatusReq_Request"
  L4_1 = "dsRoomId"
  L5_1 = L1_1.ds_room_id
  L6_1 = "matchModeId"
  L7_1 = L1_1.match_mode_id
  L8_1 = "status"
  L9_1 = L1_1.status
  L10_1 = "desc"
  L11_1 = L1_1.desc
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L2_1 = IsConsole
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.GetCurrentGameFlow
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE2_
    L4_1 = "MatchServer:ReportFlowInGameTimeOut recovery check, gameflow ="
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    L3_1 = Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.CheckIsInFrontEnd
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = _UPVALUE2_
      L4_1 = "MatchServer:ReportFlowInGameTimeOut client still in FrontEnd, triggering OnJoinMatchFailed to recover"
      L3_1(L4_1)
      L4_1 = A0_1
      L3_1 = A0_1.OnJoinMatchFailed
      L5_1 = "ReportFlowInGameTimeOut"
      L6_1 = ServerTipCode
      L6_1 = L6_1.MatchJoinTimeOut
      L3_1(L4_1, L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 339-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:StopReportFlowInGameTimeOutTimer]
MatchServer.StopReportFlowInGameTimeOutTimer = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.waitTimer
  if L1_1 then
    L1_1 = A0_1.waitTimer
    L2_1 = L1_1
    L1_1 = L1_1.Stop
    L1_1(L2_1)
    A0_1.waitTimer = nil
  end
end

-- Original source =?, lines 346-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetGameStateChanged]
MatchServer.SetGameStateChanged = function(A0_1, A1_1)
  A0_1.bGameStateChanged = A1_1
end

-- Original source =?, lines 351-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:IsGameStateChanged]
MatchServer.IsGameStateChanged = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:IsGameStateChanged:"
  L3_1 = A0_1.bGameStateChanged
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.bGameStateChanged
  return L1_1
end

-- Original source =?, lines 356-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnLuaNetworkFailure]
MatchServer.OnLuaNetworkFailure = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = Server
    L1_2 = L1_2.AccountServer
    L2_2 = L1_2
    L1_2 = L1_2.IsPlayerInGame
    L1_2 = L1_2(L2_2)
    L2_2 = Facade
    L2_2 = L2_2.GameFlowManager
    L3_2 = L2_2
    L2_2 = L2_2.GetCurrentGameFlow
    L2_2 = L2_2(L3_2)
    L3_2 = _UPVALUE1_
    L4_2 = "[OnLuaNetworkFailure] curgameflow = %s"
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = EGameFlowStageType
    L3_2 = L3_2.Game
    L3_2 = L2_2 == L3_2
    if L1_2 == false and L3_2 then
      L4_2 = _UPVALUE1_
      L5_2 = "[OnLuaNetworkFailure] self.bGameStateChanged = true"
      L4_2(L5_2)
      L4_2 = A0_1.bGameStateChanged
      if not L4_2 then
        L4_2 = UECall_ShowReconnectPanel
        L4_2()
      end
      A0_1.bGameStateChanged = true
    end
  end

  L2_1 = {}
  L2_1.bHighFrequency = false
  L3_1 = Server
  L3_1 = L3_1.AccountServer
  L4_1 = L3_1
  L3_1 = L3_1.GetStateInfo
  L5_1 = L1_1
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.CheckIsInFrontEnd
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = Server
    L3_1 = L3_1.MatchServer
    L4_1 = L3_1
    L3_1 = L3_1.GetIsWaitForGotoGame
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      L3_1 = Server
      L3_1 = L3_1.MatchServer
      L4_1 = L3_1
      L3_1 = L3_1.GetIsInGame
      L3_1 = L3_1(L4_1)
      if not L3_1 then
        goto lbl_59
      end
    end
    L3_1 = pb
    L3_1 = L3_1.CSPlayerJoinDsStatusReq
    L4_1 = L3_1
    L3_1 = L3_1.New
    L3_1 = L3_1(L4_1)
    L4_1 = Server
    L4_1 = L4_1.MatchServer
    L5_1 = L4_1
    L4_1 = L4_1.GetDsRoomId
    L4_1 = L4_1(L5_1)
    L3_1.ds_room_id = L4_1
    L4_1 = A0_1._matchId
    L3_1.match_mode_id = L4_1
    L3_1.status = 3
    L3_1.fail_reason = 4
    L4_1 = tostring
    L5_1 = ServerTipCode
    L5_1 = L5_1.MatchNetworkFailure
    L4_1 = L4_1(L5_1)
    L3_1.desc = L4_1
    L5_1 = L3_1
    L4_1 = L3_1.Request
    L4_1(L5_1)
    L4_1 = _UPVALUE2_
    L5_1 = "[OnLuaNetworkFailure] CSPlayerJoinDsStatusReq_Request"
    L6_1 = "dsRoomId"
    L7_1 = L3_1.ds_room_id
    L8_1 = "matchModeId"
    L9_1 = L3_1.match_mode_id
    L10_1 = "status"
    L11_1 = L3_1.status
    L12_1 = "desc"
    L13_1 = L3_1.desc
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  end
  ::lbl_59::
end

-- Original source =?, lines 452-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetLevelUrlAsync]
MatchServer.GetLevelUrlAsync = function(A0_1, A1_1, A2_1, A3_1, A4_1)
  local L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L5_1 = GetWeaponGlobals
  L5_1 = L5_1()
  L5_1 = L5_1.bModularWeaponEnable
  if L5_1 then
    L5_1 = 1
    if L5_1 then
      goto lbl_10
    end
  end
  L5_1 = 0
  ::lbl_10::
  L6_1 = _UPVALUE1_.string
  L6_1 = L6_1.format
  L7_1 = "%s:%d?PlayerId=%s?ModularWeapon=%s?Cookie=%s?MapId=%s?SpotGroup=%d?DSRoomId=%d?IsOBPlayer=%s"
  L8_1 = A1_1
  L9_1 = A2_1
  L10_1 = _UPVALUE1_.Server
  L10_1 = L10_1.AccountServer
  L11_1 = L10_1
  L10_1 = L10_1.GetPlayerIdStr
  L10_1 = L10_1(L11_1)
  L11_1 = L5_1
  L12_1 = A4_1
  L13_1 = A3_1
  L14_1 = _UPVALUE1_.Server
  L14_1 = L14_1.IrisSafeHouseServer
  L14_1 = L14_1.irisStartSpot
  L16_1 = A0_1
  L15_1 = A0_1.GetDsRoomId
  L15_1 = L15_1(L16_1)
  L16_1 = A0_1.IsOBPlayer
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  L7_1 = _UPVALUE2_
  L8_1 = "[GetLevelUrlAsync] url = "
  L9_1 = L6_1
  L7_1(L8_1, L9_1)
  L7_1 = nil
  L8_1 = _UPVALUE3_.GPGetConsoleVariableIntValue
  L9_1 = "dualChannel.EnableSwitchIpAddressDynamic"
  L10_1 = L7_1
  L8_1, L9_1 = L8_1(L9_1, L10_1)
  if L8_1 == 0 then
    L10_1 = _UPVALUE1_.LogAnalysisTool
    L10_1 = L10_1.DOSendMatchDsCLB
    L11_1 = _UPVALUE1_.Server
    L11_1 = L11_1.AccountServer
    L12_1 = L11_1
    L11_1 = L11_1.GetPlayerIdStr
    L11_1 = L11_1(L12_1)
    L13_1 = A0_1
    L12_1 = A0_1.GetDsRoomId
    L12_1 = L12_1(L13_1)
    L13_1 = A0_1.dsLinkDomain
    L14_1 = A1_1
    L15_1 = A2_1
    L16_1 = 0
    L10_1(L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
  end
  return L6_1
end

-- Original source =?, lines 476-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_ParseDsInfoAsync]
MatchServer.ParseDsInfoAsync = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1)
  local L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
  L6_1 = {}
  A0_1.dsHostInfo = L6_1
  A0_1.dsIndex = 0
  L6_1 = EDnsResloveSeed
  L6_1 = L6_1.StartMatch
  if A4_1 ~= L6_1 or A1_1 then
    L6_1 = #A1_1
    if L6_1 ~= 0 then
      goto lbl_22
    end
  end
  L6_1 = _UPVALUE1_
  L7_1 = "[ParseDsInfoAsync] dsIpList is nil or empty"
  L6_1(L7_1)
  L7_1 = A0_1
  L6_1 = A0_1._OnDnsReslovedGuide
  L8_1 = A2_1
  L9_1 = A3_1
  L10_1 = A4_1
  L6_1(L7_1, L8_1, L9_1, L10_1)
  do return end
  ::lbl_22::
  L6_1 = _UPVALUE1_
  L7_1 = "[ParseDsInfoAsync] defaultIP and defaultPort:"
  L8_1 = A2_1
  L9_1 = A3_1
  L6_1(L7_1, L8_1, L9_1)
  L6_1 = import
  L7_1 = "DFMGameOneSDK"
  L6_1 = L6_1(L7_1)
  L7_1 = L6_1.Get
  L8_1 = GetGameInstance
  L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1 = L8_1()
  L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
  L8_1 = PLATFORM_ANDROID
  if L8_1 then
    L8_1 = IsBuildRegionCN
    L8_1 = L8_1()
    L8_1 = A5_1 or L8_1
    if L8_1 and A5_1 then
      L8_1 = #A5_1
      L8_1 = 0 < L8_1
    end
  end
  if L8_1 then
    L9_1 = ipairs
    L10_1 = A5_1
    L9_1, L10_1, L11_1 = L9_1(L10_1)
    for L12_1, L13_1 in L9_1, L10_1, L11_1 do
      L14_1 = L13_1.ds_domain
      if L14_1 then
        L14_1 = string
        L14_1 = L14_1.split
        L15_1 = L13_1.ds_domain
        L16_1 = ":"
        L14_1 = L14_1(L15_1, L16_1)
        L14_1 = L14_1[1]
        L15_1 = string
        L15_1 = L15_1.split
        L16_1 = L13_1.ds_domain
        L17_1 = ":"
        L15_1 = L15_1(L16_1, L17_1)
        L15_1 = L15_1[2]
        if L7_1 and L14_1 and L15_1 then
          L16_1 = _UPVALUE1_
          L17_1 = "[ParseDsInfoAsync] echoIplist domain, port:"
          L18_1 = L14_1
          L19_1 = L15_1
          L16_1(L17_1, L18_1, L19_1)
          L17_1 = L7_1
          L16_1 = L7_1.GetAddressByNameFromLua
          L18_1 = L14_1
          L19_1 = L15_1
          L20_1 = 0
          L21_1 = EDnsResloveSeed
          L21_1 = L21_1.EchoDomain
          L16_1(L17_1, L18_1, L19_1, L20_1, L21_1)
        end
      end
    end
  end
  L9_1 = ipairs
  L10_1 = A1_1
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = L13_1.ds_domain
    if L14_1 then
      L14_1 = L13_1.ds_ip_info
      L14_1 = #L14_1
      if 0 < L14_1 and L7_1 then
        L14_1 = A0_1.dsIndex
        L14_1 = L14_1 + 1
        A0_1.dsIndex = L14_1
        L14_1 = _UPVALUE2_
        L15_1 = "[ParseDsInfoAsync] ds_domain:"
        L16_1 = L13_1.ds_domain
        L14_1(L15_1, L16_1)
        L15_1 = L7_1
        L14_1 = L7_1.GetAddressByNameFromLua
        L16_1 = L13_1.ds_domain
        L17_1 = 0
        L18_1 = A0_1.dsIndex
        L19_1 = A4_1
        L14_1(L15_1, L16_1, L17_1, L18_1, L19_1)
      end
    end
  end

  function L9_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = A0_1.dsHostInfo
    L0_2 = #L0_2
    if L0_2 == 0 then
      L0_2 = _UPVALUE1_
      L1_2 = "[ParseDsInfoAsync] DsInfoTimeHandler dns error and do not have useful ip,  use defaultIp and defaultPort:"
      L2_2 = _UPVALUE2_
      L3_2 = _UPVALUE3_
      L0_2(L1_2, L2_2, L3_2)
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2._OnDnsReslovedGuide
      L2_2 = _UPVALUE2_
      L3_2 = _UPVALUE3_
      L4_2 = _UPVALUE4_
      L0_2(L1_2, L2_2, L3_2, L4_2)
    else
      L0_2 = _UPVALUE1_
      L1_2 = "[ParseDsInfoAsync] DsInfoTimeHandler dns wait timeout and have useful ip"
      L0_2(L1_2)
      L0_2 = table
      L0_2 = L0_2.sort
      L1_2 = A0_1.dsHostInfo
      
      function L2_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_3.Param
        if not L2_3 then
          L2_3 = 999
        end
        L3_3 = A1_3.Param
        if not L3_3 then
          L3_3 = 999
        end
        L4_3 = L2_3 < L3_3
        return L4_3
      end
      
      L0_2(L1_2, L2_2)
      L0_2 = {}
      L1_2 = A0_1.dsIp
      L0_2.Ip = L1_2
      L1_2 = A0_1.dsPort
      L0_2.Port = L1_2
      L0_2.Param = 999
      L1_2 = A0_1.Domain
      L0_2.Domain = L1_2
      L1_2 = EDnsResloveSeed
      L1_2 = L1_2.StartMatch
      L0_2.Seed = L1_2
      L1_2 = table
      L1_2 = L1_2.insert
      L2_2 = A0_1.dsHostInfo
      L3_2 = L0_2
      L1_2(L2_2, L3_2)
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.SetIpAddressList
      L1_2(L2_2)
      L1_2 = A0_1.dsHostInfo
      L1_2 = L1_2[1]
      L2_2 = _UPVALUE4_
      L3_2 = EDnsResloveSeed
      L3_2 = L3_2.StartMatch
      if L2_2 ~= L3_2 then
        L2_2 = _UPVALUE4_
        L3_2 = EDnsResloveSeed
        L3_2 = L3_2.BHDEnterGame
      end
      if L2_2 == L3_2 and L1_2 then
        L2_2 = _UPVALUE1_
        L3_2 = "[ParseDsInfoAsync] DsInfoTimeHandler start link:"
        L4_2 = L1_2.Ip
        L5_2 = L1_2.Port
        L2_2(L3_2, L4_2, L5_2)
        L2_2 = L1_2.Domain
        A0_1.dsLinkDomain = L2_2
        L2_2 = A0_1.Events
        L2_2 = L2_2.evtUpdateAccelAddress
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L4_2 = A0_1.dsHostInfo
        L2_2(L3_2, L4_2)
        L2_2 = A0_1
        L3_2 = L2_2
        L2_2 = L2_2._OnDnsReslovedGuide
        L4_2 = L1_2.Ip
        L5_2 = L1_2.Port
        L6_2 = L1_2.Seed
        L2_2(L3_2, L4_2, L5_2, L6_2)
      end
    end
  end

  L10_1 = Timer
  L10_1 = L10_1.DelayCall
  L11_1 = 4
  L12_1 = L9_1
  L10_1 = L10_1(L11_1, L12_1)
  A0_1._dsInfoTimeHandler = L10_1
end

-- Original source =?, lines 550-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnDnsReslovedGuide]
MatchServer.OnDnsReslovedGuide = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L4_1 = EDnsResloveSeed
  L4_1 = L4_1.StartMatch
  if A3_1 == L4_1 then
    L4_1 = A0_1._dsInfoTimeHandler
    if L4_1 then
      L4_1 = _UPVALUE1_
      L5_1 = "[OnDnsReslovedGuide] StartMatch cancel delay timer:"
      L6_1 = A1_1
      L7_1 = A2_1
      L4_1(L5_1, L6_1, L7_1)
      L4_1 = Timer
      L4_1 = L4_1.CancelDelay
      L5_1 = A0_1._dsInfoTimeHandler
      L4_1(L5_1)
      A0_1._dsInfoTimeHandler = nil
    end
    L4_1 = Facade
    L4_1 = L4_1.GameFlowManager
    L5_1 = L4_1
    L4_1 = L4_1.GetCurrentGameFlow
    L4_1 = L4_1(L5_1)
    L5_1 = EGameFlowStageType
    L5_1 = L5_1.Game
    L4_1 = L4_1 == L5_1
    if L4_1 then
      L5_1 = _UPVALUE1_
      L6_1 = "[OnDnsReslovedGuide] already in game!"
      L5_1(L6_1)
      return
    end
    L6_1 = A0_1
    L5_1 = A0_1.SetDsIpAndPort
    L7_1 = A1_1
    L8_1 = A2_1
    L5_1(L6_1, L7_1, L8_1)
    L5_1 = _UPVALUE1_
    L6_1 = "[OnDnsReslovedGuide] ip, port, EDnsResloveSeed.StartMatch"
    L7_1 = A1_1
    L8_1 = A2_1
    L5_1(L6_1, L7_1, L8_1)
    L6_1 = A0_1
    L5_1 = A0_1.StartMatch
    L7_1 = A1_1
    L8_1 = A2_1
    L9_1 = A0_1.dsMapId
    L10_1 = A0_1.dsPlayerToken
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
  else
    L4_1 = EDnsResloveSeed
    L4_1 = L4_1.EnterSafeHouseDS
    if A3_1 == L4_1 then
      L5_1 = A0_1
      L4_1 = A0_1.GetLevelUrlAsync
      L6_1 = A1_1
      L7_1 = A2_1
      L8_1 = A0_1.dsMapId
      L9_1 = A0_1.dsPlayerToken
      L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
      L5_1 = _UPVALUE1_
      L6_1 = "[OnDnsReslovedGuide] EDnsResloveSeed.EnterSafeHouseDS, url"
      L7_1 = L4_1
      L5_1(L6_1, L7_1)
      L5_1 = import
      L6_1 = "GameplayStatics"
      L5_1 = L5_1(L6_1)
      L6_1 = L5_1.OpenLevel
      L7_1 = GetWorld
      L7_1 = L7_1()
      L8_1 = L4_1
      L9_1 = true
      L10_1 = ""
      L6_1(L7_1, L8_1, L9_1, L10_1)
    else
      L4_1 = EDnsResloveSeed
      L4_1 = L4_1.PlayerJoinMatchGame
      if A3_1 == L4_1 then
        L5_1 = A0_1
        L4_1 = A0_1.GetLevelUrlAsync
        L6_1 = A1_1
        L7_1 = A2_1
        L8_1 = A0_1.dsMapId
        L9_1 = A0_1.dsPlayerToken
        L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
        L5_1 = _UPVALUE1_
        L6_1 = "[OnDnsReslovedGuide] EDnsResloveSeed.PlayerJoinMatchGame, url"
        L7_1 = L4_1
        L5_1(L6_1, L7_1)
        L5_1 = import
        L6_1 = "IrisWorldGamePlayUtils"
        L5_1 = L5_1(L6_1)
        L5_1 = L5_1.JoinTheNewHost
        L6_1 = GetWorld
        L6_1 = L6_1()
        L7_1 = L4_1
        L5_1(L6_1, L7_1)
      else
        L4_1 = EDnsResloveSeed
        L4_1 = L4_1.BHDEnterGame
        if A3_1 == L4_1 then
          L4_1 = A0_1._dsInfoTimeHandler
          if L4_1 then
            L4_1 = _UPVALUE1_
            L5_1 = "[OnDnsReslovedGuide] BHDEnterGame cancel delay timer:"
            L6_1 = A1_1
            L7_1 = A2_1
            L4_1(L5_1, L6_1, L7_1)
            L4_1 = Timer
            L4_1 = L4_1.CancelDelay
            L5_1 = A0_1._dsInfoTimeHandler
            L4_1(L5_1)
            A0_1._dsInfoTimeHandler = nil
          end
          L5_1 = A0_1
          L4_1 = A0_1.GotoInGame
          L4_1(L5_1)
          L4_1 = {}
          L5_1 = Server
          L5_1 = L5_1.AccountServer
          L6_1 = L5_1
          L5_1 = L5_1.GetPlayerIdStr
          L5_1 = L5_1(L6_1)
          L4_1.PlayerID = L5_1
          L4_1.DSIp = A1_1
          L4_1.DSPort = A2_1
          L5_1 = A0_1.dsPlayerToken
          L4_1.TokenId = L5_1
          L5_1 = DFHD_LUA
          if L5_1 == 1 then
            L5_1 = Facade
            L5_1 = L5_1.GameFlowManager
            L6_1 = L5_1
            L5_1 = L5_1.GetBHDGameController
            L5_1 = L5_1(L6_1)
            L7_1 = L5_1
            L6_1 = L5_1.GetIsPreloadBHD
            L6_1 = L6_1(L7_1)
            if not L6_1 then
              L6_1 = A0_1.Events
              L6_1 = L6_1.evtLaunchUE5
              L7_1 = L6_1
              L6_1 = L6_1.Invoke
              L6_1(L7_1)
            else
              L6_1 = _UPVALUE1_
              L7_1 = "[OnDnsReslovedGuide] DFHD_LUA == 1"
              L8_1 = DFHD_LUA
              L8_1 = L8_1 == 1
              L6_1(L7_1, L8_1)
            end
          end
          L5_1 = A0_1.Events
          L5_1 = L5_1.evtJoinBHDGame
          L6_1 = L5_1
          L5_1 = L5_1.Invoke
          L7_1 = L4_1
          L5_1(L6_1, L7_1)
        end
      end
    end
  end
end

-- Original source =?, lines 605-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_AddListenIrisReady]
MatchServer.AddListenIrisReady = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "[AddListenIrisReady]..."
  L1_1(L2_1)

  function L1_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L0_2 = _UPVALUE0_.UKismetSystemLibrary
    L0_2 = L0_2.ExecuteConsoleCommand
    L1_2 = _UPVALUE0_.GetGameInstance
    L1_2 = L1_2()
    L2_2 = "gc.ForceCollectGarbage"
    L3_2 = nil
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = _UPVALUE1_
    L1_2 = "MatchServer:OnPlayerEnterIrisReady::无缝入局表演完成,准备连接DS"
    L0_2(L1_2)
    L0_2 = _UPVALUE0_.Facade
    L0_2 = L0_2.ProtoManager
    L1_2 = L0_2
    L0_2 = L0_2.GetDNSResolvedAsync
    L0_2 = L0_2(L1_2)
    if L0_2 == true then
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2._ParseDsInfoAsync
      L2_2 = A0_1.dsIpList
      L3_2 = A0_1.dsIp
      L4_2 = A0_1.dsPort
      L5_2 = _UPVALUE0_.EDnsResloveSeed
      L5_2 = L5_2.StartMatch
      L6_2 = A0_1.dsEchoIpList
      L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    else
      L0_2 = A0_1
      L1_2 = L0_2
      L0_2 = L0_2.StartMatch
      L2_2 = A0_1.dsIp
      L3_2 = A0_1.dsPort
      L4_2 = A0_1.dsMapId
      L5_2 = A0_1.dsPlayerToken
      L6_2 = A0_1.dsDomain
      L7_2 = A0_1.dsIpList
      L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    end
  end

  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1 = L2_1()
  L3_1 = _UPVALUE3_.Get
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnPlayerEnterIrisReady
  L4_1 = L3_1
  L3_1 = L3_1.Clear
  L3_1(L4_1)
  L3_1 = _UPVALUE3_.Get
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.OnPlayerEnterIrisReady
  L4_1 = L3_1
  L3_1 = L3_1.Add
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 623-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_InitEvents]
MatchServer.InitEvents = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "MatchServer:_InitEvents"
  L1_1(L2_1)
  L1_1 = {}
  L2_1 = _UPVALUE1_.LuaGameFlowEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "flowEvtPreparationStartMatchSuccess"
  L5_1 = "Preparation"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1.flowEvtPreparationStartMatchSuccess = L2_1
  L2_1 = _UPVALUE1_.LuaGameFlowEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "flowEvtRoomStartMatchSuccess"
  L5_1 = "Room"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L1_1.flowEvtRoomStartMatchSuccess = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "flowEvtRoomStartMatchFail"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.flowEvtRoomStartMatchFail = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtMatchReady"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchReady = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtStartMatching"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStartMatching = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtPrepareJoinMatch"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPrepareJoinMatch = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtLobbyJoinMatch"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtLobbyJoinMatch = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtUnreadyForMatch"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUnreadyForMatch = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtEndMatching"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtEndMatching = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtGotoInGame"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtGotoInGame = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtPlayerDsRoomIdChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtPlayerDsRoomIdChanged = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtSeamlessStartMatchSucceed"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSeamlessStartMatchSucceed = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtSeamlessStartMatchCanceled"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtSeamlessStartMatchCanceled = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtTdmPlayerArmedForceChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtTdmPlayerArmedForceChanged = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtMatchReport"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchReport = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtMatchRoomMatchEnd"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchRoomMatchEnd = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtMatchInfoUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchInfoUpdate = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtMatchIdUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchIdUpdate = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtMatchCampUpdate"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchCampUpdate = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtStopPreShowLoadingView"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtStopPreShowLoadingView = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtMatchReconnect"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchReconnect = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtMatchCannotReconnect"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchCannotReconnect = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtShowSquadPickWidget"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtShowSquadPickWidget = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtShowMatchReadyWidget"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtShowMatchReadyWidget = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "evtShowSOLEventVideoWidget"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtShowSOLEventVideoWidget = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtBeginSeamless"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtBeginSeamless = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtRealBoarding"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtRealBoarding = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtGameplayConfigLoaded"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtGameplayConfigLoaded = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtMatchCheckTriggerReconnect"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchCheckTriggerReconnect = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtMatchStateChanged"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtMatchStateChanged = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtReEnterSafeHouse"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtReEnterSafeHouse = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtReEnterSOLChallenge"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtReEnterSOLChallenge = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtReEnterBattleField"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtReEnterBattleField = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtJoinMatchFailed"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtJoinMatchFailed = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtLaunchUE5"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtLaunchUE5 = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtJoinBHDGame"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtJoinBHDGame = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtUpdateUdpEchoAddress"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateUdpEchoAddress = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtUpdateAccelAddress"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateAccelAddress = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtUpdateIsReconnect"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateIsReconnect = L2_1
  L2_1 = _UPVALUE1_.LuaEvent
  L3_1 = L2_1
  L2_1 = L2_1.NewIns
  L4_1 = "MatchServer.evtUpdateMPLayoutId"
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.evtUpdateMPLayoutId = L2_1
  A0_1.Events = L1_1
end

-- Original source =?, lines 688-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:OnInitServer]
MatchServer.OnInitServer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "MatchServer:OnInitServer"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSNotifyNtf"
  L4_1 = A0_1._OnCSNotifyNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSRoomMatchInvalidEndNtf"
  L4_1 = A0_1._OnCSRoomMatchInvalidEndNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSLobbyLaunchLocalDsNtf"
  L4_1 = A0_1._OnCSLobbyLaunchLocalDsNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSPlayerJoinMatchNtf"
  L4_1 = A0_1._OnPlayerJoinMatchNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSPrepareJoinMatchNtf"
  L4_1 = A0_1._OnCSPrepareJoinMatchNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSMatchRoomTdmChangeArmedForceNtf"
  L4_1 = A0_1._OnMatchRoomTDMChangeArmedForce
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSMatchRoomMatchEndNtf"
  L4_1 = A0_1._OnMatchRoomMatchEndNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSMatchRoomCallNumeralNtf"
  L4_1 = A0_1._OnMatchRoomCallNumeralNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "CSMatchRoomSyncMemberOptionNtf"
  L4_1 = A0_1._OnMatchRoomSyncMemberOptionNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.AddNtfListener
  L3_1 = "RobotJoinMatchNtf"
  L4_1 = A0_1._RobotJoinMatchNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnLuaNetworkFailure
  L4_1 = A0_1._OnLuaNetworkFailure
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnDnsAsyncResloved
  L4_1 = A0_1._OnDnsAsyncResloved
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtReconnectResetChange
  L4_1 = A0_1._OnReconnectResetChange
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.IsPS5Family
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE2_.Get
    L2_1 = _UPVALUE1_.GetWorld
    L2_1, L3_1, L4_1, L5_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
    if L1_1 then
      L2_1 = L1_1.GetMatchIDDelegate
      L3_1 = L2_1
      L2_1 = L2_1.Add
      L4_1 = A0_1._OnGetMatchIdForActivity
      L5_1 = A0_1
      L2_1(L3_1, L4_1, L5_1)
      L2_1 = L1_1.SetMatchIDDelegate
      L3_1 = L2_1
      L2_1 = L2_1.Add
      L4_1 = A0_1._OnSetMatchIdForActivity
      L5_1 = A0_1
      L2_1(L3_1, L4_1, L5_1)
      L2_1 = L1_1.LeaveMatchDelegate
      L3_1 = L2_1
      L2_1 = L2_1.Add
      L4_1 = A0_1.OnLeaveMatchForActivity
      L5_1 = A0_1
      L2_1(L3_1, L4_1, L5_1)
    end
  end
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtReconnectUpdateIpInfo
  L4_1 = A0_1._UpdateIpListInGame
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnClientConnectDSSuccessNtf
  L4_1 = A0_1._OnClientConnectDSSuccessNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L2_1 = A0_1
  L1_1 = A0_1.AddLuaEvent
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ProtoManager
  L3_1 = L3_1.Events
  L3_1 = L3_1.evtOnClientConnectDSFailedNtf
  L4_1 = A0_1._OnClientConnectDSFailedNtf
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 738-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:OnDestroyServer]
MatchServer.OnDestroyServer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "MatchServer:OnDestroyServer"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ProtoManager
  L2_1 = L1_1
  L1_1 = L1_1.RemoveAllNtfListenerByCaller
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.IsPS5Family
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE2_.Get
    L2_1 = _UPVALUE1_.GetWorld
    L2_1, L3_1, L4_1, L5_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
    if L1_1 then
      L2_1 = L1_1.GetMatchIDDelegate
      L3_1 = L2_1
      L2_1 = L2_1.Remove
      L4_1 = A0_1._OnGetMatchIdForActivity
      L5_1 = A0_1
      L2_1(L3_1, L4_1, L5_1)
      L2_1 = L1_1.SetMatchIDDelegate
      L3_1 = L2_1
      L2_1 = L2_1.Remove
      L4_1 = A0_1._OnSetMatchIdForActivity
      L5_1 = A0_1
      L2_1(L3_1, L4_1, L5_1)
      L2_1 = L1_1.LeaveMatchDelegate
      L3_1 = L2_1
      L2_1 = L2_1.Remove
      L4_1 = A0_1.OnLeaveMatchForActivity
      L5_1 = A0_1
      L2_1(L3_1, L4_1, L5_1)
    end
  end
  L1_1 = _UPVALUE1_.Timer
  L1_1 = L1_1.CancelDelay
  L2_1 = A0_1._rollbackTransitionDelayHandle
  L1_1(L2_1)
end

-- Original source =?, lines 755-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnMatchStateChange]
MatchServer.OnMatchStateChange = function(A0_1)
  local L1_1
end

-- Original source =?, lines 758-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:TrySwitchLoadingState]
MatchServer.TrySwitchLoadingState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "MatchServer:TrySwitchLoadingState"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.GetWorld
  L1_1 = L1_1()
  L2_1 = false
  if L1_1 then
    L4_1 = L1_1
    L3_1 = L1_1.K2_GetWorldSettings
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L2_1 = L3_1.EnableSeamlessTravel
    end
  end
  L4_1 = A0_1
  L3_1 = A0_1.GetMatchModeInfo
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = L3_1.map_id
    if L4_1 then
      L4_1 = _ENV
      L5_1 = "MatchServer:TrySwitchLoadingState TargetMapId: "
      L6_1 = L3_1.map_id
      L4_1(L5_1, L6_1)
      L4_1 = _UPVALUE1_.Facade
      L4_1 = L4_1.TableManager
      L5_1 = L4_1
      L4_1 = L4_1.GetRowByKey
      L6_1 = "MapConfig"
      L7_1 = _UPVALUE1_.tostring
      L8_1 = L3_1.map_id
      L7_1, L8_1 = L7_1(L8_1)
      L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
      if not L4_1 then
        L2_1 = false
        L5_1 = _UPVALUE2_
        L6_1 = "MatchServer:TrySwitchLoadingState mapconfig is nil"
        L5_1(L6_1)
      else
        L5_1 = L4_1.LevelName
        L6_1 = L4_1.SubWorldName
        if L5_1 ~= L6_1 then
          L2_1 = false
          L5_1 = _ENV
          L6_1 = "MatchServer:TrySwitchLoadingState not a SeamlessTravel Level:"
          L7_1 = L4_1.LevelName
          L5_1(L6_1, L7_1)
        else
          L6_1 = A0_1
          L5_1 = A0_1.CheckIsEnableSeamless
          L5_1 = L5_1(L6_1)
          if not L5_1 then
            L5_1 = _ENV
            L6_1 = "MatchServer:TrySwitchLoadingState, seamlessEntry disabled!"
            L5_1(L6_1)
            L2_1 = false
          end
        end
      end
  end
  else
    L4_1 = _UPVALUE2_
    L5_1 = "MatchServer:TrySwitchLoadingState, matchModeInfo not valid!!!"
    L4_1(L5_1)
    L2_1 = false
  end
  L4_1 = _UPVALUE1_.DFHD_LUA
  if L4_1 == 1 then
    L4_1 = A0_1._matchingState
    L5_1 = _UPVALUE3_.WaitForGotoGame
    if L4_1 == L5_1 then
      L4_1 = _UPVALUE1_.Facade
      L4_1 = L4_1.UIManager
      L5_1 = L4_1
      L4_1 = L4_1.GetInputMonitor
      L4_1 = L4_1(L5_1)
      L6_1 = L4_1
      L5_1 = L4_1.SetActionsPriorityGate
      L7_1 = _UPVALUE1_.EDisplayInputActionPriority
      L7_1 = L7_1.UI_Loading
      L8_1 = true
      L5_1(L6_1, L7_1, L8_1)
    else
      L4_1 = _UPVALUE1_.Facade
      L4_1 = L4_1.UIManager
      L5_1 = L4_1
      L4_1 = L4_1.GetInputMonitor
      L4_1 = L4_1(L5_1)
      L6_1 = L4_1
      L5_1 = L4_1.SetActionsPriorityGate
      L7_1 = _UPVALUE1_.EDisplayInputActionPriority
      L7_1 = L7_1.UI_Loading
      L8_1 = false
      L5_1(L6_1, L7_1, L8_1)
    end
  end
  L4_1 = _UPVALUE2_
  L5_1 = "MatchServer:TrySwitchLoadingState,enableSeamlessTravel="
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
  if not L2_1 then
    L5_1 = A0_1
    L4_1 = A0_1.GetIsWaitForGotoGame
    L4_1 = L4_1(L5_1)
    if L4_1 then
    end
  end
end

-- Original source =?, lines 812-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnCSNotifyNtf]
MatchServer.OnCSNotifyNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtMatchReady
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  L2_1 = A1_1.notify_msg
  L3_1 = A1_1.duration
  if L3_1 then
    L3_1 = A1_1.duration
    if L3_1 ~= 0 then
      goto lbl_19
    end
  end
  L3_1 = LuaGlobalEvents
  L3_1 = L3_1.evtServerShowTip
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L5_1 = L2_1
  L6_1 = 5
  L3_1(L4_1, L5_1, L6_1)
  do return end
  ::lbl_19::
  L3_1 = A1_1.duration
  L4_1 = LuaGlobalEvents
  L4_1 = L4_1.evtServerShowTip
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = L2_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 823-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:DoRoomBeginMatch]
MatchServer.DoRoomBeginMatch = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "MatchServer:房间开赛请求"
  L1_1(L2_1)

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = A0_1.Events
    L1_2 = L1_2.evtMatchReport
    L2_2 = L1_2
    L1_2 = L1_2.Invoke
    L3_2 = "PointReport"
    L4_2 = {}
    L4_2.Match = "RoomBeginMatchRes"
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.result
    if L1_2 then
      L1_2 = A0_2.result
      if L1_2 == 0 then
        goto lbl_58
      end
    end
    L1_2 = _UPVALUE1_.require
    L2_2 = "DFM.Business.Module.RoomModule.Logic.RoomLogic"
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.result
    L3_2 = _UPVALUE1_.Err
    L3_2 = L3_2.RoomMapNotDownload
    if L2_2 == L3_2 then
      if L1_2 then
        L2_2 = L1_2.ShowMapNotDownloadTips
        L2_2()
      end
    else
      L2_2 = A0_2.result
      L3_2 = _UPVALUE1_.Err
      L3_2 = L3_2.RoomHasPlayerMapNotDownload
      if L2_2 == L3_2 then
        if L1_2 then
          L2_2 = L1_2.ShowRoomHasPlayerMapNotDownloadTips
          L2_2()
        end
      else
        L2_2 = _UPVALUE1_.Facade
        L2_2 = L2_2.ProtoManager
        L3_2 = L2_2
        L2_2 = L2_2.ManuelHandleErrCode
        L4_2 = A0_2
        L2_2(L3_2, L4_2)
      end
    end
    L2_2 = _ENV
    L3_2 = "MatchServer: 开赛异常"
    L4_2 = A0_2.result
    if not L4_2 then
      L4_2 = -1
    end
    L2_2(L3_2, L4_2)
    L2_2 = A0_1.Events
    L2_2 = L2_2.flowEvtRoomStartMatchFail
    L3_2 = L2_2
    L2_2 = L2_2.Invoke
    L4_2 = A0_2.result
    L2_2(L3_2, L4_2)
    L2_2 = A0_1
    L3_2 = L2_2
    L2_2 = L2_2.EndMatching
    L2_2(L3_2)
    goto lbl_68
    ::lbl_58::
    L1_2 = _UPVALUE1_.LuaGlobalEvents
    L1_2 = L1_2.evtServerShowTip
    L2_2 = L1_2
    L1_2 = L1_2.Invoke
    L3_2 = _UPVALUE1_.ServerTipCode
    L3_2 = L3_2.RoomBeginWaitTips
    L4_2 = 5
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = _UPVALUE3_
    L2_2 = "MatchServer:准备开始游戏 Waiting Join Match!"
    L1_2(L2_2)
    ::lbl_68::
  end

  L3_1 = A0_1
  L2_1 = A0_1.StartRoomMatching
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSRoomBeginMatchTReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.RoomServer
  L4_1 = L3_1
  L3_1 = L3_1.GetRoomId
  L3_1 = L3_1(L4_1)
  L2_1.RoomID = L3_1
  L3_1 = {}
  L3_1.maxWaitTime = 10
  L3_1.bShowLoading = true
  L3_1.bEnableHighFrequency = true
  L5_1 = L2_1
  L4_1 = L2_1.Request
  L6_1 = L1_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 856-858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:IsReceivedPlayerJoinMatch]
MatchServer.IsReceivedPlayerJoinMatch = function(A0_1)
  local L1_1
  L1_1 = A0_1._isReceivePlayerJoinMatch
  return L1_1
end

-- Original source =?, lines 861-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnCSPrepareJoinMatchNtf]
MatchServer.OnCSPrepareJoinMatchNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
  L2_1 = import
  L3_1 = "DFMGameGPM"
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.UpdateGameScene
    L4_1 = 48
    L5_1 = "1"
    L3_1(L4_1, L5_1)
  end
  L3_1 = Facade
  L3_1 = L3_1.TableManager
  L4_1 = L3_1
  L3_1 = L3_1.GetTable
  L5_1 = "MatchModeDataConfig"
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = A1_1.match_mode_id
  if not L4_1 then
    L4_1 = 31100003
  end
  L5_1 = L3_1[L4_1]
  L5_1 = L5_1.MapID
  if not L5_1 then
    L5_1 = 0
  end
  L6_1 = Module
  L6_1 = L6_1.LitePackage
  L7_1 = L6_1
  L6_1 = L6_1.MountMapPakByMapId
  L8_1 = L5_1
  L6_1(L7_1, L8_1)
  L6_1 = _UPVALUE1_
  L7_1 = "MatchServer:_OnCSPrepareJoinMatchNtf client_group"
  L8_1 = A1_1.client_group
  L6_1(L7_1, L8_1)
  L6_1 = A1_1.client_group
  if L6_1 then
    L7_1 = A0_1
    L6_1 = A0_1.SetClientGroup
    L8_1 = A1_1.client_group
    L6_1(L7_1, L8_1)
  else
    L7_1 = A0_1
    L6_1 = A0_1.SetClientGroup
    L8_1 = 0
    L6_1(L7_1, L8_1)
  end
  L7_1 = A0_1
  L6_1 = A0_1.SetDsTeamGVoiceInfo
  L8_1 = A1_1.player_gvoice_info
  L6_1(L7_1, L8_1)
  L7_1 = A0_1
  L6_1 = A0_1.SetEvacuationPointConfigId
  L8_1 = A1_1.evacuation_point_config_id
  L6_1(L7_1, L8_1)
  L6_1 = _UPVALUE2_
  L7_1 = "MatchServer:_OnCSPrepareJoinMatchNtf, SetEvacuationPointConfigId"
  L8_1 = A1_1.evacuation_point_config_id
  L6_1(L7_1, L8_1)
  L6_1 = Facade
  L6_1 = L6_1.UIManager
  L7_1 = L6_1
  L6_1 = L6_1.DisableInput
  L8_1 = EInputChangeReason
  L8_1 = L8_1.BusinessPending
  L6_1(L7_1, L8_1)
  L7_1 = A0_1
  L6_1 = A0_1._ProcessSeamlessEntry
  L8_1 = A1_1
  L6_1(L7_1, L8_1)
  L7_1 = A0_1
  L6_1 = A0_1.SetIsReconnect
  L8_1 = false
  L6_1(L7_1, L8_1)
  L6_1 = DFMGlobalEvents
  L6_1 = L6_1.evtReportEvent
  L7_1 = L6_1
  L6_1 = L6_1.Invoke
  L8_1 = EReportCategoryName
  L8_1 = L8_1.Match
  L9_1 = EMatchFlow
  L9_1 = L9_1.MatchIng
  L10_1 = EReportStatusCode
  L10_1 = L10_1.Success
  L11_1 = 0
  L12_1 = ""
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L6_1 = L3_1[L4_1]
  if not L6_1 then
    L6_1 = {}
  end
  L7_1 = L6_1.GameMode
  if not L7_1 then
    L7_1 = 0
  end
  L8_1 = Facade
  L8_1 = L8_1.TableManager
  L9_1 = L8_1
  L8_1 = L8_1.GetDataTableManager
  L8_1 = L8_1(L9_1)
  L9_1 = L8_1
  L8_1 = L8_1.SetMatchModeId
  L10_1 = L4_1
  L8_1(L9_1, L10_1)
  if L7_1 == 1 then
    L8_1 = _UPVALUE3_.SetClientGameScene
    L9_1 = _UPVALUE4_.GameScene_SOL
    L10_1 = GetWorld
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L10_1()
    L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  elseif L7_1 == 2 then
    L8_1 = _UPVALUE3_.SetClientGameScene
    L9_1 = _UPVALUE4_.GameScene_BattleField
    L10_1 = GetWorld
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L10_1()
    L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  elseif L7_1 == 5 then
    L8_1 = DFHD_LUA
    if L8_1 == 1 then
      L8_1 = _UPVALUE3_.SetClientGameScene
      L9_1 = _UPVALUE4_.GameScene_None
      L10_1 = GetWorld
      L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L10_1()
      L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
      L8_1 = _UPVALUE2_
      L9_1 = "【BHDHelper】 PrepareJoinMatch"
      L8_1(L9_1)
      L8_1 = Facade
      L8_1 = L8_1.GameFlowManager
      L9_1 = L8_1
      L8_1 = L8_1.GetBHDGameController
      L8_1 = L8_1(L9_1)
      L10_1 = L8_1
      L9_1 = L8_1.GetIsPreloadBHD
      L9_1 = L9_1(L10_1)
      if L9_1 then
        L9_1 = A0_1.Events
        L9_1 = L9_1.evtLaunchUE5
        L10_1 = L9_1
        L9_1 = L9_1.Invoke
        L9_1(L10_1)
      else
        L9_1 = _UPVALUE2_
        L10_1 = "【BHDHelper】 PrepareJoinMatch, but not preload BHD"
        L9_1(L10_1)
      end
    else
      L8_1 = _UPVALUE1_
      L9_1 = "【BHDHelper】 PrepareJoinMatch, but DFHD_LUA == 0"
      L8_1(L9_1)
    end
  else
    L8_1 = _UPVALUE3_.SetClientGameScene
    L9_1 = _UPVALUE4_.GameScene_None
    L10_1 = GetWorld
    L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L10_1()
    L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  end
  L8_1 = _UPVALUE5_.GetGameLoadingManager
  L9_1 = GetGameInstance
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L9_1()
  L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  if L8_1 then
    L9_1 = L8_1.Prepare2Game
    if L9_1 then
      L10_1 = L8_1
      L9_1 = L8_1.Prepare2Game
      L9_1(L10_1)
    end
  end
  L9_1 = _UPVALUE6_
  if L9_1 then
    L9_1 = _UPVALUE6_
    L10_1 = L9_1
    L9_1 = L9_1.UpdateCurMapId
    L11_1 = tostring
    L12_1 = L5_1
    L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L11_1(L12_1)
    L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
  end
  L9_1 = IsPS5Family
  L9_1 = L9_1()
  if L9_1 then
    L9_1 = table
    L9_1 = L9_1.contains
    L10_1 = {}
    L11_1 = 1
    L12_1 = 2
    L10_1[1] = L11_1
    L10_1[2] = L12_1
    L11_1 = L7_1
    L9_1 = L9_1(L10_1, L11_1)
    if L9_1 then
      L9_1 = false
      L10_1 = import
      L11_1 = "DFMIrisEnterSubsystem"
      L10_1 = L10_1(L11_1)
      L11_1 = L10_1.Get
      L12_1 = GetWorld
      L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L12_1()
      L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
      if L11_1 then
        L9_1 = L11_1.IsTutorial
      end
      if not L9_1 then
        L12_1 = import
        L13_1 = "DFMOnlineIdentityManager"
        L12_1 = L12_1(L13_1)
        L13_1 = L12_1.Get
        L14_1 = GetGameInstance
        L14_1, L15_1, L16_1, L17_1 = L14_1()
        L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1)
        L15_1 = L13_1
        L14_1 = L13_1.SetUsingPlatformPremiumFeatures
        L16_1 = EPlatformPremiumFeaturesType
        L16_1 = L16_1.RealtimeMultiplay
        L17_1 = true
        L14_1(L15_1, L16_1, L17_1)
      end
    end
  end
  L9_1 = DFMGlobalEvents
  L9_1 = L9_1.evtReportEvent
  L10_1 = L9_1
  L9_1 = L9_1.Invoke
  L11_1 = EReportCategoryName
  L11_1 = L11_1.Match
  L12_1 = EMatchFlow
  L12_1 = L12_1.PrepareJoinMatch
  L13_1 = EReportStatusCode
  L13_1 = L13_1.Success
  L14_1 = 0
  L15_1 = ""
  L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
end

-- Original source =?, lines 947-955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnCSRoomMatchInvalidEndNtf]
MatchServer.OnCSRoomMatchInvalidEndNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = A1_1.ds_result
  if L2_1 == 0 then
    L3_1 = _ENV
    L4_1 = "MatchServer:收到ds异常协议的包, 显示正常"
    L3_1(L4_1)
  else
    L3_1 = _UPVALUE1_
    L4_1 = "MatchServer:ds异常, result ="
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE2_.LuaGlobalEvents
    L3_1 = L3_1.evtServerShowTip
    L4_1 = L3_1
    L3_1 = L3_1.Invoke
    L5_1 = "ds异常,错误码为"
    L6_1 = L2_1
    L5_1 = L5_1 .. L6_1
    L6_1 = 5
    L3_1(L4_1, L5_1, L6_1)
  end
end

-- Original source =?, lines 958-1038.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnCSLobbyLaunchLocalDsNtf]
MatchServer.OnCSLobbyLaunchLocalDsNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1
  L2_1 = _ENV
  L3_1 = "MatchServer:_OnCSLobbyLaunchLocalDsNtf"
  L2_1(L3_1)
  L2_1 = A1_1.dsa_ip
  L3_1 = A1_1.map_id
  L4_1 = A1_1.dsa_textual_ip
  L5_1 = A1_1.dsa_port
  L6_1 = A1_1.map_name
  L7_1 = A1_1.room_id
  L8_1 = _UPVALUE1_
  L9_1 = L8_1 + 1
  L10_1 = A1_1.sub_world_name
  L11_1 = _UPVALUE2_.ConvertRelativePathToFull
  L12_1 = _UPVALUE2_.GetProjectFilePath
  L12_1 = L12_1()
  L13_1 = ""
  L11_1 = L11_1(L12_1, L13_1)
  L12_1 = A1_1.is_multi_room
  L13_1 = A1_1.match_game_mode
  L14_1 = A1_1.match_mode_id
  L15_1 = A1_1.game_rule
  L16_1 = A1_1.match_sub_mode
  L17_1 = nil
  if L12_1 then
    L18_1 = _UPVALUE3_.string
    L18_1 = L18_1.format
    L19_1 = "%s %s -game -server -log ROOM_ID=%d DSA_PORT=%d IN_PORT=%d DSA_IP=%s -multi_room_port=%d -GameMode=%s -MatchModeID=%s -GameRule=%s -MatchSubMode=%s"
    L20_1 = L11_1
    L21_1 = L6_1
    L22_1 = L7_1
    L23_1 = L5_1
    L24_1 = L9_1
    L25_1 = L4_1
    L26_1 = L8_1
    L27_1 = L13_1
    L28_1 = L14_1
    L29_1 = L15_1
    L30_1 = L16_1
    L18_1 = L18_1(L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
    L17_1 = L18_1
  elseif L10_1 and L10_1 ~= "" then
    L18_1 = _UPVALUE3_.string
    L18_1 = L18_1.format
    L19_1 = "%s %s -game -server -log ROOM_ID=%d PORT=%d DSA_PORT=%d IN_PORT=%d DSA_IP=%s -SUBWORLD=%s -GameMode=%s -MatchModeID=%s -GameRule=%s -MatchSubMode=%s"
    L20_1 = L11_1
    L21_1 = L6_1
    L22_1 = L7_1
    L23_1 = L8_1
    L24_1 = L5_1
    L25_1 = L9_1
    L26_1 = L4_1
    L27_1 = L10_1
    L28_1 = L13_1
    L29_1 = L14_1
    L30_1 = L15_1
    L31_1 = L16_1
    L18_1 = L18_1(L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1)
    L17_1 = L18_1
  else
    L18_1 = _UPVALUE3_.string
    L18_1 = L18_1.format
    L19_1 = "%s %s -game -server -log ROOM_ID=%d PORT=%d DSA_PORT=%d IN_PORT=%d DSA_IP=%s -GameMode=%s -MatchModeID=%s -GameRule=%s -MatchSubMode=%s"
    L20_1 = L11_1
    L21_1 = L6_1
    L22_1 = L7_1
    L23_1 = L8_1
    L24_1 = L5_1
    L25_1 = L9_1
    L26_1 = L4_1
    L27_1 = L13_1
    L28_1 = L14_1
    L29_1 = L15_1
    L30_1 = L16_1
    L18_1 = L18_1(L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
    L17_1 = L18_1
  end
  L18_1 = _UPVALUE4_.StartLocalDS
  L19_1 = L17_1
  L18_1 = L18_1(L19_1)
  L19_1 = _UPVALUE5_
  L20_1 = "ClientSeamless"
  L21_1 = "subworld"
  L22_1 = L10_1
  L19_1(L20_1, L21_1, L22_1)
  L19_1 = _UPVALUE3_.editordump
  L20_1 = A1_1
  L19_1(L20_1)
  L19_1 = _ENV
  L20_1 = "MatchServer:_OnCSLobbyLaunchLocalDsNtf StartLocalDSEnd"
  L21_1 = "params"
  L22_1 = L17_1
  L23_1 = "stat"
  L24_1 = _UPVALUE3_.tostring
  L25_1 = L18_1
  L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1 = L24_1(L25_1)
  L19_1(L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1)
  A0_1.bUseLocalDs = true
  L19_1 = _UPVALUE6_
  L20_1 = "MatchServer:_OnCSLobbyLaunchLocalDsNtf StartLaunchLocalDS"
  L21_1 = "GetWorld"
  L22_1 = _UPVALUE3_.GetWorld
  L22_1 = L22_1()
  L23_1 = "dsRoomId"
  L24_1 = L7_1
  L25_1 = "mapId"
  L26_1 = L3_1
  L27_1 = "mapName"
  L28_1 = L6_1
  L29_1 = "origin_dsaIP"
  L30_1 = L2_1
  L31_1 = "dsaPort"
  L32_1 = L5_1
  L33_1 = "is_multi_room"
  L34_1 = L12_1
  L19_1(L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1)
  L19_1 = _UPVALUE7_.StartLaunchLocalDS
  L20_1 = _UPVALUE3_.GetWorld
  L20_1 = L20_1()
  L21_1 = 999
  L22_1 = "QStage_999_1"
  L23_1 = 9
  L24_1 = L7_1
  L25_1 = L3_1
  L26_1 = L6_1
  L27_1 = L2_1
  L28_1 = L5_1
  L19_1(L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1)
end

-- Original source =?, lines 1040-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnCSLobbyConnectLocalDsNtf]
MatchServer.OnCSLobbyConnectLocalDsNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = A1_1.ds_textual_ip
  L3_1 = A1_1.ds_port
  L4_1 = _ENV
  L5_1 = "MatchServer:_OnCSLobbyConnectLocalDsNtf: %s, %d"
  L6_1 = L2_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.ConfigManager
  L5_1 = L4_1
  L4_1 = L4_1.SetString
  L6_1 = "lastLocalDSIP"
  L7_1 = L2_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.ConfigManager
  L5_1 = L4_1
  L4_1 = L4_1.SetNumber
  L6_1 = "lastLocalDSPort"
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  A0_1.dsIp = L2_1
  A0_1.dsPort = L3_1
  L4_1 = _UPVALUE2_.ReadyToConnectRemoteDS
  L5_1 = _UPVALUE1_.GetWorld
  L5_1 = L5_1()
  L6_1 = 999
  L7_1 = "QStage_999_1"
  L8_1 = 6
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
  if not L4_1 then
    L5_1 = _ENV
    L6_1 = "MatchServer:_OnCSLobbyConnectLocalDsNtf::无法找到无缝入局逻辑直接Loading连接DS"
    L5_1(L6_1)
    L6_1 = A0_1
    L5_1 = A0_1.StartMatch
    L7_1 = A0_1.dsIp
    L8_1 = A0_1.dsPort
    L9_1 = A0_1.dsMapId
    L10_1 = A0_1.dsPlayerToken
    L11_1 = A0_1.dsDomain
    L12_1 = A0_1.dsIpList
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  end
end

-- Original source =?, lines 1059-1069.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:IsLocalDSDebug]
MatchServer.IsLocalDSDebug = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Server
  L1_1 = L1_1.SDKInfoServer
  L2_1 = L1_1
  L1_1 = L1_1.GetServerName
  L1_1 = L1_1(L2_1)
  if L1_1 ~= nil then
    L1_1 = Server
    L1_1 = L1_1.SDKInfoServer
    L2_1 = L1_1
    L1_1 = L1_1.GetServerName
    L1_1 = L1_1(L2_1)
    if L1_1 ~= "" then
      goto lbl_18
    end
  end
  L1_1 = _UPVALUE1_
  L2_1 = "MatchServer:IsLocalDSDebug 缺少SDKInfoServer中的servername"
  L1_1(L2_1)
  L1_1 = false
  do return L1_1 end
  ::lbl_18::
  L1_1 = string
  L1_1 = L1_1.find
  L2_1 = Server
  L2_1 = L2_1.SDKInfoServer
  L3_1 = L2_1
  L2_1 = L2_1.GetServerName
  L2_1 = L2_1(L3_1)
  L3_1 = ServerTipCode
  L3_1 = L3_1.MatchLocalDSDebug
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 == nil then
    L1_1 = false
    return L1_1
  else
    L1_1 = true
    return L1_1
  end
end

-- Original source =?, lines 1071-1102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:LeaveSafeHouseDS]
MatchServer.LeaveSafeHouseDS = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L3_1 = Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.CheckMainFlowSOL
  L5_1 = Facade
  L5_1 = L5_1.GameFlowManager
  L6_1 = L5_1
  L5_1 = L5_1.GetCurrentGameFlow
  L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L5_1(L6_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  if L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.GetSafeHouseDSRoomId
    L3_1 = L3_1(L4_1)
    if L3_1 ~= -1 then
      L4_1 = A0_1
      L3_1 = A0_1.GetSafeHouseDSTeamId
      L3_1 = L3_1(L4_1)
      if L3_1 == A2_1 then
        goto lbl_36
      end
    end
  end
  L3_1 = _UPVALUE1_
  L4_1 = "MatchServer:LeaveSafeHouseDS return, "
  L6_1 = A0_1
  L5_1 = A0_1.GetSafeHouseDSRoomId
  L5_1 = L5_1(L6_1)
  L6_1 = " "
  L8_1 = A0_1
  L7_1 = A0_1.GetSafeHouseDSTeamId
  L7_1 = L7_1(L8_1)
  L8_1 = " "
  L9_1 = tostring
  L10_1 = A1_1
  L9_1 = L9_1(L10_1)
  L10_1 = " "
  L11_1 = tostring
  L12_1 = A2_1
  L11_1, L12_1 = L11_1(L12_1)
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  do return end
  ::lbl_36::
  L3_1 = Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.GetCurrentSubStage
  L3_1 = L3_1(L4_1)
  L4_1 = ESubStage
  L4_1 = L4_1.SafeHouse3D
  if L3_1 ~= L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1.SetSafeHouseDSState_ToStandalone
    L4_1(L5_1)
    L4_1 = _UPVALUE1_
    L5_1 = "MatchServer:LeaveSafeHouseDS return, SubStage is "
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    return
  end
  L5_1 = A0_1
  L4_1 = A0_1.SetSafeHouseDSState_Nothing
  L4_1(L5_1)
  L5_1 = A0_1
  L4_1 = A0_1.ResetSafeHouseDSInfo
  L4_1(L5_1)
  L4_1 = _UPVALUE1_
  L5_1 = "MatchServer:LeaveSafeHouseDS"
  L4_1(L5_1)
  L4_1 = _UPVALUE2_.SetClientSeamlessTravelEnable
  L5_1 = GetWorld
  L5_1 = L5_1()
  L6_1 = true
  L4_1(L5_1, L6_1)
  L4_1 = UKismetSystemLibrary
  L4_1 = L4_1.ExecuteConsoleCommand
  L5_1 = GetGameInstance
  L5_1 = L5_1()
  L6_1 = "Game.AutoSwitchPlayerOnSeamlessTravel 1"
  L7_1 = nil
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = import
  L5_1 = "GameplayStatics"
  L4_1 = L4_1(L5_1)
  L5_1 = L4_1.OpenLevel
  L6_1 = GetWorld
  L6_1 = L6_1()
  L7_1 = "Iris_Entry"
  L8_1 = true
  L9_1 = ""
  L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1105-1155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:EnterSafeHouseDS]
MatchServer.EnterSafeHouseDS = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.CheckMainFlowSOL
  L4_1 = Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.GetCurrentGameFlow
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L4_1(L5_1)
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  if L2_1 then
    L2_1 = A1_1.ds_room_id
    L4_1 = A0_1
    L3_1 = A0_1.GetSafeHouseDSRoomId
    L3_1 = L3_1(L4_1)
    if L2_1 ~= L3_1 then
      goto lbl_24
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = "MatchServer:EnterSafeHouseDS return "
  L4_1 = A1_1.ds_room_id
  L5_1 = " "
  L7_1 = A0_1
  L6_1 = A0_1.GetSafeHouseDSRoomId
  L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L6_1(L7_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  do return end
  ::lbl_24::
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentSubStage
  L2_1 = L2_1(L3_1)
  L3_1 = ESubStage
  L3_1 = L3_1.SafeHouse3D
  if L2_1 ~= L3_1 then
    L4_1 = A0_1
    L3_1 = A0_1.SetSafeHouseDSState_ToDS
    L3_1(L4_1)
    L3_1 = _UPVALUE1_
    L4_1 = "MatchServer:EnterSafeHouseDS return, SubStage is "
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = Server
  L3_1 = L3_1.TeamServer
  L4_1 = L3_1
  L3_1 = L3_1.CheckPlayerJoinSafehouseNtfValid
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L3_1 = _UPVALUE2_
    L4_1 = "MatchServer:EnterSafeHouseDS,travelInfo not valid!!!"
    L3_1(L4_1)
    return
  end
  L4_1 = A0_1
  L3_1 = A0_1.SetSafeHouseDSState_Nothing
  L3_1(L4_1)
  L3_1 = A1_1.ds_textual_ip
  A0_1.dsIp = L3_1
  L3_1 = A1_1.ds_port
  A0_1.dsPort = L3_1
  L3_1 = A1_1.map_id
  A0_1.dsMapId = L3_1
  L3_1 = A1_1.ds_token
  A0_1.dsPlayerToken = L3_1
  L3_1 = A1_1.ds_domain
  A0_1.dsDomain = L3_1
  L3_1 = A1_1.ds_ip_list
  A0_1.dsIpList = L3_1
  L4_1 = A0_1
  L3_1 = A0_1.SetDsRoomId
  L5_1 = A1_1.ds_room_id
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.SetSafeHouseDSRoomId
  L5_1 = A1_1.ds_room_id
  L3_1(L4_1, L5_1)
  L4_1 = A0_1
  L3_1 = A0_1.SetSafeHouseDSTeamId
  L5_1 = A1_1.sys_team_id
  L3_1(L4_1, L5_1)
  L3_1 = Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetString
  L5_1 = "lastLocalDSIP"
  L6_1 = A0_1.dsIp
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.SetNumber
  L5_1 = "lastLocalDSPort"
  L6_1 = A0_1.dsPort
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = A0_1.Events
  L3_1 = L3_1.evtPlayerDsRoomIdChanged
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L3_1(L4_1)
  L3_1 = _UPVALUE3_.SetClientSeamlessTravelEnable
  L4_1 = GetWorld
  L4_1 = L4_1()
  L5_1 = true
  L3_1(L4_1, L5_1)
  L3_1 = UKismetSystemLibrary
  L3_1 = L3_1.ExecuteConsoleCommand
  L4_1 = GetGameInstance
  L4_1 = L4_1()
  L5_1 = "Game.AutoSwitchPlayerOnSeamlessTravel 1"
  L6_1 = nil
  L3_1(L4_1, L5_1, L6_1)
  L3_1 = Facade
  L3_1 = L3_1.ProtoManager
  L4_1 = L3_1
  L3_1 = L3_1.GetDNSResolvedAsync
  L3_1 = L3_1(L4_1)
  if L3_1 == true then
    L4_1 = A0_1
    L3_1 = A0_1._ParseDsInfoAsync
    L5_1 = A0_1.dsIpList
    L6_1 = A0_1.dsIp
    L7_1 = A0_1.dsPort
    L8_1 = EDnsResloveSeed
    L8_1 = L8_1.EnterSafeHouseDS
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
  else
    L4_1 = A0_1
    L3_1 = A0_1.GetLevelUrl
    L5_1 = A0_1.dsIp
    L6_1 = A0_1.dsPort
    L7_1 = A0_1.dsMapId
    L8_1 = A0_1.dsPlayerToken
    L9_1 = A0_1.dsDomain
    L10_1 = A0_1.dsIpList
    L11_1 = A0_1.IsOBPlayer
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L4_1 = _UPVALUE1_
    L5_1 = "MatchServer:EnterSafeHouseDS url: "
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
    L4_1 = import
    L5_1 = "GameplayStatics"
    L4_1 = L4_1(L5_1)
    L5_1 = L4_1.OpenLevel
    L6_1 = GetWorld
    L6_1 = L6_1()
    L7_1 = L3_1
    L8_1 = true
    L9_1 = ""
    L5_1(L6_1, L7_1, L8_1, L9_1)
  end
end

-- Original source =?, lines 1157-1160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetGMPickHeroExtraTime]
MatchServer.SetGMPickHeroExtraTime = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetGMPickHeroExtraTime"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  A0_1._gmPickHeroExtraTime = A1_1
end

-- Original source =?, lines 1163-1328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnPlayerJoinMatchNtf]
MatchServer.OnPlayerJoinMatchNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = A0_1._gmPickHeroExtraTime
  if L2_1 then
    L2_1 = A0_1._gmPickHeroExtraTime
    if 0 < L2_1 then
      L2_1 = _ENV
      L3_1 = "MatchServer:_OnPlayerJoinMatchNtf, 手动添加选人时间默认为调试模式，不入局"
      L2_1(L3_1)
      return
    end
  end
  if A1_1 then
    A0_1.matchNtf = A1_1
  end
  L2_1 = A1_1.player
  if L2_1 then
    L2_1 = A1_1.player
    L2_1 = L2_1.is_observer
    A0_1.IsOBPlayer = L2_1
    L2_1 = _UPVALUE1_
    L3_1 = "MatchServer:_OnPlayerJoinMatchNtf isOB:"
    L4_1 = A0_1.IsOBPlayer
    L2_1(L3_1, L4_1)
  end
  L2_1 = A0_1._matchCheckTimer
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "MatchServer:playerJoinMatch _matchCheckTimerStop"
    L2_1(L3_1)
    L2_1 = A0_1._matchCheckTimer
    L3_1 = L2_1
    L2_1 = L2_1.Stop
    L2_1(L3_1)
  end
  L2_1 = A0_1._CheckCallNumeralHandel
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "MatchServer:playerJoinMatch CheckCallNumeralHandel_CancelDelay"
    L2_1(L3_1)
    L2_1 = _UPVALUE2_.Timer
    L2_1 = L2_1.CancelDelay
    L3_1 = A0_1._CheckCallNumeralHandel
    L2_1(L3_1)
    A0_1._CheckCallNumeralHandel = nil
  end
  L2_1 = _UPVALUE2_.Timer
  L2_1 = L2_1.CancelDelay
  L3_1 = A0_1._callNumeralDelayHandle
  L2_1(L3_1)
  L2_1 = A1_1.layout_id
  if L2_1 then
    L2_1 = A0_1.Events
    L2_1 = L2_1.evtUpdateMPLayoutId
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L4_1 = A1_1.layout_id
    L2_1(L3_1, L4_1)
  end
  L3_1 = A0_1
  L2_1 = A0_1.CheckToRollbackTransition
  L2_1(L3_1)
  A0_1._bIsSeamlessTravel = false
  L2_1 = _UPVALUE2_.logtable
  L3_1 = A1_1
  L2_1(L3_1)
  L2_1 = _UPVALUE1_
  L3_1 = "MatchServer:_OnPlayerJoinMatchNtf "
  L4_1 = "result"
  L5_1 = A1_1.result
  L6_1 = "gameFlow"
  L7_1 = _UPVALUE2_.Facade
  L7_1 = L7_1.GameFlowManager
  L8_1 = L7_1
  L7_1 = L7_1.GetCurrentGameFlow
  L7_1, L8_1, L9_1, L10_1, L11_1 = L7_1(L8_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L2_1 = A1_1.result
  if L2_1 ~= 0 then
    L2_1 = _UPVALUE2_.LuaGlobalEvents
    L2_1 = L2_1.evtServerShowTip
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L4_1 = _UPVALUE2_.ServerTipCode
    L4_1 = L4_1.JoinMatchFailed
    L5_1 = A1_1.result
    L4_1 = L4_1 .. L5_1
    L5_1 = 3
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = _UPVALUE2_.DFMGlobalEvents
    L2_1 = L2_1.evtReportEvent
    L3_1 = L2_1
    L2_1 = L2_1.Invoke
    L4_1 = _UPVALUE2_.EReportCategoryName
    L4_1 = L4_1.Match
    L5_1 = _UPVALUE2_.EMatchFlow
    L5_1 = L5_1.PlayerJoinMatch
    L6_1 = _UPVALUE2_.EReportStatusCode
    L6_1 = L6_1.Failed
    L7_1 = A1_1.result
    L8_1 = ""
    L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
    L3_1 = A0_1
    L2_1 = A0_1.OnJoinMatchFailed
    L4_1 = "CSPlayerJoinMatchNtf"
    L5_1 = A1_1.result
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtMatchReport
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = "PointReport"
  L5_1 = {}
  L5_1.Match = "PlayerJoinMatch"
  L2_1(L3_1, L4_1, L5_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetDsRoomId
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.GameFlowManager
  L4_1 = L3_1
  L3_1 = L3_1.GetCurrentGameFlow
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_.EGameFlowStageType
  L4_1 = L4_1.Game
  if L3_1 == L4_1 then
    L4_1 = A0_1
    L3_1 = A0_1._ReportStartMatchTglog
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    L4_1 = A0_1
    L3_1 = A0_1.GetDsRoomId
    L3_1 = L3_1(L4_1)
    L4_1 = A1_1.ds_room_id
    if L3_1 == L4_1 then
      L3_1 = _UPVALUE1_
      L4_1 = "MatchServer:_OnPlayerJoinMatchNtf 主机"
      L3_1(L4_1)
    else
      L3_1 = _ENV
      L4_1 = "MatchServer:_OnPlayerJoinMatchNtf() 房间号"
      L5_1 = A1_1.ds_room_id
      L6_1 = "中途加入别人的ds"
      L3_1(L4_1, L5_1, L6_1)
      L3_1 = A1_1.ds_textual_ip
      A0_1.dsIp = L3_1
      L3_1 = A1_1.ds_port
      A0_1.dsPort = L3_1
      L3_1 = A1_1.map_id
      A0_1.dsMapId = L3_1
      L3_1 = A1_1.player
      L3_1 = L3_1.ds_token
      A0_1.dsPlayerToken = L3_1
      L3_1 = A1_1.ds_domain
      A0_1.dsDomain = L3_1
      L3_1 = A1_1.ds_ip_list
      A0_1.dsIpList = L3_1
      L4_1 = A0_1
      L3_1 = A0_1.SetDsRoomId
      L5_1 = A1_1.ds_room_id
      L3_1(L4_1, L5_1)
      L4_1 = A0_1
      L3_1 = A0_1.SetDsTeamId
      L5_1 = A1_1.player
      L5_1 = L5_1.team_id
      L3_1(L4_1, L5_1)
      L3_1 = _UPVALUE2_.Facade
      L3_1 = L3_1.ConfigManager
      L4_1 = L3_1
      L3_1 = L3_1.SetString
      L5_1 = "lastLocalDSIP"
      L6_1 = A0_1.dsIp
      L3_1(L4_1, L5_1, L6_1)
      L3_1 = _UPVALUE2_.Facade
      L3_1 = L3_1.ConfigManager
      L4_1 = L3_1
      L3_1 = L3_1.SetNumber
      L5_1 = "lastLocalDSPort"
      L6_1 = A0_1.dsPort
      L3_1(L4_1, L5_1, L6_1)
      L3_1 = _UPVALUE3_
      L4_1 = "MatchServer:_OnPlayerJoinMatchNtf DsRoomId"
      L3_1(L4_1)
      L3_1 = A0_1.Events
      L3_1 = L3_1.evtPlayerDsRoomIdChanged
      L4_1 = L3_1
      L3_1 = L3_1.Invoke
      L3_1(L4_1)
      L3_1 = _UPVALUE2_.Facade
      L3_1 = L3_1.ProtoManager
      L4_1 = L3_1
      L3_1 = L3_1.GetDNSResolvedAsync
      L3_1 = L3_1(L4_1)
      if L3_1 == true then
        L4_1 = A0_1
        L3_1 = A0_1.ClearIpListInGame
        L3_1(L4_1)
        L4_1 = A0_1
        L3_1 = A0_1._ParseDsInfoAsync
        L5_1 = A0_1.dsIpList
        L6_1 = A0_1.dsIp
        L7_1 = A0_1.dsPort
        L8_1 = _UPVALUE2_.EDnsResloveSeed
        L8_1 = L8_1.PlayerJoinMatchGame
        L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
      else
        L4_1 = A0_1
        L3_1 = A0_1.GetLevelUrl
        L5_1 = A0_1.dsIp
        L6_1 = A0_1.dsPort
        L7_1 = A0_1.dsMapId
        L8_1 = A0_1.dsPlayerToken
        L9_1 = A0_1.dsDomain
        L10_1 = A0_1.dsIpList
        L11_1 = A0_1.IsOBPlayer
        L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
        L4_1 = _UPVALUE2_.import
        L5_1 = "IrisWorldGamePlayUtils"
        L4_1 = L4_1(L5_1)
        L4_1 = L4_1.JoinTheNewHost
        L5_1 = _UPVALUE2_.GetWorld
        L5_1 = L5_1()
        L6_1 = L3_1
        L4_1(L5_1, L6_1)
      end
    end
  else
    L3_1 = _ENV
    L4_1 = "MatchServer:_OnPlayerJoinMatchNtf() 房间号"
    L5_1 = A1_1.ds_room_id
    L6_1 = "判断是否房间开赛"
    L3_1(L4_1, L5_1, L6_1)
    L4_1 = A0_1
    L3_1 = A0_1._ReportStartMatchTglog
    L5_1 = A1_1
    L3_1(L4_1, L5_1)
    L3_1 = _UPVALUE2_.pb
    L3_1 = L3_1.CSPlayerJoinDsStatusReq
    L4_1 = L3_1
    L3_1 = L3_1.New
    L3_1 = L3_1(L4_1)
    L4_1 = A1_1.ds_room_id
    L3_1.ds_room_id = L4_1
    L4_1 = A1_1.match_mode_id
    L3_1.match_mode_id = L4_1
    L3_1.status = 1
    L3_1.fail_reason = 4
    L3_1.desc = ""
    L5_1 = L3_1
    L4_1 = L3_1.Request
    L4_1(L5_1)
    L4_1 = _UPVALUE1_
    L5_1 = "MatchServer:_OnPlayerJoinMatchNtf CSPlayerJoinDsStatusReq_Request"
    L6_1 = "dsRoomId"
    L7_1 = L3_1.ds_room_id
    L8_1 = "matchModeId"
    L9_1 = L3_1.match_mode_id
    L10_1 = "status"
    L11_1 = L3_1.status
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L4_1 = A0_1.Events
    L4_1 = L4_1.evtLobbyJoinMatch
    L5_1 = L4_1
    L4_1 = L4_1.Invoke
    L4_1(L5_1)
    L5_1 = A0_1
    L4_1 = A0_1.OnLobbyJoinMatch
    L4_1(L5_1)
    L4_1 = A1_1.ds_domain
    A0_1.dsDomain = L4_1
    L4_1 = A1_1.ds_textual_ip
    A0_1.dsIp = L4_1
    L4_1 = A1_1.ds_port
    A0_1.dsPort = L4_1
    L4_1 = A1_1.map_id
    A0_1.dsMapId = L4_1
    L4_1 = A1_1.player
    L4_1 = L4_1.ds_token
    A0_1.dsPlayerToken = L4_1
    L4_1 = A1_1.ds_ip_list
    A0_1.dsIpList = L4_1
    L4_1 = A1_1.xunyou_ip_list
    A0_1.dsEchoIpList = L4_1
    L5_1 = A0_1
    L4_1 = A0_1.SetDsRoomId
    L6_1 = A1_1.ds_room_id
    L4_1(L5_1, L6_1)
    L5_1 = A0_1
    L4_1 = A0_1.SetDsTeamId
    L6_1 = A1_1.player
    L6_1 = L6_1.team_id
    L4_1(L5_1, L6_1)
    L5_1 = A0_1
    L4_1 = A0_1.SetMatchId
    L6_1 = A1_1.match_mode_id
    L4_1(L5_1, L6_1)
    L5_1 = A0_1
    L4_1 = A0_1.SetBossType
    L6_1 = A1_1.team_reborn_boss_type
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE2_.Facade
    L4_1 = L4_1.ConfigManager
    L5_1 = L4_1
    L4_1 = L4_1.SetString
    L6_1 = "lastLocalDSIP"
    L7_1 = A0_1.dsIp
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = _UPVALUE2_.Facade
    L4_1 = L4_1.ConfigManager
    L5_1 = L4_1
    L4_1 = L4_1.SetNumber
    L6_1 = "lastLocalDSPort"
    L7_1 = A0_1.dsPort
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = _UPVALUE3_
    L5_1 = "MatchServer:_OnPlayerJoinMatchNtf DsRoomId"
    L6_1 = A1_1.ds_room_id
    L4_1(L5_1, L6_1)
    L4_1 = A0_1.Events
    L4_1 = L4_1.evtPlayerDsRoomIdChanged
    L5_1 = L4_1
    L4_1 = L4_1.Invoke
    L4_1(L5_1)
    L4_1 = A0_1._fPreEnterGame
    if L4_1 then
      L4_1 = A0_1._matchModeInfo
      L4_1 = L4_1.game_mode
      L5_1 = _UPVALUE2_.MatchGameMode
      L5_1 = L5_1.BlackHawkDown
      if L4_1 ~= L5_1 then
        L4_1 = _ENV
        L5_1 = "MatchServer:OnPlayerJoinMatchNtf:执行self._fPreEnterGame"
        L4_1(L5_1)
        L4_1 = A0_1._fPreEnterGame
        L4_1()
      end
    end
    L4_1 = A0_1._matchModeInfo
    if L4_1 then
      L4_1 = A0_1._matchModeInfo
      L4_1 = L4_1.game_mode
      L5_1 = _UPVALUE2_.MatchGameMode
      L5_1 = L5_1.BlackHawkDown
      if L4_1 == L5_1 then
        L4_1 = _UPVALUE4_
        L5_1 = "【BHDHelper】recieve PlayerJoinMatchNtf"
        L4_1(L5_1)
        L5_1 = A0_1
        L4_1 = A0_1._ParseDsInfoAsync
        L6_1 = A0_1.dsIpList
        L7_1 = A0_1.dsIp
        L8_1 = A0_1.dsPort
        L9_1 = _UPVALUE2_.EDnsResloveSeed
        L9_1 = L9_1.BHDEnterGame
        L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
        return
      end
    end
    L5_1 = A0_1
    L4_1 = A0_1.IsSeamlessTravelEnabled
    L4_1 = L4_1(L5_1)
    if not L4_1 then
      L4_1 = _ENV
      L5_1 = "MatchServer:OnPlayerJoinMatchNtf::无法找到无缝入局逻辑直接Loading连接DS"
      L4_1(L5_1)
      L4_1 = _UPVALUE2_.Facade
      L4_1 = L4_1.ProtoManager
      L5_1 = L4_1
      L4_1 = L4_1.GetDNSResolvedAsync
      L4_1 = L4_1(L5_1)
      if L4_1 == true then
        L5_1 = A0_1
        L4_1 = A0_1.ClearIpListInGame
        L4_1(L5_1)
        L5_1 = A0_1
        L4_1 = A0_1._ParseDsInfoAsync
        L6_1 = A0_1.dsIpList
        L7_1 = A0_1.dsIp
        L8_1 = A0_1.dsPort
        L9_1 = _UPVALUE2_.EDnsResloveSeed
        L9_1 = L9_1.StartMatch
        L10_1 = A0_1.dsEchoIpList
        L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
      else
        L5_1 = A0_1
        L4_1 = A0_1.StartMatch
        L6_1 = A0_1.dsIp
        L7_1 = A0_1.dsPort
        L8_1 = A0_1.dsMapId
        L9_1 = A0_1.dsPlayerToken
        L10_1 = A0_1.dsDomain
        L11_1 = A0_1.dsIpList
        L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
      end
    else
      L4_1 = _ENV
      L5_1 = "MatchServer:OnPlayerJoinMatchNtf::找到无缝入局逻辑，等待无缝入局发起连接DS!"
      L4_1(L5_1)
      L5_1 = A0_1
      L4_1 = A0_1.ClearIpListInGame
      L4_1(L5_1)
      A0_1._isReceivePlayerJoinMatch = true
      L4_1 = _UPVALUE5_.ReadyToConnectDS
      L5_1 = _UPVALUE2_.GetWorld
      L5_1 = L5_1()
      L6_1 = 999
      L7_1 = "QStage_999_1"
      L8_1 = 5
      L4_1(L5_1, L6_1, L7_1, L8_1)
    end
  end
  L3_1 = _UPVALUE6_.SetEnableEncryptionBits
  L4_1 = A1_1.enc_flag
  L3_1(L4_1)
  L3_1 = _UPVALUE2_.IsHD
  L3_1 = L3_1()
  if L3_1 then
    L3_1 = _ENV
    L4_1 = "[xxww] uclass_enc_value isHD"
    L3_1(L4_1)
    if A1_1 then
      L3_1 = A1_1.uclass_enc_value
      if L3_1 then
        L3_1 = A1_1.uclass_enc_value
        L4_1 = _ENV
        L5_1 = _UPVALUE2_.string
        L5_1 = L5_1.format
        L6_1 = "[xxww] uclass_enc_value is :%d"
        L7_1 = A1_1.uclass_enc_value
        L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1 = L5_1(L6_1, L7_1)
        L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
        if L3_1 == 0 then
          L4_1 = _ENV
          L5_1 = "[xxww] uclass_enc_value is 0 ,do nothing"
          L4_1(L5_1)
          L4_1 = _UPVALUE2_.VersionUtil
          L4_1 = L4_1.IsShipping
          L4_1 = L4_1()
          if not L4_1 then
            L4_1 = _ENV
            L5_1 = "[xxww] uclass_enc_value is 0 ,but test force enable"
            L4_1(L5_1)
            L4_1 = _UPVALUE2_.import
            L5_1 = "KismetSystemLibrary"
            L4_1 = L4_1(L5_1)
            L5_1 = "r.Enc.DFFrameEnable 1"
            L6_1 = L4_1.ExecuteConsoleCommand
            L7_1 = _UPVALUE2_.GetGameInstance
            L7_1 = L7_1()
            L8_1 = L5_1
            L9_1 = nil
            L6_1(L7_1, L8_1, L9_1)
            L6_1 = _ENV
            L7_1 = "[xxww] uclass_enc_value do success test"
            L6_1(L7_1)
          end
        else
          L4_1 = _UPVALUE2_.import
          L5_1 = "KismetSystemLibrary"
          L4_1 = L4_1(L5_1)
          L5_1 = "r.Enc.DFFrameEnable "
          L6_1 = L3_1
          L5_1 = L5_1 .. L6_1
          L6_1 = L4_1.ExecuteConsoleCommand
          L7_1 = _UPVALUE2_.GetGameInstance
          L7_1 = L7_1()
          L8_1 = L5_1
          L9_1 = nil
          L6_1(L7_1, L8_1, L9_1)
          L6_1 = _ENV
          L7_1 = "[xxww] uclass_enc_value do success"
          L6_1(L7_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1330-1342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:CheckToRollbackTransition]
MatchServer.CheckToRollbackTransition = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "MatchServer:CheckToRollbackTransition"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetMatchModeInfo
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1 or L3_1
  if L2_1 then
    L3_1 = L2_1.game_mode
  end
  if A1_1 then
    L4_1 = 0
    if L4_1 then
      goto lbl_26
    end
  end
  L4_1 = _UPVALUE1_.MatchGameMode
  L4_1 = L4_1.TDMGameMode
  if L3_1 ~= L4_1 then
    L4_1 = A0_1._isFromRoom
    if not L4_1 then
      goto lbl_25
    end
  end
  L4_1 = 5
  ::lbl_25::
  if not L4_1 then
    L4_1 = 3
  end
  ::lbl_26::
  L5_1 = _UPVALUE1_.Timer
  L5_1 = L5_1.CancelDelay
  L6_1 = A0_1._rollbackTransitionDelayHandle
  L5_1(L6_1)
  L5_1 = _UPVALUE1_.Timer
  L5_1 = L5_1.DelayCall
  L6_1 = L4_1

  function L7_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = _UPVALUE0_.Facade
    L0_2 = L0_2.UIManager
    L1_2 = L0_2
    L0_2 = L0_2.GetIsJumpRollbackTransition
    L0_2 = L0_2(L1_2)
    if L0_2 then
      L0_2 = _UPVALUE0_.Facade
      L0_2 = L0_2.UIManager
      L1_2 = L0_2
      L0_2 = L0_2.CommitTransition
      L2_2 = false
      L3_2 = nil
      L4_2 = nil
      L5_2 = _UPVALUE0_.ETransitionChangeReason
      L5_2 = L5_2.ProtoWaiting
      L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
      L0_2 = _UPVALUE0_.Facade
      L0_2 = L0_2.UIManager
      L1_2 = L0_2
      L0_2 = L0_2.SetIsJumpRollbackTransition
      L2_2 = false
      L0_2(L1_2, L2_2)
    end
  end

  L5_1 = L5_1(L6_1, L7_1)
  A0_1._rollbackTransitionDelayHandle = L5_1
end

-- Original source =?, lines 1344-1363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:IsSeamlessTravelEnabled]
MatchServer.IsSeamlessTravelEnabled = function(A0_1)
  local L1_1, L2_1, L3_1
  L2_1 = A0_1
  L1_1 = A0_1.CheckIsEnableSeamless
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = Server
  L1_1 = L1_1.ArmedForceServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurArmedForceMode
  L1_1 = L1_1(L2_1)
  L2_1 = EArmedForceMode
  L2_1 = L2_1.SOL
  if L1_1 ~= L2_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = A0_1._isFromRoom
  if L1_1 then
    L1_1 = false
    return L1_1
  end
  L2_1 = A0_1
  L1_1 = A0_1.GetMatchModeInfo
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.game_rule
    L3_1 = MatchGameRule
    L3_1 = L3_1.ArenaGameRule
    if L2_1 == L3_1 then
      L2_1 = false
      return L2_1
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 1365-1404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:CheckIsEnableSeamless]
MatchServer.CheckIsEnableSeamless = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L1_1 = _ENV
  L2_1 = "MatchServer:CheckIsEnableSeamless"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.GetCVarDisableDeviceSeamless
  L1_1 = L1_1()
  L1_1 = 0 < L1_1
  L2_1 = _UPVALUE2_.Server
  L2_1 = L2_1.GuideServer
  L3_1 = L2_1
  L2_1 = L2_1.IsNewPlayerMatchFinished
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.Server
  L3_1 = L3_1.GuideServer
  L4_1 = L3_1
  L3_1 = L3_1.CheckNextForceSkipSeamless
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_.Server
  L4_1 = L4_1.AccountServer
  L5_1 = L4_1
  L4_1 = L4_1.IsInRoom
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE2_.Server
  L5_1 = L5_1.GuideServer
  L6_1 = L5_1
  L5_1 = L5_1.IsCurrentReflowNewPlayerMatch
  L5_1 = L5_1(L6_1)
  L6_1 = _ENV
  L7_1 = "CheckNextForceSkipSeamless"
  L8_1 = L3_1
  L9_1 = L1_1
  L10_1 = L2_1
  L11_1 = L4_1
  L12_1 = "ReflowNewPlayer"
  L13_1 = L5_1
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  if L1_1 or L3_1 and (not L2_1 or L5_1) then
    L6_1 = _UPVALUE2_.UKismetSystemLibrary
    L6_1 = L6_1.ExecuteConsoleCommand
    L7_1 = _UPVALUE2_.GetGameInstance
    L7_1 = L7_1()
    L8_1 = "Game.ForceSetSeamlessType 2"
    L9_1 = nil
    L6_1(L7_1, L8_1, L9_1)
    L7_1 = A0_1
    L6_1 = A0_1.GetMatchModeInfo
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L7_1 = L6_1.game_rule
      L8_1 = _UPVALUE2_.MatchGameRule
      L8_1 = L8_1.ArenaGameRule
      if L7_1 ~= L8_1 and not L4_1 then
        L7_1 = _UPVALUE2_.UKismetSystemLibrary
        L7_1 = L7_1.ExecuteConsoleCommand
        L8_1 = _UPVALUE2_.GetGameInstance
        L8_1 = L8_1()
        L9_1 = "r.Loading.EnableSOLMapEntryLoading 1"
        L10_1 = nil
        L7_1(L8_1, L9_1, L10_1)
    end
    else
      L7_1 = _UPVALUE2_.UKismetSystemLibrary
      L7_1 = L7_1.ExecuteConsoleCommand
      L8_1 = _UPVALUE2_.GetGameInstance
      L8_1 = L8_1()
      L9_1 = "r.Loading.EnableSOLMapEntryLoading 0"
      L10_1 = nil
      L7_1(L8_1, L9_1, L10_1)
    end
  else
    L6_1 = _UPVALUE2_.UKismetSystemLibrary
    L6_1 = L6_1.ExecuteConsoleCommand
    L7_1 = _UPVALUE2_.GetGameInstance
    L7_1 = L7_1()
    L8_1 = "Game.ForceSetSeamlessType 0"
    L9_1 = nil
    L6_1(L7_1, L8_1, L9_1)
  end
  L6_1 = _UPVALUE1_.GetSeamlessEnterEnable
  L7_1 = _UPVALUE2_.GetWorld
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L7_1()
  L6_1 = L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  L7_1 = _UPVALUE3_
  L8_1 = "MatchServer:CheckIsEnableSeamless "
  L9_1 = L6_1
  L10_1 = "DeviceDisableDeviceSeamless"
  L11_1 = L1_1
  L12_1 = "IsNewPlayerMatchFinished"
  L13_1 = L2_1
  L14_1 = "bIsReflowNewPlayerMatch"
  L15_1 = L5_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
  return L6_1
end

-- Original source =?, lines 1410-1413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnMatchRoomTDMChangeArmedForce]
MatchServer.OnMatchRoomTDMChangeArmedForce = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "MatchServer:_OnMatchRoomTDMChangeArmedForce RoomId:"
  L4_1 = A1_1.room_id
  L5_1 = "PlayerId"
  L6_1 = A1_1.player_armed_force
  L6_1 = L6_1.player_id
  L7_1 = "ArmedForceId"
  L8_1 = A1_1.player_armed_force
  L8_1 = L8_1.armedforce_id
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtTdmPlayerArmedForceChanged
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1.player_armed_force
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1415-1427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnMatchRoomCallNumeralNtf]
MatchServer.OnMatchRoomCallNumeralNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:_OnMatchRoomCallNumeralNtf"
  L2_1(L3_1)
  L3_1 = A0_1
  L2_1 = A0_1.GetIsWaitForGotoGame
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "not is wait for goto game"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE2_.Timer
  L2_1 = L2_1.CancelDelay
  L3_1 = A0_1._callNumeralDelayHandle
  L2_1(L3_1)
  L2_1 = _UPVALUE2_.logtable
  L3_1 = A1_1
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_.Timer
  L2_1 = L2_1.DelayCall
  L3_1 = A1_1.check_gap

  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.ReqMatchRoomCheckCallNumeral
    L2_2 = _UPVALUE1_
    L3_2 = nil
    L4_2 = 1
    L0_2(L1_2, L2_2, L3_2, L4_2)
  end

  L2_1 = L2_1(L3_1, L4_1)
  A0_1._CheckCallNumeralHandel = L2_1
end

-- Original source =?, lines 1429-1460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ReqMatchRoomCheckCallNumeral]
MatchServer.ReqMatchRoomCheckCallNumeral = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L4_1 = _ENV
  L5_1 = "MatchServer:ReqMatchRoomCheckCallNumeral"
  L6_1 = A2_1
  L7_1 = A3_1
  L4_1(L5_1, L6_1, L7_1)
  if A2_1 then
    L4_1 = A1_1.ds_room_id
    if A2_1 ~= L4_1 then
      L4_1 = _ENV
      L5_1 = "MatchServer:ReqMatchRoomCheckCallNumeral, dsRoomId is not equal to ntf.ds_room_id!!!"
      L6_1 = A2_1
      L7_1 = A1_1.ds_room_id
      L4_1(L5_1, L6_1, L7_1)
      return
    end
  end
  A0_1._CheckCallNumeralHandel = nil

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = _ENV
    L2_2 = "fMatchRoomCheckCallNumeralRes"
    L3_2 = A0_2.result
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2._OnPlayerJoinMatchNtf
      L3_2 = A0_2.ntf
      L1_2(L2_2, L3_2)
    else
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.OnJoinMatchFailed
      L3_2 = "CSMatchRoomCheckCallNumeralRes"
      L4_2 = A0_2.result
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = _UPVALUE2_.DFMGlobalEvents
      L1_2 = L1_2.evtReportEvent
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = _UPVALUE2_.EReportCategoryName
      L3_2 = L3_2.Error
      L4_2 = _UPVALUE2_.EReportErrorCode
      L4_2 = L4_2.BringError
      L5_2 = _UPVALUE2_.EReportStatusCode
      L5_2 = L5_2.Failed
      L6_2 = A0_2.result
      L7_2 = ""
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    end
  end

  L6_1 = A0_1
  L5_1 = A0_1.GetMatchModeInfo
  L5_1 = L5_1(L6_1)
  L6_1 = L5_1.game_mode
  if A1_1 then
    L7_1 = _UPVALUE1_.pb
    L7_1 = L7_1.CSMatchRoomCheckCallNumeralReq
    L8_1 = L7_1
    L7_1 = L7_1.New
    L7_1 = L7_1(L8_1)
    L8_1 = A1_1.ds_room_id
    L7_1.ds_room_id = L8_1
    L8_1 = A1_1.player_id
    L7_1.player_id = L8_1
    L8_1 = A1_1.match_mode_id
    L7_1.match_mode_id = L8_1
    L7_1.game_mode = L6_1
    L8_1 = A3_1 or L8_1
    if not A3_1 then
      L8_1 = 0
    end
    L7_1.reason = L8_1
    L9_1 = L7_1
    L8_1 = L7_1.Request
    L10_1 = L4_1
    L8_1(L9_1, L10_1)
  else
    L7_1 = _ENV
    L8_1 = "MatchServer:ReqMatchRoomCheckCallNumeral ntf is nil"
    L7_1(L8_1)
  end
end

-- Original source =?, lines 1463-1500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:OnJoinMatchFailed]
MatchServer.OnJoinMatchFailed = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = _ENV
  L5_1 = "MatchServer:OnJoinMatchFailed"
  L6_1 = A1_1
  L7_1 = A2_1
  L8_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = _UPVALUE1_.CreateCallBack

  function L5_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L1_2 = _UPVALUE0_.GetWorld
    L1_2 = L1_2()
    L2_2 = false
    if L1_2 then
      L4_2 = L1_2
      L3_2 = L1_2.K2_GetWorldSettings
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = L3_2.EnableSeamlessTravel
        L2_2 = L4_2 or L2_2
        if L4_2 then
          L2_2 = A0_2.UseSeamlessTravel
        end
      end
    end
    L3_2 = _ENV
    L4_2 = "MatchServer:OnJoinMatchFailed "
    L5_2 = "IsenableSeamlessTravel"
    L6_2 = L2_2
    L7_2 = "CurrentGameFlow"
    L8_2 = _UPVALUE0_.Facade
    L8_2 = L8_2.GameFlowManager
    L9_2 = L8_2
    L8_2 = L8_2.GetCurrentGameFlow
    L8_2, L9_2 = L8_2(L9_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L3_2 = _UPVALUE0_.Facade
    L3_2 = L3_2.GameFlowManager
    L4_2 = L3_2
    L3_2 = L3_2.CheckMainFlowSOL
    L5_2 = _UPVALUE0_.Facade
    L5_2 = L5_2.GameFlowManager
    L6_2 = L5_2
    L5_2 = L5_2.GetCurrentGameFlow
    L5_2 = L5_2(L6_2)
    L6_2 = _UPVALUE0_.EMainFlowStageType
    L6_2 = L6_2.SOL
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      if L2_2 then
        L3_2 = _UPVALUE0_.Server
        L3_2 = L3_2.AccountServer
        L4_2 = L3_2
        L3_2 = L3_2.IsInRoom
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = _UPVALUE2_.EnableNewSeamlessTravel
          L3_2 = L3_2()
          if L3_2 then
            L3_2 = _UPVALUE3_.CancelFlowLoading
            L4_2 = _UPVALUE0_.GetWorld
            L4_2 = L4_2()
            L5_2 = "MatchServer:OnJoinMatchFailed --> EMainFlowStageType.SOL"
            L3_2(L4_2, L5_2)
          else
            L3_2 = _UPVALUE2_
            L4_2 = L3_2
            L3_2 = L3_2.Get
            L5_2 = _UPVALUE0_.GetWorld
            L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2()
            L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
            L4_2 = L3_2
            L3_2 = L3_2.ForceStopSeamlessEnter
            L3_2(L4_2)
          end
        end
      end
      L3_2 = A0_2.Events
      L3_2 = L3_2.evtReEnterSafeHouse
      L4_2 = L3_2
      L3_2 = L3_2.Invoke
      L3_2(L4_2)
    else
      L3_2 = _UPVALUE0_.Facade
      L3_2 = L3_2.GameFlowManager
      L4_2 = L3_2
      L3_2 = L3_2.CheckMainFlowSOL
      L5_2 = _UPVALUE0_.Facade
      L5_2 = L5_2.GameFlowManager
      L6_2 = L5_2
      L5_2 = L5_2.GetCurrentGameFlow
      L5_2 = L5_2(L6_2)
      L6_2 = _UPVALUE0_.EMainFlowStageType
      L6_2 = L6_2.SOLChallenge
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if L3_2 then
        if L2_2 then
          L3_2 = _UPVALUE0_.Server
          L3_2 = L3_2.AccountServer
          L4_2 = L3_2
          L3_2 = L3_2.IsInRoom
          L3_2 = L3_2(L4_2)
          if not L3_2 then
            L3_2 = _UPVALUE2_.EnableNewSeamlessTravel
            L3_2 = L3_2()
            if L3_2 then
              L3_2 = _UPVALUE3_.CancelFlowLoading
              L4_2 = _UPVALUE0_.GetWorld
              L4_2 = L4_2()
              L5_2 = "MatchServer:OnJoinMatchFailed -->EMainFlowStageType.SOLChallenge"
              L3_2(L4_2, L5_2)
            else
              L3_2 = _UPVALUE2_
              L4_2 = L3_2
              L3_2 = L3_2.Get
              L5_2 = _UPVALUE0_.GetWorld
              L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2()
              L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
              L4_2 = L3_2
              L3_2 = L3_2.ForceStopSeamlessEnter
              L3_2(L4_2)
            end
          end
        end
        L3_2 = A0_2.Events
        L3_2 = L3_2.evtReEnterSOLChallenge
        L4_2 = L3_2
        L3_2 = L3_2.Invoke
        L3_2(L4_2)
      else
        L3_2 = _UPVALUE0_.Facade
        L3_2 = L3_2.GameFlowManager
        L4_2 = L3_2
        L3_2 = L3_2.GetCurrentGameFlow
        L3_2 = L3_2(L4_2)
        L4_2 = _UPVALUE0_.EGameFlowStageType
        L4_2 = L4_2.Lobby
        if L3_2 == L4_2 then
          L3_2 = A0_2.Events
          L3_2 = L3_2.evtReEnterBattleField
          L4_2 = L3_2
          L3_2 = L3_2.Invoke
          L3_2(L4_2)
        end
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.EndMatching
    L3_2(L4_2)
  end

  L6_1 = A0_1
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = A0_1.Events
  L5_1 = L5_1.evtJoinMatchFailed
  L6_1 = L5_1
  L5_1 = L5_1.Invoke
  L7_1 = A2_1
  L8_1 = L4_1
  L9_1 = A3_1
  L5_1(L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1503-1518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnMatchRoomMatchEndNtf]
MatchServer.OnMatchRoomMatchEndNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = _ENV
  L3_1 = "MatchServer:_OnMatchRoomMatchEndNtf ntf.reason = "
  L4_1 = A1_1.reason
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentGameFlow
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.EGameFlowStageType
  L3_1 = L3_1.Game
  if L2_1 ~= L3_1 and A1_1 then
    L3_1 = A1_1.reason
    if L3_1 ~= 0 then
      L3_1 = A1_1.reason
      if L3_1 ~= 9 then
        L3_1 = _UPVALUE1_.LuaGlobalEvents
        L3_1 = L3_1.evtServerShowTip
        L4_1 = L3_1
        L3_1 = L3_1.Invoke
        L5_1 = _UPVALUE1_.NSLOCTEXT
        L6_1 = "ServerTipCode"
        L7_1 = "Lua_Match_DSCore"
        L8_1 = "连接异常"
        L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L5_1(L6_1, L7_1, L8_1)
        L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
      end
    end
  end
  L3_1 = A0_1.Events
  L3_1 = L3_1.evtMatchRoomMatchEnd
  L4_1 = L3_1
  L3_1 = L3_1.Invoke
  L3_1(L4_1)
  L4_1 = A0_1
  L3_1 = A0_1.GetIsWaitForGotoGame
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L4_1 = _UPVALUE1_.Facade
    L4_1 = L4_1.GameFlowManager
    L5_1 = L4_1
    L4_1 = L4_1.CheckMainFlowSOL
    L6_1 = _UPVALUE1_.Facade
    L6_1 = L6_1.GameFlowManager
    L7_1 = L6_1
    L6_1 = L6_1.GetCurrentGameFlow
    L6_1, L7_1, L8_1, L9_1, L10_1 = L6_1(L7_1)
    L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
    if not L4_1 then
      L4_1 = _UPVALUE1_.Facade
      L4_1 = L4_1.GameFlowManager
      L5_1 = L4_1
      L4_1 = L4_1.GetCurrentGameFlow
      L4_1 = L4_1(L5_1)
      L5_1 = _UPVALUE1_.EGameFlowStageType
      L5_1 = L5_1.Lobby
      if L4_1 ~= L5_1 then
        goto lbl_70
      end
    end
    L4_1 = A1_1.ds_room_id
    L6_1 = A0_1
    L5_1 = A0_1.GetDsRoomId
    L5_1 = L5_1(L6_1)
    if L4_1 == L5_1 then
      L5_1 = A0_1
      L4_1 = A0_1.OnJoinMatchFailed
      L6_1 = "CSMatchRoomMatchEndNtf"
      L7_1 = A1_1.reason
      L8_1 = true
      L4_1(L5_1, L6_1, L7_1, L8_1)
      L4_1 = _UPVALUE1_.Timer
      L4_1 = L4_1.CancelDelay
      L5_1 = A0_1._callNumeralDelayHandle
      L4_1(L5_1)
    end
  end
  ::lbl_70::
  L4_1 = _UPVALUE1_.DFMGlobalEvents
  L4_1 = L4_1.evtReportEvent
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = _UPVALUE1_.EReportCategoryName
  L6_1 = L6_1.Error
  L7_1 = _UPVALUE1_.EReportErrorCode
  L7_1 = L7_1.DsCore
  L8_1 = _UPVALUE1_.EReportStatusCode
  L8_1 = L8_1.Failed
  L9_1 = A1_1.result
  L10_1 = ""
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
end

-- Original source =?, lines 1520-1548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetLevelUrl]
MatchServer.GetLevelUrl = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1, A7_1)
  local L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L8_1 = GetWeaponGlobals
  L8_1 = L8_1()
  L8_1 = L8_1.bModularWeaponEnable
  if L8_1 then
    L8_1 = 1
    if L8_1 then
      goto lbl_10
    end
  end
  L8_1 = 0
  ::lbl_10::
  L10_1 = A0_1
  L9_1 = A0_1.GetDsInfo
  L11_1 = A6_1
  L12_1 = A1_1
  L13_1 = A2_1
  L9_1, L10_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
  if not L9_1 or not L10_1 then
    L11_1 = _UPVALUE1_
    L12_1 = "MatchServer:GetLevelUrl error! ip or port is nil"
    L11_1(L12_1)
  end
  L11_1 = nil
  L12_1 = _UPVALUE2_.GPGetConsoleVariableIntValue
  L13_1 = "dualChannel.EnableSwitchIpAddressDynamic"
  L14_1 = L11_1
  L12_1, L13_1 = L12_1(L13_1, L14_1)
  if L12_1 == 0 then
    L14_1 = _UPVALUE3_.LogAnalysisTool
    L14_1 = L14_1.DOSendMatchDsCLB
    L15_1 = _UPVALUE3_.Server
    L15_1 = L15_1.AccountServer
    L16_1 = L15_1
    L15_1 = L15_1.GetPlayerIdStr
    L15_1 = L15_1(L16_1)
    L17_1 = A0_1
    L16_1 = A0_1.GetDsRoomId
    L16_1 = L16_1(L17_1)
    L17_1 = A0_1.dsLinkDomain
    L18_1 = L9_1
    L19_1 = L10_1
    L20_1 = 0
    L14_1(L15_1, L16_1, L17_1, L18_1, L19_1, L20_1)
  end
  L14_1 = _UPVALUE3_.string
  L14_1 = L14_1.format
  L15_1 = "%s:%d?PlayerId=%s?ModularWeapon=%s?Cookie=%s?MapId=%s?SpotGroup=%d?DSRoomId=%d?IsOBPlayer=%s"
  L16_1 = L9_1
  L17_1 = L10_1
  L18_1 = _UPVALUE3_.Server
  L18_1 = L18_1.AccountServer
  L19_1 = L18_1
  L18_1 = L18_1.GetPlayerIdStr
  L18_1 = L18_1(L19_1)
  L19_1 = L8_1
  L20_1 = A4_1
  L21_1 = A3_1
  L22_1 = _UPVALUE3_.Server
  L22_1 = L22_1.IrisSafeHouseServer
  L22_1 = L22_1.irisStartSpot
  L24_1 = A0_1
  L23_1 = A0_1.GetDsRoomId
  L23_1 = L23_1(L24_1)
  L24_1 = A7_1
  L14_1 = L14_1(L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
  L15_1 = _UPVALUE4_
  L16_1 = "MatchServer:GetLevelUrl url = "
  L17_1 = L14_1
  L15_1(L16_1, L17_1)
  return L14_1
end

-- Original source =?, lines 1550-1576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_ParseHostInfo]
MatchServer.ParseHostInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  if A1_1 ~= nil then
    L2_1 = A1_1.ds_domain
    if L2_1 ~= nil then
      L2_1 = _ENV
      L3_1 = "[ParseHostInfo] ds_domain and ds_ip_info: "
      L4_1 = A1_1.ds_domain
      L5_1 = A1_1.ds_ip_info
      L2_1(L3_1, L4_1, L5_1)
      L2_1 = A1_1.ds_ip_info
      L2_1 = #L2_1
      if L2_1 <= 0 then
        L2_1 = _ENV
        L3_1 = "[ParseHostInfo] error! check hostInfo.ds_ip_info is Zero"
        L2_1(L3_1)
      end
      L2_1 = _UPVALUE1_.import
      L3_1 = "DFMGameOneSDK"
      L2_1 = L2_1(L3_1)
      L3_1 = L2_1.Get
      L4_1 = _UPVALUE1_.GetGameInstance
      L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L4_1()
      L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
      L5_1 = L3_1
      L4_1 = L3_1.GetAddressByName
      L6_1 = A1_1.ds_domain
      L4_1 = L4_1(L5_1, L6_1)
      L5_1 = _ENV
      L6_1 = "[ParseHostInfo] parsedIp:"
      L7_1 = L4_1
      L5_1(L6_1, L7_1)
      if L4_1 and L4_1 ~= "" then
        L5_1 = _UPVALUE1_.ipairs
        L6_1 = A1_1.ds_ip_info
        L5_1, L6_1, L7_1 = L5_1(L6_1)
        for L8_1, L9_1 in L5_1, L6_1, L7_1 do
          L10_1 = _UPVALUE1_.MathUtil
          L10_1 = L10_1.GetIPType
          L11_1 = L4_1
          L10_1 = L10_1(L11_1)
          L11_1 = _UPVALUE1_.MathUtil
          L11_1 = L11_1.EIPType
          L11_1 = L11_1.IPv6
          if L10_1 == L11_1 then
            L10_1 = _ENV
            L11_1 = "[ParseHostInfo] parsedIp is ipv6"
            L10_1(L11_1)
            L10_1 = "["
            L11_1 = L4_1
            L12_1 = "]"
            L10_1 = L10_1 .. L11_1 .. L12_1
            L11_1 = L9_1.ds_port
            return L10_1, L11_1
          else
            L10_1 = L9_1.ds_textual_ip
            if L10_1 == L4_1 then
              L10_1 = _ENV
              L11_1 = "[ParseHostInfo] Find Ip and Port"
              L12_1 = L9_1.ds_textual_ip
              L13_1 = L9_1.ds_port
              L10_1(L11_1, L12_1, L13_1)
              L10_1 = L9_1.ds_textual_ip
              L11_1 = L9_1.ds_port
              return L10_1, L11_1
            end
          end
        end
      end
    end
  end
  L2_1 = _ENV
  L3_1 = "[ParseHostInfo] not found"
  L2_1(L3_1)
  L2_1 = nil
  L3_1 = nil
  return L2_1, L3_1
end

-- Original source =?, lines 1578-1616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetDsInfo]
MatchServer.GetDsInfo = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L4_1 = {}
  A0_1.dsHostInfo = L4_1
  if A1_1 then
    L4_1 = #A1_1
    if L4_1 ~= 0 then
      goto lbl_18
    end
  end
  L4_1 = _ENV
  L5_1 = "[GetDsInfo] dsIpList is nil or empty"
  L4_1(L5_1)
  L5_1 = A0_1
  L4_1 = A0_1.SetDsIpAndPort
  L6_1 = A2_1
  L7_1 = A3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = A2_1
  L5_1 = A3_1
  do return L4_1, L5_1 end
  ::lbl_18::
  L4_1 = _UPVALUE1_.ipairs
  L5_1 = A1_1
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  for L7_1, L8_1 in L4_1, L5_1, L6_1 do
    L10_1 = A0_1
    L9_1 = A0_1._ParseHostInfo
    L11_1 = L8_1
    L9_1, L10_1 = L9_1(L10_1, L11_1)
    if L9_1 and L10_1 then
      L12_1 = A0_1
      L11_1 = A0_1.InBlackIpList
      L13_1 = L9_1
      L14_1 = L10_1
      L11_1 = L11_1(L12_1, L13_1, L14_1)
      if not L11_1 then
        L12_1 = _ENV
        L13_1 = "[GetDsInfo] ip and port:"
        L14_1 = L9_1
        L15_1 = L10_1
        L12_1(L13_1, L14_1, L15_1)
        L12_1 = {}
        L12_1.Ip = L9_1
        L12_1.Port = L10_1
        L13_1 = L8_1.ds_domain
        L12_1.Domain = L13_1
        L13_1 = _UPVALUE1_.table
        L13_1 = L13_1.insert
        L14_1 = A0_1.dsHostInfo
        L15_1 = L12_1
        L13_1(L14_1, L15_1)
      end
    end
  end
  L5_1 = A0_1
  L4_1 = A0_1.SetIpAddressList
  L4_1(L5_1)
  L4_1 = _UPVALUE1_.table
  L4_1 = L4_1.insert
  L5_1 = A0_1.dsHostInfo
  L6_1 = {}
  L6_1.Ip = A2_1
  L6_1.Port = A3_1
  L7_1 = A0_1.dsDomain
  L6_1.Domain = L7_1
  L4_1(L5_1, L6_1)
  L4_1 = A0_1.Events
  L4_1 = L4_1.evtUpdateAccelAddress
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = A0_1.dsHostInfo
  L4_1(L5_1, L6_1)
  L4_1 = A0_1.dsHostInfo
  L4_1 = #L4_1
  if 1 < L4_1 then
    L4_1 = A0_1.dsHostInfo
    L4_1 = L4_1[1]
    L5_1 = _ENV
    L6_1 = "[GetDsInfo] used realHostInfo Ip and Port is"
    L7_1 = L4_1.Ip
    L8_1 = L4_1.Port
    L5_1(L6_1, L7_1, L8_1)
    L6_1 = A0_1
    L5_1 = A0_1.SetDsIpAndPort
    L7_1 = L4_1.Ip
    L8_1 = L4_1.Port
    L5_1(L6_1, L7_1, L8_1)
    L5_1 = L4_1.Ip
    L6_1 = L4_1.Port
    return L5_1, L6_1
  else
    L5_1 = A0_1
    L4_1 = A0_1.ClearBlackIpList
    L4_1(L5_1)
    L5_1 = A0_1
    L4_1 = A0_1.SetDsIpAndPort
    L6_1 = A2_1
    L7_1 = A3_1
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = _ENV
    L5_1 = "[GetDsInfo] used default ip, port"
    L4_1(L5_1)
    L4_1 = A2_1
    L5_1 = A3_1
    return L4_1, L5_1
  end
end

-- Original source =?, lines 1618-1630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:StartMatch]
MatchServer.StartMatch = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L7_1 = _ENV
  L8_1 = "MatchServer:StartMatch"
  L7_1(L8_1)
  L8_1 = A0_1
  L7_1 = A0_1.SetIsReconnect
  L9_1 = false
  L7_1(L8_1, L9_1)
  L8_1 = A0_1
  L7_1 = A0_1.CatchStartMatchInfo
  L9_1 = A1_1
  L10_1 = A2_1
  L11_1 = A3_1
  L12_1 = A4_1
  L13_1 = A5_1
  L14_1 = A6_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L8_1 = A0_1
  L7_1 = A0_1.CheckIsEnableSeamless
  L7_1 = L7_1(L8_1)
  if not L7_1 then
    L7_1 = _UPVALUE1_.Facade
    L7_1 = L7_1.GameFlowManager
    L8_1 = L7_1
    L7_1 = L7_1.CheckMainFlowSOL
    L9_1 = _UPVALUE1_.Facade
    L9_1 = L9_1.GameFlowManager
    L10_1 = L9_1
    L9_1 = L9_1.GetCurrentGameFlow
    L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L9_1(L10_1)
    L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
    if L7_1 then
      L7_1 = A0_1._isFromRoom
      if not L7_1 then
        A0_1._isReceivePlayerJoinMatch = true
        L7_1 = A0_1._isSOLEventVideoPlayEnd
        if not L7_1 then
          L7_1 = _ENV
          L8_1 = "MatchServer:StartMatch, wait for SOLEventVideoPlayEnd"
          L7_1(L8_1)
          return
        end
      end
    end
  end
  L8_1 = A0_1
  L7_1 = A0_1.DoStartMatch
  L10_1 = A0_1
  L9_1 = A0_1.GetStartMatchInfo
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L9_1(L10_1)
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
end

-- Original source =?, lines 1633-1648.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:DoStartMatchAgainAfterSeamlessFailed2LoadingIntoGame]
MatchServer.DoStartMatchAgainAfterSeamlessFailed2LoadingIntoGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "MatchServer:DoStartMatchAgainAfterSeamlessFailed2LoadingIntoGame ==>"
  L3_1 = A0_1.dsIp
  L4_1 = A0_1.dsPort
  L5_1 = A0_1.dsMapId
  L6_1 = A0_1.dsPlayerToken
  L7_1 = A0_1.dsDomain
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  L1_1 = _UPVALUE1_.dsIpList
  if L1_1 then
    L1_1 = _UPVALUE1_.logtable
    L2_1 = _UPVALUE1_.dsIpList
    L3_1 = true
    L1_1(L2_1, L3_1)
  end
  L1_1 = {}
  L2_1 = A0_1.dsIp
  L1_1.ip = L2_1
  L2_1 = A0_1.dsPort
  L1_1.port = L2_1
  L2_1 = A0_1.dsMapId
  L1_1.mapId = L2_1
  L2_1 = A0_1.dsPlayerToken
  L1_1.ds_token = L2_1
  L2_1 = A0_1.dsDomain
  L1_1.domain = L2_1
  L2_1 = A0_1.dsIpList
  L1_1.dsIpList = L2_1
  L3_1 = A0_1
  L2_1 = A0_1.DoStartMatch
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1650-1703.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:DoStartMatch]
MatchServer.DoStartMatch = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = _ENV
  L3_1 = "MatchServer:DoStartMatch"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.DFMGlobalEvents
  L2_1 = L2_1.evtReportEvent
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = _UPVALUE1_.EReportCategoryName
  L4_1 = L4_1.Match
  L5_1 = _UPVALUE1_.EMatchFlow
  L5_1 = L5_1.PlayerJoinMatch
  L6_1 = _UPVALUE1_.EReportStatusCode
  L6_1 = L6_1.Success
  L7_1 = 0
  L8_1 = ""
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  if A1_1 then
    L2_1 = _UPVALUE1_.logtable
    L3_1 = A1_1
    L4_1 = true
    L2_1(L3_1, L4_1)
  end
  if not A1_1 then
    L2_1 = {}
    A1_1 = L2_1
  end
  L2_1 = A1_1.ip
  L3_1 = A1_1.port
  L4_1 = A1_1.mapId
  L5_1 = A1_1.ds_token
  L6_1 = A1_1.domain
  L7_1 = A1_1.dsIpList
  L8_1 = _UPVALUE1_.Timer
  L8_1 = L8_1.DelayCall
  L9_1 = A0_1.matchStartDelay

  function L10_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L0_2 = nil
    L1_2 = _UPVALUE0_.Facade
    L1_2 = L1_2.ProtoManager
    L2_2 = L1_2
    L1_2 = L1_2.GetDNSResolvedAsync
    L1_2 = L1_2(L2_2)
    if L1_2 == true then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.GetLevelUrlAsync
      L3_2 = _UPVALUE2_
      L4_2 = _UPVALUE3_
      L5_2 = _UPVALUE4_
      L6_2 = _UPVALUE5_
      L7_2 = A0_1.IsOBPlayer
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
      L0_2 = L1_2
    else
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.GetLevelUrl
      L3_2 = _UPVALUE2_
      L4_2 = _UPVALUE3_
      L5_2 = _UPVALUE4_
      L6_2 = _UPVALUE5_
      L7_2 = _UPVALUE6_
      L8_2 = _UPVALUE7_
      L9_2 = A0_1.IsOBPlayer
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
      L0_2 = L1_2
    end
    L1_2 = _UPVALUE8_
    L2_2 = "MatchServer:DoStartMatch"
    L3_2 = "IsSOL"
    L4_2 = _UPVALUE0_.Server
    L4_2 = L4_2.GameModeServer
    L5_2 = L4_2
    L4_2 = L4_2.IsSOL
    L4_2 = L4_2(L5_2)
    L5_2 = "SubIsPMC"
    L6_2 = _UPVALUE0_.Server
    L6_2 = L6_2.GameModeServer
    L7_2 = L6_2
    L6_2 = L6_2.SubIsPMC
    L6_2 = L6_2(L7_2)
    L7_2 = "SubIsSCAV"
    L8_2 = _UPVALUE0_.Server
    L8_2 = L8_2.GameModeServer
    L9_2 = L8_2
    L8_2 = L8_2.SubIsSCAV
    L8_2, L9_2 = L8_2(L9_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L1_2 = _UPVALUE0_.Server
    L1_2 = L1_2.GameModeServer
    L2_2 = L1_2
    L1_2 = L1_2.IsSOL
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = _UPVALUE0_.Server
      L1_2 = L1_2.GameModeServer
      L2_2 = L1_2
      L1_2 = L1_2.SubIsPMC
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = _UPVALUE0_.string
        L1_2 = L1_2.format
        L2_2 = "%s?Camp=%s"
        L3_2 = L0_2
        L4_2 = "0"
        L1_2 = L1_2(L2_2, L3_2, L4_2)
        L0_2 = L1_2
        L1_2 = _ENV
        L2_2 = "MatchServer: start match PMC"
        L1_2(L2_2)
      else
        L1_2 = _UPVALUE0_.Server
        L1_2 = L1_2.GameModeServer
        L2_2 = L1_2
        L1_2 = L1_2.SubIsSCAV
        L1_2 = L1_2(L2_2)
        if L1_2 then
          L1_2 = _UPVALUE0_.string
          L1_2 = L1_2.format
          L2_2 = "%s?Camp=%s"
          L3_2 = L0_2
          L4_2 = "3"
          L1_2 = L1_2(L2_2, L3_2, L4_2)
          L0_2 = L1_2
          L1_2 = _ENV
          L2_2 = "MatchServer: start match SCAV"
          L1_2(L2_2)
        end
      end
    end
    L1_2 = A0_1
    L2_2 = L1_2
    L1_2 = L1_2.IsSeamlessTravelEnabled
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = _ENV
      L2_2 = "MP Close Seamless Travel Force!"
      L1_2(L2_2)
      L1_2 = _UPVALUE0_.UKismetSystemLibrary
      L1_2 = L1_2.ExecuteConsoleCommand
      L2_2 = _UPVALUE0_.GetGameInstance
      L2_2 = L2_2()
      L3_2 = "Game.EnableClientSeamlessTravel 0"
      L4_2 = nil
      L1_2(L2_2, L3_2, L4_2)
    else
      L1_2 = _ENV
      L2_2 = "IsSOL Match!"
      L1_2(L2_2)
    end
    L1_2 = _ENV
    L2_2 = "MatchServer:DoStartMatch() URL: "
    L3_2 = L0_2
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = A0_1._isFromRoom
    if L1_2 then
      L1_2 = A0_1.Events
      L1_2 = L1_2.flowEvtRoomStartMatchSuccess
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = L0_2
      L4_2 = L0_2
      L5_2 = "Loading2Game"
      L1_2(L2_2, L3_2, L4_2, L5_2)
    else
      L1_2 = _UPVALUE0_.Server
      L1_2 = L1_2.AccountServer
      L2_2 = L1_2
      L1_2 = L1_2.IsInTeam
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        L1_2 = _UPVALUE0_.Server
        L1_2 = L1_2.AccountServer
        L2_2 = L1_2
        L1_2 = L1_2.IsInIdle
        L1_2 = L1_2(L2_2)
        if not L1_2 then
          goto lbl_141
        end
      end
      L1_2 = A0_1.Events
      L1_2 = L1_2.flowEvtPreparationStartMatchSuccess
      L2_2 = L1_2
      L1_2 = L1_2.Invoke
      L3_2 = L0_2
      L4_2 = L0_2
      L5_2 = "Loading2Game"
      L1_2(L2_2, L3_2, L4_2, L5_2)
      goto lbl_148
      ::lbl_141::
      L1_2 = _UPVALUE8_
      L2_2 = "MatchServer:DoStartMatch AccountServer.PlayerState 值异常"
      L3_2 = _UPVALUE0_.Server
      L3_2 = L3_2.AccountServer
      L4_2 = L3_2
      L3_2 = L3_2.GetPlayerState
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
    ::lbl_148::
    L1_2 = _UPVALUE0_.Facade
    L1_2 = L1_2.SoundManager
    L2_2 = L1_2
    L1_2 = L1_2.StopBGM
    L1_2(L2_2)
    L1_2 = A0_1
    L2_2 = L1_2
    L1_2 = L1_2.GotoInGame
    L1_2(L2_2)
    A0_1.matchStartDelay = 0
  end

  L8_1(L9_1, L10_1)
end

-- Original source =?, lines 1705-1719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:CatchStartMatchInfo]
MatchServer.CatchStartMatchInfo = function(A0_1, A1_1, A2_1, A3_1, A4_1, A5_1, A6_1)
  local L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L7_1 = _ENV
  L8_1 = "MatchServer:CatchStartMatchInfo"
  L9_1 = A1_1
  L10_1 = A2_1
  L11_1 = A3_1
  L12_1 = A4_1
  L13_1 = A5_1
  L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  if A6_1 then
    L7_1 = _UPVALUE1_.logtable
    L8_1 = A6_1
    L9_1 = true
    L7_1(L8_1, L9_1)
  end
  L7_1 = {}
  L7_1.ip = A1_1
  L7_1.port = A2_1
  L7_1.mapId = A3_1
  L7_1.ds_token = A4_1
  L7_1.domain = A5_1
  L7_1.dsIpList = A6_1
  A0_1._startMatchInfo = L7_1
end

-- Original source =?, lines 1721-1724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetStartMatchInfo]
MatchServer.GetStartMatchInfo = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetStartMatchInfo"
  L1_1(L2_1)
  L1_1 = A0_1._startMatchInfo
  return L1_1
end

-- Original source =?, lines 1728-1733.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GotoInGame]
MatchServer.GotoInGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GotoInGame"
  L1_1(L2_1)
  L1_1 = A0_1.Events
  L1_1 = L1_1.evtMatchReport
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = "PointReport"
  L4_1 = {}
  L4_1.Match = "GotoInGame"
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1._SetMatchState
  L3_1 = _UPVALUE1_.InGame
  L1_1(L2_1, L3_1)
  L1_1 = A0_1.Events
  L1_1 = L1_1.evtGotoInGame
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = A0_1.dsMapId
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1735-1749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:StartRoomMatching]
MatchServer.StartRoomMatching = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "MatchServer:StartRoomMatching"
  L1_1(L2_1)
  L1_1 = A0_1.Events
  L1_1 = L1_1.evtMatchReport
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = "PointReport"
  L4_1 = {}
  L4_1.Match = "StartRoomMatching"
  L1_1(L2_1, L3_1, L4_1)
  L2_1 = A0_1
  L1_1 = A0_1._SetMatchState
  L3_1 = _UPVALUE1_.Matching
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE2_.Server
  L1_1 = L1_1.RoomServer
  L2_1 = L1_1
  L1_1 = L1_1.GetIsInRoom
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE2_.Server
    L1_1 = L1_1.RoomServer
    L2_1 = L1_1
    L1_1 = L1_1.GetRoomMode
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.map_id
    L2_1 = _UPVALUE2_.Module
    L2_1 = L2_1.LitePackage
    L3_1 = L2_1
    L2_1 = L2_1.MountMapPakByMapId
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = _ENV
    L3_1 = "MatchServer:StartRoomMatching Module.LitePackage:MountMapPakByMapId(mapId):"
    L4_1 = _UPVALUE2_.tostring
    L5_1 = L1_1
    L4_1 = L4_1(L5_1)
    L3_1 = L3_1 .. L4_1
    L2_1(L3_1)
  end
  L1_1 = _UPVALUE3_.StartMatchCheck
  L2_1 = _UPVALUE2_.GetWorld
  L2_1 = L2_1()
  L3_1 = 999
  L4_1 = "QStage_999_1"
  L5_1 = 1
  L6_1 = "NONE"
  L7_1 = _UPVALUE2_.Server
  L7_1 = L7_1.AccountServer
  L8_1 = L7_1
  L7_1 = L7_1.IsInRoom
  L7_1, L8_1 = L7_1(L8_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  A0_1.UseSeamlessTravel = L1_1
end

-- Original source =?, lines 1751-1761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:UpdateSeamlessTravel]
MatchServer.UpdateSeamlessTravel = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = _ENV
  L2_1 = "MatchServer:UpdateSeamlessTravel"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.RoomServer
  L2_1 = L1_1
  L1_1 = L1_1.GetIsInRoom
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.RoomServer
    L2_1 = L1_1
    L1_1 = L1_1.GetRoomMode
    L1_1 = L1_1(L2_1)
    L1_1 = L1_1.map_id
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.LitePackage
    L3_1 = L2_1
    L2_1 = L2_1.MountMapPakByMapId
    L4_1 = L1_1
    L2_1(L3_1, L4_1)
    L2_1 = _ENV
    L3_1 = "MatchServer:UpdateSeamlessTravel Module.LitePackage:MountMapPakByMapId(mapId):"
    L4_1 = _UPVALUE1_.tostring
    L5_1 = L1_1
    L4_1 = L4_1(L5_1)
    L3_1 = L3_1 .. L4_1
    L2_1(L3_1)
  end
  L1_1 = _UPVALUE2_.StartMatchCheck
  L2_1 = _UPVALUE1_.GetWorld
  L2_1 = L2_1()
  L3_1 = 999
  L4_1 = "QStage_999_1"
  L5_1 = 1
  L6_1 = "NONE"
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.AccountServer
  L8_1 = L7_1
  L7_1 = L7_1.IsInRoom
  L7_1, L8_1 = L7_1(L8_1)
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  A0_1.UseSeamlessTravel = L1_1
end

-- Original source =?, lines 1764-1803.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:StartMatching]
MatchServer.StartMatching = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = A0_1._checkStateTimer
  if L2_1 then
    L2_1 = A0_1._checkStateTimer
    L3_1 = L2_1
    L2_1 = L2_1.Stop
    L2_1(L3_1)
    A0_1._checkStateTimer = nil
  end
  L2_1 = GetCVarDisableDeviceSeamless
  L2_1 = L2_1()
  L2_1 = 0 < L2_1
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.GuideServer
  L4_1 = L3_1
  L3_1 = L3_1.IsNewPlayerMatchFinished
  L3_1 = L3_1(L4_1)
  if L2_1 and L3_1 then
    L4_1 = _UPVALUE1_.UKismetSystemLibrary
    L4_1 = L4_1.ExecuteConsoleCommand
    L5_1 = _UPVALUE1_.GetGameInstance
    L5_1 = L5_1()
    L6_1 = "Game.ForceSetSeamlessType 2"
    L7_1 = nil
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = _UPVALUE1_.Server
    L4_1 = L4_1.AccountServer
    L5_1 = L4_1
    L4_1 = L4_1.IsInRoom
    L4_1 = L4_1(L5_1)
    L6_1 = A0_1
    L5_1 = A0_1.GetMatchModeInfo
    L5_1 = L5_1(L6_1)
    if L5_1 then
      L6_1 = L5_1.game_rule
      L7_1 = _UPVALUE1_.MatchGameRule
      L7_1 = L7_1.ArenaGameRule
      if L6_1 ~= L7_1 and not L4_1 then
        L6_1 = _UPVALUE1_.UKismetSystemLibrary
        L6_1 = L6_1.ExecuteConsoleCommand
        L7_1 = _UPVALUE1_.GetGameInstance
        L7_1 = L7_1()
        L8_1 = "r.Loading.EnableSOLMapEntryLoading 1"
        L9_1 = nil
        L6_1(L7_1, L8_1, L9_1)
    end
    else
      L6_1 = _UPVALUE1_.UKismetSystemLibrary
      L6_1 = L6_1.ExecuteConsoleCommand
      L7_1 = _UPVALUE1_.GetGameInstance
      L7_1 = L7_1()
      L8_1 = "r.Loading.EnableSOLMapEntryLoading 0"
      L9_1 = nil
      L6_1(L7_1, L8_1, L9_1)
    end
  else
    L4_1 = _UPVALUE1_.UKismetSystemLibrary
    L4_1 = L4_1.ExecuteConsoleCommand
    L5_1 = _UPVALUE1_.GetGameInstance
    L5_1 = L5_1()
    L6_1 = "Game.ForceSetSeamlessType 0"
    L7_1 = nil
    L4_1(L5_1, L6_1, L7_1)
  end
  L4_1 = A0_1.Events
  L4_1 = L4_1.evtMatchReport
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = "PointReport"
  L7_1 = {}
  L7_1.Match = "StartMatching"
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE2_
  L5_1 = "MatchServer:StartMatching"
  L4_1(L5_1)
  L5_1 = A0_1
  L4_1 = A0_1._SetMatchState
  L6_1 = _UPVALUE3_.Matching
  L4_1(L5_1, L6_1)
  L4_1 = A0_1.Events
  L4_1 = L4_1.evtStartMatching
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = A0_1.dsMapId
  L4_1(L5_1, L6_1)
  L4_1 = StartMatchCheck
  L5_1 = _UPVALUE1_.GetWorld
  L5_1 = L5_1()
  L6_1 = 999
  L7_1 = "QStage_999_1"
  L8_1 = 1
  L9_1 = _UPVALUE1_.Server
  L9_1 = L9_1.GameModeServer
  L10_1 = L9_1
  L9_1 = L9_1.GetLevelName
  L9_1 = L9_1(L10_1)
  L10_1 = _UPVALUE1_.Server
  L10_1 = L10_1.AccountServer
  L11_1 = L10_1
  L10_1 = L10_1.IsInRoom
  L10_1, L11_1 = L10_1(L11_1)
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  A0_1.UseSeamlessTravel = L4_1
  L4_1 = A0_1.Events
  L4_1 = L4_1.evtSeamlessStartMatchSucceed
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = 1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 1806-1824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:EndMatching]
MatchServer.EndMatching = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A0_1._matchCheckTimer
  if L2_1 then
    L2_1 = _ENV
    L3_1 = "MatchServer:EndMatching _matchCheckTimerStop"
    L2_1(L3_1)
    L2_1 = A0_1._matchCheckTimer
    L3_1 = L2_1
    L2_1 = L2_1.Stop
    L2_1(L3_1)
  end
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtMatchReport
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = "PointReport"
  L5_1 = {}
  L5_1.Match = "EndMatching"
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_
  L3_1 = "MatchServer:EndMatching"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1._SetMatchState
    L4_1 = _UPVALUE2_.WaitForGotoGame
    L2_1(L3_1, L4_1)
  else
    L3_1 = A0_1
    L2_1 = A0_1._SetMatchState
    L4_1 = _UPVALUE2_.InIdle
    L2_1(L3_1, L4_1)
  end
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtEndMatching
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L2_1(L3_1)
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtSeamlessStartMatchCanceled
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = 1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1826-1829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetMatchState]
MatchServer.GetMatchState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetMatchState"
  L3_1 = _UPVALUE1_
  L4_1 = A0_1._matchingState
  L3_1, L4_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = A0_1._matchingState
  return L1_1
end

-- Original source =?, lines 1831-1834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetIsInGame]
MatchServer.GetIsInGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetIsInGame"
  L3_1 = A0_1._matchingState
  L4_1 = _UPVALUE1_.InGame
  L3_1 = L3_1 == L4_1
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._matchingState
  L2_1 = _UPVALUE1_.InGame
  L1_1 = L1_1 == L2_1
  return L1_1
end

-- Original source =?, lines 1837-1842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetIsMatching]
MatchServer.GetIsMatching = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if not A1_1 then
    L2_1 = _ENV
    L3_1 = "MatchServer:GetIsMatching"
    L4_1 = A0_1._matchingState
    L5_1 = _UPVALUE1_.Matching
    L4_1 = L4_1 == L5_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = A0_1._matchingState
  L3_1 = _UPVALUE1_.Matching
  L2_1 = L2_1 == L3_1
  return L2_1
end

-- Original source =?, lines 1844-1847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetIsIdle]
MatchServer.GetIsIdle = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetIsIdle"
  L3_1 = A0_1._matchingState
  L4_1 = _UPVALUE1_.InIdle
  L3_1 = L3_1 == L4_1
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._matchingState
  L2_1 = _UPVALUE1_.InIdle
  L1_1 = L1_1 == L2_1
  return L1_1
end

-- Original source =?, lines 1849-1852.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetIsWaitForGotoGame]
MatchServer.GetIsWaitForGotoGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetIsWaitForGotoGame"
  L3_1 = A0_1._matchingState
  L4_1 = _UPVALUE1_.WaitForGotoGame
  L3_1 = L3_1 == L4_1
  L1_1(L2_1, L3_1)
  L1_1 = A0_1._matchingState
  L2_1 = _UPVALUE1_.WaitForGotoGame
  L1_1 = L1_1 == L2_1
  return L1_1
end

-- Original source =?, lines 1855-1870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetIsReadytoGo]
MatchServer.GetIsReadytoGo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckIsInFrontEnd
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = Server
  L1_1 = L1_1.MatchServer
  L2_1 = L1_1
  L1_1 = L1_1.GetIsWaitForGotoGame
  L1_1 = L1_1(L2_1)
  L2_1 = Server
  L2_1 = L2_1.MatchServer
  L3_1 = L2_1
  L2_1 = L2_1.GetIsMatching
  L2_1 = L2_1(L3_1)
  L3_1 = Server
  L3_1 = L3_1.TeamServer
  L4_1 = L3_1
  L3_1 = L3_1.IsInTeam
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = Server
    L3_1 = L3_1.TeamServer
    L4_1 = L3_1
    L3_1 = L3_1.IsReady
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = Server
      L3_1 = L3_1.TeamServer
      L4_1 = L3_1
      L3_1 = L3_1.IsMember
      L3_1 = L3_1(L4_1)
    end
  end
  L4_1 = _UPVALUE1_
  L5_1 = "MatchServer:GetIsReadytoGo"
  L6_1 = "isWaitForGotoGame"
  L7_1 = L1_1
  L8_1 = "isMatching"
  L9_1 = L2_1
  L10_1 = "isReady"
  L11_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
  L4_1 = 0
  if L1_1 or L2_1 then
    L4_1 = 1
  elseif L3_1 then
    L4_1 = 2
  end
  L5_1 = L1_1 or L5_1
  L5_1 = L2_1 or L5_1
  if not L1_1 and not L2_1 then
    L5_1 = L3_1
  end
  L6_1 = L4_1
  return L5_1, L6_1
end

-- Original source =?, lines 1872-1877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_SetMatchState]
MatchServer.SetMatchState__L1872_1877 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "MatchServer:_SetMatchState"
  L4_1 = _UPVALUE1_
  L5_1 = A1_1
  L4_1, L5_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1)
  A0_1._matchingState = A1_1
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtMatchStateChanged
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L3_1 = A0_1
  L2_1 = A0_1._OnMatchStateChange
  L2_1(L3_1)
end

-- Original source =?, lines 1879-1881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:LogMatchState]
MatchServer.LogMatchState = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "MatchServer:LogMatchState"
  L3_1 = A0_1._matchingState
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1883-1890.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_SetIsMatching]
MatchServer.SetIsMatching = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:_SetIsMatching"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if A1_1 then
    L3_1 = A0_1
    L2_1 = A0_1.StartMatching
    L2_1(L3_1)
  else
    L3_1 = A0_1
    L2_1 = A0_1.EndMatching
    L2_1(L3_1)
  end
end

-- Original source =?, lines 1892-1931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ReqReconnectMatch]
MatchServer.ReqReconnectMatch = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = _ENV
  L4_1 = "MatchServer:ReqReconnectMatch"
  L5_1 = A1_1
  L3_1(L4_1, L5_1)

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = A0_2
      L1_2(L2_2)
      L1_2 = A0_2.result
      if L1_2 == 0 then
        L1_2 = _UPVALUE1_.SetEnableEncryptionBits
        L2_2 = A0_2.enc_flag
        L1_2(L2_2)
        L1_2 = _UPVALUE2_.IsHD
        L1_2 = L1_2()
        if L1_2 then
          L1_2 = _ENV
          L2_2 = "[xxww] uclass_enc_value isHD"
          L1_2(L2_2)
          if A0_2 then
            L1_2 = A0_2.uclass_enc_value
            if L1_2 then
              L1_2 = A0_2.uclass_enc_value
              L2_2 = _ENV
              L3_2 = _UPVALUE2_.string
              L3_2 = L3_2.format
              L4_2 = "[xxww] uclass_enc_value is :%d"
              L5_2 = A0_2.uclass_enc_value
              L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2, L5_2)
              L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
              if L1_2 == 0 then
                L2_2 = _ENV
                L3_2 = "[xxww] uclass_enc_value is 0 ,do nothing"
                L2_2(L3_2)
              else
                L2_2 = _UPVALUE4_.GetAntiCheatUClassEncryptedValue
                L2_2 = L2_2()
                if L2_2 then
                  L3_2 = _ENV
                  L4_2 = "[xxww] GetAntiCheatUClassEncryptedValue is true ,do nothing"
                  L3_2(L4_2)
                else
                  L3_2 = _UPVALUE2_.import
                  L4_2 = "KismetSystemLibrary"
                  L3_2 = L3_2(L4_2)
                  L4_2 = "r.Enc.DFFrameEnable "
                  L5_2 = L1_2
                  L4_2 = L4_2 .. L5_2
                  L5_2 = L3_2.ExecuteConsoleCommand
                  L6_2 = _UPVALUE2_.GetGameInstance
                  L6_2 = L6_2()
                  L7_2 = L4_2
                  L8_2 = nil
                  L5_2(L6_2, L7_2, L8_2)
                  L5_2 = _ENV
                  L6_2 = "[xxww] uclass_enc_value do success"
                  L5_2(L6_2)
                end
              end
            end
          end
        end
      end
    end
  end

  L4_1 = _UPVALUE2_.pb
  L4_1 = L4_1.CSMatchRoomReconnectReq
  L5_1 = L4_1
  L4_1 = L4_1.New
  L4_1 = L4_1(L5_1)
  L4_1.is_reconnect = A1_1
  L4_1.room_id = 0
  L6_1 = L4_1
  L5_1 = L4_1.Request
  L7_1 = L3_1
  L8_1 = {}
  L8_1.bHighFrequency = true
  L5_1(L6_1, L7_1, L8_1)
end

-- Original source =?, lines 1933-1961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ReqReconnectPickHeroStage]
MatchServer.ReqReconnectPickHeroStage = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:ReqReconnectPickHeroStage"
  L1_1(L2_1)

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L1_2 = _ENV
    L2_2 = "MatchServer:ReqReconnectPickHeroStage CSStateGetInfoRes"
    L3_2 = A0_2.result
    L1_2(L2_2, L3_2)
    L1_2 = _UPVALUE1_.logtable
    L2_2 = A0_2
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.DsRoomID
      
      function L2_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
        L1_3 = _ENV
        L2_3 = "MatchServer:ReqReconnectPickHeroStage fOnCSMatchRoomPickStageReconnectRes"
        L3_3 = A0_3.result
        L1_3(L2_3, L3_3)
        L1_3 = A0_3.result
        if L1_3 == 0 then
          L1_3 = _UPVALUE2_.StartMatchCheck
          L2_3 = _UPVALUE3_.GetWorld
          L2_3 = L2_3()
          L3_3 = 999
          L4_3 = "QStage_999_1"
          L5_3 = 1
          L6_3 = _UPVALUE3_.Server
          L6_3 = L6_3.GameModeServer
          L7_3 = L6_3
          L6_3 = L6_3.GetLevelName
          L6_3 = L6_3(L7_3)
          L7_3 = _UPVALUE3_.Server
          L7_3 = L7_3.AccountServer
          L8_3 = L7_3
          L7_3 = L7_3.IsInRoom
          L7_3, L8_3 = L7_3(L8_3)
          L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
          A0_1.UseSeamlessTravel = L1_3
          L1_3 = A0_1
          L2_3 = L1_3
          L1_3 = L1_3.SetDsRoomId
          L3_3 = A0_3.ds_room_id
          L1_3(L2_3, L3_3)
          L1_3 = A0_1
          L2_3 = L1_3
          L1_3 = L1_3.SetDsTeamId
          L3_3 = A0_3.team_id
          L1_3(L2_3, L3_3)
          L1_3 = A0_1
          L2_3 = L1_3
          L1_3 = L1_3._ProcessSeamlessEntry
          L3_3 = A0_3
          L4_3 = true
          L1_3(L2_3, L3_3, L4_3)
        end
      end
      
      L3_2 = _UPVALUE1_.pb
      L3_2 = L3_2.CSMatchRoomPickStageReconnectReq
      L4_2 = L3_2
      L3_2 = L3_2.New
      L3_2 = L3_2(L4_2)
      L3_2.ds_room_id = L1_2
      L5_2 = L3_2
      L4_2 = L3_2.Request
      L6_2 = L2_2
      L4_2(L5_2, L6_2)
    end
  end

  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.AccountServer
  L3_1 = L2_1
  L2_1 = L2_1.GetStateInfo
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1963-2415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_ProcessSeamlessEntry]
MatchServer.ProcessSeamlessEntry = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
  L4_1 = A0_1._matchCheckTimer
  if L4_1 then
    L4_1 = _ENV
    L5_1 = "匹配成功 _matchCheckTimerStop"
    L4_1(L5_1)
    L4_1 = A0_1._matchCheckTimer
    L5_1 = L4_1
    L4_1 = L4_1.Stop
    L4_1(L5_1)
  end
  L5_1 = A0_1
  L4_1 = A0_1.ClearBlackIpList
  L4_1(L5_1)
  L4_1 = _UPVALUE1_
  L5_1 = "MatchServer:_OnCSPrepareJoinMatchNtf"
  L6_1 = "selfId"
  L7_1 = _UPVALUE2_.Server
  L7_1 = L7_1.AccountServer
  L8_1 = L7_1
  L7_1 = L7_1.GetPlayerId
  L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1 = L7_1(L8_1)
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
  L4_1 = _UPVALUE3_
  L5_1 = "MatchServer:收到了PrepareJoinMatch"
  L4_1(L5_1)
  L4_1 = A0_1.Events
  L4_1 = L4_1.evtMatchReport
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = "PointReport"
  L7_1 = {}
  L7_1.Match = "PreparePlayerJoinMatch"
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = _UPVALUE2_.logtable
  L5_1 = A1_1
  L4_1(L5_1)
  L4_1 = A1_1.ds_room_id
  A0_1.DSRoomIDForSync = L4_1
  L4_1 = _ENV
  L5_1 = "[SyncMapSign] _OnCSPrepareJoinMatchNtf, DSRoomIDForSync="
  L6_1 = A0_1.DSRoomIDForSync
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE4_
  L4_1 = L4_1()
  L5_1 = A1_1.ds_room_id
  L4_1.ds_room_id = L5_1
  L5_1 = A1_1.time_stamp
  L4_1.time_stamp = L5_1
  L5_1 = A1_1.player_id
  L4_1.player_id = L5_1
  L5_1 = A1_1.team_id
  L4_1.team_id = L5_1
  L5_1 = A1_1.random_seed
  L4_1.random_seed = L5_1
  L5_1 = A1_1.player_idx
  L4_1.player_idx = L5_1
  L5_1 = A1_1.spawn_point_config_id
  L4_1.spawn_point_config_id = L5_1
  L5_1 = _UPVALUE2_.Server
  L5_1 = L5_1.GameModeServer
  L6_1 = L5_1
  L5_1 = L5_1.GetMainMode
  L5_1 = L5_1(L6_1)
  L4_1.MainMode = L5_1
  L5_1 = _UPVALUE2_.Server
  L5_1 = L5_1.GameModeServer
  L6_1 = L5_1
  L5_1 = L5_1.GetSubMode
  L5_1 = L5_1(L6_1)
  L4_1.SubMode = L5_1
  L5_1 = A1_1.tod_weather_id
  if L5_1 then
    L5_1 = A1_1.tod_weather_id
    L4_1.tod_weather_id = L5_1
    L5_1 = _ENV
    L6_1 = "[UDFMTODSubSystem] MatchServer:OnCSPrepareJoinMatchNtf, tod_weather_id="
    L7_1 = A1_1.tod_weather_id
    L5_1(L6_1, L7_1)
  else
    L5_1 = _UPVALUE3_
    L6_1 = "[UDFMTODSubSystem] MatchServer:OnCSPrepareJoinMatchNtf tod_weather_id null"
    L5_1(L6_1)
  end
  L5_1 = L4_1.TeamMemberIds
  L6_1 = _UPVALUE2_.import
  L7_1 = "FontStyleRuntimeManager"
  L6_1 = L6_1(L7_1)
  L6_1 = L6_1.Get
  L6_1 = L6_1()
  L7_1 = {}
  L8_1 = "Body2_24pt"
  L9_1 = "Body0_20pt"
  L10_1 = "Body4_28pt"
  L11_1 = "Header4_32pt"
  L7_1[1] = L8_1
  L7_1[2] = L9_1
  L7_1[3] = L10_1
  L7_1[4] = L11_1
  L8_1 = 0
  L9_1 = {}
  A0_1.dsPlayerNames = L9_1
  L9_1 = _UPVALUE2_.ipairs
  L10_1 = A1_1.room_member_infos
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = _UPVALUE5_
    L14_1 = L14_1()
    L15_1 = L13_1.player_id
    L14_1.PlayerUin = L15_1
    L15_1 = L13_1.team_id
    L14_1.TeamId = L15_1
    L15_1 = L13_1.player_idx
    L14_1.PlayerIdx = L15_1
    L15_1 = L13_1.spawn_point_team_types
    if L15_1 then
      L15_1 = L13_1.spawn_point_team_types
      L15_1 = #L15_1
      if 0 < L15_1 then
        L15_1 = L13_1.spawn_point_team_types
        L15_1 = L15_1[1]
        if L15_1 then
          L16_1 = _UPVALUE2_.type
          L17_1 = L15_1
          L16_1 = L16_1(L17_1)
          if L16_1 == "number" then
            L14_1.TeamType = L15_1
        end
        else
          L14_1.TeamType = -1
        end
    end
    else
      L14_1.TeamType = -1
    end
    L16_1 = L5_1
    L15_1 = L5_1.Add
    L17_1 = L14_1
    L15_1(L16_1, L17_1)
    L15_1 = L13_1.player_id
    L16_1 = A1_1.player_id
    if L15_1 == L16_1 then
      L16_1 = A0_1
      L15_1 = A0_1.SetCampId
      L17_1 = L13_1.camp
      L15_1(L16_1, L17_1)
      L15_1 = A0_1.Events
      L15_1 = L15_1.evtMatchCampUpdate
      L16_1 = L15_1
      L15_1 = L15_1.Invoke
      L17_1 = L13_1.camp
      L15_1(L16_1, L17_1)
    end
    L15_1 = L13_1.team_id
    L16_1 = A1_1.team_id
    if L15_1 == L16_1 then
      L8_1 = L8_1 + 1
    end
    L15_1 = L13_1.nick_name
    if L15_1 then
      L15_1 = L13_1.nick_name
      if L15_1 ~= "" and L6_1 then
        L15_1 = _UPVALUE2_.ipairs
        L16_1 = L7_1
        L15_1, L16_1, L17_1 = L15_1(L16_1)
        for L18_1, L19_1 in L15_1, L16_1, L17_1 do
          L21_1 = L6_1
          L20_1 = L6_1.WarmupText
          L22_1 = L19_1
          L23_1 = L13_1.nick_name
          L20_1(L21_1, L22_1, L23_1)
        end
      end
    end
    L15_1 = A0_1.dsPlayerNames
    L16_1 = _UPVALUE6_.GetOverInt64String
    L17_1 = L13_1.player_id
    L16_1 = L16_1(L17_1)
    L17_1 = L13_1.nick_name
    L15_1[L16_1] = L17_1
  end
  L4_1.TeamMemberIds = L5_1
  L9_1 = _UPVALUE2_.ipairs
  L10_1 = A1_1.box_event
  L9_1, L10_1, L11_1 = L9_1(L10_1)
  for L12_1, L13_1 in L9_1, L10_1, L11_1 do
    L14_1 = L4_1.MandelSpawnerIDArray
    L15_1 = L14_1
    L14_1 = L14_1.Add
    L16_1 = L13_1
    L14_1(L15_1, L16_1)
  end
  L9_1 = A1_1.match_mode_id
  if L9_1 then
    L9_1 = A0_1.Events
    L9_1 = L9_1.evtMatchIdUpdate
    L10_1 = L9_1
    L9_1 = L9_1.Invoke
    L11_1 = A1_1
    L9_1(L10_1, L11_1)
  end
  L10_1 = A0_1
  L9_1 = A0_1.SetDsRoomId
  L11_1 = A1_1.ds_room_id
  L9_1(L10_1, L11_1)
  L10_1 = A0_1
  L9_1 = A0_1.SetDsTeamId
  L11_1 = A1_1.team_id
  L9_1(L10_1, L11_1)
  L10_1 = A0_1
  L9_1 = A0_1.SetMatchId
  L11_1 = A1_1.match_mode_id
  L9_1(L10_1, L11_1)
  L10_1 = A0_1
  L9_1 = A0_1.SetBossType
  L11_1 = A1_1.team_reborn_boss_type
  L9_1(L10_1, L11_1)
  L10_1 = A0_1
  L9_1 = A0_1.SetDsTeamNum
  L11_1 = L8_1
  L9_1(L10_1, L11_1)
  L10_1 = A0_1
  L9_1 = A0_1.SetPrepareJoinMatchNtf
  L11_1 = A1_1
  L9_1(L10_1, L11_1)
  L10_1 = A0_1
  L9_1 = A0_1.SetRoomMemberInfos
  L11_1 = A1_1.room_member_infos
  L9_1(L10_1, L11_1)
  L9_1 = _UPVALUE2_.IsInEditor
  L9_1 = L9_1()
  if not L9_1 then
    L9_1 = _UPVALUE2_.Timer
    L9_1 = L9_1.CancelDelay
    L10_1 = A0_1._callNumeralDelayHandle
    L9_1(L10_1)
    L9_1 = _UPVALUE2_.Timer
    L9_1 = L9_1.DelayCall
    L10_1 = 180
    L11_1 = A0_1.ReqMatchRoomCheckCallNumeral
    L12_1 = A0_1
    L13_1 = A0_1._prepareJoinMatchNtf
    L14_1 = A1_1.ds_room_id
    L15_1 = 2
    L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
    A0_1._callNumeralDelayHandle = L9_1
  end
  L9_1 = A0_1.Events
  L9_1 = L9_1.evtPrepareJoinMatch
  L10_1 = L9_1
  L9_1 = L9_1.Invoke
  L11_1 = A1_1.ds_room_id
  L12_1 = A1_1.team_id
  L9_1(L10_1, L11_1, L12_1)
  L9_1 = _UPVALUE3_
  L10_1 = "MatchServer:OnCSPrepareJoinMatchNtf() 房间号"
  L11_1 = A1_1.ds_room_id
  L12_1 = ",拉起时间:"
  L13_1 = A1_1.time_stamp
  L14_1 = ",player_id:"
  L15_1 = A1_1.player_id
  L16_1 = ",team_id:"
  L17_1 = A1_1.team_id
  L18_1 = ",random_seed:"
  L19_1 = A1_1.random_seed
  L20_1 = ",course_id:"
  L21_1 = A1_1.iris_event_course_id
  L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1)
  L9_1 = _UPVALUE2_.slua
  L9_1 = L9_1.Array
  L10_1 = _UPVALUE7_.Str
  L9_1 = L9_1(L10_1)
  L10_1 = _UPVALUE2_.slua
  L10_1 = L10_1.Array
  L11_1 = _UPVALUE7_.UInt64
  L10_1 = L10_1(L11_1)
  L11_1 = _UPVALUE2_.ipairs
  L12_1 = A1_1.iris_event_ids
  L11_1, L12_1, L13_1 = L11_1(L12_1)
  for L14_1, L15_1 in L11_1, L12_1, L13_1 do
    L16_1 = _UPVALUE6_.GetUInt64String
    L17_1 = L15_1
    L16_1 = L16_1(L17_1)
    L17_1 = _UPVALUE3_
    L18_1 = "MatchServer:OnCSPrepareJoinMatchNtf() iris_event_id:"
    L19_1 = L16_1
    L17_1(L18_1, L19_1)
    L18_1 = L9_1
    L17_1 = L9_1.Add
    L19_1 = L16_1
    L17_1(L18_1, L19_1)
    L18_1 = L10_1
    L17_1 = L10_1.Add
    L19_1 = L15_1
    L17_1(L18_1, L19_1)
  end
  L4_1.EventIds = L10_1
  L11_1 = _UPVALUE2_.GetWorld
  L11_1 = L11_1()
  L12_1 = false
  if L11_1 then
    L14_1 = L11_1
    L13_1 = L11_1.K2_GetWorldSettings
    L13_1 = L13_1(L14_1)
    if L13_1 then
      L14_1 = _UPVALUE3_
      L15_1 = "MatchServer:OnCSPrepareJoinMatchNtf()"
      L16_1 = "EnableSeamlessTravel"
      L17_1 = L13_1.EnableSeamlessTravel
      L18_1 = "UseSeamlessTravel"
      L19_1 = A0_1.UseSeamlessTravel
      L14_1(L15_1, L16_1, L17_1, L18_1, L19_1)
      L14_1 = L13_1.EnableSeamlessTravel
      L12_1 = L14_1 or L12_1
      if L14_1 then
        L12_1 = A0_1.UseSeamlessTravel
      end
    end
  end
  A0_1._bSeamlessEntryPromiseCall = false
  A0_1._bSeamlessEntrySquadPickFinish = false
  L13_1 = _UPVALUE3_
  L14_1 = "MatchServer:OnCSPrepareJoinMatchNtf(), set _bSeamlessEntryPromiseCall:"
  L15_1 = A0_1._bSeamlessEntryPromiseCall
  L16_1 = ", set _bSeamlessEntrySquadPickFinish:"
  L17_1 = A0_1._bSeamlessEntrySquadPickFinish
  L13_1(L14_1, L15_1, L16_1, L17_1)
  L13_1 = A0_1._matchModeInfo
  if L13_1 then
    L13_1 = A0_1._matchModeInfo
    L13_1 = L13_1.game_mode
    L14_1 = _UPVALUE2_.MatchGameMode
    L14_1 = L14_1.BlackHawkDown
    if L13_1 == L14_1 then
      goto lbl_334
    end
  end
  L13_1 = _UPVALUE2_.Server
  L13_1 = L13_1.GameModeServer
  L14_1 = L13_1
  L13_1 = L13_1.GetMapID
  L13_1 = L13_1(L14_1)
  L14_1 = _UPVALUE8_
  L15_1 = L14_1
  L14_1 = L14_1.Get
  L16_1 = _UPVALUE2_.GetWorld
  L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1 = L16_1()
  L14_1 = L14_1(L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
  L15_1 = L13_1 or L15_1
  if not L13_1 then
    L15_1 = 0
  end
  L14_1.CurrentEnterMapID = L15_1
  L15_1 = A0_1
  L14_1 = A0_1.RequestAcceptedQuests
  L14_1(L15_1)
  L15_1 = A0_1
  L14_1 = A0_1.RequestAcceptedActivity
  L14_1(L15_1)
  L15_1 = A0_1
  L14_1 = A0_1.GetAllKeys
  L14_1(L15_1)
  ::lbl_334::
  L13_1 = _UPVALUE2_.Server
  L13_1 = L13_1.MatchServer
  L14_1 = L13_1
  L13_1 = L13_1.EndMatching
  L15_1 = true
  L13_1(L14_1, L15_1)
  L13_1 = A0_1._matchModeInfo
  if L13_1 then
    L13_1 = A0_1._matchModeInfo
    L13_1 = L13_1.game_mode
    L14_1 = _UPVALUE2_.MatchGameMode
    L14_1 = L14_1.BlackHawkDown
    if L13_1 == L14_1 then
      L13_1 = _UPVALUE3_
      L14_1 = "MatchServer:_ProcessSeamlessEntry BHD mode return loadLevel，LoadGameplayConfig，UI等操作"
      L13_1(L14_1)
      return
    end
  end
  L13_1 = _UPVALUE2_.Promise
  L14_1 = L13_1
  L13_1 = L13_1.NewIns

  function L15_1()
    local L0_2, L1_2
  end

  L13_1 = L13_1(L14_1, L15_1)
  L15_1 = L13_1
  L14_1 = L13_1.Then

  function L16_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "MatchServer:_OnCSPrepareJoinMatchNtf gameplayConfigLevelLoadPromise"
    L1_2(L2_2)
    L1_2 = _UPVALUE1_.Promise
    L2_2 = L1_2
    L1_2 = L1_2.NewIns
    
    function L3_2()
      local L0_3, L1_3
    end
    
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.Then
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = _UPVALUE0_.UE
      L0_3 = L0_3.HUDStateManager
      L0_3 = L0_3.Get
      L1_3 = _UPVALUE0_.GetWorld
      L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3 = L1_3()
      L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
      L2_3 = L0_3
      L1_3 = L0_3.AddState
      L3_3 = _UPVALUE0_.UE
      L3_3 = L3_3.GameHUDSate
      L3_3 = L3_3.GHS_GlobalHideAllHUD
      L4_3 = false
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = _ENV
      L2_3 = "MatchServer:_OnCSPrepareJoinMatchNtf seamlessEntryPromise"
      L1_3(L2_3)
      L1_3 = _UPVALUE2_
      if L1_3 then
        L1_3 = _UPVALUE0_.Server
        L1_3 = L1_3.GuideServer
        L2_3 = L1_3
        L1_3 = L1_3.GetMatchCount
        L3_3 = _UPVALUE0_.MatchGameRule
        L3_3 = L3_3.SOLGameRule
        L1_3 = L1_3(L2_3, L3_3)
        L2_3 = _UPVALUE3_
        L3_3 = L2_3
        L2_3 = L2_3.Get
        L4_3 = _UPVALUE0_.GetWorld
        L4_3, L5_3, L6_3, L7_3 = L4_3()
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
        L2_3.CurrentPlayedMatchNum = L1_3
        L2_3 = _UPVALUE3_
        L3_3 = L2_3
        L2_3 = L2_3.Get
        L4_3 = _UPVALUE0_.GetWorld
        L4_3, L5_3, L6_3, L7_3 = L4_3()
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
        L2_3 = L2_3.bCanUseSeamlessTravelAfterLoadGameplayConfig
        A0_1.UseSeamlessTravel = L2_3
        L2_3 = _UPVALUE3_.EnableNewSeamlessTravel
        L2_3 = L2_3()
        if L2_3 then
          L2_3 = _UPVALUE5_.ReadyToGame
          L3_3 = _UPVALUE0_.GetWorld
          L3_3 = L3_3()
          L4_3 = 999
          L5_3 = "QStage_999_1"
          L6_3 = 3
          L2_3(L3_3, L4_3, L5_3, L6_3)
        else
          L2_3 = _UPVALUE5_.RealMatchSucceed
          L3_3 = _UPVALUE0_.GetWorld
          L3_3 = L3_3()
          L4_3 = 999
          L5_3 = "QStage_999_1"
          L6_3 = 3
          L2_3(L3_3, L4_3, L5_3, L6_3)
        end
        L2_3 = _UPVALUE0_.LogAnalysisTool
        L2_3 = L2_3.DoSendBeginSeamlessLog
        L2_3()
        L2_3 = A0_1.UseSeamlessTravel
        if L2_3 then
          L2_3 = _UPVALUE0_.UKismetSystemLibrary
          L2_3 = L2_3.ExecuteConsoleCommand
          L3_3 = _UPVALUE0_.GetGameInstance
          L3_3 = L3_3()
          L4_3 = "OpenWorld.PendingUnloadTimeLimit 0.01"
          L5_3 = nil
          L2_3(L3_3, L4_3, L5_3)
          L2_3 = _UPVALUE0_.Facade
          L2_3 = L2_3.LevelLoadManager
          L3_3 = L2_3
          L2_3 = L2_3.AsyncOperateStreamLevelsBySubStage
          L4_3 = _UPVALUE0_.ESubStage
          L4_3 = L4_3.HallMain
          L5_3 = false
          L6_3 = nil
          L7_3 = nil
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
          L2_3 = _UPVALUE0_.Timer
          L2_3 = L2_3.DelayCall
          L3_3 = 1
          
          function L4_3()
            local L0_4, L1_4, L2_4, L3_4
            L0_4 = _UPVALUE0_.UKismetSystemLibrary
            L0_4 = L0_4.ExecuteConsoleCommand
            L1_4 = _UPVALUE0_.GetGameInstance
            L1_4 = L1_4()
            L2_4 = "gc.ForceCollectGarbage"
            L3_4 = nil
            L0_4(L1_4, L2_4, L3_4)
          end
          
          L2_3(L3_3, L4_3)
          L2_3 = _UPVALUE0_.Timer
          L2_3 = L2_3.DelayCall
          L3_3 = 4
          
          function L4_3()
            local L0_4, L1_4, L2_4, L3_4
            L0_4 = _UPVALUE0_.UKismetSystemLibrary
            L0_4 = L0_4.ExecuteConsoleCommand
            L1_4 = _UPVALUE0_.GetGameInstance
            L1_4 = L1_4()
            L2_4 = "gc.ForceCollectGarbage"
            L3_4 = nil
            L0_4(L1_4, L2_4, L3_4)
          end
          
          L2_3(L3_3, L4_3)
        end
      end
      A0_1._bSeamlessEntryPromiseCall = true
      L1_3 = _UPVALUE6_
      L2_3 = "MatchServer:OnCSPrepareJoinMatchNtf(), set _bSeamlessEntryPromiseCall:"
      L3_3 = A0_1._bSeamlessEntryPromiseCall
      L4_3 = ", _bSeamlessEntrySquadPickFinish:"
      L5_3 = A0_1._bSeamlessEntrySquadPickFinish
      L1_3(L2_3, L3_3, L4_3, L5_3)
      L1_3 = A0_1._bSeamlessEntrySquadPickFinish
      if L1_3 then
        L1_3 = _UPVALUE3_.EnableNewSeamlessTravel
        L1_3 = L1_3()
        if L1_3 then
          L1_3 = _UPVALUE5_.NotifySeamlessGetOnReady
          L2_3 = _UPVALUE0_.GetWorld
          L2_3, L3_3, L4_3, L5_3, L6_3, L7_3 = L2_3()
          L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
          L1_3 = _ENV
          L2_3 = "MatchServer:OnCSPrepareJoinMatchNtf(), UDFMIrisEnterSubsystem.EnableNewSeamlessTravel() ,gameplayconfig finish, go to next Flow"
          L1_3(L2_3)
        else
          L1_3 = _UPVALUE3_
          L2_3 = L1_3
          L1_3 = L1_3.Get
          L3_3 = _UPVALUE0_.GetWorld
          L3_3, L4_3, L5_3, L6_3, L7_3 = L3_3()
          L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
          L2_3 = L1_3
          L1_3 = L1_3.TrySwitchNextStage
          L1_3 = L1_3(L2_3)
          L2_3 = _ENV
          L3_3 = "MatchServer:OnCSPrepareJoinMatchNtf(), TrySwitchNextStage in gameplayconfig callback, result="
          L4_3 = L1_3
          L2_3(L3_3, L4_3)
        end
        L1_3 = _UPVALUE0_.Server
        L1_3 = L1_3.MatchServer
        L1_3 = L1_3.Events
        L1_3 = L1_3.evtRealBoarding
        L2_3 = L1_3
        L1_3 = L1_3.Invoke
        L1_3(L2_3)
      end
    end
    
    L2_2(L3_2, L4_2)
    L2_2 = _UPVALUE1_.Timer
    L2_2 = L2_2.DelayCall
    L3_2 = 0.01
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = _UPVALUE0_
      L1_3 = L0_3
      L0_3 = L0_3.Resolve
      L0_3(L1_3)
      L0_3 = A0_1.Events
      L0_3 = L0_3.evtGameplayConfigLoaded
      L1_3 = L0_3
      L0_3 = L0_3.Invoke
      L0_3(L1_3)
      L0_3 = A0_2
      if L0_3 then
        L0_3 = A0_2
        L0_3()
      end
    end
    
    L2_2(L3_2, L4_2)
  end

  L14_1(L15_1, L16_1)

  function L14_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "MatchServer:_OnCSPrepareJoinMatchNtf LoadGameplayConfig"
    L1_2(L2_2)
    
    function L1_2()
      local L0_3, L1_3, L2_3
      L0_3 = _ENV
      L1_3 = "MatchServer:_OnCSPrepareJoinMatchNtf Do GameplayConfigLoadedCallback"
      L0_3(L1_3)
      L0_3 = A0_1._gameplayConfigLoadCompleteHandle
      if L0_3 then
        L0_3 = _UPVALUE2_
        L1_3 = L0_3
        L0_3 = L0_3.Get
        L2_3 = _UPVALUE3_.GetWorld
        L2_3 = L2_3()
        L0_3 = L0_3(L1_3, L2_3)
        L0_3 = L0_3.OnGameplayConfigLoadCompleteEvent
        L1_3 = L0_3
        L0_3 = L0_3.Remove
        L2_3 = A0_1._gameplayConfigLoadCompleteHandle
        L0_3 = L0_3(L1_3, L2_3)
        A0_1._gameplayConfigLoadCompleteHandle = L0_3
      end
      L0_3 = _UPVALUE3_.type
      L1_3 = A0_2
      L0_3 = L0_3(L1_3)
      L0_3 = L0_3 == "function" and L0_3
      A0_2 = L0_3
      L0_3 = _UPVALUE5_
      L1_3 = L0_3
      L0_3 = L0_3.Resolve
      L2_3 = A0_2
      L0_3(L1_3, L2_3)
    end
    
    L2_2 = _UPVALUE2_
    L3_2 = L2_2
    L2_2 = L2_2.Get
    L4_2 = _UPVALUE3_.GetWorld
    L4_2, L5_2 = L4_2()
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L2_2 = L2_2.bGameplayConfigLoadComplete
    if not L2_2 then
      L3_2 = _UPVALUE5_
      if L3_2 then
        goto lbl_22
      end
    end
    L3_2 = _ENV
    L4_2 = "MatchServer:_OnCSPrepareJoinMatchNtf GameplayConfigLoadedCallback"
    L3_2(L4_2)
    L3_2 = L1_2
    L3_2()
    goto lbl_35
    ::lbl_22::
    L3_2 = _ENV
    L4_2 = "MatchServer:_OnCSPrepareJoinMatchNtf OnGameplayConfigLoadCompleteEvent"
    L3_2(L4_2)
    L3_2 = _UPVALUE2_
    L4_2 = L3_2
    L3_2 = L3_2.Get
    L5_2 = _UPVALUE3_.GetWorld
    L5_2 = L5_2()
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = L3_2.OnGameplayConfigLoadCompleteEvent
    L4_2 = L3_2
    L3_2 = L3_2.Add
    L5_2 = L1_2
    L3_2 = L3_2(L4_2, L5_2)
    A0_1._gameplayConfigLoadCompleteHandle = L3_2
    ::lbl_35::
  end

  L15_1 = _UPVALUE2_.Server
  L15_1 = L15_1.AccountServer
  L16_1 = L15_1
  L15_1 = L15_1.IsInRoom
  L15_1 = L15_1(L16_1)
  if L15_1 then
    A2_1 = true
  end
  L15_1 = A1_1.is_observer
  if L15_1 then
    A2_1 = true
    A3_1 = true
  end
  L15_1 = _UPVALUE10_.LoadTODLevel
  L16_1 = _UPVALUE2_.GetWorld
  L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1 = L16_1()
  L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
  A0_1._fPreEnterGame = nil
  L15_1 = _UPVALUE2_.Server
  L15_1 = L15_1.AccountServer
  L16_1 = L15_1
  L15_1 = L15_1.IsInRoom
  L15_1 = L15_1(L16_1)
  A0_1._isFromRoom = L15_1
  L15_1 = _UPVALUE2_.Server
  L15_1 = L15_1.AccountServer
  L16_1 = L15_1
  L15_1 = L15_1.IsInRoom
  L15_1 = L15_1(L16_1)
  if not L15_1 then
    L15_1 = _UPVALUE2_.Facade
    L15_1 = L15_1.GameFlowManager
    L16_1 = L15_1
    L15_1 = L15_1.CheckMainFlowSOL
    L17_1 = _UPVALUE2_.Facade
    L17_1 = L17_1.GameFlowManager
    L18_1 = L17_1
    L17_1 = L17_1.GetCurrentGameFlow
    L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1 = L17_1(L18_1)
    L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1)
    if L15_1 then
      L15_1 = false
      
      function L16_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = _UPVALUE0_
        L1_2 = "MatchServer:OnCSPrepareJoinMatchNtf, PopAllUI"
        L0_2(L1_2)
        L0_2 = _UPVALUE1_.Facade
        L0_2 = L0_2.UIManager
        L1_2 = L0_2
        L0_2 = L0_2.PopAllUI
        L2_2 = true
        L3_2 = true
        L4_2 = _UPVALUE1_.MapPopAllUIReason2Str
        L4_2 = L4_2.PrepareJoinMatchNtf
        L0_2(L1_2, L2_2, L3_2, L4_2)
        L0_2 = _UPVALUE1_.Facade
        L0_2 = L0_2.UIManager
        L1_2 = L0_2
        L0_2 = L0_2.CloseAllPopUI
        L0_2(L1_2)
      end
      
      function L17_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
        L0_2 = _UPVALUE0_
        L0_2()
        L0_2 = _UPVALUE1_
        if L0_2 then
          L0_2 = _UPVALUE2_.Facade
          L0_2 = L0_2.UIManager
          L1_2 = L0_2
          L0_2 = L0_2.GetIsJumpRollbackTransition
          L0_2 = L0_2(L1_2)
          if L0_2 then
            L0_2 = _UPVALUE2_.Facade
            L0_2 = L0_2.UIManager
            L1_2 = L0_2
            L0_2 = L0_2.CommitTransition
            L2_2 = false
            L3_2 = nil
            L4_2 = nil
            L5_2 = _UPVALUE2_.ETransitionChangeReason
            L5_2 = L5_2.ProtoWaiting
            L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
            L0_2 = _UPVALUE2_.Facade
            L0_2 = L0_2.UIManager
            L1_2 = L0_2
            L0_2 = L0_2.SetIsJumpRollbackTransition
            L2_2 = false
            L0_2(L1_2, L2_2)
          end
        end
        L0_2 = _UPVALUE2_.Server
        L0_2 = L0_2.MatchServer
        L0_2 = L0_2.Events
        L0_2 = L0_2.evtBeginSeamless
        L1_2 = L0_2
        L0_2 = L0_2.Invoke
        L0_2(L1_2)
        A0_1._bIsSeamlessTravel = true
        A0_1._bSeamlessEntrySquadPickFinish = true
        L0_2 = _ENV
        L1_2 = "MatchServer:OnCSPrepareJoinMatchNtf, SquadPick Finish, SeamlessEntryPromiseCall="
        L2_2 = A0_1._bSeamlessEntryPromiseCall
        L0_2(L1_2, L2_2)
        L0_2 = A0_1._bSeamlessEntryPromiseCall
        if L0_2 then
          L0_2 = _UPVALUE5_.EnableNewSeamlessTravel
          L0_2 = L0_2()
          if L0_2 then
            L0_2 = _UPVALUE6_.NotifySeamlessGetOnReady
            L1_2 = _UPVALUE2_.GetWorld
            L1_2, L2_2, L3_2, L4_2, L5_2 = L1_2()
            L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
            L0_2 = _ENV
            L1_2 = "MatchServer:OnCSPrepareJoinMatchNtf(), UDFMIrisEnterSubsystem.EnableNewSeamlessTravel() , in squad pick finish, go to next Flow"
            L0_2(L1_2)
          else
            L0_2 = _UPVALUE5_
            L1_2 = L0_2
            L0_2 = L0_2.Get
            L2_2 = _UPVALUE2_.GetWorld
            L2_2, L3_2, L4_2, L5_2 = L2_2()
            L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
            L1_2 = L0_2
            L0_2 = L0_2.TrySwitchNextStage
            L0_2 = L0_2(L1_2)
            L1_2 = _ENV
            L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf(), TrySwitchNextStage, in squad pick finish, result="
            L3_2 = L0_2
            L1_2(L2_2, L3_2)
          end
          L0_2 = _UPVALUE2_.Server
          L0_2 = L0_2.MatchServer
          L0_2 = L0_2.Events
          L0_2 = L0_2.evtRealBoarding
          L1_2 = L0_2
          L0_2 = L0_2.Invoke
          L0_2(L1_2)
        end
        L0_2 = _UPVALUE2_.Facade
        L0_2 = L0_2.GameFlowManager
        L1_2 = L0_2
        L0_2 = L0_2.EnterSubStage
        L2_2 = _UPVALUE2_.ESubStage
        L2_2 = L2_2.None
        L0_2(L1_2, L2_2)
      end
      
      L18_1 = _UPVALUE2_.CreateCallBack
      
      function L19_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
        L1_2 = _UPVALUE0_
        L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf, fInternalPreEnterGame"
        L1_2(L2_2)
        L2_2 = A0_2
        L1_2 = A0_2.IsSeamlessTravelEnabled
        L1_2 = L1_2(L2_2)
        if L1_2 then
          L1_2 = _UPVALUE1_
          L2_2 = _UPVALUE2_
          L1_2(L2_2)
        else
          L1_2 = _UPVALUE3_.Facade
          L1_2 = L1_2.GameFlowManager
          L2_2 = L1_2
          L1_2 = L1_2.EnterSubStage
          L3_2 = _UPVALUE3_.ESubStage
          L3_2 = L3_2.None
          L1_2(L2_2, L3_2)
          L1_2 = _UPVALUE3_.CreateCallBack
          
          function L2_2(A0_3)
            local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
            L1_3 = _UPVALUE0_.Facade
            L1_3 = L1_3.UIManager
            L2_3 = L1_3
            L1_3 = L1_3.CommitTransition
            L3_3 = true
            L4_3 = nil
            L5_3 = nil
            L6_3 = _UPVALUE0_.ETransitionChangeReason
            L6_3 = L6_3.ProtoWaiting
            L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
            L1_3 = A0_3._isPlayEndCalledOnce
            if L1_3 then
              L1_3 = _UPVALUE1_
              L2_3 = "MatchServer:OnCSPrepareJoinMatchNtf, fPlayEndCallback is called once!!!"
              L1_3(L2_3)
              return
            end
            A0_3._isPlayEndCalledOnce = true
            L1_3 = _UPVALUE1_
            L2_3 = "MatchServer:OnCSPrepareJoinMatchNtf, fPlayEndCallback"
            L1_3(L2_3)
            A0_3._isSOLEventVideoPlayEnd = true
            L1_3 = A0_3._isReceivePlayerJoinMatch
            if L1_3 then
              L2_3 = A0_3
              L1_3 = A0_3.DoStartMatch
              L4_3 = A0_3
              L3_3 = A0_3.GetStartMatchInfo
              L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3)
              L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
            else
              L2_3 = A0_3
              L1_3 = A0_3.TrySwitchLoadingState
              L1_3(L2_3)
            end
            L1_3 = A0_3._fPlayEndDelayHandle
            if L1_3 then
              L1_3 = _UPVALUE0_.Timer
              L1_3 = L1_3.CancelDelay
              L2_3 = A0_3._fPlayEndDelayHandle
              L1_3(L2_3)
              A0_3._fPlayEndDelayHandle = nil
            end
          end
          
          L3_2 = A0_2
          L1_2 = L1_2(L2_2, L3_2)
          L2_2 = _UPVALUE3_.CreateCallBack
          
          function L3_2(A0_3, A1_3)
            local L2_3, L3_3, L4_3
            L2_3 = _UPVALUE0_
            L3_3 = "MatchServer:OnCSPrepareJoinMatchNtf, fOnGetTotalTime"
            L4_3 = A1_3
            L2_3(L3_3, L4_3)
            L2_3 = _UPVALUE1_.Timer
            L2_3 = L2_3.DelayCall
            L3_3 = A1_3 + 2
            L4_3 = _UPVALUE2_
            L2_3 = L2_3(L3_3, L4_3)
            A0_3._fPlayEndDelayHandle = L2_3
          end
          
          L4_2 = A0_2
          L2_2 = L2_2(L3_2, L4_2)
          L3_2 = _UPVALUE5_
          L3_2()
          A0_2._isPlayEndCalledOnce = false
          L3_2 = A0_2.Events
          L3_2 = L3_2.evtShowSOLEventVideoWidget
          L4_2 = L3_2
          L3_2 = L3_2.Invoke
          L5_2 = _UPVALUE6_.iris_event_ids
          L6_2 = L1_2
          L7_2 = L2_2
          L3_2(L4_2, L5_2, L6_2, L7_2)
        end
      end
      
      L20_1 = A0_1
      L18_1 = L18_1(L19_1, L20_1)
      L19_1 = _UPVALUE2_.CreateCallBack
      
      function L20_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
        L2_2 = _UPVALUE0_
        L3_2 = "MatchServer:OnCSPrepareJoinMatchNtf, OnAnimEnd"
        L2_2(L3_2)
        L2_2 = _UPVALUE1_
        if not L2_2 then
          L2_2 = A0_2._showSquadPickDelayHandle
          if not L2_2 then
            L2_2 = _UPVALUE2_
            L3_2 = "MatchServer:OnCSPrepareJoinMatchNtf, On CallBack, showSquadPickFunc is called once!!!"
            L2_2(L3_2)
            return
          end
        end
        L2_2 = _UPVALUE3_.Timer
        L2_2 = L2_2.CancelDelay
        L3_2 = A0_2._showSquadPickDelayHandle
        L2_2(L3_2)
        A0_2._showSquadPickDelayHandle = nil
        L2_2 = _UPVALUE4_
        L2_2()
        L3_2 = A0_2
        L2_2 = A0_2._StartMatchSucceed
        L4_2 = _UPVALUE5_
        L5_2 = _UPVALUE6_
        L6_2 = _UPVALUE7_
        L2_2(L3_2, L4_2, L5_2, L6_2)
        L2_2 = _UPVALUE3_.Facade
        L2_2 = L2_2.UIManager
        L3_2 = L2_2
        L2_2 = L2_2.EnableInput
        L4_2 = _UPVALUE3_.EInputChangeReason
        L4_2 = L4_2.BusinessPending
        L2_2(L3_2, L4_2)
        L2_2 = _UPVALUE3_.Facade
        L2_2 = L2_2.UIManager
        L3_2 = L2_2
        L2_2 = L2_2.ResetAutoApplyThemeID
        L2_2(L3_2)
        L2_2 = A0_2.Events
        L2_2 = L2_2.evtShowSquadPickWidget
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L4_2 = nil
        L5_2 = nil
        L6_2 = _UPVALUE7_.ds_room_id
        L7_2 = A1_2
        L9_2 = A0_2
        L8_2 = A0_2.CheckIsEnableSeamless
        L8_2, L9_2 = L8_2(L9_2)
        L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
      end
      
      L21_1 = A0_1
      L19_1 = L19_1(L20_1, L21_1)
      L20_1 = _UPVALUE2_.Server
      L20_1 = L20_1.GuideServer
      L21_1 = L20_1
      L20_1 = L20_1.IsNewPlayerMatchFinished
      L20_1 = L20_1(L21_1)
      if not L20_1 then
        A2_1 = true
        A3_1 = true
      end
      L20_1 = _UPVALUE2_.Server
      L20_1 = L20_1.GuideServer
      L21_1 = L20_1
      L20_1 = L20_1.ConsumeWantEnterReflowNewPlayerMatch
      L20_1 = L20_1(L21_1)
      if L20_1 then
        A2_1 = true
        A3_1 = true
      end
      A0_1._isSOLEventVideoPlayEnd = false
      A0_1._isReceivePlayerJoinMatch = false
      
      function L20_1(A0_2)
        local L1_2, L2_2, L3_2, L4_2, L5_2
        L1_2 = A0_2.result
        if L1_2 == 0 then
          L1_2 = _UPVALUE0_
          if not L1_2 then
            L1_2 = A0_1.Events
            L1_2 = L1_2.evtShowMatchReadyWidget
            L2_2 = L1_2
            L1_2 = L1_2.Invoke
            L3_2 = _UPVALUE2_
            L4_2 = A0_2
            L1_2(L2_2, L3_2, L4_2)
            L1_2 = _UPVALUE3_.Timer
            L1_2 = L1_2.DelayCall
            L2_2 = 3
            
            function L3_2()
              local L0_3, L1_3
              L0_3 = _UPVALUE0_
              L1_3 = "MatchServer:OnCSPrepareJoinMatchNtf, Call DelayFunction fOnAnimEnd"
              L0_3(L1_3)
              L0_3 = _UPVALUE1_
              L1_3 = A0_2
              L0_3(L1_3)
            end
            
            L1_2 = L1_2(L2_2, L3_2)
            A0_1._showSquadPickDelayHandle = L1_2
          else
            L1_2 = _UPVALUE2_
            L2_2 = A0_2
            L1_2(L2_2)
          end
          
          function L1_2()
            local L0_3, L1_3
            L0_3 = _UPVALUE0_
            L1_3 = "MatchServer:OnCSPrepareJoinMatchNtf, fPreEnterGame SOL"
            L0_3(L1_3)
            L0_3 = _UPVALUE1_
            L0_3()
          end
          
          A0_1._fPreEnterGame = L1_2
        else
          L1_2 = _UPVALUE5_
          L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf, fGetSolRoomTeamRes errorCode"
          L3_2 = A0_2.result
          L1_2(L2_2, L3_2)
          L1_2 = _UPVALUE3_.Server
          L1_2 = L1_2.ArmedForceServer
          L1_2 = L1_2.Events
          L1_2 = L1_2.evtAssemblyCardDisplayOnShow
          L2_2 = L1_2
          L1_2 = L1_2.Invoke
          L1_2(L2_2)
          L1_2 = A0_1
          L2_2 = L1_2
          L1_2 = L1_2._StartMatchSucceed
          L3_2 = _UPVALUE7_
          L4_2 = _UPVALUE8_
          L5_2 = _UPVALUE9_
          L1_2(L2_2, L3_2, L4_2, L5_2)
          
          function L1_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
            L0_3 = _UPVALUE0_
            L0_3()
            L0_3 = _UPVALUE1_.Facade
            L0_3 = L0_3.UIManager
            L1_3 = L0_3
            L0_3 = L0_3.CommitTransition
            L2_3 = true
            L3_3 = 1
            L4_3 = 99
            L5_3 = _UPVALUE1_.ETransitionChangeReason
            L5_3 = L5_3.ProtoWaiting
            L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
            L0_3 = _UPVALUE1_.Facade
            L0_3 = L0_3.UIManager
            L1_3 = L0_3
            L0_3 = L0_3.SetIsJumpRollbackTransition
            L2_3 = true
            L0_3(L1_3, L2_3)
            L0_3 = true
            _UPVALUE2_ = L0_3
            L0_3 = _UPVALUE3_
            L0_3()
          end
          
          L2_2 = A0_1.Events
          L2_2 = L2_2.evtShowMatchReadyWidget
          L3_2 = L2_2
          L2_2 = L2_2.Invoke
          L4_2 = L1_2
          L2_2(L3_2, L4_2)
        end
      end
      
      if not A2_1 or not A3_1 then
        L21_1 = _UPVALUE2_.Server
        L21_1 = L21_1.ArmedForceServer
        L22_1 = L21_1
        L21_1 = L21_1.ReqGetSolRoomTeam
        L23_1 = A1_1.ds_room_id
        L24_1 = L20_1
        L21_1(L22_1, L23_1, L24_1)
      else
        L21_1 = L16_1
        L21_1()
        L21_1 = _UPVALUE2_.Server
        L21_1 = L21_1.ArmedForceServer
        L21_1 = L21_1.Events
        L21_1 = L21_1.evtAssemblyCardDisplayOnShow
        L22_1 = L21_1
        L21_1 = L21_1.Invoke
        L21_1(L22_1)
        L21_1 = L18_1
        L21_1()
      end
  end
  else
    function L15_1()
      local L0_2, L1_2, L2_2, L3_2, L4_2
      
      L0_2 = _UPVALUE0_
      L1_2 = "MatchServer:OnCSPrepareJoinMatchNtf, PopAllUI"
      L0_2(L1_2)
      L0_2 = _UPVALUE1_.Facade
      L0_2 = L0_2.UIManager
      L1_2 = L0_2
      L0_2 = L0_2.PopAllUI
      L2_2 = true
      L3_2 = true
      L4_2 = _UPVALUE1_.MapPopAllUIReason2Str
      L4_2 = L4_2.PrepareJoinMatchNtf
      L0_2(L1_2, L2_2, L3_2, L4_2)
      L0_2 = _UPVALUE1_.Facade
      L0_2 = L0_2.UIManager
      L1_2 = L0_2
      L0_2 = L0_2.CloseAllPopUI
      L0_2(L1_2)
    end
    
    function L16_1()
      local L0_2, L1_2
      L0_2 = _UPVALUE0_
      L1_2 = "MatchServer:OnCSPrepareJoinMatchNtf, fSwitchLoading"
      L0_2(L1_2)
      L0_2 = _UPVALUE1_.Server
      L0_2 = L0_2.MatchServer
      L1_2 = L0_2
      L0_2 = L0_2.TrySwitchLoadingState
      L0_2(L1_2)
    end
    
    L17_1 = _UPVALUE2_.CreateCallBack
    
    function L18_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
      L2_2 = _UPVALUE0_
      L3_2 = "MatchServer:OnCSPrepareJoinMatchNtf, OnDelayEnd"
      L2_2(L3_2)
      L2_2 = _UPVALUE1_
      if not L2_2 then
        L2_2 = A0_2._showSquadPickDelayHandle
        if not L2_2 then
          L2_2 = _UPVALUE2_
          L3_2 = "MatchServer:OnCSPrepareJoinMatchNtf, On CallBack, showSquadPickFunc is called once!!!"
          L2_2(L3_2)
          return
        end
      end
      L2_2 = _UPVALUE3_.Timer
      L2_2 = L2_2.CancelDelay
      L3_2 = A0_2._showSquadPickDelayHandle
      L2_2(L3_2)
      A0_2._showSquadPickDelayHandle = nil
      L2_2 = _UPVALUE4_
      L2_2()
      L2_2 = _UPVALUE3_.Facade
      L2_2 = L2_2.UIManager
      L3_2 = L2_2
      L2_2 = L2_2.EnableInput
      L4_2 = _UPVALUE3_.EInputChangeReason
      L4_2 = L4_2.BusinessPending
      L2_2(L3_2, L4_2)
      L2_2 = _UPVALUE3_.Facade
      L2_2 = L2_2.UIManager
      L3_2 = L2_2
      L2_2 = L2_2.ResetAutoApplyThemeID
      L2_2(L3_2)
      L2_2 = A0_2.Events
      L2_2 = L2_2.evtShowSquadPickWidget
      L3_2 = L2_2
      L2_2 = L2_2.Invoke
      L4_2 = nil
      L5_2 = nil
      L6_2 = _UPVALUE5_.ds_room_id
      L7_2 = A1_2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    
    L19_1 = A0_1
    L17_1 = L17_1(L18_1, L19_1)
    
    function L18_1(A0_2)
      local L1_2, L2_2, L3_2, L4_2
      L1_2 = _UPVALUE0_
      L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf, fGetSolRoomTeamRes"
      L3_2 = A0_2.result
      L1_2(L2_2, L3_2)
      L1_2 = A0_2.result
      if L1_2 == 0 then
        L1_2 = _UPVALUE1_
        if not L1_2 then
          L1_2 = A0_1.Events
          L1_2 = L1_2.evtShowMatchReadyWidget
          L2_2 = L1_2
          L1_2 = L1_2.Invoke
          L3_2 = _UPVALUE3_
          L4_2 = A0_2
          L1_2(L2_2, L3_2, L4_2)
          L1_2 = _UPVALUE4_.Timer
          L1_2 = L1_2.DelayCall
          L2_2 = 3
          
          function L3_2()
            local L0_3, L1_3
            L0_3 = _UPVALUE0_
            L1_3 = "MatchServer:OnCSPrepareJoinMatchNtf, Call DelayFunction fOnDelayEnd"
            L0_3(L1_3)
            L0_3 = _UPVALUE1_
            L1_3 = A0_2
            L0_3(L1_3)
          end
          
          L1_2 = L1_2(L2_2, L3_2)
          A0_1._showSquadPickDelayHandle = L1_2
        else
          L1_2 = _UPVALUE3_
          L2_2 = A0_2
          L1_2(L2_2)
        end
      else
        L1_2 = _UPVALUE5_
        L2_2 = "MatchServer:OnCSPrepareJoinMatchNtf, fGetSolRoomTeamRes errorCode"
        L3_2 = A0_2.result
        L1_2(L2_2, L3_2)
        
        function L1_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
          L0_3 = _UPVALUE0_
          L0_3()
          L0_3 = _UPVALUE1_.Facade
          L0_3 = L0_3.UIManager
          L1_3 = L0_3
          L0_3 = L0_3.CommitTransition
          L2_3 = true
          L3_3 = 1
          L4_3 = 99
          L5_3 = _UPVALUE1_.ETransitionChangeReason
          L5_3 = L5_3.ProtoWaiting
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
          L0_3 = _UPVALUE1_.Facade
          L0_3 = L0_3.UIManager
          L1_3 = L0_3
          L0_3 = L0_3.SetIsJumpRollbackTransition
          L2_3 = true
          L0_3(L1_3, L2_3)
        end
        
        L2_2 = A0_1.Events
        L2_2 = L2_2.evtShowMatchReadyWidget
        L3_2 = L2_2
        L2_2 = L2_2.Invoke
        L4_2 = L1_2
        L2_2(L3_2, L4_2)
      end
      
      function L1_2()
        local L0_3, L1_3
        L0_3 = _UPVALUE0_
        L1_3 = "MatchServer:OnCSPrepareJoinMatchNtf, fPreEnterGame"
        L0_3(L1_3)
        L0_3 = _UPVALUE1_
        L0_3()
        L0_3 = _UPVALUE2_
        L0_3()
      end
      
      A0_1._fPreEnterGame = L1_2
    end
    
    if not A2_1 or not A3_1 then
      L19_1 = _UPVALUE2_.Server
      L19_1 = L19_1.ArmedForceServer
      L20_1 = L19_1
      L19_1 = L19_1.ReqGetSolRoomTeam
      L21_1 = A1_1.ds_room_id
      L22_1 = L18_1
      L19_1(L20_1, L21_1, L22_1)
    else
      L19_1 = L15_1
      L19_1()
      L19_1 = _UPVALUE2_.Facade
      L19_1 = L19_1.UIManager
      L20_1 = L19_1
      L19_1 = L19_1.CommitTransition
      L21_1 = true
      L22_1 = 1
      L23_1 = 99
      L24_1 = _UPVALUE2_.ETransitionChangeReason
      L24_1 = L24_1.ProtoWaiting
      L19_1(L20_1, L21_1, L22_1, L23_1, L24_1)
      L19_1 = _UPVALUE2_.Facade
      L19_1 = L19_1.UIManager
      L20_1 = L19_1
      L19_1 = L19_1.SetIsJumpRollbackTransition
      L21_1 = true
      L19_1(L20_1, L21_1)
    end
  end
end

-- Original source =?, lines 2417-2419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetIsFromRoom]
MatchServer.GetIsFromRoom = function(A0_1)
  local L1_1
  L1_1 = A0_1._isFromRoom
  return L1_1
end

-- Original source =?, lines 2424-2428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:DoMatchRoomSetTdmRoomArmedForceReq]
MatchServer.DoMatchRoomSetTdmRoomArmedForceReq = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1
  L3_1 = _ENV
  L4_1 = "MatchServer:DoMatchRoomSetTdmRoomArmedForceReq"
  L5_1 = A1_1
  L6_1 = A2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 2430-2433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetMatchModeInfo]
MatchServer.GetMatchModeInfo = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "MatchServer:GetMatchModeInfo"
  L1_1(L2_1)
  L1_1 = A0_1._matchModeInfo
  return L1_1
end

-- Original source =?, lines 2435-2448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ConvertIPv4ToIPv6]
MatchServer.ConvertIPv4ToIPv6 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = "0000:0000:0000:0000:0000:ffff:"
  L3_1 = {}
  L4_1 = string
  L4_1 = L4_1.gmatch
  L5_1 = A1_1
  L6_1 = "%d+"
  L4_1, L5_1, L6_1 = L4_1(L5_1, L6_1)
  for L7_1 in L4_1, L5_1, L6_1 do
    L8_1 = table
    L8_1 = L8_1.insert
    L9_1 = L3_1
    L10_1 = tonumber
    L11_1 = L7_1
    L10_1, L11_1 = L10_1(L11_1)
    L8_1(L9_1, L10_1, L11_1)
  end
  L4_1 = #L3_1
  if L4_1 ~= 4 then
    L4_1 = nil
    return L4_1
  end
  L4_1 = string
  L4_1 = L4_1.format
  L5_1 = "%02x%02x:%02x%02x"
  L6_1 = L3_1[1]
  L7_1 = L3_1[2]
  L8_1 = L3_1[3]
  L9_1 = L3_1[4]
  L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  L5_1 = L2_1
  L6_1 = L4_1
  L5_1 = L5_1 .. L6_1
  return L5_1
end

-- Original source =?, lines 2450-2455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetMatchModeInfo]
MatchServer.SetMatchModeInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  L3_1 = "MatchServer:SetMatchModeInfo game_mode="
  L4_1 = A1_1 or L4_1
  if A1_1 then
    L4_1 = A1_1.game_mode
  end
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_.logtable
  L3_1 = A1_1
  L4_1 = true
  L2_1(L3_1, L4_1)
  A0_1._matchModeInfo = A1_1
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtMatchInfoUpdate
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2458-2479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ReqMatchCheck]
MatchServer.ReqMatchCheck = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _ENV
    L2_2 = "MatchServer:ReqMatchCheck"
    L3_2 = "result"
    L4_2 = A0_2.result
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.result
    L2_2 = _UPVALUE1_.Err
    L2_2 = L2_2.MatchNodeNotExist
    if L1_2 ~= L2_2 then
      L1_2 = A0_2.result
      L2_2 = _UPVALUE1_.Err
      L2_2 = L2_2.MatchPlayerNotInMatching
      if L1_2 ~= L2_2 then
        L1_2 = A0_2.result
        L2_2 = _UPVALUE1_.Err
        L2_2 = L2_2.MatchNodeIDInvalid
        if L1_2 ~= L2_2 then
          L1_2 = A0_2.result
          L2_2 = _UPVALUE1_.Err
          L2_2 = L2_2.MatchMapClosed
          if L1_2 ~= L2_2 then
            goto lbl_57
          end
        end
      end
    end
    L1_2 = A0_1._checkStateTimer
    if L1_2 then
      L1_2 = A0_1._checkStateTimer
      L2_2 = L1_2
      L1_2 = L1_2.Stop
      L1_2(L2_2)
      A0_1._checkStateTimer = nil
    end
    L1_2 = A0_2.result
    L2_2 = _UPVALUE1_.Err
    L2_2 = L2_2.MatchMapClosed
    if L1_2 == L2_2 then
      L1_2 = _UPVALUE1_.Server
      L1_2 = L1_2.TeamServer
      L2_2 = L1_2
      L1_2 = L1_2.SendCancelMatching
      L1_2(L2_2)
    else
      L1_2 = _UPVALUE1_.Timer
      L2_2 = L1_2
      L1_2 = L1_2.NewIns
      L3_2 = 2
      L4_2 = 5
      L1_2 = L1_2(L2_2, L3_2, L4_2)
      A0_1._checkStateTimer = L1_2
      L1_2 = A0_1._checkStateTimer
      L2_2 = L1_2
      L1_2 = L1_2.AddListener
      L3_2 = A0_1.CheckStatetoReconnect
      L4_2 = A0_1
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = A0_1._checkStateTimer
      L2_2 = L1_2
      L1_2 = L1_2.Start
      L1_2(L2_2)
    end
    ::lbl_57::
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSMatchCheckTReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = A0_1._nodeId
  if not L3_1 then
    L3_1 = 0
  end
  L2_1.node_id = L3_1
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L6_1 = {}
  L6_1.bShowErrTip = false
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 2481-2505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:CheckStatetoReconnect]
MatchServer.CheckStatetoReconnect = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:CheckStatetoReconnect"
  L1_1(L2_1)

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L1_2 = _UPVALUE0_.Server
    L1_2 = L1_2.AccountServer
    L2_2 = L1_2
    L1_2 = L1_2.IsInPickHeroStage
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = _UPVALUE0_.Server
      L1_2 = L1_2.AccountServer
      L2_2 = L1_2
      L1_2 = L1_2.IsPlayerInGame
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        goto lbl_38
      end
    end
    L1_2 = A0_1
    L2_2 = L1_2
    L1_2 = L1_2.GetDsRoomId
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.DsRoomID
    if L1_2 ~= L2_2 then
      L1_2 = A0_1
      L2_2 = L1_2
      L1_2 = L1_2.EndMatching
      L1_2(L2_2)
    end
    L1_2 = A0_1._checkStateTimer
    if L1_2 then
      L1_2 = A0_1._checkStateTimer
      L2_2 = L1_2
      L1_2 = L1_2.Stop
      L1_2(L2_2)
      A0_1._checkStateTimer = nil
    end
    L1_2 = _UPVALUE2_
    L2_2 = "MatchServer:CheckStatetoReconnect, MatchCheckTriggerReconnect"
    L1_2(L2_2)
    L1_2 = A0_1.Events
    L1_2 = L1_2.evtMatchCheckTriggerReconnect
    L2_2 = L1_2
    L1_2 = L1_2.Invoke
    L3_2 = true
    L1_2(L2_2, L3_2)
    goto lbl_75
    ::lbl_38::
    L1_2 = _UPVALUE0_.Server
    L1_2 = L1_2.AccountServer
    L2_2 = L1_2
    L1_2 = L1_2.IsPlayerInMatching
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = A0_2.State
      L2_2 = _UPVALUE0_.GlobalPlayerStateEnums
      L2_2 = L2_2.EPlayerState_WaitDS
      L1_2 = L1_2 & L2_2
      if L1_2 == 0 then
        L1_2 = _ENV
        L2_2 = "MatchServer:CheckStatetoReconnect, EndMatching"
        L1_2(L2_2)
        L1_2 = A0_1
        L2_2 = L1_2
        L1_2 = L1_2.EndMatching
        L1_2(L2_2)
        L1_2 = A0_1._checkStateTimer
        if L1_2 then
          L1_2 = A0_1._checkStateTimer
          L2_2 = L1_2
          L1_2 = L1_2.Stop
          L1_2(L2_2)
          A0_1._checkStateTimer = nil
        end
        L1_2 = _UPVALUE0_.DFMGlobalEvents
        L1_2 = L1_2.evtReportEvent
        L2_2 = L1_2
        L1_2 = L1_2.Invoke
        L3_2 = _UPVALUE0_.EReportCategoryName
        L3_2 = L3_2.Match
        L4_2 = _UPVALUE0_.EMatchFlow
        L4_2 = L4_2.MatchIng
        L5_2 = _UPVALUE0_.EReportStatusCode
        L5_2 = L5_2.Failed
        L6_2 = A0_2.result
        L7_2 = ""
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
      end
    end
    ::lbl_75::
  end

  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.AccountServer
  L3_1 = L2_1
  L2_1 = L2_1.GetStateInfo
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2507-2548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ReqPlayerStateBHDCheck]
MatchServer.ReqPlayerStateBHDCheck = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = Server
    L1_2 = L1_2.AccountServer
    L2_2 = L1_2
    L1_2 = L1_2.IsPlayerInGame
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = _UPVALUE1_
      L3_2 = "[BHD断线重连 - BHDGameController Step5] MatchServer:ReqPlayerStateBHDCheck Server.TeamServer:ForceTriggerReconnect()"
      L2_2(L3_2)
      L2_2 = Server
      L2_2 = L2_2.TeamServer
      L3_2 = L2_2
      L2_2 = L2_2.ForceTriggerReconnect
      L2_2(L3_2)
    else
      L2_2 = _UPVALUE1_
      L3_2 = "[BHD断线重连 - BHDGameController Step5] MatchServer:ReqPlayerStateBHDCheck self:EndMatching()"
      L2_2(L3_2)
      L2_2 = A0_1
      L3_2 = L2_2
      L2_2 = L2_2.EndMatching
      L2_2(L3_2)
      L2_2 = DFMGlobalEvents
      L2_2 = L2_2.evtReportEvent
      L3_2 = L2_2
      L2_2 = L2_2.Invoke
      L4_2 = EReportCategoryName
      L4_2 = L4_2.Match
      L5_2 = EMatchFlow
      L5_2 = L5_2.MatchIng
      L6_2 = EReportStatusCode
      L6_2 = L6_2.Failed
      L7_2 = A0_2.result
      L8_2 = "BHD"
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    end
    L2_2 = _UPVALUE3_
    if L2_2 then
      L2_2 = _UPVALUE3_
      L3_2 = L1_2
      L2_2(L3_2)
    end
  end

  L3_1 = Server
  L3_1 = L3_1.AccountServer
  L4_1 = L3_1
  L3_1 = L3_1.GetStateInfo
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2551-2564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetMatchTimeInfo]
MatchServer.SetMatchTimeInfo = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = A1_1.ShowInfo
  A0_1._timeInfo = L2_1
  L2_1 = A1_1.node_id
  if L2_1 then
    L2_1 = _ENV
    L3_1 = "MatchServer:StartMatching _matchCheckTimerStart nodeId"
    L4_1 = A1_1.node_id
    L2_1(L3_1, L4_1)
    L2_1 = A1_1.node_id
    A0_1._nodeId = L2_1
    L2_1 = A0_1._matchCheckTimer
    if L2_1 then
      L2_1 = A0_1._matchCheckTimer
      L3_1 = L2_1
      L2_1 = L2_1.Stop
      L2_1(L3_1)
    end
    L2_1 = _UPVALUE1_.Timer
    L3_1 = L2_1
    L2_1 = L2_1.NewIns
    L4_1 = 20
    L5_1 = 0
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    A0_1._matchCheckTimer = L2_1
    L2_1 = A0_1._matchCheckTimer
    L3_1 = L2_1
    L2_1 = L2_1.AddListener
    L4_1 = A0_1.ReqMatchCheck
    L5_1 = A0_1
    L2_1(L3_1, L4_1, L5_1)
    L2_1 = A0_1._matchCheckTimer
    L3_1 = L2_1
    L2_1 = L2_1.Start
    L2_1(L3_1)
  end
end

-- Original source =?, lines 2566-2568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetMatchTimeInfo]
MatchServer.GetMatchTimeInfo = function(A0_1)
  local L1_1
  L1_1 = A0_1._timeInfo
  return L1_1
end

-- Original source =?, lines 2573-2577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnMatchRoomSyncMemberOptionNtf]
MatchServer.OnMatchRoomSyncMemberOptionNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "[SyncMapSign] MatchServer:_OnMatchRoomSyncMemberOptionNtf received!"
  L2_1(L3_1)
  L2_1 = _UPVALUE1_.logtable
  L3_1 = A1_1
  L2_1(L3_1)
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L4_1 = _UPVALUE1_.GetWorld
  L4_1, L5_1 = L4_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = L2_1
  L2_1 = L2_1.ReceiveSyncMapSignInfo
  L4_1 = A1_1.member_id
  L5_1 = A1_1.data
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2599-2604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:AddSeamlessMapSignChangeEvent]
MatchServer.AddSeamlessMapSignChangeEvent = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = A0_1.SeamlessMapSignChangeHandle
  if L1_1 ~= nil then
    L1_1 = Get
    L2_1 = _UPVALUE1_.GetWorld
    L2_1, L3_1, L4_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L1_1 = L1_1.OnSeamlessMapSignChange
    L2_1 = L1_1
    L1_1 = L1_1.Remove
    L3_1 = A0_1.SeamlessMapSignChangeHandle
    L1_1(L2_1, L3_1)
  end
  L1_1 = Get
  L2_1 = _UPVALUE1_.GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L1_1 = L1_1.OnSeamlessMapSignChange
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = A0_1._OnSeamlessMapSignChange
  L4_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  A0_1.SeamlessMapSignChangeHandle = L1_1
end

-- Original source =?, lines 2606-2655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:RequestAcceptedQuests]
MatchServer.RequestAcceptedQuests = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "[SyncMapSign] RequestAcceptQuests"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GameModeServer
  L2_1 = L1_1
  L1_1 = L1_1.GetMapID
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L4_1 = _UPVALUE1_.GetWorld
  L4_1, L5_1, L6_1 = L4_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
  L3_1 = L1_1 or L3_1
  if not L1_1 then
    L3_1 = 0
  end
  L2_1.CurrentEnterMapID = L3_1
  L2_1 = _ENV
  L3_1 = "[SyncMapSign] TestGetMapId = "
  L4_1 = L1_1
  L2_1(L3_1, L4_1)

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
    L1_2 = _ENV
    L2_2 = "[SyncMapSign] OnCSQuestGetAcceptedQuestsRes, result:"
    L3_2 = A0_2.result
    L4_2 = ", data:"
    L5_2 = A0_2.accepted_quests
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = A0_2.accepted_quests
    if L1_2 ~= nil then
      L1_2 = {}
      _UPVALUE1_.LuaQuestArr = L1_2
      L1_2 = _UPVALUE1_.ipairs
      L2_2 = A0_2.accepted_quests
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = _UPVALUE2_
        L6_2 = L6_2()
        L7_2 = L5_2.quest_id
        L6_2.QuestID = L7_2
        L7_2 = L5_2.quest_state
        L6_2.QuestState = L7_2
        L7_2 = L5_2.quest_accept_time
        L6_2.QuestAcceptTime = L7_2
        L7_2 = {}
        _UPVALUE1_.LuaQuestObjectionArr = L7_2
        L7_2 = _UPVALUE1_.ipairs
        L8_2 = L5_2.quest_objectives
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = _UPVALUE3_
          L12_2 = L12_2()
          L13_2 = L11_2.quest_objective_id
          L12_2.QuestObjectionId = L13_2
          L13_2 = L11_2.value
          L12_2.Value = L13_2
          L13_2 = L5_2.quest_id
          L12_2.QuestId = L13_2
          L13_2 = L11_2.has_marked
          L12_2.bHasMark = L13_2
          L13_2 = L11_2.spent_seconds
          L12_2.ServerTimeSpent = L13_2
          L13_2 = L11_2.has_completed
          if L13_2 then
            L13_2 = _UPVALUE4_.InitialComplete
            L12_2.QuestObjectionState = L13_2
          else
            L13_2 = _UPVALUE4_.InActive
            L12_2.QuestObjectionState = L13_2
          end
          L13_2 = _UPVALUE1_.table
          L13_2 = L13_2.insert
          L14_2 = _UPVALUE1_.LuaQuestObjectionArr
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
        L7_2 = _UPVALUE1_.LuaQuestObjectionArr
        L6_2.QuestObjectionArr = L7_2
        L7_2 = _UPVALUE1_.table
        L7_2 = L7_2.insert
        L8_2 = _UPVALUE1_.LuaQuestArr
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
        L7_2 = _ENV
        L8_2 = "[SyncMapSign] OnCSQuestGetAcceptedQuestsRes, quest:"
        L9_2 = L5_2.quest_id
        L7_2(L8_2, L9_2)
      end
      L1_2 = _UPVALUE5_
      L2_2 = L1_2
      L1_2 = L1_2.Get
      L3_2 = _UPVALUE1_.GetWorld
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L3_2()
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L2_2 = L1_2
      L1_2 = L1_2.LuaAddSOLQuest
      L3_2 = _UPVALUE1_.LuaQuestArr
      L1_2(L2_2, L3_2)
    else
      L1_2 = _UPVALUE6_
      L2_2 = "[SyncMapSign] OnCSQuestGetAcceptedQuestsRes, res.accepted_quests == nil"
      L1_2(L2_2)
    end
  end

  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSQuestGetAcceptedQuestsReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.HeroServer
  L5_1 = L4_1
  L4_1 = L4_1.GetCurUsedHeroId
  L4_1 = L4_1(L5_1)
  L3_1.hero_id = L4_1
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L6_1 = L2_1
  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 2657-2687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:RequestAcceptedActivity]
MatchServer.RequestAcceptedActivity = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "[SyncMapSign] RequestAcceptedActivity"
  L1_1(L2_1)

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L1_2 = _ENV
    L2_2 = "[SyncMapSign] OnCSActivityGetAcceptedActivityRes, result:"
    L3_2 = A0_2.result
    L4_2 = ", data:"
    L5_2 = A0_2.quest_objectives
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = A0_2.quest_objectives
    if L1_2 ~= nil then
      L1_2 = {}
      _UPVALUE1_.LuaQuestObjectionArr = L1_2
      L1_2 = _UPVALUE1_.ipairs
      L2_2 = A0_2.quest_objectives
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L6_2 = _ENV
        L7_2 = "[SyncMapSign] OnCSActivityGetAcceptedActivityRes, objective:"
        L8_2 = L5_2.id
        L6_2(L7_2, L8_2)
        L6_2 = _UPVALUE2_
        L6_2 = L6_2()
        L7_2 = L5_2.id
        L6_2.QuestObjectionId = L7_2
        L7_2 = L5_2.current_value
        L6_2.Value = L7_2
        L7_2 = L5_2.completed
        if L7_2 then
          L7_2 = _UPVALUE3_.InitialComplete
          L6_2.QuestObjectionState = L7_2
        else
          L7_2 = _UPVALUE3_.InActive
          L6_2.QuestObjectionState = L7_2
        end
        L7_2 = _UPVALUE1_.table
        L7_2 = L7_2.insert
        L8_2 = _UPVALUE1_.LuaQuestObjectionArr
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
      L1_2 = _UPVALUE4_
      L2_2 = L1_2
      L1_2 = L1_2.Get
      L3_2 = _UPVALUE1_.GetWorld
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2()
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
      L2_2 = L1_2
      L1_2 = L1_2.LuaAddActivityQuest
      L3_2 = _UPVALUE1_.LuaQuestObjectionArr
      L1_2(L2_2, L3_2)
    else
      L1_2 = _UPVALUE5_
      L2_2 = "[SyncMapSign] OnCSActivityGetAcceptedActivityRes, res.quest_objectives == nil"
      L1_2(L2_2)
    end
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSActivityGetAcceptedActivityReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.HeroServer
  L4_1 = L3_1
  L3_1 = L3_1.GetCurUsedHeroId
  L3_1 = L3_1(L4_1)
  L2_1.hero_id = L3_1
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2689-2694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetAllKeys]
MatchServer.GetAllKeys = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = Server
  L1_1 = L1_1.InventoryServer
  L2_1 = L1_1
  L1_1 = L1_1.GetAllKeys
  L1_1 = L1_1(L2_1)
  L2_1 = pairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_
    L8_1 = L7_1
    L7_1 = L7_1.Get
    L9_1 = GetWorld
    L9_1 = L9_1()
    L7_1 = L7_1(L8_1, L9_1)
    L8_1 = L7_1
    L7_1 = L7_1.LuaAddItemID
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
  end
end

-- Original source =?, lines 2698-2723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:InBlackIpList]
MatchServer.InBlackIpList = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  if not A1_1 or not A2_1 then
    L3_1 = _ENV
    L4_1 = "[InBlackIpList] ip or port is nil"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ConfigManager
  L4_1 = L3_1
  L3_1 = L3_1.GetString
  L5_1 = "BlackIpList"
  L6_1 = ""
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  if L3_1 == nil or L3_1 == "" then
    L4_1 = _ENV
    L5_1 = "[InBlackIpList] black list is empty"
    L4_1(L5_1)
    L4_1 = false
    return L4_1
  end
  L4_1 = _UPVALUE1_.string
  L4_1 = L4_1.split
  L5_1 = L3_1
  L6_1 = ";"
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = _UPVALUE1_.string
  L5_1 = L5_1.format
  L6_1 = "%s:%s"
  L7_1 = A1_1
  L8_1 = A2_1
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = _ENV
  L7_1 = "[InBlackIpList] blackIpListStr and curUrl:"
  L8_1 = L3_1
  L9_1 = L5_1
  L6_1(L7_1, L8_1, L9_1)
  L6_1 = #L4_1
  if L6_1 ~= 0 then
    L6_1 = _UPVALUE1_.pairs
    L7_1 = L4_1
    L6_1, L7_1, L8_1 = L6_1(L7_1)
    for L9_1, L10_1 in L6_1, L7_1, L8_1 do
      L11_1 = _UPVALUE1_.string
      L11_1 = L11_1.isempty
      L12_1 = L10_1
      L11_1 = L11_1(L12_1)
      if not L11_1 and L10_1 == L5_1 then
        L11_1 = _ENV
        L12_1 = "[InBlackIpList] in black list, ip and port:"
        L13_1 = A1_1
        L14_1 = A2_1
        L11_1(L12_1, L13_1, L14_1)
        L11_1 = true
        return L11_1
      end
    end
  end
  L6_1 = false
  return L6_1
end

-- Original source =?, lines 2725-2747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:AddBlackIp]
MatchServer.AddBlackIp = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  if A1_1 ~= nil then
    L2_1 = string
    L2_1 = L2_1.isempty
    L3_1 = A1_1
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_13
    end
  end
  L2_1 = _UPVALUE1_
  L3_1 = "[AddBlackIp] empty url"
  L2_1(L3_1)
  do return end
  ::lbl_13::
  L2_1 = Facade
  L2_1 = L2_1.ConfigManager
  L3_1 = L2_1
  L2_1 = L2_1.GetString
  L4_1 = "BlackIpList"
  L5_1 = ""
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = A1_1
  L4_1 = string
  L4_1 = L4_1.isempty
  L5_1 = L2_1
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = string
    L4_1 = L4_1.split
    L5_1 = L2_1
    L6_1 = ";"
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = #L4_1
    if L5_1 ~= 0 then
      L5_1 = pairs
      L6_1 = L4_1
      L5_1, L6_1, L7_1 = L5_1(L6_1)
      for L8_1, L9_1 in L5_1, L6_1, L7_1 do
        L10_1 = string
        L10_1 = L10_1.isempty
        L11_1 = L9_1
        L10_1 = L10_1(L11_1)
        if not L10_1 and L9_1 == A1_1 then
          L10_1 = _UPVALUE1_
          L11_1 = "[AddBlackIp] already in black list"
          L10_1(L11_1)
          return
        end
      end
    end
    L5_1 = string
    L5_1 = L5_1.format
    L6_1 = "%s;%s"
    L7_1 = L2_1
    L8_1 = L3_1
    L5_1 = L5_1(L6_1, L7_1, L8_1)
    L3_1 = L5_1
  end
  L4_1 = _UPVALUE1_
  L5_1 = "[AddBlackIp] resultStr:"
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
  L4_1 = Facade
  L4_1 = L4_1.ConfigManager
  L5_1 = L4_1
  L4_1 = L4_1.SetString
  L6_1 = "BlackIpList"
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 2749-2752.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ClearBlackIpList]
MatchServer.ClearBlackIpList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "[ClearBlackIpList].."
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ConfigManager
  L2_1 = L1_1
  L1_1 = L1_1.SetString
  L3_1 = "BlackIpList"
  L4_1 = ""
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 2754-2757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetDsIpAndPort]
MatchServer.SetDsIpAndPort = function(A0_1, A1_1, A2_1)
  A0_1.usedDsIp = A1_1
  A0_1.usedDsPort = A2_1
end

-- Original source =?, lines 2759-2761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetDsIpAndPort]
MatchServer.GetDsIpAndPort = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1.usedDsIp
  L2_1 = A0_1.usedDsPort
  return L1_1, L2_1
end

-- Original source =?, lines 2763-2765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:IsReconnect]
MatchServer.IsReconnect = function(A0_1)
  local L1_1
  L1_1 = A0_1.bIsReconnect
  return L1_1
end

-- Original source =?, lines 2767-2770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetIsReconnect]
MatchServer.SetIsReconnect = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  A0_1.bIsReconnect = A1_1
  L2_1 = A0_1.Events
  L2_1 = L2_1.evtUpdateIsReconnect
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 2772-2780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnReconnectResetChange]
MatchServer.OnReconnectResetChange = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = A0_1
  L1_1 = A0_1.IsReconnect
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = DFMGlobalEvents
    L1_1 = L1_1.evtReportEvent
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L3_1 = EReportCategoryName
    L3_1 = L3_1.Reconnect
    L4_1 = EReconnectFlow
    L4_1 = L4_1.DsLink
    L5_1 = EReportStatusCode
    L5_1 = L5_1.Success
    L6_1 = 0
    L7_1 = ""
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
    L1_1 = _UPVALUE1_
    L2_1 = "MatchServer:_OnReconnectResetChange() IsReconnect ..."
    L3_1 = 0
    L4_1 = ""
    L1_1(L2_1, L3_1, L4_1)
  else
    L1_1 = DFMGlobalEvents
    L1_1 = L1_1.evtReportEvent
    L2_1 = L1_1
    L1_1 = L1_1.Invoke
    L3_1 = EReportCategoryName
    L3_1 = L3_1.Match
    L4_1 = EMatchFlow
    L4_1 = L4_1.DsLink
    L5_1 = EReportStatusCode
    L5_1 = L5_1.Success
    L6_1 = 0
    L7_1 = ""
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
    L1_1 = _UPVALUE1_
    L2_1 = "MatchServer:_OnReconnectResetChange() Not Reconnect ..."
    L3_1 = 0
    L4_1 = ""
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 2783-2812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_GeneratePS5MatchData]
MatchServer.GeneratePS5MatchData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L2_1 = IsPS5Family
  L2_1 = L2_1()
  if not L2_1 then
    return
  end
  L2_1 = _UPVALUE1_
  L2_1 = L2_1()
  A0_1._platformMatchInfo = L2_1
  L2_1 = A0_1._platformMatchInfo
  L2_1 = L2_1.Members
  L3_1 = ipairs
  L4_1 = A1_1.players
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE2_
    L8_1 = L8_1()
    L9_1 = L7_1.player_id
    L8_1.PlayerId = L9_1
    L9_1 = L7_1.camp
    L8_1.TeamId = L9_1
    L9_1 = L7_1.plat_id
    L10_1 = PlatIDType
    L10_1 = L10_1.Plat_Playstation
    if L9_1 == L10_1 then
      L10_1 = A0_1
      L9_1 = A0_1.GetPS5OnlineIdByOpenId
      L11_1 = L7_1.player_id
      L9_1 = L9_1(L10_1, L11_1)
      if L9_1 ~= nil then
        L8_1.PlayerName = L9_1
      else
        L10_1 = L7_1.player_nick
        L8_1.PlayerName = L10_1
      end
      L8_1.bIsPS5Player = true
    else
      L9_1 = L7_1.player_nick
      L8_1.PlayerName = L9_1
    end
    L10_1 = L2_1
    L9_1 = L2_1.Add
    L11_1 = L8_1
    L9_1(L10_1, L11_1)
    L9_1 = _UPVALUE3_
    L10_1 = "player_id is: "
    L11_1 = L7_1.player_id
    L9_1(L10_1, L11_1)
    L9_1 = logtable
    L10_1 = L7_1
    L9_1(L10_1)
  end
  L3_1 = A0_1._platformMatchInfo
  L3_1.Members = L2_1
end

-- Original source =?, lines 2814-2820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:HandlePS5MatchData]
MatchServer.HandlePS5MatchData = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = Get
  L2_1 = _UPVALUE1_.GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  if L1_1 then
    L2_1 = A0_1._platformMatchInfo
    if L2_1 ~= nil then
      L3_1 = L1_1
      L2_1 = L1_1.UpdateMatchState
      L4_1 = A0_1._platformMatchInfo
      L2_1(L3_1, L4_1)
    end
  end
end

-- Original source =?, lines 2822-2865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnGetMatchIdForActivity]
MatchServer.OnGetMatchIdForActivity = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = IsPS5Family
  L1_1 = L1_1()
  if not L1_1 then
    return
  end

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L1_2 = _UPVALUE0_
    L2_2 = "Get MatchServer: CSMatchRoomGetPlayStationMatchIdTRes"
    L3_2 = "result"
    L4_2 = A0_2.result
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = _UPVALUE0_
    L2_2 = "PlayerId MatchServer: CSMatchRoomGetPlayStationMatchIdTRes"
    L3_2 = "PlayerId"
    L4_2 = Server
    L4_2 = L4_2.AccountServer
    L5_2 = L4_2
    L4_2 = L4_2.GetPlayerId
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = _UPVALUE2_.Get
      L2_2 = GetWorld
      L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L2_2()
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
      if L1_2 then
        L2_2 = A0_2.match_id
        if L2_2 ~= "" then
          L3_2 = L1_2
          L2_2 = L1_2.SetMatchId
          L4_2 = A0_2.match_id
          L2_2(L3_2, L4_2)
        end
      end
      L2_2 = table
      L2_2 = L2_2.sort
      L3_2 = A0_2.players
      
      function L4_2(A0_3, A1_3)
        local L2_3, L3_3
        L2_3 = A0_3.player_id
        L3_3 = A1_3.player_id
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      
      L2_2(L3_2, L4_2)
      L2_2 = logtable
      L3_2 = A0_2
      L2_2(L3_2)
      L2_2 = ipairs
      L3_2 = A0_2.players
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L6_2.plat_id
        L8_2 = PlatIDType
        L8_2 = L8_2.Plat_Playstation
        if L7_2 == L8_2 then
          L7_2 = Server
          L7_2 = L7_2.AccountServer
          L8_2 = L7_2
          L7_2 = L7_2.GetPlayerId
          L7_2 = L7_2(L8_2)
          L8_2 = L6_2.player_id
          if L7_2 == L8_2 then
            L7_2 = A0_1
            L8_2 = L7_2
            L7_2 = L7_2._GeneratePS5MatchData
            L9_2 = A0_2
            L7_2(L8_2, L9_2)
            L7_2 = A0_1
            L8_2 = L7_2
            L7_2 = L7_2.HandlePS5MatchData
            L7_2(L8_2)
          end
          break
        end
      end
    end
  end

  L2_1 = pb
  L2_1 = L2_1.CSMatchRoomGetPlayStationMatchIdTReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = Server
  L3_1 = L3_1.MatchServer
  L4_1 = L3_1
  L3_1 = L3_1.GetDsRoomId
  L3_1 = L3_1(L4_1)
  L2_1.ds_room_id = L3_1
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE2_.Get
  L4_1 = GetWorld
  L4_1, L5_1 = L4_1()
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L5_1 = L3_1
    L4_1 = L3_1.CreateSessionForActivity
    L4_1(L5_1)
  end
end

-- Original source =?, lines 2867-2884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnSetMatchIdForActivity]
MatchServer.OnSetMatchIdForActivity = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = IsPS5Family
  L2_1 = L2_1()
  if not L2_1 then
    return
  end

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_
    L2_2 = "Set MatchServer: OnCSMatchRoomSetPlayStationMatchIdTRes"
    L3_2 = "result"
    L4_2 = A0_2.result
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = logtable
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end

  if A1_1 ~= "" then
    L3_1 = pb
    L3_1 = L3_1.CSMatchRoomSetPlayStationMatchIdTReq
    L4_1 = L3_1
    L3_1 = L3_1.New
    L3_1 = L3_1(L4_1)
    L4_1 = Server
    L4_1 = L4_1.MatchServer
    L5_1 = L4_1
    L4_1 = L4_1.GetDsRoomId
    L4_1 = L4_1(L5_1)
    L3_1.ds_room_id = L4_1
    L3_1.match_id = A1_1
    L5_1 = L3_1
    L4_1 = L3_1.Request
    L6_1 = L2_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 2886-2904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:OnLeaveMatchForActivity]
MatchServer.OnLeaveMatchForActivity = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1

  function L1_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _ENV
    L2_2 = "Leave MatchServer: CSMatchRoomGetPlayStationMatchIdTRes"
    L3_2 = "result"
    L4_2 = A0_2.result
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = _ENV
    L2_2 = "PlayerId MatchServer: CSMatchRoomGetPlayStationMatchIdTRes"
    L3_2 = "PlayerId"
    L4_2 = _UPVALUE1_.Server
    L4_2 = L4_2.AccountServer
    L5_2 = L4_2
    L4_2 = L4_2.GetPlayerId
    L4_2, L5_2 = L4_2(L5_2)
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = A0_2.result
    if L1_2 == 0 then
      L1_2 = A0_2.match_id
      if L1_2 ~= "" then
        L1_2 = _UPVALUE2_.Get
        L2_2 = _UPVALUE1_.GetWorld
        L2_2, L3_2, L4_2, L5_2 = L2_2()
        L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
        if L1_2 then
          L3_2 = L1_2
          L2_2 = L1_2.SetMatchId
          L4_2 = A0_2.match_id
          L2_2(L3_2, L4_2)
          L3_2 = L1_2
          L2_2 = L1_2.HandlePlayerLeaveGameMatch
          L2_2(L3_2)
        end
      end
    end
  end

  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.CSMatchRoomGetPlayStationMatchIdTReq
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.MatchServer
  L4_1 = L3_1
  L3_1 = L3_1.GetDsRoomId
  L3_1 = L3_1(L4_1)
  L2_1.ds_room_id = L3_1
  L4_1 = L2_1
  L3_1 = L2_1.Request
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 2906-2919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:GetPS5OnlineIdByOpenId]
MatchServer.GetPS5OnlineIdByOpenId = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = IsPS5Family
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = import
    L3_1 = "DFMOnlineIdentityManager"
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1.Get
    L4_1 = GetGameInstance
    L4_1, L5_1, L6_1, L7_1 = L4_1()
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1)
    if L3_1 then
      L5_1 = L3_1
      L4_1 = L3_1.GetPlayerPlatformIdByOpenId
      L6_1 = A1_1
      L4_1 = L4_1(L5_1, L6_1)
      L5_1 = string
      L5_1 = L5_1.isempty
      L6_1 = L4_1
      L5_1 = L5_1(L6_1)
      if not L5_1 then
        L5_1 = _UPVALUE1_
        L6_1 = "MatchServer:GetPS5OnlineIdByOpenId, Return the OnlineId"
        L7_1 = L4_1
        L5_1(L6_1, L7_1)
        return L4_1
      end
    end
  end
  L2_1 = nil
  return L2_1
end

-- Original source =?, lines 2922-2951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SetIpAddressList]
MatchServer.SetIpAddressList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L1_1 = {}
  L2_1 = {}
  L3_1 = A0_1.dsHostInfo
  if L3_1 ~= nil then
    L3_1 = A0_1.dsHostInfo
    L3_1 = #L3_1
    if L3_1 ~= 0 then
      goto lbl_14
    end
  end
  L3_1 = _ENV
  L4_1 = "MatchServer:SetIpAddressList  self.dsHostInfo is nil or empty"
  L3_1(L4_1)
  do return end
  ::lbl_14::
  L3_1 = _UPVALUE1_.pairs
  L4_1 = A0_1.dsHostInfo
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = L7_1.Ip
    if L8_1 then
      L8_1 = L7_1.Port
      if L8_1 then
        L8_1 = _UPVALUE1_.tostring
        L9_1 = L7_1.Ip
        L8_1 = L8_1(L9_1)
        L9_1 = L8_1
        L8_1 = L8_1.gsub
        L10_1 = "%s+"
        L11_1 = ""
        L8_1 = L8_1(L9_1, L10_1, L11_1)
        L9_1 = _UPVALUE1_.tonumber
        L10_1 = L7_1.Port
        L9_1 = L9_1(L10_1)
        if L9_1 and 0 < L9_1 and L9_1 <= 65535 then
          L10_1 = L8_1
          L11_1 = ":"
          L12_1 = _UPVALUE1_.tostring
          L13_1 = L9_1
          L12_1 = L12_1(L13_1)
          L10_1 = L10_1 .. L11_1 .. L12_1
          L11_1 = _UPVALUE1_.table
          L11_1 = L11_1.insert
          L12_1 = L1_1
          L13_1 = L10_1
          L11_1(L12_1, L13_1)
          L11_1 = _UPVALUE1_.table
          L11_1 = L11_1.insert
          L12_1 = L2_1
          L13_1 = L7_1.Domain
          if not L13_1 then
            L13_1 = "unknown"
          end
          L11_1(L12_1, L13_1)
        end
      end
    end
  end
  L3_1 = #L1_1
  if 0 < L3_1 then
    L3_1 = #L1_1
    L4_1 = #L2_1
    if L3_1 == L4_1 then
      L3_1 = #L1_1
      if 0 < L3_1 then
        L3_1 = _UPVALUE1_.table
        L3_1 = L3_1.concat
        L4_1 = L1_1
        L5_1 = ","
        L3_1 = L3_1(L4_1, L5_1)
        if L3_1 then
          goto lbl_79
        end
      end
      L3_1 = ""
      ::lbl_79::
      L4_1 = #L2_1
      if 0 < L4_1 then
        L4_1 = _UPVALUE1_.table
        L4_1 = L4_1.concat
        L5_1 = L2_1
        L6_1 = ","
        L4_1 = L4_1(L5_1, L6_1)
        if L4_1 then
          goto lbl_90
        end
      end
      L4_1 = ""
      ::lbl_90::
      L5_1 = L3_1
      L6_1 = " "
      L7_1 = L4_1
      L5_1 = L5_1 .. L6_1 .. L7_1
      L6_1 = _ENV
      L7_1 = "MatchServer:SetIpAddressList result:"
      L8_1 = L5_1
      L6_1(L7_1, L8_1)
      if L5_1 ~= "" then
        L6_1 = _UPVALUE1_.UKismetSystemLibrary
        L6_1 = L6_1.ExecuteConsoleCommand
        L7_1 = _UPVALUE1_.GetGameInstance
        L7_1 = L7_1()
        L8_1 = "dualChannel.RemoteIpAddressCandidates "
        L9_1 = L5_1
        L8_1 = L8_1 .. L9_1
        L9_1 = nil
        L6_1(L7_1, L8_1, L9_1)
      end
    end
  end
end

-- Original source =?, lines 2953-2965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_UpdateIpListInGame]
MatchServer.UpdateIpListInGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = _ENV
  L2_1 = "MatchServer:_UpdateIpListInGame..."
  L1_1(L2_1)
  L1_1 = A0_1.matchNtf
  if L1_1 then
    L1_1 = A0_1.matchNtf
    L1_1 = L1_1.ds_textual_ip
    L2_1 = A0_1.matchNtf
    L2_1 = L2_1.ds_port
    L3_1 = A0_1.matchNtf
    L3_1 = L3_1.ds_ip_list
    L4_1 = A0_1.matchNtf
    L4_1 = L4_1.ds_domain
    A0_1.dsDomain = L4_1
    L4_1 = _UPVALUE1_.Facade
    L4_1 = L4_1.ProtoManager
    L5_1 = L4_1
    L4_1 = L4_1.GetDNSResolvedAsync
    L4_1 = L4_1(L5_1)
    if L4_1 == true then
      L4_1 = _ENV
      L5_1 = "MatchServer:_UpdateIpListInGame start, ip and port:"
      L6_1 = L1_1
      L7_1 = L2_1
      L4_1(L5_1, L6_1, L7_1)
      L5_1 = A0_1
      L4_1 = A0_1._ParseDsInfoAsync
      L6_1 = L3_1
      L7_1 = L1_1
      L8_1 = L2_1
      L9_1 = _UPVALUE1_.EDnsResloveSeed
      L9_1 = L9_1.UpdateIpInfo
      L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
    end
  end
end

-- Original source =?, lines 2967-2970.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:ClearIpListInGame]
MatchServer.ClearIpListInGame = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "MatchServer:_ClearIpListInGame..."
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1 = L2_1()
  L3_1 = "dualChannel.RemoteIpAddressCandidates "
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 2972-2989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnClientConnectDSSuccessNtf]
MatchServer.OnClientConnectDSSuccessNtf = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L4_1 = _ENV
  L5_1 = "MatchServer:_OnClientConnectDSSuccessNtf IpAddrStr:"
  L6_1 = A1_1
  L7_1 = "Domain:"
  L8_1 = A2_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  if A1_1 ~= nil then
    L4_1 = _UPVALUE1_.string
    L4_1 = L4_1.isempty
    L5_1 = A1_1
    L4_1 = L4_1(L5_1)
    if not L4_1 then
      goto lbl_19
    end
  end
  L4_1 = _ENV
  L5_1 = "MatchServer:_OnClientConnectDSSuccessNtf IpAddrStr is nil or empty"
  L4_1(L5_1)
  do return end
  ::lbl_19::
  L4_1 = _UPVALUE1_.string
  L4_1 = L4_1.match
  L5_1 = A1_1
  L6_1 = "^%[(.-)%]:(%d+)$"
  L4_1, L5_1 = L4_1(L5_1, L6_1)
  if not L4_1 then
    L6_1 = _UPVALUE1_.string
    L6_1 = L6_1.match
    L7_1 = A1_1
    L8_1 = "^(.-):(%d+)$"
    L6_1, L7_1 = L6_1(L7_1, L8_1)
    L5_1 = L7_1
    L4_1 = L6_1
  end
  L6_1 = _ENV
  L7_1 = "MatchServer:_OnClientConnectDSSuccessNtf ip and port is "
  L8_1 = L4_1
  L9_1 = L5_1
  L6_1(L7_1, L8_1, L9_1)
  if L4_1 ~= nil and L5_1 ~= nil then
    L6_1 = _UPVALUE1_.string
    L6_1 = L6_1.isempty
    L7_1 = L4_1
    L6_1 = L6_1(L7_1)
    if not L6_1 then
      L6_1 = _UPVALUE1_.string
      L6_1 = L6_1.isempty
      L7_1 = L5_1
      L6_1 = L6_1(L7_1)
      if not L6_1 then
        goto lbl_58
      end
    end
  end
  L6_1 = _ENV
  L7_1 = "MatchServer:_OnClientConnectDSSuccessNtf ip or port is nil"
  L6_1(L7_1)
  do return end
  ::lbl_58::
  L6_1 = _UPVALUE1_.LogAnalysisTool
  L6_1 = L6_1.DOSendMatchDsCLB
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.AccountServer
  L8_1 = L7_1
  L7_1 = L7_1.GetPlayerIdStr
  L7_1 = L7_1(L8_1)
  L9_1 = A0_1
  L8_1 = A0_1.GetDsRoomId
  L8_1 = L8_1(L9_1)
  L9_1 = A2_1
  L10_1 = L4_1
  L11_1 = _UPVALUE1_.tonumber
  L12_1 = L5_1
  L11_1 = L11_1(L12_1)
  L12_1 = A3_1
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
end

-- Original source =?, lines 2991-2997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_OnClientConnectDSFailedNtf]
MatchServer.OnClientConnectDSFailedNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 then
    L2_1 = _ENV
    L3_1 = "MatchServer:_OnClientConnectDSFailedNtf ip and port is "
    L4_1 = A1_1.Ip
    L5_1 = A1_1.Port
    L2_1(L3_1, L4_1, L5_1)
    L3_1 = A0_1
    L2_1 = A0_1.GetDsRoomId
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE1_.LogAnalysisTool
    L3_1 = L3_1.DOSendConnectDSFailed
    L4_1 = A1_1
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 2999-3007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_ReportStartMatchTglog]
MatchServer.ReportStartMatchTglog = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = TimeUtil
  L2_1 = L2_1.TransUnixTimestamp2YYMMDDHHMMSSString
  L3_1 = TimeUtil
  L3_1 = L3_1.GetCurrentTime
  L3_1 = L3_1()
  L4_1 = TimeUtil
  L4_1 = L4_1.GetTimeOffsetInSeconds
  L4_1 = L4_1()
  L3_1 = L3_1 + L4_1
  L2_1 = L2_1(L3_1)
  L3_1 = pb
  L3_1 = L3_1.CSMatchRoomStartMatchTglogTReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)
  L4_1 = A1_1.ds_room_id
  L3_1.ds_room_id = L4_1
  L4_1 = _UPVALUE1_
  if L4_1 then
    L4_1 = _UPVALUE1_
    L5_1 = L4_1
    L4_1 = L4_1.GetSdkCoreData
    L4_1 = L4_1(L5_1)
  end
  L3_1.sec_report_data = L4_1
  L3_1.client_start_time = L2_1
  L4_1 = _UPVALUE2_
  L5_1 = "MatchServer:_OnPlayerJoinMatchNtf CSMatchRoomStartMatchTglogTReq"
  L6_1 = L3_1.ds_room_id
  L7_1 = L3_1.client_start_time
  L4_1(L5_1, L6_1, L7_1)
  L5_1 = L3_1
  L4_1 = L3_1.Request
  L4_1(L5_1)
end

-- Original source =?, lines 3009-3027.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_RobotJoinMatchNtf]
MatchServer.RobotJoinMatchNtf = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L2_1 = _ENV
  L3_1 = "MatchServer:_RobotJoinMatchNtf "
  L2_1(L3_1)
  L2_1 = A1_1.enemy_robot_nicknames
  if L2_1 ~= nil then
    L3_1 = _UPVALUE1_.table
    L3_1 = L3_1.isempty
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if not L3_1 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L3_1 = _ENV
  L4_1 = "MatchServer:_RobotJoinMatchNtf  enemy_robot_nicknames"
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  L3_1 = _UPVALUE1_.import
  L4_1 = "FontStyleRuntimeManager"
  L3_1 = L3_1(L4_1)
  L3_1 = L3_1.Get
  L3_1 = L3_1()
  L4_1 = {}
  L5_1 = "Body2_24pt"
  L6_1 = "Body0_20pt"
  L7_1 = "Body4_28pt"
  L8_1 = "Header4_32pt"
  L4_1[1] = L5_1
  L4_1[2] = L6_1
  L4_1[3] = L7_1
  L4_1[4] = L8_1
  L5_1 = _UPVALUE1_.ipairs
  L6_1 = L2_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    if L9_1 and L9_1 ~= "" and L3_1 then
      L10_1 = _UPVALUE1_.ipairs
      L11_1 = L4_1
      L10_1, L11_1, L12_1 = L10_1(L11_1)
      for L13_1, L14_1 in L10_1, L11_1, L12_1 do
        L16_1 = L3_1
        L15_1 = L3_1.WarmupText
        L17_1 = L14_1
        L18_1 = L9_1
        L15_1(L16_1, L17_1, L18_1)
      end
    end
  end
end

-- Original source =?, lines 3029-3052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_StartMatchSucceed]
MatchServer.StartMatchSucceed = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1
  L4_1 = EnableNewSeamlessTravel
  L4_1 = L4_1()
  if L4_1 then
    L5_1 = A0_1
    L4_1 = A0_1._StartMatchSucceedInFlow
    L6_1 = A1_1
    L7_1 = A2_1
    L8_1 = A3_1
    L4_1(L5_1, L6_1, L7_1, L8_1)
    return
  end
  L4_1 = _UPVALUE1_.Timer
  L4_1 = L4_1.DelayCall
  L5_1 = 2

  function L6_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.GetMatchModeInfo
    L0_2 = L0_2(L1_2)
    L1_2 = L0_2 or L1_2
    if L0_2 then
      L1_2 = L0_2.map_id
    end
    L2_2 = A0_1
    L3_2 = L2_2
    L2_2 = L2_2.GetBossType
    L2_2 = L2_2(L3_2)
    L3_2 = A0_1
    L4_2 = L3_2
    L3_2 = L3_2.GetEvacuationPointConfigId
    L3_2 = L3_2(L4_2)
    L4_2 = _UPVALUE1_
    L5_2 = "MatchServer:_StartMatchSucceed  EvacuationPointConfigId"
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = A0_1
    L5_2 = L4_2
    L4_2 = L4_2.FillSOLChallengeData
    L6_2 = L0_2.game_rule
    L7_2 = _UPVALUE2_.MatchGameRule
    L7_2 = L7_2.SOLChallengeRule
    L6_2 = L6_2 == L7_2
    L4_2(L5_2, L6_2)
    L4_2 = _UPVALUE3_.StartMatchSucceed
    L5_2 = _UPVALUE2_.GetWorld
    L5_2 = L5_2()
    L6_2 = 999
    L7_2 = "QStage_999_1"
    L8_2 = 1
    L9_2 = _UPVALUE2_.Server
    L9_2 = L9_2.GameModeServer
    L10_2 = L9_2
    L9_2 = L9_2.GetLevelName
    L11_2 = L1_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = _UPVALUE2_.Server
    L10_2 = L10_2.AccountServer
    L11_2 = L10_2
    L10_2 = L10_2.IsInRoom
    L10_2 = L10_2(L11_2)
    L11_2 = _UPVALUE4_
    L12_2 = L2_2
    L13_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    A0_1.UseSeamlessTravel = L4_2
    L4_2 = _UPVALUE3_.PrepareIntroEvent
    L5_2 = _UPVALUE2_.GetWorld
    L5_2 = L5_2()
    L6_2 = 999
    L7_2 = "QStage_999_1"
    L8_2 = 16
    L9_2 = _UPVALUE5_
    L10_2 = _UPVALUE6_.iris_event_course_id
    L11_2 = _UPVALUE2_.Server
    L11_2 = L11_2.GameModeServer
    L12_2 = L11_2
    L11_2 = L11_2.GetLevelName
    L13_2 = L1_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end

  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 3054-3093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:_StartMatchSucceedInFlow]
MatchServer.StartMatchSucceedInFlow = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1
  L4_1 = Timer
  L4_1 = L4_1.DelayCall
  L5_1 = 2

  function L6_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L0_2 = A0_1
    L1_2 = L0_2
    L0_2 = L0_2.GetMatchModeInfo
    L0_2 = L0_2(L1_2)
    L1_2 = L0_2 or L1_2
    if L0_2 then
      L1_2 = L0_2.map_id
    end
    L2_2 = A0_1
    L3_2 = L2_2
    L2_2 = L2_2.GetBossType
    L2_2 = L2_2(L3_2)
    L3_2 = A0_1
    L4_2 = L3_2
    L3_2 = L3_2.GetEvacuationPointConfigId
    L3_2 = L3_2(L4_2)
    L4_2 = _UPVALUE1_
    L5_2 = "MatchServer:_StartMatchSucceedInFlow  EvacuationPointConfigId"
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = A0_1
    L5_2 = L4_2
    L4_2 = L4_2.FillSOLChallengeData
    L6_2 = L0_2.game_rule
    L7_2 = MatchGameRule
    L7_2 = L7_2.SOLChallengeRule
    L6_2 = L6_2 == L7_2
    L4_2(L5_2, L6_2)
    L4_2 = Server
    L4_2 = L4_2.GameModeServer
    L5_2 = L4_2
    L4_2 = L4_2.GetLevelName
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = Server
    L5_2 = L5_2.AccountServer
    L6_2 = L5_2
    L5_2 = L5_2.IsInRoom
    L5_2 = L5_2(L6_2)
    L6_2 = _UPVALUE3_
    L6_2 = L6_2()
    L6_2.QuestId = 999
    L6_2.StageName = "QStage_999_1"
    L6_2.MatchSucceedObjectiveId = 1
    L6_2.map_name = L4_2
    L6_2.isInRoom = L5_2
    L7_2 = _UPVALUE4_
    L6_2.MatchInfo = L7_2
    L6_2.RebornPlayerType = L2_2
    L6_2.PrepareIntroEventObjectiveId = 16
    L7_2 = _UPVALUE5_
    L6_2.EventIds = L7_2
    L7_2 = _UPVALUE6_.iris_event_course_id
    L6_2.EventCourseId = L7_2
    L6_2.EvacuationPointConfigId = L3_2
    L7_2 = _UPVALUE7_.StartFlowLoading
    L8_2 = GetWorld
    L8_2 = L8_2()
    L9_2 = _UPVALUE7_.GetSeamlessTravelFlowName
    L9_2 = L9_2()
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = _UPVALUE7_.CanUseSeamlessTravel
    L8_2 = GetWorld
    L8_2 = L8_2()
    L9_2 = L4_2
    L10_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    A0_1.UseSeamlessTravel = L7_2
  end

  L4_1(L5_1, L6_1)
end

-- Original source =?, lines 3096-3127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:SeamlessGuide]
MatchServer.SeamlessGuide = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L2_1 = UE
  L2_1 = L2_1.DFMIrisEnterSubsystem
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L4_1 = GetWorld
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L4_1()
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  L2_1.IsTutorial = true
  L2_1 = _UPVALUE1_.EnableNewSeamlessTravel
  L2_1 = L2_1()
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "SeamlessFlow:MatchServer:SeamlessGuide"
    L2_1(L3_1)
    L2_1 = Server
    L2_1 = L2_1.AccountServer
    L3_1 = L2_1
    L2_1 = L2_1.IsInRoom
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE3_
    L3_1 = L3_1()
    L3_1.QuestId = 999
    L3_1.StageName = "QStage_999_1"
    L3_1.MatchSucceedObjectiveId = 1
    L3_1.map_name = "Forrest_Tutorial"
    L3_1.isInRoom = L2_1
    L3_1.MatchInfo = A1_1
    L3_1.RebornPlayerType = 0
    L3_1.EvacuationPointConfigId = 0
    L4_1 = _UPVALUE4_.StartFlowLoading
    L5_1 = GetWorld
    L5_1 = L5_1()
    L6_1 = _UPVALUE4_.GetSeamlessTravelFlowName
    L6_1 = L6_1()
    L7_1 = L3_1
    L4_1(L5_1, L6_1, L7_1)
    L4_1 = _UPVALUE4_.CanUseSeamlessTravel
    L5_1 = GetWorld
    L5_1 = L5_1()
    L6_1 = L3_1.map_name
    L7_1 = L2_1
    L4_1 = L4_1(L5_1, L6_1, L7_1)
    A0_1.UseSeamlessTravel = L4_1
    return
  else
    L2_1 = _UPVALUE2_
    L3_1 = "IrisEnterStage:MatchServer:SeamlessGuide"
    L2_1(L3_1)
    L2_1 = Server
    L2_1 = L2_1.MatchServer
    L3_1 = UE
    L3_1 = L3_1.DFMIrisEnterSeamlessGameplayHelper
    L3_1 = L3_1.StartMatchSucceed
    L4_1 = GetWorld
    L4_1 = L4_1()
    L5_1 = 999
    L6_1 = "QStage_999_1"
    L7_1 = 1
    L8_1 = "Forrest_Tutorial"
    L9_1 = Server
    L9_1 = L9_1.AccountServer
    L10_1 = L9_1
    L9_1 = L9_1.IsInRoom
    L9_1 = L9_1(L10_1)
    L10_1 = A1_1
    L11_1 = 0
    L12_1 = 0
    L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
    L2_1.UseSeamlessTravel = L3_1
    return
  end
end

-- Original source =?, lines 3130-3145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:FillSOLChallengeData]
MatchServer.FillSOLChallengeData = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = "MatchServer:FillSOLChallengeData(), bIsTrials = "
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE1_
  L2_1 = L2_1()
  if A1_1 then
    L2_1.bIsTrials = true
    L3_1 = _UPVALUE2_.Server
    L3_1 = L3_1.LobbySOLChallengeServer
    L4_1 = L3_1
    L3_1 = L3_1.GetCurRound
    L3_1 = L3_1(L4_1)
    L2_1.TrialsMatchSequence = L3_1
    L3_1 = _UPVALUE2_.Server
    L3_1 = L3_1.LobbySOLChallengeServer
    L4_1 = L3_1
    L3_1 = L3_1.GetLifeNum
    L3_1 = L3_1(L4_1)
    L2_1.CurrentLifelampQuantity = L3_1
    L3_1 = _UPVALUE2_.Server
    L3_1 = L3_1.LobbySOLChallengeServer
    L4_1 = L3_1
    L3_1 = L3_1.GetTotalLifeNum
    L3_1 = L3_1(L4_1)
    L2_1.MaxLifelampQuantity = L3_1
    L3_1 = _UPVALUE2_.Server
    L3_1 = L3_1.LobbySOLChallengeServer
    L4_1 = L3_1
    L3_1 = L3_1.GetCurMandelNum
    L3_1 = L3_1(L4_1)
    L2_1.MandelBrickNums = L3_1
    L3_1 = _UPVALUE2_.Server
    L3_1 = L3_1.LobbySOLChallengeServer
    L4_1 = L3_1
    L3_1 = L3_1.GetTeamScore
    L3_1 = L3_1(L4_1)
    L2_1.AccumulateActvPoints = L3_1
  else
    L2_1.bIsTrials = false
  end
  L3_1 = _UPVALUE3_.Get
  L4_1 = _UPVALUE2_.GetWorld
  L4_1, L5_1 = L4_1()
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = L3_1
  L3_1 = L3_1.SetTrialsSeamlessInfo
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 3148-3150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:IsInTDMGameMode]
MatchServer.IsInTDMGameMode = function(A0_1)
  local L1_1, L2_1
  L1_1 = A0_1._matchModeInfo
  if L1_1 then
    L1_1 = A0_1._matchModeInfo
    L1_1 = L1_1.game_mode
    L2_1 = MatchGameMode
    L2_1 = L2_1.TDMGameMode
    L1_1 = L1_1 == L2_1
  end
  return L1_1
end

-- Original source =?, lines 3153-3155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MatchServer][string:IsSeamlessTravel]
MatchServer.IsSeamlessTravel = function(A0_1)
  local L1_1
  L1_1 = A0_1._bIsSeamlessTravel
  return L1_1
end

return MatchServer
