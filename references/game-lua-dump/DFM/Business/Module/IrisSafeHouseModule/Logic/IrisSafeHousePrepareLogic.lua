-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic
-- Debug sources: @IrisSafeHousePrepareLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IrisSafeHousePrepareLogic = {}

-- Original source @IrisSafeHousePrepareLogic.lua, lines 21-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:-1][string:fMapClicked]
IrisSafeHousePrepareLogic.GetStateMap_fMapClicked = function()
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 22-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:-1][string:fAutoMatchClicked]
IrisSafeHousePrepareLogic.GetStateMap_fAutoMatchClicked = function(self, bIsChecked)
  return true
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 23-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:-1][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText = function()
  return ""
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 27-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:0][string:fStartClicked]
IrisSafeHousePrepareLogic.GetStateMap_fStartClicked = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchBattleReady)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    if not Module.ArmedForce:HasOutfitFlowFlag() then
      Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow)
    end
    return
  end
  if Server.TeamServer:IsMember() then
    Module.ArmedForce:ShowMainPanel(Module.ArmedForce.Config.EEnterFrom.PrepareFlow)
  else
    local matchMode = Server.GameModeServer:GetMatchMode()
    Module.SandBoxMap:Jump(matchMode and matchMode.map_id, Server.GameModeServer:CheckMatchModeIsBossMode(matchMode))
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 45-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:0][string:fMapClicked]
IrisSafeHousePrepareLogic.GetStateMap_fMapClicked__L45_53 = function()
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode and matchMode.map_id and matchMode.map_id ~= 0 then
    Module.SandBoxMap:Jump(matchMode and matchMode.map_id, Server.GameModeServer:CheckMatchModeIsBossMode(matchMode))
  else
    Module.SandBoxMap:Jump()
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 54-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:0][string:fAutoMatchClicked]
IrisSafeHousePrepareLogic.GetStateMap_fAutoMatchClicked__L54_63 = function(self, bIsChecked)
  if Server.TeamServer:IsCaptial() then
    self:_OnAutoMatchOptionChanged(bIsChecked)
  else
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.OnlyCaptaionCanOperate)
    return false
  end
  return true
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:0][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText__L64_66 = function()
  return Config.Loc.Prepare
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 70-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:1][string:fStartClicked]
IrisSafeHousePrepareLogic.GetStateMap_fStartClicked__L70_203 = function()
  logwarning("captainStartBtnClick")
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchEnterGame)
  local bInProtectTime, sec = Module.Ranking:IsInSeasonInitProtectTime()
  if bInProtectTime then
    Module.CommonTips:ShowSimpleTip(string.format(Module.Tournament.Config.Loc.SeasonInInitProtectTime, sec))
    return
  end
  local matchMode = Server.GameModeServer:GetMatchMode()
  if Server.GameModeServer:CheckUnknowMode(matchMode) then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.NeedTarget)
    return
  end
  if Server.MatchServer:GetIsMatching() or Server.MatchServer:GetIsWaitForGotoGame() then
    return
  end
  if not Module.Safe:CheckBootInstalled() then
    logerror("IrisSafeHousePrepareLogic Go boot not installed")
    return
  end
  if Server.TeamServer:GetEnableSOLRankMatch() then
    local bIsLocked, _, unlockTip = IrisSafeHousePrepareLogic.CheckRankLockedBySeasonLevel()
    if bIsLocked then
      local tip = unlockTip and unlockTip ~= "" and unlockTip or Config.Loc.CantMatchRankReadyTipText
      Module.CommonTips:ShowSimpleTip(tip)
      return
    end
  end
  local fAllStartCallback = SafeCallBack(function()
    local fStartCallback = SafeCallBack(function()
      Module.ArmedForce:SendAnalysisData(Module.ArmedForce.Config.EAnalysisType.Modify)
      if Server.TeamServer:IsCaptial() then
        local fCallback = SafeCallBack(function()
          Server.TeamServer:SendTeamMatching()
        end)
        logwarning("captainStart")
        IrisSafeHousePrepareLogic.CheckNotAllowedState(fCallback)
      else
        local fCallback = SafeCallBack(function()
          local function fSendMatch()
            local autoMatch = Server.TeamServer:GetAutoMatchTeamMates()
            
            if matchMode.game_rule == MatchGameRule.ArenaGameRule then
              Server.TeamServer:SendPersonMatchingWithParams(Server.GameModeServer:GetMatchModes() or {matchMode}, autoMatch, 0, 0)
            else
              Server.TeamServer:SendPersonMatchingWithParams({matchMode}, autoMatch, 0, 0)
            end
          end
          
          if Server.RoomServer:GetIsInRoom() then
            Module.Room:ExitRoom(fSendMatch)
          else
            fSendMatch()
          end
        end)
        IrisSafeHousePrepareLogic.CheckNotAllowedState(fCallback)
      end
      Module.IrisSafeHouse.Config.evtGoBtnClicked:Invoke()
    end)
    if not Server.TeamServer:IsMember() and matchMode and matchMode.game_rule == MatchGameRule.ArenaGameRule then
      local leastCount = Module.SandBoxMap:GetArenaLeastMapCount()
      local modes = Server.GameModeServer:GetMatchModes()
      local validCount = 0
      local validModeList = {}
      for key, value in pairs(modes) do
        if not Server.GameModeServer:CheckMatchModeIsLocked(value.match_mode_id) and not Module.SandBoxMap:CheckIsNeedDownload(value.map_id) then
          validCount = validCount + 1
          table.insert(validModeList, value)
        end
      end
      if leastCount > validCount then
        local validModes = Module.SandBoxMap:GetValidAndDownloadArenaMatchMode(Server.GameModeServer:GetArenaPointIds()[1])
        Module.SandBoxMap:SetArenaMatchModes(validModes)
        local TeamSvr = Server.TeamServer
        if TeamSvr:IsCaptial() then
          TeamSvr:AsyncChangeTeamMatchMode(TeamSvr:GetTeamID(), validModes, TeamSvr:GetAutoMatchTeamMates())
        else
          Server.GameModeServer:SetMatchID(0)
          Server.GameModeServer:SetMatchMode(validModes[1])
          Server.GameModeServer:SetMatchModes(validModes)
        end
        Module.CommonTips:ShowSimpleTip(StringUtil.PluralTextFormat(Module.BattlefieldEntry.Config.Loc.MapRequiredNum, {num = leastCount}))
        return
      elseif #validModeList ~= #modes then
        Module.SandBoxMap:SetArenaMatchModes(validModeList)
        local TeamSvr = Server.TeamServer
        if TeamSvr:IsCaptial() then
          TeamSvr:AsyncChangeTeamMatchMode(TeamSvr:GetTeamID(), validModeList, TeamSvr:GetAutoMatchTeamMates(), nil, fStartCallback)
        else
          Server.GameModeServer:SetMatchID(0)
          Server.GameModeServer:SetMatchMode(validModeList[1])
          Server.GameModeServer:SetMatchModes(validModeList)
          fStartCallback()
        end
        return
      end
    end
    fStartCallback()
  end)
  Module.PlayerReturn:ConditionalPromptForSOLGuideRestart():Then(function(bReflowTriggerNewPlayerMatch, bNeedNewPlayerMatch)
    if bNeedNewPlayerMatch then
      Module.Guide:BeginReflowNewPlayerMatch()
    else
      if bReflowTriggerNewPlayerMatch then
        Module.Guide:RequestGiveupReflowNewPlayerMatch()
      end
      fAllStartCallback()
    end
  end)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 204-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:1][string:fMapClicked]
IrisSafeHousePrepareLogic.GetStateMap_fMapClicked__L204_211 = function()
  local matchMode = Server.GameModeServer:GetMatchMode()
  Module.SandBoxMap:Jump(matchMode and matchMode.map_id, Server.GameModeServer:CheckMatchModeIsBossMode(matchMode))
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 212-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:1][string:fAutoMatchClicked]
IrisSafeHousePrepareLogic.GetStateMap_fAutoMatchClicked__L212_226 = function(self, bIsChecked)
  local matchMode = Server.GameModeServer:GetMatchMode()
  local addMemberType = matchMode.add_member_type
  if addMemberType == MapBoardAddMemberType.MustAddMember then
    Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ModeForceAddMember)
    return false
  elseif addMemberType == MapBoardAddMemberType.MustNotAddMember then
    Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.ModeForceNotAddMember)
    return false
  end
  self:_OnAutoMatchOptionChanged(bIsChecked)
  return true
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 227-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:1][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText__L227_236 = function()
  if not Server.TeamServer:IsInTeam() then
    return Config.Loc.SingleGo
  end
  local readyNum, totalNum = IrisSafeHousePrepareLogic.GetReadyAndTotalNum()
  if totalNum == 1 then
    return Config.Loc.SingleGo
  end
  return string.format(Config.Loc.CapitalGo, readyNum, totalNum)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 240-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:2][string:fStartClicked]
