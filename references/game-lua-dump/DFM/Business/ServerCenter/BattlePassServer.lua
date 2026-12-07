-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.BattlePassServer
-- Debug sources: @BattlePassServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassServer = {}

-- Original source @BattlePassServer.lua, lines 12-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:Ctor]
BattlePassServer.Ctor = function(self)
  self._bBattlePassInit = false
  self._tBattlePassInfo = {}
  self._tBattlePassBpCountryPrice = nil
  self._SeasonConfig = Facade.TableManager:GetTable("BattlePassSeason")
  self._PackConfig = Facade.TableManager:GetTable("BattlePassPack")
  self._LevelConfig = Facade.TableManager:GetTable("BattlePassLevel")
  self._ExprCardConfig = Facade.TableManager:GetTable("BattlePassExprCard")
  self._ClueConfig = Facade.TableManager:GetTable("BattlePassClue")
  self._BonusConfig = Facade.TableManager:GetTable("BattlePassBonus")
  self._ArchiveConfig = Facade.TableManager:GetTable("BattlePassArchive")
  self._BPMainReward = nil
  self._BPRewardTips = nil
  self._tLevelConfig = {}
  self._tLevelReward = {}
  self._tMainPositionLevel = {}
  self._tMainLevelPosition = {}
  self._tRewardTypeSorted = {}
  self._tRewardPosSubUI = {}
  self._iRewardPosCount = 0
  self._iSeasonID = 0
  self._tUnlockMainRewardCache = nil
  self._tUnlockMainRewardMPUpgradeCache = nil
  self._tUnlockMainRewardSOLUpgradeCache = nil
  self._tUnlockMainRewardBgResourcesCache = nil
  self._tUnlockRewardTipsCache = nil
  self._tUnlockRewardTipsTitleCache = nil
  self._tSettleInfoCacheInFront = nil
  self._iServerInfoSeasonID = -1
  self._eServerInfoPayType = -1
  self._iMainRewardCount = 0
  self.Events = {
    evtBattlePassInfoUpdate = LuaEvent:NewIns("BattlePassServer.evtBattlePassInfoUpdate"),
    evtBattlePassCloseBuyLevel = LuaEvent:NewIns("evtBattlePassCloseBuyLevel"),
    evtBattlePassCloseUnlock = LuaEvent:NewIns("evtBattlePassCloseUnlock"),
    evtBattlePassCloseBuyClue = LuaEvent:NewIns("evtBattlePassCloseBuyClue"),
    evtBattlePassShowSettlement = LuaEvent:NewIns("evtBattlePassShowSettlement"),
    evtBattlePassClueReceiveSuccessful = LuaEvent:NewIns("evtBattlePassClueReceiveSuccessful"),
    evtBattlePassUnlock = LuaEvent:NewIns("evtBattlePassUnlock"),
    evtBattlePassCloseSpecialGift = LuaEvent:NewIns("evtBattlePassCloseSpecialGift"),
    evtBattlePassArchiveReceiveSuccessful = LuaEvent:NewIns("evtBattlePassArchiveReceiveSuccessful"),
    evtBattlePassBuyLevelSuccessful = LuaEvent:NewIns("evtBattlePassBuyLevelSuccessful")
  }
  self.EUIRefreshStatus = {
    Server = 1,
    NoServer = 2,
    ServerUpdate = 3
  }
end

-- Original source @BattlePassServer.lua, lines 83-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:OnInitServer]
BattlePassServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSBattlePassLevelUpNtf", self.OnCSBattlePassLevelUpNtf, self)
  Facade.ProtoManager:AddNtfListener("CSBattlePassOverseaDirectBuyNtf", self.OnCSBattlePassOverseaDirectBuyNtf, self)
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self.OnSwitchMoudleUnlock, self)
end

-- Original source @BattlePassServer.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:OnDestroyServer]
BattlePassServer.OnDestroyServer = function(self)
end

-- Original source @BattlePassServer.lua, lines 95-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:FetchServerData]
BattlePassServer.FetchServerData = function(self, bInBPUI)
  self:ReqBattlePassGetInfo(bInBPUI)
  self:ReqBattlePassBpCountryPrice()
  self:ReqBattlePassBpGetSeasonId()
end

-- Original source @BattlePassServer.lua, lines 104-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:OnGameFlowChangeEnter]
BattlePassServer.OnGameFlowChangeEnter = function(self, gameFlowType)
  loginfo("[BattlePassServer] OnGameFlowChangeEnter", gameFlowType)
  self.EnterFlowType = gameFlowType
  if self.EnterFlowType == EGameFlowStageType.Lobby or self.EnterFlowType == EGameFlowStageType.GameToLobby or self.EnterFlowType == EGameFlowStageType.GameToGame or Facade.GameFlowManager:CheckMainFlowSOL(self.EnterFlowType) or self.EnterFlowType == EGameFlowStageType.IntroToSafeHouse or self.EnterFlowType == EGameFlowStageType.GameToSafeHouse or self.EnterFlowType == EGameFlowStageType.LoginToSafeHouse then
    self:FetchServerData()
  end
end

-- Original source @BattlePassServer.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:OnLoadingLogin2Frontend]
BattlePassServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

-- Original source @BattlePassServer.lua, lines 129-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakeLevelCacheMap]
BattlePassServer.MakeLevelCacheMap = function(self)
  self._tLevelReward = {}
  self._tLevelConfig = {}
  for k, v in pairs(self._LevelConfig) do
    if v.SeasonID == self._iServerInfoSeasonID then
      self._tLevelConfig[v.Level] = {
        bKey = v.IsCoreReward
      }
      self._tLevelReward[v.Level] = {}
      if v.FreeReward1 ~= nil and v.FreeReward1 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.FreeReward1,
          iCount = v.FreeRewardNum1,
          eType = EBattlePassRewardType.Free,
          iIsExclusive = v.FreeSeasonExclusive1
        })
      end
      if v.FreeReward2 ~= nil and v.FreeReward2 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.FreeReward2,
          iCount = v.FreeRewardNum2,
          eType = EBattlePassRewardType.Free,
          iIsExclusive = v.FreeSeasonExclusive2
        })
      end
      if v.FreeReward3 ~= nil and v.FreeReward3 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.FreeReward3,
          iCount = v.FreeRewardNum3,
          eType = EBattlePassRewardType.Free,
          iIsExclusive = v.FreeSeasonExclusive3
        })
      end
      if v.UniversalReward1 ~= nil and v.UniversalReward1 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.UniversalReward1,
          iCount = v.UniversalRewardNum1,
          eType = EBattlePassRewardType.Pay,
          iIsExclusive = v.UniversalSeasonExclusive1
        })
      end
      if v.UniversalReward2 ~= nil and v.UniversalReward2 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.UniversalReward2,
          iCount = v.UniversalRewardNum2,
          eType = EBattlePassRewardType.Pay,
          iIsExclusive = v.UniversalSeasonExclusive2
        })
      end
      if v.SolReward1 ~= nil and v.SolReward1 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.SolReward1,
          iCount = v.SolRewardNum1,
          eType = EBattlePassRewardType.SOL,
          iReferenceValue = v.EstimatedPrice1,
          iIsExclusive = v.SolSeasonExclusive1
        })
      end
      if v.SolReward2 ~= nil and v.SolReward2 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.SolReward2,
          iCount = v.SolRewardNum2,
          eType = EBattlePassRewardType.SOL,
          iReferenceValue = v.EstimatedPrice2,
          iIsExclusive = v.SolSeasonExclusive2
        })
      end
      if v.MpReward1 ~= nil and v.MpReward1 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.MpReward1,
          iCount = v.MpRewardNum1,
          eType = EBattlePassRewardType.MP,
          iIsExclusive = v.MpSeasonExclusive1
        })
      end
      if v.MpReward2 ~= nil and v.MpReward2 ~= 0 then
        table.insert(self._tLevelReward[v.Level], {
          iID = v.MpReward2,
          iCount = v.MpRewardNum2,
          eType = EBattlePassRewardType.MP,
          iIsExclusive = v.MpSeasonExclusive2
        })
      end
    end
  end
end

-- Original source @BattlePassServer.lua, lines 219-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakePositionLevelCache]
BattlePassServer.MakePositionLevelCache = function(self)
  self._tMainPositionLevel = {}
  self._tMainLevelPosition = {}
  self._iMainRewardCount = 0
  local iMaxLevel = self:GetMaxRewardLevel()
  local iPosition = 1
  for iLevel = 1, iMaxLevel do
    local tRewardItem = self._tLevelReward[iLevel]
    local iCount = 0
    for _, tReward in pairs(tRewardItem) do
      if self:IsRewardMainShow(tReward) then
        iCount = iCount + 1
      end
    end
    if 0 < iCount then
      self._tMainPositionLevel[iPosition] = iLevel
      self._tMainLevelPosition[iLevel] = iPosition
      iPosition = iPosition + 1
      self._iMainRewardCount = self._iMainRewardCount + 1
    end
  end
end

