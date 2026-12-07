-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SocialModule.SocialField
-- Debug sources: @SocialField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SocialField = {}

-- Original source @SocialField.lua, lines 21-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:Ctor]
SocialField.Ctor = function(self)
  self._coldDownInvitePlayerList = {}
  self._timerHandleList = {}
  self._IgnorePlayerList = {}
  self._AppointPlayerList = {}
  self._beNtfWindowTime = 0
  self._bHasOpenPlayerInfoPanel = false
  self._invitePopViewuiIns = nil
  self._bModeDownloadPopViewVisible = false
  self._inviteParamsList = {}
  self._recommendAddFriendParamsList = {}
  self._panelSource = nil
  self._profileHelper = nil
  self._beginGameTime = nil
  self._beginGameTimerHandle = nil
  self._checkStateTimerHandle = nil
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamRecievePlayerRes, self.OnRecieveInvitePlayerRes, self)
  self._asyncGetPS5OpenIdData = {}
  self._OnlineIdUpdateHandle = nil
end

-- Original source @SocialField.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetHasOpenPlayerInfoPanel]
SocialField.SetHasOpenPlayerInfoPanel = function(self, state)
  loginfo("SocialField:SetHasOpenPlayerInfoPanel", state)
  self._bHasOpenPlayerInfoPanel = state
end

-- Original source @SocialField.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetHasOpenPlayerInfoPanel]
SocialField.GetHasOpenPlayerInfoPanel = function(self)
  loginfo("SocialField:GetHasOpenPlayerInfoPanel", self._bHasOpenPlayerInfoPanel)
  return self._bHasOpenPlayerInfoPanel
end

-- Original source @SocialField.lua, lines 71-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetProfileHelper]
SocialField.GetProfileHelper = function(self)
  if self._profileHelper == nil or hasdestroy(self._profileHelper) then
    self._profileHelper = ProfileHelper:NewIns()
  end
  return self._profileHelper
end

-- Original source @SocialField.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:AddIngorePlayer]
SocialField.AddIngorePlayer = function(self, playerID)
  self._IgnorePlayerList[playerID] = {
    playerID = playerID,
    inviteTime = os.time()
  }
end

-- Original source @SocialField.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:RemoveIngorePlayer]
SocialField.RemoveIngorePlayer = function(self, playerID)
  self._IgnorePlayerList[playerID] = nil
end

-- Original source @SocialField.lua, lines 88-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:IsIngorePlayer]
SocialField.IsIngorePlayer = function(self, playerID)
  if self._IgnorePlayerList[playerID] then
    if os.time() - self._IgnorePlayerList[playerID].inviteTime < Module.Social.Config.DEFAULT_INGORE_TIME then
      return true
    else
      self:RemoveIngorePlayer(playerID)
      return false
    end
  end
  return false
end

-- Original source @SocialField.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:AddAppointPlayer]
SocialField.AddAppointPlayer = function(self, playerID)
  self._AppointPlayerList[playerID] = {
    playerID = playerID,
    appointTime = os.time()
  }
end

-- Original source @SocialField.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:RemoveAppointPlayer]
SocialField.RemoveAppointPlayer = function(self, playerID)
  self._AppointPlayerList[playerID] = nil
end

-- Original source @SocialField.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:hasAppointPlayer]
SocialField.hasAppointPlayer = function(self, playerID)
  return self._AppointPlayerList[playerID] ~= nil
end

-- Original source @SocialField.lua, lines 114-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetNtfWindowTime]
SocialField.GetNtfWindowTime = function(self)
  loginfo("SocialField:GetNtfWindowTime")
  return self._beNtfWindowTime
end

-- Original source @SocialField.lua, lines 120-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:ReduceNtfWindowTime]
SocialField.ReduceNtfWindowTime = function(self)
  loginfo("SocialField:ReduceNtfWindowTime", self._beNtfWindowTime)
  if self._beNtfWindowTime > 0 then
    self._beNtfWindowTime = self._ntfEndTime - TimeUtil:GetCurrentTime()
    Module.Social.Config.Events.evtOnNtfWindowTimeChanged:Invoke()
  end
end

-- Original source @SocialField.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:_ResetNtfWindowTime]
SocialField.ResetNtfWindowTime = function(self, time)
  loginfo("SocialField:_ResetNtfWindowTime")
  self._beNtfWindowTime = setdefault(time, Module.Social.Config.DEFAULT_NTF_REMAIN_COLD_TIME)
end

