-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion
-- Debug sources: =?, @HallPrepareRegion.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HallPrepareRegion = {}

-- Original source @HallPrepareRegion.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:InitSOLChallengePanel].<upvalue:log>
HallPrepareRegion.InitSOLChallengePanel = function(...)
  loginfo("", "[IrisSafeHouse][HallPrepareRegion]", ...)
end

-- Original source @HallPrepareRegion.lua, lines 25-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:Ctor].<upvalue:(*no name)>
HallPrepareRegion.Ctor = function(self)
  loginfo("HallPrepareRegion:Ctor")
  if IsHD() then
    return
  end
  self._wtLoadoutAndMapCanvas = self:Wnd("DFSizeBox_0", UIWidgetBase)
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
  self._wtRankDisableText = self:Wnd("DFTextBlock_242", UITextBlock)
  self._wtSkinPanel = self:Wnd("Panel_02", UIWidgetBase)
  self._wtSkinText = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtSkinCheckBox = self:Wnd("CheckBox", HallCheckBoxItem)
  if self._wtSkinCheckBox then
    self._wtSkinCheckBox:Event("OnCheckStateChanged", self._OnSkinCheckBoxClick, self)
  end
  self._wtCheckBtnBox = self:Wnd("DFVerticalBox_1", UIWidgetBase)
  self._wtMapName = self:Wnd("wtMapName", UITextBlock)
  self._wtMapImg = self:Wnd("DFImage_304", UIImage)
  self._wtMultiPersonImg = self:Wnd("DFImage_372", UIImage)
  self._wtMPMapSelectIcon = self:Wnd("DFImage_7", UIImage)
  self._wtMapBtn = self:Wnd("wtMapBtn", UIButton)
  if self._wtMapBtn then
    self._wtMapBtn:Event("OnClicked", self._OnMapBtnClicked, self)
  end
  self._wtMapReddotCanvas = self:Wnd("DFCanvasPanel_16", UIWidgetBase)
  self._wtStartBtn = self:Wnd("wtStartBtn", UIButton)
  if self._wtStartBtn then
    self._wtStartBtn:Event("OnClicked", self._OnStartBtnClicked, self)
  end
  if DFHD_LUA == 1 then
    self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_114", self._OnHovered, self._OnUnhovered)
  else
    self._wtDFTipsAnchor = self:Wnd("DFTipsAnchor_114", UIWidgetBase)
  end
  self._wtRankTipBtn = self:Wnd("DFButton_164", UIButton)
  if DFHD_LUA == 0 and self._wtRankTipBtn then
    self._wtRankTipBtn:Event("OnClicked", self._OnRankTipBtnClicked, self)
  end
  self._wtPrepareBtnText = self:Wnd("wtPrepareBtnText", UITextBlock)
  if DFHD_LUA == 0 then
    self._wtLoadoutbtn = self:Wnd("wtLoadoutbtn", UIButton)
  else
    self._wtLoadoutbtn = self:Wnd("DFButton_172", UIButton)
  end
  if self._wtLoadoutbtn then
    self._wtLoadoutbtn:Event("OnClicked", self._OnLoadbtnCicked, self)
  end
  self._wtMandelbtn = self:Wnd("DFButton_69", UIButton)
  if self._wtMandelbtn then
    self._wtMandelbtn:Event("OnClicked", self.OnMandelBtnClick, self)
  end
  self._wtMandelImage = self:Wnd("DFImage_168", UIImage)
  self._wtMandelTitle = self:Wnd("DFTextBlock_83", UITextBlock)
  self._wtMandelGetPanel = self:Wnd("DFImage_8", UIWidgetBase)
  self._bIsMp = false
  self._bAutoMatchChecked = self._wtAutoMatchWidget and self._wtAutoMatchWidget:GetIsChecked() or false
  self:InitSOLChallengePanel()
end

-- Original source =?, lines 105-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:Ctor]
HallPrepareRegion.Ctor__L105_123 = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 then
    L1_1 = _ENV
    L2_1 = A0_1
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
    return
  end
  L1_1 = _UPVALUE2_
  L2_1 = A0_1
  L3_1 = _UPVALUE3_
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = A0_1._wtRankCanvas
  if L1_1 then
    L1_1 = A0_1._wtRankCanvas
    L2_1 = L1_1
    L1_1 = L1_1.Collapsed
    L1_1(L2_1)
  end
end

-- Original source =?, lines 126-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnLoadoutBtnOSClicked]
HallPrepareRegion.OnLoadoutBtnOSClicked = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = A0_1._bIsMp
  if L1_1 then
    L1_1 = require
    L2_1 = "DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig"
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE1_.SignButtonClicked
    L3_1 = L1_1.Enum
    L3_1 = L3_1.MPLobbyEquipment
    L2_1(L3_1)
    L2_1 = Module
    L2_1 = L2_1.ArmedForce
    L3_1 = L2_1
    L2_1 = L2_1.ShowMainMPPanel
    L2_1(L3_1)
  else
    L2_1 = A0_1
    L1_1 = A0_1._OnLoadbtnCicked
    L1_1(L2_1)
  end
end

-- Original source @HallPrepareRegion.lua, lines 134-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:InitSOLChallengePanel]
HallPrepareRegion.InitSOLChallengePanel__L134_159 = function(self)
  log("HallPrepareRegion:InitSOLChallengePanel()")
  self._solChallengeInfoPanel = self:Wnd("DFSizeBox_334", UIWidgetBase)
  if not self._solChallengeInfoPanel then
    return
  end
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOLChallenge) then
    self._solChallengeInfoPanel:SelfHitTestInvisible()
  else
    self._solChallengeInfoPanel:Collapsed()
    return
  end
  self._solChallengeInfoSlot = self:Wnd("DFNamedSlot_SOLChallenge", UIWidgetBase)
  if not self._solChallengeInfoSlot then
    return
  end
  self._solChallengeInfoSlot:SelfHitTestInvisible()
  self._solChallengeInfo = Facade.UIManager:AddSubUI(self, UIName2ID.SOLChallengeInfoPanel, self._solChallengeInfoSlot)
end

-- Original source =?, lines 137-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetMpOrSOL]
HallPrepareRegion.SetMpOrSOL = function(A0_1, A1_1)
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
  L2_1 = _UPVALUE2_
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.CheckShowLoadout
    L2_1(L3_1)
  end
end

