-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD
-- Debug sources: =?, @HallPrepareRegionHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallPrepareRegionHD = {}

-- Original source @HallPrepareRegionHD.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:InitSOLChallengePanel].<upvalue:log>
HallPrepareRegionHD.InitSOLChallengePanel = function(...)
  loginfo("", "[IrisSafeHouse][HallPrepareRegionHD]", ...)
end

-- Original source @HallPrepareRegionHD.lua, lines 36-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:Ctor].<upvalue:(*no name)>
HallPrepareRegionHD.Ctor = function(self)
  loginfo("HallPrepareRegionHD:Ctor")
  self._wtRoot = self:Wnd("DFCanvasPanel_110", UIWidgetBase)
  self._wtAutoMatchBtn = self:Wnd("DFButton", UIButton)
  if self._wtAutoMatchBtn then
    self._wtAutoMatchBtn:Event("OnClicked", self._OnAutoMatchBtnClick, self)
  end
  self._wtAutoMatchCanvas = self:Wnd("Panel_03", UIWidgetBase)
  self._wtAutoMatchWidget = self:Wnd("CheckBox_217", HallCheckBoxItem)
  if self._wtAutoMatchWidget then
    self._wtAutoMatchWidget:Event("OnCheckStateChanged", self._OnAutoMatchCheckBoxClick, self)
  end
  self._wtAutoMatchText = self:Wnd("DFTextBlock_226", UITextBlock)
  self._wtRankBtn = self:Wnd("DFButton_136", UIButton)
  if self._wtRankBtn then
    self._wtRankBtn:Event("OnClicked", self._OnRankBtnClick, self)
  end
  self._wtRankCanvas = self:Wnd("Panel_01", UIWidgetBase)
  self._wtRankCheckBox = self:Wnd("CheckBox_216", HallCheckBoxItem)
  if self._wtRankCheckBox then
    self._wtRankCheckBox:Event("OnCheckStateChanged", self._OnRankCheckBoxClick, self)
  end
  self._wtRankText = self:Wnd("DFTextBlock_227", UITextBlock)
  self._wtRankLockText = self:Wnd("DFTextBlock", UITextBlock)
  self._wtRankDisableText = self:Wnd("DFTextBlock_242", UITextBlock)
  self._wtSkinPanel = self:Wnd("Panel_02", UIWidgetBase)
  self._wtSkinText = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtSkinCheckBox = self:Wnd("CheckBox", HallCheckBoxItem)
  if self._wtSkinCheckBox then
    self._wtSkinCheckBox:Event("OnCheckStateChanged", self._OnSkinCheckBoxClick, self)
  end
  self._wtMapName = self:Wnd("wtMapName", UITextBlock)
  self._wtMapImg = self:Wnd("DFImage_2", UIImage)
  self._wtMultiPersonImg = self:Wnd("DFImage_372", UIImage)
  self._wtMPMapSelectIcon = self:Wnd("DFImage_8", UIImage)
  self._wtMapBtn = self:Wnd("wtMapBtn", UIButton)
  if self._wtMapBtn then
    self._wtMapBtn:Event("OnClicked", self._OnMapBtnClicked, self)
  end
  self._wtMapReddotCanvas = self:Wnd("DFCanvasPanel_16", UIWidgetBase)
  self._wtStartBtn = self:Wnd("wtStartBtn", UIButton)
  if self._wtStartBtn then
    self._wtStartBtn:Event("OnClicked", self._OnStartBtnClicked, self)
  end
  self._wtSmallStartBtn = self:Wnd("DFButton_401", UIButton)
  if self._wtSmallStartBtn then
    self._wtSmallStartBtn:Event("OnClicked", self._OnStartBtnClicked, self)
  end
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_114", self._OnHovered, self._OnUnhovered)
  self._wtRankTipBtn = self:Wnd("DFButton_164", UIButton)
  self._wtPrepareBtnText = self:Wnd("wtPrepareBtnText", UITextBlock)
  self._wtSmallPrepareBtnText = self:Wnd("DFTextBlock_207", UITextBlock)
  self._wtLoadoutbtn = self:Wnd("DFButton_1", UIButton)
  if self._wtLoadoutbtn then
    self._wtLoadoutbtn:Event("OnClicked", self._OnLoadbtnCicked, self)
  end
  self._wtSeasonBtn = self:Wnd("WBP_Hall_Season_PC", HallSeasonHD)
  self._wtStartKeyIcon = self:Wnd("StartKeyIcon", UIWidgetBase)
  self._wtIntendKeyIcon = self:Wnd("IntendKeyIcon", UIWidgetBase)
  self._wtOutfitKeyIcon = self:Wnd("OutfitKeyIcon", HDKeyIconBox)
  self._wtMapKeyIcon = self:Wnd("MapKeyIcon", UIWidgetBase)
  self._wtPlatLocText = self:Wnd("DFTextBlock_2", UITextBlock)
  if IsConsole() and self._wtPlatLocText then
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self._wtPlatLocText)
    if canvasSlot then
      canvasSlot:SetAutoSize(false)
    end
  end
  self._wtPlatIcon = self:Wnd("DFImage_6", UIImage)
  self._bIsMp = false
  self._bAutoMatchChecked = self._wtAutoMatchWidget and self._wtAutoMatchWidget:GetIsChecked() or false
  self.curState = 0
  self._bEnterChatPanel = false
  self._wtHallSeasonKeyIcon = self:Wnd("HallSeasonKeyIcon", UIWidgetBase)
  if self._wtHallSeasonKeyIcon then
    self._wtHallSeasonKeyIcon:SelfHitTestInvisible()
  end
  self._seasonPanelCanvas = self:Wnd("DFCanvasPanel_18", UIWidgetBase)
  self:InitSOLChallengePanel()
end

-- Original source @HallPrepareRegionHD.lua, lines 162-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:InitSOLChallengePanel]
HallPrepareRegionHD.InitSOLChallengePanel__L162_194 = function(self)
  log("HallPrepareRegionHD:InitSOLChallengePanel()")
  self._solChallengeInfoPanel = self:Wnd("DFSizeBox_201", UIWidgetBase)
  if not self._solChallengeInfoPanel then
    return
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOLChallenge) then
    self._solChallengeInfoPanel:SelfHitTestInvisible()
    if self._seasonPanelCanvas then
      self._seasonPanelCanvas:Collapsed()
    end
  else
    self._solChallengeInfoPanel:Collapsed()
    if self._seasonPanelCanvas then
      self._seasonPanelCanvas:SelfHitTestInvisible()
    end
    return
  end
  self._solChallengeInfoSlot = self:Wnd("DFNamedSlot_SOLChallenge", UIWidgetBase)
  if not self._solChallengeInfoSlot then
    return
  end
  self._solChallengeInfoSlot:SelfHitTestInvisible()
  self._solChallengeInfo = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengeInfoPanel, self._solChallengeInfoSlot)
end

-- Original source @HallPrepareRegionHD.lua, lines 198-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetMpOrSOL].<upvalue:(*no name)>
HallPrepareRegionHD.SetMpOrSOL = function(self, bIsMp)
  bIsMp = setdefault(bIsMp, false)
  self._bIsMp = bIsMp
  self:_RefreshPrepareOptionPanels()
end

-- Original source =?, lines 203-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:Ctor]
HallPrepareRegionHD.Ctor__L203_223 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 then
    L1_1 = _ENV
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_
  L2_1 = A0_1
  L3_1 = _UPVALUE2_
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE3_.IsV2
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = A0_1._wtSeasonBtn
    if L1_1 then
      L1_1 = A0_1._wtSeasonBtn
      L2_1 = L1_1
      L1_1 = L1_1.Collapsed
      L1_1(L2_1)
    end
    L1_1 = A0_1._seasonPanelCanvas
    if L1_1 then
      L1_1 = A0_1._seasonPanelCanvas
      L2_1 = L1_1
      L1_1 = L1_1.Collapsed
      L1_1(L2_1)
    end
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 204-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetPrepareLogic]
HallPrepareRegionHD.SetPrepareLogic = function(self, prepareLogic)
  self.prepareLogic = prepareLogic
end

-- Original source @HallPrepareRegionHD.lua, lines 208-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnOpen]
HallPrepareRegionHD.OnOpen = function(self)
  loginfo("HallPrepareRegionHD:OnOpen")
  if self._bIsMp then
    self:_InitStateMap()
    self:_InitEvents()
    self.prepareLogic.InitMapInfo()
    self.prepareLogic._OnTeamMemberChanged()
    self:CheckShowLoadout()
    self:_RefreshPrepareOptionPanels()
    self:ShowMutilPersonIcon(false)
    self:RegTDMMapReddot()
  else
    self:_InitStateMap()
    self:_InitEvents()
    if Server.TeamServer:IsInTeam() then
      self:_OnAutoMatchChanged(Server.TeamServer:GetAutoMatchTeamMates())
    else
      self:_OnAutoMatchChanged(Module.Team:GetMatchTeammateState())
      Server.TeamServer:SetAutoMatchTeamMates(Module.Team:GetMatchTeammateState())
    end
    self:ShowMutilPersonIcon(true)
    self:_RefreshMapInfo(Server.GameModeServer:GetMatchMode())
    local teamNum = Server.TeamServer:GetTeamNum()
    local isCaptain = Server.TeamServer:IsCaptial()
    local state = Server.TeamServer:GetReadyState()
    local bPrepareComplete = Server.TeamServer:HasState(state, TeamMemberState.MemPrepareComplete)
    if 2 <= teamNum and bPrepareComplete then
      Module.ArmedForce:MarkOutfitFlowFlag(false)
    end
    self:_RefreshPrepareOptionPanels()
  end
  if IsHD() then
    self._wtSeasonBtn:SetIsMp(self._bIsMp)
  end
end

-- Original source =?, lines 226-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetMpOrSOL]
HallPrepareRegionHD.SetMpOrSOL__L226_231 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  if L2_1 then
    L2_1 = _ENV
    L3_1 = A0_1
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE1_
  L3_1 = A0_1
  L2_1(L3_1)
end

-- Original source =?, lines 234-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnShow]
HallPrepareRegionHD.OnShow = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 243-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetNavGroup]
HallPrepareRegionHD.SetNavGroup = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = _ENV
  if L2_1 then
    L2_1 = _ENV
    L3_1 = A0_1
    L4_1 = A1_1
    L2_1(L3_1, L4_1)
  end
  L2_1 = _UPVALUE1_
  L3_1 = A0_1
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
end

-- Original source @HallPrepareRegionHD.lua, lines 247-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnShowBegin]
HallPrepareRegionHD.OnShowBegin = function(self)
  self:PlayInAnim()
  if IsHD() then
    self:_EnableGamepadFeature()
  end
  if IsConsole() and self._wtPlatIcon and self._wtPlatLocText then
    local crossplayState = Server.TeamServer:GetCrossplayState()
    self:_OnCrossPlayStateChanged(crossplayState)
    self:_OnCrossPlayChanged()
    local imagePath
    local bCrossPlay = not Server.RoleInfoServer:IsCrossPlayDisabled()
    if bCrossPlay then
      imagePath = Module.Friend.Config.PlatCommonImage.GamepadIcon
    else
      imagePath = Module.Friend.Config.PlatIcon[Server.AccountServer:GetPlatIdType()]
      if IsPS5Family() then
        self._wtPlatIcon:SetColorAndOpacity(FLinearColor(1, 1, 1, 1))
      end
    end
    self._wtPlatIcon:AsyncSetImagePath(imagePath, false)
  end
end

-- Original source =?, lines 251-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_RefreshRankWidget]
HallPrepareRegionHD.RefreshRankWidget = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._wtRankItemOS
  if L2_1 then
    L2_1 = A0_1._wtRankItemOS
    L2_1 = L2_1.Refresh
    if L2_1 then
      L2_1 = A0_1._wtRankItemOS
      L3_1 = L2_1
      L2_1 = L2_1.Refresh
      L2_1(L3_1)
      return
    end
  end
  L2_1 = _ENV
  if L2_1 then
    L2_1 = _ENV
    L3_1 = A0_1
    L4_1 = A1_1
    return L2_1(L3_1, L4_1)
  end
end

-- Original source =?, lines 262-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnRankMatchChanged]
HallPrepareRegionHD.OnRankMatchChanged = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = A0_1._wtRankItemOS
  if L2_1 then
    return
  end
  L2_1 = _ENV
  if L2_1 then
    L2_1 = _ENV
    L3_1 = A0_1
    L4_1 = A1_1
    return L2_1(L3_1, L4_1)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 278-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnHideBegin]
HallPrepareRegionHD.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 285-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnShow].<upvalue:(*no name)>
HallPrepareRegionHD.OnShow__L285_304 = function(self)
  logwarning("HallPrepareRegionHD OnShow")
  self:_RefreshRankWidget()
  if self._bIsMp then
    self:_RefreshPrepareOptionPanels()
  else
    Server.GameModeServer:SendPrepareMapBoard()
    self:_RefreshMutilPersonInfo()
    self:_RefreshSkinInfo(true)
    self:_OnPrepareStateRefreshed()
  end
  if Server.GameModeServer:GetNeedPlayChangeModeAnim() then
    Server.GameModeServer:SetNeedPlayChangeModeAnim(false)
    self:PlayMapRefreshAnim()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 306-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnHide]
