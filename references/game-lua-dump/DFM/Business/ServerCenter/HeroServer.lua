-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.HeroServer
-- Debug sources: @HeroServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroServer = {}

-- Original source @HeroServer.lua, lines 63-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUseAccessory].<upvalue:HeroServerModeConfig>[number:1][string:usedHeroIdSetter]
HeroServer.DoUseAccessory_usedHeroIdSetter = function(self, heroId, bossType)
  bossType = setdefault(bossType, MatchRebornBossType.RebornBossTypeNone)
  local heroInfo = HeroDataTable[tostring(heroId)]
  if not heroInfo then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.HeroChangedFailed)
    logerror("HeroServer:DoUseHeroReq(heroId) heroInfo is nil", heroId)
    return false
  end
  if heroInfo.BossModeType ~= bossType then
    logerror("HeroServer:DoUseHeroReq(heroId) bossType != heroInfo.BossModeType", heroId, bossType, heroInfo.BossModeType)
    bossType = heroInfo.BossModeType
  end
  local fCallback
  if bossType == MatchRebornBossType.RebornBossTypeNone then
    function fCallback(res)
      loginfo("[HeroServer] DoUseHeroReq:", "SOL:", res.hero_id)
      
      self.heroSelected_SOL = res.hero_id
      self.heroRecords_SOL[tostring(heroInfo.ArmedForceId)] = res.hero_id
      self:PostUpdateArmedForceHeroUsed(EArmedForceMode.SOL)
      self.Events.evtSOLUsedHeroIdChanged:Invoke(res.hero_id)
      self.Events.evtUsedHeroIdChanged:Invoke(res.hero_id, EArmedForceMode.SOL)
    end
  else
    function fCallback(res)
      loginfo("[HeroServer] DoUseHeroReq:", "SOL:", res.hero_id, "BossType:", res.reborn_boss_type)
      
      self.heroSelected_Saeed = res.hero_id
      self:PostUpdateArmedForceHeroUsed(EArmedForceMode.SOL)
      self.Events.evtSOLUsedHeroIdChanged:Invoke(res.hero_id)
      self.Events.evtUsedHeroIdChanged:Invoke(res.hero_id, EArmedForceMode.SOL)
      self.Events.evtBossModeUsedHeroIdChanged:Invoke(res.hero_id)
    end
  end
  self:DoSelectHeroReq(heroId, MatchGameMode.WorldGameMode, fCallback, bossType)
  return true
end

-- Original source @HeroServer.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUseAccessory].<upvalue:HeroServerModeConfig>[number:1][string:usedHeroIdGetter]
HeroServer.DoUseAccessory_usedHeroIdGetter = function(self, bIncludeAllSolMode)
  return self:GetSOLUsedHeroId(bIncludeAllSolMode)
end

-- Original source @HeroServer.lua, lines 107-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUseAccessory].<upvalue:HeroServerModeConfig>[number:2][string:usedHeroIdSetter]
HeroServer.DoUseAccessory_usedHeroIdSetter__L107_117 = function(self, heroId)
  local function fCallback(res)
    loginfo("[HeroServer] DoUseHeroReq:", "MP:", res.hero_id)
    
    self.heroSelected_MP = res.hero_id
    self:PostUpdateArmedForceHeroUsed(EArmedForceMode.MP)
    self.Events.evtMPUsedHeroIdChanged:Invoke(res.hero_id)
    self.Events.evtUsedHeroIdChanged:Invoke(res.hero_id, EArmedForceMode.MP)
  end

  self:DoSelectHeroReq(heroId, MatchGameMode.TDMGameMode, fCallback)
  return true
end

-- Original source @HeroServer.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUseAccessory].<upvalue:HeroServerModeConfig>[number:2][string:usedHeroIdGetter]
HeroServer.DoUseAccessory_usedHeroIdGetter__L118_120 = function(self)
  return self:GetMPUsedHeroId()
end

-- Original source @HeroServer.lua, lines 126-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:Ctor]
HeroServer.Ctor = function(self)
  self._solUsedHeroId = nil
  self.heroes = {}
  self.heroId2HeroData = {}
  self.heroId2HeroDataFilterCache = {}
  self.heroId2FashionData = {}
  self.heroId2FashionList = {}
  self.heroId2HeroLoadLevel = {}
  self.heroId2heroAccessories = {}
  self.fashionId2FashionData = {}
  self.heroId2HeroPropsMysticalSkinInfoData = {}
  self._heroRelevantUnlockState = {}
  self.Events = {
    evtHeroesUpdated = LuaEvent:NewIns("HeroServer.evtHeroesUpdated"),
    evtFetchHeroDataChanged = LuaEvent:NewIns("HeroServer.evtFetchHeroDataChanged"),
    evtMPUsedHeroIdChanged = LuaEvent:NewIns("HeroServer.evtMPUsedHeroIdChanged"),
    evtSOLUsedHeroIdChanged = LuaEvent:NewIns("HeroServer.evtSOLUsedHeroIdChanged"),
    evtUsedHeroIdChanged = LuaEvent:NewIns("HeroServer.evtUsedHeroIdChanged"),
    evtHeroArmedPropChanged = LuaEvent:NewIns("HeroServer.evtHeroArmedPropChanged"),
    evtBossModeUsedHeroIdChanged = LuaEvent:NewIns("HeroServer.evtBossModeUsedHeroIdChanged"),
    evtHeroLastAbilityChanged = LuaEvent:NewIns("HeroServer.evtHeroLastAbilityChanged"),
    evtHeroUnlockNtf = LuaEvent:NewIns("HeroServer.evtHeroUnlockNtf"),
    evtAccessoryUnlockNtf = LuaEvent:NewIns("HeroServer.evtAccessoryUnlockNtf"),
    evtHeroFashionPriorChange = LuaEvent:NewIns("HeroServer.evtHeroFashionPriorChange"),
    evtHeroAccessoryChange = LuaEvent:NewIns("HeroServer.evtHeroAccessoryChange"),
    evtHeroCardReddotsChanged = LuaEvent:NewIns("HeroServer.evtHeroCardReddotsChanged"),
    evtHeroLineDataChanged = LuaEvent:NewIns("HeroServer.evtHeroLineDataChanged"),
    evtHeroGeneralReddotDataChanged = LuaEvent:NewIns("HeroServer.evtHeroGeneralReddotDataChanged"),
    evtOnCommerceReadStateChanged = LuaEvent:NewIns("HeroServer.evtOnCommerceReadStateChanged"),
    evtHeroLoadLvlUpgrade = LuaEvent:NewIns("HeroServer.evtHeroLoadLvlUpgrade"),
    evtHeroServerDataFetchFailed = LuaEvent:NewIns("HeroServer.evtHeroServerDataFetchFailed"),
    evtOnChangedRecruitingHero = LuaEvent:NewIns("HeroServer.evtOnChangedRecruitingHero"),
    evtOnChangedRecruitmentInfo = LuaEvent:NewIns("HeroServer.evtOnChangedRecruitmentInfo"),
    evtOnChangedHeroPropsMysticalInfo = LuaEvent:NewIns("HeroServer.evtOnChangedHeroPropsMysticalInfo"),
    evtOnUpgradedHeroPropsMysticalLottery = LuaEvent:NewIns("HeroServer.evtOnUpgradedHeroPropsMysticalLottery"),
    evtShowSchemeSaveEffect = LuaEvent:NewIns("evtShowSchemeSaveEffect"),
    evtUnlockBadge = LuaEvent:NewIns("evtUnlockBadge")
  }
  self._evtOnCommerceReadStateChangedTimer = nil
  self._unlockedHeroIds = {}
  self._unlockedFashionIds = {}
  self._unlockedAccessoryIds = {}
  self._unlockedHeroIdsLatent = {}
  self._unlockedFashionIdsLatent = {}
  self._unlockedAccessoryIdsLatent = {}
  self._TriggerUnlockEvtImmediate = false
  self._CachedTriggerUnlockEvtImmediate = false
  self._HeroId2IsReaded = {}
  self._HeroFashionId2HeroPropsMysticalIsReaded = {}
  self._CachedHeroId2HasUnreadedByType = {}
  self._unlockedBadgeIds = {}
  self._heroIds = {}
  self._delayChangeReadStatPropIdSet = {}
  self._fDelayChangeReadStateCallback = {}
  self._delayChangeReadStateTimer = nil
  self._delayChangePlayStatPropIdSet = {}
  self._delayChangePlayStateTimer = nil
  self._inGame = false
  self._bSkipFetchWarningTips = false
  self._bForceLegacyLoadHeroList = false
end

-- Original source @HeroServer.lua, lines 233-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:OnInitServer]
HeroServer.OnInitServer = function(self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtSOLUsedExpertIdChanged, self.OnSOLExpertIdChanged, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtMPUsedExpertIdChanged, self.OnMPExpertIdChanged, self)
  Facade.ProtoManager:AddNtfListener("CSHeroUnlockNtf", self._OnCSHeroUnlockNtf, self)
  Facade.ProtoManager:AddNtfListener("CSHeroLoadLvlUpgradeNtf", self._OnCSHeroLoadLvlUpgradeNtf, self)
  Facade.ProtoManager:AddNtfListener("CSHeroGrowLineGoalsNtf", self._OnCSHeroLineDataUpdateNtf, self)
  Facade.ProtoManager:AddNtfListener("CSHeroChangeChallengeNtf", self._OnCSHeroChangeChallengeNtf, self)
end

-- Original source @HeroServer.lua, lines 242-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:OnDestroyServer]
HeroServer.OnDestroyServer = function(self)
  self:RemoveAllLuaEvent()
  self:_CancelDelayCommerceReadStateChanged()
  self:_CancelDelayChangeReadStateTimer()
  self:_CancelDelayChangePlayStateTimer()
end

-- Original source @HeroServer.lua, lines 256-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:OnLoadingLogin2Frontend]
HeroServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  loginfo("[HeroServer] OnLoadingLogin2Frontend.")
  self._inGame = false
  self._TriggerUnlockEvtImmediate = self._CachedTriggerUnlockEvtImmediate
  self:FetchServerData()
  self:FlushUnlockInfo()
end

-- Original source @HeroServer.lua, lines 264-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:OnLoadingGame2Frontend]
HeroServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  loginfo("[HeroServer] OnLoadingGame2Frontend.")
  self._inGame = false
  self._TriggerUnlockEvtImmediate = self._CachedTriggerUnlockEvtImmediate
  self:FetchServerData()
  self:FlushUnlockInfo()
end

-- Original source @HeroServer.lua, lines 272-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:OnLoadingFrontend2Game]
HeroServer.OnLoadingFrontend2Game = function(self, gameFlowType)
  loginfo("[HeroServer] OnLoadingFrontend2Game.")
  self._inGame = true
  self.heroes = {}
  self.heroId2HeroDataFilterCache = {}
  local heroIds = {}
  for k, v in pairs(self.heroId2HeroData) do
    local hero = {}
    hero.hero_id = v.hero_id
    heroIds[tostring(hero.hero_id)] = hero
  end
  self.heroId2HeroData = heroIds
  self.heroId2FashionData = {}
  self.heroId2FashionList = {}
  self.heroId2HeroLoadLevel = {}
  self.heroId2heroAccessories = {}
  self._unlockedHeroIds = {}
  self._unlockedFashionIds = {}
  self._unlockedAccessoryIds = {}
  self.fashionId2FashionData = {}
  self.heroId2HeroPropsMysticalSkinInfoData = {}
  self._CachedTriggerUnlockEvtImmediate = self._TriggerUnlockEvtImmediate
  self._TriggerUnlockEvtImmediate = true
  self._CachedHeroId2HasUnreadedByType = {}
end

-- Original source @HeroServer.lua, lines 302-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:FetchServerData]
HeroServer.FetchServerData = function(self)
  loginfo("[HeroServer] FetchServerData.")
  self:DoLoadHeroListReq()
  self:SendHaroUnlockInfo()
end

-- Original source @HeroServer.lua, lines 310-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroModeSpecialItems]
HeroServer.GetHeroModeSpecialItems = function(self, heroId, gamemode)
  if self.heroes[tostring(heroId)] == nil then
    return nil
  end
  local lastAbilityList = self.heroes[tostring(heroId)].equipped_ability
  if lastAbilityList and next(lastAbilityList) then
    for _, abilityData in pairs(lastAbilityList) do
      if abilityData.game_mode == gamemode then
        return abilityData.special_items
      end
    end
  else
    loginfo("lastAbilityList is nil")
  end
  return nil
end

-- Original source @HeroServer.lua, lines 328-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsOwningHero]
HeroServer.IsOwningHero = function(self, heroId)
  if not HeroHelperTool.IsHeroId(tostring(heroId)) then
    return false
  end
  local heroRawData = self.heroId2HeroData[tostring(heroId)]
  if heroRawData then
    return heroRawData.is_unlock
  end
  return false
end

-- Original source @HeroServer.lua, lines 341-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsCanUseHero]
HeroServer.IsCanUseHero = function(self, heroId)
  if not HeroHelperTool.IsHeroId(tostring(heroId)) then
    return false
  end
  local reason = Server.ExperienceDataServer:GetExDataReasonByItemId(heroId)
  if reason ~= nil and reason ~= EExperienceReasonType.None then
    return true
  end
  return self:IsOwningHero(heroId)
end

-- Original source @HeroServer.lua, lines 356-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsHeroUserSelectable]
HeroServer.IsHeroUserSelectable = function(self, heroId)
  heroId = tostring(heroId)
  return HeroHelperTool.IsHeroId(heroId) and HeroHelperTool.IsHeroSelectable(heroId)
end

-- Original source @HeroServer.lua, lines 362-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUnlockSOLHeroReq]
HeroServer.DoUnlockSOLHeroReq = function(self, heroId, fOnUnlockHero)
  if not self:IsOwningHero(heroId) and HeroHelperTool.IsHeroForSale(heroId) then
    local req = pb.CSHeroBuyReq:New()
    req.props = {
      {
        id = tonumber(heroId),
        num = 1
      }
    }
    req.total_prices = {
      {
        money_type = tonumber(HeroHelperTool.GetHeroMoneyType1(heroId)),
        price = HeroHelperTool.GetHeroPrice1(heroId)
      }
    }
    req:Request(function(res)
      if res.result == 0 then
        self:FetchHeroData(function()
          self:DoUseSOLHero(heroId)
          if fOnUnlockHero then
            fOnUnlockHero(true)
          end
        end)
      elseif fOnUnlockHero then
        fOnUnlockHero(false)
      end
    end)
  end
end

-- Original source @HeroServer.lua, lines 395-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:RemoveInvalidHeroData]
HeroServer.RemoveInvalidHeroData = function(self, validKey)
  local function fAction(data)
    if data then
      table.filter(data, function(_v, _k)
        return table.contains(validKey, tonumber(_k))
      end)
      return data
    else
      return {}
    end
  end

  self.heroId2HeroData = fAction(self.heroId2HeroData)
  self.heroId2LineDate = fAction(self.heroId2LineDate)
  self.heroId2FashionData = fAction(self.heroId2FashionData)
  self.heroId2FashionList = fAction(self.heroId2FashionList)
  self.heroId2HeroLoadLevel = fAction(self.heroId2HeroLoadLevel)
  self.heroId2heroAccessories = fAction(self.heroId2heroAccessories)
end

