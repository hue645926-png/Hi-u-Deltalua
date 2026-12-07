-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.MailServer
-- Debug sources: @MailServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MailServer = {}

-- Original source @MailServer.lua, lines 12-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:Ctor]
MailServer.Ctor = function(self)
  self.Events = {
    evtMailOperation = LuaEvent:NewIns("MailServer.evtMailOperation"),
    evtReceiveNewMail = LuaEvent:NewIns("MailServer.evtReceiveNewMail"),
    evtDeleteAllMail = LuaEvent:NewIns("MailServer.evtDeleteAllMail"),
    evtMailRedDotRefresh = LuaEvent:NewIns("MailServer.evtMailRedDotRefresh"),
    evtReceiveBtnStateChange = LuaEvent:NewIns("evtReceiveBtnStateChange"),
    evtLocalNewMailNumRefresh = LuaEvent:NewIns("evtLocalNewMailNumRefresh"),
    evtFetchMailTipsDuration = LuaEvent:NewIns("evtFetchMailTipsDuration"),
    evtReceiveFailed = LuaEvent:NewIns("evtReceiveFailed"),
    evtEnableRewardNTFCall = LuaEvent:NewIns("evtEnableRewardNTFCall")
  }
  self._allMails = {
    [MailType.SystemMail] = {},
    [MailType.NoticeMail] = {},
    [MailType.DealMail] = {},
    [MailType.SecurityMail] = {}
  }
  self._allUnReceiveMails = {
    [MailType.SystemMail] = {},
    [MailType.NoticeMail] = {},
    [MailType.DealMail] = {},
    [MailType.SecurityMail] = {}
  }
  self._newMailNum = {
    [MailType.SystemMail] = 0,
    [MailType.NoticeMail] = 0,
    [MailType.DealMail] = 0,
    [MailType.SecurityMail] = 0
  }
  self._sortMail = {
    [MailType.SystemMail] = {},
    [MailType.NoticeMail] = {},
    [MailType.DealMail] = {},
    [MailType.SecurityMail] = {}
  }
  self._mailNum = {
    [MailType.SystemMail] = {curNum = 0, maxNum = 100},
    [MailType.NoticeMail] = {curNum = 0, maxNum = 100},
    [MailType.DealMail] = {curNum = 0, maxNum = 100},
    [MailType.SecurityMail] = {curNum = 0, maxNum = 100}
  }
  self._mailBtnState = {
    [MailType.SystemMail] = {
      receiveAll = 0,
      deleteAll = 0,
      readAll = 0
    },
    [MailType.NoticeMail] = {
      receiveAll = 0,
      deleteAll = 0,
      readAll = 0
    },
    [MailType.DealMail] = {
      receiveAll = 0,
      deleteAll = 0,
      readAll = 0
    },
    [MailType.SecurityMail] = {
      receiveAll = 0,
      deleteAll = 0,
      readAll = 0
    }
  }
  self._msgID = 1
  self._msgMaxNum = 30
  self._bNeedSaveMsgCenter = false
  self._playerId2MsgId = {}
end

-- Original source @MailServer.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:OnInitServer]
MailServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSMailNewMailNtf", self._OnCSMailNewMailNtf, self)
end

-- Original source @MailServer.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:OnDestroyServer]
MailServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @MailServer.lua, lines 84-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:HandleLocalizeText]
MailServer.HandleLocalizeText = function(self, mailInfo)
  if mailInfo then
    mailInfo.Title = LocalizeTool.GetTransStr(mailInfo.Title)
    mailInfo.Sender = LocalizeTool.GetTransStr(mailInfo.Sender)
    mailInfo.Content = LocalizeTool.GetTransStr(mailInfo.Content)
    mailInfo.SendTimestamp = mailInfo.SendTimestamp
  end
  return mailInfo
end

