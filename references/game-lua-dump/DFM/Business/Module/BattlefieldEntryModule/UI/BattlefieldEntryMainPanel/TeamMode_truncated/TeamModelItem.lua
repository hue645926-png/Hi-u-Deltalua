-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>
-- Debug sources: @TeamModelItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TeamMode_truncated = {}

-- Original source @TeamModelItem.lua, lines 18-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:Ctor]
TeamMode_truncated.Ctor = function(self)
  self._wtNameTxt = self:Wnd("wtNameTxt", UITextBlock)
  self._wtRankIcon = self:Wnd("wtRankIcon", UIImage)
  self._wtRankDivision = self:Wnd("wtRankDivision", UITextBlock)
  self._wtHeroTypeIcon = self:Wnd("wtHeroTypeIcon", UIImage)
  self._wtMicIcon = self:Wnd("wtMicIcon", UIImage)
  self._wtCaptainIcon = self:Wnd("wtCaptainIcon", UIImage)
  self._wtReadyPanel = self:Wnd("wtReadyTxt", UITextBlock)
  self._wtReadyPanel = self:Wnd("wtReadyPanel", UIWidgetBase)
  self._wtOfflineIcon = self:Wnd("wtOfflineIcon", UIImage)
  self._wtExitOrKickBtn = self:Wnd("wtExitOrKickBtn", UIButton)
  self._wtExitOrKickBtn:Event("OnClicked", self._OnExitOrKickBtnClick, self)
  self._wtExitOrKickIcon = self:Wnd("wtExitOrKickIcon", UIImage)
  self._wtPlayerInfoBtn = self:Wnd("wtPlayerInfoBtn", UIButton)
  if IsConsole() then
    self._wtPlatformIcon = self:Wnd("wtPlatformIcon", UIImage)
  end
  self._wtPS5NameTxt = self:Wnd("wtPS5NameTxt", UITextBlock)
  self._wtPS5NameTxt:Collapsed()
  self._wtPlayerInfoBtn:Event("OnClicked", self._OnPlayerInfoBtnClick, self)
  self._wtMicIcon:Collapsed()
  self._wtCaptainIcon:Collapsed()
  self._wtReadyPanel:Collapsed()
  self._wtOfflineIcon:Collapsed()
  self:_UpdateOperateBtnState(false)
end

-- Original source @TeamModelItem.lua, lines 50-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:OnOpen]
TeamMode_truncated.OnOpen = function(self)
end

-- Original source @TeamModelItem.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:OnShowBegin]
TeamMode_truncated.OnShowBegin = function(self)
  if IsHD() then
    self:ObserveInputTypeChange()
  end
end

-- Original source @TeamModelItem.lua, lines 60-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:OnHideBegin]
TeamMode_truncated.OnHideBegin = function(self)
  if IsHD() then
    self:DisableInputTypeObserve()
  end
end

-- Original source @TeamModelItem.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:OnClose]
TeamMode_truncated.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @TeamModelItem.lua, lines 73-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:ToggleListeners]
TeamMode_truncated.ToggleListeners = function(self, bEnable)
  if bEnable == true and not IsHD() and Server.TeamServer:HasOtherMembers() then
    if self._playerSimpleInfo then
      if Server.AccountServer:GetPlayerId() == self._playerSimpleInfo.player_id then
        self._bEnableMic = Module.GVoice:IsMicrophoneOpen()
        self:AddLuaEvent(Module.GVoice.Config.Events.evtMicrophoneButtonTypeChange, self._OnSetSelfMicState, self)
        self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceSpeakStateChange, self._OnGVoiceSpeakStateChange, self)
      else
        self._bEnableMic = true
        self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceRoomMemberRoomStateChange, self._OnGVoiceRoomMemberRoomStateChange, self)
        self:AddLuaEvent(Module.GVoice.Config.Events.evtGVoiceRoomMemberSpeakStateChange, self._OnGVoiceRoomMemberSpeakStateChange, self)
      end
    end
  else
    self:RemoveAllLuaEvent()
  end
