-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick
-- Debug sources: @AssemblySquadPick.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblySquadPick = {}

-- Original source @AssemblySquadPick.lua, lines 49-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:Ctor]
AssemblySquadPick.Ctor = function(self)
  logwarning("AssemblySquadPick:Ctor")
  self._playerWidget01 = self:Wnd("WBP_Assembly_Label_01", LuaUIBaseView)
  self._playerWidget02 = self:Wnd("WBP_Assembly_Label_02", LuaUIBaseView)
  self._playerWidget03 = self:Wnd("WBP_Assembly_Label_03", LuaUIBaseView)
  self._playerWidget04 = self:Wnd("WBP_Assembly_Label_04", LuaUIBaseView)
  self._wtTimeText = self:Wnd("wtCurrentLevelText", UITextBlock)
  self._wtTimePanel = self:Wnd("Right", UIWidgetBase)
  self._wtMicroBtn = self:Wnd("wtMicroBtn", UIButton)
  self._wtVoiceBtn = self:Wnd("wtVoiceBtn", UIButton)
  self._wtMicroCtrlBtn = self:Wnd("WBP_ControllerButtonType_1", UIWidgetBase)
  self._wtVoiceCtrlBtn = self:Wnd("WBP_ControllerButtonType", UIWidgetBase)
  self._wtMicroIcon = self._wtMicroCtrlBtn:Wnd("Image_Icon", UIWidgetBase)
  self._wtVoiceIcon = self._wtVoiceCtrlBtn:Wnd("Image_Icon", UIWidgetBase)
  self._wtVeiwSkillBtn = self:Wnd("WBP_CommonButtonV3S1_91", DFCommonButtonOnly)
  if self._wtVeiwSkillBtn then
    self._wtVeiwSkillBtn:BP_SetMainTitle(Module.Hero.Config.Loc.HeroSkillPanelTitleName)
    self._wtVeiwSkillBtn:Event("OnClicked", self._ShowSkillPanel, self)
    if IsHD() then
      self._wtVeiwSkillBtn:Collapsed()
    end
  end
  if not IsHD() then
    if self._wtMicroBtn then
      self._wtMicroBtn:Event("OnClicked", self.OnMicroBtnClick, self)
    end
    if self._wtVoiceBtn then
      self._wtVoiceBtn:Event("OnClicked", self.OnVoiceBtnClick, self)
    end
  end
  self._wtHeroScrollBox = self:Wnd("ScrollBox_70", UIScrollBox)
  if self._wtHeroScrollBox then
    self._wtHeroScrollBox:Event("OnScrollEnd", self.OnScrollEnd, self)
  end
  self._wtHeroArmedTabGroup = UIUtil.WndTabGroupBox(self, "wtDFTabV3GroupBoxClass3Dynamic", self.OnGetTabItemCount, self.OnProcessTabItemWidget, self.OnCheckedTabIndexChanged)
  self._wtTabGroupPaddingBox = self:Wnd("PlatformPaddingBox_0", UIWidgetBase)
  if self._wtTabGroupPaddingBox then
    if Module.ArmedForce:GetIsShowHeroArmedTab() then
      self._wtTabGroupPaddingBox:SelfHitTestInvisible()
    else
      self._wtTabGroupPaddingBox:Collapsed()
    end
  end
  self._wtCurUseTipPanel = self:Wnd("DFCanvasPanel_151", UIWidgetBase)
  self._wtNameMainPanel = self:Wnd("MainContentPanel", UIWidgetBase)
  self._playerWidgetList = {
    self._playerWidget01,
    self._playerWidget02,
    self._playerWidget03,
    self._playerWidget04
  }
  for k, v in pairs(self._playerWidgetList) do
    v:Collapsed()
  end
  self.selectedHeroInsId = nil
  self.previewedHeroInsId = nil
  self._hasConfirmedOnce = false
  self._isChangingHero = false
  self.stageEndTime = 0
  self.timeLength = 0
  self.teammateReadyState = {}
  self._IndextoFashionSuitTable = {}
  self._cardInfos = {}
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  self._wtChatWidget = self:Wnd("WBP_AssemblyChatInput_HD", UIWidgetBase)
  self._wtChatBtn = self:Wnd("WBP_ControllerFunctionButtonCommand_Mobile", UIWidgetBase)
  self._wtChatCanvas = self:Wnd("WBP_ChatView_Mobile", UIWidgetBase)
  self:AddLuaEvent(Module.ArmedForce.Config.evtAssemblySquadPickProcessIsReady, self._OnProcessIsReady, self)
  self:AddLuaEvent(LuaGlobalEvents.evtSceneLoaded, self._OnSceneSubLevelLoaded, self)
  self._bNeedConflictHero = false
  self._autoPickHeroNoticePanel = self:Wnd("DFCanvasPanel_85", UIWidgetBase)
  self._autoPickHeroNoticeText = self:Wnd("DFTextBlock_90", UITextBlock)
  self._autoPickHeroNoticeShowTime = 8
  self._autoPickHeroLastTime = 5
  self._playerWaitingPickWidget01 = self:Wnd("WBP_SOLChallenge_Selecting_01", AssemblySOLChallengeSelecting)
  self._playerWaitingPickWidget02 = self:Wnd("WBP_SOLChallenge_Selecting_02", AssemblySOLChallengeSelecting)
  self._playerWaitingPickWidget03 = self:Wnd("WBP_SOLChallenge_Selecting_03", AssemblySOLChallengeSelecting)
  self._playerWaitingPickWidgetList = {
    self._playerWaitingPickWidget01,
    self._playerWaitingPickWidget02,
    self._playerWaitingPickWidget03
  }
  for k, v in pairs(self._playerWaitingPickWidgetList) do
    v:Collapsed()
  end
  self._playerId2Index = self:GenPlayerId2IdxByRoomMemberInfos(Server.MatchServer:GetRoomMemberInfos())
  self._heroId2BlockStates = {}
end

-- Original source @AssemblySquadPick.lua, lines 177-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnInitExtraData]
AssemblySquadPick.OnInitExtraData = function(self, dsRoomId, solRoomTeamRes, needWaitGameplayConfig)
  loginfo("AssemblySquadPick:OnInitExtraData", dsRoomId, needWaitGameplayConfig)
  self._dsRoomId = dsRoomId
  self._solRoomTeamRes = self:CheckToReplaceSolRoomTeamChangeInfo(Server.ArmedForceServer:GetSolRoomTeamChangeNtf(), solRoomTeamRes)
  self._needWaitGameplayConfig = needWaitGameplayConfig
  self._bNeedConflictHero = self:CheckNeedConflictHero()
  if self._bNeedConflictHero then
    loginfo("AssemblySquadPick ==> _bNeedConflictHero == true")
    self:InitTeamNowSelectedHero()
  end
  Module.ArmedForce.Config.evtDebugArmedForceLabel:AddListener(self.DebugUpdatePositionOffset, self)
end

-- Original source @AssemblySquadPick.lua, lines 193-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnOpen]
AssemblySquadPick.OnOpen = function(self)
  logwarning("AssemblySquadPick:OnOpen")
  self:AddListeners()
  if not IsHD() then
    Module.CommonBar:BindPersistentBackHandler(self.OnBackBtnClicked, self)
  end
  self:InitHeroProperties()

  local function fGetSolMusicName()
    local selfHeroId = self:GetSelfInitialHeroId()
    local bossType, isBoss = Server.HeroServer:CheckBossTypeByHeroId(selfHeroId)
    local musicName = bossType == MatchRebornBossType.RebornBossTypeNone and GlobalMusicRes.CharacterSelectSOL or GlobalMusicRes.CharacterSelectSOLSaeed
    return musicName
  end

  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode and armedForceMode == EArmedForceMode.SOL then
    Facade.SoundManager:PlayOutgameMusicByName(fGetSolMusicName())
  elseif armedForceMode and armedForceMode == EArmedForceMode.MP then
    Facade.SoundManager:PlayOutgameMusicByName(GlobalMusicRes.CharacterSelectBF)
  else
    Facade.SoundManager:PlayOutgameMusicByName(GlobalMusicRes.CharacterSelectSOL)
  end
  if IsHD() then
    self:PlayAnimation(self.WBP_Hero_MainPanel_Pc_in, 0, 1, 0, 1, false)
  else
    self:PlayAnimation(self.WBP_Hero_MainPanel_in, 0, 1, 0, 1, false)
  end
  if IsHD() then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Loading, false)
    self._hActionOpenChat = self:AddInputActionBinding("OpenChat", EInputEvent.IE_Pressed, self._OnOpenChat, self, EDisplayInputActionPriority.UI_Chat)
    local inputDelegate = UGPInputDelegates and UGPInputDelegates.Get(GetGameInstance())
    self._inputTypeChangedHandle = inputDelegate and inputDelegate.OnInputTypeChanged and inputDelegate.OnInputTypeChanged:Add(CreateCPlusCallBack(self.OnInputTypeChanged, self))
  end
  self:SetTimerToUpdateArmedTabPosition()
  if self._autoPickHeroNoticeText then
    self._autoPickHeroNoticeText:SetText(StringUtil.Key2StrFormat(Module.Hero.Config.Loc.TipAutoPickHeroNotice, {lastTime = 5}))
  end
end

-- Original source @AssemblySquadPick.lua, lines 245-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnShowBegin]
AssemblySquadPick.OnShowBegin = function(self)
  logwarning("AssemblySquadPick:OnShowBegin")
  if IsHD() then
    self:_EnableGamepadFeature(true)
  end
end

-- Original source @AssemblySquadPick.lua, lines 255-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnHideBegin]
AssemblySquadPick.OnHideBegin = function(self)
  logwarning("AssemblySquadPick:OnHideBegin")
  if IsHD() then
    self:_EnableGamepadFeature(false)
  end
end

-- Original source @AssemblySquadPick.lua, lines 265-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnShow]
AssemblySquadPick.OnShow = function(self)
  logwarning("AssemblySquadPick:OnShow")
  ArmedForceConfig.evtAssemblySquadPickOpenFinish:Invoke()
  self:SwitchBottomBarState()
end

-- Original source @AssemblySquadPick.lua, lines 273-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnHide]
AssemblySquadPick.OnHide = function(self)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "ResetVideoIds")
  logwarning("AssemblySquadPick:OnHide")
end

-- Original source @AssemblySquadPick.lua, lines 278-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnClose]
AssemblySquadPick.OnClose = function(self)
  logwarning("AssemblySquadPick:OnClose")
  self:RemoveListeners()
  if not IsHD() then
    Module.CommonBar:BindPersistentBackHandler()
  end
  if self._updateArmedTabPosTimer then
    self._updateArmedTabPosTimer:Stop()
  end
  if self._updatePositionTimer then
    self._updatePositionTimer:Stop()
  end
  if self._timer then
    self._timer:Stop()
  end
  Timer.CancelDelay(self._daojishiDelayHandle)
  Timer.CancelDelay(self._resetUpdateLabelPositionTimerDelayHandle)
  Timer.CancelDelay(self._closeSelfDelayHandle)
  self:RemoveAllLuaEvent()
  Facade.UIManager:ClearSubUIByParent(self, self._wtHeroScrollBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtCurUseTipPanel)
  ArmedForceConfig.evtAssemblySquadPickClose:Invoke()
  Facade.UIManager:CloseUIByHandle(self._microPanelHandle)
  Facade.UIManager:CloseUIByHandle(self._voicePanelHandle)
  if IsHD() then
    if self._hActionOpenChat then
      self:RemoveInputActionBinding(self._hActionOpenChat)
      self._hActionOpenChat = nil
    end
    if self._navGroup then
      WidgetUtil.RemoveNavigationGroup(self)
      self._navGroup = nil
    end
    if self._inputTypeChangedHandle then
      local inputDelegate = UGPInputDelegates and UGPInputDelegates.Get(GetGameInstance())
      if inputDelegate and inputDelegate.OnInputTypeChanged then
        inputDelegate.OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
        self._inputTypeChangedHandle = nil
      end
    end
  end
  Timer.CancelDelay(self._focusDefaultItemDelayHandle)
  Timer.CancelDelay(self._markChangingHeroFalseDelayHandle)
  Facade.SoundManager:StopBGM()
  Module.Preparation:ForwardHeroFashionSuitTable(self._IndextoFashionSuitTable)
  Module.Preparation:ForwardEquipmentData()
  self:ShowCardDisplayPanel()
end

-- Original source @AssemblySquadPick.lua, lines 336-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:AddListeners]
AssemblySquadPick.AddListeners = function(self)
  Facade.ProtoManager:AddNtfListener("CSMatchRoomSolChangeHeroNtf", self.OnCSMatchRoomSolChangeHeroNtf, self)
  Facade.ProtoManager:AddNtfListener("CSHeroSelectHeroChangeNtf", self.OnCSHeroSelectHeroChangeNtf, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager and DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateDelegate then
      self._OnlineIdUpdateHandle = DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateDelegate:Add(CreateCPlusCallBack(self.HandleOnlineIdCacheUpdate, self))
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 359-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:RemoveListeners]
AssemblySquadPick.RemoveListeners = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager and DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateDelegate and self._OnlineIdUpdateHandle then
      DFMOnlineIdentityManager.OnPS5OnlineIdCacheUpdateDelegate:Remove(self._OnlineIdUpdateHandle)
      self._OnlineIdUpdateHandle = nil
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 375-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:SetTimerToUpdateArmedTabPosition]
AssemblySquadPick.SetTimerToUpdateArmedTabPosition = function(self)
  self._updateArmedTabPosTimer = Timer:NewIns(0.5, 10)
  self._updateArmedTabPosTimer:AddListener(self.FixArmedTabPosition, self)
  self._updateArmedTabPosTimer:Start()
