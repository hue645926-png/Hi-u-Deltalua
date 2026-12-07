-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic
-- Debug sources: @CollectionRoomSceneLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CollectionRoomSceneLogic = {}

-- Original source @CollectionRoomSceneLogic.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic].<metatable>[string:__index]
CollectionRoomSceneLogic.index = function(tbl, k)
  local source = require("DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomLogic")
  return source[k]
end

-- Original source @CollectionRoomSceneLogic.lua, lines 45-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:CallLibraryCtrlFunction].<upvalue:logverbose>
CollectionRoomSceneLogic.CallLibraryCtrlFunction = function(...)
  if bCollectionRoomEnableVerboseLog then
    loginfo(...)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 51-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SceneLogicBindEvents]
CollectionRoomSceneLogic.SceneLogicBindEvents = function()
  Server.CollectionRoomServer.Events.evtCollectionRoomCabinetGridChange:AddListener(CollectionRoomLogic._SceneOnCollectionRoomCabinetGridChange)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnPickupActorMeshCreated:Add(CollectionRoomLogic._OnPickupActorMeshCreated)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).ItemOwnerChange:Add(CollectionRoomLogic._OnItemOwnerChange)
  USafeHouseGameplayDelegates.Get(GetGameInstance()).OnPickupPutBack:Add(CollectionRoomLogic._OnPickupPutBack)
  USafeHouseGameplayDelegates.Get(GetGameInstance()).OnPickupInteractPutBack:Add(CollectionRoomLogic._OnPickupInteractPutBack)
  USafeHouseGameplayDelegates.Get(GetGameInstance()).WeaponRackRewarehouse:Add(CollectionRoomLogic._OnWeaponRackRewarehouse)
  USafeHouseGameplayDelegates.Get(GetGameInstance()).WeaponRackResetWeapon:Add(CollectionRoomLogic._OnWeaponRackResetWeapon)
  CollectionRoomConfig.Events.evtOnPlayerSwitchFloor:AddListener(CollectionRoomLogic._OnPlayerSwitchFloor)
  CollectionRoomConfig.Events.evtPickupPutBackOrDown:AddListener(CollectionRoomLogic._OnPickupPutBackOrDown)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 63-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SceneLogicUnBindEvents]
CollectionRoomSceneLogic.SceneLogicUnBindEvents = function()
  Server.CollectionRoomServer.Events.evtCollectionRoomCabinetGridChange:RemoveListener(CollectionRoomLogic._SceneOnCollectionRoomCabinetGridChange)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnPickupActorMeshCreated:Remove(CollectionRoomLogic._OnPickupActorMeshCreated)
  UDFMGameplayGlobalDelegates.Get(GetGameInstance()).ItemOwnerChange:Remove(CollectionRoomLogic._OnItemOwnerChange)
  USafeHouseGameplayDelegates.Get(GetGameInstance()).OnPickupPutBack:Remove(CollectionRoomLogic._OnPickupPutBack)
  USafeHouseGameplayDelegates.Get(GetGameInstance()).OnPickupInteractPutBack:Remove(CollectionRoomLogic._OnPickupInteractPutBack)
  USafeHouseGameplayDelegates.Get(GetGameInstance()).WeaponRackRewarehouse:Remove(CollectionRoomLogic._OnWeaponRackRewarehouse)
  USafeHouseGameplayDelegates.Get(GetGameInstance()).WeaponRackResetWeapon:Remove(CollectionRoomLogic._OnWeaponRackResetWeapon)
  CollectionRoomConfig.Events.evtOnPlayerSwitchFloor:RemoveListener(CollectionRoomLogic._OnPlayerSwitchFloor)
  CollectionRoomConfig.Events.evtPickupPutBackOrDown:RemoveListener(CollectionRoomLogic._OnPickupPutBackOrDown)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 75-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_OnStateChange_Scene]
CollectionRoomSceneLogic.OnStateChange_Scene = function(stateChanged, stateArray)
  local inSubStageChange, inSceneChange, showMainPanelChange = table.unpack(stateChanged)
  local bInSubStage, bInScene, bShowMainPanel = table.unpack(stateArray)
  if inSceneChange then
    if bInScene then
      CollectionRoomLogic.CheckHideBlockWall()
      CollectionRoomLogic._CheckShow_1SceneUnLockPopUI()
      if getField().bIsFirstLoadLevel then
        CollectionRoomLogic._SetSpecialCabinet(true)
        getField().bIsFirstLoadLevel = false
      end
    else
      CollectionRoomLogic.PlayLevelSequence(nil, nil, true)
      CollectionRoomLogic.ResetAllPickupActors()
    end
  end
  if showMainPanelChange then
    if bShowMainPanel then
      if bInScene then
        CollectionRoomLogic.ResetAllPickupActors()
      end
    else
      CollectionRoomLogic.CallCtrlFunction("ResetDisplayType")
      if not bInScene and not getField().bIsPoppingAllUIForEnterCollectionRoom then
        CollectionRoomLogic.UnLoadCollectionRoomLevels(true)
      end
    end
  end
  if inSubStageChange or inSceneChange or showMainPanelChange then
    CollectionRoomLogic._SetSpecialCabinet()
  end
  if inSubStageChange or inSceneChange then
    CollectionRoomLogic._SetSound(bInSubStage and bInScene)
    CollectionRoomLogic:_SetBGM(bInSubStage and bInScene)
  end
  if inSceneChange or showMainPanelChange then
    if bShowMainPanel or bInScene then
      CollectionRoomLogic.SpawnAllPickupActor()
      CollectionRoomLogic.SetDisplayCabinet()
    end
    CollectionRoomConfig.Events.evtShowOrHideAllGridMarker:Invoke(bInSubStage and bShowMainPanel)
  end
  if inSubStageChange then
    CollectionRoomLogic._SetLight(bInSubStage)
    CollectionRoomLogic._SetConsoleVars(bInSubStage)
    CollectionRoomLogic._SetRobotArmAnim(bInSubStage)
    if not bInSubStage then
      CollectionRoomLogic.CallCtrlFunction("ResetDisplayType")
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 135-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:CallCtrlFunction]
CollectionRoomSceneLogic.CallCtrlFunction = function(funcName, ...)
  logverbose("CollectionRoomLogic.CallCtrlFunction", funcName, ...)
  if not funcName then
    return
  end
  local sceneCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.CollectionRoom)
  return Facade.HallSceneManager:CallSceneCtrlFunction(sceneCtrl, funcName, ...)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 145-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:CallLibraryCtrlFunction]
CollectionRoomSceneLogic.CallLibraryCtrlFunction__L145_152 = function(funcName, ...)
  logverbose("CollectionRoomLogic.CallLibraryCtrlFunction", funcName, ...)
  if not funcName then
    return
  end
  local sceneCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.CollectionLibrary)
  return Facade.HallSceneManager:CallSceneCtrlFunction(sceneCtrl, funcName, ...)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 154-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:GetCtrlProperty]
CollectionRoomSceneLogic.GetCtrlProperty = function(propertyName)
  loginfo("CollectionRoomLogic.GetCtrlProperty", propertyName)
  if not propertyName then
    return
  end
  local Ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.CollectionRoom)
  return Ctrl and Ctrl[propertyName]
end

