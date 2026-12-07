-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic
-- Debug sources: @CollectionRoomProcedureLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomProcedureLogic = {}

-- Original source @CollectionRoomProcedureLogic.lua, lines 15-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic].<metatable>[string:__index]
CollectionRoomProcedureLogic.index = function(tbl, k)
  local source = require("DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic")
  return source[k]
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_NeedLoadLevelSequence].<upvalue:getField>
CollectionRoomProcedureLogic.NeedLoadLevelSequence = function()
  return Module.CollectionRoom.Field
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_ProcedureLogicBindEvents]
CollectionRoomProcedureLogic.ProcedureLogicBindEvents = function()
  Server.MatchServer.Events.evtMatchStateChanged:AddListener(CollectionRoomLogic._OnMatchStateChanged)
  LuaGlobalEvents.evtStageChangeEnterBefore:AddListener(CollectionRoomLogic._OnSubStageChangeEnterBefore)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_ProcedureLogicUnBindEvents]
CollectionRoomProcedureLogic.ProcedureLogicUnBindEvents = function()
  Server.MatchServer.Events.evtMatchStateChanged:RemoveListener(CollectionRoomLogic._OnMatchStateChanged)
  LuaGlobalEvents.evtStageChangeEnterBefore:RemoveListener(CollectionRoomLogic._OnSubStageChangeEnterBefore)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 34-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_OnStateChange_Procedure]
CollectionRoomProcedureLogic.OnStateChange_Procedure = function(stateChanged, stateArray)
  local inSubStageChange, inSceneChange, showMainPanelChange = table.unpack(stateChanged)
  local bInSubStage, bInScene, bShowMainPanel = table.unpack(stateArray)
  if inSceneChange then
    if bInScene then
      if getField().enterCollectionRoomMethod == nil then
        getField().enterCollectionRoomMethod = getField().enterFrom
        getField().enterCollectionRoomTime = os.date("%Y-%m-%d %H:%M:%S")
      end
    else
      CollectionRoomLogic.SendCollectionRoomQuitFlow()
      CollectionRoomLogic._HandleLeaveTarget()
    end
  end
  if showMainPanelChange and not bShowMainPanel then
    CollectionRoomLogic.SendCollectionFlow()
    if bInScene then
      getField().enterCollectionRoomMethod = ECollectionRoomEnterFrom.EscFromMainPanel
      getField().enterCollectionRoomTime = os.date("%Y-%m-%d %H:%M:%S")
    end
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 59-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_OnSubStageChangeEnterBefore]
CollectionRoomProcedureLogic.OnSubStageChangeEnterBefore = function(curSubStageType)
  loginfo("CollectionRoomLogic._OnSubStageChangeEnterBefore", curSubStageType)
  if ItemOperaTool.bIsInCollectionRoom then
    if curSubStageType == ESubStage.SafeHouse3D then
      CollectionRoomLogic.LeaveCollectionRoom(ECollectionRoomLeaveFrom.EnterSafeHouse, true)
    end
    if curSubStageType == ESubStage.Range then
      CollectionRoomLogic.LeaveCollectionRoom(ECollectionRoomLeaveFrom.EnterRange, true)
    end
    if curSubStageType == ESubStage.HallMatch then
      CollectionRoomLogic.LeaveCollectionRoom(ECollectionRoomLeaveFrom.Match, true)
    end
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 74-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_NeedLoadLevels]
CollectionRoomProcedureLogic.NeedLoadLevels = function()
  local worldComposition = GetWorld().WorldComposition
  local currentExtraScanMaps = {}
  for mapName, _ in pairs(worldComposition.SecondaryWorlds) do
    table.insert(currentExtraScanMaps, mapName)
  end
  if not table.contains(currentExtraScanMaps, "CollectionRoom") then
    return true
  end
  local levels = CollectionRoomLogic.GetNeedLoadedLevels()
  for _, level in ipairs(levels) do
    if not Facade.LevelLoadManager:CheckIsStreamLevelVisibleByName(level) then
      return true
    end
  end
  return false
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 92-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartLoadLevels]
CollectionRoomProcedureLogic.StartLoadLevels = function(callback)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  local worldComposition = GetWorld().WorldComposition
  local currentExtraScanMaps = {}
  for mapName, _ in pairs(worldComposition.SecondaryWorlds) do
    table.insert(currentExtraScanMaps, mapName)
  end

  local function loadedCallback()
    local levels = CollectionRoomLogic.GetNeedLoadedLevels()
    Facade.LevelLoadManager:AsyncOperateStreamLevels(levels, {}, true, nil, callback, false, 30)
  end

  if not table.contains(currentExtraScanMaps, "CollectionRoom") then
    table.insert(currentExtraScanMaps, "CollectionRoom")
    worldComposition:UseStreamingSettings("Iris_Entry", currentExtraScanMaps)
    local defaultLoc = CollectionRoomLogic.GetCollectionRoomDefaultLoc()
    localCtrl:StartLoadOrUnLoadCollectionRoom(defaultLoc, 1, 5)
    localCtrl.OnLoadOrUnloadCollectionRoomDone:Bind(loadedCallback)
  else
    loadedCallback()
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 115-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_NeedSpawnCharacter]
CollectionRoomProcedureLogic.NeedSpawnCharacter = function()
  local dfmCharacter = Facade.GameFlowManager:GetCharacter()
  if isvalid(dfmCharacter) and dfmCharacter.bOnCharacterMeshLoadCompleteFPP then
    return false
  end
  return true
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 124-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartSpawnCharacter]
CollectionRoomProcedureLogic.StartSpawnCharacter = function(callback)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  localCtrl:SpawnDefaultCharacter()
  CollectionRoomLogic._InitFashion()
  local dfmCharacter = Facade.GameFlowManager:GetCharacter()
  if isvalid(dfmCharacter) and dfmCharacter.OnFppMeshLoadSuccess then
    dfmCharacter.OnFppMeshLoadSuccess:Add(callback)
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 134-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartTeleport]
CollectionRoomProcedureLogic.StartTeleport = function(callback)
  CollectionRoomLogic.SetDisplayCabinet()
  if getField().floor2Teleport == 1 or getField().floor2Teleport == nil then
    CollectionRoomLogic.PlayLevelSequence(1)
  else
    Module.CollectionRoom.Field.bHasPlayedWholeLevelSequence = true
  end
  CollectionRoomLogic.SetViewTargetToPawn()
  local dfmCharacter = Facade.GameFlowManager:GetCharacter()
  if isvalid(dfmCharacter) then
    dfmCharacter:SetActorHiddenInGame(true)
  end
  CollectionRoomLogic._Teleport(true)
  Timer.DelayCall(0, callback)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 154-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_NeedLoadLevelSequence]
