-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.SandBoxMapModule
-- Debug sources: @SandBoxMapModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SandBoxMapModule = {}

-- Original source @SandBoxMapModule.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:OnLoadModule]
SandBoxMapModule.OnLoadModule = function(self)
end

-- Original source @SandBoxMapModule.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:OnUnloadModule]
SandBoxMapModule.OnUnloadModule = function(self)
  self:RemoveSOLChallengeDownloadEvent()
  self:ReleaseStartGameHandler()
end

-- Original source @SandBoxMapModule.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:OnGameFlowChangeEnter]
SandBoxMapModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.GameToSafeHouse then
  end
end

-- Original source @SandBoxMapModule.lua, lines 30-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:OnSubStageChangeEnter]
SandBoxMapModule.OnSubStageChangeEnter = function(self, curSubStageType)
  if curSubStageType == ESubStage.SandBoxMap then
    if self:CheckSandBoxIsLoaded() then
      loginfo("[SandBoxMap] enter substage.SandBoxMap,level had loaded ")
      self:InitSandBox()
    else
      loginfo("[SandBoxMap] enter substage.SandBoxMap,but not load level")
      local fCallback = CreateCallBack(self.InitSandBox, self)
      self:LoadSandBoxMap(fCallback)
    end
  end
end

-- Original source @SandBoxMapModule.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:OnSubStageChangeLeave]
SandBoxMapModule.OnSubStageChangeLeave = function(self, leaveStageType)
  if leaveStageType == ESubStage.SandBoxMap then
    LightUtil.SetMiniWorld(false)
  end
end

-- Original source @SandBoxMapModule.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:OnLoadingLogin2Frontend]
SandBoxMapModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  SandBoxMapLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @SandBoxMapModule.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:OnLoadingGame2Frontend]
SandBoxMapModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  SandBoxMapLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @SandBoxMapModule.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:OnLoadingFrontend2Game]
SandBoxMapModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  SandBoxMapLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @SandBoxMapModule.lua, lines 71-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:EnterSandBoxMap]
SandBoxMapModule.EnterSandBoxMap = function(self, enterFrom, targetType, data, bIsBoss, needDownload)
  if type(needDownload) == "number" then
    needDownload = false
  end
  if REGION_OVERSEAS then
    logerror("[OS_SOLJump_DG] EnterSandBoxMap enter enterFrom=", tostring(enterFrom), "targetType=", tostring(targetType), "data=", tostring(data))
  end
  if self:CheckCanOpenSandBox() then
    enterFrom = enterFrom or Module.SandBoxMap.Config.EEnterFrom.Normal
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapView, nil, nil, enterFrom, targetType, data, bIsBoss, needDownload)
    if REGION_OVERSEAS then
      logerror("[OS_SOLJump_DG] EnterSandBoxMap OPENED SandBoxMapView")
    end
    Server.GameModeServer:SendPrepareMapBoard()
    Server.LobbySOLChallengeServer:FetchChallengeConfig()
  end
end

-- Original source @SandBoxMapModule.lua, lines 94-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckCanOpenSandBox]
SandBoxMapModule.CheckCanOpenSandBox = function(self)
  local UGPClientSeamlessTravel = UE.GPClientSeamlessTravel.Get(GetWorld())
  if isvalid(UGPClientSeamlessTravel) and UGPClientSeamlessTravel:IsInSeamlessTravel() then
    logwarning("SafeHouseHUD:CheckCanOpenSandBox is in seamless travel")
    if REGION_OVERSEAS then
      logerror("[OS_SOLJump_DG] CheckCanOpenSandBox FALSE: in seamless travel")
    end
    return false
  end
  if not Server.GameModeServer:GetMapBoardDataFetchResult() then
    if REGION_OVERSEAS then
      logerror("[OS_SOLJump_DG] CheckCanOpenSandBox FALSE: MapBoardData not fetched")
    end
    Module.CommonTips:ShowSimpleTip(self.Config.Loc.LinkOverTime)
    Server.GameModeServer:SendPrepareMapBoard()
    return false
  end
  local bLevelLoaded = true
  return bLevelLoaded
