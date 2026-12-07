-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC
-- Debug sources: @FrontChatInput_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatInput_PC = {}

-- Original source @FrontChatInput_PC.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:MultiHintTextUpdate].<upvalue:_ShouldPreserveConsoleKbmHint>
FrontChatInput_PC.MultiHintTextUpdate = function()
  return IsConsole() and WidgetUtil.IsGamepad() == false
end

-- Original source @FrontChatInput_PC.lua, lines 21-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:MultiHintTextUpdate].<upvalue:_ApplyDefaultInputHintText>
FrontChatInput_PC.MultiHintTextUpdate__L21_36 = function(self)
  if not self or not self._wtEditTxtInput then
    return
  end
  if not IsConsole() then
    return
  end
  if WidgetUtil.IsGamepad() == true then
    self._wtEditTxtInput:SetHintText("")
  else
    local hintText = Module.Chat.Config.Loc.ChatMainPanelInputHintText_PC or ""
    self._wtEditTxtInput:SetHintText(hintText)
  end
end

-- Original source @FrontChatInput_PC.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:Ctor]
FrontChatInput_PC.Ctor = function(self)
  self._maxChatLen = Module.Chat.Config.MAXCHATLEN_HD
end

-- Original source @FrontChatInput_PC.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:ActivateState]
FrontChatInput_PC.ActivateState = function(self, UIInst)
  FrontChatInputBase.ActivateState(self, UIInst)
  self:OnInit()
end

-- Original source @FrontChatInput_PC.lua, lines 47-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:UnActivateState]
FrontChatInput_PC.UnActivateState = function(self)
  FrontChatInputBase.UnActivateState(self)
  self:OnReset()
end

-- Original source @FrontChatInput_PC.lua, lines 56-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:OnInit]
FrontChatInput_PC.OnInit = function(self)
  FrontChatInputBase.OnInit(self)
  local UIInst = self._UIInst
  self._wtCheckBoxEmoji = UIInst:Wnd("DFCheckBox_1", UICheckBox)
  self._wtCheckBoxEmoji:SetCallback(self._EmojiCheckStateChanged, self)
  self._wtChatChannel = UIInst:Wnd("DFRichTextBlock_124", UITextBlock)
  self._wtBlockInputControl = UIInst:Wnd("BlockInputControl", UIWidgetBase)
  self._wtDFCanvasPanel_1 = UIInst:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self:AddLuaEvent(Module.Chat.Config.evtInputEmoji, self.OnInputEmoji, self)
  if IsHD() then
    self:AddLuaEvent(Module.Chat.Config.evtChatTranslateText, self.FocusKeyboard, self)
    self:AddLuaEvent(Server.FriendServer.Events.evtBlackList, self.OnBlackListChanged, self)
  end
end

-- Original source @FrontChatInput_PC.lua, lines 80-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:OnReset]
FrontChatInput_PC.OnReset = function(self)
  FrontChatInputBase.OnReset(self)
  self._wtCheckBoxEmoji:SetCallback(self.EmptyEmojiCheckCallback, self)
  if IsHD() then
    self:RemoveLuaEvent(Module.Chat.Config.evtChatTranslateText)
    self:RemoveLuaEvent(Server.FriendServer.Events.evtBlackList)
  end
end

-- Original source @FrontChatInput_PC.lua, lines 91-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:OnBlackListChanged]
FrontChatInput_PC.OnBlackListChanged = function(self)
  if not IsConsole() then
    return
  end
  local curChannelType = self._UIInst:GetCurUIChannelType()
  if curChannelType ~= ChatChannelType.PrivateChatFriend then
    return
  end
  self:PrivateSpeakInit(false)
end

-- Original source @FrontChatInput_PC.lua, lines 104-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:_CloseEmojiPanel]
FrontChatInput_PC.CloseEmojiPanel = function(self)
  if WidgetUtil.IsGamepad() == true then
    self:FocusKeyboard()
  end
  self:ShouldClear()
end