CollectionRoomProcedureLogic.NeedLoadLevelSequence__L154_160 = function()
  if not IsHD() then
    return false
  end
  local levelSequence = getField().stubRes:TryGetResByPath(CollectionRoomConfig.LightSeqPath)
  return not isvalid(levelSequence)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartLoadLevelSequence]
CollectionRoomProcedureLogic.StartLoadLevelSequence = function(callback)
  Facade.ResourceManager:AsyncLoadResource(getField().stubRes, CollectionRoomConfig.LightSeqPath, callback)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 166-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartUnLoadLevels]
CollectionRoomProcedureLogic.StartUnLoadLevels = function(callback)
  local levels = CollectionRoomLogic.GetNeedLoadedLevels()
  Facade.LevelLoadManager:AsyncOperateStreamLevels(levels, {}, false, nil, callback, false, 30)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_NeedWaitForUnLoadLevels]
CollectionRoomProcedureLogic.NeedWaitForUnLoadLevels = function()
  return getField():IsTaskNotCompleted(EProcedureTaskType.UnLoadLevels)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 175-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartWaitForUnLoadLevels]
CollectionRoomProcedureLogic.StartWaitForUnLoadLevels = function(callback)
  getField():SetExtraCallbackForTask(EProcedureTaskType.UnLoadLevels, function()
    Timer.DelayCall(0.1, callback)
  end)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_NeedLoadLootingUI]
CollectionRoomProcedureLogic.NeedLoadLootingUI = function()
  return Module.Looting:GetMainPanelHandle() == nil
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartLoadLootingUI]
CollectionRoomProcedureLogic.StartLoadLootingUI = function(callback)
  Module.Looting:PreCreateUIs(nil, callback)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 305-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_GetOrCreateProcedure]
CollectionRoomProcedureLogic.GetOrCreateProcedure = function(procedureType, callback, ...)
  local params = table.pack(...)
  return getField():GetOrCreateProcedure(procedureType, procedureParamMap[procedureType], callback, params)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 310-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StopProcedure]
CollectionRoomProcedureLogic.StopProcedure = function(procedureType)
  local procedure = getField():GetProcedure(procedureType)
  if procedure then
    procedure:Stop()
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 320-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:ShowMainPanel]
CollectionRoomProcedureLogic.ShowMainPanel = function(pageId, enterMethod, floor)
  loginfo("CollectionRoomLogic.ShowMainPanel", pageId, enterMethod, floor)
  if pageId == 2 and not CollectionRoomLogic.CheckCollectionRoomPakDownload_Silent() then
    Facade.UIManager:AsyncShowUI(UIName2ID.CollectionRoomMainPanelNoPak, nil, nil, pageId)
    return
  end
  if not CollectionRoomLogic.CheckCollectionRoomPakDownload() then
    loginfo("ShowMainPanel collectionroom pak not download, don't enter.")
    return
  end

  local function showMainPanel()
    CollectionRoomLogic._StartShowMainPanelProcedure(pageId, enterMethod, floor)
  end

  if ItemOperaTool.bIsInCollectionRoom then
    local CollectionRoomPickupActorManager = UCollectionRoomPickupActorManager.Get(GetWorld())
    if CollectionRoomPickupActorManager:HasPickupActorsNeedReset() then
      Module.CommonTips:ShowConfirmWindow(CollectionRoomConfig.Loc.ManageCollectionResetWarning, showMainPanel, nil, CollectionRoomConfig.Loc.Cancel, CollectionRoomConfig.Loc.Confirm)
      return
    end
  end
  showMainPanel()
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 351-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:ShowWeaponRackPanel]
CollectionRoomProcedureLogic.ShowWeaponRackPanel = function()
  CollectionRoomLogic._StartShowWeaponRackPanelProcedure()
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 355-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:EnterCollectionRoom]
CollectionRoomProcedureLogic.EnterCollectionRoom = function(enterFrom, floor)
  floor = setdefault(floor, 1)
  loginfo("CollectionRoomLogic.EnterCollectionRoom", enterFrom, floor)
  if ItemOperaTool.bIsInCollectionRoom then
    Facade.UIManager:CloseAllPopUI()
    Facade.UIManager:PopAllUI(true, true, MapPopAllUIReason2Str.EnterCollectionRoom)
    CollectionRoomLogic._TeleportBetweenFloor(floor)
    return
  end
  if not CollectionRoomLogic.CheckCollectionRoomPakDownload() then
    loginfo("CollectionRoomLogic.EnterCollectionRoom collectionroom pak not download, don't enter.")
    return
  end
  ItemOperaTool.AddUseCharacterBusiness(ItemOperaTool.SafeHouseBusiness.CollectionRoom)
  Module.CollectionRoom.Field.floor2Teleport = floor
  CollectionRoomLogic._StartEnterCollectionRoomProcedure(enterFrom, floor)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 374-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:LeaveCollectionRoom]