end

-- Original source @SandBoxMapModule.lua, lines 141-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckSandBoxIsLoaded]
SandBoxMapModule.CheckSandBoxIsLoaded = function(self)
  local bLevelLoaded = true
  return bLevelLoaded
end

-- Original source @SandBoxMapModule.lua, lines 162-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:LoadSandBoxMap]
SandBoxMapModule.LoadSandBoxMap = function(self, fCallback)
end

-- Original source @SandBoxMapModule.lua, lines 174-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:PreloadSandBoxMap]
SandBoxMapModule.PreloadSandBoxMap = function(self)
  loginfo("[SandBoxMapModule] PreloadSandBoxMap")
  local loadingUIIdList = {
    UIName2ID.SandBoxMapView
  }
  Facade.UIManager:PreloadLoadingUIAssetList(loadingUIIdList)
end

-- Original source @SandBoxMapModule.lua, lines 183-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:InitSandBox]
SandBoxMapModule.InitSandBox = function(self)
  LightUtil.SetMiniWorld(true, "SandBox")
  self.Field:InitSandBoxCtrl()
end

-- Original source @SandBoxMapModule.lua, lines 188-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:Jump]
SandBoxMapModule.Jump = function(self, mapId, bIsBoss, needDownload)
  if REGION_OVERSEAS then
    logerror("[OS_SOLJump_DG] SandBoxMap:Jump mapId=", tostring(mapId), "bIsBoss=", tostring(bIsBoss), "needDownload=", tostring(needDownload))
  end
  local openUINavIdList = {}
  if not mapId or mapId == 0 then
    self:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, MatchGameRule.SOLGameRule)
    table.insert(openUINavIdList, UIName2ID.SandBoxMapView)
    return openUINavIdList
  end
  mapId = tonumber(mapId)
  if Module.GameMode:CheckMapIdIsSOLChallenge(mapId) then
    self:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, MatchGameRule.SOLChallengeRule, mapId, bIsBoss, needDownload)
    table.insert(openUINavIdList, UIName2ID.SandBoxMapView)
    return openUINavIdList
  else
    local worldEntranceTable = Facade.TableManager:GetTable("WorldEntranceConfig")
    for _, cfg in pairs(worldEntranceTable) do
      if Server.GameModeServer:CheckMapIDByEntranceId(cfg.EntranceIdx, mapId, bIsBoss) then
        if Module.ArmedForce:HasOutfitFlowFlag() then
          self:EnterSandBoxMap(nil, cfg.GameRuleType, mapId, bIsBoss, needDownload)
        else
          self:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, cfg.GameRuleType, mapId, bIsBoss, needDownload)
        end
        table.insert(openUINavIdList, UIName2ID.SandBoxMapView)
        return openUINavIdList
      end
    end
    Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.MapNotExist, mapId))
    logwarning("SandBoxMapModule Jump failed, mapId : ", mapId)
    self:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, MatchGameRule.SOLGameRule)
    table.insert(openUINavIdList, UIName2ID.SandBoxMapView)
    return openUINavIdList
  end
end

-- Original source @SandBoxMapModule.lua, lines 227-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetSandBoxMapUtil]
SandBoxMapModule.GetSandBoxMapUtil = function(self)
  return sandBoxMapUtil
end

-- Original source @SandBoxMapModule.lua, lines 231-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:SetRestrictSelectMapFlag]
SandBoxMapModule.SetRestrictSelectMapFlag = function(self, bRestrict)
  self.Field.flagInGuideOnlyUnlockOneMap = bRestrict
end

-- Original source @SandBoxMapModule.lua, lines 235-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:SetUnlockMapByGuide]
SandBoxMapModule.SetUnlockMapByGuide = function(self, unlockMapList)
  self.Field.guideUnlockMapList = unlockMapList
end

