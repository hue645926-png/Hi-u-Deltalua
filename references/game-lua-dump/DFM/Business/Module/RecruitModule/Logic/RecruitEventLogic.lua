-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic
-- Debug sources: @RecruitEventLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RecruitEventLogic = {}

-- Original source @RecruitEventLogic.lua, lines 14-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:AddLobbyListeners]
RecruitEventLogic.AddLobbyListeners = function(...)
  Server.RecruitServer.Events.evtOnLoadRecommendRecruitmentList:AddListener(RecruitEventLogic.OnLoadRecommendRecruitmentList)
  Server.RecruitServer.Events.evtOnLoadMiniChatRecruitmentList:AddListener(RecruitEventLogic.OnLoadMiniChatRecruitmentList)
  Server.RecruitServer.Events.evtOnUpdateRecommendRecruitmentList:AddListener(RecruitEventLogic.OnUpdateRecommendRecruitmentList)
  Server.RecruitServer.Events.evtOnRecruitmentPublished:AddListener(RecruitEventLogic.OnRecruitmentPublished)
  Server.RecruitServer.Events.evtOnRecruitmentEnded:AddListener(RecruitEventLogic.OnRecruitmentEnded)
  Server.RecruitServer.Events.evtOnRecruitmentStateChanged:AddListener(RecruitEventLogic.OnRecruitmentStateChanged)
  Server.TeamServer.Events.evtOnTeamRecruitmentStateChanged:AddListener(RecruitEventLogic.OnTeamRecruitmentStateChanged)
  Server.TeamServer.Events.evtJoinTeam:AddListener(RecruitEventLogic.OnJoinedTeam)
  Server.TeamServer.Events.evtYouLeaveTeam:AddListener(RecruitEventLogic.OnLeaveTeam)
  Server.TeamServer.Events.evtTeamInfosUpdated:AddListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.TeamServer.Events.evtTeammateJoined:AddListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.TeamServer.Events.evtTeammateLeft:AddListener(RecruitEventLogic.OnTeammateLeft)
  Server.TeamServer.Events.evtYouAreKicked:AddListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.TeamServer.Events.evtCaptialChanged:AddListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.RoleInfoServer.Events.evtAccountLevelUpdate:AddListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.HeroServer.Events.evtSOLUsedHeroIdChanged:AddListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.TeamServer.Events.evtTeammateEquipChange:AddListener(RecruitEventLogic.OnTeamMemberInfoChanged)
end

-- Original source @RecruitEventLogic.lua, lines 36-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:RemoveLobbyListeners]
RecruitEventLogic.RemoveLobbyListeners = function(...)
  Server.RecruitServer.Events.evtOnLoadRecommendRecruitmentList:RemoveListener(RecruitEventLogic.OnLoadRecommendRecruitmentList)
  Server.RecruitServer.Events.evtOnLoadMiniChatRecruitmentList:RemoveListener(RecruitEventLogic.OnLoadMiniChatRecruitmentList)
  Server.RecruitServer.Events.evtOnUpdateRecommendRecruitmentList:RemoveListener(RecruitEventLogic.OnUpdateRecommendRecruitmentList)
  Server.RecruitServer.Events.evtOnRecruitmentPublished:RemoveListener(RecruitEventLogic.OnRecruitmentPublished)
  Server.RecruitServer.Events.evtOnRecruitmentEnded:RemoveListener(RecruitEventLogic.OnRecruitmentEnded)
  Server.RecruitServer.Events.evtOnRecruitmentStateChanged:RemoveListener(RecruitEventLogic.OnRecruitmentStateChanged)
  Server.TeamServer.Events.evtOnTeamRecruitmentStateChanged:RemoveListener(RecruitEventLogic.OnTeamRecruitmentStateChanged)
  Server.TeamServer.Events.evtJoinTeam:RemoveListener(RecruitEventLogic.OnJoinedTeam)
  Server.TeamServer.Events.evtYouLeaveTeam:RemoveListener(RecruitEventLogic.OnLeaveTeam)
  Server.TeamServer.Events.evtTeamInfosUpdated:RemoveListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.TeamServer.Events.evtTeammateJoined:RemoveListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.TeamServer.Events.evtTeammateLeft:RemoveListener(RecruitEventLogic.OnTeammateLeft)
  Server.TeamServer.Events.evtYouAreKicked:RemoveListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.TeamServer.Events.evtCaptialChanged:RemoveListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.RoleInfoServer.Events.evtAccountLevelUpdate:RemoveListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.HeroServer.Events.evtSOLUsedHeroIdChanged:RemoveListener(RecruitEventLogic.OnTeamMemberInfoChanged)
  Server.TeamServer.Events.evtTeammateEquipChange:RemoveListener(RecruitEventLogic.OnTeamMemberInfoChanged)