-- Original source @HeroServer.lua, lines 417-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_ProcessLoadHeroData]
HeroServer.ProcessLoadHeroData = function(self, res, bIncrementalFetch, fFinishCallbackFun)
  bIncrementalFetch = setdefault(bIncrementalFetch, false)
  loginfo("[HeroServer:_FetchHeroDataCallback] res:", res.result)
  if res.result == 0 then
    if not bIncrementalFetch then
      self.heroId2HeroData = {}
      self.heroId2FashionData = {}
      self.heroId2FashionList = {}
      self.heroId2HeroLoadLevel = {}
      self.heroId2LineDate = {}
      self.heroId2heroAccessories = {}
    else
      self:RemoveInvalidHeroData(self._heroIds)
    end
    self.heroId2HeroDataFilterCache = {}
    self.fashionId2FashionData = {}
    self:_BuildHeroPropsMysticalSkinInfoData(res.heros)
    local bCheckBadge = true
    
    local function pocessHeroData(rawHero)
      if self:CheckHeroConfigExist(rawHero.hero_id) then
        local heroIdStr = tostring(rawHero.hero_id)
        self:HeroInternetBar(rawHero)
        self.heroId2HeroData[heroIdStr] = rawHero
        self.heroId2FashionData[heroIdStr] = rawHero.fashion_equipped
        self.heroId2FashionList[heroIdStr] = rawHero.fashion_list
        self.heroId2HeroLoadLevel[heroIdStr] = rawHero.load_level
        self.heroId2LineDate[heroIdStr] = rawHero.grow_line_data
        if bCheckBadge then
          self:_CheckNewUnlockBadge(rawHero.accessories)
          bCheckBadge = false
        end
        for key, accessory in pairs(rawHero.accessories) do
          local type = ItemHelperTool.GetSubTypeById(accessory.item.prop_id)
          if type then
            if not self.heroId2heroAccessories[heroIdStr] then
              self.heroId2heroAccessories[heroIdStr] = {
                [type] = {
                  [accessory.item.prop_id] = accessory
                }
              }
            elseif not self.heroId2heroAccessories[heroIdStr][type] then
              self.heroId2heroAccessories[heroIdStr][type] = {
                [accessory.item.prop_id] = accessory
              }
            else
              if not self.heroId2heroAccessories[heroIdStr][type][accessory.item.prop_id] then
                self.heroId2heroAccessories[heroIdStr][type][accessory.item.prop_id] = accessory
              else
              end
            end
          end
        end
      end
    end
    
    for _, rawHero in ipairs(res.heros) do
      pocessHeroData(rawHero)
    end
    for _, rawHero in ipairs(res.saeed_heros) do
      pocessHeroData(rawHero)
    end
    self.heroSelected_MP = res.mp_hero_selected
    self.heroSelected_SOL = res.sol_hero_selected
    self.heroSelected_Saeed = res.saeed_hero_selected
    self.heroFashionShow_MP = res.is_fashion_show_mp
    self.heroFashionShow_SOL = res.is_fashion_show_sol
    self.hero_prior_settings = {}
    for _, v in ipairs(res.prior_settings) do
      self.hero_prior_settings[v.category] = v.is_fashion_prior
    end
    if res and res.hero_limited_time and 0 < #res.hero_limited_time then
      self._heroLimitedTime = {}
      for index, value in ipairs(res.hero_limited_time or {}) do
        table.insert(self._heroLimitedTime, value)
      end
    end
    self.heroRecords_SOL = {}
    for _, rawRecordInfo in ipairs(res.sol_hero_records) do
      self.heroRecords_SOL[tostring(rawRecordInfo.armedforce_id)] = rawRecordInfo.hero_id
    end
    self:_StatisticsHeroRelevantUnlockState()
    self:PostUpdateArmedForceHeroUsed()
    self:_BuildFashionId2FashionData()
    self:FetchAllHeroLineRewards()
    self:ClearCachedHeroId2HasUnreadedByType()
    self.Events.evtHeroCardReddotsChanged:Invoke()
    self.Events.evtHeroLineDataChanged:Invoke()
    self.Events.evtFetchHeroDataChanged:Invoke()
  end
end

-- Original source @HeroServer.lua, lines 541-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:SendLoadHeroListData]
HeroServer.SendLoadHeroListData = function(self, heroIds, fFinishCallbackFun)
  loginfo("[HeroServer:_FetchHeroData] heroIds:", heroIds and table.concat(heroIds, ",") or "nil")
  local bIncrementalFetch = heroIds ~= nil and not table.isempty(heroIds)
  local heroIdCount = heroIds and #heroIds or 0
  local totalProtoCount = math.max(math.ceil(heroIdCount / MaxFetchHeroDataNum), 1)
  local curProtoIndex = 0

  local function fOnHeroLoadHeroListCallback(res)
    curProtoIndex = curProtoIndex + 1
    if self._inGame then
      loginfo("[HeroServer:_FetchHeroData] InGame Skip Process")
      return
    end
    if res.result == 0 then
      self:_ProcessLoadHeroData(res, bIncrementalFetch, fFinishCallbackFun)
    else
      logwarning("[HeroServer:_FetchHeroData] Fetch Hero Data Failed: ", res.result, " heroIds:", heroIds and table.concat(heroIds, ",") or "nil")
      if not self._bSkipFetchWarningTips then
        if IsInEditor() then
          self._bSkipFetchWarningTips = true
          loginfo("[HeroServer:_FetchHeroData] skip fetch warning tip in editor")
        end
        LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.HeroFetchInfoFailed)
      end
      self.Events.evtHeroServerDataFetchFailed:Invoke()
    end
    if curProtoIndex >= totalProtoCount then
      local bDataChanged = false
      local addHeroIds = {}
      local delHeroIds = {}
      if res.result == 0 then
        if bIncrementalFetch then
          local srcHeroIds = self._heroIds or {}
          local dstHeroIds = res.hero_ids or {}
          table.sort(srcHeroIds)
          table.sort(dstHeroIds)
          local lhs, rhs = 1, 1
          while lhs <= #srcHeroIds and rhs <= #dstHeroIds do
            if srcHeroIds[lhs] < dstHeroIds[rhs] then
              table.insert(delHeroIds, srcHeroIds[lhs])
              lhs = lhs + 1
            elseif srcHeroIds[lhs] > dstHeroIds[rhs] then
              table.insert(addHeroIds, dstHeroIds[rhs])
              rhs = rhs + 1
            else
              lhs = lhs + 1
              rhs = rhs + 1
            end
          end
          for i = lhs, #srcHeroIds do
            table.insert(delHeroIds, srcHeroIds[i])
          end
          for i = rhs, #dstHeroIds do
            table.insert(addHeroIds, dstHeroIds[i])
          end
          if delHeroIds and 0 < #delHeroIds then
            logwarning("[HeroServer:_FetchHeroData] del hero ids: ", table.concat(delHeroIds, ","))
            bDataChanged = true
          end
          if addHeroIds and 0 < #addHeroIds then
            logwarning("[HeroServer:_FetchHeroData] add hero ids: ", table.concat(addHeroIds, ","))
            bDataChanged = true
          end
        end
        self._heroIds = res.hero_ids or {}
      end
      if bDataChanged then
        if addHeroIds and 0 < #addHeroIds then
          loginfo("[HeroServer:_FetchHeroData] fetch add hero data")
          self:SendLoadHeroListData(addHeroIds, fFinishCallbackFun)
          return
        else
          loginfo("[HeroServer:_FetchHeroData] clear invalid hero data")
          self:RemoveInvalidHeroData(self._heroIds)
        end
      end
      loginfo("[HeroServer:_FetchHeroData] Fetch Hero Data Finish.")
      if fFinishCallbackFun then
        fFinishCallbackFun()
      end
    end
  end

  if bIncrementalFetch then
    local curStartIndex = 1
    for protoIdx = 1, totalProtoCount do
      local curHeroIds = {}
      for idx = curStartIndex, math.min(curStartIndex + MaxFetchHeroDataNum - 1, heroIdCount) do
        table.insert(curHeroIds, heroIds[idx])
      end
      curStartIndex = curStartIndex + MaxFetchHeroDataNum
      local req = pb.CSHeroLoadHeroListReq:New()
      req.hero_id_list = curHeroIds
      req.filter_by_id = true
      req:Request(fOnHeroLoadHeroListCallback, {bEnableHighFrequency = true})
    end
  else
    local req = pb.CSHeroLoadHeroListReq:New()
    req:Request(fOnHeroLoadHeroListCallback)
  end
end

-- Original source @HeroServer.lua, lines 689-691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:EnableForceLegacyLoadHeroList]
HeroServer.EnableForceLegacyLoadHeroList = function(self, bEnable)
  self._bForceLegacyLoadHeroList = bEnable
end

-- Original source @HeroServer.lua, lines 694-724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoLoadHeroListReq]
HeroServer.DoLoadHeroListReq = function(self, fFinishCallbackFun)
  loginfo("[HeroServer] DoLoadHeroListReq. debugtrace: \n" .. tostring(debug.traceback()))
  self:_CancelDelayChangeReadStateTimer(true)
  self:_CancelDelayChangePlayStateTimer(true)

  local function fAction(targetHeroIds)
    self._heroIds = targetHeroIds or {}
    self:SendLoadHeroListData(self._heroIds, fFinishCallbackFun)
  end

  if self._bForceLegacyLoadHeroList then
    loginfo("[HeroServer] DoLoadHeroListReq ForceLegacyLoadHeroList")
    fAction()
  else
    local req = pb.CSHeroGetHeroIDListReq:New()
    req:Request(function(res)
      loginfo("[CSHeroGetHeroIDList] result:", res.result)
      fAction(res.hero_ids)
    end)
  end
end

-- Original source @HeroServer.lua, lines 726-747.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:FetchAllHeroLineRewards]
HeroServer.FetchAllHeroLineRewards = function(self)
  if self.heroId2LineDate then
    self.herod2AllLevelRewards = setdefault(self.herod2AllLevelRewards, {})
    for heroId, data in pairs(self.heroId2LineDate) do
      if heroId and HeroHelperTool.CheckHasHeroProfile(heroId) then
        local function fOnFetchAllLineRewardsReq(res)
          if res.result == 0 then
            self.herod2AllLevelRewards[heroId] = {}
            
            for _, levelRewards in pairs(res.rewards) do
              if levelRewards.level and levelRewards.rewardIds then
                self.herod2AllLevelRewards[heroId][levelRewards.level] = levelRewards.rewardIds
              end
            end
          end
        end
        
        local req = pb.CSHeroGrowLineRewardViewReq:New()
        req.hero_id = tonumber(heroId)
        req:Request(fOnFetchAllLineRewardsReq, {bEnableHighFrequency = true})
      end
    end
  end
end

-- Original source @HeroServer.lua, lines 749-754.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroLineRewards]
HeroServer.GetHeroLineRewards = function(self, heroID, level)
  if not self.herod2AllLevelRewards[heroID] or not self.herod2AllLevelRewards[heroID][level] then
    return nil
  end
  return self.herod2AllLevelRewards[heroID][level]
end

-- Original source @HeroServer.lua, lines 758-769.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:HeroInternetBar].<upvalue:GetExperienceReasonByHero>
HeroServer.HeroInternetBar = function(rawHero)
  local reason = EExperienceReasonType.None
  if IsHD() and rawHero.is_netbar_unlock then
    reason = reason | EExperienceReasonType.CoffeeNet
  end
  if rawHero.is_stu_unlock then
    reason = reason | EExperienceReasonType.University
  end
  return reason
end

-- Original source @HeroServer.lua, lines 772-795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:HeroInternetBar]
HeroServer.HeroInternetBar__L772_795 = function(self, rawHero)
  if rawHero == nil then
    logwarning("HeroInternetBar: rawHero is nil, clear all hero experience data")
    Server.ExperienceDataServer:ClearExDataByItemMainType(EItemType.Hero)
    return
  end
  local reason = GetExperienceReasonByHero(rawHero)
  if rawHero.is_unlock == false and rawHero.can_use and reason ~= EExperienceReasonType.None then
    Server.ExperienceDataServer:UpdateExDataByItemId(rawHero.hero_id, reason)
  else
    Server.ExperienceDataServer:RemoveExDataByItemId(rawHero.hero_id)
  end
  loginfo("HeroInternetBar heroid = ", rawHero.hero_id, ", can_use = ", rawHero.can_use, ", is_netbar_unlock = ", tostring(rawHero.is_netbar_unlock), ", is_stu_unlock = ", tostring(rawHero.is_stu_unlock), ", reason = ", reason)
end

-- Original source @HeroServer.lua, lines 798-808.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetFashionIsInternetBar]
HeroServer.GetFashionIsInternetBar = function(self, heroId, fashionId)
  if self.heroId2FashionList[heroId] then
    for key, fashionItem in pairs(self.heroId2FashionList[heroId]) do
      if fashionItem.is_netbar_unlock and tonumber(fashionId) == fashionItem.fashion.id then
        return true
      end
    end
    return false
  end
  return false
end

-- Original source @HeroServer.lua, lines 811-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroLimitedTime]
HeroServer.GetHeroLimitedTime = function(self, heroId)
  for index, value in ipairs(self._heroLimitedTime or {}) do
    if value and value.hero_id and heroId and tonumber(heroId) == value.hero_id then
      return value
    end
  end
  return nil
end

-- Original source @HeroServer.lua, lines 823-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetCurHeroLoadLevel]
HeroServer.GetCurHeroLoadLevel = function(self, heroId)
  return self.heroId2HeroLoadLevel and self.heroId2HeroLoadLevel[heroId] and self.heroId2HeroLoadLevel[heroId] or 1
end

-- Original source @HeroServer.lua, lines 828-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroLineData]
HeroServer.GetHeroLineData = function(self, heroId)
  heroId = tostring(heroId)
  return self.heroId2LineDate and self.heroId2LineDate[heroId] and self.heroId2LineDate[heroId] or nil
end

-- Original source @HeroServer.lua, lines 837-862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetRoleLoad]
HeroServer.GetRoleLoad = function(self, heroId)
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  local littleWeight, middleWeight, overWeight = 50, 0, 70
  if bFrontEnd then
    heroId = setdefault(heroId, self:GetCurUsedHeroId())
    local heroLoadLevel = self:GetCurHeroLoadLevel(heroId)
    littleWeight, middleWeight, overWeight = Server.PropertyServer:GetRoleLoad(heroLoadLevel)
    if littleWeight and overWeight and 0.1 < littleWeight and 0.1 < overWeight then
      return MathUtil.GetRoundingNum(littleWeight), MathUtil.GetRoundingNum(overWeight)
    end
    return MathUtil.GetRoundingNum(littleWeight), MathUtil.GetRoundingNum(overWeight)
  else
    local character = Facade.GameFlowManager:GetCharacter()
    if character then
      local roleLoadComp = character:GetComponentByClass(URoleLoadComponent)
      if isvalid(roleLoadComp) then
        littleWeight = 0.1 < roleLoadComp:GetOverLoadThreshold() and roleLoadComp:GetOverLoadThreshold() or 50
        overWeight = 0.1 < roleLoadComp:GetSuperOverLoadThreshold() and roleLoadComp:GetSuperOverLoadThreshold() or 70
      end
    end
    return MathUtil.GetRoundingNum(littleWeight or 0), MathUtil.GetRoundingNum(overWeight or 0)
  end
end

