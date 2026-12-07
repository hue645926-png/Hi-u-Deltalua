-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.RoleInfoServer
-- Debug sources: @RoleInfoServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoleInfoServer = {}

-- Original source @RoleInfoServer.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchRecordList].<upvalue:xxww_>
RoleInfoServer.FetchRecordList = function(...)
  loginfo("", ...)
end

-- Original source @RoleInfoServer.lua, lines 25-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:Ctor]
RoleInfoServer.Ctor = function(self)
  self.qualityCardList = {}
  self.recordList = {}
  self.seasonLevel = 0
  self.seasonName = ""
  self.selfSeasonLevel = 0
  self.qualityConfigs = {}
  self.loadConfigs = {}
  self.repLevelConfigs = {}
  self.mapInfo = {}
  self.accountLevel = 0
  self.accountExp = 0
  self.accountNextLevelExp = 0
  self.accountRelativeExp = 0
  self.deltaExp = 0
  self.seasonExpDetail = {}
  self.accountDeltaExp = 0
  self.accountUnlockItems = {}
  self.accountMaxLevel = 0
  self.solTotalFight = 0
  self.militaryId = 0
  self.titleId = 0
  self.honorMarkId = 0
  self.netbarPriv = 0
  self.stuPriv = 0
  self._playerBasicInfo = nil
  self.cross_plat_play_type = EPlatformCrossPlayType.Disabled
  self.return_user_tag = 0
  self.return_user_expire_time = 0
  self._show_commander_rank_points = 0
  self.rebornBossExpChangeInfo = nil
  self.bRebornBOssExpChangeInfoNtf = false
  self.Events = {
    evtRoleDataChange = LuaEvent:NewIns("RoleInfoServer.evtRoleDataChange"),
    evtRefreshRoleInfoTab = LuaEvent:NewIns("RoleInfoServer.evtRefreshRoleInfoTab"),
    evtRefreshRoleQualityCardTab = LuaEvent:NewIns("RoleInfoServer.evtRefreshRoleQualityCardTab"),
    evtRoleQualityConfigFetched = LuaEvent:NewIns("RoleInfoServer.evtRoleQualityConfigFetched"),
    evtAttributeConfigFetched = LuaEvent:NewIns("RoleInfoServer.evtAttributeConfigFetched"),
    evtRefreshRecordListTab = LuaEvent:NewIns("RoleInfoServer.evtRefreshRecordListTab"),
    evtRefreshSeasonGetTotalData = LuaEvent:NewIns("RoleInfoServer.evtRefreshSeasonGetTotalData"),
    evtRefreshSeasonData = LuaEvent:NewIns("RoleInfoServer.evtRefreshSeasonData"),
    evtRefreshSingleHistoryData = LuaEvent:NewIns("RoleInfoServer.evtRefreshSingleHistoryData"),
    evtRoleQualityUpdate = LuaEvent:NewIns("RoleInfoServer.evtRoleQualityUpdate"),
    evtRefreshSolDate = LuaEvent:NewIns("RoleInfoServer.evtRefreshSolDate"),
    evtRefreshRaidDate = LuaEvent:NewIns("RoleInfoServer.evtRefreshRaidDate"),
    evtRefreshMPDate = LuaEvent:NewIns("RoleInfoServer.evtRefreshMPDate"),
    evtRefreshSolRecord = LuaEvent:NewIns("RoleInfoServer.evtRefreshSolRecord"),
    evtRefreshRaidRecord = LuaEvent:NewIns("RoleInfoServer.evtRefreshRaidRecord"),
    evtRefreshMPRecord = LuaEvent:NewIns("RoleInfoServer.evtRefreshMPRecord"),
    evtRefreshDetailRecord = LuaEvent:NewIns("RoleInfoServer.evtRefreshDetailRecord"),
    evtRefreshMPDetailRecord = LuaEvent:NewIns("RoleInfoServer.evtRefreshMPDetailRecord"),
    evtRefreshPlayerCard = LuaEvent:NewIns("RoleInfoServer.evtRefreshPlayerCard"),
    evtPrestigeLvUpgraded = LuaEvent:NewIns("RoleInfoServer.evtPrestigeLvUpgraded"),
    evtRefreshRoleInfoPanel = LuaEvent:NewIns("RoleInfoServer.evtRefreshRoleInfoPanel"),
    evtSeasonLevelUpdate = LuaEvent:NewIns("RoleInfoServer.evtSeasonLevelUpdate"),
    evtAccountLevelUpdate = LuaEvent:NewIns("RoleInfoServer.evtAccountLevelUpdate"),
    evtGetBadgeShow = LuaEvent:NewIns("RoleInfoServer.evtGetBadgeShow"),
    evtRolePanelBadgeShow = LuaEvent:NewIns("RoleInfoServer.evtRolePanelBadgeShow"),
    evtMilitaryChange = LuaEvent:NewIns("RoleInfoServer.evtMilitaryChange"),
    evtTitleChange = LuaEvent:NewIns("RoleInfoServer.evtTitleChanged"),
    evtHonorMarkChange = LuaEvent:NewIns("RoleInfoServer.evtHonorMarkChanged"),
    evtPlayerDeregister = LuaEvent:NewIns("RoleInfoServer.evtPlayerDeregister"),
    evtSocialAvatarChange = LuaEvent:NewIns("RoleInfoServer.evtSocialAvatarChange"),
    evtRebornBossExpChange = LuaEvent:NewIns("RoleInfoServer.evtRebornBossExpChange"),
    evtGetSocialAvatarDataEnd = LuaEvent:NewIns("RoleInfoServer.evtGetSocialAvatarDataEnd"),
    evtBHDPurchasedSignUpdate = LuaEvent:NewIns("RoleInfoServer.evtBHDPurchasedSignUpdate"),
    evtCommanderRankModeChanged = LuaEvent:NewIns("RoleInfoServer.evtCommanderRankModeChanged"),
    evtCommanderRankModeSelect = LuaEvent:NewIns("RoleInfoServer.evtCommanderRankModeSelect"),
    evtPlayerBasicInfoUpdate = LuaEvent:NewIns("RoleInfoServer.evtPlayerBasicInfoUpdate"),
    evtGetSocialAvatarRedUpdate = LuaEvent:NewIns("RoleInfoServer.evtGetSocialAvatarRedUpdate"),
    evtCrossPlayChanged = LuaEvent:NewIns("RoleInfoServer.evtCrossPlayChanged"),
    evtRoleNetbarStateChanged = LuaEvent:NewIns("RoleInfoServer.evtRoleNetbarStateChanged"),
    evtShowCommanderRankPointsChanged = LuaEvent:NewIns("RoleInfoServer.evtShowCommanderRankPointsChanged")
  }
  self.Tables = {
    cardTable = Facade.TableManager:GetTable("RoleQualityConfig")
  }
  self.SocialTables = Facade.TableManager:GetTable("SocialAvatarDataTable")
  self.id2SocialInfo = {}
  self.AvatarTbl = {}
  self.MilitaryTbl = {}
  self.TitleTbl = {}
  self.HonorMarkMap = {}
  self._BadgeShowTbl = {}
  self._socialRedPoint = {}
  self._socialTypeRedPoint = {}
  for _, value in pairs(SocialType) do
    self._socialTypeRedPoint[value] = {}
  end
end

-- Original source @RoleInfoServer.lua, lines 176-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnInitServer]
RoleInfoServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSAttrQualityValueChangeNtf", self.OnAttrQualityValueChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSAccountExpChangeNtf", self.OnAccountExpChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSCollectionPropChangeNtf", self._OnCollectionPropChangeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSGetNetbarPrivNtf", self.OnFetchAccountProfile, self)
  Facade.ProtoManager:AddNtfListener("CSGetStuPrivNtf", self.OnGetCSGetStuPrivNtf, self)
  Facade.ProtoManager:AddNtfListener("CSUpdateReputationNtf", self.OnUpdateReputationNtf, self)
  if IsConsole() and DFMOnlineIdentityManager then
    Server.PlatformPrivilegeServer.Events.evtOnCrossPlayPrivilegeChanged:AddListener(self.OnCrossPlayPrivilegeChanged, self)
  end
  self:AddLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected, self)
end

-- Original source @RoleInfoServer.lua, lines 193-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnDestroyServer]
RoleInfoServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  if IsConsole() and DFMOnlineIdentityManager then
    Server.PlatformPrivilegeServer.Events.evtOnCrossPlayPrivilegeChanged:RemoveListener(self.OnCrossPlayPrivilegeChanged, self)
  end
  self:RemoveLuaEvent(Facade.ProtoManager.Events.evtOnRelayConnected, self._OnRelayConnected)
end

