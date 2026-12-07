-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FriendModule.Logic.DynamicLogic
-- Debug sources: @DynamicLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DynamicLogic = {}

-- Original source @DynamicLogic.lua, lines 27-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetSelfDynamicData]
DynamicLogic.GetSelfDynamicData = function(refreshType)
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData ~= nil and refreshType == nil then
    return dynamicData
  end
  if refreshType == nil then
    logerror("DynamicLogic.GetSelfDynamicData refreshType is nil! Maybe SelfDynamicData doesn't init!")
    return nil
  end
  local existHeroIds = Module.Friend.Field:GetExistHeroIds()
  if existHeroIds == nil then
    existHeroIds = {}
    for k, v in PlayerMomentsTextTable:LessGCPairs() do
      local heroId = v.TextParam2
      if existHeroIds[heroId] == nil and heroId ~= 0 and heroId ~= 999 then
        existHeroIds[heroId] = true
      end
    end
    Module.Friend.Field:SetExistHeroIds(existHeroIds)
  end
  if dynamicData == nil then
    dynamicData = {
      itemList = {},
      interactiveList = {},
      dynamicIdHash = {},
      rawDynamicIdHash = {},
      SelectID = 0
    }
  end
  local rawData = Server.FriendServer:GetSelfDynamicRawData()
  local RefreshTypeEnum = Server.FriendServer.DynamicRefreshType
  if refreshType == RefreshTypeEnum.All or refreshType == RefreshTypeEnum.OnlyItemList then
    dynamicData.itemList = {}
    dynamicData.dynamicIdHash = {}
    dynamicData.rawDynamicIdHash = {}
    dynamicData.SelectID = 0
    if rawData == nil or rawData.ItemList == nil then
      logwarning("DynamicLogic.GetSelfDynamicData rawData is nil")
      return dynamicData
    end
    for _, v in ipairs(rawData.ItemList) do
      local item = DynamicLogic._ProcessDynamicRawData(v)
      if item ~= nil then
        table.insert(dynamicData.itemList, item)
        dynamicData.dynamicIdHash[item.DynamicID] = item
        dynamicData.rawDynamicIdHash[item.DynamicID] = v
      end
    end
    dynamicData.SelectID = rawData.SelectID or 0
  end
  if refreshType == RefreshTypeEnum.All or refreshType == RefreshTypeEnum.OnlyInteractiveList then
    dynamicData.interactiveList = rawData.InteractiveList
  end
  Module.Friend.Field:SetDynamicData(dynamicData)
  return dynamicData
end

-- Original source @DynamicLogic.lua, lines 87-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:_ProcessDynamicRawData]
DynamicLogic.ProcessDynamicRawData = function(rawItem)
  if PlayerMomentsTable == nil or PlayerMomentsTextTable == nil then
    logerror("DynamicLogic._ProcessDynamicRawData FriendDynamicTable Not Found!")
    return nil
  end
  local infoA = PlayerMomentsTable[rawItem.MomentTypeID]
  if infoA == nil then
    logerror("DynamicLogic._ProcessDynamicRawData MomentTypeID is invalid:" .. rawItem.MomentTypeID)
    return nil
  end
  local TextID = DynamicLogic.GetValidTextID(rawItem.TextID, rawItem.MomentTypeID, rawItem.PickUpSourceType, rawItem.VarMap)
  rawItem.TextID = TextID
  local infoB = PlayerMomentsTextTable[rawItem.TextID]
  if infoB == nil then
    logerror("DynamicLogic._ProcessDynamicRawData TextID is invalid:" .. rawItem.TextID)
    return nil
  end
  return rawItem
end

-- Original source @DynamicLogic.lua, lines 123-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:UpdateDynamicItemDataByPraise]
DynamicLogic.UpdateDynamicItemDataByPraise = function(dynamicId)
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil then
    logerror("DynamicLogic.UpdateDynamicItemData dynamicData is nil")
    return
  end
  local rawItemData = dynamicData.rawDynamicIdHash[dynamicId]
  if rawItemData == nil then
    logerror("DynamicLogic.UpdateDynamicItemData rawItemData is nil")
    return
  end
  local itemData = dynamicData.dynamicIdHash[dynamicId]
  if itemData == nil then
    logerror("DynamicLogic.UpdateDynamicItemData itemData is nil")
    return
  end
  itemData.PraiseNum = rawItemData.PraiseNum
  itemData.PraiseList = rawItemData.PraiseList
end

