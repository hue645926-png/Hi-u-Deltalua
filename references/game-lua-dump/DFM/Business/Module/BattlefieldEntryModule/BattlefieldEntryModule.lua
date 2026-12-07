-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule
-- Debug sources: @BattlefieldEntryModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlefieldEntryModule = {}

-- Original source @BattlefieldEntryModule.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:Ctor]
BattlefieldEntryModule.Ctor = function(self)
  logwarning("testmodule battlefieldCtor")
end

-- Original source @BattlefieldEntryModule.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:OnInitModule]
BattlefieldEntryModule.OnInitModule = function(self, string)
  BattlefieldEntryLogic.PrintTables()
end

-- Original source @BattlefieldEntryModule.lua, lines 31-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:OnLoadModule]
BattlefieldEntryModule.OnLoadModule = function(self, string)
end

-- Original source @BattlefieldEntryModule.lua, lines 35-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:OnUnloadModule]
BattlefieldEntryModule.OnUnloadModule = function(self)
end

-- Original source @BattlefieldEntryModule.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:OnDestroyModule]
BattlefieldEntryModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @BattlefieldEntryModule.lua, lines 45-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:OnGameFlowChangeLeave]
BattlefieldEntryModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  logwarning("traceback BattlefieldEntryModule:OnGameFlowChangeLeave", gameFlowType, self.Field:GetEnable())
  if not self.Field:GetEnable() then
    return
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) and gameFlowType == EGameFlowStageType.Lobby then
    Module.LobbyDisplay:SetSwitchMainFlowEnd(false)
    local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
    if armedForceMode == EArmedForceMode.MP then
      BattlefieldGameFlowLogic.ExitBattlefield()
    end
  end
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
    BattlefieldEntryEventLogic.RemoveMPEvents()
    HDBattlefieldMatchLogic.Uninit()
  elseif gameFlowType == EGameFlowStageType.Game and Server.TeamServer:GetTeamNum() <= 1 then
    self:RestoreMapListBeforeEnterGame()
  end
  if DFHD_LUA == 1 then
    logwarning("traceback OnGameFlowChangeLeave HDBattlefieldUINavLogic.Uninit()")
    HDBattlefieldUINavLogic.Uninit()
  end
  BattlefieldEntryEventLogic.RemoveLobbyListeners()
end

-- Original source @BattlefieldEntryModule.lua, lines 75-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:OnGameFlowChangeEnter]
BattlefieldEntryModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  logwarning("BattlefieldEntryModule:OnGameFlowChangeEnter", gameFlowType)
  local fOnGetStateInfo = CreateCallBack(function(self)
    local bInGame = Server.AccountServer:IsPlayerInGame()
    if bInGame then
      Module.Reconnect:OpenReconnectPanel()
    elseif Server.AccountServer:IsInPickHeroStage() then
      Server.MatchServer:ReqReconnectPickHeroStage()
    elseif not Server.AccountServer:IsPlayerInMatching() then
      Server.MatchServer:EndMatching()
    end
  end, self)
  if not self.Field:GetEnable() then
    loginfo("battlefieldEntryField not enable")
    return
  end
  if gameFlowType == EGameFlowStageType.ModeHallToLobby then
  elseif gameFlowType == EGameFlowStageType.Lobby then
    Module.BattlefieldEntry.Field._bOpeningMainPanelByGameFlowChange = true
    UDFMTODSubSystem.Get():SetSequenceManagerRunningStatus(false)
    logerror("BattlefieldEntryModule:OnGameFlowChangeEnter, StartEnterBattlefieldEntry")
    local pPlayMPGuideVideo = BattlefieldEntryEventLogic.StartEnterBattlefieldEntry()
    if IsHD() then
      HDBattlefieldMatchLogic.Init()
    end
    BattlefieldEntryEventLogic.AddMPEvents()
    Module.Hall:GetStateInfo(fOnGetStateInfo)
    BattlefieldGameFlowLogic.EnterBattlefield()
    logwarning("BattleFieldEntry - Popup phase 1 PlayMPGuideVideo")
    pPlayMPGuideVideo:Then(function()
      logwarning("BattleFieldEntry - Popup phase 2 TournamentSeasonRestart")
      return Module.Tournament:ChecktoShowSeasonRestartWindowWithPromise()
    end):Then(function()
      logwarning("BattleFieldEntry - Popup phase 3 FacePop")
      return Module.FacePop:CheckAndShowFacePopWithPromise()
    end):Then(function()
      logwarning("BattleFieldEntry - Popup phase 4 Settlement")
      return Module.Settlement:TryOpenSettlementUIWithPromise("mp")
    end):Then(function(isRealSettlement)
      logwarning("BattleFieldEntry - Popup phase 5 PlayerReturn, isRealSettlement = ", isRealSettlement)
      return Module.PlayerReturn:DoPopupSequence(isRealSettlement, false, true)
    end):Then(function()
      logwarning("BattleFieldEntry - Popup phase 6 SafeCheck")
      return Module.Safe:CheckWeakBoot()
    end):Then(function()
      logwarning("BattleFieldEntry - Popup phase 7 SafeCheck")
      return Module.Safe:CheckNtfs()
    end):Then(function()
      logwarning("BattleFieldEntry - Popup phase 8 OnlineDurationAlertWindow")
      return Module.GCloudSDK:CheckShowOnlineDurationAlertWindow()
    end)
  elseif gameFlowType == EGameFlowStageType.Game then
    self.Field:SetMapListBeforeEnterGame(self:GetSelectedMapList())
  end
  BattlefieldEntryEventLogic.AddLobbyListeners()