-- Original source @RoleInfoServer.lua, lines 204-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSeasonTotalExp]
RoleInfoServer.GetSeasonTotalExp = function(self)
  logerror("RoleInfoServer:GetSeasonTotalExp")
  local totalExp = 0
  local seasonExpDetailList = self.seasonExpDetail or {}
  for index, expDetail in ipairs(seasonExpDetailList) do
    if expDetail.reason == EAddExpReason.kAddExpReasonKill or expDetail.reason == EAddExpReason.kAddExpReasonKillAI or expDetail.reason == EAddExpReason.kAddExpReasonKillEliteAI or expDetail.reason == EAddExpReason.kAddExpReasonKillBoss or expDetail.reason == EAddExpReason.AddExpReasonProduce or expDetail.reason == EAddExpReason.kAddExpReasonFirstLoot or expDetail.reason == EAddExpReason.kAddExpReasonFirstArea or expDetail.reason == EAddExpReason.kAddExpReasonProduce or expDetail.reason == EAddExpReason.kAddExpReasonContract or expDetail.reason == EAddExpReason.kAddExpReasonBluePrint or expDetail.reason == EAddExpReason.kAddExpReasonGameEscape or expDetail.reason == EAddExpReason.kAddExpReasonFix then
      totalExp = totalExp + expDetail.add_exp
    end
  end
  return totalExp
end

-- Original source @RoleInfoServer.lua, lines 227-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnAccountExpChangeNtf]
RoleInfoServer.OnAccountExpChangeNtf = function(self, ntf)
  logwarning(string.format("RoleInfoServer:OnAccountExpChangeNtf is InFrontEnd%s, CurrentGameFlow:%s", Facade.GameFlowManager:CheckIsInFrontEnd(), Facade.GameFlowManager:GetCurrentGameFlow()))
  self.seasonExpDetail = {}
  if ntf.reborn_boss_exp_change and ntf.reborn_boss_exp_change.change and ntf.reborn_boss_exp_change.change.add_exp > 0 then
    logerror("RoleInfoServer:OnAccountExpChangeNtf reborn_boss_exp_change ---- ")
    self.rebornBossExpChangeInfo = ntf.reborn_boss_exp_change
    self.bRebornBOssExpChangeInfoNtf = true
    self.Events.evtRebornBossExpChange:Invoke()
  else
    self.bRebornBOssExpChangeInfoNtf = false
  end
  if ntf.source == ExpNtfChangeSource.season then
    local seasonChange = ntf.change
    self.seasonLevel = seasonChange.level
    self.seasonExp = seasonChange.exp
    self.seasonNextExp = seasonChange.next_level_exp
    if seasonChange then
      loginfo("CSAccountExpChangeNtf: exp==", seasonChange.exp, "; next_level_exp==", seasonChange.next_level_exp)
    end
    self.preSeasonLevel = seasonChange.old_level
    self.preSeasonExp = seasonChange.old_exp
    self.preSeasonDisExp = seasonChange.old_next_level_exp
    self.deltaExp = seasonChange.delta_exp
    self.seasonExpDetail = seasonChange.add_exps
    if self.preSeasonLevel ~= 0 then
      self.Events.evtSeasonLevelUpdate:Invoke(self.seasonLevel, self.preSeasonLevel, true)
      self.Events.evtRoleDataChange:Invoke()
    end
  elseif ntf.source == ExpNtfChangeSource.account then
    self.preAccountLevel = self.accountLevel
    self.preAccountExp = self.accountExp
    self.preAccountRelativeExp = self.accountRelativeExp
    self.preAccountDisExp = self.accountNextLevelExp
    local accountChange = ntf.account_change
    self.accountLevel = accountChange.level
    LogAnalysisTool.SetPlayerInfoLevel(self.accountLevel)
    self.accountExp = accountChange.relative_exp
    self.accountRelativeExp = accountChange.relative_exp
    self.accountNextLevelExp = accountChange.next_level_exp
    self.accountDeltaExp = accountChange.add_exp
    if self.preAccountLevel ~= 0 then
      self.Events.evtAccountLevelUpdate:Invoke(self.accountLevel, self.preAccountLevel)
    end
  end
end

-- Original source @RoleInfoServer.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchServerData]
RoleInfoServer.FetchServerData = function(self)
end

-- Original source @RoleInfoServer.lua, lines 287-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnLoadingLogin2Frontend]
RoleInfoServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  logerror("RoleInfoServer:OnLoadingLogin2Frontend  ddh ")
  self:FetchAllRoleInfoData()
end

-- Original source @RoleInfoServer.lua, lines 292-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnLoadingGame2Frontend]
RoleInfoServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  logerror("RoleInfoServer:OnLoadingGame2Frontend  ddh ")
  self:FetchAllRoleInfoData()
end

-- Original source @RoleInfoServer.lua, lines 298-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnLoadingFrontend2Game]
RoleInfoServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  self.accountUnlockItems = {}
  self.AvatarTbl = {}
  self.MilitaryTbl = {}
  self.TitleTbl = {}
  self.HonorMarkMap = {}
  self._BadgeShowTbl = {}
end

-- Original source @RoleInfoServer.lua, lines 308-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnGameFlowChangeEnter]
RoleInfoServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.ModeHall or Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Lobby or gameFlowType == EGameFlowStageType.LobbyBHD then
    self:FetchAllRoleInfo()
  end
end

-- Original source @RoleInfoServer.lua, lines 316-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnPostRestartSystem]
RoleInfoServer.OnPostRestartSystem = function(self)
  logerror("RoleInfoServer:OnPostRestartSystem  ddh ")
  self:FetchAllRoleInfoData()
end

-- Original source @RoleInfoServer.lua, lines 321-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchAllRoleInfoData]
RoleInfoServer.FetchAllRoleInfoData = function(self)
  self:FetchAllRoleInfo()
  self:FetchAllRoleQualityCard()
  self:FetchAllRoleQualityConfig()
  self:FetchAllAttributeConfig()
  self:FetchRaidGameMapDataInit()
  self:FetchSelfRoleInfo()
  self:FetchAccountUnlockItems()
  self:FetchCollectionUnlockAvatars()
  self:FetchGetSelfBadgeShow()
  self:FetchAllMatchInfo()
  self:FetchReputationRankAward()
  self:ReqPlayerBasicInfo()
end

-- Original source @RoleInfoServer.lua, lines 338-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnDestoryServer]
RoleInfoServer.OnDestoryServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  self:RemoveAllLuaEvent()
end

-- Original source @RoleInfoServer.lua, lines 344-435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchAllRoleInfo]
RoleInfoServer.FetchAllRoleInfo = function(self)
  logerror("RoleInfoServer seasonLevel FetchAllRoleInfo")
  local req = pb.CSAccountGetPlayerProfileReq:New()
  req.client_flag = 0
  req:Request(function(res)
    if res.result == 0 then
      self.Events.evtSeasonLevelUpdate:Invoke(res.level, self.seasonLevel, false)
      logerror("RoleInfoServer seasonLevel =", res.level)
      self.seasonLevel = res.level
      self.seasonExp = res.exp
      self.seasonNextExp = res.next_level_exp
      self.tickCount = res.tick_count
      self.nickName = res.nick_name
      self.roll_battlepass_level = res.roll_battlepass_level or 0
      if IsBuildRegionCN() then
        self.picUrl = res.pic_url ~= "" and res.pic_url or Server.SDKInfoServer:GetPictureUrl()
      else
        self.picUrl = res.pic_url
      end
      self.gender = res.gender
      self.headFrame = res.head_frame
      self.registerTime = res.register_time
      self.playerId = Server.AccountServer:GetPlayerId()
      self.praisedNum = res.praised_num
      self.accountExp = res.account_exp
      logerror("RoleInfoServer accountLevel =", res.account_level)
      self.accountLevel = res.account_level
      self.accountNextExp = res.account_next_level_exp
      self:_CachePreLevelMsg()
      self.accountRelativeExp = res.account_exp
      self.militaryId = res.military_tag
      self.titleId = res.title or 0
      self.honorMarkId = res.honor_mark or 0
      self.titleAdcode = res.rank_title_adcode or 0
      self.titleRankNo = res.rank_title_rank_no or 0
      self.used_rename_card = res.used_rename_card
      self.rename_cd_time = res.rename_cd_time
      self.netbarPriv = res.netbar_priv
      self.stuPriv = res.stu_priv
      self.game_center = res.game_center
      self.cross_plat_play_type = res.cross_plat_play_type
      if IsConsole() then
        self:SetCrossplayTypeSetting(self.cross_plat_play_type)
        local bServerEnabled = self.cross_plat_play_type == EPlatformCrossPlayType.Enabled_WithPC or self.cross_plat_play_type == EPlatformCrossPlayType.Enabled_WithConsole
        if IsXboxSeries() and Server.PlatformPrivilegeServer._hasCheckedPlatformPrivileges then
          local bPlatformEnabled = Server.PlatformPrivilegeServer.hasCrossPlayPrivilege
          if not bPlatformEnabled and bServerEnabled then
            self:ReqSetCrossplay_V2(EPlatformCrossPlayType.Disabled)
          end
        end
        if IsPS5Family() then
          DFMOnlineIdentityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.CrossPlatform, bServerEnabled)
        end
      end
      self.return_user_tag = res.return_user_tag
      self.return_user_expire_time = res.return_user_expire_time
      self.bhd_is_purchased = res.bhd_is_purchased
      self.is_extreme_black = res.is_extreme_black
      self.extreme_black_end_time = res.extreme_black_end_time
      self.Events.evtRefreshRoleInfoPanel:Invoke(res)
      LogAnalysisTool.SetPlayerInfoLevel(self.accountLevel)
      self.Events.evtRoleNetbarStateChanged:Invoke(self.netbarPriv)
    else
      logerror("CSAccountGetPlayerProfileReq fail res.result =", res.result)
    end
    self.Events.evtRefreshRoleInfoTab:Invoke()
  end, {bNeedResendAfterReconnected = true})