end

-- Original source @RecruitEventLogic.lua, lines 58-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnLoadRecommendRecruitmentList]
RecruitEventLogic.OnLoadRecommendRecruitmentList = function(infoList)
  local listInfo = {}
  local recruitments = {}
  local recruitmentData
  for index, recruitmentInfo in ipairs(infoList) do
    if recruitmentInfo.filter then
      table.insert(listInfo, {
        team_id = recruitmentInfo.team_id,
        worldchat_room_id = recruitmentInfo.worldchat_room_id
      })
      recruitmentData = {}
      recruitmentData.teamId = recruitmentInfo.team_id
      recruitmentData.filter = RecruitLogic.serverDataToLocalData(recruitmentInfo.filter)
      recruitmentData.playerInfoList = recruitmentInfo.player_info_list
      recruitmentData.captainId = recruitmentInfo.leader_player_id
      table.insert(recruitments, recruitmentData)
    end
  end
  RecruitLogic.SetLastRecommendListInfo(listInfo)
  RecruitLogic.SetRecruitmentList(recruitments)
  RecruitLogic.SetHasFilteredRecruitment(true)
  Module.Recruit.Config.Events.evtOnLoadRecruitments:Invoke()
end

-- Original source @RecruitEventLogic.lua, lines 80-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnUpdateRecommendRecruitmentList]
RecruitEventLogic.OnUpdateRecommendRecruitmentList = function(infoList)
  local listInfo = {}
  local recruitments = {}
  local recruitmentData
  for index, recruitmentInfo in ipairs(infoList) do
    if recruitmentInfo.filter then
      table.insert(listInfo, {
        team_id = recruitmentInfo.team_id,
        worldchat_room_id = recruitmentInfo.worldchat_room_id
      })
      recruitmentData = {}
      recruitmentData.teamId = recruitmentInfo.team_id
      recruitmentData.chatRoomId = recruitmentInfo.worldchat_room_id
      recruitmentData.filter = RecruitLogic.serverDataToLocalData(recruitmentInfo.filter)
      recruitmentData.playerInfoList = recruitmentInfo.player_info_list
      recruitmentData.captainId = recruitmentInfo.leader_player_id
      table.insert(recruitments, recruitmentData)
    end
  end
  RecruitLogic.SetLastRecommendListInfo(listInfo)
  RecruitLogic.SetRecruitmentList(recruitments)
  Module.Recruit.Config.Events.evtOnUpdateRecruitments:Invoke()
end

-- Original source @RecruitEventLogic.lua, lines 101-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnLoadMiniChatRecruitmentList]
RecruitEventLogic.OnLoadMiniChatRecruitmentList = function(infoList, lastIndex)
  if 0 < #infoList then
    local function Co_CheckRecruitmentPermissions()
      loginfo("RecruitEventLogic.OnLoadMiniChatRecruitmentList Co_CheckRecruitmentPermissions")
      
      if IsConsole() and Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
        loginfo("RecruitEventLogic.OnLoadMiniChatRecruitmentList Co_CheckRecruitmentPermissions hasCommunicationPrivilege is false")
        return
      end
      local recruitments = {}
      local recruitmentData
      for index, recruitmentInfo in ipairs(infoList) do
        recruitmentData = {}
        recruitmentData.teamId = recruitmentInfo.team_id
        recruitmentData.filter = RecruitLogic.serverDataToLocalData(recruitmentInfo.filter)
        recruitmentData.playerInfoList = recruitmentInfo.player_info_list
        recruitmentData.captainId = recruitmentInfo.leader_player_id
        if IsConsole() then
          local isAllowed = co_yield(CoAsynCallback(Server.PlatformPrivilegeServer.CheckUserCommunicationPermissions, Server.PlatformPrivilegeServer, EPlatformUserPermissionType.CommunicateUsingText, false, recruitmentData.captainId))
          if isAllowed then
            table.insert(recruitments, recruitmentData)
          else
            logerror("RecruitEventLogic.OnLoadMiniChatRecruitmentList Co_CheckRecruitmentPermissions recruitmentData not allowed", recruitmentData.captainId)
          end
        else
          table.insert(recruitments, recruitmentData)
        end
      end
      RecruitLogic.SetLastMiniChatIndex(lastIndex)
      RecruitLogic.SetAppendedMiniChatRecruitmentList(recruitments)
      Module.Recruit.Config.Events.evtOnLoadMiniChatRecruitments:Invoke(recruitments)
    end
    
    Module.Recruit._CoTaskManager:StartCoroutine(Co_CheckRecruitmentPermissions)
  end
