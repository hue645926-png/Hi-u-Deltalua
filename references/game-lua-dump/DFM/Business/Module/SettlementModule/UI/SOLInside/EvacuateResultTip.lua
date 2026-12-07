-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip
-- Debug sources: @EvacuateResultTip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EvacuateResultTip = {}

-- Original source @EvacuateResultTip.lua, lines 17-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:Ctor]
EvacuateResultTip.Ctor = function(self)
  self._wtMapInfoWB = self:Wnd("wtMapInfoWB", UIWidgetBase)
  self._wtMapInfoCP = self._wtMapInfoWB:Wnd("wtMapInfoCP", UIWidgetBase)
  self._wtMapNameTB = self._wtMapInfoWB:Wnd("wtMapNameTB", UITextBlock)
  self._wtMapDifficultyTB = self._wtMapInfoWB:Wnd("wtMapDifficultyTB", UITextBlock)
  self._wtResultTB = self:Wnd("wtResultTB", UITextBlock)
  self._wtTitleTB = self:Wnd("wtTitleTB", UITextBlock)
  self._wtDescTB = self:Wnd("wtDescTB", UITextBlock)
  self._wtPlayTimeTB = self:Wnd("wtPlayTimeTB", UITextBlock)
  self._wtStartTimeTB = self:Wnd("wtPlayTimeTB_1", UITextBlock)
  self._wtStartTimeCP = self:Wnd("wtPlayTimeCP_1", UIWidgetBase)
  self._wtHintTB = self:Wnd("DFTextBlock_59", UITextBlock)
  Module.CommonBar:RegStackUIHideBar(self)
  logerror("[xxww] EvacuateResultTip:Ctor")
end

-- Original source @EvacuateResultTip.lua, lines 37-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:OnOpen]
EvacuateResultTip.OnOpen = function(self)
  logerror("[xxww] EvacuateResultTip:OnOpen")
  self:_SetCurMapIsUnload()
  self:_PlayOpenUIAudio()
  self:_SetMatchInfo()
  self:_SetEndGameInfo()
end

-- Original source @EvacuateResultTip.lua, lines 48-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:OnHide]
EvacuateResultTip.OnHide = function(self)
  logerror("[xxww] EvacuateResultTip:OnHide")
  self:_ReleaseTimer()
end

-- Original source @EvacuateResultTip.lua, lines 53-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:OnClose]
EvacuateResultTip.OnClose = function(self)
  logerror("[xxww] EvacuateResultTip:OnClose")
  self:_ReleaseTimer()
end

-- Original source @EvacuateResultTip.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:OnShowBegin]
EvacuateResultTip.OnShowBegin = function(self)
  Module.Settlement:ShowSettlementBackgroundVideo()
end

-- Original source @EvacuateResultTip.lua, lines 63-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:OnShow]
EvacuateResultTip.OnShow = function(self)
  settlementMgrIns:BroadcastSOLFirstUIShow()
  logerror("[xxww] EvacuateResultTip:OnShow")
  UDFMGameplayBlueprintHelper.StopCurrentExitCutScene(self:GetCppInst())
  if Facade.UIManager:CycleSyncIsLowMemoryState() then
    loginfo("[xxww] EvacuateResultTip:OnShow ULuaExtension.ForceGC()")
    ULuaExtension.ForceGC()
  end
  self:_CreateAutoJumpNextFlowTimer()
end

-- Original source @EvacuateResultTip.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_SetCurMapIsUnload]
EvacuateResultTip.SetCurMapIsUnload = function(self)
  Module.Settlement.Field:SetCurMapIsUnload()
end

-- Original source @EvacuateResultTip.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_PlayOpenUIAudio]
EvacuateResultTip.PlayOpenUIAudio = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UISettlementPopup)
end

-- Original source @EvacuateResultTip.lua, lines 85-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_SetMatchInfo]
EvacuateResultTip.SetMatchInfo = function(self)
  local matchInfo = Server.SettlementServer:GetSettlementMatchInfo()
  if not matchInfo or matchInfo.match_type == EDSMatchType.kDSMatchTypeGuide or not matchModeDataConfigTable then
    self._wtMapInfoCP:Collapsed()
    self._wtStartTimeCP:Collapsed()
    return
  end
  self.subMode = Server.SettlementServer:GetSOLData():SubModeCategory()
  self._wtStartTimeCP:SelfHitTestInvisible()
  local time = TimeUtil.TransTimestamp2MMDDHHMMStr(matchInfo.start_time)
  self._wtStartTimeTB:SetText(time)
  for _, value in pairs(matchModeDataConfigTable) do
    if matchInfo.map_id == value.MapID then
      self._wtMapNameTB:SetText(value.MapName)
      break
    end
  end
  self._wtMapDifficultyTB:SetText(Module.GameMode:GetSubModeNameByMatchModeId(matchInfo.mode_info.match_mode_id, false))
  self._wtMapInfoCP:Visible()
end