-- Original source @MailServer.lua, lines 95-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:FetchAllMails]
MailServer.FetchAllMails = function(self, mailType, beginIdx, fCallBack)
  local SystemMailTable = Facade.TableManager:GetTable("SystemMail")

  local function onCSMailGetListRes(res)
    if not res or res.result ~= 0 then
      logerror("拉取邮件失败")
      logtable(res)
      return
    end
    if beginIdx == 1 then
      self._allMails[mailType] = {}
      self._sortMail[mailType] = {}
      self._mailBtnState[mailType].receiveAll = 0
      self._mailBtnState[mailType].readAll = 0
      self._mailBtnState[mailType].deleteAll = 0
      self._HasIncorrectMailModel = false
    end
    local mailInfos = res.MailList
    for _, mailInfo in pairs(mailInfos) do
      if self:IsCorrectMailModel(mailInfo, SystemMailTable) then
        mailInfo = self:HandleLocalizeText(mailInfo)
        self._allMails[mailType][mailInfo.MailID] = mailInfo
        local state = {
          readState = 1 & mailInfo.State ~= 0,
          attachmentState = 2 & mailInfo.State ~= 0,
          receiveState = 4 & mailInfo.State ~= 0
        }
        self._allMails[mailType][mailInfo.MailID].state = state
        self._allMails[mailType][mailInfo.MailID].expirationTime = mailInfo.ExpirationTime
        table.insert(self._sortMail[mailType], mailInfo.MailID)
        if state.attachmentState and not state.receiveState then
          self._mailBtnState[mailType].receiveAll = self._mailBtnState[mailType].receiveAll + 1
        end
        if not state.attachmentState or state.receiveState then
          self._mailBtnState[mailType].readAll = self._mailBtnState[mailType].readAll + 1
        end
        if state.readState and (not state.attachmentState or state.receiveState) then
          self._mailBtnState[mailType].deleteAll = self._mailBtnState[mailType].deleteAll + 1
        end
      end
    end
    if res.BeginIndex ~= 0 then
      self:FetchAllMails(mailType, res.BeginIndex, fCallBack)
    else
      self._mailNum[mailType].curNum = res.CurMailNum
      self._mailNum[mailType].maxNum = res.MaxMailNum
      self._sortMail[mailType] = self:DeduplicateSortMails(self._sortMail[mailType])
      if fCallBack then
        fCallBack()
      end
    end
  end

  local req = pb.CSMailGetListReq:New()
  req.Type = mailType
  req.BeginIndex = beginIdx
  req:Request(onCSMailGetListRes, {bNeedResendAfterReconnected = true, bEnableHighFrequency = true})
end

-- Original source @MailServer.lua, lines 154-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:DeduplicateSortMails]
MailServer.DeduplicateSortMails = function(self, sortMails)
  local result = {}
  local mailTags = {}
  for _, mailID in ipairs(sortMails) do
    if not mailTags[mailID] then
      mailTags[mailID] = true
      table.insert(result, mailID)
    end
  end
  return result
end

-- Original source @MailServer.lua, lines 167-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:IsCorrectMailModel]
MailServer.IsCorrectMailModel = function(self, mailInfo, SystemMailTable)
  local mailcfgID = mailInfo.systemmail_cfg_id
  if mailcfgID then
    if mailcfgID == 0 then
      return true
    end
    for _, row in pairs(SystemMailTable) do
      if row.MailID == mailcfgID then
        return true
      end
    end
  end
  self._HasIncorrectMailModel = true
  return false
end

-- Original source @MailServer.lua, lines 186-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:FetchFriendGift]
MailServer.FetchFriendGift = function(self, fCallBack)
  local function onFriendGetDailyGiftListRes(res)
    self._allMails[MailType.FriendMail] = {}
    
    self._sortMail[MailType.FriendMail] = {}
    if not res or res.result ~= 0 then
      logerror("拉取好友邮件失败")
      logtable(res)
      return
    end
    for _, friendDailyGift in pairs(res.gift_list) do
      local mailID = friendDailyGift.id
      self._allMails[MailType.FriendMail][mailID] = friendDailyGift
      self._allMails[MailType.FriendMail][mailID].readState = 1 & friendDailyGift.state ~= 0
      table.insert(self._sortMail[MailType.FriendMail], mailID)
    end
    self:_SortFriendGiftList()
    self._mailNum[MailType.FriendMail].curNum = #res.gift_list
    self._mailNum[MailType.FriendMail].maxNum = 100
    fCallBack()
  end

  local req = pb.CSFriendGetDailyGiftListReq:New()
  req:Request(onFriendGetDailyGiftListRes)
end