-- Original source @FrontChatInput_PC.lua, lines 113-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:ShouldClear]
FrontChatInput_PC.ShouldClear = function(self)
  self._wtCheckBoxEmoji:SetIsChecked(false)
  if self._wtDFCanvasPanel_1 then
    self._wtDFCanvasPanel_1:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  if self._EmojiPanel then
    if self._EmojiPanel.Collapsed then
      self._EmojiPanel:Collapsed()
    end
    if self._EmojiPanel.OnEventCallRemove then
      self._EmojiPanel:OnEventCallRemove()
    end
  end
end

-- Original source @FrontChatInput_PC.lua, lines 134-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:_EmojiCheckStateChanged]
FrontChatInput_PC.EmojiCheckStateChanged = function(self, bIsChecked)
  if not bIsChecked then
    if self._EmojiPanel then
      self._EmojiPanel:Collapsed()
      self._EmojiPanel:OnEventCallRemove()
    end
    if self._wtDFCanvasPanel_1 then
      self._wtDFCanvasPanel_1:SetVisibility(ESlateVisibility.Collapsed)
    end
  else
    if self._EmojiPanel then
      self._EmojiPanel:Visible()
      self._EmojiPanel:OnEventCallAdd()
      if self._UIInst and self._UIInst._wtDFCanvasPanel_1 then
        self._UIInst._wtDFCanvasPanel_1:SetRenderOpacity(1.0)
      end
    else
      Facade.UIManager:RemoveSubUIByParent(self._UIInst, self._UIInst._wtNamedSlot)
      local uiIns = Facade.UIManager:AddSubUI(self._UIInst, UIName2ID.ChatEmojiPanel_PC, self._UIInst._wtNamedSlot, nil, self, self._wtCheckBoxEmoji)
      self._EmojiPanel = getfromweak(uiIns)
      self._EmojiPanel:Visible()
    end
    if self._wtDFCanvasPanel_1 then
      self._wtDFCanvasPanel_1:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @FrontChatInput_PC.lua, lines 167-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:EmptyEmojiCheckCallback]
FrontChatInput_PC.EmptyEmojiCheckCallback = function(self, bIsChecked)
end

-- Original source @FrontChatInput_PC.lua, lines 171-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:OnInputEmoji]
FrontChatInput_PC.OnInputEmoji = function(self, emojiId)
  local msg = self._wtEditTxtInput:GetText()
  local newMsg = msg .. emojiId
  local _, fixMsg = StringUtil.GetRealWidth(newMsg, self._maxChatLen)
  if newMsg ~= fixMsg then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ExceedChatMaxLen)
  else
    self._wtEditTxtInput:SetText(newMsg)
    Module.Chat.Field:SetChatInput(newMsg)
    self:FocusKeyboard()
  end
end

-- Original source @FrontChatInput_PC.lua, lines 187-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:PrivateSpeakValid].<upvalue:GetPS5OnlineIdByOpenId>
FrontChatInput_PC.PrivateSpeakValid = function(openId)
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

-- Original source @FrontChatInput_PC.lua, lines 203-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:PrivateSpeakValid]
FrontChatInput_PC.PrivateSpeakValid__L203_227 = function(self)
  if #Module.Chat.Field.PrivateMsgViewModel:GetPrivateInfoCache_PC() <= 0 then
    return false, nil
  end
  local nameTxt = "null"
  local lastChatplayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
  if not lastChatplayerInfo then
    Module.Chat.Field.PrivateMsgViewModel:PresetTheChatPlayer_PC(nil, true)
  end
  lastChatplayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
  if lastChatplayerInfo then
    nameTxt = lastChatplayerInfo.nick_name
  end
  if IsPS5Family() then
    local ps5OnlineId = GetPS5OnlineIdByOpenId(lastChatplayerInfo.player_id)
    if ps5OnlineId then
      nameTxt = ps5OnlineId
    end
  end
  return true, nameTxt
end

