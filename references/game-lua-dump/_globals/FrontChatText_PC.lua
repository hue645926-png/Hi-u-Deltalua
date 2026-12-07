-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @FrontChatText_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontChatText_PC = {}

-- Original source @FrontChatText_PC.lua, lines 73-172.
-- First live path: PRIMARY.debug.registry[number:24689]
FrontChatText_PC.FrontChatText_PC = function(self, metadataStruct)
  loginfo("FrontChatText_PC:_OnRichTextClicked")
  for key, value in pairs(metadataStruct.Metadata) do
    if key == "itemEnum" then
      if value == "recruit" and self.mRecruitInfo and self.mRecruitInfo.teamId ~= Server.TeamServer:GetTeamID() then
        if not IsConsole() then
          Server.TeamServer:ApplyJoinFromRecruitment(self.mRecruitInfo.teamId)
        else
          Module.Team:CanTeamWithPlayerViaCrossPlayPermission(self.mRecruitInfo.captainId, function(res)
            if res then
              Server.TeamServer:ApplyJoinFromRecruitment(self.mRecruitInfo.teamId)
            else
              Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.CannotTeamUpDueToCrossNetworkPrivilegeMismatch)
            end
          end)
        end
      end
      if value == "tailInvite" or value == "tailApply" then
        self:ReqAsynTeamTask()
        return
      end
      if value == "weaponCode" then
        self:CopyWeaponCodeToClipboard()
        return
      end
      if value == "convinentImport" then
        if not ChatLogic.CanConvinentWeaponCode() then
          return
        end
        local groupIDValue = Server.ArmedForceServer:GetGroupIDFromUIContext()
        Module.Gunsmith:OpenMainUIByShareCode(self.txtInfoTable.shareWeaponCode, groupIDValue)
        return
      end
      return
    end
  end
  local targetId = self.txtInfoTable.senderId
  local isSelfClick = targetId == Server.AccountServer:GetPlayerId()
  if isSelfClick and self.txtInfoTable.msgChannel == ChatChannelType.PrivateChatFriend then
    targetId = self.txtInfoTable.receiverId
    isSelfClick = false
  end
  local msgChannel = self.txtInfoTable.msgChannel
  if not (targetId and msgChannel) or isSelfClick then
    return
  end
  local playerInfo = Module.Chat.Field.PrivateViewModel:GetSinglePlayerInfo(targetId)
  if self.txtInfoTable.senderInfo then
    local canUseSendInfo = msgChannel == ChatChannelType.WorldChat or msgChannel == ChatChannelType.RecruitmentChat or msgChannel == ChatChannelType.CollegeChat
    if canUseSendInfo then
      playerInfo = self.txtInfoTable.senderInfo
    end
  end
  if not playerInfo then
    return
  end
  local btnTbl = Module.Chat.Config.EWindowBtnTypePC.Normal
  if Server.TeamServer:FindMember(targetId) then
    btnTbl = Module.Chat.Config.EWindowBtnTypePC.Team
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.LobbyBHD then
      btnTbl = Module.Chat.Config.EWindowBtnTypePC.BHDTeam
    end
  end
  if msgChannel == ChatChannelType.PrivateChatFriend or msgChannel == ChatChannelType.PrivateChatStanger then
    btnTbl = Module.Chat.Config.EWindowBtnTypePC.Private
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.LobbyBHD then
      btnTbl = Module.Chat.Config.EWindowBtnTypePC.BHDPrivate
    end
  end
  local EChannel2Source = Module.Chat.Config.EChannel2Source
  local source = EChannel2Source[msgChannel]
  local pos = UWidgetLayoutLibrary.GetMousePositionOnViewport(GetWorld())
  ChatLogic.SetRankDataForCommonTips(playerInfo)
  local reportText = Module.Chat.Field:ConvertShowText(self.mOnlyMsgTxt or "")
  Module.Chat.Config.evtChatApplyAddBussinessCard:Invoke(playerInfo, btnTbl, source, pos, reportText)
end

-- Original source @FrontChatText_PC.lua, lines 174-199.
-- First live path: PRIMARY.debug.registry[number:6217]
FrontChatText_PC.FrontChatText_PC__L174_199 = function(self, metadataStruct)
  loginfo("FrontChatText_PC:_OnTransIconClicked")
  local msgIdx = -1
  for key, value in pairs(metadataStruct.Metadata) do
    loginfo("FrontChatText_PC:_OnTransIconClicked key:" .. key .. ",value:" .. value)
    if key == "position" then
      msgIdx = tonumber(value)
      break
    end
  end
  loginfo("FrontChatText_PC:_OnTransIconClicked msgIdx:" .. msgIdx)
  if msgIdx == -1 then
    logerror("FrontChatText_PC:_OnTransIconClicked :position not found")
    return
  end
  local isSelf = self.txtInfoTable.senderId == Server.AccountServer:GetPlayerId()
  if isSelf then
    logerror("FrontChatText_PC:_OnTranslateBtnClick isSelf")
    return
  end
  Module.Chat.Field.TranslationModel:AddListenersIfNotAdded()
  self:SetTranslateState(Module.Chat.Config.ETextTranslateState.Translating)
  Module.Chat.Config.evtRefreshItem:Invoke(self.position)
  Module.Chat.Config.evtChatTranslateText:Invoke(self.txtInfoTable.content)
end

return FrontChatText_PC
