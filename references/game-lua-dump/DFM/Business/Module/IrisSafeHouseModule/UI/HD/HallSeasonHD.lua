-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD
-- Debug sources: @HallSeasonHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallSeasonHD = {}

-- Original source @HallSeasonHD.lua, lines 8-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:Ctor]
HallSeasonHD.Ctor = function(self)
  self._wtSeasonBtn = self:Wnd("DFButton_0", UIButton)
  self._wtSeasonBtn:Event("OnClicked", self._OnSeasonBtnClicked, self)
  self._wtSeasonText = self:Wnd("DFTextBlock_38", UITextBlock)
  self._wtSeasonImage = self:Wnd("Image_Bg", UIImage)
  self._wtReddotCanvas = self:Wnd("DFCanvasPanel_110", UIWidgetBase)
  self._wtSeasonTipText = self:Wnd("DFTextBlock_227", UITextBlock)
  self._wtPeakRankIcon = self:Wnd("DFImage_PeakMatch", UIWidgetBase)
  self._wtNotSettleBtn = self:Wnd("DFButton_77", UIButton)
  self._wtNotSettleBtn:Event("OnClicked", self._OnNotSettleBtnClicked, self)
  self._wtNotSettleReddotParent = self:Wnd("DFCanvasPanel_30", UIWidgetBase)
  self._bIsMp = false
  self:AddLuaEvent(Server.SettlementServer.Events.evtSOLPeakMatchPendingQueueChanged, self._OnSOLPeakPendingQueueChanged, self)
end

-- Original source @HallSeasonHD.lua, lines 25-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:OnShowBegin]
HallSeasonHD.OnShowBegin = function(self)
  loginfo("HallSeasonHD:OnShowBegin")
  if Server.GameModeServer:CheckMatchModeIsPeakRank() then
    self:CheckShowNotSettleBtn()
  else
    self._wtNotSettleBtn:Collapsed()
  end
end

-- Original source @HallSeasonHD.lua, lines 35-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:OnClose]
HallSeasonHD.OnClose = function(self)
  loginfo("HallSeasonHD:OnClose")
  if self._rankReddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._rankReddot)
  end
  if not hasdestroy(self._notSettleReddot) then
    self._notSettleReddot:DestroyReddotWidget()
  end
  self._notSettleReddot = nil
  self:RemoveAllLuaEvent()
end

-- Original source @HallSeasonHD.lua, lines 47-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:_OnSeasonBtnClicked]
HallSeasonHD.OnSeasonBtnClicked = function(self)
  Module.Guide:SendMsg(EGuideMsgSig.PrepareHallSeasonButtonClicked, self._bIsMp and "mp" or "sol")
  if self._bIsMp then
    loginfo("HallSeasonHD:_OnTournamentEntranceBtnClicked")
    LogAnalysisTool.SignButtonClicked(10120023)
    if not Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleScoreMP) then
      local unlockInfo = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleScoreMP)
      Module.CommonTips:ShowSimpleTip(unlockInfo and unlockInfo.unlocktips)
      return
    end
    local defaultIndex = Module.BattlefieldEntry:CheckIsCommanderMode() and 2 or 1
    Module.Tournament:ShowMainPanel(nil, defaultIndex)
  else
    loginfo("HallSeasonHD:_OnRankingEntranceBtnClicked")
    LogAnalysisTool.SignButtonClicked(10030021)
    if not Server.ModuleUnlockServer:IsModuleUnlock(SwitchModuleID.ModuleRankSOL) then
      local unlockInfo = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleRankSOL)
      Module.CommonTips:ShowSimpleTip(unlockInfo and unlockInfo.unlocktips)
      return
    end
    local isPeakRankMode = Server.GameModeServer:CheckMatchModeIsPeakRank()
    local defaultIndex = isPeakRankMode and 2 or 1
    Module.Ranking:ShowMainPanel(nil, defaultIndex)
  end
end

-- Original source @HallSeasonHD.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:_OnNotSettleBtnClicked]
HallSeasonHD.OnNotSettleBtnClicked = function(self)
  Module.Settlement:DoPeakMatchPendingReview()
end

-- Original source @HallSeasonHD.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:_OnSOLPeakPendingQueueChanged]
HallSeasonHD.OnSOLPeakPendingQueueChanged = function(self)
  self:CheckShowNotSettleBtn()
end

-- Original source @HallSeasonHD.lua, lines 81-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:CheckShowNotSettleBtn]
HallSeasonHD.CheckShowNotSettleBtn = function(self)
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