-- Original source @MailServer.lua, lines 212-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ReceiveFriendMail]
MailServer.ReceiveFriendMail = function(self, fCallBack, bSingle, mailID)
  local function onCSFriendRecvDailyGiftRes(res)
    if res and not table.isempty(res.recv_id) then
      local n = 0
      
      local giftList = {}
      for _, mailID in pairs(res.recv_id) do
        local gift = {
          mailID = mailID,
          itemID = self._allMails[MailType.FriendMail][mailID].gift_id,
          num = self._allMails[MailType.FriendMail][mailID].num
        }
        table.insert(giftList, gift)
        self._allMails[MailType.FriendMail][mailID] = nil
        n = n + 1
      end
      self._mailNum[MailType.FriendMail].curNum = math.max(0, self._mailNum[MailType.FriendMail].curNum - n)
      self:_FixSortMial(MailType.FriendMail)
      fCallBack(giftList)
    end
  end

  local recvID = {}
  if bSingle then
    recvID = {mailID}
  else
    recvID = self:_BuildFriendMailRecvList()
  end
  local req = pb.CSFriendRecvDailyGiftReq:New()
  req.recv_id = recvID
  req:Request(onCSFriendRecvDailyGiftRes)
end

-- Original source @MailServer.lua, lines 244-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:_BuildFriendMailRecvList]
MailServer.BuildFriendMailRecvList = function(self)
  local recvList = {}
  for _, mailID in pairs(self._sortMail[MailType.FriendMail]) do
    table.insert(recvList, mailID)
  end

  local function fSort(A, B)
    local mailA = self._allMails[MailType.FriendMail][A]
    local mailB = self._allMails[MailType.FriendMail][B]
    if Server.FriendServer:GetFriendFav(mailA.player_info.player_id) == Server.FriendServer:GetFriendFav(mailB.player_info.player_id) then
      return mailA.send_time < mailB.send_time
    else
      return Server.FriendServer:GetFriendFav(mailA.player_info.player_id) > Server.FriendServer:GetFriendFav(mailB.player_info.player_id)
    end
  end

  table.sort(recvList, fSort)
  return recvList
end

-- Original source @MailServer.lua, lines 263-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:_SortFriendGiftList]
MailServer.SortFriendGiftList = function(self)
  local function fSort(A, B)
    local mailA = self._allMails[MailType.FriendMail][A]
    
    local mailB = self._allMails[MailType.FriendMail][B]
    if mailA.bNew ~= mailB.bNew then
      return mailA.bNew
    elseif Server.FriendServer:GetFriendFav(mailA.player_info.player_id) ~= Server.FriendServer:GetFriendFav(mailB.player_info.player_id) then
      return Server.FriendServer:GetFriendFav(mailA.player_info.player_id) > Server.FriendServer:GetFriendFav(mailB.player_info.player_id)
    else
      return mailA.send_time < mailB.send_time
    end
  end

  table.sort(self._sortMail[MailType.FriendMail], fSort)
end

-- Original source @MailServer.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetMailNum]
MailServer.GetMailNum = function(self, mailType)
  return self._mailNum[mailType]
end

-- Original source @MailServer.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetMailBtnState]
MailServer.GetMailBtnState = function(self, mailType, buttonType)
  return self._mailBtnState[mailType][buttonType] ~= 0
end

-- Original source @MailServer.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetAllMails]
MailServer.GetAllMails = function(self, mailType)
  return self._allMails[mailType]
end

-- Original source @MailServer.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetSortMail]
MailServer.GetSortMail = function(self, mailType)
  return self._sortMail[mailType]
end

-- Original source @MailServer.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:MailModelIsIncorrect]
MailServer.MailModelIsIncorrect = function(self)
  return self._HasIncorrectMailModel
end

-- Original source @MailServer.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetNewMailNum]
MailServer.GetNewMailNum = function(self, mailType)
  return self._newMailNum[mailType]
end

-- Original source @MailServer.lua, lines 305-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetNewMailType]
MailServer.GetNewMailType = function(self)
  if self._newMailNum[MailType.SystemMail] ~= 0 then
    return MailType.SystemMail
  elseif self._newMailNum[MailType.NoticeMail] ~= 0 then
    return MailType.NoticeMail
  elseif self._newMailNum[MailType.DealMail] ~= 0 then
    return MailType.DealMail
  elseif self._newMailNum[MailType.SecurityMail] ~= 0 then
    return MailType.SecurityMail
  elseif self._newMailNum[MailType.GiftMail] ~= 0 then
    return MailType.GiftMail
  end
  return MailType.NoticeMail
end

-- Original source @MailServer.lua, lines 322-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetMailExpirationTime]
MailServer.GetMailExpirationTime = function(self, mailType, mailID)
  if self._allMails[mailType][mailID].expirationTime then
    return self._allMails[mailType][mailID].expirationTime
  end
  return 0
end