-- Original source @SandBoxMapModule.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:SetDisableSelectModeByGuide]
SandBoxMapModule.SetDisableSelectModeByGuide = function(self, bDisable)
  self.Field.bGuideDisableSelectMode = bDisable
end

-- Original source @SandBoxMapModule.lua, lines 243-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:UECall_ShowRaidDetailPoint]
SandBoxMapModule.UECall_ShowRaidDetailPoint = function(self, index)
  self.Config.evtShowRaidDetailPoint:Invoke(index)
end

-- Original source @SandBoxMapModule.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:UECall_HideRaidDetailPoint]
SandBoxMapModule.UECall_HideRaidDetailPoint = function(self, index)
  self.Config.evtHideRaidDetailPoint:Invoke(index)
end

-- Original source @SandBoxMapModule.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:UECall_PlayTargetAnim]
SandBoxMapModule.UECall_PlayTargetAnim = function(self, group)
  return self.Field:PlayTargetAnim(group)
end

-- Original source @SandBoxMapModule.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:UECall_ShowSelect]
SandBoxMapModule.UECall_ShowSelect = function(self, group, bShow)
  return self.Field:ShowSelect(group, bShow)
end

-- Original source @SandBoxMapModule.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:PlayGuideAnim]
SandBoxMapModule.PlayGuideAnim = function(self, group)
  self.Field:PlayGuideAnim(group)
end

-- Original source @SandBoxMapModule.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:StopGuideAnim]
SandBoxMapModule.StopGuideAnim = function(self, group)
  self.Field:StopGuideAnim(group)
end

-- Original source @SandBoxMapModule.lua, lines 267-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetSelectGroup]
SandBoxMapModule.GetSelectGroup = function(self)
  return self.Field:GetSelectGroup()
end

-- Original source @SandBoxMapModule.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetSelectedMatchMode]
SandBoxMapModule.GetSelectedMatchMode = function(self)
  return self.Field:GetSelectedMatchMode()
end

-- Original source @SandBoxMapModule.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:SetGuideDisableJumpMandelState]
SandBoxMapModule.SetGuideDisableJumpMandelState = function(self, bDisableJump)
  self.Field.bGuideDisableJumpToMandel = bDisableJump
end

-- Original source @SandBoxMapModule.lua, lines 281-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetPointIdByGroup]
SandBoxMapModule.GetPointIdByGroup = function(self, group)
  return self.Field:GetPointIdByGroup(group)
end

-- Original source @SandBoxMapModule.lua, lines 285-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:EnableTextTick]
SandBoxMapModule.EnableTextTick = function(self, bEnable)
  self.Field:EnableTextTick(bEnable)
end

-- Original source @SandBoxMapModule.lua, lines 290-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHide3DUI]
SandBoxMapModule.GMHide3DUI = function(self, bHide)
  SandBoxMapGMLogic.GMHide3DUI(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 294-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMSetPlayMapInSeq]
SandBoxMapModule.GMSetPlayMapInSeq = function(self, bPlay)
  SandBoxMapGMLogic.GMSetPlayMapInSeq(bPlay)
end

-- Original source @SandBoxMapModule.lua, lines 298-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideGrow]
SandBoxMapModule.GMHideGrow = function(self, bHide)
  SandBoxMapGMLogic.GMHideGrow(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 302-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideBuildings]
SandBoxMapModule.GMHideBuildings = function(self, bHide)
  SandBoxMapGMLogic.GMHideBuildings(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 306-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideLine]
SandBoxMapModule.GMHideLine = function(self, bHide)
  SandBoxMapGMLogic.GMHideLine(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 310-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideMap]
SandBoxMapModule.GMHideMap = function(self, bHide)
  SandBoxMapGMLogic.GMHideMap(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 314-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideParticles]
SandBoxMapModule.GMHideParticles = function(self, bHide)
  SandBoxMapGMLogic.GMHideParticles(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 319-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideSelect]
SandBoxMapModule.GMHideSelect = function(self, bHide)
  SandBoxMapGMLogic.GMHideSelect(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 323-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideGrowth]
