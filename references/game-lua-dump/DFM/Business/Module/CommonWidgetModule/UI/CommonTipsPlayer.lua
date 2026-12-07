-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer
-- Debug sources: @CommonTipsPlayer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsPlayer = {}

-- Original source @CommonTipsPlayer.lua, lines 29-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:Ctor]
CommonTipsPlayer.Ctor = function(self)
  self._wtPlayerName = self:Wnd("wtPlayerName", UITextBlock)
  self._wtBox = self:Wnd("wtBtnListBox", UIWidgetBase)
  self.m_Root = self:Wnd("wtRoot", UIWidgetBase)
  self._wtCanvasPanel = self:Wnd("wtMainPanel", UIImage)
  self._wtHeadIcon = self:Wnd("WBP_CommonHeadIcon", UIWidgetBase)
  self._wtMilitaryImage = self:Wnd("DFImage_201", UIImage)
  self._wtRankIcon = self:Wnd("wtRankIcon", UIImage)
  self._wtRankText = self:Wnd("DFTextBlock_89", UITextBlock)
  self._wtTitle = self:Wnd("WBP_RoleInfo_TitleItem_Small", UIWidgetBase)
  self._wtRankStarIcon = self:Wnd("DFImage_Star", UIImage)
  self._wtRankStarNum = self:Wnd("DFTextBlock", UITextBlock)
  self._wtHoverBox = self:Wnd("DFScaleBox", UIWidgetBase)
  self._wtHonorMarkImg = self:Wnd("DFImage_honorMark", UIImage)
  self._wtRemark = self:Wnd("wtRemark", UIButton)
  self._wtRemarkImg = self:Wnd("wtRemarkImg", UIButton)
  self._wtBtnCanvasPanel = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtDynamicCanvasPanel = self:Wnd("DFCanvasPanel_111", UIWidgetBase)
  self._wtAchievementIcon = self:Wnd("Achievement_Icon", UIImage)
  self._wtAchievementText = self:Wnd("Achievement_Text", UITextBlock)
  self._wtSuffixText = self:Wnd("DFCommonTextBlock_0", UITextBlock)
  self._wtPraiseNumText = self:Wnd("DFTextBlock_244", UITextBlock)
  self._wtPraiseBtn = self:Wnd("DFButton_78", UIButton)
  if self._wtPraiseBtn then
    self._wtPraiseBtn:Event("OnClicked", self._OnPraiseClick, self)
  end
  self._bDynamicPrev = false
  self._dynamicPraiseFlag = 0
  if IsConsole() then
    self._wtPlatformIcon = self:Wnd("wtPlatformIcon", UIImage)
  end
  self._fCallbackIns = nil
  if IsHD() then
    self._wtMatesPraiseBtn = nil
  end
  self._createTbl = {
    [HeadButtonType.AddFriend] = self.CreateFriendBtn,
    [HeadButtonType.InviteAppTeam] = self.CreateInviteTeamBtn,
    [HeadButtonType.PlayerInformat] = self.CreatePlayerInformaBtn,
    [HeadButtonType.KickTeam] = self.CreateKickTeamBtn,
    [HeadButtonType.Chat] = self.CreateChatBtn,
    [HeadButtonType.AddBlack] = self.CreateAddBlackBtn,
    [HeadButtonType.Report] = self.CreateReportBtn,
    [HeadButtonType.PromotTeam] = self.CreatePromoTeamBtn,
    [HeadButtonType.KickRoom] = self.CreateKickRoomBtn,
    [HeadButtonType.ReportVoice] = self.CreateReportVoiceBtn,
    [HeadButtonType.DelFriend] = self.CreateDelFriendBtn,
    [HeadButtonType.Transferor] = self.CreateTransferorBtn,
    [HeadButtonType.MatesPraise] = self.CreateMatesPraiseBtn,
    [HeadButtonType.IngameSilence] = self.CreateIngameSilenceBtn,
    [HeadButtonType.IngameGiveLeader] = self.CreateIngameGiveLeaderBtn,
    [HeadButtonType.IngameGetLeader] = self.CreateIngameGetLeaderBtn,
    [HeadButtonType.IngameImpeachLeader] = self.CreateIngameImpeachLeaderBtn,
    [HeadButtonType.IngameGetCommander] = self.CreateIngameGetCommanderBtn,
    [HeadButtonType.IngameImpeachCommander] = self.CreateIngameImpeachCommanderBtn,
    [HeadButtonType.IngameAddFriend] = self.CreateIngameAddFriendBtn,
    [HeadButtonType.IngameReport] = self.CreateIngameReportBtn,
    [HeadButtonType.IngameCommanderChannel] = self.CreateIngameCommanderChannelBtn,
    [HeadButtonType.Tribute] = self.CreateTributeBtn,
    [HeadButtonType.SetTop] = self.CreateSetTopBtn
  }
  if IsConsole() then
    self._createTbl[HeadButtonType.OpenPlatformProfile] = self.CreatePlatformProfileBtn
  end
  self._sortBtnList = {
    HeadButtonType.Tribute,
    HeadButtonType.PlayerInformat,
    HeadButtonType.AddFriend,
    HeadButtonType.InviteAppTeam,
    HeadButtonType.KickTeam,
    HeadButtonType.PromotTeam,
    HeadButtonType.KickRoom,
    HeadButtonType.Transferor,
    HeadButtonType.Chat,
    HeadButtonType.SetTop,
    HeadButtonType.DelFriend,
    HeadButtonType.AddBlack,
    HeadButtonType.Report,
    HeadButtonType.ReportVoice,
    HeadButtonType.OpenPlatformProfile,
    HeadButtonType.MatesPraise,
    HeadButtonType.IngameSilence,
    HeadButtonType.IngameGiveLeader,
    HeadButtonType.IngameGetLeader,
    HeadButtonType.IngameImpeachLeader,
    HeadButtonType.IngameGetCommander,
    HeadButtonType.IngameImpeachCommander,
    HeadButtonType.IngameAddFriend,
    HeadButtonType.IngameReport,
    HeadButtonType.IngameCommanderChannel
  }
end

-- Original source @CommonTipsPlayer.lua, lines 167-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:OnInitExtraData]
CommonTipsPlayer.OnInitExtraData = function(self, info, parent, btnList, friendSource, teamSource, reportStr, isSimple, createPoint, CallbackIns, bDynamicPrev)
  self._bDynamicPrev = bDynamicPrev
  self._hashBtnTbl = {}
  self._btnTbl = {}
  if btnList then
    if IsConsole() then
      table.insert(btnList, HeadButtonType.OpenPlatformProfile)
    end
    for index, value in ipairs(btnList) do
      self._hashBtnTbl[value] = true
    end
  end
  for _, btnType in ipairs(self._sortBtnList) do
    if self._hashBtnTbl[btnType] then
      table.insert(self._btnTbl, btnType)
    end
  end
  self._isSimple = setdefault(isSimple, false)
  self._reportStr = reportStr
  self._parent = parent
  self._btnHashTbl = {}
  self._position = createPoint
  self._need_fake_plat = info.need_fake_plat
  if CallbackIns then
    self._fCallbackIns = CallbackIns
  end
  for index, value in ipairs(self._btnTbl) do
    self._btnHashTbl[value] = true
  end
  self._friendSource = friendSource or FriendApplySource.InvalidApply
  self._teamSource = teamSource or TeamInviteSource.FromFriend
  self:SetInfo(info)
  if not isSimple then
    if Module.Friend:CheckIsFriend(info.player_id) then
      self._wtRemark:Event("OnClicked", self._OnClickRemark, self)
      self._wtRemark:Visible()
      self._wtRemarkImg:Visible()
    else
      self._wtRemark:HitTestInvisible()
      self._wtRemarkImg:Collapsed()
    end
  end
  if self._wtBtnCanvasPanel and btnList and #btnList == 0 then
    self._wtBtnCanvasPanel:Collapsed()
  end
