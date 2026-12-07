-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.Logic.ChatLogic
-- Debug sources: @ChatLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatLogic = {}

-- Original source @ChatLogic.lua, lines 16-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:CombineTextAndEmoji]
ChatLogic.CombineTextAndEmoji = function(chatMsg, wrapnum, offset, isSocialButton)
  wrapnum = setdefault(wrapnum, 40)
  offset = setdefault(offset, 0)
  isSocialButton = setdefault(isSocialButton, false)
  local text = ""
  local startPos = 1
  local endPos = string.len(chatMsg.text)
  if chatMsg.emoji_list then
    local length = offset
    local rownum = 1
    for _, emoji in ipairs(chatMsg.emoji_list) do
      local emojiIndex = emoji.emoji_id
      endPos = emoji.position
      if ChatLogic.CheckEmojiValid(emojiIndex, endPos) then
        local textsplit = string.sub(chatMsg.text, startPos, endPos)
        text = text .. textsplit
        length = length + StringUtil.GetRealWidth(textsplit)
        length = length + 2
        if length > wrapnum * rownum then
          text = text .. "\n"
          rownum = rownum + 1
          length = 0
        end
        local templateStyle = IsHD() and Module.Chat.Config.EEmojiStyleConfig.NewPC or Module.Chat.Config.EEmojiStyleConfig.NewMobile
        local originEmojiStr = StringUtil.Key2StrFormat(templateStyle, {emojiIndex = emojiIndex})
        if isSocialButton then
        end
        text = text .. originEmojiStr
        startPos = endPos + 1
      end
    end
  end
  if startPos <= string.len(chatMsg.text) then
    text = text .. string.sub(chatMsg.text, startPos)
  end
  return ChatLogic.CombineTextAndWeaponCode(chatMsg, text, isSocialButton)
end

-- Original source @ChatLogic.lua, lines 69-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:CheckEmojiValid]
ChatLogic.CheckEmojiValid = function(emojiIndex, pos)
  if not emojiIndex or not pos then
    return false
  end
  local min, max = Module.Chat.Field:GetEmojiIdRange()
  if emojiIndex < min or emojiIndex > max then
    return false
  end
  if pos < 0 then
    return false
  end
  return true
end

-- Original source @ChatLogic.lua, lines 87-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:LazyGetPresetChatDatatable]
ChatLogic.LazyGetPresetChatDatatable = function()
  if #Module.Chat.Config.presetChatTable <= 0 then
    Module.Chat.Config.presetChatTable = {
      [0] = Facade.TableManager:GetTable("PresetChat"),
      [1] = Facade.TableManager:GetTable("PresetChatSOL"),
      [2] = Facade.TableManager:GetTable("PresetChat"),
      [3] = Facade.TableManager:GetTable("PresetChatRaid"),
      [4] = Facade.TableManager:GetTable("PresetChatBattle"),
      [5] = Facade.TableManager:GetTable("PresetChat"),
      [10] = Facade.TableManager:GetTable("PresetChatAuto")
    }
  end
  return Module.Chat.Config.presetChatTable
end

-- Original source @ChatLogic.lua, lines 104-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:ResolvePresetChat]
ChatLogic.ResolvePresetChat = function(preset_msg)
  local presetID = preset_msg.preset_id
  local tableID = preset_msg.params[1]
  local content = ""
  local presetChatTableValue = ChatLogic.LazyGetPresetChatDatatable()
  if presetChatTableValue[tableID] and presetChatTableValue[tableID][presetID] then
    content = presetChatTableValue[tableID][presetID].PresetChat
  else
    logerror(string.format("ChatLogic Can not Find %s in presettabel %s", presetID, tableID))
  end
  if #preset_msg.params > 1 and string.find(content, "%%s") then
    content = string.format(content, preset_msg.params[2])
  else
    logerror(string.format("ChatLogic Can not Find %%s for extraparam in table:%s,presetid%s", tableID, presetID))
  end
  return content
end

-- Original source @ChatLogic.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:InvalidSpaceMsgCheck]
ChatLogic.InvalidSpaceMsgCheck = function(chatMsg)
  return string.match(chatMsg, "^%s*$") ~= nil
end

-- Original source @ChatLogic.lua, lines 126-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:InvalidMsgCheck]
ChatLogic.InvalidMsgCheck = function(chatMsg)
  local checkResult = false
  if ChatLogic.InvalidSpaceMsgCheck(chatMsg) then
    checkResult = true
  end
  return checkResult
end

