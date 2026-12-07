-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoomModule.Logic.RoomLogic
-- Debug sources: @RoomLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoomLogic = {}

-- Original source @RoomLogic.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetGameRuleName]
RoomLogic.GetGameRuleName = function(gameRule, bFull)
  bFull = setdefault(bFull, true)
  return Module.GameMode:GetGameRuleName(gameRule, bFull)
end

-- Original source @RoomLogic.lua, lines 24-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetMapName]
RoomLogic.GetMapName = function(mode)
  local mapName = ""
  if Server.RoomServer:GetCurMatchGameMode() == MatchGameMode.TDMGameMode and mode.game_rule == 10 or Server.RoomServer:GetCurMatchGameMode() == MatchGameMode.WorldGameMode then
    mapName = Module.GameMode:GetStandardMapNameByMatchModeId(mode.match_mode_id)
  else
    mapName = Module.GameMode:GetShortMapNameByMatchModeId(mode.match_mode_id)
  end
  return mapName
end

-- Original source @RoomLogic.lua, lines 34-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetPlayerMemInfoByPlayerId]
RoomLogic.GetPlayerMemInfoByPlayerId = function(playerId)
  local playerList = Server.RoomServer:GetRoomPlayers()
  if playerList then
    for _, p in pairs(playerList) do
      if p.PlayerID == playerId then
        return p
      end
    end
  end
end

-- Original source @RoomLogic.lua, lines 45-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:IsCurPlayerInObserver]
RoomLogic.IsCurPlayerInObserver = function()
  local obList = Server.RoomServer:GetObserverList()
  local playerId = Server.AccountServer:GetPlayerId()
  for _, o in pairs(obList) do
    if o.PlayerID == playerId then
      return true
    end
  end
  return false
end

-- Original source @RoomLogic.lua, lines 56-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:IsPlayerInObserver]
RoomLogic.IsPlayerInObserver = function(playerId)
  local obList = Server.RoomServer:GetObserverList()
  for _, o in pairs(obList) do
    if o.PlayerID == playerId then
      return true
    end
  end
  return false
end

-- Original source @RoomLogic.lua, lines 66-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:IsCurPlayerOwner]
RoomLogic.IsCurPlayerOwner = function()
  local roomInfo = Server.RoomServer:GetRoomInfo()
  local playerId = Server.AccountServer:GetPlayerId()
  if roomInfo and roomInfo.ownerId and roomInfo.ownerId == playerId then
    return true
  end
  return false
end

-- Original source @RoomLogic.lua, lines 77-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:IsPlayerOwner]
RoomLogic.IsPlayerOwner = function(playerId)
  local roomInfo = Server.RoomServer:GetRoomInfo()
  if roomInfo and roomInfo.ownerId and roomInfo.ownerId == playerId then
    return true
  end
  return false
end

-- Original source @RoomLogic.lua, lines 87-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetCurPlayerTeamMateInfo]
RoomLogic.GetCurPlayerTeamMateInfo = function()
  local players = Server.RoomServer:GetRoomPlayers()
  if players then
    for _, p in pairs(players) do
      if p.PlayerID == Server.AccountServer:GetPlayerId() then
        local teamMateInfo = {
          memInfo = p,
          seatId = p.SeatID,
          isObSeat = p.IsObserver
        }
        return teamMateInfo
      end
    end
  end
  local observers = Server.RoomServer:GetObserverList()
  if observers then
    for _, o in pairs(observers) do
      if o.PlayerID == Server.AccountServer:GetPlayerId() then
        local teamMateInfo = {
          memInfo = o,
          seatId = o.ObserverSeatID,
          isObSeat = o.IsObserver
        }
        return teamMateInfo
      end
    end
  end
  return nil
end

-- Original source @RoomLogic.lua, lines 139-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GoBackRoom]
RoomLogic.GoBackRoom = function()
  if Module.Room.Field:GetIsInAssembly() then
    logerror("RoomLogic.GoBackRoom当前在配装界面，不主动进入房间")
    return
  end

  local function fJoinRoom()
    RoomLogic.EnterRoom()
  end

  local roomId = Server.RoomServer:GetRoomId()
  if roomId then
    Server.RoomServer:ReqRoomInfo(roomId, fJoinRoom)
  else
    logerror("RoomServer:GoToRoom() 当前没有房间信息 即将踢出房间")
    Server.RoomServer:ReqKickPlayer(Server.AccountServer:GetPlayerId(), function()
      Server.AccountServer:SetPlayerStateCode(GlobalPlayerStateEnums.EPlayerState_Online)
    end)
  end