end

-- Original source @RecruitEventLogic.lua, lines 140-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnJoinedTeam]
RecruitEventLogic.OnJoinedTeam = function(teamId)
  if DFHD_LUA ~= 1 and RecruitLogic.CheckTeamIdRequireMic(teamId) == true and (Module.GVoice:IsMicrophoneAvailable() == false or Module.GVoice:IsMicrophoneOpen() == false) then
    Module.CommonTips:ShowConfirmWindow(Module.Recruit.Config.Loc.JoinTeamMicTip, function()
      Module.GVoice:SetMicrophoneButtonType(EGVoiceButtonType.All)
    end, nil, Module.Recruit.Config.Loc.Cancel, Module.Recruit.Config.Loc.ConfirmEnable)
  end
  RecruitLogic.ClearTeamIdRequireMic()
  RecruitEventLogic.OnTeamMemberInfoChanged()
end

-- Original source @RecruitEventLogic.lua, lines 158-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnLeaveTeam]
RecruitEventLogic.OnLeaveTeam = function(teamId)
  RecruitLogic.SetIsRecruiting(false)
  RecruitEventLogic.OnTeamMemberInfoChanged()
end

-- Original source @RecruitEventLogic.lua, lines 163-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnTeammateLeft]
RecruitEventLogic.OnTeammateLeft = function(memberId, memberNickname)
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  if gameflow and gameflow == EGameFlowStageType.LobbyBHD or Server.TeamServer:GetTeamMatchMode() and Server.TeamServer:GetTeamMatchMode().game_mode and Server.TeamServer:GetTeamMatchMode().game_mode == MatchGameMode.BlackHawkDown then
    logerror("RecruitEventLogic.OnTeammateLeft BHD donot support")
    return
  end
  if Server.TeamServer:IsInTeam() == true and not Module.Recruit:IsRecruiting() and memberId ~= Server.AccountServer:GetPlayerId() and Server.TeamServer:GetTeamMatesNum() == 1 then
    Server.TeamServer:ExitTeam()
  end
  RecruitEventLogic.OnTeamMemberInfoChanged()
end

-- Original source @RecruitEventLogic.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnTeamMemberInfoChanged]
RecruitEventLogic.OnTeamMemberInfoChanged = function()
  Module.Recruit.Config.Events.evtOnTeamMemberInfoChanged:Invoke()
end

-- Original source @RecruitEventLogic.lua, lines 180-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnRecruitmentPublished]
RecruitEventLogic.OnRecruitmentPublished = function()
end

-- Original source @RecruitEventLogic.lua, lines 186-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnRecruitmentStateChanged]
RecruitEventLogic.OnRecruitmentStateChanged = function(state, info)
  if state == RecruitmentState.RecruitmentStateBegin then
    RecruitLogic.SetIsRecruiting(true)
    RecruitLogic.SetPublishFilterData(RecruitLogic.serverDataToLocalData(info.filter))
    RecruitLogic.UpdateLastPublishFilterData()
    RecruitLogic.SetRecruitmentLifeTime(Module.Recruit.Config.RecruitmentLifeTime)
  else
    RecruitLogic.SetIsRecruiting(false)
    RecruitLogic.SetRecruitmentLifeTime(0)
  end
  Module.Recruit.Config.Events.evtOnUpdateRecruitmentState:Invoke()
end

-- Original source @RecruitEventLogic.lua, lines 199-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RecruitModule.Logic.RecruitEventLogic][string:OnTeamRecruitmentStateChanged]
RecruitEventLogic.OnTeamRecruitmentStateChanged = function(state, filter)
  if state == TeamRecruitmentState.TeamRecruitmentStateOpen then
    RecruitLogic.SetIsRecruiting(true)
    RecruitLogic.SetPublishFilterData(RecruitLogic.serverDataToLocalData(filter))
    RecruitLogic.UpdateLastPublishFilterData()
    RecruitLogic.SetRecruitmentLifeTime(Module.Recruit.Config.RecruitmentLifeTime)
  else
    RecruitLogic.SetIsRecruiting(false)
    RecruitLogic.SetRecruitmentLifeTime(0)
  end
  Module.Recruit.Config.Events.evtOnUpdateRecruitmentState:Invoke()
end

return RecruitEventLogic