-- Original source @ChatLogic.lua, lines 135-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:CombineTextAndWeaponCode]
ChatLogic.CombineTextAndWeaponCode = function(chatMsg, originText, isSocialButton)
  local gunSharingCode = chatMsg.gun_sharingcode_text
  if gunSharingCode and gunSharingCode ~= "" then
    local targetStr = ChatLogic.GetWeaponCodeMapKey(chatMsg, gunSharingCode, originText, isSocialButton)
    if targetStr == "" then
      return originText
    end
    chatMsg.custom_chat_weaponCode = gunSharingCode
    return targetStr
  end
  return originText
end

-- Original source @ChatLogic.lua, lines 153-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:GetWeaponCodeMapKey]
ChatLogic.GetWeaponCodeMapKey = function(chatMsg, gunSharingCode, originTextStr, isSocialButton)
  local itemId = chatMsg.prop.id
  local shouldSelectSelf = chatMsg.sender_id == Server.AccountServer:GetPlayerId()
  if IsHD() then
    shouldSelectSelf = false
  end
  if isSocialButton then
    shouldSelectSelf = false
  end
  local itemSubType = ItemHelperTool.GetSubTypeById(itemId)
  local mapStr = ""
  local EWeaponSmallIconMapConfig = Module.Chat.Config.EWeaponSmallIconMapConfig
  if itemSubType == ItemConfig.EWeaponItemType.Rifle then
    mapStr = shouldSelectSelf and EWeaponSmallIconMapConfig.RifleSelf or EWeaponSmallIconMapConfig.Rifle
  elseif itemSubType == ItemConfig.EWeaponItemType.Submachine then
    mapStr = shouldSelectSelf and EWeaponSmallIconMapConfig.SubmachineSelf or EWeaponSmallIconMapConfig.Submachine
  elseif itemSubType == ItemConfig.EWeaponItemType.Shotgun then
    mapStr = shouldSelectSelf and EWeaponSmallIconMapConfig.ShotgunSelf or EWeaponSmallIconMapConfig.Shotgun
  elseif itemSubType == ItemConfig.EWeaponItemType.PrecisionShootingRifle then
    mapStr = shouldSelectSelf and EWeaponSmallIconMapConfig.PrecisionShootingRifleSelf or EWeaponSmallIconMapConfig.PrecisionShootingRifle
  elseif itemSubType == ItemConfig.EWeaponItemType.LightMachine then
    mapStr = shouldSelectSelf and EWeaponSmallIconMapConfig.LightMachineSelf or EWeaponSmallIconMapConfig.LightMachine
  elseif itemSubType == ItemConfig.EWeaponItemType.Sniper then
    mapStr = shouldSelectSelf and EWeaponSmallIconMapConfig.SniperSelf or EWeaponSmallIconMapConfig.Sniper
  elseif itemSubType == ItemConfig.EWeaponItemType.Pistol then
    mapStr = shouldSelectSelf and EWeaponSmallIconMapConfig.PistolSelf or EWeaponSmallIconMapConfig.Pistol
  elseif itemSubType == ItemConfig.EWeaponItemType.Universal then
    mapStr = shouldSelectSelf and EWeaponSmallIconMapConfig.UniversalSelf or EWeaponSmallIconMapConfig.Universal
  end
  if mapStr == "" then
    return ""
  end
  local targetDisplayCode = ChatLogic.SplitLast(gunSharingCode)
  local templateStr = shouldSelectSelf and EWeaponSmallIconMapConfig.ConstTextSelf or EWeaponSmallIconMapConfig.ConstText
  local extraSymbol = string.len(originTextStr) <= 0 and "" or "-"
  mapStr = StringUtil.Key2StrFormat(templateStr, {
    weaponId = mapStr,
    weaponName = targetDisplayCode,
    extraSymbol = extraSymbol,
    inputText = originTextStr
  })
  return mapStr
end

-- Original source @ChatLogic.lua, lines 210-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:SplitLast]
ChatLogic.SplitLast = function(str, sep)
  sep = sep or "-"
  local last_sep_pos = 0
  local start = 1
  while true do
    local s, e = string.find(str, sep, start, true)
    if not s then
      break
    end
    last_sep_pos = s
    start = e + 1
  end
  if 0 < last_sep_pos then
    return string.sub(str, 1, last_sep_pos - 1)
  else
    return ""
  end
end

-- Original source @ChatLogic.lua, lines 235-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:InitPlayerLevelInfo]
ChatLogic.InitPlayerLevelInfo = function(thePlayerInfo)
  if thePlayerInfo.custom_solLevel == nil then
    local isFriend = Module.Friend:CheckIsFriend(thePlayerInfo.player_id)
    local tempLevel = isFriend and thePlayerInfo.season_level or thePlayerInfo.season_lvl
    thePlayerInfo.custom_solLevel = tempLevel or 0
  end
  if thePlayerInfo.custom_mpLevel == nil then
    thePlayerInfo.custom_mpLevel = thePlayerInfo.level or 0
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) then
    thePlayerInfo.level = thePlayerInfo.custom_solLevel
  else
    thePlayerInfo.level = thePlayerInfo.custom_mpLevel
  end