end

-- Original source @RoomLogic.lua, lines 159-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetMatchModeListBySubTree]
RoomLogic.GetMatchModeListBySubTree = function(subTree)
  local gameModeList = {}
  if subTree then
    for _, v in pairs(subTree) do
      table.insert(gameModeList, v)
    end
  end
  return gameModeList
end

-- Original source @RoomLogic.lua, lines 169-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetModeConfigByModeId]
RoomLogic.GetModeConfigByModeId = function(modeId)
  local matchModeConfig = Module.Room.Field.matchModeDataTable
  if matchModeConfig then
    for _, m in pairs(matchModeConfig) do
      if m.MatchModeID == modeId then
        return m
      end
    end
  end
  return nil
end

-- Original source @RoomLogic.lua, lines 181-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:CheckIsMapsDownload]
RoomLogic.CheckIsMapsDownload = function(mapIdList)
  if Module.ExpansionPackCoordinator:CheckIsMapsDownload(mapIdList, true) then
    return true
  end
  return false
end

-- Original source @RoomLogic.lua, lines 188-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:IsLocalMapDownloaded]
RoomLogic.IsLocalMapDownloaded = function(mapId)
  if not mapId or mapId == 0 then
    return true
  end
  if not Module.ExpansionPackCoordinator or not Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    return true
  end
  local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(tostring(mapId))
  if not moduleName or moduleName == "" then
    return true
  end
  return Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName) == true
end

-- Original source @RoomLogic.lua, lines 203-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetLocalDownloadedPackQuestIDs]
RoomLogic.GetLocalDownloadedPackQuestIDs = function()
  local questIdList = {}
  if not Module.ExpansionPackCoordinator or not Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    return questIdList
  end
  local liteDownloadTable = Module.LitePackage and Module.LitePackage.Config and Module.LitePackage.Config.LitePackageDownloadTable
  liteDownloadTable = liteDownloadTable or Facade.TableManager:GetTable("LitePackageDownload")
  if not liteDownloadTable then
    logwarning("RoomLogic.GetLocalDownloadedPackQuestIDs LitePackageDownloadTable is nil")
    return questIdList
  end
  for _, v in pairs(liteDownloadTable) do
    if v and v.MapOrModeDownload == 1 and v.ModuleKey and v.QuestID then
      local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(v.ModuleKey)
      if bDownloaded == true then
        table.insert(questIdList, v.QuestID)
      end
    end
  end
  return questIdList
end

-- Original source @RoomLogic.lua, lines 227-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:ShowMapNotDownloadTips]
RoomLogic.ShowMapNotDownloadTips = function()
  if Module.CommonTips and Module.CommonTips.ShowSimpleTip then
    Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.MapNotDownloadTips)
  end
end

-- Original source @RoomLogic.lua, lines 233-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:ShowRoomHasPlayerMapNotDownloadTips]
RoomLogic.ShowRoomHasPlayerMapNotDownloadTips = function()
  if Module.CommonTips and Module.CommonTips.ShowSimpleTip then
    Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.RoomHasPlayerMapNotDownloadTips)
  end
end

-- Original source @RoomLogic.lua, lines 239-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:ShowCurRoomMapNotDownloadTips]
RoomLogic.ShowCurRoomMapNotDownloadTips = function()
  if Module.CommonTips and Module.CommonTips.ShowSimpleTip then
    Module.CommonTips:ShowSimpleTip(Module.Room.Config.Loc.CurRoomMapNotDownloadTips)
  end
end

-- Original source @RoomLogic.lua, lines 245-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:EnterRoom]
RoomLogic.EnterRoom = function(fCallback, bForceOpen)
  local roomInfo = Server.RoomServer:GetRoomInfo()
  if roomInfo then
    RoomViewLogic.ShowRoomMainPanel(fCallback, bForceOpen)
    if not RoomLogic.CheckIsMapsDownload({
      roomInfo.mode.map_id
    }) then
      loginfo("RoomLogic.EnterRoom 未下载地图")
    end
  end
end