end

-- Original source @CommonTipsPlayer.lua, lines 219-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:OnShowBegin]
CommonTipsPlayer.OnShowBegin = function(self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeammateExitTeam, self._OnTeammateExitTeam, self)
  self:AddLuaEvent(Module.Settlement.Config.Events.evtArenaTeamItemCloseTip, self.CloseSelf, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtDynamicPraiseSuccess, self._OnDynamicPraiseSuccess, self)
  self:AddLuaEvent(Server.FriendServer.Events.evtDynamicPraiseFailed, self._OnDynamicPraiseFailed, self)
end

-- Original source @CommonTipsPlayer.lua, lines 226-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:OnHideBegin]
CommonTipsPlayer.OnHideBegin = function(self)
  self._wtPlatProfileBtn = nil
  self:RemoveAllLuaEvent()
end

-- Original source @CommonTipsPlayer.lua, lines 232-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_OnTeammateExitTeam]
CommonTipsPlayer.OnTeammateExitTeam = function(self, playerID)
  if not self._playerInfo or self._playerInfo.player_id ~= playerID then
    return
  end
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonTipsPlayer.lua, lines 244-247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_OnClickRemark]
CommonTipsPlayer.OnClickRemark = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.FriendChangeNote, nil, nil, self._playerInfo)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonTipsPlayer.lua, lines 250-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:SetInfo]
CommonTipsPlayer.SetInfo = function(self, info)
  self._reportType = setdefault(info.report_type, 1)
  self._playerInfo = {
    player_id = info.player_id,
    nick_name = info.nick_name or "",
    level = info.level or 1,
    pic_url = info.pic_url or "",
    safehouse_degree = info.safehouse_degree or 0,
    state = info.state or GlobalPlayerStateEnums.EPlayerState_Online,
    military_tag = info.military_tag or 0,
    rank_score = info.rank_score or 0,
    rank_attended = info.rank_attended ~= nil and info.rank_attended or false,
    title = info.title and info.title or 0,
    rank_title_adcode = info.rank_title_adcode and info.rank_title_adcode or 0,
    rank_title_rank_no = info.rank_title_rank_no and info.rank_title_rank_no or 0,
    roll_battlepass_level = info.roll_battlepass_level or 0,
    bIsPraise = info.bIsPraise ~= nil and info.bIsPraise or false,
    friendPanelType = info.friendPanelType or 1,
    show_commander_rank_points = info.show_commander_rank_points,
    mp_commander_score = info.mp_commander_score,
    is_top = info.is_top or false,
    dynamic_has_mounted = info.dynamic_has_mounted or false,
    dynamic_id = info.dynamic_id or 0,
    dynamic_moment_type_id = info.dynamic_moment_type_id,
    dynamic_text_id = info.dynamic_text_id,
    dynamic_var_map = info.dynamic_var_map,
    dynamic_praise_num = info.dynamic_praise_num or 0,
    dynamic_has_praised = info.dynamic_has_praised or false
  }
  if IsConsole() then
    self._playerInfo.plat_id = info.plat or info.plat_id or PlatIDType.Plat_Invalid
  end
  self:Collapsed()
  self:RefreshSocialPanel()
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.GameSettlement then
    self:CreateButtonList()
  else
    self:UpdatePlayerState()
  end
end

-- Original source @CommonTipsPlayer.lua, lines 294-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:UpdatePlayerState]
CommonTipsPlayer.UpdatePlayerState = function(self)
  local tipHandle = CreateCallBack(self.GetPlayerState, self)
  Server.SocialServer:ReqTipsPlayerState(self._playerInfo.player_id, tipHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 299-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:RefreshSocialPanel]
CommonTipsPlayer.RefreshSocialPanel = function(self)
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.LobbyBHD then
    self._wtRankIcon:Collapsed()
    self._wtRankText:Collapsed()
    self._wtRankStarIcon:Collapsed()
    self._wtRankStarNum:Collapsed()
    self._playerInfo.level = nil
  end
  if not self._isSimple then
    self._wtHeadIcon:InitPortrait(self._playerInfo, HeadIconType.HeadNore)
    self._wtHeadIcon:HitTestInvisible()
    if self._playerInfo.nick_name then
      local remarkName = Server.FriendServer:GetFriendRemarkById(self._playerInfo.player_id)
      if remarkName ~= "" then
        self._wtPlayerName:SetText(string.format(Module.Friend.Config.QQFriend, remarkName, self._playerInfo.nick_name))
      else
        self._wtPlayerName:SetText(self._playerInfo.nick_name)
      end
    end
    if IsPS5Family() and self._playerInfo.plat_id == PlatIDType.Plat_Playstation then
      local function callback(PS5OnlineId)
        self._wtPlayerName:SetText(PS5OnlineId)
      end
      
      Module.Social:AsyncGetPS5OnlineIdByUID(self._playerInfo.player_id, callback, self)
    end
    self._wtMilitaryImage:AsyncSetImagePath(Module.RoleInfo:GetMilitary(self._playerInfo.military_tag), true)
    if self._playerInfo.title and self._playerInfo.title > 0 then
      self._wtTitle:HitTestInvisible()
      self._wtTitle:UpdateByTitleId(self._playerInfo.title, self._playerInfo.rank_title_adcode, self._playerInfo.rank_title_rank_no, self._playerInfo.roll_battlepass_level)
    else
      self._wtTitle:Collapsed()
    end
    if IsConsole() and self._wtPlatformIcon then
      local platID = self._playerInfo.plat_id
      local platIconPath = Module.Friend:GetPlatformIconPath(platID, false, true)
      if self._need_fake_plat then
        platIconPath = Module.Friend:GetPlatformIconPath(platID)
      end
      if platIconPath then
        self._wtPlatformIcon:AsyncSetImagePath(platIconPath, false)
        self._wtPlatformIcon:SelfHitTestInvisible()
      else
        self._wtPlatformIcon:Collapsed()
      end
    end
    if self._playerInfo.honor_mark then
      local hoverIcon = Module.RoleInfo:GetHonorMarkBigImg(self._playerInfo.honor_mark)
      if hoverIcon and hoverIcon ~= "" then
        self._wtHoverBox:SelfHitTestInvisible()
        self._wtHonorMarkImg:AsyncSetImagePath(hoverIcon, false)
      else
        self._wtHoverBox:Collapsed()
      end
    end
    local playerInfo = self._playerInfo
    if self._wtDynamicCanvasPanel and playerInfo.dynamic_has_mounted then
      self._wtDynamicCanvasPanel:SelfHitTestInvisible()
      local iconPath = DynamicLogic.GetIconPathByMomentTypeId(playerInfo.dynamic_moment_type_id)
      if iconPath then
        self._wtAchievementIcon:AsyncSetImagePath(iconPath, false)
      end
      local content = DynamicLogic.GetBasicTextByTextId(playerInfo.dynamic_text_id, playerInfo.dynamic_var_map)
      if content then
        self._wtAchievementText:SetText(content)
      end
      local suffixText = DynamicLogic.GetSuffixTextByTextId(playerInfo.dynamic_text_id, playerInfo.dynamic_var_map)
      if suffixText then
        self._wtSuffixText:SetText(suffixText)
      end
      self._wtPraiseNumText:SetText(playerInfo.dynamic_praise_num)
      if playerInfo.dynamic_has_praised or playerInfo.dynamic_id == 0 then
        self._wtPraiseBtn:SetIsEnabled(false)
      else
        self._wtPraiseBtn:SetIsEnabled(true)
      end
    else
      self._wtDynamicCanvasPanel:Collapsed()
    end
    self:RankInfoInit()
  end
