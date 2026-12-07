-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD
-- Debug sources: @TopBarAvatarMainHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarAvatarMainHD = {}

-- Original source @TopBarAvatarMainHD.lua, lines 18-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:Ctor]
TopBarAvatarMainHD.Ctor = function(self)
  self._wtTeamMemItemList = {}
  self._wtHB_AvatarList = self:Wnd("HB_AvatarList", UIWidgetBase)
  self._wtHB_AddBtnList = self:Wnd("HB_AddBtnList", UIWidgetBase)
  self._wtHB_AvatarList:ClearChildren()
  self._wtHB_AddBtnList:ClearChildren()
  self:ArrangeButtons()
  self._wtAvatarName = self:Wnd("AvatarName", UIWidgetBase)
  self._wtAvatarName:Collapsed()
  self._wtTextName = self._wtAvatarName:Wnd("NameText", UITextBlock)
  self._wtLvText = self._wtAvatarName:Wnd("LvText", UITextBlock)
  self._wtExpBar = self._wtAvatarName:Wnd("ProgressBar_94", UIProgressBar)
  self._wtPanelBox = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtRecruit = self:Wnd("_wtRecruit", InputSummaryItemV2HD)
  self._wtFriend = self:Wnd("_wtFriend", InputSummaryItemV2HD)
  if IsHD() and self._wtFriend then
    self._wtFriend:SetGamepadHoverHint(false)
  end
  self._wtRankingList = self:Wnd("_wtRankingList", InputSummaryItemV2HD)
  self._wtFriendNum = self._wtFriend:Wnd("_wtText", UITextBlock)
  if Facade.ModuleManager:IsModuleValid("Team") then
    self:AddLuaEvent(Module.Team.Config.evtIsInTeamChanged, self.RefreshTeam, self)
    self:AddLuaEvent(Module.Team.Config.evtSeatInfoChanged, self.RefreshTeam, self)
  end
  if Facade.ModuleManager:IsModuleValid("IrisSafeHouse") then
    self:AddLuaEvent(Module.IrisSafeHouse.Config.evtEnterSafeHouse, self._OnEnterSafeHouse, self)
  end
  if Facade.ModuleManager:IsModuleValid("GVoice") then
    self:AddLuaEvent(Module.GVoice.Config.Events.evtMicrophoneButtonTypeChange, self._OnMicroTypeChange, self)
  end
  if rawget(Server, "RoleInfoServer") then
    self:AddLuaEvent(Server.RoleInfoServer.Events.evtAccountLevelUpdate, self.RefreshTeam, self)
  end
  if rawget(Server, "HeroServer") then
    self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self.RefreshTeam, self)
  end
  if rawget(Server, "TeamServer") then
    self:AddLuaEvent(Server.TeamServer.Events.evtTeammateEquipChange, self.RefreshTeam, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self.RefreshTeam, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtTeammateLeft, self.RefreshTeam, self)
  end
  if IsHD() then
    self._wtGamepadKeyIcon = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
    self._wtGamepadKeyIcon:Collapsed()
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 72-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:OnOpen]
TopBarAvatarMainHD.OnOpen = function(self)
  self:RefreshSlotNums()
  self:RefreshTeam()
  local eventProxyRecruit = SafeCallBack(self._OnOpenRecruit, self)
  if Facade.ModuleManager:IsModuleValid("LobbySOLChallenge") then
    if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
      self._wtRecruit:SetData("OpenRecruit", eventProxyRecruit)
    else
      self._wtRecruit:Collapsed()
    end
  else
    self._wtRecruit:SetData("OpenRecruit", eventProxyRecruit)
  end
  local eventProxyFriends = SafeCallBack(self._OnOpenFriend, self)
  self._wtFriend:SetData("OpenFriend", eventProxyFriends)
  local eventProxyRankingList = SafeCallBack(self._OnOpenRankingList, self)
  self._wtRankingList:SetData("OpenRankingList", eventProxyRankingList)
