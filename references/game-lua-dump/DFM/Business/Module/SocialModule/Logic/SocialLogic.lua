-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SocialModule.Logic.SocialLogic
-- Debug sources: @SocialLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SocialLogic = {}

-- Original source @SocialLogic.lua, lines 41-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:AddListeners]
SocialLogic.AddListeners = function()
  Server.TeamServer.Events.evtTeammatePackUpdateChanged:AddListener(SocialLogic.OnTeammateMapDownloaded)
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:AddListener(SocialLogic.OnMapDownloaded)
  Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:AddListener(SocialLogic.OnMapDownloadedHD)
  Module.LitePackage.Config.evtDownloadManagerNtfAllModuleChecked:AddListener(SocialLogic.OnAllModuleChecked)
  Module.LitePackage.Config.evtNowDownloadShaderNeedWait:AddListener(SocialLogic.OnNowDownloadShader)
  Server.MatchServer.Events.evtStartMatching:AddListener(SocialLogic.OnStartMatching)
  Server.MatchServer.Events.evtPrepareJoinMatch:AddListener(SocialLogic.OnPrepareJoinMatch)
  Facade.UIManager.Events.evtStackUIChanged:AddListener(SocialLogic.OnStackUIChanged)
  if IsPS5Family() and DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateWithOnlineId then
    SocialField._OnlineIdUpdateHandle = DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateWithOnlineId:Add(CreateCPlusCallBack(function(_, uid, onlineid)
      return SocialLogic.HandleOnlineIdCacheUpdate(uid, onlineid)
    end, Module.Social))
  end
end

-- Original source @SocialLogic.lua, lines 73-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:RemoveListeners]
SocialLogic.RemoveListeners = function()
  Server.TeamServer.Events.evtTeammatePackUpdateChanged:RemoveListener(SocialLogic.OnTeammateMapDownloaded)
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:RemoveListener(SocialLogic.OnMapDownloaded)
  Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged:RemoveListener(SocialLogic.OnMapDownloadedHD)
  Module.LitePackage.Config.evtDownloadManagerNtfAllModuleChecked:RemoveListener(SocialLogic.OnAllModuleChecked)
  Module.LitePackage.Config.evtNowDownloadShaderNeedWait:RemoveListener(SocialLogic.OnNowDownloadShader)
  Server.MatchServer.Events.evtStartMatching:RemoveListener(SocialLogic.OnStartMatching)
  Server.MatchServer.Events.evtPrepareJoinMatch:RemoveListener(SocialLogic.OnPrepareJoinMatch)
  Facade.UIManager.Events.evtStackUIChanged:RemoveListener(SocialLogic.OnStackUIChanged)
  if USteamService then
  end
  if IsPS5Family() and DFMOnlineIdentityManager and DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateWithOnlineId and SocialField._OnlineIdUpdateHandle then
    DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateWithOnlineId:Remove(SocialField._OnlineIdUpdateHandle)
    SocialField._OnlineIdUpdateHandle = nil
  end
end

-- Original source @SocialLogic.lua, lines 97-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OpenInvitePanel]
SocialLogic.OpenInvitePanel = function(fCallback)
  if not Module.Social.Field:GetHasOpenPlayerInfoPanel() then
    local function fOnLoadfFin()
      if fCallback then
        fCallback()
      end
    end
    
    Module.Social.Field:SetHasOpenPlayerInfoPanel(true)
    logerror("SocialLogic.OpenInvitePanel")
    local handle = Facade.UIManager:AsyncShowUI(UIName2ID.InviteFriendList, fOnLoadfFin)
    Module.Social:SetTeamListHandle(handle)
  end
end

-- Original source @SocialLogic.lua, lines 120-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:GetOnlinePlayerStateFromStateCode]
SocialLogic.GetOnlinePlayerStateFromStateCode = function(localStateCode)
  loginfo("SocialLogic:GetOnlinePlayerStateFromStateCode", localStateCode)
  if localStateCode & GlobalPlayerStateEnums.EPlayerState_Online == 0 then
    return GlobalPlayerStateEnums.EPlayerState_Offline
  elseif localStateCode & GlobalPlayerStateEnums.EPlayerState_InMatch ~= 0 then
    return GlobalPlayerStateEnums.EPlayerState_InMatch
  elseif localStateCode & GlobalPlayerStateEnums.EPlayerState_Matching ~= 0 then
    return GlobalPlayerStateEnums.EPlayerState_Matching
  elseif localStateCode & GlobalPlayerStateEnums.EPlayerState_PickHeroStage ~= 0 then
    return GlobalPlayerStateEnums.EPlayerState_PickHeroStage
  elseif localStateCode & GlobalPlayerStateEnums.EPlayerState_Face2FaceTeamRoom ~= 0 then
    return GlobalPlayerStateEnums.EPlayerState_Face2FaceTeamRoom
  elseif localStateCode & GlobalPlayerStateEnums.EPlayerState_InTeam ~= 0 then
    return GlobalPlayerStateEnums.EPlayerState_InTeam
  elseif localStateCode & GlobalPlayerStateEnums.EPlayerState_InRoom ~= 0 then
    return GlobalPlayerStateEnums.EPlayerState_InRoom
  elseif localStateCode & GlobalPlayerStateEnums.EPlayerState_WaitDS ~= 0 then
    return GlobalPlayerStateEnums.EPlayerState_WaitDS
  else
    return GlobalPlayerStateEnums.EPlayerState_Online
  end