end

-- Original source @AssemblySquadPick.lua, lines 381-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_OnRelayConnected]
AssemblySquadPick.OnRelayConnected = function(self)
  logwarning("AssemblySquadPick:_OnRelayConnected")

  local function fCSMatchRoomGetSolRoomTeamTRes(res)
    if res.result == 0 then
      self._solRoomTeamRes = res
      local playerInfoArray = res.player_info_array
      logerror("AssemblySquadPick:Receive fCSMatchRoomGetSolRoomTeamTRes")
      logtable(res.player_info_array)
      playerInfoArray = self:_SortListByPlayerIdx(playerInfoArray)
      local playerWidgetList = self._playerWidgetList
      if IsPS5Family() then
        self:UpdatePS5OnlineIdsByPlayerInfo(res.player_info_array)
      end
      if not self._hasInitPlayerInfo then
        self._hasInitPlayerInfo = true
        self:DoSetTickTimer(res)
        self:DoInitPlayerName(res)
        self:DoInitPlayerCharacter(res)
      else
        for k, v in pairs(playerInfoArray) do
          local playerWidget = playerWidgetList[k]
          local playerIdx = self._bNeedConflictHero and v.player_idx or nil
          local avatarId = Server.HeroServer:GetFashionSuitIdByHeroData(v.hero_info)
          self:SetCharacterAvatarWithSlotId(k, avatarId)
          if not IsPS5Family() then
            playerWidget:SetInfo(v.hero_info.hero_id, v.nick_name, v.player_id, playerIdx)
          else
            local playerNickName = v.nick_name
            local platId = not v.plat_id and self._cardInfos[k] and self._cardInfos[k].plat_id
            if platId == PlatIDType.Plat_Playstation then
              local curPS5OnlineId = self:GetPS5OnlineIdByOpenId(v.player_id)
              if curPS5OnlineId ~= nil then
                playerNickName = curPS5OnlineId
              end
            end
            playerWidget:SetInfo(v.hero_info.hero_id, playerNickName, v.player_id, playerIdx)
          end
        end
      end
    else
      logerror("AssemblySquadPick:_OnRelayConnected, fCSMatchRoomGetSolRoomTeamTRes", res.result)
      self:_DoCloseUI()
    end
  end

  Server.ArmedForceServer:ReqGetSolRoomTeam(self._dsRoomId, fCSMatchRoomGetSolRoomTeamTRes)
end

-- Original source @AssemblySquadPick.lua, lines 442-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnCSMatchRoomSolChangeHeroNtf]
AssemblySquadPick.OnCSMatchRoomSolChangeHeroNtf = function(self, ntf)
  logwarning("AssemblySquadPick:OnCSMatchRoomSolChangeHeroNtf", "playerId", ntf.player_id, "heroId", ntf.hero_info.hero_id)
  local roomId = ntf.room_id
  local playerId = ntf.player_id
  local heroInfo = ntf.hero_info
  if roomId ~= self._dsRoomId then
    return
  end
  if playerId == Server.AccountServer:GetPlayerId() then
    self._isChangingHero = false
  end
  local index = -1
  local playerWidget = {}
  for k, v in pairs(self._playerWidgetList) do
    if v._playerId == playerId then
      index = k
      playerWidget = v
      break
    end
  end
  if playerWidget.SetHeroInfo then
    playerWidget:SetHeroInfo(heroInfo.hero_id)
  end
  if self._cardInfos[index] then
    self._cardInfos[index].hero_id = heroInfo.hero_id
    self._cardInfos[index].accessories = self:FilterAccessories(heroInfo.accessories)
    self:LoadImageFromCardInfo(self._cardInfos[index])
  end
  if self._bNeedConflictHero then
    self:RefreshHeroItemBlockStateForConflict()
  end
  if table.nums(self._heroId2UpperLimit or {}) > 0 then
    self:RefreshHeroItemBlockState()
  end
  if table.nums(self._heroId2UpperLimit or {}) > 0 and playerId == Server.AccountServer:GetPlayerId() and self:CheckSelfOutOfBlockCountAndReselect(self.selectedHeroInsId) then
    return
  end
  self:RefreshPlayerSelectedSquardDisplay()
  if playerId ~= Server.AccountServer:GetPlayerId() then
    local avatarId = Server.HeroServer:GetFashionSuitIdByHeroData(heroInfo)
    self:SetCharacterAvatarWithSlotId(index, avatarId)
    self._IndextoFashionSuitTable[index] = avatarId
  end
  if playerId == Server.AccountServer:GetPlayerId() then
    if self._bNeedConflictHero then
      self:RefreshAutoPickHeroNoticeVisibility(false)
    end
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.MatchCharacterSelect)
    self._hasConfirmedOnce = true
    local heroInsId
    local previewItem = self:GetHeroItemByInstId(self.previewedHeroInsId)
    local previewHeroId = previewItem and previewItem:GetHeroId()
    if previewHeroId == heroInfo.hero_id then
      heroInsId = self.previewedHeroInsId
    else
      local heroInsIdList = self:GetInsIdListByHeroId(heroInfo.hero_id)
      heroInsId = heroInsIdList and heroInsIdList[1]
    end
    local heroItem = self:GetHeroItemByInstId(heroInsId)
    if heroItem then
      if not self._bNeedConflictHero then
        local selectedHeroItem = self:GetHeroItemByInstId(self.selectedHeroInsId)
        if selectedHeroItem then
          selectedHeroItem:OnUnOperated()
          self:HideCurUseTip(selectedHeroItem:GetCurUseTipsAnchor())
          selectedHeroItem:SwitchClickAnimWidgetsVisibility(false)
        end
        heroItem:OnOperated()
        self:ShowCurUseTip(self._wtHeroScrollBox, heroItem:GetCurUseTipsAnchor())
        heroItem:SwitchClickAnimWidgetsVisibility(true)
        heroItem:PlayWidgetAnim(heroItem.WBP_Hero_HeroItem01_click)
      end
      self.selectedHeroInsId = heroInsId
      if self.previewedHeroInsId ~= self.selectedHeroInsId then
        self:OnPreviewHero(self.selectedHeroInsId)
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 543-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnCSHeroSelectHeroChangeNtf]
AssemblySquadPick.OnCSHeroSelectHeroChangeNtf = function(self, ntf)
  loginfo("AssemblySquadPick:OnCSHeroSelectHeroChangeNtf")
  self._solRoomTeamRes = self:CheckToReplaceSolRoomTeamChangeInfo(ntf, self._solRoomTeamRes)
  logtable(self._solRoomTeamRes)
  self:DoInitPlayerName(self._solRoomTeamRes)
  self:DoInitPlayerCharacter(self._solRoomTeamRes)
end

-- Original source @AssemblySquadPick.lua, lines 551-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:CheckToReplaceSolRoomTeamChangeInfo]
AssemblySquadPick.CheckToReplaceSolRoomTeamChangeInfo = function(self, changeNtf, roomTeamRes)
  loginfo("AssemblySquadPick:CheckToReplaceSolRoomTeamChangeInfo", changeNtf and changeNtf.room_id, roomTeamRes and roomTeamRes.room_id)
  if changeNtf and roomTeamRes and changeNtf.room_id == roomTeamRes.room_id then
    local newHeroInfos = {}
    for k, v in pairs(changeNtf.change_info or {}) do
      loginfo("AssemblySquadPick:CheckToReplaceSolRoomTeamChangeInfo", "playerId", v.player_id, "heroId", v.new_selected_hero and v.new_selected_hero.hero_id)
      newHeroInfos[v.player_id] = v.new_selected_hero
    end
    for k, v in pairs(roomTeamRes and roomTeamRes.player_info_array or {}) do
      v.hero_info = newHeroInfos[v.player_id] or v.hero_info
    end
    return roomTeamRes
  else
    logwarning("AssemblySquadPick:CheckToReplaceSolRoomTeamChangeInfo, roomId not match or ntf not valid!")
    return roomTeamRes
  end
end

-- Original source @AssemblySquadPick.lua, lines 572-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:RefreshPlayerSelectedSquardDisplay]
AssemblySquadPick.RefreshPlayerSelectedSquardDisplay = function(self)
  loginfo("AssemblySquadPick:RefreshPlayerSelectedSquardDisplay()")
  if not self._bNeedConflictHero then
    return
  end
  local selectedHeroIds = {}
  for k, v in pairs(self._cardInfos or {}) do
    selectedHeroIds[v.hero_id] = v.player_id
  end
  for k, v in pairs(self._heroInsIdList or {}) do
    local heroItem = self:GetHeroItemByInstId(v)
    local heroId = heroItem and heroItem:GetHeroId()
    if heroId then
      if table.containskey(selectedHeroIds, heroId) then
        local playerId = selectedHeroIds[heroId]
        local playerIdx = self._playerId2Index[playerId]
        if playerIdx then
          heroItem:RefreshPlayerIndexDisplay(playerIdx)
          self:ShowPlayerIndexNumber(heroItem, playerIdx)
        end
      else
        heroItem:RefreshPlayerIndexDisplay(-1)
        self:HidePlayerIndexNumber(heroItem)
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 603-620.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:ShowPlayerIndexNumber]
AssemblySquadPick.ShowPlayerIndexNumber = function(self, heroItem, playerIdx)
  loginfo("AssemblySquadPick:ShowPlayerIndexNumber", playerIdx)
  local tipsAnchor = heroItem:GetCurUseTipsAnchor()
  if not tipsAnchor then
    return
  end
  local insId = self:_GetNumberInsId(heroItem)
  local uiIns = self:GetPlayerIndexNumber(insId)
  if not uiIns then
    tipsAnchor:SetConstrainWidget(self._wtHeroScrollBox)
    local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.HeroSelectSOLChallengeNumber, self._wtCurUseTipPanel, insId)
    uiIns = getfromweak(weakIns)
  end
  if uiIns then
    uiIns:SelfHitTestInvisible()
    uiIns:DisplaySelectedIndex(playerIdx)
    tipsAnchor:BindTipsWidget(uiIns)
  end
end

-- Original source @AssemblySquadPick.lua, lines 622-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:HidePlayerIndexNumber]
AssemblySquadPick.HidePlayerIndexNumber = function(self, heroItem)
  loginfo("AssemblySquadPick:HidePlayerIndexNumber")
  local tipsAnchor = heroItem:GetCurUseTipsAnchor()
  if not tipsAnchor then
    return
  end
  local insId = self:_GetNumberInsId(heroItem)
  local uiIns = self:GetPlayerIndexNumber(insId)
  if uiIns then
    uiIns:Collapsed()
    uiIns:ResetCache()
    tipsAnchor:UnbindTipsWidget()
  end
end

-- Original source @AssemblySquadPick.lua, lines 636-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetPlayerIndexNumber]
AssemblySquadPick.GetPlayerIndexNumber = function(self, insId)
  local weakIns = Facade.UIManager:GetSubUI(self, UIName2ID.HeroSelectSOLChallengeNumber, insId)
  return getfromweak(weakIns)
end

-- Original source @AssemblySquadPick.lua, lines 642-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_GetNumberInsId]
AssemblySquadPick.GetNumberInsId = function(self, heroItem)
  local heroInsId = heroItem:GetInsId()
  return heroInsId and heroInsId * 100 + 1 or 0
end

-- Original source @AssemblySquadPick.lua, lines 647-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:ToggleHeroItemGrayMaskForConflict]
AssemblySquadPick.ToggleHeroItemGrayMaskForConflict = function(self, heroItem, bConflict)
  if heroItem and bConflict then
    self:ToggleHeroItemGrayMask(heroItem, true)
    local lockComp = heroItem:Wnd("WBP_SlotCompMaskSmallLock", UIWidgetBase)
    if lockComp then
      lockComp:SelfHitTestInvisible()
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 660-676.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:IsHeroBlockCountUseUpByOthers]
AssemblySquadPick.IsHeroBlockCountUseUpByOthers = function(self, heroId)
  if self._heroId2UpperLimit and self._heroId2UpperLimit[heroId] then
    local useCount = 0
    local playerId = Server.AccountServer:GetPlayerId()
    for k, v in pairs(self._cardInfos or {}) do
      if v.player_id ~= playerId and v.hero_id == heroId then
        useCount = useCount + 1
      end
    end
    if useCount >= self._heroId2UpperLimit[heroId] then
      return true
    end
  end
  return false
end

