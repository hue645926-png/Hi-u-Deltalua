-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.RoleInfoModule
-- Debug sources: @RoleInfoModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoleInfoModule = {}

-- Original source @RoleInfoModule.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:ShowMainPanel].<upvalue:xxww_>
RoleInfoModule.ShowMainPanel = function(...)
  loginfo("[xxww] ", ...)
end

-- Original source @RoleInfoModule.lua, lines 26-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnInitModule]
RoleInfoModule.OnInitModule = function(self)
  self._maxSeasonLevel = 0
  for key, value in pairs(SeasonTable) do
    self._maxSeasonLevel = math.max(self._maxSeasonLevel, tonumber(key))
  end
  self:AddLuaEvent(LoginConfig.Events.evtOnRegisterFinish, self.OnPlayerRename, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtUnlockBadge, self.OnUnlockBadgeForEnding, self)
  self:AddLuaEvent(Module.Settlement.Config.Events.evtEndSolSettlementPop, self._OnSettlementEndForBadgePop, self)
  self:AddLuaEvent(Module.Settlement.Config.Events.evtEndMpSettlementPop, self._OnSettlementEndForBadgePop, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self.ReqRoleData, self)
  self._pendingCommonBadgeIds = nil
  self._pendingEndingBadgeId = nil
  self._pendingEndingType = nil
end

-- Original source @RoleInfoModule.lua, lines 42-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnDestroyModule]
RoleInfoModule.OnDestroyModule = function(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self.ReqRoleData, self)
  self:RemoveAllLuaEvent()
end

-- Original source @RoleInfoModule.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:ReqRoleData]
RoleInfoModule.ReqRoleData = function(self)
  Server.RoleInfoServer:FetchAllRoleInfoData()
end

-- Original source @RoleInfoModule.lua, lines 53-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnLoadModule]
RoleInfoModule.OnLoadModule = function(self)
end

-- Original source @RoleInfoModule.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnLoadingLogin2Frontend]
RoleInfoModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  RoleInfoLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @RoleInfoModule.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnLoadingGame2Frontend]
RoleInfoModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  RoleInfoLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @RoleInfoModule.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnLoadingFrontend2Game]
RoleInfoModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  RoleInfoLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @RoleInfoModule.lua, lines 76-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnGameFlowChangeEnter]
RoleInfoModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Lobby or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) then
    Server.TournamentServer:UpdateFirstVictoryUniteRed()
  end
  self:SetSocialChangeSelectId(1, 0)
  self:SetSocialChangeSelectId(2, 0)
end

-- Original source @RoleInfoModule.lua, lines 88-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:_OnSettlementEndForBadgePop]
RoleInfoModule.OnSettlementEndForBadgePop = function(self)
  Timer.DelayCall(1, function()
    self:_TryShowEndingBadgePop()
  end, self)
end

-- Original source @RoleInfoModule.lua, lines 95-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:ShowMainPanel]
RoleInfoModule.ShowMainPanel__L95_105 = function(self, playerId, tabIndex)
  playerId = setdefault(playerId, 0)
  tabIndex = setdefault(tabIndex, nil)
  xxww_("RoleInfoModule:ShowMainPanel")
  if playerId == 0 or playerId == Server.AccountServer:GetPlayerId() then
    UIManager:AsyncShowUI(UIName2ID.RoleInfoMainPanelSelf, nil, nil, playerId, tabIndex)
    self:OpenTitleUnlockPop(true)
  else
    UIManager:AsyncShowUI(UIName2ID.RoleInfoMainPanel, nil, nil, playerId, tabIndex)
  end
end

-- Original source @RoleInfoModule.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:ShowTitleRewardPop]
RoleInfoModule.ShowTitleRewardPop = function(self, avatarId)
  Facade.UIManager:AsyncShowUI(UIName2ID.RewardSocialTitle, nil, nil, avatarId)
end