end

-- Original source @TopBarAvatarMainHD.lua, lines 93-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_OnOpenRecruit]
TopBarAvatarMainHD.OnOpenRecruit = function(self)
  if rawget(Server, "ArmedForceServer") then
    if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
      LogAnalysisTool.SignButtonClicked(10120031)
    else
      LogAnalysisTool.SignButtonClicked(10030031)
    end
  end
  Module.Recruit:ShowMainPanel(3)
end

-- Original source @TopBarAvatarMainHD.lua, lines 104-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_CheckRankingListOpen]
TopBarAvatarMainHD.CheckRankingListOpen = function(self)
  if Facade.ModuleManager:IsModuleValid("RankingList") then
    if Module.RankingList:CheckRankingListOpen() then
      self._wtRankingList:Visible()
    else
      self._wtRankingList:Collapsed()
    end
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 114-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_OnOpenFriend]
TopBarAvatarMainHD.OnOpenFriend = function(self)
  local topbarGameMode = Module.CommonBar:GetTopbarGameMode()
  if InGameController:Get():IsSOLMode() and Module.Guide:IsInNewPlayerMatch() then
    logwarning("[CommonBar] _OnOpenFriend: Guide is in new player match, not allowed to open friend panel")
    return
  end
  if topbarGameMode == 1 then
    LogAnalysisTool.SignButtonClicked(10120011)
    loginfo("[CommonBar] mp click friend")
  elseif topbarGameMode == 2 then
    LogAnalysisTool.SignButtonClicked(10030013)
    loginfo("[CommonBar] safehouse click friend")
  end
  if IsHD() and WidgetUtil.IsGamepad() then
    Module.Social:ShowTeamPanel_Gamepad()
  else
    Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Friend)
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_OnOpenRankingList]
TopBarAvatarMainHD.OnOpenRankingList = function(self)
  Module.RankingList:ShowRankListMainPanel()
end

-- Original source @TopBarAvatarMainHD.lua, lines 141-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_UpdateFriendNum]
TopBarAvatarMainHD.UpdateFriendNum = function(self)
  if rawget(Server, "FriendServer") then
    Server.FriendServer:FetchOnLineFriendNum(CreateCallBack(self.SetNumText, self))
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:SetNumText]
TopBarAvatarMainHD.SetNumText = function(self, num)
  self._wtFriendNum:SetText(tostring(num))
end

-- Original source @TopBarAvatarMainHD.lua, lines 152-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:OnClose]
TopBarAvatarMainHD.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtHB_AvatarList)
  Facade.UIManager:ClearSubUIByParent(self, self._wtHB_AddBtnList)
  self:UnRegisterReddots()
end

-- Original source @TopBarAvatarMainHD.lua, lines 158-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:OnShow]
TopBarAvatarMainHD.OnShow = function(self)
  if self._wtHB_AddBtnList:IsVisible() then
  end
  self:UnRegisterReddots()
  self:RegisterReddots()
  self:_UpdateFriendNum()
  self:_CheckRankingListOpen()
  if WidgetUtil.IsGamepad() then
    self:GamepadEnter()
  else
    self:GamepadExit()
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 173-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:OnShowBegin]
TopBarAvatarMainHD.OnShowBegin = function(self)
  if IsHD() then
    self:_InitializeGamepadFeature()
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 181-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:OnHideBegin]
TopBarAvatarMainHD.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 190-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_InitializeGamepadFeature]
TopBarAvatarMainHD.InitializeGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtGamepadKeyIcon then
    self._wtGamepadKeyIcon:SetOnlyDisplayOnGamepad(true)
    self._wtGamepadKeyIcon:InitByDisplayInputActionName("MainMenu_FriendEnter", true, 0, true)
    self._wtGamepadKeyIcon:BP_ShowHoldProgressBarTips(true)
    if not self._assemblyConfirmHandle then
      self._assemblyConfirmHandle = self:AddInputActionBinding("MainMenu_FriendEnter", EInputEvent.IE_Pressed, self._OnOpenFriend, self, EDisplayInputActionPriority.UI_Stack)
      self:AddHoldInputActionProgressedBinding(self._assemblyConfirmHandle, self._OnConfirmBtnInLongPressing, self)
      self:AddHoldInputActionReleaseBinding(self._assemblyConfirmHandle, self._OnConfirmBtnLongPressFinished, self)
    end
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 206-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_OnConfirmBtnInLongPressing]
TopBarAvatarMainHD.OnConfirmBtnInLongPressing = function(self, percent)
  if not IsHD() then
    return
  end
  if self._wtGamepadKeyIcon then
    self._wtGamepadKeyIcon:BP_UpdateProgressBar(percent)
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 216-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_OnConfirmBtnLongPressFinished]
TopBarAvatarMainHD.OnConfirmBtnLongPressFinished = function(self)
  if not IsHD() then
    return
  end
  if self._wtGamepadKeyIcon then
    self._wtGamepadKeyIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 226-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_DisableGamepadFeature]