-- Original source @HeroServer.lua, lines 864-888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoSelectHeroReq]
HeroServer.DoSelectHeroReq = function(self, heroId, mode, fCallback, bossType)
  bossType = setdefault(bossType, MatchRebornBossType.RebornBossTypeNone)
  local req = pb.CSHeroSelectHeroReq:New()
  req.hero_id = heroId
  req.mode = mode
  req.reborn_boss_type = bossType
  req:Request(function(res)
    if res.result == 0 then
      Server.TeamServer:SendChangeEquipNtf()
      if fCallback then
        fCallback(res)
      end
    else
      logerror("DoSelectHeroReq failed")
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @HeroServer.lua, lines 905-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoChangeAccessoryReadStat]
HeroServer.DoChangeAccessoryReadStat = function(self, prop_id, fCallback)
  loginfo("[HeroServer:DoChangeAccessoryReadStat] set is_read true. prop_id:", prop_id)
  self:_SendHeroChangeAccessoryReadStatWrap({
    tonumber(prop_id)
  }, fCallback)
end

-- Original source @HeroServer.lua, lines 912-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoChangeAllAccessoryReadStat]
HeroServer.DoChangeAllAccessoryReadStat = function(self, fCallback)
  loginfo("[HeroServer:DoChangeAccessoryReadStat] set all is_read true.")
  local allUnreadAccessoryIds = self:_GetAllUnreadAccessoryIds()
  self:_SendHeroChangeAccessoryReadStatWrap(allUnreadAccessoryIds, fCallback)
end

-- Original source @HeroServer.lua, lines 920-928.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoChangeNeedPlayUnlockAnim]
HeroServer.DoChangeNeedPlayUnlockAnim = function(self, propId)
  loginfo("[HeroServer:DoChangeNeedPlayUnlockAnim] set is_play true. prop_id:", propId)
  self:_SendHeroChangeAccessoryPlayStatWrap({
    tonumber(propId)
  })
end

-- Original source @HeroServer.lua, lines 935-1000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_SendHeroChangeAccessoryReadStat]
HeroServer.SendHeroChangeAccessoryReadStat = function(self, propIds, fCallback)
  if not propIds then
    logwarning("[HeroServer:SendHeroChangeAccessoryReadStat] missing required paramenters")
    return
  end
  local curStartIndex = 1
  local totalPropIdCount = #propIds
  local totalProtoCount = math.ceil(totalPropIdCount / ONE_REQUEST_ITEM_COUNT_MAX)
  local bAllSucceed = true

  local function fOnHeroChangeAccessoryReadState(res)
    totalProtoCount = totalProtoCount - 1
    if res.result == 0 then
      if res.failed_prop_ids and 0 < #res.failed_prop_ids then
        logwarning("[HeroServer:SendHeroChangeAccessoryReadStat] set is_read failed ", table.concat(res.failed_prop_ids, ","))
      end
      Server.HeroServer:_UpdateChangeAccessoryReadStats(res.succ_prop_ids)
      Server.HeroServer.Events.evtHeroCardReddotsChanged:Invoke()
    else
      logerror("[HeroServer:SendHeroChangeAccessoryReadStat] failed ", table.concat(propIds, ","))
      bAllSucceed = false
    end
    if totalProtoCount <= 0 then
      if fCallback then
        fCallback(bAllSucceed)
      end
      for _, fn in ipairs(Server.HeroServer._fDelayChangeReadStateCallback or {}) do
        fn(bAllSucceed)
      end
      Server.HeroServer._fDelayChangeReadStateCallback = {}
    end
  end

  while curStartIndex <= totalPropIdCount do
    local curPropIds = {}
    for idx = curStartIndex, math.min(curStartIndex + ONE_REQUEST_ITEM_COUNT_MAX, totalPropIdCount) do
      table.insert(curPropIds, tonumber(propIds[idx]))
    end
    curStartIndex = curStartIndex + ONE_REQUEST_ITEM_COUNT_MAX
    loginfo("HeroServer:SendHeroChangeAccessoryReadStat > ", table.concat(curPropIds, ","))
    local req = pb.CSHeroChangeAccessoryReadStatReq:New()
    req.prop_ids = curPropIds
    req:Request(fOnHeroChangeAccessoryReadState, {bEnableHighFrequency = true})
  end
end

-- Original source @HeroServer.lua, lines 1004-1047.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_SendHeroChangeAccessoryPlayStat]
HeroServer.SendHeroChangeAccessoryPlayStat = function(self, propIds)
  if not propIds then
    logwarning("[HeroServer:SendHeroChangeAccessoryPlayStat] missing required paramenters")
    return
  end
  local curStartIndex = 1
  local totalPropIdCount = #propIds

  local function fOnHeroChangeAccessoryPlayState(res)
    if res.result == 0 then
      if res.failed_prop_ids and 0 < #res.failed_prop_ids then
        logwarning("[HeroServer:SendHeroChangeAccessoryPlayStat] set is_read failed ", table.concat(res.failed_prop_ids, ","))
      end
      Server.HeroServer:_UpdateChangeAccessoryPlayStats(res.succ_prop_ids)
    else
      logerror("[HeroServer:SendHeroChangeAccessoryPlayStat] failed ", table.concat(propIds, ","))
    end
  end

  while curStartIndex <= totalPropIdCount do
    local curPropIds = {}
    for idx = curStartIndex, math.min(curStartIndex + ONE_REQUEST_ITEM_COUNT_MAX, totalPropIdCount) do
      table.insert(curPropIds, tonumber(propIds[idx]))
    end
    curStartIndex = curStartIndex + ONE_REQUEST_ITEM_COUNT_MAX
    loginfo("HeroServer:SendHeroChangeAccessoryPlayStat > ", table.concat(curPropIds, ","))
    local req = pb.CSHeroChangeAccessoryPlayStatReq:New()
    req.prop_ids = curPropIds
    req:Request(fOnHeroChangeAccessoryPlayState, {bEnableHighFrequency = true})
  end
end

-- Original source @HeroServer.lua, lines 1050-1056.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_DelayChangeReadState]
HeroServer.DelayChangeReadState = function(self)
  local _delayChangeReadStatPropIdSet = self._delayChangeReadStatPropIdSet
  self._delayChangeReadStatPropIdSet = {}
  local _delayChangeReadStatPropIds = table.keys(_delayChangeReadStatPropIdSet or {})
  self:_SendHeroChangeAccessoryReadStat(_delayChangeReadStatPropIds)
end

-- Original source @HeroServer.lua, lines 1060-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_CancelDelayChangeReadStateTimer]
HeroServer.CancelDelayChangeReadStateTimer = function(self, bImmediatelyInvoke)
  bImmediatelyInvoke = setdefault(bImmediatelyInvoke, false)
  if self._delayChangeReadStateTimer then
    Timer.CancelDelay(self._delayChangeReadStateTimer)
    self._delayChangeReadStateTimer = nil
    if bImmediatelyInvoke then
      self:_DelayChangeReadState()
    end
  end
end

-- Original source @HeroServer.lua, lines 1077-1108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_SendHeroChangeAccessoryReadStatWrap]
HeroServer.SendHeroChangeAccessoryReadStatWrap = function(self, propIds, fCallback)
  if not propIds or #propIds == 0 then
    return
  end
  loginfo("[HeroServer:SendHeroChangeAccessoryReadStatWrap] propIds:", table.concat(propIds, ","))
  for _, propId in ipairs(propIds or {}) do
    self._delayChangeReadStatPropIdSet[tonumber(propId)] = true
  end
  if fCallback then
    table.insert(self._fDelayChangeReadStateCallback, fCallback)
  end
  Timer.DelayCall(SimulateDelayResTime, function()
    Server.HeroServer:_UpdateChangeAccessoryReadStats(propIds)
    Server.HeroServer.Events.evtHeroCardReddotsChanged:Invoke()
  end)
  if not self._delayChangeReadStateTimer then
    local function fAction()
      Server.HeroServer:_DelayChangeReadState()
      
      Server.HeroServer._delayChangeReadStateTimer = nil
    end
    
    self._delayChangeReadStateTimer = Timer.DelayCall(DelaySendProtoTime, fAction, nil)
  end
end

-- Original source @HeroServer.lua, lines 1111-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_DelayChangePlayState]
HeroServer.DelayChangePlayState = function(self)
  local _delayChangePlayStatPropIdSet = self._delayChangePlayStatPropIdSet
  self._delayChangePlayStatPropIdSet = {}
  local _delayChangePlayStatPropIds = table.keys(_delayChangePlayStatPropIdSet or {})
  self:_SendHeroChangeAccessoryPlayStat(_delayChangePlayStatPropIds)
end

-- Original source @HeroServer.lua, lines 1121-1132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_CancelDelayChangePlayStateTimer]
HeroServer.CancelDelayChangePlayStateTimer = function(self, bImmediatelyInvoke)
  bImmediatelyInvoke = setdefault(bImmediatelyInvoke, false)
  if self._delayChangePlayStateTimer then
    Timer.CancelDelay(self._delayChangePlayStateTimer)
    self._delayChangePlayStateTimer = nil
    if bImmediatelyInvoke then
      self:_DelayChangePlayState()
    end
  end
end

-- Original source @HeroServer.lua, lines 1137-1163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_SendHeroChangeAccessoryPlayStatWrap]
HeroServer.SendHeroChangeAccessoryPlayStatWrap = function(self, propIds)
  if not propIds or #propIds == 0 then
    return
  end
  loginfo("[HeroServer:SendHeroChangeAccessoryPlayStatWrap] propIds:", table.concat(propIds, ","))
  for _, propId in ipairs(propIds or {}) do
    self._delayChangePlayStatPropIdSet[tonumber(propId)] = true
  end
  Timer.DelayCall(SimulateDelayResTime, function()
    Server.HeroServer:_UpdateChangeAccessoryPlayStats(propIds)
  end)
  if not self._delayChangePlayStateTimer then
    local function fAction()
      Server.HeroServer:_DelayChangePlayState()
      
      Server.HeroServer._delayChangePlayStateTimer = nil
    end
    
    self._delayChangePlayStateTimer = Timer.DelayCall(DelaySendProtoTime, fAction, nil)
  end
end

-- Original source @HeroServer.lua, lines 1168-1193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_UpdateChangeAccessoryReadStats]
HeroServer.UpdateChangeAccessoryReadStats = function(self, inPropIds)
  loginfo("[HeroServer:_UpdateChangeAccessoryReadStats] inPropIds:", table.concat(inPropIds, ","))
  for heroId, typeData in pairs(self.heroId2heroAccessories) do
    for _, propData in pairs(typeData) do
      for id, data in pairs(propData) do
        if not data.is_read and table.contains(inPropIds, id) then
          data.is_read = true
        end
      end
    end
  end
  for fashionId, fashionData in pairs(self.fashionId2FashionData) do
    if not fashionData.is_read and table.contains(inPropIds, fashionId) then
      fashionData.is_read = true
    end
  end
  self:_InvokeDelayCommerceReadStateChanged()
  self:ClearCachedHeroId2HasUnreadedByType()
end

-- Original source @HeroServer.lua, lines 1197-1218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_UpdateChangeAccessoryPlayStats]
HeroServer.UpdateChangeAccessoryPlayStats = function(self, inPropsId)
  loginfo("[HeroServer:_UpdateChangeAccessoryPlayStats] inPropIds:", table.concat(inPropsId, ","))
  for heroId, typeData in pairs(self.heroId2heroAccessories) do
    for _, propData in pairs(typeData) do
      for id, data in pairs(propData) do
        if not data.is_play and table.contains(inPropsId, id) then
          data.is_play = true
        end
      end
    end
  end
  for fashionId, fashionData in pairs(self.fashionId2FashionData) do
    if not fashionData.is_play and table.contains(inPropsId, fashionId) then
      fashionData.is_play = true
    end
  end
end

-- Original source @HeroServer.lua, lines 1223-1257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_GetAllUnreadAccessoryIds]
HeroServer.GetAllUnreadAccessoryIds = function(self)
  local rst = {}
  local tempCachedUnreadAccessories = {}

  local function insertUniqueItem(_id)
    if tempCachedUnreadAccessories[_id] == nil then
      tempCachedUnreadAccessories[_id] = true
      table.insert(rst, _id)
    end
  end

  for heroIdStr, typeData in pairs(self.heroId2heroAccessories) do
    for type, itemData in pairs(typeData) do
      if type ~= EHeroAccessroy.Badge then
        for id, data in pairs(itemData) do
          if data.is_unlock and not data.is_read then
            insertUniqueItem(id)
          end
        end
      end
    end
  end
  for fashionId, fashionData in pairs(self.fashionId2FashionData) do
    if not fashionData.is_read then
      insertUniqueItem(fashionId)
    end
  end
  return rst
end

-- Original source @HeroServer.lua, lines 1259-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_CancelDelayCommerceReadStateChanged]
HeroServer.CancelDelayCommerceReadStateChanged = function(self)
  if self._evtOnCommerceReadStateChangedTimer then
    Timer.CancelDelay(self._evtOnCommerceReadStateChangedTimer)
    self._evtOnCommerceReadStateChangedTimer = nil
  end
end

-- Original source @HeroServer.lua, lines 1266-1274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_InvokeDelayCommerceReadStateChanged]
HeroServer.InvokeDelayCommerceReadStateChanged = function(self)
  self:_CancelDelayCommerceReadStateChanged()
  self._evtOnCommerceReadStateChangedTimer = Timer.DelayCall(0.5, function()
    self.Events.evtOnCommerceReadStateChanged:Invoke()
    self._evtOnCommerceReadStateChangedTimer = nil
  end, self)
end

-- Original source @HeroServer.lua, lines 1279-1295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetCanShowRedDotByHeroidStr]
HeroServer.GetCanShowRedDotByHeroidStr = function(self, heroId)
  for heroIdStr, typeData in pairs(self.heroId2heroAccessories) do
    if tostring(heroId) == heroIdStr then
      for type, idData in pairs(typeData) do
        if type == EHeroAccessroy.Badge or type == EHeroAccessroy.Title or type == EHeroAccessroy.KillaLines then
          for id, data in pairs(idData) do
            if not data.is_read then
              return true
            end
          end
        end
      end
    end
  end
  return false
end

-- Original source @HeroServer.lua, lines 1301-1349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:HasUnreadAccessorryByType]
HeroServer.HasUnreadAccessorryByType = function(self, heroId, AccessoryType, bExcludeGeneral)
  if AccessoryType >= EHeroAccessroy.Title then
    return false
  end

  local function impl_HasUnreadAccessorryByType(heroId, AccessoryType, bExcludeGeneral)
    if self._CachedHeroId2HasUnreadedByType[heroId] and self._CachedHeroId2HasUnreadedByType[heroId][AccessoryType] ~= nil then
      return self._CachedHeroId2HasUnreadedByType[heroId][AccessoryType]
    end
    local ret = false
    local heroData = self.heroId2heroAccessories[heroId]
    local typeData = heroData and heroData[AccessoryType]
    if typeData then
      for id, data in pairs(typeData) do
        local bIsSkip = false
        if bExcludeGeneral then
          local bIsGeneralAccessory = bExcludeGeneral and HeroHelperTool.IsGeneralAccessory(id)
          bIsSkip = bIsGeneralAccessory
        end
        if not bIsSkip and data.is_unlock and not data.is_read then
          ret = true
          break
        end
      end
    end
    if not self._CachedHeroId2HasUnreadedByType[heroId] then
      self._CachedHeroId2HasUnreadedByType[heroId] = {}
    end
    if not self._CachedHeroId2HasUnreadedByType[heroId][AccessoryType] then
      self._CachedHeroId2HasUnreadedByType[heroId][AccessoryType] = ret
    end
    return ret
  end

  local bIsAll = heroId == nil or heroId == 0
  if bIsAll then
    for heroIdStr, typeData in pairs(self.heroId2heroAccessories) do
      if impl_HasUnreadAccessorryByType(tostring(heroIdStr), AccessoryType, bExcludeGeneral) then
        return true
      end
    end
    return false
  else
    local heroId = tostring(heroId)
    return impl_HasUnreadAccessorryByType(heroId, AccessoryType, bExcludeGeneral)
  end