HallPrepareRegionHD.OnHide = function(self)
  self:CancelSOLChallengeSignUpTip()
  if DFHD_LUA == 0 and self._wtTipHandle then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
  if self._hResetSkinClickHandler then
    Timer.CancelDelay(self._hResetSkinClickHandler)
    self._hResetSkinClickHandler = nil
  end
  self:ResetSkinCheckBoxClick()
  if self._hResetStartClickHandler then
    Timer.CancelDelay(self._hResetStartClickHandler)
    self._hResetStartClickHandler = nil
  end
  self:ResetStartClick()
end

-- Original source @HallPrepareRegionHD.lua, lines 324-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RegTDMMapReddot]
HallPrepareRegionHD.RegTDMMapReddot = function(self)
  loginfo("HallPrepareRegionHD:RegTDMMapReddot")
  local reddotData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.TDMMap, "")
  if reddotData then
    self._mapReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtMapReddotCanvas, {
      {reddotData = reddotData}
    })
    if self._mapReddot and self._mapReddot.SetZOrder then
      self._mapReddot:SetZOrder(99)
    end
  else
    logerror("HallPrepareRegionHD:RegTDMMapReddot, reddotData is nil!!!")
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 338-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:PlayInAnim]
HallPrepareRegionHD.PlayInAnim = function(self)
end

-- Original source @HallPrepareRegionHD.lua, lines 347-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:PlayMapRefreshAnim]
HallPrepareRegionHD.PlayMapRefreshAnim = function(self)
  self:PlayTypeAnimation(self.WBP_Hall_Start_Pc_Refresh, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @HallPrepareRegionHD.lua, lines 351-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnRelayConnected]
HallPrepareRegionHD.OnRelayConnected = function(self)
  self:_OnPrepareStateRefreshed()
end

-- Original source @HallPrepareRegionHD.lua, lines 355-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnClose]
HallPrepareRegionHD.OnClose = function(self)
  loginfo("HallPrepareRegionHD:OnClose")
  if self._prepareHandler then
    Timer.CancelDelay(self._prepareHandler)
    self._prepareHandler = nil
    if isvalid(self) and self._wtStartBtn then
      self._wtStartBtn:Visible()
    end
  end
  if not self._bIsMp then
    if self._CheckHandler then
      Timer.CancelDelay(self._CheckHandler)
      self._CheckHandler = nil
    end
    Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
  end
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  Facade.UIManager.Events.evtOnCultureChanged:RemoveListener(self._OnCultureChanged, self)
  if IsConsole() then
    self:AddLuaEvent(Server.RoleInfoServer.Events.evtCrossPlayChanged, self._OnCrossPlayChanged, self)
    Facade.ProtoManager:RemoveNtfListener("CSTeamBaseInfoChangeNtf", self._OnCSTeamBaseInfoChangeNtf, self)
  end
  self:RemoveAllLuaEvent()
  self.prepareLogic.RemoveEvents()
  if self._mapReddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._mapReddot)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 396-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnRankTipBtnClicked]
HallPrepareRegionHD.OnRankTipBtnClicked = function(self)
  if not self._wtTipHandle then
    if self._bIsMp then
      self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.IrisSafeHouse.Config.Loc.ScoreTipText, self._wtDFTipsAnchor)
    else
      self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.IrisSafeHouse.Config.Loc.RankTipText, self._wtDFTipsAnchor)
    end
  else
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 411-413.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ShowCommonMessageWithAnchor]
HallPrepareRegionHD.ShowCommonMessageWithAnchor = function(self, content, tipsAnchor)
  return Module.CommonTips:ShowCommonMessageWithAnchor(content, tipsAnchor)
end

-- Original source @HallPrepareRegionHD.lua, lines 415-417.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RemoveCommonMessageWithAnchor]
HallPrepareRegionHD.RemoveCommonMessageWithAnchor = function(self, handle, tipsAnchor)
  Module.CommonTips:RemoveCommonMessageWithAnchor(handle, tipsAnchor)
end

-- Original source @HallPrepareRegionHD.lua, lines 419-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnHovered]
HallPrepareRegionHD.OnHovered = function(self)
  if self.Points == 1 then
    if self._bIsMp then
      self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.IrisSafeHouse.Config.Loc.ScoreTipText, self._wtDFTipsAnchor)
    else
      self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.IrisSafeHouse.Config.Loc.RankTipText, self._wtDFTipsAnchor)
    end
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 431-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnUnhovered]
HallPrepareRegionHD.OnUnhovered = function(self)
  if self._wtTipHandle then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 438-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_InitEvents]
HallPrepareRegionHD.InitEvents = function(self)
  self.prepareLogic.InitEvents()
  if self._bIsMp then
    self:AddLuaEvent(Module.BattlefieldEntry.Config.evtBattlefieldEntryModesChanged, self.OnMapChanged, self)
    self:AddLuaEvent(Server.MatchServer.Events.evtPrepareJoinMatch, self._OnPrepareJoinMatchMP, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self._RefreshMapName, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self._RefreshMapName, self)
    self:AddLuaEvent(Module.BattlefieldEntry.Config.evtPrepareStateChanged, self._OnPrepareStateChanged, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtTeamModesChanged, self._OnTeamModesChanged, self)
  else
    self:AddLuaEvent(Module.Team.Config.evtIsInTeamChanged, self._OnIsInTeamChanged, self)
    self:AddLuaEvent(Module.ArmedForce.Config.evtOnSetOutfitFlag, self._OnOutfitFlagChanged, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtAutoMatchChanged, self._OnAutoMatchChanged, self)
    self:AddLuaEvent(Server.GameModeServer.Events.evtMatchModeUpdated, self._OnMatchModeUpdated, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtJoinTeam, self._OnJoinTeam, self)
    self:AddLuaEvent(Module.IrisSafeHouse.Config.evtPrepareStateChanged, self._OnPrepareStateChanged, self)
    Facade.ProtoManager:AddNtfListener("CSTeamUnreadyNtf", self.OnCSTeamUnreadyNtf, self)
    self:AddLuaEvent(Server.GameModeServer.Events.evtOnChangeMultiPersonState, self._RefreshMutilPersonInfo, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtYouLeaveTeam, self._OnSOLExitTeam, self)
    self:AddLuaEvent(Server.MatchServer.Events.evtPrepareJoinMatch, self._OnPrepareJoinMatchSOL, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtYouAreKicked, self._OnSOLKicked, self)
    self:AddLuaEvent(Server.GameModeServer.Events.evtOnRankEnableRes, self.OnEnableRankRes, self)
    self:AddLuaEvent(Server.TeamServer.Events.evtTeamInfosUpdated, self._OnTeamInfosUpdated, self)
    self:AddLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnGetSOLChallengePlayerRollRoundInfo, self._OnGetSOLChallengeInfo, self)
    self:AddLuaEvent(Module.SandBoxMap.Config.evtOnSOLChallengeSignUpTip, self._OnSOLChallengeSignUpTip, self)
    self:AddLuaEvent(Server.LobbySOLChallengeServer.Events.evtOnRollRoundPlayerInfoUpdated, self._OnSOLChallengeMemberSettled, self)
  end
  self:AddLuaEvent(Server.TeamServer.Events.evtRankMatchChanged, self._OnRankMatchChangedNtf, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtMatchRankUnlockNtf, self._ShowModuleNtf, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtCaptialChanged, self._OnCaptialChanged, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtStartMatching, self._OnStartMatching, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtEndMatching, self._OnEndMatching, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtMatchFailedTip, self._OnMatchFailedTip, self)
  self:AddLuaEvent(Server.TeamServer.Events.evtTeamCreated, self._OnTeamCreated, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  Facade.UIManager.Events.evtOnCultureChanged:AddListener(self._OnCultureChanged, self)
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  if IsConsole() then
    Facade.ProtoManager:AddNtfListener("CSTeamBaseInfoChangeNtf", self._OnCSTeamBaseInfoChangeNtf, self)
  end
  if IsConsole() or IsHD() then
    self:AddLuaEvent(Module.Chat.Config.evtOnFrontChatMainPanelEnter, self._OnFrontChatMainPanelEnter, self)
    self:AddLuaEvent(Module.Chat.Config.evtOnFrontChatMainPanelExit, self._OnFrontChatMainPanelExiting, self)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 495-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnCSTeamBaseInfoChangeNtf]
HallPrepareRegionHD.OnCSTeamBaseInfoChangeNtf = function(self, ntf)
  local changeType = ntf.Type
  if changeType == TeamChangeType.CrossPlayPlayStateChange then
    self:_OnCrossPlayStateChanged(ntf.cross_play_state)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnFrontChatMainPanelEnter]
HallPrepareRegionHD.OnFrontChatMainPanelEnter = function(self)
  self._bEnterChatPanel = true
end

-- Original source @HallPrepareRegionHD.lua, lines 506-509.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnFrontChatMainPanelExiting]
HallPrepareRegionHD.OnFrontChatMainPanelExiting = function(self)
  self._bEnterChatPanel = false
  self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
end

-- Original source @HallPrepareRegionHD.lua, lines 511-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnCrossPlayStateChanged]
HallPrepareRegionHD.OnCrossPlayStateChanged = function(self, value)
  if not value or value == TeamCrossPlayPlayState.TeamCrossPlayPlayStateNone then
    self:_OnCrossPlayChanged()
    return
  end
  local Text = ""
  if value == TeamCrossPlayPlayState.TeamCrossPlayPlayStateOnlyPS then
    Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_OnlyPS
  elseif value == TeamCrossPlayPlayState.TeamCrossPlayPlayStateOnlyXBox then
    Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_OnlyXbox
  elseif value == TeamCrossPlayPlayState.TeamCrossPlayPlayStateConsole then
    Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_Console
  elseif value == TeamCrossPlayPlayState.TeamCrossPlayPlayStateCrossPC then
    Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_CrossPC
  elseif value == TeamCrossPlayPlayState.TeamCrossPlayPlayStateConflict then
    Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_Conflict
  end
  self._wtPlatLocText:SetText(Text)
end

-- Original source @HallPrepareRegionHD.lua, lines 533-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnCrossPlayChanged]
HallPrepareRegionHD.OnCrossPlayChanged = function(self)
  local crossplayState = Server.TeamServer:GetCrossplayState()
  if crossplayState and crossplayState ~= TeamCrossPlayPlayState.TeamCrossPlayPlayStateNone then
    return
  end
  local Text = ""
  if Server.RoleInfoServer:IsCrossPlayDisabled() then
    if IsXboxSeries() then
      Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_OnlyXbox
    elseif IsPS5Family() then
      Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_OnlyPS
    end
  elseif Server.RoleInfoServer:IsCrossPlayWithConsole() then
    Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_Console
  elseif Server.RoleInfoServer:IsCrossPlayWithPC() then
    Text = Module.IrisSafeHouse.Config.Loc.CrossplayStateTip_CrossPC
  end
  self._wtPlatLocText:SetText(Text)
end

-- Original source @HallPrepareRegionHD.lua, lines 557-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnHandleMouseButtonUpEvent]
HallPrepareRegionHD.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  self:CancelSOLChallengeSignUpTip()
end

-- Original source @HallPrepareRegionHD.lua, lines 561-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_InitStateMap]
HallPrepareRegionHD.InitStateMap = function(self)
  self._stateMap = self.prepareLogic.GetStateMap()
end

-- Original source @HallPrepareRegionHD.lua, lines 565-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnAnimFinished]
HallPrepareRegionHD.OnAnimFinished = function(self, anim)
  if anim == self.Type2_Type4 or anim == self.Type3_Type4 or anim == self.Type5_Type4 or anim == self.Type1_Type4 then
    loginfo("[HallPrepareRegionHD] play set type:4")
    self:SetType(4)
    if self:IsAnimationPlaying(self.WBP_Hall_StartPC_loop) then
      self:StopAnimation(self.WBP_Hall_StartPC_loop)
    end
    self:PlayAnimation(self.WBP_Hall_StartPC_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  elseif anim == self.Type2_Type3 or anim == self.Type4_Type3 then
    loginfo("[HallPrepareRegionHD] play set type:3")
    self:SetType(3)
  elseif anim == self.Type3_Type2 or anim == self.Type4_Type2 then
    loginfo("[HallPrepareRegionHD] play set type:2")
    self:SetType(2)
  elseif anim == self.Type1_Type5 or anim == self.Type4_Type5 then
    loginfo("[HallPrepareRegionHD] play set type:5")
    self:SetType(5)
  elseif anim == self.Type4_Type1 or anim == self.Type5_Type1 then
    loginfo("[HallPrepareRegionHD] play set type:1")
    self:SetType(1)
  end
  self:RefreshHallFocus()
end

-- Original source @HallPrepareRegionHD.lua, lines 589-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:PlayTypeAnimation]
HallPrepareRegionHD.PlayTypeAnimation = function(self, animation, startTime, loopNumber, playMode, speedScale, bRestoreState)
  self:StopAllAnimations()
  self:PlayAnimation(animation, startTime, loopNumber, playMode, speedScale, bRestoreState)
end