end

-- Original source @BattlefieldEntryModule.lua, lines 164-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:RestoreMapListBeforeEnterGame]
BattlefieldEntryModule.RestoreMapListBeforeEnterGame = function(self)
  local mapList = self.Field:GetMapListBeforeEnterGame()
  if mapList and 0 < #mapList then
    local groupId = mapList[1] and mapList[1].group_id
    local matchIdList = {}
    local mapListStr = groupId or ""
    for k, v in pairs(mapList) do
      table.insert(matchIdList, v.match_id)
      mapListStr = mapListStr .. "," .. v.match_id
    end
    logerror("BattlefieldEntryModule:RestoreMapListBeforeEnterGame", mapListStr)
    Module.BattlefieldEntry:SetCatchedMatchIdListAndGroupId(matchIdList, groupId)
    Module.BattlefieldEntry.Config.evtBattlefieldEntryMapChanged:Invoke(mapList)
  end
end

-- Original source @BattlefieldEntryModule.lua, lines 180-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:SetEnableNewHallModule]
BattlefieldEntryModule.SetEnableNewHallModule = function(self, bEnable)
  if not bEnable then
    loginfo([[
  BattlefieldEntryModule:SetEnableNewHallModule false 
   ]] .. debug.traceback())
  end
  self.Field:SetEnable(bEnable)
end

-- Original source @BattlefieldEntryModule.lua, lines 187-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetEnableNewHallModule]
BattlefieldEntryModule.GetEnableNewHallModule = function(self)
  return self.Field:GetEnable()
end

-- Original source @BattlefieldEntryModule.lua, lines 194-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetTeamMemberInfos]
BattlefieldEntryModule.GetTeamMemberInfos = function(self)
  return simpleclone(self.Field:GetMembers(), false)
end

-- Original source @BattlefieldEntryModule.lua, lines 199-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetTeamMemberAsList]
BattlefieldEntryModule.GetTeamMemberAsList = function(self)
  local members = self.Field:GetMembers()
  local res = {}
  for _, value in pairs(members) do
    table.insert(res, simpleclone(value))
  end
  table.sort(res, function(a, b)
    return setdefault(a.Seat, 0) < setdefault(b.Seat, 0)
  end)
  return res
end

-- Original source @BattlefieldEntryModule.lua, lines 210-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetTeamMemberInfo]
BattlefieldEntryModule.GetTeamMemberInfo = function(self, playerId)
  return simpleclone(self.Field:GetMember(playerId))
end

-- Original source @BattlefieldEntryModule.lua, lines 215-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetLoadoutInfoByPid]
BattlefieldEntryModule.GetLoadoutInfoByPid = function(self, playerId)
  return self.Field:GetLoadoutInfo(playerId)
end

