-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo
-- Debug sources: @SOLChallengeInfo.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLChallengeInfo = {}

-- Original source @SOLChallengeInfo.lua, lines 9-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:Ctor]
SOLChallengeInfo.Ctor = function(self)
  loginfo("SOLChallengeInfoPanel:Ctor()")
  self._roundInfoText = self:Wnd("DFRichTextBlock", UITextBlock)
  self._curScoreTitleText = self:Wnd("DFTextBlock_117", UITextBlock)
  self._curScoreText = self:Wnd("DFTextBlock_8", UITextBlock)
  self._mandelNumTitleText = self:Wnd("DFTextBlock_6", UITextBlock)
  self._curMandelNumText = self:Wnd("DFRichTextBlock_1", UITextBlock)
  self._leftHeartInfoTitle = self:Wnd("DFTextBlock_7", UITextBlock)
  self._leftHeartInfoList = self:Wnd("DFHorizontalBox_206", UIWidgetBase)
  self._leftHeartInfoList:ClearChildren()
  self._waittingSettlementButton = self:Wnd("DFButton_117", UIButton)
  self._wtQuitMatchButton = self:Wnd("WBP_CommonButtonV3S1_130", DFCommonButtonOnly)
  self._wtQuitMatchButton:Event("OnClicked", self._onQuitMatchBtnClicked, self)
  self._bIsWaittingSettlementPanelOnShow = false
  self._waittingSettlementPanelSlot = self:Wnd("wtWaittingSettlementPanelSlot", UIWidgetBase)
  self._waittingSettlementPanel = nil
  self:InitData()
end

-- Original source @SOLChallengeInfo.lua, lines 44-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:InitData]
SOLChallengeInfo.InitData = function(self)
  loginfo("SOLChallengeInfo:InitData()")
  self._curScoreTitleText:SetText(SOLChallengeConfig.Loc.CurrentScoreText)
  self._mandelNumTitleText:SetText(SOLChallengeConfig.Loc.OwnedMandelText)
  self._leftHeartInfoTitle:SetText(SOLChallengeConfig.Loc.LifeNumText)
end

-- Original source @SOLChallengeInfo.lua, lines 51-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:OnShow]
SOLChallengeInfo.OnShow = function(self)
  loginfo("SOLChallengeInfo:OnShow()")
  if Server.LobbySOLChallengeServer:HasGetPlayerRollRoundInfo() then
    self:InitDashBoardData()
  else
    Server.LobbySOLChallengeServer.Events.evtOnGetSOLChallengePlayerRollRoundInfo:AddListener(self.InitDashBoardData, self)
  end
  Server.LobbySOLChallengeServer.Events.evtOnRollRoundPlayerInfoUpdated:AddListener(self.InitDashBoardData, self)
  if not IsHD() then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  end
  self:AddLuaEvent(Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettled, self.InitDashBoardData, self)
end

-- Original source @SOLChallengeInfo.lua, lines 67-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:OnHide]
SOLChallengeInfo.OnHide = function(self)
  loginfo("SOLChallengeInfo:OnHide()")
  if self._waittingSettlementPanel then
    local waittingSettlementPanelIns = getfromweak(self._waittingSettlementPanel)
    if waittingSettlementPanelIns and not hasdestroy(waittingSettlementPanelIns) then
      waittingSettlementPanelIns:Collapsed()
    end
  end
  if not IsHD() then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
  end
  self:RemoveLuaEvent(Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettled)
end

-- Original source @SOLChallengeInfo.lua, lines 82-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:OnClose]
SOLChallengeInfo.OnClose = function(self)
  loginfo("SOLChallengeInfo:OnClose()")
  Server.LobbySOLChallengeServer.Events.evtOnGetSOLChallengePlayerRollRoundInfo:RemoveListener(self.InitDashBoardData, self)
  Server.LobbySOLChallengeServer.Events.evtOnRollRoundPlayerInfoUpdated:RemoveListener(self.InitDashBoardData, self)
end