end

-- Original source @ChatLogic.lua, lines 255-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:SetRankDataForCommonTips]
ChatLogic.SetRankDataForCommonTips = function(playerInfo)
  if not playerInfo then
    return
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) then
    local hasRankAttended = playerInfo.sol_rank_attended or playerInfo.sol_attended
    if not hasRankAttended or not playerInfo.sol_rank_score then
      playerInfo.rank_attended = playerInfo.sol_rank_attended
      return
    end
    playerInfo.rank_attended = hasRankAttended
    playerInfo.rank_score = playerInfo.sol_rank_score
  else
    local hasRankAttended = playerInfo.mp_rank_attended or playerInfo.mp_attended
    if not hasRankAttended or not playerInfo.mp_rank_score then
      playerInfo.rank_attended = playerInfo.mp_rank_attended
      return
    end
    playerInfo.rank_attended = hasRankAttended
    playerInfo.rank_score = playerInfo.mp_rank_score
  end
end

-- Original source @ChatLogic.lua, lines 302-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:AttachWidgetTo]
ChatLogic.AttachWidgetTo = function(containerWidget, adjustWidget, alignWidget, deltaSpacing, adjustAttachAlignment, alignAttachAlignment, ignoreSafePadding)
  assertlog(alignWidget, "UIUtil.AttachWidgetTo(...) alignWidget is nil, please check")
  assertlog(adjustWidget, "UIUtil.AttachWidgetTo(...) adjustWidget is nil, please check")
  deltaSpacing = setdefault(deltaSpacing, defaultDeltaSpacing)
  ignoreSafePadding = setdefault(ignoreSafePadding, false)
  local containerGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(containerWidget)
  local containerAbsPosLT = containerGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local safePadding = Facade.UIManager:GetFrameSafeZonePadding()
  local localSafePadding = containerGeometry:AbsoluteToLocal(containerAbsPosLT + FVector2D(safePadding.Left, safePadding.Bottom))
  local containerLocalSize = containerGeometry:GetLocalSize()
  local adjustWidgetSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(adjustWidget)
  adjustWidgetSlot:SetAnchors(topLeftAnchor)
  local adjustWidgetLocalPos, adjustLocalSize, adjustWidgetAlignment = UIUtil._GenWidgetCalcInfo(containerWidget, adjustWidget)
  local alignWidgetLocalPos, alignLocalSize, alignWidgetAlignment = UIUtil._GenWidgetCalcInfo(containerWidget, alignWidget)
  if alignWidgetLocalPos.X < containerLocalSize.X * 0.5 then
    adjustAttachAlignment = setdefault(adjustAttachAlignment, LuaGlobalConst.TOP_LEFT_VECTOR)
    alignAttachAlignment = setdefault(alignAttachAlignment, LuaGlobalConst.TOP_RIGHT_VECTOR)
  else
    adjustAttachAlignment = setdefault(adjustAttachAlignment, LuaGlobalConst.TOP_RIGHT_VECTOR)
    alignAttachAlignment = setdefault(alignAttachAlignment, LuaGlobalConst.TOP_LEFT_VECTOR)
  end
  if IsInEditor() then
    local boundingBoxA = {
      X = adjustWidgetLocalPos.X + -adjustWidgetAlignment.X * adjustLocalSize.X,
      Y = adjustWidgetLocalPos.Y + -adjustWidgetAlignment.Y * adjustLocalSize.Y,
      W = adjustWidgetLocalPos.X + (1 - adjustWidgetAlignment.X) * adjustLocalSize.X,
      H = adjustWidgetLocalPos.Y + (1 - adjustWidgetAlignment.Y) * adjustLocalSize.Y
    }
    local boundingBoxB = {
      X = alignWidgetLocalPos.X + -alignWidgetAlignment.X * alignLocalSize.X,
      Y = alignWidgetLocalPos.Y + -alignWidgetAlignment.Y * alignLocalSize.Y,
      W = alignWidgetLocalPos.X + (1 - alignWidgetAlignment.X) * alignLocalSize.X,
      H = alignWidgetLocalPos.Y + (1 - alignWidgetAlignment.Y) * alignLocalSize.Y
    }
    loginfo("UIUtil.AttachWidgetTo")
    loginfo("----------------------boundingBoxA：", boundingBoxA.X, boundingBoxA.Y, boundingBoxA.W, boundingBoxA.H)
    loginfo("----------------------boundingBoxB：", boundingBoxB.X, boundingBoxB.Y, boundingBoxB.W, boundingBoxB.H)
  end
  local targetLocalPos = FVector2D(0, 0)
  targetLocalPos.X = alignWidgetLocalPos.X - alignWidgetAlignment.X * alignLocalSize.X
  targetLocalPos.Y = alignWidgetLocalPos.Y - alignWidgetAlignment.Y * alignLocalSize.Y
  targetLocalPos.X = targetLocalPos.X + adjustWidgetAlignment.X * adjustLocalSize.X
  targetLocalPos.Y = targetLocalPos.Y + adjustWidgetAlignment.Y * adjustLocalSize.Y
  targetLocalPos.X = targetLocalPos.X + alignAttachAlignment.X * (alignLocalSize.X + deltaSpacing.X)
  targetLocalPos.Y = targetLocalPos.Y + alignAttachAlignment.Y * (alignLocalSize.Y + deltaSpacing.Y)
  targetLocalPos.X = targetLocalPos.X - adjustAttachAlignment.X * (adjustLocalSize.X + deltaSpacing.X)
  targetLocalPos.Y = targetLocalPos.Y - adjustAttachAlignment.Y * (adjustLocalSize.Y + deltaSpacing.Y)
  if not ignoreSafePadding then
    targetLocalPos.X = targetLocalPos.X - localSafePadding.X
    targetLocalPos.Y = targetLocalPos.Y + localSafePadding.Y
  end
  adjustWidgetSlot:SetPosition(targetLocalPos)