-- Original source @HallPrepareRegionHD.lua, lines 594-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SkipAllAnimation]
HallPrepareRegionHD.SkipAllAnimation = function(self)
  loginfo("[HallPrepareRegionHD] SkipAllAnimation")
  if self:IsAnimationPlaying(self.Type1_Type4) then
    self:SkipAnimation(self.Type1_Type4)
  end
  if self:IsAnimationPlaying(self.Type2_Type4) then
    self:SkipAnimation(self.Type2_Type4)
  end
  if self:IsAnimationPlaying(self.Type3_Type4) then
    self:SkipAnimation(self.Type3_Type4)
  end
  if self:IsAnimationPlaying(self.Type5_Type4) then
    self:SkipAnimation(self.Type5_Type4)
  end
  if self:IsAnimationPlaying(self.Type2_Type3) then
    self:SkipAnimation(self.Type2_Type3)
  end
  if self:IsAnimationPlaying(self.Type3_Type2) then
    self:SkipAnimation(self.Type3_Type2)
  end
  if self:IsAnimationPlaying(self.Type4_Type2) then
    self:SkipAnimation(self.Type4_Type2)
  end
  if self:IsAnimationPlaying(self.Type4_Type3) then
    self:SkipAnimation(self.Type4_Type3)
  end
  if self:IsAnimationPlaying(self.Type4_Type5) then
    self:SkipAnimation(self.Type4_Type5)
  end
  if self:IsAnimationPlaying(self.Type1_Type5) then
    self:SkipAnimation(self.Type1_Type5)
  end
  if self:IsAnimationPlaying(self.Type4_Type1) then
    self:SkipAnimation(self.Type4_Type1)
  end
  if self:IsAnimationPlaying(self.Type5_Type1) then
    self:SkipAnimation(self.Type5_Type1)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 634-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnPrepareStateChanged]
HallPrepareRegionHD.OnPrepareStateChanged = function(self, state, preState)
  loginfo(string.format("[HallPrepareRegionHD] in team:%s,teamnum>1:%s,isCaptial:%s,isready:%s", Server.TeamServer:IsInTeam(), Server.TeamServer:GetTeamNum() > 1, Server.TeamServer:IsCaptial(), Server.TeamServer:IsReady()))
  loginfo("HallPrepareRegionHD:_OnPrepareStateChanged", tostring(state), tostring(preState))
  if self._bIsMp then
    self:RefreshWidgetsMP(preState, state)
  else
    self:RefreshWidgetsSOL(preState, state)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 653-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetPrepareState]
HallPrepareRegionHD.SetPrepareState = function(self, newState)
  self.prepareLogic.SetPrepareState(newState)
end

-- Original source @HallPrepareRegionHD.lua, lines 658-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:GetPrepareState]
HallPrepareRegionHD.GetPrepareState = function(self)
  return self.prepareLogic.GetPrepareState()
end

-- Original source @HallPrepareRegionHD.lua, lines 662-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RefreshWidgetsSOL]
HallPrepareRegionHD.RefreshWidgetsSOL = function(self, preState, state)
  loginfo("HallPrepareRegionHD:RefreshWidgetsSOL")
  if Server.GameModeServer:CheckNeedArmedForce() then
    self:RefreshWidgetsSOLWithArmedForce(preState, state)
  else
    self:RefreshWidgetsSOLNoArmedForce(preState, state)
  end
  local stateInfo = self._stateMap[state]
  local startText = stateInfo.fGetStartButtonText()
  loginfo("[HallPrepareRegionHD] sol set Starttext:", startText)
  self._wtPrepareBtnText:SetText(startText)
  self._wtSmallPrepareBtnText:SetText(startText)
  self:CheckShowLoadout()
  self:CheckShowMap()
  self:CheckNeedHideAutoAppendMember()
  self:_RefreshRankWidget()
  self:_RefreshMutilPersonInfo()
  self:ShowMutilPersonIcon(true)
  self.curState = state
end

