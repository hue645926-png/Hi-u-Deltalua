-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic
-- Debug sources: @RoleInfoLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RoleInfoLogic = {}

-- Original source @RoleInfoLogic.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:CalcRate]
RoleInfoLogic.CalcRate = function(molecular, denominator)
  local survivalRate = 0
  if denominator ~= 0 then
    survivalRate = math.modf(molecular / denominator * 100)
  end
  survivalRate = survivalRate .. "%"
  return survivalRate
end

-- Original source @RoleInfoLogic.lua, lines 19-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:InteralGetSingleRoleInfoQualityCardValue]
RoleInfoLogic.InteralGetSingleRoleInfoQualityCardValue = function(cardId)
  local allCardsList = Module.RoleInfo.Field:GetSortedListByCardID(Server.RoleInfoServer.qualityCardList)
  local returnValue = -1
  if next(allCardsList) then
    for _, card in pairs(allCardsList) do
      if card.card_id == cardId then
        returnValue = card.quality_value
      end
    end
  else
    logerror("[xxww] RoleInfoLogic.InteralGetSingleRoleInfoQualityCardValue allCardsList = nil!")
  end
  if returnValue == -1 then
    logerror("[xxww] RoleInfoLogic.InteralGetSingleRoleInfoQualityCardValue returnValue = nil!")
  end
  return returnValue
end

-- Original source @RoleInfoLogic.lua, lines 36-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:InteralGetSingleRoleInfoQualityCardName]
RoleInfoLogic.InteralGetSingleRoleInfoQualityCardName = function(cardId)
  local name = ""
  local cardTable = Module.RoleInfo.Config.CardTable
  if cardTable then
    for i, row in pairs(cardTable) do
      if row.QualityID == cardId then
        name = row.Name
      end
    end
  else
    logerror("[xxww] RoleInfoLogic.InteralGetSingleRoleInfoQualityCardName cardTable = nil!")
  end
  if name == "" then
    logerror("[xxww] RoleInfoLogic.InteralGetSingleRoleInfoQualityCardName name = nil!")
  end
  return name
end

-- Original source @RoleInfoLogic.lua, lines 53-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:InteralGetSingleRoleInfoQualityCardImgPath]
RoleInfoLogic.InteralGetSingleRoleInfoQualityCardImgPath = function(cardId)
  local path = ""
  local cardTable = Module.RoleInfo.Config.CardTable
  if cardTable then
    for i, row in pairs(cardTable) do
      if row.QualityID == cardId then
        path = row.ImgPath
      end
    end
  else
    logerror("[xxww] RoleInfoLogic.InteralGetSingleRoleInfoQualityCardImgPath cardTable = nil!")
  end
  if path == "" then
    logerror("[xxww] RoleInfoLogic.InteralGetSingleRoleInfoQualityCardImgPath path = nil!")
  end
  return path
end

-- Original source @RoleInfoLogic.lua, lines 70-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:InteralGetSingleRoleInfoQualityCardSpritePath]
RoleInfoLogic.InteralGetSingleRoleInfoQualityCardSpritePath = function(cardId)
  local path = ""
  local cardTable = Module.RoleInfo.Config.CardTable
  if cardTable then
    for i, row in pairs(cardTable) do
      if row.QualityID == cardId then
        path = row.SpritePath
      end
    end
  else
    logerror("[xxww] RoleInfoLogic.InteralGetSingleRoleInfoQualityCardSpritePath cardTable = nil!")
  end
  if path == "" then
    logerror("[xxww] RoleInfoLogic.InteralGetSingleRoleInfoQualityCardSpritePath path = nil!")
  end
  return path
end

-- Original source @RoleInfoLogic.lua, lines 88-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:GetRoleInfoNumberStr]
RoleInfoLogic.GetRoleInfoNumberStr = function(num)
  num = setdefault(num, 0)
  local flag = ""
  local numStr = tostring(num)
  if 1000000000 <= num then
    num = MathUtil.GetNumberFormatStr(num / 1000000000, 1)
    flag = "B"
  elseif 1000000 <= num then
    num = MathUtil.GetNumberFormatStr(num / 1000000, 1)
    flag = "M"
  elseif 10000 <= num then
    num = MathUtil.GetNumberFormatStr(num / 1000, 1)
    flag = "K"
  else
    num = math.floor(num)
  end
  numStr = tostring(num) .. flag
  return numStr
end

-- Original source @RoleInfoLogic.lua, lines 109-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:IsInMp]
RoleInfoLogic.IsInMp = function()
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local bNewHall = Module.BattlefieldEntry:GetEnableNewHallModule()
  if bNewHall and curGameFlow == EGameFlowStageType.Lobby then
    return true
  end
  return false
end