end

-- Original source @TeamModelItem.lua, lines 92-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:SetPlayerInfo]
TeamMode_truncated.SetPlayerInfo = function(self, teammateInfo)
  self._wtMicIcon:Collapsed()
  self._wtCaptainIcon:Collapsed()
  self._wtReadyPanel:Collapsed()
  self._wtOfflineIcon:Collapsed()
  self:_UpdateOperateBtnState(false)
  self._teammateInfo = teammateInfo
  self._playerSimpleInfo = self._teammateInfo.PlayerSimpleInfo
  if BattlefieldEntryLogic.IsInMp() then
    self._playerSimpleInfo.rank_attended = self._playerSimpleInfo.mp_rank_attended
    self._playerSimpleInfo.rank_score = self._playerSimpleInfo.mp_rank_score
  else
    self._playerSimpleInfo.rank_attended = self._playerSimpleInfo.sol_rank_attended
    self._playerSimpleInfo.rank_score = self._playerSimpleInfo.sol_rank_score
  end
  if IsConsole() and self._wtPlatformIcon then
    local platID = self._playerSimpleInfo.plat
    local platIconPath = Module.Friend:GetPlatformIconPath(platID, false, true)
    if platIconPath then
      self._wtPlatformIcon:AsyncSetImagePath(platIconPath, false)
      self._wtPlatformIcon:SelfHitTestInvisible()
    else
      self._wtPlatformIcon:Collapsed()
    end
  end
  if self._wtPS5NameTxt then
    if IsPS5Family() and self._playerSimpleInfo.plat == PlatIDType.Plat_Playstation then
      local function callback(PS5OnlineId)
        self._wtPS5NameTxt:Visible()
        
        self._wtPS5NameTxt:SetText(PS5OnlineId)
      end
      
      Module.Social:AsyncGetPS5OnlineIdByUID(self._playerSimpleInfo.player_id, callback, self)
    else
      self._wtPS5NameTxt:Collapsed()
    end
  end
  self._wtNameTxt:SetText(self._teammateInfo.PlayerName)
  local heroIcon = HeroHelperTool.GetHeroExpertIcon(self._teammateInfo.HeroID)
  if heroIcon then
    self._wtHeroTypeIcon:AsyncSetImagePath(heroIcon)
  end
  self._wtRankIcon:SetRankIconNone()
  self._wtRankIcon:SelfHitTestInvisible()
  self._wtRankDivision:SetText(Module.Social.Config.Loc.NoRankDivision)
  self._wtRankDivision:SelfHitTestInvisible()
  if BattlefieldEntryLogic.IsInMp() == true then
    if self._playerSimpleInfo.show_commander_rank_points == 0 then
      if self._playerSimpleInfo.mp_rank_attended == true then
        self._wtRankIcon:SetTournamentIconByScore(self._playerSimpleInfo.mp_rank_score)
        local rankInfo = Module.Tournament:GetRankDataByScore(self._playerSimpleInfo.mp_rank_score)
        self._wtRankDivision:SetText(rankInfo and rankInfo.Name or Module.Social.Config.Loc.NoRankDivision)
      else
        self._wtRankIcon:SetRankIconNone()
      end
    else
      local commanderRankData = Module.Tournament:GetCommanderRankDataByScore(self._playerSimpleInfo.mp_commander_score)
      self._wtRankIcon:SetCommanderIconByScore(self._playerSimpleInfo.mp_commander_score)
      self._wtRankDivision:SetText(commanderRankData and commanderRankData.Name or "--")
    end
  elseif Server.GameModeServer:CheckMatchModeIsPeakRank() then
    if self._playerSimpleInfo.peak_rank_attended then
      self._wtRankIcon:SetPeakIconByScore(self._playerSimpleInfo.peak_rank_score)
      local peakMinorData = Module.Ranking:GetPeakMinorDataByScore(self._playerSimpleInfo.peak_rank_score)
      self._wtRankDivision:SetText(peakMinorData and peakMinorData.MinorRankName or "--")
    else
      self._wtRankIcon:SetRankIconNone()
    end
  elseif self._playerSimpleInfo.sol_rank_attended == true then
    self._wtRankIcon:SetRankingIconByScore(self._playerSimpleInfo.sol_rank_score)
    local rankInfo = Module.Ranking:GetMinorDataByScore(self._playerSimpleInfo.sol_rank_score)
    self._wtRankDivision:SetText(rankInfo and rankInfo.RankName or Module.Social.Config.Loc.NoRankDivision)
  else
    self._wtRankIcon:SetRankIconNone()
  end
  if Server.TeamServer:IsInTeam() == true then
    if Server.TeamServer:GetCapitalID() ~= self._playerSimpleInfo.player_id and self._teammateInfo.State ~= nil and self._teammateInfo.State & TeamMemberState.MemReady ~= 0 and self._teammateInfo.State & TeamMemberState.MemInMatch == 0 then
      self._wtReadyPanel:SelfHitTestInvisible()
    end
    if Server.TeamServer:GetCapitalID() == Server.TeamServer:GetMyID() then
      if Server.AccountServer:GetPlayerId() == self._playerSimpleInfo.player_id then
        self._wtCaptainIcon:SelfHitTestInvisible()
        self:SetType(0)
      else
        self:SetType(1)
      end
      self:_UpdateOperateBtnState(true)
    elseif Server.AccountServer:GetPlayerId() == self._playerSimpleInfo.player_id then
      self:SetType(0)
      self:_UpdateOperateBtnState(true)
    elseif Server.TeamServer:GetCapitalID() == self._playerSimpleInfo.player_id then
      self._wtCaptainIcon:SelfHitTestInvisible()
    end
    if Server.AccountServer:GetPlayerId() ~= self._playerSimpleInfo.player_id and self._teammateInfo.State & TeamMemberState.MemOffline ~= 0 then
      self._wtOfflineIcon:SelfHitTestInvisible()
    end
  end