-- Original source =?, lines 148-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ShowLoadout]
HallPrepareRegion.ShowLoadout = function(A0_1, A1_1)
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

-- Original source =?, lines 156-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnMatchModeUpdated]
HallPrepareRegion.OnMatchModeUpdated = function(A0_1, A1_1)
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
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = A0_1
    L2_1 = A0_1.CheckShowLoadout
    L2_1(L3_1)
  end
end

-- Original source @HallPrepareRegion.lua, lines 163-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetMpOrSOL].<upvalue:(*no name)>
HallPrepareRegion.SetMpOrSOL__L163_167 = function(self, bIsMp)
  bIsMp = setdefault(bIsMp, false)
  self._bIsMp = bIsMp
  self:_RefreshPrepareOptionPanels()
end

-- Original source =?, lines 166-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnShow]
HallPrepareRegion.OnShow = function(A0_1)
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
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = A0_1
    L1_1 = A0_1.CheckShowLoadout
    L1_1(L2_1)
  end
end

-- Original source @HallPrepareRegion.lua, lines 169-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetPrepareLogic]
HallPrepareRegion.SetPrepareLogic = function(self, prepareLogic)
  self.prepareLogic = prepareLogic
end

-- Original source @HallPrepareRegion.lua, lines 173-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnOpen]
HallPrepareRegion.OnOpen = function(self)
  loginfo("HallPrepareRegion:OnOpen")
  if IsHD() then
    return
  end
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
  self:RefreshMandelUI()
end

-- Original source =?, lines 177-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_RefreshRankWidget]
HallPrepareRegion.RefreshRankWidget = function(A0_1, A1_1)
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

-- Original source =?, lines 188-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnRankMatchChanged]
HallPrepareRegion.OnRankMatchChanged = function(A0_1, A1_1)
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

-- Original source @HallPrepareRegion.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnShowBegin]
HallPrepareRegion.OnShowBegin = function(self)
  self:PlayInAnim()
end

-- Original source @HallPrepareRegion.lua, lines 216-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnShow].<upvalue:(*no name)>
HallPrepareRegion.OnShow__L216_238 = function(self)
  logwarning("HallPrepareRegion OnShow")
  if IsHD() then
    return
  end
  self._wtStartBtn:Visible()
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

-- Original source @HallPrepareRegion.lua, lines 240-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnHide]
HallPrepareRegion.OnHide = function(self)
  if IsHD() then
    return
  end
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

-- Original source @HallPrepareRegion.lua, lines 261-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:RefreshMandelUI]
HallPrepareRegion.RefreshMandelUI = function(self)
  if not self._wtMandelbtn then
    return
  end
  if not self._bIsMp then
    loginfo("HallPrepareRegion:Sol HideMandeBrickBtn")
    self._wtMandelbtn:Collapsed()
    return
  end
  local normalInfo = Server.ActivityServer:GetTDMNormalMandelBrickInfo()
  local specialInfo = Server.ActivityServer:GetTDMSpecialMandelBrickInfo()
  if not normalInfo and not specialInfo then
    loginfo("HallPrepareRegion:HideMandeBrickBtn")
    self._wtMandelbtn:Collapsed()
    return
  end
  self._wtMandelbtn:Visible()
  local bFinish = false
  local title = ""
  if normalInfo and specialInfo then
    if normalInfo.bFinish then
      loginfo("ActivityMainPage:SetMandelInfo special")
      title = StringUtil.SequentialFormat("{0}/{1}", specialInfo.weight, specialInfo.total_weight)
      self:SetMandelImage(Module.BattlefieldEntry.Config.MandelBrickIcon[specialInfo.type_id])
      bFinish = specialInfo.bFinish
    else
      loginfo("ActivityMainPage:SetMandelInfo normal")
      title = StringUtil.SequentialFormat("{0}/{1}", normalInfo.weight, normalInfo.total_weight)
      self:SetMandelImage(Module.BattlefieldEntry.Config.MandelBrickIcon[normalInfo.type_id])
      bFinish = normalInfo.bFinish
    end
  elseif normalInfo then
    loginfo("ActivityMainPage:SetMandelInfo normal only")
    title = StringUtil.SequentialFormat("{0}/{1}", normalInfo.weight, normalInfo.total_weight)
    self:SetMandelImage(Module.BattlefieldEntry.Config.MandelBrickIcon[normalInfo.type_id])
    bFinish = normalInfo.bFinish
  elseif specialInfo then
    loginfo("ActivityMainPage:SetMandelInfo special only")
    title = StringUtil.SequentialFormat("{0}/{1}", specialInfo.weight, specialInfo.total_weight)
    self:SetMandelImage(Module.BattlefieldEntry.Config.MandelBrickIcon[specialInfo.type_id])
    bFinish = specialInfo.bFinish
  end
  if self:IsAnimationPlaying(self.WBP_Hall_Start_loop_2) then
    self:StopAnimation(self.WBP_Hall_Start_loop_2)
  end
  local tipRecordServer = Server.TipsRecordServer
  if bFinish then
    self._wtMandelGetPanel:SelfHitTestInvisible()
    if not tipRecordServer:GetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim) then
      tipRecordServer:SetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim, true)
      self:PlayAnimation(self.WBP_Hall_Start_complete, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  else
    self._wtMandelGetPanel:Collapsed()
    tipRecordServer:SetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim, false)
    self:PlayAnimation(self.WBP_Hall_Start_loop_2, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  end
  self._wtMandelTitle:SetText(title)
end

-- Original source @HallPrepareRegion.lua, lines 323-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetMandelImage]
HallPrepareRegion.SetMandelImage = function(self, imagePath)
  local imageAssetCache = Facade.UIManager.stubUIImageRes:TryGetResByPath(imagePath)
  if imageAssetCache == nil or not isvalid(imageAssetCache) then
    local function fOnImageLoadFinished(mapPath2ResIns)
      local _, asset = next(mapPath2ResIns)
      
      if asset and isvalid(asset) then
        local MatIns = self._wtMandelImage:GetDynamicMaterial()
        if MatIns then
          MatIns:SetTextureParameterValue("Texture_Main", asset)
        end
      end
    end
    
    Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath, fOnImageLoadFinished)
  else
    local MatIns = self._wtMandelImage:GetDynamicMaterial()
    if MatIns then
      MatIns:SetTextureParameterValue("Texture_Main", imageAssetCache)
    end
  end