-- Original source @CollectionRoomSceneLogic.lua, lines 163-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SetLight]
CollectionRoomSceneLogic.SetLight = function(bInCollectionRoomSubStage)
  local outActors
  outActors = UGameplayStatics.GetAllActorsWithTag(GetWorld(), "CollectionRoomHeightFog", outActors)
  local heightFogActor = outActors[1]
  local heightFogComp = isvalid(heightFogActor) and heightFogActor:GetComponentByClass(UExponentialHeightFogComponent) or nil
  if bInCollectionRoomSubStage then
    LightUtil.SetMiniWorld(false)
    LightUtil.SetFixedCameraPos(false)
    if isvalid(heightFogComp) then
      heightFogComp:SetVisibility(true, false)
    end
  else
    LightUtil.SetMiniWorld(true)
    if isvalid(heightFogComp) then
      heightFogComp:SetVisibility(false, false)
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 183-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SetBGM]
CollectionRoomSceneLogic.SetBGM = function(self, bEnterCollectionRoom)
  if bEnterCollectionRoom then
    if not Module.MusicPlayer:IsPlayingMusic() then
      Module.MusicPlayer:SetMuiscMode_2D()
      Facade.SoundManager:StopBGM()
    else
      Module.MusicPlayer:SetMuiscMode_3D()
    end
  else
    Module.MusicPlayer:SetMuiscMode_2D()
    if not Module.MusicPlayer:IsPlayingMusic() then
      Facade.SoundManager:PlaySafeHouseStartBGM()
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 201-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SetSound]
CollectionRoomSceneLogic.SetSound = function(bEnterCollectionRoom)
  if bEnterCollectionRoom then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.IngameSoundOn)
  else
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.IngameSoundOff)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 211-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:PlayLevelSequence]
CollectionRoomSceneLogic.PlayLevelSequence = function(startLabelOrFrame, stopLabelOrFrame, bPlayWhole)
  if not IsHD() then
    return
  end
  if not getField().bFirstEnterAfterLogin then
    return
  end
  local levelSequenceActor = UGPQuestUtils.GetActorByName(GetWorld(), "CollectionRoom_LightSeq_HD_3")
  if not isvalid(levelSequenceActor) then
    logerror("CollectionRoomLogic.PlayLevelSequence levelSequenceActor is not valid")
    return
  end
  local sequencePlayer = levelSequenceActor:GetSequencePlayer()
  if not isvalid(sequencePlayer) then
    logerror("CollectionRoomLogic.PlayLevelSequence sequencePlayer is not valid")
    return
  end
  sequencePlayer:Stop()
  if bPlayWhole then
    if not Module.CollectionRoom.Field.bHasPlayedWholeLevelSequence then
      Module.CollectionRoom.Field.bHasPlayedWholeLevelSequence = true
      sequencePlayer:Play()
    end
  else
    if type(startLabelOrFrame) == "string" then
      sequencePlayer:JumpToMarkedFrame(startLabelOrFrame)
    elseif type(startLabelOrFrame) == "number" then
      sequencePlayer:JumpToFrame(FFrameTime(startLabelOrFrame, 0))
    end
    if type(stopLabelOrFrame) == "string" then
      sequencePlayer:PlayToMarkedFrame(stopLabelOrFrame)
    elseif type(stopLabelOrFrame) == "number" then
      sequencePlayer:PlayToFrame(FFrameTime(stopLabelOrFrame, 0))
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 248-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SetDisplayCabinet]
CollectionRoomSceneLogic.SetDisplayCabinet = function(values)
  loginfo("CollectionRoomLogic.SetDisplayCabinet")
  CollectionRoomLogic.CallCtrlFunction("SetDisplayCabinetTexture")
  CollectionRoomLogic._ModifyDisplayCabinetTexture(function()
    local grids = Server.CollectionRoomServer:GetGridDataMap(EShowCabinetType.Display)
    if grids then
      for _, cabinetGridData in pairs(grids) do
        trycall(function()
          if values then
            CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetTexture", cabinetGridData.id, values)
          else
            local level = getField().displayGridIdToLevel[cabinetGridData.id]
            level = level or cabinetGridData.level
            if level then
              CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetTexture", cabinetGridData.id, {
                -1,
                0,
                level * 0.5
              })
            end
          end
        end)
      end
    end
  end)
  CollectionRoomLogic._ModifyDisplayCabinetBracketTexture(function()
    local grids = Server.CollectionRoomServer:GetGridDataMap(EShowCabinetType.Display)
    if grids then
      for _, cabinetGridData in pairs(grids) do
        trycall(function()
          if cabinetGridData.item and cabinetGridData.item.id ~= 0 then
            CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetBracketTexture", cabinetGridData.id, {
              -1,
              -1,
              1
            })
          else
            CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetBracketTexture", cabinetGridData.id, {
              -1,
              -1,
              0
            })
          end
        end)
      end
    end
  end)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 287-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_UpdateLvUpTime]
CollectionRoomSceneLogic.UpdateLvUpTime = function(maxLvUpTime, startTime)
  local deltaTime = TimeUtil.GetCurrentTimeMillis() - startTime
  local totalSec = CollectionRoomConfig.displayCabinetLevelUpTotalSeconds
  local stage1Sec = CollectionRoomConfig.displayCabinetLevelUpStage1Seconds
  local stage2Sec = CollectionRoomConfig.displayCabinetLevelUpStage2Seconds
  local GridLvUptime
  if deltaTime < totalSec then
    if deltaTime < stage1Sec then
      GridLvUptime = deltaTime / stage1Sec * maxLvUpTime
    else
      GridLvUptime = (totalSec - deltaTime) / stage2Sec * maxLvUpTime
    end
    getField().displayGridLevelUpInfo.timer = Facade.LuaFramingManager:RegisterFrameTask(CollectionRoomLogic._UpdateLvUpTime, nil, {maxLvUpTime, startTime})
  else
    GridLvUptime = 0
    CollectionRoomLogic.StopDisplayCabinetLevelUp()
  end
  CollectionRoomLogic.CallCtrlFunction("SetDisplayCabinetScalarParam", "GridLvUptime", GridLvUptime)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 307-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:StartDisplayCabinetLevelUp]
CollectionRoomSceneLogic.StartDisplayCabinetLevelUp = function(gridId, level)
  loginfo("CollectionRoomLogic.StartDisplayCabinetLevelUp", gridId, level)
  CollectionRoomLogic.StopDisplayCabinetLevelUp()
  getField().displayGridLevelUpInfo.gridId = gridId
  getField().displayGridLevelUpInfo.level = level
  level = level or Server.CollectionRoomServer:GetCabinetGridLevel(EShowCabinetType.Display, 1, gridId)
  CollectionRoomLogic._ModifyDisplayCabinetTexture(function()
    CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetTexture", gridId, {
      -1,
      1,
      level * 0.5
    })
  end)
  getField().displayGridLevelUpInfo.timer = Facade.LuaFramingManager:RegisterFrameTask(CollectionRoomLogic._UpdateLvUpTime, nil, {
    1,
    TimeUtil.GetCurrentTimeMillis()
  })
  CollectionRoomLogic.PlayDisplayCabinetLevelUpAudio(gridId, level)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 320-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:StopDisplayCabinetLevelUp]
CollectionRoomSceneLogic.StopDisplayCabinetLevelUp = function()
  local info = getField().displayGridLevelUpInfo
  if next(info) then
    loginfo("CollectionRoomLogic.StopDisplayCabinetLevelUp")
    if info.timer then
      Facade.LuaFramingManager:CancelFrameTask(info.timer)
    end
    CollectionRoomLogic.SetDisplayCabinet()
    getField().displayGridLevelUpInfo = {}
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 332-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:PlayDisplayCabinetLevelUpAudio]
CollectionRoomSceneLogic.PlayDisplayCabinetLevelUpAudio = function(gridId, level)
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.CollectionRoom)
  if isvalid(ctrl) then
    local audioEventAsset
    if level == 1 then
      audioEventAsset = ctrl.AudioEventAssetMap:Get("Exhibition_Cabinet_Light_White")
    elseif level == 2 then
      audioEventAsset = ctrl.AudioEventAssetMap:Get("Exhibition_Cabinet_Light_Gold")
    end
    if audioEventAsset then
      local placeActor = CollectionRoomLogic.GetPlaceActorByCabinetAndGrid(EShowCabinetType.Display, 1, gridId)
      if isvalid(placeActor) then
        UGPAudioStatics.PlayGPAudioEventAtLocationOpt(audioEventAsset, placeActor:K2_GetActorLocation(), placeActor:K2_GetActorRotation(), "", GetWorld(), false, EGameAkType.EGAMEAK_DEFAULT, true, 1, false, FVector.ZeroVector, false, 0, EGPAudioWaterPreset.NotSet)
      end
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 351-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:PlaySpecialCabinetLevelUpAudio]
CollectionRoomSceneLogic.PlaySpecialCabinetLevelUpAudio = function(gridId, level)
  local ctrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.CollectionRoom)
  if isvalid(ctrl) then
    local audioEventAsset
    if level == 1 then
      audioEventAsset = ctrl.AudioEventAssetMap:Get("Exhibition_Cabinet_Light_White")
    elseif level == 2 then
      audioEventAsset = ctrl.AudioEventAssetMap:Get("Exhibition_Cabinet_Light_Gold")
    end
    if audioEventAsset then
      local focusLocation = CollectionRoomLogic.CallSpecialCabinetFunction(gridId, "GetCameraFocusLocation") or FVector.ZeroVector
      UGPAudioStatics.PlayGPAudioEventAtLocationOpt(audioEventAsset, focusLocation, FRotator.ZeroRotator, "", GetWorld(), false, EGameAkType.EGAMEAK_DEFAULT, true, 1, false, FVector.ZeroVector, false, 0, EGPAudioWaterPreset.NotSet)
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 368-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SetDisplayCabinetGridLevel]
CollectionRoomSceneLogic.SetDisplayCabinetGridLevel = function(gridId, level)
  loginfo("CollectionRoomLogic.SetDisplayCabinetGridLevel", gridId, level)
  CollectionRoomLogic._ModifyDisplayCabinetTexture(function()
    CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetTexture", gridId, {
      -1,
      1,
      level * 0.5
    })
  end)
  CollectionRoomLogic.UpdateDisplayCabinetGridLevelCache(gridId, level)
  CollectionRoomLogic.StopDisplayCabinetLevelUp()
  LogAnalysisTool.ReportCollectionRoomButtonClickedFlow(ECollectionRoomButtonType.DisplayCabinetSwitchLevel)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 378-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SetDisplayCabinetGridValues]
CollectionRoomSceneLogic.SetDisplayCabinetGridValues = function(gridId, values)
  loginfo("CollectionRoomLogic.SetDisplayCabinetGridLevel", gridId)
  CollectionRoomLogic._ModifyDisplayCabinetTexture(function()
    CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetTexture", gridId, values)
  end)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 385-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_StopDisplayCabinetLevelUpAnim]
CollectionRoomSceneLogic.StopDisplayCabinetLevelUpAnim = function()
  loginfo("CollectionRoomLogic._StopDisplayCabinetLevelUpAnim")
  CollectionRoomLogic.SetDisplayCabinet()
  CollectionRoomLogic.CallCtrlFunction("SetDisplayCabinetScalarParam", "GridLvUptime", 0)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 391-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SpawnAllPickupActor]
