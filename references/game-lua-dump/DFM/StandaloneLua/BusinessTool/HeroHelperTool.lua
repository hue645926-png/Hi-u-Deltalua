-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.HeroHelperTool
-- Debug sources: @HeroHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroHelperTool = {}

-- Original source @HeroHelperTool.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsHeroId]
HeroHelperTool.IsHeroId = function(id)
  return HeroDataTable[id] ~= nil
end

-- Original source @HeroHelperTool.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroProto]
HeroHelperTool.GetHeroProto = function(heroId)
  return HeroDataTable[heroId] or {}
end

-- Original source @HeroHelperTool.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroName]
HeroHelperTool.GetHeroName = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).Name or ""
end

-- Original source @HeroHelperTool.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroTitle]
HeroHelperTool.GetHeroTitle = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).Title or ""
end

-- Original source @HeroHelperTool.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroDesc]
HeroHelperTool.GetHeroDesc = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).Desc or ""
end

-- Original source @HeroHelperTool.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroIcon]
HeroHelperTool.GetHeroIcon = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).Icon
end

-- Original source @HeroHelperTool.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroExpertIcon]
HeroHelperTool.GetHeroExpertIcon = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).ExpertIcon
end

-- Original source @HeroHelperTool.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroProf]
HeroHelperTool.GetHeroProf = function(heroId)
  return tostring(HeroHelperTool.GetHeroProto(heroId).Profession or "None")
end

-- Original source @HeroHelperTool.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroTalent]
HeroHelperTool.GetHeroTalent = function(heroId)
  return ""
end

-- Original source @HeroHelperTool.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroCategoryId]
HeroHelperTool.GetHeroCategoryId = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).ArmedForceId or "0"
end

-- Original source @HeroHelperTool.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroAvatarIcon]
HeroHelperTool.GetHeroAvatarIcon = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).AvatarIcon
end

-- Original source @HeroHelperTool.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroAvatarTeamIcon]
HeroHelperTool.GetHeroAvatarTeamIcon = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).AvatarTeamIcon
end

-- Original source @HeroHelperTool.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroArmedForceId]
HeroHelperTool.GetHeroArmedForceId = function(heroId)
  return HeroHelperTool.GetHeroCategoryId(heroId)
end

-- Original source @HeroHelperTool.lua, lines 85-93.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroArmedForceName]
HeroHelperTool.GetHeroArmedForceName = function(heroId)
  local armId = HeroHelperTool.GetHeroCategoryId(heroId)
  for _, v in pairs(ArmedForceDataTable) do
    if v.ArmedForceId == armId then
      return v.Name or ""
    end
  end
  return ""
end

-- Original source @HeroHelperTool.lua, lines 95-97.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsHeroSelectable]
HeroHelperTool.IsHeroSelectable = function(heroId)
  return HeroHelperTool.GetHeroProto(heroId).bUserSelectable
end

-- Original source @HeroHelperTool.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfProto]
HeroHelperTool.GetProfProto = function(profId)
  return HeroProfessionDataTable[profId] or {}
end

-- Original source @HeroHelperTool.lua, lines 103-105.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfName]
HeroHelperTool.GetProfName = function(profId)
  return HeroHelperTool.GetProfProto(profId).Name or ""
end

-- Original source @HeroHelperTool.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfShortName]
HeroHelperTool.GetProfShortName = function(profId)
  return HeroHelperTool.GetProfProto(profId).ShortName or ""
end

-- Original source @HeroHelperTool.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfDesc]
HeroHelperTool.GetProfDesc = function(profId)
  return HeroHelperTool.GetProfProto(profId).Desc or ""
end

-- Original source @HeroHelperTool.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfIcon]
HeroHelperTool.GetProfIcon = function(profId)
  return HeroHelperTool.GetProfProto(profId).Icon or ""
end

-- Original source @HeroHelperTool.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfNameByHeroId]
HeroHelperTool.GetProfNameByHeroId = function(heroId)
  local profId = HeroHelperTool.GetHeroProf(heroId)
  return HeroHelperTool.GetProfName(profId)
end

-- Original source @HeroHelperTool.lua, lines 124-127.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfShortNameByHeroId]
HeroHelperTool.GetProfShortNameByHeroId = function(heroId)
  local profId = HeroHelperTool.GetHeroProf(heroId)
  return HeroHelperTool.GetProfShortName(profId)
end

-- Original source @HeroHelperTool.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfDescByHeroId]
HeroHelperTool.GetProfDescByHeroId = function(heroId)
  local profId = HeroHelperTool.GetHeroProf(heroId)
  return HeroHelperTool.GetProfDesc(profId)
end

-- Original source @HeroHelperTool.lua, lines 134-137.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetProfIconByHeroId]
HeroHelperTool.GetProfIconByHeroId = function(heroId)
  local profId = HeroHelperTool.GetHeroProf(heroId)
  return HeroHelperTool.GetProfIcon(profId)
end

-- Original source @HeroHelperTool.lua, lines 139-148.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroesByProfId]
HeroHelperTool.GetHeroesByProfId = function(profId)
  local heroes = {}
  local insert = table.insert
  for heroId, HeroDataRow in pairs(HeroDataTable) do
    if tostring(HeroDataRow.Profession) == profId then
      insert(heroes, heroId)
    end
  end
  return heroes
end

-- Original source @HeroHelperTool.lua, lines 150-152.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsHeroForSale].<upvalue:GetFashionMallProto>
HeroHelperTool.IsHeroForSale = function(ItemId)
  return FashionMallDataTable[ItemId] or {}
end

-- Original source @HeroHelperTool.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsHeroForSale]
HeroHelperTool.IsHeroForSale__L155_157 = function(ItemId)
  return GetFashionMallProto(ItemId).ForSale or false
end

-- Original source @HeroHelperTool.lua, lines 159-162.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroMoneyType1]
HeroHelperTool.GetHeroMoneyType1 = function(ItemId)
  local MoneyType1 = GetFashionMallProto(ItemId).Money1
  return MoneyType1 and tostring(MoneyType1) or ""
end

-- Original source @HeroHelperTool.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPrice1]
HeroHelperTool.GetHeroPrice1 = function(ItemId)
  return GetFashionMallProto(ItemId).Price1 or 0
end

-- Original source @HeroHelperTool.lua, lines 219-235.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetArmedForceWeaponIconList]
HeroHelperTool.GetArmedForceWeaponIconList = function(heroId)
  heroId = tostring(heroId)
  local resultList = {}
  local armedForceInfo = HeroHelperTool.GetArmedForceInfo(heroId)
  if armedForceInfo then
    local weaponTypeListStr = armedForceInfo.weaponTypeList
    local weaponTypeList = string.split(weaponTypeListStr, ",")
    if weaponTypeList then
      for idx, weaponType in pairs(weaponTypeList) do
        local weaponItemType = tonumber(weaponType) % 1800
        local iconPath = ItemConfig.MapWeapon2Image[weaponItemType]
        resultList[idx] = iconPath
      end
    end
  end
  return resultList
end

-- Original source @HeroHelperTool.lua, lines 237-250.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetArmedForceWeaponIconListByArmId]
HeroHelperTool.GetArmedForceWeaponIconListByArmId = function(armId)
  local resultList = {}
  local armedForceInfo = ArmedForceDataTable[tostring(armId)]
  local weaponTypeListStr = armedForceInfo.weaponTypeList
  local weaponTypeList = string.split(weaponTypeListStr, ",")
  if weaponTypeList then
    for idx, weaponType in pairs(weaponTypeList) do
      local weaponItemType = tonumber(weaponType) % 1800
      local iconPath = ItemConfig.MapWeapon2Image[weaponItemType]
      resultList[idx] = iconPath
    end
  end
  return resultList
end

-- Original source @HeroHelperTool.lua, lines 252-255.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetArmedForceInfo]
HeroHelperTool.GetArmedForceInfo = function(heroId)
  local armId = HeroHelperTool.GetHeroArmedForceId(heroId)
  return ArmedForceDataTable[tostring(armId)]
end

-- Original source @HeroHelperTool.lua, lines 257-259.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetArmedForceInfoByArmId]
HeroHelperTool.GetArmedForceInfoByArmId = function(armId)
  return ArmedForceDataTable[tostring(armId)]
