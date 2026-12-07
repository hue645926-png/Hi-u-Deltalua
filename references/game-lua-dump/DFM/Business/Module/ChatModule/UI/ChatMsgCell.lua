-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatMsgCell
-- Debug sources: @ChatMsgCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatMsgCell = {}

-- Original source @ChatMsgCell.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:MarkItem].<upvalue:log>
ChatMsgCell.MarkItem = function(...)
  print("lyl", "[ChatMsgCell]", ...)
end

-- Original source @ChatMsgCell.lua, lines 20-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:Ctor]
ChatMsgCell.Ctor = function(self)
  log("ChatMsgCell:Ctor")
  self._msgType = EMsgPanelType.kConvenientChat
  self._msg = ""
  self._fCallbackName = nil
  self._presetId = nil
  self._tableId = nil
  self._wtContentTB = self:Wnd("ContentTB", UITextBlock)
  self._wtDFMButton = self:Wnd("DFMButton", UIButton)
  self._wtDFMButton:Event("OnClicked", self._OnButtonClick, self)
  self._wtLineImg = self:Wnd("LineImg", UIImage)
end

-- Original source @ChatMsgCell.lua, lines 34-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:OnInitExtraData]
ChatMsgCell.OnInitExtraData = function(self, txtInfo, panelType)
  if txtInfo.msgType == ChatMsgType.TeamInvite then
    self:SetTeamInviteInfo(txtInfo)
    return
  end
  self.mMapIndex = nil
  self:RemoveLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.UpdateTeamInviteState)
  self:SetInfo(txtInfo, panelType)
end

-- Original source @ChatMsgCell.lua, lines 45-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:SetTeamInviteInfo]
ChatMsgCell.SetTeamInviteInfo = function(self, txtInfo)
  self._msgType = EMsgPanelType.kTeamInvite
  self.mMapIndex = txtInfo.mapIndex
  self:AddLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.UpdateTeamInviteState, self)
  self:SetTeamInviteStateTxt()
end

-- Original source @ChatMsgCell.lua, lines 52-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:UpdateTeamInviteState]
ChatMsgCell.UpdateTeamInviteState = function(self, reason, startIndexVal)
  if self.mMapIndex == nil then
    return
  end
  self:SetTeamInviteStateTxt()
end

-- Original source @ChatMsgCell.lua, lines 63-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:SetTeamInviteStateTxt]
ChatMsgCell.SetTeamInviteStateTxt = function(self)
  local dataValue = Module.Team.Field.GameTeamInviteViewModel:GetCacheData(self.mMapIndex)
  if dataValue and self._wtContentTB then
    self._wtContentTB:SetText(ChatLogic.InGameInviteChatMsgMake(dataValue))
  end
end

-- Original source @ChatMsgCell.lua, lines 71-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:SetInfo]
ChatMsgCell.SetInfo = function(self, txtInfo, panelType)
  log("ChatMsgCell:SetInfo")
  if panelType == EMsgPanelType.kChat then
    self:SetChatMsg(txtInfo)
  elseif panelType == EMsgPanelType.kConvenientChat then
    self:SetConvenientMsg(txtInfo)
  end
end

-- Original source @ChatMsgCell.lua, lines 81-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:_OnButtonClick]
ChatMsgCell.OnButtonClick = function(self)
  log("ChatMsgCell:_OnButtonClick", self._msgType)
  if self._msgType == EMsgPanelType.kConvenientChat then
    if self._fCallbackName then
      self[self._fCallbackName](self)
    else
      self:_SendLocalTxt()
    end
    Module.Chat.Config.evtOnChatMsgCellClicked:Invoke()
  end
end

-- Original source @ChatMsgCell.lua, lines 94-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:_SendLocalTxt]
ChatMsgCell.SendLocalTxt = function(self)
  log("ChatMsgCell:_SendLocalTxt")
  local dsRoomId = Server.MatchServer:GetDsRoomId()
  Server.ChatServer:SendChatPreset(dsRoomId, DSChatType.DSChatTeam, self._presetId, nil, {
    self._tableId
  }, 4)
end

-- Original source @ChatMsgCell.lua, lines 101-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:SetIsEnabled]
ChatMsgCell.SetIsEnabled = function(self, bFlag)
  log("ChatMsgCell:SetIsEnabled")
  self._wtDFMButton:Collapsed()
  self._wtLineImg:Collapsed()
end