end

-- Original source @HeroServer.lua, lines 1355-1375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:HasUnreadAccessorry]
HeroServer.HasUnreadAccessorry = function(self, heroId, bExcludeGeneral, bCheckOnlyUnlockedHero)
  for heroIdStr, typeData in pairs(self.heroId2heroAccessories) do
    if not heroId or tostring(heroId) == heroIdStr then
      local isContinue = false
      if bCheckOnlyUnlockedHero then
        local isHeroUnlocked = Server.HeroServer:IsCanUseHero(heroIdStr)
        isContinue = not isHeroUnlocked
      end
      if not isContinue then
        for type, idData in pairs(typeData) do
          if type ~= EHeroAccessroy.Badge and self:HasUnreadAccessorryByType(heroIdStr, type, bExcludeGeneral) then
            return true
          end
        end
      end
    end
  end
  return false
end

-- Original source @HeroServer.lua, lines 1382-1404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetUnreadAccessoryIds]
HeroServer.GetUnreadAccessoryIds = function(self, heroId, type, bExcludeGeneral)
  if type >= EHeroAccessroy.Title then
    return {}
  end

  local function fAction(_heroId, _type, _bExcludeGeneral)
    local ret = {}
    local heroData = self.heroId2heroAccessories[_heroId]
    local typeData = heroData and heroData[_type]
    if typeData then
      for id, data in pairs(typeData) do
        local bIsSkip = _bExcludeGeneral and HeroHelperTool.IsGeneralAccessory(id) or false
        if not bIsSkip and data.is_unlock and not data.is_read then
          table.insert(ret, id)
        end
      end
    end
    return ret
  end

  return fAction(tostring(heroId), type, bExcludeGeneral)
end

-- Original source @HeroServer.lua, lines 1407-1442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoSelectAccessory]
HeroServer.DoSelectAccessory = function(self, heroId, heroAccessoryItem, mode, isUnequipped, fCallback)
  if heroId == 0 then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.HeroChangedListNil)
    return logerror("HeroServer:DoSelectAccessory(heroId) heroid is 0")
  end
  if heroAccessoryItem and heroAccessoryItem.prop_id == 0 then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.HeroAccessoryChangedFailed)
    return logerror("HeroServer:DoSelectAccessory(heroAccessoryItem) heroAccessoryItem is 0")
  end
  local req = pb.CSHeroSelectAccessoryReq:New()
  req.hero_id = heroId
  req.accessory_item = heroAccessoryItem
  req.mode = mode
  req.is_unequip = isUnequipped
  req:Request(function(res)
    if res.result == 0 then
      local rawHero = res.target_hero
      if self:CheckHeroConfigExist(rawHero.hero_id) then
        local heroIdStr = tostring(rawHero.hero_id)
        for key, accessory in pairs(rawHero.accessories) do
          local accType = ItemHelperTool.GetSubTypeById(accessory.item.prop_id)
          self.heroId2heroAccessories[heroIdStr][accType][accessory.item.prop_id] = accessory
        end
        if fCallback then
          fCallback(res)
        end
      end
    else
      logerror("DoSelectAccessory failed")
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @HeroServer.lua, lines 1445-1452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetSelectedAccessory]
HeroServer.GetSelectedAccessory = function(self, heroIdStr, heroAccessoryItemId)
  heroAccessoryItemId = tonumber(heroAccessoryItemId)
  local type = ItemHelperTool.GetSubTypeById(heroAccessoryItemId)
  if self.heroId2heroAccessories[heroIdStr] and self.heroId2heroAccessories[heroIdStr][type] then
    return self.heroId2heroAccessories[heroIdStr][type][heroAccessoryItemId]
  end
  return nil
end

-- Original source @HeroServer.lua, lines 1455-1461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:SetSelectedAccessoryUnlocked]
HeroServer.SetSelectedAccessoryUnlocked = function(self, heroIdStr, accessoryId)
  accessoryId = tonumber(accessoryId)
  local type = ItemHelperTool.GetSubTypeById(accessoryId)
  if self.heroId2heroAccessories[heroIdStr] and self.heroId2heroAccessories[heroIdStr][type] and self.heroId2heroAccessories[heroIdStr][type][accessoryId] then
    self.heroId2heroAccessories[heroIdStr][type][accessoryId].is_unlock = true
  end
end

-- Original source @HeroServer.lua, lines 1464-1471.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsAccessoryUnlocked]
HeroServer.IsAccessoryUnlocked = function(self, heroIdStr, accessoryId)
  local curAccessoryData = Server.HeroServer:GetSelectedAccessory(heroIdStr, accessoryId)
  local unlocked = false
  if curAccessoryData then
    unlocked = curAccessoryData.is_unlock
  end
  return unlocked
end

-- Original source @HeroServer.lua, lines 1474-1480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsHeroFashionUnlocked]
HeroServer.IsHeroFashionUnlocked = function(self, fashionId)
  local ret = false
  if self.fashionId2FashionData[tonumber(fashionId)] then
    ret = self.fashionId2FashionData[tonumber(fashionId)].is_unlock
  end
  return ret
end

-- Original source @HeroServer.lua, lines 1484-1486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroFashionData]
HeroServer.GetHeroFashionData = function(self, fashionId)
  return self.fashionId2FashionData[tonumber(fashionId)]
end

-- Original source @HeroServer.lua, lines 1489-1503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsAccessoryBadgeUnlocked]
HeroServer.IsAccessoryBadgeUnlocked = function(self, accessoryId)
  for heroidStr, typeData in pairs(self.heroId2heroAccessories) do
    for type, idData in pairs(typeData) do
      if type == EHeroAccessroy.Badge then
        for id, data in pairs(idData) do
          if data.item.prop_id == accessoryId then
            return data.is_unlock
          end
        end
      end
    end
  end
  logerror("HeroServer:IsAccessoryBadgeUnlocked accessoryId not found! accessoryId: ", accessoryId)
  return false
end

-- Original source @HeroServer.lua, lines 1506-1513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsAccessoryUsed]
HeroServer.IsAccessoryUsed = function(self, heroIdStr, accessoryId)
  local curAccessoryData = Server.HeroServer:GetSelectedAccessory(heroIdStr, accessoryId)
  local used = false
  if curAccessoryData then
    used = curAccessoryData.is_selected
  end
  return used
end

-- Original source @HeroServer.lua, lines 1519-1538.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsAccessoryReaded]
HeroServer.IsAccessoryReaded = function(self, heroIdStr, accessoryId, bClearNeedUnlockAnim)
  local curAccessoryData = Server.HeroServer:GetSelectedAccessory(heroIdStr, accessoryId)
  local bIsRead = curAccessoryData and curAccessoryData.is_read
  local bNeedUnlockAnim = self:GetAccessoryNeedUnlockAnim(accessoryId, bClearNeedUnlockAnim)
  local bIsPlay = curAccessoryData and curAccessoryData.is_play
  return bIsRead and not bNeedUnlockAnim and bIsPlay
end

-- Original source @HeroServer.lua, lines 1544-1557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsFashionReaded]
HeroServer.IsFashionReaded = function(self, fashionId, bClearNeedUnlockAnim)
  local curFashionData = setdefault(self:GetHeroFashionData(fashionId), {})
  local bIsRead = curFashionData.is_read
  local bNeedUnlockAnim = self:GetAccessoryNeedUnlockAnim(fashionId, bClearNeedUnlockAnim)
  local bIsPlay = curFashionData.is_play
  return bIsRead and not bNeedUnlockAnim and bIsPlay
end

-- Original source @HeroServer.lua, lines 1567-1589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetAccessoryNeedUnlockAnim]
HeroServer.GetAccessoryNeedUnlockAnim = function(self, accessoryId, bClearNeedUnlockAnim)
  if not accessoryId then
    return false
  end
  bClearNeedUnlockAnim = setdefault(bClearNeedUnlockAnim, false)
  local itemKey = tostring(accessoryId)
  local needPlayUnlockAnimMap = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.HeroItemNeedPlayUnlockAnim)
  local bNeedPlayAnim = needPlayUnlockAnimMap[itemKey] ~= nil
  if bNeedPlayAnim and bClearNeedUnlockAnim then
    needPlayUnlockAnimMap[itemKey] = nil
    Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.HeroItemNeedPlayUnlockAnim, needPlayUnlockAnimMap)
  end
  return bNeedPlayAnim
end

-- Original source @HeroServer.lua, lines 1594-1609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:MarkAccessoryNeedUnlockAnim]
HeroServer.MarkAccessoryNeedUnlockAnim = function(self, itemKeys)
  if not itemKeys or #itemKeys == 0 then
    return
  end
  local needPlayUnlockAnimMap = Server.TipsRecordServer:GetMap(Server.TipsRecordServer.keys.HeroItemNeedPlayUnlockAnim)
  for _, accessoryIdList in ipairs(itemKeys) do
    needPlayUnlockAnimMap[tostring(accessoryIdList)] = true
  end
  Server.TipsRecordServer:SetMap(Server.TipsRecordServer.keys.HeroItemNeedPlayUnlockAnim, needPlayUnlockAnimMap)
end

-- Original source @HeroServer.lua, lines 1613-1616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsWatchAccessory]
HeroServer.IsWatchAccessory = function(self, itemId)
  local subType = ItemHelperTool.GetSubTypeById(itemId) or 0
  return subType == 7
end

-- Original source @HeroServer.lua, lines 1622-1632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetUsedAccessory]
HeroServer.GetUsedAccessory = function(self, heroIdStr, type)
  local usedAccessories = {}
  if self.heroId2heroAccessories[heroIdStr] and self.heroId2heroAccessories[heroIdStr][type] then
    for key, accessoryItem in pairs(self.heroId2heroAccessories[heroIdStr][type]) do
      if accessoryItem.is_selected then
        table.insert(usedAccessories, accessoryItem)
      end
    end
  end
  return usedAccessories
end

-- Original source @HeroServer.lua, lines 1634-1646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetUsedWatchAccessory]
HeroServer.GetUsedWatchAccessory = function(self, avatarIdstr)
  local heroIdstr = tostring(self:GetBelongedHeroIdByHeroFashionId(avatarIdstr))
  if heroIdstr == "0" then
    heroIdstr = avatarIdstr
  end
  local curAccessoryDatas = self:GetUsedAccessory(heroIdstr, EHeroAccessroy.Watch)
  local curUsedWatchItemId = 0
  if curAccessoryDatas[1] then
    curUsedWatchItemId = curAccessoryDatas[1].item.prop_id
  end
  return curUsedWatchItemId
end

-- Original source @HeroServer.lua, lines 1649-1654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetAllAccessoryByType]
HeroServer.GetAllAccessoryByType = function(self, heroIdStr, type)
  if self.heroId2heroAccessories[heroIdStr] and self.heroId2heroAccessories[heroIdStr][type] then
    return self.heroId2heroAccessories[heroIdStr][type]
  end
  return {}
end

-- Original source @HeroServer.lua, lines 1657-1683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetAccessoriesInRoulette]
HeroServer.GetAccessoriesInRoulette = function(self, heroIdStr)
  local accessroiesInRoulette = {}
  local accessroiesSlotsInRoulette = {}
  local accessoriesBelongedToHero = self.heroId2heroAccessories[heroIdStr]
  if accessoriesBelongedToHero then
    for index, accessories in pairs(accessoriesBelongedToHero) do
      if 2 <= index and index <= 5 and accessories then
        for key, accessory in pairs(accessories) do
          if accessory and accessory.item and accessory.is_unlock and accessory.is_selected then
            accessroiesInRoulette[accessory.item.slot + 1] = accessory
            accessroiesSlotsInRoulette[accessory.item.slot + 1] = accessory.item.slot + 1
          end
        end
      end
    end
  end
  return accessroiesInRoulette or nil, accessroiesSlotsInRoulette or nil
end

-- Original source @HeroServer.lua, lines 1686-1727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetImagesAndTextsInRoulette]
HeroServer.GetImagesAndTextsInRoulette = function(self, heroIdStr)
  local accessories, accessorySlots = self:GetAccessoriesInRoulette(heroIdStr)
  local images = {}
  local texts = {}
  if accessories ~= nil and next(accessories) then
    for key, accessory in pairs(accessories) do
      if accessory and accessory.item and accessory.item.prop_id and accessory.item.slot then
        local type = ItemHelperTool.GetSubTypeById(accessory.item.prop_id)
        if type == 2 then
          local isDownloaded = HeroHelperTool.IsDownloadedByItemId(accessory.item.prop_id)
          local SprayPaintImage = isDownloaded and HeroSprayPaintTable[tostring(accessory.item.prop_id)].SprayPaintImage or HeroHelperTool.GetDefaultResouceByType(EItemType.HeroAccessory, EHeroAccessroy.SparyPaint)
          images[accessory.item.slot + 1] = SprayPaintImage
        elseif type == 3 then
          local AnimShowImage = CharacterAnimShowTable[tostring(accessory.item.prop_id)].AnimShowImage
          images[accessory.item.slot + 1] = AnimShowImage
        elseif type == 4 then
          local GestureImage = HeroGestureTable[tostring(accessory.item.prop_id)].GestureImage
          images[accessory.item.slot + 1] = GestureImage
        elseif type == 5 then
          local LinesImage = FSoftObjectPath()
          LinesImage:SetPath("PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_ConstrollerFunction_Btn_03.Common_ConstrollerFunction_Btn_03'")
          images[accessory.item.slot + 1] = LinesImage
          if HeroLinesTable[tostring(accessory.item.prop_id)] then
            texts[accessory.item.slot + 1] = HeroLinesTable[tostring(accessory.item.prop_id)].LinesName or ""
          end
        end
      end
    end
  end
  return accessories or {}, images or {}, texts or {}
end

-- Original source @HeroServer.lua, lines 1729-1758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoEquipFashionReq]
HeroServer.DoEquipFashionReq = function(self, heroId, fashionList, fCallback)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local modeConfig = HeroServerModeConfig[armedForceMode]
  local mode = modeConfig and modeConfig.matchGameMode or MatchGameMode.WorldGameMode
  fashionList = setdefault(fashionList, {})
  local req = pb.CSHeroEquipFashionReq:New()
  req.hero_id = heroId
  req.mode = mode
  req.new_fashions = fashionList
  req:Request(function(res)
    if res.result == 0 then
      Server.TeamServer:SendChangeEquipNtf()
      local rawHero = res.target_hero
      if self:CheckHeroConfigExist(rawHero.hero_id) then
        local heroIdStr = tostring(rawHero.hero_id)
        self.heroId2HeroData[heroIdStr] = rawHero
        self.heroId2FashionData[heroIdStr] = rawHero.fashion_equipped
        if fCallback then
          fCallback(res)
        end
      end
    else
      logerror("DoEquipFashionReq failed")
    end
  end)
end