end

-- Original source @ChatLogic.lua, lines 390-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:CalTheLegalAttachConfig]
ChatLogic.CalTheLegalAttachConfig = function(dragBtn, secondaryWiget, bpWidget, offset)
  local dragBtnGeometry = dragBtn:GetCachedGeometry()
  local dragBtnAbsolutePos = dragBtnGeometry:GetAbsolutePosition()
  local rootGeometry = bpWidget:GetCachedGeometry()
  local rootSize = rootGeometry:GetLocalSize()
  local childInRootPos = USlateBlueprintLibrary.AbsoluteToLocal(rootGeometry, dragBtnAbsolutePos)
  local childGeometry = secondaryWiget:GetCachedGeometry()
  local childSize = childGeometry:GetLocalSize() * secondaryWiget.RenderTransform.Scale
  local center = FVector2D(0.0, 0.5)
  local anchor = FVector2D(0.0, 0.0)
  local offsetX = offset.X
  if childSize.X + offsetX < childInRootPos.X then
    center.X = 0.0
    anchor.X = 1.0
  else
    center.X = 1.0
    anchor.X = 0.0
  end
  local offsetY = offset.Y
  if childSize.Y + offsetY < rootSize.Y - childInRootPos.Y then
    center.Y = 0.5
    anchor.Y = 0.0
  else
    center.Y = 0.5
    anchor.Y = 1.0
  end
  return anchor, center
end