end

-- Original source @SocialLogic.lua, lines 143-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnCsFaceToFaceReq]
SocialLogic.OnCsFaceToFaceReq = function(type, key, fCallBack)
  local function onCsFaceToFaceRes(res)
    if res and res.result == 0 then
      fCallBack(res.player_list)
    end
  end

  local req = pb.CSFriendFaceToFaceTReq:New()
  req.key = tonumber(key)
  req.type = type
  req:Request(onCsFaceToFaceRes)
end

-- Original source @SocialLogic.lua, lines 156-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:PrcessTeamInvite]
SocialLogic.PrcessTeamInvite = function(teamID, playerId, playerName, memberNum, playerSource, lastRoomId, fCallBack, matchMode, customSuccessPrompt)
  memberNum = memberNum or 0

  local function TeamInvite()
    local coolDownTime = Module.Social.Field:GetCoolDownPlayerTime(playerId)
    if 0 < coolDownTime then
      Module.CommonTips:ShowSimpleTip(Module.Social.Config.Loc.Inviting)
      return
    end
    local matchId, matchModeInfo
    if SocialLogic.IsInMp() then
      local MPModeList = Module.BattlefieldEntry:GetSelectedModeList()
      if MPModeList and MPModeList[1] then
        matchId = MPModeList[1].match_mode_id
        matchModeInfo = MPModeList[1]
      end
    else
      matchId = Server.GameModeServer:GetMatchId()
      matchModeInfo = Server.GameModeServer:GetMatchMode()
    end
    Server.TeamServer:ReqInvite(matchId, playerId, playerName, playerSource, lastRoomId, matchModeInfo, fCallBack, customSuccessPrompt)
  end

  local function TeamApplyJoin()
    if SocialLogic.CanEnterTargetGameMode(matchMode) then
      Server.TeamServer:ApplyJoin(teamID, playerId, playerName, playerSource, fCallBack, customSuccessPrompt)
    else
      logerror("SocialLogic.PrcessTeamInvite 申请入队目标模式未下载 matchMode = ", matchMode)
    end
  end

  local function handlePrcessTeamInvite()
    if Server.AccountServer:IsInTeam() then
      local myTeamNum = Server.TeamServer:GetTeamMatesNum()
      if VersionUtil.IsGameChannelSteam() then
        local myMode = Server.TeamServer:GetTeamMatchMode()
        if myMode and myMode.game_mode and myMode.game_mode == MatchGameMode.BlackHawkDown then
          TeamInvite()
          return
        end
        if teamID and teamID ~= 0 then
          if Server.TeamServer:GetTeamID() ~= teamID then
            Server.TeamServer:ExitTeam(TeamApplyJoin)
          elseif Server.TeamServer:GetTeamID() == teamID then
            Module.CommonTips:ShowSimpleTip(ServerTipCode.AlreadyInTeam)
          end
        else
          TeamInvite()
        end
      else
        local myMode = Server.TeamServer:GetTeamMatchMode()
        if myMode and myMode.game_mode and myMode.game_mode == MatchGameMode.BlackHawkDown then
          TeamInvite()
          return
        end
        if memberNum and 1 < memberNum and myTeamNum < 2 and Module.Recruit:IsRecruiting() == false then
          TeamApplyJoin()
        else
          TeamInvite()
        end
      end
    elseif Server.AccountServer:IsInIdle() then
      if memberNum and (1 < memberNum or 1 <= memberNum and matchMode and matchMode == MatchGameMode.BlackHawkDown) then
        if matchMode == MatchGameMode.BlackHawkDown and not Module.LobbyBHD:CheckAndShowDriverWarningTipOnce(true) then
          return
        end
        TeamApplyJoin()
      else
        local bNotarget = Module.Social.Field:GetPanelSource() ~= Module.Social.Config.EPanelSource.PreParation
        if Module.Team:IsInBattleField() then
          local modeList = Module.BattlefieldEntry:GetSelectedModeList()
          local groupId = Module.BattlefieldEntry:GetGroupId()
          if IsPS5Family() then
            local function callback(bSuccessful)
              if bSuccessful then
                Server.TeamServer:CreateTeamWithModeList(modeList, groupId, nil, 1, TeamInvite)
              end
            end
            
            Module.Social:ProcessPlatformSession(EPlatformSessionRestriction.Public, callback)
            return
          end
          Server.TeamServer:CreateTeamWithModeList(modeList, groupId, nil, 1, TeamInvite)
        else
          if IsPS5Family() then
            local function callback(bSuccessful)
              if bSuccessful then
                Server.TeamServer:CreateTeam(Server.GameModeServer:GetMatchModes(), bNotarget, 1, TeamInvite)
              end
            end
            
            Module.Social:ProcessPlatformSession(EPlatformSessionRestriction.Public, callback)
            return
          end
          Server.TeamServer:CreateTeam(Server.GameModeServer:GetMatchModes(), bNotarget, 1, TeamInvite)
        end
      end
    end
  end

  if IsXboxSeries() or IsPS5Family() then
    Module.Team:CanTeamWithPlayerViaCrossPlayPermission(playerId, function(res)
      if res then
        handlePrcessTeamInvite()
      else
        Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.CannotTeamUpDueToCrossNetworkPrivilegeMismatch)
      end
    end)
  else
    handlePrcessTeamInvite()
  end
end