end

-- Original source @HallPrepareRegion.lua, lines 345-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:RegTDMMapReddot]
HallPrepareRegion.RegTDMMapReddot = function(self)
  loginfo("HallPrepareRegion:RegTDMMapReddot")
  local reddotData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.TDMMap, "")
  if reddotData then
    self._mapReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtMapReddotCanvas, {
      {reddotData = reddotData}
    })
  else
    logerror("HallPrepareRegion:RegTDMMapReddot, reddotData is nil!!!")
  end
end

-- Original source @HallPrepareRegion.lua, lines 355-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:PlayInAnim]
HallPrepareRegion.PlayInAnim = function(self)
  if not isvalid(self) then
    return
  end
  if self:IsAnimationPlaying(self.WBP_Hall_Start_loop) then
    self:StopAnimation(self.WBP_Hall_Start_loop)
  end
  self:PlayAnimation(self.WBP_Hall_Start_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @HallPrepareRegion.lua, lines 365-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:PlayMapRefreshAnim]
HallPrepareRegion.PlayMapRefreshAnim = function(self)
  self:PlayAnimation(self.WBP_Hall_Start_Pc_Refresh, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @HallPrepareRegion.lua, lines 369-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnRelayConnected]
HallPrepareRegion.OnRelayConnected = function(self)
  self:_OnPrepareStateRefreshed()
end

-- Original source @HallPrepareRegion.lua, lines 373-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnClose]
HallPrepareRegion.OnClose = function(self)
  if IsHD() then
    return
  end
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
    if DFHD_LUA == 0 then
      UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
    end
  end
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  Facade.UIManager.Events.evtOnCultureChanged:RemoveListener(self._OnCultureChanged, self)
  self:RemoveAllLuaEvent()
  self.prepareLogic.RemoveEvents()
  if self._mapReddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._mapReddot)
  end
end

-- Original source @HallPrepareRegion.lua, lines 408-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnRankTipBtnClicked]
HallPrepareRegion.OnRankTipBtnClicked = function(self)
  if not self._wtTipHandle then
    if self.Points == 1 then
      if self._bIsMp then
        self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.IrisSafeHouse.Config.Loc.ScoreTipText, self._wtDFTipsAnchor)
      else
        self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.IrisSafeHouse.Config.Loc.RankTipText, self._wtDFTipsAnchor)
      end
    end
  else
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @HallPrepareRegion.lua, lines 424-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ShowCommonMessageWithAnchor]
HallPrepareRegion.ShowCommonMessageWithAnchor = function(self, content, tipsAnchor)
  return Module.CommonTips:ShowCommonMessageWithAnchor(content, tipsAnchor)
end

-- Original source @HallPrepareRegion.lua, lines 428-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:RemoveCommonMessageWithAnchor]
HallPrepareRegion.RemoveCommonMessageWithAnchor = function(self, handle, tipsAnchor)
  Module.CommonTips:RemoveCommonMessageWithAnchor(handle, tipsAnchor)
end

-- Original source @HallPrepareRegion.lua, lines 432-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnHovered]
HallPrepareRegion.OnHovered = function(self)
  if self._bIsMp then
    self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.IrisSafeHouse.Config.Loc.ScoreTipText, self._wtDFTipsAnchor)
  else
    self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.IrisSafeHouse.Config.Loc.RankTipText, self._wtDFTipsAnchor)
  end
end

-- Original source @HallPrepareRegion.lua, lines 440-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnUnhovered]
HallPrepareRegion.OnUnhovered = function(self)
  if self._wtTipHandle then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @HallPrepareRegion.lua, lines 447-492.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_InitEvents]
HallPrepareRegion.InitEvents = function(self)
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
  if DFHD_LUA == 0 then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  end
end

-- Original source @HallPrepareRegion.lua, lines 494-518.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnHandleMouseButtonUpEvent]
HallPrepareRegion.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  self:CancelSOLChallengeSignUpTip()
  if not self._wtTipHandle then
    return
  end
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  local bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._wtRankTipBtn, absolutePoint)
  if bInsideTipBtn then
    return
  else
    local tipWidget = self._wtTipHandle:GetUIIns()
    if tipWidget then
      bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(tipWidget, absolutePoint)
      if bInsideTipBtn then
        return
      else
        self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
        self._wtTipHandle = nil
      end
    else
      self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
      self._wtTipHandle = nil
    end
  end
end

-- Original source @HallPrepareRegion.lua, lines 520-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_InitStateMap]
HallPrepareRegion.InitStateMap = function(self)
  self._stateMap = self.prepareLogic.GetStateMap()
end

-- Original source @HallPrepareRegion.lua, lines 524-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnAnimFinished]
HallPrepareRegion.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Hall_Start_in then
    if self:IsAnimationPlaying(self.WBP_Hall_Start_loop) then
      self:StopAnimation(self.WBP_Hall_Start_loop)
    end
    self:PlayAnimation(self.WBP_Hall_Start_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @HallPrepareRegion.lua, lines 533-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnPrepareStateChanged]
HallPrepareRegion.OnPrepareStateChanged = function(self, state, preState)
  loginfo(string.format("[HallPrepareRegion] in team:%s,teamnum>1:%s,isCaptial:%s,isready:%s", Server.TeamServer:IsInTeam(), Server.TeamServer:GetTeamNum() > 1, Server.TeamServer:IsCaptial(), Server.TeamServer:IsReady()))
  logwarning("HallPrepareRegion:_OnPrepareStateChanged", tostring(state), tostring(preState))
  if self._bIsMp then
    self:RefreshWidgetsMP(preState, state)
  else
    self:RefreshWidgetsSOL()
  end
end

-- Original source @HallPrepareRegion.lua, lines 544-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetPrepareState]
HallPrepareRegion.SetPrepareState = function(self, newState)
  self.prepareLogic.SetPrepareState(newState)
end

-- Original source @HallPrepareRegion.lua, lines 549-551.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:GetPrepareState]
HallPrepareRegion.GetPrepareState = function(self)
  return self.prepareLogic.GetPrepareState()
end

