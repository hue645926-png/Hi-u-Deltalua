-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC
-- Debug sources: @FrontChatMainPanel_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatMainPanel_PC = {}

-- Original source @FrontChatMainPanel_PC.lua, lines 66-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:Ctor]
FrontChatMainPanel_PC.Ctor = function(self)
  self._wtTheWholeCanvas = self:Wnd("TheWholeCanvas", UIWidgetBase)
  self._wtDFCanvasPanel_1 = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtMainCanvas = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtWaterFallList = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_110", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtWaterFallList:Event("OnProcessItemsUpdateFinished", self._OnProcessItemsUpdateFinished, self)
  self._wtWaterFallList.OnScrolling:Add(CreateCPlusCallBack(self._OnScrolling, self))
  self._wtWaterFallList.OnReachBottom:Add(CreateCPlusCallBack(self._OnReachBottom, self))
  self._mScrollToEndTimer = nil
  self._wtNamedSlot = self:Wnd("DFNamedSlot_101", UIWidgetBase)
  self._mShouldShowUnread = false
  self._wtBtnUnread = self:Wnd("DFButton_80", UIButton)
  self._wtTxtUnread = self:Wnd("DFText_Block", UITextBlock)
  self._wtBtnUnread:Event("OnClicked", self._OnUnreadBtnClick, self)
  self._wtAnnouncementPanel = self:Wnd("WBP_Hall_Announcement", Announcement)
  self._wtAnnouncementPanel:Collapsed()
  self._wtMossMainPanel = REGION_OVERSEAS and _OS_NoOpWidget or self:Wnd("WBP_Moss_Main", MossMainPanel)
  if not REGION_OVERSEAS then
    self._wtMossMainPanel:Collapsed()
  end
  self._wtBackgroundMaskImage = self:Wnd("DFImage_122", UIWidgetBase)
  self:InitMainTopTabContent()
  self._wtDFTabV3GroupBox = UIUtil.WndTabGroupBox(self, "WBP_DFTabV3GroupBox", self.OnGetTopTabItemCount, self.OnProcessTopTabItemWidget, self._OnBtnMainTabClick)
  self._wtRoleActionBtn = self:Wnd("DFButton_45", UIButton)
  self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_108", self._OnBtnHovered, self._OnBtnUnhovered, self)
  self._wtRoleActionBtn:Event("OnClicked", self._OnRoleActionClicked, self)
  self.ActivateEnum = {Activated = 0, UnActivated = 1}
  self:ChangeTabIndexMap()
  self.ActivateFlowEnum = {
    NoSwitch = 0,
    ToActivated = 1,
    ToUnActivatedFirst = 2,
    ToUnActivatedSecond = 3
  }
  self._unreadNum = 0
  self._mFrontChatInput_PC = FrontChatInput_PC:NewIns()
  self._mFrontChatWorld_PC = FrontChatWorld_PC:NewIns()
  self._mFrontMulti_PC = FrontChatMulti_PC:NewIns()
  self._mFrontChatTeam_PC = FrontChatTeam_PC:NewIns()
  self._mFrontChatRecruit_PC = FrontChatRecruit_PC:NewIns()
  self._mFrontChatPrivate_PC = FrontChatPrivate_PC:NewIns()
  self._mFrontChatCollege_PC = FrontChatCollege_PC:NewIns()
  self._mCurSelectedChannel = nil
  self._mLastSelectedChannel = nil
  self._reddotList = {}
  self._mIsFirstReceiveMsg = true
  self._mUIChannelType = ChatChannelType.NoneChat
  self._ChatPanelEnable = false
  self._mActivateFlow = self.ActivateFlowEnum.NoSwitch
  self:AddLuaEvent(Module.Chat.Config.evtOpenPCChatPanelByEnter, self.OnOpenPCChatPanelByEnter, self)
  self._mClickSpaceRecordCount = 0
  Module.Chat.Field.RecruitViewModel:TriggerRecruitListen()
  self._bIsInRange = false
  if REGION_OVERSEAS and HallSwitchMode_OS and HallSwitchMode_OS.IsEntryEnabled and HallSwitchMode_OS.IsEntryEnabled() then
    self._wtSwitchMode_OS = self:Wnd("WBP_Hall_SwitchMode_OS", HallSwitchMode_OS)
    self._wtSwitchModeHBox = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
    self._osSwitchModeHBoxBasePos = nil
    self._osHallEntryLayoutTimer = nil
    if self._wtSwitchMode_OS then
      loginfo("[FrontChatMainPanel_PC] _wtSwitchMode_OS type =", type(self._wtSwitchMode_OS), "is_lua_class =", type(self._wtSwitchMode_OS) == "table")
    else
      logwarning("[FrontChatMainPanel_PC] WBP_Hall_SwitchMode_OS NOT FOUND -- chat panel 是否加载的是 _OS 版?")
    end
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 195-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ChangeTabIndexMap]
FrontChatMainPanel_PC.ChangeTabIndexMap = function(self)
  if Server.FrontEndChatServer:IsStudentPrivilege() then
    self.TabIndexChangeMap = {
      ClickMulti = 0,
      ClickWorld = 1,
      ClickCollege = 2,
      ClickPrivate = 3,
      ClickTeam = 4,
      ClickRecruit = 5
    }
  else
    self.TabIndexChangeMap = {
      ClickMulti = 0,
      ClickWorld = 1,
      ClickPrivate = 2,
      ClickTeam = 3,
      ClickRecruit = 4
    }
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 219-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnOpen]
FrontChatMainPanel_PC.OnOpen = function(self)
  self:AdaptTopTabSize()
  self._mCurSelectedChannel = nil
  self._ChatPanelEnable = false
  Server.FrontEndChatServer:SetChatChanelEnable(self._mUIChannelType)
  self:SetStyle(self.ActivateEnum.UnActivated, true)
  self._wtWaterFallList:SetVisibility(ESlateVisibility.HitTestInvisible)
  Module.Chat.Field:SetChannel(ChatChannelType.WorldChat)
  self._mUIChannelType = ChatChannelType.MultiChat
  Server.FrontEndChatServer:SetCurSelectedChannel_PC(self._mUIChannelType)
  self:OnInitSwitchChannel()
  self:SetChatMainStyleByState()
  self:RegisterEnterOpenChat()
  self:RegisterSpaceOpenChatVirtualKeyboard()
  self:AddListeners()
  self._wtDFCanvasPanel_1:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 245-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnShow]
FrontChatMainPanel_PC.OnShow = function(self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtShowAnnouncement, self.ShowAnnouncement, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtHideAnnouncement, self.HideAnnouncement, self)
  if not REGION_OVERSEAS and Module.Moss:GetInSafeHouse() then
    Module.Moss:SetMossMainPanel(self._wtMossMainPanel)
    self._wtMossMainPanel:CheckShowMoss(false)
  end
  if IsConsole() then
    local curInputType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    self:_RefreshEditTxtInputBlockState(curInputType)
  end
  if REGION_OVERSEAS and self._wtSwitchMode_OS and not hasdestroy(self._wtSwitchMode_OS) then
    self._wtSwitchMode_OS:BindInputAction(self, INPUT_ACTION_OPEN_MODE_LOBBY_OS)
    if self._wtSwitchMode_OS.RefreshFromHallVisible then
      self._wtSwitchMode_OS:RefreshFromHallVisible()
    end
    local SideBarGamepad_OS = require("DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS")
    if SideBarGamepad_OS.TryRefreshActiveSwitchModeNav then
      SideBarGamepad_OS.TryRefreshActiveSwitchModeNav()
    end
    self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self._ScheduleOSHallEntryLayoutRefresh, self)
    self:_ScheduleOSHallEntryLayoutRefresh()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 285-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnHide]
FrontChatMainPanel_PC.OnHide = function(self)
  self:CloseActionPanel(false)
  self:RemoveLuaEvent(Server.FrontEndChatServer.Events.evtShowAnnouncement)
  self:RemoveLuaEvent(Server.FrontEndChatServer.Events.evtHideAnnouncement)
  self._wtAnnouncementPanel:Collapsed()
  if self._announcementTimer then
    self._announcementTimer:Release()
    self._announcementTimer = nil
  end
  if REGION_OVERSEAS and self._wtSwitchMode_OS and not hasdestroy(self._wtSwitchMode_OS) then
    self._wtSwitchMode_OS:UnbindInputAction(self)
  end
  if REGION_OVERSEAS then
    self:RemoveLuaEvent(Facade.UIManager.Events.evtStackUIChanged)
    if self._osHallEntryLayoutTimer then
      self._osHallEntryLayoutTimer:Release()
      self._osHallEntryLayoutTimer = nil
    end
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 311-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnClose]
FrontChatMainPanel_PC.OnClose = function(self)
  if self._UpdateSysAfterTranslated then
    self._UpdateSysAfterTranslated:CleanListeners()
    self._UpdateSysAfterTranslated = nil
  end
  if self._ChatPanelEnable then
    self:ApplyTriggerExitActivate(true)
  end
  self:RemoveCurSelectedChannel()
  self:RemoveAllLuaEvent()
  self:RemoveAllControlInst()
  self:UnRegisterEnterOpenChat()
  self:UnRegisterSpaceOpenChatVirtualKeyboard()
  self:UnregisterReddot()
  self:ClearExtraCommonTip()
  ChatActionPanel.DestroyInParentPanel(self)
  RangeConfig.evtEnterRange:RemoveListener(self._OnEnterRange, self)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  Module.Chat.Field:SetChatChannel_PC(nil)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 341-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnInitSwitchChannel]