CollectionRoomSceneLogic.SpawnAllPickupActor = function()
  loginfo("CollectionRoomLogic.SpawnAllPickupActor")
  if getField().bIsSpawnOrDestroyingAllPickups == true then
    return
  else
    getField():CancelAllFramingTasks()
  end
  getField().bIsSpawnOrDestroyingAllPickups = nil
  for _, cabinetGroup in pairs(Server.CollectionRoomServer.idToCabinetDataMap) do
    for _, cabinetData in pairs(cabinetGroup) do
      for _, cabinetGridData in pairs(cabinetData.grids) do
        getField().bIsSpawnOrDestroyingAllPickups = true
        CollectionRoomLogic.DeferSpawnPickupActor(cabinetData.type, cabinetData.id, cabinetGridData.id)
      end
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 409-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:DeferSpawnPickupActor]
CollectionRoomSceneLogic.DeferSpawnPickupActor = function(cabinetType, cabinetId, cabinetGridId)
  logverbose("CollectionRoomLogic.DeferSpawnPickupActor", cabinetType, cabinetId, cabinetGridId)
  local handle = Facade.LuaFramingManager:RegisterFrameTask(function()
    CollectionRoomLogic.SpawnPickupActor(cabinetType, cabinetId, cabinetGridId)
    getField():SetFramingTaskHandle(cabinetType, cabinetId, cabinetGridId, nil)
    if getField().bIsSpawnOrDestroyingAllPickups and getField():HasNoFramingTasks() then
      getField().bIsSpawnOrDestroyingAllPickups = nil
    end
  end)
  getField():SetFramingTaskHandle(cabinetType, cabinetId, cabinetGridId, handle)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 421-430.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:DestroyAllPickupActor]
CollectionRoomSceneLogic.DestroyAllPickupActor = function()
  loginfo("CollectionRoomLogic.DestroyAllPickupActor")
  if getField().bIsSpawnOrDestroyingAllPickups == false then
    return
  else
    getField():CancelAllFramingTasks()
  end
  getField().bIsSpawnOrDestroyingAllPickups = nil
  UCollectionRoomPickupActorManager.Get(GetWorld()):RemoveAllCollectionItems()
end

-- Original source @CollectionRoomSceneLogic.lua, lines 432-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:DeferDestroyPickupActor]
CollectionRoomSceneLogic.DeferDestroyPickupActor = function(cabinetType, cabinetId, cabinetGridId)
  loginfo("CollectionRoomLogic.DeferDestroyPickupActor", cabinetType, cabinetId, cabinetGridId)
  local handle = Facade.LuaFramingManager:RegisterFrameTask(function()
    CollectionRoomLogic.DestroyPickupActor(cabinetType, cabinetId, cabinetGridId)
    getField():SetFramingTaskHandle(cabinetType, cabinetId, cabinetGridId, nil)
    if getField().bIsSpawnOrDestroyingAllPickups == false and getField():HasNoFramingTasks() then
      getField().bIsSpawnOrDestroyingAllPickups = nil
    end
  end)
  getField():SetFramingTaskHandle(cabinetType, cabinetId, cabinetGridId, handle)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 444-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SpawnPickupActor]
CollectionRoomSceneLogic.SpawnPickupActor = function(cabinetType, cabinetId, cabinetGridId, itemId)
  if CollectionRoomLogic.IsLimitedGrid(cabinetType, cabinetGridId) then
    return
  end
  logverbose("CollectionRoomLogic.SpawnPickupActor", cabinetType, cabinetId, cabinetGridId)
  itemId = setdefault(itemId, 0)
  local CollectionRoomPickupActorManager = UCollectionRoomPickupActorManager.Get(GetWorld())
  local itemData
  if itemId ~= 0 then
    itemData = {}
    itemData.id = itemId
  else
    itemData = Server.CollectionRoomServer:GetCabinetItemByGrid(cabinetType, cabinetId, cabinetGridId)
  end
  if itemData then
    CollectionRoomPickupActorManager:AddCollectionItem(cabinetType, cabinetId, cabinetGridId, itemData)
    if cabinetType == EShowCabinetType.Special then
      CollectionRoomLogic.RefreshSpecialCabinetState(cabinetGridId, false)
    end
  end
  local pickupActor = CollectionRoomPickupActorManager:GetPickupActor(cabinetType, cabinetId, cabinetGridId)
  logverbose(string.format("CollectionRoomLogic.SpawnPickupActor succeed to spawn pickupActor cabinetId=%d cabinetGridId=%d", cabinetId, cabinetGridId))
  return pickupActor
end

-- Original source @CollectionRoomSceneLogic.lua, lines 469-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:DestroyTempPickupActor]
CollectionRoomSceneLogic.DestroyTempPickupActor = function(bCurrOrTaget)
  loginfo("CollectionRoomLogic.DestroyTempPickupActor", bCurrOrTaget)
  local addr
  if bCurrOrTaget then
    addr = getField().currFocusGridAddr
    if addr and not Server.CollectionRoomServer:GetCabinetItemByGrid(addr.cabinetType, addr.cabinetId, addr.gridId) then
      CollectionRoomLogic.DestroyPickupActor(addr.cabinetType, addr.cabinetId, addr.gridId)
      getField().currFocusGridAddr = nil
    end
  else
    addr = getField().targetFocusGridAddr
    if addr and not Server.CollectionRoomServer:GetCabinetItemByGrid(addr.cabinetType, addr.cabinetId, addr.gridId) then
      CollectionRoomLogic.DestroyPickupActor(addr.cabinetType, addr.cabinetId, addr.gridId)
      getField().targetFocusGridAddr = nil
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 488-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:DestroyPickupActor]
CollectionRoomSceneLogic.DestroyPickupActor = function(cabinetType, cabinetId, cabinetGridId)
  if CollectionRoomLogic.IsLimitedGrid(cabinetType, cabinetGridId) then
    return
  end
  loginfo("CollectionRoomLogic.DestroyPickupActor", cabinetType, cabinetId, cabinetGridId)
  UCollectionRoomPickupActorManager.Get(GetWorld()):RemoveCollectionItem(cabinetType, cabinetId, cabinetGridId)
  if cabinetType == EShowCabinetType.Special then
    CollectionRoomLogic.RefreshSpecialCabinetState(cabinetGridId, true)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 499-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:GetPickupActor]
CollectionRoomSceneLogic.GetPickupActor = function(cabinetType, cabinetId, cabinetGridId)
  return UCollectionRoomPickupActorManager.Get(GetWorld()):GetPickupActor(cabinetType, cabinetId, cabinetGridId)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 503-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_CheckSpawnTempPickupActor]
CollectionRoomSceneLogic.CheckSpawnTempPickupActor = function(cabinetType, cabinetId, gridId)
  if cabinetType == EShowCabinetType.Display then
    local addr = getField().currFocusGridAddr
    if addr and addr.cabinetType == cabinetType and addr.cabinetId == cabinetId and addr.gridId == gridId and CollectionRoomLogic.IsVirtualGrid(cabinetType, gridId) then
      local config = CollectionRoomLogic.GetDisplayOrSpecialGridConfig(cabinetType, gridId)
      if config and config.ItemID ~= 0 then
        CollectionRoomLogic.SpawnPickupActor(cabinetType, cabinetId, gridId, tonumber(config.ItemID))
      end
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 517-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:OnCabinetGridLevelUp]
CollectionRoomSceneLogic.OnCabinetGridLevelUp = function(cabinetType, cabinetId, gridId)
  loginfo("CollectionRoomLogic.OnCabinetGridLevelUp", cabinetType, cabinetId, gridId)
  if cabinetType == EShowCabinetType.Display then
    CollectionRoomLogic.UpdateDisplayCabinetGridLevelCache(gridId, nil)
    CollectionRoomLogic.StartDisplayCabinetLevelUp(gridId)
    local pickupActor = CollectionRoomLogic.GetPickupActor(cabinetType, cabinetId, gridId)
    CollectionRoomLogic._TrySetFakeLightMaterialForPickupActor(pickupActor)
  elseif cabinetType == EShowCabinetType.Special then
    local level = Server.CollectionRoomServer:GetCabinetGridLevel(cabinetType, cabinetId, gridId)
    CollectionRoomLogic.PlaySpecialCabinetAnim(gridId, level, true)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 530-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:GetPlaceActorByCabinetAndGrid]
CollectionRoomSceneLogic.GetPlaceActorByCabinetAndGrid = function(cabinetType, cabinetId, cabinetGridId)
  local CollectionRoomPickupActorManager = UCollectionRoomPickupActorManager.Get(GetWorld())
  if CollectionRoomPickupActorManager.GetPlaceActorByCabinetAndGrid then
    return CollectionRoomPickupActorManager:GetPlaceActorByCabinetAndGrid(cabinetType, cabinetId, cabinetGridId)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 537-556.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SetViewTargetToNamedCamera]