-- Original source @BattlePassServer.lua, lines 249-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakeRewardCache]
BattlePassServer.MakeRewardCache = function(self)
  local tRewardTable = {
    EBattlePassRewardType.Pay,
    EBattlePassRewardType.SOL,
    EBattlePassRewardType.MP,
    EBattlePassRewardType.Free
  }
  for _, eType in pairs(tRewardTable) do
    local tReward, tRewardIDSorted = self:MakeRewardSortedTable(eType)
    if tReward ~= nil and tRewardIDSorted ~= nil then
      self._tRewardTypeSorted[eType] = {tReward = tReward, tRewardIDSort = tRewardIDSorted}
    end
  end
  self._tRewardPosSubUI = {}
  local iRewardSubUIPos = 1
  local bFirstTitle = true
  local tLastPos
  for _, eType in pairs(tRewardTable) do
    self._tRewardPosSubUI[iRewardSubUIPos] = {
      key = eType,
      bTitle = true,
      bTitleFirst = bFirstTitle,
      tReward = {},
      bRewardFirst = false,
      bLastPos = false
    }
    tLastPos = self._tRewardPosSubUI[iRewardSubUIPos]
    bFirstTitle = false
    iRewardSubUIPos = iRewardSubUIPos + 1
    local tReward, tRewardIDSort = self._tRewardTypeSorted[eType].tReward, self._tRewardTypeSorted[eType].tRewardIDSort
    local iRewardCount = 0
    local tRewardSingleUI = {}
    local bFirstReward = true
    for _, tRewardIDSortSingle in pairs(tRewardIDSort) do
      local tVal = tReward[tRewardIDSortSingle.id]
      iRewardCount = iRewardCount + 1
      tRewardSingleUI[iRewardCount] = {
        id = tRewardIDSortSingle.id,
        tVal = tVal
      }
      if iRewardCount == 3 then
        local tRewardSingleUICopy = {}
        for k, v in pairs(tRewardSingleUI) do
          tRewardSingleUICopy[k] = v
        end
        self._tRewardPosSubUI[iRewardSubUIPos] = {
          key = eType,
          bTitle = false,
          bTitleFirst = false,
          tReward = tRewardSingleUICopy,
          bRewardFirst = bFirstReward,
          bLastPos = false
        }
        tLastPos = self._tRewardPosSubUI[iRewardSubUIPos]
        bFirstReward = false
        iRewardCount = 0
        tRewardSingleUI = {}
        iRewardSubUIPos = iRewardSubUIPos + 1
      end
    end
    if 0 < iRewardCount then
      local tRewardSingleUICopy = {}
      for k, v in pairs(tRewardSingleUI) do
        tRewardSingleUICopy[k] = v
      end
      self._tRewardPosSubUI[iRewardSubUIPos] = {
        key = eType,
        bTitle = false,
        bTitleFirst = false,
        tReward = tRewardSingleUICopy,
        bRewardFirst = bFirstReward,
        bLastPos = false
      }
      tLastPos = self._tRewardPosSubUI[iRewardSubUIPos]
      iRewardCount = 0
      tRewardSingleUI = {}
      iRewardSubUIPos = iRewardSubUIPos + 1
    end
  end
  self._iRewardPosCount = iRewardSubUIPos - 1
  if tLastPos then
    tLastPos.bLastPos = true
  end
end

-- Original source @BattlePassServer.lua, lines 343-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakeMainRewardCache]
BattlePassServer.MakeMainRewardCache = function(self)
  self._BPMainReward = Facade.TableManager:GetTable("BPMainReward")
  if self._BPMainReward == nil then
    logerror("[BattlePassServer] MakeMainRewardCache BPMainReward is nil")
    return
  end

  local function fProcessItem(RewardTableList, tItem, Type)
    if tItem == nil or RewardTableList == nil then
      logerror("[BattlePassServer] MakeMainRewardCache fProcessItem tItem or RewardTable is nil")
      return
    end
    local RewardTable = string.split(tItem, ";")
    if RewardTable == nil or #RewardTable < 2 then
      logerror("[BattlePassServer] MakeMainRewardCache fProcessItem RewardTable is nil or length less than 2")
      return
    end
    local ID = tonumber(RewardTable[1])
    local Num = tonumber(RewardTable[2])
    table.insert(RewardTableList, {
      ItemID = ID,
      Num = Num,
      Type = Type
    })
  end

  self._tUnlockMainRewardCache = {}
  for Index, Value in pairs(self._BPMainReward) do
    self._tUnlockMainRewardCache[Value.GoodsType] = {}
    if not string.isempty(Value.MajorItem) then
      fProcessItem(self._tUnlockMainRewardCache[Value.GoodsType], Value.MajorItem, 1)
    end
    for i = 1, 10 do
      local txt = Value["CommonItem" .. i]
      if not string.isempty(txt) then
        fProcessItem(self._tUnlockMainRewardCache[Value.GoodsType], txt, 0)
      end
    end
  end
end

-- Original source @BattlePassServer.lua, lines 384-395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakeMainRewardBgResourcesCache]
BattlePassServer.MakeMainRewardBgResourcesCache = function(self)
  self._BPMainReward = Facade.TableManager:GetTable("BPMainReward")
  if self._BPMainReward == nil then
    logerror("[BattlePassServer] MakeMainRewardCache BPMainReward is nil")
    return
  end
  self._tUnlockMainRewardBgResourcesCache = {}
  for Index, Value in pairs(self._BPMainReward) do
    self._tUnlockMainRewardBgResourcesCache[Value.GoodsType] = Value.BgResources
  end
end

-- Original source @BattlePassServer.lua, lines 397-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakeMainUpgradeRewardCache]
BattlePassServer.MakeMainUpgradeRewardCache = function(self, Type)
  local LuxuryList = {}
  for Index, Value in pairs(self._tUnlockMainRewardCache[1]) do
    LuxuryList[Index] = Value
  end

  local function fMakeUpgradeList(OriginList, ExistList, UpgradeList)
    for _, Value in pairs(OriginList) do
      local ExistItem, ExistIndex
      for Index, ExistValue in pairs(ExistList) do
        if ExistValue.ItemID == Value.ItemID then
          ExistItem = ExistValue
          ExistIndex = Index
          break
        end
      end
      if ExistItem ~= nil then
        local Num = Value.Num - ExistItem.Num
        if 0 < Num then
          table.insert(UpgradeList, {
            ItemID = Value.ItemID,
            Num = Num,
            Type = Value.Type
          })
        end
        table.remove(ExistList, ExistIndex)
      else
        table.insert(UpgradeList, {
          ItemID = Value.ItemID,
          Num = Value.Num,
          Type = Value.Type
        })
      end
    end
  end

  if Type == BattlePassType.BATTLE_PASS_TYPE_MP then
    local MPList = {}
    for Index, Value in pairs(self._tUnlockMainRewardCache[3]) do
      MPList[Index] = Value
    end
    self._tUnlockMainRewardMPUpgradeCache = {}
    fMakeUpgradeList(LuxuryList, MPList, self._tUnlockMainRewardMPUpgradeCache)
    return
  end
  if Type == BattlePassType.BATTLE_PASS_TYPE_SOL then
    local SOLList = {}
    for Index, Value in pairs(self._tUnlockMainRewardCache[2]) do
      SOLList[Index] = Value
    end
    self._tUnlockMainRewardSOLUpgradeCache = {}
    fMakeUpgradeList(LuxuryList, SOLList, self._tUnlockMainRewardSOLUpgradeCache)
    return
  end
end

-- Original source @BattlePassServer.lua, lines 459-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakeRewardTipsCache]
BattlePassServer.MakeRewardTipsCache = function(self)
  self._BPRewardTips = Facade.TableManager:GetTable("BPRewardTips")
  if self._BPRewardTips == nil then
    logerror("[BattlePassServer] MakeMainRewardCache BPRewardTips is nil")
    return
  end
  local BPRewardTipsCopy = {}
  for k, v in pairs(self._BPRewardTips) do
    table.insert(BPRewardTipsCopy, v)
  end
  table.sort(BPRewardTipsCopy, function(a, b)
    return a.SortIndex < b.SortIndex
  end)

  local function fProcessItem(RewardTableList, tItem)
    if tItem == nil or RewardTableList == nil then
      logerror("[BattlePassServer] MakeRewardTipsCache fProcessItem tItem or RewardTable is nil")
      return
    end
    local RewardTable = string.split(tItem, ";")
    if RewardTable == nil or #RewardTable < 2 then
      logerror("[BattlePassServer] MakeRewardTipsCache fProcessItem RewardTable is nil or length less than 2")
      return
    end
    local Num = tonumber(RewardTable[2])
    table.insert(RewardTableList, {
      Num = Num,
      Type = RewardTable[1]
    })
  end

  self._tUnlockRewardTipsCache = {}
  self._tUnlockRewardTipsTitleCache = {}
  for Index, Value in pairs(BPRewardTipsCopy) do
    if self._tUnlockRewardTipsTitleCache[Value.Gear] == nil then
      self._tUnlockRewardTipsTitleCache[Value.Gear] = {}
    end
    if self._tUnlockRewardTipsCache[Value.Gear] == nil then
      self._tUnlockRewardTipsCache[Value.Gear] = {}
    end
    table.insert(self._tUnlockRewardTipsTitleCache[Value.Gear], Value.TypeName)
    local TextList = {}
    for i = 1, 20 do
      local txt = Value["Text" .. i]
      if not string.isempty(txt) then
        fProcessItem(TextList, txt)
      end
    end
    table.insert(self._tUnlockRewardTipsCache[Value.Gear], TextList)
  end
end

-- Original source @BattlePassServer.lua, lines 514-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetRewardSortedTable]
BattlePassServer.GetRewardSortedTable = function(self, eRewardType)
  if not self:IsServerDataInfoInit() then
    return {}, {}
  end
  return self._tRewardTypeSorted[eRewardType].tReward, self._tRewardTypeSorted[eRewardType].tRewardIDSort
end

-- Original source @BattlePassServer.lua, lines 521-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsRewardMainShow]
BattlePassServer.IsRewardMainShow = function(self, tRewardItem)
  local eBuyType = Server.BattlePassServer:GetPayType()
  if eBuyType == BattlePassType.BATTLE_PASS_TYPE_MP and tRewardItem.eType == EBattlePassRewardType.SOL then
    return false
  end
  if eBuyType == BattlePassType.BATTLE_PASS_TYPE_SOL and tRewardItem.eType == EBattlePassRewardType.MP then
    return false
  end
  return true
end

-- Original source @BattlePassServer.lua, lines 538-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetCurrMainRewardCount]
BattlePassServer.GetCurrMainRewardCount = function(self)
  return self._iMainRewardCount
end