-- Original source @RoomLogic.lua, lines 260-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetRoomDefaultName]
RoomLogic.GetRoomDefaultName = function()
  local nickName = Server.RoleInfoServer.nickName
  local MAX_NAME_LENGTH = Module.Room.Config.MAX_NAME_LENGTH
  if nickName and MAX_NAME_LENGTH < #nickName then
    nickName = string.sub(nickName, 1, 7)
  end
  nickName = setdefault(nickName, "")
  return StringUtil.Key2StrFormat(Module.Room.Config.Loc.Room, {playername = nickName})
end

-- Original source @RoomLogic.lua, lines 270-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetTeamMapIdxByTeamId]
RoomLogic.GetTeamMapIdxByTeamId = function(teamId)
  local teamMap = {}
  local gameMode = Server.RoomServer:GetCurMatchGameMode()
  if gameMode == MatchGameMode.WorldGameMode then
    teamMap[1] = Server.RoomServer:GetCurTeamMap()
  elseif gameMode == MatchGameMode.TDMGameMode then
    teamMap = Server.RoomServer:GetCurTeamMap()
  end
  if teamMap then
    for _, teamList in ipairs(teamMap) do
      for idx, memberInfoList in pairs(teamList) do
        if memberInfoList and 0 < #memberInfoList and memberInfoList[1].TeamID == teamId then
          return idx
        end
      end
    end
  end
  return 0
end

-- Original source @RoomLogic.lua, lines 294-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:OnAcceptInvitationFromRoomSession]
RoomLogic.OnAcceptInvitationFromRoomSession = function(customJoinInfo, bWasSuccessful)
  loginfo("RoomLogic.OnAcceptInvitationFromRoomSession")
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if bWasSuccessful == false then
    return
  end
  local outBytes = UDFMOnlineSessionManager.DecompressCustomInfoBinaryToBytes(customJoinInfo)
  if not outBytes or (outBytes.Num and outBytes:Num() or #outBytes) <= 0 then
    logerror("RoomLogic.OnAcceptInvitationFromRoomSession DecompressCustomInfoBinaryToBytes failed")
    return
  end
  local reqBuffer = StringUtil.ByteArrayToString(outBytes)
  local decoder = PbDecoder(reqBuffer)
  local decodedReq = LogAnalysisTool.DeserializeCSPlatformSessionConnectionNtf(decoder)
  logerror("RoomLogic.OnAcceptInvitationFromRoomSession decodedReq, roomId", decodedReq.RoomID)
  local roomId = decodedReq.RoomID
  local passWord = decodedReq.Password

  local function fCallBack(res)
    if res.result == 0 then
      Module.Room:EnterRoom()
    end
  end

  Server.RoomServer:ReqJoinRoom(ULuautils.GetUInt64StrToInt64(roomId), passWord, fCallBack)
end

-- Original source @RoomLogic.lua, lines 327-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:CreatePlatformRoomSessionInfo]
RoomLogic.CreatePlatformRoomSessionInfo = function()
  loginfo("RoomLogic.CreatePlatformRoomSessionInfo")
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if Json then
    local roomInfo = Server.RoomServer:GetRoomInfo()
    local jsonInfos = {
      roomId = ULuautils.GetUInt64String(roomInfo.roomId),
      isPublic = roomInfo.isPublic,
      passWord = roomInfo.password
    }
    return Json.encode(jsonInfos)
  else
    return nil
  end
end

-- Original source @RoomLogic.lua, lines 347-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:CreatePlatformRoomSession]
RoomLogic.CreatePlatformRoomSession = function()
  loginfo("RoomLogic.CreatePlatformRoomSession")
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if DFMOnlineSessionManager then
    local customSessionInfo = RoomLogic.CreatePlatformRoomSessionInfo()
    local maxPlayersNum = Server.RoomServer:GetRoomInfo().maxPlayersNum
    local restriction = Server.RoomServer.roomInfo.isPublic and EPlatformSessionRestriction.Public or EPlatformSessionRestriction.InviteOnly
    DFMOnlineSessionManager:CreateRoomSession(restriction, maxPlayersNum, ULuautils.GetUInt64String(Server.RoomServer:GetRoomInfo().roomId), customSessionInfo)
  end
end