IrisSafeHousePrepareLogic.GetStateMap_fStartClicked__L240_283 = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIMatchEnterGame)
  local matchMode = Server.GameModeServer:GetMatchMode()
  if Server.GameModeServer:CheckUnknowMode(matchMode) then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.WaitForCaptialSelectTarget)
    return
  end
  if Server.TeamServer:GetEnableSOLRankMatch() then
    local bIsLocked, needLevel = IrisSafeHousePrepareLogic.CheckRankLockedBySeasonLevel()
    if bIsLocked then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.CantMatchRankReadyTipText)
      return
    end
  end
  if not Module.Safe:CheckBootInstalled() then
    logerror("IrisSafeHousePrepareLogic Ready boot not installed")
    return
  end
  local fCallback = SafeCallBack(function()
    Server.TeamServer:SendMatchReady(true)
    if Server.TeamServer:IsInTeam() and Server.TeamServer:GetTeamNum() > 1 then
      local req = pb.CSTeamBroadcastTReq:New()
      req.team_id = Server.TeamServer:GetTeamID()
      req.broadcast_type = TeamBroadcastType.TBTEquitpReady
      req:Request()
    end
  end)
  IrisSafeHousePrepareLogic.CheckNotAllowedState(fCallback)
  Module.IrisSafeHouse.Config.evtReadyBtnClicked:Invoke()
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 288-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:2][string:fAutoMatchClicked]
IrisSafeHousePrepareLogic.GetStateMap_fAutoMatchClicked__L288_292 = function(self, bIsChecked)
  Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.OnlyCaptaionCanOperate)
  return false
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 293-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:2][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText__L293_296 = function()
  local readyNum, totalNum = IrisSafeHousePrepareLogic.GetReadyAndTotalNum()
  return StringUtil.SequentialFormat("{0}[{1}/{2}]", Config.Loc.Ready, readyNum, totalNum)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 300-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:3][string:fStartClicked]
IrisSafeHousePrepareLogic.GetStateMap_fStartClicked__L300_303 = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
  Server.TeamServer:SendMatchReady(false)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 313-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:3][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText__L313_316 = function()
  local readyNum, totalNum = IrisSafeHousePrepareLogic.GetReadyAndTotalNum()
  return StringUtil.SequentialFormat("{0}[{1}/{2}]", Config.Loc.CancelReady, readyNum, totalNum)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 320-323.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:4][string:fStartClicked]
IrisSafeHousePrepareLogic.GetStateMap_fStartClicked__L320_323 = function()
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIClick)
  Server.TeamServer:SendCancelMatching()
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 324-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:4][string:fMapClicked]
IrisSafeHousePrepareLogic.GetStateMap_fMapClicked__L324_327 = function()
  Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.CantSetInMatching)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 328-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:4][string:fAutoMatchClicked]
IrisSafeHousePrepareLogic.GetStateMap_fAutoMatchClicked__L328_332 = function(self, bIsChecked)
  Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.CantSetInMatching)
  return false
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 333-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:4][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText__L333_335 = function()
  return Config.Loc.CancelAction
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 339-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:5][string:fStartClicked]
IrisSafeHousePrepareLogic.GetStateMap_fStartClicked__L339_343 = function()
  Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.OnlyCaptaionCanOperate)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 354-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:5][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText__L354_356 = function()
  return Config.Loc.Matching
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:6][string:fStartClicked]
IrisSafeHousePrepareLogic.GetStateMap_fStartClicked__L360_362 = function()
  Facade.UIManager:AsyncShowUI(UIName2ID.SOLChallengeAdvanceSettlePop, nil, nil, Module.IrisSafeHouse.Config.Loc.AdvanceSettleTip)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 363-365.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:6][string:fMapClicked]