-- Original source @SocialLogic.lua, lines 314-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:QQInviteReq]
SocialLogic.QQInviteReq = function(teamId, inviterId)
  local game_data = {
    Type = "TeamInvite",
    TeamID = teamId,
    InviterID = inviterId
  }
  local game_data_json = Json.encode(game_data)
  local extraInfo = {game_data = game_data_json, isFriendInGame = false}
  local extraJson = Json.encode(extraInfo)
  local type = Module.Login.Config.MSDKFriendReqType.kMSDKFriendReqTypeInvite
  logerror("horis:" .. extraJson)
  local checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemSocialShare, nil, nil, true)
  if checkResult == EFirstLockResult.Open then
    Module.Login:FriendSendMessage("QQ", type, "", "组队邀请", "DFM组队邀请", "", "", extraJson)
  end
end

-- Original source @SocialLogic.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:SetGenderIcon]
SocialLogic.SetGenderIcon = function(img, gender)
  img:AsyncSetImagePath(EGender2Iconpath[gender], false)
end

-- Original source @SocialLogic.lua, lines 346-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:fSortByOrigin]
SocialLogic.fSortByOrigin = function(A, B)
  local Astate = SocialLogic.GetOnlinePlayerStateFromStateCode(A.state)
  local Bstate = SocialLogic.GetOnlinePlayerStateFromStateCode(B.state)
  if Astate ~= Bstate then
    return Astate > Bstate
  end
  if A.source ~= B.source then
    return A.source < B.source
  elseif A.source == TeamInviteSource.FromFriend and B.source == TeamInviteSource.FromFriend then
    local AFav = Server.FriendServer:GetFriendFav(A.player_id)
    local BFav = Server.FriendServer:GetFriendFav(B.player_id)
    if AFav ~= BFav then
      return AFav > BFav
    elseif A.last_logout_time ~= B.last_logout_time then
      return A.last_logout_time > B.last_logout_time
    end
  elseif A.source == TeamInviteSource.FromRecent and B.source == TeamInviteSource.FromRecent then
    return A.last_logout_time > B.last_logout_time
  end
  return A.player_id < B.player_id
end

-- Original source @SocialLogic.lua, lines 369-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:fSortByFav]
SocialLogic.fSortByFav = function(A, B)
  local Astate = SocialLogic.GetOnlinePlayerStateFromStateCode(A.state)
  local Bstate = SocialLogic.GetOnlinePlayerStateFromStateCode(B.state)
  if Astate ~= Bstate then
    return Astate > Bstate
  end
  local AFav = Server.FriendServer:GetFriendFav(A.player_id)
  local BFav = Server.FriendServer:GetFriendFav(B.player_id)
  if AFav ~= BFav then
    return AFav > BFav
  end
  if A.friend_type ~= B.friend_type then
    return A.friend_type > B.friend_type
  end
  if A.last_logout_time ~= B.last_logout_time then
    return A.last_logout_time > B.last_logout_time
  end
  return A.player_id < B.player_id
end

-- Original source @SocialLogic.lua, lines 390-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:fSortByState]
SocialLogic.fSortByState = function(A, B)
  local Astate = SocialLogic.GetOnlinePlayerStateFromStateCode(A.state)
  local Bstate = SocialLogic.GetOnlinePlayerStateFromStateCode(B.state)
  if Astate ~= Bstate then
    return Astate > Bstate
  end
  if A.fighting_time ~= B.fighting_time then
    return A.fighting_time > B.fighting_time
  end
  return A.player_id < B.player_id
end

-- Original source @SocialLogic.lua, lines 409-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:SortPlayerState]
SocialLogic.SortPlayerState = function(Astate, Bstate)
  if Astate & GlobalPlayerStateEnums.EPlayerState_Online == 0 and Bstate & GlobalPlayerStateEnums.EPlayerState_Online == GlobalPlayerStateEnums.EPlayerState_Online then
    return 0
  end
  if Astate & GlobalPlayerStateEnums.EPlayerState_Online == GlobalPlayerStateEnums.EPlayerState_Online and Bstate & GlobalPlayerStateEnums.EPlayerState_Online == 0 then
    return 1
  end
  if Astate & GlobalPlayerStateEnums.EPlayerState_Matching == 0 and Bstate & GlobalPlayerStateEnums.EPlayerState_Matching == GlobalPlayerStateEnums.EPlayerState_Matching then
    return 0
  end
  if Astate & GlobalPlayerStateEnums.EPlayerState_Matching == GlobalPlayerStateEnums.EPlayerState_Matching and Bstate & GlobalPlayerStateEnums.EPlayerState_Matching == 0 then
    return 1
  end
  if Astate & GlobalPlayerStateEnums.EPlayerState_InMatch == 0 and Bstate & GlobalPlayerStateEnums.EPlayerState_InMatch == GlobalPlayerStateEnums.EPlayerState_InMatch then
    return 0
  end
  if Astate & GlobalPlayerStateEnums.EPlayerState_InMatch == GlobalPlayerStateEnums.EPlayerState_InMatch and Bstate & GlobalPlayerStateEnums.EPlayerState_InMatch == 0 then
    return 1
  end
  if Astate & GlobalPlayerStateEnums.EPlayerState_Offline ~= GlobalPlayerStateEnums.EPlayerState_Offline and Bstate & GlobalPlayerStateEnums.EPlayerState_Offline == GlobalPlayerStateEnums.EPlayerState_Offline then
    return 1
  end
  if Astate & GlobalPlayerStateEnums.EPlayerState_Offline == GlobalPlayerStateEnums.EPlayerState_Offline and Bstate & GlobalPlayerStateEnums.EPlayerState_Offline ~= GlobalPlayerStateEnums.EPlayerState_Offline then
    return 0
  end
  return -1
