-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason
-- Debug sources: @HallSeason.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallSeason = {}

-- Original source @HallSeason.lua, lines 12-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:Ctor]
HallSeason.Ctor = function(self)
  loginfo("HallSeason:Ctor")
  self._wtEntranceBtn = self:Wnd("DFButton_0", UIButton)
  self._wtEntranceName = self:Wnd("DFTextBlock_38", UITextBlock)
  self._wtReddotCanvas = self:Wnd("DFCanvasPanel_110", UIWidgetBase)
  self._wtEntranceBtn:Event("OnClicked", self._OnEntranceBtnClicked, self)
  self._wtPeakRankIcon = self:Wnd("DFImage_PeakMatch", UIWidgetBase)
  self._wtNotSettleBtn = self:Wnd("DFButton_77", UIButton)
  self._wtNotSettleBtn:Event("OnClicked", self._OnNotSettleBtnClicked, self)
  self._wtNotSettleReddotParent = self:Wnd("DFCanvasPanel_30", UIWidgetBase)
  self:AddLuaEvent(Server.SettlementServer.Events.evtSOLPeakMatchPendingQueueChanged, self._OnSOLPeakPendingQueueChanged, self)
end

-- Original source @HallSeason.lua, lines 26-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:OnShow]
HallSeason.OnShow = function(self)
  loginfo("HallSeason:OnShow")
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    self._wtPeakRankIcon:SelfHitTestInvisible()
    self:CheckShowNotSettleBtn()
  else
    self._wtPeakRankIcon:Collapsed()
    self._wtNotSettleBtn:Collapsed()
  end
end

-- Original source @HallSeason.lua, lines 37-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:OnClose]
HallSeason.OnClose = function(self)
  loginfo("HallSeason:OnClose")
  if self._rankReddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._rankReddot)
  end
  if not hasdestroy(self._notSettleReddot) then
    self._notSettleReddot:DestroyReddotWidget()
  end
  self._notSettleReddot = nil
  self:RemoveAllLuaEvent()
end

-- Original source @HallSeason.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:_OnNotSettleBtnClicked]
HallSeason.OnNotSettleBtnClicked = function(self)
  Module.Settlement:DoPeakMatchPendingReview()
end

-- Original source @HallSeason.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:_OnSOLPeakPendingQueueChanged]
HallSeason.OnSOLPeakPendingQueueChanged = function(self)
  self:CheckShowNotSettleBtn()
end

-- Original source @HallSeason.lua, lines 57-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:CheckShowNotSettleBtn]
HallSeason.CheckShowNotSettleBtn = function(self)
  if not Server.GameModeServer:CheckMatchModeIsPeakRank() then
    self._wtNotSettleBtn:Collapsed()
    return
  end
  local queueCount = #Server.SettlementServer:GetPeakMatchPendingRoomIDs()
  if 0 < queueCount then
    self._wtNotSettleBtn:Visible()
    self:SetNotSettleReddot(queueCount)
  else
    self._wtNotSettleBtn:Collapsed()
  end
end

-- Original source @HallSeason.lua, lines 72-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:SetNotSettleReddot]
HallSeason.SetNotSettleReddot = function(self, queueCount)
  if 1 < queueCount then
    if not self._notSettleReddot then
      self._notSettleReddot = Module.ReddotTrie:CreateReddotIns(self._wtNotSettleReddotParent, EReddotType.Number, nil, nil, nil, nil, nil, nil, queueCount)
      self._notSettleReddot:SetReddotVisible(true, EReddotType.Number)
    else
      self._notSettleReddot:SetContentText(queueCount)
    end
  elseif self._notSettleReddot then
    if not hasdestroy(self._notSettleReddot) then
      self._notSettleReddot:DestroyReddotWidget()
    end
    self._notSettleReddot = nil
  end
end

