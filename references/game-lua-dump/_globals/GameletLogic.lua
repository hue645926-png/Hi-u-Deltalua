-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GameletLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameletLogic = {}

-- Original source @GameletLogic.lua, lines 7-9.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:log>
GameletLogic.log = function(...)
  logerror("[GameletLogic]", ...)
end

-- Original source @GameletLogic.lua, lines 47-49.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetLanguage>
GameletLogic.GetLanguage = function()
  return LocalizeTool.GetCurrentCulture()
end

-- Original source @GameletLogic.lua, lines 66-75.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShowEntrance>
GameletLogic.PandoraShowEntrance = function(proto)
  Module.Gamelet.Field:AddActiveApp(proto.appId, proto)
  Module.Gamelet.Config.evtPandoraShowEntrance:Invoke(proto)
end

-- Original source @GameletLogic.lua, lines 78-90.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShowRedpoint>
GameletLogic.PandoraShowRedpoint = function(proto)
  logerror("PandoraShowRedpoint", proto)
  if proto then
    local bRed = proto.content == "1"
    logerror("PandoraShowRedpoint app", proto.appId, "red", bRed)
    if bRed then
      Module.Gamelet.Field:AddAppIDRedDot(proto.appId)
    else
      Module.Gamelet.Field:DelAppIDRedDot(proto.appId)
    end
  end
  Module.Gamelet.Config.evtPandoraShowRedpoint:Invoke(proto)
end

-- Original source @GameletLogic.lua, lines 93-96.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShowTextTip>
GameletLogic.PandoraShowTextTip = function(proto)
  local msg = proto.content
  Module.CommonTips:ShowSimpleTip(msg)
end

-- Original source @GameletLogic.lua, lines 99-106.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShowLoading>
GameletLogic.PandoraShowLoading = function(proto)
  local bShow = tonumber(proto.content) == 1
  if bShow then
    Module.Preparation:ShowLoadingUI()
  else
    Module.Preparation:CloseLoadingUI()
  end
end

-- Original source @GameletLogic.lua, lines 109-134.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShowReceivedItem>
GameletLogic.PandoraShowReceivedItem = function(proto)
  local itemListStr = proto.content
  local tip = proto.tip
  local item_data = string.split(itemListStr, ",")
  local itemList = {}
  if not item_data then
    log("道具格式错误" .. itemListStr)
    return
  end
  local char_split = "|"
  for _, itemStr in pairs(item_data) do
    if not string.isempty(itemStr) then
      local tItem = string.split(itemStr, char_split)
      if not table.isempty(tItem) then
        local itemId = tonumber(tItem[1])
        local itemNum = tonumber(tItem[2])
        if 0 < itemNum then
          local item = ItemBase:New(itemId, itemNum)
          table.insert(itemList, item)
        end
      end
    end
  end
  Module.Reward:OpenRewardPanel(Module.Store.Config.Loc.GetItemWindow, tip, itemList)
end

-- Original source @GameletLogic.lua, lines 137-147.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraOpenUrl>
GameletLogic.PandoraOpenUrl = function(proto)
  local url = proto.content
  local screenType = proto.screenType
  local isFullScreen = proto.isFullScreen
  local isUseURLEncode = proto.isUseURLEncode
  local extraJson = proto.extraJson
  local isBrowser = proto.isBrowser
  local webBrowserData = proto.webBrowserData
  Module.GCloudSDK:OpenUrl(url, screenType, isFullScreen, isUseURLEncode, extraJson, isBrowser, webBrowserData)
end

-- Original source @GameletLogic.lua, lines 150-158.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraGoSystem>
GameletLogic.PandoraGoSystem = function(proto)
  local jumpID = tonumber(proto.jumpID)
  local args = proto.args
  local arr
  if not string.isempty(args) then
    arr = string.split(args, ",")
  end
  Module.Jump:JumpByID(jumpID, arr)
end

-- Original source @GameletLogic.lua, lines 161-184.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraGoPandora>
GameletLogic.PandoraGoPandora = function(proto)
  if proto.targetAppType == nil then
    proto.targetAppType = 1
  end
  if proto.targetAppOpenArgs == nil then
    proto.targetAppOpenArgs = ""
  end
  local parent
  if not string.isempty(proto.parent) then
    parent = proto.parent
  end
  if proto.targetAppType == 1 then
    Module.Gamelet:ShowGameletStackNoCB(proto.targetAppId, proto.targetAppOpenArgs, parent)
  elseif proto.targetAppType == 2 then
    Module.Gamelet:ShowGameletStackCB(proto.targetAppId, proto.targetAppOpenArgs, parent)
  elseif proto.targetAppType == 3 then
    Module.Gamelet:ShowGameletStackCBStoreHR(proto.targetAppId, proto.targetAppOpenArgs, parent)
  elseif proto.targetAppType == -1 then
    Module.Gamelet:OpenApp(proto.targetAppId, proto.targetAppOpenArgs)
  end
end

-- Original source @GameletLogic.lua, lines 187-224.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraGetUserInfo>
GameletLogic.PandoraGetUserInfo = function(proto)
  local playerListCount = #proto.playerIDList
  local playerNowCount = 0
  local info = {}
  local playerID = ULuautils.GetUInt64StrToInt64(proto.playerIDList[1])
  local playerIDStr = proto.playerIDList[1]

  local function fCallback(res)
    table.insert(info, {
      playerID = playerIDStr,
      name = res.nick_name,
      avatar = res.pic_url
    })
    playerNowCount = playerNowCount + 1
    if playerListCount == playerNowCount then
      local json_info = {
        type = "getUserInfoResult",
        appId = proto.appId,
        info = info
      }
      local json_args = Json.encode(json_info)
      GameletLogic.SendMessageToApp(proto.appId, json_args)
    else
      playerID = ULuautils.GetUInt64StrToInt64(proto.playerIDList[playerNowCount + 1])
      playerIDStr = proto.playerIDList[playerNowCount + 1]
      Timer.DelayCall(1, function()
        Server.AccountServer:ReqGetPlayerProfile(playerID, fCallback)
      end)
    end
  end

  Server.AccountServer:ReqGetPlayerProfile(playerID, fCallback)
end

-- Original source @GameletLogic.lua, lines 226-235.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraSendMessage>.<upvalue:AppendAppIDToJson>
GameletLogic.AppendAppIDToJson = function(sJson, sAppID, type)
  local tb = Json.decode(sJson)
  if tb == nil then
    return "{}"
  end
  tb.DFMAppID = sAppID
  tb.DFMType = type
  local rt = Json.encode(tb)
  return rt
end

-- Original source @GameletLogic.lua, lines 237-240.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraSendMessage>.<upvalue:GetChannel>
GameletLogic.GetChannel = function()
  local channelId = Server.SDKInfoServer:GetChannel()
  return Module.Share.Config.EChannelMapShareChannelStr[channelId]