CollectionRoomProcedureLogic.LeaveCollectionRoom = function(leaveFrom, bForce)
  bForce = setdefault(bForce, false)
  loginfo("CollectionRoomLogic.LeaveCollectionRoom", leaveFrom, bForce)
  if not ItemOperaTool.bIsInCollectionRoom then
    return
  end
  if bForce then
    logerror("CollectionRoomLogic.LeaveCollectionRoom", leaveFrom, bForce)
  end

  local function func()
    CollectionRoomLogic._OnLeaveCollectionRoom(leaveFrom)
  end

  if not bForce and UCollectionRoomPickupActorManager.Get(GetWorld()):HasPickupActorsNeedReset() then
    Module.CommonTips:ShowConfirmWindow(CollectionRoomConfig.Loc.LeaveCollectionRoomResetWarning, func, nil, CollectionRoomConfig.Loc.Cancel, CollectionRoomConfig.Loc.Confirm)
  else
    func()
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 400-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartEnterCollectionRoomProcedure]
CollectionRoomProcedureLogic.StartEnterCollectionRoomProcedure = function(enterFrom, floor)
  local procedure = CollectionRoomLogic._GetOrCreateProcedure(EProcedureType.EnterCollectionRoom, CollectionRoomLogic._EnterCollectionRoomCallBack, enterFrom, floor)
  procedure:TryStart()
  CollectionRoomLogic._StopProcedure(EProcedureType.ShowMainPanel)
  CollectionRoomLogic._StopProcedure(EProcedureType.UnLoadCollectionRoomLevels)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 407-412.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartShowMainPanelProcedure]
CollectionRoomProcedureLogic.StartShowMainPanelProcedure = function(pageId, enterMethod, ...)
  local procedure = CollectionRoomLogic._GetOrCreateProcedure(EProcedureType.ShowMainPanel, CollectionRoomLogic._ShowMainPanelCallBack, pageId, enterMethod, ...)
  procedure:TryStart()
  CollectionRoomLogic._StopProcedure(EProcedureType.EnterCollectionRoom)
  CollectionRoomLogic._StopProcedure(EProcedureType.UnLoadCollectionRoomLevels)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 414-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartShowWeaponRackPanelProcedure]
CollectionRoomProcedureLogic.StartShowWeaponRackPanelProcedure = function()
  local procedure = CollectionRoomLogic._GetOrCreateProcedure(EProcedureType.ShowMainPanel, CollectionRoomLogic._ShowWeaponRackPanelCallBack)
  procedure:TryStart()
  CollectionRoomLogic._StopProcedure(EProcedureType.EnterCollectionRoom)
  CollectionRoomLogic._StopProcedure(EProcedureType.UnLoadCollectionRoomLevels)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 421-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_EnterCollectionRoomCallBack]
CollectionRoomProcedureLogic.EnterCollectionRoomCallBack = function(enterFrom, floor)
  Facade.GameFlowManager:EnterSubStage(ESubStage.CollectionRoom)
  getField().enterFrom = enterFrom
  getField().extraParams = {floor}
  CollectionRoomLogic._OnStateChange(nil, true, nil)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 428-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_ShowMainPanelCallBack]
CollectionRoomProcedureLogic.ShowMainPanelCallBack = function(pageId, enterMethod, floor)
  getField().enterMainPanelMethod = enterMethod
  Facade.GameFlowManager:EnterSubStage(ESubStage.CollectionRoom)
  if floor == nil or floor == 0 then
    getField().mainPanelCurrentFloor = 1
  else
    getField().mainPanelCurrentFloor = floor
  end
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionRoomMainPanel, nil, nil, pageId)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 439-443.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_ShowWeaponRackPanelCallBack]
CollectionRoomProcedureLogic.ShowWeaponRackPanelCallBack = function()
  Facade.GameFlowManager:EnterSubStage(ESubStage.CollectionRoom)
  Facade.UIManager:AsyncShowUI(UIName2ID.CollectionRoomWeaponRackPanel)
  LogAnalysisTool.ReportCollectionRoomButtonClickedFlow(ECollectionRoomButtonType.CabinetEntrance, EShowCabinetType.WeaponRack)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 445-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StartUnLoadCollectionRoomLevelsProcedure]