-- Original source @BattlePassServer.lua, lines 542-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMainRewardBgResources]
BattlePassServer.GetMainRewardBgResources = function(self, Type)
  if self._tUnlockMainRewardBgResourcesCache == nil then
    self:MakeMainRewardBgResourcesCache()
  end
  local TypeIndex = 0
  if Type == BattlePassType.BATTLE_PASS_TYPE_UNIVERSAL then
    TypeIndex = 1
  elseif Type == BattlePassType.BATTLE_PASS_TYPE_SOL then
    TypeIndex = 2
  elseif Type == BattlePassType.BATTLE_PASS_TYPE_MP then
    TypeIndex = 3
  end
  local bgRes = self._tUnlockMainRewardBgResourcesCache[TypeIndex]
  if string.isempty(bgRes) then
    bgRes = "Texture2D'/Game/Commerical/BusinessFiller/BattlePass/BattlePass_SP_09_Olymp_du.BattlePass_SP_09_Olymp_du'"
  end
  return bgRes
end

-- Original source @BattlePassServer.lua, lines 563-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:OnSwitchMoudleUnlock]
BattlePassServer.OnSwitchMoudleUnlock = function(self, moduleId, isUnlock)
  if moduleId == SwitchModuleID.ModuleBattlePass then
    loginfo("[BattlePassServer] OnSwitchMoudleUnlock Update")
    if isUnlock == true then
      loginfo("[BattlePassServer] OnSwitchMoudleUnlock UnLock")
      self:FetchServerData()
    end
  end
end

-- Original source @BattlePassServer.lua, lines 577-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsServerDataInfoInit]
BattlePassServer.IsServerDataInfoInit = function(self)
  return self._bBattlePassInit
end

-- Original source @BattlePassServer.lua, lines 582-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:SaveBPServerInfo]
BattlePassServer.SaveBPServerInfo = function(self, info)
  if self._tBattlePassInfo ~= nil and self._tBattlePassInfo.main_line ~= nil then
    self._old_level_info = self._tBattlePassInfo.main_line.level_info
  elseif info and info.main_line then
    self._old_level_info = info.main_line.level_info
  end
  self._tBattlePassInfo = info

  local function compareArchive(a, b)
    return a.archive_id < b.archive_id
  end

  table.sort(self._tBattlePassInfo.archives, compareArchive)
  for index, tArchive in ipairs(self._tBattlePassInfo.archives) do
    local function compareClue(a, b)
      return a.clue_id < b.clue_id
    end
    
    table.sort(tArchive.clues, compareClue)
  end
  local iOldSeasonID = self._iServerInfoSeasonID
  self._iServerInfoSeasonID = info.season_info.season_id
  local eOldPayType = self._eServerInfoPayType
  self._eServerInfoPayType = info.type
  if iOldSeasonID ~= self._iServerInfoSeasonID then
    self:MakeLevelCacheMap()
    self:MakePositionLevelCache()
    self:MakeRewardCache()
  end
  if eOldPayType ~= self._eServerInfoPayType then
    self:MakePositionLevelCache()
  end
  self._bBattlePassInit = true
  self.Events.evtBattlePassInfoUpdate:Invoke()
end

-- Original source @BattlePassServer.lua, lines 635-656.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:SaveBPServerCountryPriceInfo]
BattlePassServer.SaveBPServerCountryPriceInfo = function(self, info)
  self._tBattlePassBpCountryPrice = info
end

-- Original source @BattlePassServer.lua, lines 659-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassGetInfo]
BattlePassServer.ReqBattlePassGetInfo = function(self, bInBPUI)
  local function fOnBattlePassGetInfoRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassGetInfo res.result:" .. tostring(res.result))
      
      return
    end
    self:SaveBPServerInfo(res.info)
  end

  local req = pb.CSBattlePassGetInfoReq:New()
  if bInBPUI then
    req.get_info_type = BattlePassInfoGetType.BATTLE_PASS_GET_TYPE_MAINPAGE
  else
    if not Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleBattlePass) then
      loginfo("[BattlePassServer] ReqBattlePassGetInfo BattlePass not Unlock")
      return
    end
    req.get_info_type = BattlePassInfoGetType.BATTLE_PASS_GET_TYPE_LOGIN
  end
  req:Request(fOnBattlePassGetInfoRes, {bEnableHighFrequency = true})
end

-- Original source @BattlePassServer.lua, lines 685-699.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassBpCountryPrice]
BattlePassServer.ReqBattlePassBpCountryPrice = function(self)
  local function fOnBattlePassBpCountryPriceRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassBpCountryPrice res.result:" .. tostring(res.result))
      
      return
    end
    self:SaveBPServerCountryPriceInfo(res)
  end

  local req = pb.CSBattlePassBpCountryPriceReq:New()
  req:Request(fOnBattlePassBpCountryPriceRes, {bEnableHighFrequency = true})
end

-- Original source @BattlePassServer.lua, lines 701-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassBuy]
BattlePassServer.ReqBattlePassBuy = function(self, eType, iNeedBindCurrency, iNeedCurrency)
  local function fOnBattlePassBuyRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassBuy res.result:" .. tostring(res.result))
      
      return
    end
    self.Events.evtBattlePassCloseUnlock:Invoke()
    local tOldLevelInfo = self._tBattlePassInfo.main_line.level_info
    local eOldType = self._tBattlePassInfo.type
    self:SaveBPServerInfo(res.info)
    self.Events.evtBattlePassUnlock:Invoke(eType, tOldLevelInfo.curr_level, eOldType)
    self:BattlePassInfoChangeSettleByLevelInfo(tOldLevelInfo, self._tBattlePassInfo.main_line.level_info)
  end

  local req = pb.CSBattlePassBuyReq:New()
  req.buy_type = eType
  req.binded_delta_coin = iNeedBindCurrency
  req.unbinded_delta_coin = iNeedCurrency
  req:Request(fOnBattlePassBuyRes)
end

-- Original source @BattlePassServer.lua, lines 736-774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassBuyLevel]
BattlePassServer.ReqBattlePassBuyLevel = function(self, iLevel, iBindCurrency, iCurrency)
  local iOldLevel = self:GetLevel()
  local iMaxLevel = self:GetMaxRewardLevel()
  local bAddCircle = false

  local function fOnBattlePassBuyLevelRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassBuyLevel res.result:" .. tostring(res.result))
      return
    end
    self.Events.evtBattlePassCloseBuyLevel:Invoke()
    self:BattlePassInfoChangeSettle(res.info)
    self:SaveBPServerInfo(res.info)
    local iNewLevel = self:GetLevel()
    if iOldLevel < iMaxLevel and iNewLevel >= iMaxLevel then
      bAddCircle = true
    end
    self.Events.evtBattlePassBuyLevelSuccessful:Invoke(res, bAddCircle)
  end

  local req = pb.CSBattlePassBuyLevelReq:New()
  req.level = iLevel
  req.binded_delta_coin = iBindCurrency
  req.unbinded_delta_coin = iCurrency
  req:Request(fOnBattlePassBuyLevelRes)
end

-- Original source @BattlePassServer.lua, lines 776-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassBuyPack]
BattlePassServer.ReqBattlePassBuyPack = function(self, iPackID, iNeedBindCurrency, iNeedCurrency)
  local function fOnBattlePassBuyPackRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassBuyPack res.result:" .. tostring(res.result))
      
      return
    end
    self:BattlePassInfoChangeSettle(res.info)
    self:SaveBPServerInfo(res.info)
    self.Events.evtBattlePassCloseSpecialGift:Invoke()
    self.Events.evtBattlePassCloseBuyLevel:Invoke()
  end

  local req = pb.CSBattlePassBuyPackReq:New()
  req.pack_id = iPackID
  req.binded_delta_coin = iNeedBindCurrency
  req.unbinded_delta_coin = iNeedCurrency
  req:Request(fOnBattlePassBuyPackRes)
end

-- Original source @BattlePassServer.lua, lines 803-825.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassBuyClue]
BattlePassServer.ReqBattlePassBuyClue = function(self, iArchiveID, iClueID, iNeedBindCurrency, iNeedCurrency)
  local function fOnBattlePassBuyClueRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassBuyClue res.result:" .. tostring(res.result))
      
      return
    end
    self.Events.evtBattlePassCloseBuyClue:Invoke()
    self:SaveBPServerInfo(res.info)
  end

  local req = pb.CSBattlePassBuyClueReq:New()
  req.archive_id = iArchiveID
  req.clue_id = iClueID
  req.binded_delta_coin = iNeedBindCurrency
  req.unbinded_delta_coin = iNeedCurrency
  req:Request(fOnBattlePassBuyClueRes)
end

-- Original source @BattlePassServer.lua, lines 827-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassReceiveClueReward]
BattlePassServer.ReqBattlePassReceiveClueReward = function(self, iArchiveID, iClueID)
  local function fOnBattlePassReceiveClueRewardRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassReceiveClueReward res.result:" .. tostring(res.result))
      
      return
    end
    local eClueStatusBefore = self:GetClueStatus(iArchiveID, iClueID)
    self:SaveBPServerInfo(res.info)
    self.Events.evtBattlePassClueReceiveSuccessful:Invoke(iClueID, eClueStatusBefore)
  end

  local req = pb.CSBattlePassReceiveClueRewardReq:New()
  req.archive_id = iArchiveID
  req.clue_id = iClueID
  req:Request(fOnBattlePassReceiveClueRewardRes)
end

-- Original source @BattlePassServer.lua, lines 851-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassReceiveArchiveReward]
BattlePassServer.ReqBattlePassReceiveArchiveReward = function(self, iArchiveID)
  local tClueReceive = {}
  tClueReceive = self:GetArchiveCanReceiveClueStatus(iArchiveID)

  local function fOnBattlePassReceiveArchiveRewardRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassReceiveArchiveReward res.result:" .. tostring(res.result))
      return
    end
    self:SaveBPServerInfo(res.info)
    self.Events.evtBattlePassArchiveReceiveSuccessful:Invoke(tClueReceive)
  end

  local req = pb.CSBattlePassReceiveArchiveRewardReq:New()
  req.archive_id = iArchiveID
  req:Request(fOnBattlePassReceiveArchiveRewardRes)