-- Original source @DynamicLogic.lua, lines 144-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:_ProcessDynamicBasicData]
DynamicLogic.ProcessDynamicBasicData = function(basicText, varMap)
  local processedText = string.gsub(basicText, "{(%d+)}", function(keyStr)
    local key = tonumber(keyStr)
    if varMap[key] ~= nil then
      return DynamicLogic._ProcessDynamicSuffixData(key, varMap)
    else
      logerror("DynamicLogic._ProcessDynamicRawData VarMap NotFound Key:", key)
      return "{" .. keyStr .. "}"
    end
  end)
  return processedText
end

-- Original source @DynamicLogic.lua, lines 158-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:_ProcessDynamicSuffixData]
DynamicLogic.ProcessDynamicSuffixData = function(idx, varMap)
  if idx == nil or varMap[idx] == nil then
    logerror("DynamicLogic._ProcessDynamicSuffixData VarMap NotFound Key:", key)
    return ""
  end
  local content = varMap[idx]
  local result = content
  if idx == 1 then
    if tonumber(content) ~= nil then
      result = TimeUtil.TransTimestamp2AdaptiveTimeStr(tonumber(content))
    end
  elseif idx == 2 then
    if tonumber(content) ~= nil then
      result = Module.GameMode:GetStandardMapNameByMatchModeId(tonumber(content))
    end
  elseif idx == 3 then
    result = DynamicLogic.GetPoiName(content)
  elseif idx == 4 then
    if tonumber(content) ~= nil then
      result = ItemConfigTool.GetItemName(tonumber(content))
    end
  elseif idx == 6 then
    result = DynamicLogic.GetSourceName(content)
  elseif idx == 7 then
    if tonumber(content) ~= nil then
      result = HeroHelperTool.GetHeroName(tonumber(content))
    end
  elseif idx == 8 then
    result = LocalizeTool.GetTransStr(content)
  elseif idx == 10 then
    if tonumber(content) ~= nil then
      local boxConfig = Server.StoreServer:GetLotteryBoxConfigByID(tonumber(content))
      if boxConfig then
        result = boxConfig.BoxName
      end
    end
  elseif idx == 11 then
    result = LocalizeTool.GetTransStr(content)
    if result and result ~= "" then
      result = Module.Inventory.Config.MysticalSkinRarityTxtMapping[4] .. result
    end
  elseif idx == 12 then
    if tonumber(content) ~= nil then
      result = ItemConfigTool.GetItemName(tonumber(content))
    end
  elseif idx == 14 and tonumber(content) ~= nil then
    result = ItemConfigTool.GetItemName(tonumber(content))
  end
  return tostring(result)
end

-- Original source @DynamicLogic.lua, lines 221-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:CheckDynamicList]
DynamicLogic.CheckDynamicList = function()
  local bExistExpired = false
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil then
    logerror("DynamicLogic.CheckDynamicList dynamicData is nil")
    return bExistExpired
  end
  local dynamicLocalTime = Server.FriendServer:GetDynamicLocalTime()
  if dynamicLocalTime == 0 then
    logerror("DynamicLogic.CheckDynamicList dynamicLocalTime is 0")
    return bExistExpired
  end
  local offsetTime = os.time() - dynamicLocalTime
  for i, item in ipairs(dynamicData.itemList) do
    if 0 < item.ValidTime and 0 >= item.ValidTime - offsetTime then
      bExistExpired = true
      DynamicLogic.ExpireDynamic(dynamicData, item)
    end
  end
  return bExistExpired
end

-- Original source @DynamicLogic.lua, lines 257-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:ExpireDynamic]
DynamicLogic.ExpireDynamic = function(dynamicData, item)
  item.ValidTime = 0
  dynamicData.rawDynamicIdHash[item.DynamicID].ValidTime = 0
  if dynamicData.SelectID == item.DynamicID then
    dynamicData.SelectID = 0
    local rawData = Server.FriendServer:GetSelfDynamicRawData()
    if rawData then
      rawData.SelectID = 0
    end
  end
end