CollectionRoomProcedureLogic.StartUnLoadCollectionRoomLevelsProcedure = function()
  local procedure = CollectionRoomLogic._GetOrCreateProcedure(EProcedureType.UnLoadCollectionRoomLevels, CollectionRoomLogic._UnLoadCollectionRoomLevelsCallBack)
  procedure:TryStart()
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 450-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_UnLoadCollectionRoomLevelsCallBack]
CollectionRoomProcedureLogic.UnLoadCollectionRoomLevelsCallBack = function()
  loginfo("CollectionRoomLogic._UnLoadCollectionRoomLevelsCallBack")
  local worldComposition = GetWorld().WorldComposition
  local currentExtraScanMaps = {}
  for mapName, _ in pairs(worldComposition.SecondaryWorlds) do
    table.insert(currentExtraScanMaps, mapName)
  end
  if table.contains(currentExtraScanMaps, "CollectionRoom") then
    table.removebyvalue(currentExtraScanMaps, "CollectionRoom")
    worldComposition:UseStreamingSettings("Iris_Entry", currentExtraScanMaps)
  end
  worldComposition:ReleasePlayerLocation()
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 466-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_OnLeaveCollectionRoom]
CollectionRoomProcedureLogic.OnLeaveCollectionRoom = function(leaveFrom)
  loginfo("CollectionRoomLogic._OnLeaveCollectionRoom", leaveFrom)
  getField().leaveFrom = leaveFrom
  CollectionRoomLogic._OnStateChange(nil, false, nil)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 473-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:UnLoadCollectionRoomLevels]
CollectionRoomProcedureLogic.UnLoadCollectionRoomLevels = function(bIsActive)
  if not CollectionRoomLogic.IsNeedToClearMemory() then
    return
  end
  logerror("CollectionRoomLogic.UnLoadCollectionRoomLevels")
  bIsActive = setdefault(bIsActive, false)
  if not bIsActive then
    local substage = Facade.GameFlowManager:GetCurrentSubStage()
    if substage == ESubStage.CollectionRoom then
      logerror("CollectionRoomLogic.UnLoadCollectionRoomLevels blocked because substage is", substage)
      return
    end
  end
  getField().bIsFirstLoadLevel = true
  CollectionRoomLogic.DestroyAllPickupActor()
  CollectionRoomLogic._StopCollectionRoomProcess("UnLoadLevels")
  CollectionRoomLogic._StartUnLoadCollectionRoomLevelsProcedure()
  getField().stubRes:ClearAllResRefs()
  FrontendWorldResourcesTool:CleanupOnWorldLogicExit()
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 497-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_StopCollectionRoomProcess]
CollectionRoomProcedureLogic.StopCollectionRoomProcess = function(reason)
  logerror("CollectionRoomLogic._StopCollectionRoomProcess stop collection room procedure", reason)
  CollectionRoomLogic._StopProcedure(EProcedureType.EnterCollectionRoom)
  CollectionRoomLogic._StopProcedure(EProcedureType.ShowMainPanel)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 505-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_OpenBlackSitePage].<upvalue:ExecuteAfterTwoFrames>
CollectionRoomProcedureLogic.OpenBlackSitePage = function(func)
  Timer.DelayCall(0, function()
    Timer.DelayCall(0, function()
      func()
    end)
  end)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 513-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_Enter3DSafeHouse]
