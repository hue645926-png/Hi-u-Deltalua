-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.Observer.HeroDataObserv<truncated>
-- Debug sources: @HeroDataObserver.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroDataObserv_truncated = {}

-- Original source @HeroDataObserver.lua, lines 14-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.Observer.HeroDataObserv<truncated>][string:Init]
HeroDataObserv_truncated.Init = function(self)
  self.name = "Hero"
  self._obType = EReddotTrieObserverType.Hero
  HeroDataTrie:InitTrie()
  self._reddotDataTrie = HeroDataTrie
  self:RegisterSupplyDataNode()
end

-- Original source @HeroDataObserver.lua, lines 23-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.HeroDotUnit.Observer.HeroDataObserv<truncated>][string:RegisterSupplyDataNode]
HeroDataObserv_truncated.RegisterSupplyDataNode = function(self)
  local heroDataList = Facade.TableManager:GetTable("Hero/HeroData")
  for id, heroData in pairs(heroDataList) do
    loginfo("HeroData.HeroId", heroData.HeroId)
    local keyArchive = string.format("NewUnlockArchive_Hero%s", heroData.HeroId)
    local dataArchive = self:GetReddotDataNodeByKey(keyArchive)
    if not dataArchive then
      self:AddReddotDataNode(keyArchive, HeroDataTrie.CheckNewUnlockArchiveByHeroIdx, heroData.HeroId)
    end
    local keyReward = string.format("CanTakeRewards_Hero%s", heroData.HeroId)
    local dataReward = self:GetReddotDataNodeByKey(keyReward)
    if not dataReward then
      self:AddReddotDataNode(keyReward, HeroDataTrie.CheckCanTakeRewardsByHeroIdx, heroData.HeroId)
    end
    local customizationKey = string.format("NewUnlockCommerceItem_Customization%s", heroData.HeroId)
    local customizationData = self:GetReddotDataNodeByKey(customizationKey)
    if not customizationData then
      self:AddReddotDataNode(customizationKey, HeroDataTrie.CheckCustomizationRedDot, heroData.HeroId)
    end
    local generalRedPointKey = string.format("GeneralRedPoint_Hero%s", heroData.HeroId)
    local generalRedPointData = self:GetReddotDataNodeByKey(generalRedPointKey)
    if not generalRedPointData then
      self:AddReddotDataNode(generalRedPointKey, HeroDataTrie.CheckGeneralRedPointByHeroId, heroData.HeroId)
    end
  end
  for index = 1, 5 do
    local keyFirstTab = string.format("NewUnlockCommerceItem_Customization%s_HeroCommerceFirstTab%s", 1, index)
    local dataFirstTab = self:GetReddotDataNodeByKey(keyFirstTab)
    if not dataArchive then
      self:AddReddotDataNode(keyFirstTab, HeroDataTrie.CheckHeroCommerceFirstTabRedDot, index)
    end
    if index == 2 then
      for index1 = 1, 2 do
        local keySecondTab = string.format("NewUnlockCommerceItem_Customization%s_HeroCommerceFirstTab%s_HeroCommerceSecondTab%s", 1, index, index1)
        local dataSecondTab = self:GetReddotDataNodeByKey(keySecondTab)
        if not dataArchive then
          self:AddReddotDataNode(keySecondTab, HeroDataTrie.CheckHeroCommerceSecondTabRedDot, {index, index1})
        end
      end
    end
    if index == 3 then
      for index1 = 1, 4 do
        local keySecondTab = string.format("NewUnlockCommerceItem_Customization%s_HeroCommerceFirstTab%s_HeroCommerceSecondTab%s", 1, index, index1)
        local dataSecondTab = self:GetReddotDataNodeByKey(keySecondTab)
        if not dataArchive then
          self:AddReddotDataNode(keySecondTab, HeroDataTrie.CheckHeroCommerceSecondTabRedDot, {index, index1})
        end
      end
    end
  end
end

return HeroDataObserv_truncated