-- Original source @DynamicLogic.lua, lines 276-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetSelectDynamicData]
DynamicLogic.GetSelectDynamicData = function()
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil or dynamicData.itemList == nil then
    dynamicData = DynamicLogic.GetSelfDynamicData()
    if dynamicData == nil then
      logerror("DynamicLogic.GetSelectDynamicData dynamicData is nil")
      return nil
    end
  end
  local selectItem
  for _, v in ipairs(dynamicData.itemList) do
    if v.DynamicID == dynamicData.SelectID then
      selectItem = v
      break
    end
  end
  if selectItem then
    if DynamicLogic.IsValid(selectItem.DynamicID) then
      loginfo("DynamicLogic.GetSelectDynamicData mounted dynaicID:", selectItem.DynamicID)
      return selectItem
    else
      loginfo("DynamicLogic.GetSelectDynamicData has expired. dynamicID:", selectItem.DynamicID)
      return nil
    end
  else
    loginfo("DynamicLogic.GetSelectDynamicData no mounted.")
    return nil
  end
end

-- Original source @DynamicLogic.lua, lines 308-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:IsSelect]
DynamicLogic.IsSelect = function(dynamicId)
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil then
    logerror("DynamicLogic.IsSelect dynamicData is nil")
    return false
  end
  return dynamicData.SelectID == dynamicId
end

-- Original source @DynamicLogic.lua, lines 318-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:SendChangeSelectItemReq]
DynamicLogic.SendChangeSelectItemReq = function(DynamicId)
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil then
    logerror("DynamicLogic.SelectVisibleDynamicItem dynamicData is nil")
    return
  end
  dynamicData.SelectID = DynamicId
  Server.FriendServer:MountDynamicReq(DynamicId)
end

-- Original source @DynamicLogic.lua, lines 330-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:SendEditDynamicReq]
DynamicLogic.SendEditDynamicReq = function(dynamicId, textId)
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil then
    logerror("DynamicLogic.SendEditDynamicReq dynamicData is nil")
    return
  end
  local itemData = dynamicData.dynamicIdHash[dynamicId]
  local rawData = dynamicData.rawDynamicIdHash[dynamicId]
  if itemData == nil then
    logerror(string.format("DynamicLogic.SendEditDynamicReq dynamicId Not Found: %s", dynamicId))
    return
  end
  local basicText = DynamicLogic.GetBasicTextByTextId(textId, itemData.VarMap)
  Server.FriendServer:EditDynamicReq(dynamicId, textId, itemData, rawData, basicText)
end

-- Original source @DynamicLogic.lua, lines 351-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetValidTextID]
DynamicLogic.GetValidTextID = function(textId, momentTypeId, pickUpSourceType, varMap)
  if textId == nil or tonumber(textId) == nil then
    textId = 0
  end
  if textId ~= 0 then
    return textId
  end
  logwarning("DynamicLogic.GetValidTextID Danger!!!Not Found valid textId!")
  local sourceName = DynamicLogic.ExtractLocTableKey(varMap[6])
  for k, v in PlayerMomentsTextTable:LessGCPairs() do
    if DynamicLogic.IsMatchTextID(v, momentTypeId, pickUpSourceType, varMap, sourceName) then
      return tonumber(k)
    end
  end
  return 0
end

-- Original source @DynamicLogic.lua, lines 372-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetCurrentIconPath]
DynamicLogic.GetCurrentIconPath = function()
  local dynamicData = DynamicLogic.GetSelectDynamicData()
  if dynamicData == nil then
    return nil
  end
  return dynamicData.Icon
end

-- Original source @DynamicLogic.lua, lines 381-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetIconPathByMomentTypeId]
DynamicLogic.GetIconPathByMomentTypeId = function(momentTypeId)
  if momentTypeId == nil or tonumber(momentTypeId) == nil or momentTypeId == 0 then
    return nil
  end
  local infoA = PlayerMomentsTable[tonumber(momentTypeId)]
  if infoA == nil then
    return nil
  end
  return infoA.Icon
end

-- Original source @DynamicLogic.lua, lines 393-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetRichTextByMomentTypeId]
DynamicLogic.GetRichTextByMomentTypeId = function(momentTypeId)
  if momentTypeId == nil or tonumber(momentTypeId) == nil or momentTypeId == 0 then
    return nil
  end
  local infoA = PlayerMomentsTable[tonumber(momentTypeId)]
  if infoA == nil then
    return nil
  end
  return infoA.RichText
end

-- Original source @DynamicLogic.lua, lines 405-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetBasicTextByTextId]
DynamicLogic.GetBasicTextByTextId = function(textId, varMap)
  if textId == nil or PlayerMomentsTextTable[textId] == nil then
    return ""
  end
  local infoB = PlayerMomentsTextTable[textId]
  local basicText = LocalizeTool.GetTransStr(infoB.BasicText)
  return DynamicLogic._ProcessDynamicBasicData(basicText, varMap)
end