end

-- Original source @CommonTipsPlayer.lua, lines 391-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:RankInfoInit]
CommonTipsPlayer.RankInfoInit = function(self)
  if not Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    local showCommander = self._playerInfo.show_commander_rank_points
    if showCommander and showCommander == 1 then
      self:SetCommanderRankInfo()
      return
    end
  end
  if self._playerInfo.rank_attended then
    self._wtRankIcon:Visible()
    self._wtRankStarIcon:SelfHitTestInvisible()
    self._wtRankStarNum:SelfHitTestInvisible()
    if Server.GameModeServer:CheckMatchModeIsPeakRank() then
      self._wtRankIcon:SetPeakIconByScore(self._playerInfo.rank_score)
      local rankInfo = Module.Ranking:GetPeakMinorDataByScore(self._playerInfo.rank_score)
      self._wtRankText:SetText(rankInfo and rankInfo.MinorRankName or Module.RoleInfo.Config.Loc.NoRankDataTxt)
      self._wtRankStarNum:SetText(Module.Ranking:GetPeakStarNumByScore(self._playerInfo.rank_score) or "?")
    elseif Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      self._wtRankIcon:SetRankingIconByScore(self._playerInfo.rank_score)
      local rankInfo = Module.Ranking:GetMinorDataByScore(self._playerInfo.rank_score)
      if rankInfo then
        self._wtRankText:SetText(rankInfo.RankName and rankInfo.RankName or Module.RoleInfo.Config.Loc.NoRankDataTxt)
      else
        self._wtRankText:SetText(Module.RoleInfo.Config.Loc.NoRankDataTxt)
      end
      self._wtRankStarNum:SetText(Module.Ranking:GetStarNumByScore(self._playerInfo.rank_score) or "?")
    else
      self._wtRankIcon:SetTournamentIconByScore(self._playerInfo.rank_score)
      local rankInfo = Module.Tournament:GetRankDataByScore(self._playerInfo.rank_score)
      if rankInfo then
        self._wtRankText:SetText(rankInfo.Name)
      else
        self._wtRankText:SetText(Module.RoleInfo.Config.Loc.NoRankDataTxt)
      end
      self._wtRankStarNum:SetText(Module.Tournament:GetStarNumByScore(self._playerInfo.rank_score) or "?")
    end
  else
    self._wtRankIcon:SetRankIconNone()
    self._wtRankText:SetText(Module.RoleInfo.Config.Loc.NoRankDataTxt)
    self._wtRankStarIcon:Collapsed()
    self._wtRankStarNum:Collapsed()
  end
end

-- Original source @CommonTipsPlayer.lua, lines 438-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:SetCommanderRankInfo]
CommonTipsPlayer.SetCommanderRankInfo = function(self)
  local mpCommanderScore = self._playerInfo.mp_commander_score
  if mpCommanderScore then
    self._wtRankIcon:Visible()
    self._wtRankStarIcon:SelfHitTestInvisible()
    self._wtRankStarNum:SelfHitTestInvisible()
    self._wtRankIcon:SetCommanderIconByScore(mpCommanderScore)
    local rankInfo = Module.Tournament:GetCommanderRankDataByScore(mpCommanderScore)
    if rankInfo then
      self._wtRankText:SetText(rankInfo.Name and rankInfo.Name or Module.RoleInfo.Config.Loc.NoRankDataTxt)
    else
      self._wtRankText:SetText(Module.RoleInfo.Config.Loc.NoRankDataTxt)
    end
    self._wtRankStarNum:SetText(Module.Tournament:GetCommanderStarNumByScore(mpCommanderScore) or "?")
  else
    self._wtRankIcon:SetRankIconNone()
    self._wtRankText:SetText(Module.RoleInfo.Config.Loc.NoRankDataTxt)
    self._wtRankStarIcon:Collapsed()
    self._wtRankStarNum:Collapsed()
  end
end

-- Original source @CommonTipsPlayer.lua, lines 460-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:GetPlayerState]
CommonTipsPlayer.GetPlayerState = function(self, info)
  if info.state_info then
    self._playerInfo.state = info.state_info.state
    local inTeam = self._playerInfo.state & GlobalPlayerStateEnums.EPlayerState_InTeam ~= 0
    self._playerInfo.team_id = inTeam and info.state_info.team_id or 0
    self._playerInfo.member_num = inTeam and info.state_info.member_num or 0
  end
  if info.nick_name ~= "" then
    self._playerInfo.nick_name = info.nick_name
  end
  self._playerInfo.pic_url = info.pic_url
  self._playerInfo.military_tag = info.military_tag
  self._playerInfo.title = info.title and info.title or 0
  self._playerInfo.rank_title_adcode = info.rank_title_adcode and info.rank_title_adcode or 0
  self._playerInfo.rank_title_rank_no = info.rank_title_rank_no and info.rank_title_rank_no or 0
  self._playerInfo.roll_battlepass_level = info.roll_battlepass_level or 0
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    self._playerInfo.rank_score = info.peak_rank_score
    self._playerInfo.rank_attended = info.peak_rank_attended
    if info.level ~= 0 then
      self._playerInfo.level = info.level
    end
  elseif Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    self._playerInfo.rank_score = info.sol_rank_score
    self._playerInfo.rank_attended = info.sol_rank_attended
    if info.season_level ~= 0 then
      self._playerInfo.level = info.season_level
    end
  else
    self._playerInfo.rank_score = info.mp_rank_score
    self._playerInfo.rank_attended = info.mp_rank_attended
    if info.level ~= 0 then
      self._playerInfo.level = info.level
    end
  end
  self._playerInfo.is_top = info.is_top_friend
  self._playerInfo.honor_mark = info.honor_mark
  if not self._bDynamicPrev and info.has_mounted_moment then
    self._playerInfo.dynamic_has_mounted = info.has_mounted_moment or false
    self._playerInfo.dynamic_id = info.mounted_moment_id
    self._playerInfo.dynamic_moment_type_id = info.mounted_moment_type_id
    self._playerInfo.dynamic_var_map = {
      [1] = info.mounted_moment_unlock_time,
      [2] = info.mounted_moment_match_mode_id,
      [3] = {
        info.mounted_moment_poi_name,
        info.mounted_moment_sub_poi_name
      },
      [4] = info.mounted_moment_item_id,
      [5] = info.mounted_moment_item_num,
      [6] = info.mounted_moment_source_name,
      [7] = info.mounted_moment_hero_id,
      [8] = info.mounted_moment_season_name,
      [9] = info.mounted_moment_season_day,
      [10] = info.mounted_moment_pool_id,
      [11] = info.mounted_moment_wear_name,
      [12] = info.mounted_moment_weapon_skin_id,
      [13] = info.mounted_moment_draw_count,
      [14] = info.mounted_moment_prop_id
    }
    self._playerInfo.dynamic_text_id = DynamicLogic.GetValidTextID(info.mounted_moment_text_id, info.mounted_moment_type_id, info.mounted_moment_pickup_source, self._playerInfo.dynamic_var_map)
    self._playerInfo.dynamic_praise_num = info.mounted_moment_like_count or 0
    self._playerInfo.dynamic_has_praised = info.mounted_moment_is_liked or false
  end
  self:RefreshSocialPanel()
  self:CreateButtonList()