IrisSafeHousePrepareLogic.GetStateMap_fMapClicked__L363_365 = function()
  Module.CommonTips:ShowSimpleTip(Module.Gunsmith.Config.Loc.GunsmithPartMainUIErrorTips)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 375-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:6][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText__L375_377 = function()
  return Config.Loc.AdvanceSettle
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 381-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:7][string:fStartClicked]
IrisSafeHousePrepareLogic.GetStateMap_fStartClicked__L381_399 = function()
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    local function fExit()
      local matchMode = Server.GameModeServer:GetUnknownGameMode()
      
      Server.GameModeServer:SetMatchMode(matchMode, nil, false)
      Server.GameModeServer:SetMatchModes({matchMode})
      Module.Team:EnterSafeHouse()
    end
    
    if not Server.TeamServer:IsInTeam() then
      fExit()
    elseif Server.TeamServer:IsCaptial() then
      Server.TeamServer:AsyncChangeTeamMatchMode(Server.TeamServer:GetTeamID(), {
        Server.GameModeServer:GetUnknownGameMode()
      }, Server.TeamServer:GetAutoMatchTeamMates())
    else
      Server.TeamServer:ExitTeam(fExit)
    end
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 417-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap].<upvalue:_stateMap>[number:7][string:fGetStartButtonText]
IrisSafeHousePrepareLogic.GetStateMap_fGetStartButtonText__L417_419 = function()
  return Config.Loc.ExitSOLChallenge
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 423-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:InitEvents]
IrisSafeHousePrepareLogic.InitEvents = function()
  loginfo("[IrisSafeHousePrepareLogic]:InitEvents")
  _allEvents.hSeatInfoChanged = Module.Team.Config.evtSeatInfoChanged:AddListener(IrisSafeHousePrepareLogic.OnPrepareStateRefreshed)
  _allEvents.hAlreadyEnterMatch = Server.TeamServer.Events.evtAlreadyEnterMatch:AddListener(IrisSafeHousePrepareLogic.OnPrepareStateRefreshed)
  _allEvents.hTeammateStateChanged = Server.TeamServer.Events.evtTeammateStateChanged:AddListener(IrisSafeHousePrepareLogic._OnTeammateStateChanged)
  _allEvents.hTeammateJoined = Server.TeamServer.Events.evtTeammateJoined:AddListener(IrisSafeHousePrepareLogic.OnPrepareStateRefreshed)
  _allEvents.hStartMatching = Server.MatchServer.Events.evtStartMatching:AddListener(IrisSafeHousePrepareLogic._OnStartMatching)
  _allEvents.hPrepareJoinMatch = Server.MatchServer.Events.evtPrepareJoinMatch:AddListener(IrisSafeHousePrepareLogic._OnPrepareJoinMatch)
  _allEvents.hEndMatching = Server.MatchServer.Events.evtEndMatching:AddListener(IrisSafeHousePrepareLogic._OnEndMatching)
  _allEvents.hEndMatchReturnSOLMoney = Server.TeamServer.Events.evtEndMatchReturnSOLMoney:AddListener(IrisSafeHousePrepareLogic._OnEndMatchReturnSOLMoney)
  _allEvents.hTeamInfosUpdated = Server.TeamServer.Events.evtTeamInfosUpdated:AddListener(IrisSafeHousePrepareLogic.OnPrepareStateRefreshed)
  _allEvents.hTeammateEquipChange = Server.TeamServer.Events.evtTeammateEquipChange:AddListener(IrisSafeHousePrepareLogic.OnPrepareStateRefreshed)
  _allEvents.hMatchGatePunish = Server.TeamServer.Events.evtMatchGatePunishFailed:AddListener(IrisSafeHousePrepareLogic._OnMatchGatePunishFailed)
  _allEvents.hTeammateLef = Server.TeamServer.Events.evtTeammateLeft:AddListener(IrisSafeHousePrepareLogic.OnPrepareStateRefreshed)
  _allEvents.hNewSeasonComing = Server.RankingServer.Events.evtNewSeasonComing:AddListener(IrisSafeHousePrepareLogic._OnNewSeasonComing)
  IrisSafeHousePrepareLogic.OnPrepareStateRefreshed()
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 460-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:RemoveEvents]
IrisSafeHousePrepareLogic.RemoveEvents = function()
  loginfo("[IrisSafeHousePrepareLogic]:RemoveEvents")
  Module.Team.Config.evtSeatInfoChanged:RemoveListenerByHandle(_allEvents.hSeatInfoChanged)
  Server.TeamServer.Events.evtAlreadyEnterMatch:RemoveListenerByHandle(_allEvents.hAlreadyEnterMatch)
  Server.TeamServer.Events.evtTeammateStateChanged:RemoveListenerByHandle(_allEvents.hTeammateStateChanged)
  Server.TeamServer.Events.evtTeammateJoined:RemoveListenerByHandle(_allEvents.hTeammateJoined)
  Server.MatchServer.Events.evtStartMatching:RemoveListenerByHandle(_allEvents.hStartMatching)
  Server.MatchServer.Events.evtPrepareJoinMatch:RemoveListenerByHandle(_allEvents.hPrepareJoinMatch)
  Server.MatchServer.Events.evtEndMatching:RemoveListenerByHandle(_allEvents.hEndMatching)
  Server.TeamServer.Events.evtEndMatchReturnSOLMoney:RemoveListenerByHandle(_allEvents.hEndMatchReturnSOLMoney)
  Server.TeamServer.Events.evtTeamInfosUpdated:RemoveListenerByHandle(_allEvents.hTeamInfosUpdated)
  Server.TeamServer.Events.evtTeammateEquipChange:RemoveListenerByHandle(_allEvents.hTeammateEquipChange)
  Server.TeamServer.Events.evtMatchGatePunishFailed:RemoveListenerByHandle(_allEvents.hMatchGatePunish)
  Server.TeamServer.Events.evtTeammateLeft:RemoveListenerByHandle(_allEvents.hTeammateLef)
  Server.RankingServer.Events.evtNewSeasonComing:RemoveListenerByHandle(_allEvents.hNewSeasonComing)
  _allEvents = {}
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 480-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:SetPrepareState]
IrisSafeHousePrepareLogic.SetPrepareState = function(newState)
  loginfo("[HallPrepareRegion]logic:SetPrepareState:" .. tostring(newState))
  local preState = IrisSafeHousePrepareLogic.GetPrepareState()
  Module.IrisSafeHouse.Field:SetPrepareState(newState)
  Module.IrisSafeHouse.Config.evtPrepareStateChanged:Invoke(newState, preState)
  if preState ~= Config.EMathingState.AdvanceSettle then
    if newState == Config.EMathingState.AdvanceSettle then
      Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettleStateChanged:Invoke()
    end
  elseif newState ~= Config.EMathingState.AdvanceSettle then
    Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettleStateChanged:Invoke()
  end
  if preState ~= Config.EMathingState.ExitSOLChallenge then
    if newState == Config.EMathingState.ExitSOLChallenge then
      Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettleStateChanged:Invoke()
    end
  elseif newState ~= Config.EMathingState.ExitSOLChallenge then
    Module.LobbySOLChallenge.Config.Events.evtOnAdvanceSettleStateChanged:Invoke()
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetPrepareState]
IrisSafeHousePrepareLogic.GetPrepareState = function()
  return Module.IrisSafeHouse.Field:GetPrepareState()
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 506-572.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:OnPrepareStateRefreshed]
IrisSafeHousePrepareLogic.OnPrepareStateRefreshed = function()
  loginfo("[HallPrepareRegion]logic:_OnPrepareStateRefreshed")
  if Server.MatchServer:GetIsWaitForGotoGame() then
    loginfo("[IrisSafeHousePrepareLogic] GetIsWaitForGotoGame no need change startText")
    return
  end
  if Server.MatchServer:GetIsMatching() then
    if Server.TeamServer:IsMember() then
      IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.TeammateMatching)
    else
      IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Matching)
      logerror("[IrisSafeHousePrepareLogic]captial in matching")
    end
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() and Server.LobbySOLChallengeServer:CheckIsInAdvanceSettleState() then
    IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.AdvanceSettle)
  elseif Module.LobbySOLChallenge:CheckInSOLChallengeMode() and Server.LobbySOLChallengeServer:CheckCurRoundIsFinished() then
    IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.ExitSOLChallenge)
  elseif Server.GameModeServer:CheckNeedArmedForce() then
    if Module.ArmedForce:HasOutfitFlowFlag() then
      if Server.TeamServer:IsMember() then
        if Server.TeamServer:IsReady() then
          IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Cancelready)
        else
          IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Ready)
        end
      else
        local matchId = Server.GameModeServer:GetMatchModeID()
        if matchId and matchId ~= 0 then
          IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Go)
        else
          IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Prepare)
        end
      end
    else
      IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Prepare)
    end
  elseif Server.TeamServer:IsMember() then
    if Server.TeamServer:IsReady() then
      IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Cancelready)
    else
      IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Ready)
    end
  else
    local matchId = Server.GameModeServer:GetMatchModeID()
    if matchId and matchId ~= 0 then
      IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Go)
    else
      IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Prepare)
    end
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 574-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_OnStartMatching]
IrisSafeHousePrepareLogic.OnStartMatching = function()
  loginfo("[IrisSafeHousePrepareLogic] _OnStartMatching")
  IrisSafeHousePrepareLogic.OnPrepareStateRefreshed()
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode.game_rule == MatchGameRule.SOLGameRule then
    local matchModeId = matchMode.match_mode_id
    local needMoney = Server.GameModeServer:GetCostMoneyByMatchMode(matchMode)
    if 0 < needMoney then
      Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.SOLCostMoneyText, StringUtil.NumberWithThousandBit(needMoney)))
    end
    local skuItemId = Server.GameModeServer:GetSkuItemIdByMatchMode(matchMode)
    if skuItemId ~= 0 then
      local tipText = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ItemNumText, ItemConfigTool.GetItemName(skuItemId), 1)
      Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.SOLCostSkuText, tipText))
    end
  elseif matchMode.game_rule == MatchGameRule.PeakRanksGameRule then
    local num = IrisSafeHousePrepareLogic.GetSecurityDeposit()
    local str = "<dfmrichtext type=\"img\" width=\"48\" height=\"48\" id=\"bankNote\" align=\"0\"/>" .. MathUtil.GetNumberFormatStr(num)
    Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.PeakRankCostMoneyText, str))
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 597-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_OnPrepareJoinMatch]
IrisSafeHousePrepareLogic.OnPrepareJoinMatch = function()
  loginfo("IrisSafeHousePrepareLogic._OnPrepareJoinMatch")
  if Server.TeamServer:IsMember() then
    IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Ready)
  else
    IrisSafeHousePrepareLogic.SetPrepareState(Config.EMathingState.Go)
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 606-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_OnEndMatching]
IrisSafeHousePrepareLogic.OnEndMatching = function()
  loginfo("[IrisSafeHousePrepareLogic] _OnEndMatching")
  IrisSafeHousePrepareLogic.OnPrepareStateRefreshed()
  if Server.MatchServer:GetIsIdle() then
    Module.ExpansionPackCoordinator:CheckIfAutoDownloadPacks(1)
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 626-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_OnEndMatchReturnSOLMoney]
IrisSafeHousePrepareLogic.OnEndMatchReturnSOLMoney = function(bReturnToMail)
  bReturnToMail = setdefault(bReturnToMail, true)
  loginfo("[IrisSafeHousePrepareLogic] _OnEndMatchReturnSOLMoney", bReturnToMail)
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode.game_rule == MatchGameRule.SOLGameRule then
    local matchModeId = matchMode.match_mode_id
    local needMoney = Server.GameModeServer:GetCostMoneyByMatchMode(matchMode)
    if 0 < needMoney then
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.SOLReturnMoneyText)
    end
    local skuItemId = Server.GameModeServer:GetSkuItemIdByMatchMode(matchMode)
    if skuItemId ~= 0 then
      local tipText = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ItemNumText, ItemConfigTool.GetItemName(skuItemId), 1)
      if bReturnToMail then
        Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.SOLReturnSkuToMailText, tipText))
      else
        Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.SOLReturnSkuToInventoryText, tipText))
      end
    end
  elseif matchMode.game_rule == MatchGameRule.PeakRanksGameRule then
    local num = IrisSafeHousePrepareLogic.GetSecurityDeposit()
    local str = "<dfmrichtext type=\"img\" width=\"48\" height=\"48\" id=\"bankNote\" align=\"0\"/>" .. MathUtil.GetNumberFormatStr(num)
    Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.PeakRankReturnMoneyText, str))
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 652-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_OnTeammateStateChanged]
IrisSafeHousePrepareLogic.OnTeammateStateChanged = function(playerId)
  IrisSafeHousePrepareLogic.OnPrepareStateRefreshed()
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 656-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_OnCaptialChanged]
IrisSafeHousePrepareLogic.OnCaptialChanged = function()
  IrisSafeHousePrepareLogic.OnPrepareStateRefreshed()
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 660-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetStateMap]
IrisSafeHousePrepareLogic.GetStateMap = function()
  return _stateMap
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 664-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:StartModifyMap]
IrisSafeHousePrepareLogic.StartModifyMap = function()
  Module.CommonBar:ChangeStackUITab(UIName2ID.SandBoxMapView, function()
    Module.SandBoxMap:EnterSandBoxMap()
  end)
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 674-790.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckCantTakenProps]
IrisSafeHousePrepareLogic.CheckCantTakenProps = function()
  loginfo("IrisSafeHousePrepareLogic.CheckCantTakenProps")
  local checkContainerList = {
    ESlotType.ChestHangingContainer,
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.Pocket
  }
  local banItemTypeList, banItemIdList, banItemCountLimtList, banGroupItemList = Server.GameModeServer:GetModeBanItemData()
  local cantTakenPropList = {}
  local cantTakenMorePropList = {}
  local takenBanLimitCountList = {}
  local cantTakenGroupItemPropList = {}
  local takenBanGroupLimitCountList = {}
  for k, v in pairs(checkContainerList) do
    local slot = Server.InventoryServer:GetSlot(v, ESlotGroup.Player)
    if slot then
      local slotItems = slot:GetItems()
      for i, j in pairs(slotItems or {}) do
        local idstr = string.sub(j.id, 1, 4)
        if table.contains(banItemTypeList or {}, idstr) or table.contains(banItemTypeList or {}, tonumber(idstr)) then
          table.insert(cantTakenPropList, j)
        end
        if table.contains(banItemIdList or {}, j.id) then
          table.insert(cantTakenPropList, j)
        end
        for _, limitData in pairs(banItemCountLimtList or {}) do
          if limitData.item_id and limitData.item_id == j.id then
            if takenBanLimitCountList[j.id] then
              takenBanLimitCountList[j.id] = takenBanLimitCountList[j.id] + j.num
            else
              takenBanLimitCountList[j.id] = j.num
            end
            if takenBanLimitCountList[j.id] >= limitData.limit_count then
              local bNeedAdd = true
              for _, banItem in pairs(cantTakenMorePropList) do
                if banItem.id == j.id then
                  bNeedAdd = false
                  banItem.banItemNum = takenBanLimitCountList[j.id]
                  break
                end
              end
              if bNeedAdd then
                j.banItemLimitCount = limitData.limit_count - 1
                j.banItemNum = takenBanLimitCountList[j.id]
                table.insert(cantTakenMorePropList, j)
              end
            end
          elseif limitData.limit_item_id and limitData.limit_item_id == j.id then
            if takenBanLimitCountList[j.id] then
              takenBanLimitCountList[j.id] = takenBanLimitCountList[j.id] + j.num
            else
              takenBanLimitCountList[j.id] = j.num
            end
            if takenBanLimitCountList[j.id] >= limitData.limit_item_num then
              local bNeedAdd = true
              for _, banItem in pairs(cantTakenMorePropList) do
                if banItem.id == j.id then
                  bNeedAdd = false
                  banItem.banItemNum = takenBanLimitCountList[j.id]
                  break
                end
              end
              if bNeedAdd then
                j.banItemLimitCount = limitData.limit_item_num - 1
                j.banItemNum = takenBanLimitCountList[j.id]
                table.insert(cantTakenMorePropList, j)
              end
            end
          end
        end
        for key, limitData in pairs(banGroupItemList or {}) do
          if table.contains(limitData.item_id_list, j.id) then
            if takenBanGroupLimitCountList[key] then
              takenBanGroupLimitCountList[key].totalNum = takenBanGroupLimitCountList[key].totalNum + j.num
              local bNeedAdd = true
              for _, banItem in pairs(takenBanGroupLimitCountList[key].itemList) do
                if banItem.id == j.id then
                  bNeedAdd = false
                  banItem.banItemNum = banItem.banItemNum + j.num
                  break
                end
              end
              if bNeedAdd then
                local item = {}
                item.id = j.id
                item.banItemNum = j.num
                item.bindType = j.bindType
                table.insert(takenBanGroupLimitCountList[key].itemList, item)
              end
            else
              local item = {}
              item.id = j.id
              item.banItemNum = j.num
              item.bindType = j.bindType
              takenBanGroupLimitCountList[key] = {}
              takenBanGroupLimitCountList[key].itemList = {}
              table.insert(takenBanGroupLimitCountList[key].itemList, item)
              takenBanGroupLimitCountList[key].totalNum = j.num
              takenBanGroupLimitCountList[key].banItemLimitCount = limitData.limit_count - 1
            end
          end
        end
      end
    end
  end
  for key, value in pairs(takenBanGroupLimitCountList) do
    if takenBanGroupLimitCountList[key].totalNum > takenBanGroupLimitCountList[key].banItemLimitCount then
      table.insert(cantTakenGroupItemPropList, value)
    end
  end
  return cantTakenPropList, cantTakenMorePropList, cantTakenGroupItemPropList
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 793-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckPokerIsEnough]
IrisSafeHousePrepareLogic.CheckPokerIsEnough = function()
  loginfo("IrisSafeHousePrepareLogic.CheckPokerIsEnough")
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode.game_rule == MatchGameRule.ArenaGameRule or matchMode.game_rule == MatchGameRule.SOLChallengeRule or matchMode.game_rule == MatchGameRule.PeakRanksGameRule then
    return {}
  end
  local checkContainerList = {
    ESlotType.ChestHangingContainer,
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.Pocket
  }
  local cantTakenPropList = {}
  for k, v in pairs(checkContainerList) do
    local slot = Server.InventoryServer:GetSlot(v, ESlotGroup.Player)
    if slot then
      local slotItems = slot:GetItems()
      for i, j in pairs(slotItems or {}) do
        if j:IsPokerBox() and not j:IsPokerBoxStrictlyFull() then
          table.insert(cantTakenPropList, j)
        end
      end
    end
  end
  return cantTakenPropList
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 824-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckExpiredItem]
IrisSafeHousePrepareLogic.CheckExpiredItem = function()
  loginfo("IrisSafeHousePrepareLogic.CheckExpiredItem")
  local checkContainerList = {
    ESlotType.ChestHangingContainer,
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.Pocket,
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.MeleeWeapon,
    ESlotType.Pistrol
  }
  local expiredList = {}
  local itemList = {}
  for k, v in pairs(checkContainerList) do
    local slot = Server.InventoryServer:GetSlot(v, ESlotGroup.Player)
    if slot then
      local slotItems = slot:GetItems()
      for i, item in pairs(slotItems or {}) do
        local bExpired, timeStamp = item:IsExpiredItem()
        if bExpired and timeStamp ~= 0 and timeStamp < Facade.ClockManager:GetLocalTimestamp() then
          table.insert(expiredList, item)
        else
          local itemMainType = ItemHelperTool.GetMainTypeById(item.id)
          if itemMainType == EItemType.Receiver then
            local propInfo = item:GetRawPropInfo()
            local bIsExpired, expiredPartsIdList = WeaponAssemblyTool.GetExpiredPartIDs(propInfo)
            if bIsExpired then
              for id, count in pairs(expiredPartsIdList) do
                local partItem = ItemBase:NewIns(id, count)
                if partItem then
                  table.insert(expiredList, partItem)
                end
              end
            end
          end
        end
      end
    end
  end
  return expiredList
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 867-875.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckItemIsSku]
IrisSafeHousePrepareLogic.CheckItemIsSku = function(id)
  if id then
    local isStr = tostring(id)
    if string.starts_with(isStr, "15") then
      return true
    end
  end
  return false
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 878-1016.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckHighValueItem]
IrisSafeHousePrepareLogic.CheckHighValueItem = function()
  loginfo("IrisSafeHousePrepareLogic.CheckHighValueItem")
  local checkContainerList = {
    ESlotType.ChestHangingContainer,
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.Pocket
  }
  local qualityLimitList, highValueLimitList, whiteList = Server.GameModeServer:GetHighValueBanItemData()
  local qualityLimitItemList = {}
  local highValueLimitItemList = {}
  local waitCheckContainerList = {}
  local qualityBanList = {}
  if not table.isempty(qualityLimitList) then
    local bLimitSame = true
    local qualityLimit
    local qualityLimitDataList = {}
    for _, limitData in pairs(qualityLimitList) do
      qualityLimitDataList[limitData.limit_pos] = limitData
    end
    for _, slot in pairs(checkContainerList) do
      if qualityLimit == nil then
        if qualityLimitDataList[slot] then
          qualityLimit = qualityLimitDataList[slot].limit_quality
          table.insert(waitCheckContainerList, slot)
        end
      elseif qualityLimitDataList[slot] and table.equal(qualityLimit, qualityLimitDataList[slot].limit_quality) then
        table.insert(waitCheckContainerList, slot)
      end
    end
    for k, v in pairs(checkContainerList) do
      local slot = Server.InventoryServer:GetSlot(v, ESlotGroup.Player)
      if slot then
        local slotItems = slot:GetItems()
        for i, item in pairs(slotItems or {}) do
          if IrisSafeHousePrepareLogic.CheckItemIsSku(item.id) then
            for _, limitData in pairs(qualityLimitList) do
              if v == limitData.limit_pos and table.contains(limitData.limit_quality, item.quality) and not table.contains(whiteList, item.id) then
                if not qualityLimitItemList[v] then
                  qualityLimitItemList[v] = {}
                end
                table.insert(qualityLimitItemList[v], item)
                if qualityLimitItemList[v].limitQuality == nil then
                  qualityLimitItemList[v].limitQuality = limitData.limit_quality
                end
              end
            end
          end
        end
      end
    end
    if not table.isempty(qualityLimitItemList) then
      local baseQualiyList
      local limitCount = 0
      for k, v in pairs(qualityLimitItemList) do
        limitCount = limitCount + 1
        if baseQualiyList == nil then
          baseQualiyList = v.limitQuality
        elseif not table.equal(baseQualiyList, v.limitQuality) then
          qualityLimitItemList[k] = nil
          limitCount = limitCount - 1
          break
        end
      end
      qualityBanList.ItemList = qualityLimitItemList
      qualityBanList.bLimitSame = limitCount == 4 or #waitCheckContainerList == 4
    end
  end
  local highValueBanList = {}
  if table.isempty(qualityLimitItemList) then
    waitCheckContainerList = {}
    local limitPrice
    local limitDataList = {}
    for _, limitData in pairs(highValueLimitList) do
      limitDataList[limitData.limit_pos] = limitData
    end
    for _, slot in pairs(checkContainerList) do
      if limitPrice == nil then
        if limitDataList[slot] and 0 < limitDataList[slot].limit_price then
          limitPrice = limitDataList[slot].limit_price
          table.insert(waitCheckContainerList, slot)
        end
      elseif limitDataList[slot] and limitPrice == limitDataList[slot].limit_price then
        table.insert(waitCheckContainerList, slot)
      end
    end
    for k, v in pairs(checkContainerList) do
      local slot = Server.InventoryServer:GetSlot(v, ESlotGroup.Player)
      if slot then
        local slotItems = slot:GetItems()
        for i, item in pairs(slotItems or {}) do
          if IrisSafeHousePrepareLogic.CheckItemIsSku(item.id) then
            for _, limitData in pairs(highValueLimitList) do
              if v == limitData.limit_pos then
                local price = item:GetSingleSellPrice()
                if 0 < limitData.limit_price and price > limitData.limit_price and not table.contains(whiteList, item.id) then
                  if not highValueLimitItemList[v] then
                    highValueLimitItemList[v] = {}
                  end
                  table.insert(highValueLimitItemList[v], item)
                  if highValueLimitItemList[v].limitPrice == nil then
                    highValueLimitItemList[v].limitPrice = limitData.limit_price
                  end
                end
              end
            end
          end
        end
      end
    end
    if not table.isempty(highValueLimitItemList) then
      limitPrice = nil
      local limitCount = 0
      for k, v in pairs(highValueLimitItemList) do
        limitCount = limitCount + 1
        if limitPrice == nil then
          limitPrice = v.limitPrice
        elseif limitPrice ~= v.limitPrice then
          highValueLimitItemList[k] = nil
          limitCount = limitCount - 1
          break
        end
      end
      highValueBanList.ItemList = highValueLimitItemList
      highValueBanList.bLimitSame = limitCount == 4 or #waitCheckContainerList == 4
    end
  end
  return table.isempty(qualityLimitItemList), qualityBanList, table.isempty(highValueLimitItemList), highValueBanList
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1019-1035.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckSafeBoxItem]
IrisSafeHousePrepareLogic.CheckSafeBoxItem = function()
  loginfo("IrisSafeHousePrepareLogic.CheckSafeBoxItem")
  local cantTakenPropList = {}
  local banItemList = Server.GameModeServer:GetSafeBoxBanItemData()
  if not table.isempty(banItemList) then
    local slot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer, ESlotGroup.Player)
    if slot then
      local slotItems = slot:GetItems()
      for i, item in pairs(slotItems or {}) do
        if table.contains(banItemList or {}, item.id) then
          table.insert(cantTakenPropList, item)
        end
      end
    end
  end
  return cantTakenPropList
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1038-1090.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckBulletLimit]
IrisSafeHousePrepareLogic.CheckBulletLimit = function()
  local matchModeId = Server.GameModeServer:GetMatchModeID()
  if not Module.GameMode:CheckMatchModeIdIsSOLChallenge(matchModeId) then
    return false
  end
  local limitData = Server.LobbySOLChallengeServer:GetModeLimitItemData(matchModeId)
  if table.isempty(limitData) then
    return false
  end
  local info
  for key, value in pairs(limitData) do
    if value.limit_item_type == RollEquipLimitItemType.RELIT_Type_Bullet then
      info = value
      break
    end
  end
  if not info or info.limit_item_num == 0 then
    return false
  end
  local curCount = 0
  local checkContainerList = {
    ESlotType.ChestHangingContainer,
    ESlotType.BagContainer,
    ESlotType.SafeBoxContainer,
    ESlotType.Pocket,
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.MeleeWeapon,
    ESlotType.Pistrol
  }
  for k, v in pairs(checkContainerList) do
    local slot = Server.InventoryServer:GetSlot(v, ESlotGroup.Player)
    if slot then
      local slotItems = slot:GetItems()
      for i, item in pairs(slotItems or {}) do
        if item:IsBullet() then
          curCount = curCount + item.num
        else
          local itemMainType = ItemHelperTool.GetMainTypeById(item.id)
          if itemMainType == EItemType.Receiver then
            local propInfo = item:GetRawPropInfo()
            local currentBulletNum, capacity = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(propInfo)
            curCount = curCount + currentBulletNum
          end
        end
      end
    end
  end
  if curCount > info.limit_item_num then
    return true, info.limit_item_num
  end
  return false
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1094-1159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckItemCantTaken]
IrisSafeHousePrepareLogic.CheckItemCantTaken = function(item)
  if not item.InSlot then
    return false
  end
  if not item.InSlot:IsDepositorySlot() then
    return false
  end
  local matchModeID = Server.GameModeServer:GetMatchModeID()
  if not matchModeID or matchModeID == 0 then
    return false
  end

  local function IsQualityTooHigh(index)
    local equipLevels = Server.GameModeServer:GetEquipLevelByMatchMode()
    if equipLevels[index] ~= nil and equipLevels[index] ~= 0 then
      return item.quality > equipLevels[index]
    end
    return false
  end

  local itemFeatureType = item:GetFeatureType()
  if itemFeatureType == EFeatureType.Equipment then
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    if equipmentFeature then
      if equipmentFeature:IsHelmet() and IsQualityTooHigh(1) then
        return true, 1
      end
      if equipmentFeature:IsBreastPlate() and IsQualityTooHigh(2) then
        return true, 1
      end
    end
  elseif itemFeatureType == EFeatureType.Bullet and IsQualityTooHigh(3) then
    return true, 1
  end
  local banItemTypeList, banItemIdList, banItemCountLimitList = Server.GameModeServer:GetModeBanItemData()
  local idstr = string.sub(item.id, 1, 4)
  if table.contains(banItemTypeList or {}, idstr) then
    return true, 1
  end
  if table.contains(banItemIdList or {}, item.id) then
    return true, 1
  end
  local limitCount = 0
  for _, limitData in pairs(banItemCountLimitList or {}) do
    if limitData.item_id == item.id then
      local checkContainerList = {
        ESlotType.ChestHangingContainer,
        ESlotType.BagContainer,
        ESlotType.SafeBoxContainer,
        ESlotType.Pocket
      }
      for _, slotType in ipairs(checkContainerList) do
        local itemSlot = Server.InventoryServer:GetSlot(slotType, ESlotGroup.Player)
        if itemSlot then
          limitCount = limitCount + itemSlot:GetItemNumById(item.id)
        end
      end
      limitCount = limitCount + item.num
      if limitCount >= limitData.limit_count then
        return true, 2
      end
      break
    end
  end
  return false
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1161-1197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_MatchGatePunishFailed]
IrisSafeHousePrepareLogic.MatchGatePunishFailed = function(ntf)
  local mode = Server.ArmedForceServer:GetCurArmedForceMode()
  if mode == EArmedForceMode.MP then
    return
  end
  if ntf then
    local playerName = ntf.punish_nick_name
    local punishInfo = ntf.punish_info
    loginfo("IrisSafeHousePrepareLogic:OnMatchGatePunishFailed", playerName)
    if playerName and punishInfo then
      do
        local punishMsg = Server.AccountServer:SerializePunishNtfMessage(punishInfo)
        if punishMsg then
          Module.CommonTips:ShowSimpleTip(punishMsg)
          return
        end
        local puishReasonStr = ""
        if punishInfo.reason then
          local accountPunishData = Facade.TableManager:GetTable("AccountPunishReason")
          local findedMsgData = table.find(accountPunishData, function(v, k)
            return k == tostring(punishInfo.reason)
          end)
          if findedMsgData then
            puishReasonStr = findedMsgData.Message
          else
            puishReasonStr = punishInfo.reason
          end
        end
        local limitTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(punishInfo.over_time)
        local tips = string.format(Module.Preparation.Config.Tips.MatchGatePunishFailed, playerName, puishReasonStr, limitTime)
        Module.CommonTips:ShowSimpleTip(tips)
      end
    end
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1199-1208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckEquipValueLacked]
IrisSafeHousePrepareLogic.CheckEquipValueLacked = function()
  loginfo("IrisSafeHousePrepareLogic.CheckEquipValueLacked")
  local equipValue = Module.ArmedForce:GetAllEquipmentValue()
  local needValue, needValueMax = Server.GameModeServer:GetMapNeedValue()
  if needValueMax == 0 then
    return equipValue < needValue, equipValue, needValue, needValueMax
  else
    return equipValue < needValue or equipValue > needValueMax, equipValue, needValue, needValueMax
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1211-1231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetSecurityDeposit]
IrisSafeHousePrepareLogic.GetSecurityDeposit = function()
  local minorRankData
  if Server.TeamServer:IsInTeam() then
    minorRankData = Module.Ranking:GetPeakMinorDataByScore(Server.TeamServer:GetTeamMaxPeakScore())
  else
    minorRankData = Module.Ranking:GetPeakMinorDataByScore()
  end
  local num = 0
  if minorRankData then
    num = minorRankData.GameBet
    if not Server.TeamServer:GetAutoMatchTeamMates() then
      local teamNum = Server.TeamServer:GetTeamNum()
      if teamNum == 1 then
        num = num * 3
      elseif teamNum == 2 then
        num = num * 1.5
      end
    end
  end
  return num
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1234-1247.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckSecurityDepositIsEnough]
IrisSafeHousePrepareLogic.CheckSecurityDepositIsEnough = function()
  loginfo("IrisSafeHousePrepareLogic.CheckSecurityDepositIsEnough")
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode.game_rule ~= MatchGameRule.PeakRanksGameRule or Server.TeamServer:IsMember() then
    return true
  end
  local curMoney = Module.Currency:GetNum(ECurrencyClientId.Tina)
  local needMoney = IrisSafeHousePrepareLogic.GetSecurityDeposit()
  if 0 < needMoney then
    return curMoney >= needMoney, curMoney, needMoney
  else
    return true, curMoney, needMoney
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1249-1264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckMoneyIsEnough]
IrisSafeHousePrepareLogic.CheckMoneyIsEnough = function()
  loginfo("IrisSafeHousePrepareLogic.CheckMoneyIsEnough")
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode.game_rule ~= MatchGameRule.SOLGameRule then
    return true
  end
  local matchModeId = matchMode.match_mode_id
  local mapName = Module.GameMode:GetStandardMapNameByMatchModeId(matchModeId, false)
  local curMoney = Module.Currency:GetNum(ECurrencyClientId.Tina)
  local needMoney = Server.GameModeServer:GetCostMoneyByMatchMode(matchMode)
  if 0 < needMoney then
    return curMoney >= needMoney, curMoney, needMoney, mapName
  else
    return true, curMoney, needMoney, mapName
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1266-1278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckNeedSkuItem]
IrisSafeHousePrepareLogic.CheckNeedSkuItem = function()
  loginfo("IrisSafeHousePrepareLogic.CheckNeedSkuItem")
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode.game_rule ~= MatchGameRule.SOLGameRule then
    return false
  end
  local skuItemId = Server.GameModeServer:GetSkuItemIdByMatchMode(matchMode)
  if skuItemId ~= 0 then
    return true, skuItemId, matchMode.map_id or 0
  else
    return false
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1281-1300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckSeasonLevelLacked]
IrisSafeHousePrepareLogic.CheckSeasonLevelLacked = function()
  local matchMode = Server.GameModeServer:GetMatchMode()
  local matchModeId = Server.GameModeServer:GetMatchModeID()
  local needLevel = 0
  local needRank = 0
  local curRank = Server.RankingServer:GetMinorLevel()
  if matchMode.game_rule == MatchGameRule.ArenaGameRule then
    needLevel = Server.GameModeServer:GetArenaUnlockLevel(matchMode.game_rule)
  elseif matchMode.game_rule == MatchGameRule.SOLChallengeRule then
    needLevel = Server.LobbySOLChallengeServer:GetLimitLevel()
    needRank = Server.LobbySOLChallengeServer:GetLimitRank()
  elseif matchMode.game_rule == MatchGameRule.PeakRanksGameRule then
    needLevel = Server.GameModeServer:GetPeakRankUnlockLevel()
  else
    needLevel = Server.GameModeServer:GetNeedLevelByMatchModeId(matchModeId) or 0
  end
  local seasonLevel = Server.RoleInfoServer.seasonLevel
  logwarning("prepareregionsafehouse checkseasonlevel", "needLevel", needLevel, "seasonLevel", seasonLevel, "needRank", needRank, "seasonRank", curRank)
  return needLevel > seasonLevel, curRank < needRank
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1302-1334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckLitePackLacked]
IrisSafeHousePrepareLogic.CheckLitePackLacked = function()
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() or IsPS5Family() then
    local matchModes = Server.GameModeServer:GetMatchModes()
    if table.isempty(matchModes) then
      matchModes = {
        Server.GameModeServer:GetMatchMode()
      }
    end
    local mapId = 0
    local bIsDownload = false
    local leastCount = 1
    local downloadedCount = 0
    local needDownloadMap = {}
    if matchModes and matchModes[1] and matchModes[1].game_rule == MatchGameRule.ArenaGameRule then
      leastCount = Module.SandBoxMap:GetArenaLeastMapCount()
    end
    for key, value in pairs(matchModes) do
      mapId = value.map_id
      local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(mapId)
      local isDownload = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName)
      logwarning("IrisSafeHousePrepareLogic checkismapdownload", "mapid", mapId, "moduleName", moduleName, "isDownload", isDownload)
      if isDownload then
        downloadedCount = downloadedCount + 1
      else
        table.insert(needDownloadMap, mapId)
      end
    end
    if leastCount <= downloadedCount then
      bIsDownload = true
    end
    return not bIsDownload, needDownloadMap[1] or 0
  else
    return false
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1337-1343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckRankLockedBySeasonLevel]
IrisSafeHousePrepareLogic.CheckRankLockedBySeasonLevel = function()
  local data = Server.ModuleUnlockServer:GetModuleUnlockInfoById(SwitchModuleID.ModuleRankSOL)
  if data then
    return not data.bIsUnlocked, data.unlock1Condition, data.unlocktips
  end
  return false, 0, ""
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1345-1350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetNotAllowNightEquip]
IrisSafeHousePrepareLogic.GetNotAllowNightEquip = function()
  local equipList, weaponList = Server.GameModeServer:GetNotAllowNightEquip()
  local bTakeNight, equipTakeList = Module.ArmedForce:CheckNightVisionLimitByList(equipList)
  local bTakeImaging, weaponTakeList = Module.ArmedForce:CheckThermalImagingLimitByList(weaponList)
  return equipTakeList, weaponTakeList
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1353-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckTakenTotalValue]
IrisSafeHousePrepareLogic.CheckTakenTotalValue = function()
  local matchMode = Server.GameModeServer:GetMatchMode()
  local bValueEnoughLimit = true
  local limitValue = Server.GameModeServer:GetCarryInLimitValue() or 0
  if matchMode and matchMode.game_rule ~= MatchGameRule.ArenaGameRule and 0 < limitValue then
    local totalValue = Server.InventoryServer:FindValuableItem()
    bValueEnoughLimit = limitValue >= totalValue
  end
  return bValueEnoughLimit, limitValue
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1365-1379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckPlayerTotalValue]
IrisSafeHousePrepareLogic.CheckPlayerTotalValue = function()
  local matchMode = Server.GameModeServer:GetMatchMode()
  local bValueEnoughLimit = true
  local limitValue = Server.GameModeServer:GetPlayerTotalCarryInLimitValue() or 0
  local equipValue = 0
  local takenValue = 0
  if matchMode and matchMode.game_rule ~= MatchGameRule.ArenaGameRule and matchMode.game_rule ~= MatchGameRule.SOLChallengeRule and 0 < limitValue then
    equipValue = Module.ArmedForce:GetAllEquipmentValue()
    takenValue = Module.ArmedForce:GetCarryPropsValue()
    local totalValue = equipValue + takenValue
    bValueEnoughLimit = limitValue >= totalValue
  end
  return bValueEnoughLimit, limitValue, equipValue, takenValue
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1381-1699.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckNotAllowedState]
IrisSafeHousePrepareLogic.CheckNotAllowedState = function(_fCallback)
  if not Module.IrisSafeHouse:GetEnableMatchClientCheck() then
    if _fCallback then
      _fCallback()
    end
    return
  end
  if Server.GameModeServer:CheckMatchModeIsBossMode() then
    if Server.TeamServer:IsInTeam() then
      if Server.TeamServer:IsCaptial() then
        local bTeamHasBoss, bBossIsMe = Server.TeamServer:GetHeroPickInfoOfBossMode()
        if not bTeamHasBoss then
          Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.TeamNoPlayBossTipText)
          return
        end
      end
    elseif Server.GameModeServer:GetBossType() ~= 1 then
      Module.CommonTips:ShowSimpleTip(Module.CommonTips:GetErrCode2String(Err.MatchGateRebornBossHeroNotSelected))
      return
    end
  end
  local isSeasonLevelLacked, isSeasonRankLacked = IrisSafeHousePrepareLogic.CheckSeasonLevelLacked()
  if isSeasonLevelLacked then
    local goText = Module.IrisSafeHouse.Config.Loc.SingleGo
    local readyText = Module.IrisSafeHouse.Config.Loc.Ready
    local levelNotEnoughText = Module.IrisSafeHouse.Config.Loc.LevelNotEnough
    local tips = ""
    if Server.TeamServer:IsMember() then
      tips = string.format(levelNotEnoughText, readyText)
    else
      tips = string.format(levelNotEnoughText, goText)
    end
    Module.CommonTips:ShowSimpleTip(tips)
    return
  elseif isSeasonRankLacked then
    local goText = Module.IrisSafeHouse.Config.Loc.SingleGo
    local readyText = Module.IrisSafeHouse.Config.Loc.Ready
    local rankNotEnoughText = Module.IrisSafeHouse.Config.Loc.RankNotEnough
    local tips = ""
    if Server.TeamServer:IsMember() then
      tips = StringUtil.SequentialFormat(rankNotEnoughText, readyText)
    else
      tips = StringUtil.SequentialFormat(rankNotEnoughText, goText)
    end
    Module.CommonTips:ShowSimpleTip(tips)
    return
  end
  local isMapNotDownload, mapId = IrisSafeHousePrepareLogic.CheckLitePackLacked()
  if isMapNotDownload then
    if IsPS5Family() then
      Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.MapNotReady)
      return
    end
    Module.Social:ShowNotDownloadTips(mapId)
    return
  end
  local commonList, specialList = Server.GameModeServer:GetMatchModeEquipTicket()
  if not table.isempty(commonList) or not table.isempty(specialList) then
    local equipId = Server.ArmedForceServer:GetCurRentalPlan_ConsumableID()
    if equipId ~= 0 and not table.contains(commonList, equipId) and not table.contains(specialList, equipId) then
      Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 2, equipId)
      return
    end
  end
  local equipValueLacked, currentValue, mapNeedValue, mapNeedValueMax = IrisSafeHousePrepareLogic.CheckEquipValueLacked()
  if equipValueLacked then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 4, mapNeedValue, currentValue, mapNeedValueMax)
    return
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
    return
  end
  local nightVisonList, thermalImagingList = IrisSafeHousePrepareLogic.GetNotAllowNightEquip()
  if not table.isempty(nightVisonList) or not table.isempty(thermalImagingList) then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 1, nightVisonList, thermalImagingList)
    return
  end
  local bValueEnoughLimit, limitValue = IrisSafeHousePrepareLogic.CheckTakenTotalValue()
  if not bValueEnoughLimit then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 5, StringUtil.NumberWithThousandBit(limitValue))
    return
  end
  local bValueNotMore, playerLimitValue, equipValue, takenValue = IrisSafeHousePrepareLogic.CheckPlayerTotalValue()
  if not bValueNotMore then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 11, StringUtil.NumberWithThousandBit(playerLimitValue), equipValue, takenValue)
    return
  end
  local cantTakenPropList, cantTakenMorePropList, cantTakenGroupPropList = IrisSafeHousePrepareLogic.CheckCantTakenProps()
  if 0 < #cantTakenPropList then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 6, cantTakenPropList, 1)
    return
  end
  if 0 < #cantTakenMorePropList then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 6, cantTakenMorePropList, 2)
    return
  end
  if 0 < #cantTakenGroupPropList then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 6, cantTakenGroupPropList, 3)
    return
  end
  local safeBoxBanList = IrisSafeHousePrepareLogic.CheckSafeBoxItem()
  if not table.isempty(safeBoxBanList) then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 6, safeBoxBanList, 4)
    return
  end
  local bQualityLimited, qualityLimitItemList, bHighValueLimited, highValueLimitItemList = IrisSafeHousePrepareLogic.CheckHighValueItem()
  if not bQualityLimited then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 9, qualityLimitItemList)
    return
  end
  if not bHighValueLimited then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 10, highValueLimitItemList)
    return
  end
  local expiredList = IrisSafeHousePrepareLogic.CheckExpiredItem()
  if not table.isempty(expiredList) then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 8, expiredList)
    return
  end
  local cantTakenPokerList = IrisSafeHousePrepareLogic.CheckPokerIsEnough()
  if 0 < #cantTakenPokerList then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 12, cantTakenPokerList, 5)
    return
  end
  local bBulletEnoughLimit, limitCount = IrisSafeHousePrepareLogic.CheckBulletLimit()
  if bBulletEnoughLimit then
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapNightMatchCheckWindow, nil, nil, 7, limitCount)
    return
  end
  local bMoneyIsEnough, curMoney, needMoney, mapName = IrisSafeHousePrepareLogic.CheckMoneyIsEnough()
  if not bMoneyIsEnough then
    local mainTitle = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLMoneyNotEnoughText, mapName, StringUtil.NumberWithThousandBit(needMoney))
    local secondTitle = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SOLHasMoneyText, StringUtil.NumberWithThousandBit(curMoney))
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, nil, nil, mainTitle, secondTitle, true)
    return
  end
  local bNeedSku, skuItemId, mapId = IrisSafeHousePrepareLogic.CheckNeedSkuItem()
  if bNeedSku then
    local item = Server.InventoryServer:GetItemFromID(skuItemId)
    if not item then
      local cheapBuyItem = {
        id = skuItemId,
        num = 1,
        targetSlotType = ESlotType.None
      }
      local popWindowHandle
      
      local function fBuyCallback(bSuccess)
        if bSuccess then
          if popWindowHandle then
            Facade.UIManager:CloseUIByHandle(popWindowHandle)
            popWindowHandle = nil
          end
          local itemNew = Server.InventoryServer:GetItemFromID(skuItemId)
          if itemNew then
            if not Server.MatchServer:GetIsMatching() and not Server.MatchServer:GetIsWaitForGotoGame() then
              IrisSafeHousePrepareLogic.CheckNotAllowedState(_fCallback)
            end
          else
            local itemName = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ItemNumText, ItemConfigTool.GetItemName(skuItemId), 1)
            Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.SOLAutoPurchaseSkuFailText, itemName))
          end
        elseif Module.SandBoxMap:GetSkuAutoPurchaseState(mapId) then
          local itemName = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.ItemNumText, ItemConfigTool.GetItemName(skuItemId), 1)
          Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.SOLAutoPurchaseSkuFailText, itemName))
        end
      end
      
      if not Module.SandBoxMap:GetSkuAutoPurchaseState(mapId) then
        local function fOnConfirmBtnClick(confirmFluctuationList)
          Module.ComparePrice:DoCheapBuyBatch(confirmFluctuationList, CSCheapBuyScene.CheapBuyScene_Match, fBuyCallback)
        end
        
        local initData = {
          demandItemList = {cheapBuyItem},
          fOnConfirm = fOnConfirmBtnClick,
          style = Module.ComparePrice.BuildCommonCompletionPopStyle(Module.ComparePrice.Config.CommonCompletionSysID.IrisSafeHousePrepare, {
            windowLayoutType = 1,
            auctionPanelItemId = skuItemId,
            cheapBuyScene = CSCheapBuyScene.CheapBuyScene_Mall
          }),
          sourcingConfig = {
            providerTypes = {
              Module.ComparePrice.Config.ItemAcquisitionType.Shop,
              Module.ComparePrice.Config.ItemAcquisitionType.Auction
            }
          }
        }
        popWindowHandle = Module.ComparePrice:ShowCommonCompletionPopWindow(initData)
        LogAnalysisTool.DoSendAutoPurchaseSkuLog(2, false, skuItemId, mapId, Server.GameModeServer:GetMatchModeBossType())
      else
        local exchangeCompleteCheapItemList = {}
        table.insert(exchangeCompleteCheapItemList, cheapBuyItem)
        
        local function fFetchPrice()
          Module.ComparePrice:DoCheapBuyBatch(exchangeCompleteCheapItemList, CSCheapBuyScene.CheapBuyScene_Match, fBuyCallback)
        end
        
        if Server.AuctionServer:CheckIsInSaleList(skuItemId) then
          Server.AuctionServer:FetchSaleList(skuItemId, nil, fFetchPrice)
        else
          fFetchPrice()
        end
        LogAnalysisTool.DoSendAutoPurchaseSkuLog(2, true, skuItemId, mapId, Server.GameModeServer:GetMatchModeBossType())
      end
      return
    end
  end
  local bSecurityDepositEnough = IrisSafeHousePrepareLogic.CheckSecurityDepositIsEnough()
  if not bSecurityDepositEnough then
    Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.PeakRankMoneyNotEnoughText)
    return
  end
  if 1 < Server.TeamServer:GetTeamNum() and Server.TeamServer:IsCaptial() then
    local readyNum, totalNum = IrisSafeHousePrepareLogic.GetReadyAndTotalNum()
    loginfo("readyNum", readyNum, "totalNum", totalNum)
    if readyNum ~= totalNum then
      local otherMembers = Server.TeamServer:GetOtherMembers()
      local notReadyMembers = {}
      for k, v in pairs(otherMembers) do
        if not Server.TeamServer:IsReady(v.PlayerID) or Server.TeamServer:IsInMatch(v.PlayerID) then
          table.insert(notReadyMembers, v)
        end
      end
      local tips = ""
      local length = #notReadyMembers
      for k, v in pairs(notReadyMembers) do
        tips = tips .. v.PlayerName
        if k ~= length then
          tips = tips .. ","
        end
      end
      Module.CommonTips:ShowSimpleTip(string.format(Server.TeamServer.Loc.TeammateCantStart, tips))
      return
    end
  end
  if IrisSafeHousePrepareLogic.CheckRaidIsUseRental(_fCallback) then
    return
  end
  if not IrisSafeHousePrepareLogic.CheckRaidBulletIsEnough(_fCallback) then
    return
  end
  logerror("IrisSafeHousePrepareLogic.CheckNotAllowedState downloadedMapIdAndPackId", IrisSafeHousePrepareLogic.GenDownloadedMapIdStr(), IrisSafeHousePrepareLogic.GenDownloadedPackIdStr())
  if _fCallback then
    _fCallback()
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1701-1711.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GenDownloadedMapIdStr]
IrisSafeHousePrepareLogic.GenDownloadedMapIdStr = function()
  local downloadedMapIdStr = ""
  for k, v in pairs(Server.GameModeServer:GetMatchModes() or {}) do
    local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(v.map_id)
    if Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleName) then
      local connectStr = downloadedMapIdStr == "" and "" or ","
      downloadedMapIdStr = downloadedMapIdStr .. connectStr .. v.map_id
    end
  end
  return downloadedMapIdStr
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1713-1724.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GenDownloadedPackIdStr]
IrisSafeHousePrepareLogic.GenDownloadedPackIdStr = function()
  local packIdStr = ""
  local packIdList = {}
  for k, v in pairs(Server.LitePackServer:GetAllDownloadedQuestIDs() or {}) do
    if not table.contains(packIdList, v) then
      table.insert(packIdList, v)
      local connectStr = packIdStr == "" and "" or ","
      packIdStr = string.format("%s%s%d", packIdStr, connectStr, v)
    end
  end
  return packIdStr
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1727-1741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckRaidIsUseRental]
IrisSafeHousePrepareLogic.CheckRaidIsUseRental = function(_fCallback)
  loginfo("IrisSafeHousePrepareLogic.CheckRaidIsUseRental")
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode and (matchMode.game_rule == MatchGameRule.RaidGameRule or matchMode.game_rule == MatchGameRule.PVERaidGameRule) then
    local bIsRental = Server.ArmedForceServer:CheckIsRentalStatus()
    if bIsRental then
      local function fConfirm()
        IrisSafeHousePrepareLogic.CheckRaidBulletIsEnough(_fCallback)
      end
      
      Module.CommonTips:ShowConfirmWindow(Module.IrisSafeHouse.Config.Loc.UsingRentalTipText, fConfirm)
      return true
    end
  end
  return false
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1744-1775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckRaidBulletIsEnough]
IrisSafeHousePrepareLogic.CheckRaidBulletIsEnough = function(_fCallback)
  loginfo("IrisSafeHousePrepareLogic.CheckRaidBulletIsEnough")
  local matchMode = Server.GameModeServer:GetMatchMode()
  if matchMode and (matchMode.game_rule == MatchGameRule.RaidGameRule or matchMode.game_rule == MatchGameRule.PVERaidGameRule) then
    local bEnough, data = Module.ArmedForce:CheckRaidBulletEnough(matchMode.match_mode_id)
    if not bEnough then
      if table.isempty(data) then
        local function fConfirm()
          Module.ArmedForce:ShowMainPanel()
        end
        
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.IrisSafeHouse.Config.Loc.TakeNoWeaponText, fConfirm, Module.IrisSafeHouse.Config.Loc.GotoArmedForce)
      else
        local num = 0
        if data[ESlotType.MainWeaponLeft] then
          num = data[ESlotType.MainWeaponLeft].checkBulletNum
        elseif data[ESlotType.MainWeaponRight] then
          num = data[ESlotType.MainWeaponRight].checkBulletNum
        elseif data[ESlotType.Pistrol] then
          num = data[ESlotType.Pistrol].checkBulletNum
        end
        
        local function fConfirm()
          if _fCallback then
            _fCallback()
          end
        end
        
        Module.CommonTips:ShowConfirmWindow(StringUtil.SequentialFormat(Module.IrisSafeHouse.Config.Loc.BulletNotEnoughText, num), fConfirm)
      end
      return false
    end
  end
  return true
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1777-1788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetReadyAndTotalNum]
IrisSafeHousePrepareLogic.GetReadyAndTotalNum = function()
  local members = Server.TeamServer:GetMembers()
  local readyNum = 0
  local totalNum = Server.TeamServer:GetTeamNum()
  for _, v in pairs(members) do
    if Server.TeamServer:IsCaptial(v.PlayerID) or v.State & TeamMemberState.MemReady ~= 0 and v.State & TeamMemberState.MemInMatch == 0 then
      readyNum = readyNum + 1
    end
  end
  return readyNum, totalNum
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1790-1802.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:OnMapBtnClicked]
IrisSafeHousePrepareLogic.OnMapBtnClicked = function()
  if DFHD_LUA == 1 then
    LogAnalysisTool.SignButtonClicked(10030025)
  else
    LogAnalysisTool.SignButtonClicked(20030009)
  end
  local prepareState = IrisSafeHousePrepareLogic.GetPrepareState()
  logwarning("[IrisSafehousePrepare] View:_OnMapBtnClicked", prepareState)
  local stateInfo = _stateMap[prepareState]
  if stateInfo ~= nil then
    stateInfo.fMapClicked()
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1804-1811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:OnStartBtnClicked]
IrisSafeHousePrepareLogic.OnStartBtnClicked = function()
  local prepareState = IrisSafeHousePrepareLogic.GetPrepareState()
  logwarning("[IrisSafehousePrepare] View:_OnStartBtnClicked", prepareState)
  local stateInfo = _stateMap[prepareState]
  if stateInfo ~= nil then
    stateInfo.fStartClicked()
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1813-1821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_OnNewSeasonComing]
IrisSafeHousePrepareLogic.OnNewSeasonComing = function()
  loginfo("IrisSafeHousePrepareLogic._OnNewSeasonComing")
  local prepareState = IrisSafeHousePrepareLogic.GetPrepareState()
  if prepareState == Config.EMathingState.Matching then
    Server.TeamServer:SendCancelMatching()
  elseif prepareState == Config.EMathingState.Cancelready then
    Server.TeamServer:SendMatchReady(false)
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1823-1855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:_OnMatchGatePunishFailed]
IrisSafeHousePrepareLogic.OnMatchGatePunishFailed = function(ntf)
  if ntf then
    local playerName = ntf.punish_nick_name
    local punishInfo = ntf.punish_info
    loginfo("PreparationView:OnMatchGatePunishFailed", playerName)
    if playerName and punishInfo then
      do
        local punishMsg = Server.AccountServer:SerializePunishNtfMessage(punishInfo)
        if punishMsg then
          Module.CommonTips:ShowSimpleTip(punishMsg)
          return
        end
        local puishReasonStr = ""
        if punishInfo.reason then
          local accountPunishData = Facade.TableManager:GetTable("AccountPunishReason")
          local findedMsgData = table.find(accountPunishData, function(v, k)
            return k == tostring(punishInfo.reason)
          end)
          if findedMsgData then
            puishReasonStr = findedMsgData.Message
          else
            puishReasonStr = punishInfo.reason
          end
        end
        local limitTime = TimeUtil.TransTimestamp2YYMMDDHHMMSSCNStr(punishInfo.over_time)
        local tips = string.format(Module.Preparation.Config.Tips.MatchGatePunishFailed, playerName, puishReasonStr, limitTime)
        Module.CommonTips:ShowSimpleTip(tips)
      end
    end
  end
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1857-1859.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:GetConfig]
IrisSafeHousePrepareLogic.GetConfig = function()
  return Config