SandBoxMapModule.GMHideGrowth = function(self, bHide)
  SandBoxMapGMLogic.GMHideGrowth(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 327-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideBGPlane]
SandBoxMapModule.GMHideBGPlane = function(self, bHide)
  SandBoxMapGMLogic.GMHideBGPlane(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 331-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GMHideFog]
SandBoxMapModule.GMHideFog = function(self, bHide)
  SandBoxMapGMLogic.GMHideFog(bHide)
end

-- Original source @SandBoxMapModule.lua, lines 337-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetCurrentSelectedMapModeLockReason]
SandBoxMapModule.GetCurrentSelectedMapModeLockReason = function(self)
  local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
  local multiType = self.Field:GetCachedMultiType()
  if multiType and matchMode then
    local mapCfg = Server.GameModeServer:GetWorldEntranceInfoByMapID(matchMode.map_id)
    if mapCfg then
      local bIsNight = Server.GameModeServer:CheckMatchModeIsNightMode(matchMode)
      local bIsFlood = Server.GameModeServer:CheckMatchModeIsFloodMode(matchMode)
      local bIsPoison = Server.GameModeServer:CheckMatchModeIsPoisonMode(matchMode)
      local bIsBoss = Server.GameModeServer:CheckMatchModeIsBossMode(matchMode)
      return Server.GameModeServer:GetTargetPointLockReason(mapCfg.EntranceIdx, matchMode.sub_mode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
    else
      logwarning("GetCurrentSelectedMapModeLockReason: mapCfg is nil")
    end
  else
    logwarning("GetCurrentSelectedMapModeLockReason: multiType or matchMode is nil")
  end
  return nil
end

-- Original source @SandBoxMapModule.lua, lines 358-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:ResetMultiState]
SandBoxMapModule.ResetMultiState = function(self)
  self.Field:ResetMultiState()
end

-- Original source @SandBoxMapModule.lua, lines 362-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:UECall_SetTargetUnlock]
SandBoxMapModule.UECall_SetTargetUnlock = function(self, group)
  return self.Field:SetTargetUnlock(group)
end

-- Original source @SandBoxMapModule.lua, lines 366-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:JumpByMode]
SandBoxMapModule.JumpByMode = function(self, mode)
  local EModeType = self.Config.EModeType
  if mode == EModeType.SOL then
  end
end

-- Original source @SandBoxMapModule.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:JumpToArena]
SandBoxMapModule.JumpToArena = function(self)
  self:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, MatchGameRule.ArenaGameRule, 0)
end

-- Original source @SandBoxMapModule.lua, lines 379-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckIsNormal]
SandBoxMapModule.CheckIsNormal = function(self, tabType, type)
  local ESOLTabType = self.Config.ESOLTabType
  if tabType <= ESOLTabType.HighOnly then
    if type == 3 then
      return true
    else
      return false
    end
  elseif type == 1 then
    return true
  elseif type == 2 then
    if tabType == ESOLTabType.All or tabType == ESOLTabType.MidAndHigh then
      return true
    else
      return false
    end
  else
    return false
  end
end

-- Original source @SandBoxMapModule.lua, lines 402-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:AddInputSummary]
SandBoxMapModule.AddInputSummary = function(self, summary)
  if not summary then
    return
  end
  loginfo("[SandBoxMapModule] AddInputSummary", summary.actionName)
  if not self._inputSummaries then
    self._inputSummaries = {summary}
  else
    for key, value in pairs(self._inputSummaries) do
      if summary.actionName == value.actionName then
        return
      end
    end
    table.insert(self._inputSummaries, summary)
  end
end

-- Original source @SandBoxMapModule.lua, lines 423-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:RemoveInputSummary]
SandBoxMapModule.RemoveInputSummary = function(self, actionName)
  if not self._inputSummaries then
    return
  end
  loginfo("[SandBoxMapModule] RemoveInputSummary", actionName)
  for key, value in pairs(self._inputSummaries) do
    if actionName == value.actionName then
      table.remove(self._inputSummaries, key)
      return
    end
  end