-- Original source @RoleInfoModule.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetSingleRoleInfoQualityCardValue]
RoleInfoModule.GetSingleRoleInfoQualityCardValue = function(self, cardId)
  return RoleInfoLogic.InteralGetSingleRoleInfoQualityCardValue(cardId)
end

-- Original source @RoleInfoModule.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetSingleRoleInfoQualityCardName]
RoleInfoModule.GetSingleRoleInfoQualityCardName = function(self, cardId)
  return RoleInfoLogic.InteralGetSingleRoleInfoQualityCardName(cardId)
end

-- Original source @RoleInfoModule.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetSingleRoleInfoQualityCardImgPath]
RoleInfoModule.GetSingleRoleInfoQualityCardImgPath = function(self, cardId)
  return RoleInfoLogic.InteralGetSingleRoleInfoQualityCardImgPath(cardId)
end

-- Original source @RoleInfoModule.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetSingleRoleInfoQualityCardSpritePath]
RoleInfoModule.GetSingleRoleInfoQualityCardSpritePath = function(self, cardId)
  return RoleInfoLogic.InteralGetSingleRoleInfoQualityCardSpritePath(cardId)
end

-- Original source @RoleInfoModule.lua, lines 132-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetPassTimeStr]
RoleInfoModule.GetPassTimeStr = function(self, s)
  return MathUtil.GetPreciseDecimal(s / 60, 1) .. Module.RoleInfo.Config.Loc.RoleMinete
end

-- Original source @RoleInfoModule.lua, lines 136-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetModuleNameByMatchModeID]
RoleInfoModule.GetModuleNameByMatchModeID = function(self, id)
  if id == 0 then
    return Module.Social.Config.Loc.NoTarget
  end
  local matchId = tostring(id)
  if matchModeConfig[matchId] then
    return matchModeConfig[matchId].ModuleName
  end
  return "需要配表：" .. tostring(matchId)
end

-- Original source @RoleInfoModule.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetSeasonLevel]
RoleInfoModule.GetSeasonLevel = function(self)
  return Server.RoleInfoServer:GetSeasonLevel()
end

-- Original source @RoleInfoModule.lua, lines 151-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:Jump]
RoleInfoModule.Jump = function(self, tabIndex)
  local openUINavIdList = {}
  table.insert(openUINavIdList, UIName2ID.RoleInfoMainPanel)
  tabIndex = setdefault(tabIndex, 1)
  self:ShowMainPanel(nil, tabIndex)
  return openUINavIdList
end

-- Original source @RoleInfoModule.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetSeasonMaxLevel]
RoleInfoModule.GetSeasonMaxLevel = function(self)
  return self._maxSeasonLevel
end

-- Original source @RoleInfoModule.lua, lines 164-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetIsLowMapRes]
RoleInfoModule.GetIsLowMapRes = function(self, mapid, mode)
  if _WITH_EDITOR == 1 then
    return false
  end
  local IsInNewPlayerMatch = Module.Guide:IsInNewPlayerMatch()
  local IsMapModeHDResDownloaded = LiteDownloadManager:GetMapModeHDResDownloaded(mapid, mode)
  local IsBaseHDResDownloaded = LiteDownloadManager:GetBaseHDResDownloaded()
  if not IsInNewPlayerMatch and (not IsMapModeHDResDownloaded or not IsBaseHDResDownloaded) then
    return true
  end
  return false
end

-- Original source @RoleInfoModule.lua, lines 185-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetCurrentMatchInfo]
RoleInfoModule.GetCurrentMatchInfo = function(self, KillerUIDStr)
  local playerIdStr = Server.AccountServer:GetPlayerIdStr()
  local playerIdEncryptStr = self:GOpenIdEncryption(playerIdStr)
  local dsRoomId = Server.MatchServer:GetDsRoomId()
  local dsRoomIdEncryptStr = self:GOpenIdEncryption(ULuautils.GetUInt64String(dsRoomId))
  local bIsShipping = VersionUtil.IsShipping()
  local formatted_time = self:GetCurrentFormattedServerTime()
  local killeridEncry = ""
  if KillerUIDStr and KillerUIDStr ~= "0" then
    killeridEncry = self:GOpenIdEncryption(KillerUIDStr)
  end
  local playerInfoStr = ""
  if bIsShipping then
    playerInfoStr = string.format("%s UID:%s_%s  %s", AppSettingUtil.GetRegionCode(), playerIdEncryptStr, formatted_time, killeridEncry)
  else
    playerInfoStr = string.format("%s:%s_%s_%s", AppSettingUtil.GetRegionCode(), playerIdStr, ULuautils.GetUInt64String(dsRoomId), KillerUIDStr)
  end
  return playerInfoStr