FrontChatMainPanel_PC.OnInitSwitchChannel = function(self)
  self:RemoveCurSelectedChannel()
  if self._mUIChannelType == ChatChannelType.WorldChat then
    self._mCurSelectedChannel = self._mFrontChatWorld_PC
  elseif self._mUIChannelType == ChatChannelType.CollegeChat then
    self._mCurSelectedChannel = self._mFrontChatCollege_PC
  elseif self._mUIChannelType == ChatChannelType.MultiChat then
    self._mCurSelectedChannel = self._mFrontMulti_PC
  elseif self._mUIChannelType == ChatChannelType.TeamChat then
    self._mCurSelectedChannel = self._mFrontChatTeam_PC
  elseif self._mUIChannelType == ChatChannelType.PrivateChatFriend then
    self._mCurSelectedChannel = self._mFrontChatPrivate_PC
  elseif self._mUIChannelType == ChatChannelType.PrivateChatStanger then
    self._mCurSelectedChannel = self._mFrontChatPrivate_PC
  elseif self._mUIChannelType == ChatChannelType.RecruitmentChat then
    self._mCurSelectedChannel = self._mFrontChatRecruit_PC
  end
  self._mIsFirstReceiveMsg = true
  if self._mCurSelectedChannel and self._mCurSelectedChannel.ActivateState then
    self._mCurSelectedChannel:ActivateState(self)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 367-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RemoveCurSelectedChannel]
FrontChatMainPanel_PC.RemoveCurSelectedChannel = function(self)
  if self._mCurSelectedChannel ~= nil then
    self._mCurSelectedChannel:UnActivateState()
    self._mCurSelectedChannel = nil
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 374-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RegisterReddot]
FrontChatMainPanel_PC.RegisterReddot = function(self)
  local chatScroll = self._wtDFTabV3GroupBox.CustomTabContainer
  if not chatScroll then
    return
  end
  local itemCount = chatScroll:GetChildrenCount()
  local maxIndex = itemCount - 1
  if Server.FrontEndChatServer:IsStudentPrivilege() then
    maxIndex = itemCount - 2
  end
  for index = 0, maxIndex do
    local key = string.format("ChatUnreadMessage_Type%s", index)
    local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Chat, key)
    local item = chatScroll:GetChildAt(index)
    self._reddotList[index] = Module.ReddotTrie:RegisterStaticReddotDot(item, {
      {
        reddotData = data,
        reddotStyle = {
          reddotType = EReddotType.Normal
        }
      }
    })
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 394-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:UnregisterReddot]
FrontChatMainPanel_PC.UnregisterReddot = function(self)
  for k, v in pairs(self._reddotList) do
    if v then
      Module.ReddotTrie:UnRegisterStaticReddotDot(v)
      v = nil
    end
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 403-431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RemoveAllControlInst]
FrontChatMainPanel_PC.RemoveAllControlInst = function(self)
  if self._mFrontChatInput_PC then
    self._mFrontChatInput_PC:Release()
  end
  if self._mFrontChatWorld_PC then
    self._mFrontChatWorld_PC:Release()
  end
  if self._mFrontMulti_PC then
    self._mFrontMulti_PC:Release()
  end
  if self._mFrontChatTeam_PC then
    self._mFrontChatTeam_PC:Release()
  end
  if self._mFrontChatPrivate_PC then
    self._mFrontChatPrivate_PC:Release()
  end
  if self._mFrontChatRecruit_PC then
    self._mFrontChatRecruit_PC:Release()
  end
  if self._mFrontChatCollege_PC then
    self._mFrontChatCollege_PC:Release()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 436-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:AddListeners]
FrontChatMainPanel_PC.AddListeners = function(self)
  self._UpdateSysAfterTranslated = UpdateSysAfterTranslated:NewIns()
  self._UpdateSysAfterTranslated:AddListeners(self, self._wtWaterFallList, ChatChannelType.WorldChat)
  self:AddLuaEvent(Module.Chat.Config.evtOtherLogicTriggerChatPC, self.OnOtherLogicTriggerChatSomebody, self)
  self:AddLuaEvent(Module.Chat.Config.evtChatBussinessCardState, self.OnBussinessCardState, self)
  self:AddLuaEvent(Module.Chat.Config.evtChatApplyAddBussinessCard, self.OnChatApplyAddBussinessCard, self)
  self:AddLuaEvent(Module.Chat.Config.evtChatHallActionSwitch, self._OnChatHallActionSwitch, self)
  self:AddLuaEvent(Server.MossServer.Events.evtShowMoss, self.ShowMoss, self)
  self:AddLuaEvent(Server.MossServer.Events.evtHideMoss, self.HideMoss, self)
  self:AddLuaEvent(Server.FrontEndChatServer.Events.evtStudentPrivilegeChange, self.OnStudentPrivilegeChange, self)
  self:AddLuaEvent(LuaGlobalEvents.evtStageChangeEnterBefore, self._OnSubStageEnterForActionBind, self)
  self:AddLuaEvent(LuaGlobalEvents.evtStageChangeLeave, self._OnSubStageLeaveForActionBind, self)
  RangeConfig.evtEnterRange:AddListener(self._OnEnterRange, self)
  self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  self:AddLuaEvent(Module.Recruit.Config.Events.evtOnRecruitPublishingPanelOpened, self._OnRecruitPublishingPanelOpened, self)
  self:AddLuaEvent(Module.Team.Config.evtTeamForceCloseChat, self._OnTeamForceCloseChat, self)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 463-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnOtherLogicTriggerChatSomebody]
FrontChatMainPanel_PC.OnOtherLogicTriggerChatSomebody = function(self)
  if self:IsChatMainInVisible() then
    return
  end
  if not self._ChatPanelEnable then
    self:SetUnActivateDefaultStyleAttr()
    self:ApplyTriggerEnterActivate(true)
  end
  self:OtherLogicTriggerChatSomebody()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 479-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnBussinessCardState]
FrontChatMainPanel_PC.OnBussinessCardState = function(self, state)
  if state then
    self:TriggerBusinessCardOpen()
  else
    self:TriggerBusinessCardClose()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 487-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnChatApplyAddBussinessCard]
FrontChatMainPanel_PC.OnChatApplyAddBussinessCard = function(self, playerInfo, btnConfig, source, pos, reportText)
  if not self.mMiliTaryReqCount then
    self.mMiliTaryReqCount = 0
  end
  self.mMiliTaryReqCount = (self.mMiliTaryReqCount + 1) % 100
  local count = self.mMiliTaryReqCount

  local function OnCSGetMilitaryTagCallback(tag)
    if count ~= self.mMiliTaryReqCount then
      return
    end
    playerInfo.military_tag = tag or 0
    self:AddCreateCommonTipTask(playerInfo, btnConfig, source, pos, reportText)
  end

  Server.FrontEndChatServer:ReqPlayerMilitaryTag(OnCSGetMilitaryTagCallback, playerInfo.player_id)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 507-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnOpenPCChatPanelByEnter]
FrontChatMainPanel_PC.OnOpenPCChatPanelByEnter = function(self)
  if self:IsChatMainInVisible() then
    return
  end
  if ChatActionPanel.IsVisibleInParentPanel(self) then
    self:CloseActionPanel(true)
    if not self._ChatPanelEnable then
      self:ApplyTriggerEnterActivate()
    end
    return
  end
  if self._ChatPanelEnable then
    self:ApplyTriggerExitActivate()
  else
    self:ApplyTriggerEnterActivate()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 527-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnGroupBoxClicked]
FrontChatMainPanel_PC.OnGroupBoxClicked = function(self, index)
  local selectSameChannel = false
  local selectedChannel
  local curChannel = self._mUIChannelType

  local function JudgeSelectTheSameChannel(channeType)
    if curChannel == channeType then
      return true, nil
    end
    self._mLastSelectedChannel = self._mUIChannelType
    self._mUIChannelType = channeType
    Server.FrontEndChatServer:SetCurSelectedChannel_PC(self._mUIChannelType)
    self:SetShouldShowUnread(false)
    self._wtBtnUnread:Collapsed()
    self:RefreshBottomBarTip()
    return false, channeType
  end

  if index == self.TabIndexChangeMap.ClickMulti then
    selectSameChannel, selectedChannel = JudgeSelectTheSameChannel(ChatChannelType.MultiChat)
    Server.FrontEndChatServer:ResetUnredChat()
    selectedChannel = ChatChannelType.WorldChat
  elseif index == self.TabIndexChangeMap.ClickWorld then
    selectSameChannel, selectedChannel = JudgeSelectTheSameChannel(ChatChannelType.WorldChat)
  elseif index == self.TabIndexChangeMap.ClickCollege then
    selectSameChannel, selectedChannel = JudgeSelectTheSameChannel(ChatChannelType.CollegeChat)
  elseif index == self.TabIndexChangeMap.ClickTeam then
    selectSameChannel, selectedChannel = JudgeSelectTheSameChannel(ChatChannelType.TeamChat)
  elseif index == self.TabIndexChangeMap.ClickPrivate then
    selectSameChannel, selectedChannel = JudgeSelectTheSameChannel(ChatChannelType.PrivateChatFriend)
  elseif index == self.TabIndexChangeMap.ClickRecruit then
    selectSameChannel, selectedChannel = JudgeSelectTheSameChannel(ChatChannelType.RecruitmentChat)
  end
  if not selectSameChannel then
    self:OnInitSwitchChannel()
    self._mFrontChatInput_PC:ShouldClear()
    Module.Chat.Field:SetChannel(selectedChannel)
    self._UpdateSysAfterTranslated:SetChannel(selectedChannel)
    if self._ChatPanelEnable then
      self._mCurSelectedChannel:TriggerUIActivate()
    end
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 627-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:DynamicSetRenderOpacity]
FrontChatMainPanel_PC.DynamicSetRenderOpacity = function(self, position, widget)
  local num = #self._mCurSelectedChannel:GetChatList()
  if self._ChatPanelEnable then
    widget:SetRenderOpacity(1.0)
  else
    local curState = Module.Chat.Field:GetChatState_PC():Tail()
    local isLess = curState == Module.Chat.Config.EFrontChatStatePC.LessLine
    if position == num then
      local value = isLess and 0.5 or 0.8
      widget:SetRenderOpacity(value)
    elseif position == num - 1 then
      local value = isLess and 0.3 or 0.5
      widget:SetRenderOpacity(value)
    elseif position == num - 2 then
      widget:SetRenderOpacity(0.3)
    end
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 648-651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnScrolling]
FrontChatMainPanel_PC.OnScrolling = function(self)
  self:SetShouldShowUnread(true)
  self:UpdateUnreadContent()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 653-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnReachBottom]
