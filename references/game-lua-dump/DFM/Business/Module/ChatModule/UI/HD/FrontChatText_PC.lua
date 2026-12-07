-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC
-- Debug sources: @FrontChatText_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatText_PC = {}

-- Original source @FrontChatText_PC.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:Ctor]
FrontChatText_PC.Ctor = function(self)
  self._wtText = self:Wnd("RichTextBlock_1", UITextBlock)
  self._lastSocketTime = nil
  self._wtTranslationSizeBox = self:Wnd("TranslationSizeBox", UIWidgetBase)
  self._wtAnimLoadingPanel = self:Wnd("AimPanel_Loading", UIWidgetBase)
  self._wtTranslationText = self:Wnd("RichTextBlock_Translation", UITextBlock)
  self._wtTimeStampDisplayPanel = self:Wnd("DFCanvasPanel_0", UIWidgetBase)
  self._wtTimeStampDisplayText = self:Wnd("DFTextBlock_110", UITextBlock)
end

-- Original source @FrontChatText_PC.lua, lines 26-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:RefeshChatTextHeight]
FrontChatText_PC.RefeshChatTextHeight = function(self)
  local function f()
    local geometry = self:GetCachedGeometry()
    
    local size = geometry:GetLocalSize()
    if size.Y > 1 then
      Module.Chat.Field:SetChatTextHeight(size.Y)
    end
    loginfo("FrontChatText_PC:RefeshChatTextHeight() Y :", size.Y)
  end

  Timer.DelayCall(0.1, f, self)
end

-- Original source @FrontChatText_PC.lua, lines 39-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:OnShow]
FrontChatText_PC.OnShow = function(self)
  self:RefeshChatTextHeight()
  self:RemoveLinkClickBind()
  if isvalid(self._wtText) then
    local decoratorIns = self._wtText:GetDecoratorByClass(self.ChatLinkClickReplySymbol)
    if decoratorIns then
      decoratorIns.OnClicked:Add(self._OnRichTextClicked, self)
    end
    local transDecoratorIns = self._wtText:GetDecoratorByClass(self.ChatLinkClickTranslateSymbol)
    if transDecoratorIns then
      loginfo("transDecoratorIns.OnClicked:Add")
      transDecoratorIns.OnClicked:Add(self._OnTransIconClicked, self)
    end
  end
end

-- Original source @FrontChatText_PC.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:OnHide]
FrontChatText_PC.OnHide = function(self)
  self:RemoveLinkClickBind()
end

-- Original source @FrontChatText_PC.lua, lines 61-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:RemoveLinkClickBind]
FrontChatText_PC.RemoveLinkClickBind = function(self)
  if isvalid(self._wtText) then
    local decoratorIns = self._wtText:GetDecoratorByClass(self.ChatLinkClickReplySymbol)
    if decoratorIns then
      decoratorIns.OnClicked:Clear(self._OnRichTextClicked, self)
    end
  end
end

-- Original source @FrontChatText_PC.lua, lines 70-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:OnClose]
FrontChatText_PC.OnClose = function(self)
end

