-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FriendModule.Logic.FriendLogic
-- Debug sources: @FriendLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FriendLogic = {}

-- Original source @FriendLogic.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:AddFriend]
FriendLogic.AddFriend = function(playerID)
  Server.FriendServer:AddFriend(playerID)
end

-- Original source @FriendLogic.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:DeleteFriend]
FriendLogic.DeleteFriend = function(playerID)
  Server.FriendServer:DeleteFriend(playerID)
end

-- Original source @FriendLogic.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:ProcessNewFriendReq]
FriendLogic.ProcessNewFriendReq = function(playerID, bAccept)
  Server.FriendServer:ProcessNewFriendReq(playerID, bAccept)
end

-- Original source @FriendLogic.lua, lines 21-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:IsPlayerInMatch]
FriendLogic.IsPlayerInMatch = function(info)
  local playerState = Module.Social:GetOnlinePlayerStateFromStateCode(info.state)
  if playerState == GlobalPlayerStateEnums.EPlayerState_InMatch then
    return true
  end
  return false
end

-- Original source @FriendLogic.lua, lines 31-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:IsFriendOffLineOrInvisible]
FriendLogic.IsFriendOffLineOrInvisible = function(state, playerId)
  if state == GlobalPlayerStateEnums.EPlayerState_Offline then
    return true
  elseif playerId and Server.FriendServer:GetFriendLoginInvisible(playerId) then
    return true
  end
  return false
end

-- Original source @FriendLogic.lua, lines 41-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:SetPlayerStateCode]
FriendLogic.SetPlayerStateCode = function(widget, info, platWidget)
  if info.state == nil then
    return
  end
  local playerState = Module.Social:GetOnlinePlayerStateFromStateCode(info.state)
  if Server.FriendServer:GetFriendLoginInvisible(info.player_id) then
    playerState = GlobalPlayerStateEnums.EPlayerState_Offline
  end
  loginfo("FriendBox:SetPlayerStateCode" .. info.state)
  if playerState == GlobalPlayerStateEnums.EPlayerState_InTeam and info.member_num < 2 then
    playerState = GlobalPlayerStateEnums.EPlayerState_Online
  end
  if playerState == GlobalPlayerStateEnums.EPlayerState_InMatch then
    local rollInfo = Server.FriendServer.friendRollRegisterInfos[info.player_id]
    local settleSequenceId
    if rollInfo then
      settleSequenceId = rollInfo.settle_sequenceid + 1
    end
    local mapName = Module.GameMode:GetStandardMapNameByMatchModeId(info.mode_info.match_mode_id, false, settleSequenceId)
    local playTime = math.ceil((Facade.ClockManager:GetServerTimestamp() - info.fighting_time) / 60.0)
    if not info.member_num then
      logerror("azhengzheng:not info member num")
      info.member_num = 1
    end
    if info.member_num == 0 then
      logerror("azhengzheng:info member num 0")
      info.member_num = 1
    end
    if info.member_num == 1 then
      widget:SetText(StringUtil.Key2StrFormat(Module.Friend.Config.FriendMatchInfo, {mapName = mapName, playTime = playTime}))
    else
      local maxMember = info.mode_info.team_mode
      if info.mode_info_array then
        for _, mode in pairs(info.mode_info_array) do
          maxMember = math.max(maxMember, mode.team_mode)
        end
      end
      widget:SetText(StringUtil.Key2StrFormat(Module.Friend.Config.FriendMatchInfoWithTeamMember, {
        mapName = mapName,
        playTime = playTime,
        curMember = info.member_num,
        maxMember = maxMember
      }))
    end
  elseif playerState == GlobalPlayerStateEnums.EPlayerState_InTeam then
    local teamMax = info.mode_info.team_mode
    if info.mode_info_array then
      for _, mode in pairs(info.mode_info_array) do
        teamMax = math.max(teamMax, mode.team_mode)
      end
    end
    local teamNum = string.format("(%d/%d)", info.member_num, teamMax)
    widget:SetText(Module.Social:GetPlayerStateTxt(playerState) .. teamNum)
  elseif playerState == GlobalPlayerStateEnums.EPlayerState_Offline then
    widget:SetText(Module.Social:GetPlayerStateTxt(playerState))
    platWidget:Collapsed()
  elseif info.in_settlement and playerState == GlobalPlayerStateEnums.EPlayerState_Online then
    widget:SetText(Module.Social.Config.Loc.SettlementProgress)
    playerState = GlobalPlayerStateEnums.EPlayerState_InMatch
  else
    widget:SetText(Module.Social:GetPlayerStateTxt(playerState))
  end
  widget:SetColorAndOpacity(Module.Social:GetPlayerStateColor(playerState))
  platWidget:SetColorAndOpacity(Module.Social:GetPlayerStateIconColor(playerState))
  if IsPS5Family() and info.plat == PlatIDType.Plat_Playstation then
    platWidget:SetColorAndOpacity(FLinearColor(1, 1, 1, 1))
  end