-- Original source @MailServer.lua, lines 331-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:AddMsgInfo]
MailServer.AddMsgInfo = function(self, inviteInfo)
  if #self._sortMail[MailType.MsgCenterMail] == self._msgMaxNum then
    local lastID = self._sortMail[MailType.MsgCenterMail][#self._sortMail[MailType.MsgCenterMail]]
    table.remove(self._sortMail[MailType.MsgCenterMail], self._msgMaxNum)
    self._allMails[MailType.MsgCenterMail][lastID] = nil
    local deleteId
    for playerId, msgId in pairs(self._playerId2MsgId) do
      if msgId == lastID then
        deleteId = playerId
      end
    end
    if deleteId then
      self._playerId2MsgId[deleteId] = nil
    end
  end
  self._allMails[MailType.MsgCenterMail][self._msgID] = {}
  self._allMails[MailType.MsgCenterMail][self._msgID].inviteInfo = inviteInfo
  self._allMails[MailType.MsgCenterMail][self._msgID].msgID = self._msgID
  local playerId = inviteInfo.inviter.player_id
  self._playerId2MsgId[playerId] = self._msgID
  table.insert(self._sortMail[MailType.MsgCenterMail], 1, self._msgID)
  self._msgID = self._msgID + 1
  self._mailNum[MailType.MsgCenterMail].curNum = #self._sortMail[MailType.MsgCenterMail]
  local newMsgNum = self._newMailNum[MailType.MsgCenterMail] + 1
  self._newMailNum[MailType.MsgCenterMail] = math.min(newMsgNum, 30)
  self.Events.evtReceiveNewMail:Invoke()
  self._bNeedSaveMsgCenter = true
  self:SaveMsgCenterToServer()
end

-- Original source @MailServer.lua, lines 364-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:RemoveMsgByID]
MailServer.RemoveMsgByID = function(self, msgID)
  for i, ID in pairs(self._sortMail[MailType.MsgCenterMail]) do
    if ID == msgID then
      table.remove(self._sortMail[MailType.MsgCenterMail], i)
      self._allMails[MailType.MsgCenterMail][msgID] = nil
      self._mailNum[MailType.MsgCenterMail].curNum = math.max(0, self._mailNum[MailType.MsgCenterMail].curNum - 1)
      self._bNeedSaveMsgCenter = true
      break
    end
  end
  self.Events.evtMailRedDotRefresh:Invoke()
end

-- Original source @MailServer.lua, lines 377-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ClearMsg]
MailServer.ClearMsg = function(self)
  self._allMails[MailType.MsgCenterMail] = {}
  self._sortMail[MailType.MsgCenterMail] = {}
  self._mailNum[MailType.MsgCenterMail].curNum = 0
  self._newMailNum[MailType.MsgCenterMail] = 0
  self._msgID = 1
  self._bNeedSaveMsgCenter = true
  self.Events.evtMailRedDotRefresh:Invoke()
end

-- Original source @MailServer.lua, lines 389-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:SaveMsgCenterToServer]
MailServer.SaveMsgCenterToServer = function(self)
  if not self._bNeedSaveMsgCenter then
    return
  else
    self._bNeedSaveMsgCenter = false
  end
  local inviteList = {}
  for _, msginfo in pairs(self._allMails[MailType.MsgCenterMail]) do
    if not msginfo.inviteInfo.GM then
      table.insert(inviteList, msginfo.inviteInfo)
    end
  end
  local req = pb.CSTeamSaveInviteListReq:New()
  req.invite_list = inviteList
  req:Request()
end

-- Original source @MailServer.lua, lines 409-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ReSortMsg]
MailServer.ReSortMsg = function(self)
  local function f(a, b)
    local inviteInfoA = self._allMails[MailType.MsgCenterMail][a].inviteInfo
    
    local inviteInfoB = self._allMails[MailType.MsgCenterMail][b].inviteInfo
    if inviteInfoA.state & 1 == 0 and inviteInfoB.state & 1 ~= 0 then
      return false
    end
    if inviteInfoA.state & 1 ~= 0 and inviteInfoB.state & 1 == 0 then
      return true
    end
    if inviteInfoA.flag == inviteInfoB.flag then
      return inviteInfoA.invite_time > inviteInfoB.invite_time
    else
      return inviteInfoA.flag > inviteInfoB.flag
    end
  end

  table.sort(self._sortMail[MailType.MsgCenterMail], f)
end