CollectionRoomSceneLogic.SetViewTargetToNamedCamera = function(cameraName, bEnableRepeat, bImmediatelyFlag)
  loginfo("CollectionRoomLogic.SetViewTargetToNamedCamera", cameraName, bEnableRepeat, bImmediatelyFlag)
  if cameraName == nil then
    return false
  end
  bEnableRepeat = setdefault(bEnableRepeat, false)
  bImmediatelyFlag = setdefault(bImmediatelyFlag, true)
  local currentDisplayType = CollectionRoomLogic.CallCtrlFunction("GetDisplayType")
  if currentDisplayType ~= nil and currentDisplayType ~= "None" and currentDisplayType ~= cameraName then
    for _, group in ipairs(CollectionRoomConfig.NotImmediatelyCameraGroups) do
      if group[currentDisplayType] and group[cameraName] then
        bImmediatelyFlag = false
        break
      end
    end
  end
  CollectionRoomLogic.CallCtrlFunction("SetDisplayType", cameraName, bEnableRepeat, bImmediatelyFlag)
  CollectionRoomConfig.Events.evtOnCameraMove:Invoke(cameraName)
  return bImmediatelyFlag
end

-- Original source @CollectionRoomSceneLogic.lua, lines 558-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SceneOnCollectionRoomCabinetGridChange]
CollectionRoomSceneLogic.SceneOnCollectionRoomCabinetGridChange = function(cabinetGridDiffType, cabinetType, cabinetId, gridId, bFraming)
  loginfo("CollectionRoomLogic._SceneOnCollectionRoomCabinetGridChange", cabinetGridDiffType, cabinetType, cabinetId, gridId, bFraming)

  local function handleFunc()
    if cabinetGridDiffType == ECabinetGridDiffType.Add then
      CollectionRoomLogic.SpawnPickupActor(cabinetType, cabinetId, gridId)
      if cabinetType == EShowCabinetType.Display and not CollectionRoomLogic.IsLimitedGrid(cabinetType, gridId) then
        CollectionRoomLogic._ModifyDisplayCabinetBracketTexture(function()
          CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetBracketTexture", gridId, {
            -1,
            -1,
            1
          })
        end)
      end
    elseif cabinetGridDiffType == ECabinetGridDiffType.Remove then
      CollectionRoomLogic.DestroyPickupActor(cabinetType, cabinetId, gridId)
      CollectionRoomLogic._CheckSpawnTempPickupActor(cabinetType, cabinetId, gridId)
      if cabinetType == EShowCabinetType.Display and not CollectionRoomLogic.IsLimitedGrid(cabinetType, gridId) then
        CollectionRoomLogic._ModifyDisplayCabinetBracketTexture(function()
          CollectionRoomLogic.CallCtrlFunction("WriteToDisplayCabinetBracketTexture", gridId, {
            -1,
            -1,
            0
          })
        end)
      end
    elseif cabinetGridDiffType == ECabinetGridDiffType.LevelUp then
      CollectionRoomLogic.OnCabinetGridLevelUp(cabinetType, cabinetId, gridId)
    elseif cabinetGridDiffType == ECabinetGridDiffType.LockState then
      if cabinetType == EShowCabinetType.Special then
        CollectionRoomLogic._SetSpecialCabinet(true)
      elseif cabinetType == EShowCabinetType.WeaponRack then
        CollectionRoomLogic.CheckHideBlockWall()
        if ItemOperaTool.bIsInCollectionRoom then
          CollectionRoomLogic._CheckShow_1SceneUnLockPopUI()
        else
          Facade.ConfigManager:SetUserBoolean(CollectionRoomConfig.UserValueName.Play_1SceneAnim, true)
        end
      end
    end
  end

  if bFraming then
    Facade.LuaFramingManager:RegisterFrameTask(handleFunc)
  else
    handleFunc()
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 603-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_ModifyDisplayCabinetTexture]
CollectionRoomSceneLogic.ModifyDisplayCabinetTexture = function(modifyFuc)
  if type(modifyFuc) ~= "function" then
    return
  end
  CollectionRoomLogic.CallCtrlFunction("LockTextureBulkData")
  trycall(modifyFuc)
  CollectionRoomLogic.CallCtrlFunction("UnLockTextureBulkData")
end

-- Original source @CollectionRoomSceneLogic.lua, lines 612-619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_ModifyDisplayCabinetBracketTexture]
CollectionRoomSceneLogic.ModifyDisplayCabinetBracketTexture = function(modifyFuc)
  if type(modifyFuc) ~= "function" then
    return
  end
  CollectionRoomLogic.CallCtrlFunction("LockBracketTextureBulkData")
  trycall(modifyFuc)
  CollectionRoomLogic.CallCtrlFunction("UnLockBracketTextureBulkData")
end

-- Original source @CollectionRoomSceneLogic.lua, lines 621-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:ResetAllPickupActors]
CollectionRoomSceneLogic.ResetAllPickupActors = function(oldFloor, newFloor)
  loginfo("CollectionRoomLogic.ResetAllPickupActors", oldFloor, newFloor)
  Module.Looting:TemporarilyForbidPickup(1)
  local invMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
  if isvalid(invMgr) then
    invMgr:ClearInventoryExceptForCR()
  end
  local character = Facade.GameFlowManager:GetCharacter()
  if isvalid(character) then
    character:SendFSMTransitionEvent(EGPFSMTransitionEvent.EGPFSMTransitionEvent_EndHighValueItemInspect, true, false)
  end
  UCollectionRoomPickupActorManager.Get(GetWorld()):RemoveAllAdapterPickups()
  local CollectionRoomPickupActorManager = UCollectionRoomPickupActorManager.Get(GetWorld())
  local needResetParamArray = {}
  for floor, cabinetTypeList in pairs(CollectionRoomConfig.Floor2CabinetType) do
    if oldFloor == nil or floor == oldFloor then
      for _, cabinetType in pairs(cabinetTypeList) do
        for _, cabinetData in pairs(Server.CollectionRoomServer.idToCabinetDataMap[cabinetType]) do
          for _, cabinetGridData in pairs(cabinetData.grids) do
            if cabinetGridData.item and cabinetGridData.item.id ~= 0 and CollectionRoomPickupActorManager:IsPickupActorsNeedReset(cabinetType, cabinetData.id, cabinetGridData.id) then
              table.insert(needResetParamArray, {
                cabinetType,
                cabinetData.id,
                cabinetGridData.id
              })
            end
          end
        end
      end
    end
  end
  if 0 < #needResetParamArray and newFloor ~= nil then
    Module.CommonTips:ShowSimpleTip(string.format(CollectionRoomConfig.Loc.PlayerSwitchFloorTip, newFloor))
  end
  for _, needResetParam in pairs(needResetParamArray) do
    Facade.LuaFramingManager:RegisterFrameTask(function()
      UCollectionRoomPickupActorManager.Get(GetWorld()):ResetPickupActor(needResetParam[1], needResetParam[2], needResetParam[3], false)
    end)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 660-691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SpawnLimitedPickupActor]
CollectionRoomSceneLogic.SpawnLimitedPickupActor = function(cabinetType, gridId)
  loginfo("CollectionRoomLogic.SpawnLimitedPickupActor", cabinetType, gridId)
  local spawnPoint = UGPQuestUtils.GetActorByName(GetWorld(), "ItemSpawnPointNew")
  if spawnPoint then
    local cabinetItem = Server.CollectionRoomServer:GetCabinetItemByGrid(cabinetType, 1, gridId)
    if cabinetItem then
      local pickupActor = getField().limitedPickupActor
      if isvalid(pickupActor) then
        if cabinetItem.id == tonumber(pickupActor.InventoryIdName) then
          pickupActor:SetActorHiddenInGame(false)
          return
        end
        pickupActor:K2_DestroyActor()
        getField().limitedPickupActor = nil
      end
      local loc = UCollectionRoomLimitedCollectionWrap.GetLocationByItemID(ULuautils.GetUInt64String(cabinetItem.id))
      pickupActor = APickupManager.SpawnPickupActorForLua(GetWorld(), tostring(cabinetItem.id), cabinetItem.gid, FVector.ZeroVector, FRotator.ZeroRotator, true)
      if isvalid(pickupActor) then
        pickupActor.bIsSeasonLimited = true
        loc = spawnPoint:K2_GetActorLocation() + loc
        pickupActor:K2_SetActorLocation(loc, false, HitResult, false)
        local rotatePoint = UGPQuestUtils.GetActorByName(GetWorld(), "ItemRotatePoint")
        if rotatePoint then
          rotatePoint:K2_SetActorLocation(loc, false, HitResult, false)
          pickupActor:K2_AttachToActor(rotatePoint, "None", EAttachmentRule.KeepRelative, EAttachmentRule.KeepRelative, EAttachmentRule.KeepRelative, false)
          pickupActor:K2_SetActorRelativeLocation(FVector.ZeroVector, false, HitResult, false)
        end
        getField().limitedPickupActor = pickupActor
      end
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 693-719.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SpawnLimitedPickupActorAlwaysVisible]
CollectionRoomSceneLogic.SpawnLimitedPickupActorAlwaysVisible = function(gridId, itemID)
  loginfo("CollectionRoomLogic.SpawnLimitedPickupActorAlwaysVisible", gridId, itemID)
  local spawnPoint = UGPQuestUtils.GetActorByName(GetWorld(), "ItemSpawnPointNew")
  if spawnPoint then
    local pickupActor = getField().limitedPickupActor
    if isvalid(pickupActor) then
      pickupActor:K2_DestroyActor()
      getField().limitedPickupActor = nil
    end
    local UDFMItemSubsystem = import("DFMItemSubsystem")
    local gid = UDFMItemSubsystem.Get(GetWorld()):GenGid()
    local loc = UCollectionRoomLimitedCollectionWrap.GetLocationByItemID(ULuautils.GetUInt64String(itemID))
    pickupActor = APickupManager.SpawnPickupActorForLua(GetWorld(), tostring(itemID), gid, FVector.ZeroVector, FRotator.ZeroRotator, true)
    if isvalid(pickupActor) then
      pickupActor.bIsSeasonLimited = true
      loc = spawnPoint:K2_GetActorLocation() + loc
      pickupActor:K2_SetActorLocation(loc, false, HitResult, false)
      local rotatePoint = UGPQuestUtils.GetActorByName(GetWorld(), "ItemRotatePoint")
      if rotatePoint then
        rotatePoint:K2_SetActorLocation(loc, false, HitResult, false)
        pickupActor:K2_AttachToActor(rotatePoint, "None", EAttachmentRule.KeepRelative, EAttachmentRule.KeepRelative, EAttachmentRule.KeepRelative, false)
        pickupActor:K2_SetActorRelativeLocation(FVector.ZeroVector, false, HitResult, false)
      end
      getField().limitedPickupActor = pickupActor
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 721-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:ShowOrHideLimitedPickupActor]
CollectionRoomSceneLogic.ShowOrHideLimitedPickupActor = function(bShow)
  loginfo("CollectionRoomLogic.ShowOrHideLimitedPickupActor", bShow)
  local pickupActor = getField().limitedPickupActor
  if isvalid(pickupActor) then
    pickupActor:SetActorHiddenInGame(not bShow)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 729-736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:DestroyLimitedPickupActor]