end

-- Original source @CommonTipsPlayer.lua, lines 531-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_OnPraiseClick]
CommonTipsPlayer.OnPraiseClick = function(self)
  loginfo("CommonTipsPlayer:_OnPraiseClick")
  if self._playerInfo.player_id and self._playerInfo.dynamic_id then
    if self._dynamicPraiseFlag == 0 then
      Server.FriendServer:PraiseReq(self._playerInfo.player_id, self._playerInfo.dynamic_id)
    end
    self._dynamicPraiseFlag = self._dynamicPraiseFlag + 1
    if self._dynamicPraiseFlag == 1 then
      Timer.DelayCall(3, function()
        self._dynamicPraiseFlag = 0
      end)
    elseif self._dynamicPraiseFlag % 3 == 0 then
      Module.CommonTips:ShowSimpleTip(Module.Hero.Config.Loc.HighFrequencyTips)
    end
  end
end

-- Original source @CommonTipsPlayer.lua, lines 549-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_OnDynamicPraiseSuccess]
CommonTipsPlayer.OnDynamicPraiseSuccess = function(self)
  self:PlayAnimation(self.WBP_Common_NameCard_like, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self._wtPraiseBtn:SetIsEnabled(false)
  self._wtPraiseNumText:SetText(tostring(self._playerInfo.dynamic_praise_num + 1))
end

-- Original source @CommonTipsPlayer.lua, lines 555-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_OnDynamicPraiseFailed]
CommonTipsPlayer.OnDynamicPraiseFailed = function(self)
  Module.CommonTips:ShowSimpleTip(Module.WeGameSDK.Config.Loc.ExpansionPackQueryTimeout)
end

-- Original source @CommonTipsPlayer.lua, lines 559-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateButtonList]
CommonTipsPlayer.CreateButtonList = function(self)
  loginfo("CommonTipsPlayer:CreateButtonList")
  for _, value in ipairs(self._btnTbl) do
    if value == HeadButtonType.Report then
      if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSyetemTssReport) == EFirstLockResult.Open then
        self._createTbl[value](self)
      end
    else
      self._createTbl[value](self)
    end
  end
  if IsHD() and self._navGroup then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroup)
  end
  self:DelayFreshMiniDetailPos()
end

-- Original source @CommonTipsPlayer.lua, lines 578-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:DelayFreshMiniDetailPos]
CommonTipsPlayer.DelayFreshMiniDetailPos = function(self)
  if self._position then
    Timer.DelayCall(0.1, self._UpdatePosition, self, self._position)
  else
    Timer.DelayCall(0.1, self._UpdateDetailViewPosition, self)
  end
end

-- Original source @CommonTipsPlayer.lua, lines 586-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_OnMouseButtonDown]
CommonTipsPlayer.OnMouseButtonDown = function(self, mouseEvent)
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  local geometry = self._wtCanvasPanel:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  loginfo("CommonTipsPlayer:_OnMouseButtonDown")
  if not isUnder then
    loginfo("CommonTipsPlayer:_OnMouseButtonDown is In")
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @CommonTipsPlayer.lua, lines 601-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateBtn]
CommonTipsPlayer.CreateBtn = function(self, txt, image, func)
  if not self._isSimple then
    local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonTipsPlayerTextBtn, self._wtBox, nil, txt, image, func)
    local btn = getfromweak(weakUIIns)
    if btn == nil then
      return
    end
    if LocalizeTool.IsChineseEnv() == false then
      btn:SetTips()
    end
    return btn
  else
    local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.CommonTipsPlayerBtn, self._wtBox)
    local btn = getfromweak(weakUIIns)
    btn:SetBtn(txt, image, func)
    return btn
  end
end

-- Original source @CommonTipsPlayer.lua, lines 623-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateFriendBtn]
CommonTipsPlayer.CreateFriendBtn = function(self)
  if Module.Friend:CheckIsGameFriend(self._playerInfo.player_id) then
    return
  end

  local function AddFriend()
    loginfo("CommonTipsPlayerBtn:AddFriend")
    Module.Friend:AddFriend(self._playerInfo.player_id, self._friendSource, nil, nil, nil, self._playerInfo.plat_id)
    Facade.UIManager:CloseUI(self)
  end

  self._AddFriendHandle = CreateCallBack(AddFriend, self)
  self:CreateBtn(CommonConfig.Loc.AddFriendBtnText, CommonConfig.AddFriendBtnImage, self._AddFriendHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 637-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateInviteTeamBtn]
CommonTipsPlayer.CreateInviteTeamBtn = function(self)
  self._playerState = Module.Social:GetOnlinePlayerStateFromStateCode(self._playerInfo.state)
  if Module.Friend:IsFriendOffLineOrInvisible(self._playerState, self._playerInfo.player_id) or self._playerInfo.team_id ~= 0 and self._playerInfo.team_id == Server.TeamServer:GetTeamID() then
    return
  end
  if self._playerState == GlobalPlayerStateEnums.EPlayerState_InMatch and (not Module.Friend:CheckIsFriend(self._playerInfo.player_id) or self._playerInfo.mode_info and self._playerInfo.mode_info.game_rule == MatchGameRule.SOLChallengeRule) then
    return
  end
  if self._playerState == GlobalPlayerStateEnums.EPlayerState_PickHeroStage or self._playerState == GlobalPlayerStateEnums.EPlayerState_WaitDS then
    return
  end
  local btnTxt, btnImg
  local isInvite = Module.Social:IsInvite(self._playerInfo)

  local function callBack()
    if Server.MatchServer:GetIsMatching() then
      Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.CannotInviteDuringMatching)
      Facade.UIManager:CloseUI(self)
      return
    end
    local playerState = Module.Social:GetOnlinePlayerStateFromStateCode(self._playerInfo.state)
    if self._playerState ~= playerState then
      Facade.UIManager:CloseUI(self)
      return
    end
    local coolDownPlayerTime = Module.Social:GetCoolDownPlayerTime(self._playerInfo.player_id)
    if 0 < coolDownPlayerTime then
      Module.CommonTips:ShowSimpleTip(string.format(Module.Friend.Config.FriendOperatingFrequencyTooHighTip, coolDownPlayerTime))
      Facade.UIManager:CloseUI(self)
      return
    end
    Module.Social:TeamInvite(self._playerInfo, self._teamSource)
    Facade.UIManager:CloseUI(self)
  end

  if self._playerState == GlobalPlayerStateEnums.EPlayerState_InMatch then
    if IsConsole() then
      return
    end
    btnTxt = isInvite and CommonConfig.Loc.BookAteamAppointment or CommonConfig.Loc.MakeAnAppointmentToJoinTheTeam
    btnImg = CommonConfig.ReservationTeamUpImg
  else
    btnTxt = isInvite and CommonConfig.Loc.InviteTeamBtnText or CommonConfig.Loc.AppTeamBtnText
    btnImg = isInvite and CommonConfig.InviteTeamBtnImage or CommonConfig.JoinTeamBtnImage
  end
  self:CreateBtn(btnTxt, btnImg, callBack)