end

-- Original source @SocialLogic.lua, lines 439-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:GetMapNameByModes]
SocialLogic.GetMapNameByModes = function(modes)
  modes = setdefault(modes, {})

  local function fGetMapData(matchId)
    local maptable = Facade.TableManager:GetTable("TDMMapBoardConfig")
    for _, v in pairs(maptable) do
      if v.MatchModeID == matchId then
        return v
      end
    end
  end

  local size = #modes
  local ret = ""
  if size == 1 then
    local matchId = modes[1].match_mode_id or modes[1].match_id
    local mapData = fGetMapData(matchId)
    if mapData then
      ret = ret .. (mapData.MapName or "")
    end
  else
    ret = ret .. StringUtil.PluralTextFormat(Module.Social.Config.Loc.MultipleMap, {MapNum = size})
  end
  return ret
end

-- Original source @SocialLogic.lua, lines 466-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:GetModeNameList]
SocialLogic.GetModeNameList = function()
  if not Module.Social.Field:GetModeNameList() then
    local matchDataConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
    local sol01 = Module.Social.Config.Loc.TeamInviteMode_SOL01
    local sol02 = Module.Social.Config.Loc.TeamInviteMode_SOL02
    local mp = Module.Social.Config.Loc.TeamInviteMode_MP
    local modeNameList = {}
    modeNameList[sol01] = {}
    modeNameList[sol02] = {}
    modeNameList[mp] = {}
    for k, v in pairs(matchDataConfig) do
      if v.GameMode == 1 then
        if v.RaidID == 0 then
          if not table.contains(modeNameList[sol01], v.MapID) then
            table.insert(modeNameList[sol01], v.MapID)
          end
        elseif not table.contains(modeNameList[sol02], v.MapID) then
          table.insert(modeNameList[sol02], v.MapID)
        end
      elseif v.GameMode == 2 and not table.contains(modeNameList[mp], v.MapID) then
        table.insert(modeNameList[mp], v.MapID)
      end
    end
    Module.Social.Field:SetModeNameList(modeNameList)
  end
  return Module.Social.Field:GetModeNameList()
end

-- Original source @SocialLogic.lua, lines 499-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:IsInMp]
SocialLogic.IsInMp = function()
  return Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby
end

-- Original source @SocialLogic.lua, lines 503-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:GetTeamMemberMaxNum]
SocialLogic.GetTeamMemberMaxNum = function()
  return SocialLogic.IsInMp() and Module.Recruit.Config.MPMaxMemberNum or Module.Recruit.Config.SOLMaxMemberNum
end

-- Original source @SocialLogic.lua, lines 507-514.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:SortMembersBySeat]
SocialLogic.SortMembersBySeat = function(members)
  local memberList = {}
  for k, v in pairs(members) do
    table.insert(memberList, v)
  end
  table.sort(memberList, function(a, b)
    return a.Seat < b.Seat
  end)
  return memberList
end

-- Original source @SocialLogic.lua, lines 518-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:GetCurrentMode]
SocialLogic.GetCurrentMode = function()
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  local modeList = {
    SOL = {
      EGameFlowStageType.SafeHouse,
      EGameFlowStageType.ModeHallToSafeHouse,
      EGameFlowStageType.GameToSafeHouse
    },
    MP = {
      EGameFlowStageType.Lobby,
      EGameFlowStageType.ModeHallToLobby,
      EGameFlowStageType.GameToLobby
    },
    BHD = {
      EGameFlowStageType.LobbyBHD,
      EGameFlowStageType.ModeHallToLobbyBHD,
      EGameFlowStageType.GameToLobbyBHD
    }
  }
  for modeType, modeValues in pairs(modeList) do
    for _, value in ipairs(modeValues) do
      if value == gameFlowType then
        return modeType
      end
    end
  end
  return "Other"
end

-- Original source @SocialLogic.lua, lines 548-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnTeammateMapDownloaded]
SocialLogic.OnTeammateMapDownloaded = function(nickName, packName)
  loginfo("SocialLogic.OnTeammateMapDownloaded", nickName, packName)
  if IsConsole() then
    logerror("SocialLogic.OnTeammateMapDownloaded,now is console environment!!!")
    return
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Module.Social:ShowDownloadedTips(nickName, packName)
  else
    logwarning("SocialLogic.OnTeammateMapDownloaded, not in front end")
  end
end

-- Original source @SocialLogic.lua, lines 561-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnNowDownloadShader]
SocialLogic.OnNowDownloadShader = function()
  Module.CommonTips:ShowSimpleTip(Module.LitePackage.Config.Loc.LITE_PAK_NOW_DOWNLOAD_SHADER)
end

-- Original source @SocialLogic.lua, lines 566-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnMapDownloadedHD]
SocialLogic.OnMapDownloadedHD = function(moduleName, installState)
  loginfo("SocialLogic.OnMapDownloadedHD", moduleName, installState)
  local packState = Module.ExpansionPackCoordinator.Config.PackState
  SocialLogic.OnMapDownloaded(moduleName, packState and installState == packState.Installed, 0)
end