-- Original source @HeroServer.lua, lines 1760-1781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoSelectHeroArmedPropReq]
HeroServer.DoSelectHeroArmedPropReq = function(self, heroId, itemId, armedForceSlotType)
  local req = pb.CSHeroSelectArmedPropReq:New()
  req.hero_id = heroId
  req.armed_prop_slot = MapArmSlotTypePropType[armedForceSlotType]
  req.prop_id = itemId
  req:Request(function(res)
    if res.result == 0 then
      self.heroId2HeroData[tostring(heroId)] = res.target_hero
      local specifyArmMode = EArmedForceMode.SOL
      for m, modeConfig in pairs(HeroServerModeConfig) do
        if res.mode == modeConfig.matchGameMode then
          specifyArmMode = m
          break
        end
      end
      self:PostUpdateArmedForceHeroUsed(specifyArmMode)
      self.Events.evtHeroArmedPropChanged:Invoke(heroId)
    else
      logerror("DoSelectHeroArmedPropReq failed")
    end
  end)
end

-- Original source @HeroServer.lua, lines 1783-1785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoChangeFashionPriorReq_SOL]
HeroServer.DoChangeFashionPriorReq_SOL = function(self, bPrior, cbCallback)
end

-- Original source @HeroServer.lua, lines 1787-1810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoChangeFashionPriorReq]
HeroServer.DoChangeFashionPriorReq = function(self, iCategory, bPrior, cbCallback)
  local req = pb.CSHeroChangeFashionPriorReq:New()
  req.is_fashion_prior = true
  req.mode = 1
  local prior_settings = {}
  table.insert(prior_settings, {category = iCategory, is_fashion_prior = bPrior})
  req.prior_settings = prior_settings
  req:Request(function(res)
    if res.result == 0 then
      if not self.hero_prior_settings then
        self.hero_prior_settings = {}
      end
      for _, v in ipairs(res.prior_settings) do
        self.hero_prior_settings[v.category] = v.is_fashion_prior
      end
      if cbCallback then
        cbCallback()
      end
    else
      logerror("DoChangeFashionPriorReq failed")
    end
  end)
end

-- Original source @HeroServer.lua, lines 1812-1826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroDefFashionID]
HeroServer.GetHeroDefFashionID = function(self, InHeroId)
  local fashionItemData = self:GetHeroFashionAllDataByHeroId(InHeroId)
  if fashionItemData then
    for _, fashionItem in ipairs(fashionItemData) do
      local isDef = true
      if isDef then
        local slot = fashionItem.fashion.slot
        if slot == eHeroFashionPosition.FashionSuit then
          return fashionItem.fashion.id
        end
      end
    end
  end
  return 0
end

-- Original source @HeroServer.lua, lines 1838-1843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetFashionPriorByCategory]
HeroServer.GetFashionPriorByCategory = function(self, iCategory)
  if self.hero_prior_settings and self.hero_prior_settings[iCategory] then
    return self.hero_prior_settings[iCategory]
  end
  return false
end

-- Original source @HeroServer.lua, lines 1845-1847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsUsingHero]
HeroServer.IsUsingHero = function(self, heroId)
  return self:GetCurUsedHeroId() == tostring(heroId)
end

-- Original source @HeroServer.lua, lines 1851-1870.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUseHeroReq]
HeroServer.DoUseHeroReq = function(self, heroId, bossType)
  loginfo("[HeroServer] DoUseHeroReq.", heroId, bossType)
  if heroId == 0 then
    LuaGlobalEvents.evtServerShowTip:Invoke(ServerTipCode.HeroChangedListNil)
    logerror("HeroServer:DoUseHeroReq(heroId) heroid is 0")
    return
  end
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local modeConfig = HeroServerModeConfig[armedForceMode]
  if not modeConfig or modeConfig.usedHeroIdSetter == nil then
    logerror("HeroServer:DoUseHeroReq HeroServerModeConfig is invalid ", armedForceMode)
    return
  end
  if not modeConfig.usedHeroIdSetter(self, heroId, bossType) then
    logerror("HeroServer:DoUseHeroReq is failed ", armedForceMode, heroId, armedForceMode)
    return
  end
end

-- Original source @HeroServer.lua, lines 1872-1878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:OnSOLExpertIdChanged]
HeroServer.OnSOLExpertIdChanged = function(self, expertId)
  local curExpertData, curExpertId = self:GetSOLExpertDataByHeroId(self.heroSelected_SOL)
  if tostring(curExpertId) ~= tostring(expertId) then
    local firstHeroId = self:GetFirstHeroIdByExpertId(expertId)
    self:DoUseHeroReq(firstHeroId)
  end
end

-- Original source @HeroServer.lua, lines 1880-1886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:OnMPExpertIdChanged]
HeroServer.OnMPExpertIdChanged = function(self, expertId)
  local curExpertData, curExpertId = self:GetMPExpertDataByHeroId(self.heroSelected_MP)
  if tostring(curExpertId) ~= tostring(expertId) then
    local firstHeroId = self:GetFirstHeroIdByExpertId(expertId)
    self:DoUseHeroReq(firstHeroId)
  end
end

-- Original source @HeroServer.lua, lines 1889-1909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUseAccessory]
HeroServer.DoUseAccessory = function(self, heroId, accessoryId, slotId, isUnequipped)
  slotId = setdefault(slotId, 0)
  accessoryId = setdefault(accessoryId, 0)
  local accessoryItem = {prop_id = accessoryId, slot = slotId}
  if accessoryId then
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    local modeConfig = HeroServerModeConfig[armedForceMode]
    if not modeConfig then
      logerror("HeroServer:DoUseAccessory is invalid mode", armedForceMode)
      return
    end
    
    local function fCallback(res)
      loginfo("[HeroServer] DoUseHeroReq:", modeConfig.name, heroId)
      self.Events.evtHeroAccessoryChange:Invoke(heroId, accessoryId)
    end
    
    self:DoSelectAccessory(heroId, accessoryItem, modeConfig.matchGameMode, isUnequipped, fCallback)
  end
end

-- Original source @HeroServer.lua, lines 1912-1926.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoAchieveQuery]
HeroServer.DoAchieveQuery = function(self, achievement_id, achievement_type, fCallback)
  achievement_id = setdefault(achievement_id, 0)
  achievement_type = setdefault(achievement_type, 0)
  local req = pb.CSAchieveQueryProgressReq:New()
  req.achievement_id = achievement_id
  req.achievement_type = achievement_type
  req:Request(function(res)
    if res.result == 0 then
      fCallback(res.state)
    else
      logerror("DoAchieveQuery failed")
    end
  end, {bEnableHighFrequency = true})
end

-- Original source @HeroServer.lua, lines 1929-1941.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUpdateHeroLineRedPoint]
HeroServer.DoUpdateHeroLineRedPoint = function(self, heroId, reddotType, archiveType)
  if not heroId then
    return
  end

  local function fUpdateReddotCallback(res)
    if res.result ~= 0 then
      logerror("HeroServer:DoUpdateHeroLineRedPoint(heroId, reddotType, archiveType) 红点更新失败")
    end
  end

  local req = pb.CSHerooGrowLineUpdateRedPointReq:New()
  req.hero_id = heroId
  req.type = reddotType
  req.ArchiveType = archiveType
  req:Request(fUpdateReddotCallback, {bEnableHighFrequency = true})
end

-- Original source @HeroServer.lua, lines 1944-1959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUpdateGeneralRedPoint]
HeroServer.DoUpdateGeneralRedPoint = function(self, heroId, reddotInfoType, value, operationType)
  local function fCSHeroReddotRes(res)
    if res.result ~= 0 then
      logerror("HeroServer:DoUpdateGeneralRedPoint(heroId, reddotInfoType, value, operationType) 通用红点更新失败 heroId=", heroId, "reddotInfoType=", reddotInfoType, "value=", value, "operationType=", operationType)
    else
      self.heroId2HeroData[tostring(heroId)].red_dot_info = res.red_dot_info
      self.Events.evtHeroGeneralReddotDataChanged:Invoke(heroId)
    end
  end

  local req = pb.CSHeroReddotReq:New()
  req.hero_id = heroId
  req.type = reddotInfoType
  req.Value = value
  req.Operation = operationType
  req:Request(fCSHeroReddotRes, {bEnableHighFrequency = true})
end

-- Original source @HeroServer.lua, lines 1962-1967.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetGeneralHeroRedPoint]
HeroServer.GetGeneralHeroRedPoint = function(self, heroId)
  if self.heroId2HeroData[tostring(heroId)] then
    return self.heroId2HeroData[tostring(heroId)].red_dot_info
  end
  return nil
end

-- Original source @HeroServer.lua, lines 1970-1998.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoChangechallengeReg]
HeroServer.DoChangechallengeReg = function(self, heroId)
  if not heroId then
    return
  end
  heroId = tonumber(heroId)

  local function fChangechallengeRegCallback(res)
    if res.result ~= 0 then
      logerror("HeroServer:DoChangechallengeReg(heroId) change failed. heroId = " .. heroId)
      return
    end
    local recruitingHeroIds = self:GetRecruitingHeroIds()
    for _, heroId in pairs(recruitingHeroIds) do
      local heroRawData = self.heroId2HeroData[tostring(heroId)]
      if heroRawData and heroRawData.challenge_data then
        heroRawData.challenge_data.is_cur_selected = false
      end
    end
    local curHeroRawData = self.heroId2HeroData[tostring(heroId)]
    if curHeroRawData and curHeroRawData.challenge_data then
      curHeroRawData.challenge_data.is_cur_selected = true
      self.Events.evtOnChangedRecruitingHero:Invoke()
    else
      logerror("HeroServer:DoChangechallengeReg(heroId) not found heroData. heroId = " .. tostring(heroId))
    end
  end

  local req = pb.CSHeroChangeChallengeReq:New()
  req.hero_id = heroId
  req:Request(fChangechallengeRegCallback, {bEnableHighFrequency = true})
end

-- Original source @HeroServer.lua, lines 2001-2017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:CanHeroLineTakeReward]
HeroServer.CanHeroLineTakeReward = function(self, heroId)
  heroId = tostring(heroId)
  if self.heroId2LineDate and self.heroId2LineDate[heroId] then
    local selectNum = self.heroId2LineDate[heroId].seletced_num
    local goalList = self.heroId2LineDate[heroId].goal_list
    local realizeNum = 0
    for _, goal in pairs(goalList) do
      if goal and goal.cur_value >= goal.max_value then
        realizeNum = realizeNum + 1
      end
    end
    if selectNum <= realizeNum and realizeNum ~= 0 then
      return true
    end
  end
  return false
end

-- Original source @HeroServer.lua, lines 2019-2030.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetIsNewUnlockArchiveByType]
HeroServer.GetIsNewUnlockArchiveByType = function(self, heroId, archiveType)
  heroId = tostring(heroId)
  if self.heroId2LineDate and self.heroId2LineDate[heroId] then
    local archiveList = self.heroId2LineDate[heroId].archives
    for _, archive in pairs(archiveList) do
      if archive.archive_type == archiveType then
        return archive.red_point
      end
    end
  end
  return false
end

-- Original source @HeroServer.lua, lines 2032-2042.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetIsNewUnlockArchive]
HeroServer.GetIsNewUnlockArchive = function(self, heroId)
  local isNew = false
  heroId = tostring(heroId)
  if self.heroId2LineDate and self.heroId2LineDate[heroId] then
    local archiveList = self.heroId2LineDate[heroId].archives
    for _, archive in pairs(archiveList) do
      isNew = isNew or archive.red_point
    end
  end
  return isNew
end

-- Original source @HeroServer.lua, lines 2044-2066.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoUseSOLHero]
HeroServer.DoUseSOLHero = function(self, heroId)
  logerror("HeroServer:DoUseSOLHero")
end

-- Original source @HeroServer.lua, lines 2068-2070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetMPUsedHeroId]
HeroServer.GetMPUsedHeroId = function(self)
  return tostring(self.heroSelected_MP)
end

-- Original source @HeroServer.lua, lines 2073-2084.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetSOLUsedHeroId]
HeroServer.GetSOLUsedHeroId = function(self, bIncludeAllSolMode)
  bIncludeAllSolMode = setdefault(bIncludeAllSolMode, true)
  if bIncludeAllSolMode then
    local solBossType = self:GetCurBossType()
    if solBossType == MatchRebornBossType.RebornBossTypeSaeed then
      return self:GetSaeedUsedHeroId()
    end
  end
  return tostring(self.heroSelected_SOL)
end

-- Original source @HeroServer.lua, lines 2086-2088.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetSaeedUsedHeroId]
HeroServer.GetSaeedUsedHeroId = function(self)
  return tostring(self.heroSelected_Saeed)
end

-- Original source @HeroServer.lua, lines 2091-2104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetCurUsedHeroId]
HeroServer.GetCurUsedHeroId = function(self, bIncludeAllSolMode)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local modeConfig = HeroServerModeConfig[armedForceMode]
  if modeConfig ~= nil and modeConfig.usedHeroIdGetter ~= nil then
    return modeConfig.usedHeroIdGetter(self, bIncludeAllSolMode)
  end
  logerror("HeroServer:GetCurUsedHeroId current mode no found ", armedForceMode)
  return self:GetSOLUsedHeroId(bIncludeAllSolMode)
end

-- Original source @HeroServer.lua, lines 2106-2109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetCurUsedHeroFashionId]
HeroServer.GetCurUsedHeroFashionId = function(self, bIncludeAllSolMode)
  local heroId = self:GetCurUsedHeroId(bIncludeAllSolMode)
  return self:GetFashionSuitIdByHeroId(heroId)
end

-- Original source @HeroServer.lua, lines 2111-2116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:CheckHeroConfigExist]
HeroServer.CheckHeroConfigExist = function(self, heroId)
  if heroId and HeroDataTable[tostring(heroId)] then
    return true
  end
  return false
end

-- Original source @HeroServer.lua, lines 2119-2129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetSelectedBusinessCard]
HeroServer.GetSelectedBusinessCard = function(self, heroIdStr)
  if self.heroId2heroAccessories[heroIdStr] and self.heroId2heroAccessories[heroIdStr][EHeroAccessroy.Card] then
    for index, accessory in pairs(self.heroId2heroAccessories[heroIdStr][EHeroAccessroy.Card]) do
      if accessory.is_selected then
        return accessory.item.prop_id
      end
    end
  end
  logerror("HeroServer:GetSelectedBusinessCard(heroIdStr) prop_id is nil, heroIdStr ", heroIdStr)
  return nil
end

-- Original source @HeroServer.lua, lines 2132-2141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetSelectedTitle]
HeroServer.GetSelectedTitle = function(self, heroIdStr)
  if self.heroId2heroAccessories[heroIdStr] and self.heroId2heroAccessories[heroIdStr][EHeroAccessroy.Title] then
    for index, accessory in pairs(self.heroId2heroAccessories[heroIdStr][EHeroAccessroy.Title]) do
      if accessory.is_selected then
        return accessory.item.prop_id
      end
    end
  end
  return nil
end

-- Original source @HeroServer.lua, lines 2152-2173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetFashionSuitIdByHeroId]
HeroServer.GetFashionSuitIdByHeroId = function(self, heroId)
  local fashionSuitId = 0
  local equipdFashionList = self.heroId2FashionData[tostring(heroId)] or {}
  for _, v in ipairs(equipdFashionList) do
    if v.slot == eHeroFashionPosition.FashionSuit then
      fashionSuitId = v.id
      break
    end
  end
  return fashionSuitId
end

