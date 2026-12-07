-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker
-- Debug sources: @GunsmithUIContextLogic_Data.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithUIContextLogic_Linker = {}

-- Original source @GunsmithUIContextLogic_Data.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUIID]
GunsmithUIContextLogic_Linker.SetUIID = function(uiID)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetUIID(uiID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 27-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUILastID]
GunsmithUIContextLogic_Linker.SetUILastID = function(uiLastID)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetUILastID(uiLastID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 32-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetOpreationSource]
GunsmithUIContextLogic_Linker.SetOpreationSource = function(source)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetOpreationSource(source)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetIsSubStageChangeEnter]
GunsmithUIContextLogic_Linker.SetIsSubStageChangeEnter = function(bIsSubStageChangeEnter)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetIsSubStageChangeEnter(bIsSubStageChangeEnter)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUIContext4EnterModule]
GunsmithUIContextLogic_Linker.SetUIContext4EnterModule = function()
  local bIsInRange = Server.IrisSafeHouseServer.bIsInRange
  if bIsInRange then
    GunsmithUIContextLogic.SetUIStateRange()
  end
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 49-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ResetUIContext]
GunsmithUIContextLogic_Linker.ResetUIContext = function()
  GunsmithUIContextLogic.ResetSycnSolutionInfo()
  GunsmithUIContextLogic.SetUIStateDefault()
  GunsmithUIContextLogic.SetSimulateUIAnimState(EGunsmithSimulateStatePropmtUIAnimState.Idle)
  GunsmithUIContextLogic.MissionDataReset()
  GunsmithUIContextLogic.FinetuneMainUICheckBoxStateReset()
  GunsmithUIContextLogic.ModeProcessorReset()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ResetSycnSolutionInfo]
GunsmithUIContextLogic_Linker.ResetSycnSolutionInfo = function()
  GunsmithUIContextLogic.SetUnSycnRangeSolution(false)
  GunsmithUIContextLogic.SetWeaponGUID4sycnSolution(nil)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 66-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetPropInfo]
GunsmithUIContextLogic_Linker.SetPropInfo = function(propinfo)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetPropInfo(propinfo)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetCameraType]
GunsmithUIContextLogic_Linker.SetCameraType = function(type)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetCameraType(type)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 76-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetCameraDefaultPoint]
GunsmithUIContextLogic_Linker.SetCameraDefaultPoint = function(point)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetCameraDefaultPoint(point)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 81-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetCameraFocusCenterPoint]
GunsmithUIContextLogic_Linker.SetCameraFocusCenterPoint = function(point)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetCameraFocusCenterPoint(point)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetFocusSocket]
GunsmithUIContextLogic_Linker.SetFocusSocket = function(socket)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetFocusSocket(socket)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 91-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetWeaponDescription4SyncFromServer]
GunsmithUIContextLogic_Linker.SetWeaponDescription4SyncFromServer = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetWeaponDescription4SyncFromServer()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 96-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUIState]
GunsmithUIContextLogic_Linker.SetUIState = function(state, bFromDataUpdated)
  state = GunsmithUIContextLogic.ProcessUnSycnRangeSolutionState(state)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  local lastUIstate = GunsmithUIContextLogic.GetUIState()
  if lastUIstate == state then
    return
  end
  uiContext:SetUIState(state)
  bFromDataUpdated = setdefault(bFromDataUpdated, false)
  local processor = GunsmithUIContextLogic._GetActiveUIContextProcessor()
  processor:ProcessUIStateUpdated(state, bFromDataUpdated)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 116-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ProcessUnSycnRangeSolutionState]
GunsmithUIContextLogic_Linker.ProcessUnSycnRangeSolutionState = function(state)
  local bIsDefaultState = EGunsmithUIState.IsDefaultState(state)
  local bUnSycnRangeSolution = GunsmithUIContextLogic.GetUnSycnRangeSolution()
  if bIsDefaultState and bUnSycnRangeSolution then
    state = EGunsmithUIState.Simulate
  end
  return state
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUIStateDefault]
GunsmithUIContextLogic_Linker.SetUIStateDefault = function()
  GunsmithUIContextLogic.SetUIState(EGunsmithUIState.Default)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 129-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUIStateSimulate]