-- Original source @AssemblySquadPick.lua, lines 678-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:RefreshHeroItemBlockState]
AssemblySquadPick.RefreshHeroItemBlockState = function(self)
  loginfo("AssemblySquadPick:RefreshHeroItemBlockState")
  if self._heroId2UpperLimit then
    local heroId2UseCount = {}
    for k, v in pairs(self._cardInfos or {}) do
      if k ~= 1 then
        heroId2UseCount[v.hero_id] = heroId2UseCount[v.hero_id] or 0
        heroId2UseCount[v.hero_id] = heroId2UseCount[v.hero_id] + 1
      end
    end
    for k, v in pairs(self._heroInsIdList or {}) do
      local heroItem = self:GetHeroItemByInstId(v)
      local heroId = heroItem and heroItem:GetHeroId()
      if Server.HeroServer:IsCanUseHero(heroId) and heroItem then
        local blockStates = self._heroId2BlockStates[heroId] or {}
        if self._heroId2UpperLimit[heroId] and heroId2UseCount[heroId] and heroId2UseCount[heroId] >= self._heroId2UpperLimit[heroId] then
          self:ToggleHeroItemGrayMask(heroItem, true)
          if not table.contains(blockStates, EBlockState.HeroBlock) then
            table.insert(blockStates, EBlockState.HeroBlock)
          end
        elseif not self:HasOtherBlockState(blockStates, EBlockState.HeroBlock) then
          self:ToggleHeroItemGrayMask(heroItem, false)
          if table.contains(blockStates, EBlockState.HeroBlock) then
            table.removebyvalue(blockStates, EBlockState.HeroBlock)
          end
        end
        self._heroId2BlockStates[heroId] = blockStates
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 711-745.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:RefreshHeroItemBlockStateForConflict]
AssemblySquadPick.RefreshHeroItemBlockStateForConflict = function(self)
  local selectedHeroIds = {}
  for k, v in pairs(self._cardInfos or {}) do
    if k ~= 1 then
      selectedHeroIds[v.hero_id] = v.player_id
    end
  end
  for k, v in pairs(self._heroInsIdList or {}) do
    local heroItem = self:GetHeroItemByInstId(v)
    local heroId = heroItem and heroItem:GetHeroId()
    if heroId and Server.HeroServer:IsCanUseHero(heroId) and heroItem then
      local blockStates = self._heroId2BlockStates[heroId] or {}
      if table.containskey(selectedHeroIds, heroId) then
        self:ToggleHeroItemGrayMask(heroItem, true)
        logwarning("AssemblySquadPick:RefreshHeroItemBlockStateForConflict", heroId, "==>", selectedHeroIds[heroId])
        if not table.contains(blockStates, EBlockState.Arena) then
          table.insert(blockStates, EBlockState.Arena)
        end
      elseif not self:HasOtherBlockState(blockStates, EBlockState.Arena) then
        self:ToggleHeroItemGrayMask(heroItem, false)
        if table.contains(blockStates, EBlockState.Arena) then
          table.removebyvalue(blockStates, EBlockState.Arena)
        end
      end
      self._heroId2BlockStates[heroId] = blockStates
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 747-754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:HasOtherBlockState]
AssemblySquadPick.HasOtherBlockState = function(self, states, excludeState)
  for k, v in pairs(states or {}) do
    if v ~= excludeState then
      return true
    end
  end
  return false
end

-- Original source @AssemblySquadPick.lua, lines 756-764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:IsHeroAlreadySelectedByOthers]
AssemblySquadPick.IsHeroAlreadySelectedByOthers = function(self, heroId)
  for k, v in pairs(self._cardInfos or {}) do
    if k ~= 1 and v.hero_id == heroId then
      return true
    end
  end
  return false
end

-- Original source @AssemblySquadPick.lua, lines 768-813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:CheckSelfOutOfBlockCountAndReselect]
AssemblySquadPick.CheckSelfOutOfBlockCountAndReselect = function(self, prevHeroInsId)
  loginfo("AssemblySquadPick:CheckSelfOutOfBlockCountAndReselect", prevHeroInsId)
  if self._heroId2UpperLimit then
    local heroId = self._cardInfos[1] and self._cardInfos[1].hero_id
    if heroId then
      local heroId2UseCount = {}
      for k, v in pairs(self._cardInfos or {}) do
        if k ~= 1 then
          heroId2UseCount[v.hero_id] = heroId2UseCount[v.hero_id] or 0
          heroId2UseCount[v.hero_id] = heroId2UseCount[v.hero_id] + 1
        end
      end
      local isRanOut = false
      local newHeroInsId
      if self._heroId2UpperLimit[heroId] and (self._heroId2UpperLimit[heroId] == 0 or heroId2UseCount[heroId] and heroId2UseCount[heroId] >= self._heroId2UpperLimit[heroId]) then
        isRanOut = true
        local prevHeroItem = self:GetHeroItemByInstId(prevHeroInsId)
        local prevHeroId = prevHeroItem and prevHeroItem:GetHeroId()
        local prevHeroUseCount = heroId2UseCount[prevHeroId] or 0
        if prevHeroInsId and (not self._heroId2UpperLimit[prevHeroId] or prevHeroUseCount < self._heroId2UpperLimit[prevHeroId] and Server.HeroServer:IsCanUseHero(prevHeroId)) then
          newHeroInsId = prevHeroInsId
        else
          for k, v in pairs(self._heroInsIdList or {}) do
            local heroItem = self:GetHeroItemByInstId(v)
            local heroId = heroItem and heroItem:GetHeroId()
            local heroUseCount = heroId2UseCount[heroId] or 0
            if not self._heroId2UpperLimit[heroId] or heroUseCount < self._heroId2UpperLimit[heroId] and Server.HeroServer:IsCanUseHero(heroId) then
              local heroIdInsList = self:GetInsIdListByHeroId(heroId)
              local heroInsId = heroIdInsList and heroIdInsList[1]
              newHeroInsId = heroInsId
              break
            end
          end
        end
      end
      if isRanOut and newHeroInsId then
        logerror("AssemblySquadPick:CheckSelfOutOfBlockCountAndReselect, heroBlockCount use up!!!", heroId)
        self:OnPreviewHero(newHeroInsId)
        self:ChangeHero()
      end
      return isRanOut
    end
  end
  return false
end

-- Original source @AssemblySquadPick.lua, lines 815-851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnCSMatchRoomSolReadyNtf]
AssemblySquadPick.OnCSMatchRoomSolReadyNtf = function(self, ntf)
  logwarning("AssemblySquadPick:OnCSMatchRoomSolReadyNtf", "roomId", ntf.room_id, "playerId", ntf.player_id)
  local roomId = ntf.room_id
  local playerId = ntf.player_id
  if roomId ~= self._dsRoomId then
    return
  end
  local index = -1
  local playerWidget = {}
  for k, v in pairs(self._playerWidgetList) do
    if v._playerId == playerId then
      index = k
      playerWidget = v
      self.teammateReadyState[k] = true
      break
    end
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetTeammateState", index, true)
  if self._bNeedConflictHero then
    self:RefreshHeroItemBlockStateForConflict()
  end
  if playerId == Server.AccountServer:GetPlayerId() then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetDisplayType", "Center")
    self:ResetUpdatePositionTimer(0.1, 10)
    Timer.CancelDelay(self._resetUpdateLabelPositionTimerDelayHandle)
    self._resetUpdateLabelPositionTimerDelayHandle = Timer.DelayCall(1, function()
      self:ResetUpdatePositionTimer(1, 0)
    end, self)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.MatchBattleConfirm)
  end
end

-- Original source @AssemblySquadPick.lua, lines 853-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:ResetUpdatePositionTimer]
AssemblySquadPick.ResetUpdatePositionTimer = function(self, interval, count)
  loginfo("AssemblySquadPick:ResetUpdatePositionTimer", "interval", interval, "count", count)
  if self._updatePositionTimer then
    self._updatePositionTimer:Stop()
    self._updatePositionTimer = nil
  end
  self._updatePositionTimer = Timer:NewIns(interval, count)
  self._updatePositionTimer:AddListener(self.UpdateWidgetPosition, self)
  self._updatePositionTimer:Start()
end

-- Original source @AssemblySquadPick.lua, lines 869-873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:DebugUpdatePositionOffset]
AssemblySquadPick.DebugUpdatePositionOffset = function(self, x, y, totalY)
  posXPickOffset = x
  posYPickOffset = y
  posYOffset = totalY
end

-- Original source @AssemblySquadPick.lua, lines 875-923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:UpdateWidgetPosition]
AssemblySquadPick.UpdateWidgetPosition = function(self)
  if not self._bNeedConflictHero then
    posXPickOffset = 0
    posYPickOffset = 0
    posYOffset = 0
  else
    posYOffset = IsHD() and 900 or -100
    posXPickOffset = -100
    posYPickOffset = -150
  end
  for i = 1, #self._cardInfos do
    local position = Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "GetCharacterPositionBySlot", i)
    if position then
      local zOffset = IsHD() and 90 or 12
      position.Z = position.Z + zOffset
    end
    local uiPosition = self:WorldSpace2WidgetSpace(position, self._wtNameMainPanel)
    if uiPosition then
      local playerNameWidget = self._playerWidgetList[i]
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(playerNameWidget)
      canvasSlot:SetPosition(FVector2D(uiPosition.X, uiPosition.Y + posYOffset))
      playerNameWidget:SelfHitTestInvisible()
    end
    if uiPosition and self._bNeedConflictHero then
      local waitingPickWidgetPosition = uiPosition
      waitingPickWidgetPosition.Y = waitingPickWidgetPosition.Y + posYPickOffset + posYOffset
      waitingPickWidgetPosition.X = waitingPickWidgetPosition.X + posXPickOffset
      local waitingPickWidget = self._playerWaitingPickWidgetList[i]
      local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(waitingPickWidget)
      canvasSlot:SetPosition(FVector2D(uiPosition.X, uiPosition.Y))
      if self._cardInfos[i].hero_id == 0 then
        waitingPickWidget:SelfHitTestInvisible()
        waitingPickWidget:DisplayAnimation()
      else
        waitingPickWidget:Collapsed()
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 939-960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:DoSetTickTimer]
AssemblySquadPick.DoSetTickTimer = function(self, res)
  loginfo("AssemblySquadPick:DoSetTickTimer", "localTime", Facade.ClockManager:GetLocalTimestamp(), "endTime", res.stage_end_time)
  self.stageEndTime = res.stage_end_time - 8 + Module.ArmedForce.Config.GMPickHeroExtraTime
  self._hasAutoPickHero = false
  self._hasShowAutoPickNotice = false
  self._timer = Timer:NewIns(1, 0)
  self._timer:AddListener(self.Tick, self)
  self._timer:Start()
  self:Tick()
  local tickTitle = self:Wnd("DFTextBlock_234", UITextBlock)
  if tickTitle then
    tickTitle:SetText(Module.Hero.Config.Loc.PleaseSelectHero)
  end
  self:ResetUpdatePositionTimer(0.1, 10)
  Timer.CancelDelay(self._resetUpdateLabelPositionTimerDelayHandle)
  self._resetUpdateLabelPositionTimerDelayHandle = Timer.DelayCall(1, function()
    self:ResetUpdatePositionTimer(1, 0)
  end, self)
end

-- Original source @AssemblySquadPick.lua, lines 962-1097.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:DoInitPlayerName]
AssemblySquadPick.DoInitPlayerName = function(self, res)
  loginfo("AssemblySquadPick:DoInitPlayerName")
  local teamInfoTable = {
    room_id = res.room_id,
    room_start_time = res.room_start_time,
    stage_end_time = res.stage_end_time,
    player_info_array = {}
  }
  for k, v in pairs(res.player_info_array) do
    teamInfoTable.player_info_array[k] = {
      player_id = v.player_id,
      hero_id = v.hero_info.hero_id,
      nick_name = v.nick_name,
      player_idx = v.player_idx,
      is_bot = v.is_bot
    }
    local heroInfo = v.hero_info
    local accessories = self:FilterAccessories(heroInfo.accessories)
    self._cardInfos[k] = {
      player_idx = v.player_idx,
      player_id = v.player_id,
      nick_name = v.nick_name,
      hero_id = heroInfo.hero_id,
      accessories = accessories,
      title = v.title,
      honor_mark = v.honor_mark,
      rank_title_adcode = v.rank_title_adcode,
      rank_title_rank_no = v.rank_title_rank_no,
      is_bot = v.is_bot,
      roll_battle_pass_level = v.roll_battle_pass_level
    }
  end
  self._cardInfos = self:_SortListByPlayerIdx(self._cardInfos)
  logtable(teamInfoTable, true)
  if self._bNeedConflictHero then
    self:RefreshHeroItemBlockStateForConflict()
  end
  if table.nums(self._heroId2UpperLimit or {}) > 0 then
    self:RefreshHeroItemBlockState()
  end
  for k, v in pairs(self._cardInfos) do
    self:LoadImageFromCardInfo(v)
  end
  self:_InitMemberMicroState()
  local playerWidgetList = self._playerWidgetList
  local playerInfoArray = res.player_info_array
  playerInfoArray = self:_SortListByPlayerIdx(playerInfoArray)
  for k, v in pairs(playerInfoArray) do
    local playerWidget = playerWidgetList[k]
    local playerIdx = self._bNeedConflictHero and v.player_idx or nil
    if v.player_id == Server.AccountServer:GetPlayerId() then
      self._playerWidget = playerWidget
    end
    if not IsPS5Family() then
      playerWidget:SetInfo(v.hero_info.hero_id, v.nick_name, v.player_id, playerIdx)
    else
      local playerNickName = v.nick_name
      local platId = not v.plat_id and self._cardInfos[k] and self._cardInfos[k].plat_id
      if platId == PlatIDType.Plat_Playstation then
        local curPS5OnlineId = self:GetPS5OnlineIdByOpenId(v.player_id)
        if curPS5OnlineId ~= nil then
          playerNickName = curPS5OnlineId
        end
      end
      playerWidget:SetInfo(v.hero_info.hero_id, playerNickName, v.player_id, playerIdx)
    end
    if IsConsole() then
      if Server.AccountServer:IsCrossPlat() then
        logerror("AssemblySquadPick:DoInitPlayerName v.plat_id", v.plat_id)
        if v.plat_id and v.plat_id ~= PlatIDType.Plat_Invalid then
          playerWidget:SetPlatformIDType(v.plat_id)
          if self._cardInfos[k].player_id == v.player_id then
            self._cardInfos[k].plat_id = v.plat_id
          end
        else
          self:_SetPlayerPlatfomIcon(v.player_id, k, playerWidget)
        end
      else
        logerror("AssemblySquadPick:DoInitPlayerName IsCrossPlat is false")
        playerWidget:SetPlatformIDType(nil)
        if self._cardInfos[k].player_id == v.player_id then
          self._cardInfos[k].plat_id = nil
        end
      end
    end
  end
  if table.nums(self._heroId2UpperLimit or {}) > 0 and self:CheckSelfOutOfBlockCountAndReselect() then
    return
  end
  if not self._bNeedConflictHero then
    local selfInfo = self._cardInfos[1]
    if selfInfo then
      local insIdList = self:GetInsIdListByHeroId(selfInfo.hero_id)
      local defaultInsId = insIdList and insIdList[1]
      local heroItem = self:GetHeroItemByInstId(defaultInsId)
      if heroItem then
        heroItem:OnOperated()
        self:ShowCurUseTip(self._wtHeroScrollBox, heroItem:GetCurUseTipsAnchor())
        heroItem:SwitchClickAnimWidgetsVisibility(true)
        heroItem:PlayWidgetAnim(heroItem.WBP_Hero_HeroItem01_click)
        self:OnPreviewHero(defaultInsId)
        self.selectedHeroInsId = defaultInsId
        self.previewedHeroInsId = defaultInsId
      else
        local selfHeroId = self:GetSelfInitialHeroId()
        local bossType, isBoss = Server.HeroServer:CheckBossTypeByHeroId(selfHeroId)
        if bossType ~= MatchRebornBossType.RebornBossTypeNone and isBoss then
          self:RefreshSelfCharacter(selfHeroId)
        else
          logerror("AssemblySquadPick:DoInitPlayerName default heroItem not found", "heroInsId", defaultInsId)
        end
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 1099-1111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:RefreshSelfCharacter]
AssemblySquadPick.RefreshSelfCharacter = function(self, heroId)
  loginfo("AssemblySquadPick:RefreshSelfCharacter", heroId)
  local fashionSuitId = Server.HeroServer:GetFashionSuitIdByHeroId(heroId)
  self:SetCharacterAvatarWithSlotId(1, fashionSuitId)
  self:OnHighLevelFashionSelected(heroId, fashionSuitId)
  self._IndextoFashionSuitTable[1] = fashionSuitId
  local playerWidget = self:GetPlayerWidget()
  if playerWidget then
    playerWidget:SetHeroInfo(heroId)
  else
    logerror("AssemblySquadPick:RefreshSelfCharacter, playerWidget not valid")
  end