-- Original source @ChatMsgCell.lua, lines 107-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:SetChatMsg]
ChatMsgCell.SetChatMsg = function(self, info)
  self._msgType = EMsgPanelType.kChat
  local chatStruct = {
    dsRoomId = info.dsRoomId,
    timeStamp = info.timeStamp,
    chatType = info.chatType,
    msgType = info.msgType,
    senderId = info.senderId,
    senderName = info.senderName,
    content = info.content,
    presetMsg = info.msg.preset_msg
  }
  self._msg = chatStruct.content or ""
  local content = ""
  content = self:GetInfoStyle_InGame(chatStruct, info.chatType, info.senderName, info.senderId)
  log("ChatMsgCell:SetInfo", content)
  self._wtContentTB:SetText(content)
end

-- Original source @ChatMsgCell.lua, lines 132-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:SetConvenientMsg]
ChatMsgCell.SetConvenientMsg = function(self, msg)
  self._msgType = EMsgPanelType.kConvenientChat
  self._msg = msg.content
  self._fCallbackName = msg.fCallbackName
  self._presetId = msg.presetid
  self._tableId = msg.tableid
  local content = string.format("%s", self._msg or "")
  log("ChatMsgCell:SetConvenientMsg", content)
  self._wtContentTB:SetText(content)
end

-- Original source @ChatMsgCell.lua, lines 144-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:GetInfoStyle_InGame]
ChatMsgCell.GetInfoStyle_InGame = function(self, chatStruct, chatType, senderName, senderId)
  local showTxt = ""
  local content = chatStruct.content
  if chatStruct.msgType == ChatMsgType.PresetStr then
    content = ChatLogic.ResolvePresetChat(chatStruct.presetMsg)
  end
  if ChatLogic.IsInGameStage() then
    senderName = ChatLogic.GetPlayerName(senderId)
  end
  senderName = ChatLogic.GetNameWithTeamPrefixInCommander(senderId, senderName, chatType == DSChatType.DSChatCamp)
  if chatType == DSChatType.DSChatCamp then
    showTxt = string.format("<customstyle color=\"Color_CampNPC\">%s：</>%s", senderName, content)
  else
    showTxt = string.format("<customstyle color=\"Color_Chat_Team\">%s：</>%s", senderName, content)
  end
  showTxt = ChatLogic.AddCommanderPrefix(senderId, showTxt, chatType == DSChatType.DSChatCamp)
  return showTxt
end

-- Original source @ChatMsgCell.lua, lines 168-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:GetInviteStyle_InGame]
ChatMsgCell.GetInviteStyle_InGame = function(self, senderName, displayContent)
  local showTxt = string.format("<customstyle color=\"Color_Chat_Team\">%s：</>%s", senderName, displayContent)
  return showTxt
end

-- Original source @ChatMsgCell.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:OnHide]
ChatMsgCell.OnHide = function(self)
  self:RemoveLuaEvent(Module.Chat.Config.evtInGameTeamInviteUpdate, self.UpdateTeamInviteState)
end

-- Original source @ChatMsgCell.lua, lines 182-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:MarkCoord]
ChatMsgCell.MarkCoord = function(self)
  log("ChatMsgCell:MarkCoord")
  local dfmGameChatIns = UDFMGameChat.Get(GetWorld())
  if dfmGameChatIns then
    dfmGameChatIns:MarkCoord(GetWorld())
    self:_SendLocalTxt()
  end
end

-- Original source @ChatMsgCell.lua, lines 191-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatMsgCell][string:MarkItem]
ChatMsgCell.MarkItem__L191_207 = function(self)
  log("ChatMsgCell:MarkItem")

  local function OnMarkItemCallback(itemName)
    log("OnMarkItemCallback")
    local dsRoomId = Server.MatchServer:GetDsRoomId()
    local txt = string.format(Module.Chat.Config.Loc.ThingsOfMine, itemName == "" and Module.Chat.Config.Loc.ItemTxt or string.format("<Yellow>%s</>", itemName))
    Server.ChatServer:SendChat(dsRoomId, DSChatType.DSChatTeam, ChatMsgType.PresetStr, txt, nil, nil, 2)
    Module.CommonTips:ShowSimpleTip(txt)
  end

  local dfmGameChatIns = UDFMGameChat.Get(GetWorld())
  if dfmGameChatIns then
    dfmGameChatIns.FdfmGameChatOnMarkedItemNameChanged:Clear()
    dfmGameChatIns.FdfmGameChatOnMarkedItemNameChanged:Add(OnMarkItemCallback)
    dfmGameChatIns:MarkItem(GetWorld())
  end
end

return ChatMsgCell