-- Original source @HallPrepareRegion.lua, lines 553-576.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:RefreshWidgetsSOL]
HallPrepareRegion.RefreshWidgetsSOL = function(self)
  loginfo("HallPrepareRegion:RefreshWidgetsSOL")
  local Config = self.prepareLogic.GetConfig()
  local prepareState = self:GetPrepareState()
  if prepareState == Config.EMathingState.Cancelready or prepareState == Config.EMathingState.ExitSOLChallenge then
    self:SetType(2)
  else
    self:SetType(1)
  end
  if prepareState == Config.EMathingState.AdvanceSettle then
    self:SOLChallengeSettlement(true)
  else
    self:SOLChallengeSettlement(false)
  end
  local stateInfo = self._stateMap[prepareState]
  self._wtPrepareBtnText:SetText(stateInfo.fGetStartButtonText())
  self:CheckShowLoadout()
  self:CheckShowMap()
  self:_RefreshRankWidget()
  self:_RefreshMutilPersonInfo()
  self:CheckNeedHideAutoAppendMember()
end

-- Original source @HallPrepareRegion.lua, lines 580-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:RefreshWidgetsMP]
HallPrepareRegion.RefreshWidgetsMP = function(self, from, to)
  local Config = self.prepareLogic.GetConfig()
  local teamNum = Server.TeamServer:GetTeamNum()
  local prepareState = self:GetPrepareState()
  if prepareState == Config.EPrepareType.Ready then
    self:SetType(2)
  else
    self:SetType(1)
  end
  local stateInfo = self._stateMap[prepareState]
  self._wtPrepareBtnText:SetText(stateInfo.fGetStartButtonText())
  local fromState = self._stateMap[from]
  local toState = self._stateMap[to]
  if fromState.fLeave then
    trycall(fromState.fLeave)
  end
  if toState.fEnter then
    trycall(toState.fEnter)
  end
  self:_RefreshRankWidget()
end

-- Original source @HallPrepareRegion.lua, lines 608-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnStartMatching]
HallPrepareRegion.OnStartMatching = function(self)
end

-- Original source @HallPrepareRegion.lua, lines 612-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnPrepareJoinMatchSOL]
HallPrepareRegion.OnPrepareJoinMatchSOL = function(self)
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

-- Original source @HallPrepareRegion.lua, lines 626-628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnEndMatching]
HallPrepareRegion.OnEndMatching = function(self)
  self._wtCheckBtnBox:SelfHitTestInvisible()
end

-- Original source @HallPrepareRegion.lua, lines 630-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnPrepareStateRefreshed]
HallPrepareRegion.OnPrepareStateRefreshed = function(self)
  loginfo("[HallPrepareRegion]:_OnPrepareStateRefreshed")
  if self.prepareLogic then
    self.prepareLogic.OnPrepareStateRefreshed()
  end
end

-- Original source @HallPrepareRegion.lua, lines 638-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnAutoMatchOptionChanged]
HallPrepareRegion.OnAutoMatchOptionChanged = function(self, bIsChecked)
  if Server.TeamServer:IsInTeam() then
    Server.TeamServer:SetAutoMatchTeamMates(bIsChecked)
    Server.TeamServer:AsyncChangeTeamMatchMode(Server.TeamServer:GetTeamID(), Server.GameModeServer:GetMatchModes(), Server.TeamServer:GetAutoMatchTeamMates())
  else
    Module.Team:SetUserMatchTeammateState(bIsChecked)
    Server.TeamServer:SetAutoMatchTeamMates(bIsChecked)
  end
end

-- Original source @HallPrepareRegion.lua, lines 652-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnLoadbtnCicked]
HallPrepareRegion.OnLoadbtnCicked = function(self)
  LogAnalysisTool.SignButtonClicked(20030008)
  Module.ArmedForce:ShowMainPanel()
end

-- Original source @HallPrepareRegion.lua, lines 657-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnMandelBtnClick]
HallPrepareRegion.OnMandelBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.MandelPopWindow, nil, nil)
end

-- Original source @HallPrepareRegion.lua, lines 661-669.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_RetrieveOutfitState]
HallPrepareRegion.RetrieveOutfitState = function(self)
  local Srv = Server.TeamServer
  local state = Srv:GetReadyState()
  if Srv:HasState(state, TeamMemberState.MemPrepareComplete) and Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
    logwarning("[darc]", "prepared bit set, MarkOutfitFlowFlag")
    Module.ArmedForce:MarkOutfitFlowFlag(false)
  end
end

-- Original source @HallPrepareRegion.lua, lines 672-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnIsInTeamChanged]
HallPrepareRegion.OnIsInTeamChanged = function(self, bIsInTeam)
  if not bIsInTeam then
    self:_OnAutoMatchChanged(Module.Team:GetMatchTeammateState())
    Server.TeamServer:SetAutoMatchTeamMates(Module.Team:GetMatchTeammateState())
  else
    self:_OnAutoMatchChanged(Server.TeamServer:GetAutoMatchTeamMates())
  end
  self:_OnPrepareStateRefreshed()
end

-- Original source @HallPrepareRegion.lua, lines 683-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnOutfitFlagChanged]
HallPrepareRegion.OnOutfitFlagChanged = function(self)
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

-- Original source @HallPrepareRegion.lua, lines 699-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnAutoMatchChanged]
HallPrepareRegion.OnAutoMatchChanged = function(self, IsAutoMatch)
  logwarning("[darc]", "now set auto match state to ", IsAutoMatch)
  if Server.TeamServer:GetTeamNum() <= 1 or Server.TeamServer:IsCaptial() then
    logerror("HallPrepareRegion:_OnAutoMatchChanged AutoMatchChecked set", IsAutoMatch, Module.Team:GetMatchTeammateState())
    Module.Team:SetUserMatchTeammateState(IsAutoMatch)
  end
  self._wtAutoMatchWidget:SetIsChecked(Module.Team:GetMatchTeammateState(), true)
  logerror("HallPrepareRegion:_OnAutoMatchChanged AutoMatchChecked", IsAutoMatch, Module.Team:GetMatchTeammateState())
  if Server.TeamServer:IsMember() then
    self:SetAutoMatchGrey(true)
  end
end

-- Original source @HallPrepareRegion.lua, lines 712-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnJoinTeam]
HallPrepareRegion.OnJoinTeam = function(self, teamId)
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