end

-- Original source @RoleInfoModule.lua, lines 210-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetCurrentFormattedServerTime]
RoleInfoModule.GetCurrentFormattedServerTime = function(self)
  local ServerTime = Facade.ClockManager:GetServerTimestamp()
  local ShowTime = ""
  if REGION_CN then
    ShowTime = os.date("%Y%m%d%H%M", ServerTime)
  else
    ShowTime = os.date("!%Y%m%d%H%M", ServerTime)
  end
  return ShowTime
end

-- Original source @RoleInfoModule.lua, lines 226-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GOpenIdEncryption]
RoleInfoModule.GOpenIdEncryption = function(self, playerId)
  if not playerId then
    return ""
  end
  local playerStr = ""
  local size = #playerId
  local fristStr = string.sub(playerId, 1, 1)
  for i = 1, size do
    playerStr = playerStr .. 9 - tonumber(string.sub(playerId, i, i))
  end
  return fristStr .. playerStr
end

-- Original source @RoleInfoModule.lua, lines 239-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GOpenIdDecrypt]
RoleInfoModule.GOpenIdDecrypt = function(self, playerId)
  if not playerId then
    return ""
  end
  local playerStr = ""
  local size = #playerId
  for i = 2, size do
    playerStr = playerStr .. 9 - tonumber(string.sub(playerId, i, i))
  end
  return playerStr
end

-- Original source @RoleInfoModule.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnPlayerRename]
RoleInfoModule.OnPlayerRename = function(self, playerId, nickname)
  Server.RoleInfoServer:FetchAllRoleInfo()
end

-- Original source @RoleInfoModule.lua, lines 255-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetMilitary]
RoleInfoModule.GetMilitary = function(self, avatarId)
  if not avatarId or avatarId == 0 then
    return Module.RoleInfo.Config.DefaultBrankAvatarPath
  end
  local socialInfo = SocialTables[avatarId]
  return socialInfo and socialInfo.ResourceName or Module.RoleInfo.Config.DefaultBrankAvatarPath
end

-- Original source @RoleInfoModule.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:CheckPrisonMap]
RoleInfoModule.CheckPrisonMap = function(self, match_mode_id)
  return RoleInfoLogic.InteralCheckPrisonMap(match_mode_id)
end

-- Original source @RoleInfoModule.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:SetSocialHeroId]
RoleInfoModule.SetSocialHeroId = function(self, heroId)
  RoleInfoField:SetSocialHeroId(heroId)
end

-- Original source @RoleInfoModule.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetSocialHeroId]
RoleInfoModule.GetSocialHeroId = function(self)
  return RoleInfoField:GetSocialHeroId()
end

-- Original source @RoleInfoModule.lua, lines 278-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:SetSocialChangeSelectId]
RoleInfoModule.SetSocialChangeSelectId = function(self, socialType, id)
  RoleInfoField:SetSocialChangeSelectId(socialType, id)
end

-- Original source @RoleInfoModule.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetSocialChangeSelectId]
RoleInfoModule.GetSocialChangeSelectId = function(self, socialType)
  return RoleInfoField:GetSocialChangeSelectId(socialType)
end