end

-- Original source @IrisSafeHousePrepareLogic.lua, lines 1862-1910.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Logic.IrisSafeHousePrepareLogic][string:CheckRankLockedByRankScore]
IrisSafeHousePrepareLogic.CheckRankLockedByRankScore = function()
  local configData = Facade.TableManager:GetTable("RankScoreLimitConfig")
  if configData then
    local id = Server.RankingServer:GetMinorLevel()
    logwarning(string.format("[IrisSafeHousePrepareLogic] SOL rankscorelimitconfig current id=%d ", id))
    if id == 0 then
      id = 1
    end
    local data = configData[id]
    if data then
      local matchMode = Server.GameModeServer:GetMatchMode()
      local mapId = matchMode.map_id
      logwarning(string.format("[IrisSafeHousePrepareLogic] SOL rankscorelimitconfig current mapId=%d ", mapId))
      if data.ScoreLimit1MapID == mapId then
        return data.ScoreLimit1UpperLimit == 0
      elseif data.ScoreLimit2MapID == mapId then
        return data.ScoreLimit2UpperLimit == 0
      elseif data.ScoreLimit3MapID == mapId then
        return data.ScoreLimit3UpperLimit == 0
      elseif data.ScoreLimit4MapID == mapId then
        return data.ScoreLimit4UpperLimit == 0
      elseif data.ScoreLimit5MapID == mapId then
        return data.ScoreLimit5UpperLimit == 0
      elseif data.ScoreLimit6MapID == mapId then
        return data.ScoreLimit6UpperLimit == 0
      elseif data.ScoreLimit7MapID == mapId then
        return data.ScoreLimit7UpperLimit == 0
      elseif data.ScoreLimit8MapID == mapId then
        return data.ScoreLimit8UpperLimit == 0
      elseif data.ScoreLimit9MapID == mapId then
        return data.ScoreLimit9UpperLimit == 0
      elseif data.ScoreLimit10MapID == mapId then
        return data.ScoreLimit10UpperLimit == 0
      elseif data.ScoreLimit11MapID == mapId then
        return data.ScoreLimit11UpperLimit == 0
      elseif data.ScoreLimit12MapID == mapId then
        return data.ScoreLimit12UpperLimit == 0
      else
        logwarning(string.format("[IrisSafeHousePrepareLogic] SOL rankscorelimitconfig  mapId=%d not exist!", mapId))
        return data.DefaultUpperLimit == 0
      end
    else
      logwarning(string.format("[IrisSafeHousePrepareLogic] SOL rankscorelimitconfig id=%d failed!", id))
    end
  else
    logwarning("[IrisSafeHousePrepareLogic] SOL get rankscorelimitconfig failed!")
  end
  return false
end

return IrisSafeHousePrepareLogic