end

-- Original source @AssemblySquadPick.lua, lines 1113-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:PresetLightLevel]
AssemblySquadPick.PresetLightLevel = function(self, heroId)
  loginfo("AssemblySquadPick:PresetLightLevel", heroId)
  local fashionSuitId = Server.HeroServer:GetFashionSuitIdByHeroId(heroId)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "LoadAndSetLightLevel", fashionSuitId)
end

-- Original source @AssemblySquadPick.lua, lines 1119-1128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:FilterAccessories]
AssemblySquadPick.FilterAccessories = function(self, accessories)
  loginfo("AssemblySquadPick:FilterAccessories")
  local filtedAccessories = {}
  for k, v in pairs(accessories or {}) do
    if v.is_selected then
      table.insert(filtedAccessories, v)
    end
  end
  return filtedAccessories
end

-- Original source @AssemblySquadPick.lua, lines 1131-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetPlayerWidget]
AssemblySquadPick.GetPlayerWidget = function(self)
  return self._playerWidget
end

-- Original source @AssemblySquadPick.lua, lines 1135-1142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetSelfInitialHeroId]
AssemblySquadPick.GetSelfInitialHeroId = function(self)
  local playerId = Server.AccountServer:GetPlayerId()
  for k, v in pairs(self._solRoomTeamRes and self._solRoomTeamRes.player_info_array or {}) do
    if v.player_id == playerId then
      return v.hero_info.hero_id
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 1144-1273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:InitHeroProperties]
AssemblySquadPick.InitHeroProperties = function(self)
  loginfo("AssemblySquadPick:InitHeroProperties")
  local selfHeroId = self:GetSelfInitialHeroId()
  local bossType, isBoss = Server.HeroServer:CheckBossTypeByHeroId(selfHeroId)
  self._heroId2UpperLimit = {}
  local AllHeros = {}
  if bossType == MatchRebornBossType.RebornBossTypeNone then
    local heroBlockConfig = Server.ArmedForceServer:GetHeroBlockConfig()
    local matchModeId = Server.MatchServer:GetMatchId()
    for k, v in pairs(heroBlockConfig and heroBlockConfig.block_config_item or {}) do
      if v.match_mode_id == matchModeId then
        self._heroId2UpperLimit[v.hero_id] = v.upper_limit
      end
    end
    AllHeros = Server.HeroServer:GetHeroData()
    local newAllHeros = {}
    for k, v in pairs(AllHeros or {}) do
      if not self._heroId2UpperLimit[v.hero_id] or self._heroId2UpperLimit[v.hero_id] ~= 0 then
        table.insert(newAllHeros, v)
      end
    end
    AllHeros = newAllHeros
  elseif not isBoss then
    AllHeros = table.tolist(Server.HeroServer:GetHeroData(bossType, 2))
  end
  logwarning("AssemblySquadPick:InitHeroProperties", "HeroNum", table.nums(AllHeros or {}), "bossType", bossType, "isBoss", isBoss, "selfHeroId", selfHeroId)
  if AllHeros[1] and AllHeros[1].armed_force_id and AllHeros[1].expert_id then
    table.sort(AllHeros, function(a, b)
      if a.armed_force_id ~= b.armed_force_id then
        return a.armed_force_id < b.armed_force_id
      else
        return a.expert_id < b.expert_id
      end
    end)
  else
    logerror("AssemblySquadPick:InitHeroProperties, heroData field is inVaid!!!")
    logtable(AllHeros, true)
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtHeroScrollBox)
  self._heroArmedId2HeroInsIds = {}
  self._heroInsIdList = {}
  local cachedClickCB = CreateCallBack(self.OnHeroClicked, self)
  local cachedHoverCB = CreateCallBack(self.OnHeroHovered, self)
  local cachedEnterCB = CreateCallBack(self.OnHeroEnter, self)
  local cachedLeaveCB = CreateCallBack(self.OnHeroLeave, self)
  local bHideArmedForceIcon = bossType ~= MatchRebornBossType.RebornBossTypeNone
  local _index = 0
  for _, v in pairs(AllHeros) do
    _index = _index + 1
    local heroListItem = self:GetHeroListItemByInstId(v.armed_force_id)
    if not heroListItem then
      local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.HeroMainViewHeroListItem, self._wtHeroScrollBox, v.armed_force_id)
      heroListItem = getfromweak(weakIns)
      local armedForceName = HeroHelperTool.GetHeroArmedForceName(v.hero_id)
      if heroListItem then
        heroListItem:SetTitle(armedForceName)
        if bHideArmedForceIcon then
          heroListItem:HideTitle()
        end
      end
    end
    local heroItem
    local repeatedNum = math.max(1, Module.ArmedForce.Config.GMPickHeroRepeatedHeroNum)
    for i = 1, repeatedNum do
      local insId = tonumber(v.hero_id .. i)
      heroItem = heroListItem and heroListItem:AddHeroItem(insId)
      self._heroArmedId2HeroInsIds[v.armed_force_id] = self._heroArmedId2HeroInsIds[v.armed_force_id] or {}
      table.insert(self._heroArmedId2HeroInsIds[v.armed_force_id], insId)
      if IsHD() and heroItem then
        heroItem._bIsOpenNavClick = true
      end
      local data = {
        index = _index,
        heroId = v.hero_id,
        insId = insId,
        caller = self,
        fCallback = cachedClickCB,
        fHoverCallback = cachedHoverCB,
        fEnterCallback = cachedEnterCB,
        fLeaveCallback = cachedLeaveCB,
        bHideArmedForceIcon = bHideArmedForceIcon,
        useSelectColor = true
      }
      if heroItem then
        heroItem:InitData(data, true)
        if self._bNeedConflictHero then
          heroItem:InitPlayerIndexWidget()
        end
        local unlock = Server.HeroServer:IsCanUseHero(v.hero_id)
        heroItem:ToggleLockMask(not unlock)
        heroItem:SetAbandonDefaultSelect(true)
        table.insert(self._heroInsIdList, insId)
        logwarning("AssemblySquadPick:InitHeroProperties", "heroInsId", insId)
      end
    end
  end
  Module.ArmedForce.Config.evtAssemblySquadPickProcessIsReady:Invoke(ProcessItems.HeroItems)
  self._wtHeroArmedTabGroup:RefreshTab()
  if #self._heroInsIdList <= 20 then
    local idx = 1
    for k, v in pairs(self._heroInsIdList) do
      local heroItem = self:GetHeroItemByInstId(v)
      if heroItem then
        heroItem:PlayShowAnim(idx * 0.03 + 0.05)
      end
      idx = idx + 1
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 1275-1299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:FixArmedTabPosition]
AssemblySquadPick.FixArmedTabPosition = function(self)
  self:ForceLayoutPrepass()
  local scrollBoxGeometry = self._wtHeroScrollBox:GetCachedGeometry()
  local scrollBoxAbsPos = scrollBoxGeometry and scrollBoxGeometry:GetAbsolutePosition()
  local mainCanvasGeometry = self._wtNameMainPanel:GetCachedGeometry()
  local scrollBoxLocalPosToMainCanvas = mainCanvasGeometry and mainCanvasGeometry:AbsoluteToLocal(scrollBoxAbsPos)
  loginfo("AssemblySquadPick:FixArmedTabPosition", scrollBoxAbsPos, scrollBoxLocalPosToMainCanvas)
  if scrollBoxAbsPos and scrollBoxAbsPos.X ~= 0 and scrollBoxAbsPos.Y ~= 0 and scrollBoxLocalPosToMainCanvas then
    local isOverLength = self:GetIsScrollBoxLengthOverSizeBox()
    local contentPaddingLeft = self:GetContentPaddingLeft()
    local offsetX = isOverLength and 0 or contentPaddingLeft
    local paddingBoxCanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtTabGroupPaddingBox)
    local FAnchors = import("Anchors")
    local anchor = FAnchors()
    anchor.Minimum = FVector2D(0, 0)
    anchor.Maximum = FVector2D(0, 0)
    paddingBoxCanvasSlot:SetAnchors(anchor)
    paddingBoxCanvasSlot:SetAlignment(FVector2D(0, 1))
    paddingBoxCanvasSlot:SetPosition(FVector2D(scrollBoxLocalPosToMainCanvas.X + offsetX, scrollBoxLocalPosToMainCanvas.Y - 10))
    self._wtTabGroupPaddingBox:SetPadding(FMargin(0, 0, 0, 0))
  end
end

-- Original source @AssemblySquadPick.lua, lines 1301-1306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnHeroClicked]
AssemblySquadPick.OnHeroClicked = function(self, heroItem)
  logwarning("AssemblySquadPick:OnHeroClicked")
  self:DoHeroClick(heroItem)
  self:ChangeHero()
end

-- Original source @AssemblySquadPick.lua, lines 1308-1312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:DoHeroClick]
AssemblySquadPick.DoHeroClick = function(self, heroItem)
  local heroInsId = heroItem:GetInsId()
  self:OnPreviewHero(heroInsId)
  ArmedForceConfig.evtAssemblySquadPickHeroClicked:Invoke()
end

-- Original source @AssemblySquadPick.lua, lines 1318-1323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnHeroEnter]
AssemblySquadPick.OnHeroEnter = function(self, heroItem)
  if WidgetUtil.IsGamepad() then
    self:DoHeroClick(heroItem)
    self._hoveredHeroId = heroItem and heroItem:GetHeroId()
  end
end

-- Original source @AssemblySquadPick.lua, lines 1325-1327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnHeroLeave]
AssemblySquadPick.OnHeroLeave = function(self, heroItem)
end

-- Original source @AssemblySquadPick.lua, lines 1329-1336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetTabIndexByHeroInsId]
AssemblySquadPick.GetTabIndexByHeroInsId = function(self, heroInsId)
  loginfo("AssemblySquadPick:GetTabIndexByHeroInsId", heroInsId)
  for k, v in pairs(self._heroArmedId2HeroInsIds or {}) do
    if table.contains(v, heroInsId) then
      return k - 1
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 1338-1382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnPreviewHero]
AssemblySquadPick.OnPreviewHero = function(self, heroInsId)
  loginfo("AssemblySquadPick:OnPreviewHero", heroInsId)
  if heroInsId == self.previewedHeroInsId then
    return
  end
  local heroItem = self:GetHeroItemByInstId(heroInsId)
  local heroId = heroItem and heroItem:GetHeroId()
  if not Server.HeroServer:IsCanUseHero(heroId) then
    Module.CommonTips:ShowSimpleTip(Module.Hero.Config.Loc.TipHeroLock)
    return
  end
  if self._bNeedConflictHero and heroId and self:IsHeroAlreadySelectedByOthers(heroId) then
    Module.CommonTips:ShowSimpleTip(Module.Hero.Config.Loc.TipHeroAlreadySelectedByOthers)
    return
  end
  if table.nums(self._heroId2UpperLimit or {}) > 0 and self:IsHeroBlockCountUseUpByOthers(heroId) then
    Module.CommonTips:ShowSimpleTip(Module.Hero.Config.Loc.HeroBlockCountUseUp or "?")
    return
  end
  if self.previewedHeroInsId then
    local heroItem = self:GetHeroItemByInstId(self.previewedHeroInsId)
    if heroItem then
      heroItem:OnUnSelect()
    end
  end
  local currentHeroItem = self:GetHeroItemByInstId(heroInsId)
  if currentHeroItem then
    currentHeroItem:OnSelect()
    if self._bNeedConflictHero then
      currentHeroItem:SetIsSelected(false)
    end
    self._wtHeroArmedTabGroup:SetTabIndex(self:GetTabIndexByHeroInsId(heroInsId), false)
    self:TryScrollHeroItemIntoView(currentHeroItem)
    self.previewedHeroInsId = heroInsId
  end
  self:RefreshSelfCharacter(heroId)