CollectionRoomSceneLogic.DestroyLimitedPickupActor = function()
  loginfo("CollectionRoomLogic.DestroyLimitedPickupActor")
  local pickupActor = getField().limitedPickupActor
  if isvalid(pickupActor) then
    pickupActor:K2_DestroyActor()
  end
  getField().limitedPickupActor = nil
end

-- Original source @CollectionRoomSceneLogic.lua, lines 738-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SpawnLimitedPickupActorByItemId]
CollectionRoomSceneLogic.SpawnLimitedPickupActorByItemId = function(itemID)
  loginfo("CollectionRoomLogic.SpawnLimitedPickupActorById", itemID)
  local spawnPoint = UGPQuestUtils.GetActorByName(GetWorld(), "ItemSpawnPointNew")
  if not spawnPoint then
    return
  end
  local pickupActor = getField().limitedPickupActor
  if isvalid(pickupActor) then
    if itemID == tonumber(pickupActor.InventoryIdName) then
      pickupActor:SetActorHiddenInGame(false)
      return
    end
    pickupActor:K2_DestroyActor()
    getField().limitedPickupActor = nil
  end
  local loc = UCollectionRoomLimitedCollectionWrap.GetLocationByItemID(ULuautils.GetUInt64String(itemID))
  pickupActor = APickupManager.SpawnPickupActorForLua(GetWorld(), tostring(itemID), 0, FVector.ZeroVector, FRotator.ZeroRotator, true)
  if isvalid(pickupActor) then
    pickupActor.bIsSeasonLimited = true
    loc = spawnPoint:K2_GetActorLocation() + loc
    pickupActor:K2_SetActorLocation(loc, false, HitResult, false)
    local rotatePoint = UGPQuestUtils.GetActorByName(GetWorld(), "ItemRotatePoint")
    if rotatePoint then
      rotatePoint:K2_SetActorLocation(loc, false, HitResult, false)
      pickupActor:K2_AttachToActor(rotatePoint, "None", EAttachmentRule.KeepRelative, EAttachmentRule.KeepRelative, EAttachmentRule.KeepRelative, false)
      pickupActor:K2_SetActorRelativeLocation(FVector.ZeroVector, false, HitResult, false)
    end
    getField().limitedPickupActor = pickupActor
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 777-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SpawnFallbackPickupActor]
CollectionRoomSceneLogic.SpawnFallbackPickupActor = function(itemID, gridId)
  loginfo("CollectionRoomLogic.SpawnFallbackPickupActor", itemID, gridId)
  local spawnPoint = UGPQuestUtils.GetActorByName(GetWorld(), "ItemSpawnPointNew")
  if not spawnPoint then
    return
  end
  CollectionRoomLogic.DestroyFallbackPickupActor()
  local pickupActor = APickupManager.SpawnPickupActorForLua(GetWorld(), tostring(itemID), 0, FVector.ZeroVector, FRotator.ZeroRotator, false)
  if isvalid(pickupActor) then
    pickupActor.ShowCabinetType = UE.EShowCabinetType.Display
    local loc = spawnPoint:K2_GetActorLocation()
    pickupActor:K2_SetActorLocation(loc, false, HitResult, false)
    local placeRotationTable = Facade.TableManager:GetTable("CollectionRoomPlaceRotation")
    if placeRotationTable then
      for _, row in pairs(placeRotationTable) do
        if row.GridId == gridId then
          local rot = row.RelativeRotator
          pickupActor:K2_SetActorRotation(FRotator(rot.Pitch, rot.Yaw - 90, rot.Roll), false)
          break
        end
      end
    end
    getField().fallbackPickupActor = pickupActor
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 809-814.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:ShowOrHideFallbackPickupActor]
CollectionRoomSceneLogic.ShowOrHideFallbackPickupActor = function(bShow)
  local pickupActor = getField().fallbackPickupActor
  if isvalid(pickupActor) then
    pickupActor:SetActorHiddenInGame(not bShow)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 817-841.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:DestroyFallbackPickupActor]