-- Original source @HallPrepareRegion.lua, lines 728-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnMatchModeUpdated].<upvalue:(*no name)>
HallPrepareRegion.OnMatchModeUpdated__L728_738 = function(self, matchMode)
  loginfo("[HallPrepareRegion] _OnMatchModeUpdated is sol:", matchMode and matchMode.game_rule == MatchGameRule.SOLGameRule)
  if matchMode and matchMode.map_id ~= 0 and matchMode.game_rule ~= MatchGameRule.SOLGameRule then
    Server.TeamServer:EnableSOLRankMatch(false)
    if Server.TeamServer:IsCaptial() then
      Server.TeamServer:SendEnableRankMatch()
    end
  end
  self:_RefreshMapInfo(matchMode)
  self:_RefreshSkinInfo(false)
end

-- Original source @HallPrepareRegion.lua, lines 741-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_RefreshMapInfo]
HallPrepareRegion.RefreshMapInfo = function(self, matchMode)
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
      logwarning("[HallPrepareRegion] matchMode is SOLChallenge,need get next")
      if Server.TeamServer:IsCaptial() then
        Server.TeamServer:AsyncChangeTeamMatchMode(Server.TeamServer:GetTeamID(), {matchMode}, Server.TeamServer:GetAutoMatchTeamMates())
      else
        Server.GameModeServer:SetMatchMode(matchMode)
        Server.GameModeServer:SetMatchModes({matchMode})
      end
    end
  end
  local matchModeID = tostring(setdefault(matchMode.match_mode_id, 0))
  logwarning("[HallPrepareRegion] _RefreshMapInfo:", matchModeID)
  if matchModeID == 0 then
    logwarning("[HallPrepareRegion]:no target mode")
  end
  local Config = self.prepareLogic.GetConfig()
  local newMapName
  local mapImg = "Texture2D'/Game/UI/UIAtlas/System/Hall/Sp/Hall_Sp_MobileBg_01.Hall_Sp_MobileBg_01'"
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
          mapImg = v.SmallMapIconPath
          break
        end
      end
    else
      newMapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeID, false)
    end
    local pointId = Server.GameModeServer:GetEntranceIdByMatchModeId(matchMode.match_mode_id, Server.GameModeServer:CheckMatchModeIsBossMode(matchMode))
    if Module.IrisSafeHouse.Config.SolValuePointIdIcon[pointId] then
      mapImg = Module.IrisSafeHouse.Config.SolValuePointIdIcon[pointId][matchMode.sub_mode]
    end
  end
  self._wtMapName:SetText(newMapName or Config.Loc.WithoutTarget)
  self._wtMapImg:AsyncSetImagePath(mapImg)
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

-- Original source @HallPrepareRegion.lua, lines 833-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnSOLChallengeMemberSettled]
HallPrepareRegion.OnSOLChallengeMemberSettled = function(self)
  self:_OnPrepareStateRefreshed()
  self:_RefreshMapInfo(Server.GameModeServer:GetMatchMode())
end

-- Original source @HallPrepareRegion.lua, lines 838-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnRankMatchChangedNtf]
HallPrepareRegion.OnRankMatchChangedNtf = function(self, bEnableRankMatch)
  loginfo(string.format("[HallPrepareRegion] _OnRankMatchChangedNtf player:%s Set RankcheckBox:%s", Server.AccountServer:GetPlayerIdStr(), tostring(bEnableRankMatch)))
  self:_OnRankMatchChanged(bEnableRankMatch)
end

-- Original source @HallPrepareRegion.lua, lines 843-869.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnRankMatchChanged].<upvalue:(*no name)>
HallPrepareRegion.OnRankMatchChanged__L843_869 = function(self, bEnableRankMatch)
  loginfo(string.format("[HallPrepareRegion] _OnRankMatchChanged player:%s Set RankcheckBox:%s", Server.AccountServer:GetPlayerIdStr(), tostring(bEnableRankMatch)))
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

-- Original source @HallPrepareRegion.lua, lines 871-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnCaptialChanged]
HallPrepareRegion.OnCaptialChanged = function(self)
  self:_OnPrepareStateRefreshed()
  self:_RefreshRankWidget(true)
end

-- Original source @HallPrepareRegion.lua, lines 876-878.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_ShowModuleNtf]
HallPrepareRegion.ShowModuleNtf = function(self)
  self:_RefreshRankWidget()
end

-- Original source @HallPrepareRegion.lua, lines 880-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_CheckRankLockedByRankScore]
HallPrepareRegion.CheckRankLockedByRankScore = function(self)
  return self.prepareLogic.CheckRankLockedByRankScore()
end

-- Original source @HallPrepareRegion.lua, lines 885-974.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_RefreshRankWidget].<upvalue:(*no name)>
HallPrepareRegion.RefreshRankWidget__L885_974 = function(self, bCapticalChanged)
  if Server.MatchServer:GetIsMatching() then
    return
  end
  local bIsLocked, needLevel, unlockTip = self.prepareLogic.CheckRankLockedBySeasonLevel()
  if bIsLocked then
    if not Server.TeamServer:IsMember() then
      loginfo("[HallPrepareRegion] EnableRankMatch:false by locked!")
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
    if Server.GameModeServer:CheckMatchModeIsPeakRank() or Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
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
      loginfo("[HallPrepareRegion] _OnMPRankMatchChanged:true")
      if not Server.TeamServer:IsMember() then
        Server.TeamServer:EnableMPRankMatch(true)
      end
      self:_OnRankMatchChanged(true)
    else
      loginfo("[HallPrepareRegion] _OnMPRankMatchChanged:false")
      self:_OnRankMatchChanged(false)
    end
  elseif Server.TeamServer:GetEnableSOLRankMatch() then
    local matchMode = Server.GameModeServer:GetMatchMode()
    if matchMode and matchMode.match_mode_id ~= 0 and matchMode.game_rule == MatchGameRule.SOLGameRule then
      loginfo("[HallPrepareRegion] _OnSOLRankMatchChanged:true by sol mode")
      if not Server.TeamServer:IsMember() then
        Server.TeamServer:EnableSOLRankMatch(true)
      end
      self:_OnRankMatchChanged(true)
    elseif matchMode and matchMode.match_mode_id ~= 0 then
      loginfo("[HallPrepareRegion] _OnSOLRankMatchChanged:false by raid mode")
      if not Server.TeamServer:IsMember() then
        Server.TeamServer:EnableSOLRankMatch(false)
      end
      self:_OnRankMatchChanged(false)
    else
      loginfo("[HallPrepareRegion] _OnSOLRankMatchChanged:true")
      if not Server.TeamServer:IsMember() then
        Server.TeamServer:EnableSOLRankMatch(true)
      end
      self:_OnRankMatchChanged(true)
    end
  else
    loginfo("[HallPrepareRegion] _OnSOLRankMatchChanged:false")
    self:_OnRankMatchChanged(false)
  end
  if Server.TeamServer:IsCaptial() then
    Server.TeamServer:SendEnableRankMatch()
  end