-- Original source @FrontChatText_PC.lua, lines 202-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:ReqAsynTeamTask]
FrontChatText_PC.ReqAsynTeamTask = function(self)
  if not self:TailTeamCondition() then
    return
  end
  local playerId = self.txtInfoTable.senderId
  local customizeInviteFlag = self.txtInfoTable.customizeInviteFlag

  local function BuildTailPlayerInfo(info)
    local playerState = GlobalPlayerStateEnums.EPlayerState_Online
    local worldTailPlayerInfo = {}
    if info.state_info then
      worldTailPlayerInfo.state = info.state_info.state
      local inTeam = worldTailPlayerInfo.state & GlobalPlayerStateEnums.EPlayerState_InTeam ~= 0
      worldTailPlayerInfo.team_id = inTeam and info.state_info.team_id or 0
      worldTailPlayerInfo.member_num = inTeam and info.state_info.member_num or 0
      playerState = Module.Social:GetOnlinePlayerStateFromStateCode(info.state_info.state)
    end
    worldTailPlayerInfo.nick_name = info.nick_name
    worldTailPlayerInfo.pic_url = info.pic_url
    worldTailPlayerInfo.military_tag = info.military_tag
    worldTailPlayerInfo.title = info.title
    worldTailPlayerInfo.player_id = playerId
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      worldTailPlayerInfo.rank_score = info.sol_rank_score
      worldTailPlayerInfo.rank_attended = info.sol_rank_attended
      if info.season_level ~= 0 then
        worldTailPlayerInfo.level = info.season_level
      end
    else
      worldTailPlayerInfo.rank_score = info.mp_rank_score
      worldTailPlayerInfo.rank_attended = info.mp_rank_attended
      if info.level ~= 0 then
        worldTailPlayerInfo.level = info.level
      end
    end
    return playerState, worldTailPlayerInfo
  end

  local function ExcuteAsynTeamTask(info)
    local playerState, tailPlayerInfo = BuildTailPlayerInfo(info)
    if customizeInviteFlag == 2 and (tailPlayerInfo.team_id == nil or tailPlayerInfo.team_id == 0) then
      Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.CannotJoinTeamByInvite)
      return
    end
    if IsConsole() then
      Module.Team:CanTeamWithPlayerViaCrossPlayPermission(tailPlayerInfo.player_id, function(res)
        if res then
          Module.Social:TeamInvite(tailPlayerInfo, TeamInviteSource.FromWorldChat)
        else
          Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.CannotTeamUpDueToCrossNetworkPrivilegeMismatch)
        end
      end)
    else
      Module.Social:TeamInvite(tailPlayerInfo, TeamInviteSource.FromWorldChat)
    end
  end

  Server.SocialServer:ReqTipsPlayerState(self.txtInfoTable.senderId, ExcuteAsynTeamTask)
end

-- Original source @FrontChatText_PC.lua, lines 272-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:CopyWeaponCodeToClipboard]
FrontChatText_PC.CopyWeaponCodeToClipboard = function(self)
  if not IsConsole() then
    ULuautils.ClipboardCopy(tostring(self.txtInfoTable.shareWeaponCode))
  else
    Module.Gunsmith.GunsmithCodeClipBoard_Console = tostring(self.txtInfoTable.shareWeaponCode)
  end
  local targetTipsText = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.ChatWeaponCodeShareTips, {
    codeName = ChatLogic.SplitLast(self.txtInfoTable.shareWeaponCode)
  })
  Module.CommonTips:ShowSimpleTip(targetTipsText)
end

-- Original source @FrontChatText_PC.lua, lines 288-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:TailTeamCondition]
FrontChatText_PC.TailTeamCondition = function(self)
  local isSelf = self.txtInfoTable.senderId == Server.AccountServer:GetPlayerId()
  if isSelf then
    return false
  end
  if self.txtInfoTable.customizeInviteFlag == nil or self.txtInfoTable.customizeInviteFlag == 0 then
    return false
  end
  if self.txtInfoTable.customizeInviteFlag == 2 and Server.TeamServer:HasOtherMembers() then
    return false
  end
  return true
end

-- Original source @FrontChatText_PC.lua, lines 307-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:SetSystemInfo]
FrontChatText_PC.SetSystemInfo = function(self, chatMsg)
  self.txtInfoTable = self:PackageSysMsg(chatMsg)
  local showTxt = self.txtInfoTable.content.text
  local bChangeTxt = self.showTxt ~= nil and self.showTxt ~= showTxt
  self.showTxt = showTxt
  self._wtText:SetText(self.showTxt)
  self:RefreshTimeTipVisibility(false)
end