end

-- Original source @BattlePassServer.lua, lines 877-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ReqBattlePassBpGetSeasonId]
BattlePassServer.ReqBattlePassBpGetSeasonId = function(self)
  local function fOnBattlePassBpGetSeasonIdRes(res)
    if res.result ~= 0 then
      logerror("[BattlePassServer] ReqBattlePassBpGetSeasonId res.result:" .. tostring(res.result))
      
      return
    end
    self._iSeasonID = res.season_id
  end

  local req = pb.CSBattlePassBpGetSeasonIdReq:New()
  req:Request(fOnBattlePassBpGetSeasonIdRes)
end

-- Original source @BattlePassServer.lua, lines 891-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:OnCSBattlePassLevelUpNtf]
BattlePassServer.OnCSBattlePassLevelUpNtf = function(self, ntf)
  if ntf.new_info == nil then
    return
  end
  if self._tBattlePassInfo == nil then
    return
  end
  self:SaveBPServerInfo(ntf.new_info)
  if self._tBattlePassInfo.main_line == nil then
    return
  end
  self._tBattlePassInfo.main_line.level_info = ntf.new_level
  if not Facade.GameFlowManager:CheckIsInFrontEnd() then
    self._tSettleInfoCacheInFront = {
      prev_level = ntf.prev_level,
      new_level = ntf.new_level
    }
  else
    self:BattlePassInfoChangeSettleByLevelInfo(ntf.prev_level, ntf.new_level)
  end
end

-- Original source @BattlePassServer.lua, lines 929-958.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:OnCSBattlePassOverseaDirectBuyNtf]
BattlePassServer.OnCSBattlePassOverseaDirectBuyNtf = function(self, ntf)
  if ntf.buy_type == nil or ntf.info == nil then
    return
  end
  if self._tBattlePassInfo == nil then
    return
  end
  local tOldLevelInfo = self._tBattlePassInfo.main_line.level_info
  local eOldType = self._tBattlePassInfo.type
  self:SaveBPServerInfo(ntf.info)
  loginfo("[BattlePassServer] OnCSBattlePassOverseaDirectBuyNtf action:" .. tostring(ntf.action) .. " buy_type:" .. tostring(ntf.buy_type) .. " old_type:" .. tostring(eOldType))
  if ntf.action == BattlePassAction.BuyBpType then
    loginfo("[BattlePassServer] OnCSBattlePassOverseaDirectBuyNtf BuyBpType")
    self.Events.evtBattlePassUnlock:Invoke(ntf.buy_type, tOldLevelInfo.curr_level, eOldType)
  end
  self:BattlePassInfoChangeSettleByLevelInfo(tOldLevelInfo, self._tBattlePassInfo.main_line.level_info)
end

-- Original source @BattlePassServer.lua, lines 962-965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSeasonConf]
BattlePassServer.GetSeasonConf = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  return tConfig
end

-- Original source @BattlePassServer.lua, lines 967-975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMainRewardCount]
BattlePassServer.GetMainRewardCount = function(self)
  local iCount = 0
  for k, v in pairs(self._tLevelReward) do
    iCount = iCount + 1
  end
  return iCount
end

-- Original source @BattlePassServer.lua, lines 978-990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMaxRewardLevel]
BattlePassServer.GetMaxRewardLevel = function(self)
  local iMax = 0
  for k, v in pairs(self._tLevelReward) do
    if k > iMax then
      iMax = k
    end
  end
  return iMax
end

-- Original source @BattlePassServer.lua, lines 993-1003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetCurrMaxRewardLevel]
BattlePassServer.GetCurrMaxRewardLevel = function(self)
  local iMax = 0
  for pos, level in pairs(self._tMainPositionLevel) do
    if level > iMax then
      iMax = level
    end
  end
  return iMax
end

-- Original source @BattlePassServer.lua, lines 1007-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetConfigByLevel]
BattlePassServer.GetConfigByLevel = function(self, iLevel)
  if iLevel == nil then
    logerror("[BattlePassServer] iLevel nil")
    return {}
  end
  if self._tLevelConfig[iLevel] == nil then
    return {}
  end
  return self._tLevelConfig[iLevel]
end

-- Original source @BattlePassServer.lua, lines 1021-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsRewardIDExist]
BattlePassServer.IsRewardIDExist = function(self, iRewardID)
  for iLevel, tReward in pairs(self._tLevelReward) do
    if tReward ~= nil then
      for _, tRewardSingle in pairs(tReward) do
        if iRewardID == tRewardSingle.iID then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @BattlePassServer.lua, lines 1038-1044.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetRewardByLevel]
BattlePassServer.GetRewardByLevel = function(self, iLevel)
  if self._tLevelReward[iLevel] == nil then
    return {}
  end
  return self._tLevelReward[iLevel]
end

-- Original source @BattlePassServer.lua, lines 1047-1093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetCircleReward]
BattlePassServer.GetCircleReward = function(self)
  local tReward = {}
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return {}
  end
  local eBuyType = self:GetPayType()
  if tConfig.FreeCycleReward > 0 and 0 < tConfig.FreeCycleRewardNum then
    table.insert(tReward, {
      iID = tConfig.FreeCycleReward,
      iCount = tConfig.FreeCycleRewardNum,
      eType = EBattlePassRewardType.Free
    })
  end
  if 0 < tConfig.UniversalCycleReward and 0 < tConfig.UniversalCycleRewardNum then
    table.insert(tReward, {
      iID = tConfig.UniversalCycleReward,
      iCount = tConfig.UniversalCycleRewardNum,
      eType = EBattlePassRewardType.Pay
    })
  end
  if 0 < tConfig.SolCycleReward and 0 < tConfig.SolCycleRewardNum then
    table.insert(tReward, {
      iID = tConfig.SolCycleReward,
      iCount = tConfig.SolCycleRewardNum,
      eType = EBattlePassRewardType.SOL
    })
  end
  if 0 < tConfig.MpCycleReward and 0 < tConfig.MpCycleRewardNum then
    table.insert(tReward, {
      iID = tConfig.MpCycleReward,
      iCount = tConfig.MpCycleRewardNum,
      eType = EBattlePassRewardType.MP
    })
  end
  return tReward
end

-- Original source @BattlePassServer.lua, lines 1096-1104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetCycleStartLevel]
BattlePassServer.GetCycleStartLevel = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 1
  end
  return tConfig.CycleStartLevel
end

-- Original source @BattlePassServer.lua, lines 1107-1115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetLevelPerCycle]
BattlePassServer.GetLevelPerCycle = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 1
  end
  return tConfig.LevelsPerCycle
end

-- Original source @BattlePassServer.lua, lines 1129-1156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetNextKeyRewardLevel]
BattlePassServer.GetNextKeyRewardLevel = function(self, iLevel)
  local iCurrLevel = self:GetLevel()
  local iMaxLevel = self:GetMaxRewardLevel()

  local function fMax(a, b)
    if b < a then
      return a
    else
      return b
    end
  end

  local iBeginLevel = fMax(iCurrLevel, iLevel)
  for iLevelIndex = iBeginLevel + 1, iMaxLevel do
    local bExist = self:GetPositionByRewardLevel(iLevelIndex)
    if bExist then
      local tLevelReward = self:GetConfigByLevel(iLevelIndex)
      if tLevelReward and tLevelReward.bKey == 1 then
        return iLevelIndex
      end
    end
  end
  return 0
end

-- Original source @BattlePassServer.lua, lines 1170-1275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetRewardSummary]
BattlePassServer.GetRewardSummary = function(self, iLevelA, iLevelB, tPayType, bExtra)
  if iLevelA == nil or iLevelB == nil then
    logerror("[BattlePassServer] param nil")
    return
  end
  local tRewardSummary = {}

  function min(a, b)
    if a < b then
      return a
    else
      return b
    end
  end

  local iMaxLevel = self:GetMaxRewardLevel()
  local iCalculateLevel = min(iMaxLevel, iLevelB)

  function SummaryReward(tReward, iLevel)
    if tReward ~= nil then
      local bMeet = false
      if tPayType == nil then
        bMeet = true
      else
        for key, _ in pairs(tPayType) do
          if key == tReward.eType then
            bMeet = true
          end
        end
      end
      if bMeet then
        local tRewardSaved = tRewardSummary[tReward.iID]
        if tRewardSaved == nil then
          if bExtra then
            tRewardSummary[tReward.iID] = {
              iCount = tReward.iCount,
              iLevel = iLevel
            }
            if tReward.iCount > 1 then
              tRewardSummary[tReward.iID].iLevel = -1
            end
            if tReward.iIsExclusive == 1 then
              tRewardSummary[tReward.iID].bExclusive = true
            end
            if tReward.iReferenceValue and tReward.iReferenceValue > 0 and tRewardSummary[tReward.iID].iReferenceValue == nil then
              tRewardSummary[tReward.iID].iReferenceValue = tReward.iReferenceValue
            end
          else
            tRewardSummary[tReward.iID] = tReward.iCount
          end
        elseif bExtra then
          tRewardSummary[tReward.iID].iCount = tReward.iCount + tRewardSummary[tReward.iID].iCount
          tRewardSummary[tReward.iID].iLevel = -1
          if tReward.iIsExclusive == 1 then
            tRewardSummary[tReward.iID].bExclusive = true
          end
          if tReward.iReferenceValue and tReward.iReferenceValue > 0 and tRewardSummary[tReward.iID].iReferenceValue == nil then
            tRewardSummary[tReward.iID].iReferenceValue = tReward.iReferenceValue
          end
        else
          tRewardSummary[tReward.iID] = tReward.iCount + tRewardSummary[tReward.iID]
        end
      end
    end
  end

  for iLevel = iLevelA, iCalculateLevel do
    local tLevelReward = self:GetRewardByLevel(iLevel)
    if tLevelReward ~= nil then
      for _, tReward in pairs(tLevelReward) do
        SummaryReward(tReward, iLevel)
      end
    end
  end
  return tRewardSummary