TopBarAvatarMainHD.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._assemblyConfirmHandle then
    self:RemoveInputActionBinding(self._assemblyConfirmHandle)
    self._assemblyConfirmHandle = nil
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 237-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:RegisterReddots]
TopBarAvatarMainHD.RegisterReddots = function(self)
  loginfo("TopBarAvatarMainHD:RegisterReddots")
  if Facade.ModuleManager:IsModuleValid("ReddotTrie") then
    if not self._wtFriendReddot then
      local Frienddata = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Friend, "FriendMessage_Type0")
      if Frienddata then
        self._wtFriendReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtFriend, {
          {
            reddotData = Frienddata,
            reddotStyle = {
              placeMode = EReddotPlaceMode.LeftTop
            }
          }
        })
        loginfo("TopBarAvatarMainHD:RegisterReddots Add new Friend Reddot flag = ", Frienddata.reddotFlag)
      else
        logerror("TopBarAvatarMainHD:RegisterReddots Frienddata is nil")
      end
    end
    if not self._roleReddot then
      local RoleInfoData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.RoleInfo, "RoleInfoMessage")
      if RoleInfoData then
        local playerAvatar
        for k, v in pairs(self._wtTeamMemItemList or {}) do
          if v:IsPlayer() then
            playerAvatar = v
            break
          end
        end
        local headItem = playerAvatar and playerAvatar:Wnd("CommonHeadIcon", UIWidgetBase)
        local reddotCanvas = headItem and playerAvatar:Wnd("DFCanvasPanel_110", UIWidgetBase)
        self._roleReddot = Module.ReddotTrie:RegisterStaticReddotDot(reddotCanvas or self._wtPanelBox, {
          {
            reddotData = RoleInfoData,
            reddotStyle = {
              reddotType = EReddotType.Normal,
              placeMode = EReddotPlaceMode.RightTop,
              zOrder = 10
            }
          }
        })
        loginfo("TopBarAvatarMainHD:RegisterReddots Add new RoleInfo Reddot flag = ", RoleInfoData.reddotFlag)
      else
        logerror("TopBarAvatarMainHD:RegisterReddots RoleInfoData is nil")
      end
    end
    if not self._wtRankingListReddot then
      local RankingListData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.RankingList, "RankingListMessage_Type0")
      if RankingListData then
        self._wtRankingListReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtRankingList, {
          {
            reddotData = RankingListData,
            reddotStyle = {
              placeMode = EReddotPlaceMode.LeftTop
            }
          }
        })
        loginfo("TopBarAvatarMainHD:RegisterReddots Rankinglist Flag = ", RankingListData.reddotFlag)
      else
        logerror("TopBarAvatarMainHD:RegisterReddots RankingListdata is nil")
      end
    end
  else
    logerror("TopBarAvatarMainHD:RegisterReddots reddotTrieModule is nil")
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 287-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:UnRegisterReddots]
TopBarAvatarMainHD.UnRegisterReddots = function(self)
  loginfo("TopBarAvatarMainHD:UnRegisterReddots")
  if Facade.ModuleManager:IsModuleValid("ReddotTrie") then
    if self._wtFriendReddot then
      Module.ReddotTrie:UnRegisterStaticReddotDot(self._wtFriendReddot)
    end
    if self._roleReddot then
      Module.ReddotTrie:UnRegisterStaticReddotDot(self._roleReddot)
    end
    if self._wtRankingListReddot then
      Module.ReddotTrie:UnRegisterStaticReddotDot(self._wtRankingListReddot)
    end
  else
    logerror("TopBarAvatarMainHD:UnRegisterReddots reddotTrieModule is nil")
  end
  self._wtFriendReddot = nil
  self._roleReddot = nil
  self._wtRankingListReddot = nil