GunsmithUIContextLogic_Linker.SetUIStateSimulate = function()
  GunsmithUIContextLogic.SetUIState(EGunsmithUIState.Simulate)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 133-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUIStateRange]
GunsmithUIContextLogic_Linker.SetUIStateRange = function()
  GunsmithUIContextLogic.SetUIState(EGunsmithUIState.Range)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 137-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:_InternalSetRangeState]
GunsmithUIContextLogic_Linker.InternalSetRangeState = function(uiParam)
  local bIsValid = isvalid(uiParam)
  local groupID
  if bIsValid then
    groupID = uiParam:GetGroupID()
  end
  local bIsInRange = groupID and GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if bIsInRange then
    GunsmithUIContextLogic.SetUIState(EGunsmithUIState.Range, true)
  end
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 150-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetSimulateUIAnimState]
GunsmithUIContextLogic_Linker.SetSimulateUIAnimState = function(animState)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  uiContext:SetSimulateUIAnimState(animState)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 155-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetFastEquipResult]
GunsmithUIContextLogic_Linker.SetFastEquipResult = function(result)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  uiContext:SetFastEquipResult(result)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetEnvironmentData]
GunsmithUIContextLogic_Linker.GetEnvironmentData = function()
  return GunsmithEnvironmentLogic.GetEnvironmentData()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 164-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponAcator]
GunsmithUIContextLogic_Linker.GetWeaponAcator = function()
  local enviromentData = GunsmithUIContextLogic.GetEnvironmentData()
  return enviromentData:GetWeaponActor()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 169-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCameraActor]
GunsmithUIContextLogic_Linker.GetCameraActor = function()
  local enviromentData = GunsmithUIContextLogic.GetEnvironmentData()
  return enviromentData:GetCameraActor()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 174-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetUIContext]
GunsmithUIContextLogic_Linker.GetUIContext = function()
  local context = Module.Gunsmith.Field:GetUIContext()
  return context
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 179-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetFrontend]
GunsmithUIContextLogic_Linker.GetFrontend = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetFrontend()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 184-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetBackup]
GunsmithUIContextLogic_Linker.GetBackup = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetBackup()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 189-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetItemID]
GunsmithUIContextLogic_Linker.GetItemID = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetItemID()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 194-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetGUID]
GunsmithUIContextLogic_Linker.GetGUID = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetGUID()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 199-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetGroupID]
GunsmithUIContextLogic_Linker.GetGroupID = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetGroupID()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 206-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsFromUserPropInfo]
GunsmithUIContextLogic_Linker.GetIsFromUserPropInfo = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetIsFromUserPropInfo()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 211-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPropInfo]
GunsmithUIContextLogic_Linker.GetPropInfo = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetPropInfo()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 216-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponDescription4Frontend]
GunsmithUIContextLogic_Linker.GetWeaponDescription4Frontend = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponDescription4Frontend()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 221-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponDescription4Backup]
GunsmithUIContextLogic_Linker.GetWeaponDescription4Backup = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponDescription4Backup()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 226-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponDescription4BackupServer]
GunsmithUIContextLogic_Linker.GetWeaponDescription4BackupServer = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponDescription4BackupServer()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 231-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponDescription4BackupLocal]
GunsmithUIContextLogic_Linker.GetWeaponDescription4BackupLocal = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponDescription4BackupLocal()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 236-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponDescription4Sync]
GunsmithUIContextLogic_Linker.GetWeaponDescription4Sync = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponDescription4Sync()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 241-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponSocketSnapshot4FrontEnd]
GunsmithUIContextLogic_Linker.GetWeaponSocketSnapshot4FrontEnd = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponSocketSnapshot4FrontEnd()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 246-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponSocketSnapshot4Backup]
GunsmithUIContextLogic_Linker.GetWeaponSocketSnapshot4Backup = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponSocketSnapshot4Backup()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 251-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetUIState]
GunsmithUIContextLogic_Linker.GetUIState = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetUIState()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 256-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsSimulateState]
GunsmithUIContextLogic_Linker.GetIsSimulateState = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetIsSimulateState()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 261-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSimulateUIAnimState]
GunsmithUIContextLogic_Linker.GetSimulateUIAnimState = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetSimulateUIAnimState()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 266-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetFastEquipResult]
GunsmithUIContextLogic_Linker.GetFastEquipResult = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetFastEquipResult()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 271-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCameraType]
GunsmithUIContextLogic_Linker.GetCameraType = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetCameraType()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 276-279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCameraDefaultPoint]
GunsmithUIContextLogic_Linker.GetCameraDefaultPoint = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetCameraDefaultPoint()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 281-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCameraFocusCenterPoint]
GunsmithUIContextLogic_Linker.GetCameraFocusCenterPoint = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetCameraFocusCenterPoint()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 286-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetCameraFocusCenterPointConfig]
GunsmithUIContextLogic_Linker.GetCameraFocusCenterPointConfig = function()
  local point = GunsmithUIContextLogic.GetCameraFocusCenterPoint()
  local config = GunsmithEnvironmentCameraConfig.FocusCenter[point]
  return config
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 294-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:UpdateMissionData]
GunsmithUIContextLogic_Linker.UpdateMissionData = function()
  local weaponID = GunsmithUIContextLogic.GetItemID()
  local missionWeaponID = GunsmithUIContextLogic.GetMissionWeaponID()
  if missionWeaponID and weaponID and weaponID == missionWeaponID then
    return
  end
  local context = GunsmithUIContextLogic.GetUIContext()
  context:UpdateMissionData()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 305-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:UpdateMissionEquippedAndUnequippedPartList]