-- Original source @BattlefieldEntryModule.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:UpdateLoadoutInfoArray]
BattlefieldEntryModule.UpdateLoadoutInfoArray = function(self, armedForceInfoList)
  return self.Field:UpdateLoadoutInfoArray(armedForceInfoList)
end

-- Original source @BattlefieldEntryModule.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetLoadoutInfoArray]
BattlefieldEntryModule.GetLoadoutInfoArray = function(self)
  return self.Field:GetLoadoutInfoArray()
end

-- Original source @BattlefieldEntryModule.lua, lines 229-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetSelectedModeList]
BattlefieldEntryModule.GetSelectedModeList = function(self)
  return self.Field:GetModeList()
end

-- Original source @BattlefieldEntryModule.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetSelectedMapList]
BattlefieldEntryModule.GetSelectedMapList = function(self)
  return self.Field:GetMapList()
end

-- Original source @BattlefieldEntryModule.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:Modes2String]
BattlefieldEntryModule.Modes2String = function(self, modes)
  return BattlefieldEntryLogic.Modes2String(modes)
end

-- Original source @BattlefieldEntryModule.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetGroupId]
BattlefieldEntryModule.GetGroupId = function(self)
  return self.Field:GetGroupId()
end

-- Original source @BattlefieldEntryModule.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetGroupType]
BattlefieldEntryModule.GetGroupType = function(self)
  return self.Field:GetGroupType()
end

-- Original source @BattlefieldEntryModule.lua, lines 251-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:IsInMPLobby]
BattlefieldEntryModule.IsInMPLobby = function(self)
  local gameflow = Facade.GameFlowManager:GetCurrentGameFlow()
  return gameflow == EGameFlowStageType.Lobby or gameflow == EGameFlowStageType.ModeHallToLobby
end

-- Original source @BattlefieldEntryModule.lua, lines 256-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:OpenModeSelector]
BattlefieldEntryModule.OpenModeSelector = function(self, fCallback, selectedGroup, bHighLight, fSelectMapCallback)
  BattlefieldEntryLogic.OpenModeSelector(fCallback, selectedGroup, bHighLight, fSelectMapCallback)
end

-- Original source @BattlefieldEntryModule.lua, lines 260-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:OpenMapViewWindow]
BattlefieldEntryModule.OpenMapViewWindow = function(self, groupId, defaultMapId, needDownload)
  BattlefieldEntryLogic.OpenMapViewWindow(groupId, defaultMapId, needDownload)
end

-- Original source @BattlefieldEntryModule.lua, lines 264-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetMapDataByMatchId]
BattlefieldEntryModule.GetMapDataByMatchId = function(self, matchId, groupId)
  return BattlefieldEntryLogic.GetMapDataByMatchId(matchId, groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetModeDataByGroupId]
BattlefieldEntryModule.GetModeDataByGroupId = function(self, groupId)
  return BattlefieldEntryLogic.GetModeDataByGroupId(groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 272-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetMapResourceDataByMatchIdList]
BattlefieldEntryModule.GetMapResourceDataByMatchIdList = function(self, matchIdList)
  return BattlefieldEntryLogic.GetMapResourceDataByMatchIdList(matchIdList)
end

-- Original source @BattlefieldEntryModule.lua, lines 276-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetMandelBrickPoolDataBySeasonId]
BattlefieldEntryModule.GetMandelBrickPoolDataBySeasonId = function(self, seasonId)
  return BattlefieldEntryLogic.GetMandelBrickPoolDataBySeasonId(seasonId)
end

-- Original source @BattlefieldEntryModule.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetTDMMapConstantValueByKey]
BattlefieldEntryModule.GetTDMMapConstantValueByKey = function(self, keyName)
  return BattlefieldEntryLogic.GetTDMMapConstantValueByKey(keyName)
end

-- Original source @BattlefieldEntryModule.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetTDMMapConstantStrValueByKey]
BattlefieldEntryModule.GetTDMMapConstantStrValueByKey = function(self, keyName)
  return BattlefieldEntryLogic.GetTDMMapConstantStrValueByKey(keyName)
end

-- Original source @BattlefieldEntryModule.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:SetMatchTipsHD]
BattlefieldEntryModule.SetMatchTipsHD = function(self, uiIns)
  self.Field:SetMatchTipsHD(uiIns)
end