-- Original source @SocialLogic.lua, lines 572-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnMapDownloaded]
SocialLogic.OnMapDownloaded = function(moduleName, bSuccess, errorCode)
  loginfo("SocialLogic.OnMapDownloaded", moduleName, bSuccess, errorCode)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    if errorCode == 0 and bSuccess == true then
      local downloadInfo = Module.ExpansionPackCoordinator:GetDownloadConfigByModuleName(moduleName)
      if downloadInfo == nil or downloadInfo.MapOrModeDownload ~= 1 then
        logerror("SocialLogic.OnMapDownloaded, downloadInfo not valid!!!", "downloadInfo", downloadInfo, "ResourceType", downloadInfo and downloadInfo.MapOrModeDownload)
        return
      end
      Module.CommonTips:ShowSimpleTip(string.format(Module.Social.Config.Loc.MapDownloaded, downloadInfo.QuestName))
      if Server.TeamServer:IsInTeam() then
        Server.TeamServer:ReqUpdatePackQuest(nil, TeamUpdatePackQuestType.TeamUpdatePackQuestFinish, {
          downloadInfo.QuestID
        })
        Server.TeamServer:ReqUpdatePackQuest()
      end
    else
      logerror("SocialLogic.OnMapDownloaded errorCode", errorCode)
    end
  else
    logwarning("SocialLogic.OnMapDownloaded, not in front end")
  end
end

-- Original source @SocialLogic.lua, lines 598-603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnAllModuleChecked]
SocialLogic.OnAllModuleChecked = function()
  loginfo("SocialLogic.OnAllModuleChecked")
  if Server.TeamServer:GetTeamNum() > 1 then
    Server.TeamServer:ReqUpdatePackQuest()
  end
end

-- Original source @SocialLogic.lua, lines 605-676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnStartMatching]
SocialLogic.OnStartMatching = function()
  loginfo("SocialLogic.OnStartMatching")
  Module.LitePackage:CachQuestToDownload()
  Module.ExpansionPackCoordinator:PauseAll()
  if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP or Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
    local function fGetMapNameStrByMapList(mapList)
      local mapNamesStr = ""
      
      for k, v in pairs(mapList) do
        local separateStr = k == #mapList and "" or Module.Social.Config.Loc.SymbolCaesura
        mapNamesStr = string.format("%s%s%s", mapNamesStr, Module.ExpansionPackCoordinator:GetQuestNameByMapId(v.mapId), separateStr)
      end
      return mapNamesStr
    end
    
    local modeList
    if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
      modeList = {}
      local groupId = Module.BattlefieldEntry:GetGroupId()
      if Server.GameModeServer:GetTDMGroupMapSelectType(groupId) == 3 then
        modeList = Module.BattlefieldEntry:GetSelectedModeList()
      else
        local mapList = Server.GameModeServer:GetOpenedMapInGroup(groupId)
        for k, v in pairs(mapList or {}) do
          table.insert(modeList, v.mode)
        end
      end
    elseif Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
      modeList = Server.GameModeServer:GetMatchModes()
    end
    local notDownloadMaps = {}
    
    local function fCheckTableContainsQuestId(questId, notDownloadMaps)
      for k, v in pairs(notDownloadMaps or {}) do
        if v.questId == questId then
          return true
        end
      end
      return false
    end
    
    if Server.TeamServer:GetTeamNum() >= 2 then
      local memberList = Server.TeamServer:GetMembers()
      for k, v in pairs(memberList or {}) do
        loginfo(v.PlayerID, v.PlayerName)
        logtable(v.PackQuestID or {})
      end
      for k, v in pairs(modeList) do
        local questId = Module.ExpansionPackCoordinator:GetQuestIdByMapId(v.map_id)
        if questId and questId ~= 0 then
          for i, j in pairs(memberList or {}) do
            if not table.contains(j.PackQuestID or {}, questId) and not fCheckTableContainsQuestId(questId, notDownloadMaps) then
              table.insert(notDownloadMaps, {
                questId = questId,
                mapId = v.map_id
              })
            end
          end
        else
          logwarning("SocialLogic.OnStartMatching, questId not valid")
        end
      end
      if 0 < #notDownloadMaps then
        Module.CommonTips:ShowSimpleTip(string.format(Module.Social.Config.Loc.TeamMapsNotInMatch, fGetMapNameStrByMapList(notDownloadMaps)))
      end
    else
      for k, v in pairs(modeList) do
        local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(v.map_id)
        local questId = Module.ExpansionPackCoordinator:GetQuestIdByMapId(v.map_id)
        if not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName) and not fCheckTableContainsQuestId(questId, notDownloadMaps) then
          table.insert(notDownloadMaps, {
            questId = questId,
            mapId = v.map_id
          })
        end
      end
      if 0 < #notDownloadMaps then
        Module.CommonTips:ShowSimpleTip(string.format(Module.Social.Config.Loc.MapsNotInMatch, fGetMapNameStrByMapList(notDownloadMaps)))
      end
    end
  end
end

-- Original source @SocialLogic.lua, lines 678-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnStackUIChanged]
SocialLogic.OnStackUIChanged = function()
  loginfo("SocialLogic.OnStackUIChanged")
  Facade.UIManager:CloseUIByHandle(Module.Social.Field:GetDownloadedTipsHandle())
  Facade.UIManager:CloseUIByHandle(Module.Social.Field:GetNotDownloadTipsHandle())
end

-- Original source @SocialLogic.lua, lines 684-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:OnPrepareJoinMatch]
SocialLogic.OnPrepareJoinMatch = function()
  loginfo("SocialLogic.OnPrepareJoinMatch")
  Module.ExpansionPackCoordinator:PauseAll()