-- Original source @FrontChatText_PC.lua, lines 318-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:SetRecruitInfo]
FrontChatText_PC.SetRecruitInfo = function(self, recruitInfo)
  local a = 1
  local sendPlayerInfo = recruitInfo.playerInfoList[1]
  for _, value in ipairs(recruitInfo.playerInfoList) do
    if value.player_id == recruitInfo.player_id then
      sendPlayerInfo = value
      break
    end
  end
  if not sendPlayerInfo then
    return
  end
  self.mRecruitInfo = recruitInfo
  self.txtInfoTable = {}
  self.txtInfoTable.senderId = sendPlayerInfo.player_id
  self.txtInfoTable.msgChannel = ChatChannelType.RecruitmentChat
  self.txtInfoTable.receiverId = nil
  self.txtInfoTable.senderInfo = sendPlayerInfo
  self._wtText:SetText(self:PackageCustomRecruitMsg(sendPlayerInfo.nick_name, recruitInfo))
  self:RefreshTimeTipVisibility(false)
end

-- Original source @FrontChatText_PC.lua, lines 345-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:SetInfo]
FrontChatText_PC.SetInfo = function(self, txtInfo, position, forceHideTimeDisplay)
  forceHideTimeDisplay = setdefault(forceHideTimeDisplay, false)
  forceHideTimeDisplay = forceHideTimeDisplay or txtInfo.chatChannel == ChatChannelType.MultiChat
  loginfo(string.format("FrontChatText_PC:SetInfo: %s %d", txtInfo.content, position))
  self.txtInfoTable = txtInfo
  self.position = position
  local content = txtInfo.content
  if txtInfo.msg and txtInfo.msg.msg_type == ChatMsgType.PresetStr then
    content = ChatLogic.ResolvePresetChat(txtInfo.msg.preset_msg)
  end
  local showTxt = ""
  local isSelf = self.txtInfoTable.senderId == Server.AccountServer:GetPlayerId()
  self.mOnlyMsgTxt = content
  showTxt = self:PackageMsg(isSelf, content)
  local bChangeTxt = self.showTxt ~= nil and self.showTxt ~= showTxt
  self.showTxt = showTxt
  if (IsBuildRegionGlobal() or IsBuildRegionGA()) and not isSelf and not IsPS5Family() then
    local existTransText = Module.Chat.Field.TranslationModel:GetTranslation(self.showTxt)
    if existTransText ~= nil then
      self:SetTranslatedText(existTransText)
    else
      self:SetUntranslatedState()
    end
  else
    self:SetTranslateState(Module.Chat.Config.ETextTranslateState.FucNotSupport)
    self._wtText:SetText(showTxt)
  end
  if forceHideTimeDisplay then
    self:RefreshTimeTipVisibility(false)
  else
    self:RefreshTimeTipByMsgInfo(txtInfo)
  end
end

-- Original source @FrontChatText_PC.lua, lines 385-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:RefreshTimeTipByMsgInfo]
FrontChatText_PC.RefreshTimeTipByMsgInfo = function(self, txtInfo)
  if not self._wtTimeStampDisplayText and not self._wtTimeStampDisplayPanel then
    return
  end
  if not txtInfo then
    self:RefreshTimeTipVisibility(false)
    return
  end
  local shouldShow = txtInfo.pc_should_show_time == true
  local tsSec = ChatLogic.NormalizeTimestampSec(txtInfo.pc_show_time_ts_sec)
  if shouldShow and 0 < tsSec then
    self:RefreshTimeTipVisibility(true)
    self._wtTimeStampDisplayText:SetText(TimeUtil.TransTimestamp2AdaptiveTimeStr(tsSec))
  else
    self:RefreshTimeTipVisibility(false)
  end
end