-- Original source @HallPrepareRegionHD.lua, lines 687-768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RefreshWidgetsSOLWithArmedForce]
HallPrepareRegionHD.RefreshWidgetsSOLWithArmedForce = function(self, preState, state)
  loginfo("[HallPrepareRegionHD] RefreshWidgetsSOLWithArmedForce")
  local Config = self.prepareLogic.GetConfig()
  local prepareState = state
  if prepareState == Config.EMathingState.AdvanceSettle then
    self:SetType(1)
    self:SOLChallengeSettlement(true)
  else
    self:SOLChallengeSettlement(false)
  end
  if prepareState == Config.EMathingState.Go then
    if preState == Config.EMathingState.Matching then
      self:StopAnimation(self.WBP_Hall_StartPC_loop)
      loginfo("[HallPrepareRegionHD] play Type anim:4-2")
      self:PlayTypeAnimation(self.Type4_Type2, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState == Config.EMathingState.Cancelready then
      loginfo("[HallPrepareRegionHD] play go Type anim:3-2")
      self:PlayTypeAnimation(self.Type3_Type2, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol go set type:2")
      if preState ~= Config.EMathingState.Go then
        self:SkipAllAnimation()
      end
      self:SetType(2)
    end
  elseif prepareState == Config.EMathingState.Ready then
    if preState == Config.EMathingState.Cancelready then
      loginfo("[HallPrepareRegionHD] play Type anim:3-2")
      self:PlayTypeAnimation(self.Type3_Type2, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState == Config.EMathingState.TeammateMatching then
      loginfo("[HallPrepareRegionHD] play member Type anim:4-2")
      self:PlayTypeAnimation(self.Type4_Type2, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol ready set type:2")
      if preState ~= Config.EMathingState.Ready then
        self:SkipAllAnimation()
      end
      self:SetType(2)
    end
  elseif prepareState == Config.EMathingState.Cancelready then
    if preState == Config.EMathingState.TeammateMatching then
      self:StopAnimation(self.WBP_Hall_StartPC_loop)
      loginfo("[HallPrepareRegionHD] play Type anim:4-3")
      self:PlayTypeAnimation(self.Type4_Type3, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState == Config.EMathingState.Ready then
      loginfo("[HallPrepareRegionHD] play Type anim:2-3")
      self:PlayTypeAnimation(self.Type2_Type3, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol Cancelready set type:3")
      if preState ~= Config.EMathingState.Cancelready then
        self:SkipAllAnimation()
      end
      self:SetType(3)
    end
  elseif prepareState == Config.EMathingState.Prepare then
    loginfo("[HallPrepareRegionHD] play sol prepare set type:1")
    self:SetType(1)
  elseif prepareState == Config.EMathingState.Matching then
    if preState ~= Config.EMathingState.Matching then
      loginfo("[HallPrepareRegionHD] play Type anim:2-4")
      self:PlayTypeAnimation(self.Type2_Type4, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol Matching set type:4")
      self:SetType(4)
    end
  elseif prepareState == Config.EMathingState.TeammateMatching then
    if preState ~= Config.EMathingState.TeammateMatching then
      loginfo("[HallPrepareRegionHD] play Type anim:3-4")
      self:PlayTypeAnimation(self.Type3_Type4, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol TeammateMatching set type:4")
      self:SetType(4)
    end
  elseif prepareState == Config.EMathingState.ExitSOLChallenge then
    self:SetType(1)
    self:SetType(5)
  end
  self:RefreshHallFocus()
end

-- Original source @HallPrepareRegionHD.lua, lines 770-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RefreshWidgetsSOLNoArmedForce]
HallPrepareRegionHD.RefreshWidgetsSOLNoArmedForce = function(self, preState, state)
  loginfo("[HallPrepareRegionHD] RefreshWidgetsSOLNoArmedForce")
  self:SOLChallengeSettlement(false)
  local Config = self.prepareLogic.GetConfig()
  local prepareState = state
  if prepareState == Config.EMathingState.Go then
    if preState == Config.EMathingState.Matching then
      self:StopAnimation(self.WBP_Hall_StartPC_loop)
      loginfo("[HallPrepareRegionHD] play Type anim:4-1")
      self:PlayTypeAnimation(self.Type4_Type1, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState == Config.EMathingState.Cancelready then
      loginfo("[HallPrepareRegionHD] play go Type anim:5-1")
      self:PlayTypeAnimation(self.Type5_Type1, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol go set type:1")
      if preState ~= Config.EMathingState.Go then
        self:SkipAllAnimation()
      end
      self:SetType(1)
    end
  elseif prepareState == Config.EMathingState.Ready then
    if preState == Config.EMathingState.Cancelready then
      loginfo("[HallPrepareRegionHD] play Type anim:5-1")
      self:PlayTypeAnimation(self.Type5_Type1, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState == Config.EMathingState.TeammateMatching then
      loginfo("[HallPrepareRegionHD] play member Type anim:4-1")
      self:PlayTypeAnimation(self.Type4_Type1, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol ready set type:1")
      if preState ~= Config.EMathingState.Ready then
        self:SkipAllAnimation()
      end
      self:SetType(1)
    end
  elseif prepareState == Config.EMathingState.Cancelready then
    if preState == Config.EMathingState.TeammateMatching then
      self:StopAnimation(self.WBP_Hall_StartPC_loop)
      loginfo("[HallPrepareRegionHD] play Type anim:4-5")
      self:PlayTypeAnimation(self.Type4_Type5, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState == Config.EMathingState.Ready then
      loginfo("[HallPrepareRegionHD] play Type anim:1-5")
      self:PlayTypeAnimation(self.Type1_Type5, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol Cancelready set type:5")
      if preState ~= Config.EMathingState.Cancelready then
        self:SkipAllAnimation()
      end
      self:SetType(5)
    end
  elseif prepareState == Config.EMathingState.Prepare then
    loginfo("[HallPrepareRegionHD] play sol prepare set type:1")
    self:SetType(1)
  elseif prepareState == Config.EMathingState.Matching then
    if preState ~= Config.EMathingState.Matching then
      loginfo("[HallPrepareRegionHD] play Type anim:1-4")
      self:PlayTypeAnimation(self.Type1_Type4, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol Matching set type:4")
      self:SetType(4)
    end
  elseif prepareState == Config.EMathingState.TeammateMatching then
    if preState ~= Config.EMathingState.TeammateMatching then
      loginfo("[HallPrepareRegionHD] play Type anim:5-4")
      self:PlayTypeAnimation(self.Type5_Type4, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play sol TeammateMatching set type:4")
      self:SetType(4)
    end
  end
  self:RefreshHallFocus()
end

-- Original source @HallPrepareRegionHD.lua, lines 847-925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RefreshWidgetsMP]
HallPrepareRegionHD.RefreshWidgetsMP = function(self, preState, state)
  local Config = self.prepareLogic.GetConfig()
  local teamNum = Server.TeamServer:GetTeamNum()
  local prepareState = state
  if prepareState == Config.EPrepareType.Ready then
    if preState == Config.EPrepareType.Matching then
      self:StopAnimation(self.WBP_Hall_StartPC_loop)
      loginfo("[HallPrepareRegionHD] play Type anim:4-5")
      self:PlayTypeAnimation(self.Type4_Type5, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState ~= Config.EPrepareType.Ready then
      loginfo("[HallPrepareRegionHD] play Type anim:1-5")
      self:PlayTypeAnimation(self.Type1_Type5, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play mp Ready set type:5")
      self:SetType(5)
    end
  elseif prepareState == Config.EPrepareType.Matching then
    if preState == Config.EPrepareType.Captain then
      loginfo("[HallPrepareRegionHD] play Type anim:1-4")
      self:PlayTypeAnimation(self.Type1_Type4, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState == Config.EPrepareType.Ready then
      loginfo("[HallPrepareRegionHD] play Type anim:5-4")
      self:PlayTypeAnimation(self.Type5_Type4, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play mp Matching set type:4")
      if preState ~= Config.EPrepareType.Matching then
        self:SkipAllAnimation()
      end
      self:SetType(4)
    end
  elseif prepareState == Config.EPrepareType.Captain then
    if preState == Config.EPrepareType.Matching then
      self:StopAnimation(self.WBP_Hall_StartPC_loop)
      loginfo("[HallPrepareRegionHD] play Type anim:4-1")
      self:PlayTypeAnimation(self.Type4_Type1, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    elseif preState == Config.EPrepareType.Ready then
      loginfo("[HallPrepareRegionHD] play Type anim:5-1")
      self:PlayTypeAnimation(self.Type5_Type1, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play mp captain set type:1")
      if preState ~= Config.EPrepareType.Captain then
        self:SkipAllAnimation()
      end
      self:SetType(1)
    end
  elseif prepareState == Config.EPrepareType.NotReady then
    if preState == Config.EPrepareType.Ready then
      loginfo("[HallPrepareRegionHD] play Type anim:5-1")
      self:PlayTypeAnimation(self.Type5_Type1, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      loginfo("[HallPrepareRegionHD] play mp notready set type:1")
      if preState ~= Config.EPrepareType.NotReady then
        self:SkipAllAnimation()
      end
      self:SetType(1)
    end
  end
  local stateInfo = self._stateMap[prepareState]
  local startText = stateInfo.fGetStartButtonText()
  loginfo("[HallPrepareRegionHD] mp set Starttext:", startText)
  self._wtPrepareBtnText:SetText(startText)
  local fromState = self._stateMap[preState]
  local toState = self._stateMap[state]
  if fromState.fLeave then
    trycall(fromState.fLeave)
  end
  if toState.fEnter then
    trycall(toState.fEnter)
  end
  self:_RefreshRankWidget()
  self:RefreshHallFocus()
  self.curState = prepareState
end

-- Original source @HallPrepareRegionHD.lua, lines 927-932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnStartMatching]
HallPrepareRegionHD.OnStartMatching = function(self)
  loginfo("[HallPrepareRegionHD] _OnStartMatching")
  if not Server.TeamServer:IsMember() then
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 934-950.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnPrepareJoinMatchSOL]
HallPrepareRegionHD.OnPrepareJoinMatchSOL = function(self)
  self._wtStartBtn:HitTestInvisible()
  if self._prepareHandler then
    Timer.CancelDelay(self._prepareHandler)
    self._prepareHandler = nil
  end
  self._prepareHandler = Timer.DelayCall(5, function()
    if isvalid(self) and self._wtStartBtn then
      self._wtStartBtn:Visible()
    end
  end)
end

-- Original source @HallPrepareRegionHD.lua, lines 952-957.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnEndMatching]
HallPrepareRegionHD.OnEndMatching = function(self)
  loginfo("[HallPrepareRegionHD] _OnEndMatching")
  if not Server.TeamServer:IsMember() then
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 959-964.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnPrepareStateRefreshed]
HallPrepareRegionHD.OnPrepareStateRefreshed = function(self)
  loginfo("[HallPrepareRegionHD]:_OnPrepareStateRefreshed")
  if self.prepareLogic then
    self.prepareLogic.OnPrepareStateRefreshed()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 967-979.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnAutoMatchOptionChanged]
HallPrepareRegionHD.OnAutoMatchOptionChanged = function(self, bIsChecked)
  if Server.TeamServer:IsInTeam() then
    Server.TeamServer:SetAutoMatchTeamMates(bIsChecked)
    Server.TeamServer:AsyncChangeTeamMatchMode(Server.TeamServer:GetTeamID(), Server.GameModeServer:GetMatchModes(), Server.TeamServer:GetAutoMatchTeamMates())
  else
    Module.Team:SetUserMatchTeammateState(bIsChecked)
    Server.TeamServer:SetAutoMatchTeamMates(bIsChecked)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 981-987.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnLoadbtnCicked]
HallPrepareRegionHD.OnLoadbtnCicked = function(self)
  if not self._wtLoadoutbtn:IsVisible() then
    return
  end
  LogAnalysisTool.SignButtonClicked(10030026)
  Module.ArmedForce:ShowMainPanel()
end

-- Original source @HallPrepareRegionHD.lua, lines 989-999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_RetrieveOutfitState]
HallPrepareRegionHD.RetrieveOutfitState = function(self)
  local Srv = Server.TeamServer
  local state = Srv:GetReadyState()
  if Srv:HasState(state, TeamMemberState.MemPrepareComplete) and Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
    logwarning("[darc]", "prepared bit set, MarkOutfitFlowFlag")
    Module.ArmedForce:MarkOutfitFlowFlag(false)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1002-1011.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnIsInTeamChanged]
HallPrepareRegionHD.OnIsInTeamChanged = function(self, bIsInTeam)
  if not bIsInTeam then
    self:_OnAutoMatchChanged(Module.Team:GetMatchTeammateState())
    Server.TeamServer:SetAutoMatchTeamMates(Module.Team:GetMatchTeammateState())
  else
    self:_OnAutoMatchChanged(Server.TeamServer:GetAutoMatchTeamMates())
  end
  self:_OnPrepareStateRefreshed()
end

-- Original source @HallPrepareRegionHD.lua, lines 1013-1025.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnOutfitFlagChanged]
HallPrepareRegionHD.OnOutfitFlagChanged = function(self)
  if Server.TeamServer:IsInTeam() then
    if Module.ArmedForce:HasOutfitFlowFlag() then
      Server.TeamServer:PinTeamStates(true, TeamMemberState.MemPrepareComplete)
    else
      Server.TeamServer:PinTeamStates(false, TeamMemberState.MemPrepareComplete)
    end
  end
  if DFHD_LUA ~= 1 then
    self:_ChecktoPlayMarkOutfitAnim()
  end
  self:_OnPrepareStateRefreshed()
end

-- Original source @HallPrepareRegionHD.lua, lines 1028-1039.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnAutoMatchChanged]
HallPrepareRegionHD.OnAutoMatchChanged = function(self, IsAutoMatch)
  if Server.TeamServer:GetTeamNum() <= 1 or Server.TeamServer:IsCaptial() then
    logerror("HallPrepareRegionHD:_OnAutoMatchChanged AutoMatchChecked set", IsAutoMatch, Module.Team:GetMatchTeammateState())
    Module.Team:SetUserMatchTeammateState(IsAutoMatch)
  end
  self._bAutoMatchChecked = IsAutoMatch
  self._wtAutoMatchWidget:SetIsChecked(Module.Team:GetMatchTeammateState(), false)
  logerror("HallPrepareRegionHD:_OnAutoMatchChanged AutoMatchChecked", IsAutoMatch, Module.Team:GetMatchTeammateState())
  if Server.TeamServer:IsMember() then
    self:SetAutoMatchGrey(true)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1041-1054.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnJoinTeam]
HallPrepareRegionHD.OnJoinTeam = function(self, teamId)
  loginfo("Player Joined team")
  Module.ArmedForce:ClearOutfitFlowFlag()
  self:_RefreshRankWidget()
  self:_RefreshMutilPersonInfo()
  self:_RefreshSkinInfo(false)
  if not self._bIsMp and not Server.GameModeServer:GetMultiPerson() then
    Module.SandBoxMap:ResetMultiState()
    Server.GameModeServer:SetMultiPerson(true)
    Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.SingleToTeamText)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1057-1070.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnMatchModeUpdated]
HallPrepareRegionHD.OnMatchModeUpdated = function(self, matchMode)
  loginfo("[HallPrepareRegionHD] _OnMatchModeUpdated is sol:", matchMode and matchMode.game_rule == MatchGameRule.SOLGameRule)
  if matchMode and matchMode.map_id ~= 0 and matchMode.game_rule ~= MatchGameRule.SOLGameRule then
    Server.TeamServer:EnableSOLRankMatch(false)
    if Server.TeamServer:IsCaptial() then
      Server.TeamServer:SendEnableRankMatch()
    end
  end
  self:_RefreshMapInfo(matchMode)
  self:_RefreshSkinInfo(false)
end

-- Original source @HallPrepareRegionHD.lua, lines 1073-1159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_RefreshMapInfo]
HallPrepareRegionHD.RefreshMapInfo = function(self, matchMode)
  if Server.GameModeServer:CheckMatchModeIsBlackHawkDown(matchMode) then
    logwarning("[HallPrepareRegionHD] matchMode is blackhawkdown,need reset unkown")
    matchMode = Server.GameModeServer:GetUnknownGameMode()
    Server.GameModeServer:SetMatchMode(matchMode)
    Server.GameModeServer:SetMatchModes({matchMode})
  end
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() and Server.GameModeServer:CheckMatchModeIsSOLChallenge(matchMode) and not Server.TeamServer:IsMember() and not Server.LobbySOLChallengeServer:GetPlayerIsForbidNewMatch() then
    matchMode = Module.LobbySOLChallenge:GetNextMatchMode()
    if table.isempty(matchMode) then
      matchMode = Server.GameModeServer:GetUnknownGameMode()
    end
    if not Server.GameModeServer:CheckSameMatchMode(matchMode, Server.GameModeServer:GetMatchMode()) then
      logwarning("[HallPrepareRegionHD] matchMode is SOLChallenge,need get next")
      if Server.TeamServer:IsCaptial() then
        Server.TeamServer:AsyncChangeTeamMatchMode(Server.TeamServer:GetTeamID(), {matchMode}, Server.TeamServer:GetAutoMatchTeamMates())
      else
        Server.GameModeServer:SetMatchMode(matchMode)
        Server.GameModeServer:SetMatchModes({matchMode})
      end
    end
  end
  local matchModeID = tostring(setdefault(matchMode.match_mode_id, 0))
  logwarning("[HallPrepareRegionHD] _RefreshMapInfo:", matchModeID)
  if matchModeID == 0 then
    logwarning("[HallPrepareRegionHD]:no target mode")
  end
  local Config = self.prepareLogic.GetConfig()
  local newMapName
  local mapImg = "Texture2D'/Game/UI_HD/UIAtlas/System/Hall/Sp/Hall_Sp_Bg_01.Hall_Sp_Bg_01'"
  if matchMode and matchMode.game_rule == MatchGameRule.ArenaGameRule then
    newMapName = Module.GameMode:GetGameRuleName(matchMode.game_rule)
    if Module.IrisSafeHouse.Config.ArenaIcon[matchMode.game_rule] then
      mapImg = Module.IrisSafeHouse.Config.ArenaIcon[matchMode.game_rule]
    end
  else
    if Server.GameModeServer:CheckMatchModeIdIsPoisonMode(matchMode.match_mode_id) then
      newMapName = StringUtil.SequentialFormat(Module.GameMode.Config.Loc.NameFormat, Module.GameMode:GetShortMapNameByMatchModeId(matchMode.match_mode_id), Module.SandBoxMap.Config.Loc.PoisonSubModeText)
    elseif Module.GameMode:CheckMatchModeIdIsSOLChallenge(matchModeID) then
      newMapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeID)
      local mapThumbnailTable = Facade.TableManager:GetTable("MapThumbnailTable")
      for k, v in pairs(mapThumbnailTable) do
        if v.MapID == matchMode.map_id then
          mapImg = v.BigMapIconPath
          break
        end
      end
    else
      newMapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeID, false)
    end
    local pointId = Server.GameModeServer:GetEntranceIdByMatchModeId(matchMode.match_mode_id, Server.GameModeServer:CheckMatchModeIsBossMode(matchMode))
    if Module.IrisSafeHouse.Config.SolValuePointIdHDIcon[pointId] then
      mapImg = Module.IrisSafeHouse.Config.SolValuePointIdHDIcon[pointId][matchMode.sub_mode]
    end
  end
  self._wtMapName:SetText(newMapName or Config.Loc.WithoutTarget)
  self._wtMapImg:AsyncSetImagePath(mapImg)
  self._bNeedPalyMapRefreshAnim = true
  matchMode = matchMode or Server.GameModeServer:GetMatchMode()
  local addMemberType = matchMode.add_member_type
  if addMemberType == MapBoardAddMemberType.MustAddMember then
    self:_OnAutoMatchChanged(true)
  elseif addMemberType == MapBoardAddMemberType.MustNotAddMember then
    self:_OnAutoMatchChanged(false)
  elseif Server.TeamServer:IsMember() then
    self:SetAutoMatchGrey(true)
  else
    self:SetAutoMatchGrey(false)
  end
  self:_RefreshRankWidget()
  self:_RefreshMutilPersonInfo()
  self:CheckNeedHideAutoAppendMember()
end

-- Original source @HallPrepareRegionHD.lua, lines 1166-1169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnSOLChallengeMemberSettled]
HallPrepareRegionHD.OnSOLChallengeMemberSettled = function(self)
  self:_OnPrepareStateRefreshed()
  self:_RefreshMapInfo(Server.GameModeServer:GetMatchMode())
end

-- Original source @HallPrepareRegionHD.lua, lines 1171-1180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnRankMatchChangedNtf]
HallPrepareRegionHD.OnRankMatchChangedNtf = function(self, bEnableRankMatch)
  loginfo(string.format("[HallPrepareRegionHD] _OnRankMatchChangedNtf player:%s Set RankcheckBox:%s", Server.AccountServer:GetPlayerIdStr(), tostring(bEnableRankMatch)))
  self:_OnRankMatchChanged(bEnableRankMatch)
end

-- Original source @HallPrepareRegionHD.lua, lines 1182-1214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnRankMatchChanged].<upvalue:(*no name)>
HallPrepareRegionHD.OnRankMatchChanged__L1182_1214 = function(self, bEnableRankMatch)
  loginfo(string.format("[HallPrepareRegionHD] _OnRankMatchChanged player:%s Set RankcheckBox:%s", Server.AccountServer:GetPlayerIdStr(), tostring(bEnableRankMatch)))
  local bIsLocked, needLevel, unlockTip = self.prepareLogic.CheckRankLockedBySeasonLevel()
  if bIsLocked then
    self._wtRankCheckBox:SetIsChecked(false, false)
    self:RefreshRankTip(false)
    self:SetRankMatchGrey(true, true)
    self._wtRankBtn:Collapsed()
  else
    self._wtRankCheckBox:SetIsChecked(bEnableRankMatch, false)
    self:RefreshRankTip(bEnableRankMatch)
    if Server.TeamServer:IsMember() then
      self:SetRankMatchGrey(true)
      self._wtRankBtn:Visible()
    else
      local matchMode = Server.GameModeServer:GetMatchMode()
      if self._bIsMp or matchMode and matchMode.game_rule == MatchGameRule.SOLGameRule then
        self:SetRankMatchGrey(false)
        self._wtRankBtn:Collapsed()
      else
        self._wtRankCheckBox:SetIsChecked(false, false)
        self:SetRankMatchGrey(true)
        self._wtRankBtn:Visible()
      end
    end
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1216-1219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnCaptialChanged]
HallPrepareRegionHD.OnCaptialChanged = function(self)
  self:_OnPrepareStateRefreshed()
  self:_RefreshRankWidget(true)
end

-- Original source @HallPrepareRegionHD.lua, lines 1221-1223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_ShowModuleNtf]
HallPrepareRegionHD.ShowModuleNtf = function(self)
  self:_RefreshRankWidget()