GunsmithUIContextLogic_Linker.UpdateMissionEquippedAndUnequippedPartList = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  context:UpdateMissionEquippedAndUnequippedPartList()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 310-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMissionID]
GunsmithUIContextLogic_Linker.GetMissionID = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetMissionID()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 316-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:MissionDataReset]
GunsmithUIContextLogic_Linker.MissionDataReset = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  context:MissionDataReset()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 321-324.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMissionData]
GunsmithUIContextLogic_Linker.GetMissionData = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetMissionData()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 326-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMissionWeaponID]
GunsmithUIContextLogic_Linker.GetMissionWeaponID = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetMissionWeaponID()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 331-334.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:CanShowMission]
GunsmithUIContextLogic_Linker.CanShowMission = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:CanShowMission()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 336-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMissionTitle]
GunsmithUIContextLogic_Linker.GetMissionTitle = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetMissionTitle()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 341-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMissionDes]
GunsmithUIContextLogic_Linker.GetMissionDes = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetMissionDes()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 346-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMissionRawItemIDList]
GunsmithUIContextLogic_Linker.GetMissionRawItemIDList = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetMissionRawItemIDList()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 351-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMissionRawObjective]
GunsmithUIContextLogic_Linker.GetMissionRawObjective = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetMissionRawObjective()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 356-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetMissionItemBase]
GunsmithUIContextLogic_Linker.GetMissionItemBase = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetMissionItemBase()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 361-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetEquippedPartItemIDList]
GunsmithUIContextLogic_Linker.SetEquippedPartItemIDList = function(equippedPartItemIDList)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetEquippedPartItemIDList(equippedPartItemIDList)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 366-369.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetEquippedPartItemIDList]
GunsmithUIContextLogic_Linker.GetEquippedPartItemIDList = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetEquippedPartItemIDList()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 371-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUnequippedPartItemIDList]
GunsmithUIContextLogic_Linker.SetUnequippedPartItemIDList = function(unequippedPartItemIDList)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetUnequippedPartItemIDList(unequippedPartItemIDList)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 376-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetUnequippedPartItemIDList]
GunsmithUIContextLogic_Linker.GetUnequippedPartItemIDList = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetUnequippedPartItemIDList()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 381-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetShowSceneSocketItemMissionUI]
GunsmithUIContextLogic_Linker.SetShowSceneSocketItemMissionUI = function(bShowSceneSocketItemMissionUI)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetShowSceneSocketItemMissionUI(bShowSceneSocketItemMissionUI)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 386-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetShowMainPreviewMissionUI]
GunsmithUIContextLogic_Linker.SetShowMainPreviewMissionUI = function(bShowMainPreviewMissionUI)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetShowMainPreviewMissionUI(bShowMainPreviewMissionUI)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 391-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsShowSceneSocketItemMissionUI]
GunsmithUIContextLogic_Linker.IsShowSceneSocketItemMissionUI = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:IsShowSceneSocketItemMissionUI()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 396-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:IsShowMainPreviewMissionUI]
GunsmithUIContextLogic_Linker.IsShowMainPreviewMissionUI = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:IsShowMainPreviewMissionUI()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 402-405.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetWeaponItemGUIDFormUser]
GunsmithUIContextLogic_Linker.SetWeaponItemGUIDFormUser = function(weaponGUID)
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:SetWeaponItemGUIDFormUser(weaponGUID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 407-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponItemGUIDFormUser]
GunsmithUIContextLogic_Linker.GetWeaponItemGUIDFormUser = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponItemGUIDFormUser()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 412-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetFocusSocket]
GunsmithUIContextLogic_Linker.GetFocusSocket = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetFocusSocket()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 417-426.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetFocusSocketItemID]
GunsmithUIContextLogic_Linker.GetFocusSocketItemID = function()
  local socketItemID = 0
  local socket = GunsmithUIContextLogic.GetFocusSocket()
  if socket == nil then
    return socketItemID
  end
  socketItemID = socket:GetItemID()
  return socketItemID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 428-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetFocusSocketID]