end

-- Original source @CommonTipsPlayer.lua, lines 728-735.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreatePlayerInformaBtn]
CommonTipsPlayer.CreatePlayerInformaBtn = function(self)
  local function OnClickInforma()
    Module.RoleInfo:ShowMainPanel(self._playerInfo.player_id)
    
    Facade.UIManager:CloseUI(self)
  end

  self._InformaHandle = CreateCallBack(OnClickInforma, self)
  self:CreateBtn(CommonConfig.Loc.ViewInformaBtnText, CommonConfig.ViewInformaImage, self._InformaHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 738-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateKickTeamBtn]
CommonTipsPlayer.CreateKickTeamBtn = function(self)
  if not TeamSvr:IsCaptial() then
    return
  end

  local function OnClickKickTeam()
    TeamSvr:KickMem(self._playerInfo.player_id)
    Facade.UIManager:CloseUI(self)
  end

  self._KickTeamHandle = CreateCallBack(OnClickKickTeam, self)
  self:CreateBtn(CommonConfig.Loc.KickTeamBtnText, CommonConfig.KickPlayerImage, self._KickTeamHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 751-758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateChatBtn]
CommonTipsPlayer.CreateChatBtn = function(self)
  local function OnClickChat()
    Module.Chat:ChatWithPlayer(self._playerInfo)
    
    Facade.UIManager:CloseUI(self)
  end

  self._ChatHandle = CreateCallBack(OnClickChat, self)
  self:CreateBtn(CommonConfig.Loc.ChatBtnText, CommonConfig.ChatImage, self._ChatHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 761-783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateAddBlackBtn]
CommonTipsPlayer.CreateAddBlackBtn = function(self)
  if Server.FriendServer:CheckIsOpenFriend(self._playerInfo.player_id) then
    return
  end
  local OnClickBlack, blackTxt
  if Server.FriendServer:CheckIsBlack(self._playerInfo.player_id) then
    blackTxt = CommonConfig.Loc.RomoveBlackBtnText
    
    function OnClickBlack()
      Server.FriendServer:FetchFriendRemoveBlackList(self._playerInfo.player_id, false)
      Facade.UIManager:CloseUI(self)
    end
  else
    blackTxt = CommonConfig.Loc.AddBlackBtnText
    
    function OnClickBlack()
      Server.FriendServer:AddPlayerToBlackList(self._playerInfo.player_id)
      Facade.UIManager:CloseUI(self)
    end
  end
  self._BlackHandle = CreateCallBack(OnClickBlack, self)
  self:CreateBtn(blackTxt, CommonConfig.AddBlackImage, self._BlackHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 786-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateReportBtn]
CommonTipsPlayer.CreateReportBtn = function(self)
  local function OnClickReport()
    loginfo("CommonTipsPlayerBtn:OnClickReport")
    
    if WidgetUtil.IsGamepad() == true then
      Module.Team.Config.evtTeamForceCloseChat:Invoke()
    end
    Module.Report:ReportPlayer(self._playerInfo, self._reportType, nil, self._reportStr, nil, ReportEntrance.ReportMeteriral)
    Facade.UIManager:CloseUI(self)
  end

  self._ReportHandle = CreateCallBack(OnClickReport, self)
  self:CreateBtn(CommonConfig.Loc.ReportBtnText, CommonConfig.ReportImage, self._ReportHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 801-815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreatePromoTeamBtn]
CommonTipsPlayer.CreatePromoTeamBtn = function(self)
  if not TeamSvr:IsCaptial() then
    return
  end

  local function OnClickPromoTeam()
    if not Server.MatchServer:GetIsMatching() then
      TeamSvr:ChangeCaptial(self._playerInfo.player_id)
    else
      Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.CantTransferOwnerWhenMatching)
    end
    Facade.UIManager:CloseUI(self)
  end

  self._PromoTeamHandle = CreateCallBack(OnClickPromoTeam, self)
  self:CreateBtn(CommonConfig.Loc.PromoTeamBtnText, CommonConfig.PromoTeamImage, self._PromoTeamHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 818-828.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateKickRoomBtn]
CommonTipsPlayer.CreateKickRoomBtn = function(self)
  if not Server.RoomServer:GetIsRoomOwner() then
    return
  end

  local function OnClickKickRoom()
    Server.RoomServer:ReqKickPlayer(self._playerInfo.player_id)
    Facade.UIManager:CloseUI(self)
  end

  self._KickRoomHandle = CreateCallBack(OnClickKickRoom, self)
  self:CreateBtn(CommonConfig.Loc.KickRoomBtnText, CommonConfig.KickPlayerImage, self._KickRoomHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 831-838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateReportVoiceBtn]
CommonTipsPlayer.CreateReportVoiceBtn = function(self)
  local function OnClickReportVoice()
    Module.GVoice:ReportPlayer({
      self._playerInfo.player_id
    }, "")
    Facade.UIManager:CloseUI(self)
  end

  self._ReportVoiceHandle = CreateCallBack(OnClickReportVoice, self)
  self:CreateBtn(CommonConfig.Loc.ReportVoiceBtnText, CommonConfig.ReportVoiceImage, self._ReportVoiceHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 841-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateDelFriendBtn]
CommonTipsPlayer.CreateDelFriendBtn = function(self)
  local function OnClickDelFriend()
    local function fSecondProcess()
      Server.FriendServer:DeleteFriend(self._playerInfo.player_id)
    end
    
    Module.CommonTips:ShowConfirmWindow(string.format(Module.Friend.Config.delFriendMsg, self._playerInfo.nick_name), fSecondProcess, nil, Module.Friend.Config.backTxt, Module.Friend.Config.delFriendTxt)
    Facade.UIManager:CloseUI(self)
  end

  self._DelFriendHandle = CreateCallBack(OnClickDelFriend, self)
  self:CreateBtn(CommonConfig.Loc.DelFriendBtnText, CommonConfig.DelFriendImage, self._DelFriendHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 857-868.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateTransferorBtn]