-- Original source @BattlefieldEntryModule.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:ChangeTDMMapGroup]
BattlefieldEntryModule.ChangeTDMMapGroup = function(self, groupId, bShowTips)
  return BattlefieldEntryLogic.ChangeTDMMapGroup(groupId, bShowTips)
end

-- Original source @BattlefieldEntryModule.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:SetCatchedMatchIdListAndGroupId]
BattlefieldEntryModule.SetCatchedMatchIdListAndGroupId = function(self, matchIdList, groupId)
  return Module.BattlefieldEntry.Field:SetCatchedMatchIdListAndGroupId(matchIdList, groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GenType4BannedMatchIdListByGivenList]
BattlefieldEntryModule.GenType4BannedMatchIdListByGivenList = function(self, matchIdList, groupId)
  return BattlefieldEntryLogic.GenType4BannedMatchIdListByGivenList(matchIdList, groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetValidMapsByGroupId]
BattlefieldEntryModule.GetValidMapsByGroupId = function(self, groupId)
  return BattlefieldEntryLogic.GetValidMapsByGroupId(groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:CheckIsFlagBattleMode]
BattlefieldEntryModule.CheckIsFlagBattleMode = function(self, groupId)
  return BattlefieldEntryLogic.CheckIsFlagBattleMode(groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:CheckIsNightFightingMode]
BattlefieldEntryModule.CheckIsNightFightingMode = function(self, groupId)
  return BattlefieldEntryLogic.CheckIsNightFightingMode(groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:CheckIsCommanderMode]
BattlefieldEntryModule.CheckIsCommanderMode = function(self, groupId)
  return BattlefieldEntryLogic.CheckIsCommanderMode(groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:CheckIsCommanderUnlock]
BattlefieldEntryModule.CheckIsCommanderUnlock = function(self, groupId, bSplitDesc)
  return BattlefieldEntryLogic.CheckIsCommanderUnlock(groupId, bSplitDesc)
end

-- Original source @BattlefieldEntryModule.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetCommanderUnlockStr]
BattlefieldEntryModule.GetCommanderUnlockStr = function(self, bSplit)
  return BattlefieldEntryLogic.GetCommanderUnlockStr(bSplit)
end

-- Original source @BattlefieldEntryModule.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:CheckIsCommanderExtendDownloaded]
BattlefieldEntryModule.CheckIsCommanderExtendDownloaded = function(self)
  return BattlefieldEntryLogic.CheckIsCommanderExtendDownloaded()
end

-- Original source @BattlefieldEntryModule.lua, lines 332-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:CheckIsType4MapBannedExceededAndReset]
BattlefieldEntryModule.CheckIsType4MapBannedExceededAndReset = function(self, groupId)
  return BattlefieldEntryLogic.CheckIsType4MapBannedExceededAndReset(groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 336-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:CheckHasValidHero]
BattlefieldEntryModule.CheckHasValidHero = function(self, groupId)
  return BattlefieldEntryLogic.CheckHasValidHero(groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetIsModeSelectable]
BattlefieldEntryModule.GetIsModeSelectable = function(self, groupId)
  return BattlefieldEntryLogic.GetIsModeSelectable(groupId)
end

-- Original source @BattlefieldEntryModule.lua, lines 344-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:ParseStrByChar]
BattlefieldEntryModule.ParseStrByChar = function(self, str, splitChar, bToNumber)
  return BattlefieldEntryLogic.ParseStrByChar(str, splitChar, bToNumber)
end

-- Original source @BattlefieldEntryModule.lua, lines 348-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:CombStrByChar]
BattlefieldEntryModule.CombStrByChar = function(self, list, combChar)
  return BattlefieldEntryLogic.CombStrByChar(list, combChar)
end

-- Original source @BattlefieldEntryModule.lua, lines 352-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:IsPlayingIntro]
BattlefieldEntryModule.IsPlayingIntro = function(self)
  return self.Field:GetIsPlayingIntro()
end

-- Original source @BattlefieldEntryModule.lua, lines 356-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.BattlefieldEntryModule][string:GetAllModeList]
BattlefieldEntryModule.GetAllModeList = function(self, groupId)
  return BattlefieldEntryLogic.GetAllModeList(groupId)
end

return BattlefieldEntryModule