end

-- Original source @HeroHelperTool.lua, lines 261-271.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:SetHeroIcon]
HeroHelperTool.SetHeroIcon = function(imageWidget, heroId, bAutoSize)
  bAutoSize = setdefault(bAutoSize, true)
  heroId = tostring(heroId)
  local heroIcon = HeroHelperTool.GetHeroIcon(heroId)
  if heroIcon and heroIcon.AssetPathName and heroIcon.AssetPathName ~= "None" then
    imageWidget:AsyncSetImagePath(heroIcon, bAutoSize)
    imageWidget:SelfHitTestInvisible()
  else
    imageWidget:Collapsed()
  end
end

-- Original source @HeroHelperTool.lua, lines 275-277.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetExpertInfo]
HeroHelperTool.GetExpertInfo = function(armId)
  return ExpertInfoDataTable[armId] or {}
end

-- Original source @HeroHelperTool.lua, lines 279-281.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetExpertTypeName]
HeroHelperTool.GetExpertTypeName = function(armId)
  return HeroHelperTool.GetExpertInfo(armId).ExpertTypeName or ""
end

-- Original source @HeroHelperTool.lua, lines 283-285.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetExpertTalentName]
HeroHelperTool.GetExpertTalentName = function(armId)
  return HeroHelperTool.GetExpertInfo(armId).ExpertTalentName or ""
end

-- Original source @HeroHelperTool.lua, lines 287-289.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetExpertTalentIcon]
HeroHelperTool.GetExpertTalentIcon = function(armId)
  return HeroHelperTool.GetExpertInfo(armId).Icon
end

-- Original source @HeroHelperTool.lua, lines 291-293.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetExpertTalentDesc]
HeroHelperTool.GetExpertTalentDesc = function(armId)
  return HeroHelperTool.GetExpertInfo(armId).ExpertTalentDesc or ""
end

-- Original source @HeroHelperTool.lua, lines 321-323.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroCardData]
HeroHelperTool.GetHeroCardData = function()
  return heroCarData
end

-- Original source @HeroHelperTool.lua, lines 326-328.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroBadgeData]
HeroHelperTool.GetHeroBadgeData = function()
  return heroBadgeData
end

-- Original source @HeroHelperTool.lua, lines 331-333.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroTitleData]
HeroHelperTool.GetHeroTitleData = function()
  return heroTitleData
end

-- Original source @HeroHelperTool.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroKillLineData]
HeroHelperTool.GetHeroKillLineData = function()
  return heroKillLineData
end

-- Original source @HeroHelperTool.lua, lines 341-347.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroCardDataRow]
HeroHelperTool.GetHeroCardDataRow = function(id)
  local data = heroCarData[tostring(id)]
  if data then
    return data
  end
  logwarning("heroCarData is nil, id:", id)
end

-- Original source @HeroHelperTool.lua, lines 350-356.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroBadgeDataRow]
HeroHelperTool.GetHeroBadgeDataRow = function(id)
  local data = heroBadgeData[tostring(id)]
  if data then
    return data
  end
  logwarning("heroBadgeData is nil, id:", id)
end

-- Original source @HeroHelperTool.lua, lines 359-365.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroTitleDataRow]
HeroHelperTool.GetHeroTitleDataRow = function(id)
  local data = heroTitleData[tostring(id)]
  if data then
    return data
  end
  logwarning("heroTitleData is nil, id:", id)
end

-- Original source @HeroHelperTool.lua, lines 368-374.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroKillLineDataRow]
HeroHelperTool.GetHeroKillLineDataRow = function(id)
  local data = heroKillLineData[tostring(id)]
  if data then
    return data
  end
  logwarning("heroKillLineData is nil, id:", id)
end

-- Original source @HeroHelperTool.lua, lines 377-383.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetSelectedHeroCardPath]
HeroHelperTool.GetSelectedHeroCardPath = function(heroIdStr)
  local cardId = Server.HeroServer:GetSelectedBusinessCard(heroIdStr)
  if cardId and heroCarData[tostring(cardId)] then
    return heroCarData[tostring(cardId)].CardPath
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 386-391.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroCardPathByCardId]
HeroHelperTool.GetHeroCardPathByCardId = function(cardId)
  if cardId and heroCarData[tostring(cardId)] then
    return heroCarData[tostring(cardId)].CardPath
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 396-401.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroCardVideoNameByCardId]
HeroHelperTool.GetHeroCardVideoNameByCardId = function(cardId)
  if cardId and heroCarData[tostring(cardId)] then
    return heroCarData[tostring(cardId)].VideoName
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 406-432.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:ConvertCardId2TeamIndex]
HeroHelperTool.ConvertCardId2TeamIndex = function(itemId)
  local ma3TeamIndexMap = {
    [38010030179] = 0,
    [38010030208] = 1,
    [38010030184] = 2,
    [38010030175] = 3,
    [38010030173] = 4,
    [38010030185] = 5,
    [38010030171] = 6,
    [38010030174] = 7,
    [38010030178] = 8,
    [38010030183] = 9,
    [38010030176] = 10,
    [38010030182] = 11,
    [38010030172] = 12,
    [38010030181] = 13,
    [38010030180] = 14,
    [38010030186] = 15,
    [38010030207] = 16,
    [38010030177] = 17
  }
  return ma3TeamIndexMap[tonumber(itemId)]
end

-- Original source @HeroHelperTool.lua, lines 435-441.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetSelectedHeroTitleName]
HeroHelperTool.GetSelectedHeroTitleName = function(heroIdStr)
  local titleId = Server.HeroServer:GetSelectedTitle(heroIdStr)
  if titleId and heroTitleData[tostring(titleId)] then
    return heroTitleData[tostring(titleId)].HeroTitleName
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 444-449.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroTitleNameByTitleId]
HeroHelperTool.GetHeroTitleNameByTitleId = function(titleId)
  if titleId and heroTitleData[tostring(titleId)] then
    return heroTitleData[tostring(titleId)].HeroTitleName
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 452-458.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetSelectedHeroTitleImg]
HeroHelperTool.GetSelectedHeroTitleImg = function(heroIdStr)
  local titleId = Server.HeroServer:GetSelectedTitle(heroIdStr)
  if titleId and heroTitleData[tostring(titleId)] then
    return heroTitleData[tostring(titleId)].HeroTitleImage
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 461-466.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroTitleImgByTitleId]
HeroHelperTool.GetHeroTitleImgByTitleId = function(titleId)
  if titleId and heroTitleData[tostring(titleId)] then
    return heroTitleData[tostring(titleId)].HeroTitleImage
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 469-474.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroBadgePathByBadgeId]
HeroHelperTool.GetHeroBadgePathByBadgeId = function(badgeId)
  if badgeId and heroBadgeData[tostring(badgeId)] then
    return heroBadgeData[tostring(badgeId)].BadgeImage
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 479-481.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHZAchievementRowByModel].<upvalue:GetHZAchievementDataTable>
HeroHelperTool.GetHZAchievementRowByModel = function()
  return Facade.TableManager:GetTable("HZAchievement")
end

-- Original source @HeroHelperTool.lua, lines 483-485.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTXAchievementRowByModel].<upvalue:GetTXAchievementDataTable>
HeroHelperTool.GetTXAchievementRowByModel = function()
  return Facade.TableManager:GetTable("TXAchievement")
end

-- Original source @HeroHelperTool.lua, lines 487-489.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAchievementDataTableRow].<upvalue:GetAchievementDataTable>
HeroHelperTool.GetAchievementDataTableRow = function()
  return Facade.TableManager:GetTable("Achievement")
end

-- Original source @HeroHelperTool.lua, lines 491-499.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHZAchievementDataTableRow]
HeroHelperTool.GetHZAchievementDataTableRow = function(HZAchievementId)
  for k, Row in pairs(GetHZAchievementDataTable()) do
    if Row.ID == HZAchievementId then
      return Row
    end
  end
  logwarning("HeroHelperTool.GetHZAchievementDataTableRow HZAchievementCfg is nil, HZAchievementId:", HZAchievementId)
  return nil
end