end

-- Original source @SocialLogic.lua, lines 689-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:ShowDownloadedTips]
SocialLogic.ShowDownloadedTips = function(nickName, packName)
  loginfo("SocialLogic.ShowDownloadedTips", nickName, packName)
  Facade.UIManager:CloseUIByHandle(Module.Social.Field:GetDownloadedTipsHandle())
  local uiHandle = Facade.UIManager:AsyncShowUI(UIName2ID.TeamSystemDownloadTip, nil, nil, Module.Social.Config.EMapDownloadType.Downloaded, nickName, packName)
  Module.Social.Field:SetDownloadedTipsHandle(uiHandle)
end

-- Original source @SocialLogic.lua, lines 696-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:ShowNotDownloadTips]
SocialLogic.ShowNotDownloadTips = function(mapId, groupId, bFromRoom, bIsBoss)
  loginfo("SocialLogic.ShowNotDownloadTips", mapId, groupId, bFromRoom)
  Facade.UIManager:CloseUIByHandle(Module.Social.Field:GetNotDownloadTipsHandle())
  local uiHandle = Facade.UIManager:AsyncShowUI(UIName2ID.TeamSystemDownloadTip, nil, nil, Module.Social.Config.EMapDownloadType.NotDownload, nil, nil, mapId, groupId, bFromRoom, bIsBoss)
  Module.Social.Field:SetNotDownloadTipsHandle(uiHandle)
end

-- Original source @SocialLogic.lua, lines 706-713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:AddSteamStatusListeners]
SocialLogic.AddSteamStatusListeners = function()
  Server.MatchServer.Events.evtEndMatching:AddListener(SocialLogic.SetSteamDisplayRichPresence)
  Server.MatchServer.Events.evtStartMatching:AddListener(SocialLogic.SetSteamDisplayRichPresence)
  Module.Settlement.Config.Events.evtSettlementStart:AddListener(SocialLogic.SetSteamDisplayQuitGame)
  Facade.ProtoManager:AddNtfListener("CSPlayerJoinMatchNtf", SocialLogic.SetSteamDisplayEnterGame, self)
end

-- Original source @SocialLogic.lua, lines 715-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:RemoveSteamStatusListeners]
SocialLogic.RemoveSteamStatusListeners = function()
  Server.MatchServer.Events.evtEndMatching:RemoveListener(SocialLogic.SetSteamDisplayRichPresence)
  Server.MatchServer.Events.evtStartMatching:RemoveListener(SocialLogic.SetSteamDisplayRichPresence)
  Module.Settlement.Config.Events.evtSettlementStart:RemoveListener(SocialLogic.SetSteamDisplayQuitGame)
end

-- Original source @SocialLogic.lua, lines 722-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:CheckGameTime]
SocialLogic.CheckGameTime = function()
  if USteamService and VersionUtil.IsGameChannelSteam() then
    local duration = math.ceil((os.time() - Module.Social.Field:GetBeginGameTime()) / 60.0)
    USteamService:SetRichPresence("ingametime", duration)
  end
end

-- Original source @SocialLogic.lua, lines 730-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:SetSteamDisplayRichPresence]
SocialLogic.SetSteamDisplayRichPresence = function()
  if USteamService and VersionUtil.IsGameChannelSteam() then
    Server.AccountServer:GetStateInfo(function(res)
      local StateCode = res.State or 1
      local PlayerState = SocialLogic.GetOnlinePlayerStateFromStateCode(StateCode)
      local steamStatus = SocialConfig.EPlayerState2SteamDisplay[PlayerState] or "#Online"
      USteamService:SetRichPresence("steam_display", steamStatus)
      loginfo("SocialLogic.SetSteamDisplayRichPresence Status: ", steamStatus)
    end)
  end
end

-- Original source @SocialLogic.lua, lines 743-762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:SetSteamDisplayEnterGame]
SocialLogic.SetSteamDisplayEnterGame = function(ntf)
  if USteamService and VersionUtil.IsGameChannelSteam() then
    Module.Social.Field:SetBeginGameTime(os.time())
    local timerHandler = Timer:NewIns(20, 0)
    if timerHandler then
      Module.Social.Field:SetBeginGameTimerHandle(timerHandler)
      timerHandler:AddListener(SocialLogic.CheckGameTime, nil)
      timerHandler:Start()
      loginfo("SocialLogic.SetSteamDisplayEnterGame Timer Started")
    end
    local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
    SocialLogic.SetSteamDisplayInGameMap(matchModeInfo.match_mode_id)
    loginfo("SocialLogic.SetSteamDisplayEnterGame MatchModeId: ", matchModeInfo.match_mode_id)
    USteamService:SetRichPresence("InGameTime", 0)
    SocialLogic.SetSteamDisplayRichPresence()
  end
end

-- Original source @SocialLogic.lua, lines 765-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:SetSteamDisplayQuitGame]
SocialLogic.SetSteamDisplayQuitGame = function()
  if USteamService and VersionUtil.IsGameChannelSteam() then
    local timerHandler = Module.Social.Field:GetBeginGameTimerHandle()
    if timerHandler then
      timerHandler:Release()
      loginfo("SocialLogic.SetSteamDisplayQuitGame Timer Released")
    end
    SocialLogic.SetSteamDisplayRichPresence()
  end
end