end

-- Original source @RoleInfoServer.lua, lines 438-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchBHDPurchasedSign]
RoleInfoServer.FetchBHDPurchasedSign = function(self)
  local req = pb.CSAccountGetPlayerProfileReq:New()
  req:Request(function(res)
    if res.result == 0 and self.bhd_is_purchased ~= res.bhd_is_purchased then
      self.Events.evtBHDPurchasedSignUpdate:Invoke(res.bhd_is_purchased)
      self.bhd_is_purchased = res.bhd_is_purchased
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 453-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetReNameCardInfo]
RoleInfoServer.GetReNameCardInfo = function(self)
  local list = {
    used_rename_card = self.used_rename_card,
    rename_cd_time = self.rename_cd_time
  }
  return list
end

-- Original source @RoleInfoServer.lua, lines 461-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:_CachePreLevelMsg]
RoleInfoServer.CachePreLevelMsg = function(self)
  if not self.preAccountLevel then
    self.preAccountLevel = self.accountLevel
    self.preAccountExp = self.accountExp
    self.preAccountRelativeExp = self.accountRelativeExp
  end
end

-- Original source @RoleInfoServer.lua, lines 469-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:ReSetAccountLevelInfo]
RoleInfoServer.ReSetAccountLevelInfo = function(self)
  self.preAccountLevel = self.accountLevel
  self.preAccountExp = self.accountExp
  self.preAccountRelativeExp = self.accountRelativeExp
  self.preAccountDisExp = self.accountNextLevelExp
end

-- Original source @RoleInfoServer.lua, lines 476-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SetMilitaryId]
RoleInfoServer.SetMilitaryId = function(self, militaryId)
  local req = pb.CSPlayerUpdateMilitaryTagReq:New()
  req.military_tag = militaryId
  req:Request(function(res)
    if res.result == 0 then
      self.militaryId = militaryId
      self.Events.evtMilitaryChange:Invoke(militaryId)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 489-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SetTitleId]
RoleInfoServer.SetTitleId = function(self, titleId)
  local req = pb.CSPlayerUpdateTitleReq:New()
  req.title = titleId
  req:Request(function(res)
    if res.result == 0 then
      self.titleId = titleId
      local titleInfo = self.id2SocialInfo[titleId]
      if titleInfo then
        self.titleAdcode = titleInfo.AdCode
        self.titleRankNo = titleInfo.RankNo
        self.roll_battlepass_level = titleInfo.BattlePassLevel
      else
        logerror("RoleInfoServer:SetTitleId titleInfo is nil", titleId)
      end
      self.Events.evtTitleChange:Invoke(titleId)
    else
      logerror("RoleInfoServer:SetTitleId fail res.result =", res.result)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 515-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SetHonorMarkId]
RoleInfoServer.SetHonorMarkId = function(self, honorMarkId)
  local req = pb.CSPlayerUpdateHonorMarkReq:New()
  req.honor_mark = honorMarkId
  req:Request(function(res)
    if res.result == 0 then
      self.honorMarkId = honorMarkId
      self.Events.evtHonorMarkChange:Invoke(honorMarkId)
    else
      logerror("RoleInfoServer:SetHonorMarkId fail res.result =", res.result)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 530-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:_OnCollectionPropChangeNtf]
RoleInfoServer.OnCollectionPropChangeNtf = function(self, ntf)
  if ntf.data_change and #ntf.data_change > 0 then
    for _, propChange in ipairs(ntf.data_change) do
      local prop = propChange.prop
      if prop and self.SocialTables[prop.id] then
        self:FetchCollectionUnlockAvatars()
        return
      end
    end
  end
end

-- Original source @RoleInfoServer.lua, lines 546-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchCollectionUnlockAvatars]
RoleInfoServer.FetchCollectionUnlockAvatars = function(self, onSuccess)
  loginfo("RoleInfoServer:FetchCollectionUnlockAvatars")
  local req = pb.CSCollectionUnlockAvatarsReq:New()
  req:Request(function(res)
    if res.result == 0 then
      loginfo("RoleInfoServer:FetchCollectionUnlockAvatars OnRes")
      self.id2SocialInfo = self.id2SocialInfo or {}
      local socialInfoPool = self.id2SocialInfo
      self.AvatarTbl = self.AvatarTbl or {}
      self.MilitaryTbl = self.MilitaryTbl or {}
      self.TitleTbl = self.TitleTbl or {}
      self.HonorMarkMap = self.HonorMarkMap or {}
      for i = #self.AvatarTbl, 1, -1 do
        self.AvatarTbl[i] = nil
      end
      for i = #self.MilitaryTbl, 1, -1 do
        self.MilitaryTbl[i] = nil
      end
      for i = #self.TitleTbl, 1, -1 do
        self.TitleTbl[i] = nil
      end
      for i = #self.HonorMarkMap, 1, -1 do
        self.HonorMarkMap[i] = nil
      end
      local lockTbl = {}
      local limitTbl = {}
      local ShowTimeTable = {}
      local rankTitleInfoTbl = {}
      local battlePassLevelTbl = {}
      local usedIds = {}
      for _, value in pairs(SocialType) do
        self._socialTypeRedPoint[value] = {}
      end
      for _, info in ipairs(res.props) do
        lockTbl[info.id] = true
      end
      for _, info in ipairs(res.limit_social_props) do
        limitTbl[info.prop_id] = info
      end
      for _, info in ipairs(res.show_time_info) do
        ShowTimeTable[info.prop_id] = info
      end
      for _, info in ipairs(res.rank_title_info) do
        rankTitleInfoTbl[info.prop_id] = info
      end
      for _, info in ipairs(res.roll_bp_title_info) do
        battlePassLevelTbl[info.prop_id] = info
      end
      for i, info in pairs(self.SocialTables) do
        local avatarId = info.AvatarID
        local SocialInfo = socialInfoPool[avatarId]
        if not SocialInfo then
          SocialInfo = {}
          socialInfoPool[avatarId] = SocialInfo
        end
        SocialInfo.AvatarType = info.AvatarType
        SocialInfo.Islock = lockTbl[avatarId] and true or false
        SocialInfo.AvatarID = avatarId
        SocialInfo.AvatarDescription = info.AvatarDescription
        SocialInfo.ResourceName = info.ResourceName
        SocialInfo.OpenCollection = info.OpenCollection
        SocialInfo.AvatarName = info.AvatarName
        SocialInfo.OptionalResourceNames = info.OptionalResourceNames
        SocialInfo.DisplayResource = info.DisplayResource
        SocialInfo.JumpID = info.JumpID
        SocialInfo.JumpIDMP = info.JumpIDMP
        SocialInfo.ButtonDesc = info.ButtonDesc
        SocialInfo.ButtonDescMP = info.ButtonDescMP
        SocialInfo.ShopId = info.ShopId
        SocialInfo.OrderWeight = info.OrderWeight
        SocialInfo.UnlockPopType = info.UnlockPopType
        SocialInfo.SocialType = LimitSocialTypeDef.NONE
        SocialInfo.StartTime = 0
        SocialInfo.EndTime = 0
        SocialInfo.AdCode = nil
        SocialInfo.RankNo = nil
        SocialInfo.battlePassLevel = nil
        if limitTbl[avatarId] then
          SocialInfo.SocialType = limitTbl[avatarId].type
          SocialInfo.StartTime = limitTbl[avatarId].effective_start_time
          SocialInfo.EndTime = limitTbl[avatarId].expired_time
        end
        if rankTitleInfoTbl[avatarId] then
          SocialInfo.AdCode = rankTitleInfoTbl[avatarId].adcode
          SocialInfo.RankNo = rankTitleInfoTbl[avatarId].rank_no
        end
        if battlePassLevelTbl[avatarId] then
          SocialInfo.battlePassLevel = battlePassLevelTbl[avatarId].roll_battlepass_level
        end
        local bCollectionOpen = info.OpenCollection == 1
        local bLocked = SocialInfo.Islock == true
        local bHasResource = info.DisplayResource ~= 0
        local bTimeOk = not ShowTimeTable[avatarId] or self:_CheckTimeCanShow(ShowTimeTable[avatarId])
        local bValid = bCollectionOpen and (bLocked or bHasResource and bTimeOk)
        if bValid then
          table.insert(self:GetSocialDataTbl(info.AvatarType), SocialInfo)
          usedIds[avatarId] = true
        end
      end
      for id in pairs(socialInfoPool) do
        if not usedIds[id] then
          socialInfoPool[id] = nil
        end
      end
      for _, type in pairs(SocialType) do
        self:SortSocialTbl(self:GetSocialDataTbl(type), type)
      end
      self:RefreshSocialReddotData(res.redpoint_list)
      if onSuccess and type(onSuccess) == "function" then
        onSuccess()
      end
      self.Events.evtGetSocialAvatarDataEnd:Invoke()
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 680-690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSocialDataTbl]
RoleInfoServer.GetSocialDataTbl = function(self, socialType)
  if socialType == SocialType.Avatar then
    return self.AvatarTbl
  elseif socialType == SocialType.Military then
    return self.MilitaryTbl
  elseif socialType == SocialType.Title then
    return self.TitleTbl
  elseif socialType == SocialType.HonorMark then
    return self.HonorMarkMap
  end