GunsmithUIContextLogic_Linker.GetFocusSocketID = function()
  local socketID = 0
  local socket = GunsmithUIContextLogic.GetFocusSocket()
  if socket == nil then
    return socketID
  end
  socketID = socket:GetSocketID()
  return socketID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 439-448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetFocusSocketGUID]
GunsmithUIContextLogic_Linker.GetFocusSocketGUID = function()
  local socketGUID = G_GUNSMITH.SOCKET_GUID_INVALID
  local socket = GunsmithUIContextLogic.GetFocusSocket()
  if socket == nil then
    return socketGUID
  end
  socketGUID = socket:GetSocketGUID()
  return socketGUID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 450-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetFocusSocketFlag]
GunsmithUIContextLogic_Linker.GetFocusSocketFlag = function()
  local socket = GunsmithUIContextLogic.GetFocusSocket()
  return GunsmithUIContextLogic.GetSocketFlagBySocket(socket)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 455-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetLastFocusSocket]
GunsmithUIContextLogic_Linker.GetLastFocusSocket = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetLastFocusSocket()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 461-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSocketFlagBySocket]
GunsmithUIContextLogic_Linker.GetSocketFlagBySocket = function(socket)
  local flag = EGunsmithUIState.Default
  if isinvalid(socket) then
    return flag
  end
  local socketGUID = socket:GetSocketGUID()
  local backupSnapshot = GunsmithUIContextLogic.GetWeaponSocketSnapshot4Backup()
  local backupSocket = backupSnapshot:GetSocketFromGUID(socketGUID)
  if backupSocket ~= nil then
    flag = backupSocket:GetFlag()
  end
  return flag
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 476-479.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetUIID]
GunsmithUIContextLogic_Linker.GetUIID = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetUIID()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 481-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetUILastID]
GunsmithUIContextLogic_Linker.GetUILastID = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetUILastID()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 486-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetOpreationSource]
GunsmithUIContextLogic_Linker.GetOpreationSource = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetOpreationSource()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 491-497.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsFromPushUI]
GunsmithUIContextLogic_Linker.GetIsFromPushUI = function()
  local source = GunsmithUIContextLogic.GetOpreationSource()
  if source ~= EStackAction.Push then
    return false
  end
  return true
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 499-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsFromPopTunePartUI]
GunsmithUIContextLogic_Linker.GetIsFromPopTunePartUI = function()
  local source = GunsmithUIContextLogic.GetOpreationSource()
  if source ~= EStackAction.Pop then
    return false
  end
  local lastID = GunsmithUIContextLogic.GetUILastID()
  if lastID == UIName2ID.GunsmithFinetunePartUI then
    return true
  end
  return false
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 512-515.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsSubStageChangeEnter]
GunsmithUIContextLogic_Linker.GetIsSubStageChangeEnter = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetIsSubStageChangeEnter()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 517-520.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetUIParam]
GunsmithUIContextLogic_Linker.GetUIParam = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetUIParam()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 523-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:UpdateUIParam]
GunsmithUIContextLogic_Linker.UpdateUIParam = function(uiParam)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  uiContext:SetUIParam(uiParam)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 528-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetSOLWeaponSkinID]
GunsmithUIContextLogic_Linker.SetSOLWeaponSkinID = function(weaponID, skinID, skinGUID)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  uiContext:SetSOLWeaponSkinID(weaponID, skinID, skinGUID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 533-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSOLGlobalSkinEquippedIDByWeaponID]
GunsmithUIContextLogic_Linker.GetSOLGlobalSkinEquippedIDByWeaponID = function(weaponID)
  local solGlobalEquippedID = Server.InventoryServer:GetSOLWeaponSkinIDFromBaseWeaponID(weaponID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    local rangeSkinID = GunsmithUIContextLogic.GetSOLWeaponSkinIDFromBaseWeaponID(weaponID)
    if rangeSkinID ~= nil then
      solGlobalEquippedID = rangeSkinID
    end
  end
  return solGlobalEquippedID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 545-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSOLWeaponSkinIDFromBaseWeaponID]
