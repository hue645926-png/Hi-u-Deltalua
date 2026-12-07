-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel
-- Debug sources: @AssemblyLabel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyLabel = {}

-- Original source @AssemblyLabel.lua, lines 10-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:Ctor]
AssemblyLabel.Ctor = function(self)
  loginfo("AssemblyLabel:Ctor")
  self._wtHeroTypeIcon = self:Wnd("wtHeroTypeIcon", UIImage)
  self._wtPlayerNameText = self:Wnd("wtPlayerNameText", UITextBlock)
  self._wtMicIcon = self:Wnd("wtMicIcon", UIImage)
  self._wtRankIcon = self:Wnd("wtRankIcon", UIImage)
  self._wtRankDivision = self:Wnd("wtRankDivision", UITextBlock)
  self._wtSOLChallengeNumberPanel = self:Wnd("DFCanvasPanel_SOLChallenge", UITextBlock)
  if IsHD() and self._wtMicIcon then
    self._wtMicIcon:Collapsed()
  end
  self._wtRankIcon:Collapsed()
  self._wtRankDivision:Collapsed()
  if IsConsole() then
    self._wtPlatformIcon = self:Wnd("wtPlatformIcon", UIImage)
  end
end

-- Original source @AssemblyLabel.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:OnInitExtraData]
AssemblyLabel.OnInitExtraData = function(self)
  loginfo("AssemblyLabel:OnInitExtraData")
end

-- Original source @AssemblyLabel.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:OnOpen]
AssemblyLabel.OnOpen = function(self)
  loginfo("AssemblyLabel:OnOpen")
  self:AddListeners()
end

-- Original source @AssemblyLabel.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:OnClose]
AssemblyLabel.OnClose = function(self)
  loginfo("AssemblyLabel:OnClose")
  self:RemoveAllLuaEvent()
end

-- Original source @AssemblyLabel.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:AddListeners]
AssemblyLabel.AddListeners = function(self)
  if IsHD() then
  end
end

-- Original source @AssemblyLabel.lua, lines 54-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:SetInfo]
AssemblyLabel.SetInfo = function(self, heroId, playerNick, playerId, playerIdx)
  loginfo("AssemblyLabel:SetInfo", "heroId", heroId, "playerNick", playerNick, "playerId", playerId, "playerIdx", playerIdx)
  self._playerId = playerId
  local fOnGetPlayerInfo = CreateCallBack(function(self, res)
    if res.result == 0 then
      local playerRankInfo = {
        sol_rank_score = res.sol_rank_score,
        sol_rank_attended = res.sol_rank_attended,
        mp_rank_score = res.mp_rank_score,
        mp_rank_attended = res.mp_rank_attended,
        peak_rank_attended = res.peak_rank_attended,
        peak_rank_score = res.peak_rank_score
      }
      self:SetRankInfo(playerRankInfo)
    end
  end, self)
  self:SetHeroInfo(heroId)
  self:SetPlayerName(playerNick, playerIdx)
  Server.SocialServer:ReqTipsPlayerState(playerId, fOnGetPlayerInfo)
end

-- Original source @AssemblyLabel.lua, lines 77-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:SetHeroInfo]
AssemblyLabel.SetHeroInfo = function(self, heroId)
  loginfo("AssemblyLabel:SetHeroInfo", heroId, self._playerId)
  self._heroId = heroId
  local heroData = Module.ArmedForce.Config.heroDataTable
  local heroInfo = heroData[tostring(heroId)]
  if heroInfo then
    self._wtHeroTypeIcon:AsyncSetImagePath(heroInfo.ExpertIcon)
    local bossType, isBoss = Server.HeroServer:CheckBossTypeByHeroId(heroId)
    if bossType ~= MatchRebornBossType.RebornBossTypeNone then
      self._wtHeroTypeIcon:Collapsed()
    end
  else
    logerror("AssemblyLabel:SetHeroInfo, heroInfo is nil!!!")
  end
end

-- Original source @AssemblyLabel.lua, lines 94-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:SetPlayerName]
AssemblyLabel.SetPlayerName = function(self, playerNick, idx)
  loginfo("AssemblyLabel:SetPlayerName", playerNick, self._playerId, idx)
  self._wtPlayerNameText:SetText(playerNick)
  if idx then
    self._wtSOLChallengeNumberPanel:SelfHitTestInVisible()
    self:BPSetnumber(idx)
  else
    self._wtSOLChallengeNumberPanel:Collapsed()
  end
end