end

-- Original source @RoleInfoServer.lua, lines 692-713.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:_CheckTimeCanShow]
RoleInfoServer.CheckTimeCanShow = function(self, timeInfo)
  local NowTime = Facade.ClockManager:GetServerTimestamp()
  if timeInfo.start_time > 0 and 0 < timeInfo.end_time then
    if NowTime > timeInfo.start_time and NowTime < timeInfo.end_time then
      return true
    else
      return false
    end
  elseif timeInfo.start_time > 0 then
    if NowTime > timeInfo.start_time then
      return true
    else
      return false
    end
  elseif 0 < timeInfo.end_time then
    if NowTime < timeInfo.end_time then
      return true
    else
      return false
    end
  end
end

-- Original source @RoleInfoServer.lua, lines 715-735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SortSocialTbl]
RoleInfoServer.SortSocialTbl = function(self, socialTbl, type)
  table.sort(socialTbl, function(a, b)
    local a1 = a.Islock and 1 or 0
    local b1 = b.Islock and 1 or 0
    if a1 ~= b1 then
      return a1 > b1
    end
    if type == SocialType.Title or type == SocialType.HonorMark then
      if a.OrderWeight ~= nil and b.OrderWeight ~= nil then
        if a.OrderWeight == b.OrderWeight then
          return a.AvatarID > b.AvatarID
        else
          return a.OrderWeight > b.OrderWeight
        end
      end
    else
      return a.AvatarID < b.AvatarID
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 737-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchCollectionRedPoint]
RoleInfoServer.FetchCollectionRedPoint = function(self)
  loginfo("RoleInfoServer:FetchCollectionUnlockAvatars")
  local req = pb.CSCollectionUnlockAvatarsReq:New()
  req:Request(function(res)
    if res.result == 0 then
      self:RefreshSocialReddotData(res.redpoint_list)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 749-766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:RefreshSocialReddotData]
RoleInfoServer.RefreshSocialReddotData = function(self, reddotList)
  self._socialRedPoint = {}
  self._socialTypeRedPoint = {}
  self._socialReddotHash = {}
  for _, value in pairs(SocialType) do
    self._socialTypeRedPoint[value] = {}
  end
  if 0 < #reddotList then
    self._socialRedPoint = reddotList
    for _, info in ipairs(reddotList) do
      if self.SocialTables[info.prop_id] and 0 < info.num then
        table.insert(self._socialTypeRedPoint[self.SocialTables[info.prop_id].AvatarType], info)
        self._socialReddotHash[info.prop_id] = info
      end
    end
  end
  self.Events.evtSocialAvatarChange:Invoke()
end

-- Original source @RoleInfoServer.lua, lines 768-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:UpdateRedDot]
RoleInfoServer.UpdateRedDot = function(self, items)
  local function fOnCSCollectionUpdateRedDotRes(res)
    if res.result == 0 then
      self:FetchCollectionRedPoint()
    end
  end

  local req = pb.CSCollectionUpdateRedPointReq:New()
  local props = {}
  for key, item in pairs(items) do
    table.insert(props, {
      id = item.prop_id,
      gid = item.prop_gid
    })
  end
  loginfo("RoleInfoServer:UpdateRedDot")
  req.props = props
  req:Request(fOnCSCollectionUpdateRedDotRes, {bEnableHighFrequency = true})
  return true
end

-- Original source @RoleInfoServer.lua, lines 788-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSocialRedPoint]
RoleInfoServer.GetSocialRedPoint = function(self)
  return self._socialRedPoint
end

-- Original source @RoleInfoServer.lua, lines 792-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSocialTypeRedPoint]
RoleInfoServer.GetSocialTypeRedPoint = function(self, socialType)
  return self._socialTypeRedPoint[socialType]
end

-- Original source @RoleInfoServer.lua, lines 796-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSocialReddotHash]
RoleInfoServer.GetSocialReddotHash = function(self)
  return self._socialReddotHash
end

-- Original source @RoleInfoServer.lua, lines 802-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:ClearSocialRedDot]
RoleInfoServer.ClearSocialRedDot = function(self, avatarIDs)
  if not self._socialReddotHash or not avatarIDs then
    return
  end
  local redDotInfos = {}
  for _, avatarID in ipairs(avatarIDs) do
    local redDotInfo = self._socialReddotHash[avatarID]
    if redDotInfo then
      table.insert(redDotInfos, redDotInfo)
    end
  end
  loginfo("RoleInfoServer:ClearSocialRedDot", table.concat(avatarIDs, "|"), #redDotInfos)
  if 0 < #redDotInfos then
    self:UpdateRedDot(redDotInfos)
  end
end

-- Original source @RoleInfoServer.lua, lines 819-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetAvatarTbl]
RoleInfoServer.GetAvatarTbl = function(self)
  return self.AvatarTbl
end

-- Original source @RoleInfoServer.lua, lines 823-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetMilitaryTbl]
RoleInfoServer.GetMilitaryTbl = function(self)
  return self.MilitaryTbl
end

-- Original source @RoleInfoServer.lua, lines 827-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetTitleTbl]
RoleInfoServer.GetTitleTbl = function(self)
  return self.TitleTbl
end

-- Original source @RoleInfoServer.lua, lines 831-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetHonorMarkTbl]
RoleInfoServer.GetHonorMarkTbl = function(self)
  return self.HonorMarkMap
end

-- Original source @RoleInfoServer.lua, lines 835-837.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SetPicUrl]
RoleInfoServer.SetPicUrl = function(self, url)
  self.picUrl = url
end

-- Original source @RoleInfoServer.lua, lines 839-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchRoleInfoByPlayerId]
RoleInfoServer.FetchRoleInfoByPlayerId = function(self, playerId)
  playerId = setdefault(playerId, Server.AccountServer:GetPlayerId())
  local req = pb.CSAccountGetPlayerProfileReq:New()
  req.client_flag = 0
  req.player_id = playerId
  logerror("ddh RoleInfoServer:FetchRoleInfoByPlayerId", playerId)
  req:Request(function(res)
    logerror("ddh RoleInfoServer:FetchRoleInfoByPlayerId result", res.result)
    if res.result == 0 then
      if playerId == Server.AccountServer:GetPlayerId() then
        self.militaryId = res.military_tag
        self.picUrl = res.pic_url
        self.titleId = res.title or 0
        self.honorMarkId = res.honor_mark or 0
      end
      self.green_mark_status = res.green_mark_status
      self.Events.evtRefreshRoleInfoPanel:Invoke(res)
    elseif res.result == 15109 then
      self.Events.evtPlayerDeregister:Invoke()
    end
  end, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 871-884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchSelfRoleInfo]
RoleInfoServer.FetchSelfRoleInfo = function(self, playerId)
  playerId = setdefault(playerId, Server.AccountServer:GetPlayerId())
  local req = pb.CSAccountGetPlayerProfileReq:New()
  req.client_flag = 0
  req:Request(function(res)
    if res.result == 0 then
      self.selfSeasonLevel = res.level
    else
      logerror("CSAccountGetPlayerProfileReq fail res.result =", res.result)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 886-888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSeasonLevel]
RoleInfoServer.GetSeasonLevel = function(self)
  return self.selfSeasonLevel
end

-- Original source @RoleInfoServer.lua, lines 890-913.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchSolSeasonTotalDataByMatchInfo]
RoleInfoServer.FetchSolSeasonTotalDataByMatchInfo = function(self, mode, playerId, isCareer)
  isCareer = setdefault(isCareer, false)
  local req = pb.CSSeasonGetTotalDataReq:New()
  req.mode = mode
  req.player_id = playerId
  req.is_career = isCareer
  req:Request(function(res)
    if res.result == 0 and res.sol_data then
      local solData = res.sol_data
      self.solTotalFight = solData.total_fight
      self.solTotalEscape = solData.total_escape
      self.solTotalGameTime = solData.total_game_time
      self.solTotalKill = solData.total_kill
      self.solTotalKilled = solData.total_killed
      self.solHelpMoneyCount = solData.carry_teammate_assets
      self.solTotalPrice = solData.total_price
      self.solTotalMiss = solData.total_miss
      self.Events.evtRefreshSolDate:Invoke(res.sol_data)
    end
  end, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 915-942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchMPSeasonTotalDataByMatchInfo]
RoleInfoServer.FetchMPSeasonTotalDataByMatchInfo = function(self, mode, playerId, callback, isCareer)
  isCareer = setdefault(isCareer, false)
  local req = pb.CSSeasonGetTotalDataReq:New()
  req.mode = mode
  req.player_id = playerId
  req.is_career = isCareer
  req:Request(function(res)
    if res.result == 0 and res.mp_data then
      local mpData = res.mp_data
      self.mpTotalFight = mpData.total_fight
      self.mpTotalWin = mpData.total_win
      self.mpTotalKill = mpData.total_kill
      self.mpTotalMvp = mpData.total_mvp
      self.mpTotalKilled = mpData.total_killed
      self.mpTotalTime = mpData.total_game_time
      self.Events.evtRefreshMPDate:Invoke(res.mp_data)
    end
    if callback then
      callback(res.result)
    end
  end, {
    bNeedResendAfterReconnected = true,
    iDefaultSendNum = 100,
    bEnableHighFrequency = true
  })