-- Original source @HeroHelperTool.lua, lines 501-509.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTXAchievementDataTableRow]
HeroHelperTool.GetTXAchievementDataTableRow = function(TXAchievementId)
  for k, Row in pairs(GetTXAchievementDataTable()) do
    if Row.ID == TXAchievementId then
      return Row
    end
  end
  logwarning("HeroHelperTool.GetTXAchievementDataTableRow TXAchievementCfg is nil, TXAchievementId:", TXAchievementId)
  return nil
end

-- Original source @HeroHelperTool.lua, lines 511-519.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAchievementDataTableRow]
HeroHelperTool.GetAchievementDataTableRow__L511_519 = function(AchievementId)
  for k, Row in pairs(GetAchievementDataTable()) do
    if Row.ID == AchievementId then
      return Row
    end
  end
  logwarning("HeroHelperTool.GetAchievementDataTableRow AchievementCfg is nil, AchievementId:", AchievementId)
  return nil
end

-- Original source @HeroHelperTool.lua, lines 521-550.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHZAchievementRowByModel]
HeroHelperTool.GetHZAchievementRowByModel__L521_550 = function(badgeType, heroID)
  local RowData = {}
  for index, row in pairs(GetHZAchievementDataTable()) do
    local isHide = false
    if row.Hide == -1 then
      if Server.HeroServer:IsAccessoryUnlocked(tostring(heroID), row.BadgeId[1]) then
        isHide = false
      else
        isHide = true
      end
    end
    if not isHide then
      if badgeType == Module.Hero.Config.EBadgeType.Exclusive then
        if row.Model == badgeType and heroID == row.Heroid then
          table.insert(RowData, row)
        end
      elseif row.Model == badgeType then
        table.insert(RowData, row)
      end
    end
  end
  table.sort(RowData, function(a, b)
    return a.Order < b.Order
  end)
  return RowData
end

-- Original source @HeroHelperTool.lua, lines 552-581.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTXAchievementRowByModel]
HeroHelperTool.GetTXAchievementRowByModel__L552_581 = function(titleType, heroID)
  local RowData = {}
  for index, row in pairs(GetTXAchievementDataTable()) do
    local isHide = false
    if row.Hide == -1 then
      if Server.HeroServer:IsAccessoryUnlocked(tostring(heroID), row.HeroTitleId) then
        isHide = false
      else
        isHide = true
      end
    end
    if not isHide then
      if titleType == Module.Hero.Config.ETitleType.Exclusive then
        if row.Model == titleType and heroID == row.Heroid then
          table.insert(RowData, row)
        end
      elseif row.Model == titleType then
        table.insert(RowData, row)
      end
    end
  end
  table.sort(RowData, function(a, b)
    return a.Order < b.Order
  end)
  return RowData
end

-- Original source @HeroHelperTool.lua, lines 611-618.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroCardPath]
HeroHelperTool.GetHeroCardPath = function(heroId)
  local cardDataRow = HeroHelperTool.GetHeroCardDataRow({heroId})
  if not cardDataRow then
    logerror("[echewzhu] CardDataRow is not valid!")
    return nil
  end
  return cardDataRow.CardPath or nil
end

-- Original source @HeroHelperTool.lua, lines 627-629.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllFinisherData]
HeroHelperTool.GetAllFinisherData = function()
  return heroExecutionData or {}
end

-- Original source @HeroHelperTool.lua, lines 632-646.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetFinisherAcquireFahsionName]
HeroHelperTool.GetFinisherAcquireFahsionName = function(inFinisherId)
  inFinisherId = tostring(inFinisherId)
  local res = "None"
  if inFinisherId and heroExecutionData[inFinisherId] then
    local acquireFashionId = heroExecutionData[inFinisherId].BelongedFashionIDs and heroExecutionData[inFinisherId].BelongedFashionIDs[1]
    local fasionData = HeroHelperTool.GetFashionDataTable()
    res = fasionData and fasionData[acquireFashionId] and fasionData[acquireFashionId].Name
  end
  return res
end

-- Original source @HeroHelperTool.lua, lines 655-657.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllGestureData]
HeroHelperTool.GetAllGestureData = function()
  return HeroGestureData or {}
end

-- Original source @HeroHelperTool.lua, lines 665-667.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllAnimShowData]
HeroHelperTool.GetAllAnimShowData = function()
  return CharacterAnimShowData or {}
end

-- Original source @HeroHelperTool.lua, lines 675-677.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllSprayPaintData]
HeroHelperTool.GetAllSprayPaintData = function()
  return HeroSprayPaintData or {}
end

-- Original source @HeroHelperTool.lua, lines 685-687.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllLinesData]
HeroHelperTool.GetAllLinesData = function()
  return HeroLinesData or {}
end

-- Original source @HeroHelperTool.lua, lines 689-691.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetLinesData]
HeroHelperTool.GetLinesData = function(rowName)
  return HeroLinesData[tostring(rowName)] or nil
end

-- Original source @HeroHelperTool.lua, lines 696-699.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetLinesBelongedFashionIDs]
HeroHelperTool.GetLinesBelongedFashionIDs = function(rowName)
  local lineData = HeroHelperTool.GetLinesData(rowName)
  return lineData and lineData.BelongedFashionIDs or {}
end

-- Original source @HeroHelperTool.lua, lines 704-721.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsCrossLinkageLines]
HeroHelperTool.IsCrossLinkageLines = function(rowName)
  if UCharacterCommercialDataLibrary and UCharacterCommercialDataLibrary.IsCrossLinkageLines then
    return UCharacterCommercialDataLibrary.IsCrossLinkageLines(tostring(rowName))
  end
  local lineBelongedFashionIDs = HeroHelperTool.GetLinesBelongedFashionIDs(rowName)
  if not lineBelongedFashionIDs or #lineBelongedFashionIDs == 0 then
    return false
  end
  local lineBelongedFashionId = lineBelongedFashionIDs[1]
  local itemThemeIDRow = ThemeHelperTool.TryGetItemThemeIDRow(lineBelongedFashionId)
  return itemThemeIDRow ~= nil
end

-- Original source @HeroHelperTool.lua, lines 727-783.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsAllowPlayCrossLinkageLines]
HeroHelperTool.IsAllowPlayCrossLinkageLines = function(lineId, currentFashionId)
  local function GetCurrentEquipFashionId()
    local lineData = HeroHelperTool.GetLinesData(lineId)
    
    local lineBelongedHeroId = lineData and lineData.BelongedHeroIDs and lineData.BelongedHeroIDs[1]
    if not lineBelongedHeroId then
      logerror("[HeroHelperTool.IsAllowPlayCrossLinkageLine] data invalid! lineId:", lineId)
      return nil
    end
    currentFashionId = Server.HeroServer:GetFashionSuitIdByHeroId(lineBelongedHeroId)
    if not currentFashionId then
      logerror("[HeroHelperTool.IsAllowPlayCrossLinkageLine] server data invalid! lineId:", lineId, " heroId:", lineBelongedHeroId)
    end
    return currentFashionId
  end

  if UCharacterCommercialDataLibrary and UCharacterCommercialDataLibrary.IsAllowPlayCrossLinkageLines then
    currentFashionId = setdefault(currentFashionId, GetCurrentEquipFashionId())
    if not currentFashionId then
      return true
    end
    return UCharacterCommercialDataLibrary.IsAllowPlayCrossLinkageLines(tostring(lineId), currentFashionId)
  end
  if not HeroHelperTool.IsCrossLinkageLines(lineId) then
    return true
  end
  if currentFashionId == nil then
    currentFashionId = GetCurrentEquipFashionId()
    if not currentFashionId then
      return true
    end
  end
  if not ThemeHelperTool.TryGetItemThemeIDRow(currentFashionId) then
    return true
  end
  local lineBelongedFashionIDs = HeroHelperTool.GetLinesBelongedFashionIDs(lineId)
  if lineBelongedFashionIDs then
    return table.contains(lineBelongedFashionIDs, currentFashionId)
  end
  logerror("[HeroHelperTool.IsAllowPlayCrossLinkageLine] lineBelongedFashionIDs invalid! lineId:", lineId)
  return false
end