end

-- Original source @SandBoxMapModule.lua, lines 438-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:ClearInputSummries]
SandBoxMapModule.ClearInputSummries = function(self)
  loginfo("[SandBoxMapModule] ClearInputSummries")
  if self._inputSummaries then
    self._inputSummaries = nil
    Module.CommonBar:RecoverBottomBarInputSummaryList()
  end
end

-- Original source @SandBoxMapModule.lua, lines 446-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetInputSummary]
SandBoxMapModule.GetInputSummary = function(self, actionName)
  if self._inputSummaries then
    for key, value in pairs(self._inputSummaries) do
      if actionName == value.actionName then
        return value
      end
    end
  end
  return nil
end

-- Original source @SandBoxMapModule.lua, lines 458-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:UpdateInputSummary]
SandBoxMapModule.UpdateInputSummary = function(self)
  if self._inputSummaries then
    Module.CommonBar:SetBottomBarTempInputSummaryList(self._inputSummaries, true, false)
  end
end

-- Original source @SandBoxMapModule.lua, lines 464-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetSkuAutoPurchaseState]
SandBoxMapModule.GetSkuAutoPurchaseState = function(self, mapId)
  return self.Field:GetSkuAutoPurchaseState(mapId)
end

-- Original source @SandBoxMapModule.lua, lines 468-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetArenaLeastMapCount]
SandBoxMapModule.GetArenaLeastMapCount = function(self)
  local leastCount = DFMGlobalConst.GetGlobalConstNumber("ArenaMapLeastCount", 1)
  loginfo("[SandBoxMapModule] GetArenaLeastMapCount", leastCount)
  return leastCount
end

-- Original source @SandBoxMapModule.lua, lines 474-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckIsNeedDownload]
SandBoxMapModule.CheckIsNeedDownload = function(self, mapId)
  loginfo("SandBoxMapModule:CheckIsNeedDownload", mapId)
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() and not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(Module.ExpansionPackCoordinator:GetModuleNameByMapId(mapId)) then
    return true
  end
  return false
end

-- Original source @SandBoxMapModule.lua, lines 484-487.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetValidAndDownloadArenaMatchMode]
SandBoxMapModule.GetValidAndDownloadArenaMatchMode = function(self, worldEntranceId)
  worldEntranceId = setdefault(worldEntranceId, Server.GameModeServer:GetArenaPointIds()[1])
  return self.Field:GetValidAndDownloadArenaMatchMode(worldEntranceId)
end

-- Original source @SandBoxMapModule.lua, lines 489-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:SetArenaMatchModes]
SandBoxMapModule.SetArenaMatchModes = function(self, modes)
  modes = modes or {}
  loginfo("[SandBoxMapModule] SetArenaMatchModes", #modes)
  self.Field:SetArenaMatchModes(modes)
end

-- Original source @SandBoxMapModule.lua, lines 495-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetCurrentValidMatchModes]
SandBoxMapModule.GetCurrentValidMatchModes = function(self)
  local matchMode = Server.GameModeServer:GetMatchMode()
  if not matchMode then
    return {}
  elseif matchMode.game_rule == MatchGameRule.ArenaGameRule then
    return self.Field:GetValidArenaMatchMode(Server.GameModeServer:GetArenaPointIds()[1])
  else
    return {matchMode}
  end
end

-- Original source @SandBoxMapModule.lua, lines 506-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:ConversationPlayMain]
SandBoxMapModule.ConversationPlayMain = function(self, time, subTime, style)
  SandBoxConversationPlay.ConversationPlayMain(time, subTime, style)
end

-- Original source @SandBoxMapModule.lua, lines 510-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:ConversationPlay]
SandBoxMapModule.ConversationPlay = function(self)
  SandBoxConversationPlay.ConversationPlay()
end

-- Original source @SandBoxMapModule.lua, lines 514-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckPriorityByTime]
SandBoxMapModule.CheckPriorityByTime = function(self, time)
  return SandBoxConversationPlay.CheckPriorityByTime(time)