end

-- Original source @HallPrepareRegion.lua, lines 976-996.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:RefreshRankTip]
HallPrepareRegion.RefreshRankTip = function(self, bIsChecked, bShowWindow, bHighFrequency)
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

-- Original source @HallPrepareRegion.lua, lines 998-1007.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnEnableRankRes]
HallPrepareRegion.OnEnableRankRes = function(self, bIsRankEnable, bShowWindow)
  if not bIsRankEnable then
    self:RefreshRankTipBtn(true, false)
    if bShowWindow then
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.IrisSafeHouse.Config.Loc.RankTipText)
    end
  else
    self:RefreshRankTipBtn(true, true, self:GetReputationAward())
  end
end

-- Original source @HallPrepareRegion.lua, lines 1009-1015.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:GetReputationAward]
HallPrepareRegion.GetReputationAward = function(self)
  if self._bIsMp then
    return Server.RoleInfoServer:GetTDMReputationRankAward()
  else
    return Server.RoleInfoServer:GetSOLReputationRankAward()
  end
end

-- Original source @HallPrepareRegion.lua, lines 1018-1035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_RefreshMutilPersonInfo]
HallPrepareRegion.RefreshMutilPersonInfo = function(self)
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

-- Original source @HallPrepareRegion.lua, lines 1037-1050.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ShowMutilPersonIcon]
HallPrepareRegion.ShowMutilPersonIcon = function(self, bShow)
  bShow = setdefault(bShow, true)
  if not bShow then
    self._wtMultiPersonImg:Collapsed()
    if self._bIsMp then
      self._wtMPMapSelectIcon:SelfHitTestInvisible()
    else
      self._wtMPMapSelectIcon:Collapsed()
    end
  else
    self._wtMultiPersonImg:SelfHitTestInvisible()
    self._wtMPMapSelectIcon:Collapsed()
  end
end

-- Original source @HallPrepareRegion.lua, lines 1052-1062.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetMutilPersonIcon]
HallPrepareRegion.SetMutilPersonIcon = function(self, bmultiPerson)
  if bmultiPerson then
    self:SetImage(1)
  else
    self:SetImage(0)
  end
end

-- Original source @HallPrepareRegion.lua, lines 1064-1090.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_RefreshSkinInfo]
HallPrepareRegion.RefreshSkinInfo = function(self, firstShow)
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

-- Original source @HallPrepareRegion.lua, lines 1092-1108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnSOLExitTeam]
HallPrepareRegion.OnSOLExitTeam = function(self)
  local mode = Server.GameModeServer:GetMatchMode()
  if (not (mode and mode.match_mode_id) or mode.match_mode_id == 0) and not self._bIsMp then
    Module.ArmedForce:ClearOutfitFlowFlag()
    logwarning("[HallPrepareRegion] exitteam resetstate")
  end
  loginfo("[HallPrepareRegion] leave team")
  self:_OnPrepareStateRefreshed()
  if mode then
    self:_RefreshMapInfo(mode)
  end
  self:_RefreshSkinInfo(false)
end

-- Original source @HallPrepareRegion.lua, lines 1110-1125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnSOLKicked]
HallPrepareRegion.OnSOLKicked = function(self)
  local mode = Server.GameModeServer:GetMatchMode()
  if (not (mode and mode.match_mode_id) or mode.match_mode_id == 0) and not self._bIsMp then
    Module.ArmedForce:ClearOutfitFlowFlag()
    logwarning("[HallPrepareRegion] are kicked resetstate")
  end
  loginfo("[HallPrepareRegion] leave team by kicked")
  self:_OnPrepareStateRefreshed()
  if mode then
    self:_RefreshMapInfo(mode)
  end
  self:_RefreshSkinInfo(false)
end

-- Original source @HallPrepareRegion.lua, lines 1128-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnMatchFailedTip]
HallPrepareRegion.OnMatchFailedTip = function(self, failType, playerIds)
  local Config = Module.IrisSafeHouse.Config
  if failType == EMatchFailedReason.CantAddMember then
    local function fConfirmCallback()
      Module.CommonTips:ShowSimpleTip(Config.Loc.CloseAddMemberTipText)
      
      self:_OnAutoMatchBtnClick()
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

-- Original source @HallPrepareRegion.lua, lines 1364-1371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnTeamCreated]
HallPrepareRegion.OnTeamCreated = function(self, teamId)
  if Server.TeamServer:IsCaptial() then
    Server.TeamServer:SendEnableRankMatch()
  end
end

-- Original source @HallPrepareRegion.lua, lines 1376-1392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnAutoMatchBtnClick]
HallPrepareRegion.OnAutoMatchBtnClick = function(self)
  self._bAutoMatchChecked = not self._wtAutoMatchWidget:GetIsChecked()
  local prepareState = self:GetPrepareState()
  local stateInfo = self._stateMap[prepareState]
  logwarning("[darc] View:_OnAutoMatchCheckBoxClick", prepareState, stateInfo)
  if stateInfo ~= nil then
    local bCanSwitchChecked = stateInfo.fAutoMatchClicked(self, self._bAutoMatchChecked)
    if not bCanSwitchChecked then
      self._bAutoMatchChecked = not self._bAutoMatchChecked
    end
    self._wtAutoMatchWidget:SetIsChecked(self._bAutoMatchChecked, false)
    logerror("HallPrepareRegion:_OnAutoMatchBtnClick AutoMatchChecked", self._bAutoMatchChecked, bCanSwitchChecked)
    if not self._bAutoMatchChecked then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.CancelAddMemberTip)
    end
  end
end

-- Original source @HallPrepareRegion.lua, lines 1394-1396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnAutoMatchCheckBoxClick]
HallPrepareRegion.OnAutoMatchCheckBoxClick = function(self, bIsChecked)
  self._bAutoMatchChecked = bIsChecked
end

