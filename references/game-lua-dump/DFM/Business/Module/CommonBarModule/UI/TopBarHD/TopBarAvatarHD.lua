-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD
-- Debug sources: @TopBarAvatarHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarAvatarHD = {}

-- Original source @TopBarAvatarHD.lua, lines 14-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:Ctor]
TopBarAvatarHD.Ctor = function(self)
  self._wtMemberIcon = self:Wnd("CommonHeadIcon", UIWidgetBase)
  self._wtLevelText = self._wtMemberIcon:Wnd("TextBlock_65", UITextBlock)
  self._wtImage_Prepare = self:Wnd("Image_Prepare", UIImage)
  self._wtImage_Captial = self:Wnd("Image_Captial", UIImage)
  self._wtMicroImg = self:Wnd("DFImage_85", UIImage)
  self._wtMicroImg:Collapsed()
  self._wtImage_Invisibility = self:Wnd("DFImage_Invisibility", UIImage)
  self:SetCppValue("bHandleClickR", true)
end

-- Original source @TopBarAvatarHD.lua, lines 30-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:OnOpen]
TopBarAvatarHD.OnOpen = function(self)
  if rawget(Server, "RoleInfoServer") then
    self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self.OnSeasonLevelUpdate, self)
  end
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtChangeInvisibleState, self.OnRefreshInvisibleState, self)
end

-- Original source @TopBarAvatarHD.lua, lines 39-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:OnRefreshInvisibleState]
TopBarAvatarHD.OnRefreshInvisibleState = function(self)
  if self._isSelf and Module.Friend:GetSelfLoginInvisible() then
    self._wtImage_Prepare:Collapsed()
    self._wtImage_Invisibility:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtImage_Prepare:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtImage_Invisibility:Collapsed()
  end
end

-- Original source @TopBarAvatarHD.lua, lines 50-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:OnClickedR]
TopBarAvatarHD.OnClickedR = function(self)
  if not self._btnTbl then
    return
  end

  local function f()
  end

  local function fOnLoadFinCallback(uiIns)
    uiIns:SetCallback(f, self)
  end

  self.handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonTipsPlayer, fOnLoadFinCallback, nil, self._playerInfo, self, self._btnTbl, self._friendSource, self._teamSource)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if armedForceMode == EArmedForceMode.MP then
    LogAnalysisTool.SignButtonClicked(10120013)
    loginfo(string.format("[CommonBar] clickR headIcon:%d", 10120013))
  elseif armedForceMode == EArmedForceMode.SOL then
    LogAnalysisTool.SignButtonClicked(10030015)
    loginfo(string.format("[CommonBar] clickR headIcon:%d", 10030015))
  end
end

-- Original source @TopBarAvatarHD.lua, lines 80-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:_SetTeammateState]
TopBarAvatarHD.SetTeammateState = function(self, state, bIsCaptial)
  logwarning("TopBarAvatarHD:_SetTeammateState", "id", self.teammateInfo.PlayerID, "state", state, "bIsCaptial", bIsCaptial)
  state = state or 0
  if bIsCaptial and Server.TeamServer:GetTeamNum() > 1 then
    self._wtImage_Captial:SetRenderOpacity(1)
  else
    self._wtImage_Captial:SetRenderOpacity(0)
  end
  local bReady
  if bIsCaptial then
    bReady = Server.TeamServer:GetTeamNum() > 1 or Module.BattlefieldEntry:IsInMPLobby()
  else
    bReady = state & TeamMemberState.MemReady ~= 0
  end
  self._wtImage_Prepare:SetRenderOpacity(1)
  local memberIconImg = self._wtMemberIcon:Wnd("Image_532", UIImage)
  if memberIconImg then
    memberIconImg:SetIsEnabled(true)
  end
  if Server.TeamServer:HasState(state, TeamMemberState.MemOffline) then
    self:SetStyle(StyleType.Offline)
    if memberIconImg then
      memberIconImg:SetIsEnabled(false)
    end
  elseif Server.TeamServer:HasState(state, TeamMemberState.MemInMatch) then
    self:SetStyle(StyleType.InGame)
  elseif bReady then
    self:SetStyle(StyleType.Ready)
  else
    self._wtImage_Prepare:SetRenderOpacity(0)
    self:SetStyle(StyleType.Default)
  end
  if self._isSelf and Module.Friend:GetSelfLoginInvisible() then
    self._wtImage_Prepare:Collapsed()
    self._wtImage_Invisibility:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtImage_Prepare:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtImage_Invisibility:Collapsed()
  end
end