-- Original source @FrontChatInput_PC.lua, lines 230-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:PrivateSpeakInit]
FrontChatInput_PC.PrivateSpeakInit = function(self, isPreCall)
  isPreCall = setdefault(isPreCall, false)
  local valid, nameTxt = self:PrivateSpeakValid()
  if isPreCall and not valid then
    if IsConsole() and Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    end
    return false
  end
  Module.Chat.Field:SetChatChannel_PC(ChatChannelType.PrivateChatFriend)
  if valid then
    local text = Module.Chat.Config.Loc.SwitchChannelTip_PC
    if IsConsole() then
      text = ""
    end
    if #Module.Chat.Field.PrivateMsgViewModel:GetPrivateInfoCache_PC() <= 1 then
      text = ""
    end
    self:SetInputValid(text)
    self:MultiHintTextUpdate()
    if not IsXboxSeries() and not IsPS5Family() then
      self:FocusKeyboard()
    end
  else
    local text = Module.Chat.Config.Loc.NotHavePrivateChatTip_PC
    self:SetInputInValid(text)
  end
  self:UpdateGamepadInputHint()
  self._wtChatChannel:SetText(self:PackageChannelPrefix(ChatChannelType.PrivateChatFriend, nameTxt))
  if IsPS5Family() then
    local tempInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
    if not tempInfo then
      Module.Chat.Field.PrivateMsgViewModel:PresetTheChatPlayer_PC(nil, true)
    end
    tempInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
    
    local function callback(onlineID)
      if tempInfo and not string.isempty(onlineID) then
        self._wtChatChannel:SetText(self:PackageChannelPrefix(ChatChannelType.PrivateChatFriend, onlineID))
      end
    end
    
    if tempInfo and (tempInfo.plat == PlatIDType.Plat_Playstation or tempInfo.plat_id == PlatIDType.Plat_Playstation) then
      Module.Social:AsyncGetPS5OnlineIdByUID(tempInfo.player_id, callback, self)
    end
  end
  if IsConsole() then
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    else
      local chatPlayerInfo = Server.FrontEndChatServer:GetChatPlayerInfo()
      if chatPlayerInfo == nil then
        self:FocusKeyboard()
        return valid
      end
      local chatPlayerId = chatPlayerInfo.player_id
      Server.PlatformPrivilegeServer:CheckUserCommunicationPermissions(EPlatformUserPermissionType.CommunicateUsingText, false, chatPlayerId, function(isAllowed)
        if isAllowed then
          self:FocusKeyboard()
        else
          local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.UnableToPrivateChatWithTargetPlayer
          if IsXboxSeries() and Server.FriendServer:CheckIsBlack(chatPlayerId) then
            text = Module.Chat.Config.Loc.UnableChatToSingleBlackedPlayer
          end
          self:SetInputInValid(text)
        end
      end)
    end
  end
  return valid
end

-- Original source @FrontChatInput_PC.lua, lines 326-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:TeamSpeakInit]
FrontChatInput_PC.TeamSpeakInit = function(self, isPreCall)
  local result = Module.Chat.Field.TeamViewModel:IsInTeam()
  if isPreCall and not result then
    if IsConsole() and Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    end
    return false
  end
  Module.Chat.Field:SetChatChannel_PC(ChatChannelType.TeamChat)
  if result then
    local text = ""
    self:SetInputValid(text)
    self:MultiHintTextUpdate()
    if not IsConsole() then
      self:FocusKeyboard()
    end
  else
    local text = Module.Chat.Config.Loc.NotInTeamTip_PC
    self:SetInputInValid(text)
  end
  self._wtChatChannel:SetText(self:PackageChannelPrefix(ChatChannelType.TeamChat))
  if IsConsole() then
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    else
      self:FocusKeyboard()
    end
  end
  return result
end

-- Original source @FrontChatInput_PC.lua, lines 375-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:WorldSpeakInit]
FrontChatInput_PC.WorldSpeakInit = function(self)
  Module.Chat.Field:SetChatChannel_PC(ChatChannelType.WorldChat)
  local text = ""
  self:SetInputValid(text)
  self._wtChatChannel:SetText(self:PackageChannelPrefix(ChatChannelType.WorldChat))
  if IsConsole() then
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    else
      self:FocusKeyboard()
    end
  else
    self:FocusKeyboard()
  end
  return true
end