end

-- Original source @SandBoxMapModule.lua, lines 518-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetRowsByTime]
SandBoxMapModule.GetRowsByTime = function(self, time)
  return SandBoxConversationPlay.GetRowsByTime(time)
end

-- Original source @SandBoxMapModule.lua, lines 522-524.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetAllSentencesNum]
SandBoxMapModule.GetAllSentencesNum = function(self, time, subTime)
  return SandBoxConversationPlay.GetAllSentencesNum(time, subTime)
end

-- Original source @SandBoxMapModule.lua, lines 526-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:StartGameHandle]
SandBoxMapModule.StartGameHandle = function(self)
  if not self._StartGameHandler then
    logerror("[SandBoxMapModule] StartGameHandle need Reset StartGame")
    self._StartGameHandler = Timer.DelayCall(0.5, function()
      if not hasdestroy(self) then
        logerror("[SandBoxMapModule] StartGameHandle Reset StartGame, cur is", self.Field:GetStartGame())
        if self.Field:GetStartGame() then
          self.Field:SetStartGame(false)
        end
        self._StartGameHandler = nil
      end
    end)
  end
end

-- Original source @SandBoxMapModule.lua, lines 541-546.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:ReleaseStartGameHandler]
SandBoxMapModule.ReleaseStartGameHandler = function(self)
  if self._StartGameHandler then
    self._StartGameHandler = Timer.CancelDelay(self._StartGameHandler)
    self._StartGameHandler = nil
  end
end

-- Original source @SandBoxMapModule.lua, lines 548-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:StopConversation]
SandBoxMapModule.StopConversation = function(self)
  loginfo("SandBoxMapModule:StopConversation")
  local playingId = Module.SandBoxMap.Field:GetConversationId()
  if playingId and 0 < playingId then
    local UGPAudioStatics = import("GPAudioStatics")
    UGPAudioStatics.StopPlayingByPlayingId(playingId, 0)
  end
end

-- Original source @SandBoxMapModule.lua, lines 557-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckNeedJumpToArmedForce]
SandBoxMapModule.CheckNeedJumpToArmedForce = function(self)
  return self.Field:CheckNeedJumpToArmedForce()
end

-- Original source @SandBoxMapModule.lua, lines 561-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:SetNeedJumpToArmedForce]
SandBoxMapModule.SetNeedJumpToArmedForce = function(self, bNeed)
  self.Field:SetNeedJumpToArmedForce(bNeed)
end

-- Original source @SandBoxMapModule.lua, lines 566-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckNeedShowSOLChallengeSignUpTip]
SandBoxMapModule.CheckNeedShowSOLChallengeSignUpTip = function(self)
  local tipsRecordServer = Server.TipsRecordServer
  local data = tipsRecordServer:GetString(tipsRecordServer.keys.SOLChallengeSignUp)
  if data ~= "" then
    if Server.LobbySOLChallengeServer:GetHasRegistered() then
      tipsRecordServer:SetString(tipsRecordServer.keys.SOLChallengeSignUp, "")
      return false, false
    end
    local startTime, endTime = StringUtil.Split(data, "|")
    startTime = tonumber(startTime)
    endTime = tonumber(endTime)
    if startTime and endTime then
      local curTime = Facade.ClockManager:GetLocalTimestamp()
      if startTime <= curTime and endTime >= curTime then
        return true, false
      elseif startTime > curTime then
        return false, true
      else
        tipsRecordServer:SetString(tipsRecordServer.keys.SOLChallengeSignUp, "")
        return false, false
      end
    end
  end
  return false, false
end

-- Original source @SandBoxMapModule.lua, lines 592-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:ShowSOLChallengeSignUpTip]
SandBoxMapModule.ShowSOLChallengeSignUpTip = function(self)
  loginfo("[SandBoxMapModule] ShowSOLChallengeSignUpTip")
  local tipsRecordServer = Server.TipsRecordServer
  tipsRecordServer:SetString(tipsRecordServer.keys.SOLChallengeSignUp, "")
  Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLChallengeSignUpTip)
  Module.SandBoxMap.Config.evtOnSOLChallengeSignUpTip:Invoke()