end

-- Original source @FriendLogic.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:IsConsolePlayer]
FriendLogic.IsConsolePlayer = function(platID)
  return platID == PlatIDType.Plat_Playstation or platID == PlatIDType.Plat_XBox
end

-- Original source @FriendLogic.lua, lines 132-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:GetPlatformIconPath]
FriendLogic.GetPlatformIconPath = function(platID, isBlackVersion, skipFakeLogic)
  if not platID or platID <= 0 then
    logwarning("FriendLogic.GetPlatformIconPath platID error", platID, isBlackVersion, skipFakeLogic)
    return nil
  end
  local collection = {}
  if isBlackVersion then
    collection.platIcon = Module.Friend.Config.PlatIconBlack
    collection.gamepadIcon = Module.Friend.Config.PlatCommonImage.GamepadIconBlack
  else
    collection.platIcon = Module.Friend.Config.PlatIcon
    collection.gamepadIcon = Module.Friend.Config.PlatCommonImage.GamepadIcon
  end
  local isConsolePlayer = FriendLogic.IsConsolePlayer(platID)
  local localPlayerPlatID = Server.AccountServer:GetPlatIdType()
  local isPlayerFromDifferentPlatform = localPlayerPlatID ~= platID
  if not skipFakeLogic and isPlayerFromDifferentPlatform and Server.AccountServer:IsOpenFakePlat() then
    return Module.Friend.Config.PlatIcon[localPlayerPlatID]
  end
  if isConsolePlayer and isPlayerFromDifferentPlatform then
    return collection.gamepadIcon
  else
    return collection.platIcon[platID]
  end
end

-- Original source @FriendLogic.lua, lines 163-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:GetGamepadIconPath]
FriendLogic.GetGamepadIconPath = function(isBlackVersion)
  if isBlackVersion then
    return Module.Friend.Config.PlatCommonImage.GamepadIconBlack
  end
  return Module.Friend.Config.PlatCommonImage.GamepadIcon
end

-- Original source @FriendLogic.lua, lines 172-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:IsTheSamePlatformWithMe]
FriendLogic.IsTheSamePlatformWithMe = function(playerInfo)
  if playerInfo and playerInfo.plat then
    local myPlatformType = Server.AccountServer:GetPlatIdType()
    if myPlatformType == PlatIDType.Plat_Android or myPlatformType == PlatIDType.Plat_IOS or myPlatformType == PlatIDType.Plat_Harmony then
      return playerInfo.plat == PlatIDType.Plat_Android or playerInfo.plat == PlatIDType.Plat_IOS or playerInfo.plat == PlatIDType.Plat_Harmony
    end
    if playerInfo.plat == PlatIDType.Plat_Android or playerInfo.plat == PlatIDType.Plat_IOS or playerInfo.plat == PlatIDType.Plat_Harmony then
      return myPlatformType == PlatIDType.Plat_Android or myPlatformType == PlatIDType.Plat_IOS or myPlatformType == PlatIDType.Plat_Harmony
    end
  end
  return true
end

-- Original source @FriendLogic.lua, lines 191-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:GetOffLineTime]
FriendLogic.GetOffLineTime = function(offLineTime)
  local nowTime = TimeUtil.GetCurrentTime()
  local timeNum = nowTime - offLineTime
  local MinuteNum = math.ceil(timeNum / 60.0)
  local HourNum = math.ceil(timeNum / 3600.0)
  local DayNum = math.ceil(timeNum / 86400.0)
  if MinuteNum < 60 then
    return string.format(Module.Friend.Config.OfflineTime, string.format(Module.Friend.Config.minuteTime, MinuteNum))
  elseif HourNum < 24 then
    return string.format(Module.Friend.Config.OfflineTime, string.format(Module.Friend.Config.hourTime, HourNum))
  end
  DayNum = MathUtil.Clamp(DayNum, 1, 7)
  return string.format(Module.Friend.Config.OfflineTime, string.format(Module.Friend.Config.dayTime, DayNum))