end

-- Original source @TeamModelItem.lua, lines 225-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:SetName]
TeamMode_truncated.SetName = function(self, name)
  self._wtName:SetText(name)
  return self
end

-- Original source @TeamModelItem.lua, lines 231-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:SetIsSelf]
TeamMode_truncated.SetIsSelf = function(self, isSelf)
  isSelf = setdefault(isSelf, false)
  return self
end

-- Original source @TeamModelItem.lua, lines 238-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:_OnExitOrKickBtnClick]
TeamMode_truncated.OnExitOrKickBtnClick = function(self)
  if Server.TeamServer:IsInTeam() == true then
    if Server.TeamServer:IsCaptial() == true then
      if Server.AccountServer:GetPlayerId() == self._playerSimpleInfo.player_id then
        Module.Recruit:StopRecruitmentAndExitTeam()
      else
        Server.TeamServer:KickMem(self._playerSimpleInfo.player_id)
      end
    elseif Server.AccountServer:GetPlayerId() == self._playerSimpleInfo.player_id then
      Server.TeamServer:ExitTeam()
    end
  end
end

-- Original source @TeamModelItem.lua, lines 254-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:_OnPlayerInfoBtnClick]
TeamMode_truncated.OnPlayerInfoBtnClick = function(self)
  logerror("[v_dzhanshen] TeamModelItem:_OnPlayerInfoBtnClick")
  if isvalid(self._playerSimpleInfo) then
    logerror("[v_dzhanshen] TeamModelItem:_OnPlayerInfoBtnClick playerSimpleInfo valid")
    if Server.AccountServer:GetPlayerId() == self._playerSimpleInfo.player_id then
      Module.RoleInfo:ShowMainPanel(self._playerSimpleInfo.player_id)
    else
      local function fOnLoadFinCallback(uiIns)
      end
      
      local btnTbl = {
        HeadButtonType.PlayerInformat,
        HeadButtonType.AddFriend,
        HeadButtonType.Report
      }
      if Server.TeamServer:IsCaptial() == true and Server.TeamServer:IsMember(self._playerSimpleInfo.player_id) ~= nil then
        table.insert(btnTbl, HeadButtonType.KickTeam)
        table.insert(btnTbl, HeadButtonType.PromotTeam)
      end
      table.insert(btnTbl, HeadButtonType.ReportVoice)
      self.handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonTipsPlayer, fOnLoadFinCallback, nil, self._playerSimpleInfo, self._wtPlayerInfoBtn, btnTbl, FriendApplySource.TeamRelationshipApply)
    end
  end