GunsmithUIContextLogic_Linker.GetSOLWeaponSkinIDFromBaseWeaponID = function(weaponID)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  return uiContext:GetSOLWeaponSkinIDFromBaseWeaponID(weaponID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 550-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSOLGlobalSkinEquippedGUIDByWeaponID]
GunsmithUIContextLogic_Linker.GetSOLGlobalSkinEquippedGUIDByWeaponID = function(weaponID)
  local solGlobalEquippedGUID = Server.InventoryServer:GetSOLWeaponSkinGUIDFromBaseWeaponID(weaponID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    local rangeSkinGUID = GunsmithUIContextLogic.GetSOLWeaponSkinGUIDFromBaseWeaponID(weaponID)
    if rangeSkinGUID ~= nil then
      solGlobalEquippedGUID = rangeSkinGUID
    end
  end
  return solGlobalEquippedGUID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 562-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSOLWeaponSkinGUIDFromBaseWeaponID]
GunsmithUIContextLogic_Linker.GetSOLWeaponSkinGUIDFromBaseWeaponID = function(weaponID)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  return uiContext:GetSOLWeaponSkinGUIDFromBaseWeaponID(weaponID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 567-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetSOLWeaponPendantID]
GunsmithUIContextLogic_Linker.SetSOLWeaponPendantID = function(weaponID, pendantID, pendantGUID)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  uiContext:SetSOLWeaponPendantID(weaponID, pendantID, pendantGUID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 572-582.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSOLGlobalPendantEquippedIDByWeaponID]
GunsmithUIContextLogic_Linker.GetSOLGlobalPendantEquippedIDByWeaponID = function(weaponID)
  local solGlobalEquippedID = Server.InventoryServer:GetWeaponPendantIDFromBaseWeaponID(weaponID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    local rangePendantID = GunsmithUIContextLogic.GetSOLWeaponPendantIDFromBaseWeaponID(weaponID)
    if rangePendantID ~= nil then
      solGlobalEquippedID = rangePendantID
    end
  end
  return solGlobalEquippedID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 584-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSOLWeaponPendantIDFromBaseWeaponID]
GunsmithUIContextLogic_Linker.GetSOLWeaponPendantIDFromBaseWeaponID = function(weaponID)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  return uiContext:GetSOLWeaponPendantIDFromBaseWeaponID(weaponID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 589-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSOLGlobalPendantEquippedGUIDByWeaponID]
GunsmithUIContextLogic_Linker.GetSOLGlobalPendantEquippedGUIDByWeaponID = function(weaponID)
  local solGlobalEquippedGUID = Server.InventoryServer:GetWeaponPendantGUIDFromBaseWeaponID(weaponID)
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange()
  if bIsRange then
    local rangePendantGUID = GunsmithUIContextLogic.GetSOLWeaponPendantGUIDFromBaseWeaponID(weaponID)
    if rangePendantGUID ~= nil then
      solGlobalEquippedGUID = rangePendantGUID
    end
  end
  return solGlobalEquippedGUID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 601-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSOLWeaponPendantGUIDFromBaseWeaponID]
GunsmithUIContextLogic_Linker.GetSOLWeaponPendantGUIDFromBaseWeaponID = function(weaponID)
  local uiContext = GunsmithUIContextLogic.GetUIContext()
  return uiContext:GetSOLWeaponPendantGUIDFromBaseWeaponID(weaponID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 606-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSlotType]