-- Original source @MailServer.lua, lines 428-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ReleaseMsgNew]
MailServer.ReleaseMsgNew = function(self, msgID)
  if self._allMails[MailType.MsgCenterMail][msgID] then
    self._allMails[MailType.MsgCenterMail][msgID].inviteInfo.flag = 0
    self._bNeedSaveMsgCenter = true
  end
end

-- Original source @MailServer.lua, lines 435-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ReadFriendMail]
MailServer.ReadFriendMail = function(self, mailID)
  local function onCSMailOptionRes(res)
    if res and res.result == 0 then
      if self._allMails[MailType.FriendMail][mailID] then
        self._allMails[MailType.FriendMail][mailID].readState = true
      end
      self:NewMailNumRefresh(MailType.FriendMail, 1)
    end
  end

  local req = pb.CSMailReadReq:New()
  req.type = MailType.FriendMail
  req.mail_id = mailID
  req:Request(onCSMailOptionRes)
end

-- Original source @MailServer.lua, lines 458-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:_RefreshData]
MailServer.RefreshData = function(self, mailType, option, mailList)
  if option == MailOption.DeleteAll then
    for _, mailUpdateInfo in pairs(mailList) do
      local mailID = mailUpdateInfo.MailID
      self._allMails[mailType][mailID] = nil
    end
    self:_FixSortMial(mailType)
    self._mailNum[mailType].curNum = math.max(0, self._mailNum[mailType].curNum - #mailList)
    self.Events.evtMailOperation:Invoke(MailOption.DeleteAll, mailList)
  elseif option == MailOption.ReadAll then
    for _, mailUpdateInfo in pairs(mailList) do
      local mailID = mailUpdateInfo.MailID
      if self._allMails[mailType][mailID] then
        self._allMails[mailType][mailID].state.readState = true
        if mailUpdateInfo.ExpirationTime then
          self._allMails[mailType][mailID].expirationTime = mailUpdateInfo.ExpirationTime
        end
      end
    end
    self.Events.evtMailOperation:Invoke(MailOption.ReadAll, mailList)
  elseif option == MailOption.ReceiveAll then
    for _, mailUpdateInfo in pairs(mailList) do
      local mailID = mailUpdateInfo.MailID
      if self._allMails[mailType][mailID] then
        self._allMails[mailType][mailID].state.receiveState = true
        self._allMails[mailType][mailID].state.readState = true
        if mailUpdateInfo.ExpirationTime then
          self._allMails[mailType][mailID].expirationTime = mailUpdateInfo.ExpirationTime
        end
      end
    end
    self.Events.evtMailOperation:Invoke(MailOption.ReceiveAll, mailList)
    self._mailBtnState[mailType].receiveAll = math.max(0, self._mailBtnState[mailType].receiveAll - #mailList)
  end
  if option ~= MailOption.DeleteAll then
    self.Events.evtMailRedDotRefresh:Invoke()
  end
  self.Events.evtReceiveBtnStateChange:Invoke()
end

-- Original source @MailServer.lua, lines 507-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:_FixSortMial]
MailServer.FixSortMial = function(self, mailType)
  local length = #self._sortMail[mailType]
  local deleteKeys = {}
  for key = length, 1, -1 do
    local MailID = self._sortMail[mailType][key]
    if not self._allMails[mailType][MailID] then
      table.insert(deleteKeys, key)
    end
  end
  for _, key in ipairs(deleteKeys) do
    table.remove(self._sortMail[mailType], key)
  end
end

-- Original source @MailServer.lua, lines 522-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:IsMailListEmpty]
MailServer.IsMailListEmpty = function(self, mailType)
  local empty = false
  if table.isempty(self._allMails[mailType]) then
    empty = true
  end
  return empty
end

-- Original source @MailServer.lua, lines 530-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetMailInfo]
MailServer.GetMailInfo = function(self, mailType, mailID)
  return self._allMails[mailType][mailID]
end

-- Original source @MailServer.lua, lines 534-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetAllUnReceiveMail]
MailServer.GetAllUnReceiveMail = function(self, mailType)
  self._allUnReceiveMails[mailType] = {}
  for index = 1, #self._sortMail[mailType] do
    local mail = self._allMails[mailType][self._sortMail[mailType][index]]
    if mail.state.receiveState == false then
      table.insert(self._allUnReceiveMails[mailType], mail)
    end
  end
  return self._allUnReceiveMails[mailType]
end

-- Original source @MailServer.lua, lines 550-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:FetchServerData]
MailServer.FetchServerData = function(self)
  loginfo("horis MailServer:FetchServerData()")
  self:FetchMailTips()