FrontChatMainPanel_PC.OnReachBottom = function(self)
  self:SetShouldShowUnread(false)
  self:UpdateUnreadContent()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 667-673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnClickSpaceEventCallAdd]
FrontChatMainPanel_PC.OnClickSpaceEventCallAdd = function(self)
  if self._mClickSpaceRecordCount > 1 then
    return
  end
  self._OnMouseButtonDownEventHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
  self._mClickSpaceRecordCount = self._mClickSpaceRecordCount + 1
end

-- Original source @FrontChatMainPanel_PC.lua, lines 675-686.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnClickSpaceEventCallRemove]
FrontChatMainPanel_PC.OnClickSpaceEventCallRemove = function(self)
  if self._mClickSpaceRecordCount <= 0 then
    return
  end
  if self._OnMouseButtonDownEventHandle then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Remove(self._OnMouseButtonDownEventHandle)
    self._mClickSpaceRecordCount = self._mClickSpaceRecordCount - 1
    self._OnMouseButtonDownEventHandle = nil
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 688-706.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnMouseButtonDown]
FrontChatMainPanel_PC.OnMouseButtonDown = function(self, mouseEvent)
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  local geometry = self._wtMainCanvas:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  if isUnder then
    return
  end
  if ChatActionPanel.IsUnderScreenPositionInParentPanel(self, sceenPos) then
    return
  end
  if ChatActionPanel.IsVisibleInParentPanel(self) then
    self:CloseActionPanel(true)
    return
  end
  self:ApplyTriggerExitActivate()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 714-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RegisterSpaceOpenChatVirtualKeyboard]
FrontChatMainPanel_PC.RegisterSpaceOpenChatVirtualKeyboard = function(self)
  if not IsConsole() then
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  self._spaceKeyRegister = inputMonitor:GetActionRegister_KeyEvent()
  if self._spaceKeyRegister then
    self._spaceKeyRegister:AddKeyListener("SpaceBar", self._OnSpaceBarPressedOpenVK, self)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 729-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:UnRegisterSpaceOpenChatVirtualKeyboard]
FrontChatMainPanel_PC.UnRegisterSpaceOpenChatVirtualKeyboard = function(self)
  if self._spaceKeyRegister then
    self._spaceKeyRegister:RemoveAllListeners()
    self._spaceKeyRegister = nil
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 736-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnSpaceBarPressedOpenVK]
FrontChatMainPanel_PC.OnSpaceBarPressedOpenVK = function(self)
  if not IsConsole() then
    return
  end
  if WidgetUtil.IsGamepad() == true then
    return
  end
  if not Module.Chat:GetIsFrontFlow() then
    return
  end
  if self:IsChatMainInVisible() then
    return
  end
  local inputInst = self:GetInputInst()
  if not inputInst or not inputInst._wtEditTxtInput then
    return
  end
  if inputInst._wtEditTxtInput.IsReadOnly then
    return
  end
  if not inputInst._isActivated then
    return
  end
  inputInst._wtEditTxtInput:OpenVirtualKeyboardLua()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 776-782.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:BeforeActivateAnim]
FrontChatMainPanel_PC.BeforeActivateAnim = function(self)
  self._ChatPanelEnable = true
  Server.FrontEndChatServer:SetChatChanelEnable(self._mUIChannelType)
  self:SetWholeCanvasVisibleFilter(ESlateVisibility.HitTestInvisible)
  self:SetStyle(self.ActivateEnum.Activated, true)
  self:DelayScrollToEnd()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 784-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:BeforeUnActivateFirstAnim]
FrontChatMainPanel_PC.BeforeUnActivateFirstAnim = function(self)
  self._ChatPanelEnable = false
  Server.FrontEndChatServer:SetChatChanelEnable(self._mUIChannelType)
  self:SetWholeCanvasVisibleFilter(ESlateVisibility.HitTestInvisible)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 790-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:BeforeUnActivateSecondAnim]
FrontChatMainPanel_PC.BeforeUnActivateSecondAnim = function(self)
  self:SetStyle(self.ActivateEnum.UnActivated, self:IsMultiLine())
  self:DelayScrollToEnd()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 795-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:AfterUnActivateFirstAnim]
FrontChatMainPanel_PC.AfterUnActivateFirstAnim = function(self)
  self._mActivateFlow = self.ActivateFlowEnum.ToUnActivatedSecond
  self:PlayAnimation(self.WBP_Chat_ChatPanel_text_enter, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 800-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:EnterActivate]
FrontChatMainPanel_PC.EnterActivate = function(self)
  UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "GuideHDCommonDescUI", true, false)
  self:_RegisterNavGroup()
  self:_InitGamepadInputShortCuts()
  self:GamepadCloseSideBar()
  self._mFrontChatInput_PC:ActivateState(self)
  self._mCurSelectedChannel:TriggerUIActivate()
  self:OnClickSpaceEventCallAdd()
  self._wtWaterFallList:SetVisibility(ESlateVisibility.Visible)
  self:SetShouldShowUnread(false)
  self:UpdateUnreadContent()
  self:SetWholeCanvasVisibleFilter(ESlateVisibility.SelfHitTestInvisible)
  self._wtDFCanvasPanel_1:SetRenderOpacity(1.0)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 824-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ExitActivate]
FrontChatMainPanel_PC.ExitActivate = function(self, skipCloseActionPanel)
  skipCloseActionPanel = setdefault(skipCloseActionPanel, false)
  UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "GuideHDCommonDescUI", false, false)
  if not skipCloseActionPanel then
    self:_CloseActionPanel()
  end
  self._mFrontChatInput_PC:UnActivateState()
  self._mFrontChatInput_PC:ShouldClear()
  self:GamepadOpenSideBar()
  self:OnClickSpaceEventCallRemove()
  self._wtWaterFallList:SetVisibility(ESlateVisibility.HitTestInvisible)
  self:SetShouldShowUnread(false)
  self._wtBtnUnread:Collapsed()
  self:ExitActionBindState()
  self:SetWholeCanvasVisibleFilter(ESlateVisibility.SelfHitTestInvisible)
  self:ClearExtraCommonTip()
  if IsHD() then
    Module.Chat.Config.evtOnFrontChatMainPanelExit:Invoke()
  end
  self._mLastSelectedChannel = self._mUIChannelType
end

-- Original source @FrontChatMainPanel_PC.lua, lines 855-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ApplyTriggerEnterActivate]
FrontChatMainPanel_PC.ApplyTriggerEnterActivate = function(self, immediate)
  immediate = setdefault(immediate, false)
  if immediate then
    self:EnterActionBindState()
    self:BeforeActivateAnim()
    self:EnterActivate()
    return
  end
  if self._mActivateFlow ~= self.ActivateFlowEnum.NoSwitch then
    return
  end
  self._mActivateFlow = self.ActivateFlowEnum.ToActivated
  self:EnterActionBindState()
  self:PlayAnimation(self.WBP_Chat_ChatPanel_start01, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:GamepadCloseSideBar()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 874-898.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ApplyTriggerExitActivate]
FrontChatMainPanel_PC.ApplyTriggerExitActivate = function(self, immediate, skipCloseActionPanel)
  self:ClearExtraCommonTip()
  immediate = setdefault(immediate, false)
  skipCloseActionPanel = setdefault(skipCloseActionPanel, false)
  self._skipCloseActionPanelOnExit = skipCloseActionPanel
  if immediate then
    self:ForceCloseActivateAnim()
    self:BeforeUnActivateFirstAnim()
    self:BeforeUnActivateSecondAnim()
    self:ExitActivate(skipCloseActionPanel)
    self._skipCloseActionPanelOnExit = false
    return
  end
  if self._mActivateFlow ~= self.ActivateFlowEnum.NoSwitch then
    return
  end
  self:OnClickSpaceEventCallRemove()
  self:ExitActionBindState()
  self._mActivateFlow = self.ActivateFlowEnum.ToUnActivatedFirst
  self:PlayAnimation(self.WBP_Chat_ChatPanel_end, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:GamepadHideBackgroundMask()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 900-911.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ForceCloseActivateAnim]
FrontChatMainPanel_PC.ForceCloseActivateAnim = function(self)
  if self._mActivateFlow == self.ActivateFlowEnum.ToActivated then
    self:StopAnimation(self.WBP_Chat_ChatPanel_start01)
  elseif self._mActivateFlow == self.ActivateFlowEnum.ToUnActivatedFirst then
    self._mActivateFlow = self.ActivateFlowEnum.NoSwitch
    self:StopAnimation(self.WBP_Chat_ChatPanel_end)
    self._ChatPanelEnable = true
    Server.FrontEndChatServer:SetChatChanelEnable(self._mUIChannelType)
  elseif self._mActivateFlow == self.ActivateFlowEnum.ToUnActivatedSecond then
    self:StopAnimation(self.WBP_Chat_ChatPanel_text_enter)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 913-915.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RemoveActivateFlowState]
FrontChatMainPanel_PC.RemoveActivateFlowState = function(self)
  self._mActivateFlow = self.ActivateFlowEnum.NoSwitch
end

-- Original source @FrontChatMainPanel_PC.lua, lines 917-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnAnimStarted]
FrontChatMainPanel_PC.OnAnimStarted = function(self, anim)
  if anim == self.WBP_Chat_ChatPanel_start01 then
    self:BeforeActivateAnim()
  elseif anim == self.WBP_Chat_ChatPanel_end then
    self:BeforeUnActivateFirstAnim()
  elseif anim == self.WBP_Chat_ChatPanel_text_enter then
    self:BeforeUnActivateSecondAnim()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 927-946.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnAnimFinished]