-- Original source @RoleInfoLogic.lua, lines 119-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:SortAchievement]
RoleInfoLogic.SortAchievement = function(achevementList)
  local function SortList(item1, item2)
    local id1 = type(item1) == "table" and item1.id or item1
    
    local id2 = type(item2) == "table" and item2.id or item2
    local order1 = Module.Achievement:GetAchievementOrderByID(id1)
    local order2 = Module.Achievement:GetAchievementOrderByID(id2)
    return order1 < order2
  end

  table.sort(achevementList, SortList)
end

-- Original source @RoleInfoLogic.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:DamageNumber]
RoleInfoLogic.DamageNumber = function(num)
  return MathUtil.GetNumPrecisionOne(num)
end

-- Original source @RoleInfoLogic.lua, lines 138-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:TranslateTitleName]
RoleInfoLogic.TranslateTitleName = function(avatarName, adCode, ranking)
  if not avatarName then
    logerror("GetRealTitleName avatarName or adCode is nil")
    return ""
  end
  local regionName
  if adCode then
    if adCode == 0 then
      if 0 < ranking then
        regionName = Module.RoleInfo.Config.Loc.TitleRegionServer
      end
    else
      local adCodeInfo = AdCodeTable[adCode]
      if not adCodeInfo then
        logerror("CommonSocialTitleItem_Big adCodeInfo is nil, adCode:", adCode)
      elseif adCodeInfo.OpenRankType == 1 then
        regionName = adCodeInfo.Province
      elseif adCodeInfo.OpenRankType == 2 then
        regionName = adCodeInfo.City
      end
    end
  end
  local titleName = ""
  if regionName == nil then
    logwarning("GetRealTitleName regionName is nil")
    titleName = avatarName
  else
    titleName = regionName .. avatarName
  end
  return titleName
end

-- Original source @RoleInfoLogic.lua, lines 176-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:InteralCheckPrisonMap]
RoleInfoLogic.InteralCheckPrisonMap = function(match_mode_id)
  local config = Module.RoleInfo.Config
  return match_mode_id == config.PrisonLowMapModeId or match_mode_id == config.PrisonMediumMapModeId or match_mode_id == config.PrisonHighMapModeId
end

-- Original source @RoleInfoLogic.lua, lines 183-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:GetResultStr]
RoleInfoLogic.GetResultStr = function(gameResult, matchModeId, bReborn)
  bReborn = setdefault(bReborn, false)
  if RoleInfoLogic.InteralCheckPrisonMap(matchModeId) then
    local Loc = Module.Settlement.Config.Loc
    if gameResult == EGspPlayerResultType.kGspPlayerResultEscaped then
      return Loc.EscapePrisonSuccessTXT
    elseif gameResult == EGspPlayerResultType.kGspPlayerResultKilled then
      return Loc.EscapePrisonFailTXT
    elseif gameResult == EGspPlayerResultType.kGspPlayerResultMissing then
      return Loc.EscapePrisonTimeOutTXT
    end
  end
  if bReborn then
    return Module.RoleInfo.Config.Loc.SolRebornResult[gameResult]
  end
  return Module.Friend.Config.SolResult[gameResult]
end

-- Original source @RoleInfoLogic.lua, lines 204-243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:OpenTitleUnlockPop]
RoleInfoLogic.OpenTitleUnlockPop = function(bRole)
  local function IsHaveWeekUnlockTitle()
    local titleTable = Server.RoleInfoServer:GetTitleTbl()
    
    for _, value in ipairs(titleTable) do
      if value.UnlockPopType ~= nil and value.UnlockPopType == 1 and value.Islock then
        return true
      end
    end
    return false
  end

  local bHave = IsHaveWeekUnlockTitle()
  logerror("RoleInfoLogic OpenTitleUnlockPop " .. (bHave and 1 or 0))

  local function CallBack(last_weekly_reward_time)
    local weekTime = 604800
    local curTime = Facade.ClockManager:GetLocalTimestamp()
    if 0 < last_weekly_reward_time and weekTime > curTime - last_weekly_reward_time then
      local lastShowTimestamp = Server.TipsRecordServer:GetNumber(Server.TipsRecordServer.keys.TitleUnlockPopLastShowTime)
      if weekTime <= curTime - lastShowTimestamp then
        Facade.UIManager:AsyncShowUI(UIName2ID.TitleUnlockPop, nil, nil, bRole)
        Server.TipsRecordServer:SetNumber(Server.TipsRecordServer.keys.TitleUnlockPopLastShowTime, last_weekly_reward_time)
      end
      logerror("RoleInfoLogic TitleUnlockPop shown, recorded time: " .. curTime .. " lastShowTimestamp: " .. lastShowTimestamp .. " last_weekly_reward_time: " .. last_weekly_reward_time)
    end
  end

  if bHave then
    Server.RoleInfoServer:GetRankCheckPopUpWindow(CallBack)
  end