-- Original source @HallPrepareRegion.lua, lines 1399-1431.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnRankCheckBoxClick]
HallPrepareRegion.OnRankCheckBoxClick = function(self, bIsChecked)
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
  loginfo(string.format("[HallPrepareRegion] _OnRankCheckBoxClick player:%s Set RankcheckBox:%s", Server.AccountServer:GetPlayerIdStr(), tostring(bIsChecked)))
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

-- Original source @HallPrepareRegion.lua, lines 1434-1446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnRankBtnClick]
HallPrepareRegion.OnRankBtnClick = function(self)
  if Server.TeamServer:IsMember() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.OnlyCaptaionCanOperate)
  elseif not self._bIsMp then
    local matchMode = Server.GameModeServer:GetMatchMode()
    if matchMode and matchMode.game_rule ~= MatchGameRule.SOLGameRule then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.CantSelectRankByModeTip)
    end
  end
end

-- Original source @HallPrepareRegion.lua, lines 1448-1451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ResetSkinCheckBoxClick]
HallPrepareRegion.ResetSkinCheckBoxClick = function(self)
  self._bClickSkinCheckBox = false
  self._hResetSkinClickHandler = nil
end

-- Original source @HallPrepareRegion.lua, lines 1454-1503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnSkinCheckBoxClick]
HallPrepareRegion.OnSkinCheckBoxClick = function(self, bIsChecked)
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
end

-- Original source @HallPrepareRegion.lua, lines 1505-1511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SaveSkinCheckState]
HallPrepareRegion.SaveSkinCheckState = function(self, bIsChecked, firstShow)
  Module.LobbyDisplay:SetCharacterDisplayEquipment(bIsChecked)
  if not firstShow then
    Module.LobbyDisplay:SetCharacterDisplayEquipment(bIsChecked)
    Module.LobbyDisplay:SetMainFlowSetCharacterInfo(EMainFlowCtrlType.MainFlowCtrl_SOL, false)
  end
end

-- Original source @HallPrepareRegion.lua, lines 1513-1515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnMapBtnClicked]
HallPrepareRegion.OnMapBtnClicked = function(self)
  self.prepareLogic.OnMapBtnClicked()
end

-- Original source @HallPrepareRegion.lua, lines 1517-1528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnStartBtnClicked]
HallPrepareRegion.OnStartBtnClicked = function(self)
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

-- Original source @HallPrepareRegion.lua, lines 1530-1533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ResetStartClick]
HallPrepareRegion.ResetStartClick = function(self)
  self._bClickStartBtn = false
  self._hResetStartClickHandler = nil
end

-- Original source @HallPrepareRegion.lua, lines 1542-1548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnAllEquipmentValueChanged]
HallPrepareRegion.OnAllEquipmentValueChanged = function(self, totalValue)
  logwarning("PrepareRegionSafeHouse:_OnAllEquipmentValueChanged", totalValue)
  Module.IrisSafeHouse:SetEquipTotalValue(totalValue)
end

-- Original source @HallPrepareRegion.lua, lines 1550-1585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ChecktoShowWarnIcon]
HallPrepareRegion.ChecktoShowWarnIcon = function(self)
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
  local isSeasonLevelLacked = IrisSafeHousePrepareLogic.CheckSeasonLevelLacked()
  local cantTakenPropList = IrisSafeHousePrepareLogic.CheckCantTakenProps()
  local equipValueLacked = IrisSafeHousePrepareLogic.CheckEquipValueLacked()
  local isPackageNotDownload = IrisSafeHousePrepareLogic.CheckLitePackLacked()
  if (isSeasonLevelLacked or 0 < #cantTakenPropList or equipValueLacked or isPackageNotDownload) and self:GetPrepareState() == Config.EMathingState.Cancelready then
    logwarning("PrepareRegionSafeHouse:ChecktoShowWarnIcon SendMatchReadyfalse")
    Server.TeamServer:SendMatchReady(false)
  else
  end
end

-- Original source @HallPrepareRegion.lua, lines 1587-1606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnCSTeamUnreadyNtf]
HallPrepareRegion.OnCSTeamUnreadyNtf = function(self, ntf)
end

-- Original source @HallPrepareRegion.lua, lines 1609-1617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_RefreshPrepareOptionPanels]
HallPrepareRegion.RefreshPrepareOptionPanels = function(self, bFirstSkinRefresh)
  if self._bIsMp then
    self:ShowSkinPanel(false)
    self:CheckNeedHideAutoAppendMember()
    return
  end
  self:_RefreshSkinInfo(bFirstSkinRefresh == true)
  self:CheckNeedHideAutoAppendMember()
end

-- Original source @HallPrepareRegion.lua, lines 1620-1674.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:CheckNeedHideAutoAppendMember]
HallPrepareRegion.CheckNeedHideAutoAppendMember = function(self)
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

-- Original source @HallPrepareRegion.lua, lines 1676-1687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ShowAutoMatchWidget]
HallPrepareRegion.ShowAutoMatchWidget = function(self, bShow)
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

-- Original source @HallPrepareRegion.lua, lines 1690-1712.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:CheckShowLoadout]
HallPrepareRegion.CheckShowLoadout = function(self)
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

-- Original source @HallPrepareRegion.lua, lines 1714-1726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:CheckShowLoadoutAndMapParent]
HallPrepareRegion.CheckShowLoadoutAndMapParent = function(self)
  if not self._wtLoadoutAndMapCanvas then
    return
  end
  if self._bIsMp then
    return
  end
  if self._bShowMap or self._bShowLoadout then
    self._wtLoadoutAndMapCanvas:SelfHitTestInvisible()
  else
    self._wtLoadoutAndMapCanvas:Collapsed()
  end
end

-- Original source @HallPrepareRegion.lua, lines 1728-1741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetAutoMatchGrey]
HallPrepareRegion.SetAutoMatchGrey = function(self, bGrey)
  if not self._wtAutoMatchWidget then
    return
  end
  self._wtAutoMatchWidget:SetCheckBoxGrey(bGrey)
  if bGrey then
    self._bAutoMatchChecked = self._wtAutoMatchWidget:GetIsChecked()
  else
  end
end

-- Original source @HallPrepareRegion.lua, lines 1743-1755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetRankMatchGrey]
HallPrepareRegion.SetRankMatchGrey = function(self, bGrey, bIsLocked)
  if not self._wtRankCheckBox then
    return
  end
  self._wtRankCheckBox:SetCheckBoxGrey(bGrey, bIsLocked)
  if bGrey then
  else
  end