-- Original source @ChatLogic.lua, lines 431-532.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:AttachGvoiceWidgetTo]
ChatLogic.AttachGvoiceWidgetTo = function(containerWidget, panelWigdget, parentWidget, bpWidget, deltaSpacing, ignoreSafePadding, bCamp)
  local screenSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
  local parentWidgetGeometry = parentWidget:GetCachedGeometry()
  local parentWidgetAbsolutePos = parentWidgetGeometry:GetAbsolutePosition()
  local rootGeometry = bpWidget:GetCachedGeometry()
  local rootSize = rootGeometry:GetLocalSize()
  local childInRootPos = USlateBlueprintLibrary.AbsoluteToLocal(rootGeometry, parentWidgetAbsolutePos)
  local childGeometry = panelWigdget:GetCachedGeometry()
  local childSize = childGeometry:GetLocalSize() * panelWigdget.RenderTransform.Scale
  local center = FVector2D(0.0, 0.5)
  local anchor = FVector2D(0.0, 0.0)
  if childInRootPos.X < screenSize.X * 0.5 then
    center.X = 1.0
    anchor.X = 0.0
  else
    center.X = 0.0
    anchor.X = 1.0
  end
  if childInRootPos.Y < screenSize.Y * 0.5 then
    center.Y = 0.5
    anchor.Y = 0.0
  else
    center.Y = 0.5
    anchor.Y = 1.0
  end
  if bCamp and 0.5 < anchor.X then
    deltaSpacing.X = deltaSpacing.X + childSize.X
  end
  local adjustAttachAlignment = anchor
  local alignAttachAlignment = center
  local containerGeometry = UWidgetLayoutLibrary.GetViewportWidgetGeometry(containerWidget)
  local containerAbsPosLT = containerGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  local safePadding = Facade.UIManager:GetFrameSafeZonePadding()
  local localSafePadding = containerGeometry:AbsoluteToLocal(containerAbsPosLT + FVector2D(safePadding.Left, safePadding.Bottom))
  local containerLocalSize = containerGeometry:GetLocalSize()
  local adjustWidgetSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(panelWigdget)
  adjustWidgetSlot:SetAnchors(topLeftAnchor)
  local adjustWidgetLocalPos, adjustLocalSize, adjustWidgetAlignment = UIUtil._GenWidgetCalcInfo(containerWidget, panelWigdget)
  local alignWidgetLocalPos, alignLocalSize, alignWidgetAlignment = UIUtil._GenWidgetCalcInfo(containerWidget, parentWidget)
  local targetLocalPos = FVector2D(0, 0)
  targetLocalPos.X = alignWidgetLocalPos.X - alignWidgetAlignment.X * alignLocalSize.X
  targetLocalPos.Y = alignWidgetLocalPos.Y - alignWidgetAlignment.Y * alignLocalSize.Y
  targetLocalPos.X = targetLocalPos.X + adjustWidgetAlignment.X * adjustLocalSize.X
  targetLocalPos.Y = targetLocalPos.Y + adjustWidgetAlignment.Y * adjustLocalSize.Y
  targetLocalPos.X = targetLocalPos.X + alignAttachAlignment.X * (alignLocalSize.X + deltaSpacing.X)
  targetLocalPos.Y = targetLocalPos.Y + alignAttachAlignment.Y * (alignLocalSize.Y + deltaSpacing.Y)
  targetLocalPos.X = targetLocalPos.X - adjustAttachAlignment.X * (adjustLocalSize.X + deltaSpacing.X)
  targetLocalPos.Y = targetLocalPos.Y - adjustAttachAlignment.Y * (adjustLocalSize.Y + deltaSpacing.Y)
  if not ignoreSafePadding then
    targetLocalPos.X = targetLocalPos.X - localSafePadding.X
    targetLocalPos.Y = targetLocalPos.Y + localSafePadding.Y
  end
  local panelHeight = childSize.Y
  if panelHeight > containerLocalSize.Y then
    if targetLocalPos.Y < 0 then
      targetLocalPos.Y = 0
    end
  else
    local maxY = containerLocalSize.Y - panelHeight
    if targetLocalPos.Y < 0 then
      targetLocalPos.Y = 0
    elseif maxY < targetLocalPos.Y then
      targetLocalPos.Y = maxY
    end
  end
  adjustWidgetSlot:SetPosition(targetLocalPos)
end

-- Original source @ChatLogic.lua, lines 534-538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:RemoveUnofficialEmojiStr]
ChatLogic.RemoveUnofficialEmojiStr = function(preSendStr)
  local emoji_pattern = "[�-�][�-�][�-�][�-�]"
  preSendStr = string.gsub(preSendStr, emoji_pattern, "")
  return preSendStr
end

-- Original source @ChatLogic.lua, lines 542-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:BuildLocalPlayerInfo]
ChatLogic.BuildLocalPlayerInfo = function()
  local playerSimpleInfo = {
    player_id = Server.AccountServer:GetPlayerId(),
    nick_name = Server.RoleInfoServer.nickName,
    pic_url = Server.RoleInfoServer.picUrl,
    level = Server.RoleInfoServer.accountLevel,
    season_lvl = Server.RoleInfoServer.seasonLevel,
    gender = Server.RoleInfoServer.gender,
    safehouse_degree = 0,
    sol_rank_attended = Server.RankingServer:GetHasAttended(),
    sol_rank_score = Server.RankingServer:GetRankScore(),
    mp_rank_attended = Server.TournamentServer:GetHasAttended(),
    mp_rank_score = Server.TournamentServer:GetRankScore()
  }
  return playerSimpleInfo
end

-- Original source @ChatLogic.lua, lines 560-574.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:ExtractLastNElements]
ChatLogic.ExtractLastNElements = function(originTable, targetNum)
  local originLen = #originTable
  if targetNum >= originLen then
    return originTable
  end
  local newTable = {}
  for i = originLen - targetNum + 1, originLen do
    table.insert(newTable, originTable[i])
  end
  return newTable
end

-- Original source @ChatLogic.lua, lines 577-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:ExtractLastNMsgList_PC]
ChatLogic.ExtractLastNMsgList_PC = function(msgList, targetNum)
  if not IsHD() then
    return msgList
  end
  return ChatLogic.ExtractLastNElements(msgList, targetNum)
end

-- Original source @ChatLogic.lua, lines 586-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:NormalizeTimestampSec]
ChatLogic.NormalizeTimestampSec = function(timestamp)
  local value = tonumber(timestamp) or 0
  if value <= 0 then
    return 0
  end
  if 9999999999 < value then
    value = math.floor(value / 1000)
  end
  return math.floor(value)
end