end

-- Original source @RoleInfoServer.lua, lines 944-960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchSolRecord]
RoleInfoServer.FetchSolRecord = function(self, playerId, page)
  local req = pb.CSSeasonGetRecordListReq:New()
  req.mode = {}
  req.mode.game_mode = MatchGameMode.WorldGameMode
  loginfo("RoleInfoServer:FetchSolRecord" .. playerId)
  req.player_id = playerId
  req.page = 0
  req.num = 50
  req:Request(function(res)
    if res.result == 0 then
      self.Events.evtRefreshSolRecord:Invoke(res.record_list, res.is_hidden)
    end
  end, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 962-982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchRaidRecord]
RoleInfoServer.FetchRaidRecord = function(self, playerId, page)
  local req = pb.CSSeasonGetRecordListReq:New()
  req.mode = {
    game_mode = MatchGameMode.WorldGameMode,
    game_rule = MatchGameRule.RaidGameRule
  }
  req.player_id = playerId
  req.page = 1
  req.num = 50
  req:Request(function(res)
    if res.result == 0 then
      self.raidRecordList = res.record_list
      self.raidPage = res.page
      self.raidNum = res.num
      self.raidMaxPage = res.max_page
      self.Events.evtRefreshRaidRecord:Invoke()
    end
  end, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 984-999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchMPRecord]
RoleInfoServer.FetchMPRecord = function(self, playerId, page)
  local req = pb.CSSeasonGetRecordListReq:New()
  req.mode = {
    game_mode = MatchGameMode.TDMGameMode
  }
  req.player_id = playerId
  req.page = 1
  req.num = 50
  req:Request(function(res)
    if res.result == 0 then
      self.Events.evtRefreshMPRecord:Invoke(res.record_list, res.is_hidden)
    end
  end, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1001-1013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchRaidGameMapDataInit]
RoleInfoServer.FetchRaidGameMapDataInit = function(self)
  local req = pb.CSSeasonRaidMapListReq:New()
  req:Request(function(res)
    if res.result == 0 then
      self.mapInfo = {}
      for _, map in ipairs(res.maps) do
        table.insert(self.mapInfo, map)
      end
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1015-1034.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchSeasonTotalData]
RoleInfoServer.FetchSeasonTotalData = function(self)
  local req = pb.CSSeasonGetTotalDataReq:New()
  req:Request(function(res)
    if res.result == 0 then
      if res.sol_data then
        self.solTotalFight = res.sol_data.total_fight
      end
      self.totalFight = res.total_fight
      self.kd = res.kd - res.kd % 0.01
      self.totalEscape = res.total_escaped
      self.avgSurvivalTime = res.avg_survival_time
      self.totalGameTime = res.total_game_time
    else
      logerror("CSSeasonGetTotalDataReq fail res.result =", res.result)
    end
    self.Events.evtRefreshSeasonGetTotalData:Invoke()
  end)
end

-- Original source @RoleInfoServer.lua, lines 1037-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchSolSeasonDetailData]
RoleInfoServer.FetchSolSeasonDetailData = function(self, playerId, season, isRank, delayCall)
  local req = pb.CSSeasonGetDetailDataReq:New()
  local mode = {
    game_mode = MatchGameMode.WorldGameMode,
    game_rule = MatchGameRule.SOLGameRule
  }
  req.mode = mode
  req.player_id = playerId
  req.season_no = season
  req.is_rank = isRank
  req:Request(function(res)
    if (res.result == 0 or res.result == 137030) and delayCall then
      delayCall(res.sol_data)
    end
  end, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RoleInfoServer.lua, lines 1059-1080.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchMPSeasonDetailData]
RoleInfoServer.FetchMPSeasonDetailData = function(self, playerId, season, isRank, is_victory_unite, is_victory_unite_commander, delayCall)
  local req = pb.CSSeasonGetDetailDataReq:New()
  local mode = {
    game_mode = MatchGameMode.TDMGameMode
  }
  req.mode = mode
  req.player_id = playerId
  req.season_no = season
  req.is_rank = isRank
  req.is_victory_unite = is_victory_unite
  req.is_victory_unite_commander = is_victory_unite_commander
  req:Request(function(res)
    if (res.result == 0 or res.result == 137030) and delayCall then
      delayCall(res.mp_data)
    end
  end, {bEnableHighFrequency = true, bNeedResendAfterReconnected = true})
end

-- Original source @RoleInfoServer.lua, lines 1085-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSolRecordKillList]
RoleInfoServer.GetSolRecordKillList = function(self, playerId, roomId, callback)
  local req = pb.CSSeasonGetMatchKillDataReq:New()
  req.player_id = playerId
  req.room_id = roomId
  req:Request(function(res)
    if res.result == 0 and callback then
      callback(res.kill_array)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1101-1114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSolRecordDamageData]
RoleInfoServer.GetSolRecordDamageData = function(self, playerId, roomId, callback)
  local req = pb.CSSeasonGetMatchDeathHurtDataReq:New()
  req.player_id = playerId
  req.room_id = roomId
  req:Request(function(res)
    if res.result == 0 and callback then
      callback(res.death_hurt_data)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1117-1130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSolRewardData]
RoleInfoServer.GetSolRewardData = function(self, playerId, roomId, callback)
  local req = pb.CSSeasonGetMatchGainedDataReq:New()
  req.player_id = playerId
  req.room_id = roomId
  req:Request(function(res)
    if res.result == 0 and callback then
      callback(res)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1141-1157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchAllRoleQualityCard]
RoleInfoServer.FetchAllRoleQualityCard = function(self)
  local req = pb.CSAttrGetAllQualityReq:New()
  req:Request(function(res)
    if res.result == 0 then
      if res.all_quality then
        self.qualityCardList = res.all_quality
        self.Events.evtRoleQualityUpdate:Invoke()
        self.Events.evtRefreshRoleQualityCardTab:Invoke()
      end
    else
      logerror("CSAttrGetQualityCardBatchReq fail res.result =", res.result)
    end
  end, {bNeedResendAfterReconnected = true})
end

-- Original source @RoleInfoServer.lua, lines 1159-1182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnAttrQualityValueChangeNtf]
RoleInfoServer.OnAttrQualityValueChangeNtf = function(self, ntf)
  if ntf.change_list then
    local mapPid2LvChange = {}
    local bLvUp = false
    for k, v in ipairs(ntf.change_list) do
      local qualityData = self:GetRoleQualityDataByCardId(v.quality_id)
      qualityData.old_level = qualityData.level or v.old_rep_lvl or 1
      qualityData.level = v.new_rep_lvl
      qualityData.quality_value = v.new_rep_val
      if v.new_rep_lvl > v.old_rep_lvl then
        mapPid2LvChange[v.quality_id] = {
          newLv = v.new_rep_lvl,
          oldLv = v.old_rep_lvl
        }
        bLvUp = true
      end
    end
    if bLvUp then
      self.Events.evtPrestigeLvUpgraded:Invoke(mapPid2LvChange)
    end
    self.Events.evtRoleQualityUpdate:Invoke()
    self.Events.evtRefreshRoleQualityCardTab:Invoke()
  end
end

-- Original source @RoleInfoServer.lua, lines 1193-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchAllRoleQualityConfig]
RoleInfoServer.FetchAllRoleQualityConfig = function(self)
  local req = pb.CSGetRoleQualityConfigReq:New()
  req:Request(function(res)
    if res.result == 0 then
      if res.configs then
        self.qualityConfigs = res.configs
        local tab = self.Tables.cardTable
        for idx, qualityConfig in ipairs(self.qualityConfigs) do
          local row = tab[qualityConfig.quality_id]
          qualityConfig.name = row.Name or ""
          qualityConfig.img_path = row.ImgPath
          qualityConfig.sprite_path = row.SpritePath
          for i, usageConfig in ipairs(qualityConfig.quality_usages) do
            usageConfig.desc = row["UsageList" .. i .. "Desc"] or ""
          end
        end
        xxww_("FetchAllRoleQualityConfig res.configs", #res.configs)
        self.Events.evtRoleQualityConfigFetched:Invoke(res.configs)
      end
    else
      logerror("CSAttrGetQualityCardBatchReq fail res.result =", res.result)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1222-1242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchAllAttributeConfig]
RoleInfoServer.FetchAllAttributeConfig = function(self)
  local req = pb.CSAttributeGetConfigReq:New()
  req:Request(function(res)
    if res.result == 0 then
      if res.load_configs then
        self.loadConfigs = res.load_configs
      end
      if res.rep_level_configs then
        self.repLevelConfigs = res.rep_level_configs
        self.Events.evtAttributeConfigFetched:Invoke()
      end
    else
      logerror("FetchAllAttributeConfig fail res.result =", res.result)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1244-1261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchRecordList]
RoleInfoServer.FetchRecordList__L1244_1261 = function(self)
  local req = pb.CSSeasonGetRecordListReq:New()
  req.page = 1
  req.num = 20
  req:Request(function(res)
    if res.result == 0 then
      if res.record_list then
        self.recordList = res.record_list
        xxww_(" RoleInfoServer:FetchRecordList #self.recordList ", #res.record_list)
      end
    else
      logerror("CSSeasonGetRecordListReq fail res.result =", res.result)
    end
    self.Events.evtRefreshRecordListTab:Invoke()
  end)
end

-- Original source @RoleInfoServer.lua, lines 1263-1283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchSingleHistoryData]
RoleInfoServer.FetchSingleHistoryData = function(self, key, matchMode, isShowTeam, playerId, cb)
  isShowTeam = setdefault(isShowTeam, false)
  local req = pb.CSSeasonGetRecordReq:New()
  req.key = key
  req.mode = matchMode
  req.show_teammates_only = isShowTeam
  req.show_player_id = playerId
  req:Request(function(res)
    if cb then
      cb(res)
    end
    if res.result == 0 then
      self.Events.evtRefreshDetailRecord:Invoke(res.player_record, res.game_result, res.client_group)
    elseif res.result == Err.SeasonPeakMatchNotSettled then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.PeakRankMatchInProgressTip)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1285-1298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchMatchScoreData]