end

-- Original source @SandBoxMapModule.lua, lines 600-602.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckCanSetJumpToArmedForce]
SandBoxMapModule.CheckCanSetJumpToArmedForce = function(self)
  return self.Field:CheckCanSetJumpToArmedForce()
end

-- Original source @SandBoxMapModule.lua, lines 604-606.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:SetCanSetJumpToArmedForce]
SandBoxMapModule.SetCanSetJumpToArmedForce = function(self, bCan)
  self.Field:SetCanSetJumpToArmedForce(bCan)
end

-- Original source @SandBoxMapModule.lua, lines 608-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckNeedJumpToSandBoxMap]
SandBoxMapModule.CheckNeedJumpToSandBoxMap = function(self)
  return self.Field:CheckNeedJumpToSandBoxMap()
end

-- Original source @SandBoxMapModule.lua, lines 612-614.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:SetNeedJumpToSandBoxMap]
SandBoxMapModule.SetNeedJumpToSandBoxMap = function(self, bNeed)
  self.Field:SetNeedJumpToSandBoxMap(bNeed)
end

-- Original source @SandBoxMapModule.lua, lines 616-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:CheckSOLChallengeIsLocked]
SandBoxMapModule.CheckSOLChallengeIsLocked = function(self)
  local bLocked = false
  local needRank = Server.LobbySOLChallengeServer:GetLimitRank()
  local curRank = Server.RankingServer:GetMinorLevel()
  if needRank and needRank ~= 0 and needRank > curRank then
    bLocked = true
  end
  local needLevel = Server.LobbySOLChallengeServer:GetLimitLevel()
  local seasonLevel = Server.RoleInfoServer.seasonLevel
  if needLevel and needLevel ~= 0 and needLevel > seasonLevel then
    bLocked = true
  end
  return bLocked
end

-- Original source @SandBoxMapModule.lua, lines 635-640.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:AddSOLChallengeDownloadEvent]
SandBoxMapModule.AddSOLChallengeDownloadEvent = function(self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._OnLitePackDownloaded, self)
  if IsHD() then
    self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged, self._OnPackStateChanged, self)
  end
end

-- Original source @SandBoxMapModule.lua, lines 642-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:RemoveSOLChallengeDownloadEvent]
SandBoxMapModule.RemoveSOLChallengeDownloadEvent = function(self)
  self:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult)
  if IsHD() then
    self:RemoveLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged)
  end
end

-- Original source @SandBoxMapModule.lua, lines 650-652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:_OnLitePackDownloaded]
SandBoxMapModule.OnLitePackDownloaded = function(self, moduleKey, bSuccess, errorCode)
  self.Field:_OnLitePackDownloaded(moduleKey, bSuccess, errorCode)
end

-- Original source @SandBoxMapModule.lua, lines 655-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:_OnPackStateChanged]
SandBoxMapModule.OnPackStateChanged = function(self, moduleName, packState)
  self.Field:_OnPackStateChanged(moduleName, packState)
end

-- Original source @SandBoxMapModule.lua, lines 659-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:JumpToPeakRank]
SandBoxMapModule.JumpToPeakRank = function(self)
  if Server.GameModeServer:CheckHasPeakRankMode() then
    self:EnterSandBoxMap(Module.SandBoxMap.Config.EEnterFrom.PrepareFlow, MatchGameRule.PeakRanksGameRule, 0)
  else
    Module.CommonTips:ShowSimpleTip(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.MapNotExist, Module.GameMode:GetGameRuleName(MatchGameRule.PeakRanksGameRule)))
  end
end