end

-- Original source @MailServer.lua, lines 556-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:FetchMailTips]
MailServer.FetchMailTips = function(self)
  local function onMailGetBaseInfoRes(res)
    if not res or res.result ~= 0 then
      return
    end
    self._newMailNum[MailType.NoticeMail] = 0
    self._newMailNum[MailType.SystemMail] = 0
    self._newMailNum[MailType.DealMail] = 0
    self._newMailNum[MailType.SecurityMail] = 0
    for _, UnreadInfo in pairs(res.UnreadList or {}) do
      self._newMailNum[UnreadInfo.Type] = UnreadInfo.UnreadNum
    end
    self.Events.evtMailRedDotRefresh:Invoke()
    self.Events.evtReceiveNewMail:Invoke()
  end

  local req = pb.CSMailGetBaseInfoReq:New()
  req:Request(onMailGetBaseInfoRes, {bEnableHighFrequency = true})
end

-- Original source @MailServer.lua, lines 583-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetNewMailTotalNum]
MailServer.GetNewMailTotalNum = function(self)
  local total = 0
  for _, num in pairs(self._newMailNum) do
    total = total + num
  end
  return total
end

-- Original source @MailServer.lua, lines 592-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetAllTypeNewMail]
MailServer.GetAllTypeNewMail = function(self)
  return self._newMailNum
end

-- Original source @MailServer.lua, lines 597-600.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:_OnCSMailNewMailNtf]
MailServer.OnCSMailNewMailNtf = function(self, ntf)
  self._newMailNum[ntf.Type] = ntf.NewMailNum
  self.Events.evtReceiveNewMail:Invoke()
end

-- Original source @MailServer.lua, lines 603-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:NewMailNumRefresh]
MailServer.NewMailNumRefresh = function(self, mailType, n)
  self._newMailNum[mailType] = math.max(0, self._newMailNum[mailType] - n)
  self.Events.evtLocalNewMailNumRefresh:Invoke(mailType)
end

-- Original source @MailServer.lua, lines 611-634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:OpenMail]
MailServer.OpenMail = function(self, mailID, mailType, fCallBack)
  if not self._allMails[mailType][mailID].state.readState then
    local function onCSMailReadRes(res)
      if not res or res.result ~= 0 then
        return
      end
      self._allMails[mailType][mailID].state.readState = true
      self._allMails[mailType][mailID].expirationTime = res.update_info.ExpirationTime
      self:NewMailNumRefresh(mailType, 1)
      fCallBack(self._allMails[mailType][mailID])
    end
    
    local req = pb.CSMailReadReq:New()
    req.type = mailType
    req.mail_id = mailID
    req:Request(onCSMailReadRes, {bEnableHighFrequency = true})
  else
    fCallBack(self._allMails[mailType][mailID])
  end
end

-- Original source @MailServer.lua, lines 637-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:DeleteMail]
MailServer.DeleteMail = function(self, mailID, mailType, fCallBack)
  local function onCSMailDeleteRes(res)
    if res and res.result == 0 then
      self._allMails[mailType][mailID] = nil
      
      self._mailNum[mailType].curNum = math.max(0, self._mailNum[mailType].curNum - 1)
      self:_FixSortMial(mailType)
      self.Events.evtMailOperation:Invoke(MailOption.DeleteMail, self._allMails)
      fCallBack()
    end
  end

  local req = pb.CSMailDeleteReq:New()
  req.type = mailType
  req.mail_id = mailID
  req:Request(onCSMailDeleteRes)
end