end

-- Original source @TopBarAvatarMainHD.lua, lines 307-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:GamepadEnter]
TopBarAvatarMainHD.GamepadEnter = function(self)
  if not is_ui_invalid(self._wtRecruit) and IsHD() then
    self._wtRecruit:Collapsed()
    self._wtRankingList:Collapsed()
    self._wtGamepadKeyIcon:SelfHitTestInvisible()
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 315-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:GamepadExit]
TopBarAvatarMainHD.GamepadExit = function(self)
  if not is_ui_invalid(self._wtRecruit) and IsHD() then
    if Facade.ModuleManager:IsModuleValid("LobbySOLChallenge") then
      if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
        self._wtRecruit:Collapsed()
      else
        self._wtRecruit:SelfHitTestInvisible()
      end
    else
      self._wtRecruit:SelfHitTestInvisible()
    end
    self._wtRankingList:SelfHitTestInvisible()
    self._wtGamepadKeyIcon:Collapsed()
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 332-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:OnHide]
TopBarAvatarMainHD.OnHide = function(self)
  self:GamepadExit()
  print("TopBarAvatarMainHD:OnHide")
  self:UnRegisterReddots()
end

-- Original source @TopBarAvatarMainHD.lua, lines 338-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_OnEnterSafeHouse]
TopBarAvatarMainHD.OnEnterSafeHouse = function(self)
  self:RefreshSlotNums()
  self:RefreshTeam()
end

-- Original source @TopBarAvatarMainHD.lua, lines 343-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:RefreshSlotNums]
TopBarAvatarMainHD.RefreshSlotNums = function(self)
  self._wtTeamMemItemList = self._wtTeamMemItemList or {}
  self._wtAddBtnList = self._wtAddBtnList or {}
  if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    _teamMax = 3
  else
    _teamMax = 4
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtHB_AvatarList)
  for seatIndex = 1, _teamMax do
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.TopBarAvatarHD, self._wtHB_AvatarList, nil, seatIndex)
    local newAvatar = getfromweak(weakUIIns)
    if newAvatar then
      self._wtTeamMemItemList[_teamMax - seatIndex + 1] = newAvatar
    end
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtHB_AddBtnList)
  for i = 1, _teamMax - 1 do
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.TopBarAddBtnHD, self._wtHB_AddBtnList, nil, i)
    local newBtn = getfromweak(weakUIIns)
    if newBtn then
      table.insert(self._wtAddBtnList, newBtn)
    end
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 374-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:SetAddBtnVisible]
TopBarAvatarMainHD.SetAddBtnVisible = function(self, bVisible)
  if bVisible then
    self._wtHB_AddBtnList:SelfHitTestInvisible()
  else
    self._wtHB_AddBtnList:Collapsed()
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 382-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:RefreshTeam]
TopBarAvatarMainHD.RefreshTeam = function(self)
  if not rawget(Server, "TeamServer") then
    return
  end
  local memList = {}

  local function fSortMembersBySeat(members)
    local memberList = {}
    for k, v in pairs(members) do
      table.insert(memberList, v)
    end
    table.sort(memberList, function(a, b)
      return a.Seat < b.Seat
    end)
    return memberList
  end

  if Server.TeamServer:GetTeamNum() > 1 then
    local otherMembers = Server.TeamServer:GetOtherMembers()
    memList = fSortMembersBySeat(otherMembers)
    local myInfo = Server.TeamServer:GetMyInfo()
    table.insert(memList, 1, myInfo)
  else
    local member = self:BuildSelfTeamInfo()
    table.insert(memList, member)
  end
  for seatIndex = 1, _teamMax do
    if memList[seatIndex] then
      self:OnSeatInfoChanged(seatIndex, memList[seatIndex])
    else
      self:OnSeatInfoChanged(seatIndex, nil)
    end
  end
  local memNum = table.nums(memList)
  self:RefreshAddBtnList(_teamMax - memNum)