end

-- Original source @HallPrepareRegion.lua, lines 1757-1768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ShowRankWidget]
HallPrepareRegion.ShowRankWidget = function(self, bShow)
  if not self._wtRankCanvas then
    return
  end
  if bShow then
    self._wtRankCanvas:SelfHitTestInvisible()
    self._bShowRank = true
  else
    self._wtRankCanvas:Collapsed()
    self._bShowRank = false
  end
end

-- Original source @HallPrepareRegion.lua, lines 1770-1794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:RefreshRankTipBtn]
HallPrepareRegion.RefreshRankTipBtn = function(self, bChecked, bSupportRank, bReputationAward)
  if not self._wtRankCheckBox then
    return
  end
  loginfo("HallPrepareRegion:RefreshRankTipBtn", bChecked, bSupportRank, bReputationAward)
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

-- Original source @HallPrepareRegion.lua, lines 1796-1815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:CheckShowMap]
HallPrepareRegion.CheckShowMap = function(self)
  if Server.TeamServer:IsInTeam() or Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self:ShowMapInfo(true)
  elseif Server.GameModeServer:HasSelectMapOrMapIsValid() then
    if Server.GameModeServer:CheckNeedArmedForce() then
      if Module.ArmedForce:HasOutfitFlowFlag() then
        self:ShowMapInfo(true)
      else
        self:ShowMapInfo(false)
      end
    else
      self:ShowMapInfo(true)
    end
  else
    self:ShowMapInfo(false)
  end
end

-- Original source @HallPrepareRegion.lua, lines 1817-1830.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ShowMapInfo]
HallPrepareRegion.ShowMapInfo = function(self, bShow)
  if not self._wtMapBtn then
    return
  end
  loginfo("[HallPrepareRegion] show map:" .. tostring(bShow))
  if bShow then
    self._wtMapBtn:Visible()
    self._bShowMap = true
  else
    self._wtMapBtn:Collapsed()
    self._bShowMap = false
  end
  self:CheckShowLoadoutAndMapParent()
end

-- Original source @HallPrepareRegion.lua, lines 1832-1844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ShowLoadout].<upvalue:(*no name)>
HallPrepareRegion.ShowLoadout__L1832_1844 = function(self, bShow)
  if not self._wtLoadoutbtn then
    return
  end
  if bShow then
    self._wtLoadoutbtn:Visible()
    self._bShowLoadout = true
  else
    self._wtLoadoutbtn:Collapsed()
    self._bShowLoadout = false
  end
  self:CheckShowLoadoutAndMapParent()
end

-- Original source @HallPrepareRegion.lua, lines 1846-1855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:ShowSkinPanel]
HallPrepareRegion.ShowSkinPanel = function(self, bShow)
  if not self._wtSkinPanel then
    return
  end
  if bShow then
    self._wtSkinPanel:SelfHitTestInvisible()
  else
    self._wtSkinPanel:Collapsed()
  end
end

-- Original source @HallPrepareRegion.lua, lines 1859-1882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:OnMapChanged]
HallPrepareRegion.OnMapChanged = function(self, modeList)
  loginfo("HallPrepareRegion:OnMapChanged")
  local resultString = Module.Match:GetMapName(EArmedForceMode.MP)
  if modeList then
    local matchIdList = {}
    for k, v in pairs(modeList) do
      table.insert(matchIdList, v.match_mode_id)
    end
    local resourceData = Module.BattlefieldEntry:GetMapResourceDataByMatchIdList(matchIdList)
    local mapImg = resourceData and resourceData.ButtonThumbnail or "Texture2D'/Game/UI/UIAtlas/CommonHall/Sp/Map/CommonHall_Sp_MP_02.CommonHall_Sp_MP_02'"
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

-- Original source @HallPrepareRegion.lua, lines 1884-1887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnCultureChanged]
HallPrepareRegion.OnCultureChanged = function(self)
  loginfo("HallPrepareRegion:_OnCultureChanged")
  self:SetMapName(Module.Match:GetMapName(self._bIsMp and EArmedForceMode.MP or EArmedForceMode.SOL))
end

-- Original source @HallPrepareRegion.lua, lines 1889-1893.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_RefreshMapName]
HallPrepareRegion.RefreshMapName = function(self)
  if not Server.TeamServer:IsInTeam() then
    self:SetMapName(self.prepareLogic.GetMapName())
  end
end

-- Original source @HallPrepareRegion.lua, lines 1896-1904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:SetMapName]
HallPrepareRegion.SetMapName = function(self, name)
  local maxLen = 22
  local width, showedName = StringUtil.GetShowWidthV2(tostring(name), maxLen)
  if maxLen < width then
    showedName = string.format(Module.BattlefieldEntry.Config.Loc.EllipsisSuffix, showedName)
  end
  self._wtMapName:SetText(showedName)
end

-- Original source @HallPrepareRegion.lua, lines 1906-1919.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnPrepareJoinMatchMP]
HallPrepareRegion.OnPrepareJoinMatchMP = function(self)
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

-- Original source @HallPrepareRegion.lua, lines 1921-1935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnTeamModesChanged]
HallPrepareRegion.OnTeamModesChanged = function(self, modes, groupid)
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

-- Original source @HallPrepareRegion.lua, lines 1937-1939.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnTeamInfosUpdated]
HallPrepareRegion.OnTeamInfosUpdated = function(self, teamId)
  self:_RefreshSkinInfo()
end

-- Original source @HallPrepareRegion.lua, lines 1943-1947.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:_OnSOLChallengeSignUpTip]
HallPrepareRegion.OnSOLChallengeSignUpTip = function(self)
  self:PlayAnimation(self.WBP_Hall_Start_flash, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
  self._signUpReddot = Module.ReddotTrie:CreateReddotIns(self._wtMapBtn)
  self._signUpReddot:SetReddotVisible(true, EReddotType.Normal)
end

-- Original source @HallPrepareRegion.lua, lines 1949-1955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.UI.HallPrepareRegion][string:CancelSOLChallengeSignUpTip]
HallPrepareRegion.CancelSOLChallengeSignUpTip = function(self)
  self:StopAnimation(self.WBP_Hall_Start_flash)
  if not hasdestroy(self._signUpReddot) then
    self._signUpReddot:DestroyReddotWidget()
    self._signUpReddot = nil
  end
end

return HallPrepareRegion
