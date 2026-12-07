-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.ChatText
-- Debug sources: @ChatText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatText = {}

-- Original source @ChatText.lua, lines 14-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:Ctor]
ChatText.Ctor = function(self)
  self._wtTextName = self:Wnd("TextBlock_84", UITextBlock)
  self._wtPlayerIcon = self:Wnd("WBP_CommonHeadIcon", CommonHeadIcon)
  self._wtTextContent = self:Wnd("RichTextBlock_0", UITextBlock)
  self._wtTextTime = self:Wnd("TextBlock_66", UITextBlock)
  self._canvasTip = self:Wnd("CanvasPanel_Tip", UIWidgetBase)
  self._canvasContent = self:Wnd("CanvasPanel_Content", UIWidgetBase)
  self._wtSlotAppoint = self:Wnd("DFNamedSlot_166", UIWidgetBase)
  self._wtTxtTip = self:Wnd("TextBlock_120", UITextBlock)
  self._wtVoice = self:Wnd("WBP_Chat_VoiceBtn", UIWidgetBase)
  self._wtBtnRepeat = self:Wnd("wButton+1", UITextBlock)
  self._wtBtnRepeat:Event("OnClicked", self._OnRepeatBtnClick, self)
  self._wtBtnText = self:Wnd("Button_6", UITextBlock)
  self._wtBtnText:Event("OnClicked", self._OnTextBtnClick, self)
  self._wtHeadBtn = self:Wnd("wtHeadBtn", UIButton)
  self._wtHeadBtn:Event("OnPressed", self._OnHeadBtnPressed, self)
  self._wtHeadBtn:Event("OnActiveReleased", self._OnHeadBtnReleased, self)
  self._wtHeadBtn:Event("OnClicked", self._OnHeadBtnClick, self)
  self._wtAppoint = self:Wnd("WBP_Chat_Booking", UIWidgetBase)
  self._wtCommonFlatRank = self:Wnd("WBP_Common_SmallFlatRank_C_0", UIWidgetBase)
  self._WtDFCanvasPanel_175 = self:Wnd("DFCanvasPanel_175", UIWidgetBase)
  self._wtRoleInfoTitleImage = self:Wnd("WBP_RoleInfo_TitleItem_Small", UIWidgetBase)
  self._wtRoleInfoTitleImage:SelfHitTestInvisible()
  self._wtFriendMoment = self:Wnd("Achievement_Icon", UIImage)
  self._wtTranslationTextRoot = self:Wnd("DFCanvasPanel_TranslationText", UIWidgetBase)
  self._wtTranslationText = self:Wnd("RichTextBlock_Translation", UITextBlock)
  self._wtTranslateBtnRoot = self:Wnd("DFCanvasPanel_TranslationBtn", UIWidgetBase)
  self._wtTranslateBtn = self:Wnd("Button_Translation", UIButton)
  self._wtTranslateBtn:Event("OnClicked", self._OnTranslateBtnClick, self)
  self._wtTranslateLoading = self:Wnd("DFCanvasPanel_Loading", UIWidgetBase)
  self._timeLimit = 300
  self._atTime = 0.5
  self._playerInfo = nil
  self._position = 0
end

-- Original source @ChatText.lua, lines 82-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:OnShow]
ChatText.OnShow = function(self)
  local function f()
    local geometry = self:GetCachedGeometry()
    
    local size = geometry:GetLocalSize()
    if size.Y > 1 then
      Module.Chat.Field:SetChatTextHeight(size.Y)
    end
  end

  Timer.DelayCall(0.1, f, self)
  self:RemoveLinkClickBind()
  self:AddLinkClickBind()
end

-- Original source @ChatText.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:OnHide]
ChatText.OnHide = function(self)
  self:RemoveLinkClickBind()
end

-- Original source @ChatText.lua, lines 100-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:AddLinkClickBind]
ChatText.AddLinkClickBind = function(self)
  if isvalid(self._wtTextContent) then
    local decoratorIns = self._wtTextContent:GetDecoratorByClass(self.ChatLinkClickReplySymbol)
    if decoratorIns then
      decoratorIns.OnClicked:Add(self._OnRichTextClicked, self)
    end
  end
end