-- Original source @HeroServer.lua, lines 2176-2178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroFashionDataByHeroId]
HeroServer.GetHeroFashionDataByHeroId = function(self, heroId)
  return self.heroId2FashionData[tostring(heroId)] or {}
end

-- Original source @HeroServer.lua, lines 2180-2186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetCurUseArmedId]
HeroServer.GetCurUseArmedId = function(self)
  local curHeroRawData = self.heroId2HeroData[self:GetCurUsedHeroId()]
  if curHeroRawData then
    return curHeroRawData.armed_force_id
  end
  return 1
end

-- Original source @HeroServer.lua, lines 2188-2196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroIdListByArmId]
HeroServer.GetHeroIdListByArmId = function(self, armId)
  local heroIdList = {}
  for _, rawHero in pairs(self.heroId2HeroData) do
    if rawHero.armed_force_id == armId then
      table.insert(heroIdList, rawHero.hero_id)
    end
  end
  return heroIdList
end

-- Original source @HeroServer.lua, lines 2198-2208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetFirstHeroIdByArmedId]
HeroServer.GetFirstHeroIdByArmedId = function(self, armedId)
  local heroIdList = self:GetHeroIdListByArmId(armedId)
  local heroId = 0
  for _, v in ipairs(heroIdList) do
    if self:IsOwningHero(v) then
      heroId = v
      break
    end
  end
  return heroId
end

-- Original source @HeroServer.lua, lines 2210-2218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroIdListByExpertId]
HeroServer.GetHeroIdListByExpertId = function(self, expertId)
  local heroIdList = {}
  for _, rawHero in pairs(self.heroId2HeroData) do
    if rawHero.expert_id == expertId then
      table.insert(heroIdList, rawHero.hero_id)
    end
  end
  return heroIdList
end

-- Original source @HeroServer.lua, lines 2220-2230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetFirstHeroIdByExpertId]
HeroServer.GetFirstHeroIdByExpertId = function(self, expertId)
  local heroIdList = self:GetHeroIdListByExpertId(expertId)
  local heroId = 0
  for _, v in ipairs(heroIdList) do
    if self:IsOwningHero(v) then
      heroId = v
      break
    end
  end
  return heroId
end

-- Original source @HeroServer.lua, lines 2232-2239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:OnGMAddItem]
HeroServer.OnGMAddItem = function(self, ItemId)
  if type(ItemId) == "number" then
    ItemId = tostring(ItemId)
  end
  if HeroHelperTool.IsHeroId(ItemId) then
    self:FetchHeroData()
  end
end

-- Original source @HeroServer.lua, lines 2243-2281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroData]
HeroServer.GetHeroData = function(self, bossType, filterType)
  bossType = setdefault(bossType, MatchRebornBossType.RebornBossTypeNone)
  filterType = setdefault(filterType, 0)
  local groupData = self.heroId2HeroDataFilterCache[bossType]
  if not groupData then
    groupData = {}
    for heroId, data in pairs(self.heroId2HeroData) do
      local heroConfig = HeroDataTable[tostring(heroId)]
      if heroConfig then
        data.IsBoss = heroConfig.IsBoss
        if heroConfig.BossModeType == bossType then
          groupData[heroId] = data
        end
      else
        logerror("HeroServer:GetHeroData fail, hero config invalid", bossType, filterType, heroId)
      end
    end
    self.heroId2HeroDataFilterCache[bossType] = groupData
  end
  if bossType == MatchRebornBossType.RebornBossTypeNone or filterType == 0 then
    return groupData
  else
    local ret = {}
    for retId, retData in pairs(groupData) do
      if filterType == 1 then
        if retData.IsBoss then
          ret[retId] = retData
        end
      elseif filterType == 2 and not retData.IsBoss then
        ret[retId] = retData
      end
    end
    return ret
  end
end

-- Original source @HeroServer.lua, lines 2284-2292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:CheckBossTypeByHeroId]
HeroServer.CheckBossTypeByHeroId = function(self, heroId)
  local heroConfig = HeroDataTable[tostring(heroId)]
  if heroConfig then
    return heroConfig.BossModeType, heroConfig.IsBoss
  else
    logerror("HeroServer:CheckBossTypeByHeroId fail, hero config invalid", heroId)
    return MatchRebornBossType.RebornBossTypeNone, false
  end
end

-- Original source @HeroServer.lua, lines 2310-2321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetCurModeExpertDataByHeroId]
HeroServer.GetCurModeExpertDataByHeroId = function(self, heroId, armedForceMode)
  armedForceMode = armedForceMode or Server.ArmedForceServer:GetCurArmedForceMode()
  local modeConfig = HeroServerModeConfig[armedForceMode]
  if not modeConfig then
    return nil
  end
  heroId = tostring(heroId)
  local heroRawData = self.heroId2HeroData[heroId]
  if not heroRawData then
    return nil
  end
  return heroRawData[modeConfig.expertDataField], heroRawData.expert_id
end

-- Original source @HeroServer.lua, lines 2325-2332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetSOLExpertDataByHeroId]
HeroServer.GetSOLExpertDataByHeroId = function(self, heroId)
  heroId = tostring(heroId)
  local heroRawData = self.heroId2HeroData[heroId]
  if heroRawData then
    return heroRawData.sol_expert_data, heroRawData.expert_id
  end
  return nil
end

-- Original source @HeroServer.lua, lines 2336-2343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetMPExpertDataByHeroId]
HeroServer.GetMPExpertDataByHeroId = function(self, heroId)
  heroId = tostring(heroId)
  local heroRawData = self.heroId2HeroData[heroId]
  if heroRawData then
    return heroRawData.mp_expert_data, heroRawData.expert_id
  end
  return nil
end

-- Original source @HeroServer.lua, lines 2346-2352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetSOLHeroRecordByArmedId]
HeroServer.GetSOLHeroRecordByArmedId = function(self, armedId)
  local heroId = self.heroRecords_SOL[tostring(armedId)]
  heroId = heroId or self:GetFirstHeroIdByArmedId(armedId)
  return tostring(heroId)
end

-- Original source @HeroServer.lua, lines 2354-2421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_OnCSHeroUnlockNtf]
HeroServer.OnCSHeroUnlockNtf = function(self, ntf)
  loginfo("[HeroServer] _OnCSHeroUnlockNtf")
  local bFrontEnd = Facade.GameFlowManager:CheckIsInFrontEnd()
  if not bFrontEnd then
    self:_CheckNewHeroRelevant(ntf.heros)
    return
  end
  local heroIds = {}
  local bCheckBadge = true
  self._unlockedHeroIds = {}
  self._unlockedFashionIds = {}
  self._unlockedAccessoryIds = {}
  self._unlockedHeroIdsLatent = {}
  self._unlockedFashionIdsLatent = {}
  self._unlockedAccessoryIdsLatent = {}
  self:_BuildHeroPropsMysticalSkinInfoData(ntf.heros)
  for _, heroRawData in ipairs(ntf.heros) do
    local heroIdRaw = heroRawData.hero_id
    local heroId = tostring(heroIdRaw)
    self:HeroInternetBar(heroRawData)
    if self:CheckHeroConfigExist(heroId) then
      table.insert(heroIds, heroIdRaw)
      self.heroId2HeroData[tostring(heroId)] = heroRawData
      self.heroId2FashionData[tostring(heroId)] = heroRawData.fashion_equipped
      self.heroId2FashionList[tostring(heroId)] = heroRawData.fashion_list
      if bCheckBadge then
        self:_CheckNewUnlockBadge(heroRawData.accessories)
        bCheckBadge = false
      end
      for key, accessory in pairs(heroRawData.accessories) do
        local type = ItemHelperTool.GetSubTypeById(accessory.item.prop_id)
        if heroId and type and accessory then
          if not self.heroId2heroAccessories[tostring(heroId)] then
            self.heroId2heroAccessories[tostring(heroId)] = {}
          end
          if not self.heroId2heroAccessories[tostring(heroId)][type] then
            self.heroId2heroAccessories[tostring(heroId)][type] = {}
          end
          self.heroId2heroAccessories[tostring(heroId)][type][accessory.item.prop_id] = accessory
          loginfo("[HeroServer:_OnCSHeroUnlockNtf] Res heroId2heroAccessories: heroId = " .. heroId .. ", accessoryId = " .. accessory.item.prop_id .. ", type = " .. type .. "isUnlock = " .. tostring(accessory.is_unlock) .. ", isReaded =" .. tostring(accessory.is_read))
        end
      end
    end
  end
  self:_CheckNewHeroRelevant(ntf.heros)
  self:_StatisticsHeroRelevantUnlockState()
  self.Events.evtHeroUnlockNtf:Invoke(heroIds)
  self:_BuildFashionId2FashionData()
  self:ClearCachedHeroId2HasUnreadedByType()
  Server.HeroServer.Events.evtOnCommerceReadStateChanged:Invoke()
  Server.RoleInfoServer.Events.evtSocialAvatarChange:Invoke()
end

-- Original source @HeroServer.lua, lines 2423-2455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_CheckNewUnlockBadge]
HeroServer.CheckNewUnlockBadge = function(self, accessories)
  local newUnlockBadgeIds = {}

  local function isBadgeAccessory(accessory)
    if not accessory then
      return false
    end
    local itemId = accessory.item.prop_id
    local itemType = ItemHelperTool.GetSubTypeById(itemId)
    return itemType == EHeroAccessroy.Badge
  end

  if not next(self._unlockedBadgeIds) then
    self._unlockedBadgeIds = {}
    for _, accessory in pairs(accessories) do
      if isBadgeAccessory(accessory) and not accessory.is_unlock then
        self._unlockedBadgeIds[accessory.item.prop_id] = 1
      end
    end
  else
    for _, accessory in pairs(accessories) do
      if isBadgeAccessory(accessory) then
        local propId = accessory.item.prop_id
        local prevState = self._unlockedBadgeIds[propId]
        if prevState == 1 and accessory.is_unlock then
          self._unlockedBadgeIds[propId] = 0
          newUnlockBadgeIds[propId] = true
        end
      end
    end
  end
  if next(newUnlockBadgeIds) then
    self.Events.evtUnlockBadge:Invoke(newUnlockBadgeIds)
  end
end

-- Original source @HeroServer.lua, lines 2458-2525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_CheckNewHeroRelevant]
HeroServer.CheckNewHeroRelevant = function(self, heros)
  local unlockedHeroIds = {}
  local unlockedFashionIds = {}
  local unlockedAccessoryIds = {}
  for _, heroRawData in ipairs(heros) do
    local heroId = tostring(heroRawData.hero_id)
    local newHeroUnlockState = heroRawData.is_unlock
    local oldHeroUnlockState = self._heroRelevantUnlockState[heroId]
    local bIsNewHero = false
    if oldHeroUnlockState ~= nil and oldHeroUnlockState ~= newHeroUnlockState and newHeroUnlockState then
      bIsNewHero = true
      loginfo("[HeroServer]_OnCSHeroUnlockNtf：is new hero. heroId = " .. heroId)
    end
    if bIsNewHero then
      unlockedHeroIds[heroId] = heroId
    end
    if heroRawData.fashion_list then
      for _, fashionItem in ipairs(heroRawData.fashion_list) do
        local fashionId = tostring(fashionItem.fashion.id)
        local newFashionUnlockState = fashionItem.is_unlock
        local oldashionUnlockState = self._heroRelevantUnlockState[fashionId]
        local bIsNewFashion = false
        if oldashionUnlockState ~= nil and oldashionUnlockState ~= newFashionUnlockState and newFashionUnlockState then
          bIsNewFashion = true
          loginfo("[HeroServer]_OnCSHeroUnlockNtf：is new fashion. fashionId = " .. fashionId)
        end
        if bIsNewFashion then
          unlockedFashionIds[fashionId] = fashionId
        end
      end
    end
    if self:CheckHeroConfigExist(heroId) then
      for key, accessory in pairs(heroRawData.accessories) do
        local type = ItemHelperTool.GetSubTypeById(accessory.item.prop_id)
        if heroId and type and accessory then
          local accessoryId = tostring(accessory.item.prop_id)
          local newAccessoryUnlockState = accessory.is_unlock
          local oldAccessoryUnlockState = self._heroRelevantUnlockState[accessoryId]
          local bIsNewAccessory = false
          if oldAccessoryUnlockState ~= nil and oldAccessoryUnlockState ~= newAccessoryUnlockState and newAccessoryUnlockState then
            bIsNewAccessory = true
            loginfo("[HeroServer]_OnCSHeroUnlockNtf：is new accessory. accessoryId = " .. accessoryId)
          end
          if bIsNewAccessory then
            unlockedAccessoryIds[accessoryId] = accessoryId
          end
        end
      end
    end
  end
  self:_FillUnlockInfo(unlockedHeroIds, unlockedFashionIds, unlockedAccessoryIds)
  if not self._TriggerUnlockEvtImmediate then
    self:FlushUnlockInfo()
  else
    self:_FillUnlockLatentInfo(unlockedHeroIds, unlockedFashionIds, unlockedAccessoryIds)
  end
end

-- Original source @HeroServer.lua, lines 2529-2535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_ShouldTriggerUnlockEvtImmediate]
HeroServer.ShouldTriggerUnlockEvtImmediate = function(self, bTrigger)
  if #self._unlockedHeroIdsLatent ~= 0 or #self._unlockedFashionIdsLatent ~= 0 or #self._unlockedAccessoryIdsLatent ~= 0 then
    self._TriggerUnlockEvtImmediate = bTrigger
  end
end

-- Original source @HeroServer.lua, lines 2537-2539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:SetTriggerUnlockEvtImmediate]
HeroServer.SetTriggerUnlockEvtImmediate = function(self, bTrigger)
  self._TriggerUnlockEvtImmediate = bTrigger
end

-- Original source @HeroServer.lua, lines 2542-2545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_LatentUnlockCSHeroEvt]
HeroServer.LatentUnlockCSHeroEvt = function(self)
  loginfo("[echewzhu]HeroServer:_LatentUnlockCSHeroEvt")
  self.Events.evtAccessoryUnlockNtf:Invoke(self._unlockedHeroIdsLatent, self._unlockedFashionIdsLatent, self._unlockedAccessoryIdsLatent)
end

-- Original source @HeroServer.lua, lines 2547-2553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_RemoveValueInUnlockedHeroIds]
HeroServer.RemoveValueInUnlockedHeroIds = function(self, value)
  self._unlockedHeroIdsLatent = {}
  loginfo("[echewzhu]HeroServer:_RemoveValueInUnlockedHeroIds")
end

-- Original source @HeroServer.lua, lines 2555-2561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_RemoveValueInUnlockedFashionIds]
HeroServer.RemoveValueInUnlockedFashionIds = function(self, value)
  self._unlockedFashionIdsLatent = {}
  loginfo("[echewzhu]HeroServer:_RemoveValueInUnlockedFashionIds")
end

-- Original source @HeroServer.lua, lines 2563-2569.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_RemoveValueInUnlockedAccessoryIds]
HeroServer.RemoveValueInUnlockedAccessoryIds = function(self, value)
  self._unlockedAccessoryIdsLatent = {}
  loginfo("[echewzhu]HeroServer:_RemoveValueInUnlockedAccessoryIds")
end

-- Original source @HeroServer.lua, lines 2571-2576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_OnCSHeroLoadLvlUpgradeNtf]
HeroServer.OnCSHeroLoadLvlUpgradeNtf = function(self, ntf)
  for _, loadData in pairs(ntf.load_lvl_list) do
    self.heroId2HeroLoadLevel[tostring(loadData.hero_id)] = loadData.load_lvl
  end
  self.Events.evtHeroLoadLvlUpgrade:Invoke()