end

-- Original source @AssemblySquadPick.lua, lines 1384-1395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:TryScrollHeroItemIntoView]
AssemblySquadPick.TryScrollHeroItemIntoView = function(self, heroItem)
  loginfo("AssemblySquadPick:TryScrollHeroItemIntoView")
  if heroItem then
    local offsetLeft, offsetRight = self:GetScrollOffsetsForItemIntoView(heroItem)
    local curOffset = self._wtHeroScrollBox:GetScrollOffset()
    if offsetRight > curOffset or offsetLeft < curOffset then
      self._wtHeroScrollBox:ScrollToOffset(offsetRight > curOffset and offsetRight or offsetLeft)
    end
  else
    logerror("AssemblySquadPick:TryScrollHeroItemIntoView, heroItem is nil!!!")
  end
end

-- Original source @AssemblySquadPick.lua, lines 1397-1418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnHighLevelFashionSelected]
AssemblySquadPick.OnHighLevelFashionSelected = function(self, heroId, inFashionId)
  loginfo("AssemblySquadPick:OnHighLevelFashionSelected", heroId, inFashionId)
  local isHighLevel = HeroLogic.IsHighLevel(inFashionId)
  local playId = isHighLevel and inFashionId or heroId
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "LoadSceneBP", "None", inFashionId)
  local fashionDownloaded = Module.ExpansionPackCoordinator:GetDownloadCategary(tostring(inFashionId))
  local displayFashionId = playId
  if not fashionDownloaded then
    displayFashionId = HeroHelperTool.GetDefaultFashionIdByHeroId(tostring(heroId))
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SwitchVideoMaterial", displayFashionId)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "LoadAndSetLightLevel", inFashionId)
end

-- Original source @AssemblySquadPick.lua, lines 1420-1425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnInputTypeChanged]
AssemblySquadPick.OnInputTypeChanged = function(self, inputType)
  loginfo("AssemblySquadPick:OnInputTypeChanged", inputType)
  if self:IsVisible() then
    self:SwitchBottomBarState(inputType)
  end
end

-- Original source @AssemblySquadPick.lua, lines 1427-1443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:SwitchBottomBarState]
AssemblySquadPick.SwitchBottomBarState = function(self, inputType)
  loginfo("AssemblySquadPick:SwitchBottomBarState", inputType)
  inputType = inputType or WidgetUtil.GetCurrentInputType()
  local summaryList = {}
  if inputType == EGPInputType.Gamepad then
    summaryList = {
      {
        actionName = "SelectHero",
        func = self.ChangeHero,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      },
      {
        actionName = "ViewSkillsSquadPick",
        func = self._ShowSkillPanel,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      }
    }
  else
    summaryList = {
      {
        actionName = "ViewSkillsSquadPick",
        func = self._ShowSkillPanel,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      }
    }
  end
  Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
end

-- Original source @AssemblySquadPick.lua, lines 1449-1502.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:ChangeHero]
AssemblySquadPick.ChangeHero = function(self)
  loginfo("AssemblySquadPick:ChangeHero")
  if WidgetUtil.IsGamepad() and not Server.HeroServer:IsCanUseHero(self._hoveredHeroId) then
    return
  end
  if self._bNeedConflictHero and self.previewedHeroInsId then
    local heroItem = self:GetHeroItemByInstId(self.previewedHeroInsId)
    local heroId = heroItem and heroItem:GetHeroId()
    if heroId and self:IsHeroAlreadySelectedByOthers(heroId) then
      logwarning("AssemblySquadPick:ChangeHero, heroId is already selected by others")
      return
    end
  end
  if self._isChangingHero then
    logerror("AssemblySquadPick:ChangeHero, is changing hero！！！")
    return
  end

  local function fOnSetSolRoomHeroRes(res)
    if res.result ~= 0 then
      logerror("AssemblySquadPick:ChangeHero, fOnSetSolRoomHeroRes", res.result)
      if self.selectedHeroInsId then
        self:OnPreviewHero(self.selectedHeroInsId)
      else
        self:RefreshSelfCharacter(0)
      end
    end
  end

  if self.previewedHeroInsId then
    if self.previewedHeroInsId ~= self.selectedHeroInsId then
      local heroItem = self:GetHeroItemByInstId(self.previewedHeroInsId)
      local heroId = heroItem and heroItem:GetHeroId()
      if heroId then
        self._isChangingHero = true
        Timer.CancelDelay(self._markChangingHeroFalseDelayHandle)
        self._markChangingHeroFalseDelayHandle = Timer.DelayCall(2, function()
          self._isChangingHero = false
        end)
        Server.ArmedForceServer:ReqSetSolRoomHero(self._dsRoomId, heroId, fOnSetSolRoomHeroRes)
      else
        logerror("AssemblySquadPick:ChangeHero heroId is nil!!!")
      end
    else
      logwarning("AssemblySquadPick:ChangeHero previewedHeroInsId == selectedHeroInsId!")
    end
  else
    logerror("AssemblySquadPick:ChangeHero previewedHeroInsId is nil!!!")
  end
end

-- Original source @AssemblySquadPick.lua, lines 1504-1507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:ReqRandomHero]
AssemblySquadPick.ReqRandomHero = function(self)
  logwarning("AssemblySquadPick:ReqRandomHero()!!!")
  Server.ArmedForceServer:ReqSetSolRoomHeroAuto(self._dsRoomId)
end

-- Original source @AssemblySquadPick.lua, lines 1509-1522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:SetHeroReady]
AssemblySquadPick.SetHeroReady = function(self)
  logwarning("AssemblySquadPick:SetHeroReady")
  MemoryTool.ProcessReleaseResourceOnSOLHeroReady()
  if self.selectedHeroInsId and self.selectedHeroInsId ~= self.previewedHeroInsId then
    self:OnPreviewHero(self.selectedHeroInsId)
  elseif self.selectedHeroInsId then
    self:TryScrollHeroItemIntoView(self:GetHeroItemByInstId(self.selectedHeroInsId))
  end
  Server.ArmedForceServer:ReqSolReady(self._dsRoomId)
  ArmedForceConfig.evtAssemblySquadPickConfirmClicked:Invoke()
end

-- Original source @AssemblySquadPick.lua, lines 1524-1588.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:Tick]
AssemblySquadPick.Tick = function(self)
  self._remainTime = self.stageEndTime - Facade.ClockManager:GetLocalTimestamp()
  if self._remainTime > 10 then
    if self._wtTimeText then
      self._wtTimeText:SetText(self._remainTime)
    end
  elseif self._remainTime > 0 then
    if self._remainTime <= 5 then
      if self._remainTime == 5 and not self._isSetTextColor then
        self._isSetTextColor = true
        if self._wtTimeText then
          local color = Facade.ColorManager:GetSlateColor("Highlight01")
          self._wtTimeText:SetColorAndOpacity(color)
        end
      end
      if self._bNeedConflictHero and not self._hasAutoPickHero and not self:SelfHasPickHero() then
        self._hasAutoPickHero = true
        self:ReqRandomHero()
      end
      self:PlayAnimation(self.WBP_Hero_MainPanel_daojishi02, 0, 1, 0, 1, false)
      Timer.CancelDelay(self._daojishiDelayHandle)
      self._daojishiDelayHandle = Timer.DelayCall(self.WBP_Hero_MainPanel_daojishi02:GetEndTime() * 0.6, function(self)
        if self._wtTimeText then
          self._wtTimeText:SetText(self._remainTime)
        end
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.CharacterSelectCountdownStage2)
      end, self)
    else
      if self._bNeedConflictHero and self._remainTime <= self._autoPickHeroNoticeShowTime and not self._hasShowAutoPickNotice and not self:SelfHasPickHero() then
        self._hasShowAutoPickNotice = true
        self:RefreshAutoPickHeroNoticeVisibility(true)
      end
      if self._wtTimeText then
        self._wtTimeText:SetText(self._remainTime)
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.CharacterSelectCountdownStage1)
      end
    end
  else
    self._wtTimePanel:Collapsed()
    self._timer:Stop()
    logwarning("AssemblySquadPick:Tick timerStop")
    self._wtHeroScrollBox:HitTestInvisible()
    for k, v in pairs(self._heroInsIdList) do
      if v ~= self.selectedHeroInsId then
        local heroItem = self:GetHeroItemByInstId(v)
        if heroItem and Server.HeroServer:IsCanUseHero(heroItem:GetHeroId()) then
          self:ToggleHeroItemGrayMask(heroItem, true)
        end
      end
    end
    self:SetHeroReady()
    self._closeSelfDelayHandle = Timer.DelayCall(2, function(self)
      self:CloseSelf()
    end, self)
  end
end

-- Original source @AssemblySquadPick.lua, lines 1590-1605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:ToggleHeroItemGrayMask]
AssemblySquadPick.ToggleHeroItemGrayMask = function(self, heroItem, bGray)
  if heroItem then
    if bGray then
      heroItem:ToggleLockMask(true)
      local lockComp = heroItem:Wnd("WBP_SlotCompMaskSmallLock", UIWidgetBase)
      local lockIcon1 = lockComp and lockComp:Wnd("Image_Lock_Up", UIWidgetBase)
      local lockIcon2 = lockComp and lockComp:Wnd("Image_Lock_Down", UIWidgetBase)
      if lockIcon1 and lockIcon2 then
        lockIcon1:Collapsed()
        lockIcon2:Collapsed()
      end
    else
      heroItem:ToggleLockMask(false)
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 1607-1610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:ShowCardDisplayPanel]
AssemblySquadPick.ShowCardDisplayPanel = function(self)
  loginfo("AssemblySquadPick:ShowCardDisplayPanel")
  Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyCardDisplay, nil, nil, self._cardInfos, self._IndextoFashionSuitTable, self._needWaitGameplayConfig)
end

-- Original source @AssemblySquadPick.lua, lines 1612-1616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:CloseSelf]
AssemblySquadPick.CloseSelf = function(self)
  loginfo("AssemblySquadPick:CloseSelf")
  Module.ArmedForce.Config.evtAssemblySquadPickReadyToClose:Invoke()
  Facade.UIManager:CloseUI(self)
end

-- Original source @AssemblySquadPick.lua, lines 1618-1656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnMicroBtnClick]
AssemblySquadPick.OnMicroBtnClick = function(self)
  loginfo("AssemblySquadPick:OnMicroBtnClick")
  if not IsHD() then
    loginfo("AssemblySquadPick:OnMicroBtnClick not hd")
    Facade.UIManager:CloseUIByHandle(self._microPanelHandle)
    Facade.UIManager:CloseUIByHandle(self._voicePanelHandle)
    local anchor, center, offset = self:GetCorretMicPanelParam()
    self._microPanelHandle = Module.GVoice:OpenMicPanel(self._wtMicroBtn, function(self, uiIns)
      if self._wtMicroBtn and self._wtMicroBtn.SetVisibility then
        self._wtMicroBtn:SetVisibility(ESlateVisibility.HitTestInvisible)
      end
      if self._wtMicroCtrlBtn and self._wtMicroCtrlBtn.SetIsPressed then
        self._wtMicroCtrlBtn:SetIsPressed(true)
      end
    end, self, anchor, center, offset, CreateCallBack(function(self)
      if self._wtMicroBtn and self._wtMicroBtn.SetVisibility then
        self._wtMicroBtn:SetVisibility(ESlateVisibility.Visible)
      end
      if self._wtMicroCtrlBtn and self._wtMicroCtrlBtn.SetIsPressed then
        self._wtMicroCtrlBtn:SetIsPressed(false)
      end
      local microType = Module.GVoice:GetMicrophoneButtonType()
      local micIcon = Module.GVoice:GetMicrophoneButtonImagePath(microType)
      if self._wtMicroIcon and self._wtMicroIcon.AsyncSetImagePath then
        self._wtMicroIcon:AsyncSetImagePath(micIcon)
      end
      self:_RefreshSelfLabelMicroType(microType)
    end, self))
  else
    loginfo("AssemblySquadPick:OnMicroBtnClick is hd")
  end
end

-- Original source @AssemblySquadPick.lua, lines 1659-1670.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetCorretMicPanelParam]
AssemblySquadPick.GetCorretMicPanelParam = function(self)
  local anchor = LuaGlobalConst.TOP_RIGHT_VECTOR
  local center = LuaGlobalConst.TOP_LEFT_VECTOR
  local offset = FVector2D(5, 5)
  anchor = self.ChatVoiceBtnAnchor or anchor
  center = self.ChatVoiceBtnCenter or center
  offset = self.ChatVoiceBtnOffset or offset
  return anchor, center, offset
end