CollectionRoomSceneLogic.DestroyFallbackPickupActor = function()
  loginfo("CollectionRoomLogic.DestroyFallbackPickupActor")
  local pickupActor = getField().fallbackPickupActor
  if isvalid(pickupActor) then
    pickupActor:K2_DestroyActor()
  end
  getField().fallbackPickupActor = nil
  local libraryCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.CollectionLibrary)
  if isvalid(libraryCtrl) and libraryCtrl.CameraCtrlComponent then
    libraryCtrl.CameraCtrlComponent:SetComponentTickEnabled(true)
  end
  if getField().fallbackBgPlaneOriginalScale then
    local bgPlaneActors
    bgPlaneActors = UGameplayStatics.GetAllActorsWithTag(GetWorld(), "CollectionRoomLimitedItemBg", bgPlaneActors)
    if bgPlaneActors and bgPlaneActors:Num() > 0 then
      local bgPlane = bgPlaneActors:Get(0)
      if isvalid(bgPlane) then
        bgPlane:SetActorScale3D(getField().fallbackBgPlaneOriginalScale)
      end
    end
    getField().fallbackBgPlaneOriginalScale = nil
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 845-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:FocusOnFallbackPickupActor]
CollectionRoomSceneLogic.FocusOnFallbackPickupActor = function(cabinetType, gridId)
  loginfo("CollectionRoomLogic.FocusOnFallbackPickupActor", cabinetType, gridId)
  local pickupActor = getField().fallbackPickupActor
  if not isvalid(pickupActor) then
    logwarning("CollectionRoomLogic.FocusOnFallbackPickupActor fallbackPickupActor is invalid")
    return
  end
  local config = CollectionRoomLogic.GetDisplayOrSpecialGridConfig(cabinetType, gridId)
  if not config then
    logwarning(string.format("CollectionRoomLogic.FocusOnFallbackPickupActor fail to get config for cabinetType=%d gridId=%d", cabinetType, gridId or 0))
    return
  end
  local cameraActor, cameraActors
  cameraActors = UGameplayStatics.GetAllActorsWithTag(GetWorld(), "NoPakCRCamera", cameraActors)
  if cameraActors and 0 < cameraActors:Num() then
    cameraActor = cameraActors:Get(0)
  end
  if not isvalid(cameraActor) then
    logwarning("CollectionRoomLogic.FocusOnFallbackPickupActor cannot find camera with tag NoPakCRCamera")
    return
  end
  local libraryCtrl = Facade.HallSceneManager:GetSceneCtrlBySubStage(ESubStage.CollectionLibrary)
  if isvalid(libraryCtrl) and libraryCtrl.CameraCtrlComponent then
    libraryCtrl.CameraCtrlComponent:SetComponentTickEnabled(false)
  end
  Timer.DelayCall(0, function()
    local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
    if isvalid(localCtrl) and isvalid(cameraActor) then
      localCtrl:GPSetViewTargetWithBlend(cameraActor, false, true, 0, EViewTargetBlendFunction.VTBlend_Linear, 0, false)
    end
  end)
  local focusLocation
  local cameraDistance = defaultCameraDistance
  local min = FVector.ZeroVector
  local max = FVector.ZeroVector
  local bGet = false
  bGet, min, max = pickupActor:GetLocalBounds(min, max)
  if bGet then
    local center = (min + max) / 2
    local actorLoc = pickupActor:K2_GetActorLocation()
    local worldCenter = UKismetMathLibrary.TransformLocation(pickupActor:GetTransform(), center)
    local offset = worldCenter - actorLoc
    pickupActor:K2_SetActorLocation(actorLoc - offset, false, HitResult, false)
    focusLocation = actorLoc
    local size = max - min
    size = math.max(math.max(math.abs(size.X), math.abs(size.Y)), math.abs(size.Z))
    cameraDistance = 4 * size * 2 ^ (-size / 100)
  else
    focusLocation = pickupActor:K2_GetActorLocation()
  end
  local globalDistanceRatio = 3.0
  local itemDistanceRatio = config.CameraDistanceRatio
  if itemDistanceRatio <= 0 then
    itemDistanceRatio = 1
  end
  cameraDistance = cameraDistance * globalDistanceRatio * itemDistanceRatio
  local biasDirection = FVector(1.1, 25.0, 0.0)
  local relativeDirection = biasDirection:GetSafeNormal(1.0E-6)
  local forwardVector = UKismetMathLibrary.GetForwardVector(cameraActor:GetActorRotation())
  forwardVector.X = -forwardVector.X
  forwardVector.Y = -forwardVector.Y
  forwardVector.Z = -forwardVector.Z
  local rightVector = UKismetMathLibrary.GetRightVector(cameraActor:GetActorRotation())
  local upVector = UKismetMathLibrary.GetUpVector(cameraActor:GetActorRotation())
  local relativePosition = (rightVector * relativeDirection.X + forwardVector * relativeDirection.Y + upVector * relativeDirection.Z) * cameraDistance
  local cameraActorNewLocation = focusLocation + relativePosition
  cameraActor:K2_SetActorLocation(cameraActorNewLocation, false, HitResult, false)
  local bgPlaneActors
  bgPlaneActors = UGameplayStatics.GetAllActorsWithTag(GetWorld(), "CollectionRoomLimitedItemBg", bgPlaneActors)
  if bgPlaneActors and bgPlaneActors:Num() > 0 then
    local bgPlane = bgPlaneActors:Get(0)
    if isvalid(bgPlane) then
      if not getField().fallbackBgPlaneOriginalScale then
        getField().fallbackBgPlaneOriginalScale = bgPlane:GetActorScale3D()
      end
      local scaleFactor = cameraDistance / defaultCameraDistance
      if scaleFactor < 1 then
        scaleFactor = 1
      end
      local originalScale = getField().fallbackBgPlaneOriginalScale
      bgPlane:SetActorScale3D(FVector(originalScale.X * scaleFactor, originalScale.Y * scaleFactor, originalScale.Z * scaleFactor))
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 961-991.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:FocusOnDisplaySpecialCabinetGrid]
CollectionRoomSceneLogic.FocusOnDisplaySpecialCabinetGrid = function(cabinetType, gridId, bHideVirtual)
  loginfo("CollectionRoomLogic.FocusOnDisplaySpecialCabinetGrid", cabinetType, gridId)
  local currFocusGridAddr = getField().currFocusGridAddr
  if currFocusGridAddr and currFocusGridAddr.cabinetType == cabinetType and currFocusGridAddr.gridId == gridId then
    loginfo(string.format("CollectionRoomDisplaySpecialCabinetPanel:FocusOnDisplaySpecialCabinetGrid don't repeating set cabinetType=%d grid=%d", cabinetType, gridId or 0))
    return
  end
  local config = CollectionRoomLogic.GetDisplayOrSpecialGridConfig(cabinetType, gridId)
  if not config then
    logerror(string.format("CollectionRoomDisplaySpecialCabinetPanel:FocusOnDisplaySpecialCabinetGrid fail to get config for cabinetType=%d grid=%d", cabinetType, gridId or 0))
    return
  end
  local cameraId = config.CameraID ~= 0 and config.CameraID or 2
  getField().displayCabinetCameraId = cameraId
  local cameraDisplayType = CollectionRoomConfig.CameraConfig.CabinetFocus[EShowCabinetType.Display][1][cameraId]
  local cameraActor = CollectionRoomLogic.CallCtrlFunction("GetCameraActorByDisplayType", cameraDisplayType)
  if not isvalid(cameraActor) then
    logerror(string.format("CollectionRoomDisplaySpecialCabinetPanel:FocusOnDisplaySpecialCabinetGrid fail to get CameraActor for DisplayType=%s", cameraDisplayType))
    return
  end
  CollectionRoomLogic.DestroyTempPickupActor(false)
  getField().targetFocusGridAddr = {
    cabinetType = cabinetType,
    cabinetId = 1,
    gridId = gridId
  }
  if CollectionRoomLogic.IsVirtualGrid(cabinetType, gridId) then
    local pickupActor = CollectionRoomLogic.SpawnPickupActor(cabinetType, 1, gridId, tonumber(config.ItemID))
    if isvalid(pickupActor) and bHideVirtual then
      pickupActor:SetActorHiddenInGame(true)
    end
    return
  end
  CollectionRoomLogic._FocusOnDisplaySpecialCabinetPickupActor(cabinetType, gridId)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1023-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_TrySetFakeLightMaterialForPickupActor]