end

-- Original source @HallPrepareRegionHD.lua, lines 1225-1227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_CheckRankLockedByRankScore]
HallPrepareRegionHD.CheckRankLockedByRankScore = function(self)
  return self.prepareLogic.CheckRankLockedByRankScore()
end

-- Original source @HallPrepareRegionHD.lua, lines 1230-1318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_RefreshRankWidget].<upvalue:(*no name)>
HallPrepareRegionHD.RefreshRankWidget__L1230_1318 = function(self, bCapticalChanged)
  if Server.MatchServer:GetIsMatching() then
    return
  end
  local bIsLocked, needLevel, unlockTip = self.prepareLogic.CheckRankLockedBySeasonLevel()
  if bIsLocked then
    if not Server.TeamServer:IsMember() then
      loginfo("[HallPrepareRegionHD] EnableRankMatch:false by locked!")
      if self._bIsMp then
        Server.TeamServer:EnableMPRankMatch(false)
      else
        Server.TeamServer:EnableSOLRankMatch(false)
      end
    end
  elseif bCapticalChanged and Server.TeamServer:IsCaptial() then
    local bIsChecked = self._wtRankCheckBox:GetIsChecked()
    if self._bIsMp then
      Server.TeamServer:EnableMPRankMatch(bIsChecked)
    else
      Server.TeamServer:EnableSOLRankMatch(bIsChecked)
    end
  end
  if self._bIsMp then
    local isCommanderMode = Module.BattlefieldEntry:CheckIsCommanderMode()
    self:ShowRankWidget(not isCommanderMode)
    if bIsLocked then
      self._wtRankText:SetText(unlockTip)
    else
      self._wtRankText:SetText(Module.IrisSafeHouse.Config.Loc.ScoreMatchText)
    end
  else
    if Server.GameModeServer:CheckMatchModeIsPeakRank() then
      self:ShowRankWidget(false)
    else
      self:ShowRankWidget(true)
    end
    if bIsLocked then
      self._wtRankText:SetText(unlockTip)
    else
      self._wtRankText:SetText(Module.IrisSafeHouse.Config.Loc.RankText)
    end
  end
  if self._bIsMp then
    if Server.TeamServer:GetEnableMPRankMatch() then
      loginfo("[HallPrepareRegionHD] _OnMPRankMatchChanged:true")
      if not Server.TeamServer:IsMember() then
        Server.TeamServer:EnableMPRankMatch(true)
      end
      self:_OnRankMatchChanged(true)
    else
      loginfo("[HallPrepareRegionHD] _OnMPRankMatchChanged:false")
      self:_OnRankMatchChanged(false)
    end
  elseif Server.TeamServer:GetEnableSOLRankMatch() then
    local matchMode = Server.GameModeServer:GetMatchMode()
    if matchMode and matchMode.match_mode_id ~= 0 and matchMode.game_rule == MatchGameRule.SOLGameRule then
      loginfo("[HallPrepareRegionHD] _OnSOLRankMatchChanged:true by sol mode")
      if not Server.TeamServer:IsMember() then
        Server.TeamServer:EnableSOLRankMatch(true)
      end
      self:_OnRankMatchChanged(true)
    elseif matchMode and matchMode.match_mode_id ~= 0 then
      loginfo("[HallPrepareRegionHD] _OnSOLRankMatchChanged:false by raid mode")
      if not Server.TeamServer:IsMember() then
        Server.TeamServer:EnableSOLRankMatch(false)
      end
      self:_OnRankMatchChanged(false)
    else
      loginfo("[HallPrepareRegionHD] _OnSOLRankMatchChanged:true")
      if not Server.TeamServer:IsMember() then
        Server.TeamServer:EnableSOLRankMatch(true)
      end
      self:_OnRankMatchChanged(true)
    end
  else
    loginfo("[HallPrepareRegionHD] _OnSOLRankMatchChanged:false")
    self:_OnRankMatchChanged(false)
  end
  if Server.TeamServer:IsCaptial() then
    Server.TeamServer:SendEnableRankMatch()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1320-1339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RefreshRankTip]
HallPrepareRegionHD.RefreshRankTip = function(self, bIsChecked, bShowWindow, bHighFrequency)
  bShowWindow = setdefault(bShowWindow, false)
  if bIsChecked then
    if not self._bIsMp then
      Server.GameModeServer:CheckCanRankMatch(bShowWindow, bHighFrequency)
    else
      local isSupportTournament = self.prepareLogic.CheckIsSupportTournament()
      if isSupportTournament then
        self:RefreshRankTipBtn(true, true, self:GetReputationAward())
      else
        self:RefreshRankTipBtn(true, false)
        if bShowWindow then
          Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.IrisSafeHouse.Config.Loc.ScoreTipText)
        end
      end
    end
  else
    self:RefreshRankTipBtn(false)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1341-1350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnEnableRankRes]
HallPrepareRegionHD.OnEnableRankRes = function(self, bIsRankEnable, bShowWindow)
  if not bIsRankEnable then
    self:RefreshRankTipBtn(true, false)
    if bShowWindow then
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.IrisSafeHouse.Config.Loc.RankTipText)
    end
  else
    self:RefreshRankTipBtn(true, true, self:GetReputationAward())
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1352-1358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:GetReputationAward]
HallPrepareRegionHD.GetReputationAward = function(self)
  if self._bIsMp then
    return Server.RoleInfoServer:GetTDMReputationRankAward()
  else
    return Server.RoleInfoServer:GetSOLReputationRankAward()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1361-1376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_RefreshMutilPersonInfo]
HallPrepareRegionHD.RefreshMutilPersonInfo = function(self)
  if Server.TeamServer:IsInTeamAndMultiPerson() then
    self:SetMutilPersonIcon(true)
  else
    local mod = 0
    local matchMode = Server.GameModeServer:GetMatchMode()
    if matchMode and matchMode.match_mode_id and matchMode.match_mode_id ~= 0 then
      mod = matchMode.match_mode_id % 10
    end
    if mod == 3 or Server.GameModeServer:GetMultiPerson() then
      self:SetMutilPersonIcon(true)
    else
      self:SetMutilPersonIcon(false)
    end
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1378-1395.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ShowMutilPersonIcon]
HallPrepareRegionHD.ShowMutilPersonIcon = function(self, bShow)
  bShow = setdefault(bShow, true)
  if not bShow then
    self._wtMultiPersonImg:Collapsed()
    if self._bIsMp then
      self._wtMPMapSelectIcon:SelfHitTestInvisible()
    else
      self._wtMPMapSelectIcon:Collapsed()
    end
  else
    if Server.GameModeServer:HasSelectMapOrMapIsValid() then
      self._wtMultiPersonImg:SelfHitTestInvisible()
    else
      self._wtMultiPersonImg:Collapsed()
    end
    self._wtMPMapSelectIcon:Collapsed()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1397-1407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetMutilPersonIcon]
HallPrepareRegionHD.SetMutilPersonIcon = function(self, bmultiPerson)
  if bmultiPerson then
    self:SetImage(1)
  else
    self:SetImage(0)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1409-1435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_RefreshSkinInfo]
HallPrepareRegionHD.RefreshSkinInfo = function(self, firstShow)
  if self._bIsMp then
    self:ShowSkinPanel(false)
    return
  else
    self:ShowSkinPanel(true)
  end
  if not self._wtSkinCheckBox or not self._wtSkinText then
    return
  end
  if Server.GameModeServer:CheckMatchModeIsBossMode() then
    self._wtSkinText:SetText(Module.IrisSafeHouse.Config.Loc.PlayBossText)
    if Server.TeamServer:IsInTeam() then
      local bTeamHasBoss, bBossIsMe = Server.TeamServer:GetHeroPickInfoOfBossMode()
      self._wtSkinCheckBox:SetIsChecked(bBossIsMe, false)
      Server.GameModeServer:SetBossType(bBossIsMe and 1 or 2)
    else
      self._wtSkinCheckBox:SetIsChecked(Server.GameModeServer:GetBossType() == 1, false)
    end
  else
    self._wtSkinText:SetText(Module.IrisSafeHouse.Config.Loc.ShowEquipText)
    local bShowSkin = Module.LobbyDisplay:GetCharacterDisplayEquipment()
    self._wtSkinCheckBox:SetIsChecked(bShowSkin, false)
    self:SaveSkinCheckState(bShowSkin, firstShow)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1437-1453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnSOLExitTeam]
HallPrepareRegionHD.OnSOLExitTeam = function(self)
  local mode = Server.GameModeServer:GetMatchMode()
  if (not (mode and mode.match_mode_id) or mode.match_mode_id == 0) and not self._bIsMp then
    Module.ArmedForce:ClearOutfitFlowFlag()
    logwarning("[HallPrepareRegionHD] exitteam resetstate")
  end
  loginfo("[HallPrepareRegionHD] leave team")
  self:_OnPrepareStateRefreshed()
  if mode then
    self:_RefreshMapInfo(mode)
  end
  self:_RefreshSkinInfo(false)
end

-- Original source @HallPrepareRegionHD.lua, lines 1455-1470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnSOLKicked]
HallPrepareRegionHD.OnSOLKicked = function(self)
  local mode = Server.GameModeServer:GetMatchMode()
  if (not (mode and mode.match_mode_id) or mode.match_mode_id == 0) and not self._bIsMp then
    Module.ArmedForce:ClearOutfitFlowFlag()
    logwarning("[HallPrepareRegionHD] are kicked resetstate")
  end
  loginfo("[HallPrepareRegionHD] leave team by kicked")
  self:_OnPrepareStateRefreshed()
  if mode then
    self:_RefreshMapInfo(mode)
  end
  self:_RefreshSkinInfo(false)
end