-- Original source @SOLChallengeInfo.lua, lines 88-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:_OnHandleMouseButtonUpEvent]
SOLChallengeInfo.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  if self._waittingSettlementPanel then
    local waittingSettlementPanelIns = getfromweak(self._waittingSettlementPanel)
    if waittingSettlementPanelIns and waittingSettlementPanelIns:IsVisible() then
      local mouseEventPos = mouseEvent:GetScreenSpacePosition()
      local bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(waittingSettlementPanelIns, mouseEventPos)
      local bInsideBtn = UIUtil.CheckAbsolutePointInsideWidget(self._waittingSettlementButton, mouseEventPos)
      if not bInsideTipBtn and not bInsideBtn then
        waittingSettlementPanelIns:Collapsed()
      end
    end
  end
end

-- Original source @SOLChallengeInfo.lua, lines 103-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:InitDashBoardData]
SOLChallengeInfo.InitDashBoardData = function(self)
  logwarning("SOLChallengeInfo:InitDashBoardData()")
  if Server.LobbySOLChallengeServer:CheckCanShowGiveUpBtn() and not Server.LobbySOLChallengeServer:CheckCurRoundIsFinished() then
    self._wtQuitMatchButton:Visible()
  else
    self._wtQuitMatchButton:Collapsed()
  end
  local roundText = StringUtil.Key2StrFormat(SOLChallengeConfig.Loc.RoundInfo, {
    curRound = Server.LobbySOLChallengeServer:GetCurRound(),
    totalRound = Server.LobbySOLChallengeServer:GetTotalRound()
  })
  if Server.LobbySOLChallengeServer:CheckCurRoundIsFinished() then
    local reason = Server.LobbySOLChallengeServer:GetRoundFinishReason()
    if Server.LobbySOLChallengeServer:GetCurRound() < Server.LobbySOLChallengeServer:GetTotalRound() then
      roundText = StringUtil.SequentialFormat(Module.GameMode.Config.Loc.NameFormat, roundText, SOLChallengeConfig.Loc.EndText)
    else
      roundText = StringUtil.SequentialFormat(Module.GameMode.Config.Loc.NameFormat, roundText, SOLChallengeConfig.Loc.FinishedText)
    end
  end
  self._roundInfoText:SetText(roundText)
  self._curScoreText:SetText(Server.LobbySOLChallengeServer:GetTeamScore())
  self._curMandelNumText:SetText(string.format("<dfmrichtext type=\"img\" width=\"40\" height=\"40\" id=\"Mandel1\"/> %d", Server.LobbySOLChallengeServer:GetCurMandelNum()))
  local totalNum = Server.LobbySOLChallengeServer:GetTotalLifeNum()
  local curLifeNum = Server.LobbySOLChallengeServer:GetLifeNum()
  self._leftHeartInfoList:ClearChildren()
  local bIsSettleEnd = not Server.LobbySOLChallengeServer:CheckIsInAdvanceSettleState()
  for index = 1, totalNum do
    local bIsBrightItem = curLifeNum > totalNum - index
    local itemIns = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.SOLChallengeLifeNumItem, bIsBrightItem)
    if self._leftHeartInfoList then
      self._leftHeartInfoList:AddChild(itemIns)
      if bIsBrightItem then
        itemIns:SetBreathLoop(not bIsSettleEnd)
      end
    end
  end
  self:SetWaittingSettlement(not bIsSettleEnd)
end