-- Original source @FrontChatInput_PC.lua, lines 398-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:CollegeSpeakInit]
FrontChatInput_PC.CollegeSpeakInit = function(self)
  Module.Chat.Field:SetChatChannel_PC(ChatChannelType.CollegeChat)
  local text = ""
  self:SetInputValid(text)
  self._wtChatChannel:SetText(self:PackageChannelPrefix(ChatChannelType.CollegeChat))
  if IsConsole() then
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    else
      self:FocusKeyboard()
    end
  else
    self:FocusKeyboard()
  end
  return true
end

-- Original source @FrontChatInput_PC.lua, lines 421-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:MultiSpeakInit]
FrontChatInput_PC.MultiSpeakInit = function(self, triggerActivate)
  triggerActivate = setdefault(triggerActivate, false)
  local curChatChannel = Module.Chat.Field:GetChatChannel_PC()
  if curChatChannel ~= nil and curChatChannel ~= ChatChannelType.WorldChat and triggerActivate then
    if IsConsole() and Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    end
    return
  end
  Module.Chat.Field:SetChatChannel_PC(ChatChannelType.WorldChat)
  local text = Module.Chat.Config.Loc.SwitchChannelTip_PC
  if IsConsole() then
    text = ""
  end
  local canSwitch = #Module.Chat.Field.PrivateMsgViewModel:GetPrivateInfoCache_PC() > 0 or Module.Chat.Field.TeamViewModel:IsInTeam()
  if canSwitch then
    self:SetInputValid(text)
  else
    self:SetInputValid("")
  end
  self:UpdateGamepadInputHint()
  self._wtChatChannel:SetText(self:PackageChannelPrefix(ChatChannelType.MultiChat))
  if IsConsole() then
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    else
      self:FocusKeyboard()
    end
  else
    self:FocusKeyboard()
  end
  return true
end

-- Original source @FrontChatInput_PC.lua, lines 470-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:RecuritSpeakInit]
FrontChatInput_PC.RecuritSpeakInit = function(self)
  self._wtChatChannel:SetText(self:PackageChannelPrefix(ChatChannelType.RecruitmentChat))
  self._wtEditTxtInput:SetIsReadOnly(true)
  self._wtEditTxtInput:SetHintText("")
  self._wtBlockInputControl:Collapsed()
  if IsConsole() then
    if Server.PlatformPrivilegeServer.hasCommunicationPrivilege == false then
      local text = IsXboxSeries() and Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip or Module.Chat.Config.Loc.NotHavePlatformPrivilegeTip_Sony
      self:SetInputInValid(text)
    else
      self:FocusKeyboard()
    end
  end
end

-- Original source @FrontChatInput_PC.lua, lines 490-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:SetInputInValid]
FrontChatInput_PC.SetInputInValid = function(self, text)
  self._wtEditTxtInput:SetIsReadOnly(true)
  self._wtEditTxtInput:SetHintText(text)
  self._wtBlockInputControl:Visible()
  if WidgetUtil.IsGamepad() == true and self._UIInst then
    WidgetUtil.SetUserFocusToWidget(self._wtBlockInputControl, true)
  end
end

-- Original source @FrontChatInput_PC.lua, lines 506-525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:SetInputValid]
FrontChatInput_PC.SetInputValid = function(self, text)
  self._wtEditTxtInput:SetIsReadOnly(false)
  if (text == nil or text == "") and IsConsole() then
    _ApplyDefaultInputHintText(self)
  elseif not _ShouldPreserveConsoleKbmHint() then
    self._wtEditTxtInput:SetHintText(text)
  end
  self._wtBlockInputControl:Collapsed()
  if WidgetUtil.IsGamepad() == true then
    WidgetUtil.SetUserFocusToWidget(self._wtEditTxtInput, true)
  end
end

-- Original source @FrontChatInput_PC.lua, lines 527-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:PackageChannelPrefix]
FrontChatInput_PC.PackageChannelPrefix = function(self, chatChannel, nameTxt)
  local channelTxt = Module.Chat.Config.Loc.ChatNoChannelPCLocText

  local function PackagePriavateTxt(originTxt)
    if (chatChannel == ChatChannelType.PrivateChatFriend or chatChannel == ChatChannelType.PrivateChatStanger) and nameTxt then
      originTxt = nameTxt
    end
    return string.format("[%s] :", originTxt)
  end

  if chatChannel then
    channelTxt = Module.Chat.Config.EChannel2CNName[chatChannel] or channelTxt
    channelTxt = PackagePriavateTxt(channelTxt)
    channelTxt = string.format(Module.Chat.Config.EChatChannel2XML[chatChannel], channelTxt)
  end
  return channelTxt