end

-- Original source @BattlePassServer.lua, lines 1278-1285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetLevelPrice]
BattlePassServer.GetLevelPrice = function(self)
  if self._tBattlePassBpCountryPrice == nil then
    logerror("_tBattlePassBpCountryPrice nil")
    return 0, 0
  end
  return self._tBattlePassBpCountryPrice.level_price, self._tBattlePassBpCountryPrice.level_original_price
end

-- Original source @BattlePassServer.lua, lines 1288-1296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetWeekExprLimit]
BattlePassServer.GetWeekExprLimit = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 0
  end
  return tConfig.WeekExprLimit
end

-- Original source @BattlePassServer.lua, lines 1299-1307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPackConfigByID]
BattlePassServer.GetPackConfigByID = function(self, iPackID)
  for k, v in pairs(self._PackConfig) do
    if v.ID == iPackID then
      return v
    end
  end
  return nil
end

-- Original source @BattlePassServer.lua, lines 1311-1318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPackPrice]
BattlePassServer.GetPackPrice = function(self, iPackID)
  if self._tBattlePassBpCountryPrice == nil then
    logerror("_tBattlePassBpCountryPrice nil")
    return 0
  end
  return self._tBattlePassBpCountryPrice.pack_price, self._tBattlePassBpCountryPrice.pack_original_price
end

-- Original source @BattlePassServer.lua, lines 1320-1335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUnlockValueRate]
BattlePassServer.GetUnlockValueRate = function(self, Type)
  if self._tBattlePassBpCountryPrice == nil then
    logerror("_tBattlePassBpCountryPrice nil")
    return 0
  end
  if Type == BattlePassType.BATTLE_PASS_TYPE_SOL then
    return self._tBattlePassBpCountryPrice.sol_value_rate
  elseif Type == BattlePassType.BATTLE_PASS_TYPE_MP then
    return self._tBattlePassBpCountryPrice.mp_value_rate
  elseif Type == BattlePassType.BATTLE_PASS_TYPE_UNIVERSAL then
    return self._tBattlePassBpCountryPrice.universal_value_rate
  end
  return 100
end

-- Original source @BattlePassServer.lua, lines 1338-1346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetExpPerLevel]
BattlePassServer.GetExpPerLevel = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 0
  end
  return tConfig.LevelExpr
end

-- Original source @BattlePassServer.lua, lines 1349-1363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetBPPrice]
BattlePassServer.GetBPPrice = function(self, eBPType)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 0
  end
  if eBPType == BattlePassType.BATTLE_PASS_TYPE_BASE then
    return tConfig.BasePrice
  elseif eBPType == BattlePassType.BATTLE_PASS_TYPE_ADVANCE then
    return tConfig.AdvancedPrice
  else
    return -1
  end
end

-- Original source @BattlePassServer.lua, lines 1366-1374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetCluePrice]
BattlePassServer.GetCluePrice = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 0
  end
  return tConfig.CluePrice
end

-- Original source @BattlePassServer.lua, lines 1378-1421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetBPUnlockReward]
BattlePassServer.GetBPUnlockReward = function(self, eBPType)
  local tReward = {}
  local iCount = 0
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 0
  end
  if eBPType == BattlePassType.BATTLE_PASS_TYPE_BASE then
    if 0 < tConfig.BaseReward1 then
      table.insert(tReward, {
        iID = tConfig.BaseReward1,
        iCount = tConfig.BaseRewardNum1
      })
      iCount = iCount + 1
    end
    if 0 < tConfig.BaseReward2 then
      table.insert(tReward, {
        iID = tConfig.BaseReward2,
        iCount = tConfig.BaseRewardNum2
      })
      iCount = iCount + 1
    end
  elseif eBPType == BattlePassType.BATTLE_PASS_TYPE_ADVANCE then
    if 0 < tConfig.AdvancedReward1 then
      table.insert(tReward, {
        iID = tConfig.AdvancedReward1,
        iCount = tConfig.AdvancedRewardNum1
      })
      iCount = iCount + 1
    end
    if 0 < tConfig.AdvancedReward2 then
      table.insert(tReward, {
        iID = tConfig.AdvancedReward2,
        iCount = tConfig.AdvancedRewardNum2
      })
      iCount = iCount + 1
    end
  end
  return tReward, iCount
end

-- Original source @BattlePassServer.lua, lines 1424-1432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUnlockAdvancedLevel]
BattlePassServer.GetUnlockAdvancedLevel = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 0
  end
  return tConfig.AdvancedLevel
end

-- Original source @BattlePassServer.lua, lines 1435-1437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetLevelIconPath]
BattlePassServer.GetLevelIconPath = function(self)
  return self:GetGiftLevelCountIconPath()
end

-- Original source @BattlePassServer.lua, lines 1440-1442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetAdvanceBPRewardCountIconPath]
BattlePassServer.GetAdvanceBPRewardCountIconPath = function(self)
  return self:GetGiftRewardCountIconPath()
end

-- Original source @BattlePassServer.lua, lines 1445-1447.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveConfigByID]
BattlePassServer.GetArchiveConfigByID = function(self, iArchiveID)
  return self._ArchiveConfig[iArchiveID]
end

-- Original source @BattlePassServer.lua, lines 1450-1452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetClueConfig]
BattlePassServer.GetClueConfig = function(self, iClueID)
  return self._ClueConfig[iClueID]
end

-- Original source @BattlePassServer.lua, lines 1455-1462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveIDByClueID]
BattlePassServer.GetArchiveIDByClueID = function(self, iClueID)
  local tConfig = self._ClueConfig[iClueID]
  if tConfig == nil then
    return -1
  end
  return tConfig.ArchiveID
end

-- Original source @BattlePassServer.lua, lines 1466-1498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetClueReward]
BattlePassServer.GetClueReward = function(self, iClueID, bPay)
  local tConfig = self._ClueConfig[iClueID]
  if tConfig == nil then
    return {}, 0
  end
  local tReward = {}
  local iCount = 0
  if (bPay == nil or not bPay) and tConfig.FreeReward1 ~= 0 then
    table.insert(tReward, {
      iID = tConfig.FreeReward1,
      iCount = tConfig.FreeRewardNum1,
      bPay = false
    })
    iCount = iCount + 1
  end
  if (bPay == nil or bPay) and tConfig.PaidReward1 ~= 0 then
    table.insert(tReward, {
      iID = tConfig.PaidReward1,
      iCount = tConfig.PaidRewardNum1,
      bPay = true
    })
    iCount = iCount + 1
  end
  return tReward, iCount
end

-- Original source @BattlePassServer.lua, lines 1502-1509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetClueTitleDetail]
BattlePassServer.GetClueTitleDetail = function(self, iClueID)
  local tConfig = self:GetClueConfig(iClueID)
  if tConfig == nil then
    return "", ""
  end
  return tConfig.ClueTitle, tConfig.ClueGoal, tConfig.ClueBrief, tConfig.ClueCover
end

-- Original source @BattlePassServer.lua, lines 1512-1519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetClueJumpID]
BattlePassServer.GetClueJumpID = function(self, iClueID)
  local tConfig = self:GetClueConfig(iClueID)
  if tConfig == nil then
    return "", ""
  end
  return tConfig.JumpId
end

-- Original source @BattlePassServer.lua, lines 1522-1525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveTitle]
BattlePassServer.GetArchiveTitle = function(self, iArchiveID)
  local tConfig = self:GetArchiveConfigByID(iArchiveID)
  return tConfig.ArchiveName
end

-- Original source @BattlePassServer.lua, lines 1528-1535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetVideoRowName]
BattlePassServer.GetVideoRowName = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return ""
  end
  return tConfig.VideoName
end

-- Original source @BattlePassServer.lua, lines 1538-1545.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSolPrice]
BattlePassServer.GetSolPrice = function(self)
  if self._tBattlePassBpCountryPrice == nil then
    logerror("_tBattlePassBpCountryPrice nil")
    return 0, 0
  end
  return self._tBattlePassBpCountryPrice.sol_price or 0, self._tBattlePassBpCountryPrice.sol_original_price or 0
end

-- Original source @BattlePassServer.lua, lines 1548-1555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMpPrice]
BattlePassServer.GetMpPrice = function(self)
  if self._tBattlePassBpCountryPrice == nil then
    logerror("_tBattlePassBpCountryPrice nil")
    return 0, 0
  end
  return self._tBattlePassBpCountryPrice.mp_price or 0, self._tBattlePassBpCountryPrice.mp_original_price or 0
end

-- Original source @BattlePassServer.lua, lines 1558-1565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUniversalPrice]
BattlePassServer.GetUniversalPrice = function(self)
  if self._tBattlePassBpCountryPrice == nil then
    logerror("_tBattlePassBpCountryPrice nil")
    return 0, 0
  end
  return self._tBattlePassBpCountryPrice.universal_price or 0, self._tBattlePassBpCountryPrice.universal_original_price or 0
end

-- Original source @BattlePassServer.lua, lines 1568-1576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMaxPlayerSeasonLevel]
BattlePassServer.GetMaxPlayerSeasonLevel = function(self)
  local tConfig = self._SeasonConfig[self._iServerInfoSeasonID]
  if tConfig == nil then
    logerror("next(self._SeasonConfig) nil")
    return 0
  end
  return math.floor(tConfig.MaxExprLimit / tConfig.LevelExpr)
end

-- Original source @BattlePassServer.lua, lines 1581-1584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetLevel]
BattlePassServer.GetLevel = function(self)
  return self._tBattlePassInfo.main_line.level_info.curr_level
end

-- Original source @BattlePassServer.lua, lines 1587-1589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetExpWeek]
BattlePassServer.GetExpWeek = function(self)
  return self._tBattlePassInfo.main_line.level_info.week_expr