-- Original source @HeroHelperTool.lua, lines 786-795.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:FindCommonElements]
HeroHelperTool.FindCommonElements = function(accessoriesByType, dataTableDatas)
  local commonElementList = {}
  for index, accessory in pairs(accessoriesByType) do
    local data = dataTableDatas[tostring(accessory.item.prop_id)]
    if data then
      table.insert(commonElementList, data)
    end
  end
  return commonElementList
end

-- Original source @HeroHelperTool.lua, lines 802-804.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllHeroItemData]
HeroHelperTool.GetAllHeroItemData = function()
  return HeroItemData or {}
end

-- Original source @HeroHelperTool.lua, lines 806-826.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroItemRowByID]
HeroHelperTool.GetHeroItemRowByID = function(heroItemID)
  local heroItemData = HeroHelperTool.GetAllHeroItemData()
  if not heroItemID then
    return
  end
  local heroItemType, rowData
  if not rowData and heroItemData then
    rowData = HeroItemData[tostring(heroItemID)]
    heroItemType = 10
  end
  if not rowData and heroExecutionData then
    rowData = heroExecutionData[tostring(heroItemID)]
    heroItemType = 6
  end
  if not rowData then
    heroItemType = nil
  end
  return rowData, heroItemType
end

-- Original source @HeroHelperTool.lua, lines 829-838.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroItemIconByID]
HeroHelperTool.GetHeroItemIconByID = function(heroItemID)
  local rowData, heroItemType = HeroHelperTool.GetHeroItemRowByID(heroItemID)
  if rowData then
    if heroItemType == 10 then
      return rowData.HeroItemImage
    elseif heroItemType == 6 then
      return rowData.ExecutionImage
    end
  end
end

-- Original source @HeroHelperTool.lua, lines 841-850.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroItemNameByID]
HeroHelperTool.GetHeroItemNameByID = function(heroItemID)
  local rowData, heroItemType = HeroHelperTool.GetHeroItemRowByID(heroItemID)
  if rowData then
    if heroItemType == 10 then
      return rowData.HeroItemName
    elseif heroItemType == 6 then
      return rowData.ExecutionName
    end
  end
end

-- Original source @HeroHelperTool.lua, lines 856-858.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllWatchData]
HeroHelperTool.GetAllWatchData = function()
  return HeroWatchDataTable or {}
end

-- Original source @HeroHelperTool.lua, lines 879-905.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetInfoUsingAtButton]
HeroHelperTool.GetInfoUsingAtButton = function(accessoryId)
  accessoryId = setdefault(accessoryId, 0)
  local type = ItemHelperTool.GetSubTypeById(accessoryId)
  local dataTable = CommercialDataTables[type or 0]
  local jumpId
  local goodsId = 0
  local description = ""
  if dataTable and dataTable[tostring(accessoryId)] then
    goodsId = dataTable[tostring(accessoryId)].GoodsId or 0
    if 0 < type and type <= EHeroAccessroy.SoldierProp then
      if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
        jumpId = dataTable[tostring(accessoryId)].PurchaseMethodMP and dataTable[tostring(accessoryId)].PurchaseMethodMP[1]
        description = dataTable[tostring(accessoryId)].ButtonDescriptionMP
      elseif Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
        jumpId = dataTable[tostring(accessoryId)].PurchaseMethod and dataTable[tostring(accessoryId)].PurchaseMethod[1]
        description = dataTable[tostring(accessoryId)].ButtonDescription
      end
    else
      jumpId = dataTable[tostring(accessoryId)].PurchaseMethod and dataTable[tostring(accessoryId)].PurchaseMethod[1]
      description = dataTable[tostring(accessoryId)].ButtonDescription
    end
    description = description or Module.Hero.Config.Loc.HeroCommercialDefault
  end
  return jumpId, goodsId, description
end

-- Original source @HeroHelperTool.lua, lines 908-915.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsDefaultAccessory]
HeroHelperTool.IsDefaultAccessory = function(dataRow)
  if not dataRow then
    return false
  end
  local IsDefUnlock = dataRow.IsDefUnlock
  local IsDefEquip = dataRow.IsDefEquip
  return IsDefUnlock and IsDefEquip
end

-- Original source @HeroHelperTool.lua, lines 919-930.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsGeneralAccessory]
HeroHelperTool.IsGeneralAccessory = function(accessoryId)
  accessoryId = tostring(accessoryId)
  if GeneralAccessoryCache[accessoryId] then
    return GeneralAccessoryCache[accessoryId]
  end
  local accessoryRow = HeroHelperTool.GetAccessoryDataRow(accessoryId)
  if accessoryRow and accessoryRow.BelongedHeroIDs then
    GeneralAccessoryCache[accessoryId] = #accessoryRow.BelongedHeroIDs == 1 and tonumber(accessoryRow.BelongedHeroIDs[1]) == 0
  end
  return GeneralAccessoryCache[accessoryId]
end

-- Original source @HeroHelperTool.lua, lines 934-936.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsExclusiveCard]
HeroHelperTool.IsExclusiveCard = function(cardData)
  return cardData and cardData.BelongedHeroIDs and #cardData.BelongedHeroIDs == 1 and cardData.BelongedHeroIDs[1] ~= "0"
end

-- Original source @HeroHelperTool.lua, lines 940-942.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsGeneralCard]
HeroHelperTool.IsGeneralCard = function(cardData)
  return cardData and cardData.BelongedHeroIDs and #cardData.BelongedHeroIDs == 1 and cardData.BelongedHeroIDs[1] == "0"
end

-- Original source @HeroHelperTool.lua, lines 945-952.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAccessoryDataRow]
HeroHelperTool.GetAccessoryDataRow = function(accessoryId)
  if not CommercialDataTables or not accessoryId then
    return
  end
  local accessoryIdStr = tostring(accessoryId)
  local subType = ItemHelperTool.GetSubTypeById(tonumber(accessoryId))
  return CommercialDataTables[subType] and CommercialDataTables[subType][accessoryIdStr]
end

-- Original source @HeroHelperTool.lua, lines 955-957.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetFashionDataRow]
HeroHelperTool.GetFashionDataRow = function(inFashionId)
  return HeroHelperTool.GetFashionDataTable()[inFashionId]
end

-- Original source @HeroHelperTool.lua, lines 959-961.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetFashionDataTable]
HeroHelperTool.GetFashionDataTable = function()
  return HeroFashionDataTable or {}
end

-- Original source @HeroHelperTool.lua, lines 966-981.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:FindFashionDataRowByHeroPropsId]
HeroHelperTool.FindFashionDataRowByHeroPropsId = function(inHeroPropsId)
  inHeroPropsId = tostring(inHeroPropsId)
  if heroPropsId2FashionDataRow[inHeroPropsId] then
    return heroPropsId2FashionDataRow[inHeroPropsId]
  end
  local dataTable = HeroHelperTool.GetFashionDataTable()
  for k, dataRow in pairs(dataTable) do
    for index, heroPropsId in ipairs(dataRow.HeroItemIDs) do
      if heroPropsId == inHeroPropsId then
        heroPropsId2FashionDataRow[inHeroPropsId] = dataRow
        return dataRow
      end
    end
  end
end

-- Original source @HeroHelperTool.lua, lines 986-992.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAccessoryRowField]
HeroHelperTool.GetAccessoryRowField = function(accessoryId, fieldName)
  if not accessoryId or not fieldName then
    return
  end
  local accessoryRow = HeroHelperTool.GetAccessoryDataRow(accessoryId)
  return accessoryRow and accessoryRow[fieldName]
end

-- Original source @HeroHelperTool.lua, lines 996-998.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllHeroVOData]
HeroHelperTool.GetAllHeroVOData = function()
  return HeroVODataTable or {}
end

-- Original source @HeroHelperTool.lua, lines 1002-1013.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:FindUnreadCommerceItemIndex]
HeroHelperTool.FindUnreadCommerceItemIndex = function(inList, inHeroID, InItemIDStr)
  if not inList then
    return
  end
  for k, v in ipairs(inList) do
    if v[InItemIDStr] and not Server.HeroServer:IsAccessoryReaded(inHeroID, v[InItemIDStr]) then
      return k
    end
  end
end