-- Original source @ChatText.lua, lines 109-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:RemoveLinkClickBind]
ChatText.RemoveLinkClickBind = function(self)
  if isvalid(self._wtTextContent) then
    local decoratorIns = self._wtTextContent:GetDecoratorByClass(self.ChatLinkClickReplySymbol)
    if decoratorIns then
      decoratorIns.OnClicked:Clear(self._OnRichTextClicked, self)
    end
  end
end

-- Original source @ChatText.lua, lines 118-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:_OnRichTextClicked]
ChatText.OnRichTextClicked = function(self, metadataStruct)
  loginfo("ChatText:_OnRichTextClicked")
  for key, value in pairs(metadataStruct.Metadata) do
    if key == "itemEnum" then
      if value == "weaponCode" then
        self:CopyWeaponCodeToClipboard()
        return
      end
      if value == "convinentImport" then
        if not ChatLogic.CanConvinentWeaponCode() then
          return
        end
        local groupIDValue = Server.ArmedForceServer:GetGroupIDFromUIContext()
        Module.Gunsmith:OpenMainUIByShareCode(self._chatMsg.custom_chat_weaponCode, groupIDValue)
        return
      end
      return
    end
  end
end

-- Original source @ChatText.lua, lines 145-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:CopyWeaponCodeToClipboard]
ChatText.CopyWeaponCodeToClipboard = function(self)
  ULuautils.ClipboardCopy(tostring(self._chatMsg.custom_chat_weaponCode))
  local targetTipsText = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.ChatWeaponCodeShareTips, {
    codeName = ChatLogic.SplitLast(self._chatMsg.custom_chat_weaponCode)
  })
  Module.CommonTips:ShowSimpleTip(targetTipsText)
end

-- Original source @ChatText.lua, lines 161-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:SetInfo]
ChatText.SetInfo = function(self, chatMsg, playerInfo, lastChatMsg, position, bShowTranslate)
  self._chatMsg = chatMsg
  self._showText = ""
  self._position = position
  bShowTranslate = setdefault(bShowTranslate, Module.Chat.Config.OPENTRANSLATE)
  if IsBuildRegionGlobal() or IsBuildRegionGA() then
    bShowTranslate = false
  end
  if self:ShowTime(chatMsg.timestamp / 1000, lastChatMsg.timestamp / 1000) then
    local unixTimeStamp = chatMsg.timestamp / 1000
    local timeStr = TimeUtil.TransTimestamp2YYMMDDHHMMSSStr(unixTimeStamp)
    self:SafeSetText(self._wtTextTime, timeStr)
    self._wtTextTime:Visible()
  else
    self._wtTextTime:Collapsed()
  end
  if not chatMsg.msg_type then
    self:ChangeToAppoint(chatMsg, playerInfo)
    return
  else
    self._wtSlotAppoint:Collapsed()
  end
  self:SetTranslateState(Module.Chat.Config.ETextTranslateState.FucNotSupport)
  local isSelf = playerInfo.player_id == Server.AccountServer:GetPlayerId()
  self:SetIsSelf(isSelf)
  if chatMsg.msg_type == ChatMsgType.Voice then
    self._wtVoice:Visible()
    self._wtVoice:SetInfo(chatMsg.voice_data, self._position)
    if bShowTranslate and string.len(chatMsg.voice_data.translated_text) > 0 then
      self._showText = chatMsg.voice_data.translated_text
      self._wtTextContent:Visible()
      self:SafeSetText(self._wtTextContent, self._showText)
    else
      self._wtTextContent:Collapsed()
    end
  else
    self._wtTextContent:Visible()
    self._wtVoice:Collapsed()
    self._showText = chatMsg.showText
    self:SafeSetText(self._wtTextContent, self._showText)
    if (IsBuildRegionGlobal() or IsBuildRegionGA()) and not isSelf then
      local existTransText = Module.Chat.Field.TranslationModel:GetTranslation(self._showText)
      if existTransText ~= nil then
        self:SetTranslatedText(existTransText)
      else
        self:SetUntranslatedState()
      end
    end
  end
  if chatMsg.flag and chatMsg.flag == 1 then
    self:ShowTeamTip(chatMsg.text, chatMsg.nickName)
    return
  end
  self._canvasTip:Collapsed()
  self._canvasContent:Visible()
  self._playerInfo = playerInfo
  ChatLogic.SetRankDataForCommonTips(playerInfo)
  self:SetNickNameSwidget(playerInfo)
  local channel = Module.Chat.Field:GetChannel()
  if isSelf then
    self._wtPlayerIcon:InitPortrait(playerInfo, HeadIconType.HeadNore)
  elseif channel == ChatChannelType.PrivateChatFriend or channel == ChatChannelType.PrivateChatStanger then
    self:NewSetPrivateHeadIcon(channel, playerInfo)
  else
    local btnTbl = {
      HeadButtonType.AddFriend,
      HeadButtonType.InviteAppTeam,
      HeadButtonType.PlayerInformat,
      HeadButtonType.Chat,
      HeadButtonType.AddBlack,
      HeadButtonType.Report
    }
    if Server.TeamServer:FindMember(playerInfo.player_id) then
      btnTbl = {
        HeadButtonType.AddFriend,
        HeadButtonType.PlayerInformat,
        HeadButtonType.Chat,
        HeadButtonType.AddBlack,
        HeadButtonType.Report
      }
    end
    local source = EChannel2Source[channel]
    local reportText = Module.Chat.Field:ConvertShowText(self._showText)
    if source then
      self._wtPlayerIcon:InitPortrait(playerInfo, HeadIconType.HeadList, btnTbl, source[1], source[2], nil, reportText)
    elseif playerInfo then
      loginfo(string.format("something except happen in chatText setinfo func playerId:%s  nickName:%s", tostring(playerInfo.player_id), tostring(playerInfo.nick_name)))
    end
    self._wtPlayerIcon:SetParentBtn(self._wtHeadBtn)
  end
  self:SetCommonFlatRankContent(playerInfo)
  self._wtRoleInfoTitleImage:UpdateByTitleId(playerInfo.title, playerInfo.rank_title_adcode, playerInfo.rank_title_rank_no, playerInfo.roll_battlepass_level)
  local momentIdValue = playerInfo.mounted_moment_type_id or playerInfo.moment_type_id
  if momentIdValue then
    local momentImgPath = Module.Friend:GetIconPathByMomentTypeId(momentIdValue)
    if momentImgPath then
      self._wtFriendMoment:AsyncSetImagePath(momentImgPath, false)
      self._wtFriendMoment:Visible()
    else
      self._wtFriendMoment:Collapsed()
    end
  else
    self._wtFriendMoment:Collapsed()
  end
  self._wtBtnRepeat:Collapsed()