CollectionRoomProcedureLogic.Enter3DSafeHouse = function()
  CollectionRoomLogic._SetLight(false)
  Facade.HallSceneManager:SetFogTemporalReprojectionState(false)
  Timer.DelayCall(0, Module.IrisSafeHouse.Enter3DSafeHouse, Module.IrisSafeHouse)
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 519-598.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_HandleLeaveTarget]
CollectionRoomProcedureLogic.HandleLeaveTarget = function()
  local leaveFrom = getField().leaveFrom
  loginfo("CollectionRoomLogic._HandleLeaveTarget", leaveFrom)
  if leaveFrom == ECollectionRoomLeaveFrom.Match or leaveFrom == ECollectionRoomLeaveFrom.EnterSafeHouse or leaveFrom == ECollectionRoomLeaveFrom.EnterRange or leaveFrom == ECollectionRoomLeaveFrom.SwitchGameFlow then
    if leaveFrom == ECollectionRoomLeaveFrom.EnterSafeHouse then
      Module.IrisSafeHouse:TeleportTo3DSafeHouseDefaultLoc()
    end
    getField().enterFrom = nil
    getField().extraParams = {}
    getField().bFirstEnterAfterLogin = false
    return true
  end
  local bNeedDefaultHandle = true
  local bNeedUnLoadLevel = true
  if getField().enterFrom == ECollectionRoomEnterFrom.Interactor then
    CollectionRoomLogic._Enter3DSafeHouse()
    bNeedDefaultHandle = false
  elseif IsHD() and leaveFrom == ECollectionRoomLeaveFrom.Interactor then
    CollectionRoomLogic._Enter3DSafeHouse()
    bNeedDefaultHandle = false
  end
  if leaveFrom == ECollectionRoomLeaveFrom.Setting or leaveFrom == ECollectionRoomLeaveFrom.Interactor and not IsHD() then
    if CollectionRoomConfig.bUseUIBlackBox then
      if getField().enterFrom == ECollectionRoomEnterFrom.BlackSite then
        if Facade.UIManager:GetBlackBoxUINum("CollectionRoom") > 0 then
          Module.BlackSite:SetMainPanelForceShowTabIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.CollectionRoom)
          Facade.UIManager:RecoverCustomBlackBoxWithTransition("CollectionRoom", nil, function()
            Module.BlackSite:SetMainPanelForceShowTabIdx(nil)
          end)
        else
          CollectionRoomLogic._Enter3DSafeHouse()
        end
        bNeedDefaultHandle = false
      elseif getField().enterFrom == ECollectionRoomEnterFrom.MainPanel then
        if Facade.UIManager:GetBlackBoxUINum("CollectionRoom") > 0 then
          bNeedUnLoadLevel = false
          getField().enterMainPanelMethod = ECollectionRoomMainPanelEnterFrom.EscFromScene
          getField().mainPanelCurrentFloor = getField().extraParams[1] or 1
          getField().mainPanelForcePageId = 1
          Module.BlackSite:SetMainPanelForceShowTabIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.CollectionRoom)
          Facade.UIManager:RecoverCustomBlackBoxWithTransition("CollectionRoom", nil, function()
            Module.BlackSite:SetMainPanelForceShowTabIdx(nil)
          end)
        else
          CollectionRoomLogic._Enter3DSafeHouse()
        end
        bNeedDefaultHandle = false
      end
    elseif getField().enterFrom == ECollectionRoomEnterFrom.BlackSite then
      Module.IrisSafeHouse:OpenMainTabView()
      CollectionRoomLogic._OpenBlackSitePage(10)
      bNeedDefaultHandle = false
    elseif getField().enterFrom == ECollectionRoomEnterFrom.MainPanel then
      bNeedUnLoadLevel = false
      Module.IrisSafeHouse:OpenMainTabView()
      CollectionRoomLogic._OpenBlackSitePageAndCollectionRoomMainPanel(10, getField().extraParams)
      bNeedDefaultHandle = false
    end
  end
  if bNeedDefaultHandle then
    logwarning("CollectionRoomLogic._HandleLeaveTarget use default handle")
    Timer.DelayCall(0, Module.IrisSafeHouse.OpenMainTabView, Module.IrisSafeHouse)
  end
  CollectionRoomLogic._Teleport(false)
  getField().enterFrom = nil
  getField().extraParams = {}
  getField().bFirstEnterAfterLogin = false
  if bNeedUnLoadLevel then
    CollectionRoomLogic.UnLoadCollectionRoomLevels(true)
  end
  return bNeedUnLoadLevel
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 600-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_OpenBlackSitePage]
CollectionRoomProcedureLogic.OpenBlackSitePage__L600_619 = function(retryTimes)
  if Facade.UIManager:GetCurrentStackUIId() ~= UIName2ID.IrisWorldEntryMainPanel then
    if retryTimes <= 0 then
      return
    end
    retryTimes = retryTimes - 1
    Timer.DelayCall(0.1, CollectionRoomLogic._OpenBlackSitePage, nil, retryTimes)
    return
  end
  if IsHD() then
    Module.IrisSafeHouse:SetNextJumpToBlackSiteUIIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.CollectionRoom)
    Module.CommonBar:OnPrimaryTabChanged(6, 1)
    ExecuteAfterTwoFrames(function()
      Module.IrisSafeHouse:SetNextJumpToBlackSiteUIIdx(nil)
    end)
  else
    Module.BlackSite:JumpToMainPanelByUIIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.CollectionRoom, true)
    Module.IrisSafeHouse:SetNextJumpToBlackSiteUIIdx(nil)
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 621-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_OpenBlackSitePageAndCollectionRoomMainPanel]
CollectionRoomProcedureLogic.OpenBlackSitePageAndCollectionRoomMainPanel = function(retryTimes, extraParams)
  if Facade.UIManager:GetCurrentStackUIId() ~= UIName2ID.IrisWorldEntryMainPanel then
    if retryTimes <= 0 then
      return
    end
    retryTimes = retryTimes - 1
    Timer.DelayCall(0.1, CollectionRoomLogic._OpenBlackSitePageAndCollectionRoomMainPanel, nil, retryTimes, extraParams)
    return
  end
  if IsHD() then
    Module.IrisSafeHouse:SetNextJumpToBlackSiteUIIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.CollectionRoom)
    Module.CommonBar:OnPrimaryTabChanged(6, 1)
    ExecuteAfterTwoFrames(function()
      CollectionRoomLogic.ShowMainPanel(1, ECollectionRoomMainPanelEnterFrom.EscFromScene, table.unpack(extraParams))
      Module.IrisSafeHouse:SetNextJumpToBlackSiteUIIdx(nil)
    end)
  else
    Module.BlackSite:JumpToMainPanelByUIIdx(BlackSiteDefine.EBlackSiteMainPanelTabIDX.CollectionRoom, true)
    CollectionRoomLogic.ShowMainPanel(1, ECollectionRoomMainPanelEnterFrom.EscFromScene, table.unpack(extraParams))
    Module.IrisSafeHouse:SetNextJumpToBlackSiteUIIdx(nil)
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 644-652.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:GetNeedLoadedLevels]
CollectionRoomProcedureLogic.GetNeedLoadedLevels = function()
  local levels = {
    "CollectionRoom_Collection",
    "CollectionRoom_DisplayCtrl",
    "CollectionRoom_Audio"
  }
  if IsHD() then
    table.insert(levels, "CollectionRoom_Lighting_HD")
  else
    table.insert(levels, "CollectionRoom_Foliages_Mobile")
  end
  return levels
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 654-657.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:IsNeedToClearMemory]
CollectionRoomProcedureLogic.IsNeedToClearMemory = function()
  return MemoryUtil.IsLogicLowMemoryDevice()
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 659-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_Teleport]
CollectionRoomProcedureLogic.Teleport = function(bEnter)
  local leaveFrom = getField().leaveFrom
  loginfo("CollectionRoomLogic._Teleport", bEnter, leaveFrom)
  local character = InGameController:Get():GetGPCharacter()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(localCtrl) then
    logerror("CollectionRoomLogic._Teleport no localCtrl")
    return
  end
  if not isvalid(character) then
    logerror("CollectionRoomLogic._Teleport no character")
    return
  end
  local PSTag
  if bEnter then
    if getField().floor2Teleport then
      PSTag = CollectionRoomConfig.Floor2PlayerStart[getField().floor2Teleport]
      getField().floor2Teleport = nil
    end
    if PSTag == nil then
      PSTag = "CollectionRoomPS1"
    end
    if PSTag == "CollectionRoomPS1" and IsHD() and getField().bFirstEnterAfterLogin then
      PSTag = "CollectionRoomPS0"
    end
    getField().fromSafeHouseLoc = character:K2_GetActorLocation()
    getField().fromSafeHouseRot = character:K2_GetActorRotation()
  elseif getField().enterFrom == ECollectionRoomEnterFrom.Interactor or leaveFrom == ECollectionRoomLeaveFrom.Interactor and IsHD() then
    PSTag = "CollectionRoomEntrancePS"
  elseif not getField().fromSafeHouseLoc or not getField().fromSafeHouseRot then
    PSTag = "SafeHousePS0"
    logerror("CollectionRoomLogic._Teleport fail to find fromSafeHouse loc and rot, use PSTag=SafeHousePS0")
  end
  local loc, rot
  if PSTag then
    loginfo("CollectionRoomLogic._Teleport use PSTag=", PSTag)
    local outActors
    outActors = UGameplayStatics.GetAllActorsWithTag(localCtrl, PSTag, outActors)
    if outActors:Num() >= 1 then
      local startPoint = outActors:Get(0)
      loc = startPoint:K2_GetActorLocation()
      rot = startPoint:K2_GetActorRotation()
    else
      logerror("CollectionRoomLogic._Teleport fail to find actor for PSTag=", PSTag)
    end
  elseif not bEnter then
    if getField().fromSafeHouseLoc and getField().fromSafeHouseRot then
      loginfo("CollectionRoomLogic._Teleport use fromSafeHouse loc and rot")
      loc = getField().fromSafeHouseLoc
      rot = getField().fromSafeHouseRot
    else
      loginfo("CollectionRoomLogic._Teleport use 3DSafeHouseDefaultLoc")
      loc = Module.IrisSafeHouse:Get3DSafeHouseDefaultLoc()
      rot = character:K2_GetActorRotation()
    end
  end
  if not bEnter then
    getField().fromSafeHouseLoc = nil
    getField().fromSafeHouseRot = nil
  end
  if loc and rot then
    logerror("CollectionRoomLogic._Teleport loc=", tostring(loc), "rot=", tostring(rot))
    loc = UGameplayStatics.RebaseLocalOriginOntoZero(localCtrl, loc)
    localCtrl:ExecTeleport(loc)
    character:K2_SetActorRotation(rot, false)
  else
    logerror("CollectionRoomLogic._Teleport fail to find loc or rot")
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 739-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_TeleportBetweenFloor]
CollectionRoomProcedureLogic.TeleportBetweenFloor = function(floor)
  if floor == getField().playerCurrentFloor then
    return
  end
  local character = InGameController:Get():GetGPCharacter()
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if not isvalid(localCtrl) then
    logerror("CollectionRoomLogic._TeleportBetweenFloor no localCtrl")
    return
  end
  if not isvalid(character) then
    logerror("CollectionRoomLogic._TeleportBetweenFloor no character")
    return
  end
  local PSTag = CollectionRoomConfig.Floor2PlayerStart[floor]
  loginfo("CollectionRoomLogic._TeleportBetweenFloor use PSTag=", PSTag)
  local outActors
  outActors = UGameplayStatics.GetAllActorsWithTag(localCtrl, PSTag, outActors)
  local loc, rot
  if outActors:Num() >= 1 then
    local startPoint = outActors:Get(0)
    loc = startPoint:K2_GetActorLocation()
    rot = startPoint:K2_GetActorRotation()
  else
    logerror("CollectionRoomLogic._TeleportBetweenFloor fail to find actor for PSTag=", PSTag)
  end
  if loc and rot then
    logerror("CollectionRoomLogic._TeleportBetweenFloor loc=", tostring(loc), "rot=", tostring(rot))
    loc = UGameplayStatics.RebaseLocalOriginOntoZero(localCtrl, loc)
    localCtrl:ExecTeleport(loc)
    character:K2_SetActorRotation(rot, false)
  else
    logerror("CollectionRoomLogic._TeleportBetweenFloor fail to find loc or rot")
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 778-820.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:CheckCollectionRoomPakDownload]
CollectionRoomProcedureLogic.CheckCollectionRoomPakDownload = function()
  if IsHD() then
    return true
  end
  local safehouseModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SafeHouse)
  local bDownload = LiteDownloadManager:GetModuleStateByModuleName(safehouseModuleName) == 1
  if bDownload then
    return true
  end
  local bDownloading = LiteDownloadManager:IsDownloadingByModuleName(safehouseModuleName)
  loginfo("CollectionRoomLogic.CheckCollectionRoomPakDownload", bDownloading)
  if bDownloading then
    Module.LitePackage:ShowMainPanel()
  else
    local function fOnConfirm()
      loginfo("CollectionRoomLogic.CheckCollectionRoomPakDownload Confirm download.")
      
      LiteDownloadManager:DownloadByModuleName(safehouseModuleName)
      Module.LitePackage:ShowMainPanel()
    end
    
    local remainderSize = LiteDownloadManager:GetRemainderSizeByModuleName(safehouseModuleName)
    local pakTotalSizeMBStr = string.format("%.1f", remainderSize / 1024 / 1024)
    local showStr = StringUtil.Key2StrFormat(CollectionRoomConfig.Loc.CollectionRoomPakDownloadConfirmText, {PakSize = pakTotalSizeMBStr})
    Module.CommonTips:ShowConfirmWindow(showStr, fOnConfirm)
  end
  return false
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 822-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:_OnMatchStateChanged]
CollectionRoomProcedureLogic.OnMatchStateChanged = function()
  if Server.MatchServer:GetIsWaitForGotoGame() then
    CollectionRoomLogic.LeaveCollectionRoom(ECollectionRoomLeaveFrom.Match, true)
    CollectionRoomLogic._StopCollectionRoomProcess("MatchState")
  end
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 829-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:CheckCollectionRoomPakDownload_Silent]
CollectionRoomProcedureLogic.CheckCollectionRoomPakDownload_Silent = function()
  if IsHD() then
    return true
  end
  local safehouseModuleName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SafeHouse)
  return LiteDownloadManager:GetModuleStateByModuleName(safehouseModuleName) == 1
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 848-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:SendCollectionRoomQuitFlow]
CollectionRoomProcedureLogic.SendCollectionRoomQuitFlow = function()
  loginfo("CollectionRoomLogic.SendCollectionRoomQuitFlow")
  local CollectionRoomQuitFlow = pb.CollectionRoomQuitFlow:New()
  CollectionRoomQuitFlow.PlayerId = Server.AccountServer:GetPlayerId()
  CollectionRoomQuitFlow.EnterTime = getField().enterCollectionRoomTime or ""
  CollectionRoomQuitFlow.LeaveTime = os.date("%Y-%m-%d %H:%M:%S")
  CollectionRoomQuitFlow.EnterMethod = getField().enterCollectionRoomMethod or 0
  CollectionRoomQuitFlow.LeaveMethod = getField().leaveFrom or ECollectionRoomLeaveFrom.None
  local putBackTotalNum = 0
  local putBackNumList = {}
  for cabinetType, putBackNum in pairs(getField().putBackNumList) do
    table.insert(putBackNumList, cabinetType .. "," .. putBackNum)
    putBackTotalNum = putBackTotalNum + putBackNum
  end
  putBackNumList = table.concat(putBackNumList, ";")
  getField().putBackNumList = {}
  CollectionRoomQuitFlow.PutBackNumList = putBackNumList
  CollectionRoomQuitFlow.PutBackTotalNum = putBackTotalNum
  local takeTotalNum = 0
  local takeNumList = {}
  for cabinetType, takeNum in pairs(getField().takeNumList) do
    table.insert(takeNumList, cabinetType .. "," .. takeNum)
    takeTotalNum = takeTotalNum + takeNum
  end
  takeNumList = table.concat(takeNumList, ";")
  getField().takeNumList = {}
  CollectionRoomQuitFlow.TakeNumList = takeNumList
  CollectionRoomQuitFlow.TakeTotalNum = takeTotalNum
  CollectionRoomQuitFlow.RewarehouseNum = getField().rewarehouseNum
  getField().rewarehouseNum = 0
  LogAnalysisTool.AddTglog(CollectionRoomQuitFlow)
  getField().enterCollectionRoomMethod = nil
  getField().enterCollectionRoomTime = nil
  getField().pickupTimes = 0