end

-- Original source @GameletLogic.lua, lines 243-255.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraSendMessage>
GameletLogic.PandoraSendMessage = function(proto)
  local appId = proto.appId
  LastShareAppID = proto.appId
  LastShareType = "sendMessageResult"
  local extraJson = ""
  if proto.extraParam and proto.extraParam ~= "" then
    extraJson = AppendAppIDToJson(proto.extraJson, appId, "sendMessageResult")
  end
  UGameFriend.SendMessageLua(GetChannel(), tonumber(tostring(proto.friendReqType)), proto.user, proto.title, proto.desc, proto.link, proto.thumbPath, proto.mediaPath, extraJson)
end

-- Original source @GameletLogic.lua, lines 258-270.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShare>
GameletLogic.PandoraShare = function(proto)
  local appId = proto.appId
  LastShareAppID = proto.appId
  LastShareType = "shareResult"
  local extraJson = ""
  if proto.extraParam and proto.extraParam ~= "" then
    extraJson = AppendAppIDToJson(proto.extraJson, appId, "shareResult")
  end
  UGameFriend.ShareLua(GetChannel(), tonumber(tostring(proto.friendReqType)), proto.user, proto.title, proto.desc, proto.link, proto.thumbPath, proto.mediaPath, extraJson, "")
end

-- Original source @GameletLogic.lua, lines 273-283.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShareArkMessageToQQInSilence>
GameletLogic.PandoraShareArkMessageToQQInSilence = function(proto)
  local appId = proto.appId
  local json_info = {
    type = "shareArkMessageToQQInSilenceResult",
    content = "use pandoraSendMessage"
  }
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(appId, json_args)
end

-- Original source @GameletLogic.lua, lines 285-289.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraActCenterReady>
GameletLogic.PandoraActCenterReady = function(proto)
  local appId = proto.appId
  Module.Gamelet.Field:AddActivityAppTable(appId, proto)
  Module.Gamelet.Config.evtPandoraActCenterReady:Invoke(proto)
end

-- Original source @GameletLogic.lua, lines 291-294.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraCopy2Clipboard>
GameletLogic.PandoraCopy2Clipboard = function(proto)
  ULuaExtension.RoleInfoCopy2Clipboard(proto.content)
  Module.CommonTips:ShowSimpleTip(Module.Activity.Config.Loc.CopySuccessTips)
end

-- Original source @GameletLogic.lua, lines 296-313.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShowItemTip>
GameletLogic.PandoraShowItemTip = function(proto)
  local args = proto.content
  local arr = string.split(args, ",")
  local ID = tonumber(arr[1])
  local width = tonumber(arr[2])
  local height = tonumber(arr[3])
  local left = tonumber(arr[4])
  local top = tonumber(arr[5])
  local right = tonumber(arr[6])
  local bottom = tonumber(arr[7])
  local item = ItemBase:New(ID, 1)

  local function fOnLoadCallback(detailIns)
    detailIns:UpdateDetailViewPositionByWidgetInfo(width, height, left, top)
  end

  Module.ItemDetail:OpenItemDetailPanel(item, nil, nil, false, nil, nil, fOnLoadCallback)
end

-- Original source @GameletLogic.lua, lines 315-345.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraShowSpecialReward>
GameletLogic.PandoraShowSpecialReward = function(proto)
  local args = proto.content
  local arr = string.split(args, ",")
  local tItemList = {}
  for index, reward in pairs(arr) do
    local tID2Count = string.split(reward, "|")
    local id = tonumber(tID2Count[1])
    local count = tonumber(tID2Count[2])
    if id and count then
      local item = ItemBase:New(id, count)
      if item.itemMainType == EItemType.WeaponSkin then
        local itemWeapon
        itemWeapon = Server.CollectionServer:GetWeaponSkinIfExists(id)
        if itemWeapon == nil then
          local propInfo = {
            id = id,
            gid = 0,
            num = count
          }
          itemWeapon = ItemHelperTool.CreateItemByPropInfo(propInfo)
        end
        table.insert(tItemList, itemWeapon)
      else
        table.insert(tItemList, item)
      end
    end
  end
  Module.Reward:OpenSpecialRewardPanel(tItemList)
end

-- Original source @GameletLogic.lua, lines 347-375.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:PandoraActivityWheelBanArea>
GameletLogic.PandoraActivityWheelBanArea = function(proto)
  local tAreaList = {}
  local arr = string.split(proto.area, ",")
  for index, area in pairs(arr) do
    local tArea = {}
    local tArgs = string.split(area, "|")
    if tArgs[1] then
      tArea.left = tonumber(tArgs[1])
    end
    if tArgs[2] then
      tArea.top = tonumber(tArgs[2])
    end
    if tArgs[3] then
      tArea.width = tonumber(tArgs[3])
    end
    if tArgs[4] then
      tArea.height = tonumber(tArgs[4])
    end
    if tArgs[1] and tArgs[3] then
      tArea.right = tonumber(tArgs[1]) + tonumber(tArgs[3])
    end
    if tArgs[2] and tArgs[4] then
      tArea.bottom = tonumber(tArgs[2]) + tonumber(tArgs[4])
    end
    table.insert(tAreaList, tArea)
  end
  Module.Gamelet.Field:SetActivityAppWheelBanArea(proto.appId, tAreaList)
end

-- Original source @GameletLogic.lua, lines 377-379.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraShowPlayerInfo>
GameletLogic.pandoraShowPlayerInfo = function(proto)
  Module.RoleInfo:ShowMainPanel(ULuautils.GetUInt64StrToInt64(proto.playerID))
end

-- Original source @GameletLogic.lua, lines 381-393.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraTaskFinishStatus>
GameletLogic.pandoraTaskFinishStatus = function(proto)
  logerror("pandoraTaskFinishStatus", proto)
  if proto then
    local bCond = tostring(proto.isTaskFinish) == "1"
    logerror("pandoraTaskFinishStatus app", proto.appId, "bCond", bCond)
    if bCond then
      Module.Gamelet.Field:AddAppIDTaskFinish(proto.appId)
    else
      Module.Gamelet.Field:DelAppIDTaskFinish(proto.appId)
    end
  end
  Module.Gamelet.Config.evtPandoraShowTaskFinish:Invoke(proto)
end

-- Original source @GameletLogic.lua, lines 395-402.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraAddFriend>
GameletLogic.pandoraAddFriend = function(proto)
  local playerID = ULuautils.GetUInt64StrToInt64(proto.playerID)
  if Module.Friend:CheckIsGameFriend(playerID) then
    logerror("[GameletLogic] pandoraAddFriend, player ", playerID, "not friend")
    return
  end
  Module.Friend:AddFriend(playerID, FriendApplySource.OtherApply)
end