-- Original source @RoomLogic.lua, lines 362-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:JoinPlatforRmoomSession]
RoomLogic.JoinPlatforRmoomSession = function()
  loginfo("RoomLogic.JoinPlatforRmoomSession")
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if DFMOnlineSessionManager then
    local customSessionInfo = RoomLogic.CreatePlatformRoomSessionInfo()
    local maxPlayersNum = Server.RoomServer:GetRoomInfo().maxPlayersNum
    local restriction = Server.RoomServer:GetRoomInfo().isPublic and EPlatformSessionRestriction.Public or EPlatformSessionRestriction.InviteOnly
    DFMOnlineSessionManager:JoinRoomSession(restriction, maxPlayersNum, ULuautils.GetUInt64String(Server.RoomServer:GetRoomInfo().roomId), customSessionInfo)
  end
end

-- Original source @RoomLogic.lua, lines 377-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:DestroyPlatformRoomSession]
RoomLogic.DestroyPlatformRoomSession = function()
  loginfo("RoomLogic.DestroyPlatformRoomSession")
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if DFMOnlineSessionManager then
    DFMOnlineSessionManager:DestroyRoomSession()
  end
end

-- Original source @RoomLogic.lua, lines 389-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:UpdatePlatformRoomSession]
RoomLogic.UpdatePlatformRoomSession = function(self)
  loginfo("RoomLogic:UpdatePlatformRoomSession")
  if not IsPS5Family() and not IsXboxSeries() then
    return
  end
  if DFMOnlineSessionManager then
    local customSessionInfo = RoomLogic.CreatePlatformRoomSessionInfo()
    local maxPlayersNum = Server.RoomServer:GetRoomInfo().maxPlayersNum
    local restriction = Server.RoomServer:GetRoomInfo().isPublic and EPlatformSessionRestriction.Public or EPlatformSessionRestriction.InviteOnly
    DFMOnlineSessionManager:UpdateRoomSession(restriction, maxPlayersNum, ULuautils.GetUInt64String(Server.RoomServer:GetRoomInfo().roomId), customSessionInfo)
  end
end

-- Original source @RoomLogic.lua, lines 403-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GenDefaultAdvancedParamsByMode]
RoomLogic.GenDefaultAdvancedParamsByMode = function(mode)
  local cacheTemplateID
  local paramMap = {}
  if mode then
    cacheTemplateID = Module.Room.Field:GetRoomAdvancedSelectedTemplateId()
    local templateIdList = RoomLogic.GetTemplateIdListByMode(mode)
    if templateIdList and 0 < #templateIdList then
      cacheTemplateID = templateIdList[1]
    else
      logerror("RoomLogic.GenDefaultAdvancedParamsByMode modeid=", mode.match_mode_id, " 没有模板list")
    end
    if cacheTemplateID then
      local paramConfigList = RoomLogic.GetAdvancedParamConfigList(cacheTemplateID)
      if paramConfigList then
        for _, setting in pairs(paramConfigList) do
          local cachedParam = Module.Room.Field:GetRoomAdvancedParamsSettingsByParamId(setting.paramId)
          local serverParam = Server.RoomServer:GetValByParamId(setting.paramId)
          local finalParam
          if cachedParam then
            finalParam = cachedParam
          end
          if finalParam == nil and serverParam then
            finalParam = serverParam
          end
          if finalParam == nil and setting.defaultValue then
            finalParam = setting.defaultValue
          end
          paramMap[setting.paramId] = finalParam
        end
      end
    end
  end
  return cacheTemplateID, paramMap
end

-- Original source @RoomLogic.lua, lines 435-475.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:CheckRoomNameValid]
RoomLogic.CheckRoomNameValid = function(name, maxLength)
  if name == nil or name == "" then
    return ""
  end
  local config = Server.SDKInfoServer:GetPlayerNameConf()
  if config == nil then
    logwarning("LoginRegisterLogic CheckPlayerNameValid Error: No Config")
    LoginRegisterLogic.ReqAccountUnicodeConf()
    return ""
  end
  local whiteList = config.white_list
  local blackList = config.black_list
  local max_char_num = maxLength or config.max_char_num
  local default_char_num = config.default_char_num
  local count_chars = config.count_chars
  local totalLength = 0
  local validName = ""
  local errorType = 0
  for _, char in utf8.codes(tostring(name)) do
    local charLength = LoginRegisterLogic._calculateCharLength(char, count_chars, default_char_num)
    charLength = math.max(charLength, 1)
    if not LoginRegisterLogic._isCharInWhiteList(char, whiteList) or LoginRegisterLogic._isCharInBlackList(char, blackList) then
      errorType = 2
    else
      totalLength = totalLength + charLength
      if max_char_num >= totalLength then
        validName = validName .. utf8.char(char)
      else
        break
      end
    end
  end
  if max_char_num < totalLength then
    errorType = 1
  end
  return errorType, validName