end

-- Original source @HeroServer.lua, lines 2578-2586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_OnCSHeroLineDataUpdateNtf]
HeroServer.OnCSHeroLineDataUpdateNtf = function(self, ntf)
  if ntf then
    self.heroId2LineDate = setdefault(self.heroId2LineDate, {})
    for _, lineData in pairs(ntf.grow_line_data) do
      self.heroId2LineDate[tostring(lineData.hero_id)] = lineData.grow_line_data
    end
    self.Events.evtHeroLineDataChanged:Invoke()
  end
end

-- Original source @HeroServer.lua, lines 2588-2599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_OnCSHeroChangeChallengeNtf]
HeroServer.OnCSHeroChangeChallengeNtf = function(self, ntf)
  if ntf then
    for _, v in pairs(ntf.hero_challenge_data) do
      local heroRawData = self.heroId2HeroData[tostring(v.hero_id)]
      if heroRawData and heroRawData.challenge_data then
        heroRawData.goal_list = v.goal_list or {}
        heroRawData.seletced_num = v.seletced_num
      end
    end
    self.Events.evtOnChangedRecruitmentInfo:Invoke()
  end
end

-- Original source @HeroServer.lua, lines 2601-2607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroFashionAllDataByHeroId]
HeroServer.GetHeroFashionAllDataByHeroId = function(self, heroId)
  local heroRawData = self.heroId2HeroData[tostring(heroId)]
  if heroRawData then
    return heroRawData.fashion_list
  end
  return nil
end

-- Original source @HeroServer.lua, lines 2612-2632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:HasUnreadFashion]
HeroServer.HasUnreadFashion = function(self, inHeroId)
  local heroIdIsNil = not inHeroId
  inHeroId = tostring(inHeroId)
  if not self.heroId2HeroData then
    return false
  end
  for heroId, heroRawData in pairs(self.heroId2HeroData) do
    if (heroIdIsNil or heroId == inHeroId) and heroRawData and heroRawData.fashion_list then
      for k, v in ipairs(heroRawData.fashion_list) do
        if v.is_read ~= nil and not v.is_read then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @HeroServer.lua, lines 2634-2644.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetFashionSuitIdByHeroData]
HeroServer.GetFashionSuitIdByHeroData = function(self, heroInfo)
  local fashionSuitId = 0
  local equipdFashionList = heroInfo.fashion_equipped
  for _, v in ipairs(equipdFashionList) do
    if v.slot == eHeroFashionPosition.FashionSuit then
      fashionSuitId = v.id
      break
    end
  end
  return fashionSuitId
end

-- Original source @HeroServer.lua, lines 2650-2673.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:PostUpdateArmedForceHeroUsed]
HeroServer.PostUpdateArmedForceHeroUsed = function(self, specifyArmMode)
  local expertHeroInfoByMode = {}
  for mode, modeConfig in pairs(HeroServerModeConfig) do
    if specifyArmMode == nil or specifyArmMode == mode then
      local heroId = modeConfig.usedHeroIdGetter and modeConfig.usedHeroIdGetter(self, false)
      if heroId ~= nil then
        local expertData, expertId = self:GetCurModeExpertDataByHeroId(heroId, mode)
        expertHeroInfoByMode[mode] = {
          heroId = heroId,
          expertId = expertId,
          expertData = expertData,
          armedForceMode = mode
        }
      else
        logerror("HeroServer:PostUpdateArmedForceHeroUsed heroId is nil ", mode)
      end
    end
  end
  Server.ArmedForceServer:UpdateExpertHeroInfos(expertHeroInfoByMode[EArmedForceMode.SOL], expertHeroInfoByMode[EArmedForceMode.MP])
end

-- Original source @HeroServer.lua, lines 2675-2684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetArmPropIdsByHeroIdAndMode]
HeroServer.GetArmPropIdsByHeroIdAndMode = function(self, heroId, armedForceMode)
  heroId = setdefault(heroId, self:GetCurUsedHeroId())
  armedForceMode = setdefault(armedForceMode, Server.ArmedForceServer:GetCurArmedForceMode())
  local expertData = self:GetExpertDataByHeroId(heroId, armedForceMode)
  local armedProp1Id = expertData and expertData.armed_prop1 and expertData.armed_prop1.id
  local armedProp2Id = expertData and expertData.armed_prop2 and expertData.armed_prop2.id
  return armedProp1Id, armedProp2Id
end

-- Original source @HeroServer.lua, lines 2686-2701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsItemIdUsedByHidAndModeAndSlotType]
HeroServer.IsItemIdUsedByHidAndModeAndSlotType = function(self, checkPropId, heroId, armedForceMode, armedForceSlotType)
  assertlog(checkPropId, "checkPropId cant be nil!!!!!!")
  armedForceMode = setdefault(armedForceMode, Server.ArmedForceServer:GetCurArmedForceMode())
  heroId = setdefault(heroId, self:GetCurUsedHeroId())
  armedForceSlotType = setdefault(armedForceSlotType, ESlotType.MP_ArmedForceProp1)
  local usedArmPropId
  local usedArmPropId1, usedArmPropId2 = self:GetArmPropIdsByHeroIdAndMode(heroId, armedForceMode)
  if armedForceSlotType == ESlotType.MP_ArmedForceProp1 then
    usedArmPropId = usedArmPropId1
  elseif armedForceSlotType == ESlotType.MP_ArmedForceProp2 then
    usedArmPropId = usedArmPropId2
  end
  return usedArmPropId and usedArmPropId == checkPropId
end

-- Original source @HeroServer.lua, lines 2703-2708.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetBelongedHeroIdByHeroFashionId]
HeroServer.GetBelongedHeroIdByHeroFashionId = function(self, inHeroFashionId)
  if HeroFashionDataTable[inHeroFashionId] then
    return HeroFashionDataTable[inHeroFashionId].BelongedHeroID
  end
  return 0
end

-- Original source @HeroServer.lua, lines 2714-2728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroLevelUpRewards]
HeroServer.GetHeroLevelUpRewards = function(self, heroId, fCallback)
  if not heroId then
    return
  end

  local function fOnGetRewardsReq(res)
    if res.result == 0 then
      loginfo("HeroServer:GetHeroLevelUpRewards 领取奖励成功")
    end
    if fCallback then
      fCallback(res)
    end
  end

  local req = pb.CSHeroGrowLineGetRewardsReq:New()
  req.hero_id = tonumber(heroId)
  req:Request(fOnGetRewardsReq)
  return true
end

-- Original source @HeroServer.lua, lines 2744-2758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:UpdateGrowLineReddot]
HeroServer.UpdateGrowLineReddot = function(self, heroId, archiveType)
  if not heroId then
    return
  end

  local function fOnUpdateReddotReq(res)
    if res.result == 0 then
      loginfo("HeroServer:UpdateGrowLineReddot heroId = ", heroId, "更新成功")
    else
      loginfo("HeroServer:UpdateGrowLineReddot heroId = ", heroId, "更新失败")
    end
  end

  local req = pb.CSHeroGrowLineUpdateRedPointReq:New()
  req.hero_id = tonumber(heroId)
  req.type = eGrowLineRedPointType.GrowLineRedPointArchive
  req.ArchiveType = archiveType
  req:Request(fOnUpdateReddotReq, {bEnableHighFrequency = true})
end

-- Original source @HeroServer.lua, lines 2760-2762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetArchiveReddotStateById]
HeroServer.GetArchiveReddotStateById = function(self, archiveId)
  return self._archiveReddotMap and self._archiveReddotMap[archiveId] or false
end

-- Original source @HeroServer.lua, lines 2764-2770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroLevelRewardsMapById]
HeroServer.GetHeroLevelRewardsMapById = function(self, heroId)
  heroId = tostring(heroId)
  if self.herod2AllLevelRewards and self.herod2AllLevelRewards[heroId] then
    return self.herod2AllLevelRewards[heroId]
  end
  return {}
end

-- Original source @HeroServer.lua, lines 2772-2776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetArchiveIdList]
HeroServer.GetArchiveIdList = function(self, heroId)
  local archiveTypeList = {
    [1] = 111,
    [2] = 222,
    [3] = 333
  }
  return archiveTypeList
end

-- Original source @HeroServer.lua, lines 2778-2787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_BuildFashionId2FashionData]
HeroServer.BuildFashionId2FashionData = function(self)
  self.fashionId2FashionData = {}
  for heroId, heroRawData in pairs(self.heroId2HeroData) do
    if heroRawData and heroRawData.fashion_list then
      for k, v in ipairs(heroRawData.fashion_list) do
        self.fashionId2FashionData[tonumber(v.fashion.id)] = v
      end
    end
  end
end

-- Original source @HeroServer.lua, lines 2791-2795.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsHeroRecruiting]
HeroServer.IsHeroRecruiting = function(self, inHeroId)
  inHeroId = tostring(inHeroId)
  local heroRawData = self.heroId2HeroData[inHeroId]
  return heroRawData and not heroRawData.is_unlock and heroRawData.challenge_data and heroRawData.challenge_data.is_cur_selected
end

-- Original source @HeroServer.lua, lines 2799-2804.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroRecruitmentTasks]
HeroServer.GetHeroRecruitmentTasks = function(self, inHeroId)
  inHeroId = tostring(inHeroId)
  local heroRawData = self.heroId2HeroData[inHeroId]
  return heroRawData and heroRawData.challenge_data and heroRawData.challenge_data.goal_list or {}
end

-- Original source @HeroServer.lua, lines 2808-2813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroRecruitmentData]
HeroServer.GetHeroRecruitmentData = function(self, inHeroId)
  inHeroId = tostring(inHeroId)
  local heroRawData = self.heroId2HeroData[inHeroId]
  return heroRawData and heroRawData.challenge_data
end

-- Original source @HeroServer.lua, lines 2816-2819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsHeroRecruitable]
HeroServer.IsHeroRecruitable = function(self, inHeroId)
  local recruitementData = self:GetHeroRecruitmentData(inHeroId)
  return recruitementData and recruitementData.goal_list and #recruitementData.goal_list ~= 0
end

-- Original source @HeroServer.lua, lines 2823-2836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:HasRecruitmentProcess]
HeroServer.HasRecruitmentProcess = function(self, inHeroId)
  inHeroId = tostring(inHeroId)
  local heroRawData = self.heroId2HeroData[inHeroId]
  local recruitTaskList = self:GetHeroRecruitmentTasks(inHeroId) or {}
  local Res = false
  for k, v in ipairs(recruitTaskList) do
    if v.cur_value > 0 then
      Res = true
      break
    end
  end
  return Res
end

-- Original source @HeroServer.lua, lines 2839-2848.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetRecruitingHeroIds]
HeroServer.GetRecruitingHeroIds = function(self)
  local heroIds = {}
  for k, v in pairs(self.heroId2HeroData) do
    if v.challenge_data and v.challenge_data.is_cur_selected then
      heroIds[#heroIds + 1] = k
    end
  end
  return heroIds
end

-- Original source @HeroServer.lua, lines 2850-2860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:FlushUnlockInfo]
HeroServer.FlushUnlockInfo = function(self)
  local unlockedHeroIds = self._unlockedHeroIds
  local unlockedFashionIds = self._unlockedFashionIds
  local unlockedAccessoryIds = self._unlockedAccessoryIds
  self.Events.evtAccessoryUnlockNtf:Invoke(unlockedHeroIds, unlockedFashionIds, unlockedAccessoryIds)
  self._unlockedHeroIds = {}
  self._unlockedFashionIds = {}
  self._unlockedAccessoryIds = {}
end

-- Original source @HeroServer.lua, lines 2863-2883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_FillUnlockInfo]
HeroServer.FillUnlockInfo = function(self, inUnlockedHeroIds, inUnlockedFashionIds, inUnlockedAccessoryIds)
  if inUnlockedHeroIds and next(inUnlockedHeroIds) then
    for k, v in pairs(inUnlockedHeroIds) do
      self._unlockedHeroIds[k] = v
      self._HeroId2IsReaded[k] = false
    end
  end
  if inUnlockedFashionIds and next(inUnlockedFashionIds) then
    for k, v in pairs(inUnlockedFashionIds) do
      self._unlockedFashionIds[k] = v
      self._HeroFashionId2HeroPropsMysticalIsReaded[k] = false
    end
  end
  if inUnlockedAccessoryIds and next(inUnlockedAccessoryIds) then
    for k, v in pairs(inUnlockedAccessoryIds) do
      self._unlockedAccessoryIds[k] = v
    end
  end
end

-- Original source @HeroServer.lua, lines 2885-2903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_FillUnlockLatentInfo]
HeroServer.FillUnlockLatentInfo = function(self, inUnlockedHeroIds, inUnlockedFashionIds, inUnlockedAccessoryIds)
  if inUnlockedHeroIds and next(inUnlockedHeroIds) then
    for k, v in pairs(inUnlockedHeroIds) do
      self._unlockedHeroIdsLatent[k] = v
    end
  end
  if inUnlockedFashionIds and next(inUnlockedFashionIds) then
    for k, v in pairs(inUnlockedFashionIds) do
      self._unlockedFashionIdsLatent[k] = v
    end
  end
  if inUnlockedAccessoryIds and next(inUnlockedAccessoryIds) then
    for k, v in pairs(inUnlockedAccessoryIds) do
      self._unlockedAccessoryIdsLatent[k] = v
    end
  end
end

-- Original source @HeroServer.lua, lines 2906-2912.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsReadedHero]
HeroServer.IsReadedHero = function(self, inHeroId)
  inHeroId = tostring(inHeroId)
  if inHeroId ~= nil and self._HeroId2IsReaded[inHeroId] ~= nil then
    return self._HeroId2IsReaded[inHeroId]
  end
  return true
end

-- Original source @HeroServer.lua, lines 2915-2923.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoReadHero]
HeroServer.DoReadHero = function(self, inHeroId)
  inHeroId = tostring(inHeroId)
  if self._HeroId2IsReaded[inHeroId] == false then
    Timer.DelayCall(0.05, function()
      self._HeroId2IsReaded[inHeroId] = true
    end)
  end
end

-- Original source @HeroServer.lua, lines 2926-2932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsReadedMysticalPropsPanel]
HeroServer.IsReadedMysticalPropsPanel = function(self, inHeroFashionId)
  inHeroFashionId = tostring(inHeroFashionId)
  if inHeroFashionId ~= nil and self._HeroFashionId2HeroPropsMysticalIsReaded[inHeroFashionId] ~= nil then
    return self._HeroFashionId2HeroPropsMysticalIsReaded[inHeroFashionId]
  end
  return true
end

-- Original source @HeroServer.lua, lines 2935-2943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:DoReadMysticalPropsPanel]
HeroServer.DoReadMysticalPropsPanel = function(self, inHeroFashionId)
  inHeroFashionId = tostring(inHeroFashionId)
  if self._HeroFashionId2HeroPropsMysticalIsReaded[inHeroFashionId] == false then
    Timer.DelayCall(0.05, function()
      self._HeroFashionId2HeroPropsMysticalIsReaded[inHeroFashionId] = true
    end)
  end
end