-- Original source @SocialField.lua, lines 135-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:StartNtfWindowTimer]
SocialField.StartNtfWindowTimer = function(self, time)
  loginfo("SocialField:StartNtfWindowTimer")
  if self._ntfWindowTimerHandle then
    self._ntfWindowTimerHandle:Release()
  end
  self:_ResetNtfWindowTime(time)
  self._ntfEndTime = TimeUtil:GetCurrentTime() + self._beNtfWindowTime
  self._ntfWindowTimerHandle = Timer:NewIns(1, self._beNtfWindowTime + 5)
  self._ntfWindowTimerHandle:AddListener(self.ReduceNtfWindowTime, self)
  self._ntfWindowTimerHandle:Start()
  Module.Social.Config.Events.evtOnNtfWindowTimeChanged:Invoke()
end

-- Original source @SocialField.lua, lines 150-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:ReleaseNtfWindowTimer]
SocialField.ReleaseNtfWindowTimer = function(self)
  loginfo("SocialField:ReleaseNtfWindowTimer")
  if self._ntfWindowTimerHandle then
    self._ntfWindowTimerHandle:Release()
    self._ntfWindowTimerHandle = nil
    self._beNtfWindowTime = 0
  end
end

-- Original source @SocialField.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:ClearCoolDownPlayerList]
SocialField.ClearCoolDownPlayerList = function(self)
  loginfo("SocialField:ClearCoolDownPlayerList")
  self._coldDownInvitePlayerList = {}
end

-- Original source @SocialField.lua, lines 166-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:ClearInviteCDByPlayerID]
SocialField.ClearInviteCDByPlayerID = function(self, playerID)
  if self._coldDownInvitePlayerList[playerID] then
    self._coldDownInvitePlayerList[playerID] = nil
    if self._timerHandleList[playerID] then
      self._timerHandleList[playerID]:Release()
      Module.Social.Config.Events.evtOnPlayerIdCoolDownTimeRefresh:Invoke(playerID)
    end
  end
end

-- Original source @SocialField.lua, lines 176-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:OnRecieveInvitePlayerRes]
SocialField.OnRecieveInvitePlayerRes = function(self, playerID)
  self:ClearInviteCDByPlayerID(playerID)
end

-- Original source @SocialField.lua, lines 182-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:AddCoolDownPlayerList]
SocialField.AddCoolDownPlayerList = function(self, playerId, coolDownTime)
  loginfo("SocialField:AddCoolDownPlayerList")
  coolDownTime = setdefault(coolDownTime, Module.Social.Config.DEFAULT_COLD_TIME)
  self._coldDownInvitePlayerList[playerId] = {playerId = playerId, coolDownTime = coolDownTime}
  self:_StartTimer(playerId, coolDownTime)
end

-- Original source @SocialField.lua, lines 190-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetCoolDownPlayerTime]
SocialField.GetCoolDownPlayerTime = function(self, playerId)
  loginfo("SocialField:GetCoolDownPlayerTime")
  if playerId and self._coldDownInvitePlayerList[playerId] then
    return self._coldDownInvitePlayerList[playerId].coolDownTime
  end
  return 0
end

-- Original source @SocialField.lua, lines 199-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:ReduceCoolDownTime]
SocialField.ReduceCoolDownTime = function(self, playerId)
  loginfo("SocialField:ReduceCoolDownTime")
  if self:GetCoolDownPlayerTime(playerId) > 0 then
    self._coldDownInvitePlayerList[playerId].coolDownTime = self._coldDownInvitePlayerList[playerId].coolDownTime - 1
    Module.Social.Config.Events.evtOnPlayerIdCoolDownTimeRefresh:Invoke(playerId)
  end
end

-- Original source @SocialField.lua, lines 208-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:_StartTimer]
SocialField.StartTimer = function(self, playerId, totalTime)
  loginfo("SocialField:_StartTimer")
  if self._timerHandleList[playerId] then
    self._timerHandleList[playerId]:Release()
  end
  self._timerHandleList[playerId] = Timer:NewIns(1, totalTime, playerId)
  self._timerHandleList[playerId]:AddListener(self.ReduceCoolDownTime, self)
  self._timerHandleList[playerId]:Start()
end

-- Original source @SocialField.lua, lines 219-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetPlayerCoolDownTimer]
SocialField.GetPlayerCoolDownTimer = function(self, playerId)
  loginfo("SocialField:GetPlayerCoolDownTimer")
  return self._timerHandleList[playerId]
end

-- Original source @SocialField.lua, lines 225-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetInvitePopViewuiIns]
SocialField.SetInvitePopViewuiIns = function(self, uiIns)
  self._invitePopViewuiIns = uiIns
end

-- Original source @SocialField.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetInvitePopViewuiIns]
SocialField.GetInvitePopViewuiIns = function(self)
  return self._invitePopViewuiIns
end