-- Original source @FrontChatText_PC.lua, lines 405-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:RefreshTimeTipVisibility]
FrontChatText_PC.RefreshTimeTipVisibility = function(self, isShow)
  if not self._wtTimeStampDisplayText and not self._wtTimeStampDisplayPanel then
    return
  end
  if isShow then
    self._wtTimeStampDisplayText:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtTimeStampDisplayPanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtTimeStampDisplayText:SetVisibility(ESlateVisibility.Collapsed)
    self._wtTimeStampDisplayPanel:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @FrontChatText_PC.lua, lines 419-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:PackageSysMsg]
FrontChatText_PC.PackageSysMsg = function(self, chatMsg)
  local txtInfo = chatMsg
  local nickName = chatMsg.content.nickName
  if IsPS5Family() then
    local temptxtInfo = chatMsg
    local tempOnlineId = Module.Social:GetPS5OnlineIdByUID(chatMsg.content.sender_id)
    if string.isempty(tempOnlineId) then
      local function callback(onlineID)
        if hasdestroy(self) or isinvalid(self._wtText) then
          return
        end
        if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.LobbyBHD then
          onlineID = string.format("<dfmrichtext style=\"Chat_TeamBHD\">%s</>", onlineID)
          temptxtInfo.content.text = string.format(temptxtInfo.content.text, onlineID)
        else
          onlineID = string.format(Module.Chat.Config.EChatChannel2LinkXML[ChatChannelType.TeamChat], onlineID)
          temptxtInfo.content.text = string.format(txtInfo.content.text, onlineID)
        end
        self.txtInfoTable = temptxtInfo
        local showTxt = self.txtInfoTable.content.text
        local bChangeTxt = self.showTxt ~= nil and self.showTxt ~= showTxt
        self.showTxt = showTxt
        self._wtText:SetText(self.showTxt)
      end
      
      if chatMsg then
        Module.Social:AsyncGetPS5OnlineIdByUID(chatMsg.senderId, callback, self)
      end
    else
      nickName = tempOnlineId
    end
  end
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.LobbyBHD then
    nickName = string.format("<dfmrichtext style=\"Chat_TeamBHD\">%s</>", nickName)
    txtInfo.content.text = string.format(txtInfo.content.text, nickName)
    return txtInfo
  end
  nickName = string.format(Module.Chat.Config.EChatChannel2LinkXML[ChatChannelType.TeamChat], nickName)
  txtInfo.content.text = string.format(txtInfo.content.text, nickName)
  return txtInfo
end

-- Original source @FrontChatText_PC.lua, lines 464-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:AddMomentIfNeed]
FrontChatText_PC.AddMomentIfNeed = function(self, msgChannel, originNameText)
  local dynamicTemplate = Module.Chat.Config.EChatChannel2LinkXMLForDynamic[msgChannel]
  if not dynamicTemplate then
    return originNameText
  end
  local targetDynamicText
  if self.txtInfoTable.mounted_moment_type_id then
    local momentRichText = Module.Friend:GetRichTextByMomentTypeId(self.txtInfoTable.mounted_moment_type_id)
    targetDynamicText = momentRichText
  end
  if not targetDynamicText then
    return originNameText
  end
  local targetRichText = StringUtil.Key2StrFormat(dynamicTemplate, {dynamicId = targetDynamicText})
  originNameText = string.format("%s%s", targetRichText, originNameText)
  return originNameText
end