end

-- Original source @BattlePassServer.lua, lines 1592-1594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetExpWeekLimit]
BattlePassServer.GetExpWeekLimit = function(self)
  return self._tBattlePassInfo.main_line.level_info.week_expr_limit
end

-- Original source @BattlePassServer.lua, lines 1597-1603.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsPaid]
BattlePassServer.IsPaid = function(self)
  if self._tBattlePassInfo.type == BattlePassType.BATTLE_PASS_TYPE_BASE then
    return false
  elseif self._tBattlePassInfo.type ~= 0 then
    return true
  end
end

-- Original source @BattlePassServer.lua, lines 1606-1608.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMaxBuyLevel]
BattlePassServer.GetMaxBuyLevel = function(self)
  return self:GetMaxPlayerSeasonLevel() - self:GetLevel()
end

-- Original source @BattlePassServer.lua, lines 1611-1614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPayType]
BattlePassServer.GetPayType = function(self)
  return self._tBattlePassInfo.type
end

-- Original source @BattlePassServer.lua, lines 1616-1618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetExp]
BattlePassServer.GetExp = function(self)
  return self._tBattlePassInfo.main_line.level_info.curr_expr, self._tBattlePassInfo.main_line.level_info.level_max_expr
end

-- Original source @BattlePassServer.lua, lines 1620-1623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetOldLeveInfo]
BattlePassServer.GetOldLeveInfo = function(self)
  return self._old_level_info
end

-- Original source @BattlePassServer.lua, lines 1626-1628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsPackValid]
BattlePassServer.IsPackValid = function(self)
  return self._tBattlePassInfo.pack.valid_time
end

-- Original source @BattlePassServer.lua, lines 1631-1639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsPackBought]
BattlePassServer.IsPackBought = function(self, iPackIDArg)
  for index, iPackID in ipairs(self._tBattlePassInfo.pack.bought_pack_list) do
    if iPackID == iPackIDArg then
      return true
    end
  end
  return false
end

-- Original source @BattlePassServer.lua, lines 1642-1652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsExpBonusValid]
BattlePassServer.IsExpBonusValid = function(self)
  if self._tBattlePassInfo == nil then
    return false
  end
  if self._tBattlePassInfo.main_line == nil then
    return false
  end
  return self._tBattlePassInfo.main_line.in_bonus_time
end

-- Original source @BattlePassServer.lua, lines 1655-1657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetExpBonusRate]
BattlePassServer.GetExpBonusRate = function(self)
  return self._tBattlePassInfo.main_line.bonus_rate * 100
end

-- Original source @BattlePassServer.lua, lines 1660-1662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSeasonStartTime]
BattlePassServer.GetSeasonStartTime = function(self)
  return self._tBattlePassInfo.season_info.start_time
end

-- Original source @BattlePassServer.lua, lines 1665-1667.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSeasonEndTime]
BattlePassServer.GetSeasonEndTime = function(self)
  return self._tBattlePassInfo.season_info.end_time
end

-- Original source @BattlePassServer.lua, lines 1670-1672.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSeasonBuyEndTime]
BattlePassServer.GetSeasonBuyEndTime = function(self)
  return self._tBattlePassInfo.season_info.svr_switch_end_time
end

-- Original source @BattlePassServer.lua, lines 1675-1680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSeasonID]
BattlePassServer.GetSeasonID = function(self)
  if self._iSeasonID then
    return self._iSeasonID
  end
  return 0
end

-- Original source @BattlePassServer.lua, lines 1683-1690.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSeasonNum]
BattlePassServer.GetSeasonNum = function(self)
  local iSeasonID = self._tBattlePassInfo.season_info.season_id
  local tConfig = self._SeasonConfig[iSeasonID]
  if tConfig == nil then
    return 0
  end
  return tConfig.Number
end

-- Original source @BattlePassServer.lua, lines 1693-1695.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPackLevel]
BattlePassServer.GetPackLevel = function(self)
  return self._tBattlePassInfo.pack.level
end

-- Original source @BattlePassServer.lua, lines 1698-1700.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPackMaxLevel]
BattlePassServer.GetPackMaxLevel = function(self)
  return self:GetMaxPlayerSeasonLevel() - self:GetPackLevel()
end

-- Original source @BattlePassServer.lua, lines 1703-1705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPackEndTime]
BattlePassServer.GetPackEndTime = function(self)
  return self._tBattlePassInfo.pack.end_time
end

-- Original source @BattlePassServer.lua, lines 1708-1715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveServerDataByID]
BattlePassServer.GetArchiveServerDataByID = function(self, iID)
  for i, tArchive in ipairs(self._tBattlePassInfo.archives) do
    if tArchive.archive_id == iID then
      return tArchive
    end
  end
  return nil
end

-- Original source @BattlePassServer.lua, lines 1718-1730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetClueServerDataByID]
BattlePassServer.GetClueServerDataByID = function(self, iArchiveID, iClueID)
  local tArchive = self:GetArchiveServerDataByID(iArchiveID)
  if tArchive == nil then
    logerror("[BattlePassServer] GetClueServerDataByID nil")
    return nil
  end
  for i, tClue in ipairs(tArchive.clues) do
    if tClue.clue_id == iClueID then
      return tClue
    end
  end
  return nil
end

-- Original source @BattlePassServer.lua, lines 1735-1765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveIDList]
BattlePassServer.GetArchiveIDList = function(self, iStatus)
  local tResult = {}
  local iCurrTimestamp = Facade.ClockManager:GetServerTimestamp()
  for index, tArchive in ipairs(self._tBattlePassInfo.archives) do
    local bFinish = false
    local iFinCount, iTotalCount = self:GetArchiveClueFinCountByTable(tArchive)
    if iFinCount == iTotalCount then
      bFinish = true
    end
    if iStatus == 0 then
      if not bFinish and iCurrTimestamp <= tArchive.end_time and iCurrTimestamp >= tArchive.start_time then
        table.insert(tResult, tArchive.archive_id)
      end
    elseif iStatus == 1 then
      if not bFinish and iCurrTimestamp < tArchive.start_time then
        table.insert(tResult, tArchive.archive_id)
      end
    elseif iStatus == 2 and bFinish then
      table.insert(tResult, tArchive.archive_id)
    end
  end
  return tResult
end

-- Original source @BattlePassServer.lua, lines 1768-1776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveInfo]
BattlePassServer.GetArchiveInfo = function(self, iArchiveID)
  for index, tArchive in ipairs(self._tBattlePassInfo.archives) do
    if tArchive.archive_id == iArchiveID then
      return tArchive
    end
  end
  return nil
end

-- Original source @BattlePassServer.lua, lines 1779-1792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetClueInfo]
BattlePassServer.GetClueInfo = function(self, iArchiveID, iClueID)
  local tArchive = self:GetArchiveInfo(iArchiveID)
  if tArchive == nil then
    return nil
  end
  for index, tClue in ipairs(tArchive.clues) do
    if tClue.clue_id == iClueID then
      return tClue
    end
  end
  return nil
end

-- Original source @BattlePassServer.lua, lines 1796-1799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveClueFinCount]
BattlePassServer.GetArchiveClueFinCount = function(self, iArchiveID)
  local tArchive = self:GetArchiveInfo(iArchiveID)
  return self:GetArchiveClueFinCountByTable(tArchive)
end

-- Original source @BattlePassServer.lua, lines 1800-1812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveClueFinCountByTable]
BattlePassServer.GetArchiveClueFinCountByTable = function(self, tArchive)
  local iTotalCount = 0
  local iFinCount = 0
  for index, tClue in ipairs(tArchive.clues) do
    iTotalCount = iTotalCount + 1
    if tClue.status ~= BattlePassClueStatus.BATTLE_PASS_CLUE_STATUS_UNFINISHED then
      iFinCount = iFinCount + 1
    end
  end
  return iFinCount, iTotalCount
end

-- Original source @BattlePassServer.lua, lines 1815-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveUnlockLeftDay]
BattlePassServer.GetArchiveUnlockLeftDay = function(self, iArchiveID)
  local iCurrTimestamp = Facade.ClockManager:GetServerTimestamp()
  local tArchive = self:GetArchiveInfo(iArchiveID)
  if tArchive == nil then
    return
  end
  local iDayLeft = 0
  if iCurrTimestamp < tArchive.start_time then
    local iLeftTime = tArchive.start_time - iCurrTimestamp
    iDayLeft = iLeftTime // 86400
  end
  return iDayLeft
end

-- Original source @BattlePassServer.lua, lines 1834-1841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsClueFinish]
BattlePassServer.IsClueFinish = function(self, iArchiveID, iClueID)
  local eStatus = self:GetClueStatus(iArchiveID, iClueID)
  if eStatus ~= BattlePassClueStatus.BATTLE_PASS_CLUE_STATUS_UNFINISHED then
    return true
  end
  return false
end

-- Original source @BattlePassServer.lua, lines 1844-1867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsClueCanReceived]
BattlePassServer.IsClueCanReceived = function(self, iArchiveID, iClueID)
  if self:IsArchiveLock(iArchiveID) then
    return false
  end
  local bOnlyPayReward = true
  local tReward, iCount = self:GetClueReward(iClueID)
  for v, tSingleReward in pairs(tReward) do
    if not tSingleReward.bPay then
      bOnlyPayReward = false
    end
  end
  local eStatus = self:GetClueStatus(iArchiveID, iClueID)
  if eStatus == BattlePassClueStatus.BATTLE_PASS_CLUE_STATUS_FINISHED and (not bOnlyPayReward or bOnlyPayReward and self:IsPaid()) or eStatus == BattlePassClueStatus.BATTLE_PASS_CLUE_STATUS_RECEIVED_FREE and self:IsPaid() then
    return true
  end
  return false
end