end

-- Original source @FriendLogic.lua, lines 208-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:GetFriendRecentTime]
FriendLogic.GetFriendRecentTime = function(game_time)
  local nowTime = TimeUtil.GetCurrentTime()
  nowDay = math.floor(nowTime / 86400.0)
  gameDay = math.floor(game_time / 86400.0)
  local diffDay = nowDay - gameDay
  if diffDay == 0 then
    return Module.Friend.Config.Today
  elseif diffDay == 1 then
    return Module.Friend.Config.Yesterday
  else
    diffDay = MathUtil.Clamp(diffDay, 2, 7)
    return string.format(Module.Friend.Config.ManyDaysAgo, math.ceil(diffDay))
  end
end

-- Original source @FriendLogic.lua, lines 224-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:SortFriendList]
FriendLogic.SortFriendList = function(friendList)
  local localPlatId = Server.AccountServer:GetPlatIdType()

  local function SortList(friendInfo1, friendInfo2)
    local state1 = Module.Social:GetOnlinePlayerStateFromStateCode(friendInfo1.state) > 0 and 1 or 0
    local state2 = Module.Social:GetOnlinePlayerStateFromStateCode(friendInfo2.state) > 0 and 1 or 0
    if Server.FriendServer:GetFriendLoginInvisible(friendInfo1.player_id) then
      state1 = 0
    end
    if Server.FriendServer:GetFriendLoginInvisible(friendInfo2.player_id) then
      state2 = 0
    end
    if state1 ~= state2 then
      return state1 > state2
    end
    local isTop1 = Server.FriendServer:GetIsTop(friendInfo1.player_id) and 1 or 0
    local isTop2 = Server.FriendServer:GetIsTop(friendInfo2.player_id) and 1 or 0
    if state1 == 1 then
      if isTop1 ~= isTop2 then
        return isTop1 > isTop2
      end
      if friendInfo1.plat ~= nil and friendInfo2.plat ~= nil and friendInfo1.plat ~= friendInfo2.plat then
        local plat1 = localPlatId == friendInfo1.plat and 1 or 0
        local plat2 = localPlatId == friendInfo2.plat and 1 or 0
        if plat1 ~= plat2 then
          return plat1 > plat2
        end
      end
      local simpleState1 = Module.Social:GetPlayerSimpleState(friendInfo1.state, friendInfo1.friend_invisible_login_switch)
      local simpleState2 = Module.Social:GetPlayerSimpleState(friendInfo2.state, friendInfo2.friend_invisible_login_switch)
      if simpleState1 ~= simpleState2 then
        return simpleState1 > simpleState2
      end
      if friendInfo1.favorability ~= friendInfo2.favorability then
        return friendInfo1.favorability > friendInfo2.favorability
      end
      if friendInfo1.player_id and friendInfo2.player_id then
        return friendInfo1.player_id < friendInfo2.player_id
      end
      return false
    else
      if isTop1 ~= isTop2 then
        return isTop1 > isTop2
      end
      if friendInfo1.favorability ~= friendInfo2.favorability then
        return friendInfo1.favorability > friendInfo2.favorability
      end
      if friendInfo1.last_logout_time ~= friendInfo2.last_logout_time then
        return friendInfo1.last_logout_time > friendInfo2.last_logout_time
      end
      if friendInfo1.player_id and friendInfo2.player_id then
        return friendInfo1.player_id < friendInfo2.player_id
      end
      return false
    end
  end

  table.sort(friendList, SortList)
end

-- Original source @FriendLogic.lua, lines 326-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:InitFriendRank].<upvalue:ApplyNoRankDisplay>
FriendLogic.InitFriendRank = function(rankIconWidget, rankNameWidget)
  rankIconWidget:SetRankIconNone()
  rankNameWidget:SetText(Module.RoleInfo.Config.Loc.NoRankDataTxt)
end