CollectionRoomSceneLogic.TrySetFakeLightMaterialForPickupActor = function(pickupActor)
  if isvalid(pickupActor) and pickupActor.ShowCabinetType == UE.EShowCabinetType.Display then
    local placeActor = pickupActor:GetAttachParentActor()
    if isvalid(placeActor) then
      local gridData = Server.CollectionRoomServer:GetGridData(placeActor.CabinetType, placeActor.CabinetId, placeActor.GridId)
      if gridData.item and gridData.level and gridData.level >= 2 then
        CollectionRoomLogic._SetFakeLightMaterialForPickupActor(pickupActor)
      end
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1035-1137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_FocusOnDisplaySpecialCabinetPickupActor]
CollectionRoomSceneLogic.FocusOnDisplaySpecialCabinetPickupActor = function(cabinetType, gridId)
  loginfo("CollectionRoomLogic._FocusOnDisplaySpecialCabinetPickupActor", cabinetType, gridId)
  local pickupActor
  if cabinetType == EShowCabinetType.Display then
    pickupActor = CollectionRoomLogic.GetPickupActor(cabinetType, 1, gridId)
    if not isvalid(pickupActor) then
      return
    end
  end
  local config = CollectionRoomLogic.GetDisplayOrSpecialGridConfig(cabinetType, gridId)
  if not config then
    logerror(string.format("CollectionRoomLogic._FocusOnDisplaySpecialCabinetPickupActor fail to get config for cabinetType=%d gridId=%d", cabinetType, gridId or 0))
    return
  end
  local cameraId = 0 < config.CameraID and config.CameraID or 1
  local cameraDisplayType
  if cabinetType == EShowCabinetType.Special then
    cameraDisplayType = CollectionRoomConfig.CameraConfig.CabinetFocus[EShowCabinetType.Special][1][cameraId]
  elseif cabinetType == EShowCabinetType.Display then
    cameraDisplayType = CollectionRoomConfig.CameraConfig.CabinetFocus[EShowCabinetType.Display][1][cameraId]
  end
  local cameraActor = CollectionRoomLogic.CallCtrlFunction("GetCameraActorByDisplayType", cameraDisplayType)
  if not isvalid(cameraActor) then
    logerror(string.format("CollectionRoomLogic._FocusOnDisplaySpecialCabinetPickupActor fail to get CameraActor for DisplayType=%s", cameraDisplayType))
    return
  end
  local focusLocation
  local cameraDistance = defaultCameraDistance
  local globalDistanceRatio
  if cabinetType == EShowCabinetType.Display then
    globalDistanceRatio = CollectionRoomLogic.GetCtrlProperty("DisplayCabinetGlobalCameraDistanceRatio")
    local min = FVector.ZeroVector
    local max = FVector.ZeroVector
    local bGet = false
    bGet, min, max = pickupActor:GetLocalBounds(min, max)
    local bUseCalculatedDistance = true
    if CollectionRoomConfig.bUseCameraTypeOrDistanceRatio and 0 < config.CameraType then
      local distanceArray = CollectionRoomLogic.GetCtrlProperty("DisplayCabinetCameraDistanceArray")
      if distanceArray and distanceArray[config.CameraType] then
        cameraDistance = distanceArray[config.CameraType]
        bUseCalculatedDistance = false
      end
    end
    if bGet then
      local center = (min + max) / 2
      focusLocation = UKismetMathLibrary.TransformLocation(pickupActor:GetTransform(), center)
      if bUseCalculatedDistance then
        local size = max - min
        size = math.max(math.max(math.abs(size.X), math.abs(size.Y)), math.abs(size.Z))
        cameraDistance = 4 * size * 2 ^ (-size / 100)
      end
    else
      logwarning(string.format("CollectionRoomLogic._FocusOnDisplaySpecialCabinetPickupActor fail to get meshComponent for cabinetType=%d gridId=%d, focus PlaceActor", cabinetType, gridId or 0))
      local placeActor = CollectionRoomLogic.GetPlaceActorByCabinetAndGrid(cabinetType, 1, gridId)
      if not isvalid(placeActor) then
        logerror(string.format("CollectionRoomLogic._FocusOnDisplaySpecialCabinetPickupActor fail to get PlaceActor for cabinetType=%d gridId=%d", cabinetType, gridId or 0))
        return
      end
      focusLocation = placeActor:GetActorLocation()
    end
  elseif cabinetType == EShowCabinetType.Special then
    globalDistanceRatio = CollectionRoomLogic.GetCtrlProperty("SpecialCabinetGlobalCameraDistanceRatio")
    local configDistance = CollectionRoomLogic.GetCtrlProperty("SpecialCabinetCameraDistance")
    if 0 < configDistance then
      cameraDistance = configDistance
    end
    focusLocation = CollectionRoomLogic.CallSpecialCabinetFunction(gridId, "GetCameraFocusLocation")
  end
  if globalDistanceRatio <= 0 then
    globalDistanceRatio = 1
  end
  local itemDistanceRatio = config.CameraDistanceRatio
  if itemDistanceRatio <= 0 then
    itemDistanceRatio = 1
  end
  cameraDistance = cameraDistance * globalDistanceRatio * itemDistanceRatio
  local biasDirection
  if cabinetType == EShowCabinetType.Display then
    biasDirection = CollectionRoomLogic.GetCtrlProperty("DisplayCabinetCameraBiasDirection")
  elseif cabinetType == EShowCabinetType.Special then
    biasDirection = CollectionRoomLogic.GetCtrlProperty("SpecialCabinetCameraBiasDirection")
  end
  if not biasDirection or biasDirection:IsNearlyZero(1.0E-6) then
    logwarning(string.format("CollectionRoomLogic._FocusOnDisplaySpecialCabinetPickupActor fail to get CameraBiasDirection for cabinetType=%d gridId=%d, use default one", cabinetType, gridId or 0))
    biasDirection = FVector(50, 300, 0)
  end
  local relativeDirection = biasDirection:GetSafeNormal(1.0E-6)
  local forwardVector = UKismetMathLibrary.GetForwardVector(cameraActor:GetActorRotation())
  forwardVector.X = -forwardVector.X
  forwardVector.Y = -forwardVector.Y
  forwardVector.Z = -forwardVector.Z
  local rightVector = UKismetMathLibrary.GetRightVector(cameraActor:GetActorRotation())
  local upVector = UKismetMathLibrary.GetUpVector(cameraActor:GetActorRotation())
  local relativePosition = (rightVector * relativeDirection.X + forwardVector * relativeDirection.Y + upVector * relativeDirection.Z) * cameraDistance
  local cameraActorNewLocation = focusLocation + relativePosition
  cameraActor:K2_SetActorLocation(cameraActorNewLocation, false, HitResult, false)
  CollectionRoomLogic.SetViewTargetToNamedCamera(cameraDisplayType, true)
  CollectionRoomLogic.DestroyTempPickupActor(true)
  getField().currFocusGridAddr = getField().targetFocusGridAddr
  getField().targetFocusGridAddr = nil
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1139-1164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SetFakeLightMaterialForPickupActor]
CollectionRoomSceneLogic.SetFakeLightMaterialForPickupActor = function(pickupActor)
  if not isvalid(pickupActor) then
    return
  end
  local component = pickupActor:GetComponentByClass(UPickupStaticMeshComponent)
  if not isvalid(component) then
    component = pickupActor:GetComponentByClass(USkeletalMeshComponent)
  end
  if not isvalid(component) then
    return
  end
  local materials = component:GetMaterials()
  for index, material in ipairs(materials) do
    local UMaterialInstanceDynamic = import("MaterialInstanceDynamic")
    local dynamicMaterial
    if issubclass(LAI.GetObjectClass(material), UMaterialInstanceDynamic) then
      dynamicMaterial = material
    else
      dynamicMaterial = UKismetMaterialLibrary.CreateDynamicMaterialInstance(self, material, "None")
      component:SetMaterial(index - 1, dynamicMaterial)
    end
    if isvalid(dynamicMaterial) then
      dynamicMaterial:SetScalarParameterValue("FakeLightSwitch", 1)
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1166-1204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SetVirtualMaterialForPickupActor]
CollectionRoomSceneLogic.SetVirtualMaterialForPickupActor = function(pickupActor)
  if not isvalid(pickupActor) then
    return
  end
  local virtualMaterial = CollectionRoomLogic.CallCtrlFunction("GetPickupVirtualMaterial")
  if virtualMaterial then
    local function func(component, material, index)
      if isvalid(material) and isvalid(material.MaterialInterface) then
        local dynamicMaterial = UKismetMaterialLibrary.CreateDynamicMaterialInstance(self, virtualMaterial, "None")
        
        if isvalid(dynamicMaterial) then
          local baseColorMap = ULuaExtension.GetTextureParameterValue("BaseColorMap", material.MaterialInterface)
          dynamicMaterial:SetTextureParameterValue("BaseColorMap", baseColorMap)
          local NRMMap = ULuaExtension.GetTextureParameterValue("NRMMap", material.MaterialInterface)
          dynamicMaterial:SetTextureParameterValue("NRMMap", NRMMap)
          component:SetMaterial(index - 1, dynamicMaterial)
        end
      end
    end
    
    local staticMeshComponent = pickupActor:GetComponentByClass(UPickupStaticMeshComponent)
    if isvalid(staticMeshComponent) then
      local staticMesh = staticMeshComponent:GetStaticMesh()
      if isvalid(staticMesh) then
        for index, staticMaterial in ipairs(staticMesh.StaticMaterials) do
          func(staticMeshComponent, staticMaterial, index)
        end
      end
    else
      local skeletalMeshComponent = pickupActor:GetComponentByClass(USkeletalMeshComponent)
      if isvalid(skeletalMeshComponent) then
        local skeletalMesh = skeletalMeshComponent.SkeletalMesh
        if isvalid(skeletalMesh) then
          for index, skeletalMaterial in ipairs(skeletalMesh.Materials) do
            func(skeletalMeshComponent, skeletalMaterial, index)
          end
        end
      end
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1206-1212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:LeaveFocusMode]
CollectionRoomSceneLogic.LeaveFocusMode = function()
  loginfo("CollectionRoomLogic.LeaveFocusMode")
  CollectionRoomLogic.DestroyTempPickupActor(true)
  CollectionRoomLogic.DestroyTempPickupActor(false)
  getField().currFocusGridAddr = nil
  getField().targetFocusGridAddr = nil
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1244-1248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_OnPickupPutBackOrDown]
CollectionRoomSceneLogic.OnPickupPutBackOrDown = function(bPutBack, cabinetType, cabinetId, gridId, itemGid)
  if cabinetType == EShowCabinetType.Special then
    CollectionRoomLogic.RefreshSpecialCabinetState(gridId, not bPutBack)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1250-1261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:UpdateDisplayCabinetGridLevelCache]
CollectionRoomSceneLogic.UpdateDisplayCabinetGridLevelCache = function(inGridId, inLevel)
  loginfo("CollectionRoomLogic.UpdateDisplayCabinetGridLevelCache", inGridId, inLevel)
  if getField().displayGridIdToLevel[inGridId] == inLevel then
    return
  end
  getField().displayGridIdToLevel[inGridId] = inLevel
  local array = {}
  for gridId, level in pairs(getField().displayGridIdToLevel) do
    table.insert(array, string.format("%d:%d", gridId, level))
  end
  Facade.ConfigManager:SetUserString("DisplayCabinetLevels", table.concat(array, ","))
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1265-1270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SetSpecialCabinetLevel]
CollectionRoomSceneLogic.SetSpecialCabinetLevel = function(gridId, level)
  loginfo("CollectionRoomLogic.SetSpecialCabinetLevel", gridId, level)
  local funcName = string.format("Lv%d_Final", math.max(level + 1, 0))
  CollectionRoomLogic.RefreshSpecialCabinetState(gridId)
  CollectionRoomLogic.CallSpecialCabinetFunction(gridId, funcName)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1272-1280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:PlayAllSpecialCabinetAnim]
CollectionRoomSceneLogic.PlayAllSpecialCabinetAnim = function()
  loginfo("CollectionRoomLogic.PlayAllSpecialCabinetAnim")
  local grids = Server.CollectionRoomServer:GetGridDataMap(EShowCabinetType.Special)
  if grids then
    for _, cabinetGridData in pairs(grids) do
      CollectionRoomLogic.PlaySpecialCabinetAnim(cabinetGridData.id, cabinetGridData.level)
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1282-1295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:PlaySpecialCabinetAnim]
CollectionRoomSceneLogic.PlaySpecialCabinetAnim = function(gridId, level, bLevelUp)
  loginfo("CollectionRoomLogic.PlaySpecialCabinetAnim", gridId, level, bLevelUp)
  bLevelUp = setdefault(bLevelUp, false)
  level = setdefault(level, 0)
  local funcName
  if bLevelUp then
    funcName = string.format("Lv%d-%d", level, level + 1)
    CollectionRoomLogic.PlaySpecialCabinetLevelUpAudio(gridId, level)
  else
    funcName = string.format("Lv%d", level + 1)
  end
  CollectionRoomLogic.RefreshSpecialCabinetState(gridId)
  CollectionRoomLogic.CallSpecialCabinetFunction(gridId, funcName)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1297-1306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:RefreshSpecialCabinetState]
CollectionRoomSceneLogic.RefreshSpecialCabinetState = function(gridId, bIsEmpty)
  loginfo("CollectionRoomLogic.RefreshSpecialCabinetState", gridId, bIsEmpty)
  bIsEmpty = setdefault(bIsEmpty, CollectionRoomLogic.CheckSpecialGridEmpty(gridId))
  local bIsLocked = CollectionRoomLogic.IsSpecialCabinetRegardedAsLocked()
  local gridLevel = bIsLocked and -1 or Server.CollectionRoomServer:GetCabinetGridLevel(EShowCabinetType.Special, 1, gridId)
  CollectionRoomLogic.CallSpecialCabinetFunction(gridId, bIsEmpty and "LensFlareOff" or "LensFlareOn")
  CollectionRoomLogic.CallSpecialCabinetFunction(gridId, (bIsEmpty or gridLevel < 1) and "LightOff" or "LightOn")
  CollectionRoomLogic.SetSpecialCabinetParam(gridId, "IsPlace", not bIsEmpty)
  CollectionRoomLogic.PauseOrReplayAnim(gridId, bIsEmpty or gridLevel < 2)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1308-1313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:PauseRobotArmAnim]