-- Original source @SocialField.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetInviteParams]
SocialField.SetInviteParams = function(self, playerID, params)
  self._inviteParamsList[playerID] = params
end

-- Original source @SocialField.lua, lines 238-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetInviteParams]
SocialField.GetInviteParams = function(self, playerID)
  local params
  if playerID then
    params = self._inviteParamsList[playerID]
    self._inviteParamsList[playerID] = nil
    return params
  else
    local firstId
    for key, value in pairs(self._inviteParamsList) do
      firstId = key
      break
    end
    if firstId then
      params = self._inviteParamsList[firstId]
      self._inviteParamsList[firstId] = nil
    end
    return params
  end
end

-- Original source @SocialField.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:AppendRecommendAddFriendParams]
SocialField.AppendRecommendAddFriendParams = function(self, params)
  table.insert(self._recommendAddFriendParamsList, params)
end

-- Original source @SocialField.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:RemoveRecommendAddFriendParams]
SocialField.RemoveRecommendAddFriendParams = function(self)
  return table.remove(self._recommendAddFriendParamsList, 1)
end

-- Original source @SocialField.lua, lines 268-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:OnClearField]
SocialField.OnClearField = function(self)
  self._invitePopViewuiIns = nil
  self._curSelectInviteSolt = nil
  self._inviteParamsList = {}
  self._recommendAddFriendParamsList = {}
  if self._profileHelper then
    self._profileHelper:Release()
  end
  self._profileHelper = nil
end

-- Original source @SocialField.lua, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetCurSelectInviteSlotId]
SocialField.GetCurSelectInviteSlotId = function(self)
  return self._curInviteSlotId
end

-- Original source @SocialField.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetPanelSource]
SocialField.SetPanelSource = function(self, panelSource)
  self._panelSource = panelSource or Module.Social.Config.EPanelSource.Team
end

-- Original source @SocialField.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetPanelSource]
SocialField.GetPanelSource = function(self)
  return self._panelSource
end

-- Original source @SocialField.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetModeNameList]
SocialField.GetModeNameList = function(self)
  return self._modeNameList
end

-- Original source @SocialField.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetModeNameList]
SocialField.SetModeNameList = function(self, modeNameList)
  self._modeNameList = modeNameList
end

-- Original source @SocialField.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetDownloadedTipsHandle]
SocialField.GetDownloadedTipsHandle = function(self)
  return self._downloadedTipsHandle
end

-- Original source @SocialField.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetDownloadedTipsHandle]
SocialField.SetDownloadedTipsHandle = function(self, downloadedTipsHandle)
  self._downloadedTipsHandle = downloadedTipsHandle
end

-- Original source @SocialField.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetNotDownloadTipsHandle]
SocialField.GetNotDownloadTipsHandle = function(self)
  return self._notDownloadTipsHandle
end

-- Original source @SocialField.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetNotDownloadTipsHandle]
SocialField.SetNotDownloadTipsHandle = function(self, notDownloadTipsHandle)
  self._notDownloadTipsHandle = notDownloadTipsHandle
end

-- Original source @SocialField.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetBeginGameTime]
SocialField.GetBeginGameTime = function(self)
  return self._beginGameTime
end

-- Original source @SocialField.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetBeginGameTime]
SocialField.SetBeginGameTime = function(self, BeginGameTime)
  self._beginGameTime = BeginGameTime
end

-- Original source @SocialField.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetBeginGameTimerHandle]
SocialField.GetBeginGameTimerHandle = function(self)
  return self._beginGameTimerHandle
end

-- Original source @SocialField.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetBeginGameTimerHandle]
SocialField.SetBeginGameTimerHandle = function(self, GameTimerHandle)
  self._beginGameTimerHandle = GameTimerHandle
end

-- Original source @SocialField.lua, lines 332-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetSteamCheckStateTimerHandle]
SocialField.GetSteamCheckStateTimerHandle = function(self)
  return self._checkStateTimerHandle
end

-- Original source @SocialField.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetSteamCheckStateTimerHandle]
SocialField.SetSteamCheckStateTimerHandle = function(self, CheckStateTimerHandle)
  self._checkStateTimerHandle = CheckStateTimerHandle
end

-- Original source @SocialField.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:SetModeDownloadPopViewVisible]
SocialField.SetModeDownloadPopViewVisible = function(self, bVisible)
  self._bModeDownloadPopViewVisible = bVisible or false
end

-- Original source @SocialField.lua, lines 344-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SocialModule.SocialField][string:GetModeDownloadPopViewVisible]
SocialField.GetModeDownloadPopViewVisible = function(self)
  return self._bModeDownloadPopViewVisible or false
end

return SocialField