end

-- Original source @ChatText.lua, lines 296-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:SetNickNameSwidget]
ChatText.SetNickNameSwidget = function(self, playerInfo)
  local isFriend = Server.FriendServer:CheckIsFriend(playerInfo.player_id)
  local remarkName = Server.FriendServer:GetFriendRemarkById(playerInfo.player_id)
  local isFriendChannel = Module.Chat.Field:GetChannel() == ChatChannelType.PrivateChatFriend
  if isFriendChannel and isFriend and remarkName ~= "" then
    remarkName = ChatLogic.FullRemarkNameText(playerInfo.nick_name, remarkName)
    self:SafeSetText(self._wtTextName, remarkName)
  else
    local nick_name = playerInfo.nick_name
    if ChatLogic.IsInGameStage() then
      local name = ChatLogic.GetPlayerName(playerInfo.player_id)
      if name ~= "" then
        nick_name = name
      end
    end
    self:SafeSetText(self._wtTextName, nick_name)
  end
end

-- Original source @ChatText.lua, lines 316-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:NewSetPrivateHeadIcon]
ChatText.NewSetPrivateHeadIcon = function(self, channel, playerInfo)
  local btnTbl = {
    HeadButtonType.AddFriend,
    HeadButtonType.InviteAppTeam,
    HeadButtonType.PlayerInformat,
    HeadButtonType.AddBlack,
    HeadButtonType.Report
  }
  local source = EChannel2Source[channel]
  local reportText = Module.Chat.Field:ConvertShowText(self._showText)
  if source then
    self._wtPlayerIcon:InitPortrait(playerInfo, HeadIconType.HeadList, btnTbl, source[1], source[2], nil, reportText)
  elseif playerInfo then
    loginfo(string.format("something except happen in chatText setinfo func playerId:%s  nickName:%s", tostring(playerInfo.player_id), tostring(playerInfo.nick_name)))
  end
  self._wtPlayerIcon:SetParentBtn(self._wtHeadBtn)