-- Original source @HallPrepareRegionHD.lua, lines 1473-1833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnMatchFailedTip]
HallPrepareRegionHD.OnMatchFailedTip = function(self, failType, playerIds)
  local Config = Module.IrisSafeHouse.Config
  if failType == EMatchFailedReason.CantAddMember then
    local function fConfirmCallback()
      Module.CommonTips:ShowSimpleTip(Config.Loc.CloseAddMemberTipText)
      
      self._wtAutoMatchWidget:SetIsChecked(false, false)
      logerror("HallPrepareRegionHD:_OnMatchFailedTip AutoMatchChecked false", Module.Team:GetMatchTeammateState())
      self:_OnAutoMatchCheckBoxClick(false)
      self:_OnStartBtnClicked()
    end
    
    local function fCancelCallback()
      Module.ArmedForce:ShowMainPanel()
    end
    
    if playerIds and 0 < #playerIds then
      local members = Server.TeamServer:GetMembers()
      local myId = Server.AccountServer:GetPlayerIdStr()
      if #playerIds == 1 then
        if myId == tostring(playerIds[1]) then
          Module.CommonTips:ShowConfirmWindow(Config.Loc.CantAddMemberTipText, fConfirmCallback, fCancelCallback, Config.Loc.GotoArmedForce, Config.Loc.ContinueMatch)
        else
          local str = string.format("<customstyle color=\"Color_Highlight01\">%s</>", members[playerIds[1]].PlayerName)
          Module.CommonTips:ShowConfirmWindow(StringUtil.SequentialFormat(Config.Loc.CantTeamAddMemberTipText, str), fConfirmCallback, nil, Config.Loc.CantAddMemberCancelText, Config.Loc.ContinueMatch)
        end
      else
        local bContainMe = false
        for i = 1, #playerIds do
          if tostring(playerIds[i]) == myId then
            bContainMe = true
          end
        end
        local str = members[playerIds[1]].PlayerName
        for i = 2, #playerIds do
          str = string.format("%s、%s", str, members[playerIds[i]].PlayerName)
        end
        str = string.format("<customstyle color=\"Color_Highlight01\">%s</>", str)
        if bContainMe then
          Module.CommonTips:ShowConfirmWindow(StringUtil.SequentialFormat(Config.Loc.CantTeamAddMemberTipText, str), fConfirmCallback, fCancelCallback, Config.Loc.GotoArmedForce, Config.Loc.ContinueMatch)
        else
          Module.CommonTips:ShowConfirmWindow(StringUtil.SequentialFormat(Config.Loc.CantTeamAddMemberTipText, str), fConfirmCallback, nil, Config.Loc.CantAddMemberCancelText, Config.Loc.ContinueMatch)
        end
      end
    else
      Module.CommonTips:ShowConfirmWindow(Config.Loc.CantAddMemberTipText, fConfirmCallback, fCancelCallback, Config.Loc.GotoArmedForce, Config.Loc.ContinueMatch)
    end
  elseif failType == EMatchFailedReason.CantTakeHeavyValueProps then
    local str = ""
    if playerIds and 0 < #playerIds then
      local members = Server.TeamServer:GetMembers()
      str = members[playerIds[1]].PlayerName
      if 1 < #playerIds then
        for i = 2, #playerIds do
          str = string.format("%s、%s", str, members[playerIds[i]].PlayerName)
        end
      end
      str = string.format("<customstyle color=\"Color_Highlight01\">%s</>", str)
    end
    local limitValue = Server.GameModeServer:GetCarryInLimitValue() or 0
    local tipText = StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.CantTakenHeavyValueProps, StringUtil.NumberWithThousandBit(limitValue))
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(string.format("%s%s", str, tipText))
  elseif failType == EMatchFailedReason.RankLevelLimit then
    local str = ""
    if playerIds and 0 < #playerIds then
      local members = Server.TeamServer:GetMembers()
      str = members[playerIds[1]].PlayerName
      if 1 < #playerIds then
        for i = 2, #playerIds do
          str = string.format(Config.Loc.MatchWithDiffRegionTeamatesNameSeparator, str, members[playerIds[i]].PlayerName)
        end
      end
      str = string.format("<customstyle color=\"Color_Highlight01\">%s</>", str)
    end
    if self._bIsMp then
      Module.CommonTips:ShowSimpleTip(str .. Config.Loc.CantMatchScoreTipText)
    else
      Module.CommonTips:ShowSimpleTip(str .. Config.Loc.CantMatchRankTipText)
    end
  elseif failType == EMatchFailedReason.PlayerAreaLimit then
    local str = ""
    if playerIds and 0 < #playerIds then
      local members = Server.TeamServer:GetMembers()
      str = members[playerIds[1]].PlayerName
      if 1 < #playerIds then
        for i = 2, #playerIds do
          str = string.format(Config.Loc.MatchWithDiffRegionTeamatesNameSeparator, str, members[playerIds[i]].PlayerName)
        end
      end
      local noticeText = Config.Loc.MatchWithHighPinTips
      
      local function onConfirmHandle()
        loginfo("On Match With Diff Region Teamates Confirm!")
        Server.TeamServer:SendTeamMatching(true)
      end
      
      local function onCancelHandle()
        loginfo("On Match With Diff Region Teamates Cancel Match!")
      end
      
      Module.CommonTips:ShowConfirmWindow(noticeText, onConfirmHandle, onCancelHandle)
    end
  elseif failType == EMatchFailedReason.SeasonStopped then
    local function fConfirmCallback()
      if not Server.TeamServer:IsMember() then
        self._wtRankCheckBox:SetIsChecked(false, false)
        
        self:_OnRankCheckBoxClick(false)
      end
    end
    
    if self._bIsMp then
      if Module.BattlefieldEntry:CheckIsCommanderMode() then
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(Config.Loc.CommanderSeasonIsStoppedText, fConfirmCallback, Config.Loc.CancelScoreMatchText)
      else
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(Config.Loc.ScoreSeasonIsStoppedText, fConfirmCallback, Config.Loc.CancelScoreMatchText)
      end
    else
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(Config.Loc.RankSeasonIsStoppedText, fConfirmCallback, Config.Loc.CancelRankMatchText)
    end
  elseif failType == EMatchFailedReason.MoneyNotEnough then
    local matchMode = Server.GameModeServer:GetMatchMode()
    if matchMode.game_rule ~= MatchGameRule.SOLGameRule and matchMode.game_rule ~= MatchGameRule.PeakRanksGameRule then
      return
    end
    local matchModeId = matchMode.match_mode_id
    local mapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeId, false)
    local curMoney = Module.Currency:GetNum(ECurrencyClientId.Tina)
    local needMoney = Server.GameModeServer:GetCostMoneyByMatchMode(matchMode)
    if playerIds and 0 < #playerIds then
      local myId = Server.AccountServer:GetPlayerIdStr()
      local bContainMe = false
      for i = 1, #playerIds do
        if tostring(playerIds[i]) == myId then
          bContainMe = true
        end
      end
      if bContainMe then
        if matchMode.game_rule == MatchGameRule.PeakRanksGameRule then
          Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PeakRankMoneyNotEnoughText)
        else
          local mainTitle = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLMoneyNotEnoughText, mapName, StringUtil.NumberWithThousandBit(needMoney))
          local secondTitle = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLHasMoneyText, StringUtil.NumberWithThousandBit(curMoney))
          Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, nil, nil, mainTitle, secondTitle, true)
        end
      else
        local members = Server.TeamServer:GetMembers()
        local str = members[playerIds[1]] and members[playerIds[1]].PlayerName or ""
        if 1 < #playerIds then
          for i = 2, #playerIds do
            str = string.format(Config.Loc.MatchWithDiffRegionTeamatesNameSeparator, str, members[playerIds[i]] and members[playerIds[i]].PlayerName or "")
          end
        end
        str = string.format("<customstyle color=\"Color_Highlight01\">%s</>", str)
        if matchMode.game_rule == MatchGameRule.PeakRanksGameRule then
          Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.PeakRankMemberMoneyNotEnoughText, str))
        elseif not self._bIsMp then
          if self.prepareLogic:CheckNeedSkuItem() then
            Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.MemberSKUNotEnoughText, str))
          else
            Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.MemberMoneyNotEnoughText, str))
          end
        end
      end
    else
      local mainTitle = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLMoneyNotEnoughText, mapName, StringUtil.NumberWithThousandBit(needMoney))
      local secondTitle = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLHasMoneyText, StringUtil.NumberWithThousandBit(curMoney))
      Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, nil, nil, mainTitle, secondTitle, true)
    end
  elseif failType == EMatchFailedReason.EquipLevelLimit then
    if playerIds and 0 < #playerIds then
      local myId = Server.AccountServer:GetPlayerIdStr()
      local bContainMe = false
      for i = 1, #playerIds do
        if tostring(playerIds[i]) == myId then
          bContainMe = true
        end
      end
      if not bContainMe then
        local members = Server.TeamServer:GetMembers()
        local str = members[playerIds[1]].PlayerName
        if 1 < #playerIds then
          for i = 2, #playerIds do
            str = string.format(Config.Loc.MatchWithDiffRegionTeamatesNameSeparator, str, members[playerIds[i]].PlayerName)
          end
        end
        str = string.format("<customstyle color=\"Color_Highlight01\">%s</>", str)
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.MemberLimitByEquipLevelText, str))
        return
      end
    end
    local equipLevels = Server.GameModeServer:GetEquipLevelByMatchMode()
    local equipedLevels = Module.ArmedForce:CheckPlayerBodyItemsEntryQuality(true)
    local level1 = equipLevels[1] or 0
    local level2 = equipLevels[2] or 0
    local level3 = equipLevels[3] or 0
    local bHelmet = level1 ~= 0 and level1 < equipedLevels[ESlotType.Helmet] or false
    local bBreast = level2 ~= 0 and level2 < equipedLevels[ESlotType.BreastPlate] or false
    local bBullet = level3 ~= 0 and level3 < equipedLevels[ESlotType.BulletLeft] or false
    if bHelmet or bBreast or bBullet then
      Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 3, bHelmet, bBreast, bBullet)
    end
  elseif failType == EMatchFailedReason.TakeNotAllowNightEquip then
    if playerIds and 0 < #playerIds then
      local myId = Server.AccountServer:GetPlayerIdStr()
      local bContainMe = false
      for i = 1, #playerIds do
        if tostring(playerIds[i]) == myId then
          bContainMe = true
        end
      end
      if not bContainMe then
        local members = Server.TeamServer:GetMembers()
        local str = members[playerIds[1]].PlayerName
        str = string.format("<customstyle color=\"Color_Highlight01\">%s</>\n", str)
        if 1 < #playerIds then
          for i = 2, #playerIds do
            str = string.format("%s%s", str, string.format("<customstyle color=\"Color_Highlight01\">%s</>\n", members[playerIds[i]].PlayerName))
          end
        end
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.MemberTakeNotAllowNightEquipText, str))
        return
      end
    end
    local equipList, weaponList = Server.GameModeServer:GetNotAllowNightEquip()
    local bTakeNight, nightVisonList = Module.ArmedForce:CheckNightVisionLimitByList(equipList)
    local bTakeImaging, thermalImagingList = Module.ArmedForce:CheckThermalImagingLimitByList(weaponList)
    if bTakeNight or bTakeImaging then
      Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 1, nightVisonList, thermalImagingList)
      return
    else
      logerror("[HallPrepareRegion] client check not take not allownight equip")
    end
  elseif failType == EMatchFailedReason.PeakRankNotSettleLimit then
    local limitCount = Server.SettlementServer.GetPeakMatchPendingLimit()
    Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.PeakRankNotSettleLimit, limitCount))
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1835-1842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnTeamCreated]
HallPrepareRegionHD.OnTeamCreated = function(self, teamId)
  if Server.TeamServer:IsCaptial() then
    Server.TeamServer:SendEnableRankMatch()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1848-1863.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnAutoMatchBtnClick]
HallPrepareRegionHD.OnAutoMatchBtnClick = function(self)
  local prepareState = self:GetPrepareState()
  local stateInfo = self._stateMap[prepareState]
  logwarning("[darc] View:_OnAutoMatchBtnClick", prepareState, stateInfo)
  if stateInfo ~= nil then
    local bCanSwitchChecked = stateInfo.fAutoMatchClicked(self, self._bAutoMatchChecked)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1866-1884.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnAutoMatchCheckBoxClick]
HallPrepareRegionHD.OnAutoMatchCheckBoxClick = function(self, bIsChecked)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
  self._bAutoMatchChecked = bIsChecked
  local prepareState = self:GetPrepareState()
  local stateInfo = self._stateMap[prepareState]
  logwarning("[darc] View:_OnAutoMatchCheckBoxClick", prepareState, stateInfo)
  if stateInfo ~= nil then
    local bCanSwitchChecked = stateInfo.fAutoMatchClicked(self, bIsChecked)
    if not bCanSwitchChecked then
      self._bAutoMatchChecked = not self._bAutoMatchChecked
    end
    logerror("HallPrepareRegionHD:_OnAutoMatchCheckBoxClick AutoMatchChecked", self._bAutoMatchChecked, bCanSwitchChecked)
    self._wtAutoMatchWidget:SetIsChecked(self._bAutoMatchChecked, false)
    if not self._bAutoMatchChecked and not bIsChecked then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.CancelAddMemberTip)
    end
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1887-1925.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnRankCheckBoxClick]
HallPrepareRegionHD.OnRankCheckBoxClick = function(self, bIsChecked)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
  if Server.TeamServer:IsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.CantSetInMatching)
    self._wtRankCheckBox:SetIsChecked(not bIsChecked, false)
    return
  end
  if Server.TeamServer:IsMember() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.OnlyCaptaionCanOperate)
    self._wtRankCheckBox:SetIsChecked(not bIsChecked, false)
    return
  end
  local bIsLocked, needLevel, unlockTip = self.prepareLogic.CheckRankLockedBySeasonLevel()
  if bIsLocked then
    Module.CommonTips:ShowSimpleTip(unlockTip)
    self._wtRankCheckBox:SetIsChecked(not bIsChecked, false)
    return
  end
  local bEnableRankMatch = bIsChecked
  loginfo(string.format("[HallPrepareRegionHD] _OnRankCheckBoxClick player:%s Set RankcheckBox:%s", Server.AccountServer:GetPlayerIdStr(), tostring(bIsChecked)))
  if self._bIsMp then
    Server.TeamServer:EnableMPRankMatch(bEnableRankMatch)
  else
    Server.TeamServer:EnableSOLRankMatch(bEnableRankMatch)
  end
  if Server.TeamServer:IsCaptial() then
    Server.TeamServer:SendEnableRankMatch()
  end
  self:RefreshRankTip(bIsChecked, true, true)
end

-- Original source @HallPrepareRegionHD.lua, lines 1928-1940.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnRankBtnClick]
HallPrepareRegionHD.OnRankBtnClick = function(self)
  if Server.TeamServer:IsMember() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.OnlyCaptaionCanOperate)
  elseif not self._bIsMp then
    local matchMode = Server.GameModeServer:GetMatchMode()
    if matchMode and matchMode.game_rule ~= MatchGameRule.SOLGameRule then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.CantSelectRankByModeTip)
    end
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 1942-1945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ResetSkinCheckBoxClick]
HallPrepareRegionHD.ResetSkinCheckBoxClick = function(self)
  self._bClickSkinCheckBox = false
  self._hResetSkinClickHandler = nil
end