-- Original source @FriendLogic.lua, lines 332-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:InitFriendRank]
FriendLogic.InitFriendRank__L332_367 = function(rankIconWidget, rankNameWidget, friendInfo)
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    if friendInfo.peak_rank_attended then
      local minorData = Module.Ranking:GetPeakMinorDataByScore(friendInfo.peak_rank_score or 0)
      rankIconWidget:SetPeakIconByScore(friendInfo.peak_rank_score or 0)
      rankNameWidget:SetText(minorData and minorData.MinorRankName or "--")
    else
      ApplyNoRankDisplay(rankIconWidget, rankNameWidget)
    end
  elseif Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    if friendInfo.sol_attended then
      local minorData = Module.Ranking:GetMinorDataByScore(friendInfo.sol_rank_score)
      rankIconWidget:SetRankingIconByScore(friendInfo.sol_rank_score)
      rankNameWidget:SetText(minorData and minorData.RankName or "--")
    else
      ApplyNoRankDisplay(rankIconWidget, rankNameWidget)
    end
  elseif friendInfo.show_commander_rank_points == 0 then
    if friendInfo.mp_attended then
      local rankData = Module.Tournament:GetRankDataByScore(friendInfo.mp_rank_score)
      rankIconWidget:SetTournamentIconByScore(friendInfo.mp_rank_score)
      rankNameWidget:SetText(rankData and rankData.Name or "--")
    else
      ApplyNoRankDisplay(rankIconWidget, rankNameWidget)
    end
  else
    local commanderRankData = Module.Tournament:GetCommanderRankDataByScore(friendInfo.mp_commander_score)
    rankIconWidget:SetCommanderIconByScore(friendInfo.mp_commander_score)
    rankNameWidget:SetText(commanderRankData and commanderRankData.Name or "--")
  end
end

-- Original source @FriendLogic.lua, lines 370-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:InitRankByIconInfo]
FriendLogic.InitRankByIconInfo = function(rankIconWidget, rankNameWidget, rankInfo)
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    if rankInfo.peak_rank_attended then
      local minorData = Module.Ranking:GetPeakMinorDataByScore(rankInfo.peak_rank_score or 0)
      rankIconWidget:SetPeakIconByScore(rankInfo.peak_rank_score or 0)
      rankNameWidget:SetText(minorData and minorData.MinorRankName or "--")
    else
      ApplyNoRankDisplay(rankIconWidget, rankNameWidget)
    end
  elseif Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    if rankInfo.rank_attended then
      local minorData = Module.Ranking:GetMinorDataByScore(rankInfo.rank_score)
      rankIconWidget:SetRankingIconByScore(rankInfo.rank_score)
      rankNameWidget:SetText(minorData and minorData.RankName or "--")
    else
      ApplyNoRankDisplay(rankIconWidget, rankNameWidget)
    end
  elseif rankInfo.show_commander_rank_points and rankInfo.show_commander_rank_points == 1 then
    local commanderRankData = Module.Tournament:GetCommanderRankDataByScore(rankInfo.mp_commander_score or 0)
    rankIconWidget:SetCommanderIconByScore(rankInfo.mp_commander_score or 0)
    rankNameWidget:SetText(commanderRankData and commanderRankData.Name or "--")
  elseif rankInfo.rank_attended then
    local rankData = Module.Tournament:GetRankDataByScore(rankInfo.rank_score)
    rankIconWidget:SetTournamentIconByScore(rankInfo.rank_score)
    rankNameWidget:SetText(rankData and rankData.Name or "--")
  else
    ApplyNoRankDisplay(rankIconWidget, rankNameWidget)
  end
end

-- Original source @FriendLogic.lua, lines 407-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:CheckCanReservation]
FriendLogic.CheckCanReservation = function(friendInfo)
end

-- Original source @FriendLogic.lua, lines 412-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.FriendLogic][string:LatelyButtonClickReport]
FriendLogic.LatelyButtonClickReport = function(sceneEnumValue)
  local ButtonIdConfig = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig")
  local ButtonIdEnum = ButtonIdConfig.Enum
  if sceneEnumValue == Module.Friend.Config.ButtonClickReportEnum.TeamInvite then
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLSocialLatelyTeamInvite)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPSocalLatelyTeamInvite)
    end
  elseif sceneEnumValue == Module.Friend.Config.ButtonClickReportEnum.FriendAdd then
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLSocialLatelyAddFriend)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPSocalLatelyAddFriend)
    end
  end
end

return FriendLogic