-- Original source @FrontChatText_PC.lua, lines 486-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:PackageMsg]
FrontChatText_PC.PackageMsg = function(self, isSelf, content)
  local showTxt = ""
  local nameTxt = ""
  local channelTxt = Module.Chat.Config.Loc.ChatNoChannelPCLocText
  local msgChannel = self.txtInfoTable.msgChannel
  local isPrivateMsg = self.txtInfoTable.msgChannel == ChatChannelType.PrivateChatFriend
  if self.txtInfoTable.msgChannel then
    channelTxt = Module.Chat.Config.EChannel2CNName[msgChannel]
    channelTxt = string.format("[%s] ", channelTxt)
    channelTxt = string.format(Module.Chat.Config.EChatChannel2XML[msgChannel], channelTxt)
    if self.txtInfoTable.senderName then
      nameTxt = string.format("%s: ", self.txtInfoTable.senderName)
      nameTxt = string.format(Module.Chat.Config.EChatChannel2LinkXML[msgChannel], nameTxt)
      nameTxt = self:AddMomentIfNeed(msgChannel, nameTxt)
    end
    if isSelf and isPrivateMsg and self.txtInfoTable.receiverName then
      nameTxt = string.format("%s: ", self.txtInfoTable.receiverName)
      nameTxt = string.format(Module.Chat.Config.EChatChannel2LinkXML[msgChannel], nameTxt)
    end
  end
  if isSelf and isPrivateMsg then
    showTxt = string.format(Module.Chat.Config.Loc.ChatTo, channelTxt, nameTxt, content)
  else
    content = self:GetTargetTxtByCheckTail(content)
    showTxt = string.format("%s%s%s", channelTxt, nameTxt, content)
  end
  if IsPS5Family() then
    local receiverOnlineID = Module.Social:GetPS5OnlineIdByUID(self.txtInfoTable.receiverId)
    local senderOnlineID = Module.Social:GetPS5OnlineIdByUID(self.txtInfoTable.senderId)
    local bAsyncGetPS5OnlineIdByUID
    if isSelf and isPrivateMsg then
      bAsyncGetPS5OnlineIdByUID = string.isempty(receiverOnlineID)
    else
      bAsyncGetPS5OnlineIdByUID = string.isempty(senderOnlineID)
    end
    if bAsyncGetPS5OnlineIdByUID then
      local function callback(PS5OnlineId)
        if hasdestroy(self) or isinvalid(self._wtText) or isinvalid(self._wtTranslationText) then
          return
        end
        nameTxt = string.format("%s: ", PS5OnlineId)
        nameTxt = string.format(Module.Chat.Config.EChatChannel2LinkXML[msgChannel], nameTxt)
        showTxt = string.format("%s%s%s", channelTxt, nameTxt, content)
        self.showTxt = showTxt
        if (IsBuildRegionGlobal() or IsBuildRegionGA()) and not isSelf then
          local existTransText = Module.Chat.Field.TranslationModel:GetTranslation(self.showTxt)
          if existTransText ~= nil then
            self:SetTranslatedText(existTransText)
          else
            self:SetUntranslatedState()
          end
        else
          self:SetTranslateState(Module.Chat.Config.ETextTranslateState.FucNotSupport)
          self._wtText:SetText(showTxt)
        end
      end
      
      if isSelf and isPrivateMsg then
        Module.Social:AsyncGetPS5OnlineIdByUID(self.txtInfoTable.receiverId, callback, self)
      else
        Module.Social:AsyncGetPS5OnlineIdByUID(self.txtInfoTable.senderId, callback, self)
      end
    elseif isSelf and isPrivateMsg then
      if not string.isempty(receiverOnlineID) then
        nameTxt = string.format("%s: ", receiverOnlineID)
        nameTxt = string.format(Module.Chat.Config.EChatChannel2LinkXML[msgChannel], nameTxt)
      end
      showTxt = string.format(Module.Chat.Config.Loc.ChatTo, channelTxt, nameTxt, content)
    else
      if not string.isempty(senderOnlineID) then
        nameTxt = string.format("%s: ", senderOnlineID)
        nameTxt = string.format(Module.Chat.Config.EChatChannel2LinkXML[msgChannel], nameTxt)
      end
      showTxt = string.format("%s%s%s", channelTxt, nameTxt, content)
    end
  end
  return showTxt
end