GunsmithUIContextLogic_Linker.GetSlotType = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetSlotType()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 611-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetRangeGUID]
GunsmithUIContextLogic_Linker.GetRangeGUID = function()
  return Module.Gunsmith.Field:GetRangeGUID()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponDescriptionSocketItemIDs]
GunsmithUIContextLogic_Linker.GetWeaponDescriptionSocketItemIDs = function(weaponDescription, socketGUID)
  return GPModularWeaponDescLogic.GetWeaponDescriptionSocketItemIDs(weaponDescription, socketGUID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 619-623.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSocketFromSocketName]
GunsmithUIContextLogic_Linker.GetSocketFromSocketName = function(socketName)
  local snapshot = GunsmithUIContextLogic.GetWeaponSocketSnapshot4FrontEnd()
  local socket = snapshot:GetSocketFromSocketName(socketName)
  return socket
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 625-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSkinIDFromFrontend]
GunsmithUIContextLogic_Linker.GetSkinIDFromFrontend = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local skinID = GPModularWeaponDescLogic.GetSkinID(weaponDescription)
  return skinID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 631-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSkinIDFromBackup]
GunsmithUIContextLogic_Linker.GetSkinIDFromBackup = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  local skinID = GPModularWeaponDescLogic.GetSkinID(weaponDescription)
  return skinID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 637-641.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSkinGUIDFromBackup]
GunsmithUIContextLogic_Linker.GetSkinGUIDFromBackup = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  local skinGUID = GPModularWeaponDescLogic.GetSkinGUID(weaponDescription)
  return skinGUID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 643-647.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSkinIDFromBackupServer]
GunsmithUIContextLogic_Linker.GetSkinIDFromBackupServer = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local skinID = GPModularWeaponDescLogic.GetSkinID(weaponDescription)
  return skinID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 649-653.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSkinGUIDFromBackupServer]
GunsmithUIContextLogic_Linker.GetSkinGUIDFromBackupServer = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local skinGUID = GPModularWeaponDescLogic.GetSkinGUID(weaponDescription)
  return skinGUID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 655-659.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPendantIDFromFrontend]
GunsmithUIContextLogic_Linker.GetPendantIDFromFrontend = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  local pendantID = GPModularWeaponDescLogic.GetPendantID(weaponDescription)
  return pendantID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 661-665.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPendantIDFromBackup]
GunsmithUIContextLogic_Linker.GetPendantIDFromBackup = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  local pendantID = GPModularWeaponDescLogic.GetPendantID(weaponDescription)
  return pendantID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 667-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPendantIDFromBackupServer]
GunsmithUIContextLogic_Linker.GetPendantIDFromBackupServer = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local pendantID = GPModularWeaponDescLogic.GetPendantID(weaponDescription)
  return pendantID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 673-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPendantGUIDFromBackupServer]
GunsmithUIContextLogic_Linker.GetPendantGUIDFromBackupServer = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local pendantGUID = GPModularWeaponDescLogic.GetPendantGUID(weaponDescription)
  return pendantGUID
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 680-684.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPbWeaponSkinInfoParamFromBackup]
GunsmithUIContextLogic_Linker.GetPbWeaponSkinInfoParamFromBackup = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4Backup()
  local skininfoParam = GunsmithUIContextLogic.GetPbWeaponSkinInfoParamFromWeaponDescription(weaponDescription)
  return skininfoParam
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 687-691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPbWeaponSkinInfoParamFromBackupServer]
GunsmithUIContextLogic_Linker.GetPbWeaponSkinInfoParamFromBackupServer = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local skininfoParam = GunsmithUIContextLogic.GetPbWeaponSkinInfoParamFromWeaponDescription(weaponDescription)
  return skininfoParam
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 694-697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPbWeaponSkinInfoParamFromWeaponDescription]
GunsmithUIContextLogic_Linker.GetPbWeaponSkinInfoParamFromWeaponDescription = function(weaponDescription)
  local skininfoParam = WeaponAssemblyTool.GetPbWeaponSkinInfoParamFromWeaponDescription(weaponDescription)
  return skininfoParam
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 700-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPendantInfoFromBackupServer]
GunsmithUIContextLogic_Linker.GetPendantInfoFromBackupServer = function()
  local weaponDescription = GunsmithUIContextLogic.GetWeaponDescription4BackupServer()
  local pendantInfo = GunsmithUIContextLogic.GetPendantInfoFromWeaponDescription(weaponDescription)
  return pendantInfo
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 707-710.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPendantInfoFromWeaponDescription]
GunsmithUIContextLogic_Linker.GetPendantInfoFromWeaponDescription = function(weaponDescription)
  local pendantInfo = WeaponAssemblyTool.GetPendantInfoFromWeaponDescription(weaponDescription)
  return pendantInfo
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 713-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetSkin4Frontend]
GunsmithUIContextLogic_Linker.SetSkin4Frontend = function(skinInfoParam)
  local weaponDescription4Frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  GPModularWeaponDescLogic.SetSkinFromPbWeaponSkinInfoParam(weaponDescription4Frontend, skinInfoParam)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 719-722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetPendant4Frontend]