CommonTipsPlayer.CreateTransferorBtn = function(self)
  if not Server.RoomServer:GetIsRoomOwner() then
    return
  end

  local function OnClickTransferorBtn()
    local newOwnerID = self._playerInfo.player_id
    Server.RoomServer:ReqRoomChangeOwner(newOwnerID)
    Facade.UIManager:CloseUI(self)
  end

  self._TransferorHandle = CreateCallBack(OnClickTransferorBtn, self)
  self:CreateBtn(CommonConfig.Loc.PromoRoomBtnText, CommonConfig.TransferorImage, self._TransferorHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 871-909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateMatesPraiseBtn]
CommonTipsPlayer.CreateMatesPraiseBtn = function(self)
  if IsHD() and self._playerInfo.bIsPraise ~= nil and self._playerInfo.friendPanelType ~= nil then
    local function praiseClick()
      if self._wtMatesPraiseBtn ~= nil and self._wtMatesPraiseBtn._wtBtn then
        self._wtMatesPraiseBtn._wtBtn:SetIsEnabled(false)
      end
      self._playerInfo.bIsPraise = true
    end
    
    local function OnClickMatesPraiseBtn()
      local newOwnerID = self._playerInfo.player_id
      if self._playerInfo.friendPanelType == 1 then
        Server.FriendServer:PlayerPraise(newOwnerID, CreateCallBack(praiseClick, self), 2)
      else
        Server.FriendServer:PlayerPraise(newOwnerID, CreateCallBack(praiseClick, self), 3)
      end
    end
    
    self._MatesPraiseHandle = CreateCallBack(OnClickMatesPraiseBtn, self)
    self._wtMatesPraiseBtn = self:CreateBtn(CommonConfig.Loc.MatesPraiseBtnText, CommonConfig.MatesPraiseImage, self._MatesPraiseHandle)
    local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    if curInputType ~= EGPInputType.Gamepad then
      self._wtMatesPraiseBtn:Collapsed()
    end
    if self._playerInfo.bIsPraise then
      if self._wtMatesPraiseBtn._wtBtn then
        self._wtMatesPraiseBtn._wtBtn:SetIsEnabled(false)
      end
    elseif self._wtMatesPraiseBtn._wtBtn then
      self._wtMatesPraiseBtn._wtBtn:SetIsEnabled(true)
    end
  end
end

-- Original source @CommonTipsPlayer.lua, lines 911-939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateTributeBtn]
CommonTipsPlayer.CreateTributeBtn = function(self)
  if self._playerInfo.bIsPraise ~= nil then
    local function praiseClick()
      if self._wtTributeBtn ~= nil and self._wtTributeBtn._wtBtn then
        self._wtTributeBtn._wtBtn:SetIsEnabled(false)
      end
      self._playerInfo.bIsPraise = true
    end
    
    local function OnClickCommanderPraiseBtn()
      local newOwnerID = self._playerInfo.player_id
      Server.SettlementServer:PlayerCommanderModePraiseReq(newOwnerID, CreateCallBack(praiseClick, self))
    end
    
    self._CommanderPraiseHandle = CreateCallBack(OnClickCommanderPraiseBtn, self)
    self._wtTributeBtn = self:CreateBtn(CommonConfig.Loc.TributeBtnText, CommonConfig.TributeImage, self._CommanderPraiseHandle)
    if self._playerInfo.bIsPraise then
      if self._wtTributeBtn._wtBtn then
        self._wtTributeBtn._wtBtn:SetIsEnabled(false)
      end
    elseif self._wtTributeBtn._wtBtn then
      self._wtTributeBtn._wtBtn:SetIsEnabled(true)
    end
  end
end

-- Original source @CommonTipsPlayer.lua, lines 942-968.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateSetTopBtn]
CommonTipsPlayer.CreateSetTopBtn = function(self)
  local bIsTop = self._playerInfo.is_top
  if not bIsTop then
    local function OnClickSetTopBtn()
      loginfo("[CommonTipsPlayer:CreateSetTopBtn] SetTop: " .. self._playerInfo.player_id)
      
      local result = Server.FriendServer:ReqSetTopFriend(self._playerInfo.player_id, true)
      if not result then
        local maxNum = Server.FriendServer:GetMaxTopNum()
        Module.CommonTips:ShowSimpleTip(string.format(Module.Friend.Config.SetTopFailed, maxNum, maxNum))
        return
      end
      Facade.UIManager:CloseUI(self)
      Module.CommonTips:ShowSimpleTip(Module.Friend.Config.SetTopSucc)
    end
    
    self._SetTopHandle = CreateCallBack(OnClickSetTopBtn, self)
    self._SetTopBtn = self:CreateBtn(CommonConfig.Loc.SetTopBtnText, CommonConfig.SetTopImage, self._SetTopHandle)
  else
    local function OnClickCancelSetTopBtn()
      loginfo("[CommonTipsPlayer:CreateSetTopBtn] CancelSetTop: " .. self._playerInfo.player_id)
      
      Server.FriendServer:ReqSetTopFriend(self._playerInfo.player_id, false)
      Facade.UIManager:CloseUI(self)
      Module.CommonTips:ShowSimpleTip(Module.Friend.Config.CancelSetTop)
    end
    
    self._CancelSetTopHandle = CreateCallBack(OnClickCancelSetTopBtn, self)
    self._CancelSetTopBtn = self:CreateBtn(CommonConfig.Loc.CancelSetTopBtnText, CommonConfig.CancelSetTopImage, self._CancelSetTopHandle)
  end
end

-- Original source @CommonTipsPlayer.lua, lines 971-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreatePlatformProfileBtn]
CommonTipsPlayer.CreatePlatformProfileBtn = function(self)
  if not IsConsole() then
    return
  end
  if self._playerInfo.plat_id ~= Server.AccountServer:GetPlatIdType() then
    return
  end

  local function OnClickPlayerProfileBtn()
    if self._playerInfo.platformId ~= nil then
      UDFMPlatformUtils.ShowPlatformProfileUI(self._playerInfo.platformId)
    end
    Facade.UIManager:CloseUI(self)
  end

  self._ShowPlayerProfile = CreateCallBack(OnClickPlayerProfileBtn, self)
  if IsPS5Family() then
    self._wtPlatProfileBtn = self:CreateBtn(CommonConfig.Loc.PlatformProfilePSBtnText, CommonConfig.PlatformProfilePSImage, self._ShowPlayerProfile)
    if self._wtPlatProfileBtn and self._wtPlatProfileBtn.SetImageStyle then
      self._wtPlatProfileBtn:SetImageStyle("S000")
    end
  elseif IsXboxSeries() then
    self._wtPlatProfileBtn = self:CreateBtn(CommonConfig.Loc.PlatformProfileXSXBtnText, CommonConfig.PlatformProfileXSXImage, self._ShowPlayerProfile)
  end
  if self._wtPlatProfileBtn then
    self._wtPlatProfileBtn:Collapsed()
  end

  local function OnReqQueryRes(HttpRequest, HttpResponse, bSucceeded)
    local UDFMGameUrlGeneratorIns = UDFMGameUrlGenerator.Get(GetGameInstance())
    if bSucceeded and UDFMGameUrlGeneratorIns then
      queryRes = UDFMGameUrlGeneratorIns:GenerateQueryRes(HttpResponse:GetContentAsString())
      if not queryRes.bHasUID then
        return
      end
      if self._playerInfo.platformId ~= nil then
        return
      end
      if queryRes.bHasUID then
        self._playerInfo.platformId = queryRes.UID
      else
        self._playerInfo.platformId = nil
      end
      logerror("CreatePlatformProfileBtn", self._playerInfo.platformId, self._playerInfo.plat_id, Server.AccountServer:GetPlatIdType())
      if self._wtPlatProfileBtn and self._playerInfo.platformId then
        self._wtPlatProfileBtn:Visible()
      end
    end
  end

  Server.SocialServer:ReqQueryUID(ULuautils.GetOverInt64String(self._playerInfo.player_id), OnReqQueryRes)