FrontChatMainPanel_PC.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Chat_ChatPanel_start01 and self._mActivateFlow == self.ActivateFlowEnum.ToActivated then
    self:RemoveActivateFlowState()
    self:EnterActivate()
    if not self.mRedTrigger then
      self:RegisterReddot()
      self.mRedTrigger = true
    end
  elseif anim == self.WBP_Chat_ChatPanel_end and self._mActivateFlow == self.ActivateFlowEnum.ToUnActivatedFirst then
    self:AfterUnActivateFirstAnim()
  elseif anim == self.WBP_Chat_ChatPanel_text_enter and self._mActivateFlow == self.ActivateFlowEnum.ToUnActivatedSecond then
    local skipCloseActionPanel = self._skipCloseActionPanelOnExit
    self._skipCloseActionPanelOnExit = false
    self:RemoveActivateFlowState()
    self:ExitActivate(skipCloseActionPanel)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 950-979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnReceiveNewChat]
FrontChatMainPanel_PC.OnReceiveNewChat = function(self, channel, num, bSlow, unreadNum)
  unreadNum = setdefault(unreadNum, num)
  if self._mIsFirstReceiveMsg then
    if #self._mCurSelectedChannel:GetChatList() > 0 then
      self._mIsFirstReceiveMsg = false
    end
    self:RefreshWaterFallAllItem()
    self:DelayScrollToEnd()
    return
  end
  self:RefreshWaterFallItemConunt()
  if not self._ChatPanelEnable then
    self:ScrollToEnd()
    return
  end
  if not self:GetShouldShowUnread() then
    if bSlow and 1 < num then
      self:ScrollToEnd()
    else
      self:ScrollToEnd()
    end
    self._unreadNum = 0
  else
    self._unreadNum = self._unreadNum + unreadNum
    self:UpdateUnreadContent()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 981-983.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RefreshWaterFallItemConunt]
FrontChatMainPanel_PC.RefreshWaterFallItemConunt = function(self)
  self._wtWaterFallList:RefreshItemCount()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 985-987.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RefreshWaterFallAllItem]
FrontChatMainPanel_PC.RefreshWaterFallAllItem = function(self)
  self._wtWaterFallList:RefreshAllItems()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 989-995.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RemoveResidualScollEndTimer]
FrontChatMainPanel_PC.RemoveResidualScollEndTimer = function(self)
  if self._mScrollToEndTimer then
    self._mScrollToEndTimer:Stop()
    self._mScrollToEndTimer:Release()
    self._mScrollToEndTimer = nil
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 998-1011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:DelayScrollToEnd]
FrontChatMainPanel_PC.DelayScrollToEnd = function(self)
  local function TimeArrive()
    self:ScrollToEnd()
  end

  self:RemoveResidualScollEndTimer()
  if not self._mCurSelectedChannel then
    return
  end
  self._mScrollToEndTimer = Timer:NewIns(0.01, 0)
  self._mScrollToEndTimer:AddListener(TimeArrive)
  self._mScrollToEndTimer:Start()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1013-1031.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ScrollToEnd]
FrontChatMainPanel_PC.ScrollToEnd = function(self)
  self:RemoveResidualScollEndTimer()
  if not self._mCurSelectedChannel then
    return
  end
  local index = #self._mCurSelectedChannel:GetChatList()
  if index == 0 then
    return
  end
  self._wtWaterFallList:ScrollToEndByIndex(index)
  self._lastIndex = index
  if not self._ChatPanelEnable then
    self._wtWaterFallList:ForceSetScrollBarVisible(false)
    self._wtWaterFallList:SetAlwaysShowScrollbar(false)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1033-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:UpdateUnreadContent]
FrontChatMainPanel_PC.UpdateUnreadContent = function(self)
  if not self._ChatPanelEnable then
    self._wtBtnUnread:Collapsed()
    return
  end
  local text = Module.Chat.Config.Loc.ReturnToEnd
  if self._unreadNum > 0 and self._unreadNum < 100 then
    text = StringUtil.PluralTextFormat(Module.Chat.Config.Loc.UnreadMessage_PC, {
      MsgNum = self._unreadNum
    })
  elseif self._unreadNum > 99 then
    text = StringUtil.PluralTextFormat(Module.Chat.Config.Loc.UnreadMessage_PC, {MsgNum = 99})
  end
  self._wtTxtUnread:SetText(text)
  if self:GetShouldShowUnread() then
    self._wtBtnUnread:Visible()
  else
    self._unreadNum = 0
    self._wtBtnUnread:Collapsed()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1058-1060.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ApplyExitActivate]
FrontChatMainPanel_PC.ApplyExitActivate = function(self)
  self:ApplyTriggerExitActivate()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1062-1064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:SetShouldShowUnread]
FrontChatMainPanel_PC.SetShouldShowUnread = function(self, value)
  self._mShouldShowUnread = value
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1066-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:GetShouldShowUnread]
FrontChatMainPanel_PC.GetShouldShowUnread = function(self)
  if not self._ChatPanelEnable then
    return false
  end
  return self._mShouldShowUnread
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1073-1075.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:GetLastSelectedChannel]
FrontChatMainPanel_PC.GetLastSelectedChannel = function(self)
  return self._mLastSelectedChannel
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1077-1079.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:GetInputInst]
FrontChatMainPanel_PC.GetInputInst = function(self)
  return self._mFrontChatInput_PC
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1082-1094.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ConstructDisplayMsg]
FrontChatMainPanel_PC.ConstructDisplayMsg = function(self, channeInst, chatMsg)
  local finalText, senderId = channeInst:GetStandardMsgText(chatMsg)
  if chatMsg.msg_type == ChatMsgType.Voice and (IsBuildRegionGlobal() or IsBuildRegionGA()) then
    finalText = Module.Chat.Config.Loc.NotHavePrivateChatTip_PC
  end
  if chatMsg.sender_id == Server.AccountServer:GetPlayerId() then
    return self:BuildSelfPlayerInfo(senderId, chatMsg, finalText, self._mUIChannelType)
  end
  return channeInst:ExtractDisplayContent(chatMsg, finalText, self._mUIChannelType)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1096-1098.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:GetCurUIChannelType]
FrontChatMainPanel_PC.GetCurUIChannelType = function(self)
  return self._mUIChannelType
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1101-1134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:BuildSelfPlayerInfo]
FrontChatMainPanel_PC.BuildSelfPlayerInfo = function(self, senderId, chatMsg, finalText, uiChannelType)
  local playerSimpleInfo = {
    senderId = senderId,
    receiveName = nil,
    senderName = Server.RoleInfoServer.nickName,
    content = finalText,
    msgChannel = chatMsg.custom_chat_channel,
    chatChannel = uiChannelType,
    pc_should_show_time = chatMsg.pc_should_show_time,
    pc_show_time_ts_sec = chatMsg.pc_show_time_ts_sec
  }
  local selfDynamicData = DynamicLogic.GetSelectDynamicData()
  if selfDynamicData and selfDynamicData.MomentTypeID then
    playerSimpleInfo.mounted_moment_type_id = selfDynamicData.MomentTypeID
  end
  if chatMsg.content then
    playerSimpleInfo.shareWeaponCode = chatMsg.content.custom_chat_weaponCode
  else
    playerSimpleInfo.shareWeaponCode = chatMsg.custom_chat_weaponCode
  end
  if chatMsg.receiver_id then
    local otherPlayerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(chatMsg.receiver_id)
    if otherPlayerInfo then
      playerSimpleInfo.receiverId = chatMsg.receiver_id
      playerSimpleInfo.receiverName = otherPlayerInfo.nick_name
    end
  end
  return playerSimpleInfo
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1137-1157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OtherLogicTriggerChatSomebody]
FrontChatMainPanel_PC.OtherLogicTriggerChatSomebody = function(self)
  local inputInst = self:GetInputInst()
  if not inputInst then
    return
  end
  local judgeResult = self._mUIChannelType == ChatChannelType.MultiChat or self._mUIChannelType == ChatChannelType.PrivateChatFriend
  judgeResult = judgeResult or self._mUIChannelType == ChatChannelType.PrivateChatStanger
  if judgeResult then
    inputInst:PrivateSpeakInit(true)
    return
  end
  self._wtDFTabV3GroupBox:SetTabIndex(self.TabIndexChangeMap.ClickMulti, true)
  inputInst:PrivateSpeakInit(true)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1159-1162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:TriggerBusinessCardOpen]
FrontChatMainPanel_PC.TriggerBusinessCardOpen = function(self)
  self.mBussinessCardState = true
  self:OnClickSpaceEventCallRemove()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1164-1169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:TriggerBusinessCardClose]
FrontChatMainPanel_PC.TriggerBusinessCardClose = function(self)
  self.mBussinessCardState = false
  if self._ChatPanelEnable then
    self:OnClickSpaceEventCallAdd()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1171-1186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:AddCreateCommonTipTask]
FrontChatMainPanel_PC.AddCreateCommonTipTask = function(self, playerInfo, btnConfig, source, pos, reportText)
  self:ClearExtraCommonTip()

  local function CreateCallback()
    Module.Chat.Config.evtChatBussinessCardState:Invoke(true)
  end

  local function CloseCallback()
    Module.Chat.Config.evtChatBussinessCardState:Invoke(false)
    self:ClearExtraCommonTip()
  end

  self.commonPlayerTipHandle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonTipsPlayer, CreateCallback, nil, playerInfo, self, btnConfig, source[1], source[2], reportText, nil, pos, CloseCallback)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1188-1194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ClearExtraCommonTip]