-- Original source @AssemblySquadPick.lua, lines 1672-1706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnVoiceBtnClick]
AssemblySquadPick.OnVoiceBtnClick = function(self)
  loginfo("AssemblySquadPick:OnVoiceBtnClick")
  if not IsHD() then
    loginfo("AssemblySquadPick:OnVoiceBtnClick not hd")
    Facade.UIManager:CloseUIByHandle(self._microPanelHandle)
    Facade.UIManager:CloseUIByHandle(self._voicePanelHandle)
    local anchor, center, offset = self:GetCorretSpeakPanelParam()
    self._voicePanelHandle = Module.GVoice:OpenSpeakerPanel(self._wtMicroBtn, function(self, uiIns)
      if self._wtVoiceBtn and self._wtVoiceBtn.SetVisibility then
        self._wtVoiceBtn:SetVisibility(ESlateVisibility.HitTestInvisible)
      end
      if self._wtVoiceCtrlBtn and self._wtVoiceCtrlBtn.SetIsPressed then
        self._wtVoiceCtrlBtn:SetIsPressed(true)
      end
    end, self, anchor, center, offset, CreateCallBack(function(self)
      if self._wtVoiceBtn and self._wtVoiceBtn.SetVisibility then
        self._wtVoiceBtn:SetVisibility(ESlateVisibility.Visible)
      end
      if self._wtVoiceCtrlBtn and self._wtVoiceCtrlBtn.SetIsPressed then
        self._wtVoiceCtrlBtn:SetIsPressed(false)
      end
      local speakerbuttonType = Module.GVoice:GetSpeakerButtonType()
      local icon = Module.GVoice:GetSpeakerButtonImagePath(speakerbuttonType)
      if self._wtVoiceIcon and self._wtVoiceIcon.AsyncSetImagePath then
        self._wtVoiceIcon:AsyncSetImagePath(icon)
      end
    end, self))
  else
    loginfo("AssemblySquadPick:OnVoiceBtnClick is hd")
  end
end

-- Original source @AssemblySquadPick.lua, lines 1711-1726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:CheckToHideUseTip]
AssemblySquadPick.CheckToHideUseTip = function(self, scrollOffset)
  loginfo("AssemblySquadPick:CheckToHideUseTip", scrollOffset)
  local selectedItem = self:GetHeroItemByInstId(self.selectedHeroInsId)
  if selectedItem then
    local offsetLeft, offsetRight = self:GetScrollOffsetsForItemIntoView(selectedItem)
    local itemSizeX = self:GetItemSizeX()
    local limitOffsetLeft = offsetLeft + itemSizeX
    local limitOffsetRight = offsetRight - itemSizeX
    if scrollOffset < limitOffsetRight or scrollOffset > limitOffsetLeft then
      local useTipIns = self:GetCurUseTip()
      if useTipIns then
        useTipIns:Collapsed()
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 1728-1748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:ShowCurUseTip]
AssemblySquadPick.ShowCurUseTip = function(self, tipsConstrainWidget, tipsAnchor)
  loginfo("AssemblySquadPick:ShowCurUseTip")
  if tipsAnchor and tipsConstrainWidget then
    tipsAnchor:SetConstrainWidget(tipsConstrainWidget)
    local uiIns = self:GetCurUseTip()
    if uiIns then
      uiIns:SelfHitTestInvisible()
      uiIns:PlayWidgetAnim(uiIns.WBP_Hero_SelectTips_in)
      tipsAnchor:BindTipsWidget(uiIns)
    else
      local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.HeroSelectTips, self._wtCurUseTipPanel, 1)
      uiIns = getfromweak(weakIns)
      if uiIns then
        uiIns:SelfHitTestInvisible()
        tipsAnchor:BindTipsWidget(uiIns)
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 1750-1756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:HideCurUseTip]
AssemblySquadPick.HideCurUseTip = function(self, tipsAnchor)
  loginfo("AssemblySquadPick:HideCurUseTip")
  if tipsAnchor then
    tipsAnchor:UnbindTipsWidget()
    Facade.UIManager:RemoveSubUIByParent(self, self._wtCurUseTipPanel)
  end
end

-- Original source @AssemblySquadPick.lua, lines 1758-1762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetCurUseTip]
AssemblySquadPick.GetCurUseTip = function(self)
  loginfo("AssemblySquadPick:GetCurUseTip")
  local weakIns = Facade.UIManager:GetSubUI(self, UIName2ID.HeroSelectTips, 1)
  return getfromweak(weakIns)
end

-- Original source @AssemblySquadPick.lua, lines 1764-1767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnGetTabItemCount]
AssemblySquadPick.OnGetTabItemCount = function(self)
  loginfo("AssemblySquadPick:OnGetTabItemCount")
  return table.nums(self._heroArmedId2HeroInsIds or {})
end

-- Original source @AssemblySquadPick.lua, lines 1770-1773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnProcessTabItemWidget]
AssemblySquadPick.OnProcessTabItemWidget = function(self, position, itemWidget)
  local armedInfo = HeroHelperTool.GetArmedForceInfoByArmId(position + 1)
  itemWidget:AsyncSetImageIconPathAllState(armedInfo and armedInfo.Icon or "")
end

-- Original source @AssemblySquadPick.lua, lines 1775-1805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnCheckedTabIndexChanged]
AssemblySquadPick.OnCheckedTabIndexChanged = function(self, curIndex, lastIndex)
  loginfo("AssemblySquadPick:OnCheckedTabIndexChanged", curIndex, lastIndex)
  local scrollOffset = 0
  local scrollBoxSizeX = self:GetScrollBoxSizeX()
  local listLength = self:GetItemListSizeX(curIndex + 1)
  if scrollBoxSizeX <= listLength then
    scrollOffset = self:GetScrollOffsetStartByIndex(curIndex + 1)
  else
    local offsetStart = self:GetScrollOffsetStartByIndex(curIndex + 1)
    local offsetEnd = self:GetScrollOffsetEndByIndex(curIndex + 1)
    local curOffset = self._wtHeroScrollBox:GetScrollOffset()
    if offsetEnd <= curOffset and offsetStart >= curOffset then
      scrollOffset = curOffset
    elseif offsetEnd > curOffset then
      scrollOffset = offsetEnd
    else
      scrollOffset = offsetStart
    end
  end
  if WidgetUtil.IsGamepad() then
    local heroInsIdList = self._heroArmedId2HeroInsIds[curIndex + 1]
    local defaultInsId = heroInsIdList and heroInsIdList[1]
    local heroItem = self:GetHeroItemByInstId(defaultInsId)
    if heroItem then
      WidgetUtil.SetUserFocusToWidget(heroItem, false)
    end
  else
    self._wtHeroScrollBox:ScrollToOffset(scrollOffset)
  end
  self:CheckToHideUseTip(scrollOffset)
end

-- Original source @AssemblySquadPick.lua, lines 1807-1819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetScrollOffsetStartByIndex]
AssemblySquadPick.GetScrollOffsetStartByIndex = function(self, index)
  local contentPaddingLeft = self:GetContentPaddingLeft()
  local contentPaddingRight = self:GetContentPaddingRight()
  local innerSlotPaddingX = self:GetInnerSlotPaddingX()
  local itemSizeX = self:GetItemSizeX()
  local scrollOffset = 0
  for i = 1, index - 1 do
    local heroItemNum = self._heroArmedId2HeroInsIds[i] and #self._heroArmedId2HeroInsIds[i] or 0
    scrollOffset = scrollOffset + contentPaddingLeft + contentPaddingRight + math.max(heroItemNum - 1, 0) * innerSlotPaddingX + heroItemNum * itemSizeX
  end
  scrollOffset = scrollOffset + contentPaddingLeft
  return scrollOffset
end

-- Original source @AssemblySquadPick.lua, lines 1821-1827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetScrollOffsetEndByIndex]
AssemblySquadPick.GetScrollOffsetEndByIndex = function(self, index)
  local scrollOffsetStart = self:GetScrollOffsetStartByIndex(index)
  local scrollBoxSizeX = self:GetScrollBoxSizeX()
  local listLength = self:GetItemListSizeX(index)
  local scrollOffsetEnd = scrollOffsetStart - (scrollBoxSizeX - math.min(scrollBoxSizeX, listLength))
  return scrollOffsetEnd
end

-- Original source @AssemblySquadPick.lua, lines 1829-1833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetContentPaddingLeft]
AssemblySquadPick.GetContentPaddingLeft = function(self)
  local contentPadding = self._wtHeroScrollBox.ContentPadding
  local contentPaddingLeft = contentPadding and contentPadding.Left or 0
  return contentPaddingLeft
end

-- Original source @AssemblySquadPick.lua, lines 1835-1839.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetContentPaddingRight]
AssemblySquadPick.GetContentPaddingRight = function(self)
  local contentPadding = self._wtHeroScrollBox.ContentPadding
  local contentPaddingRight = contentPadding and contentPadding.Right or 0
  return contentPaddingRight
end

-- Original source @AssemblySquadPick.lua, lines 1841-1846.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetInnerSlotPaddingX]
AssemblySquadPick.GetInnerSlotPaddingX = function(self)
  local heroListItem = self:GetHeroListItemByInstId(1)
  local innerSlotPadding = heroListItem and heroListItem:GetInnerSlotPadding()
  local innerSlotPaddingX = innerSlotPadding and innerSlotPadding.X or 0
  return innerSlotPaddingX
end

-- Original source @AssemblySquadPick.lua, lines 1848-1855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetItemSizeX]
AssemblySquadPick.GetItemSizeX = function(self)
  local heroListItem = self:GetHeroListItemByInstId(1)
  local heroInsIdList = self._heroArmedId2HeroInsIds[1]
  local heroItem = heroListItem and heroListItem:GetHeroItem(heroInsIdList and heroInsIdList[1])
  local itemSize = heroItem and heroItem:GetDesiredSize()
  local itemSizeX = itemSize and itemSize.X or 0
  return itemSizeX
end

-- Original source @AssemblySquadPick.lua, lines 1857-1862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetScrollBoxSizeX]
AssemblySquadPick.GetScrollBoxSizeX = function(self)
  local catchedGeometry = self._wtHeroScrollBox:GetCachedGeometry()
  local localSize = catchedGeometry and catchedGeometry:GetLocalSize()
  local scrollBoxSizeX = math.floor(localSize and localSize.X or 0)
  return scrollBoxSizeX
end

-- Original source @AssemblySquadPick.lua, lines 1864-1871.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetItemListSizeX]
AssemblySquadPick.GetItemListSizeX = function(self, index)
  local itemSizeX = self:GetItemSizeX()
  local innerSlotPaddingX = self:GetInnerSlotPaddingX()
  local heroInsIdList = self._heroArmedId2HeroInsIds[index]
  local heroIdNum = heroInsIdList and #heroInsIdList or 0
  local listLength = heroIdNum * itemSizeX + math.max(heroIdNum - 1, 0) * innerSlotPaddingX
  return listLength
end

-- Original source @AssemblySquadPick.lua, lines 1873-1905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetScrollOffsetsForItemIntoView]
AssemblySquadPick.GetScrollOffsetsForItemIntoView = function(self, heroItem)
  local offsetRight = 0
  if heroItem then
    for k, v in pairs(self._heroArmedId2HeroInsIds or {}) do
      local insId = heroItem:GetInsId()
      if not table.contains(v, insId) then
        local contentPaddingLeft = self:GetContentPaddingLeft()
        local contentPaddingRight = self:GetContentPaddingRight()
        offsetRight = offsetRight + self:GetItemListSizeX(k) + contentPaddingLeft + contentPaddingRight
      else
        local index = 0
        for k1, v1 in pairs(v) do
          index = index + 1
          if v1 == insId then
            break
          end
        end
        local itemSizeX = self:GetItemSizeX()
        local innerSlotPaddingX = self:GetInnerSlotPaddingX()
        local contentPaddingLeft = self:GetContentPaddingLeft()
        offsetRight = offsetRight + index * itemSizeX + (index - 1) * innerSlotPaddingX + contentPaddingLeft
        break
      end
    end
  end
  local scrollBoxSizeX = self:GetScrollBoxSizeX()
  local itemSizeX = self:GetItemSizeX()
  local scrollOffsetRight = offsetRight - scrollBoxSizeX
  local scrollOffsetLeft = scrollOffsetRight + scrollBoxSizeX - itemSizeX
  return scrollOffsetLeft, scrollOffsetRight
end

-- Original source @AssemblySquadPick.lua, lines 1907-1919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetIsScrollBoxLengthOverSizeBox]
AssemblySquadPick.GetIsScrollBoxLengthOverSizeBox = function(self)
  local sizeBox = self:Wnd("DFSizeBox_0", UIWidgetBase)
  local sizeBoxGeometry = sizeBox and sizeBox:GetCachedGeometry()
  local sizeBoxSize = sizeBoxGeometry and sizeBoxGeometry:GetLocalSize()
  local sizeBoxSizeX = sizeBoxSize and sizeBoxSize.X or 0
  local contentPaddingLeft = self:GetContentPaddingLeft()
  local contentPaddingRight = self:GetContentPaddingRight()
  local allItemSizeX = 0
  for k, v in pairs(self._heroArmedId2HeroInsIds or {}) do
    allItemSizeX = allItemSizeX + self:GetItemListSizeX(k) + contentPaddingLeft + contentPaddingRight
  end
  return sizeBoxSizeX < allItemSizeX
end