-- Original source @ChatLogic.lua, lines 600-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:GetPCTimeTipTimestampSec]
ChatLogic.GetPCTimeTipTimestampSec = function(chatMsg)
  if not chatMsg then
    return 0
  end
  local timestamp = chatMsg.timestamp
  if chatMsg.content and chatMsg.content.timestamp then
    timestamp = chatMsg.content.timestamp
  end
  return ChatLogic.NormalizeTimestampSec(timestamp)
end

-- Original source @ChatLogic.lua, lines 614-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:ShouldParticipatePCTimeTip]
ChatLogic.ShouldParticipatePCTimeTip = function(chatMsg, options)
  if not chatMsg then
    return false
  end
  if chatMsg.custom_chat_channel == ChatChannelType.RecruitmentChat then
    return false
  end
  if chatMsg.content and chatMsg.content.flag == 1 then
    return false
  end
  return true
end

-- Original source @ChatLogic.lua, lines 633-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:RefreshPCTimeTipFlags]
ChatLogic.RefreshPCTimeTipFlags = function(chatList, options)
  if type(chatList) ~= "table" then
    return
  end
  local lastShownTimeSec
  for _, chatMsg in ipairs(chatList) do
    if type(chatMsg) == "table" then
      local shouldParticipate = ChatLogic.ShouldParticipatePCTimeTip(chatMsg, options)
      local currentTsSec = ChatLogic.GetPCTimeTipTimestampSec(chatMsg)
      chatMsg.pc_show_time_ts_sec = currentTsSec
      chatMsg.pc_should_show_time = false
      if shouldParticipate and 0 < currentTsSec then
        if lastShownTimeSec == nil then
          chatMsg.pc_should_show_time = true
          lastShownTimeSec = currentTsSec
        elseif 600 < currentTsSec - lastShownTimeSec then
          chatMsg.pc_should_show_time = true
          lastShownTimeSec = currentTsSec
        end
      end
    end
  end
end

-- Original source @ChatLogic.lua, lines 661-682.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:ExtractRightRecruitData]
ChatLogic.ExtractRightRecruitData = function(originDataList)
  if not IsHD() then
    return nil
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local isSolMode = Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) and true or false
  local newTargetList = {}
  for _, value in ipairs(originDataList) do
    if value.custom_chat_channel == ChatChannelType.RecruitmentChat then
      if not isSolMode and value.filter.bIsMP then
        table.insert(newTargetList, value)
      elseif isSolMode and not value.filter.bIsMP then
        table.insert(newTargetList, value)
      end
    else
      table.insert(newTargetList, value)
    end
  end
  return newTargetList
end

-- Original source @ChatLogic.lua, lines 685-699.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:IsInGameStage]
ChatLogic.IsInGameStage = function()
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if not gameState then
    return false
  end
  local isInGameBool = gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Breakthrough or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_SOL or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Raid or gameState.DFMGamePlayerMode == EDFMGamePlayMode.GamePlayMode_Conquest
  return isInGameBool
end

-- Original source @ChatLogic.lua, lines 702-712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:AddCommanderPrefix]
ChatLogic.AddCommanderPrefix = function(playerId, strText, isCampChannel)
  if ChatLogic.GetCommanderCharacterId() == Luautils.GetOverInt64String(playerId) then
    if isCampChannel then
      strText = string.format("<dfmrichtext type=\"img\" id=\"Ccommander\" orgsize=\"true\"/>%s", strText)
    else
      strText = string.format("<dfmrichtext type=\"img\" id=\"Ccommander_Team\" orgsize=\"true\"/>%s", strText)
    end
  end
  return strText
end

-- Original source @ChatLogic.lua, lines 715-748.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:GetCommanderCharacterId]
ChatLogic.GetCommanderCharacterId = function()
  local isCommandMode = Module.GVoice:IsCommanderGameMode()
  if not isCommandMode then
    return nil
  end
  local playerState = Facade.GameFlowManager:GetPlayerState()
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if not gameState or playerState == nil then
    return nil
  end
  local targetPlayerId
  local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
  local campValue = playerState:GetCamp()
  if battleFieldCommanderDataComponent and campValue then
    local commanderCharacter = battleFieldCommanderDataComponent:GetCommanderCharacter(campValue)
    if isvalid(commanderCharacter) and commanderCharacter and commanderCharacter.GetUinForLua then
      targetPlayerId = Luautils.GetOverInt64String(commanderCharacter:GetUinForLua())
    end
  end
  return targetPlayerId
end

-- Original source @ChatLogic.lua, lines 751-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:SecondTryToGetCommanderPlayerId]
ChatLogic.SecondTryToGetCommanderPlayerId = function()
  local playerState = Facade.GameFlowManager:GetPlayerState()
  if playerState == nil then
    return nil
  end
  local memberInfoList = playerState.CampMemberInfoList
  if memberInfoList then
    for _, memberInfo in pairs(memberInfoList) do
      if isvalid(memberInfo) and isvalid(memberInfo.PS) and memberInfo.PS.IsCommander and memberInfo.PS:IsCommander() then
        return memberInfo.PlayerUin
      end
    end
  end
  return nil