FrontChatMainPanel_PC.ClearExtraCommonTip = function(self)
  if self.commonPlayerTipHandle then
    Facade.UIManager:CloseUIByHandle(self.commonPlayerTipHandle)
    self.commonPlayerTipHandle = nil
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1201-1211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:InitMainTopTabContent]
FrontChatMainPanel_PC.InitMainTopTabContent = function(self)
  self.mainTopTabDataList = {}
  table.insert(self.mainTopTabDataList, TabUIContentData:NewIns(111, "", true, Module.Chat.Config.ChatMainIcon_PC[0], true))
  table.insert(self.mainTopTabDataList, TabUIContentData:NewIns(112, "", true, Module.Chat.Config.ChatMainIcon_PC[1], true))
  if Server.FrontEndChatServer:IsStudentPrivilege() then
    table.insert(self.mainTopTabDataList, TabUIContentData:NewIns(113, "", true, Module.Chat.Config.ChatMainIcon_PC[2], true))
  end
  table.insert(self.mainTopTabDataList, TabUIContentData:NewIns(114, "", true, Module.Chat.Config.ChatMainIcon_PC[3], true))
  table.insert(self.mainTopTabDataList, TabUIContentData:NewIns(115, "", true, Module.Chat.Config.ChatMainIcon_PC[4], true))
  table.insert(self.mainTopTabDataList, TabUIContentData:NewIns(116, "", true, Module.Chat.Config.ChatMainIcon_PC[5], true))
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1213-1215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnGetTopTabItemCount]
FrontChatMainPanel_PC.OnGetTopTabItemCount = function(self)
  return #self.mainTopTabDataList
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1217-1225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnProcessTopTabItemWidget]
FrontChatMainPanel_PC.OnProcessTopTabItemWidget = function(self, position, topTabItem)
  local dataIdx = position + 1
  local topTabData = self.mainTopTabDataList[dataIdx]
  if not topTabData then
    return
  end
  local curSelectTabIdx = self._wtDFTabV3GroupBox:GetCurSelectedIndex()
  topTabData:UpdateTabByLuaTabUIContent(topTabItem, curSelectTabIdx == position)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1227-1230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnBtnMainTabClick]
FrontChatMainPanel_PC.OnBtnMainTabClick = function(self, idx)
  local a = 1
  self:_OnGroupBoxClicked(idx)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1236-1255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RegisterEnterOpenChat]
FrontChatMainPanel_PC.RegisterEnterOpenChat = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  self._enterClickHandler = inputMonitor:AddDisplayActionBinding("OpenChat", EInputEvent.IE_Pressed, self.ActuaEnterClickFunc, self, EDisplayInputActionPriority.UI_Chat)
  self._chatHallActionSwitchHandler = inputMonitor:AddDisplayActionBinding("ChatHallSwitchAction", EInputEvent.IE_Pressed, self._TriggerChatHallActionSwitch, self, EDisplayInputActionPriority.UI_Chat)
  self._chatHallActionSwitchHandler_Gamepad = self:AddInputActionBinding("ChatHallSwitchAction", EInputEvent.IE_Pressed, self._TriggerChatHallActionSwitch, self, EDisplayInputActionPriority.UI_Chat)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1257-1274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:UnRegisterEnterOpenChat]
FrontChatMainPanel_PC.UnRegisterEnterOpenChat = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._enterClickHandler then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._enterClickHandler)
    self._enterClickHandler = nil
  end
  if self._chatHallActionSwitchHandler then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._chatHallActionSwitchHandler)
    self._chatHallActionSwitchHandler = nil
  end
  if self._chatHallActionSwitchHandler_Gamepad then
    self:RemoveInputActionBinding(self._chatHallActionSwitchHandler_Gamepad)
    self._chatHallActionSwitchHandler_Gamepad = nil
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1276-1293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ActuaEnterClickFunc]
FrontChatMainPanel_PC.ActuaEnterClickFunc = function(self)
  if not Module.Chat:GetIsFrontFlow() then
    return
  end
  if Facade.UIManager:CheckAnyBlockUIIsLoading() then
    return
  end
  local subStage = Facade.GameFlowManager:GetCurrentSubStage()
  if subStage == ESubStage.SafeHouse3D then
    LogAnalysisTool.SignButtonClicked(10020003)
  end
  self:OnOpenPCChatPanelByEnter()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1300-1323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:EnterActionBindState]
FrontChatMainPanel_PC.EnterActionBindState = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  self._tabClickHandler = inputMonitor:AddDisplayActionBinding("MainTabView", EInputEvent.IE_Pressed, self._mFrontChatInput_PC.OnExecuteTabClick, self._mFrontChatInput_PC, EDisplayInputActionPriority.UI_Chat)
  self._escClickHandler = inputMonitor:AddDisplayActionBinding("Back", EInputEvent.IE_Pressed, self.ActionBindApplyTriggerExitActivate, self, EDisplayInputActionPriority.UI_Chat)
  Module.Chat:SetChatActivatedState(true)
  inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Chat, true)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1325-1338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ActionBindApplyTriggerExitActivate]
FrontChatMainPanel_PC.ActionBindApplyTriggerExitActivate = function(self)
  if ChatActionPanel.IsVisibleInParentPanel(self) then
    self:CloseActionPanel(true)
    return
  end
  if self._mActivateFlow ~= self.ActivateFlowEnum.NoSwitch then
    self:ApplyTriggerExitActivate(true)
    self:SetUnActivateDefaultStyleAttr()
    return
  end
  self:ApplyTriggerExitActivate()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1340-1358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ExitActionBindState]
FrontChatMainPanel_PC.ExitActionBindState = function(self)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._tabClickHandler then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._tabClickHandler)
  end
  if self._escClickHandler then
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._escClickHandler)
  end
  self:_RemoveGamepadInputShortCuts()
  WidgetUtil.SetUserFocusToGameViewport()
  self:_RemoveNavGroup()
  Module.Chat:SetChatActivatedState(false)
  inputMonitor:SetActionsPriorityGate(EDisplayInputActionPriority.UI_Chat, false)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1364-1366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:PushChatMainState]
FrontChatMainPanel_PC.PushChatMainState = function(self, stateValue)
  self:SetChatMainStyleByState()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1368-1370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:PopChatMainState]
FrontChatMainPanel_PC.PopChatMainState = function(self)
  self:SetChatMainStyleByState(true)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1372-1378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:IsMultiLine]
FrontChatMainPanel_PC.IsMultiLine = function(self)
  local curState = Module.Chat.Field:GetChatState_PC():Tail()
  if curState == Module.Chat.Config.EFrontChatStatePC.MultiLine then
    return true
  end
  return false
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1380-1402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:SetChatMainStyleByState]
FrontChatMainPanel_PC.SetChatMainStyleByState = function(self, forceUpdate)
  forceUpdate = setdefault(forceUpdate, false)
  local curState = Module.Chat.Field:GetChatState_PC():Tail()
  local secondToTailState = Module.Chat.Field:GetChatState_PC():SecondToTail()
  if not forceUpdate and secondToTailState and secondToTailState == curState then
    return
  end
  if self._ChatPanelEnable or self._mActivateFlow == self.ActivateFlowEnum.ToUnActivatedFirst then
    self:ApplyTriggerExitActivate(true)
    self:SetUnActivateDefaultStyleAttr()
  else
    self:ForceCloseActivateAnim()
    if self.SetStyle then
      self:SetStyle(self.ActivateEnum.UnActivated, self:IsMultiLine())
    end
    self:SetWholeCanvasVisibleFilter(ESlateVisibility.SelfHitTestInvisible)
    self:SetUnActivateDefaultStyleAttr()
    self:DelayScrollToEnd()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1404-1428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:SetUnActivateDefaultStyleAttr]
FrontChatMainPanel_PC.SetUnActivateDefaultStyleAttr = function(self)
  if not isvalid(self._wtWaterFallList) then
    return
  end
  if not isvalid(self._wtMainCanvas) then
    return
  end
  if not isvalid(self._wtDFCanvasPanel_1) then
    return
  end
  if not isvalid(self._wtTheWholeCanvas) then
    return
  end
  self._wtWaterFallList:SetRenderOpacity(1.0)
  self._wtMainCanvas:SetRenderOpacity(1.0)
  self._wtDFCanvasPanel_1:SetRenderOpacity(1.0)
  self._wtTheWholeCanvas:SetRenderOpacity(1.0)
  self._wtWaterFallList:SetRenderScale(FVector2D(1.0, 1.0))
  self._wtWaterFallList:SetRenderTransformPivot(FVector2D(0.0, 0.5))
  self._wtWaterFallList:SetRenderTranslation(FVector2D(0.0, 0.0))
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1430-1452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:SetWholeCanvasVisibleFilter]
FrontChatMainPanel_PC.SetWholeCanvasVisibleFilter = function(self, value)
  if not isvalid(self._wtTheWholeCanvas) then
    return
  end
  local bCollapseWholeCanvas = false
  if not self:IsChatMainInVisible() then
    self._wtTheWholeCanvas:SetVisibility(value)
  else
    self._wtTheWholeCanvas:SetVisibility(ESlateVisibility.Collapsed)
    bCollapseWholeCanvas = true
  end
  if IsConsole() and not self._ChatPanelEnable then
    self._wtTheWholeCanvas:SetVisibility(ESlateVisibility.Collapsed)
    bCollapseWholeCanvas = true
  end
  if bCollapseWholeCanvas then
    self:CloseActionPanel(false)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1454-1457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:IsChatMainInVisible]
FrontChatMainPanel_PC.IsChatMainInVisible = function(self)
  local curState = Module.Chat.Field:GetChatState_PC():Tail()
  return curState == Module.Chat.Config.EFrontChatStatePC.InVisibly
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1460-1474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_CaptureOSSwitchModeHBoxBasePos]
FrontChatMainPanel_PC.CaptureOSSwitchModeHBoxBasePos = function(self)
  if not (REGION_OVERSEAS and self._wtSwitchModeHBox) or hasdestroy(self._wtSwitchModeHBox) then
    return
  end
  if self._osSwitchModeHBoxBasePos then
    return
  end
  if not UWidgetLayoutLibrary or not UWidgetLayoutLibrary.SlotAsCanvasSlot then
    return
  end
  local slot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtSwitchModeHBox)
  if slot and slot.GetPosition then
    self._osSwitchModeHBoxBasePos = slot:GetPosition()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1476-1512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_RefreshOSHallEntryLayout]
