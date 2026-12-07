-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MailModule.Logic.MailOparetionLogic
-- Debug sources: @MailOparetionLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MailOparetionLogic = {}

-- Original source @MailOparetionLogic.lua, lines 12-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailOparetionLogic][string:OnReceiveAllGiftsClick]
MailOparetionLogic.OnReceiveAllGiftsClick = function(hasAttachment, mailType, bAuctionReceive)
  local bDepositCurrencyOverFlow = false
  local bDepositAddPropInvalid = false
  local subUnreceivedMails = {}
  local unReceivedMails = Server.MailServer:GetAllUnReceiveMail(mailType)
  if table.isempty(unReceivedMails) then
    return
  end
  table.sort(unReceivedMails, function(a, b)
    local sizeA = 0
    local sizeB = 0
    for _, attachment in ipairs(a.mail_attachments) do
      if not GameItem[attachment.prop_info.id] then
        Module.CommonTips:ShowSimpleTip(Module.Mail.Config.Loc.ItemIDError)
        return
      end
      sizeA = sizeA + GameItem[attachment.prop_info.id].Width * GameItem[attachment.prop_info.id].Length * attachment.origin_prop_num
    end
    for _, attachment in ipairs(b.mail_attachments) do
      if not GameItem[attachment.prop_info.id] then
        Module.CommonTips:ShowSimpleTip(Module.Mail.Config.Loc.ItemIDError)
        return
      end
      sizeB = sizeB + GameItem[attachment.prop_info.id].Width * GameItem[attachment.prop_info.id].Length * attachment.origin_prop_num
    end
    return sizeA < sizeB
  end)
  local attachmentIndexsTable = {}
  local itemList = {}

  local function onReceive(mailinfo, res, index)
    local mail_attachments = res.mail_attachments
    local data_change = res.data_change
    if res.result == 0 then
      MailOparetionLogic.InsertItem2List(data_change, itemList)
    elseif res.result ~= Err.DepositCurrencyOverFlow and res.result ~= Err.DepositAddPropInvalid then
      Module.Mail.Config.evtMailDetailPanelRefresh:Invoke()
      Module.Reward:OpenRewardPanel(Module.Mail.Config.Loc.rewardPanelTitle, nil, itemList)
      Module.Mail.Config.evtReceivedAll:Invoke()
      if res.result == Err.DepositSpaceNotEnough then
        if not table.isempty(mail_attachments) then
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MailFullDepositReceivePart)
        else
          LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.MailInventoryIsFull)
        end
      end
      if bAuctionReceive then
        Module.Mail.Config.evtAuctionReceivedFin:Invoke()
      end
      return
    end
    if res.result == Err.DepositCurrencyOverFlow then
      bDepositCurrencyOverFlow = true
    end
    if res.result == Err.DepositAddPropInvalid then
      bDepositAddPropInvalid = true
    end
    if index == #subUnreceivedMails then
      if bAuctionReceive then
        Module.Mail.Config.evtAuctionReceivedFin:Invoke()
      end
      Module.Mail.Config.evtMailDetailPanelRefresh:Invoke()
      Module.Mail.Config.evtReceivedAll:Invoke()
      if bDepositCurrencyOverFlow then
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.DepositCurrencyOverFlow)
      end
      if bDepositAddPropInvalid then
        Module.CommonTips:ShowSimpleTip(Module.Mail.Config.Loc.depositAddPropInvalid)
      end
      Module.Reward:OpenRewardPanel(Module.Mail.Config.Loc.rewardPanelTitle, nil, itemList)
    end
  end

  local allAttachments = {}
  local bEquipmentTipOverFlow = false
  local totalTipNums = {}
  for _, unReceivedMail in ipairs(unReceivedMails) do
    if bAuctionReceive and not unReceivedMail.systemmail_cfg_id == 2 then
      return
    end
    local attachments = {}
    bEquipmentTipOverFlow = MailOparetionLogic.HasEquipmentTipInList_V2(unReceivedMail.mail_attachments, totalTipNums)
    for _, info in ipairs(unReceivedMail.mail_attachments) do
      if info.prop_info.num > 0 then
        local attachment = {
          index = info.index,
          prop_id = info.prop_info.id,
          num = info.prop_info.num
        }
        table.insert(attachments, attachment)
      end
    end
    if bEquipmentTipOverFlow then
      Module.CommonTips:ShowConfirmWindow(Module.ArmedForce.Config.Loc.ConfirmResolveTip, function()
        table.insert(allAttachments, attachments)
        table.insert(subUnreceivedMails, unReceivedMail)
        Server.MailServer:ReceiveAllMailByEach(allAttachments, mailType, onReceive, subUnreceivedMails, 1)
        Module.Mail.Config.evtMailReceivingAll:Invoke(mailType)
      end)
      return
    end
    table.insert(subUnreceivedMails, unReceivedMail)
    table.insert(allAttachments, attachments)
  end
  Server.MailServer:ReceiveAllMailByEach(allAttachments, mailType, onReceive, unReceivedMails, 1)
  Module.Mail.Config.evtMailReceivingAll:Invoke(mailType)