-- Original source @AssemblyLabel.lua, lines 105-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:SetRankInfo]
AssemblyLabel.SetRankInfo = function(self, playerRankInfo)
  self._wtRankIcon:SetRankIconNone()
  self._wtRankIcon:SelfHitTestInvisible()
  self._wtRankDivision:SetText(Module.Social.Config.Loc.NoRankDivision)
  self._wtRankDivision:SelfHitTestInvisible()
  if playerRankInfo then
    local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
    if matchModeInfo and matchModeInfo.game_mode == MatchGameMode.WorldGameMode then
      if Server.GameModeServer:CheckMatchModeIsPeakRank(matchModeInfo) then
        if playerRankInfo.peak_rank_attended == true then
          self._wtRankIcon:SetPeakIconByScore(playerRankInfo.peak_rank_score)
          local rankInfo = Module.Ranking:GetPeakMinorDataByScore(playerRankInfo.peak_rank_score)
          self._wtRankDivision:SetText(rankInfo and rankInfo.MinorRankName or Module.Social.Config.Loc.NoRankDivision)
        else
          self._wtRankIcon:SetRankIconNone()
        end
      elseif playerRankInfo.sol_rank_attended == true then
        self._wtRankIcon:SetRankingIconByScore(playerRankInfo.sol_rank_score)
        local rankInfo = Module.Ranking:GetMinorDataByScore(playerRankInfo.sol_rank_score)
        self._wtRankDivision:SetText(rankInfo and rankInfo.RankName or Module.Social.Config.Loc.NoRankDivision)
      else
        self._wtRankIcon:SetRankIconNone()
      end
    elseif playerRankInfo.mp_rank_attended == true then
      self._wtRankIcon:SetTournamentIconByScore(playerRankInfo.mp_rank_score)
      local rankInfo = Module.Tournament:GetRankDataByScore(playerRankInfo.mp_rank_score)
      self._wtRankDivision:SetText(rankInfo and rankInfo.Name or Module.Social.Config.Loc.NoRankDivision)
    else
      self._wtRankIcon:SetRankIconNone()
    end
  end
end

-- Original source @AssemblyLabel.lua, lines 143-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:_OnGVoiceSpeakStateChange]
AssemblyLabel.OnGVoiceSpeakStateChange = function(self, bIsSpeaking)
  if Server.AccountServer:GetPlayerId() == self._playerId then
    if bIsSpeaking == true then
      self._wtMicIcon:Visible()
    else
      self._wtMicIcon:Collapsed()
    end
  end
end

-- Original source @AssemblyLabel.lua, lines 153-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:OnGVoiceRoomMemberSpeakStateChange]
AssemblyLabel.OnGVoiceRoomMemberSpeakStateChange = function(self, roomName, roomChannel, openId, bIsSpeaking)
  if tonumber(openId) == self._playerId then
    if bIsSpeaking == true then
      self._wtMicIcon:Visible()
    else
      self._wtMicIcon:Collapsed()
    end
  end
end

-- Original source @AssemblyLabel.lua, lines 163-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:SetMicroImage]
AssemblyLabel.SetMicroImage = function(self, microType)
  loginfo("AssemblyLabel:SetMicroImage", microType, self._playerId)
  local icon = Module.GVoice:GetMicrophoneButtonImagePath(microType)
  if self._wtMicIcon then
    self._wtMicIcon:AsyncSetImagePath(icon, false)
  end
end

-- Original source @AssemblyLabel.lua, lines 171-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:SetMicroImageVisible]
AssemblyLabel.SetMicroImageVisible = function(self, bVisible)
  loginfo("AssemblyLabel:SetMicroImageVisible", bVisible, self._playerId)
  if bVisible then
    if self._wtMicIcon then
      self._wtMicIcon:SelfHitTestInvisible()
    end
  elseif self._wtMicIcon then
    self._wtMicIcon:Collapsed()
  end
end

-- Original source @AssemblyLabel.lua, lines 185-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:SetPlatformIDType]
AssemblyLabel.SetPlatformIDType = function(self, platID, bIsAI)
  self._plat_id = platID
  if IsConsole() and self._wtPlatformIcon then
    local platIconPath = Module.Friend:GetPlatformIconPath(platID)
    if bIsAI and not platIconPath then
      if Server.MatchServer:GetClientGroup() == 1 then
        platIconPath = Module.Friend:GetPlatformIconPath(PlatIDType.Plat_PC)
      else
        platIconPath = Module.Friend:GetGamepadIconPath()
      end
    end
    if platIconPath then
      self._wtPlatformIcon:AsyncSetImagePath(platIconPath, false)
      self._wtPlatformIcon:SelfHitTestInvisible()
    else
      self._wtPlatformIcon:Collapsed()
    end
  end
end

-- Original source @AssemblyLabel.lua, lines 207-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyLabel][string:SetPlayerNameToPS5OnlineId]
AssemblyLabel.SetPlayerNameToPS5OnlineId = function(self)
  if IsPS5Family() and self._plat_id == PlatIDType.Plat_Playstation then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager then
      local PS5OnlineId = DFMOnlineIdentityManager:GetPlayerPlatformIdByOpenId(self._playerId)
      if not string.isempty(PS5OnlineId) then
        self._wtPlayerNameText:SetText(PS5OnlineId)
      end
    end
  end
end

return AssemblyLabel