-- Original source @HallPrepareRegionHD.lua, lines 1948-1999.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnSkinCheckBoxClick]
HallPrepareRegionHD.OnSkinCheckBoxClick = function(self, bIsChecked)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
  if Server.TeamServer:IsMatching() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.CantSetInMatching)
    self._wtSkinCheckBox:SetIsChecked(not bIsChecked, false)
    return
  end
  if not self._bClickSkinCheckBox then
    self._bClickSkinCheckBox = true
    self._hResetSkinClickHandler = Timer.DelayCall(0.2, self.ResetSkinCheckBoxClick, self)
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ClickTooSoonPleaseWait)
    self._wtSkinCheckBox:SetIsChecked(not bIsChecked, false)
    return
  end
  if Server.GameModeServer:CheckMatchModeIsBossMode() then
    if Server.TeamServer:IsMember() and Server.TeamServer:IsReady() then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
      self._wtSkinCheckBox:SetIsChecked(not bIsChecked, false)
      return
    end
    if not Server.RebornGrowthLineServer:IsPrerequestFinished() then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.BossUnlockTipText)
      self._wtSkinCheckBox:SetIsChecked(not bIsChecked, false)
      return
    elseif Server.TeamServer:IsInTeam() and bIsChecked then
      local bTeamHasBoss, bBossIsMe = Server.TeamServer:GetHeroPickInfoOfBossMode()
      if bTeamHasBoss and not bBossIsMe then
        Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.AlreadyPlayBossText)
        self._wtSkinCheckBox:SetIsChecked(not bIsChecked, false)
        return
      end
    end
    Server.GameModeServer:SetBossType(bIsChecked and 1 or 2)
    Module.Hero:UseHeroByBossType(Server.GameModeServer:GetMatchModeBossType(), bIsChecked)
    Server.GameModeServer:FixMatchModeEquipPrice()
    if bIsChecked then
      local bNeedSku, skuItemId, mapId = self.prepareLogic.CheckNeedSkuItem()
      if bNeedSku then
        local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
        local itemName = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ItemNumText, ItemConfigTool.GetItemName(skuItemId), 1)
        Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.SwitchToBossText, itemName))
      end
    end
  else
    self:SaveSkinCheckState(bIsChecked)
  end
  Module.LobbyDisplay:SetAllAnimEnd()
  Module.LobbyDisplay:SetMainFlowSetCharacterInfo(EMainFlowCtrlType.MainFlowCtrl_SOL, false)
end

-- Original source @HallPrepareRegionHD.lua, lines 2001-2006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SaveSkinCheckState]
HallPrepareRegionHD.SaveSkinCheckState = function(self, bIsChecked, firstShow)
  Module.LobbyDisplay:SetCharacterDisplayEquipment(bIsChecked)
  if not firstShow then
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2008-2010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnMapBtnClicked]
HallPrepareRegionHD.OnMapBtnClicked = function(self)
  self.prepareLogic.OnMapBtnClicked()
end

-- Original source @HallPrepareRegionHD.lua, lines 2012-2027.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnStartBtnClicked]
HallPrepareRegionHD.OnStartBtnClicked = function(self)
  if (IsConsole() or IsHD()) and self._bEnterChatPanel then
    return
  end
  Module.Guide:SendMsg(EGuideMsgSig.HallPrepareRegionHDStartBtnClicked)
  if not self._bClickStartBtn then
    self._bClickStartBtn = true
    self._hResetStartClickHandler = Timer.DelayCall(0.2, self.ResetStartClick, self)
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ClickTooSoonPleaseWait)
    return
  end
  Server.ArmedForceServer:ReqArmedForceGetCurRentalState()
  self.prepareLogic.OnStartBtnClicked()
end

-- Original source @HallPrepareRegionHD.lua, lines 2029-2032.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ResetStartClick]
HallPrepareRegionHD.ResetStartClick = function(self)
  self._bClickStartBtn = false
  self._hResetStartClickHandler = nil
end

-- Original source @HallPrepareRegionHD.lua, lines 2040-2046.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnAllEquipmentValueChanged]
HallPrepareRegionHD.OnAllEquipmentValueChanged = function(self, totalValue)
  logwarning("PrepareRegionSafeHouse:_OnAllEquipmentValueChanged", totalValue)
  Module.IrisSafeHouse:SetEquipTotalValue(totalValue)
end

-- Original source @HallPrepareRegionHD.lua, lines 2048-2085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ChecktoShowWarnIcon]
HallPrepareRegionHD.ChecktoShowWarnIcon = function(self)
  local matchMode = Server.GameModeServer:GetMatchMode()
  local Config = self.prepareLogic.GetConfig()
  matchMode = matchMode or {}
  local state = self:GetPrepareState()
  if DFHD_LUA == 0 then
    if not (state ~= Config.EMathingState.None and state ~= Config.EMathingState.Prepare and matchMode.match_mode_id) or matchMode.match_mode_id == 0 then
      return
    end
  elseif not matchMode.match_mode_id or matchMode.match_mode_id == 0 then
    return
  end
  local isSeasonLevelLacked = IrisSafeHouseself.prepareLogic.CheckSeasonLevelLacked()
  local cantTakenPropList = IrisSafeHouseself.prepareLogic.CheckCantTakenProps()
  local equipValueLacked = IrisSafeHouseself.prepareLogic.CheckEquipValueLacked()
  local isPackageNotDownload = IrisSafeHouseself.prepareLogic.CheckLitePackLacked()
  if (isSeasonLevelLacked or 0 < #cantTakenPropList or equipValueLacked or isPackageNotDownload) and self:GetPrepareState() == Config.EMathingState.Cancelready then
    logwarning("PrepareRegionSafeHouse:ChecktoShowWarnIcon SendMatchReadyfalse")
    Server.TeamServer:SendMatchReady(false)
  else
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2087-2105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnCSTeamUnreadyNtf]
HallPrepareRegionHD.OnCSTeamUnreadyNtf = function(self, ntf)
end

-- Original source @HallPrepareRegionHD.lua, lines 2110-2118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_RefreshPrepareOptionPanels]
HallPrepareRegionHD.RefreshPrepareOptionPanels = function(self, bFirstSkinRefresh)
  if self._bIsMp then
    self:ShowSkinPanel(false)
    self:CheckNeedHideAutoAppendMember()
    return
  end
  self:_RefreshSkinInfo(bFirstSkinRefresh == true)
  self:CheckNeedHideAutoAppendMember()
end

-- Original source @HallPrepareRegionHD.lua, lines 2121-2179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:CheckNeedHideAutoAppendMember]
HallPrepareRegionHD.CheckNeedHideAutoAppendMember = function(self)
  loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember")
  if self._bIsMp then
    self:ShowAutoMatchWidget(false)
    loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:hide by mp")
    return
  end
  if Server.GameModeServer:CheckMatchModeIsBossMode() then
    self:ShowAutoMatchWidget(false)
    loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:hide by boss")
    return
  end
  local matchMode = Server.GameModeServer:GetMatchMode()
  if Server.TeamServer:IsMember() then
    if matchMode.add_member_type == MapBoardAddMemberType.MustAddMember or matchMode.add_member_type == MapBoardAddMemberType.MustNotAddMember then
      self:ShowAutoMatchWidget(false)
      loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:hide by member and config")
    else
      self:ShowAutoMatchWidget(true)
      loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:show by member")
    end
    return
  end
  if not Server.GameModeServer:HasSelectMapOrMapIsValid() then
    self:ShowAutoMatchWidget(false)
    loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:hide by no map")
    return
  end
  if matchMode.add_member_type == MapBoardAddMemberType.MustAddMember or matchMode.add_member_type == MapBoardAddMemberType.MustNotAddMember then
    self:ShowAutoMatchWidget(false)
    loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:hide by config")
  elseif not Server.GameModeServer:CheckNeedArmedForce() then
    self:ShowAutoMatchWidget(true)
    loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:show by arena")
  elseif Module.ArmedForce:HasOutfitFlowFlag() then
    if matchMode.game_rule == MatchGameRule.SOLGameRule then
      if Server.GameModeServer:GetMultiPerson() then
        self:ShowAutoMatchWidget(true)
        loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:show by armedforce and sol multi")
      else
        self:ShowAutoMatchWidget(false)
        loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:hide by sol single")
      end
    else
      self:ShowAutoMatchWidget(true)
      loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:show by armedforce and raid")
    end
  else
    self:ShowAutoMatchWidget(false)
    loginfo("[HallPrepareRegion] CheckNeedHideAutoAppendMember:hide by not armedforce")
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2181-2192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ShowAutoMatchWidget]
HallPrepareRegionHD.ShowAutoMatchWidget = function(self, bShow)
  if not self._wtAutoMatchCanvas then
    return
  end
  if bShow then
    self._wtAutoMatchCanvas:SelfHitTestInvisible()
    self._bShowAutoMatch = true
  else
    self._wtAutoMatchCanvas:Collapsed()
    self._bShowAutoMatch = false
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2195-2217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:CheckShowLoadout]
HallPrepareRegionHD.CheckShowLoadout = function(self)
  if self._bIsMp then
    self:ShowLoadout(false)
    loginfo("[HallPrepareRegion] CheckShowLoadout:hide by mp")
    return
  end
  if not Server.GameModeServer:HasSelectMapOrMapIsValid() then
    self:ShowLoadout(false)
    loginfo("[HallPrepareRegion] CheckShowLoadout:hide by no map")
    return
  end
  if not Server.GameModeServer:CheckNeedArmedForce() then
    self:ShowLoadout(false)
    loginfo("[HallPrepareRegion] CheckShowLoadout:hide by arena")
  elseif Module.ArmedForce:HasOutfitFlowFlag() then
    self:ShowLoadout(true)
    loginfo("[HallPrepareRegion] CheckShowLoadout:show by armedforce")
  else
    self:ShowLoadout(false)
    loginfo("[HallPrepareRegion] CheckShowLoadout:hide by not armedforce")
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2219-2228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:CheckShowLoadoutAndMapParent]
HallPrepareRegionHD.CheckShowLoadoutAndMapParent = function(self)
  if self._bIsMp then
    return
  end
  if self._bShowMap or self._bShowLoadout then
  else
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2230-2245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetAutoMatchGrey]
HallPrepareRegionHD.SetAutoMatchGrey = function(self, bGrey)
  if not self._wtAutoMatchWidget then
    return
  end
  self._wtAutoMatchWidget:SetCheckBoxGrey(bGrey)
  if bGrey then
    self._bAutoMatchChecked = self._wtAutoMatchWidget:GetIsChecked()
    if self._wtAutoMatchBtn then
      self._wtAutoMatchBtn:Visible()
    end
  elseif self._wtAutoMatchBtn then
    self._wtAutoMatchBtn:Collapsed()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2247-2259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetRankMatchGrey]
HallPrepareRegionHD.SetRankMatchGrey = function(self, bGrey, bIsLocked)
  if not self._wtRankCheckBox then
    return
  end
  self._wtRankCheckBox:SetCheckBoxGrey(bGrey, bIsLocked)
  if bGrey then
  else
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2261-2278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ShowRankWidget]
HallPrepareRegionHD.ShowRankWidget = function(self, bShow)
  if not self._wtRankCanvas then
    if self._wtSeasonBtn and self._wtSeasonBtn.ShowSeasonTip then
      self._wtSeasonBtn:ShowSeasonTip(not bShow)
    end
    return
  end
  if bShow then
    self._wtRankCanvas:SelfHitTestInvisible()
    self._bShowRank = true
  else
    self._wtRankCanvas:Hidden()
    self._bShowRank = false
  end
  self._wtSeasonBtn:ShowSeasonTip(not bShow)
end

-- Original source @HallPrepareRegionHD.lua, lines 2280-2303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RefreshRankTipBtn]
HallPrepareRegionHD.RefreshRankTipBtn = function(self, bChecked, bSupportRank, bReputationAward)
  if not self._wtRankCheckBox then
    return
  end
  loginfo("HallPrepareRegionHD:RefreshRankTipBtn", bChecked, bSupportRank, bReputationAward)
  if bChecked then
    if bSupportRank then
      if bReputationAward and IsBuildRegionCN() then
        self:SetPoints(2)
      else
        self:SetPoints(0)
      end
    else
      self:SetPoints(1)
      if self._bIsMp then
        self._wtRankDisableText:SetText(Module.BattlefieldEntry.Config.Loc.RankDisable)
      else
        self._wtRankDisableText:SetText(Module.IrisSafeHouse.Config.Loc.RankDisable)
      end
    end
  else
    self:SetPoints(0)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2305-2324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:CheckShowMap]
HallPrepareRegionHD.CheckShowMap = function(self)
  if Server.TeamServer:IsInTeam() then
    self:ShowMapInfo(true)
  elseif Server.GameModeServer:HasSelectMapOrMapIsValid() then
    if Server.GameModeServer:CheckNeedArmedForce() then
      if Module.ArmedForce:HasOutfitFlowFlag() then
        self:ShowMapInfo(true)
      else
        self:ShowMapInfo(true)
      end
    else
      self:ShowMapInfo(true)
    end
  else
    self:ShowMapInfo(true)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2326-2336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ShowMapInfo]
HallPrepareRegionHD.ShowMapInfo = function(self, bShow)
  loginfo("[HallPrepareRegionHD] show map:" .. tostring(bShow))
  if bShow then
    self._wtMapBtn:Visible()
    self._bShowMap = true
  else
    self._wtMapBtn:Collapsed()
    self._bShowMap = false
  end
  self:CheckShowLoadoutAndMapParent()
end