-- Original source @FrontChatText_PC.lua, lines 584-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:PackageCustomRecruitMsg]
FrontChatText_PC.PackageCustomRecruitMsg = function(self, sendName, recruitInfo)
  local channelTxt = Module.Chat.Config.Loc.ChatNoChannelPCLocText
  local nameTxt = ""
  local showTxt = ""
  channelTxt = Module.Chat.Config.EChannel2CNName[ChatChannelType.RecruitmentChat]
  channelTxt = string.format("[%s] ", channelTxt)
  channelTxt = string.format(Module.Chat.Config.EChatChannel2XML[ChatChannelType.WorldChat], channelTxt)
  if sendName then
    nameTxt = string.format("%s: ", sendName)
    nameTxt = string.format(Module.Chat.Config.EChatChannel2LinkXML[ChatChannelType.WorldChat], nameTxt)
  end
  local contentTxt = ""
  local ModeTxt = Module.GameMode:GetTDMModeNameByGroupId(recruitInfo.filter.group_id)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) then
    ModeTxt = Module.GameMode:GetStandardMapNameByMatchModeId(recruitInfo.filter.match_mode_id) or ""
  end
  contentTxt = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.MiniRecruitModeAndPeople_PC, {
    mode = ModeTxt,
    numerator = #self.mRecruitInfo.playerInfoList,
    denominator = RecruitLogic.GetTeamMemberMaxNum()
  })
  local labels = ""
  local count = 0
  for _, value in pairs(self.mRecruitInfo.filter.selectedLabelIDs) do
    for labelId, _ in pairs(value) do
      local labelTxt = Module.Recruit.Config.LabelId2Text[labelId]
      if labelTxt then
        count = count + 1
        if count == 1 then
          labels = labelTxt
        end
        if count ~= 1 then
          labels = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.MiniRecruitLabel_PC, {preLabels = labels, labelName = labelTxt})
        end
      end
    end
  end
  local commaStr = count == 0 and "" or "，"
  contentTxt = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.MiniRecruitModeRule_PC, {
    modeAndPeople = contentTxt,
    comma = commaStr,
    labels = labels
  })
  if IsPS5Family() then
    local tempOnlineId = Module.Social:GetPS5OnlineIdByUID(self.txtInfoTable.senderId)
    if string.isempty(tempOnlineId) then
      local function callback(onlineID)
        if hasdestroy(self) or isinvalid(self._wtText) then
          return
        end
        nameTxt = onlineID
        nameTxt = string.format(Module.Chat.Config.EChatChannel2LinkXML[ChatChannelType.WorldChat], nameTxt)
        showTxt = string.format("%s%s%s", channelTxt, nameTxt, contentTxt)
        self._wtText:SetText(showTxt)
      end
      
      Module.Social:AsyncGetPS5OnlineIdByUID(self.txtInfoTable.senderId, callback, self)
    else
      nameTxt = string.format("%s: ", tempOnlineId)
      nameTxt = string.format(Module.Chat.Config.EChatChannel2LinkXML[ChatChannelType.WorldChat], nameTxt)
    end
  end
  showTxt = string.format("%s%s%s", channelTxt, nameTxt, contentTxt)
  return showTxt
end

-- Original source @FrontChatText_PC.lua, lines 678-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:GetTargetTxtByCheckTail]
FrontChatText_PC.GetTargetTxtByCheckTail = function(self, content)
  if self.txtInfoTable.customizeInviteFlag == nil or self.txtInfoTable.customizeInviteFlag == 0 then
    return content
  end
  if not self:TailTeamCondition() then
    return content
  end
  local EnumValue = self.txtInfoTable.customizeInviteFlag == 1 and Module.Chat.Config.ESpecialRetrieve.WorldChatTailInivte or Module.Chat.Config.ESpecialRetrieve.WorldChatTailApply
  local tailTxt = Module.Chat.Config.ESpecialLinkCNName[EnumValue]
  tailTxt = string.format(Module.Chat.Config.ESpecialLinkXML[EnumValue], tailTxt)
  local targetTxt = string.format("%s  %s", content, tailTxt)
  return targetTxt
end