-- Original source @BattlePassServer.lua, lines 1871-1884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsArchiveCanReceived]
BattlePassServer.IsArchiveCanReceived = function(self, iArchiveID)
  local tArchive = self:GetArchiveInfo(iArchiveID)
  if tArchive == nil then
    return false, nil
  end
  for _, tClue in ipairs(tArchive.clues) do
    if self:IsClueCanReceived(iArchiveID, tClue.clue_id) then
      return true, tClue.clue_id
    end
  end
  return false, nil
end

-- Original source @BattlePassServer.lua, lines 1887-1902.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveCanReceiveClueStatus]
BattlePassServer.GetArchiveCanReceiveClueStatus = function(self, iArchiveID)
  local tClueReceive = {}
  local tArchive = self:GetArchiveInfo(iArchiveID)
  if tArchive == nil then
    return tClueReceive
  end
  for _, tClue in ipairs(tArchive.clues) do
    if self:IsClueCanReceived(iArchiveID, tClue.clue_id) then
      table.insert(tClueReceive, {
        iClueID = tClue.clue_id,
        eStatusBefore = self:GetClueStatus(iArchiveID, tClue.clue_id)
      })
    end
  end
  return tClueReceive
end

-- Original source @BattlePassServer.lua, lines 1906-1919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsArchiveCanReceivedExcludeClue]
BattlePassServer.IsArchiveCanReceivedExcludeClue = function(self, iArchiveID, iExlClueID)
  local tArchive = self:GetArchiveInfo(iArchiveID)
  if tArchive == nil then
    return false
  end
  for _, tClue in ipairs(tArchive.clues) do
    if tClue.clue_id ~= iExlClueID and self:IsClueCanReceived(iArchiveID, tClue.clue_id) then
      return true
    end
  end
  return false
end

-- Original source @BattlePassServer.lua, lines 1922-1934.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsBranchCanReceived]
BattlePassServer.IsBranchCanReceived = function(self)
  if not self:IsServerDataInfoInit() then
    return false
  end
  for index, tArchive in ipairs(self._tBattlePassInfo.archives) do
    if self:IsArchiveCanReceived(tArchive.archive_id) then
      return true
    end
  end
  return false
end

-- Original source @BattlePassServer.lua, lines 1938-1953.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetArchiveClueList]
BattlePassServer.GetArchiveClueList = function(self, iArchiveID)
  local tArchive = self:GetArchiveInfo(iArchiveID)
  if tArchive == nil then
    return
  end
  local tResult = {}
  local iCount = 0
  for index, tClue in ipairs(tArchive.clues) do
    table.insert(tResult, tClue.clue_id)
    iCount = iCount + 1
  end
  return tResult, iCount
end

-- Original source @BattlePassServer.lua, lines 1955-1964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsArchiveLock]
BattlePassServer.IsArchiveLock = function(self, iArchiveID)
  local tArchive = self:GetArchiveInfo(iArchiveID)
  if tArchive == nil then
    return true
  end
  local iCurrTimestamp = Facade.ClockManager:GetServerTimestamp()
  return iCurrTimestamp < tArchive.start_time
end

-- Original source @BattlePassServer.lua, lines 1966-1973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetClueStatus]
BattlePassServer.GetClueStatus = function(self, iArchiveID, iClueID)
  local tClue = self:GetClueInfo(iArchiveID, iClueID)
  if tClue == nil then
    return BattlePassClueStatus.BATTLE_PASS_CLUE_STATUS_UNFINISHED
  end
  return tClue.status
end

-- Original source @BattlePassServer.lua, lines 1977-1984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetClueProgress]
BattlePassServer.GetClueProgress = function(self, iArchiveID, iClueID)
  local tClue = self:GetClueInfo(iArchiveID, iClueID)
  if tClue == nil then
    return 0, 0
  end
  return tClue.cur_value, tClue.max_value
end

-- Original source @BattlePassServer.lua, lines 1987-1989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPackID]
BattlePassServer.GetPackID = function(self)
  return self._tBattlePassInfo.pack.pack_id
end

-- Original source @BattlePassServer.lua, lines 1992-1997.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsSeasonEnd]
BattlePassServer.IsSeasonEnd = function(self)
  local iCurrTimestamp = Facade.ClockManager:GetServerTimestamp()
  local iEndTimestamp = Server.BattlePassServer:GetSeasonEndTime()
  return iCurrTimestamp >= iEndTimestamp
end

-- Original source @BattlePassServer.lua, lines 2000-2011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsSeasonEndAfter5M]
BattlePassServer.IsSeasonEndAfter5M = function(self)
  local iCurrTimestamp = Facade.ClockManager:GetServerTimestamp()
  local iBuyEndTimestamp = Server.BattlePassServer:GetSeasonBuyEndTime()
  loginfo("IsSeasonEndAfter5M iCurrTimestamp:" .. tostring(iCurrTimestamp) .. " iBuyEndTimestamp:" .. tostring(iBuyEndTimestamp))
  if iBuyEndTimestamp == nil or iBuyEndTimestamp <= 0 then
    loginfo("IsSeasonEndAfter5M iBuyEndTimestamp is nil, use season end time instead")
    local iEndTimestamp = Server.BattlePassServer:GetSeasonEndTime()
    loginfo("IsSeasonEndAfter5M iEndTimestamp:" .. tostring(iEndTimestamp))
    return iEndTimestamp - iCurrTimestamp <= 300
  end
  return iCurrTimestamp >= iBuyEndTimestamp
end

-- Original source @BattlePassServer.lua, lines 2014-2036.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMainNearPosByLevel]
BattlePassServer.GetMainNearPosByLevel = function(self, iLevelArg)
  local iMaxLevel = self:GetCurrMaxRewardLevel()
  if iLevelArg < 0 then
    return -1
  end
  if iLevelArg > iMaxLevel then
    local pos = self:GetPositionByRewardLevel(iMaxLevel)
    if pos ~= nil then
      return pos
    end
  end
  for iLevel = iLevelArg, iMaxLevel do
    local pos = self:GetPositionByRewardLevel(iLevel)
    if pos ~= nil then
      return pos
    end
  end
  return -1
end

-- Original source @BattlePassServer.lua, lines 2040-2045.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPositionByRewardLevel]
BattlePassServer.GetPositionByRewardLevel = function(self, iLevel)
  if self._tMainLevelPosition[iLevel] == nil then
    return -1
  end
  return self._tMainLevelPosition[iLevel]
end

-- Original source @BattlePassServer.lua, lines 2047-2052.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetRewardLevelByPosition]
BattlePassServer.GetRewardLevelByPosition = function(self, iPosition)
  if self._tMainPositionLevel[iPosition] == nil then
    return -1
  end
  return self._tMainPositionLevel[iPosition]
end

-- Original source @BattlePassServer.lua, lines 2055-2057.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetBindCurrencyItemID]
BattlePassServer.GetBindCurrencyItemID = function(self)
  return 17888808889
end

-- Original source @BattlePassServer.lua, lines 2060-2062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetBindCurrencyIconPath]
BattlePassServer.GetBindCurrencyIconPath = function(self)
  return "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Money_Icon_0009.Common_Money_Icon_0009'"
end

-- Original source @BattlePassServer.lua, lines 2065-2067.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetCurrencyItemID]
BattlePassServer.GetCurrencyItemID = function(self)
  return 17888808888
end

-- Original source @BattlePassServer.lua, lines 2070-2072.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetCurrencyIconPath]
BattlePassServer.GetCurrencyIconPath = function(self)
  return "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_Money_Icon_0005.Common_Money_Icon_0005'"
end

-- Original source @BattlePassServer.lua, lines 2075-2093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSeasonLeftDay]
BattlePassServer.GetSeasonLeftDay = function(self)
  if not self:IsServerDataInfoInit() then
    return -1
  end
  local iCurrTimestamp = Facade.ClockManager:GetServerTimestamp()
  local iEndTimestamp = Server.BattlePassServer:GetSeasonEndTime()
  local iDayLeft = 0
  if iCurrTimestamp < iEndTimestamp then
    local iLeftTime = iEndTimestamp - iCurrTimestamp
    iDayLeft = iLeftTime // 86400
  end
  return iDayLeft
end

-- Original source @BattlePassServer.lua, lines 2096-2101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:BattlePassInfoChangeSettle]
BattlePassServer.BattlePassInfoChangeSettle = function(self, tNewInfo)
  local tOldLevelInfo = self._tBattlePassInfo.main_line.level_info
  local tNewLevelInfo = tNewInfo.main_line.level_info
  self:BattlePassInfoChangeSettleByLevelInfo(tOldLevelInfo, tNewLevelInfo)
end

-- Original source @BattlePassServer.lua, lines 2104-2110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:BattlePassInfoChangeSettleByLevelInfo]
BattlePassServer.BattlePassInfoChangeSettleByLevelInfo = function(self, tOldLevelInfo, tNewLevelInfo)
  local tOldLevel, tNewLevel, tOldExp, tNewExp, tExpGetTotal = self:GetBPSettlementInformationByLevelInfo(tOldLevelInfo, tNewLevelInfo)
  self.Events.evtBattlePassShowSettlement:Invoke(tOldLevel, tNewLevel, tOldExp, tNewExp, 1, tExpGetTotal)
end

-- Original source @BattlePassServer.lua, lines 2113-2131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetBPSettlementInformationByLevelInfo]
BattlePassServer.GetBPSettlementInformationByLevelInfo = function(self, tOldLevelInfo, tNewLevelInfo)
  local tOldLevel = tOldLevelInfo.curr_level
  local tNewLevel = tNewLevelInfo.curr_level
  local tOldExp = tOldLevelInfo.curr_expr
  local tNewExp = tNewLevelInfo.curr_expr
  local tExpPerLevel = self:GetExpPerLevel()
  local tExpGetTotal = 0
  if tOldLevel == tNewLevel then
    tExpGetTotal = tNewExp - tOldExp
  elseif tOldLevel < tNewLevel then
    tExpGetTotal = (tNewLevel - tOldLevel - 1) * tExpPerLevel + (tExpPerLevel - tOldExp) + tNewExp
  end
  return tOldLevel, tNewLevel, tOldExp, tNewExp, tExpGetTotal