-- Original source @HallPrepareRegionHD.lua, lines 2338-2350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ShowLoadout]
HallPrepareRegionHD.ShowLoadout = function(self, bShow)
  loginfo("[HallPrepareRegionHD] ShowLoadout:" .. tostring(bShow))
  if bShow then
    self._wtLoadoutbtn:Visible()
    self._wtSmallStartBtn:Visible()
    self._bShowLoadout = true
  else
    self._wtLoadoutbtn:Collapsed()
    self._wtSmallStartBtn:Collapsed()
    self._bShowLoadout = false
  end
  self:CheckShowLoadoutAndMapParent()
end

-- Original source @HallPrepareRegionHD.lua, lines 2352-2365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:ShowSkinPanel]
HallPrepareRegionHD.ShowSkinPanel = function(self, bShow)
  if not self._wtSkinPanel then
    return
  end
  if bShow then
    self._wtSkinPanel:SelfHitTestInvisible()
    self._bShowSkin = true
  else
    self._wtSkinPanel:Collapsed()
    self._bShowSkin = false
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2369-2394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnMapChanged]
HallPrepareRegionHD.OnMapChanged = function(self, modeList)
  loginfo("HallPrepareRegionHD:OnMapChanged")
  local resultString = Module.Match:GetMapName(EArmedForceMode.MP)
  if modeList then
    local matchIdList = {}
    for k, v in pairs(modeList) do
      table.insert(matchIdList, v.match_mode_id)
    end
    local resourceData = Module.BattlefieldEntry:GetMapResourceDataByMatchIdList(matchIdList)
    local mapImg = resourceData and resourceData.ButtonThumbnailHD or "Texture2D'/Game/UI/UIAtlas/CommonHall/Sp/Map/CommonHall_Sp_MP_02.CommonHall_Sp_MP_02'"
    self._wtMapImg:AsyncSetImagePath(mapImg)
  end
  self:SetMapName(resultString)
  if Module.BattlefieldEntry:CheckIsCommanderMode() and not Server.TeamServer:IsMember() then
    Server.TeamServer:EnableMPRankMatch(false)
    if Server.TeamServer:IsCaptial() then
      Server.TeamServer:SendEnableRankMatch()
    end
  end
  self:_RefreshRankWidget()
end

-- Original source @HallPrepareRegionHD.lua, lines 2396-2399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnCultureChanged]
HallPrepareRegionHD.OnCultureChanged = function(self)
  loginfo("HallPrepareRegionHD:_OnCultureChanged")
  self:SetMapName(Module.Match:GetMapName(self._bIsMp and EArmedForceMode.MP or EArmedForceMode.SOL))
end

-- Original source @HallPrepareRegionHD.lua, lines 2401-2405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_RefreshMapName]
HallPrepareRegionHD.RefreshMapName = function(self)
  if not Server.TeamServer:IsInTeam() then
    self:SetMapName(self.prepareLogic.GetMapName())
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2408-2416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetMapName]
HallPrepareRegionHD.SetMapName = function(self, name)
  local maxLen = 22
  local width, showedName = StringUtil.GetShowWidthV2(tostring(name), maxLen)
  if maxLen < width then
    showedName = string.format(Module.BattlefieldEntry.Config.Loc.EllipsisSuffix, showedName)
  end
  self._wtMapName:SetText(showedName)
end

-- Original source @HallPrepareRegionHD.lua, lines 2418-2435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnPrepareJoinMatchMP]
HallPrepareRegionHD.OnPrepareJoinMatchMP = function(self)
  self._wtStartBtn:SelfHitTestInvisible()
  if self._prepareHandler then
    Timer.CancelDelay(self._prepareHandler)
    self._prepareHandler = nil
  end
  self._prepareHandler = Timer.DelayCall(5, function()
    if isvalid(self) and self._wtStartBtn then
      self._wtStartBtn:Visible()
    end
  end)
  local Config = self.prepareLogic.GetConfig()
  self:SetPrepareState(Config.EPrepareType.Matching)
end

-- Original source @HallPrepareRegionHD.lua, lines 2437-2450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnTeamModesChanged]
HallPrepareRegionHD.OnTeamModesChanged = function(self, modes, groupid)
  if groupid == 0 then
    groupid = 1
  end
  local mapName = Module.BattlefieldEntry:Modes2String(modes, groupid)
  local mapInfo = modes[1]
  local matchId = mapInfo and mapInfo.match_id or mapInfo and mapInfo.match_mode_id
  if matchId ~= self.prepareLogic.GetMatchId() then
    self.prepareLogic.SetMatchId(matchId)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2452-2454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnTeamInfosUpdated]
HallPrepareRegionHD.OnTeamInfosUpdated = function(self, teamId)
  self:_RefreshSkinInfo()
end

-- Original source @HallPrepareRegionHD.lua, lines 2457-2488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_EnableGamepadFeature]
HallPrepareRegionHD.EnableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  loginfo("HallPrepareRegionHD:_EnableGamepadFeature")
  if self._wtHallSeasonKeyIcon then
    self._wtHallSeasonKeyIcon:SetOnlyDisplayOnGamepad(true)
    self._wtHallSeasonKeyIcon:InitByDisplayInputActionName("MainMenu_OpenRanking", true, 0, true)
    if not self._OpenRanking then
      self._OpenRanking = self:AddInputActionBinding("MainMenu_OpenRanking", EInputEvent.IE_Pressed, self._OnRankCheckBoxSelfClick, self, EDisplayInputActionPriority.UI_Stack)
    end
  end
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._HandleInputTypeChanged, self))
  end
  self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
end

-- Original source @HallPrepareRegionHD.lua, lines 2490-2585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetNavGroup].<upvalue:(*no name)>
HallPrepareRegionHD.SetNavGroup__L2490_2585 = function(self, navMgr)
  self._navMgr = navMgr
  self._navMgr:CreateGroup({
    id = "HallPreTab1",
    rootWidget = self._wtSkinCheckBox,
    members = {
      self._wtSkinCheckBox
    },
    customBoundaryGroupRuleCaller = navMgr,
    customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
      {
        dir = EUINavigation.Left,
        id = "SideBarGamepad1"
      }
    })
  })
  self._navMgr:CreateGroup({
    id = "HallPreTab2",
    rootWidget = self._wtAutoMatchWidget,
    members = {
      self._wtAutoMatchWidget
    }
  })
  if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self._navMgr:CreateGroup({
      id = "HallPreSeason",
      rootWidget = self._wtSeasonBtn,
      members = {
        self._wtSeasonBtn
      },
      customBoundaryGroupRuleCaller = navMgr,
      customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
        {
          dir = EUINavigation.Left,
          id = "SideBarGamepad1"
        }
      })
    })
  elseif self._solChallengeInfo then
    self._navMgr:CreateGroup({
      id = "HallPreGiveUp",
      rootWidget = self._solChallengeInfo:GetGiveUpBtn(),
      members = {
        self._solChallengeInfo:GetGiveUpBtn()
      }
    })
  end
  self._navMgr:CreateGroup({
    id = "HallPreMap",
    rootWidget = self._wtMapBtn,
    members = {
      self._wtMapBtn
    },
    customBoundaryGroupRuleCaller = navMgr,
    customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
      {
        dir = EUINavigation.Left,
        id = "SideBarGamepad1"
      }
    })
  })
  self._navMgr:CreateGroup({
    id = "HallPre1",
    rootWidget = self._wtSmallStartBtn,
    members = {
      self._wtSmallStartBtn
    }
  })
  self._navMgr:CreateGroup({
    id = "HallPre2",
    rootWidget = self._wtLoadoutbtn,
    members = {
      self._wtLoadoutbtn
    },
    customBoundaryGroupRuleCaller = navMgr,
    customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
      {
        dir = EUINavigation.Left,
        id = "SideBarGamepad1"
      }
    })
  })
  self._navMgr:CreateGroup({
    id = "HallPre3",
    rootWidget = self._wtStartBtn,
    members = {
      self._wtStartBtn
    },
    customBoundaryGroupRuleCaller = navMgr,
    customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
      {
        dir = EUINavigation.Left,
        id = "SideBarGamepad1"
      }
    })
  })
  self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
end

-- Original source @HallPrepareRegionHD.lua, lines 2587-2605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_HandleInputTypeChanged]
HallPrepareRegionHD.HandleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if inputType == EGPInputType.Gamepad and self._navMgr then
    if self._wtStartBtn:IsVisible() then
      self._navMgr:FocusGroup("HallPre3")
    else
      self._navMgr:FocusGroup("HallPre1")
    end
    if self._wtHallSeasonKeyIcon then
      self._wtHallSeasonKeyIcon:SelfHitTestInvisible()
    end
  elseif self._wtHallSeasonKeyIcon then
    self._wtHallSeasonKeyIcon:Collapsed()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2607-2611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RefreshHallFocus]
HallPrepareRegionHD.RefreshHallFocus = function(self)
  if IsHD() then
    self:_HandleInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2613-2628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_DisableGamepadFeature]
HallPrepareRegionHD.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._OpenRanking then
    self:RemoveInputActionBinding(self._OpenRanking)
    self._OpenRanking = nil
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  loginfo("HallPrepareRegionHD:_DisableGamepadFeature")
end

-- Original source @HallPrepareRegionHD.lua, lines 2630-2633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnEnter3DSafeHouseClick]
HallPrepareRegionHD.OnEnter3DSafeHouseClick = function(self)
  loginfo("OnToggle3DSafeHouse Enter3DSafeHouse")
  IrisSafeHouseSubStageLogic.Enter3DSafeHouse()
end

-- Original source @HallPrepareRegionHD.lua, lines 2635-2641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnAutoMatchCheckBoxSelfClick]
HallPrepareRegionHD.OnAutoMatchCheckBoxSelfClick = function(self)
  if self._wtAutoMatchBtn:IsVisible() then
    self:_OnAutoMatchBtnClick()
  elseif self._wtAutoMatchWidget then
    self._wtAutoMatchWidget:SelfClick()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2643-2647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnSkinCheckBoxSelfClick]
HallPrepareRegionHD.OnSkinCheckBoxSelfClick = function(self)
  if self._wtSkinCheckBox then
    self._wtSkinCheckBox:SelfClick()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2649-2655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnRankCheckBoxSelfClick]
HallPrepareRegionHD.OnRankCheckBoxSelfClick = function(self)
  if self._wtRankBtn:IsVisible() then
    self:_OnRankBtnClick()
  elseif self._wtRankCheckBox then
    self._wtRankCheckBox:SelfClick()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2657-2661.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnSeasonBtnClicked]
HallPrepareRegionHD.OnSeasonBtnClicked = function(self)
  if self._wtSeasonBtn then
    self._wtSeasonBtn:ClickSeasonBtnbyGamepad()
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2663-2680.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:SetLongPressForKeyIcon]
HallPrepareRegionHD.SetLongPressForKeyIcon = function(self, actionName)
  if not self._OpenGearSetup then
    self._OpenGearSetup = self:AddHoldInputActionBinding(actionName, self._OnLoadbtnCicked, self, EDisplayInputActionPriority.UI_Stack)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2682-2685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:RemoveLongPressForKeyIcon]
HallPrepareRegionHD.RemoveLongPressForKeyIcon = function(self)
  self:RemoveHoldInputActionBinding(self._OpenGearSetup)
  self._OpenGearSetup = nil
end

-- Original source @HallPrepareRegionHD.lua, lines 2687-2691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnConfirmBtnInLongPressing]
HallPrepareRegionHD.OnConfirmBtnInLongPressing = function(self, Percent)
  if self._wtOutfitKeyIcon then
    self._wtOutfitKeyIcon:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2693-2697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:OnConfirmBtnLongPressFinished]
HallPrepareRegionHD.OnConfirmBtnLongPressFinished = function(self)
  if self._wtOutfitKeyIcon then
    self._wtOutfitKeyIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @HallPrepareRegionHD.lua, lines 2699-2701.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:IsShowAutoMatch]
HallPrepareRegionHD.IsShowAutoMatch = function(self)
  return self._bShowAutoMatch
end

-- Original source @HallPrepareRegionHD.lua, lines 2703-2705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:IsShowRank]
HallPrepareRegionHD.IsShowRank = function(self)
  return self._bShowRank
end

-- Original source @HallPrepareRegionHD.lua, lines 2707-2709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:IsShowSkin]
HallPrepareRegionHD.IsShowSkin = function(self)
  return self._bShowSkin
end

-- Original source @HallPrepareRegionHD.lua, lines 2713-2717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:_OnSOLChallengeSignUpTip]
HallPrepareRegionHD.OnSOLChallengeSignUpTip = function(self)
  self:PlayAnimation(self.WBP_Hall_StartPC_flash, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  self._signUpReddot = Module.ReddotTrie:CreateReddotIns(self._wtMapBtn)
  self._signUpReddot:SetReddotVisible(true, EReddotType.Normal)
end

-- Original source @HallPrepareRegionHD.lua, lines 2719-2725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HD.HallPrepareRegionHD][string:CancelSOLChallengeSignUpTip]
HallPrepareRegionHD.CancelSOLChallengeSignUpTip = function(self)
  self:StopAnimation(self.WBP_Hall_StartPC_flash)
  if not hasdestroy(self._signUpReddot) then
    self._signUpReddot:DestroyReddotWidget()
    self._signUpReddot = nil
  end
end

return HallPrepareRegionHD