end

-- Original source @FrontChatInput_PC.lua, lines 552-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:OnExecuteTabClick]
FrontChatInput_PC.OnExecuteTabClick = function(self)
  if not self._UIInst then
    return
  end
  local curChannelType = self._UIInst:GetCurUIChannelType()
  if curChannelType ~= ChatChannelType.MultiChat and curChannelType ~= ChatChannelType.PrivateChatFriend then
    return
  end
  if curChannelType == ChatChannelType.MultiChat then
    self:ExecuteUIMultiSwitch()
  elseif curChannelType == ChatChannelType.PrivateChatFriend then
    self:ExecuteUIPrivateSwitch()
  elseif curChannelType == ChatChannelType.PrivateChatStanger then
    self:ExecuteUIPrivateSwitch()
  end
end

-- Original source @FrontChatInput_PC.lua, lines 573-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:UpdateGamepadInputHint]
FrontChatInput_PC.UpdateGamepadInputHint = function(self)
  if self._UIInst and self._UIInst.RefreshBottomBarTip then
    self._UIInst:RefreshBottomBarTip()
  end
end

-- Original source @FrontChatInput_PC.lua, lines 580-607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:MultiHintTextUpdate]
FrontChatInput_PC.MultiHintTextUpdate__L580_607 = function(self)
  local curChannelType = self._UIInst:GetCurUIChannelType()
  if curChannelType ~= ChatChannelType.MultiChat then
    return
  end
  if _ShouldPreserveConsoleKbmHint() then
    return
  end
  local canSwitch = #Module.Chat.Field.PrivateMsgViewModel:GetPrivateInfoCache_PC() > 0 or Module.Chat.Field.TeamViewModel:IsInTeam()
  local text = Module.Chat.Config.Loc.SwitchChannelTip_PC
  if IsConsole() then
    text = ""
  end
  if canSwitch then
    self._wtEditTxtInput:SetHintText(text)
  else
    _ApplyDefaultInputHintText(self)
  end
  self:UpdateGamepadInputHint()
end

-- Original source @FrontChatInput_PC.lua, lines 610-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:ExecuteUIMultiSwitch]
FrontChatInput_PC.ExecuteUIMultiSwitch = function(self)
  local curChatChannel = Module.Chat.Field:GetChatChannel_PC()
  if curChatChannel == ChatChannelType.WorldChat then
    local result = self:PrivateSpeakInit(true)
    if not result then
      self:TeamSpeakInit(true)
    end
  elseif curChatChannel == ChatChannelType.PrivateChatFriend then
    local result = self:TeamSpeakInit(true)
    if not result then
      self:MultiSpeakInit()
    end
  elseif curChatChannel == ChatChannelType.PrivateChatStanger then
    local result = self:TeamSpeakInit(true)
    if not result then
      self:MultiSpeakInit()
    end
  elseif curChatChannel == ChatChannelType.TeamChat then
    self:MultiSpeakInit()
  end
end

-- Original source @FrontChatInput_PC.lua, lines 632-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:ExecuteUIPrivateSwitch]
FrontChatInput_PC.ExecuteUIPrivateSwitch = function(self)
  Module.Chat.Field.PrivateMsgViewModel:OnTabSwitchChatPlayer_PC()
  self:PrivateSpeakInit(true)
end

-- Original source @FrontChatInput_PC.lua, lines 637-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.HD.FrontChatInput_PC][string:ForceSetFocus]
FrontChatInput_PC.ForceSetFocus = function(self)
  if not self._isActivated then
    return
  end
  if WidgetUtil.IsGamepad() == true and self._wtEditTxtInput then
    WidgetUtil.SetUserFocusToWidget(self._wtEditTxtInput, true)
  end
end

return FrontChatInput_PC