end

-- Original source @ChatText.lua, lines 341-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:ChangeToAppoint]
ChatText.ChangeToAppoint = function(self, chatMsg, playerInfo)
  self._canvasTip:Collapsed()
  self._canvasContent:Collapsed()
  self._wtSlotAppoint:SelfHitTestInvisible()
  self._wtAppoint:SetInfo(chatMsg, playerInfo)
end

-- Original source @ChatText.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:GetPosition]
ChatText.GetPosition = function(self)
  return self._position
end

-- Original source @ChatText.lua, lines 356-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:ShowTime]
ChatText.ShowTime = function(self, curtime, lasttime)
  if curtime == lasttime or curtime - lasttime > self._timeLimit then
    return true
  end
  return math.floor(curtime / 86400) ~= math.floor(lasttime / 86400)
end

-- Original source @ChatText.lua, lines 363-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:ShowTeamTip]
ChatText.ShowTeamTip = function(self, text, nickName)
  text = string.format(text, nickName)
  self._canvasTip:Visible()
  self._canvasContent:Collapsed()
  self:SafeSetText(self._wtTxtTip, text)
end

-- Original source @ChatText.lua, lines 370-373.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:_OnRepeatBtnClick]
ChatText.OnRepeatBtnClick = function(self)
  local msg = self._chatMsg
  Module.Chat.Config.evtRepeatSendLastMsg:Invoke(msg)
end

-- Original source @ChatText.lua, lines 376-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:SetIsSelf]
ChatText.SetIsSelf = function(self, bself)
  self:SetCppValue("Set_Scale", bself)
  self:BP_Set_Type()
  self._isSelf = bself
end

-- Original source @ChatText.lua, lines 383-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:SetCommonFlatRankContent]
ChatText.SetCommonFlatRankContent = function(self, playerInfo)
  self._WtDFCanvasPanel_175:Visible()
  ChatLogic.ChatSetCommonFlatRankContent(playerInfo, self._wtCommonFlatRank)
end

-- Original source @ChatText.lua, lines 391-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:_OnTextBtnClick]
ChatText.OnTextBtnClick = function(self)
end

-- Original source @ChatText.lua, lines 402-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:_OnHeadBtnPressed]
ChatText.OnHeadBtnPressed = function(self)
  Timer.DelayCall(self._atTime + 0.04, function()
    self._wtHeadBtn:ActiveRelease()
  end, self)
end

-- Original source @ChatText.lua, lines 409-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:_OnHeadBtnReleased]
ChatText.OnHeadBtnReleased = function(self)
  if Module.Chat.Field:GetChannel() == ChatChannelType.PrivateChatFriend or Module.Chat.Field:GetChannel() == ChatChannelType.PrivateChatStanger or Module.Friend:CheckIsBlack(self._playerInfo.player_id) then
    return
  end
  if self._playerInfo.player_id ~= Server.AccountServer:GetPlayerId() then
    local atNick = "[@" .. self._playerInfo.nick_name .. "]"
    Module.Chat.Config.evtAtPlayer:Invoke(atNick)
    ChatField:AddNickToList(atNick)
  end
end

-- Original source @ChatText.lua, lines 423-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:_OnHeadBtnClick]
ChatText.OnHeadBtnClick = function(self)
  if not self.mMiliTaryReqCount then
    self.mMiliTaryReqCount = 0
  end
  self.mMiliTaryReqCount = (self.mMiliTaryReqCount + 1) % 100
  local count = self.mMiliTaryReqCount

  local function OnCSGetMilitaryTagCallback(tag)
    if count ~= self.mMiliTaryReqCount then
      return
    end
    self._wtPlayerIcon._playerInfo.military_tag = tag
    self._wtPlayerIcon:ActiveClick()
  end

  Server.FrontEndChatServer:ReqPlayerMilitaryTag(OnCSGetMilitaryTagCallback, self._playerInfo.player_id)
end