-- Original source @AssemblySquadPick.lua, lines 1937-1973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_OnSceneSubLevelLoaded]
AssemblySquadPick.OnSceneSubLevelLoaded = function(self, curSubStageType)
  loginfo("AssemblySquadPick:_OnSceneSubLevelLoaded", curSubStageType)
  if curSubStageType == ESubStage.HallMatch then
    self:InitSceneDisplayCtrlType()
    local curMatchMode = Server.MatchServer:GetMatchModeInfo()
    if curMatchMode and curMatchMode.game_rule == MatchGameRule.SOLChallengeRule then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetCurAvatarId", "30000020005")
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SwitchVideoMaterial", "30000020005")
      self:PresetLightLevel("30000020005")
      logerror("AssemblySquadPick:_OnSceneSubLevelLoaded, preset light level for sol challenge!!!")
    end
    Module.ArmedForce.Config.evtAssemblySquadPickProcessIsReady:Invoke(ProcessItems.SceneSubLevel)
    if self._hasInitPlayerInfo then
      Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetDisplayType", "CenterNear")
      for k, v in pairs(self._IndextoFashionSuitTable) do
        self:SetCharacterAvatarWithSlotId(k, v)
        if k == 1 then
          local heroId
          local selfHeroId = self:GetSelfInitialHeroId()
          local bossType, isBoss = Server.HeroServer:CheckBossTypeByHeroId(selfHeroId)
          if bossType ~= MatchRebornBossType.RebornBossTypeNone and isBoss then
            heroId = selfHeroId
          else
            local heroItem = self:GetHeroItemByInstId(self.selectedHeroInsId)
            heroId = heroItem and heroItem:GetHeroId() or 0
          end
          self:OnHighLevelFashionSelected(tostring(heroId), v)
        end
      end
    else
      self:PresetLightLevel(self:GetSelfInitialHeroId())
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 1975-1998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_OnProcessIsReady]
AssemblySquadPick.OnProcessIsReady = function(self, process)
  loginfo("AssemblySquadPick:_OnProcessIsReady", process)
  if process == ProcessItems.HeroItems then
    self._heroItemsIsReady = true
  elseif process == ProcessItems.SceneSubLevel then
    self._sceneSubLevelIsReady = true
  end
  if self._sceneSubLevelIsReady and self._heroItemsIsReady and not self._hasInitPlayerInfo then
    self._hasInitPlayerInfo = true
    local res = self._solRoomTeamRes
    if IsPS5Family() then
      self:UpdatePS5OnlineIdsByPlayerInfo(res.player_info_array)
    end
    logtable(res.player_info_array)
    self:DoSetTickTimer(res)
    self:DoInitPlayerName(res)
    self:DoInitPlayerCharacter(res)
  end
end

-- Original source @AssemblySquadPick.lua, lines 2000-2041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:DoInitPlayerCharacter]
AssemblySquadPick.DoInitPlayerCharacter = function(self, res)
  loginfo("AssemblySquadPick:DoInitPlayerCharacter")
  local playerInfoArray = res.player_info_array
  playerInfoArray = self:_SortListByPlayerIdx(playerInfoArray)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetDisplayType", "CenterNear")
  if Module.ArmedForce.Config.GMPickHeroAllSameModel == 1 then
    local gmArray = {
      playerInfoArray[1],
      playerInfoArray[1],
      playerInfoArray[1]
    }
    playerInfoArray = gmArray
  end
  local heroId2UseCount = {}
  for k, v in pairs(playerInfoArray) do
    local heroId = v.hero_info and v.hero_info.hero_id
    heroId2UseCount[heroId] = heroId2UseCount[heroId] or 0
    heroId2UseCount[heroId] = heroId2UseCount[heroId] + 1
  end
  for k, v in pairs(heroId2UseCount) do
    if self._heroId2UpperLimit and self._heroId2UpperLimit[k] and (self._heroId2UpperLimit[k] == 0 or v > self._heroId2UpperLimit[k]) then
      logerror("AssemblySquadPick:DoInitPlayerCharacter, heroBlockCount use up!!!", k)
      return
    end
  end
  for k, v in pairs(playerInfoArray) do
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetTeammateState", k, false)
    if k ~= 1 and v.hero_info.hero_id ~= 0 then
      local fashionSuitId = Server.HeroServer:GetFashionSuitIdByHeroData(v.hero_info)
      self:SetCharacterAvatarWithSlotId(k, fashionSuitId)
      self._IndextoFashionSuitTable[k] = fashionSuitId
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 2044-2123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_InitMemberMicroState]
AssemblySquadPick.InitMemberMicroState = function(self)
  loginfo("AssemblySquadPick:_InitMemberMicroState")
  local playerNum = 0
  local playerWidget
  for k, v in pairs(self._playerWidgetList) do
    if v._playerId then
      playerNum = playerNum + 1
      if v._playerId == Server.AccountServer:GetPlayerId() then
        playerWidget = v
        local microType = Module.GVoice:GetMicrophoneButtonType()
        loginfo("selfmicroActionType", microType)
        v:SetMicroImage(microType)
      elseif v._wtMicroImg then
        v._wtMicroImg:Collapsed()
      end
    end
  end
  if not IsHD() then
    if self._wtChatWidget then
      self._wtChatWidget:Collapsed()
    end
    if self._wtMicroBtn and self._wtVoiceBtn then
      self._wtMicroBtn:Visible()
      self._wtVoiceBtn:Visible()
      local microType = Module.GVoice:GetMicrophoneButtonType()
      local micIcon = Module.GVoice:GetMicrophoneButtonImagePath(microType)
      if self._wtMicroIcon then
        self._wtMicroIcon:AsyncSetImagePath(micIcon)
      end
      local voiceType = Module.GVoice:GetSpeakerButtonType()
      local voiceIcon = Module.GVoice:GetSpeakerButtonImagePath(voiceType)
      if self._wtVoiceIcon then
        self._wtVoiceIcon:AsyncSetImagePath(voiceIcon)
      end
    end
    if self._wtChatCanvas then
      self._wtChatCanvas:SelfHitTestInvisible()
    end
    if self._wtChatBtn then
      self._wtChatBtn:Collapsed()
    end
  else
    if self._wtChatCanvas then
      self._wtChatCanvas:Collapsed()
    end
    if self._wtChatBtn then
      self._wtChatBtn:Collapsed()
    end
    if self._wtMicroBtn and self._wtVoiceBtn then
      self._wtMicroBtn:Collapsed()
      self._wtVoiceBtn:Collapsed()
    end
    if self._wtChatWidget then
      self._wtChatWidget:SelfHitTestInvisible()
    end
  end
  if not (playerNum <= 1) or playerWidget then
  end
end

-- Original source @AssemblySquadPick.lua, lines 2126-2140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_OnGVoiceRoomMemberRoomStateChange]
AssemblySquadPick.OnGVoiceRoomMemberRoomStateChange = function(self, _, _, memberId, GVoiceType)
  loginfo("AssemblySquadPick:_OnGVoiceRoomMemberRoomStateChange", memberId, GVoiceType)
  for k, v in pairs(self._playerWidgetList) do
    if v._playerId and tostring(v._playerId) == tostring(memberId) then
      local microType
      if GVoiceType == EGVoiceRoomMemberState.kCompleteCodeRoomMemberMicOpen then
        microType = EGVoiceButtonType.All
      else
        microType = EGVoiceButtonType.Close
      end
      v:SetMicroImage(microType)
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 2143-2150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_RefreshSelfLabelMicroType]
AssemblySquadPick.RefreshSelfLabelMicroType = function(self, microType)
  loginfo("AssemblySquadPick:_RefreshSelfLabelMicroType", microType)
  for k, v in pairs(self._playerWidgetList) do
    if v._playerId and tostring(v._playerId) == tostring(Server.AccountServer:GetPlayerId()) then
      v:SetMicroImage(microType)
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 2153-2165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_SortListByPlayerIdx]
AssemblySquadPick.SortListByPlayerIdx = function(self, inList)
  table.sort(inList, function(a, b)
    return a.player_idx < b.player_idx
  end)
  local newList = {}
  for k, v in pairs(inList) do
    if v.player_id == Server.AccountServer:GetPlayerId() then
      table.insert(newList, 1, v)
    else
      table.insert(newList, v)
    end
  end
  return newList
end

-- Original source @AssemblySquadPick.lua, lines 2167-2174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:WorldSpace2WidgetSpace]
AssemblySquadPick.WorldSpace2WidgetSpace = function(self, worldLoc, parentWidget, index)
  worldLoc = worldLoc or {}
  local playerCtrl = GameplayStatics.GetPlayerController(GetWorld(), 0)
  local screenLoc = Module.LobbyDisplay.ProjectWorldToScreen(playerCtrl, worldLoc, true)
  local uiLoc = SlateBlueprintLibrary.ScreenToWidgetLocal(GetWorld(), parentWidget:GetCachedGeometry(), screenLoc, nil)
  return uiLoc
end

-- Original source @AssemblySquadPick.lua, lines 2176-2195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_OnOpenChat]
AssemblySquadPick.OnOpenChat = function(self)
  if IsHD() then
    local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    if curInputType == EGPInputType.Gamepad and self._wtChatWidget.bInOperation then
      self._wtChatWidget:HideMsgOperationPanel()
      return
    end
    if not self._wtChatWidget.navGroupContext then
      self._wtChatWidget.navGroupContext = self._wtNavGroup
    end
  end
  loginfo("AssemblySquadPick:_OnOpenChat")
  self._wtChatWidget:ShowMsgOperationPanel()
end

-- Original source @AssemblySquadPick.lua, lines 2197-2208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_ShowSkillPanel]
AssemblySquadPick.ShowSkillPanel = function(self)
  loginfo("AssemblySquadPick:_ShowSkillPanel")
  local heroId = 0
  if self._heroInsIdList and 0 < #self._heroInsIdList then
    local heroItem = self:GetHeroItemByInstId(self.previewedHeroInsId)
    heroId = heroItem and heroItem:GetHeroId() or 0
  else
    heroId = self:GetSelfInitialHeroId()
  end
  Module.Hero:ShowHeroSkillPanel(nil, heroId, CreateCallBack(self._OnSkillPanelHide, self), IsHD())
end

-- Original source @AssemblySquadPick.lua, lines 2210-2213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_OnSkillPanelHide]
AssemblySquadPick.OnSkillPanelHide = function(self)
  loginfo("AssemblySquadPick:_OnSkillPanelHide")
end

-- Original source @AssemblySquadPick.lua, lines 2215-2216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_ActionDisplay]
AssemblySquadPick.ActionDisplay = function(self)
end

-- Original source @AssemblySquadPick.lua, lines 2218-2221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_DoCloseUI]
AssemblySquadPick.DoCloseUI = function(self)
  loginfo("AssemblySquadPick:_DoCloseUI")
  Facade.UIManager:CloseUI(self)
end

-- Original source @AssemblySquadPick.lua, lines 2223-2259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:InitSceneDisplayCtrlType]
AssemblySquadPick.InitSceneDisplayCtrlType = function(self)
  loginfo("AssemblySquadPick:InitSceneDisplayCtrlType")
  local matchModeInfo
  local matchCtrlType = EMatchCtrlType.MP_MatchCtrl
  if Server.AccountServer:IsInRoom() then
    matchModeInfo = Server.RoomServer:GetRoomMode()
    if matchModeInfo then
      if matchModeInfo.game_mode == MatchGameMode.TDMGameMode then
        matchCtrlType = EMatchCtrlType.MP_MatchCtrl
      else
        matchCtrlType = EMatchCtrlType.SOL_MatchCtrl
      end
    else
      matchCtrlType = EMatchCtrlType.MP_MatchCtrl
      logerror("AssemblySquadPick:InitSceneDisplayCtrlType room MatchModeInfo is nil!!!")
    end
  elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    matchCtrlType = EMatchCtrlType.MP_MatchCtrl
  elseif Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
    matchCtrlType = EMatchCtrlType.SOL_MatchCtrl
  else
    matchCtrlType = EMatchCtrlType.MP_MatchCtrl
    logerror("AssemblySquadPick:InitSceneDisplayCtrlType curArmedForceMode not valid!!!")
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetMatchCtrlType", matchCtrlType)
  local curMatchMode = Server.MatchServer:GetMatchModeInfo()
  if curMatchMode and curMatchMode.game_rule == MatchGameRule.SOLChallengeRule then
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetDefaultSceneKey", "DefaultSolChallenge")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetDefaultVideoIds", "SOL_Challenge_Pick_in", "SOL_Challenge_Pick_loop")
  end
end

-- Original source @AssemblySquadPick.lua, lines 2261-2264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetCardPathByHeroId]
AssemblySquadPick.GetCardPathByHeroId = function(self, heroId)
  loginfo("AssemblySquadPick:GetCardPathByHeroId", heroId)
  return HeroHelperTool.GetSelectedHeroCardPath(tostring(heroId))
end

-- Original source @AssemblySquadPick.lua, lines 2266-2269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetCardPathByCardId]
AssemblySquadPick.GetCardPathByCardId = function(self, cardId)
  loginfo("AssemblySquadPick:GetCardPathByCardId", cardId)
  return HeroHelperTool.GetHeroCardPathByCardId(cardId)
end