GunsmithUIContextLogic_Linker.SetPendant4Frontend = function(pendantInfo)
  local weaponDescription4Frontend = GunsmithUIContextLogic.GetWeaponDescription4Frontend()
  GPModularWeaponDescLogic.SetSkinFromPendantInfo(weaponDescription4Frontend, pendantInfo)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 724-727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:FinetuneMainUICheckBoxStateReset]
GunsmithUIContextLogic_Linker.FinetuneMainUICheckBoxStateReset = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  context:FinetuneMainUICheckBoxStateReset()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 729-732.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetFinetuneMainUICheckBoxState]
GunsmithUIContextLogic_Linker.SetFinetuneMainUICheckBoxState = function(finetuneMainUICheckBoxState)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetFinetuneMainUICheckBoxState(finetuneMainUICheckBoxState)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 734-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetFinetuneMainUICheckBoxState]
GunsmithUIContextLogic_Linker.GetFinetuneMainUICheckBoxState = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetFinetuneMainUICheckBoxState()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 739-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ItemBaseAlloctorAdd]
GunsmithUIContextLogic_Linker.ItemBaseAlloctorAdd = function(itemID)
  return Module.Gunsmith.Field:ItemBaseAlloctorAdd(itemID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 743-746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetCSWeaponGetRecommendSharingCodeRes]
GunsmithUIContextLogic_Linker.SetCSWeaponGetRecommendSharingCodeRes = function(res)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetCSWeaponGetRecommendSharingCodeRes(res)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 748-751.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetKOLRecommend]
GunsmithUIContextLogic_Linker.GetKOLRecommend = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetKOLRecommend()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 753-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetSystemRecommend]
GunsmithUIContextLogic_Linker.GetSystemRecommend = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetSystemRecommend()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 758-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetPropinfoFromRange]
GunsmithUIContextLogic_Linker.SetPropinfoFromRange = function(propinfo)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetPropinfoFromRange(propinfo)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 763-766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPropinfoFromRange]
GunsmithUIContextLogic_Linker.GetPropinfoFromRange = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetPropinfoFromRange()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 768-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetGroupIDFromRange]
GunsmithUIContextLogic_Linker.SetGroupIDFromRange = function(groupID)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetGroupIDFromRange(groupID)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 773-776.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetGroupIDFromRange]
GunsmithUIContextLogic_Linker.GetGroupIDFromRange = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetGroupIDFromRange()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 778-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetIsSameWeaponWithEnterRange]
GunsmithUIContextLogic_Linker.SetIsSameWeaponWithEnterRange = function(bIsSameWeaponWithEnterRange)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetIsSameWeaponWithEnterRange(bIsSameWeaponWithEnterRange)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 783-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsSameWeaponWithEnterRange]
GunsmithUIContextLogic_Linker.GetIsSameWeaponWithEnterRange = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetIsSameWeaponWithEnterRange()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 788-791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetUnSycnRangeSolution]
GunsmithUIContextLogic_Linker.SetUnSycnRangeSolution = function(bUnSycnRangeSolution)
  local context = GunsmithUIContextLogic.GetUIContext()
  context:SetUnSycnRangeSolution(bUnSycnRangeSolution)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 793-796.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetUnSycnRangeSolution]