end

-- Original source @CommonTipsPlayer.lua, lines 1044-1046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CloseSelf]
CommonTipsPlayer.CloseSelf = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonTipsPlayer.lua, lines 1052-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameSilenceBtn]
CommonTipsPlayer.CreateIngameSilenceBtn = function(self)
  local function OnIngameSilenceClicked()
    self:OnIngameBtnClicked(0)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[1]]
  self._IngameSilenceHandle = CreateCallBack(OnIngameSilenceClicked, self)
  self:CreateBtn(textNames[1], rightIcon, self._IngameSilenceHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1064-1074.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameGiveLeaderBtn]
CommonTipsPlayer.CreateIngameGiveLeaderBtn = function(self)
  local function OnIngameGiveLeaderClicked()
    self:OnIngameBtnClicked(1)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[2]]
  self._IngameGiveLeaderHandle = CreateCallBack(OnIngameGiveLeaderClicked, self)
  self:CreateBtn(textNames[2], rightIcon, self._IngameGiveLeaderHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1076-1086.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameGetLeaderBtn]
CommonTipsPlayer.CreateIngameGetLeaderBtn = function(self)
  local function OnIngameGetLeaderClicked()
    self:OnIngameBtnClicked(2)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[3]]
  self._IngameGetLeaderHandle = CreateCallBack(OnIngameGetLeaderClicked, self)
  self:CreateBtn(textNames[3], rightIcon, self._IngameGetLeaderHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1088-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameImpeachLeaderBtn]
CommonTipsPlayer.CreateIngameImpeachLeaderBtn = function(self)
  local function OnIngameImpeachLeaderClicked()
    self:OnIngameBtnClicked(3)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[4]]
  self._IngameImpeachLeaderHandle = CreateCallBack(OnIngameImpeachLeaderClicked, self)
  self:CreateBtn(textNames[4], rightIcon, self._IngameImpeachLeaderHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1100-1110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameGetCommanderBtn]
CommonTipsPlayer.CreateIngameGetCommanderBtn = function(self)
  local function OnIngameGetCommanderClicked()
    self:OnIngameBtnClicked(4)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[5]]
  self._IngameGetCommanderHandle = CreateCallBack(OnIngameGetCommanderClicked, self)
  self:CreateBtn(textNames[5], rightIcon, self._IngameGetCommanderHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1112-1122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameImpeachCommanderBtn]
CommonTipsPlayer.CreateIngameImpeachCommanderBtn = function(self)
  local function OnIngameImpeachCommanderClicked()
    self:OnIngameBtnClicked(5)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[6]]
  self._IngameImpeachCommanderHandle = CreateCallBack(OnIngameImpeachCommanderClicked, self)
  self:CreateBtn(textNames[6], rightIcon, self._IngameImpeachCommanderHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1124-1134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameAddFriendBtn]
CommonTipsPlayer.CreateIngameAddFriendBtn = function(self)
  local function OnIngameAddFriendClicked()
    self:OnIngameBtnClicked(6)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[7]]
  self._IngameAddFriendHandle = CreateCallBack(OnIngameAddFriendClicked, self)
  self:CreateBtn(textNames[7], rightIcon, self._IngameAddFriendHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1136-1146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameReportBtn]
CommonTipsPlayer.CreateIngameReportBtn = function(self)
  local function OnIngameReportClicked()
    self:OnIngameBtnClicked(7)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[8]]
  self._IngameReportHandle = CreateCallBack(OnIngameReportClicked, self)
  self:CreateBtn(textNames[8], rightIcon, self._IngameReportHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1148-1158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:CreateIngameCommanderChannelBtn]
CommonTipsPlayer.CreateIngameCommanderChannelBtn = function(self)
  local function OnIngameCommanderChannelClicked()
    self:OnIngameBtnClicked(8)
    
    Facade.UIManager:CloseUI(self)
  end

  textNames = Module.CommonWidget.Field:GetRegisteredBtnTextNames()
  rightIcons = Module.CommonWidget.Field:GetRegisteredBtnIconNames()
  rightIcon = Module.CommonWidget.Config.pcRightIconList[rightIcons[9]]
  self._IngameCommanderChannelHandle = CreateCallBack(OnIngameCommanderChannelClicked, self)
  self:CreateBtn(textNames[9], rightIcon, self._IngameCommanderChannelHandle)
end

-- Original source @CommonTipsPlayer.lua, lines 1160-1177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:OnIngameBtnClicked]
CommonTipsPlayer.OnIngameBtnClicked = function(self, index)
  if not UGameplayStatics then
    return
  end
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if not gameState then
    return
  end
  if gameState.GetCommanderComponent == nil then
    return
  end
  local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
  if not battleFieldCommanderDataComponent then
    return
  end
  loginfo("CommonWidgetModule:OpenBattleFieldItemBtnListPanel Operated", index)
  battleFieldCommanderDataComponent:OnCommanderPanelOperate(index, 0, self._playerInfo.player_id)
end