-- Original source @AssemblySquadPick.lua, lines 2271-2278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:FindCardIdFromAccessories]
AssemblySquadPick.FindCardIdFromAccessories = function(self, accessories)
  loginfo("AssemblySquadPick:FindCardIdFromAccessories")
  for key, accessory in pairs(accessories or {}) do
    if ItemHelperTool.GetSubTypeById(accessory.item.prop_id) == EHeroAccessroy.Card then
      return accessory.item.prop_id
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 2280-2309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:LoadImageFromCardInfo]
AssemblySquadPick.LoadImageFromCardInfo = function(self, cardInfo)
  if cardInfo then
    if cardInfo.player_id == Server.AccountServer:GetPlayerId() then
      local cardPath = self:GetCardPathByHeroId(cardInfo.hero_id)
      if cardPath then
        if Facade.UIManager.stubUIImageRes then
          Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, cardPath)
        else
          logerror("AssemblySquadPick:LoadImageFromCardInfo, stubUIImageRes is nil!!!")
        end
      else
        logerror("AssemblySquadPick:LoadImageFromCardInfo, cardPath is nil!!!", "heroId", cardInfo.hero_id)
      end
    else
      local cardId = self:FindCardIdFromAccessories(cardInfo.accessories)
      local cardPath = self:GetCardPathByCardId(cardId)
      if cardPath then
        if Facade.UIManager.stubUIImageRes then
          Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, cardPath)
        else
          logerror("AssemblySquadPick:LoadImageFromCardInfo, stubUIImageRes is nil!!!")
        end
      else
        logerror("AssemblySquadPick:LoadImageFromCardInfo, cardPath is nil!!!", "cardId", cardId)
      end
    end
  else
    logerror("AssemblySquadPick:LoadImageFromCardInfo, cardInfo is nil!!!")
  end
end

-- Original source @AssemblySquadPick.lua, lines 2311-2315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetHeroListItemByInstId]
AssemblySquadPick.GetHeroListItemByInstId = function(self, instId)
  local weakInst = Facade.UIManager:GetSubUI(self, UIName2ID.HeroMainViewHeroListItem, instId)
  local uiInst = getfromweak(weakInst)
  return uiInst
end

-- Original source @AssemblySquadPick.lua, lines 2317-2325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetHeroItemByInstId]
AssemblySquadPick.GetHeroItemByInstId = function(self, instId)
  for k, v in pairs(self._heroArmedId2HeroInsIds or {}) do
    local heroListItem = self:GetHeroListItemByInstId(k)
    local heroItem = heroListItem and heroListItem:GetHeroItem(instId)
    if heroItem then
      return heroItem
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 2327-2337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetInsIdListByHeroId]
AssemblySquadPick.GetInsIdListByHeroId = function(self, heroId)
  local insIdList = {}
  for k, v in pairs(self._heroInsIdList or {}) do
    local insIdStr = tostring(v)
    local heroIdStr = tostring(heroId)
    if string.sub(insIdStr, 1, string.len(heroIdStr)) == heroIdStr then
      table.insert(insIdList, v)
    end
  end
  return insIdList
end

-- Original source @AssemblySquadPick.lua, lines 2339-2350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnAnimFinished]
AssemblySquadPick.OnAnimFinished = function(self, anim)
  loginfo("AssemblySquadPick:OnAnimFinished")
  if anim == self.WBP_Hero_MainPanel_in or anim == self.WBP_Hero_MainPanel_Pc_in then
    loginfo("AssemblySquadPick:OnAnimFinished, anim in")
    if not self.scrollInitTriggeredOnce then
      self.scrollInitTriggeredOnce = true
      if self.selectedHeroInsId then
        self:TryScrollHeroItemIntoView(self:GetHeroItemByInstId(self.selectedHeroInsId))
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 2353-2387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_EnableGamepadFeature]
AssemblySquadPick.EnableGamepadFeature = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    self.ScrollBox_70 = self:Wnd("ScrollBox_70", UIWidgetBase)
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self.ScrollBox_70, self, "Hittest")
    if self._wtNavGroup then
      self._wtNavGroup:AddNavWidgetToArray(self.ScrollBox_70)
      self._wtNavGroup:SetScrollRecipient(self.ScrollBox_70)
      Timer.CancelDelay(self._focusDefaultItemDelayHandle)
      local heroInsIdLen = math.min(self._heroInsIdList and #self._heroInsIdList or 0, 20)
      local delayTime = math.max(heroInsIdLen * 0.03 + 0.05, 0.5)
      self._focusDefaultItemDelayHandle = Timer.DelayCall(delayTime, function()
        local heroItem = self:GetPreviewHeroItem()
        if heroItem then
          WidgetUtil.SetUserFocusToWidget(heroItem, false)
        end
      end)
    end
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
    self:_InitShortcuts()
  else
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self:_RemoveShortcuts()
  end
end

-- Original source @AssemblySquadPick.lua, lines 2389-2401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_InitShortcuts]
AssemblySquadPick.InitShortcuts = function(self)
  self._ConfirmChangeHero = self:AddInputActionBinding("SelectionOfficers", EInputEvent.IE_Pressed, self.ChangeHero, self, EDisplayInputActionPriority.UI_Stack)
  local armedTabSwitchKeyLeft = self._wtHeroArmedTabGroup:Wnd("WBP_GamepadKeyIconBox_Left", UIWidgetBase)
  local armedTabSwitchKeyRight = self._wtHeroArmedTabGroup:Wnd("WBP_GamepadKeyIconBox_Right", UIWidgetBase)
  if armedTabSwitchKeyLeft then
    armedTabSwitchKeyLeft:InitKeyIcon("Common_LeftShoulder_Gamepad")
  end
  if armedTabSwitchKeyRight then
    armedTabSwitchKeyRight:InitKeyIcon("Common_RightShoulder_Gamepad")
  end
  self._switchPreTabHandle = self:AddInputActionBinding("Common_LeftShoulder_Gamepad", EInputEvent.IE_Pressed, self.SwitchPrevTab, self, EDisplayInputActionPriority.UI_Stack)
  self._switchNextTabHandle = self:AddInputActionBinding("Common_RightShoulder_Gamepad", EInputEvent.IE_Pressed, self.SwitchNextTab, self, EDisplayInputActionPriority.UI_Stack)
end

-- Original source @AssemblySquadPick.lua, lines 2403-2416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_RemoveShortcuts]
AssemblySquadPick.RemoveShortcuts = function(self)
  if self._ConfirmChangeHero then
    self:RemoveInputActionBinding(self._ConfirmChangeHero)
    self._ConfirmChangeHero = nil
  end
  if self._switchPreTabHandle then
    self:RemoveInputActionBinding(self._switchPreTabHandle)
    self._switchPreTabHandle = nil
  end
  if self._switchNextTabHandle then
    self:RemoveInputActionBinding(self._switchNextTabHandle)
    self._switchNextTabHandle = nil
  end
end

-- Original source @AssemblySquadPick.lua, lines 2418-2421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:SwitchPrevTab]
AssemblySquadPick.SwitchPrevTab = function(self)
  local curIndex = self._wtHeroArmedTabGroup:GetCurSelectedIndex()
  self._wtHeroArmedTabGroup:SetTabIndex(math.max(curIndex - 1, 0))
end

-- Original source @AssemblySquadPick.lua, lines 2423-2427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:SwitchNextTab]
AssemblySquadPick.SwitchNextTab = function(self)
  local curIndex = self._wtHeroArmedTabGroup:GetCurSelectedIndex()
  local maxIndex = self._wtHeroArmedTabGroup:GetMaxIndex()
  self._wtHeroArmedTabGroup:SetTabIndex(math.min(curIndex + 1, maxIndex))
end

-- Original source @AssemblySquadPick.lua, lines 2431-2459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:_SetPlayerPlatfomIcon]
AssemblySquadPick.SetPlayerPlatfomIcon = function(self, id, playerindex, playerWidget)
  local isAI = false
  if id == 0 or self._cardInfos[playerindex] and self._cardInfos[playerindex].is_bot then
    isAI = true
  end
  logerror("AssemblySquadPick:_SetPlayerPlatfomIcon", id, playerindex, playerWidget, isAI)
  local req = pb.CSAccountGetPlayerProfileReq:New()
  req.player_id = id
  req.client_flag = 0
  req:Request(function(res)
    if not self:IsValid() then
      return
    end
    if res.plat_id ~= nil then
      if Server.AccountServer:IsCrossPlat() then
        playerWidget:SetPlatformIDType(res.plat_id, isAI)
      end
      if self._cardInfos[playerindex].player_id == id then
        self._cardInfos[playerindex].plat_id = res.plat_id
      end
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @AssemblySquadPick.lua, lines 2464-2482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:SetCharacterAvatarWithSlotId]
AssemblySquadPick.SetCharacterAvatarWithSlotId = function(self, SlotId, AvatarId)
  loginfo("AssemblySquadPick:SetCharacterAvatarWithSlotId", "SlotId", SlotId, "AvatarId", AvatarId)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "ResetCharacterSequence", SlotId)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMatch, "SetCharacterAvatarWithSlot", SlotId, AvatarId)
end

-- Original source @AssemblySquadPick.lua, lines 2484-2498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetPreviewHeroItem]
AssemblySquadPick.GetPreviewHeroItem = function(self)
  local defaultHeroId
  for k, v in pairs(self._solRoomTeamRes and self._solRoomTeamRes.player_info_array or {}) do
    if v.player_id == Server.AccountServer:GetPlayerId() then
      defaultHeroId = v.hero_info and v.hero_info.hero_id
      break
    end
  end
  local insIdList = self:GetInsIdListByHeroId(defaultHeroId)
  local defaultInsId = insIdList and insIdList[1]
  local heroInsId = self.previewedHeroInsId or defaultInsId
  local heroItem = self:GetHeroItemByInstId(heroInsId)
  loginfo("AssemblySquadPick:GetPreviewHeroItem", heroInsId, heroItem)
  return heroItem
end

-- Original source @AssemblySquadPick.lua, lines 2501-2513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:UpdatePS5OnlineIdsByPlayerInfo]
AssemblySquadPick.UpdatePS5OnlineIdsByPlayerInfo = function(self, playerInfoArray)
  if IsPS5Family() and playerInfoArray ~= nil then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager then
      for k, v in pairs(playerInfoArray) do
        DFMOnlineIdentityManager:AddPendingUpdateOpenId(v.player_id)
      end
      DFMOnlineIdentityManager:BeginUpdatePendingOpenId()
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 2515-2529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GetPS5OnlineIdByOpenId]
AssemblySquadPick.GetPS5OnlineIdByOpenId = function(self, openId)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager then
      local PS5OnlineId = DFMOnlineIdentityManager:GetPlayerPlatformIdByOpenId(openId)
      if not string.isempty(PS5OnlineId) then
        return PS5OnlineId
      end
    end
  end
  return nil
end

-- Original source @AssemblySquadPick.lua, lines 2531-2539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:HandleOnlineIdCacheUpdate]
AssemblySquadPick.HandleOnlineIdCacheUpdate = function(self)
  if IsPS5Family() and self:IsVisible() then
    for key, value in pairs(self._playerWidgetList) do
      if value then
        value:SetPlayerNameToPS5OnlineId()
      end
    end
  end
end

-- Original source @AssemblySquadPick.lua, lines 2542-2544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:OnBackBtnClicked]
AssemblySquadPick.OnBackBtnClicked = function(self)
  loginfo("AssemblySquadPick:OnBackBtnClicked")
end

-- Original source @AssemblySquadPick.lua, lines 2547-2555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:RefreshAutoPickHeroNoticeVisibility]
AssemblySquadPick.RefreshAutoPickHeroNoticeVisibility = function(self, bIsVisible)
  loginfo("AssemblySquadPick:RefreshAutoPickHeroNoticeVisibility", tostring(bIsVisible))
  if bIsVisible then
    self:PlayWidgetAnim(self.Not_selected_in)
    self._autoPickHeroNoticePanel:SelfHitTestInvisible()
  else
    self._autoPickHeroNoticePanel:Collapsed()
  end
end

-- Original source @AssemblySquadPick.lua, lines 2557-2566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:SelfHasPickHero]
AssemblySquadPick.SelfHasPickHero = function(self)
  if self._cardInfos then
    for k, v in pairs(self._cardInfos) do
      if v.player_id == Server.AccountServer:GetPlayerId() then
        return v.hero_id ~= 0
      end
    end
  end
  return false
end

-- Original source @AssemblySquadPick.lua, lines 2568-2571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:CheckNeedConflictHero]
AssemblySquadPick.CheckNeedConflictHero = function(self)
  local curMatchMode = Server.MatchServer:GetMatchModeInfo()
  return curMatchMode.game_rule == MatchGameRule.SOLChallengeRule or Server.GameModeServer:CheckMatchModeIsPeakRank(curMatchMode)
end

-- Original source @AssemblySquadPick.lua, lines 2573-2578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:InitTeamNowSelectedHero]
AssemblySquadPick.InitTeamNowSelectedHero = function(self)
  for k, v in pairs(self._solRoomTeamRes and self._solRoomTeamRes.player_info_array or {}) do
    v.hero_info.hero_id = 0
    loginfo("AssemblySquadPick:InitTeamNowSelectedHero()", v.playerId, k)
  end
end

-- Original source @AssemblySquadPick.lua, lines 2583-2593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblySquadPick][string:GenPlayerId2IdxByRoomMemberInfos]
AssemblySquadPick.GenPlayerId2IdxByRoomMemberInfos = function(self, roomMemberInfos)
  local playerId2Idx = {}
  if roomMemberInfos then
    for _, memberInfo in pairs(roomMemberInfos) do
      if memberInfo.player_id and memberInfo.player_idx then
        playerId2Idx[memberInfo.player_id] = memberInfo.player_idx
      end
    end
  end
  return playerId2Idx
end

return AssemblySquadPick