-- Original source @TopBarAvatarHD.lua, lines 133-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:RefreshItem]
TopBarAvatarHD.RefreshItem = function(self, teammateInfo, seatIndex)
  self:_RemoveTips()
  self._isSelf = Server.AccountServer:GetPlayerId() == teammateInfo.PlayerID
  if teammateInfo.PlayerID then
    self:SelfHitTestInvisible()
    self.teammateInfo = teammateInfo
    local playerSimpleInfo = teammateInfo.PlayerSimpleInfo
    playerSimpleInfo.level = Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby and playerSimpleInfo.level or playerSimpleInfo.season_lvl
    if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
      playerSimpleInfo.rank_attended = teammateInfo.PlayerSimpleInfo.mp_rank_attended
      playerSimpleInfo.rank_score = teammateInfo.PlayerSimpleInfo.mp_rank_score
    else
      playerSimpleInfo.rank_attended = teammateInfo.PlayerSimpleInfo.sol_rank_attended
      playerSimpleInfo.rank_score = teammateInfo.PlayerSimpleInfo.sol_rank_score
    end
    logwarning("TopBarAvatarHD:RefreshItem ShowLevel", playerSimpleInfo.level, "id", playerSimpleInfo.player_id)
    self._playerInfo = playerSimpleInfo
    local btnTbl
    if self._isSelf then
      btnTbl = nil
      self._wtMemberIcon:InitPortrait(playerSimpleInfo, HeadIconType.HeadPerInformat)
      local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
      if armedForceMode == EArmedForceMode.MP then
        self._wtMemberIcon:SetLogClickId(10120012)
      elseif armedForceMode == EArmedForceMode.SOL then
        self._wtMemberIcon:SetLogClickId(10030014)
      end
    else
      btnTbl = {
        HeadButtonType.AddFriend,
        HeadButtonType.PlayerInformat,
        HeadButtonType.KickTeam,
        HeadButtonType.PromotTeam,
        HeadButtonType.Report,
        HeadButtonType.ReportVoice
      }
      self._wtMemberIcon:InitPortrait(playerSimpleInfo, HeadIconType.HeadList, btnTbl, FriendApplySource.TeamApply)
      local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
      if armedForceMode == EArmedForceMode.MP then
        self._wtMemberIcon:SetLogClickId(10120013)
      elseif armedForceMode == EArmedForceMode.SOL then
        self._wtMemberIcon:SetLogClickId(10030015)
      end
    end
    self._btnTbl = btnTbl
    local TeamSvr = rawget(Server, "TeamServer") and Server.TeamServer or nil
    if TeamSvr then
      self:_SetTeammateState(self.teammateInfo.State, TeamSvr:IsCaptial(teammateInfo.PlayerID))
    end
    if self._isSelf then
      if Server.TeamServer:GetTeamNum() > 1 then
        local microType = Module.GVoice:GetMicrophoneButtonType()
        self:OnMicroTypeChanged(microType)
        self._wtMicroImg:SelfHitTestInvisible()
      else
        self._wtMicroImg:Collapsed()
      end
    end
  else
    self:Reset()
  end
end

-- Original source @TopBarAvatarHD.lua, lines 207-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:OnSeasonLevelUpdate]
TopBarAvatarHD.OnSeasonLevelUpdate = function(self, seasonLevel, preSeasonLevel, bActivated)
  if self.teammateInfo and self.teammateInfo.PlayerID == Server.AccountServer:GetPlayerId() then
    logwarning("TopBarAvatarHD:OnSeasonLevelUpdate", "seasonLevel", seasonLevel, "preSeasonLevel", preSeasonLevel, "bActivated", bActivated)
    if preSeasonLevel < seasonLevel and bActivated then
      self._wtLevelText:SetText(seasonLevel)
    end
  end
end

-- Original source @TopBarAvatarHD.lua, lines 217-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:Reset]
TopBarAvatarHD.Reset = function(self)
  self:Collapsed()
  self:_RemoveTips()
end

-- Original source @TopBarAvatarHD.lua, lines 222-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:OnClose]
TopBarAvatarHD.OnClose = function(self)
  self:_RemoveTips()
  self:RemoveAllLuaEvent()
end

-- Original source @TopBarAvatarHD.lua, lines 227-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:_RemoveTips]
TopBarAvatarHD.RemoveTips = function(self)
  if self.handle then
    Facade.UIManager:CloseUIByHandle(self.handle)
    self.handle = nil
  end
end

-- Original source @TopBarAvatarHD.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:IsPlayer]
TopBarAvatarHD.IsPlayer = function(self)
  return self._isSelf
end

-- Original source @TopBarAvatarHD.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarAvatarHD][string:OnMicroTypeChanged]
TopBarAvatarHD.OnMicroTypeChanged = function(self, microType)
  self._wtMicroImg:AsyncSetImagePath(Module.Team.Config.MicroStateIconMapping[microType])
end

return TopBarAvatarHD