FrontChatMainPanel_PC.RefreshOSHallEntryLayout = function(self)
  if not REGION_OVERSEAS then
    return
  end
  if not self._wtSwitchModeHBox or hasdestroy(self._wtSwitchModeHBox) then
    return
  end
  if not self._wtAnnouncementPanel or hasdestroy(self._wtAnnouncementPanel) then
    return
  end
  if not UWidgetLayoutLibrary or not UWidgetLayoutLibrary.SlotAsCanvasSlot then
    return
  end
  self:_CaptureOSSwitchModeHBoxBasePos()
  local hboxSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtSwitchModeHBox)
  if not hboxSlot or not hboxSlot.SetPosition then
    return
  end
  local bAnnShow = Server.FrontEndChatServer:CheckShowAnnouncement()
  local bSwitchShow = self._wtSwitchMode_OS and not hasdestroy(self._wtSwitchMode_OS) and self._wtSwitchMode_OS:GetVisibility() ~= ESlateVisibility.Collapsed and self._wtSwitchMode_OS:GetVisibility() ~= ESlateVisibility.Hidden
  if bAnnShow and bSwitchShow then
    UIUtil.AttachWidgetTo(self, self._wtSwitchModeHBox, self._wtAnnouncementPanel, OS_HALL_ENTRY_LAYOUT_SPACING, LuaGlobalConst.TOP_LEFT_VECTOR, LuaGlobalConst.BOTTOM_LEFT_VECTOR)
  elseif self._osSwitchModeHBoxBasePos then
    hboxSlot:SetPosition(self._osSwitchModeHBoxBasePos)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1514-1527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_ScheduleOSHallEntryLayoutRefresh]
FrontChatMainPanel_PC.ScheduleOSHallEntryLayoutRefresh = function(self)
  if not REGION_OVERSEAS then
    return
  end
  self:_RefreshOSHallEntryLayout()
  if self._osHallEntryLayoutTimer then
    self._osHallEntryLayoutTimer:Release()
    self._osHallEntryLayoutTimer = nil
  end
  self._osHallEntryLayoutTimer = Timer:NewIns(0.15, 1)
  self._osHallEntryLayoutTimer:AddListener(self._RefreshOSHallEntryLayout, self)
  self._osHallEntryLayoutTimer:Start()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1531-1557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ShowAnnouncement]
FrontChatMainPanel_PC.ShowAnnouncement = function(self)
  if not Server.FrontEndChatServer:CheckChatIsInLobby() then
    return
  end
  local subStage = Facade.GameFlowManager:GetCurrentSubStage()
  if subStage == ESubStage.SafeHouse3D then
    self._wtAnnouncementPanel:Collapsed()
    if self._announcementTimer then
      self._announcementTimer:Release()
      self._announcementTimer = nil
    end
    return
  end
  local bShow = self:_ChatShowAnnouncement()
  if not bShow then
    if self._announcementTimer then
      self._announcementTimer:Release()
      self._announcementTimer = nil
    end
  elseif self._announcementTimer == nil then
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1559-1568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:HideAnnouncement]
FrontChatMainPanel_PC.HideAnnouncement = function(self)
  self._wtAnnouncementPanel:PlayAnimOut()
  if self._announcementTimer then
    self._announcementTimer:Release()
    self._announcementTimer = nil
  end
  if REGION_OVERSEAS then
    self:_ScheduleOSHallEntryLayoutRefresh()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1571-1585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_ChatShowAnnouncement]
FrontChatMainPanel_PC.ChatShowAnnouncement = function(self)
  local bShow, bRolling, content = Server.FrontEndChatServer:CheckShowAnnouncement()
  if bShow then
    self._wtAnnouncementPanel:SetData(bRolling, content)
    self._wtAnnouncementPanel:SelfHitTestInvisible()
    self._wtAnnouncementPanel:PlayAnimIn()
  else
    self._wtAnnouncementPanel:PlayAnimOut()
  end
  if REGION_OVERSEAS then
    self:_ScheduleOSHallEntryLayoutRefresh()
  end
  return bShow
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1589-1601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ShowMoss]
FrontChatMainPanel_PC.ShowMoss = function(self, bCacheMoss, bInSafeHouse)
  if REGION_OVERSEAS then
    return
  end
  bCacheMoss = setdefault(bCacheMoss, false)
  bInSafeHouse = setdefault(bInSafeHouse, false)
  if bCacheMoss then
    Module.Moss:SetMossMainPanel(self._wtMossMainPanel)
  end
  self._wtMossMainPanel:SelfHitTestInvisible()
  self._wtMossMainPanel:CheckShowMoss(false)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1604-1613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:HideMoss]
FrontChatMainPanel_PC.HideMoss = function(self)
  if REGION_OVERSEAS then
    return
  end
  if Module.Moss:GetInSafeHouse() then
    loginfo("[MossMainPanel] hidemoss return by safehouse:")
    return
  end
  self._wtMossMainPanel:HideAllMoss(false)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1615-1621.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:AdaptTopTabSize]
FrontChatMainPanel_PC.AdaptTopTabSize = function(self)
  if Server.FrontEndChatServer:IsStudentPrivilege() then
    self._wtDFTabV3GroupBox:SetItemOptionSize(FVector2D(165.649994, 86.0))
  else
    self._wtDFTabV3GroupBox:SetItemOptionSize(FVector2D(199.199997, 86.0))
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1623-1629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OnStudentPrivilegeChange]
FrontChatMainPanel_PC.OnStudentPrivilegeChange = function(self)
  self:AdaptTopTabSize()
  self:ChangeTabIndexMap()
  self:InitMainTopTabContent()
  self._wtDFTabV3GroupBox:RefreshTab()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1632-1651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnEnterRange]
FrontChatMainPanel_PC.OnEnterRange = function(self, _bIsEnter)
  self._bIsInRange = _bIsEnter
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._bIsInRange then
    local curInpurtType = UGPInputHelper.GetCurrentInputType(GetGameInstance())
    self:_OnInputTypeChanged(curInpurtType)
  else
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._enterClickHandler)
    self._enterClickHandler = inputMonitor:AddDisplayActionBinding("OpenChat", EInputEvent.IE_Pressed, self.ActuaEnterClickFunc, self, EDisplayInputActionPriority.UI_Chat)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1653-1671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:RefreshBottomBarTip]
FrontChatMainPanel_PC.RefreshBottomBarTip = function(self)
  if WidgetUtil.IsGamepad() == true then
    if not self._inputSummarySnapshot then
      self._inputSummarySnapshot = Module.CommonBar:TakeBottomBarTempInputSummarySnapshot()
    end
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "select",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "Chat_SendMsg",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "back",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
    if Module.Gunsmith.GunsmithCodeClipBoard_Console ~= nil then
      table.insert(summaryList, {
        actionName = "Chat_PasteGunSmithCode",
        func = nil,
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      })
    end
    if self:ShouldShowSwitchChannelTip() then
      table.insert(summaryList, {
        actionName = "Chat_SwitchPanel_Gamepad",
        func = nil,
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      })
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1673-1691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ShouldShowSwitchChannelTip]
FrontChatMainPanel_PC.ShouldShowSwitchChannelTip = function(self)
  local curChannelType = self._mUIChannelType
  if curChannelType == ChatChannelType.MultiChat then
    local hasPrivateTarget = #Module.Chat.Field.PrivateMsgViewModel:GetPrivateInfoCache_PC() > 0
    if hasPrivateTarget then
      return true
    end
    local isInTeam = Module.Chat.Field.TeamViewModel:IsInTeam()
    if isInTeam then
      return true
    end
  end
  if curChannelType == ChatChannelType.PrivateChatFriend then
    return #Module.Chat.Field.PrivateMsgViewModel:GetPrivateInfoCache_PC() > 1
  end
  return false
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1693-1741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnInputTypeChanged]
FrontChatMainPanel_PC.OnInputTypeChanged = function(self, InputType)
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  if self._bIsInRange then
    if InputType == EGPInputType.Gamepad then
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._enterClickHandler)
    else
      inputMonitor:RemoveDisplayActoinBingingForHandle(self._enterClickHandler)
      self._enterClickHandler = inputMonitor:AddDisplayActionBinding("OpenChat", EInputEvent.IE_Pressed, self.ActuaEnterClickFunc, self, EDisplayInputActionPriority.UI_Chat)
    end
  end
  if self._ChatPanelEnable == true then
    if InputType == EGPInputType.Gamepad then
      if not self._inputSummarySnapshot then
        self._inputSummarySnapshot = Module.CommonBar:TakeBottomBarTempInputSummarySnapshot()
      end
      local summaryList = {}
      table.insert(summaryList, {
        actionName = "select",
        func = nil,
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      })
      table.insert(summaryList, {
        actionName = "Chat_SendMsg",
        func = nil,
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      })
      table.insert(summaryList, {
        actionName = "back",
        func = nil,
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      })
      if Module.Gunsmith.GunsmithCodeClipBoard_Console ~= nil then
        table.insert(summaryList, {
          actionName = "Chat_PasteGunSmithCode",
          func = nil,
          caller = self,
          bUIOnly = true,
          bHideIcon = false
        })
      end
      if self:ShouldShowSwitchChannelTip() then
        table.insert(summaryList, {
          actionName = "Chat_SwitchPanel_Gamepad",
          func = nil,
          caller = self,
          bUIOnly = true,
          bHideIcon = false
        })
      end
      Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
    elseif self._inputSummarySnapshot then
      Module.CommonBar:ApplyBottomBarTempInputSummarySnapshot(self._inputSummarySnapshot)
      self._inputSummarySnapshot = nil
    end
  end
  if IsConsole() then
    self:_RefreshEditTxtInputBlockState(InputType)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1743-1759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_RefreshEditTxtInputBlockState]