end

-- Original source @RoomLogic.lua, lines 478-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetSpawnPointSettingMapping]
RoomLogic.GetSpawnPointSettingMapping = function(setting)
  local mapSpawnPointType2Num = {}
  if setting and setting ~= "0" then
    local spawnPointSettingList = string.split(setting, ";")
    if spawnPointSettingList then
      for _, spawnPointSetting in ipairs(spawnPointSettingList) do
        local kvPairList = string.split(spawnPointSetting, ":")
        if kvPairList and kvPairList[1] and kvPairList[2] then
          local val = tonumber(kvPairList[1])
          local num = tonumber(kvPairList[2])
          if val and num then
            mapSpawnPointType2Num[val] = num
          end
        end
      end
    end
  end
  return mapSpawnPointType2Num
end

-- Original source @RoomLogic.lua, lines 502-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetSpawnPointConfig]
RoomLogic.GetSpawnPointConfig = function()
  local tableConfig = RoomLogic.GetParamConfigByParamID(16)
  if tableConfig then
    local paramConfig = {
      id = tonumber(id),
      paramId = tableConfig.ParamID,
      paramType = tableConfig.ParamType,
      title = tableConfig.ParamName,
      switchType = tableConfig.SwitchType,
      valueType = tableConfig.ValueType,
      defaultValue = tableConfig.DefaultValue,
      optionListName = tableConfig.OptionListName,
      valueList = tableConfig.ValueList,
      limitValue = tableConfig.LimitValue,
      stepLength = tableConfig.StepLength
    }
    paramConfig.optionListName = {}
    paramConfig.valueList = {}
    if tableConfig.OptionListName then
      for _, name in pairs(tableConfig.OptionListName) do
        table.insert(paramConfig.optionListName, name)
      end
    end
    if tableConfig.ValueList then
      for _, val in pairs(tableConfig.ValueList) do
        table.insert(paramConfig.valueList, val)
      end
    end
    return paramConfig
  end
  return {}
end

-- Original source @RoomLogic.lua, lines 535-545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetTemplateIdListByMode]
RoomLogic.GetTemplateIdListByMode = function(mode)
  local templateIdList = {}
  if mode and mode.game_mode then
    templateIdList = Server.RoomServer:GetTemplateListByMatchModeId(mode.match_mode_id)
    templateIdList = setdefault(templateIdList, {})
    if not next(templateIdList) then
      logerror("RoomLogic.GetTemplateIdListByMode() 模式模板列表为空 modeid = " .. mode.match_mode_id)
    end
  end
  return templateIdList
end

-- Original source @RoomLogic.lua, lines 547-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetAdvancedParamConfigList]
RoomLogic.GetAdvancedParamConfigList = function(templeteID)
  if not templeteID then
    return {}
  end
  local paramConfigList = {}
  local RoomParamGroup = Module.Room.Config.RoomParamGroupTable or Facade.TableManager:GetTable("RoomParamGroup")
  if RoomParamGroup then
    for id, templete in pairs(RoomParamGroup) do
      if templete.TemplateID == templeteID then
        local tableConfig = RoomLogic.GetParamConfigByParamID(templete.ParamID)
        local curMode = Server.RoomServer:GetCurMatchGameMode()
        local modeLimit = tableConfig.ModeLimit
        if modeLimit == 0 or modeLimit == curMode then
          local paramConfig = {
            id = tonumber(id),
            paramId = tableConfig.ParamID,
            paramType = tableConfig.ParamType,
            title = tableConfig.ParamName,
            switchType = tableConfig.SwitchType,
            valueType = tableConfig.ValueType,
            defaultValue = tableConfig.DefaultValue,
            optionListName = tableConfig.OptionListName,
            valueList = tableConfig.ValueList,
            limitValue = tableConfig.LimitValue,
            stepLength = tableConfig.StepLength
          }
          paramConfig.optionListName = {}
          paramConfig.valueList = {}
          if tableConfig.OptionListName then
            for _, name in pairs(tableConfig.OptionListName) do
              table.insert(paramConfig.optionListName, name)
            end
          end
          if tableConfig.ValueList then
            for _, val in pairs(tableConfig.ValueList) do
              table.insert(paramConfig.valueList, val)
            end
          end
          table.insert(paramConfigList, paramConfig)
        else
          logwarning("RoomLogic.GetAdvancedParamConfigList() 非当前模式可用高级参数 paramId = ", tableConfig.ParamID, " modeLimit = ", modeLimit, " curMode = ", curMode)
        end
      end
    end
  end
  table.sort(paramConfigList, function(LP, RP)
    if LP.id and RP.id and LP.id < RP.id then
      return true
    else
      return false
    end
  end)
  return paramConfigList