RoleInfoServer.FetchMatchScoreData = function(self, playerid, roomId, callback)
  local req = pb.CSSeasonGetMatchScoreDataReq:New()
  req.player_id = playerid
  req.room_id = roomId
  req:Request(function(res)
    if res.result == 0 and callback then
      callback(res)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1300-1313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchMpDetailRecordData]
RoleInfoServer.FetchMpDetailRecordData = function(self, key, matchInfo, playerId)
  local req = pb.CSSeasonGetRecordReq:New()
  req.key = key
  req.mode = matchInfo
  req.show_teammates_only = true
  req.show_player_id = playerId
  req:Request(function(res)
    if res.result == 0 then
      self.Events.evtRefreshMPDetailRecord:Invoke(res.player_record, res.game_result)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1316-1325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetRoleQualityDataByCardId]
RoleInfoServer.GetRoleQualityDataByCardId = function(self, cardId)
  if self.qualityCardList then
    for idx, v in ipairs(self.qualityCardList) do
      if v.card_id == tonumber(cardId) then
        return v
      end
    end
    return {}
  end
end

-- Original source @RoleInfoServer.lua, lines 1328-1337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetRoleQualityConfigByCardId]
RoleInfoServer.GetRoleQualityConfigByCardId = function(self, cardId)
  if self.qualityConfigs then
    for idx, v in ipairs(self.qualityConfigs) do
      if v.quality_id == tonumber(cardId) then
        return v
      end
    end
  end
  return {}
end

-- Original source @RoleInfoServer.lua, lines 1339-1348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetAttrbuteLevelConfigByLevel]
RoleInfoServer.GetAttrbuteLevelConfigByLevel = function(self, level)
  if self.repLevelConfigs then
    for idx, v in ipairs(self.repLevelConfigs) do
      if v.level == tonumber(level) then
        return v
      end
    end
  end
  return {}
end

-- Original source @RoleInfoServer.lua, lines 1350-1360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetPrestigeNameById]
RoleInfoServer.GetPrestigeNameById = function(self, cardId)
  local name = ""
  if self.Tables.cardTable then
    for i, row in pairs(self.Tables.cardTable) do
      if row.QualityID == cardId then
        name = row.Name
      end
    end
  end
  return name
end

-- Original source @RoleInfoServer.lua, lines 1362-1365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetCardCurValueById]
RoleInfoServer.GetCardCurValueById = function(self, cardId)
  local prestigeData = self:GetRoleQualityDataByCardId(cardId)
  return prestigeData.quality_value
end

-- Original source @RoleInfoServer.lua, lines 1367-1384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetPrestigeCurValueAndScoreById]
RoleInfoServer.GetPrestigeCurValueAndScoreById = function(self, cardId)
  local prestigeData = self:GetRoleQualityDataByCardId(cardId)
  local curValue = prestigeData.quality_value
  local curLevelConfig = self:GetAttrbuteLevelConfigByLevel(prestigeData.level)
  local curScore = curLevelConfig.score and curLevelConfig.score or curValue
  prestigeData.level = prestigeData.level or 1
  if prestigeData.level > 1 then
    local addUpValue = self:GetPrestigeAddUpValueByLevel(prestigeData.level - 1)
    curValue = curValue - addUpValue
  end
  if curScore < curValue then
    logwarning("RoleInfoServer:GetPrestigeCurValueAndScoreById(cardId) curValue > curScore 请检查", curValue, curScore)
  end
  curScore = math.clamp(curScore, 0, curScore)
  curValue = math.clamp(curValue, 0, curScore)
  return curValue, curScore
end

-- Original source @RoleInfoServer.lua, lines 1386-1388.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetPrestigeMaxLv]
RoleInfoServer.GetPrestigeMaxLv = function(self)
  return #self.repLevelConfigs
end

-- Original source @RoleInfoServer.lua, lines 1390-1400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetPrestigeAddUpValueByLevel]
RoleInfoServer.GetPrestigeAddUpValueByLevel = function(self, level)
  local addUpValue = 0
  if self.repLevelConfigs then
    for idx, v in ipairs(self.repLevelConfigs) do
      if v.level <= tonumber(level) then
        addUpValue = addUpValue + v.score
      end
    end
  end
  return addUpValue
end

-- Original source @RoleInfoServer.lua, lines 1402-1410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetMapPid2CurPrestigeLv]
RoleInfoServer.GetMapPid2CurPrestigeLv = function(self)
  local mapPid2PrestigeLv = {}
  if self.qualityCardList then
    for idx, v in ipairs(self.qualityCardList) do
      mapPid2PrestigeLv[v.card_id] = v.level
    end
  end
  return mapPid2PrestigeLv
end

-- Original source @RoleInfoServer.lua, lines 1412-1422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetPlayerCardById]
RoleInfoServer.GetPlayerCardById = function(self, playerId)
  local req = pb.CSFriendGetFriendCardReq:New()
  req.player_id = playerId
  req:Request(function(res)
    if res.result == 0 then
      self.Events.evtRefreshPlayerCard:Invoke(res.info)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1424-1434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SetPlayerCard]
RoleInfoServer.SetPlayerCard = function(self, playerId, cardInfo)
  local req = pb.CSFriendUpdateFriendCardReq:New()
  req.player_id = playerId
  req.info = cardInfo
  req:Request(function(res)
    if res.result == 0 then
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1436-1449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetMPPlayerShowAvatarId]
RoleInfoServer.GetMPPlayerShowAvatarId = function(self, playerId, callBack)
  local req = pb.CSPlayerInfoGetAppearanceReq:New()
  req.player_id = playerId
  req.mode = MatchGameMode.TDMGameMode
  req:Request(function(res)
    if res.result == 0 and callBack then
      callBack(res)
    end
  end, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1451-1464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSolPlayerShowAvatarId]
RoleInfoServer.GetSolPlayerShowAvatarId = function(self, playerId, callBack)
  local req = pb.CSPlayerInfoGetAppearanceReq:New()
  req.player_id = playerId
  req.mode = MatchGameMode.WorldGameMode
  req:Request(function(res)
    if res.result == 0 and callBack then
      callBack(res)
    end
  end, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1466-1476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SavePlayerAppearance]
RoleInfoServer.SavePlayerAppearance = function(self, mode)
  local req = pb.CSPlayerInfoSaveAppearanceReq:New()
  req.mode = mode
  req:Request(function(res)
    if res.result == 0 then
      LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.SaveAppearanceSuccess)
    end
  end, {bNeedResendAfterReconnected = true})
end

-- Original source @RoleInfoServer.lua, lines 1478-1495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchSelfBadgeShow]
RoleInfoServer.FetchSelfBadgeShow = function(self, itemId, slot)
  local req = pb.CSHeroSetBadgeShowReq:New()
  req.badge = {prop_id = itemId, slot = slot}
  req:Request(function(res)
    if res.result == 0 then
      self._BadgeShowTbl = {}
      for _, badge in ipairs(res.badges) do
        self._BadgeShowTbl[badge.prop_id] = true
      end
      self.Events.evtGetBadgeShow:Invoke(res.badges)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1497-1512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchGetSelfBadgeShow]
RoleInfoServer.FetchGetSelfBadgeShow = function(self)
  local req = pb.CSHeroGetBadgeShowReq:New()
  req:Request(function(res)
    if res.result == 0 then
      self._BadgeShowTbl = {}
      for _, badge in ipairs(res.badges) do
        self._BadgeShowTbl[badge.prop_id] = true
      end
      self.Events.evtGetBadgeShow:Invoke(res.badges)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1514-1529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchAllMatchInfo]