-- Original source @HallSeason.lua, lines 88-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:_OnEntranceBtnClicked]
HallSeason.OnEntranceBtnClicked = function(self)
  loginfo("HallSeason:_OnEntranceBtnClicked")
  if self._rankMode == RankModeType.Ranking then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyRank)
    if not Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleRankSOL) then
      local unlockInfo = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleRankSOL)
      Module.CommonTips:ShowSimpleTip(unlockInfo and unlockInfo.unlocktips)
      return
    end
    local isPeakRankMode = Server.GameModeServer:CheckMatchModeIsPeakRank()
    local defaultIndex = isPeakRankMode and 2 or 1
    Module.Ranking:ShowMainPanel(nil, defaultIndex)
  else
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyTournament)
    if not Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleScoreMP) then
      local unlockInfo = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleScoreMP)
      Module.CommonTips:ShowSimpleTip(unlockInfo and unlockInfo.unlocktips)
      return
    end
    local defaultIndex = Module.BattlefieldEntry:CheckIsCommanderMode() and 2 or 1
    Module.Tournament:ShowMainPanel(nil, defaultIndex)
  end
end

-- Original source @HallSeason.lua, lines 112-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:InitRankEntrance]
HallSeason.InitRankEntrance = function(self, rankMode)
  loginfo("HallSeason:InitRankEntrance", rankMode)
  local gameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not (rankMode ~= RankModeType.Ranking or Facade.GameFlowManager:CheckMainFlowSOL(gameFlow)) or rankMode == RankModeType.Tournament and gameFlow ~= EGameFlowStageType.Lobby then
    logerror("HallSeason:InitRankEntrance, error type!!!", "rankMode", rankMode, "gameFlow", gameFlow)
  end
  self._rankMode = rankMode
  if rankMode == RankModeType.Ranking then
    local fInitRankEntrance = CreateCallBack(function(self)
      self:RefreshSeasonName(RankModeType.Ranking)
      local reddotData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Ranking, "")
      if reddotData then
        if self._wtReddotCanvas then
          self._rankReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtReddotCanvas, {
            {reddotData = reddotData}
          })
        end
      else
        logerror("HallSeason:InitRankEntrance reddotData is nil!!!")
      end
    end, self)
    if not Server.RankingServer:GetCurSerial() then
      Server.RankingServer:ReqSeasonRankInfo(nil, fInitRankEntrance)
    else
      fInitRankEntrance()
    end
  else
    local fInitRankEntrance = CreateCallBack(function(self)
      self:RefreshSeasonName(RankModeType.Tournament)
      local reddotData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Tournament, "")
      if reddotData then
        if self._wtReddotCanvas then
          self._rankReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtReddotCanvas, {
            {reddotData = reddotData}
          })
        end
      else
        logerror("HallSeason:InitRankEntrance reddotData is nil!!!")
      end
    end, self)
    if not Server.TournamentServer:GetCurSerial() then
      Server.TournamentServer:ReqSeasonRankInfo(nil, fInitRankEntrance)
    else
      fInitRankEntrance()
    end
  end
  if rankMode == RankModeType.Ranking then
    self:AddLuaEvent(Server.RankingServer.Events.evtSeasonRankInfoUpdated, self.RefreshSeasonName, self)
  else
    self:AddLuaEvent(Server.TournamentServer.Events.evtTournamentInfoUpdated, self.RefreshSeasonName, self)
  end
end

-- Original source @HallSeason.lua, lines 166-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallSeason][string:RefreshSeasonName]
HallSeason.RefreshSeasonName = function(self, rankMode)
  loginfo("HallSeason:RefreshSeasonName", rankMode)
  rankMode = rankMode or self._rankMode
  if rankMode == RankModeType.Ranking then
    local seasonConfig = Module.Ranking:GetRankSeasonConfigBySerial(Server.RankingServer:GetCurSerial())
    if seasonConfig then
      self._wtEntranceName:SetText(seasonConfig.SeasonName)
    end
  else
    local seasonConfig = Module.Tournament:GetSeasonConfigBySerial(Server.TournamentServer:GetCurSerial())
    if seasonConfig then
      self._wtEntranceName:SetText(seasonConfig.Name)
    end
  end
end

return HallSeason