-- Original source @CommonTipsPlayer.lua, lines 1181-1256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_UpdateDetailViewPosition]
CommonTipsPlayer.UpdateDetailViewPosition = function(self)
  if self._parent == nil then
    return
  end
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = self._parent:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local safePadding = Facade.UIManager:GetFrameSafeZonePadding()
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos + FVector2D(safePadding.Left, safePadding.Bottom))
  local detailViewX = self.m_Root:GetDesiredSize().X
  local detailViewY = self.m_Root:GetDesiredSize().Y
  logwarning("CommonTipsPlayer viewportLocalSize ：", viewportLocalSize.X, viewportLocalSize.Y)
  logwarning("CommonTipsPlayer itemLocalPos ：", itemLocalPos.X, itemLocalPos.Y)
  logwarning("CommonTipsPlayer detailView ：", detailViewX, detailViewY)
  local marginHD = 50
  if itemLocalPos.X > viewportLocalSize.X * 0.5 then
    local targetAbsolutePos
    self._detailViewAlignment = FVector2D(1, 0)
    if itemLocalPos.Y < viewportLocalSize.Y * 0.5 then
      targetAbsolutePos = self._parent:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
      self._detailViewAlignment.Y = 0
    else
      targetAbsolutePos = self._parent:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(0, 1))
      self._detailViewAlignment.Y = 1
    end
    local targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
    local xPos = math.max(detailViewX, targetLocalPosition.X - 10)
    local yPos = 0
    if DFHD_LUA == 1 then
      yPos = math.min(viewportLocalSize.Y - marginHD - detailViewY - 20, targetLocalPosition.Y)
    else
      yPos = math.min(viewportLocalSize.Y - detailViewY - 20, targetLocalPosition.Y)
    end
    self._wtDetailViewPos = FVector2D(xPos, yPos)
  else
    local targetAbsolutePos
    self._detailViewAlignment = FVector2D(0, 0)
    if itemLocalPos.Y < viewportLocalSize.Y * 0.5 then
      targetAbsolutePos = self._parent:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(1, 0))
      self._detailViewAlignment.Y = 0
    else
      targetAbsolutePos = self._parent:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(1, 1))
      self._detailViewAlignment.Y = 1
    end
    local targetLocalPosition = viewportGeometry:AbsoluteToLocal(targetAbsolutePos)
    logwarning("CommonTipsPlayer targetLocalPosition ：", targetLocalPosition.X, targetLocalPosition.Y)
    local xPos = math.min(viewportLocalSize.X - detailViewX, targetLocalPosition.X)
    local yPos = math.min(viewportLocalSize.Y - detailViewY - 30, targetLocalPosition.Y)
    local yPos = 0
    if DFHD_LUA == 1 then
      yPos = math.min(viewportLocalSize.Y - marginHD - detailViewY - 30, targetLocalPosition.Y)
    else
      yPos = math.min(viewportLocalSize.Y - detailViewY - 30, targetLocalPosition.Y)
    end
    self._wtDetailViewPos = FVector2D(xPos, yPos)
  end
  logwarning("CommonTipsPlayer self._wtDetailViewPos ：", self._wtDetailViewPos.X, self._wtDetailViewPos.Y)
  local ViewSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.m_Root)
  ViewSlot:SetAlignment(self._detailViewAlignment)
  ViewSlot:SetPosition(self._wtDetailViewPos)
  self:Visible()
end

-- Original source @CommonTipsPlayer.lua, lines 1258-1287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_UpdatePosition]
CommonTipsPlayer.UpdatePosition = function(self, position)
  local ViewSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.m_Root)
  ViewSlot:SetPosition(position)
  local viewportGeometry = UE.WidgetLayoutLibrary.GetViewportWidgetGeometry(self)
  local viewportLocalSize = viewportGeometry:GetLocalSize()
  local itemScreenPos = self._parent:GetCachedGeometry():GetAbsolutePositionAtCoordinates(FVector2D(0.5, 0.5))
  local itemLocalPos = viewportGeometry:AbsoluteToLocal(itemScreenPos)
  self._detailViewAlignment = FVector2D(0, 0)
  if position.X > viewportLocalSize.X * 0.5 then
    self._detailViewAlignment.X = 1
    if position.Y < viewportLocalSize.Y * 0.5 then
      self._detailViewAlignment.Y = 0
    else
      self._detailViewAlignment.Y = 1
    end
  else
    self._detailViewAlignment.X = 0
    if position.Y < viewportLocalSize.Y * 0.5 then
      self._detailViewAlignment.Y = 0
    else
      self._detailViewAlignment.Y = 1
    end
  end
  local ViewSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.m_Root)
  ViewSlot:SetAlignment(self._detailViewAlignment)
  self:SelfHitTestInvisible()
end

-- Original source @CommonTipsPlayer.lua, lines 1293-1295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:SetCallback]
CommonTipsPlayer.SetCallback = function(self, fCallback, inst)
  self._fCallbackIns = SafeCallBack(fCallback, inst)
end

-- Original source @CommonTipsPlayer.lua, lines 1297-1299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:OnNavBack]
CommonTipsPlayer.OnNavBack = function(self)
  return false
end

-- Original source @CommonTipsPlayer.lua, lines 1301-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:OnOpen]
CommonTipsPlayer.OnOpen = function(self)
  local gameInst = GetGameInstance()
  self._buttonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
  if IsHD() then
    self:_EnableGamepadFeature()
  end
end

-- Original source @CommonTipsPlayer.lua, lines 1311-1323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:OnClose]
CommonTipsPlayer.OnClose = function(self)
  if self._fCallbackIns then
    self._fCallbackIns()
  end
  self:RemoveAllLuaEvent()
  local gameInst = GetGameInstance()
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._buttonDownHandle)
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @CommonTipsPlayer.lua, lines 1326-1367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_EnableGamepadFeature]
CommonTipsPlayer.EnableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if not self._navGroup then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self._wtBox, self, "Hittest")
    self._navGroup:AddNavWidgetToArray(self._wtBox)
    if self._wtPraiseBtn then
      self._navGroup:AddNavWidgetToArray(self._wtPraiseBtn)
    end
    self._navGroup:SetScrollRecipient(self._wtBox)
    self._navGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._navGroup)
  end
  if not self._ClosePanelHandler then
    self._ClosePanelHandler = self:AddInputActionBinding("Back", EInputEvent.IE_Pressed, self._OnCanceled, self, EDisplayInputActionPriority.UI_Pop)
  end
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    self:_OnInputTypeChanged(curInputType)
    self._PagePrevFriendList = self:AddInputActionBinding("Common_SwitchToPrevTab", EInputEvent.IE_Pressed, self._TempBlockDisplayAction, self, EDisplayInputActionPriority.UI_Pop)
    self._PageNextFriendList = self:AddInputActionBinding("Common_SwitchToNextTab", EInputEvent.IE_Pressed, self._TempBlockDisplayAction, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @CommonTipsPlayer.lua, lines 1369-1401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_DisableGamepadFeature]
CommonTipsPlayer.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._navGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
  if self._ClosePanelHandler then
    self:RemoveInputActionBinding(self._ClosePanelHandler)
    self._ClosePanelHandler = nil
  end
  if self._PagePrevFriendList then
    self:RemoveInputActionBinding(self._PagePrevFriendList)
    self._PagePrevFriendList = nil
  end
  if self._PageNextFriendList then
    self:RemoveInputActionBinding(self._PageNextFriendList)
    self._PageNextFriendList = nil
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @CommonTipsPlayer.lua, lines 1403-1416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_OnInputTypeChanged]
CommonTipsPlayer.OnInputTypeChanged = function(self, InputType)
  if not IsHD() then
    return
  end
  if self._wtMatesPraiseBtn then
    if InputType == EGPInputType.Gamepad then
      self._wtMatesPraiseBtn:SelfHitTestInvisible()
    else
      self._wtMatesPraiseBtn:Collapsed()
    end
  end
end

-- Original source @CommonTipsPlayer.lua, lines 1420-1422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTipsPlayer][string:_TempBlockDisplayAction]
CommonTipsPlayer.TempBlockDisplayAction = function(self)
  logwarning("CommonTipsPlayer temp block display action: Common_SwitchToPrevTab, Common_SwitchToNextTab")
end

return CommonTipsPlayer