RoleInfoServer.FetchAllMatchInfo = function(self)
  local playerId = Server.AccountServer:GetPlayerId()
  local isCareer = false
  local matchInfo1 = {}
  matchInfo1.game_mode = MatchGameMode.TDMGameMode
  matchInfo1.game_rule = 0
  Server.RoleInfoServer:FetchMPSeasonTotalDataByMatchInfo(matchInfo1, playerId, nil, isCareer)
  local matchInfo2 = {}
  matchInfo2.game_mode = MatchGameMode.WorldGameMode
  matchInfo2.game_rule = MatchGameRule.SOLGameRule
  matchInfo2.sub_mode = 0
  Server.RoleInfoServer:FetchSolSeasonTotalDataByMatchInfo(matchInfo2, playerId, isCareer)
end

-- Original source @RoleInfoServer.lua, lines 1532-1543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchReputationRankAward]
RoleInfoServer.FetchReputationRankAward = function(self)
  loginfo("RoleInfoServer:FetchReputationRankAward")

  local function fGetReputationRankAwardRes(res)
    loginfo("RoleInfoServer:FetchReputationRankAward, fGetReputationRankAwardRes", res.result)
    if res.result == 0 then
      self.hasTDMReputationAward = res.IsTdmCanAward
      self.hasSOLReputationAward = res.IsSolCanAward
    end
  end

  local req = pb.CSGetReputationRankAwardReq:New()
  req:Request(fGetReputationRankAwardRes)
end

-- Original source @RoleInfoServer.lua, lines 1546-1548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSOLReputationRankAward]
RoleInfoServer.GetSOLReputationRankAward = function(self)
  return self.hasSOLReputationAward
end

-- Original source @RoleInfoServer.lua, lines 1551-1553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetTDMReputationRankAward]
RoleInfoServer.GetTDMReputationRankAward = function(self)
  return self.hasTDMReputationAward
end

-- Original source @RoleInfoServer.lua, lines 1555-1557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetBadgeShowTbl]
RoleInfoServer.GetBadgeShowTbl = function(self)
  return self._BadgeShowTbl
end

-- Original source @RoleInfoServer.lua, lines 1559-1570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchGetBadgeRolePanelShow]
RoleInfoServer.FetchGetBadgeRolePanelShow = function(self, playerId)
  local req = pb.CSHeroGetBadgeShowReq:New()
  req.player_id = playerId
  req:Request(function(res)
    if res.result == 0 then
      self.Events.evtRolePanelBadgeShow:Invoke(res.badges)
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1572-1619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:FetchAccountUnlockItems]
RoleInfoServer.FetchAccountUnlockItems = function(self)
  self.accountUnlockItems = {}
  self.accountMaxLevel = 0
  local req = pb.CSSwitchGetAccountUnlockItemsReq:New()
  req:Request(function(res)
    if res.result == 0 then
      for _, levelInfo in ipairs(res.items) do
        if levelInfo.level > self.accountMaxLevel then
          self.accountMaxLevel = levelInfo.level
        end
        declare_if_nil(self.accountUnlockItems, levelInfo.level, {})
        for _, propInfo in ipairs(levelInfo.rewards) do
          if propInfo.prop_id ~= 0 and propInfo.reward_type ~= 0 and propInfo.prop_id then
            local itemData = ItemBase:New(propInfo.prop_id, propInfo.num)
            if itemData then
              if itemData.GetFeature and itemData.SetRawPropInfo then
                local weaponFeature = itemData:GetFeature(EFeatureType.Weapon)
                if weaponFeature and weaponFeature.IsWeapon and weaponFeature:IsWeapon() then
                  local itemPresetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(itemData.id, EArmedForceMode.MP)
                  if itemPresetId then
                    local rawPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(itemPresetId)
                    if rawPropInfo then
                      itemData:SetRawPropInfo(rawPropInfo)
                    end
                    loginfo("RoleInfoServer:FetchAccountUnlockItems name = ", itemData.name, " itemPresetId = ", itemPresetId)
                  end
                end
              end
              itemData.reward_type = propInfo.reward_type
              table.insert(self.accountUnlockItems[levelInfo.level], itemData)
            end
          end
        end
      end
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1623-1625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetAccountMaxLevel]
RoleInfoServer.GetAccountMaxLevel = function(self)
  return self.accountMaxLevel or 0
end

-- Original source @RoleInfoServer.lua, lines 1630-1632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetAccountUnlockItemsByLevel]
RoleInfoServer.GetAccountUnlockItemsByLevel = function(self, level)
  return self.accountUnlockItems[level] or {}
end

-- Original source @RoleInfoServer.lua, lines 1636-1638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetAllAccountUnlockItems]
RoleInfoServer.GetAllAccountUnlockItems = function(self)
  return self.accountUnlockItems
end

-- Original source @RoleInfoServer.lua, lines 1644-1659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetAccountUnlockweaponList]
RoleInfoServer.GetAccountUnlockweaponList = function(self, preaccountLv, accountLv)
  local weaponList = {}
  if 0 < preaccountLv and preaccountLv <= accountLv then
    for level = preaccountLv + 1, accountLv do
      local rewards = self:GetAccountUnlockItemsByLevel(level)
      for index, item in ipairs(rewards) do
        local weaponFeature = item:GetFeature(EFeatureType.Weapon)
        local isWeapon = weaponFeature and weaponFeature:IsWeapon()
        if isWeapon then
          table.insert(weaponList, item)
        end
      end
    end
  end
  return weaponList
end

-- Original source @RoleInfoServer.lua, lines 1662-1665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:IsNetBarPrivilegeValid]
RoleInfoServer.IsNetBarPrivilegeValid = function(self)
  logerror("[RoleInfoServer] IsNetBarPrivilegeValid self.netbarPriv =", self.netbarPriv)
  return self.netbarPriv > 0
end

-- Original source @RoleInfoServer.lua, lines 1667-1670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetNetBarPrivilegeLevel]
RoleInfoServer.GetNetBarPrivilegeLevel = function(self)
  logerror("[RoleInfoServer] GetNetBarPrivilegeLevel self.netbarPriv =", self.netbarPriv)
  return self.netbarPriv
end

-- Original source @RoleInfoServer.lua, lines 1673-1676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:IsCollegePrivilegeValid]
RoleInfoServer.IsCollegePrivilegeValid = function(self)
  logerror("[RoleInfoServer] self.stu_priv =", self.stuPriv)
  return self.stuPriv == StuPrivType.StuPriv_Certified
end

-- Original source @RoleInfoServer.lua, lines 1678-1687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnFetchAccountProfile]
RoleInfoServer.OnFetchAccountProfile = function(self, ntf)
  if ntf == nil then
    logerror("[RoleInfoServer] ntf is nil")
    self:FetchAllRoleInfo()
  else
    logerror("[RoleInfoServer] ntf.netbar_priv:", ntf.netbar_priv)
    self.netbarPriv = ntf.netbar_priv
    self.Events.evtRoleNetbarStateChanged:Invoke(self.netbarPriv)
  end
end

-- Original source @RoleInfoServer.lua, lines 1689-1696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnGetCSGetStuPrivNtf]
RoleInfoServer.OnGetCSGetStuPrivNtf = function(self, ntf)
  if ntf then
    logerror("[RoleInfoServer] ntf.stuPriv =", ntf.stuPriv)
    self.stuPriv = ntf.stu_priv
  else
    logerror("[RoleInfoServer] ntf is nil")
  end
end

-- Original source @RoleInfoServer.lua, lines 1698-1701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnUpdateReputationNtf]
RoleInfoServer.OnUpdateReputationNtf = function(self, ntf)
  loginfo("RoleInfoServer:OnUpdateReputationNtf")
  self:FetchReputationRankAward()
end

-- Original source @RoleInfoServer.lua, lines 1703-1705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetIsBHDPurchased]
RoleInfoServer.GetIsBHDPurchased = function(self)
  return self.bhd_is_purchased
end

-- Original source @RoleInfoServer.lua, lines 1707-1716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:DoAchieveBatchQuery]
RoleInfoServer.DoAchieveBatchQuery = function(self, fCallback)
  local req = pb.CSAchieveBatchQueryProgressReq:New()
  req:Request(function(res)
    if res.result == 0 then
      fCallback(res.states)
    else
      logerror("DoAchieveBatchQuery failed")
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1718-1728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:DoAchieveQueryOther]
RoleInfoServer.DoAchieveQueryOther = function(self, playerId, fCallback)
  local req = pb.CSAchieveQueryOtherProgressReq:New()
  req.player_id = playerId
  req:Request(function(res)
    if res.result == 0 then
      fCallback(res.progress)
    else
      logerror("DoAchieveBatchQueryByPlayerId failed for player", playerId)
    end
  end)
end

-- Original source @RoleInfoServer.lua, lines 1730-1743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetRankCheckPopUpWindow]
RoleInfoServer.GetRankCheckPopUpWindow = function(self, fCallback)
  local function f(res)
    logerror("RoleInfoLogic.OpenTitleUnlockPop CSRankCheckPopUpWindowReq", res.result, res.last_weekly_reward_time, Facade.ClockManager:GetLocalTimestamp())
    
    if res.result == 0 and fCallback then
      fCallback(res.last_weekly_reward_time)
    end
  end

  local req = pb.CSRankCheckPopUpWindowReq:New()
  req:Request(f)
end