-- Original source @GameletLogic.lua, lines 404-448.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraInviteTeam>
GameletLogic.pandoraInviteTeam = function(proto)
  local playerID = ULuautils.GetUInt64StrToInt64(proto.playerID)
  local playerInfo = {
    player_id = playerID,
    team_id = 0,
    member_num = 0,
    state = 0,
    mode_info = 0,
    nick_name = 0
  }

  local function fCallbackReqPlayerState(newStateList)
    for _, _playerInfo in pairs(newStateList) do
      local id = _playerInfo.player_id
      if id == playerID then
        playerInfo.team_id = _playerInfo.team_id
        playerInfo.member_num = _playerInfo.member_num
        playerInfo.state = _playerInfo.state
        playerInfo.mode_info = _playerInfo.mode_info
        local playerState = Module.Social:GetOnlinePlayerStateFromStateCode(playerInfo.state)
        if playerState == GlobalPlayerStateEnums.EPlayerState_Offline or playerInfo.team_id ~= 0 and playerInfo.team_id == Server.TeamServer:GetTeamID() then
          return
        end
        if Server.MatchServer:GetIsMatching() == true then
          Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.CannotInviteDuringMatching)
        else
          Module.Social:TeamInvite(playerInfo, TeamInviteSource.FromOther)
        end
      end
    end
  end

  local function fCallbackReqGetPlayerProfile(res)
    playerInfo.nick_name = res.nick_name
    local playerList = {playerID}
    Server.SocialServer:ReqPlayerState(playerList, fCallbackReqPlayerState)
  end

  Server.AccountServer:ReqGetPlayerProfile(playerID, fCallbackReqGetPlayerProfile)
end

-- Original source @GameletLogic.lua, lines 450-477.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:isUserInTeamReq>
GameletLogic.isUserInTeamReq = function(proto)
  local playerID = ULuautils.GetUInt64StrToInt64(proto.playerID)

  local function fCallback(newStateList)
    local inTeam = 0
    for _, playerInfo in pairs(newStateList) do
      local id = playerInfo.player_id
      if id == playerID and playerInfo.state & GlobalPlayerStateEnums.EPlayerState_InTeam ~= 0 then
        inTeam = 1
      end
    end
    local json_info = {
      type = "isUserInTeamRsp",
      appId = proto.appId,
      playerID = proto.playerID,
      isInTeam = inTeam
    }
    local json_args = Json.encode(json_info)
    GameletLogic.SendMessageToApp(proto.appId, json_args)
  end

  local playerList = {playerID}
  Server.SocialServer:ReqPlayerState(playerList, fCallback)
end