-- Original source @HeroHelperTool.lua, lines 1019-1042.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroUnlockInfo]
HeroHelperTool.GetHeroUnlockInfo = function(inHeroId)
  inHeroId = tonumber(inHeroId)
  if inHeroId == nil then
    loginfo("heroId is empty, get data failed")
    return
  end
  local InfoTable = HeroHelperTool.GetHeroUnlock()
  local unLockInfo = {}
  for key, value in pairs(InfoTable or {}) do
    if value and inHeroId == value.HeroId then
      local list = {}
      list.HeroId = value.HeroId
      list.GetType = value.GetType
      list.Parameter = tostring(value.Parameter)
      list.Name = value.Name
      table.insert(unLockInfo, list)
    end
  end
  local heroInfo = HeroDataTable and HeroDataTable[tostring(inHeroId)]
  return unLockInfo, heroInfo
end

-- Original source @HeroHelperTool.lua, lines 1045-1077.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroUnlock]
HeroHelperTool.GetHeroUnlock = function()
  local info = Server.HeroServer:GetHeroUnlockInfo()
  local list = {}
  local time = Facade.ClockManager:GetServerTimestamp()
  for index, value in ipairs(info or {}) do
    local name = ""
    if value.name then
      name = LocalizeTool.GetTransStr(value.name)
    end
    local hero = {
      HeroId = value.hero_id,
      GetType = value.get_type,
      Parameter = value.parameter,
      Name = name,
      start_time = value.start_time,
      end_time = value.end_time
    }
    if value.get_type == 4 then
      table.insert(list, hero)
    elseif time >= value.start_time then
      if value.end_time > 0 then
        if time <= value.end_time then
          table.insert(list, hero)
        end
      else
        table.insert(list, hero)
      end
    end
  end
  return list
end

-- Original source @HeroHelperTool.lua, lines 1079-1090.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroUnlockInfoDataRows]
HeroHelperTool.GetHeroUnlockInfoDataRows = function(inHeroId)
  inHeroId = tonumber(inHeroId)
  local infoList = {}
  local InfoTable = Facade.TableManager:GetTable("HeroUnLock")
  for key, value in pairs(InfoTable or {}) do
    if value and inHeroId == value.HeroId then
      table.insert(infoList, value)
    end
  end
  return infoList
end

-- Original source @HeroHelperTool.lua, lines 1095-1107.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsRecruitableHero]
HeroHelperTool.IsRecruitableHero = function(inHeroId)
  return Server.HeroServer:IsHeroRecruitable(inHeroId)
end

-- Original source @HeroHelperTool.lua, lines 1109-1111.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAllHeroRecruitGoalDescData]
HeroHelperTool.GetAllHeroRecruitGoalDescData = function()
  return HeroRecruitGoalDescTable or {}
end

-- Original source @HeroHelperTool.lua, lines 1113-1118.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroRecruitGoalDescRow]
HeroHelperTool.GetHeroRecruitGoalDescRow = function(inGoalId)
  if not inGoalId then
    return
  end
  return HeroHelperTool.GetAllHeroRecruitGoalDescData()[tonumber(inGoalId)]
end

-- Original source @HeroHelperTool.lua, lines 1122-1127.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetGoalProcess]
HeroHelperTool.GetGoalProcess = function(inGoalData)
  if not inGoalData or inGoalData.cur_value == nil or inGoalData.max_value == nil then
    return false
  end
  return inGoalData.cur_value / inGoalData.max_value
end

-- Original source @HeroHelperTool.lua, lines 1131-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetRecrtuitTaskDataTable]
HeroHelperTool.GetRecrtuitTaskDataTable = function()
  return RecrtuitTaskDataTable or {}
end

-- Original source @HeroHelperTool.lua, lines 1135-1142.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetRecrtuitTaskDataRow]
HeroHelperTool.GetRecrtuitTaskDataRow = function(inHeroId)
  local RecrtuitTaskDataTable = HeroHelperTool.GetRecrtuitTaskDataTable()
  for k, v in pairs(RecrtuitTaskDataTable) do
    if v.HeroID == inHeroId then
      return v
    end
  end
end

-- Original source @HeroHelperTool.lua, lines 1146-1167.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:SortRecruitmentGoals]
HeroHelperTool.SortRecruitmentGoals = function(inGoalList, rulesHeroId)
  rulesHeroId = tonumber(rulesHeroId)
  if not inGoalList or #inGoalList == 0 then
    return false
  end
  local RecrtuitTaskRow = HeroHelperTool.GetRecrtuitTaskDataRow(rulesHeroId)
  local goalId2SortPrior = {}
  if RecrtuitTaskRow and RecrtuitTaskRow.OpMetaGoals then
    for k, v in ipairs(RecrtuitTaskRow.OpMetaGoals) do
      goalId2SortPrior[v] = k
    end
    table.sort(inGoalList, function(a, b)
      return goalId2SortPrior[a.goal_id] < goalId2SortPrior[b.goal_id]
    end)
    return true
  else
    return false
  end
end

-- Original source @HeroHelperTool.lua, lines 1170-1176.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroItemData]
HeroHelperTool.GetHeroItemData = function(itemId)
  local itemData
  if HeroItemData then
    itemData = HeroItemData[itemId]
  end
  return itemData
end

-- Original source @HeroHelperTool.lua, lines 1178-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinLotteryTable]
HeroHelperTool.GetHeroPropsMysticalSkinLotteryTable = function()
  return Facade.TableManager:GetTable("HeroPropsMysticalSkinLottery") or {}
end

-- Original source @HeroHelperTool.lua, lines 1182-1184.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinLotteryDataTable]
HeroHelperTool.GetHeroPropsMysticalSkinLotteryDataTable = function()
  return Facade.TableManager:GetTable("HeroPropsMysticalSkinLotteryData") or {}
end

-- Original source @HeroHelperTool.lua, lines 1186-1188.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinLotteryDescDataTable]
HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataTable = function()
  return Facade.TableManager:GetTable("HeroPropsMysticalSkinLotteryDescData") or {}
end

-- Original source @HeroHelperTool.lua, lines 1190-1192.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinStorageDataTable]
HeroHelperTool.GetHeroPropsMysticalSkinStorageDataTable = function()
  return Facade.TableManager:GetTable("HeroPropsMysticalSkinStorageData") or {}
end

-- Original source @HeroHelperTool.lua, lines 1195-1205.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinLotteryDataRowByClass]
HeroHelperTool.GetHeroPropsMysticalSkinLotteryDataRowByClass = function(InLotteryId)
  local HeroPropsMysticalSkinLotteryData = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDataTable()
  local ret = {}
  for k, dataRow in pairs(HeroPropsMysticalSkinLotteryData) do
    if dataRow.HeroItemLotteryId == InLotteryId then
      ret[dataRow.Class] = dataRow
    end
  end
  return ret
end

-- Original source @HeroHelperTool.lua, lines 1208-1218.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinLotteryDataRowByQuality]
HeroHelperTool.GetHeroPropsMysticalSkinLotteryDataRowByQuality = function(InLotteryId, InQuality)
  local classMap = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDataRowByClass(InLotteryId)
  if not classMap then
    return
  end
  local class = HeroHelperTool.GetHeroPropsMysticalClassByIndex(InQuality)
  if not class then
    return
  end
  return classMap[class]
end

-- Original source @HeroHelperTool.lua, lines 1221-1231.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinLotteryDescDataRowByQuality]
HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByQuality = function(InLotteryId, InQuality)
  local classMap = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByClass(InLotteryId)
  if not classMap then
    return
  end
  local class = HeroHelperTool.GetHeroPropsMysticalClassByIndex(InQuality)
  if not class then
    return
  end
  return classMap[class]
end

-- Original source @HeroHelperTool.lua, lines 1234-1244.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinLotteryDescDataRowByClass]
HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByClass = function(InLotteryId)
  local HeroPropsMysticalSkinLotteryDescData = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataTable()
  local ret = {}
  for k, dataRow in pairs(HeroPropsMysticalSkinLotteryDescData) do
    if dataRow.HeroItemLotteryId == InLotteryId then
      ret[dataRow.Class] = dataRow
    end
  end
  return ret
end