end

-- Original source @ChatLogic.lua, lines 770-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:FullRemarkNameText]
ChatLogic.FullRemarkNameText = function(originNameTxt, remarkName)
  local modeStr = "{remarkName}[{nickName}]"
  local targetTxt = StringUtil.Key2StrFormat(modeStr, {remarkName = remarkName, nickName = originNameTxt})
  return targetTxt
end

-- Original source @ChatLogic.lua, lines 784-805.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:InGameInviteContentMake]
ChatLogic.InGameInviteContentMake = function(locText, modeName, elementState)
  local elementStateTxt = Module.Chat.Config.Loc.InGameInviteStatePending
  if elementState == Module.Team.Config.InGameInviteStateEnum.Agreed then
    elementStateTxt = Module.Chat.Config.Loc.InGameInviteStateAgreed
  elseif elementState == Module.Team.Config.InGameInviteStateEnum.Rejected then
    elementStateTxt = Module.Chat.Config.Loc.InGameInviteStateRejected
  elseif elementState == Module.Team.Config.InGameInviteStateEnum.Expired then
    elementStateTxt = Module.Chat.Config.Loc.InGameInviteStateExpired
  end
  local gameModeSpace = modeName == "" and "" or " "
  local contentTxt = StringUtil.Key2StrFormat(locText, {
    gameModeSpace = gameModeSpace,
    gameMode = modeName,
    state = elementStateTxt
  })
  return contentTxt
end

-- Original source @ChatLogic.lua, lines 808-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:InGameInviteChatMsgMake]
ChatLogic.InGameInviteChatMsgMake = function(dataValue, isAbridget, shouldQuick)
  Abridget = setdefault(Abridget, false)
  shouldQuick = setdefault(shouldQuick, false)
  local modeName = Module.Team.Field.GameTeamInviteViewModel:GetTargetModeStr(dataValue) or ""
  local targetLocText = Module.Chat.Config.Loc.InGamePreBookInviteChat
  if dataValue.inviteType == "TeamApply" then
    targetLocText = Module.Chat.Config.Loc.InGamePreBookApplyChat
  end
  local displayContent = ""
  if shouldQuick then
    local elementStateTxt = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.InGamePreBookShotcutKeys, {
      agreeKey = ChatLogic.GetInGameInviteQuickKey("QuickResYes"),
      rejectKey = ChatLogic.GetInGameInviteQuickKey("QuickResNo")
    })
    local gameModeSpace = modeName == "" and "" or " "
    displayContent = StringUtil.Key2StrFormat(targetLocText, {
      gameModeSpace = gameModeSpace,
      gameMode = modeName,
      state = elementStateTxt
    })
  elseif not isAbridget then
    displayContent = ChatLogic.InGameInviteContentMake(targetLocText, modeName, dataValue.custom_invitestate)
  else
    local elementStateTxt = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.InGamePreBookInviteAbridget, {
      timeValue = Module.Social.Config.DEFAULT_APPOINT_COLD_TIME
    })
    local gameModeSpace = modeName == "" and "" or " "
    displayContent = StringUtil.Key2StrFormat(targetLocText, {
      gameModeSpace = gameModeSpace,
      gameMode = modeName,
      state = elementStateTxt
    })
  end
  local showTxt = string.format("<customstyle color=\"Color_Chat_Friend\">%s：</>%s", ChatLogic.GetInGameInviteOrApplyNickName(dataValue), displayContent)
  showTxt = string.format("<dfmrichtext type=\"img\" width=\"40\" height=\"40\" id=\"MakeAppointment\" orgsize=\"false\"/>%s", showTxt)
  return showTxt
end

-- Original source @ChatLogic.lua, lines 862-884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:GetInGameInviteOrApplyNickName]
ChatLogic.GetInGameInviteOrApplyNickName = function(dataValue)
  local nickName = ""
  local playerId
  if not dataValue or not dataValue.inviteType then
    return nickName
  end
  if dataValue.inviteType == "TeamInvite" and dataValue.Inviter then
    nickName = dataValue.Inviter.nick_name or ""
    playerId = dataValue.Inviter.player_id or dataValue.InviterID
  elseif dataValue.apply_player then
    nickName = dataValue.apply_player.nick_name or ""
    playerId = dataValue.apply_player.player_id
  end
  if IsPS5Family() and playerId then
    local ps5OnlineId = ChatLogic.GetPS5OnlineIdByOpenId(playerId)
    if ps5OnlineId then
      nickName = ps5OnlineId
    end
  end
  return nickName