-- Original source @GameletLogic.lua, lines 479-496.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:isUserFriendReq>
GameletLogic.isUserFriendReq = function(proto)
  local iIsFriend = 0
  if Module.Friend:CheckIsGameFriend(ULuautils.GetUInt64StrToInt64(proto.playerID)) then
    iIsFriend = 1
  else
    iIsFriend = 0
  end
  local json_info = {
    type = "isUserFriendRsp",
    appId = proto.appId,
    playerID = proto.playerID,
    isFriend = iIsFriend
  }
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(proto.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 498-519.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:GetGameInfoReq>
GameletLogic.GetGameInfoReq = function(proto)
  local json_info = {
    type = "GetGameInfoRsp",
    appId = proto.appId,
    language = GetLanguage(),
    safeZoneX = DFMGameNotch:GetApplicationSafeZoneX(),
    mode = Server.ArmedForceServer:GetCurArmedForceMode(),
    nikeName = Server.RoleInfoServer.nickName or "",
    picUrl = Server.RoleInfoServer.picUrl,
    MPLevel = Server.RoleInfoServer.accountLevel,
    SOLLevel = Server.RoleInfoServer.seasonLevel
  }
  json_info.deviceName = Module.Gamelet.Field:GetDeviceName() or "Unknown"
  local SafeZone = Module.Gamelet.Field:GetDeviceSafeZone()
  if SafeZone then
    json_info.safeZone = SafeZone
  end
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(proto.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 521-532.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:GetFromClipboardReq>
GameletLogic.GetFromClipboardReq = function(proto)
  local content = ULuaExtension.GetFromClipboard()
  local json_info = {
    type = "GetFromClipboardRsp",
    appId = proto.appId,
    content = content
  }
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(proto.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 534-536.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraGoRecharge>
GameletLogic.pandoraGoRecharge = function(proto)
  Module.Store:ShowStoreRechargeMainPanle()
end

-- Original source @GameletLogic.lua, lines 538-578.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraGoPreview>
GameletLogic.pandoraGoPreview = function(proto)
  local itemID = proto.itemID
  if itemID == nil then
    return
  end
  local itemData = ItemBase:NewIns(itemID)
  if itemData == nil then
    logerror("GameletLogic pandoraGoWeaponPreview item", itemID, "itemData nil")
    return
  end
  if itemData.itemMainType == EItemType.WeaponSkin then
    local itemWeapon
    itemWeapon = Server.CollectionServer:GetWeaponSkinIfExists(itemID)
    if itemWeapon == nil then
      local propInfo = {
        id = itemID,
        gid = 0,
        num = 1
      }
      itemWeapon = ItemHelperTool.CreateItemByPropInfo(propInfo)
    end
    Module.Collection:ShowWeaponSkinDetailPage(itemWeapon)
  elseif itemData.itemMainType == EItemType.Adapter and itemData.itemSubType == ItemConfig.EAdapterItemType.Pendant then
    local itemHanging
    itemHanging = Server.CollectionServer:GetWeaponSkinIfExists(itemID)
    if itemHanging == nil then
      local propInfo = {
        id = itemID,
        gid = 0,
        num = 1
      }
      itemHanging = ItemHelperTool.CreateItemByPropInfo(propInfo)
    end
    Module.Collection:ShowHangingDetailPage(itemHanging)
  else
    logerror("GameletLogic pandoraGoWeaponPreview item", itemID, "is not right type")
    return
  end
end

-- Original source @GameletLogic.lua, lines 580-587.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraShowStackCurrency>
GameletLogic.pandoraShowStackCurrency = function(proto)
  if proto.appId == nil or proto.currencyIDList == nil then
    logerror("GameletLogic pandoraShowStackCurrency, appId", proto.appId, "currencIDList", proto.currencyIDList)
    return
  end
  Module.Gamelet.Config.evtPandoraShowStackCurrency:Invoke(proto.appId, proto.currencyIDList, proto.parent)
end

-- Original source @GameletLogic.lua, lines 589-608.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraGetCurrencyCountReq>
GameletLogic.pandoraGetCurrencyCountReq = function(proto)
  local json_info = {
    type = "pandoraGetCurrencyCountRes",
    appId = proto.appId,
    currencyCountList = {}
  }
  for i, currencyID in pairs(proto.currencyIDList) do
    local currencyItemNum = 0
    if currencyID == -1 then
      currencyItemNum = StoreLogic.GetConsumerCouponNum()
    else
      currencyItemNum = Module.Currency:GetNumByItemId(currencyID)
    end
    table.insert(json_info.currencyCountList, {ID = currencyID, Count = currencyItemNum})
  end
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(proto.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 610-621.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraGetInputTypeReq>
GameletLogic.pandoraGetInputTypeReq = function(proto)
  local json_info = {
    type = "pandoraGetInputTypeRes",
    appId = proto.appId
  }
  json_info.inputType = WidgetUtil.GetCurrentInputType()
  json_info.gamepadInputType = WidgetUtil.GetCurrentGamepadInputType()
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(proto.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 623-629.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraShowItemScene>
GameletLogic.pandoraShowItemScene = function(proto)
  local parent = proto.parent
  if proto.parent == nil or proto.parent == "" then
    parent = "DefaultStack"
  end
  Module.Gamelet.Config.evtPandoraShowItemScene:Invoke(proto.appId, proto.itemID, proto.typeFunc, proto.extraParam, parent)
end

-- Original source @GameletLogic.lua, lines 631-649.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraPlayUIAudioEvent>
GameletLogic.pandoraPlayUIAudioEvent = function(proto)
  if proto.resType == 1 then
    if proto.action == 1 then
      Facade.SoundManager:PlayUIAudioEvent(proto.event)
    elseif proto.action == 2 then
      Facade.SoundManager:StopUIAudioEvent(proto.event)
    end
  elseif proto.resType == 2 then
    if proto.action == 1 then
      Facade.SoundManager:PlayMusicByName(proto.event)
    elseif proto.action == 2 then
      local transitionMs = 0
      if proto.transitionMs then
        transitionMs = proto.transitionMs
      end
      Facade.SoundManager:StopMusicByName(proto.event, transitionMs)
    end
  end
end

-- Original source @GameletLogic.lua, lines 651-668.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraGetPayInfoReq>
GameletLogic.pandoraGetPayInfoReq = function(proto)
  local json_info = {
    type = "pandoraGetPayInfoRes",
    appId = proto.appId
  }
  json_info.payInfo = Server.PayServer:GetPayToken()
  local isChannelPack = 0
  if Server.SDKInfoServer:IsAndroidSelfPublishChannel() then
    isChannelPack = 1
  end
  json_info.isChannelPack = isChannelPack
  json_info.refreshToken = Server.SDKInfoServer:GetRefreshToken()
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(proto.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 671-737.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraPayReq>
GameletLogic.pandoraPayReq = function(proto)
  logerror("GameletLogic pandoraPayReq")
  if proto.region == 2 then
    if not IsBuildRegionGA() then
      logerror("GameletLogic pandoraPayReq region not match")
      return
    end
    if IsHD() then
      logerror("GameletLogic pandoraPayReq HD not support")
      return
    end
    if GarenaIns == nil then
      logerror("GameletLogic pandoraPayReq GarenaIns nil")
      return
    end
    local tableZone = string.split(proto.goodsTokenUrl.zone_id, "_")
    if table.isempty(tableZone) or #tableZone < 2 then
      logerror("GameletLogic pandoraPayReq proto.goodsTokenUrl.zone_id invalid", proto.goodsTokenUrl.zone_id)
      return
    end
    local extraZone = tableZone[1]
    if extraZone == nil or extraZone == "" then
      logerror("GameletLogic pandoraPayReq extraZone nil")
      return
    end
    local extraRoleID = tableZone[2]
    if extraRoleID == nil or extraRoleID == "" then
      logerror("GameletLogic pandoraPayReq extraRoleID nil")
      return
    end
    local extras = "serverId=" .. extraZone .. "&roleId=" .. extraRoleID .. "&local=zh_TW&garena_channelid=0" .. "&app_item_id=" .. proto.goodsTokenUrl.product_id
    if PLATFORM_IOS then
      extras = extras .. "&prefix=garena.df.dc."
    end
    local OldZoneId = GarenaIns.ZoneId
    local OldExtras = GarenaIns.ChannelExtras
    GarenaIns.ZoneId = proto.goodsTokenUrl.zone_id
    logerror("GameletLogic pandoraPayReq GarenaIns.ZoneId set to", GarenaIns.ZoneId)
    GarenaIns.ChannelExtras = extras
    logerror("GameletLogic pandoraPayReq GarenaIns.ChannelExtras set to", GarenaIns.ChannelExtras)
    if PLATFORM_IOS then
      Module.Pay:PayGoods("garena.df.dc." .. proto.goodsTokenUrl.product_id)
    else
      Module.Pay:PayGoods(proto.goodsTokenUrl.product_id)
    end
    GarenaIns.ZoneId = OldZoneId
    logerror("GameletLogic pandoraPayReq GarenaIns.ZoneId set to", GarenaIns.ZoneId)
    GarenaIns.ChannelExtras = OldExtras
    logerror("GameletLogic pandoraPayReq GarenaIns.ChannelExtras set to", GarenaIns.ChannelExtras)
    lastPayAppID = proto.appId
    return
  end
  Module.Pay:Pay(proto.goodsTokenUrl)
  lastPayAppID = proto.appId
end

-- Original source @GameletLogic.lua, lines 739-746.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraGetWidgetAreaReq>
GameletLogic.pandoraGetWidgetAreaReq = function(proto)
  local parent = proto.parent
  if proto.parent == nil or proto.parent == "" then
    parent = "DefaultStack"
  end
  Module.Gamelet.Config.evtPandoraGetWidgetArea:Invoke(proto.appId, proto.typeFunc, proto.param, parent, proto.referencePanel)
end

-- Original source @GameletLogic.lua, lines 748-754.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraShowStackTitle>
GameletLogic.pandoraShowStackTitle = function(proto)
  local parent = proto.parent
  if proto.parent == nil or proto.parent == "" then
    parent = "DefaultStack"
  end
  Module.Gamelet.Config.evtPandoraShowStackTitle:Invoke(proto.appId, proto.title, parent)
end

-- Original source @GameletLogic.lua, lines 756-804.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraGetProductPayInfoReq>
GameletLogic.pandoraGetProductPayInfoReq = function(proto)
  local json_info = {
    type = "pandoraGetProductPayInfoRes",
    appId = proto.appId
  }
  logerror("GameletLogic pandoraGetProductPayInfoReq productID", proto.productID)
  local productID = proto.productID
  json_info.registrationRegion = Server.SDKInfoServer:GetFirstLoginRegion()
  logerror("GameletLogic pandoraGetProductPayInfoReq registrationRegion", json_info.registrationRegion)
  local item = Server.PayServer:GetProductItem(productID)
  logerror("GameletLogic pandoraGetProductPayInfoReq item", item)
  if item == nil then
    local json_args = Json.encode(json_info)
    GameletLogic.SendMessageToApp(proto.appId, json_args)
    return
  end
  local original_price_multiplier = 100
  if item.decimal_point then
    original_price_multiplier = 10 ^ item.decimal_point
  elseif IsMobile() or Server.PayServer:IsGoogleEnable() then
    original_price_multiplier = 1000000
  end
  local price = item.original_price / original_price_multiplier
  json_info.price = price
  json_info.currency_code = item.currency_code
  json_info.display_price = item.display_price
  logerror("GameletLogic pandoraGetProductPayInfoReq price", price)
  logerror("GameletLogic pandoraGetProductPayInfoReq currency_code", item.currency_code)
  logerror("GameletLogic pandoraGetProductPayInfoReq display_price", item.display_price)
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(proto.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 806-808.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraBottomBarGP>
GameletLogic.pandoraBottomBarGP = function(proto)
  Module.Gamelet.Config.evtPandoraBottomBarGP:Invoke(proto.actionName, proto.parent)
end

-- Original source @GameletLogic.lua, lines 810-812.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraSetVolumeMusic>
GameletLogic.pandoraSetVolumeMusic = function(proto)
  Module.SystemSetting:ProcessVolumeMusic_temp(proto.value)
end

-- Original source @GameletLogic.lua, lines 814-834.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraGetVolumeReq>
GameletLogic.pandoraGetVolumeReq = function(proto)
  local json_info = {
    type = "pandoraGetVolumeRes",
    appId = proto.appId
  }
  if proto.volumeType == 1 then
    json_info.value = Module.SystemSetting:GetVolumeMusic()
  elseif proto.volumeType == 2 then
    json_info.value = Module.SystemSetting:GetVolumeSFX()
  elseif proto.volumeType == 3 then
    json_info.value = Module.SystemSetting:GetVolumeUI()
  elseif proto.volumeType == 4 then
    json_info.value = Module.SystemSetting:GetVolumeAll()
  else
    json_info.value = -1
  end
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(proto.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 836-845.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>.<upvalue:pandoraVolumeMusicMute>
GameletLogic.pandoraVolumeMusicMute = function(proto)
  if proto.isMute == 1 then
    local volume = Module.SystemSetting:GetVolumeMusic()
    Facade.ConfigManager:SetNumber("GameletValumeMusic", volume)
    Module.SystemSetting:ProcessVolumeMusic_temp(0)
    logerror("pandoraVolumeMusicMute mute music, save volume", volume)
  elseif proto.isMute == 0 then
    GameletLogic.RestoreMusicVolume()
  end
end

-- Original source @GameletLogic.lua, lines 1040-1180.
-- First live path: PRIMARY.debug.registry[number:1858].<upvalue:ProcessSDKProto>
GameletLogic.ProcessSDKProto = function(proto_json)
  loginfo("收到潘多拉SDK消息通知:" .. proto_json)
  local proto = Json.decode(proto_json)
  if proto then
    local ret_type = proto.type
    if ret_type ~= "pandoraSimulateBindTouchEvent" and ret_type ~= "pandoraSimulateBindKeyEvent" and ret_type ~= "pandoraSimulateBindAxisKeyEvent" and ret_type ~= "pandoraSimulateSetMouseLocation" then
      log("收到潘多拉SDK消息通知:" .. proto_json)
    end
    if ret_type == "pandoraShowEntrance" then
      PandoraShowEntrance(proto)
    elseif ret_type == "pandoraShowRedpoint" then
      PandoraShowRedpoint(proto)
    elseif ret_type == "pandoraShowTextTip" then
      PandoraShowTextTip(proto)
    elseif ret_type == "pandoraShowLoading" then
      PandoraShowLoading(proto)
    elseif ret_type == "pandoraShowReceivedItem" then
      PandoraShowReceivedItem(proto)
    elseif ret_type == "pandoraOpenUrl" then
      PandoraOpenUrl(proto)
    elseif ret_type == "pandoraGoSystem" then
      PandoraGoSystem(proto)
    elseif ret_type == "pandoraGoPandora" then
      PandoraGoPandora(proto)
    elseif ret_type == "pandoraGetUserInfo" then
      PandoraGetUserInfo(proto)
    elseif ret_type == "pandoraSendMessage" then
      PandoraSendMessage(proto)
    elseif ret_type == "pandoraShare" then
      PandoraShare(proto)
    elseif ret_type == "pandoraShareArkMessageToQQInSilence" then
      PandoraShareArkMessageToQQInSilence(proto)
    elseif ret_type == "pandoraActCenterReady" then
      PandoraActCenterReady(proto)
    elseif ret_type == "pandoraCopy2Clipboard" then
      PandoraCopy2Clipboard(proto)
    elseif ret_type == "pandoraShowItemTip" then
      PandoraShowItemTip(proto)
    elseif ret_type == "pandoraShowSpecialReward" then
      PandoraShowSpecialReward(proto)
    elseif ret_type == "pandoraActivityWheelBanArea" then
      PandoraActivityWheelBanArea(proto)
    elseif ret_type == "pandoraShowPlayerInfo" then
      pandoraShowPlayerInfo(proto)
    elseif ret_type == "pandoraTaskFinishStatus" then
      pandoraTaskFinishStatus(proto)
    elseif ret_type == "pandoraAddFriend" then
      pandoraAddFriend(proto)
    elseif ret_type == "pandoraInviteTeam" then
      pandoraInviteTeam(proto)
    elseif ret_type == "isUserInTeamReq" then
      isUserInTeamReq(proto)
    elseif ret_type == "isUserFriendReq" then
      isUserFriendReq(proto)
    elseif ret_type == "GetGameInfoReq" then
      GetGameInfoReq(proto)
    elseif ret_type == "GetFromClipboardReq" then
      GetFromClipboardReq(proto)
    elseif ret_type == "pandoraGoRecharge" then
      pandoraGoRecharge(proto)
    elseif ret_type == "pandoraGoPreview" then
      pandoraGoPreview(proto)
    elseif ret_type == "pandoraShowStackCurrency" then
      pandoraShowStackCurrency(proto)
    elseif ret_type == "pandoraGetCurrencyCountReq" then
      pandoraGetCurrencyCountReq(proto)
    elseif ret_type == "pandoraGetInputTypeReq" then
      pandoraGetInputTypeReq(proto)
    elseif ret_type == "pandoraShowItemScene" then
      pandoraShowItemScene(proto)
    elseif ret_type == "pandoraPlayUIAudioEvent" then
      pandoraPlayUIAudioEvent(proto)
    elseif ret_type == "pandoraGetPayInfoReq" then
      pandoraGetPayInfoReq(proto)
    elseif ret_type == "pandoraPayReq" then
      pandoraPayReq(proto)
    elseif ret_type == "pandoraGetWidgetAreaReq" then
      pandoraGetWidgetAreaReq(proto)
    elseif ret_type == "pandoraShowStackTitle" then
      pandoraShowStackTitle(proto)
    elseif ret_type == "pandoraGetProductPayInfoReq" then
      pandoraGetProductPayInfoReq(proto)
    elseif ret_type == "pandoraBottomBarGP" then
      pandoraBottomBarGP(proto)
    elseif ret_type == "pandoraGetVolumeReq" then
      pandoraGetVolumeReq(proto)
    elseif ret_type == "pandoraSetVolumeMusic" then
      pandoraSetVolumeMusic(proto)
    elseif ret_type == "pandoraVolumeMusicMute" then
      pandoraVolumeMusicMute(proto)
    elseif ret_type == "pandoraPlayVideo" then
      GameletLogic.pandoraPlayVideo(proto)
    elseif ret_type == "pandoraPlayHero2DVoice" then
      GameletLogic.pandoraPlayHero2DVoice(proto)
    elseif ret_type == "pandoraRefreshDownloadUI" then
      GameletLogic.pandoraRefreshDownloadUI(proto)
    elseif ret_type == "pandoraGamepadFocus" then
      GameletLogic.pandoraGamepadFocus(proto)
    elseif ret_type == "pandoraGetSafeAreaReq" then
      GameletLogic.pandoraGetSafeAreaReq(proto)
    elseif ret_type == "pandoraPopToParent" then
      GameletLogic.pandoraPopToParent(proto)
    elseif ret_type == "pandoraShareCDN" then
      GameletLogic.pandoraShareCDN(proto)
    elseif ret_type == "pandoraSimulateBindTouchEvent" then
      GameletLogic.pandoraSimulateBindTouchEvent(proto)
    elseif ret_type == "pandoraSimulateBindKeyEvent" then
      GameletLogic.pandoraSimulateBindKeyEvent(proto)
    elseif ret_type == "pandoraSimulateBindAxisKeyEvent" then
      GameletLogic.pandoraSimulateBindAxisKeyEvent(proto)
    elseif ret_type == "pandoraSimulateSetMouseLocation" then
      GameletLogic.pandoraSimulateSetMouseLocation(proto)
    elseif ret_type == "pandoraEnableNTFCall" then
      GameletLogic.pandoraEnableNTFCall(proto)
    elseif ret_type == "pandoraAppDownloadList" then
      GameletLogic.pandoraAppDownloadList(proto)
    elseif ret_type == "pandoraAppStartDownload" then
      GameletLogic.pandoraAppStartDownload(proto)
    elseif ret_type == "pandoraResStartDownload" then
      GameletLogic.pandoraResStartDownload(proto)
    elseif ret_type == "pandoraResDownloadFailed" then
      GameletLogic.pandoraResDownloadFailed(proto)
    elseif ret_type == "pandoraResDownloadSuccess" then
      GameletLogic.pandoraResDownloadSuccess(proto)
    elseif ret_type == "pandoraResDownloadProgress" then
      GameletLogic.pandoraResDownloadProgress(proto)
    elseif ret_type == "pandoraAppDownloadComplete" then
      GameletLogic.pandoraAppDownloadComplete(proto)
    elseif ret_type == "pandoraTransition" then
      GameletLogic.pandoraTransition(proto)
    end
  else
    logerror("GameletLogic ProcessSDKProto decode json failed, json:", proto_json)
  end
end

-- Original source @GameletLogic.lua, lines 1208-1223.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetPlatId>
GameletLogic.GetPlatId = function()
  local platId = "2"
  if PLATFORM_ANDROID or _WITH_EDITOR == 1 then
    platId = "1"
  elseif PLATFORM_IOS then
    platId = "0"
  elseif PLATFORM_OPENHARMONY then
    platId = "12"
  elseif IsXboxSeries() then
    platId = "4"
  elseif IsPS5Family() then
    platId = "3"
  end
  return platId
end

-- Original source @GameletLogic.lua, lines 1238-1258.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetGameAppId>
GameletLogic.GetGameAppId = function()
  if IsBuildRegionCN() then
    loginfo("GameletLogic GetGameAppId IsWeGameEnabled() ", IsWeGameEnabled(), " VersionUtil.IsGameChannelSteam()", VersionUtil.IsGameChannelSteam())
    if IsWeGameEnabled() and not VersionUtil.IsGameChannelSteam() then
      return UAppSetting.Get().WeGameId
    end
    local channelId = Server.SDKInfoServer:GetChannel()
    if channelId == EChannelType.kChannelQQ then
      return UAppSetting.Get().QQAppId
    elseif channelId == EChannelType.kChannelWechat then
      return UAppSetting.Get().WeixinAppId
    elseif channelId == EChannelType.kChannelSteam then
      return UAppSetting.Get().SteamAppId
    end
  elseif IsBuildRegionGlobal() then
    return UAppSetting.Get().SdkGameId
  elseif IsBuildRegionGA() then
    return UAppSetting.Get().SdkGameId
  end
  return UAppSetting.Get().SdkGameId
end

-- Original source @GameletLogic.lua, lines 1260-1357.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetAccountType>
GameletLogic.GetAccountType = function()
  local channelId = Server.SDKInfoServer:GetChannel()
  logerror("channel id", channelId)
  if IsBuildRegionCN() and IsWeGameEnabled() and not VersionUtil.IsGameChannelSteam() then
    if BUILD_REGION_CN then
      return "wegame"
    elseif BUILD_REGION_CN_EXPER then
      return "wegamety"
    elseif BUILD_REGION_CN_MATCH then
      return "wegamesh"
    else
      return "wegame"
    end
  end
  if channelId == EChannelType.kChannelNone then
    return "None"
  elseif channelId == EChannelType.kChannelQQ then
    if BUILD_REGION_CN_EXPER then
      return "tyqq"
    else
      return "qq"
    end
  elseif channelId == EChannelType.kChannelWechat then
    if BUILD_REGION_CN_EXPER then
      return "tywx"
    else
      return "wx"
    end
  elseif channelId == EChannelType.kChannelGuest then
    return "ttpp"
  elseif channelId == EChannelType.kChannelFacebook then
    return "Facebook"
  elseif channelId == EChannelType.kChannelGameCenter then
    return "GameCenter"
  elseif channelId == EChannelType.kChannelGooglePlay then
    return "Google"
  elseif channelId == EChannelType.kChannelIEGPassport then
    return "IEGPassport"
  elseif channelId == EChannelType.kChannelFirebase then
    return "Firebase"
  elseif channelId == EChannelType.kChannelTwitter then
    return "Twitter"
  elseif channelId == EChannelType.kChannelGarena then
    return "Garena"
  elseif channelId == EChannelType.kChannelCustomAccount then
    return "CustomAccount"
  elseif channelId == EChannelType.kChannelEGame then
    return "EGame"
  elseif channelId == EChannelType.kChannelSwitch then
    return "Switch"
  elseif channelId == EChannelType.kChannelLine then
    return "Line"
  elseif channelId == EChannelType.kChannelApple then
    return "Apple"
  elseif channelId == EChannelType.kChannelVK then
    return "VK"
  elseif channelId == EChannelType.kChannelXbox then
    return "XBox"
  elseif channelId == EChannelType.kChannelSteam then
    return "Steam"
  elseif channelId == EChannelType.kChannelPS4 then
    return "PS4"
  elseif channelId == EChannelType.kChannelEpic then
    return "Epic"
  elseif channelId == EChannelType.kChannelDiscord then
    return "Discord"
  elseif channelId == EChannelType.kChannelPS5 then
    return "PS5"
  elseif channelId == EChannelType.kChannelDmm then
    return "Dmm"
  elseif channelId == EChannelType.kChannelSquareEnix then
    return "SquareEnix"
  elseif channelId == EChannelType.kChannelSupercell then
    return "Supercell"
  elseif channelId == EChannelType.kChannelAppsFlyer then
    return "AppsFlyer"
  elseif channelId == EChannelType.kChannelKaKao then
    return "KaKao"
  elseif channelId == EChannelType.kChannelUbisoft then
    return "Ubisoft"
  elseif channelId == EChannelType.kChannelVNG then
    return "VNG"
  elseif channelId == EChannelType.kChannelGooglePGS then
    return "GooglePGS"
  elseif channelId == EChannelType.kChannelEA then
    return "EA"
  elseif channelId == EChannelType.kChannelNintendo then
    return "Nintendo"
  elseif channelId == EChannelType.kChannelLevelInfinite then
    return "Infinite"
  end
  return "Other"
end

-- Original source @GameletLogic.lua, lines 1359-1363.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetIntlSdkParam>.<upvalue:GetChannelID>
GameletLogic.GetChannelID = function()
  local channelId = Server.SDKInfoServer:GetChannel()
  logerror("channel id", channelId)
  return channelId
end

-- Original source @GameletLogic.lua, lines 1365-1367.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetArea>
GameletLogic.GetArea = function()
  return Server.SDKInfoServer:GetZoneId()
end

-- Original source @GameletLogic.lua, lines 1369-1371.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetRegion>
GameletLogic.GetRegion = function()
  return VersionUtil.GetGameBuildRegion()
end

-- Original source @GameletLogic.lua, lines 1373-1375.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetExtCgiAttrs>
GameletLogic.GetExtCgiAttrs = function()
  return "{\"attr1\":\"\",\"attr2\":\"\",\"attr3\":\"\"}"
end

-- Original source @GameletLogic.lua, lines 1377-1391.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:GetIntlSdkParam>
GameletLogic.GetIntlSdkParam = function()
  local os = GetPlatId()
  local gameid = UE.INTLSDKAPI.GetConfig("GAME_ID", "", "INTL")
  local channelid = GetChannelID()
  local ts = tostring(Facade.ClockManager:GetLocalTimestamp())
  local source = 0
  local params = "os=" .. os .. "&gameid=" .. gameid .. "&channelid=" .. channelid .. "&ts=" .. ts .. "&source=" .. source
  return params
end

-- Original source @GameletLogic.lua, lines 1393-1411.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>.<upvalue:printTable>
GameletLogic.printTable = function(t, indent)
  indent = indent or 0
  local prefix = string.rep("  ", indent)
  if type(t) ~= "table" then
    logerror("Gamelet printTable", prefix .. tostring(t))
    return
  end
  logerror("Gamelet printTable", prefix .. "{")
  for k, v in pairs(t) do
    local key = tostring(k)
    if type(v) == "table" then
      logerror("Gamelet printTable", prefix .. "  " .. key .. " = ")
      printTable(v, indent + 1)
    else
      logerror("Gamelet printTable", prefix .. "  " .. key .. " = " .. tostring(v))
    end
  end
  logerror("Gamelet printTable", prefix .. "}")
end

-- Original source @GameletLogic.lua, lines 1413-1530.
-- First live path: PRIMARY.debug.registry[number:1860].<upvalue:GetUserData>
GameletLogic.GetUserData = function()
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  logerror("openid", openId)
  local roleId = Server.SDKInfoServer:GetUserName()
  local appId = GetGameAppId()
  local userData = {}
  logerror("GetAccountType", GetAccountType())
  if IsBuildRegionCN() then
    userData = {
      sOpenId = openId,
      sAppId = appId,
      sRoleId = openId,
      sPlatID = GetPlatId(),
      sAccountType = GetAccountType(),
      sArea = GetArea(),
      sPartition = GetArea(),
      sAccessToken = Server.SDKInfoServer:GetToken(),
      sGameVer = UGameVersionUtils.GetVersion(),
      sServiceType = "dfm",
      sLanguage = GetLanguage()
    }
  elseif IsBuildRegionGlobal() then
    userData = {
      sOpenId = openId,
      sAppId = appId,
      sRoleId = openId,
      sPlatID = GetPlatId(),
      sAccountType = GetAccountType(),
      sArea = GetArea(),
      sAccessToken = Server.SDKInfoServer:GetToken(),
      sGameVer = UGameVersionUtils.GetVersion(),
      sServiceType = "ProjectD",
      sPartition = 0,
      sRegion = GetRegion(),
      sLanguage = GetLanguage(),
      sExtCgiAttrs = GetExtCgiAttrs(),
      sIntlSdkParam = GetIntlSdkParam()
    }
  elseif IsBuildRegionGA() then
    userData = {
      sOpenId = openId,
      sAppId = appId,
      sRoleId = openId,
      sPlatID = GetPlatId(),
      sAccountType = GetAccountType(),
      sArea = GetArea(),
      sAccessToken = Server.SDKInfoServer:GetToken(),
      sGameVer = UGameVersionUtils.GetVersion(),
      sServiceType = "dfgarena",
      sLanguage = GetLanguage(),
      sPartition = 0,
      sRegion = GetRegion(),
      sExtCgiAttrs = GetExtCgiAttrs(),
      sIntlSdkParam = GetIntlSdkParam()
    }
  end
  logerror("platid", GetPlatId())
  printTable(userData)
  return userData
end

-- Original source @GameletLogic.lua, lines 1778-1781.
-- First live path: PRIMARY.debug.registry[number:1858]
GameletLogic.GameletLogic = function(msg)
  log("GameletLogic.OnSDKMsg:" .. msg)
  ProcessSDKProto(msg)
end

-- Original source @GameletLogic.lua, lines 1784-1788.
-- First live path: PRIMARY.debug.registry[number:1860]
GameletLogic.GameletLogic__L1784_1788 = function()
  log("GameletLogic.OnRefreshUserData")
  local userData = GetUserData()
  GameletLogic.CallGameletFunc("RefreshUserdata", userData)
end

-- Original source @GameletLogic.lua, lines 1791-1929.
-- First live path: PRIMARY.debug.registry[number:1862]
GameletLogic.GameletLogic__L1791_1929 = function(widget, appInfo)
  log("GameletLogic.OnViewCreated" .. appInfo)
  local app_info = Json.decode(appInfo)
  local appID = app_info.belongToApp
  if appID == nil then
    log("GameletLogic.OnViewCreated appID 为空")
    return
  end
  local layer, parent, type
  if app_info and app_info.windowConfig and app_info.windowConfig.parameter and app_info.windowConfig.parameter.containerType > 0 then
    layer = app_info.windowConfig.parameter.containerType
  end
  if app_info and app_info.windowConfig and app_info.windowConfig.parameter and app_info.windowConfig.parameter.parent then
    parent = app_info.windowConfig.parameter.parent
  end
  if app_info and app_info.windowConfig and app_info.windowConfig.parameter and app_info.windowConfig.parameter.type then
    type = app_info.windowConfig.parameter.type
  end
  if layer == nil then
    layer = -1
  end
  if parent == nil then
    if layer == EUILayer.Pop then
      parent = "DefaultPop"
    else
      parent = "Default"
    end
  end
  if type == nil then
    if layer == EUILayer.Stack then
      type = "StackCBStoreHR"
    else
      type = "None"
    end
  end
  logerror("GameletLogic.OnViewCreated layer:", layer, "parent:", parent, "type:", type)
  if Module.Gamelet.Field:IsAppParentExist(appID, parent) then
    Module.Gamelet.Config.evtPandoraShowAppPage:Invoke(widget, app_info, parent)
    logerror("GameletLogic.OnViewCreated app parent exist", appID, parent)
    return
  end

  local function onLoadFinish()
    logerror("GameletLogic.OnViewCreated onLoadFinish", appID, parent, app_info)
    Module.Gamelet.Config.evtPandoraShowAppPage:Invoke(widget, app_info, parent)
  end

  if layer == EUILayer.Pop then
    if rawget(UIName2ID, "GameletPop" .. appID .. parent) == nil then
      UITable[UIName2ID["GameletPop" .. appID .. parent]] = {
        UILayer = EUILayer.Pop,
        LuaPath = "DFM.Business.Module.GameletModule.UI.GameletPop",
        BPKey = "WBP_GameletUIPanel",
        IsModal = true
      }
      loginfo("GameletLogic.OnViewCreated add UIName2ID", "GameletPop" .. appID .. parent)
    end
    logerror("GameletLogic.OnViewCreated show pop", appID, parent, type)
    if type == "PopNormal" or type == "None" then
      Facade.UIManager:AsyncShowUI(UIName2ID["GameletPop" .. appID .. parent], onLoadFinish, nil, {
        iAppID = appID,
        tOpenArgs = app_info.openArgs,
        parent = parent,
        isNoTransition = true
      })
    elseif type == "PopQueue" then
      Module.Reward:OpenGameletPop("GameletPop" .. appID .. parent, onLoadFinish, {
        iAppID = appID,
        tOpenArgs = app_info.openArgs,
        parent = parent,
        isNoTransition = true
      })
    else
      Facade.UIManager:AsyncShowUI(UIName2ID["GameletPop" .. appID .. parent], onLoadFinish, nil, {
        iAppID = appID,
        tOpenArgs = app_info.openArgs,
        parent = parent,
        isNoTransition = true
      })
    end
  elseif layer == EUILayer.Stack then
    if type == "StackCBStoreHR" then
      if rawget(UIName2ID, "GameletStackCBStoreHR" .. appID .. parent) == nil then
        UITable[UIName2ID["GameletStackCBStoreHR" .. appID .. parent]] = {
          UILayer = EUILayer.Stack,
          LuaPath = "DFM.Business.Module.GameletModule.UI.GameletStackCBStoreHR",
          BPKey = "WBP_GameletUIPanel"
        }
        loginfo("GameletLogic.OnViewCreated add UIName2ID", "GameletStackCBStoreHR" .. appID .. parent)
      end
      Facade.UIManager:AsyncShowUI(UIName2ID["GameletStackCBStoreHR" .. appID .. parent], onLoadFinish, nil, {
        iAppID = appID,
        tOpenArgs = app_info.openArgs,
        parent = parent,
        isNoTransition = true
      })
    elseif type == "StackCB" then
      if rawget(UIName2ID, "GameletStackCB" .. appID .. parent) == nil then
        UITable[UIName2ID["GameletStackCB" .. appID .. parent]] = {
          UILayer = EUILayer.Stack,
          LuaPath = "DFM.Business.Module.GameletModule.UI.GameletStackCB",
          BPKey = "WBP_GameletUIPanel"
        }
        loginfo("GameletLogic.OnViewCreated add UIName2ID", "GameletStackCB" .. appID .. parent)
      end
      Facade.UIManager:AsyncShowUI(UIName2ID["GameletStackCB" .. appID .. parent], onLoadFinish, nil, {
        iAppID = appID,
        tOpenArgs = app_info.openArgs,
        parent = parent,
        isNoTransition = true
      })
    elseif type == "StackNoCB" then
      if rawget(UIName2ID, "GameletStackNoCB" .. appID .. parent) == nil then
        UITable[UIName2ID["GameletStackNoCB" .. appID .. parent]] = {
          UILayer = EUILayer.Stack,
          LuaPath = "DFM.Business.Module.GameletModule.UI.GameletStackNoCB",
          BPKey = "WBP_GameletUIPanel"
        }
        loginfo("GameletLogic.OnViewCreated add UIName2ID", "GameletStackNoCB" .. appID .. parent)
      end
      Facade.UIManager:AsyncShowUI(UIName2ID["GameletStackNoCB" .. appID .. parent], onLoadFinish, nil, {
        iAppID = appID,
        tOpenArgs = app_info.openArgs,
        parent = parent,
        isNoTransition = true
      })
    end
  end
end

-- Original source @GameletLogic.lua, lines 1932-1936.
-- First live path: PRIMARY.debug.registry[number:1864]
GameletLogic.GameletLogic__L1932_1936 = function(widget, appInfo)
  log("GameletLogic.OnViewAboutToDestroy" .. appInfo)
  local app_info = Json.decode(appInfo)
  Module.Gamelet.Config.evtPandoraHideAppPage:Invoke(widget, app_info)
end

-- Original source @GameletLogic.lua, lines 1939-1941.
-- First live path: PRIMARY.debug.registry[number:1866]
GameletLogic.GameletLogic__L1939_1941 = function(eventName, data)
  log("GameletLogic.OnReportData: eventName:" .. eventName .. "数据json串:" .. data)
end

return GameletLogic