-- Original source @SandBoxMapModule.lua, lines 667-746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.SandBoxMapModule][string:GetWeekOpenTime]
SandBoxMapModule.GetWeekOpenTime = function(self, entranceIdx, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  local hasWeekdayTime = true
  local weekDayTime = ""
  local unlockTime, bCloseTime = Server.GameModeServer:GetWeekdayUnlockTimeString(entranceIdx, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if #unlockTime == 0 then
    local firstStr = Module.SandBoxMap.Config.Loc.WeekdayUnlockTimeText
    local secondStr
    if bCloseTime then
      secondStr = Module.SandBoxMap.Config.Loc.LockTimeText
    else
      hasWeekdayTime = false
      secondStr = Module.SandBoxMap.Config.Loc.UnlimitTimeText
    end
    local map = {firstStr = firstStr, secondStr = secondStr}
    weekDayTime = StringUtil.Key2StrFormat("{firstStr} {secondStr}", map)
  elseif #unlockTime == 1 then
    local timeStr
    if unlockTime[1].bSuperDay then
      timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SuperTimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    else
      timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    end
    local firstStr = Module.SandBoxMap.Config.Loc.WeekdayUnlockTimeText
    local map = {firstStr = firstStr, timeStr = timeStr}
    weekDayTime = StringUtil.Key2StrFormat("{firstStr} {timeStr}", map)
  else
    local timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    local timeStr1
    if unlockTime[2].bSuperDay then
      timeStr1 = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SuperTimeFormatText, unlockTime[2].openTime, unlockTime[2].closeTime)
    else
      timeStr1 = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[2].openTime, unlockTime[2].closeTime)
    end
    local firstStr = Module.SandBoxMap.Config.Loc.WeekdayUnlockTimeText
    local map = {
      firstStr = firstStr,
      timeStr = timeStr,
      timeStr1 = timeStr1
    }
    weekDayTime = StringUtil.Key2StrFormat("{firstStr} {timeStr}，{timeStr1}", map)
  end
  local hasWeekendTime = true
  local weekendtime = ""
  unlockTime, bCloseTime = Server.GameModeServer:GetWeekendUnlockTimeString(entranceIdx, subMode, multiType, bIsNight, bIsFlood, bIsPoison, bIsBoss)
  if #unlockTime == 0 then
    local firstStr = Module.SandBoxMap.Config.Loc.WeekendUnlockTimeText
    local secondStr
    if bCloseTime then
      secondStr = Module.SandBoxMap.Config.Loc.LockTimeText
    else
      hasWeekendTime = false
      secondStr = Module.SandBoxMap.Config.Loc.UnlimitTimeText
    end
    local map = {firstStr = firstStr, secondStr = secondStr}
    weekendtime = StringUtil.Key2StrFormat("{firstStr} {secondStr}", map)
  elseif #unlockTime == 1 then
    local timeStr
    if unlockTime[1].bSuperDay then
      timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SuperTimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    else
      timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    end
    local firstStr = Module.SandBoxMap.Config.Loc.WeekendUnlockTimeText
    local map = {firstStr = firstStr, timeStr = timeStr}
    weekendtime = StringUtil.Key2StrFormat("{firstStr} {timeStr}", map)
  else
    local timeStr = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[1].openTime, unlockTime[1].closeTime)
    local timeStr1
    if unlockTime[2].bSuperDay then
      timeStr1 = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.SuperTimeFormatText, unlockTime[2].openTime, unlockTime[2].closeTime)
    else
      timeStr1 = StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.TimeFormatText, unlockTime[2].openTime, unlockTime[2].closeTime)
    end
    local firstStr = Module.SandBoxMap.Config.Loc.WeekendUnlockTimeText
    local map = {
      firstStr = firstStr,
      timeStr = timeStr,
      timeStr1 = timeStr1
    }
    weekendtime = StringUtil.Key2StrFormat("{firstStr} {timeStr}，{timeStr1}", map)
  end
  if not hasWeekdayTime and not hasWeekendTime then
    return false, ""
  else
    local map = {weekDayTime = weekDayTime, weekendtime = weekendtime}
    return true, StringUtil.Key2StrFormat("{weekDayTime}，{weekendtime}", map)
  end
end

return SandBoxMapModule