end

-- Original source @TeamModelItem.lua, lines 278-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:_OnSetSelfMicState]
TeamMode_truncated.OnSetSelfMicState = function(self, eMicWidgetState)
  self._bEnableMic = eMicWidgetState ~= EGVoiceButtonType.Close and eMicWidgetState ~= EGVoiceButtonType.ClosePress
  if self._bEnableMic == true then
  else
    self._wtMicIcon:Collapsed()
  end
end

-- Original source @TeamModelItem.lua, lines 287-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:_OnGVoiceSpeakStateChange]
TeamMode_truncated.OnGVoiceSpeakStateChange = function(self, bIsSpeaking)
  if not hasdestroy(self._wtMicIcon) then
    bIsSpeaking = bIsSpeaking and self._bEnableMic
    if bIsSpeaking == true then
      self._wtMicIcon:Visible()
    else
      self._wtMicIcon:Collapsed()
    end
  end
end

-- Original source @TeamModelItem.lua, lines 298-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:_OnGVoiceRoomMemberRoomStateChange]
TeamMode_truncated.OnGVoiceRoomMemberRoomStateChange = function(self, roomName, roomChannel, openId, action)
  if self._playerSimpleInfo and tonumber(openId) == self._playerSimpleInfo.player_id then
    self._bEnableMic = action == EGVoiceRoomMemberState.kCompleteCodeRoomMemberMicOpen
    if self._bEnableMic then
    else
      self._wtMicIcon:Collapsed()
    end
  end
end

-- Original source @TeamModelItem.lua, lines 309-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:_OnGVoiceRoomMemberSpeakStateChange]
TeamMode_truncated.OnGVoiceRoomMemberSpeakStateChange = function(self, roomName, roomChannel, openId, bIsSpeaking)
  if not hasdestroy(self._wtMicIcon) and self._playerSimpleInfo and tonumber(openId) == self._playerSimpleInfo.player_id then
    bIsSpeaking = bIsSpeaking and self._bEnableMic
    if bIsSpeaking == true then
      self._wtMicIcon:Visible()
    else
      self._wtMicIcon:Collapsed()
    end
  end
end

-- Original source @TeamModelItem.lua, lines 321-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:ObserveInputTypeChange]
TeamMode_truncated.ObserveInputTypeChange = function(self)
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    local curInputType = WidgetUtil.GetCurrentInputType()
    self:_OnInputTypeChanged(curInputType)
  end
end

-- Original source @TeamModelItem.lua, lines 330-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:DisableInputTypeObserve]
TeamMode_truncated.DisableInputTypeObserve = function(self)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
end

-- Original source @TeamModelItem.lua, lines 337-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:_OnInputTypeChanged]
TeamMode_truncated.OnInputTypeChanged = function(self, InputType)
  local isGamepad = InputType == EGPInputType.Gamepad
  if isGamepad then
    self._wtExitOrKickBtn:Collapsed()
  else
    self:_UpdateOperateBtnState()
  end
end

-- Original source @TeamModelItem.lua, lines 347-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.TeamMode<truncated>][string:_UpdateOperateBtnState]
TeamMode_truncated.UpdateOperateBtnState = function(self, valid)
  if IsHD() then
    if valid == nil then
      valid = self._operateBtnState
    else
      self._operateBtnState = valid
      valid = valid and not WidgetUtil.IsGamepad()
    end
  end
  if valid then
    self._wtExitOrKickBtn:SelfHitTestInvisible()
  else
    self._wtExitOrKickBtn:Collapsed()
  end
end

return TeamMode_truncated