FrontChatMainPanel_PC.RefreshEditTxtInputBlockState = function(self, inputType)
  logerror("FrontChatMainPanel_PC:_RefreshEditTxtInputBlockState", inputType)
  local _wtEditTxtInput = self:Wnd("DFEditableTextBox_184", UIWidgetBase)
  _wtEditTxtInput:Visible()
  if inputType == EGPInputType.Gamepad then
    if _wtEditTxtInput.SetBlockHardwareTextInputLua then
      _wtEditTxtInput:SetBlockHardwareTextInputLua(false)
    end
    _wtEditTxtInput:SetHintText("")
  else
    if _wtEditTxtInput.SetBlockHardwareTextInputLua then
      _wtEditTxtInput:SetBlockHardwareTextInputLua(true)
    end
    local hintText = Module.Chat.Config.Loc.ChatMainPanelInputHintText_PC or ""
    _wtEditTxtInput:SetHintText(hintText)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1762-1835.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_InitGamepadInputShortCuts]
FrontChatMainPanel_PC.InitGamepadInputShortCuts = function(self)
  if not self._ShortCuts_NextTab then
    self._ShortCuts_NextTab = self:AddInputActionBinding("Common_SwitchToNextTab_Shoulder", EInputEvent.IE_Pressed, self._SelectNextChatTab, self, EDisplayInputActionPriority.UI_Chat)
  end
  if not self._ShortCuts_PrevTab then
    self._ShortCuts_PrevTab = self:AddInputActionBinding("Common_SwitchToPrevTab_Shoulder", EInputEvent.IE_Pressed, self._SelectPrevChatTab, self, EDisplayInputActionPriority.UI_Chat)
  end
  if not self._ShortCuts_OpenEmoji then
    self._ShortCuts_OpenEmoji = self:AddInputActionBinding("Common_ButtonTop", EInputEvent.IE_Pressed, self.OpenEmojiPanel, self, EDisplayInputActionPriority.UI_Chat)
  end
  if not self._ShortCuts_Send then
    self._ShortCuts_Send = self:AddInputActionBinding("Chat_SendMsg", EInputEvent.IE_Pressed, self.SendChatTextByGamepad, self, EDisplayInputActionPriority.UI_Chat)
  end
  if Module.Gunsmith.GunsmithCodeClipBoard_Console ~= nil then
    self._ShortCuts_PasteGunsmithCode = self:AddInputActionBinding("Chat_PasteGunSmithCode", EInputEvent.IE_Pressed, self.PasteGunsmithCodeByGamepad, self, EDisplayInputActionPriority.UI_Chat)
  end
  if not self._shortcuts_SwitchPanel then
    self._shortcuts_SwitchPanel = self:AddInputActionBinding("Chat_SwitchPanel_Gamepad", EInputEvent.IE_Pressed, self._mFrontChatInput_PC.OnExecuteTabClick, self._mFrontChatInput_PC, EDisplayInputActionPriority.UI_Chat)
  end
  local wtTabKeyIconLeft = self:Wnd("WBP_CommonKeyIconBox_Left", HDKeyIconBox)
  local wtTabKeyIconRight = self:Wnd("WBP_CommonKeyIconBox_Right", HDKeyIconBox)
  local wtTabKeyIconEmoji = self:Wnd("WBP_CommonKeyIconBox_Emoji", HDKeyIconBox)
  wtTabKeyIconLeft:SetOnlyDisplayOnGamepad(true)
  wtTabKeyIconLeft:InitByDisplayInputActionName("Common_SwitchToPrevTab_Shoulder", true, 0, false)
  wtTabKeyIconRight:SetOnlyDisplayOnGamepad(true)
  wtTabKeyIconRight:InitByDisplayInputActionName("Common_SwitchToNextTab_Shoulder", true, 0, false)
  wtTabKeyIconEmoji:SetOnlyDisplayOnGamepad(true)
  wtTabKeyIconEmoji:InitByDisplayInputActionName("Common_ButtonTop", true, 0, false)
  if WidgetUtil.IsGamepad() == true then
    if not self._inputSummarySnapshot then
      self._inputSummarySnapshot = Module.CommonBar:TakeBottomBarTempInputSummarySnapshot()
    end
    local summaryList = {}
    table.insert(summaryList, {
      actionName = "select",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "Chat_SendMsg",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
    table.insert(summaryList, {
      actionName = "back",
      func = nil,
      caller = self,
      bUIOnly = true,
      bHideIcon = false
    })
    if Module.Gunsmith.GunsmithCodeClipBoard_Console ~= nil then
      table.insert(summaryList, {
        actionName = "Chat_PasteGunSmithCode",
        func = nil,
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      })
    end
    if self:ShouldShowSwitchChannelTip() then
      table.insert(summaryList, {
        actionName = "Chat_SwitchPanel_Gamepad",
        func = nil,
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      })
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(summaryList, true, true)
  end
  self._IsBottomBarVisbile = Module.CommonBar:IsBottomBarVisible()
  if not Module.Chat.Field:IsSafehouse3D() then
    Module.CommonBar:ShowBottomBarOnly(true)
  end
  if IsHD() and WidgetUtil.IsGamepad() then
    Module.Chat.Config.evtOnFrontChatMainPanelEnter:Invoke()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1837-1881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_RemoveGamepadInputShortCuts]
FrontChatMainPanel_PC.RemoveGamepadInputShortCuts = function(self)
  if self._ShortCuts_NextTab then
    self:RemoveInputActionBinding(self._ShortCuts_NextTab)
    self._ShortCuts_NextTab = nil
  end
  if self._ShortCuts_PrevTab then
    self:RemoveInputActionBinding(self._ShortCuts_PrevTab)
    self._ShortCuts_PrevTab = nil
  end
  if self._ShortCuts_OpenEmoji then
    self:RemoveInputActionBinding(self._ShortCuts_OpenEmoji)
    self._ShortCuts_OpenEmoji = nil
  end
  if self._ShortCuts_Send then
    self:RemoveInputActionBinding(self._ShortCuts_Send)
    self._ShortCuts_Send = nil
  end
  if self._ShortCuts_PasteGunsmithCode then
    self:RemoveInputActionBinding(self._ShortCuts_PasteGunsmithCode)
    self._ShortCuts_PasteGunsmithCode = nil
  end
  if self._shortcuts_SwitchPanel then
    self:RemoveInputActionBinding(self._shortcuts_SwitchPanel)
    self._shortcuts_SwitchPanel = nil
  end
  if self._inputSummarySnapshot then
    Module.CommonBar:ApplyBottomBarTempInputSummarySnapshot(self._inputSummarySnapshot)
    self._inputSummarySnapshot = nil
  end
  Module.CommonBar:ShowBottomBarOnly(self._IsBottomBarVisbile)
  if IsHD() then
    Module.Chat.Config.evtOnFrontChatMainPanelExiting:Invoke()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1883-1887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_SelectNextChatTab]
FrontChatMainPanel_PC.SelectNextChatTab = function(self)
  local index = self._wtDFTabV3GroupBox:GetCurSelectedIndex()
  local targetIndex = math.max(0, (index + 1) % (self._wtDFTabV3GroupBox:GetMaxIndex() + 1))
  self._wtDFTabV3GroupBox:SetTabIndex(targetIndex, true)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1889-1896.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_SelectPrevChatTab]
FrontChatMainPanel_PC.SelectPrevChatTab = function(self)
  local index = self._wtDFTabV3GroupBox:GetCurSelectedIndex()
  local targetIndex = index - 1
  if targetIndex < 0 then
    targetIndex = self._wtDFTabV3GroupBox:GetMaxIndex()
  end
  self._wtDFTabV3GroupBox:SetTabIndex(targetIndex, true)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1898-1906.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:SetTabGamepadIconActive]
FrontChatMainPanel_PC.SetTabGamepadIconActive = function(self, isActive)
  local wtTabKeyIconTab = self:Wnd("WBP_CommonKeyIconBox_Tab", HDKeyIconBox)
  if isActive then
    wtTabKeyIconTab:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    wtTabKeyIconTab:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1908-1928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OpenEmojiPanel]
FrontChatMainPanel_PC.OpenEmojiPanel = function(self)
  if self._mUIChannelType == ChatChannelType.RecruitmentChat and self._mCurSelectedChannel then
    self._mCurSelectedChannel:OnRecruitBtnClick()
  end
  if not self._mFrontChatInput_PC._wtEditTxtInput then
    return
  end
  if self._mFrontChatInput_PC._wtEditTxtInput.IsReadOnly == true then
    return
  end
  local CheckBoxEmoji = self:Wnd("DFCheckBox_1", UICheckBox)
  if CheckBoxEmoji and CheckBoxEmoji:IsChecked() == false then
    CheckBoxEmoji:SetIsChecked(true)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1930-1942.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:SendChatTextByGamepad]
FrontChatMainPanel_PC.SendChatTextByGamepad = function(self)
  if not self._mFrontChatInput_PC._wtEditTxtInput then
    return
  end
  if self._mFrontChatInput_PC._wtEditTxtInput.IsReadOnly == true then
    return
  end
  local curText = self._mFrontChatInput_PC._wtEditTxtInput:GetText()
  self._mFrontChatInput_PC:OnEditTxtInputCommitted(curText, ETextCommit.OnEnter)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1944-1957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:PasteGunsmithCodeByGamepad]
FrontChatMainPanel_PC.PasteGunsmithCodeByGamepad = function(self)
  if not self._mFrontChatInput_PC._wtEditTxtInput then
    return
  end
  if self._mFrontChatInput_PC._wtEditTxtInput.IsReadOnly == true then
    return
  end
  self._mFrontChatInput_PC._wtEditTxtInput:SetText(Module.Gunsmith.GunsmithCodeClipBoard_Console)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1960-1973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_RegisterNavGroup]