-- Original source @HeroHelperTool.lua, lines 1247-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetLotteryIdByHeroPropsId]
HeroHelperTool.GetLotteryIdByHeroPropsId = function(InHeroPropsId)
  local HeroPropsMysticalSkinLottery = HeroHelperTool.GetHeroPropsMysticalSkinLotteryTable()
  InHeroPropsId = tonumber(InHeroPropsId)
  for k, dataRow in pairs(HeroPropsMysticalSkinLottery) do
    for idx, heroPropsId in pairs(dataRow.HeroItemID) do
      if heroPropsId == InHeroPropsId then
        return dataRow.HeroItemLotteryId
      end
    end
  end
end

-- Original source @HeroHelperTool.lua, lines 1260-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetLotteryRowByLotteryId]
HeroHelperTool.GetLotteryRowByLotteryId = function(InLotteryId)
  local HeroPropsMysticalSkinLottery = HeroHelperTool.GetHeroPropsMysticalSkinLotteryTable()
  InLotteryId = tostring(InLotteryId)
  return HeroPropsMysticalSkinLottery[InLotteryId]
end

-- Original source @HeroHelperTool.lua, lines 1270-1278.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalSkinStorageDataRow]
HeroHelperTool.GetHeroPropsMysticalSkinStorageDataRow = function(InLotteryId, InSlotIndex)
  local HeroPropsMysticalSkinStorageData = HeroHelperTool.GetHeroPropsMysticalSkinStorageDataTable()
  for k, dataRow in pairs(HeroPropsMysticalSkinStorageData) do
    if dataRow.HeroItemLotteryId == InLotteryId and dataRow.Slot == InSlotIndex then
      return dataRow
    end
  end
end

-- Original source @HeroHelperTool.lua, lines 1289-1291.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalClassByIndex]
HeroHelperTool.GetHeroPropsMysticalClassByIndex = function(InIndex)
  return PropsMysticalClass2Index[InIndex]
end

-- Original source @HeroHelperTool.lua, lines 1293-1396.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsItemDetailTipsData]
HeroHelperTool.GetHeroPropsItemDetailTipsData = function(InlotteryId, inQuality)
  local tipsData = {}
  local lotteryDescD = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByQuality(InlotteryId, HeroArmedPropFashionQuality.Quality_D)
  local lotteryDescC = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByQuality(InlotteryId, HeroArmedPropFashionQuality.Quality_C)
  local lotteryDescB = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByQuality(InlotteryId, HeroArmedPropFashionQuality.Quality_B)
  local lotteryDescA = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByQuality(InlotteryId, HeroArmedPropFashionQuality.Quality_A)
  local lotteryDescS = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByQuality(InlotteryId, HeroArmedPropFashionQuality.Quality_S)
  tipsData[#tipsData + 1] = HeroHelperTool.GetTipsTitle1Line(Module.Hero.Config.Loc.QualityDesc)
  if lotteryDescD then
    local dName = lotteryDescD.Classname
    if inQuality == HeroArmedPropFashionQuality.Quality_D then
      dName = StringUtil.Key2StrFormat(Module.Hero.Config.Loc.CurClass, {
        curClassName = lotteryDescD.Classname
      })
    end
    local dDesc = ""
    local effectStrListD = HeroHelperTool.GetHeroPropsItemDetailEeffctDescData(InlotteryId, HeroArmedPropFashionQuality.Quality_D)
    for index, str in ipairs(effectStrListD) do
      if dDesc ~= "" then
        dDesc = dDesc .. "\n"
      end
      dDesc = dDesc .. "+" .. str
    end
    tipsData[#tipsData + 1] = HeroHelperTool.GetTipsTitle2AndContentLine(dName, dDesc)
  end
  if lotteryDescC then
    local cName = lotteryDescC.Classname
    if inQuality == HeroArmedPropFashionQuality.Quality_C then
      cName = StringUtil.Key2StrFormat(Module.Hero.Config.Loc.CurClass, {
        curClassName = lotteryDescC.Classname
      })
    end
    local cDesc = ""
    local effectStrListC = HeroHelperTool.GetHeroPropsItemDetailEeffctDescData(InlotteryId, HeroArmedPropFashionQuality.Quality_C)
    for index, str in ipairs(effectStrListC) do
      if cDesc ~= "" then
        cDesc = cDesc .. "\n"
      end
      cDesc = cDesc .. "+" .. str
    end
    tipsData[#tipsData + 1] = HeroHelperTool.GetTipsTitle2AndContentLine(cName, cDesc)
  end
  if lotteryDescB then
    local bName = lotteryDescB.Classname
    if inQuality == HeroArmedPropFashionQuality.Quality_B then
      bName = StringUtil.Key2StrFormat(Module.Hero.Config.Loc.CurClass, {
        curClassName = lotteryDescB.Classname
      })
    end
    local bDesc = ""
    local effectStrListB = HeroHelperTool.GetHeroPropsItemDetailEeffctDescData(InlotteryId, HeroArmedPropFashionQuality.Quality_B)
    for index, str in ipairs(effectStrListB) do
      if bDesc ~= "" then
        bDesc = bDesc .. "\n"
      end
      bDesc = bDesc .. "+" .. str
    end
    tipsData[#tipsData + 1] = HeroHelperTool.GetTipsTitle2AndContentLine(bName, bDesc)
  end
  if lotteryDescA then
    local aName = lotteryDescA.Classname
    if inQuality == HeroArmedPropFashionQuality.Quality_A then
      aName = StringUtil.Key2StrFormat(Module.Hero.Config.Loc.CurClass, {
        curClassName = lotteryDescA.Classname
      })
    end
    local aDesc = ""
    local effectStrListA = HeroHelperTool.GetHeroPropsItemDetailEeffctDescData(InlotteryId, HeroArmedPropFashionQuality.Quality_A)
    for index, str in ipairs(effectStrListA) do
      if aDesc ~= "" then
        aDesc = aDesc .. "\n"
      end
      aDesc = aDesc .. "+" .. str
    end
    tipsData[#tipsData + 1] = HeroHelperTool.GetTipsTitle2AndContentLine(aName, aDesc)
  end
  if lotteryDescS then
    local sName = lotteryDescS.Classname
    if inQuality == HeroArmedPropFashionQuality.Quality_S then
      sName = StringUtil.Key2StrFormat(Module.Hero.Config.Loc.CurClass, {
        curClassName = lotteryDescS.Classname
      })
    end
    local sDesc = ""
    local effectStrListS = HeroHelperTool.GetHeroPropsItemDetailEeffctDescData(InlotteryId, HeroArmedPropFashionQuality.Quality_S)
    for index, str in ipairs(effectStrListS) do
      if sDesc ~= "" then
        sDesc = sDesc .. "\n"
      end
      sDesc = sDesc .. "+" .. str
    end
    tipsData[#tipsData + 1] = HeroHelperTool.GetTipsTitle2AndContentLine(sName, sDesc)
  end
  tipsData[#tipsData + 1] = HeroHelperTool.GetTipsTitle2AndContentLine(nil, Module.Hero.Config.Loc.AdvanceDesc)
  return tipsData
end

-- Original source @HeroHelperTool.lua, lines 1398-1412.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsItemDetailEeffctDescData]
HeroHelperTool.GetHeroPropsItemDetailEeffctDescData = function(inLotteryId, inQuality)
  local ret = {}
  local lotteryDesc = HeroHelperTool.GetHeroPropsMysticalSkinLotteryDescDataRowByQuality(inLotteryId, inQuality)
  if not lotteryDesc then
    return ret
  end
  for index = 1, 6 do
    local str = lotteryDesc[string.format("FeatureDesc%d", index)]
    if str ~= "" then
      ret[#ret + 1] = lotteryDesc[string.format("FeatureDesc%d", index)]
    end
  end
  return ret
end

-- Original source @HeroHelperTool.lua, lines 1414-1416.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTipsTitle1Line]
HeroHelperTool.GetTipsTitle1Line = function(inContext, bHasSpaceLine)
  return {
    id = UIName2ID.Assembled_CommonMessageTips_V8,
    data = {
      textContent = inContext,
      styleRowId = "C000",
      fontStyleId = "Header3_28pt"
    }
  }
end

-- Original source @HeroHelperTool.lua, lines 1418-1420.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTipsTitle2AndContentLine]
HeroHelperTool.GetTipsTitle2AndContentLine = function(inTitle, inContext, bHasSpaceLine)
  return {
    id = UIName2ID.Assembled_CommonMessageTips_V6,
    data = {
      name = inTitle,
      desc = inContext,
      styleRowId = "C000",
      fontStyleId = "Header3_28pt"
    }
  }
end

-- Original source @HeroHelperTool.lua, lines 1423-1430.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTipsTitle2Line]
HeroHelperTool.GetTipsTitle2Line = function(inContext, bHasSpaceLine)
  if bHasSpaceLine then
    return {
      id = UIName2ID.Assembled_CommonMessageTips_V5,
      data = {
        textContent = inContext,
        styleRowId = "C000",
        fontStyleId = "Header1_24pt"
      }
    }
  else
    return {
      id = UIName2ID.Assembled_CommonMessageTips_V1,
      data = {
        textContent = inContext,
        styleRowId = "C000",
        fontStyleId = "Header1_24pt"
      }
    }
  end
end

-- Original source @HeroHelperTool.lua, lines 1432-1439.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTipsNormalTextLine]
HeroHelperTool.GetTipsNormalTextLine = function(inContext, bHasSpaceLine)
  if bHasSpaceLine then
    return {
      id = UIName2ID.Assembled_CommonMessageTips_V5,
      data = {
        textContent = inContext,
        styleRowId = "C000",
        fontStyleId = "Header1_24pt"
      }
    }
  else
    return {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = inContext,
        styleRowId = "C000",
        fontStyleId = "Header1_24pt"
      }
    }
  end
end

-- Original source @HeroHelperTool.lua, lines 1441-1443.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTipsSmallTextLine]
HeroHelperTool.GetTipsSmallTextLine = function(inContext)
  return {
    id = UIName2ID.Assembled_CommonMessageTips_V2,
    data = {
      textContent = inContext,
      styleRowId = "C000",
      fontStyleId = "Body0_20pt"
    }
  }
end

-- Original source @HeroHelperTool.lua, lines 1446-1455.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsLotteryTokenNum]
HeroHelperTool.GetHeroPropsLotteryTokenNum = function(inLotteryId)
  local ret = 0
  local lotteryDataRow = HeroHelperTool.GetLotteryRowByLotteryId(inLotteryId)
  if not lotteryDataRow then
    return ret
  end
  local lotteryTokenId = tonumber(lotteryDataRow.LotteryKeyId)
  ret = Server.CollectionServer:GetCollectionItemsNumById(lotteryTokenId)
  return ret