end

-- Original source @CollectionRoomProcedureLogic.lua, lines 885-984.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomProcedureLogic][string:SendCollectionFlow]
CollectionRoomProcedureLogic.SendCollectionFlow = function()
  loginfo("CollectionRoomLogic.SendCollectionFlow")
  local CollectionFlow = pb.CollectionFlow:New()
  local CollectionProgress = {}
  local CollectionLevel = {}
  local DIYProgress = {}
  local CollectionValue = {}
  local IdToValueMap = {}
  local TotalCostValue = 0
  local TotalStoreValue = 0
  for cabinetType, cabinetGroup in pairs(Server.CollectionRoomServer.idToCabinetDataMap) do
    for cabinetId, cabinetData in pairs(cabinetGroup) do
      declare_if_nil(IdToValueMap, cabinetType, {})
      declare_if_nil(IdToValueMap[cabinetType], cabinetId, 0)
      if cabinetType == EShowCabinetType.Display then
        declare_if_nil(IdToValueMap, 4, {})
        declare_if_nil(IdToValueMap[4], cabinetId, 0)
      end
      for gridId, cabinetGridData in pairs(cabinetData.grids) do
        if cabinetType == EShowCabinetType.Display or cabinetType == EShowCabinetType.Special then
          if cabinetGridData.item and cabinetGridData.item.id ~= 0 then
            table.insert(CollectionProgress, ULuautils.GetUInt64String(cabinetGridData.item.id))
            table.insert(CollectionLevel, cabinetGridData.item.id .. "," .. cabinetGridData.level)
            local value = Server.ShopServer:GetShopDynamicGuidePrice(cabinetGridData.item.id)
            local cabinet_type = cabinetType
            if CollectionRoomLogic.IsLimitedGrid(cabinetType, cabinetGridData.id) then
              cabinet_type = 4
            end
            IdToValueMap[cabinet_type][cabinetId] = IdToValueMap[cabinet_type][cabinetId] + value
            TotalStoreValue = TotalStoreValue + value
          else
            local config = CollectionRoomLogic.GetDisplayOrSpecialGridConfig(EShowCabinetType.Display, gridId)
            if config then
              table.insert(CollectionLevel, config.ItemID .. "," .. cabinetGridData.level)
            end
          end
          if 0 < cabinetGridData.level then
            for level = 1, cabinetGridData.level do
              if getField().upgradeItems and getField().upgradeItems[cabinetType] and getField().upgradeItems[cabinetType][cabinetGridData.id] and getField().upgradeItems[cabinetType][cabinetGridData.id][level] then
                local upgradeItems = getField().upgradeItems[cabinetType][cabinetGridData.id][level]
                for index = 1, #upgradeItems.items do
                  local itemId = upgradeItems.items[index]
                  if not string.isempty(itemId) then
                    local quantity = tonumber(upgradeItems.quantity[index])
                    if itemId == "17020000010" then
                      TotalCostValue = TotalCostValue + quantity
                    else
                      TotalCostValue = TotalCostValue + Server.ShopServer:GetShopDynamicGuidePrice(tonumber(itemId)) * quantity
                    end
                  end
                end
              end
            end
          end
        end
        if cabinetType == EShowCabinetType.DIY then
          if cabinetGridData.item and cabinetGridData.item.id ~= 0 then
            table.insert(DIYProgress, table.concat({
              cabinetId,
              gridId,
              ULuautils.GetUInt64String(cabinetGridData.item.id)
            }, ","))
            local value = Server.ShopServer:GetShopDynamicGuidePrice(cabinetGridData.item.id)
            IdToValueMap[cabinetType][cabinetId] = IdToValueMap[cabinetType][cabinetId] + value
            TotalStoreValue = TotalStoreValue + value
          else
            table.insert(DIYProgress, table.concat({
              cabinetId,
              gridId,
              0
            }, ","))
          end
        end
      end
      table.insert(CollectionValue, table.concat({
        cabinetType,
        cabinetId,
        IdToValueMap[cabinetType][cabinetId]
      }, ","))
      if cabinetType == EShowCabinetType.Display then
        table.insert(CollectionValue, table.concat({
          4,
          cabinetId,
          IdToValueMap[4][cabinetId]
        }, ","))
      end
    end
  end
  CollectionProgress = table.concat(CollectionProgress, ",")
  CollectionLevel = table.concat(CollectionLevel, ";")
  DIYProgress = table.concat(DIYProgress, ";")
  CollectionValue = table.concat(CollectionValue, ";")
  CollectionFlow.PlayerId = Server.AccountServer:GetPlayerId()
  CollectionFlow.CollectionProgress = CollectionProgress or ""
  CollectionFlow.CollectionLevel = CollectionLevel or ""
  CollectionFlow.DIYProgress = DIYProgress or ""
  CollectionFlow.CollectionValue = CollectionValue or ""
  CollectionFlow.UIOpenMethod = getField().enterMainPanelMethod or 0
  getField().enterMainPanelMethod = nil
  CollectionFlow.TotalCostValue = TotalCostValue and string.format("%d", math.round(TotalCostValue)) or "0"
  CollectionFlow.TotalStoreValue = TotalStoreValue and string.format("%d", math.round(TotalStoreValue)) or "0"
  local diyCabinetInteractNum = {}
  for index, num in pairs(getField().diyCabinetInteractNum) do
    table.insert(diyCabinetInteractNum, string.format("%d,%d", index, num))
  end
  getField().diyCabinetInteractNum = {}
  CollectionFlow.DIYInteractNum = table.concat(diyCabinetInteractNum, ";")
  CollectionFlow.WeaponRackShelveNum = getField().weaponRackShelveNum
  getField().weaponRackShelveNum = 0
  CollectionFlow.WeaponRackWithdrawNum = getField().weaponRackWithdrawNum
  getField().weaponRackWithdrawNum = 0
  LogAnalysisTool.AddTglog(CollectionFlow)
end

return CollectionRoomProcedureLogic