-- Original source @MailServer.lua, lines 656-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ReceiveMail]
MailServer.ReceiveMail = function(self, mailID, attachments, mailType, fCallBack)
  local function onCSMailReceiveRes(res)
    if res and (res.result == 0 or res.result == Err.DepositSpaceNotEnough or res.result == Err.DepositCurrencyOverFlow) then
      if not table.isempty(res.update_info) then
        if res.update_info.ExpirationTime then
          self._allMails[mailType][mailID].expirationTime = res.update_info.ExpirationTime
        end
        self._allMails[mailType][mailID].state.receiveState = true
        for _, attachment in ipairs(res.mail_attachments) do
          self._allMails[mailType][mailID].mail_attachments[attachment.index + 1].prop_info.num = self._allMails[mailType][mailID].mail_attachments[attachment.index + 1].prop_info.num - attachment.prop_info.num
        end
        for _, attachment in ipairs(self._allMails[mailType][mailID].mail_attachments) do
          if 0 < attachment.prop_info.num then
            self._allMails[mailType][mailID].state.receiveState = false
          end
        end
        if self._allMails[mailType][mailID].state.receiveState then
          self._mailBtnState[mailType].receiveAll = self._mailBtnState[mailType].receiveAll - 1
        end
        fCallBack(self._allMails[mailType][mailID].expirationTime, res.mail_attachments, res.data_change)
        self.Events.evtReceiveBtnStateChange:Invoke()
        self.Events.evtMailOperation:Invoke(MailOption.ReceiveMail, mailID)
      end
      if res.result == Err.DepositSpaceNotEnough then
        if table.isempty(res.mail_attachments) then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MailInventoryIsFull)
        else
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MailFullDepositReceivePart)
        end
      end
      if res.result == Err.DepositCurrencyOverFlow then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.DepositCurrencyOverFlow)
      end
    else
      if res and res.result == Err.DepositAddPropInvalid then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.depositAddPropInvalid)
        return
      end
      if res and res.result == Err.MailAttachmentVersionInvalid then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AttachmentInvalid)
        return
      end
      Facade.ProtoManager:ManuelHandleErrCode(res)
    end
  end

  local mailInfo = {}
  mailInfo.mail_id = mailID
  mailInfo.attachments = attachments
  local mail_info = mailInfo
  local req = pb.CSMailReceiveReq:New()
  req.type = mailType
  req.mail_info = mail_info
  self.Events.evtEnableRewardNTFCall:Invoke("Hero", false)
  req:Request(onCSMailReceiveRes, {bShowErrTip = false})
end

-- Original source @MailServer.lua, lines 723-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ReadAllMail]
MailServer.ReadAllMail = function(self, mailType, fCallBack)
  local function onCSMailReadAllRes(res)
    if res and res.result == 0 then
      self:FetchMailTips()
      
      self:_RefreshData(mailType, MailOption.ReadAll, res.update_infos)
      fCallBack(res)
      self.Events.evtMailOperation:Invoke(MailOption.ReadAll, mailID)
    end
  end

  local req = pb.CSMailReadAllReq:New()
  req.type = mailType
  req:Request(onCSMailReadAllRes)
end

-- Original source @MailServer.lua, lines 743-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ReceiveAllMailByEach]
MailServer.ReceiveAllMailByEach = function(self, allAttachments, mailType, fCallBack, unReceivedMails, index)
  local function onCSMailReceiveBatchRes(res)
    if res and res.result == 0 then
      for i = 1, #res.result_list do
        local mailID = res.result_list[i].update_info.MailID
        
        self:ReceiveCallbackFun(res.result_list[i], mailType, mailID, fCallBack, index)
        local result = res.result_list[i].result
        if result ~= 0 and result ~= Err.DepositCurrencyOverFlow and result ~= Err.DepositAddPropInvalid and result ~= Err.MailAttachmentVersionInvalid then
          return
        end
        index = index + 1
        if result == Err.DepositCurrencyOverFlow then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.DepositCurrencyOverFlow)
        end
        if result == Err.DepositCurrencyOverFlow then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.DepositCurrencyOverFlow)
        end
        if res and res.result == Err.MailAttachmentVersionInvalid then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.AttachmentInvalid)
          return
        end
      end
      self:ReceiveAllMailByEach(allAttachments, mailType, fCallBack, unReceivedMails, index)
    else
      self.Events.evtReceiveFailed:Invoke()
    end
  end

  if index > #unReceivedMails then
    return
  end
  local mailInfos = {}
  for i = index, index + 2 do
    if i > #unReceivedMails then
      return
    end
    local mailInfo = {}
    mailInfo.mail_id = unReceivedMails[i].MailID
    mailInfo.attachments = allAttachments[i]
    table.insert(mailInfos, mailInfo)
    if #mailInfos == 3 or i == #unReceivedMails then
      local req = pb.CSMailReceiveBatchReq:New()
      req.type = mailType
      req.mail_infos = mailInfos
      req:Request(onCSMailReceiveBatchRes, {bShowErrTip = false, bEnableHighFrequency = true})
    end
  end
end