-- Original source @SocialLogic.lua, lines 779-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:SetSteamDisplayInGameMap]
SocialLogic.SetSteamDisplayInGameMap = function(MatchModeId)
  if USteamService and VersionUtil.IsGameChannelSteam() then
    local MatchModeConfig = Facade.TableManager:GetTable("MatchModeDataConfig")
    local Mode
    if MatchModeConfig then
      for k, v in pairs(MatchModeConfig) do
        if tonumber(v.MatchModeID) == MatchModeId then
          Mode = v
        end
      end
    end
    local DisplayType = ""
    if Mode.GameMode == 1 then
      if Mode.GameRule == 4 or Mode.GameRule == 5 then
        DisplayType = "Sub"
      else
        DisplayType = "Rule"
      end
    elseif Mode.GameMode == 2 then
      if Mode.GameRule == 10 then
        DisplayType = "Sub"
      else
        DisplayType = "Rule"
      end
    else
      DisplayType = "Rule"
    end
    USteamService:SetRichPresence("DisplayType", tostring(DisplayType))
    USteamService:SetRichPresence("MapId", tostring(Mode.MapID))
    USteamService:SetRichPresence("GameRuleId", tostring(Mode.GameRule))
    USteamService:SetRichPresence("SubModeId", tostring(Mode.MatchSubMode))
    loginfo("SocialLogic.SetSteamDisplayInGameMap: ", "DisplayType: ", DisplayType, ", MapId: ", Mode.MapID, ", GameRuleId: ", Mode.GameRule, ", SubModeId: ", Mode.MatchSubMode)
  end
end

-- Original source @SocialLogic.lua, lines 828-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:CanEnterTargetGameMode]
SocialLogic.CanEnterTargetGameMode = function(targetGameMode, fConfirmDownloadCallback, fOnCreateDownloadPop)
  local SOLModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  local MPModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  local targetModuleName
  if targetGameMode == MatchGameMode.WorldGameMode then
    targetModuleName = SOLModuleName
  elseif targetGameMode == MatchGameMode.TDMGameMode then
    targetModuleName = MPModuleName
  end
  loginfo("[v_dzhanshen] SocialLogic.CanEnterTargetGameMode targetGameMode=", tostring(targetGameMode))
  loginfo("[v_dzhanshen] SocialLogic.CanEnterTargetGameMode targetModuleName=", tostring(targetModuleName))
  if not IsHD() and targetGameMode and targetModuleName and not LiteDownloadManager:IsDownloadedByModuleName(targetModuleName) then
    local bDownloadViewVisible = Module.Social.Field:GetModeDownloadPopViewVisible()
    if LiteDownloadManager:IsDownloadingByModuleName(targetModuleName) then
      Module.CommonTips:ShowSimpleTip(SocialConfig.Loc.ResourceDownloadingTips)
    elseif not bDownloadViewVisible then
      local function fCloseCallback()
        Module.Social.Field:SetModeDownloadPopViewVisible(false)
        
        if fConfirmDownloadCallback then
          fConfirmDownloadCallback()
        end
      end
      
      local function fConfirm()
        Module.Social.Field:SetModeDownloadPopViewVisible(false)
        LiteDownloadManager:DownloadByModuleName(targetModuleName)
        if fConfirmDownloadCallback then
          fConfirmDownloadCallback()
        end
      end
      
      local downloadProgressTxt = StringUtil.Key2StrFormat(SocialConfig.Loc.SOLNotInstalledDownloadTips, {
        ResourceSize = string.format("%.1fMB", LiteDownloadManager:GetRemainderSizeByModuleName(targetModuleName) / 1024 / 1024)
      })
      popHandle = Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, fOnCreateDownloadPop, nil, targetGameMode == MatchGameMode.WorldGameMode and SocialConfig.Loc.SOLNotInstalledTips or SocialConfig.Loc.MPNotInstalledTips, downloadProgressTxt, false, fConfirm, nil, fCloseCallback)
      Module.Social.Field:SetModeDownloadPopViewVisible(true)
      loginfo("SocialLogic.CanEnterTargetGameMode, false ,create download pop")
    end
    return false
  end
  loginfo("SocialLogic.CanEnterTargetGameMode true", targetModuleName, LiteDownloadManager:IsDownloadedByModuleName(targetModuleName))
  return true
end

-- Original source @SocialLogic.lua, lines 872-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:AsyncGetPS5OnlineIdByUID]
SocialLogic.AsyncGetPS5OnlineIdByUID = function(uid, fCallback, caller)
  if IsPS5Family() then
    if uid == nil or fCallback == nil or caller == nil then
      logerror("SocialLogic.AsyncGetPS5OnlineIdByUID, uid and fCallback and caller should not be nil! uid:", uid, ",fCallback: ", fCallback, ",caller:", caller)
      return
    end
    if DFMOnlineIdentityManager then
      local PS5OnlineId = DFMOnlineIdentityManager:GetPlayerPlatformIdByOpenId(uid)
      if not string.isempty(PS5OnlineId) then
        fCallback(PS5OnlineId)
      else
        DFMOnlineIdentityManager:AddPendingUpdateOpenId(uid)
        DFMOnlineIdentityManager:BeginUpdatePendingOpenId()
        SocialField._asyncGetPS5OpenIdData = SocialField._asyncGetPS5OpenIdData or {}
        if SocialField._asyncGetPS5OpenIdData[uid] ~= nil then
          local recordCaller = getfromweak(SocialField._asyncGetPS5OpenIdData[uid].callerWeak)
          if type(recordCaller) ~= "table" or recordCaller._meta_ == nil or hasdestroy(recordCaller) then
            SocialField._asyncGetPS5OpenIdData[uid].callerWeak = makeweak(caller)
            SocialField._asyncGetPS5OpenIdData[uid].callBackFunction = fCallback
          end
        else
          SocialField._asyncGetPS5OpenIdData[uid] = {
            callerWeak = makeweak(caller),
            callBackFunction = fCallback
          }
        end
      end
    end
  end