end

-- Original source @RoomLogic.lua, lines 604-615.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetCurParamConfigByType]
RoomLogic.GetCurParamConfigByType = function(paramType)
  local templateId = Server.RoomServer:GetTemplateID()
  local paramConfigList = RoomLogic.GetAdvancedParamConfigList(templateId)
  for _, config in pairs(paramConfigList) do
    if config.paramType == paramType then
      local cachedDefaultVal = Module.Room.Field:GetRoomAdvancedParamsSettingsByParamId(config.paramId)
      config.defaultValue = cachedDefaultVal and cachedDefaultVal or config.defaultValue
      return config
    end
  end
  return nil
end

-- Original source @RoomLogic.lua, lines 617-627.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetParamConfigByParamID]
RoomLogic.GetParamConfigByParamID = function(paramId)
  local RoomParam = Module.Room.Config.RoomParamTable or Facade.TableManager:GetTable("RoomParam")
  if RoomParam then
    for _, param in pairs(RoomParam) do
      if param.ParamID == paramId then
        return param
      end
    end
  end
  return {}
end

-- Original source @RoomLogic.lua, lines 629-645.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:GetRoomFormattedParam]
RoomLogic.GetRoomFormattedParam = function()
  local mapParamId2Val = Module.Room.Field:GetRoomAdvancedParamsSettings()
  local formattedParams = {}
  for paramId, val in pairs(mapParamId2Val) do
    local paramKeyVal = {
      ParamID = paramId,
      ParamType = RoomLogic.GetParamConfigByParamID(paramId) and RoomLogic.GetParamConfigByParamID(paramId).ParamType or 0,
      ParamValue = val
    }
    table.insert(formattedParams, paramKeyVal)
  end
  local roomParam = {
    TemplateID = Module.Room.Field:GetRoomAdvancedSelectedTemplateId(),
    ParamList = formattedParams
  }
  return roomParam
end

-- Original source @RoomLogic.lua, lines 647-694.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoomModule.Logic.RoomLogic][string:InitCreateBasicRoomParams]
RoomLogic.InitCreateBasicRoomParams = function()
  local roomName = ""
  local MAX_NAME_LENGTH = Module.Room.Config.MAX_NAME_LENGTH
  local nickName = Server.RoleInfoServer.nickName
  if nickName and MAX_NAME_LENGTH < #nickName then
    nickName = string.sub(nickName, 1, 7)
  end
  nickName = setdefault(nickName, "")
  roomName = tostring(StringUtil.Key2StrFormat(Module.Room.Config.Loc.Room, {playername = nickName}))
  local gameRule
  local curMatchGameMode = Server.RoomServer:GetCurMatchGameMode()
  curMatchGameMode = setdefault(curMatchGameMode, MatchGameMode.WorldGameMode)
  local gameRuleTree = Server.RoomServer:GetMatchModeTableByGameMode(curMatchGameMode)
  local gameRuleList = {}
  if gameRuleTree then
    for gameRule, v in pairs(gameRuleTree) do
      table.insert(gameRuleList, gameRule)
    end
    table.sort(gameRuleList)
  end
  if 0 < #gameRuleList then
    gameRule = gameRuleList[1]
  end
  local mode
  local gameRule2Mode = Server.RoomServer:GetGameRule2ModeMap(curMatchGameMode)
  if gameRule then
    local modeList = gameRule2Mode[gameRule]
    if modeList and 0 < #modeList then
      mode = modeList[1]
    end
  end
  if roomName and gameRule and mode then
    local param = {
      roomName = roomName,
      isPublic = true,
      roomPwd = nil,
      gameRule = gameRule,
      mode = mode,
      isAllowEdit = true
    }
    Module.Room.Field:SetRoomBasicSettings(param)
  end
end

return RoomLogic