FrontChatMainPanel_PC.RegisterNavGroup = function(self)
  if not self._NavGroup_Text then
    self._NavGroup_Text = WidgetUtil.RegisterNavigationGroup(self._wtTheWholeCanvas, self, "Hittest")
    local _wtEditTxtInput = self:Wnd("DFEditableTextBox_184", UIWidgetBase)
    self._NavGroup_Text:SetNavSelectorWidgetVisibility(true)
    if self._NavGroup_Text then
      self._NavGroup_Text:AddNavWidgetToArray(self._wtWaterFallList)
      self._NavGroup_Text:AddNavWidgetToArray(_wtEditTxtInput)
      self._NavGroup_Text:SetScrollRecipient(self._wtWaterFallList)
      self._NavGroup_Text:MarkIsStackControlGroup()
    end
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1975-1982.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_RemoveNavGroup]
FrontChatMainPanel_PC.RemoveNavGroup = function(self)
  if self._NavGroup_Text then
    WidgetUtil.RemoveNavigationGroup(self)
    self._NavGroup_Text = nil
    WidgetUtil.SetUserFocusToGameViewport()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 1990-1998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:GamepadCloseSideBar]
FrontChatMainPanel_PC.GamepadCloseSideBar = function(self)
  if IsHD() and WidgetUtil.IsGamepad() then
    Module.CommonBar:SetIsSideBarVisible(false)
  end
  self:GamepadShowBackgroundMask()
  if IsHD() and WidgetUtil.IsGamepad() then
    Module.Chat.Config.evtOnFrontChatMainPanelEnterPre:Invoke()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2001-2013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:GamepadOpenSideBar]
FrontChatMainPanel_PC.GamepadOpenSideBar = function(self)
  self:GamepadHideBackgroundMask()
  if IsHD() and WidgetUtil.IsGamepad() then
    if Module.Chat.Field:IsSafehouse3D() then
      return
    end
    if Module.Chat.Field:IsLobbyMainPanel() then
      Module.CommonBar:SetIsSideBarVisible(true)
    end
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2016-2020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:GamepadShowBackgroundMask]
FrontChatMainPanel_PC.GamepadShowBackgroundMask = function(self)
  if IsHD() and WidgetUtil.IsGamepad() then
    self._wtBackgroundMaskImage:SetVisibility(ESlateVisibility.HitTestInvisible)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2023-2025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:GamepadHideBackgroundMask]
FrontChatMainPanel_PC.GamepadHideBackgroundMask = function(self)
  self._wtBackgroundMaskImage:Collapsed()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2028-2044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:AnnouncePosAdjust]
FrontChatMainPanel_PC.AnnouncePosAdjust = function(self)
  local infoNum = 0
  if not self._mCurSelectedChannel then
    infoNum = 0
  else
    local chatList = self._mCurSelectedChannel:GetChatList()
    infoNum = #self._mCurSelectedChannel:GetChatList()
  end
  if infoNum == 0 and not self.mAnnounceSholudDown then
    self.mAnnounceSholudDown = true
    self:SetEmptyState(true)
  elseif 0 < infoNum and self.mAnnounceSholudDown then
    self.mAnnounceSholudDown = false
    self:SetEmptyState(false)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2046-2052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnRecruitPublishingPanelOpened]
FrontChatMainPanel_PC.OnRecruitPublishingPanelOpened = function(self)
  local currentStackUI = Facade.UIManager:GetCurrentStackUI()
  local uiIns = getfromweak(currentStackUI)
  if not uiIns or uiIns.UINavID ~= UIName2ID.RecruitSocialPanel and uiIns.UINavID ~= UIName2ID.RecruitMainPanel_Mobile then
    self:ApplyTriggerExitActivate(true)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2054-2058.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnTeamForceCloseChat]
FrontChatMainPanel_PC.OnTeamForceCloseChat = function(self)
  if self._ChatPanelEnable then
    self:ApplyTriggerExitActivate(true)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2088-2105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_TriggerChatHallActionSwitch]
FrontChatMainPanel_PC.TriggerChatHallActionSwitch = function(self)
  if Server.IrisSafeHouseServer.bInSafeHouse3D then
    return
  end
  local curUIInst = Facade.UIManager:GetCurrentStackUI()
  curUIInst = curUIInst and getfromweak(curUIInst)
  if curUIInst then
    local tabIndex = Module.CommonBar:GetUIIndexInPrimaryTabGroupHD(curUIInst)
    local bIsBHDTeam = curUIInst.UINavID == UIName2ID.LobbyBHDTeamPanel
    if tabIndex ~= 1 and not bIsBHDTeam then
      return
    end
  end
  Module.Chat.Config.evtChatHallActionSwitch:Invoke()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2108-2118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnSubStageEnterForActionBind]
FrontChatMainPanel_PC.OnSubStageEnterForActionBind = function(self, subStage)
  if subStage ~= ESubStage.SafeHouse3D and subStage ~= ESubStage.CollectionRoom then
    return
  end
  if self._chatHallActionSwitchHandler then
    Facade.UIManager:GetInputMonitor():RemoveDisplayActoinBingingForHandle(self._chatHallActionSwitchHandler)
    self._chatHallActionSwitchHandler = nil
  end
  if self._chatHallActionSwitchHandler_Gamepad then
    self:RemoveInputActionBinding(self._chatHallActionSwitchHandler_Gamepad)
    self._chatHallActionSwitchHandler_Gamepad = nil
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2121-2131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnSubStageLeaveForActionBind]
FrontChatMainPanel_PC.OnSubStageLeaveForActionBind = function(self, subStage)
  if subStage ~= ESubStage.SafeHouse3D and subStage ~= ESubStage.CollectionRoom then
    return
  end
  if not self._chatHallActionSwitchHandler then
    self._chatHallActionSwitchHandler = Facade.UIManager:GetInputMonitor():AddDisplayActionBinding("ChatHallSwitchAction", EInputEvent.IE_Pressed, self._TriggerChatHallActionSwitch, self, EDisplayInputActionPriority.UI_Chat)
  end
  if not self._chatHallActionSwitchHandler_Gamepad then
    self._chatHallActionSwitchHandler_Gamepad = self:AddInputActionBinding("ChatHallSwitchAction", EInputEvent.IE_Pressed, self._TriggerChatHallActionSwitch, self, EDisplayInputActionPriority.UI_Chat)
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2133-2135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_OnChatHallActionSwitch]
FrontChatMainPanel_PC.OnChatHallActionSwitch = function(self)
  self:ToggleActionPanelFromChatButton()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2137-2158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:ToggleActionPanelFromChatButton]
FrontChatMainPanel_PC.ToggleActionPanelFromChatButton = function(self, bForceOpen)
  if not self:_CanToggleActionPanel() then
    return
  end
  Module.CommonBar:CloseBarSwitchMode()
  Facade.UIManager:GetLayerControllerByType(EUILayer.Pop):RefreshModalCondition()
  ChatActionPanel.ToggleInParentPanel(self, self._wtRoleActionBtn, bForceOpen, self._ChatPanelEnable)
  local bOpen = ChatActionPanel.IsVisibleInParentPanel(self)
  if bOpen then
    self:_EnsureEscBindForActionPanel()
  else
    self:_RemoveEscBindForActionPanel()
  end
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2161-2173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_EnsureEscBindForActionPanel]
FrontChatMainPanel_PC.EnsureEscBindForActionPanel = function(self)
  if self._actionPanelEscHandler then
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  self._actionPanelEscHandler = inputMonitor:AddDisplayActionBinding("Back", EInputEvent.IE_Pressed, self.ActionBindApplyTriggerExitActivate, self, EDisplayInputActionPriority.UI_Chat)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2176-2183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_RemoveEscBindForActionPanel]
FrontChatMainPanel_PC.RemoveEscBindForActionPanel = function(self)
  if not self._actionPanelEscHandler then
    return
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  inputMonitor:RemoveDisplayActoinBingingForHandle(self._actionPanelEscHandler)
  self._actionPanelEscHandler = nil
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2185-2199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_CanToggleActionPanel]
FrontChatMainPanel_PC.CanToggleActionPanel = function(self)
  if not Module.Chat:GetIsFrontFlow() then
    return false
  end
  if Facade.UIManager:CheckAnyBlockUIIsLoading() then
    return false
  end
  if self:IsChatMainInVisible() then
    return false
  end
  return self._mActivateFlow == self.ActivateFlowEnum.NoSwitch
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2201-2203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_GetOrCreateActionPanel]
FrontChatMainPanel_PC.GetOrCreateActionPanel = function(self)
  return ChatActionPanel.GetOrCreateInParentPanel(self, self._wtRoleActionBtn)
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2205-2214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:OpenActionPanel]
FrontChatMainPanel_PC.OpenActionPanel = function(self)
  Module.CommonBar:CloseBarSwitchMode()
  Facade.UIManager:GetLayerControllerByType(EUILayer.Pop):RefreshModalCondition()
  ChatActionPanel.ShowInParentPanel(self, self._wtRoleActionBtn, self._ChatPanelEnable)
  if not self._ChatPanelEnable then
    self:ApplyTriggerEnterActivate()
  end
  self:_EnsureEscBindForActionPanel()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2216-2222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:CloseActionPanel]
FrontChatMainPanel_PC.CloseActionPanel = function(self, bPlaySwitchAnim, keepOpenSource)
  if not ChatActionPanel.IsVisibleInParentPanel(self) then
    return
  end
  ChatActionPanel.HideInParentPanel(self, keepOpenSource, bPlaySwitchAnim)
  self:_RemoveEscBindForActionPanel()
end

-- Original source @FrontChatMainPanel_PC.lua, lines 2224-2226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatMainPanel_PC][string:_CloseActionPanel]
FrontChatMainPanel_PC.CloseActionPanel__L2224_2226 = function(self, keepOpenSource)
  self:CloseActionPanel(true, keepOpenSource)
end

return FrontChatMainPanel_PC