end

-- Original source @HeroHelperTool.lua, lines 1457-1472.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetHeroPropsMysticalClassSortName]
HeroHelperTool.GetHeroPropsMysticalClassSortName = function(inQuality)
  local Ret = "None"
  if inQuality == HeroArmedPropFashionQuality.Quality_S then
    Ret = Module.Hero.Config.Loc.ClassSSortName
  elseif inQuality == HeroArmedPropFashionQuality.Quality_A then
    Ret = Module.Hero.Config.Loc.ClassASortName
  elseif inQuality == HeroArmedPropFashionQuality.Quality_B then
    Ret = Module.Hero.Config.Loc.ClassBSortName
  elseif inQuality == HeroArmedPropFashionQuality.Quality_C then
    Ret = Module.Hero.Config.Loc.ClassCSortName
  elseif inQuality == HeroArmedPropFashionQuality.Quality_D then
    Ret = Module.Hero.Config.Loc.ClassDSortName
  end
  return Ret
end

-- Original source @HeroHelperTool.lua, lines 1475-1489.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:CreateHeroPropsItemWithCurScheme]
HeroHelperTool.CreateHeroPropsItemWithCurScheme = function(heroPropsId)
  local item = ItemBase:New(heroPropsId)
  if item then
    local feature = item:GetFeature(EFeatureType.HeroProps)
    if feature then
      local curHeroPropsFashionInfo = Server.HeroServer:GetCurHeroPropsFashionInfo(heroPropsId)
      if curHeroPropsFashionInfo then
        feature:SetFashionInfo(curHeroPropsFashionInfo.fashion_id, curHeroPropsFashionInfo.quality)
      end
      feature:SetNeedRHI(true)
      item:RefreshIsUseRenderTexture()
    end
  end
  return item
end

-- Original source @HeroHelperTool.lua, lines 1492-1501.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsEnoughCurrency]
HeroHelperTool.IsEnoughCurrency = function(inCurrencyId, inRequireNum)
  if inCurrencyId ~= ECurrencyItemId.BindDiamond then
    return
  end
  local ownedCurrencyNum = Module.Currency:GetNumByItemId(inCurrencyId)
  local currency_type_sub = ECurrencyItemId.Diamond
  local currentCurrencyCount_sub = Module.Currency:GetNumByItemId(currency_type_sub)
  return inRequireNum <= ownedCurrencyNum + currentCurrencyCount_sub
end

-- Original source @HeroHelperTool.lua, lines 1508-1532.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetBuySchemeDiamondAndBind]
HeroHelperTool.GetBuySchemeDiamondAndBind = function(requreNum)
  local bIsEnough = false
  local diamondNum = 0
  local bindNum = 0
  local ownedDiamondNum = Module.Currency:GetNumByItemId(ECurrencyItemId.Diamond)
  local ownedBindNum = Module.Currency:GetNumByItemId(ECurrencyItemId.BindDiamond)
  local sum = ownedDiamondNum + ownedBindNum
  bIsEnough = requreNum <= sum
  if bIsEnough then
    if requreNum <= ownedBindNum then
      bindNum = requreNum
      diamondNum = 0
    else
      bindNum = ownedBindNum
      diamondNum = requreNum - bindNum
    end
  else
    diamondNum = ownedDiamondNum
    bindNum = ownedBindNum
  end
  return bIsEnough, diamondNum, bindNum
end

-- Original source @HeroHelperTool.lua, lines 1537-1585.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetSettingInputKeyNames]
HeroHelperTool.GetSettingInputKeyNames = function(inActionOrAxisName, inConjunctionStr)
  if not IsHD() then
    return
  end
  local UDFHDKeySettingManager = import("DFHDKeySettingManager")
  if not isvalid(UDFHDKeySettingManager) then
    return
  end
  local KeySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  if not isvalid(KeySettingMgr) then
    return
  end
  local row = KeySettingMgr:GetRowByActionOrAxisName(inActionOrAxisName, 0, true)
  if not row then
    return
  end
  local results = UDFHDKeySettingManager.GetValidKeysFromSettingRow(row, 0)
  if not results then
    return
  end
  local rt
  local UDFHDKeyIconManager = import("DFHDKeyIconManager")
  if not isvalid(UDFHDKeyIconManager) then
    return
  end
  local KeyIconMgr = UDFHDKeyIconManager.Get(GetGameInstance())
  if not isvalid(KeyIconMgr) then
    return
  end
  for index, v in ipairs(results) do
    local KeyStr = KeyIconMgr:GetNameByFKey(v)
    local bIsExeConjunction = rt and inConjunctionStr
    if bIsExeConjunction then
      rt = rt .. inConjunctionStr .. KeyStr
    else
      rt = KeyStr
    end
  end
  return rt
end

-- Original source @HeroHelperTool.lua, lines 1589-1595.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsPosInWidgetArea]
HeroHelperTool.IsPosInWidgetArea = function(inPos, inUIWidget)
  if not inUIWidget or not inPos then
    return false
  end
  local geometry = inUIWidget:GetCachedGeometry()
  return USlateBlueprintLibrary.IsUnderLocation(geometry, inPos)
end

-- Original source @HeroHelperTool.lua, lines 1599-1609.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetTopBarCurrencyAreaWidget]
HeroHelperTool.GetTopBarCurrencyAreaWidget = function()
  local topBar = Module.CommonBar:GetTopBarUIInst()
  if not topBar then
    return
  end
  if IsHD() then
    return topBar._wtGP_Currency
  else
    return topBar._wtHbInfo
  end
end