-- Original source @HallSeasonHD.lua, lines 96-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:SetNotSettleReddot]
HallSeasonHD.SetNotSettleReddot = function(self, queueCount)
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

-- Original source @HallSeasonHD.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:ClickSeasonBtnbyGamepad]
HallSeasonHD.ClickSeasonBtnbyGamepad = function(self)
  self:_OnSeasonBtnClicked()
end

-- Original source @HallSeasonHD.lua, lines 118-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:SetTitleAndImage]
HallSeasonHD.SetTitleAndImage = function(self, title, imagePath)
  self._wtSeasonText:SetText(title)
  self._wtSeasonImage:AsyncSetImagePath(imagePath, false)
end

-- Original source @HallSeasonHD.lua, lines 123-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:SetIsMp]
HallSeasonHD.SetIsMp = function(self, bIsMP)
  loginfo("HallSeasonHD:SetIsMp", bIsMP)
  local gameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if bIsMP and gameFlow ~= EGameFlowStageType.Lobby or not bIsMP and gameFlow == EGameFlowStageType.Lobby then
    logerror("HallSeason:SetIsMp, error type!!!", "bIsMP", bIsMP, "gameFlow", gameFlow)
  end
  self._bIsMp = bIsMP
  if bIsMP then
    local fSetSeasonName = CreateCallBack(function(self)
      self:RefreshSeasonName(true)
      local reddotData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Tournament, "")
      if reddotData then
        if self._wtReddotCanvas then
          self._rankReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtReddotCanvas, {
            {reddotData = reddotData}
          })
        end
      else
        logerror("HallSeason:SetIsMp reddotData is nil!!!")
      end
    end, self)
    if not Server.TournamentServer:GetCurSerial() then
      Server.TournamentServer:ReqSeasonRankInfo(nil, fSetSeasonName)
    else
      fSetSeasonName()
    end
  else
    local fSetSeasonName = CreateCallBack(function(self)
      self:RefreshSeasonName(false)
      local reddotData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Ranking, "")
      if reddotData then
        if self._wtReddotCanvas then
          self._rankReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtReddotCanvas, {
            {reddotData = reddotData}
          })
        end
      else
        logerror("HallSeason:SetIsMp reddotData is nil!!!")
      end
    end, self)
    if not Server.RankingServer:GetCurSerial() then
      Server.RankingServer:ReqSeasonRankInfo(nil, fSetSeasonName)
    else
      fSetSeasonName()
    end
  end
  if bIsMP then
    self:AddLuaEvent(Server.TournamentServer.Events.evtTournamentInfoUpdated, self.RefreshSeasonName, self)
  else
    self:AddLuaEvent(Server.RankingServer.Events.evtSeasonRankInfoUpdated, self.RefreshSeasonName, self)
  end
end

-- Original source @HallSeasonHD.lua, lines 177-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:RefreshSeasonName]
HallSeasonHD.RefreshSeasonName = function(self, bIsMP)
  loginfo("HallSeasonHD:RefreshSeasonName", bIsMP)
  bIsMP = setdefault(bIsMP, self._bIsMp)
  if bIsMP then
    local seasonConfig = Module.Tournament:GetSeasonConfigBySerial(Server.TournamentServer:GetCurSerial())
    if seasonConfig then
      self._wtSeasonText:SetText(seasonConfig.Name)
    end
  else
    local seasonConfig = Module.Ranking:GetRankSeasonConfigBySerial(Server.RankingServer:GetCurSerial())
    if seasonConfig then
      self._wtSeasonText:SetText(seasonConfig.SeasonName)
    end
  end
end

-- Original source @HallSeasonHD.lua, lines 193-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallSeasonHD][string:ShowSeasonTip]
HallSeasonHD.ShowSeasonTip = function(self, bShow)
  bShow = setdefault(bShow, true)
  if self._bIsMp then
    self._wtSeasonTipText:Collapsed()
    self._wtPeakRankIcon:Collapsed()
  else
    if bShow then
      self._wtSeasonTipText:SelfHitTestInvisible()
      self._wtPeakRankIcon:SelfHitTestInvisible()
    else
      self._wtSeasonTipText:Collapsed()
      self._wtPeakRankIcon:Collapsed()
    end
    if Server.GameModeServer:CheckMatchModeIsPeakRank() then
      self._wtSeasonTipText:SetText(Module.IrisSafeHouse.Config.Loc.PeakRankText)
    else
      self._wtSeasonTipText:SetText(Module.IrisSafeHouse.Config.Loc.MatchRankText)
    end
  end
end

return HallSeasonHD