-- Original source @ChatText.lua, lines 443-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:HideRepeatBtn]
ChatText.HideRepeatBtn = function(self, bHide)
  if bHide then
    self._wtBtnRepeat:Collapsed()
  else
    self._wtBtnRepeat:Visible()
  end
end

-- Original source @ChatText.lua, lines 451-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:GetChatMsg]
ChatText.GetChatMsg = function(self)
  self._chatMsg.showText = self._showText
  return self._chatMsg
end

-- Original source @ChatText.lua, lines 456-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:OnClose]
ChatText.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ChatText.lua, lines 461-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:SetTranslateState]
ChatText.SetTranslateState = function(self, tState)
  loginfo(string.format("ChatText:SetTranslateState"))
  self._wtTranslationTextRoot:SetVisibility(ESlateVisibility.Collapsed)
  self._wtTranslateBtnRoot:SetVisibility(ESlateVisibility.Collapsed)
  self:StopWidgetAnim(self.WBP_Chat_Text_Loading)
  if tState == Module.Chat.Config.ETextTranslateState.FucNotSupport then
  elseif tState == Module.Chat.Config.ETextTranslateState.NotTranslated then
    self._wtTranslateBtnRoot:SetVisibility(ESlateVisibility.Visible)
    self._wtTranslateBtn:SetVisibility(ESlateVisibility.Visible)
    self._wtTranslateLoading:SetVisibility(ESlateVisibility.Collapsed)
  elseif tState == Module.Chat.Config.ETextTranslateState.Translating then
    self._wtTranslateBtnRoot:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    self._wtTranslateBtn:SetVisibility(ESlateVisibility.Collapsed)
    self._wtTranslateLoading:SetVisibility(ESlateVisibility.HitTestSelfOnly)
    self:PlayWidgetAnim(self.WBP_Chat_Text_Loading, 0, EUMGSequencePlayMode.Forward, 1.0, true)
  elseif tState == Module.Chat.Config.ETextTranslateState.Translated then
    self._wtTranslationTextRoot:SetVisibility(ESlateVisibility.HitTestSelfOnly)
  end
end

-- Original source @ChatText.lua, lines 482-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:SetTranslatedText]
ChatText.SetTranslatedText = function(self, transContent)
  loginfo(string.format("ChatText:SetTranslatedText %s", transContent))
  if self._isSelf then
    logerror("ChatText:SetTranslatedText isSelf")
    return
  end
  self.showTranslation = transContent
  self:SafeSetText(self._wtTranslationText, self.showTranslation)
  self:SetTranslateState(Module.Chat.Config.ETextTranslateState.Translated)
end

-- Original source @ChatText.lua, lines 493-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:GetShowText]
ChatText.GetShowText = function(self)
  return self._showText
end

-- Original source @ChatText.lua, lines 497-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:SetUntranslatedState]
ChatText.SetUntranslatedState = function(self)
  loginfo(string.format("ChatText:SetUntranslatedState"))
  self.showTranslation = ""
  self:SafeSetText(self._wtTranslationText, self.showTranslation)
  self:SetTranslateState(Module.Chat.Config.ETextTranslateState.NotTranslated)
end

-- Original source @ChatText.lua, lines 505-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:_OnTranslateBtnClick]
ChatText.OnTranslateBtnClick = function(self)
  loginfo("ChatText:_OnTranslateBtnClick")
  local isSelf = self._playerInfo.player_id == Server.AccountServer:GetPlayerId()
  if isSelf then
    logerror("ChatText:_OnTranslateBtnClick isSelf")
    return
  end
  if not string.isempty(self._chatMsg.custom_chat_weaponCode) then
    logerror("ChatText:_OnTranslateBtnClick is weapon code")
    return
  end
  Module.Chat.Field.TranslationModel:AddListenersIfNotAdded()
  self:SetTranslateState(Module.Chat.Config.ETextTranslateState.Translating)
  Module.Chat.Config.evtRefreshItem:Invoke(self._position)
  Module.Chat.Config.evtChatTranslateText:Invoke(self._showText)
end

-- Original source @ChatText.lua, lines 525-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.ChatText][string:SafeSetText]
ChatText.SafeSetText = function(self, widgetIns, text)
  if not widgetIns then
    return
  end
  if text then
    widgetIns:SetText(text)
  end
end

return ChatText
