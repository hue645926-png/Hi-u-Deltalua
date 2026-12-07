-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie
-- Debug sources: @HeroDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroDataTrie = {}

-- Original source @HeroDataTrie.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie][string:InitTrie]
HeroDataTrie.InitTrie = function(self)
  self:GenerateSubTrie(HeroManifest)
end

-- Original source @HeroDataTrie.lua, lines 19-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie][string:CheckCanTakeRewardsByHeroIdx]
HeroDataTrie.CheckCanTakeRewardsByHeroIdx = function(heroId)
  if heroId then
    return Server.HeroServer:CanHeroLineTakeReward(heroId)
  end
  return false
end

-- Original source @HeroDataTrie.lua, lines 26-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie][string:CheckNewUnlockArchiveByHeroIdx]
HeroDataTrie.CheckNewUnlockArchiveByHeroIdx = function(heroId)
  if heroId then
    return Server.HeroServer:GetIsNewUnlockArchive(heroId)
  end
  return false
end

-- Original source @HeroDataTrie.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie][string:CheckHasUnreadCommerceItem]
HeroDataTrie.CheckHasUnreadCommerceItem = function()
  return HeroHelperTool.IsDisplayReddotHeroAccessorry() or Server.HeroServer:HasUnreadFashion()
end

-- Original source @HeroDataTrie.lua, lines 37-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie][string:CheckCustomizationRedDot]
HeroDataTrie.CheckCustomizationRedDot = function(heroId)
  heroId = tonumber(heroId)
  local redDotFlag = false
  if heroId == 1 then
    heroId = Module.Hero:GetCurShowHeroId()
    redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorry(heroId, false)
  else
    local firstEnterUsedHeroId = Module.Hero:GetFirstEnterUsedHeroId()
    local bExcludeGeneral = heroId ~= tonumber(firstEnterUsedHeroId)
    redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorry(heroId, bExcludeGeneral)
  end
  redDotFlag = redDotFlag or Server.HeroServer:HasUnreadFashion(heroId)
  return redDotFlag
end

-- Original source @HeroDataTrie.lua, lines 58-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie][string:CheckHeroCommerceFirstTabRedDot]
HeroDataTrie.CheckHeroCommerceFirstTabRedDot = function(firstTabID)
  local redDotFlag = false
  local heroId = Module.Hero:GetCurShowHeroId()
  local firstEnterUsedHeroId = Module.Hero:GetFirstEnterUsedHeroId()
  local bExcludeGeneral = false
  if firstTabID == 1 then
    redDotFlag = Server.HeroServer:HasUnreadFashion(heroId)
  end
  if firstTabID == 2 then
    redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.Card, bExcludeGeneral)
  end
  if firstTabID == 3 then
    redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.Gesture, bExcludeGeneral) or HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.SparyPaint, bExcludeGeneral) or HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.Lines, bExcludeGeneral) or HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.AnimShow, bExcludeGeneral)
  end
  if firstTabID == 4 then
    redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.Execution, bExcludeGeneral)
  end
  if firstTabID == 5 then
    redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.Watch, bExcludeGeneral)
  end
  return redDotFlag
end

-- Original source @HeroDataTrie.lua, lines 88-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie][string:CheckHeroCommerceSecondTabRedDot]
HeroDataTrie.CheckHeroCommerceSecondTabRedDot = function(tabIdxTable)
  local firstTabID = tabIdxTable[1]
  local secondTabID = tabIdxTable[2]
  local redDotFlag = false
  local heroId = Module.Hero:GetCurShowHeroId()
  local firstEnterUsedHeroId = Module.Hero:GetFirstEnterUsedHeroId()
  local bExcludeGeneral = false
  if firstTabID == 3 then
    if secondTabID == 1 then
      redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.Gesture, bExcludeGeneral)
    end
    if secondTabID == 2 then
      redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.AnimShow)
    end
    if secondTabID == 3 then
      redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.SparyPaint, bExcludeGeneral)
    end
    if secondTabID == 4 then
      redDotFlag = HeroHelperTool.IsDisplayReddotHeroAccessorryByType(heroId, EHeroAccessroy.Lines, bExcludeGeneral)
    end
  elseif firstTabID == 2 then
    if secondTabID == 1 then
      redDotFlag = HeroHelperTool.IsDisplayReddotHeroCard(heroId, Module.Hero.Config.ECardSubViewType.ExclusiveCard, false)
    elseif secondTabID == 2 then
      redDotFlag = HeroHelperTool.IsDisplayReddotHeroCard(heroId, Module.Hero.Config.ECardSubViewType.GeneralCard, false)
    end
  end
  return redDotFlag
end

-- Original source @HeroDataTrie.lua, lines 121-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.HeroTrie.HeroDataTrie][string:CheckGeneralRedPointByHeroId]
HeroDataTrie.CheckGeneralRedPointByHeroId = function(heroId)
  local findNewRrowLine = false
  if heroId then
    local heroRedPointData = Server.HeroServer:GetGeneralHeroRedPoint(heroId)
    if heroRedPointData then
      for _, goalInfo in pairs(heroRedPointData) do
        if goalInfo.type == HeroRedDotInfoType.RedDotNewGrowlineLevel then
          findNewRrowLine = true
        end
      end
    end
  end
  return findNewRrowLine
end

return HeroDataTrie