-- Original source @HeroServer.lua, lines 2949-2996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:CSHeroArmedPropFashionLotteryReq]
HeroServer.CSHeroArmedPropFashionLotteryReq = function(self, inHeroId, inPropsId, inLotteryNum, onResCallbackFun)
  inHeroId = tonumber(inHeroId)
  inPropsId = tonumber(inPropsId)
  local req = pb.CSHeroArmedPropFashionLotteryReq:New()
  req.hero_id = inHeroId
  req.armed_prop_id = inPropsId
  req.lottery_num = inLotteryNum
  local propsInfo = self:GetHeroPropsMysticalLotteryData(inPropsId)
  local lastLotteryQuality = propsInfo and propsInfo.cur_lottery_quality or 0
  req:Request(function(res)
    if res.result == 0 then
      local heroPropsInfo = self:GetHeroPropsMysticalLotteryData(res.armed_prop_id)
      if heroPropsInfo ~= nil then
        heroPropsInfo.cur_fashion = res.fashion_info[#res.fashion_info]
        local bIsFirstReshape = not heroPropsInfo.last_fashion or heroPropsInfo.last_fashion.fashion_id == 0
        heroPropsInfo.last_fashion = res.last_fashion_info
        heroPropsInfo.cur_lottery_times = res.cur_lottery_times
        heroPropsInfo.total_lottery_times = res.total_lottery_times
        loginfo("CSHeroArmedPropFashionLotteryReq cur_quality is " .. tostring(lastLotteryQuality) .. "new_quality is " .. tostring(res.cur_quality) .. " !")
        if res.cur_quality < lastLotteryQuality then
          self.Events.evtOnUpgradedHeroPropsMysticalLottery:Invoke(lastLotteryQuality, res.cur_quality)
        end
        heroPropsInfo.cur_lottery_quality = res.cur_quality
        self.Events.evtOnChangedHeroPropsMysticalInfo:Invoke(res.hero_id, res.armed_prop_id)
        if bIsFirstReshape then
          local infos = {}
          local indexInList = 2
          infos[#infos + 1] = {Index = indexInList, IsPalySaveEffect = true}
          self.Events.evtShowSchemeSaveEffect:Invoke(infos, indexInList - 1, true)
        end
        if onResCallbackFun then
          onResCallbackFun(res)
        end
      else
        logerror(string.format("HeroServer:CSHeroArmedPropFashionLotteryReq: heroPropsInfo is nil! heroid: %d propsid: %d", inHeroId, inPropsId))
      end
      loginfo("CSHeroArmedPropFashionLotteryReq Successed!")
    else
      logerror("HeroServer:CSHeroArmedPropFashionLotteryReq: Req!")
    end
  end)
end

-- Original source @HeroServer.lua, lines 3009-3040.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:CSHeroUnlockArmedPropFashionStoreReq]
HeroServer.CSHeroUnlockArmedPropFashionStoreReq = function(self, inHeroId, propsId, pos, costInfo, fcallbackFunc)
  inHeroId = tonumber(inHeroId)
  propsId = tonumber(propsId)
  local req = pb.CSHeroUnlockArmedPropFashionStoreReq:New()
  local priceInfo = pb.CSHeroBuyCurrencyInfo:New()
  req.hero_id = inHeroId
  req.armed_prop_id = propsId
  req.position = pos
  req.currency = priceInfo
  priceInfo.currency_type = costInfo.currency_type
  priceInfo.price = costInfo.price
  priceInfo.currency_type_substitute = costInfo.currency_type_substitute
  priceInfo.price_substitute = costInfo.price_substitute
  req:Request(function(res)
    if res.result == 0 then
      local heroPropsInfo = self:GetHeroPropsMysticalLotteryData(propsId)
      if heroPropsInfo then
        heroPropsInfo.store_fashion[#heroPropsInfo.store_fashion + 1] = {position = pos, fashion = nil}
        self.Events.evtOnChangedHeroPropsMysticalInfo:Invoke(inHeroId, propsId)
      end
      if fcallbackFunc then
        fcallbackFunc()
      end
      loginfo("CSHeroUnlockArmedPropFashionStoreReq Successed!")
    else
      logerror("CSHeroUnlockArmedPropFashionStoreReq Failed!")
    end
  end)
end

-- Original source @HeroServer.lua, lines 3046-3064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:CSHeroBuyPropFashionLotteryItemReq]
HeroServer.CSHeroBuyPropFashionLotteryItemReq = function(self, inHeroId, propsId, inItemId, itemNum, costInfo)
  inHeroId = tonumber(inHeroId)
  propsId = tonumber(propsId)
  inItemId = tonumber(inItemId)
  local req = pb.CSHeroBuyPropFashionLotteryItemReq:New()
  req.hero_id = inHeroId
  req.armed_prop_id = propsId
  req.item_id = inItemId
  req.num = itemNum
  req.currency = costInfo or {}
  req:Request(function(res)
    if res.result == 0 then
      self.Events.evtOnChangedHeroPropsMysticalInfo:Invoke(inHeroId, propsId)
      loginfo("CSHeroBuyPropFashionLotteryItemReq Successed!")
    else
      logerror("CSHeroBuyPropFashionLotteryItemReq Failed!")
    end
  end)
end

-- Original source @HeroServer.lua, lines 3071-3105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:CSHeroArmedPropFashionRollbackReq]
HeroServer.CSHeroArmedPropFashionRollbackReq = function(self, inHeroId, inPropsId, apllyType, position)
  inHeroId = tonumber(inHeroId)
  inPropsId = tonumber(inPropsId)
  local req = pb.CSHeroArmedPropFashionRollbackReq:New()
  req.hero_id = inHeroId
  req.armed_prop_id = inPropsId
  req.rollback_type = apllyType
  if position then
    req.position = position
  end
  local heroPropsInfo = self:GetHeroPropsMysticalLotteryData(inPropsId)
  if heroPropsInfo then
    loginfo(string.format("CSHeroArmedPropFashionRollbackReq  cur_fashion.fashion_id: %d , applyType: %d , position: %d", heroPropsInfo.cur_fashion.fashion_id, apllyType or -1, position or -1))
  end
  req:Request(function(res)
    if res.result == 0 then
      local heroPropsInfo = self:GetHeroPropsMysticalLotteryData(res.armed_prop_id)
      if heroPropsInfo then
        heroPropsInfo.cur_fashion = res.fashion_info
        heroPropsInfo.last_fashion = res.last_fashion
        self.Events.evtOnChangedHeroPropsMysticalInfo:Invoke(res.hero_id, res.armed_prop_id)
        loginfo(string.format("CSHeroArmedPropFashionRollbackReq res cur_fashion.fashion_id: %d ,last_fashion.fashion_id: %d ", heroPropsInfo.cur_fashion.fashion_id, heroPropsInfo.last_fashion.fashion_id))
      end
      loginfo("CSHeroArmedPropFashionRollbackReq Successed!")
    else
      logerror("CSHeroArmedPropFashionRollbackReq Failed!")
    end
  end)
end

-- Original source @HeroServer.lua, lines 3111-3134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:CSHeroArmedPropFashionStoreReq]
HeroServer.CSHeroArmedPropFashionStoreReq = function(self, inHeroId, inPropsId, position)
  inHeroId = tonumber(inHeroId)
  inPropsId = tonumber(inPropsId)
  local req = pb.CSHeroArmedPropFashionStoreReq:New()
  req.hero_id = inHeroId
  req.armed_prop_id = inPropsId
  req.position = position
  req:Request(function(res)
    if res.result == 0 then
      local heroPropsInfo = self:GetHeroPropsMysticalLotteryData(res.armed_prop_id)
      heroPropsInfo.store_fashion_max_num = res.store_fashion_max_num
      heroPropsInfo.store_fashion = res.store_fashion
      self.Events.evtOnChangedHeroPropsMysticalInfo:Invoke(res.hero_id, res.armed_prop_id)
      local infos = {}
      local indexInList = position + 2
      infos[#infos + 1] = {Index = indexInList, IsPalySaveEffect = true}
      self.Events.evtShowSchemeSaveEffect:Invoke(infos, indexInList - 1)
      loginfo("CSHeroArmedPropFashionStoreReq Successed!")
    else
      logerror("CSHeroArmedPropFashionStoreReq Failed!")
    end
  end)
end

-- Original source @HeroServer.lua, lines 3137-3154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_BuildHeroPropsMysticalSkinInfoData]
HeroServer.BuildHeroPropsMysticalSkinInfoData = function(self, inRawHeroDatas)
  if not inRawHeroDatas then
    return
  end
  for _, heroRawData in ipairs(inRawHeroDatas) do
    local heroId = heroRawData.hero_id
    if not self.heroId2HeroPropsMysticalSkinInfoData[heroId] then
      self.heroId2HeroPropsMysticalSkinInfoData[heroId] = {}
    end
    for _, heroPropsInfo in pairs(heroRawData.armed_prop_fashion_info) do
      if heroPropsInfo.cur_lottery_quality == 0 then
        heroPropsInfo.cur_lottery_quality = HeroArmedPropFashionQuality.Quality_D
      end
      local heroPropsId = heroPropsInfo.armed_prop_id
      self.heroId2HeroPropsMysticalSkinInfoData[heroId][heroPropsId] = heroPropsInfo
    end
  end
end

-- Original source @HeroServer.lua, lines 3158-3162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroPropsMysticalLotteryData]
HeroServer.GetHeroPropsMysticalLotteryData = function(self, inHeroPropsId)
  inHeroPropsId = tonumber(inHeroPropsId)
  local heroId = self:GetHeroIdByMsticalHeroPropsId(inHeroPropsId)
  return self.heroId2HeroPropsMysticalSkinInfoData[heroId] and self.heroId2HeroPropsMysticalSkinInfoData[heroId][inHeroPropsId]
end

-- Original source @HeroServer.lua, lines 3166-3176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroIdByMsticalHeroPropsId]
HeroServer.GetHeroIdByMsticalHeroPropsId = function(self, inHeroPropsId)
  inHeroPropsId = tonumber(inHeroPropsId)
  local ret
  for heroId, infos in pairs(self.heroId2HeroPropsMysticalSkinInfoData) do
    if infos[inHeroPropsId] then
      ret = heroId
      break
    end
  end
  return ret
end

-- Original source @HeroServer.lua, lines 3179-3191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsUnlockHeroArmedPropFashionStoreSlot]
HeroServer.IsUnlockHeroArmedPropFashionStoreSlot = function(self, inHeroId, inHeroPropsId, slotNumber)
  local ret = false
  local heroPropsFashionData = self:GetHeroPropsMysticalLotteryData(inHeroPropsId)
  if heroPropsFashionData then
    for k, v in ipairs(heroPropsFashionData.store_fashion) do
      if v.position == slotNumber then
        ret = true
        break
      end
    end
  end
  return ret
end

-- Original source @HeroServer.lua, lines 3194-3206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroArmedPropFashionByStoreSlot]
HeroServer.GetHeroArmedPropFashionByStoreSlot = function(self, inHeroId, inHeroPropsId, slotNumber)
  local ret
  local heroPropsFashionData = self:GetHeroPropsMysticalLotteryData(inHeroPropsId)
  if heroPropsFashionData then
    for k, v in ipairs(heroPropsFashionData.store_fashion) do
      if v.position == slotNumber then
        ret = v
        break
      end
    end
  end
  return ret
end

-- Original source @HeroServer.lua, lines 3208-3215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:IsUsingHeroPropsScheme]
HeroServer.IsUsingHeroPropsScheme = function(self, inHeroPropsId, inSchemeId)
  local ret = false
  local heroPropsFashionData = self:GetHeroPropsMysticalLotteryData(inHeroPropsId)
  if heroPropsFashionData then
    ret = heroPropsFashionData.cur_fashion.fashion_id == inSchemeId
  end
  return ret
end

-- Original source @HeroServer.lua, lines 3218-3236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:SendHaroUnlockInfo]
HeroServer.SendHaroUnlockInfo = function(self)
  local function func(res)
    if self._inGame then
      loginfo("[HeroServer] SendHaroUnlockInfo. InGame Skip Process")
      
      return
    end
    if res.result == 0 then
      self._heroUnlockInfo = res.unlock_info or {}
      for index, card in ipairs(res.unlock_info or {}) do
        if card then
          loginfo("SendHaroUnlockInfo: hero_id = ", card.hero_id, " get_type = ", card.get_type, " parameter = ", card.parameter, " name = ", card.name)
        end
      end
    end
  end

  local Req = pb.CSHeroGetUnlockInfoReq:New()
  Req:Request(func)
end

-- Original source @HeroServer.lua, lines 3238-3243.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroUnlockInfo]
HeroServer.GetHeroUnlockInfo = function(self)
  if self._heroUnlockInfo then
    return self._heroUnlockInfo
  end
  return {}
end

-- Original source @HeroServer.lua, lines 3246-3249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetCurHeroPropsFashionInfo]
HeroServer.GetCurHeroPropsFashionInfo = function(self, inHeroPropsId)
  local fashionInfos = self:GetHeroPropsMysticalLotteryData(inHeroPropsId)
  return fashionInfos and fashionInfos.cur_fashion
end

-- Original source @HeroServer.lua, lines 3252-3265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:ClearCachedHeroId2HasUnreadedByType]
HeroServer.ClearCachedHeroId2HasUnreadedByType = function(self, inHeroId, inAccessoryType)
  if inHeroId then
    inHeroId = tostring(inHeroId)
    if inAccessoryType then
      if self._CachedHeroId2HasUnreadedByType[inHeroId] then
        self._CachedHeroId2HasUnreadedByType[inHeroId][inAccessoryType] = nil
      end
    else
      self._CachedHeroId2HasUnreadedByType[inHeroId] = nil
    end
  else
    self._CachedHeroId2HasUnreadedByType = {}
  end
end

-- Original source @HeroServer.lua, lines 3268-3293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:_StatisticsHeroRelevantUnlockState]
HeroServer.StatisticsHeroRelevantUnlockState = function(self)
  self._heroRelevantUnlockState = {}
  for _, heroRawData in pairs(self.heroId2HeroData) do
    if heroRawData then
      local heroId = tostring(heroRawData.hero_id)
      self._heroRelevantUnlockState[heroId] = heroRawData.is_unlock
      if heroRawData.fashion_list then
        for _, fashionRawData in ipairs(heroRawData.fashion_list) do
          local fashionId = tostring(fashionRawData.fashion.id)
          self._heroRelevantUnlockState[fashionId] = fashionRawData.is_unlock
        end
      end
      if heroRawData.accessories then
        for _, accessoryRawData in ipairs(heroRawData.accessories) do
          local accessoryId = tostring(accessoryRawData.item.prop_id)
          self._heroRelevantUnlockState[accessoryId] = accessoryRawData.is_unlock
        end
      end
    end
  end
end

-- Original source @HeroServer.lua, lines 3295-3306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetCurBossType]
HeroServer.GetCurBossType = function(self)
  local bBossMode, bossType = Server.GameModeServer:CheckMatchModeIsBossMode()
  if bBossMode then
    return bossType
  else
    return MatchRebornBossType.RebornBossTypeNone
  end
end

-- Original source @HeroServer.lua, lines 3308-3310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:HasStatisticsInfo]
HeroServer.HasStatisticsInfo = function(self)
  return next(Server.HeroServer._heroRelevantUnlockState)
end

-- Original source @HeroServer.lua, lines 3312-3315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HeroServer][string:GetHeroRelevantUnlockState]
HeroServer.GetHeroRelevantUnlockState = function(self, inId)
  inId = tostring(inId)
  return self._heroRelevantUnlockState[inId]
end

return HeroServer