-- Original source @RoleInfoModule.lua, lines 289-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OnUnlockBadgeForEnding]
RoleInfoModule.OnUnlockBadgeForEnding = function(self, unlockBadgeIds)
  if not unlockBadgeIds or table.getkeynum(unlockBadgeIds) <= 0 then
    return
  end
  local HeroHelperTool = require("DFM.StandaloneLua.BusinessTool.HeroHelperTool")
  local hitBadgeId, hitEndingType, badgeId
  local commonBadgeIds = {}
  for k, v in pairs(unlockBadgeIds) do
    badgeId = k
    local row = HeroHelperTool.GetHeroBadgeDataRow(badgeId)
    if row and row.SeasonTemplate and row.SeasonTemplate ~= 0 then
      if hitBadgeId == nil then
        hitBadgeId = badgeId
        hitEndingType = row.SeasonTemplate
      end
    else
      table.insert(commonBadgeIds, badgeId)
    end
  end
  if next(commonBadgeIds) then
    self._pendingCommonBadgeIds = commonBadgeIds
  end
  if hitBadgeId then
    self._pendingEndingBadgeId = hitBadgeId
    self._pendingEndingType = hitEndingType
  end
  self:_TryShowEndingBadgePop()
end

-- Original source @RoleInfoModule.lua, lines 326-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:_TryShowEndingBadgePop]
RoleInfoModule.TryShowEndingBadgePop = function(self)
  if not self._pendingCommonBadgeIds and not self._pendingEndingBadgeId then
    return
  end
  if not Module.Reward:CanShowReward() then
    return
  end
  if self._pendingEndingBadgeId then
    local badgeId = self._pendingEndingBadgeId
    local endingType = self._pendingEndingType
    self._pendingEndingBadgeId = nil
    self._pendingEndingType = nil
    Module.Reward:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.EndingBadgePop, function()
      return Facade.UIManager:AsyncShowUI(UIName2ID.EndingBadgePop, nil, nil, badgeId, endingType)
    end)
  end
  if self._pendingCommonBadgeIds then
    local badgeIds = self._pendingCommonBadgeIds
    self._pendingCommonBadgeIds = nil
    Module.Reward:PushShowPopUIAction(Module.Reward.Config.EShowPopPanelType.BadgeGain, function()
      return Facade.UIManager:AsyncShowUI(UIName2ID.BadgeGetPop, nil, nil, badgeIds)
    end)
  end
end

-- Original source @RoleInfoModule.lua, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:IsInMp]
RoleInfoModule.IsInMp = function(self)
  return RoleInfoLogic.IsInMp()
end

-- Original source @RoleInfoModule.lua, lines 359-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:OpenTitleUnlockPop]
RoleInfoModule.OpenTitleUnlockPop = function(self, bRole)
  RoleInfoLogic.OpenTitleUnlockPop(bRole)
end

-- Original source @RoleInfoModule.lua, lines 363-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetFirstVictoryUniteRed]
RoleInfoModule.GetFirstVictoryUniteRed = function(self)
  return self:IsInMp() and Server.TipsRecordServer:GetNumber(Server.TipsRecordServer.keys.FirstVictoryUniteRed) ~= 1 and Server.TournamentServer:GetCommanderHasAttended()
end

-- Original source @RoleInfoModule.lua, lines 369-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetRoleInfoFirstClickEvaluation]
RoleInfoModule.GetRoleInfoFirstClickEvaluation = function(self)
  return Server.TipsRecordServer:GetNumber(Server.TipsRecordServer.keys.RoleInfoFirstClickEvaluation) ~= 1
end

-- Original source @RoleInfoModule.lua, lines 373-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetOptionalResourceNames]
RoleInfoModule.GetOptionalResourceNames = function(self, id)
  local map = Server.RoleInfoServer.id2SocialInfo
  if map and map[id] and map[id].OptionalResourceNames then
    return map[id].OptionalResourceNames or {}
  end
  return {}
end

-- Original source @RoleInfoModule.lua, lines 381-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.RoleInfoModule][string:GetHonorMarkBigImg]
RoleInfoModule.GetHonorMarkBigImg = function(self, id)
  local names = self:GetOptionalResourceNames(id)
  if not names or #names == 0 then
    return ""
  end
  return names[1]
end

return RoleInfoModule