-- Original source @DynamicLogic.lua, lines 418-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetSuffixTextByTextId]
DynamicLogic.GetSuffixTextByTextId = function(textId, varMap)
  if textId == nil or PlayerMomentsTextTable[textId] == nil then
    return ""
  end
  local infoB = PlayerMomentsTextTable[textId]
  local suffixArray = {
    infoB.SuffixText1,
    infoB.SuffixText2,
    infoB.SuffixText3,
    infoB.SuffixText4,
    infoB.SuffixText5
  }
  local suffixText = ""
  for idx, suffix in ipairs(suffixArray) do
    if suffix == nil or suffix == "" then
    else
      local suffixNumStr = string.match(suffix, "{(%d+)}")
      if suffixNumStr then
        local suffixNum = tonumber(suffixNumStr)
        if suffixNum and varMap ~= nil then
          suffixText = suffixText .. DynamicLogic._ProcessDynamicSuffixData(suffixNum, varMap) .. "  "
        else
          logerror("DynamicLogic.GetSuffixTextByTextId VarMap NotFound SuffixKey:", suffixNum)
        end
      else
        suffixText = suffixText .. suffix .. "  "
      end
    end
  end
  return suffixText
end

-- Original source @DynamicLogic.lua, lines 452-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetRecentDynamicUnlockTime]
DynamicLogic.GetRecentDynamicUnlockTime = function()
  local rawData = Server.FriendServer:GetSelfDynamicRawData()
  if rawData == nil or rawData.ItemList == nil or #rawData.ItemList == 0 then
    return 0
  end
  return rawData.ItemList[1].VarMap[1]
end

-- Original source @DynamicLogic.lua, lines 461-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetRecentInteractiveTime]
DynamicLogic.GetRecentInteractiveTime = function()
  local rawData = Server.FriendServer:GetSelfDynamicRawData()
  if rawData == nil or rawData.InteractiveList == nil or #rawData.InteractiveList == 0 then
    return 0
  end
  return rawData.InteractiveList[1].Time
end

-- Original source @DynamicLogic.lua, lines 470-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:FormatRemainTime]
DynamicLogic.FormatRemainTime = function(remainTimestamp)
  local remainSec = tonumber(remainTimestamp) or 0
  remainSec = math.max(remainSec, 0)
  local daySec = 86400
  local hourSec = 3600
  if remainSec >= daySec then
    local day = math.floor(remainSec / daySec)
    return string.format("%d%s", day, Module.Friend.Config.DynamicDay)
  elseif remainSec >= hourSec then
    local hour = math.floor(remainSec / hourSec)
    return string.format("%d%s", hour, Module.Friend.Config.DynamicHour)
  else
    return "<1" .. Module.Friend.Config.DynamicHour
  end
end

-- Original source @DynamicLogic.lua, lines 493-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetEditTextList]
DynamicLogic.GetEditTextList = function(momentTypeId, pickUpSourceType, varMap)
  local result = {
    Ids = {},
    Text = {}
  }
  local existHeroIds = Module.Friend.Field:GetExistHeroIds()
  local sourceName = DynamicLogic.ExtractLocTableKey(varMap[6])
  for k, v in PlayerMomentsTextTable:LessGCPairs() do
    if DynamicLogic.IsMatchTextID(v, momentTypeId, pickUpSourceType, varMap, sourceName, existHeroIds) then
      table.insert(result.Ids, k)
      table.insert(result.Text, DynamicLogic._ProcessDynamicBasicData(v.BasicText, varMap))
    end
  end
  return result
end

-- Original source @DynamicLogic.lua, lines 507-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:IsMatchTextID]
DynamicLogic.IsMatchTextID = function(tabData, momentTypeId, pickUpSourceType, varMap, sourceName, existHeroIds)
  if existHeroIds == nil then
    existHeroIds = Module.Friend.Field:GetExistHeroIds()
  end
  local heroId = varMap[7] == nil and 0 or varMap[7]
  local bMatchMomentTypeId = tabData.MomentTypeID == 0 or tonumber(momentTypeId) == tonumber(tabData.MomentTypeID)
  local bMatchPickUpSourceType = tabData.TextParam1 == 0 or tonumber(pickUpSourceType) == tonumber(tabData.TextParam1)
  local bMatchHeroId = tabData.TextParam2 == 0 or tonumber(heroId) == tonumber(tabData.TextParam2) or heroId ~= 0 and existHeroIds ~= nil and existHeroIds[heroId] == nil and tabData.TextParam2 == 999
  local bMatchContainer = tabData.TextParam3 == "" or tabData.TextParam3 == sourceName
  return bMatchMomentTypeId and bMatchPickUpSourceType and bMatchHeroId and bMatchContainer