-- Original source @FrontChatText_PC.lua, lines 698-701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:_OnRichTextClickedInBHD]
FrontChatText_PC.OnRichTextClickedInBHD = function(self, pos, playerInfo)
  playerInfo.state = setdefault(playerInfo.state, GlobalPlayerStateEnums.EPlayerState_Online)
  Module.LobbyBHD:SetBtnList(pos, playerInfo)
end

-- Original source @FrontChatText_PC.lua, lines 703-726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:SetTranslateState]
FrontChatText_PC.SetTranslateState = function(self, tState)
  loginfo(string.format("FrontChatText_PC:SetTranslateState"))
  self._wtTranslationSizeBox:SetVisibility(ESlateVisibility.Collapsed)
  self._wtAnimLoadingPanel:SetVisibility(ESlateVisibility.Collapsed)
  self._wtTranslationText:SetVisibility(ESlateVisibility.Collapsed)
  self:StopWidgetAnim(self.WBP_SafeRoomChat_Text_PC_loading)
  if tState == Module.Chat.Config.ETextTranslateState.FucNotSupport then
  elseif tState == Module.Chat.Config.ETextTranslateState.NotTranslated then
    local text = self:PackageTextWithTranslateMark()
    loginfo(string.format("FrontChatText_PC:SetTranslateState self._wtText:SetText %s", text))
    self._wtText:SetText(text)
  elseif tState == Module.Chat.Config.ETextTranslateState.Translating then
    self._wtTranslationSizeBox:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    self._wtAnimLoadingPanel:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    self._wtText:SetText(self.showTxt)
    self:PlayWidgetAnim(self.WBP_SafeRoomChat_Text_PC_loading, 0, EUMGSequencePlayMode.Forward, 1.0, true)
  elseif tState == Module.Chat.Config.ETextTranslateState.Translated then
    self._wtTranslationSizeBox:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    self._wtTranslationText:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    loginfo(string.format("FrontChatText_PC:SetTranslateState self._wtText:SetText %s", self.showTxt))
    self._wtText:SetText(self.showTxt)
  end
end

-- Original source @FrontChatText_PC.lua, lines 728-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:PackageTranslation]
FrontChatText_PC.PackageTranslation = function(self, transContent)
  local transTxt = string.format("<dfmrichtext type=\"img\" id=\"Translation\" orgsize=\"true\"/>:%s", transContent)
  return transTxt
end

-- Original source @FrontChatText_PC.lua, lines 733-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:PackageTextWithTranslateMark]
FrontChatText_PC.PackageTextWithTranslateMark = function(self)
  local newText = string.format("%s<dfmrichtext type=\"img\" id=\"Translation_Gray\" orgsize=\"true\" clickable=\"true\" position=\"%d\"/>", self.showTxt, self.position)
  return newText
end

-- Original source @FrontChatText_PC.lua, lines 738-743.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:SetTranslatedText]
FrontChatText_PC.SetTranslatedText = function(self, transContent)
  loginfo(string.format("FrontChatText_PC:SetTranslatedText %s", transContent))
  self.showTranslation = self:PackageTranslation(transContent)
  self._wtTranslationText:SetText(self.showTranslation)
  self:SetTranslateState(Module.Chat.Config.ETextTranslateState.Translated)
end

-- Original source @FrontChatText_PC.lua, lines 745-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:GetShowText]
FrontChatText_PC.GetShowText = function(self)
  return self.txtInfoTable.content
end

-- Original source @FrontChatText_PC.lua, lines 749-754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatText_PC][string:SetUntranslatedState]
FrontChatText_PC.SetUntranslatedState = function(self)
  loginfo(string.format("FrontChatText_PC:SetUntranslatedState"))
  self.showTranslation = ""
  self._wtTranslationText:SetText(self.showTranslation)
  self:SetTranslateState(Module.Chat.Config.ETextTranslateState.NotTranslated)
end

return FrontChatText_PC