end

-- Original source @TopBarAvatarMainHD.lua, lines 424-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:RefreshAddBtnList]
TopBarAvatarMainHD.RefreshAddBtnList = function(self, num)
  for i = 1, _teamMax - 1 do
    if i <= num then
      self._wtAddBtnList[i]:SelfHitTestInvisible()
    else
      self._wtAddBtnList[i]:Collapsed()
    end
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 434-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:BuildSelfTeamInfo]
TopBarAvatarMainHD.BuildSelfTeamInfo = function(self)
  local newMember = {}
  newMember.PlayerID = Server.AccountServer:GetPlayerId()
  newMember.PlayerName = Server.RoleInfoServer.nickName or ""
  newMember.Index = 1
  newMember.PicUrl = Server.RoleInfoServer.picUrl
  newMember.Level = Server.RoleInfoServer.accountLevel
  newMember.SeasonLevel = Server.RoleInfoServer.seasonLevel
  newMember.JoinTimestamp = 0
  newMember.PlayerSimpleInfo = {}
  newMember.PlayerSimpleInfo.sol_rank_score = Server.RankingServer:GetRankScore()
  newMember.PlayerSimpleInfo.sol_rank_attended = Server.RankingServer:GetHasAttended()
  newMember.PlayerSimpleInfo.mp_rank_score = Server.TournamentServer:GetRankScore()
  newMember.PlayerSimpleInfo.mp_rank_attended = Server.TournamentServer:GetHasAttended()
  newMember.PlayerSimpleInfo.pic_url = newMember.PicUrl
  newMember.PlayerSimpleInfo.player_id = newMember.PlayerID
  newMember.PlayerSimpleInfo.level = Server.RoleInfoServer.accountLevel
  newMember.PlayerSimpleInfo.season_lvl = Server.RoleInfoServer.seasonLevel
  return newMember
end

-- Original source @TopBarAvatarMainHD.lua, lines 455-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:OnSeatInfoChanged]
TopBarAvatarMainHD.OnSeatInfoChanged = function(self, seatIndex, teammateInfo)
  if teammateInfo then
    self._wtTeamMemItemList[seatIndex]:RefreshItem(teammateInfo, seatIndex)
  else
    self._wtTeamMemItemList[seatIndex]:Reset()
  end
end

-- Original source @TopBarAvatarMainHD.lua, lines 463-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarMainHD][string:_OnMicroTypeChange]
TopBarAvatarMainHD.OnMicroTypeChange = function(self, microType)
  logwarning("TopBarAvatarMainHD:_OnMicroTypeChange", microType)
  if Server.TeamServer:GetTeamNum() > 1 then
    for k, v in pairs(self._wtTeamMemItemList) do
      if v:IsPlayer() then
        v:OnMicroTypeChanged(microType)
        break
      end
    end
  end
end

return TopBarAvatarMainHD