end

-- Original source @BattlePassServer.lua, lines 2134-2136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:ClearSettleInfoCacheInFront]
BattlePassServer.ClearSettleInfoCacheInFront = function(self)
  self._tSettleInfoCacheInFront = nil
end

-- Original source @BattlePassServer.lua, lines 2139-2141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSettleInfoCacheInFront]
BattlePassServer.GetSettleInfoCacheInFront = function(self)
  return self._tSettleInfoCacheInFront
end

-- Original source @BattlePassServer.lua, lines 2144-2146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetGiftRewardCountIconPath]
BattlePassServer.GetGiftRewardCountIconPath = function(self)
  return "PaperSprite'/Game/UI/UIAtlas/System/BattlePass/BakedSprite/BattlePass_Reward_01.BattlePass_Reward_01'"
end

-- Original source @BattlePassServer.lua, lines 2149-2151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetGiftLevelCountIconPath]
BattlePassServer.GetGiftLevelCountIconPath = function(self)
  return "PaperSprite'/Game/UI/UIAtlas/System/BattlePass/BakedSprite/BattlePass_Reward_02.BattlePass_Reward_02'"
end

-- Original source @BattlePassServer.lua, lines 2154-2156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetSOLIconPath]
BattlePassServer.GetSOLIconPath = function(self)
  return "Texture2D'/Game/UI/UIAtlas/System/BattlePass/SP/BattlePass_Icon_01.BattlePass_Icon_01'"
end

-- Original source @BattlePassServer.lua, lines 2159-2161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMPIconPath]
BattlePassServer.GetMPIconPath = function(self)
  return "Texture2D'/Game/UI/UIAtlas/System/BattlePass/SP/BattlePass_Icon_02.BattlePass_Icon_02'"
end

-- Original source @BattlePassServer.lua, lines 2164-2166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetDFIconPath]
BattlePassServer.GetDFIconPath = function(self)
  return "Texture2D'/Game/UI/UIAtlas/System/BattlePass/SP/BattlePass_Icon_03.BattlePass_Icon_03'"
end

-- Original source @BattlePassServer.lua, lines 2169-2171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUnlockSOLIconPath]
BattlePassServer.GetUnlockSOLIconPath = function(self)
  return "Texture2D'/Game/UI/UIAtlas/System/BattlePass/SP/BattlePass_Icon_05.BattlePass_Icon_05'"
end

-- Original source @BattlePassServer.lua, lines 2174-2176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUnlockMPIconPath]
BattlePassServer.GetUnlockMPIconPath = function(self)
  return "Texture2D'/Game/UI/UIAtlas/System/BattlePass/SP/BattlePass_Icon_06.BattlePass_Icon_06'"
end

-- Original source @BattlePassServer.lua, lines 2179-2181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUnlockDFIconPath]
BattlePassServer.GetUnlockDFIconPath = function(self)
  return "Texture2D'/Game/UI/UIAtlas/System/BattlePass/SP/BattlePass_Icon_04.BattlePass_Icon_04'"
end

-- Original source @BattlePassServer.lua, lines 2184-2186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUnlockFreeIconPath]
BattlePassServer.GetUnlockFreeIconPath = function(self)
  return "Texture2D'/Game/UI/UIAtlas/System/BattlePass/SP/BattlePass_Icon_07.BattlePass_Icon_07'"
end

-- Original source @BattlePassServer.lua, lines 2189-2201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakeFakeSettlementNtf]
BattlePassServer.MakeFakeSettlementNtf = function(self)
  local stNtf = pb.CSBattlePassLevelUpNtf:New()
  stNtf.new_info = self._tBattlePassInfo
  stNtf.new_level = self._tBattlePassInfo.main_line.level_info
  stNtf.prev_level = {}
  stNtf.prev_level.curr_level = stNtf.new_level.curr_level - 1
  stNtf.prev_level.curr_expr = stNtf.new_level.curr_expr
  stNtf.prev_level.level_max_expr = stNtf.new_level.level_max_expr
  stNtf.prev_level.week_expr = stNtf.new_level.week_expr
  stNtf.prev_level.week_expr_limit = stNtf.new_level.week_expr_limit
  stNtf.prev_level.week_start_time = stNtf.new_level.week_start_time
  self:OnCSBattlePassLevelUpNtf(stNtf)
end

-- Original source @BattlePassServer.lua, lines 2204-2217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:IsLevelRangeIncludeCircle]
BattlePassServer.IsLevelRangeIncludeCircle = function(self, iBeginLevel, iEndLevel)
  local n_min = math.ceil((iBeginLevel - self:GetCycleBeginLevel() - self:GetLevelPerCycle()) / self:GetLevelPerCycle())
  if n_min < 1 then
    n_min = 1
  end
  local first_level = self:GetCycleBeginLevel() - self:GetLevelPerCycle() + n_min * self:GetLevelPerCycle()
  return iBeginLevel <= first_level and iEndLevel >= first_level
end

-- Original source @BattlePassServer.lua, lines 2220-2257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:MakeRewardSortedTable]
BattlePassServer.MakeRewardSortedTable = function(self, eRewardType)
  local iMaxLevel = Server.BattlePassServer:GetMaxRewardLevel()
  local tReward = {}
  tReward = Server.BattlePassServer:GetRewardSummary(1, iMaxLevel, {
    [eRewardType] = 1
  }, true)
  local tRewardIDSort = {}
  for iID, tVal in pairs(tReward) do
    table.insert(tRewardIDSort, {
      id = iID,
      level = tVal.iLevel
    })
  end

  local function compareRewardID(a, b)
    local iQualityA = ItemBase:New(a.id, 1).quality
    local iQualityB = ItemBase:New(b.id, 1).quality
    if iQualityA < iQualityB then
      return false
    end
    if iQualityA > iQualityB then
      return true
    end
    if iQualityA == iQualityB then
      if a.level > b.level then
        return true
      else
        return false
      end
    end
    return false
  end

  table.sort(tRewardIDSort, compareRewardID)
  return tReward, tRewardIDSort
end

-- Original source @BattlePassServer.lua, lines 2259-2261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetRewardSubUIConfigByPos]
BattlePassServer.GetRewardSubUIConfigByPos = function(self, pos)
  return self._tRewardPosSubUI[pos]
end

-- Original source @BattlePassServer.lua, lines 2263-2265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetRewardSubUIConfigCount]
BattlePassServer.GetRewardSubUIConfigCount = function(self)
  return self._iRewardPosCount
end

-- Original source @BattlePassServer.lua, lines 2267-2270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetRealMaxLevel]
BattlePassServer.GetRealMaxLevel = function(self)
  return 80
end

-- Original source @BattlePassServer.lua, lines 2272-2280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetCurrItemCountByLevelRange]
BattlePassServer.GetCurrItemCountByLevelRange = function(self, iLowLevel, iHighLevel)
  local iCount = 0
  for index, level in pairs(self._tMainPositionLevel) do
    if iLowLevel <= level and level <= iHighLevel then
      iCount = iCount + 1
    end
  end
  return iCount
end

-- Original source @BattlePassServer.lua, lines 2282-2288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUnlockRewardTipsCache]
BattlePassServer.GetUnlockRewardTipsCache = function(self, Index)
  if self._tUnlockRewardTipsCache == nil then
    self:MakeRewardTipsCache()
  end
  return self._tUnlockRewardTipsCache[Index + 1] or {}
end

-- Original source @BattlePassServer.lua, lines 2290-2295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUnlockRewardTipsTitleCache]
BattlePassServer.GetUnlockRewardTipsTitleCache = function(self, Index)
  if self._tUnlockRewardTipsTitleCache == nil then
    self:MakeRewardTipsCache()
  end
  return self._tUnlockRewardTipsTitleCache[Index + 1] or {}
end

-- Original source @BattlePassServer.lua, lines 2297-2310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetMainRewardCacheByGoodsType]
BattlePassServer.GetMainRewardCacheByGoodsType = function(self, Type)
  if self._tUnlockMainRewardCache == nil then
    self:MakeMainRewardCache()
  end
  local TypeIndex = 0
  if Type == BattlePassType.BATTLE_PASS_TYPE_UNIVERSAL then
    TypeIndex = 1
  elseif Type == BattlePassType.BATTLE_PASS_TYPE_SOL then
    TypeIndex = 2
  elseif Type == BattlePassType.BATTLE_PASS_TYPE_MP then
    TypeIndex = 3
  end
  return self._tUnlockMainRewardCache[TypeIndex]
end

-- Original source @BattlePassServer.lua, lines 2312-2327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetUpgradeMainRewardCacheByBuyType]
BattlePassServer.GetUpgradeMainRewardCacheByBuyType = function(self, Type)
  if self._tUnlockMainRewardCache == nil then
    self:MakeMainRewardCache()
  end
  if Type == BattlePassType.BATTLE_PASS_TYPE_SOL then
    if self._tUnlockMainRewardSOLUpgradeCache == nil then
      self:MakeMainUpgradeRewardCache(BattlePassType.BATTLE_PASS_TYPE_SOL)
    end
    return self._tUnlockMainRewardSOLUpgradeCache
  elseif Type == BattlePassType.BATTLE_PASS_TYPE_MP then
    if self._tUnlockMainRewardMPUpgradeCache == nil then
      self:MakeMainUpgradeRewardCache(BattlePassType.BATTLE_PASS_TYPE_MP)
    end
    return self._tUnlockMainRewardMPUpgradeCache
  end
end

-- Original source @BattlePassServer.lua, lines 2329-2332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BattlePassServer][string:GetPreviousSeasonType]
BattlePassServer.GetPreviousSeasonType = function(self)
  return self._tBattlePassInfo.previous_season_type
end

return BattlePassServer