end

-- Original source @ChatLogic.lua, lines 886-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:GetPS5OnlineIdByOpenId]
ChatLogic.GetPS5OnlineIdByOpenId = function(openId)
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

-- Original source @ChatLogic.lua, lines 902-948.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:GetNameWithTeamPrefixInCommander]
ChatLogic.GetNameWithTeamPrefixInCommander = function(playerId, originName, isCampChannel)
  if not isCampChannel then
    return originName
  end
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if not gameState then
    return originName
  end
  local playerState = UGameplayBlueprintHelper.GetPlayerStateByUinStr(GetWorld(), playerId)
  if playerState == nil or not playerState.TeamId then
    return originName
  end
  local teamText = ""
  local battleFieldCommanderDataComponent = gameState:GetCommanderComponent()
  if battleFieldCommanderDataComponent then
    teamText = battleFieldCommanderDataComponent:BPGetTeamNameByTeamId(playerState.TeamId) or ""
    teamText = teamText and StringUtil.Key2StrFormat(Module.Chat.Config.Loc.InGameTeamNumPrefix, {
      teamText = teamText,
      Symbol = "·",
      nickName = ""
    })
  end
  return teamText .. originName
end

-- Original source @ChatLogic.lua, lines 951-1011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:ChatSetCommonFlatRankContent]
ChatLogic.ChatSetCommonFlatRankContent = function(playerInfo, rankWidgetInst)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) then
    if Server.GameModeServer:CheckMatchModeIsPeakRank() then
      local hasPeakRankAttended = playerInfo.peak_rank_attended
      if hasPeakRankAttended then
        if rankWidgetInst then
          rankWidgetInst:SetPeakIconByScore(playerInfo.peak_rank_score)
        end
      elseif rankWidgetInst then
        rankWidgetInst:SetPeakIconNone()
      end
      return
    end
    local hasRankAttended = playerInfo.sol_rank_attended or playerInfo.sol_attended
    if not hasRankAttended or not playerInfo.sol_rank_score then
      if rankWidgetInst then
        rankWidgetInst:SetRankIconNone()
      end
      return
    end
    if rankWidgetInst then
      rankWidgetInst:SetRankingIconByScore(playerInfo.sol_rank_score)
    end
  else
    local showCommander = playerInfo.show_commander_rank_points
    if showCommander and showCommander == 1 then
      local mpCommanderScore = playerInfo.mp_commander_score
      if mpCommanderScore and rankWidgetInst then
        rankWidgetInst:SetCommanderIconByScore(mpCommanderScore)
      end
      return
    end
    local hasRankAttended = playerInfo.mp_rank_attended or playerInfo.mp_attended
    if not hasRankAttended or not playerInfo.mp_rank_score then
      if rankWidgetInst then
        rankWidgetInst:SetRankIconNone()
      end
      return
    end
    if rankWidgetInst then
      rankWidgetInst:SetTournamentIconByScore(playerInfo.mp_rank_score)
    end
  end
end

-- Original source @ChatLogic.lua, lines 1014-1031.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:GetInGameInviteQuickKey]
ChatLogic.GetInGameInviteQuickKey = function(targetKey)
  local UDFHDKeySettingManager = import("DFHDKeySettingManager")
  local DFHDKeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  local UDFHDKeyIconManager = import("DFHDKeyIconManager")
  local DFHDKeyIconMgr = UDFHDKeyIconManager.Get(GetGameInstance())
  local KeysStr = ""
  local SettingRow = DFHDKeySettingMgr:GetRowByActionOrAxisName(targetKey, 0, true)
  local Keys = DFHDKeySettingMgr.GetValidKeysFromSettingRow(SettingRow, 0)
  for index, value in ipairs(Keys) do
    KeysStr = KeysStr .. DFHDKeyIconMgr:GetNameByFKey(value)
    if index < #Keys then
      KeysStr = KeysStr .. "+"
    end
  end
  return KeysStr
end

-- Original source @ChatLogic.lua, lines 1033-1042.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:GetPlayerName]
ChatLogic.GetPlayerName = function(senderId)
  local playerState = UGameplayBlueprintHelper.GetPlayerStateByUinStr(GetWorld(), senderId)
  local rstTxt = ""
  if playerState then
    rstTxt = playerState:GetPlayerNameOverride()
  end
  return rstTxt
end

-- Original source @ChatLogic.lua, lines 1044-1051.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.Logic.ChatLogic][string:CanConvinentWeaponCode]
ChatLogic.CanConvinentWeaponCode = function()
  if Server.MatchServer:GetIsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.Chat.Config.Loc.ChatImportCodeInMatch)
    return false
  end
  return true
end

return ChatLogic