end

-- Original source @RoleInfoLogic.lua, lines 246-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:FilterOffShelfAchievements]
RoleInfoLogic.FilterOffShelfAchievements = function(achievements)
  if not achievements or #achievements == 0 then
    return {}
  end
  local achievementTable = Facade.TableManager:GetTable("Achievement")
  if not achievementTable then
    return achievements
  end
  local filtered = {}
  for index = 1, #achievements do
    local achievementId = achievements[index].id
    local row = achievementTable[achievementId]
    if row and row.IsEnable == 1 then
      table.insert(filtered, achievements[index])
    end
  end
  return filtered
end

-- Original source @RoleInfoLogic.lua, lines 263-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:RefreshRedAndCommonAchievement]
RoleInfoLogic.RefreshRedAndCommonAchievement = function(redBox, commonBox, lineImage, matchInfo, max, recordBox)
  local self = recordBox
  local achievementTable = Facade.TableManager:GetTable("Achievement")
  if not achievementTable then
    return
  end
  if not matchInfo then
    return
  end
  RoleInfoLogic.SortAchievement(matchInfo.achievements)
  local redArr, commonArr = {}, {}
  for index = 1, #matchInfo.achievements do
    local achievementId = matchInfo.achievements[index].id
    local row = achievementTable[achievementId]
    if row then
      local isRedBg = #row.Model == 1 and row.Model[1] == 1 and row.Showtype == 2
      if index <= max then
        table.insert(isRedBg and redArr or commonArr, achievementId)
      end
    end
  end
  RoleInfoLogic.SortAchievement(redArr)
  RoleInfoLogic.SortAchievement(commonArr)
  if #redArr == 0 then
    lineImage:Collapsed()
  else
    lineImage:SelfHitTestInvisible()
  end

  local function updateAchievementWidgets(achievementIds, parentWidget)
    local cachedWidgets = parentWidget:GetAllChildren() or {}
    local needCount = #achievementIds
    local cachedCount = #cachedWidgets
    for i = 1, math.min(needCount, cachedCount) do
      local widget = cachedWidgets[i]
      if widget then
        widget:SetSize(128, 128, true)
        Timer.DelayCall(0.1, function()
          widget:SetInfoBySelf(achievementIds[i])
        end)
        widget:Visible()
      end
    end
    if needCount > cachedCount then
      for i = cachedCount + 1, needCount do
        local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.AchievementMainPanel, parentWidget, nil, achievementIds[i])
        local widget = getfromweak(weakUIIns)
        if widget then
          widget:SetSize(128, 128, true)
          Timer.DelayCall(0.1, function()
            widget:SetInfoBySelf(achievementIds[i])
          end)
          widget:Visible()
        end
      end
    end
    if needCount < cachedCount then
      for i = needCount + 1, cachedCount do
        local widget = cachedWidgets[i]
        if widget then
          widget:Collapsed()
        end
      end
    end
  end

  updateAchievementWidgets(redArr, redBox)
  updateAchievementWidgets(commonArr, commonBox)
end

-- Original source @RoleInfoLogic.lua, lines 345-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:JumpToBadgeAchievement]
RoleInfoLogic.JumpToBadgeAchievement = function(achievementId)
  if not achievementId or achievementId <= 0 then
    return
  end
  local field = Module.RoleInfo.Field
  field:SetAcheievementId(-1)
  field:SetAcheievementId(achievementId)
  Module.RoleInfo:ShowMainPanel(nil, 4)
end

-- Original source @RoleInfoLogic.lua, lines 356-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:OnAchievementShowBegin]
RoleInfoLogic.OnAchievementShowBegin = function(subUI)
  subUI:InitOpenList()
  subUI._pendingJumpTargetId = Module.RoleInfo.Field:GetAcheievementId()
end

-- Original source @RoleInfoLogic.lua, lines 362-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.Logic.RoleInfoLogic][string:ApplyBadgeJump]
RoleInfoLogic.ApplyBadgeJump = function(subUI)
  subUI._pendingAutoPadIndex = nil
  local targetId = subUI._pendingJumpTargetId
  subUI._pendingJumpTargetId = nil
  if not targetId or targetId <= 0 then
    return
  end
  local field = Module.RoleInfo.Field
  local openList = field:GetOpenAchievementList()
  for index, series in ipairs(subUI._achievementList) do
    for _, achId in pairs(series.AchievementID) do
      if achId == targetId then
        openList[index] = 1
        field:SetAcheievementIndex(index)
        subUI._pendingAutoPadIndex = index
        return
      end
    end
  end
end

return RoleInfoLogic