-- Original source @SOLChallengeInfo.lua, lines 154-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:SetWaittingSettlement]
SOLChallengeInfo.SetWaittingSettlement = function(self, isWaittingSettlement)
  logwarning("SOLChallengeInfo:SetWaittingSettlement: ", tostring(isWaittingSettlement))
  self:SetIsSettlement(isWaittingSettlement)
  if isWaittingSettlement then
    if IsHD() then
      self._waittingSettlementButton:Event("OnHovered", self._OnWaittingSettlementBtnHovered, self)
      self._waittingSettlementButton:Event("OnUnHovered", self._OnWaittingSettlementBtnUnHovered, self)
    else
      self._waittingSettlementButton:Event("OnClicked", self._OnWaittingSettlementBtnClicked, self)
    end
  elseif IsHD() then
    self._waittingSettlementButton:RemoveEvent("OnHovered")
    self._waittingSettlementButton:RemoveEvent("OnUnHovered")
    if self._waittingSettlementPanel then
      local waittingSettlementPanelIns = getfromweak(self._waittingSettlementPanel)
      if waittingSettlementPanelIns and not hasdestroy(waittingSettlementPanelIns) then
        waittingSettlementPanelIns:Collapsed()
      end
    end
  else
    self._waittingSettlementButton:RemoveEvent("OnClicked")
  end
end

-- Original source @SOLChallengeInfo.lua, lines 183-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:_OnWaittingSettlementBtnClicked]
SOLChallengeInfo.OnWaittingSettlementBtnClicked = function(self)
  loginfo("SOLChallengeInfo:_OnWaittingSettlementBtnClicked")
  if self._waittingSettlementPanel then
    local waittingSettlementPanelIns = getfromweak(self._waittingSettlementPanel)
    if waittingSettlementPanelIns then
      if not waittingSettlementPanelIns:IsVisible() then
        waittingSettlementPanelIns:Visible()
      else
        waittingSettlementPanelIns:Collapsed()
      end
    end
  else
    self._waittingSettlementPanel = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengePlayerInfoPanel, self._waittingSettlementPanelSlot)
  end
end

-- Original source @SOLChallengeInfo.lua, lines 201-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:_OnWaittingSettlementBtnHovered]
SOLChallengeInfo.OnWaittingSettlementBtnHovered = function(self)
  loginfo("SOLChallengeInfo:_OnWaittingSettlementBtnHovered")
  if self._waittingSettlementPanel then
    local waittingSettlementPanelIns = getfromweak(self._waittingSettlementPanel)
    if waittingSettlementPanelIns then
      waittingSettlementPanelIns:Visible()
    end
  else
    self._waittingSettlementPanel = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengePlayerInfoPanel, self._waittingSettlementPanelSlot)
  end
end

-- Original source @SOLChallengeInfo.lua, lines 215-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:_OnWaittingSettlementBtnUnHovered]
SOLChallengeInfo.OnWaittingSettlementBtnUnHovered = function(self)
  loginfo("SOLChallengeInfo:_OnWaittingSettlementBtnUnHovered")
  if self._waittingSettlementPanel then
    local waittingSettlementPanelIns = getfromweak(self._waittingSettlementPanel)
    if waittingSettlementPanelIns then
      waittingSettlementPanelIns:Collapsed()
    end
  end
end

-- Original source @SOLChallengeInfo.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:_OnUpdateTeamState]
SOLChallengeInfo.OnUpdateTeamState = function(self)
end

-- Original source @SOLChallengeInfo.lua, lines 231-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:_onQuitMatchBtnClicked]
SOLChallengeInfo.onQuitMatchBtnClicked = function(self)
  if Server.TeamServer:IsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.CantSetInMatching)
    return
  end

  local function fConfirm()
    local function fCallback(res)
      Module.Settlement:DoSOLChallengeQuitSettlement(res)
      
      Facade.ConfigManager:SetBoolean("NeedCheckJumpToNormalSOL", true)
      local lobbyMainPanel = Facade.UIManager:GetStackUIByUINavId(UIName2ID.IrisWorldEntryMainPanel)
      if lobbyMainPanel then
        lobbyMainPanel:CheckSwitchLobby()
      end
    end
    
    Server.LobbySOLChallengeServer:QuitSOLChallengeMatch(fCallback)
  end

  Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.QuitSOLChallengeText, fConfirm)
end

-- Original source @SOLChallengeInfo.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbySOLChallengeModule.UI.SOLChallengeInfo][string:GetGiveUpBtn]
SOLChallengeInfo.GetGiveUpBtn = function(self)
  return self._wtQuitMatchButton
end

return SOLChallengeInfo