-- Original source @RoleInfoServer.lua, lines 1745-1757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetAllStarWeapon]
RoleInfoServer.GetAllStarWeapon = function(self, playerId, fCallback)
  local req = pb.CSMPGetAllStarWeaponReq:New()
  req.player_id = playerId

  local function f(res)
    logerror("RoleInfoLogic.GetAllStarWeapon CSMPGetAllStarWeaponReq", res.result)
    if res.result == 0 then
      fCallback(res.star_weapons)
    end
  end

  req:Request(f, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1760-1772.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:ChangeCommanderRankMode]
RoleInfoServer.ChangeCommanderRankMode = function(self, mode)
  local req = pb.CSPlayerUpdateDisplayMpRankPointsReq:New()
  req.show_commander_rank_points = mode

  local function f(res)
    logerror("RoleInfoLogic.ChangeWinnerMode CSMPGetAllStarWeaponReq", res.result)
    if res.result == 0 then
      self.Events.evtCommanderRankModeChanged:Invoke()
    end
  end

  req:Request(f)
end

-- Original source @RoleInfoServer.lua, lines 1774-1776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetPlayerBasicInfo]
RoleInfoServer.GetPlayerBasicInfo = function(self)
  return self._playerBasicInfo
end

-- Original source @RoleInfoServer.lua, lines 1778-1780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SetPlayerBasicInfo]
RoleInfoServer.SetPlayerBasicInfo = function(self, info)
  self._playerBasicInfo = info
end

-- Original source @RoleInfoServer.lua, lines 1782-1811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:ReqPlayerBasicInfo]
RoleInfoServer.ReqPlayerBasicInfo = function(self, playerId)
  playerId = playerId or Server.AccountServer:GetPlayerId()
  if playerId == 0 then
    return
  end

  local function f(res)
    if res and res.result == 0 then
      local playerInfo = res.info
      if playerInfo then
        self._playerBasicInfo = playerInfo
        if playerId == Server.AccountServer:GetPlayerId() and self._show_commander_rank_points ~= playerInfo.show_commander_rank_points then
          self._show_commander_rank_points = playerInfo.show_commander_rank_points
          self.Events.evtShowCommanderRankPointsChanged:Invoke()
        end
        self.Events.evtPlayerBasicInfoUpdate:Invoke()
      end
    end
  end

  local req = pb.CSPlayerGetBasicInfoReq:New()
  req.player_id = playerId
  req:Request(f)
end

-- Original source @RoleInfoServer.lua, lines 1813-1815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetSelfShowCommanderRankPoints]
RoleInfoServer.GetSelfShowCommanderRankPoints = function(self)
  return self._show_commander_rank_points or 0
end

-- Original source @RoleInfoServer.lua, lines 1817-1829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:ReqQueryShowRoom]
RoleInfoServer.ReqQueryShowRoom = function(self, playerId, fCallback)
  local req = pb.CSDepositQueryShowRoomReq:New()
  req.player_id = playerId

  local function f(res)
    logerror("RoleInfoServer.ReqQueryShowRoom ", res.result)
    if res.result == 0 then
      fCallback(res)
    end
  end

  req:Request(f)
end

-- Original source @RoleInfoServer.lua, lines 1832-1868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:ReqSetCrossplay_V2]
RoleInfoServer.ReqSetCrossplay_V2 = function(self, value)
  if not IsConsole() then
    return
  end
  if not self:CheckIsDiffCrossPlayValue(value) then
    return
  end
  loginfo("RoleInfoServer:ReqSetCrossplay_V2 value: ", value)
  if IsXboxSeries() and not Server.PlatformPrivilegeServer._hasCheckedPlatformPrivileges then
    return
  end

  local function fSetCrossplayRes(res)
    local _gameSetting = import("ClientGameSettingHD").Get()
    loginfo("RoleInfoServer:ReqSetCrossplay fSetCrossplayRes: ", res.result)
    if res.result == 0 then
      self.cross_plat_play_type = value
      if IsPS5Family() then
        local bCrossPlayEnabled = value == EPlatformCrossPlayType.Enabled_WithPC or value == EPlatformCrossPlayType.Enabled_WithConsole
        DFMOnlineIdentityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.CrossPlatform, bCrossPlayEnabled)
      end
      self.Events.evtCrossPlayChanged:Invoke(self.cross_plat_play_type)
    end
    self:SetCrossplayTypeSetting(self.cross_plat_play_type)
    Server.PlatformPrivilegeServer:FetchPlatformPrivileges(false)
  end

  local req = pb.CSAccountSetCrossPlatPlayReq:New()
  req.cross_plat_play_type = value
  req:Request(fSetCrossplayRes, {bEnableHighFrequency = true})
end

-- Original source @RoleInfoServer.lua, lines 1870-1878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:SetCrossplayTypeSetting]
RoleInfoServer.SetCrossplayTypeSetting = function(self, value)
  if not value then
    logwarning("RoleInfoServer:SetCrossplayTypeSetting Nil Value!")
    return
  end
  local _gameSetting = import("ClientGameSettingHD").Get()
  _gameSetting.CrossplayType = value
  _gameSetting:SaveToSaved()
end

-- Original source @RoleInfoServer.lua, lines 1883-1912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:ReqGetSeasonAchievement]
RoleInfoServer.ReqGetSeasonAchievement = function(self, modeType, playerId, seasonNo, isCareer, fCallback)
  local req = pb.CSSeasonGetAchievementReq:New()
  req.player_id = playerId
  local mode
  if modeType == 1 then
    mode = {
      game_mode = MatchGameMode.WorldGameMode,
      game_rule = MatchGameRule.SOLGameRule
    }
  else
    mode = {
      game_mode = MatchGameMode.TDMGameMode
    }
  end
  req.mode = mode
  req.season_no = seasonNo
  req.is_career = isCareer

  local function f(res)
    if res then
      fCallback(res)
    else
      logerror("RoleInfoServer:ReqGetSeasonAchievement failed, result:", res.result)
    end
  end

  req:Request(f)
end

-- Original source @RoleInfoServer.lua, lines 1914-1923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:OnCrossPlayPrivilegeChanged]
RoleInfoServer.OnCrossPlayPrivilegeChanged = function(self, bHasCrossPlayPrivilege)
  loginfo("RoleInfoServer:OnCrossPlayPrivilegeChanged", bHasCrossPlayPrivilege)
  if IsXboxSeries() then
    self:FetchAllRoleInfo()
  elseif IsPS5Family() then
    DFMOnlineIdentityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.CrossPlatform, bHasCrossPlayPrivilege)
  end
end

-- Original source @RoleInfoServer.lua, lines 1925-1929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:HasCrossPlayPrivilegeChanged]
RoleInfoServer.HasCrossPlayPrivilegeChanged = function(self)
  return false
end

-- Original source @RoleInfoServer.lua, lines 1931-1934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:CheckIsDiffCrossPlayValue]
RoleInfoServer.CheckIsDiffCrossPlayValue = function(self, newValue)
  return self.cross_plat_play_type ~= newValue
end

-- Original source @RoleInfoServer.lua, lines 1936-1939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:IsCrossPlayDisabled]
RoleInfoServer.IsCrossPlayDisabled = function(self)
  return self.cross_plat_play_type == EPlatformCrossPlayType.Disabled
end

-- Original source @RoleInfoServer.lua, lines 1941-1943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:IsCrossPlayWithConsole]
RoleInfoServer.IsCrossPlayWithConsole = function(self)
  return self.cross_plat_play_type == EPlatformCrossPlayType.Enabled_WithConsole
end

-- Original source @RoleInfoServer.lua, lines 1945-1947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:IsCrossPlayWithPC]
RoleInfoServer.IsCrossPlayWithPC = function(self)
  return self.cross_plat_play_type == EPlatformCrossPlayType.Enabled_WithPC
end

-- Original source @RoleInfoServer.lua, lines 1949-1952.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:_OnRelayConnected]
RoleInfoServer.OnRelayConnected = function(self)
  logerror("RoleInfoServer:_OnRelayConnected FetchAllRoleQualityCard")
  self:FetchAllRoleQualityCard()
end

-- Original source @RoleInfoServer.lua, lines 1957-1959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetRegisterTime]
RoleInfoServer.GetRegisterTime = function(self)
  return self.registerTime
end

-- Original source @RoleInfoServer.lua, lines 1961-1963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:IsAccountObserved]
RoleInfoServer.IsAccountObserved = function(self)
  return self.is_extreme_black
end

-- Original source @RoleInfoServer.lua, lines 1965-1967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetObservedEndTime]
RoleInfoServer.GetObservedEndTime = function(self)
  return self.extreme_black_end_time
end

-- Original source @RoleInfoServer.lua, lines 1969-1971.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:ResetBeRebornExpChangeNtf]
RoleInfoServer.ResetBeRebornExpChangeNtf = function(self)
  self.bRebornBOssExpChangeInfoNtf = false
end

-- Original source @RoleInfoServer.lua, lines 1973-1975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetBeRebornExpChangeNtf]
RoleInfoServer.GetBeRebornExpChangeNtf = function(self)
  return self.bRebornBOssExpChangeInfoNtf
end

-- Original source @RoleInfoServer.lua, lines 1977-1979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.RoleInfoServer][string:GetRollBattlepassLevel]
RoleInfoServer.GetRollBattlepassLevel = function(self)
  return self.roll_battlepass_level or 0
end

return RoleInfoServer