end

-- Original source @DynamicLogic.lua, lines 522-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetPoiName]
DynamicLogic.GetPoiName = function(content)
  if content == nil or content[1] == nil or content[1] == "" or GameFriendMgr.ReadFromBuffer == nil then
    return Module.Settlement.Config.Loc.SOLMatchReviewPoiNameTB
  end
  local poi_name = content[1]
  poi_name = GameFriendMgr.ReadFromBuffer(poi_name, "", "", false)
  local result = string.match(poi_name, "：(.*)")
  if result == nil then
    result = string.match(poi_name, ":(.*)")
  end
  if result == nil then
    result = poi_name
  end
  result = string.gsub(result, "^%s+", "")
  result = string.gsub(result, "%s+$", "")
  result = string.gsub(result, "[%c%z]", "")
  local sub_poi_name = content[2] or ""
  sub_poi_name = GameFriendMgr.ReadFromBuffer(sub_poi_name, "", "", false)
  if sub_poi_name ~= "" then
    sub_poi_name = string.gsub(sub_poi_name, "^%s+", "")
    sub_poi_name = string.gsub(sub_poi_name, "%s+$", "")
    sub_poi_name = string.gsub(sub_poi_name, "[%c%z]", "")
    result = result .. ": " .. sub_poi_name
  end
  return result
end

-- Original source @DynamicLogic.lua, lines 558-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GetSourceName]
DynamicLogic.GetSourceName = function(str)
  if str == nil or str == "" or GameFriendMgr.ReadFromBuffer == nil then
    return ""
  end
  return GameFriendMgr.ReadFromBuffer(str, "", "", false)
end

-- Original source @DynamicLogic.lua, lines 568-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:ExtractLocTableKey]
DynamicLogic.ExtractLocTableKey = function(locTableStr)
  if locTableStr == nil or locTableStr == "" then
    return ""
  end
  local secondPart = string.match(locTableStr, ",%s*\"([^\"]*)\"")
  if secondPart == nil then
    logerror("DynamicLogic.ExtractLocTableKey failed to extract second part from: " .. locTableStr)
    return ""
  end
  local firstPart = string.match(locTableStr, "\"([^\"]*)\"")
  if firstPart == nil then
    logerror("DynamicLogic.ExtractLocTableKey failed to extract first part from: " .. locTableStr)
    return ""
  end
  local locKey = string.match(firstPart, "([^/.]*)$")
  if locKey == nil then
    locKey = firstPart
  end
  return locKey .. "," .. secondPart
end

-- Original source @DynamicLogic.lua, lines 600-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:CheckDynamicId]
DynamicLogic.CheckDynamicId = function(dynamicId)
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil then
    logerror("DynamicLogic.CheckDynamicId dynamicData is nil")
    return false
  end
  if dynamicId and dynamicData.dynamicIdHash and dynamicData.dynamicIdHash[dynamicId] ~= nil then
    return true
  end
  return false
end

-- Original source @DynamicLogic.lua, lines 613-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:IsValid]
DynamicLogic.IsValid = function(dynamicId, localOffsetTime)
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil then
    logerror("DynamicLogic.IsValid dynamicData is nil")
    return false
  end
  if not dynamicData.dynamicIdHash then
    logerror("DynamicLogic.IsValid dynamicData content is nil")
    return false
  end
  local itemData = dynamicData.dynamicIdHash[dynamicId]
  if itemData == nil then
    logerror("DynamicLogic.IsValid itemData is nil")
    return false
  end
  local localTime = Server.FriendServer:GetDynamicLocalTime()
  if localTime == 0 then
    logerror("DynamicLogic.IsValid time error. localTime:", localTime)
    return false
  end
  if localOffsetTime == nil then
    localOffsetTime = os.time() - localTime
  end
  return 0 < itemData.ValidTime - localOffsetTime
end

-- Original source @DynamicLogic.lua, lines 644-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.DynamicLogic][string:GMCountDown]
DynamicLogic.GMCountDown = function(number)
  local dynamicData = Module.Friend.Field:GetDynamicData()
  if dynamicData == nil then
    logerror("DynamicLogic.GMCountDown dynamicData is nil")
    return false
  end
  for _, v in ipairs(dynamicData.itemList) do
    v.ValidTime = number
  end
end

return DynamicLogic