GunsmithUIContextLogic_Linker.GetUnSycnRangeSolution = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetUnSycnRangeSolution()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 798-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetIsRangetoGunsmithBytPropInfo]
GunsmithUIContextLogic_Linker.GetIsRangetoGunsmithBytPropInfo = function()
  local propinfoFromRange = GunsmithUIContextLogic.GetPropinfoFromRange()
  local bIsValid = isvalid(propinfoFromRange)
  if not bIsValid then
    return false
  end
  return true
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 809-812.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetNeedImport]
GunsmithUIContextLogic_Linker.SetNeedImport = function(bNeedImport)
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:SetNeedImport(bNeedImport)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 814-817.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetNeedImport]
GunsmithUIContextLogic_Linker.GetNeedImport = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetNeedImport()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 819-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPropinfoFromImport]
GunsmithUIContextLogic_Linker.GetPropinfoFromImport = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetPropinfoFromImport()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 824-827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:SetWeaponGUID4sycnSolution]
GunsmithUIContextLogic_Linker.SetWeaponGUID4sycnSolution = function(weaponGUID4sycnSolution)
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:SetWeaponGUID4sycnSolution(weaponGUID4sycnSolution)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 829-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetWeaponGUID4sycnSolution]
GunsmithUIContextLogic_Linker.GetWeaponGUID4sycnSolution = function()
  local context = GunsmithUIContextLogic.GetUIContext()
  return context:GetWeaponGUID4sycnSolution()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 834-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetPropinfoFromImport4GunsmithUI]
GunsmithUIContextLogic_Linker.GetPropinfoFromImport4GunsmithUI = function(uiParam)
  local bIsValid = isvalid(uiParam)
  if not bIsValid then
    return nil
  end
  local bNeedImport = uiParam:GetNeedImport()
  if not bNeedImport then
    return nil
  end
  uiParam:SetNeedImport(false)
  local groupID = uiParam:GetGroupID()
  local bIsRange = GunsmithUIContextLogic.GetGroupIDIsRange(groupID)
  if not bIsRange then
    local bForceSycn = uiParam:GetForceSycn()
    GunsmithUIContextLogic.SetUnSycnRangeSolution(bForceSycn)
  end
  local propinfoFromImport = uiParam:GetPropinfoFromImport()
  bIsValid = isvalid(propinfoFromImport)
  if not bIsValid then
    return nil
  end
  return propinfoFromImport
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 862-894.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetReloadUIParamFromRange]
GunsmithUIContextLogic_Linker.GetReloadUIParamFromRange = function()
  local uiParam, localPropInfo

  local function fCallback()
    return uiParam, localPropInfo
  end

  local propinfoFromRange = GunsmithUIContextLogic.GetPropinfoFromRange()
  local bIsValid = isvalid(propinfoFromRange)
  if not bIsValid then
    return fCallback()
  end
  local groupID = GunsmithUIContextLogic.GetGroupIDFromRange()
  local bIsEqual, propinfo = GunsmithUIContextLogic.IsEqualServerPropinfo(propinfoFromRange, groupID)
  uiParam = GunsmithUIParam.SetFromPropInfoForRange(propinfo, groupID)
  local bUnSycnRangeSolution = not bIsEqual
  bUnSycnRangeSolution = bUnSycnRangeSolution or GunsmithUIContextLogic.HasExtraRangeUnsyncReason(groupID)
  GunsmithUIContextLogic.SetUnSycnRangeSolution(bUnSycnRangeSolution)
  if not bUnSycnRangeSolution then
    return fCallback()
  end
  localPropInfo = propinfoFromRange
  return fCallback()
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 896-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:ResetRangetoGunsmith]
GunsmithUIContextLogic_Linker.ResetRangetoGunsmith = function()
  GunsmithUIContextLogic.SetPropinfoFromRange(nil)
  GunsmithUIContextLogic.SetGroupIDFromRange(nil)
  GunsmithUIContextLogic.SetIsSameWeaponWithEnterRange(false)
end

-- Original source @GunsmithUIContextLogic_Data.lua, lines 902-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.Logic.GunsmithUIContextLogic_Linker][string:GetReloadUIParam]
GunsmithUIContextLogic_Linker.GetReloadUIParam = function()
  return GunsmithUIContextLogic.GetReloadUIParamFromRange()
end

return GunsmithUIContextLogic_Linker