-- Original source @EvacuateResultTip.lua, lines 114-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_SetEndGameInfo]
EvacuateResultTip.SetEndGameInfo = function(self)
  local _d = Server.SettlementServer:GetSOLData()
  local endGameInfo = _d and _d.EndGameInfo and _d:EndGameInfo()
  if not endGameInfo then
    return
  end
  self.subMode = setdefault(self.subMode, 1)
  local isPeakRank = self.subMode == Module.Settlement.Config.SOLEscapeResultType.PeakRank
  self._wtHintTB:SetText(isPeakRank and SettlementConfig.Loc.SOLPeakKeepItemsTip or SettlementConfig.Loc.SOLItemsLostTip)
  local bpResultType = 0
  if endGameInfo.type == EGspPlayerResultType.kGspPlayerResultEscaped then
    self:PlayAnimation(self.WBP_SettlementTips_Success, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UISOLSettlementSuccess)
    if Module.Settlement:CheckIsRebornBossTypeSaeedPath() then
      Facade.SoundManager:PlayIngameMusicByName("Music_SOL_Said_Win")
    end
    self._wtResultTB:SetText(SettlementUtil.GetResultTextBySOLSubmodeAndResultType(self.subMode, endGameInfo.type))
    self._wtTitleTB:SetText(Module.Settlement.Config.EscapeInfoType2Text[1])
    self._wtDescTB:SetText(settlementMgrIns:Read4Buffer(endGameInfo.extraction_location))
  else
    bpResultType = 1
    self:PlayAnimation(self.WBP_SettlementTips_fail, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UISOLSettlementFail)
    if endGameInfo.type == EGspPlayerResultType.kGspPlayerResultKilled then
      self._wtResultTB:SetText(SettlementUtil.GetResultTextBySOLSubmodeAndResultType(self.subMode, endGameInfo.type))
      self:_SetDeathInfo(endGameInfo.death_info)
    else
      self._wtTitleTB:Collapsed()
      self._wtDescTB:Collapsed()
      self._wtResultTB:SetText(SettlementUtil.GetResultTextBySOLSubmodeAndResultType(self.subMode, endGameInfo.type))
    end
  end
  self:SetPeak(isPeakRank, bpResultType)
  self._wtPlayTimeTB:SetText(TimeUtil.GetSecondsFormatHHMMSSString(endGameInfo.play_time))
end

-- Original source @EvacuateResultTip.lua, lines 158-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_SetDeathInfo]
EvacuateResultTip.SetDeathInfo = function(self, deathInfo)
  if not deathInfo then
    return
  end
  local gameNick
  if deathInfo.player and deathInfo.player.game_nick ~= "" then
    gameNick = deathInfo.player.game_nick
  elseif deathInfo.ai and deathInfo.ai.game_nick ~= "" then
    gameNick = deathInfo.ai.game_nick
  end
  if gameNick then
    self._wtTitleTB:SetText(Module.Settlement.Config.EscapeInfoType2Text[3])
    if deathInfo.reason == EGspPlayerDeathReason.kGspPlayerDeathReasonKilledByBoss then
      self._wtDescTB:SetText(string.format(ServerTipCode.Boss, settlementMgrIns:Read4Buffer(gameNick)))
    else
      self._wtDescTB:SetText(settlementMgrIns:Read4Buffer(gameNick))
    end
  else
    self._wtTitleTB:SetText(Module.Settlement.Config.EscapeInfoType2Text[4])
    self:_SetAccidentInfo(deathInfo.accident)
  end
  if IsPS5Family() and deathInfo.player and deathInfo.player.game_nick ~= "" then
    logerror("EvacuateResultTip:_SetDeathInfo: TEST", deathInfo.player.player_id)
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local OnlineIdManager = UDFMOnlineIdentityManager.Get(GetWorld())
    if OnlineIdManager then
      local playerOnlineId = OnlineIdManager:GetPlayerPlatformIdByOpenId(deathInfo.player.player_id)
      if not string.isempty(playerOnlineId) then
        self._wtDescTB:SetText(playerOnlineId)
      end
    end
  end
end

-- Original source @EvacuateResultTip.lua, lines 200-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_SetAccidentInfo]
EvacuateResultTip.SetAccidentInfo = function(self, accidentInfo)
  if Module.Settlement.Config.AccidentType2AccidentName[accidentInfo.accident_type] then
    self._wtDescTB:SetText(Module.Settlement.Config.AccidentType2AccidentName[accidentInfo.accident_type])
  else
    self._wtDescTB:SetText(Module.Settlement.Config.AccidentType2AccidentName[EGspAccidentType.kGspAccidentUnKnown])
  end
end

-- Original source @EvacuateResultTip.lua, lines 208-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_CreateAutoJumpNextFlowTimer]
EvacuateResultTip.CreateAutoJumpNextFlowTimer = function(self)
  logerror("[xxww] EvacuateResultTip:_CreateAutoJumpNextFlowTimer")
  self._autoJumpNextFlowTimer = Timer:NewIns(5)
  self._autoJumpNextFlowTimer:AddListener(self._JumpNextFlow, self)
  self._autoJumpNextFlowTimer:Start()
end

-- Original source @EvacuateResultTip.lua, lines 215-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_JumpNextFlow]
EvacuateResultTip.JumpNextFlow = function(self)
  logerror("[xxww] EvacuateResultTip:_JumpNextFlow")
  self:_ReleaseTimer()
  local nextUINavID = Module.Settlement:GetGameSettlementNextUIID(self.UINavID)
  if nextUINavID then
    Facade.UIManager:AsyncShowUI(nextUINavID, nil, nil, true)
  else
    Module.Settlement.Config.Events.evtSettlementEnd:Invoke()
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @EvacuateResultTip.lua, lines 228-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.SOLInside.EvacuateResultTip][string:_ReleaseTimer]
EvacuateResultTip.ReleaseTimer = function(self)
  logerror("[xxww] EvacuateResultTip:_ReleaseTimer")
  if self._autoJumpNextFlowTimer then
    self._autoJumpNextFlowTimer:Release()
    self._autoJumpNextFlowTimer = nil
  end
end

return EvacuateResultTip