-- Original source @HeroHelperTool.lua, lines 1612-1625.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetAccessoryIdBelongHeroFashion]
HeroHelperTool.GetAccessoryIdBelongHeroFashion = function(inFashionId, inAccessoryType)
  local fashionDataTable = HeroHelperTool.GetFashionDataTable()
  local fashionDataRow = fashionDataTable[inFashionId]
  if not fashionDataRow then
    return nil
  end
  local items = fashionDataRow.HeroItemIDs
  for _, heroCommerceItemID in ipairs(items) do
    if ItemHelperTool.GetSubTypeById(heroCommerceItemID) == inAccessoryType then
      return heroCommerceItemID
    end
  end
end

-- Original source @HeroHelperTool.lua, lines 1628-1642.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:ExcutionCanEquipedFashionId]
HeroHelperTool.ExcutionCanEquipedFashionId = function(inFashionId, inExcutionId)
  local ret = false
  inFashionId = tostring(inFashionId)
  local excutionDataRow = HeroHelperTool.GetAccessoryDataRow(inExcutionId)
  if not excutionDataRow then
    return ret
  end
  for _, fashionId in ipairs(excutionDataRow.BelongedFashionIDs) do
    if fashionId == "0" or fashionId == inFashionId then
      ret = true
      break
    end
  end
  return ret
end

-- Original source @HeroHelperTool.lua, lines 1645-1655.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:CheckHasHeroProfile]
HeroHelperTool.CheckHasHeroProfile = function(heroId)
  local heroProfile = Facade.TableManager:GetTable("HeroProfile")
  if heroProfile then
    for _, profile in pairs(heroProfile) do
      if tostring(profile.ID) == tostring(heroId) then
        return true
      end
    end
  end
  return false
end

-- Original source @HeroHelperTool.lua, lines 1657-1664.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsShowFashionTipsDetail]
HeroHelperTool.IsShowFashionTipsDetail = function(fashionId)
  if not fashionId then
    return false
  end
  local fashionQuality = ItemHelperTool.GetQualityTypeById(fashionId)
  return fashionQuality == 5 or fashionQuality == 4
end

-- Original source @HeroHelperTool.lua, lines 1669-1673.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsDisplayReddotHeroAccessorryByType]
HeroHelperTool.IsDisplayReddotHeroAccessorryByType = function(heroId, type, bExcludeGeneral)
  local isHeroUnlocked = Server.HeroServer:IsCanUseHero(heroId)
  local ret = isHeroUnlocked and Server.HeroServer:HasUnreadAccessorryByType(heroId, type, bExcludeGeneral)
  return ret
end

-- Original source @HeroHelperTool.lua, lines 1677-1679.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsDisplayReddotHeroAccessorry]
HeroHelperTool.IsDisplayReddotHeroAccessorry = function(heroId, bExcludeGeneral)
  return Server.HeroServer:HasUnreadAccessorry(heroId, bExcludeGeneral, true)
end

-- Original source @HeroHelperTool.lua, lines 1685-1707.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsDisplayReddotHeroCard]
HeroHelperTool.IsDisplayReddotHeroCard = function(heroId, cardType, bExcludeGeneral)
  if not Server.HeroServer:IsCanUseHero(heroId) then
    return false
  end
  local fAction
  if cardType == Module.Hero.Config.ECardSubViewType.ExclusiveCard then
    fAction = HeroHelperTool.IsExclusiveCard
  elseif cardType == Module.Hero.Config.ECardSubViewType.GeneralCard then
    fAction = HeroHelperTool.IsGeneralCard
  end
  local unreadAccessories = Server.HeroServer:GetUnreadAccessoryIds(heroId, EHeroAccessroy.Card, bExcludeGeneral)
  local allHeroCardData = HeroHelperTool.GetHeroCardData() or {}
  for _, cardId in ipairs(unreadAccessories) do
    local cardData = allHeroCardData[tostring(cardId)]
    if cardData and fAction(cardData) then
      return true
    end
  end
  return false
end

-- Original source @HeroHelperTool.lua, lines 1725-1754.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetCommercialDownloadWithDefaultResource]
HeroHelperTool.GetCommercialDownloadWithDefaultResource = function(inItmeData)
  if not inItmeData then
    logerror("HeroHelperTool.GetCommercialDownloadWithDefaultResource inItmeData is nil")
    return false, nil
  end
  local nowModuleName = Module.ExpansionPackCoordinator:GetDownloadCategary(inItmeData.id)
  local bIsDownload = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(nowModuleName) == 1
  local path = ""
  if ItemType2DefaultResource[inItmeData.itemMainType] and ItemType2DefaultResource[inItmeData.itemMainType][inItmeData.itemSubType] then
    path = ItemType2DefaultResource[inItmeData.itemMainType][inItmeData.itemSubType]
  end
  loginfo("HeroHelperTool.GetCommercialDownloadWithDefaultResource inItmeID:" .. tostring(inItmeData.id) .. " nowModuleName:" .. tostring(nowModuleName) .. " bIsDownload:" .. tostring(bIsDownload) .. "path = " .. tostring(path))
  return bIsDownload, path
end

-- Original source @HeroHelperTool.lua, lines 1759-1767.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsDownloadedByItemId]
HeroHelperTool.IsDownloadedByItemId = function(inItemId)
  if not inItemId then
    logerror("HeroHelperTool.IsDownloadedByItemId inItemId is nil")
    return true
  end
  local moduleKey = Module.ExpansionPackCoordinator:GetDownloadCategary(inItemId)
  return LiteDownloadManager:IsDownloadedByModuleName(moduleKey)
end

-- Original source @HeroHelperTool.lua, lines 1773-1789.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetDefaultResouceByType]
HeroHelperTool.GetDefaultResouceByType = function(inItemType, inAccessoryType)
  local resPath = FSoftObjectPath()
  local itemDefaultRes = ItemType2DefaultResource[inItemType]
  if itemDefaultRes then
    local defaultResPath = itemDefaultRes[inAccessoryType]
    if defaultResPath then
      resPath:SetPath(defaultResPath)
    else
      logwarning("HeroHelperTool.GetDefaultResourceByType no found inAccessoryType:" .. tostring(inAccessoryType))
    end
  else
    logwarning("HeroHelperTool.GetDefaultResourceByType no found inItemType:" .. tostring(inItemType))
  end
  return resPath
end

-- Original source @HeroHelperTool.lua, lines 1795-1811.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetDefaultFashionIdByHeroId]
HeroHelperTool.GetDefaultFashionIdByHeroId = function(inHeroId)
  if not inHeroId then
    return nil
  end
  inHeroId = tostring(inHeroId)
  local FashionTable = HeroHelperTool.GetFashionDataTable()
  for _, fashionRow in pairs(FashionTable) do
    if fashionRow and fashionRow.BelongedHeroID and tostring(fashionRow.BelongedHeroID) == inHeroId and fashionRow.IsDefUnlock and fashionRow.IsDefEquip then
      return tostring(fashionRow.FashionID)
    end
  end
  return nil
end

-- Original source @HeroHelperTool.lua, lines 1814-1816.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:GetArmedPropSkinDataTable]
HeroHelperTool.GetArmedPropSkinDataTable = function()
  return ArmedPropSkinDataTable
end

-- Original source @HeroHelperTool.lua, lines 1828-1851.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.HeroHelperTool][string:IsMultiActionType]
HeroHelperTool.IsMultiActionType = function(propId)
  local multiActionTypes = {
    ECommercializationResourceType.TwoPersonGesture,
    ECommercializationResourceType.TwoPersonEmote,
    ECommercializationResourceType.MultiPersonEmote
  }
  local commercializationEmoteTable = Facade.TableManager:GetTable("Resource/ResourceEmoteCommercializationTable")
  local commercializationEmoteItem = commercializationEmoteTable and commercializationEmoteTable[tonumber(propId)]
  if commercializationEmoteItem and commercializationEmoteItem.Type then
    return table.contains(multiActionTypes, commercializationEmoteItem.Type)
  end
  local commercializationTable = Facade.TableManager:GetTable("Resource/ResourceCommercializationTable")
  local commercializationItem = commercializationTable and commercializationTable[tonumber(propId)]
  if commercializationItem and commercializationItem.Type then
    return table.contains(multiActionTypes, commercializationItem.Type)
  end
  return false
end

return HeroHelperTool