end

-- Original source @SocialLogic.lua, lines 906-912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:GetPS5OnlineIdByUID]
SocialLogic.GetPS5OnlineIdByUID = function(uid)
  local onlineID = ""
  if IsPS5Family() and DFMOnlineIdentityManager then
    onlineID = DFMOnlineIdentityManager:GetPlayerPlatformIdByOpenId(uid)
  end
  return onlineID
end

-- Original source @SocialLogic.lua, lines 914-938.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:HandleOnlineIdCacheUpdate]
SocialLogic.HandleOnlineIdCacheUpdate = function(uid, onlineid)
  if SocialField._asyncGetPS5OpenIdData and SocialField._asyncGetPS5OpenIdData[uid] ~= nil then
    local asyncData = SocialField._asyncGetPS5OpenIdData[uid]
    local recordCaller = getfromweak(asyncData.callerWeak)
    if type(recordCaller) == "table" and recordCaller._meta_ ~= nil and isvalid(recordCaller) then
      if not string.isempty(onlineid) then
        local cb = asyncData.callBackFunction
        if type(cb) == "function" then
          trycall(function()
            cb(onlineid)
          end)
        else
          logerror("SocialLogic.HandleOnlineIdCacheUpdate, callBackFunction is not function, uid:", uid, ", cb:", cb)
        end
        SocialField._asyncGetPS5OpenIdData[uid] = nil
      end
    else
      SocialField._asyncGetPS5OpenIdData[uid] = nil
    end
  end
end

-- Original source @SocialLogic.lua, lines 942-1001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:SortPlayerList]
SocialLogic.SortPlayerList = function(playerA, playerB)
  local playerASimpleState = SocialLogic.GetPlayerSimpleState(playerA.state, playerA.friend_invisible_login_switch)
  local playerBSimpleState = SocialLogic.GetPlayerSimpleState(playerB.state, playerB.friend_invisible_login_switch)
  if playerASimpleState ~= playerBSimpleState then
    if playerASimpleState == 0 then
      return false
    end
    if playerBSimpleState == 0 then
      return true
    end
  end
  if playerA.is_top ~= nil and playerB.is_top ~= nil and playerA.is_top ~= playerB.is_top then
    return playerA.is_top
  end
  local playerAPlatInfo = SocialLogic.GetPlatInfo(playerA.plat, playerA.state, playerA.friend_invisible_login_switch)
  local playerBPlatInfo = SocialLogic.GetPlatInfo(playerB.plat, playerB.state, playerB.friend_invisible_login_switch)
  if playerAPlatInfo ~= playerBPlatInfo then
    return playerAPlatInfo > playerBPlatInfo
  end
  if playerASimpleState ~= playerBSimpleState then
    return playerASimpleState > playerBSimpleState
  end
  if playerA.source ~= playerB.source then
    return playerA.source < playerB.source
  end
  if playerA.source == TeamInviteSource.FromFriend then
    if playerA.favorability ~= playerB.favorability then
      return playerA.favorability > playerB.favorability
    end
    if playerA.last_logout_time ~= playerB.last_logout_time then
      return playerA.last_logout_time > playerB.last_logout_time
    end
  elseif playerA.source == TeamInviteSource.FromRecent and playerA.finish_time ~= playerB.finish_time then
    return playerA.finish_time > playerB.finish_time
  end
  return playerA.player_id < playerB.player_id
end

-- Original source @SocialLogic.lua, lines 1004-1015.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:GetPlatInfo]
SocialLogic.GetPlatInfo = function(platID, stateID, friendInvisibleLoginSwitch)
  if SocialLogic.GetPlayerSimpleState(stateID, friendInvisibleLoginSwitch) == 1 then
    return 0
  end
  if platID == PlatIDType.Plat_IOS or platID == PlatIDType.Plat_Android or platID == PlatIDType.Plat_Harmony then
    return 1
  end
  return 0
end

-- Original source @SocialLogic.lua, lines 1018-1032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.Logic.SocialLogic][string:GetPlayerSimpleState]
SocialLogic.GetPlayerSimpleState = function(stateID, friendInvisibleLoginSwitch)
  if friendInvisibleLoginSwitch or stateID & GlobalPlayerStateEnums.EPlayerState_Online == 0 then
    return 1
  end
  if stateID & GlobalPlayerStateEnums.EPlayerState_InMatch ~= 0 or stateID & GlobalPlayerStateEnums.EPlayerState_Matching ~= 0 or stateID & GlobalPlayerStateEnums.EPlayerState_Face2FaceTeamRoom ~= 0 or stateID & GlobalPlayerStateEnums.EPlayerState_WaitDS ~= 0 or stateID & GlobalPlayerStateEnums.EPlayerState_PickHeroStage ~= 0 or stateID & GlobalPlayerStateEnums.EPlayerState_InRoom ~= 0 then
    return 2
  end
  return 3
end

return SocialLogic