CollectionRoomSceneLogic.PauseRobotArmAnim = function()
  local specialGridNum = table.nums(getField().gridIdToItemMap[EShowCabinetType.Special])
  for gridId = 1, specialGridNum do
    CollectionRoomLogic.PauseOrReplayAnim(gridId, true)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1315-1325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:TryReplayRobotArmAnim]
CollectionRoomSceneLogic.TryReplayRobotArmAnim = function()
  local specialGridNum = table.nums(getField().gridIdToItemMap[EShowCabinetType.Special])
  for gridId = 1, specialGridNum do
    local bIsEmpty = CollectionRoomLogic.CheckSpecialGridEmpty(gridId)
    local bIsLocked = CollectionRoomLogic.IsSpecialCabinetRegardedAsLocked()
    local gridLevel = bIsLocked and -1 or Server.CollectionRoomServer:GetCabinetGridLevel(EShowCabinetType.Special, 1, gridId)
    if not bIsEmpty and not (gridLevel < 2) then
      CollectionRoomLogic.PauseOrReplayAnim(gridId, false)
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1327-1331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:IsSpecialCabinetRegardedAsLocked]
CollectionRoomSceneLogic.IsSpecialCabinetRegardedAsLocked = function()
  return not Server.CollectionRoomServer:IsCabinetUnlocked(EShowCabinetType.Special) or ItemOperaTool.bIsInCollectionRoom and getField().mainPanel == nil and getField().bFirstEnterAfterLogin and not getField().bSpecialCabinetAnimHasTriggered
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1333-1343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:PauseOrReplayAnim]
CollectionRoomSceneLogic.PauseOrReplayAnim = function(gridId, bPause)
  bPause = setdefault(bPause, false)
  loginfo("CollectionRoomLogic.PauseOrReplayAnim", gridId, bPause)
  local funcName
  if bPause then
    funcName = "PauseAnims"
  else
    funcName = "ReplayAnims"
  end
  CollectionRoomLogic.CallSpecialCabinetFunction(gridId, funcName)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1345-1347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:CheckSpecialGridEmpty]
CollectionRoomSceneLogic.CheckSpecialGridEmpty = function(gridId)
  return CollectionRoomLogic.CheckGridEmpty(EShowCabinetType.Special, 1, gridId)
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1349-1352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:CheckGridEmpty]
CollectionRoomSceneLogic.CheckGridEmpty = function(cabinetType, cabinetId, gridId)
  local pickupActor = UCollectionRoomPickupActorManager.Get(GetWorld()):GetPickupActor(cabinetType, cabinetId, gridId)
  return not isvalid(pickupActor) or not pickupActor:GetAttachParentActor()
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1354-1362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:CallSpecialCabinetFunction]
CollectionRoomSceneLogic.CallSpecialCabinetFunction = function(gridId, funcName)
  if funcName == nil then
    return
  end
  local actor = CollectionRoomLogic.CallCtrlFunction("GetActorByKey", "SpecialCabinetActor" .. gridId)
  if isvalid(actor) and actor[funcName] then
    return actor[funcName](actor)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1364-1372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SetSpecialCabinetParam]
CollectionRoomSceneLogic.SetSpecialCabinetParam = function(gridId, paramName, value)
  if paramName == nil or value == nil then
    return
  end
  local actor = CollectionRoomLogic.CallCtrlFunction("GetActorByKey", "SpecialCabinetActor" .. gridId)
  if isvalid(actor) and actor[paramName] ~= nil then
    actor[paramName] = value
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1374-1392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SetSpecialCabinet]
CollectionRoomSceneLogic.SetSpecialCabinet = function(bForce)
  bForce = setdefault(bForce, false)
  if not bForce and (not getField().bFirstEnterAfterLogin or getField().bSpecialCabinetAnimHasTriggered) then
    return
  end
  local grids = Server.CollectionRoomServer:GetGridDataMap(EShowCabinetType.Special)
  if getField().gridIdToItemMap then
    local specialGridNum = table.nums(getField().gridIdToItemMap[EShowCabinetType.Special])
    for gridId = 1, specialGridNum do
      local cabinetGridData = grids and grids[gridId]
      if not cabinetGridData or CollectionRoomLogic.IsSpecialCabinetRegardedAsLocked() then
        CollectionRoomLogic.SetSpecialCabinetLevel(gridId, -1)
      else
        CollectionRoomLogic.SetSpecialCabinetLevel(cabinetGridData.id, cabinetGridData.level)
      end
    end
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1394-1415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SetConsoleVars]
CollectionRoomSceneLogic.SetConsoleVars = function(bInSubStage)
  local cmds = {}
  local radiusThreshold = 0
  if bInSubStage and 0 > getField().oldRadiusThreshold then
    getField().oldRadiusThreshold = UGPUserInterfaceUtil.FindConsoleVariable_Float("r.Shadow.RadiusThreshold")
    table.insert(cmds, string.format("r.Shadow.RadiusThreshold %f", radiusThreshold))
  elseif not bInSubStage and 0 <= getField().oldRadiusThreshold then
    radiusThreshold = getField().oldRadiusThreshold
    getField().oldRadiusThreshold = -1
    table.insert(cmds, string.format("r.Shadow.RadiusThreshold %f", radiusThreshold))
  end
  for _, cmd in ipairs(cmds) do
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), cmd, nil)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1417-1425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_SetRobotArmAnim]
CollectionRoomSceneLogic.SetRobotArmAnim = function(bInSubStage)
  if bInSubStage then
    CollectionRoomLogic.TryReplayRobotArmAnim()
  elseif Facade.UIManager:GetStackUICount() > 0 then
    CollectionRoomLogic.PauseRobotArmAnim()
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1427-1437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:IsFloorUnLocked]
CollectionRoomSceneLogic.IsFloorUnLocked = function(floorNumber)
  local cabinetTypeArray = CollectionRoomConfig.Floor2CabinetType[floorNumber]
  if cabinetTypeArray then
    for _, cabinetType in ipairs(cabinetTypeArray) do
      if Server.CollectionRoomServer:IsCabinetUnlocked(cabinetType) then
        return true
      end
    end
  end
  return false
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1439-1450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:CheckHideBlockWall]
CollectionRoomSceneLogic.CheckHideBlockWall = function()
  if Server.CollectionRoomServer:IsCabinetUnlocked(EShowCabinetType.WeaponRack) then
    local outActors
    outActors = UGameplayStatics.GetAllActorsWithTag(GetWorld(), "WeaponRackBlockWallCube", outActors)
    loginfo("CollectionRoomLogic.CheckHideBlockWall num of outActors=", #outActors)
    for _, actor in pairs(outActors) do
      actor:K2_DestroyActor()
    end
  else
    loginfo("CollectionRoomLogic.CheckHideBlockWall weapon rack is locked")
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1456-1466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:_OnPlayerSwitchFloor]
CollectionRoomSceneLogic.OnPlayerSwitchFloor = function(oldFloor, floor)
  if floor ~= nil then
    CollectionRoomConfig.Events.evtSwitchMusicPlayerFloor:Invoke(floor)
    if getField().extraParams then
      getField().extraParams[1] = floor
    end
  end
  if oldFloor ~= nil and floor ~= nil then
    CollectionRoomLogic.ResetAllPickupActors(oldFloor, floor)
  end
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1468-1495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:CheckShouldShowWeaponRack3DUI]
CollectionRoomSceneLogic.CheckShouldShowWeaponRack3DUI = function(gridId)
  if IsHD() then
    return true
  end
  if Facade.UIManager:GetStackUICount() > 0 then
    local currentDisplayType = CollectionRoomLogic.CallCtrlFunction("GetDisplayType")
    if gridId == 1 then
      if CollectionRoomConfig.WeaponRackWallDisplayTypes.Middle[currentDisplayType] then
        return true
      end
    elseif gridId <= 7 then
      if CollectionRoomConfig.WeaponRackWallDisplayTypes.Left[currentDisplayType] then
        return true
      end
    elseif CollectionRoomConfig.WeaponRackWallDisplayTypes.Right[currentDisplayType] then
      return true
    end
  else
    for _, switcher in pairs(getField().weaponRack3DUISwitchers) do
      if switcher.GridIdSet:Contains(gridId) then
        return true
      end
    end
  end
  return false
end

-- Original source @CollectionRoomSceneLogic.lua, lines 1497-1504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CollectionRoomModule.Logic.CollectionRoomSceneLogic][string:SetIsIn3DScene]
CollectionRoomSceneLogic.SetIsIn3DScene = function(stateArray)
  local bInSubStage, bInScene, bShowMainPanel = table.unpack(stateArray)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localCtrl and localCtrl.SetIsIn3DScene then
    localCtrl:SetIsIn3DScene(bInScene or bShowMainPanel)
  end
end

return CollectionRoomSceneLogic