-- Original source @MailServer.lua, lines 801-840.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:ReceiveCallbackFun]
MailServer.ReceiveCallbackFun = function(self, res, mailType, mailID, fCallBack, index)
  if res and (res.result == 0 or res.result == Err.DepositSpaceNotEnough or res.result == Err.DepositCurrencyOverFlow or res.result == Err.DepositAddPropInvalid or res.result == Err.MailAttachmentVersionInvalid) then
    if not table.isempty(res.update_info) and res.result == 0 then
      if not self._allMails[mailType][mailID] then
        logerror("mailID Is invalid")
        return
      end
      loginfo("ReceiveCallbackFun", self._allMails[mailType], self._allMails[mailType][mailID], self._allMails[mailType][mailID].state)
      self._allMails[mailType][mailID].state.readState = true
      if res.update_info.ExpirationTime then
        self._allMails[mailType][mailID].expirationTime = res.update_info.ExpirationTime
      end
      self._allMails[mailType][mailID].state.receiveState = true
      for _, attachment in ipairs(res.mail_attachments) do
        self._allMails[mailType][mailID].mail_attachments[attachment.index + 1].prop_info.num = self._allMails[mailType][mailID].mail_attachments[attachment.index + 1].prop_info.num - attachment.prop_info.num
      end
      if self._allMails[mailType][mailID].state.receiveState then
        self._mailBtnState[mailType].receiveAll = self._mailBtnState[mailType].receiveAll - 1
      end
      fCallBack(self._allMails[mailType][mailID], res, index)
      self.Events.evtReceiveBtnStateChange:Invoke()
      self.Events.evtMailOperation:Invoke(MailOption.ReceiveMail)
      self:NewMailNumRefresh(mailType, 1)
      if res.result == Err.DepositCurrencyOverFlow then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.DepositCurrencyOverFlow)
      end
    else
      fCallBack(self._allMails[mailType][mailID], res, index)
    end
    if res.result == Err.DepositSpaceNotEnough then
      return
    end
  else
    Facade.ProtoManager:ManuelHandleErrCode(res)
    fCallBack(self._allMails[mailType][mailID], res, index)
  end
end

-- Original source @MailServer.lua, lines 846-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:DeleteAllMail]
MailServer.DeleteAllMail = function(self, mailType)
  local function onCSMailDeleteAllRes(res)
    if res and res.result == 0 then
      self:_RefreshData(mailType, MailOption.DeleteAll, res.update_infos)
      
      local bDeleteMail = not table.isempty(res.update_infos)
      self.Events.evtDeleteAllMail:Invoke(bDeleteMail, mailType)
      self.Events.evtMailOperation:Invoke(MailOption.DeleteAll, mailID)
    end
  end

  local req = pb.CSMailDeleteAllReq:New()
  req.type = mailType
  req:Request(onCSMailDeleteAllRes)
end

-- Original source @MailServer.lua, lines 863-881.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:UpdateMsgCenterPlayerState]
MailServer.UpdateMsgCenterPlayerState = function(self, fCallBack)
  local idList = table.getkeys(self._playerId2MsgId)

  local function fUpdateState(newStateList)
    for _, playerInfo in pairs(newStateList) do
      for _, MsgInfo in pairs(self._allMails[MailType.MsgCenterMail]) do
        if MsgInfo.inviteInfo.inviter.player_id == playerInfo.player_id then
          MsgInfo.inviteInfo.state = playerInfo.state
          MsgInfo.inviteInfo.mode = playerInfo.mode_info
          MsgInfo.inviteInfo.modes = playerInfo.mode_info_array
        end
      end
    end
    self:ReSortMsg()
    if fCallBack then
      fCallBack()
    end
  end

  Server.SocialServer:ReqPlayerState(idList, fUpdateState)
end

-- Original source @MailServer.lua, lines 883-892.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:UpdateXunYouVipStatus]
MailServer.UpdateXunYouVipStatus = function(self, configID)
  local req = pb.CSMailAddSystemMailReq:New()
  req.SystemMailCfgID = configID

  local function onCSMailAddSystemMailRes(res)
    if res and res.result == 0 then
      logerror("MailServer:UpdateXunYouVipStatus success")
    end
  end

  req:Request(onCSMailAddSystemMailRes)
end

-- Original source @MailServer.lua, lines 894-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.MailServer][string:GetMailNumWithCfgID]
MailServer.GetMailNumWithCfgID = function(self, mailtype, configID)
  local mails = self._allMails[mailtype]
  local MailNum = 0
  for _, mail in pairs(mails) do
    if mail.systemmail_cfg_id == configID and not mail.state.receiveState then
      MailNum = MailNum + 1
    end
  end
  return MailNum
end

return MailServer