end

-- Original source @MailOparetionLogic.lua, lines 145-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailOparetionLogic][string:OnDeleteAllMailsClick]
MailOparetionLogic.OnDeleteAllMailsClick = function(mailType)
  local content = Module.Mail.Config.Loc.deleteAllNoticeMail
  if mailType == MailType.SystemMail then
    content = Module.Mail.Config.Loc.deleteAllSystemMail
  end
  local fCallbackIns = CreateCallBack(Server.MailServer.DeleteAllMail, Server.MailServer, mailType)
  Module.CommonTips:ShowConfirmWindow(content, fCallbackIns)
end

-- Original source @MailOparetionLogic.lua, lines 156-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailOparetionLogic][string:ShowRewardPanel]
MailOparetionLogic.ShowRewardPanel = function(itemList)
  local rewardList = {}
  for _, itemInfo in pairs(itemList) do
    local item = ItemBase:New(itemInfo.itemID, itemInfo.num)
    table.insert(rewardList, item)
  end
  Module.Reward:OpenRewardPanel(Module.Mail.Config.Loc.rewardPanelTitle, nil, rewardList)
end

-- Original source @MailOparetionLogic.lua, lines 165-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailOparetionLogic][string:InsertItem2List]
MailOparetionLogic.InsertItem2List = function(data_change, itemList)
  if data_change.prop_changes ~= nil then
    for _, change in pairs(data_change.prop_changes) do
      if (change.change_type == PropChangeType.Add or change.change_type == PropChangeType.Modify) and change.prop then
        table.insert(itemList, ItemBase:NewIns(change.prop.id, change.prop.num))
        itemList[#itemList]:SetRawPropInfo(change.prop)
      end
    end
  end
  for _, change in pairs(data_change.currency_changes) do
    if change.delta and change.currency_id then
      table.insert(itemList, ItemBase:NewIns(change.currency_id, change.delta))
      itemList[#itemList].src_id = change.src_id
    end
  end
end

-- Original source @MailOparetionLogic.lua, lines 185-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailOparetionLogic][string:HasEquipmentTipInList]
MailOparetionLogic.HasEquipmentTipInList = function(mail_attachments)
  for _, item in pairs(mail_attachments) do
    if string.sub(item.prop_info.id, 1, 4) == "3233" then
      return true
    end
  end
  return false
end

-- Original source @MailOparetionLogic.lua, lines 194-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MailModule.Logic.MailOparetionLogic][string:HasEquipmentTipInList_V2]
MailOparetionLogic.HasEquipmentTipInList_V2 = function(mail_attachments, totalTipNums)
  for _, item in pairs(mail_attachments) do
    if string.sub(item.prop_info.id, 1, 4) == "3233" then
      local rentalVoucherNum = Server.CollectionServer:GetCollectionItemsNumById(item.prop_info.id)
      if not totalTipNums[item.prop_info.id] then
        totalTipNums[item.prop_info.id] = rentalVoucherNum
      end
      totalTipNums[item.prop_info.id] = totalTipNums[item.prop_info.id] + item.prop_info.num
      local maxNum = ItemConfigTool.GetMaxStacksNumById(item.prop_info.id)
      if maxNum < totalTipNums[item.prop_info.id] then
        return true
      end
    end
  end
  return false
end

return MailOparetionLogic
