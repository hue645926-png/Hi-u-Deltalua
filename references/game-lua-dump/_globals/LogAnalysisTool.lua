-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LogAnalysisTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LogAnalysisTool = {}

-- Original source @LogAnalysisTool.lua, lines 23-25.
-- First live path: PRIMARY.debug.registry[number:5864].<upvalue:log>
LogAnalysisTool.log = function(...)
  loginfo("[LogAnalysisTool]", ...)
end

-- Original source @LogAnalysisTool.lua, lines 27-29.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendClientCommonEventLog].<upvalue:err>
LogAnalysisTool.LogAnalysisTool_DoSendClientCommonEventLog = function(...)
  logerror("[LogAnalysisTool]", ...)
end

-- Original source @LogAnalysisTool.lua, lines 33-37.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetIsInGame]
LogAnalysisTool.LogAnalysisTool_SetIsInGame = function(bIsInGame)
  log("SetIsInGame()", bIsInGame)
  bIsInGame = setdefault(bIsInGame, false)
  LogAnalysisTool._bIsInGame = bIsInGame
end

-- Original source @LogAnalysisTool.lua, lines 40-43.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SendAllInGameData]
LogAnalysisTool.LogAnalysisTool_SendAllInGameData = function()
  LogAnalysisTool._DoSend()
end

-- Original source @LogAnalysisTool.lua, lines 45-71.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_PakDstLogNameList]
LogAnalysisTool.LogAnalysisTool_PakDstLogNameList = function()
  if LogAnalysisTool._tgLogQueue == nil then
    return
  end
  local map = Facade.LocalTObjectAllocerManager:Relloc()
  for _, data in ipairs(LogAnalysisTool._tgLogQueue) do
    if data ~= nil and data.__name ~= nil then
      map[data.__name] = true
    end
  end
  local list = Facade.LocalTObjectAllocerManager:Relloc()
  for key, value in pairs(map) do
    table.insert(list, key)
  end
  local result = table.concat(list, ",")
  local data = pb.DstLogNameList:New()
  data.NameList = result
  table.insert(LogAnalysisTool._tgLogQueue, data)
  Facade.LocalTObjectAllocerManager:Free(list)
  Facade.LocalTObjectAllocerManager:Free(map)
  LogAnalysisTool._DoSend()
end

-- Original source @LogAnalysisTool.lua, lines 75-88.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:AddTglog]
LogAnalysisTool.LogAnalysisTool_AddTglog = function(tglogData)
  table.insert(LogAnalysisTool._tgLogQueue, tglogData)
  log("Add Tglog", tglogData.__name)
  if LogAnalysisTool._bIsInGame then
    log("Cur tglog will send after settlement.", tglogData.__name)
    return
  end
  if table.maxn(LogAnalysisTool._tgLogQueue) == 1 then
    Timer.DelayCall(TGLOG_SEND_DELAY_TIME, LogAnalysisTool._DoSend)
  end
end

-- Original source @LogAnalysisTool.lua, lines 90-140.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSettingsLog]
LogAnalysisTool.LogAnalysisTool_DoSendSettingsLog = function()
  local settingsInfoData = pb.SettingsInfo:New()
  settingsInfoData.FireWithOpenSights = recordLogData.SettingsInfo.FireWithOpenSights
  settingsInfoData.SightMode = recordLogData.SettingsInfo.SightMode
  settingsInfoData.BtnChangeView = recordLogData.SettingsInfo.BtnChangeView
  settingsInfoData.ControlMode = recordLogData.SettingsInfo.ControlMode
  settingsInfoData.IsLeanPeek = recordLogData.SettingsInfo.IsLeanPeek
  settingsInfoData.SettingLeanPeekMode = recordLogData.SettingsInfo.SettingLeanPeekMode
  settingsInfoData.IsPeekAutoScope = recordLogData.SettingsInfo.IsPeekAutoScope
  settingsInfoData.SettingSilentWalkInputMode = recordLogData.SettingsInfo.SettingSilentWalkInputMode
  settingsInfoData.SettingVaultTriggerMode = recordLogData.SettingsInfo.SettingVaultTriggerMode
  settingsInfoData.SettingSensitivityMode = recordLogData.SettingsInfo.SettingSensitivityMode
  settingsInfoData.SettingGyroOpenMode = recordLogData.SettingsInfo.SettingGyroOpenMode
  settingsInfoData.IsAimAssistOpen = recordLogData.SettingsInfo.IsAimAssistOpen
  settingsInfoData.EnableReloadOnAiming = recordLogData.SettingsInfo.EnableReloadOnAiming
  settingsInfoData.EnableAutoFire = recordLogData.SettingsInfo.EnableAutoFire
  settingsInfoData.CanFireOnQuickScopeOpen = recordLogData.SettingsInfo.CanFireOnQuickScopeOpen
  settingsInfoData.AbilityItemFireMode = recordLogData.SettingsInfo.AbilityItemFireMode
  settingsInfoData.ShotGunFireMode = recordLogData.SettingsInfo.ShotGunFireMode
  settingsInfoData.SRFireMode = recordLogData.SettingsInfo.SRFireMode
  settingsInfoData.IsSRInstantFire = recordLogData.SettingsInfo.IsSRInstantFire
  settingsInfoData.CanSwitchXPP = recordLogData.SettingsInfo.CanSwitchXPP
  settingsInfoData.FireBreakReload = recordLogData.SettingsInfo.FireBreakReload or 0
  settingsInfoData.IsAutoUpRun = recordLogData.SettingsInfo.IsAutoUpRun
  settingsInfoData.IsFireBtnRotated = recordLogData.SettingsInfo.IsFireBtnRotated
  settingsInfoData.IsAimBtnRotated = recordLogData.SettingsInfo.IsAimBtnRotated
  settingsInfoData.IsPeekBtnRotated = recordLogData.SettingsInfo.IsPeekBtnRotated
  settingsInfoData.IsCrouchBtnRotated = recordLogData.SettingsInfo.IsCrouchBtnRotated
  settingsInfoData.IsGyroScopeReverseX = recordLogData.SettingsInfo.IsGyroScopeReverseX
  settingsInfoData.IsGyroScopeReverseY = recordLogData.SettingsInfo.IsGyroScopeReverseY
  settingsInfoData.CarrierVehicleMode = recordLogData.SettingsInfo.CarrierVehicleMode
  settingsInfoData.MoveRunModeSOL = recordLogData.SettingsInfo.MoveRunModeSOL or 0
  settingsInfoData.MoveRunModeRaid = recordLogData.SettingsInfo.MoveRunModeRaid or 0
  settingsInfoData.MoveRunModeBattleField = recordLogData.SettingsInfo.MoveRunModeBattleField or 0
  settingsInfoData.MoveRunModeBreakthrought = recordLogData.SettingsInfo.MoveRunModeBreakthrought or 0
  settingsInfoData.QuickSPCustomPistol = recordLogData.SettingsInfo.QuickSPCustomPistol
  settingsInfoData.QuickSPCustomLightMachine = recordLogData.SettingsInfo.QuickSPCustomLightMachine
  settingsInfoData.QuickSPCustomSubmachine = recordLogData.SettingsInfo.QuickSPCustomSubmachine
  settingsInfoData.QuickSPCustomPrecisionShootingRifle = recordLogData.SettingsInfo.QuickSPCustomPrecisionShootingRifle
  settingsInfoData.QuickSPCustomSniper = recordLogData.SettingsInfo.QuickSPCustomSniper
  settingsInfoData.QuickSPCustomShotgun = recordLogData.SettingsInfo.QuickSPCustomShotgun
  settingsInfoData.QuickSPCustomRifle = recordLogData.SettingsInfo.QuickSPCustomRifle
  settingsInfoData.QuickSPCustomAbilityItem = recordLogData.SettingsInfo.QuickSPCustomAbilityItem
  settingsInfoData.FireWithOpenSights = recordLogData.SettingsInfo.FireWithOpenSights
  settingsInfoData.SensitivityChangeMode = recordLogData.SettingsInfo.SensitivityChangeMode
  if DFMGameTss ~= nil then
    settingsInfoData.SecReportData = DFMGameTss:GetSdkCoreData()
  end
  LogAnalysisTool.AddTglog(settingsInfoData)
end

-- Original source @LogAnalysisTool.lua, lines 142-182.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSensitityLog]
LogAnalysisTool.LogAnalysisTool_DoSendSensitityLog = function()
  local sensitityInfoData = pb.SettingSensitivity:New()
  sensitityInfoData.NormalVeer = recordLogData.SettingSensitivity.NormalVeer
  sensitityInfoData.NormalScope = recordLogData.SettingSensitivity.NormalScope
  sensitityInfoData.NormalMultiple2 = recordLogData.SettingSensitivity.NormalMultiple2
  sensitityInfoData.NormalMultiple3 = recordLogData.SettingSensitivity.NormalMultiple3
  sensitityInfoData.NormalMultiple4 = recordLogData.SettingSensitivity.NormalMultiple4
  sensitityInfoData.NormalMultiple5 = recordLogData.SettingSensitivity.NormalMultiple5
  sensitityInfoData.NormalMultipleOther = recordLogData.SettingSensitivity.NormalMultipleOther
  sensitityInfoData.FireVeer = recordLogData.SettingSensitivity.FireVeer
  sensitityInfoData.FireScope = recordLogData.SettingSensitivity.FireScope
  sensitityInfoData.FireMultiple2 = recordLogData.SettingSensitivity.FireMultiple2
  sensitityInfoData.FireMultiple3 = recordLogData.SettingSensitivity.FireMultiple3
  sensitityInfoData.FireMultiple4 = recordLogData.SettingSensitivity.FireMultiple4
  sensitityInfoData.FireMultiple5 = recordLogData.SettingSensitivity.FireMultiple5
  sensitityInfoData.FireMultipleOther = recordLogData.SettingSensitivity.FireMultipleOther
  sensitityInfoData.GyroVeer = recordLogData.SettingSensitivity.GyroVeer
  sensitityInfoData.GyroScope = recordLogData.SettingSensitivity.GyroScope
  sensitityInfoData.GyroMultiple2 = recordLogData.SettingSensitivity.GyroMultiple2
  sensitityInfoData.GyroMultiple3 = recordLogData.SettingSensitivity.GyroMultiple3
  sensitityInfoData.GyroMultiple4 = recordLogData.SettingSensitivity.GyroMultiple4
  sensitityInfoData.GyroMultiple5 = recordLogData.SettingSensitivity.GyroMultiple5
  sensitityInfoData.GyroMultipleOther = recordLogData.SettingSensitivity.GyroMultipleOther
  sensitityInfoData.GyroFireVeer = recordLogData.SettingSensitivity.GyroFireVeer
  sensitityInfoData.GyroFireScope = recordLogData.SettingSensitivity.GyroFireScope
  sensitityInfoData.GyroFireMultiple2 = recordLogData.SettingSensitivity.GyroFireMultiple2
  sensitityInfoData.GyroFireMultiple3 = recordLogData.SettingSensitivity.GyroFireMultiple3
  sensitityInfoData.GyroFireMultiple4 = recordLogData.SettingSensitivity.GyroFireMultiple4
  sensitityInfoData.GyroFireMultiple5 = recordLogData.SettingSensitivity.GyroFireMultiple5
  sensitityInfoData.GyroFireMultipleOther = recordLogData.SettingSensitivity.GyroFireMultipleOther
  if DFMGameTss ~= nil then
    sensitityInfoData.SecReportData = DFMGameTss:GetSdkCoreData()
  end
  LogAnalysisTool.AddTglog(sensitityInfoData)
end

-- Original source @LogAnalysisTool.lua, lines 184-190.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendMobileSensitityLog]
LogAnalysisTool.LogAnalysisTool_DoSendMobileSensitityLog = function(params)
  local sensitityInfoData = pb.SetUpMobile:New()
  for index, val in pairs(params) do
    sensitityInfoData[index] = params[index]
  end
  LogAnalysisTool.AddTglog(sensitityInfoData)
end

-- Original source @LogAnalysisTool.lua, lines 196-200.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetScopeOpenMode]
LogAnalysisTool.LogAnalysisTool_SetScopeOpenMode = function(sightMode)
  loginfo("LogAnalysisTool.SetSightMode()", sightMode)
  setdefault(sightMode, 0)
  recordLogData.SettingsInfo.SightMode = sightMode
end

-- Original source @LogAnalysisTool.lua, lines 204-212.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetBtnChangeView]
LogAnalysisTool.LogAnalysisTool_SetBtnChangeView = function(bIsOpen)
  loginfo("LogAnalysisTool.SetBtnChangeView()", bIsOpen)
  setdefault(bIsOpen, true)
  if bIsOpen then
    recordLogData.SettingsInfo.BtnChangeView = 1
  else
    recordLogData.SettingsInfo.BtnChangeView = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 216-220.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetControlMode]
LogAnalysisTool.LogAnalysisTool_SetControlMode = function(controlMode)
  loginfo("LogAnalysisTool.SetControlMode()", controlMode)
  setdefault(controlMode, 0)
  recordLogData.SettingsInfo.ControlMode = controlMode
end

-- Original source @LogAnalysisTool.lua, lines 224-232.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetIsLeanPeek]
LogAnalysisTool.LogAnalysisTool_SetIsLeanPeek = function(bIsOpen)
  loginfo("LogAnalysisTool.SetIsLeanPeek()", bIsOpen)
  setdefault(bIsOpen, true)
  if bIsOpen then
    recordLogData.SettingsInfo.IsLeanPeek = 1
  else
    recordLogData.SettingsInfo.IsLeanPeek = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 236-240.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingLeanPeekMode]
LogAnalysisTool.LogAnalysisTool_SetSettingLeanPeekMode = function(SettingLeanPeekMode)
  loginfo("LogAnalysisTool.SetSettingLeanPeekMode()", SettingLeanPeekMode)
  setdefault(SettingLeanPeekMode, 0)
  recordLogData.SettingsInfo.SettingLeanPeekMode = SettingLeanPeekMode
end

-- Original source @LogAnalysisTool.lua, lines 244-252.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetIsPeekAutoScope]
LogAnalysisTool.LogAnalysisTool_SetIsPeekAutoScope = function(bIsOpen)
  loginfo("LogAnalysisTool.SetIsPeekAutoScope()", bIsOpen)
  setdefault(bIsOpen, true)
  if bIsOpen then
    recordLogData.SettingsInfo.IsPeekAutoScope = 1
  else
    recordLogData.SettingsInfo.IsPeekAutoScope = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 256-260.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingSilentWalkInputMode]
LogAnalysisTool.LogAnalysisTool_SetSettingSilentWalkInputMode = function(SettingSilentWalkInputMode)
  loginfo("LogAnalysisTool.SetSettingSilentWalkInputMode()", SettingSilentWalkInputMode)
  setdefault(SettingSilentWalkInputMode, 0)
  recordLogData.SettingsInfo.SettingSilentWalkInputMode = SettingSilentWalkInputMode
end

-- Original source @LogAnalysisTool.lua, lines 264-273.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingVaultTriggerMode]
LogAnalysisTool.LogAnalysisTool_SetSettingVaultTriggerMode = function(SettingVaultTriggerMode)
  loginfo("LogAnalysisTool.SetSettingVaultTriggerMode()", SettingVaultTriggerMode)
  setdefault(SettingVaultTriggerMode, true)
  if SettingVaultTriggerMode then
    recordLogData.SettingsInfo.SettingVaultTriggerMode = 1
  else
    recordLogData.SettingsInfo.SettingVaultTriggerMode = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 277-280.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingGyroOpenMode]
LogAnalysisTool.LogAnalysisTool_SetSettingGyroOpenMode = function(mode)
  loginfo("LogAnalysisTool.SetSettingGyroOpenMode()", mode)
  recordLogData.SettingsInfo.SettingGyroOpenMode = mode
end

-- Original source @LogAnalysisTool.lua, lines 284-288.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingSensitivityMode]
LogAnalysisTool.LogAnalysisTool_SetSettingSensitivityMode = function(SettingSensitivityMode)
  loginfo("LogAnalysisTool.SetSettingSensitivityMode()", SettingSensitivityMode)
  setdefault(SettingSensitivityMode, 0)
  recordLogData.SettingsInfo.SettingSensitivityMode = SettingSensitivityMode
end

-- Original source @LogAnalysisTool.lua, lines 293-301.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsAimAssistOpen]
LogAnalysisTool.LogAnalysisTool_SetSettingIsAimAssistOpen = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsAimAssistOpen()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsAimAssistOpen = 1
  else
    recordLogData.SettingsInfo.IsAimAssistOpen = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 304-312.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingEnableReloadOnAiming]
LogAnalysisTool.LogAnalysisTool_SetSettingEnableReloadOnAiming = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingEnableReloadOnAiming()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.EnableReloadOnAiming = 1
  else
    recordLogData.SettingsInfo.EnableReloadOnAiming = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 315-323.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingEnableAutoFire]
LogAnalysisTool.LogAnalysisTool_SetSettingEnableAutoFire = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingEnableAutoFire()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.EnableAutoFire = 1
  else
    recordLogData.SettingsInfo.EnableAutoFire = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 326-334.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingCanFireOnQuickScopeOpen]
LogAnalysisTool.LogAnalysisTool_SetSettingCanFireOnQuickScopeOpen = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingCanFireOnQuickScopeOpen()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.CanFireOnQuickScopeOpen = 1
  else
    recordLogData.SettingsInfo.CanFireOnQuickScopeOpen = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 337-340.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingAbilityItemFireMode]
LogAnalysisTool.LogAnalysisTool_SetSettingAbilityItemFireMode = function(mode)
  loginfo("LogAnalysisTool.SetSettingAbilityItemFireMode()", mode)
  recordLogData.SettingsInfo.AbilityItemFireMode = mode
end

-- Original source @LogAnalysisTool.lua, lines 343-346.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingShotGunFireMode]
LogAnalysisTool.LogAnalysisTool_SetSettingShotGunFireMode = function(mode)
  loginfo("LogAnalysisTool.SetSettingShotGunFireMode()", mode)
  recordLogData.SettingsInfo.ShotGunFireMode = mode
end

-- Original source @LogAnalysisTool.lua, lines 350-353.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingSRFireMode]
LogAnalysisTool.LogAnalysisTool_SetSettingSRFireMode = function(mode)
  loginfo("LogAnalysisTool.SetSettingSRFireMode()", mode)
  recordLogData.SettingsInfo.SRFireMode = mode
end

-- Original source @LogAnalysisTool.lua, lines 356-364.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsSRInstantFire]
LogAnalysisTool.LogAnalysisTool_SetSettingIsSRInstantFire = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsSRInstantFire()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsSRInstantFire = 1
  else
    recordLogData.SettingsInfo.IsSRInstantFire = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 367-375.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingCanSwitchXPP]
LogAnalysisTool.LogAnalysisTool_SetSettingCanSwitchXPP = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingCanSwitchXPP()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.CanSwitchXPP = 1
  else
    recordLogData.SettingsInfo.CanSwitchXPP = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 378-381.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingFireBreakReload]
LogAnalysisTool.LogAnalysisTool_SetSettingFireBreakReload = function(mode)
  loginfo("LogAnalysisTool.SetSettingFireBreakReload()", mode)
  recordLogData.SettingsInfo.ShotGunFireMode = mode
end

-- Original source @LogAnalysisTool.lua, lines 384-392.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsAutoUpRun]
LogAnalysisTool.LogAnalysisTool_SetSettingIsAutoUpRun = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsAutoUpRun()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsAutoUpRun = 1
  else
    recordLogData.SettingsInfo.IsAutoUpRun = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 395-403.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsFireBtnRotated]
LogAnalysisTool.LogAnalysisTool_SetSettingIsFireBtnRotated = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsFireBtnRotated()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsFireBtnRotated = 1
  else
    recordLogData.SettingsInfo.IsFireBtnRotated = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 406-414.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsAimBtnRotated]
LogAnalysisTool.LogAnalysisTool_SetSettingIsAimBtnRotated = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsAimBtnRotated()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsAimBtnRotated = 1
  else
    recordLogData.SettingsInfo.IsAimBtnRotated = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 417-425.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsPeekBtnRotated]
LogAnalysisTool.LogAnalysisTool_SetSettingIsPeekBtnRotated = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsPeekBtnRotated()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsPeekBtnRotated = 1
  else
    recordLogData.SettingsInfo.IsPeekBtnRotated = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 428-436.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsCrouchBtnRotated]
LogAnalysisTool.LogAnalysisTool_SetSettingIsCrouchBtnRotated = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsCrouchBtnRotated()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsCrouchBtnRotated = 1
  else
    recordLogData.SettingsInfo.IsCrouchBtnRotated = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 439-447.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsGyroScopeReverseX]
LogAnalysisTool.LogAnalysisTool_SetSettingIsGyroScopeReverseX = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsGyroScopeReverseX()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsGyroScopeReverseX = 1
  else
    recordLogData.SettingsInfo.IsGyroScopeReverseX = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 450-458.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingIsGyroScopeReverseY]
LogAnalysisTool.LogAnalysisTool_SetSettingIsGyroScopeReverseY = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingIsGyroScopeReverseY()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.IsGyroScopeReverseY = 1
  else
    recordLogData.SettingsInfo.IsGyroScopeReverseY = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 461-464.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingCarrierVehicleMode]
LogAnalysisTool.LogAnalysisTool_SetSettingCarrierVehicleMode = function(mode)
  loginfo("LogAnalysisTool.SetSettingCarrierVehicleMode()", mode)
  recordLogData.SettingsInfo.CarrierVehicleMode = mode
end

-- Original source @LogAnalysisTool.lua, lines 467-470.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingMoveRunModeSOL]
LogAnalysisTool.LogAnalysisTool_SetSettingMoveRunModeSOL = function(mode)
  loginfo("LogAnalysisTool.SetSettingMoveRunModeSOL()", mode)
  recordLogData.SettingsInfo.MoveRunModeSOL = mode
end

-- Original source @LogAnalysisTool.lua, lines 473-476.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingMoveRunModeRaid]
LogAnalysisTool.LogAnalysisTool_SetSettingMoveRunModeRaid = function(mode)
  loginfo("LogAnalysisTool.SetSettingMoveRunModeRaid()", mode)
  recordLogData.SettingsInfo.MoveRunModeRaid = mode
end

-- Original source @LogAnalysisTool.lua, lines 479-482.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingMoveRunModeBattleField]
LogAnalysisTool.LogAnalysisTool_SetSettingMoveRunModeBattleField = function(mode)
  loginfo("LogAnalysisTool.SetSettingMoveRunModeBattleField()", mode)
  recordLogData.SettingsInfo.MoveRunModeBattleField = mode
end

-- Original source @LogAnalysisTool.lua, lines 485-488.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingMoveRunModeBreakthrought]
LogAnalysisTool.LogAnalysisTool_SetSettingMoveRunModeBreakthrought = function(mode)
  loginfo("LogAnalysisTool.SetSettingMoveRunModeBreakthrought()", mode)
  recordLogData.SettingsInfo.MoveRunModeBreakthrought = mode
end

-- Original source @LogAnalysisTool.lua, lines 491-494.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingFireWithOpenSights]
LogAnalysisTool.LogAnalysisTool_SetSettingFireWithOpenSights = function(mode)
  loginfo("LogAnalysisTool.SetSettingFireWithOpenSights()", mode)
  recordLogData.SettingsInfo.FireWithOpenSights = mode
end

-- Original source @LogAnalysisTool.lua, lines 498-506.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingQuickSPCustomPistol]
LogAnalysisTool.LogAnalysisTool_SetSettingQuickSPCustomPistol = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingQuickSPCustomPistol()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.QuickSPCustomPistol = 1
  else
    recordLogData.SettingsInfo.QuickSPCustomPistol = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 509-517.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingQuickSPCustomLightMachine]
LogAnalysisTool.LogAnalysisTool_SetSettingQuickSPCustomLightMachine = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingQuickSPCustomLightMachine()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.QuickSPCustomLightMachine = 1
  else
    recordLogData.SettingsInfo.QuickSPCustomLightMachine = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 520-528.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingQuickSPCustomSubmachine]
LogAnalysisTool.LogAnalysisTool_SetSettingQuickSPCustomSubmachine = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingQuickSPCustomSubmachine()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.QuickSPCustomSubmachine = 1
  else
    recordLogData.SettingsInfo.QuickSPCustomSubmachine = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 531-539.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingQuickSPCustomPrecisionShootingRifle]
LogAnalysisTool.LogAnalysisTool_SetSettingQuickSPCustomPrecisionShootingRifle = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingQuickSPCustomPrecisionShootingRifle()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.QuickSPCustomPrecisionShootingRifle = 1
  else
    recordLogData.SettingsInfo.QuickSPCustomPrecisionShootingRifle = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 542-550.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingQuickSPCustomSniper]
LogAnalysisTool.LogAnalysisTool_SetSettingQuickSPCustomSniper = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingQuickSPCustomSniper()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.QuickSPCustomSniper = 1
  else
    recordLogData.SettingsInfo.QuickSPCustomSniper = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 554-562.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingQuickSPCustomShotgun]
LogAnalysisTool.LogAnalysisTool_SetSettingQuickSPCustomShotgun = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingQuickSPCustomShotgun()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.QuickSPCustomShotgun = 1
  else
    recordLogData.SettingsInfo.QuickSPCustomShotgun = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 565-573.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingQuickSPCustomRifle]
LogAnalysisTool.LogAnalysisTool_SetSettingQuickSPCustomRifle = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingQuickSPCustomRifle()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.QuickSPCustomRifle = 1
  else
    recordLogData.SettingsInfo.QuickSPCustomRifle = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 576-584.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingQuickSPCustomAbilityItem]
LogAnalysisTool.LogAnalysisTool_SetSettingQuickSPCustomAbilityItem = function(isOpen)
  loginfo("LogAnalysisTool.SetSettingQuickSPCustomAbilityItem()", isOpen)
  setdefault(isOpen, false)
  if isOpen then
    recordLogData.SettingsInfo.QuickSPCustomAbilityItem = 1
  else
    recordLogData.SettingsInfo.QuickSPCustomAbilityItem = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 587-590.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSettingSensitivityChangeMode]
LogAnalysisTool.LogAnalysisTool_SetSettingSensitivityChangeMode = function(mode)
  loginfo("LogAnalysisTool.SetSettingSensitivityChangeMode()", mode)
  recordLogData.SettingsInfo.SensitivityChangeMode = mode
end

-- Original source @LogAnalysisTool.lua, lines 595-599.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetNormalVeer]
LogAnalysisTool.LogAnalysisTool_SetNormalVeer = function(NormalVeer)
  loginfo("LogAnalysisTool.SetNormalVeer()")
  setdefault(NormalVeer, 0)
  recordLogData.SettingSensitivity.NormalVeer = NormalVeer
end

-- Original source @LogAnalysisTool.lua, lines 602-606.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetFireVeer]
LogAnalysisTool.LogAnalysisTool_SetFireVeer = function(FireVeer)
  loginfo("LogAnalysisTool.SetFireVeer()")
  setdefault(FireVeer, 0)
  recordLogData.SettingSensitivity.FireVeer = FireVeer
end

-- Original source @LogAnalysisTool.lua, lines 609-613.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetGyroVeer]
LogAnalysisTool.LogAnalysisTool_SetGyroVeer = function(GyroVeer)
  loginfo("LogAnalysisTool.SetGyroVeer()")
  setdefault(GyroVeer, 0)
  recordLogData.SettingSensitivity.GyroVeer = GyroVeer
end

-- Original source @LogAnalysisTool.lua, lines 616-620.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetGyroFireVeer]
LogAnalysisTool.LogAnalysisTool_SetGyroFireVeer = function(GyroFireVeer)
  loginfo("LogAnalysisTool.SetGyroFireVeer()")
  setdefault(GyroFireVeer, 0)
  recordLogData.SettingSensitivity.GyroFireVeer = GyroFireVeer
end

-- Original source @LogAnalysisTool.lua, lines 623-633.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetNormalValueList]
LogAnalysisTool.LogAnalysisTool_SetNormalValueList = function(NormalList)
  loginfo("LogAnalysisTool.SetNormalValueList()")
  if NormalList then
    recordLogData.SettingSensitivity.NormalScope = NormalList:Get(0)
    recordLogData.SettingSensitivity.NormalMultiple2 = NormalList:Get(1)
    recordLogData.SettingSensitivity.NormalMultiple3 = NormalList:Get(2)
    recordLogData.SettingSensitivity.NormalMultiple4 = NormalList:Get(3)
    recordLogData.SettingSensitivity.NormalMultiple5 = NormalList:Get(4)
    recordLogData.SettingSensitivity.NormalMultipleOther = NormalList:Get(5)
  end
end

-- Original source @LogAnalysisTool.lua, lines 636-646.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetFireValueList]
LogAnalysisTool.LogAnalysisTool_SetFireValueList = function(FireList)
  loginfo("LogAnalysisTool.SetFireValueList()")
  if FireList then
    recordLogData.SettingSensitivity.FireScope = FireList:Get(0)
    recordLogData.SettingSensitivity.FireMultiple2 = FireList:Get(1)
    recordLogData.SettingSensitivity.FireMultiple3 = FireList:Get(2)
    recordLogData.SettingSensitivity.FireMultiple4 = FireList:Get(3)
    recordLogData.SettingSensitivity.FireMultiple5 = FireList:Get(4)
    recordLogData.SettingSensitivity.FireMultipleOther = FireList:Get(5)
  end
end

-- Original source @LogAnalysisTool.lua, lines 649-659.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetGroyNormalValueList]
LogAnalysisTool.LogAnalysisTool_SetGroyNormalValueList = function(GroyNormalList)
  loginfo("LogAnalysisTool.SetGroyNormalValueList()")
  if GroyNormalList then
    recordLogData.SettingSensitivity.GyroScope = GroyNormalList:Get(0)
    recordLogData.SettingSensitivity.GyroMultiple2 = GroyNormalList:Get(1)
    recordLogData.SettingSensitivity.GyroMultiple3 = GroyNormalList:Get(2)
    recordLogData.SettingSensitivity.GyroMultiple4 = GroyNormalList:Get(3)
    recordLogData.SettingSensitivity.GyroMultiple5 = GroyNormalList:Get(4)
    recordLogData.SettingSensitivity.GyroMultipleOther = GroyNormalList:Get(5)
  end
end

-- Original source @LogAnalysisTool.lua, lines 662-672.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetGroyFireValueList]
LogAnalysisTool.LogAnalysisTool_SetGroyFireValueList = function(GroyFireList)
  loginfo("LogAnalysisTool.SetGroyFireValueList()")
  if GroyFireList then
    recordLogData.SettingSensitivity.GyroFireScope = GroyFireList:Get(0)
    recordLogData.SettingSensitivity.GyroFireMultiple2 = GroyFireList:Get(1)
    recordLogData.SettingSensitivity.GyroFireMultiple3 = GroyFireList:Get(2)
    recordLogData.SettingSensitivity.GyroFireMultiple4 = GroyFireList:Get(3)
    recordLogData.SettingSensitivity.GyroFireMultiple5 = GroyFireList:Get(4)
    recordLogData.SettingSensitivity.GyroFireMultipleOther = GroyFireList:Get(5)
  end
end

-- Original source @LogAnalysisTool.lua, lines 676-681.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPlayerOutFitViewFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendPlayerOutFitViewFlowLog = function()
  log("DoSendPlayerOutFitViewFlowLog()")
  local playerOutfitViewFlowData = pb.PlayerOutfitViewFlow:New()
  playerOutfitViewFlowData.OutfitID = recordLogData.PlayerOutfitFlowData.OutfitID
  LogAnalysisTool.AddTglog(playerOutfitViewFlowData)
end

-- Original source @LogAnalysisTool.lua, lines 684-689.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPlayerOutFitApplyFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendPlayerOutFitApplyFlowLog = function()
  log("DoSendPlayerOutFitApplyFlowLog()")
  local playerOutfitApplyFlowData = pb.PlayerOutfitApplyFlow:New()
  playerOutfitApplyFlowData.OutfitID = recordLogData.PlayerOutfitFlowData.OutfitID
  LogAnalysisTool.AddTglog(playerOutfitApplyFlowData)
end

-- Original source @LogAnalysisTool.lua, lines 692-705.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPlayerOutFitModifyAGameFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendPlayerOutFitModifyAGameFlowLog = function()
  log("DoSendPlayerOutFitModifyAGameFlowLog()")
  local playerOutfitModifyAGameFlowData = pb.PlayerOutfitModifyAGameFlow:New()
  playerOutfitModifyAGameFlowData.OutfitID = recordLogData.PlayerOutfitFlowData.OutfitID
  playerOutfitModifyAGameFlowData.IsNotModify = recordLogData.PlayerOutfitFlowData.IsNotModify
  playerOutfitModifyAGameFlowData.IsModifiedWeapon = recordLogData.PlayerOutfitFlowData.IsModifiedWeapon
  playerOutfitModifyAGameFlowData.IsModifiedHelmet = recordLogData.PlayerOutfitFlowData.IsModifiedHelmet
  playerOutfitModifyAGameFlowData.IsModifiedBreastPlate = recordLogData.PlayerOutfitFlowData.IsModifiedBreastPlate
  playerOutfitModifyAGameFlowData.IsModifiedBag = recordLogData.PlayerOutfitFlowData.IsModifiedBag
  playerOutfitModifyAGameFlowData.IsModifiedChestHanging = recordLogData.PlayerOutfitFlowData.IsModifiedChestHanging
  playerOutfitModifyAGameFlowData.IsModifiedMedicine = recordLogData.PlayerOutfitFlowData.IsModifiedMedicine
  playerOutfitModifyAGameFlowData.IsModifiedOther = recordLogData.PlayerOutfitFlowData.IsModifiedOther
  LogAnalysisTool.AddTglog(playerOutfitModifyAGameFlowData)
end

-- Original source @LogAnalysisTool.lua, lines 707-723.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:AnalysisCarryAction]
LogAnalysisTool.LogAnalysisTool_AnalysisCarryAction = function(item, scrSlotType, destSlotType)
  if LogAnalysisTool.GetPlayerOutFitOutfitID() ~= 0 and LogAnalysisTool.GetPlayerOutFitIsNotModify() ~= 0 then
    local bScr = ItemHelperTool.IsContainerSlotType(scrSlotType) or scrSlotType == ESlotType.MainContainer
    local bDest = ItemHelperTool.IsContainerSlotType(destSlotType) or destSlotType == ESlotType.MainContainer
    if bScr and bDest then
      if item.itemMainType == EItemType.Medicine then
        LogAnalysisTool.SetPlayerOutFitIsModifiedMedicine(1)
      else
        LogAnalysisTool.SetPlayerOutFitIsModifiedOther(1)
      end
    end
  end
end

-- Original source @LogAnalysisTool.lua, lines 725-727.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPlayerOutFitIsModifiedMedicine]
LogAnalysisTool.LogAnalysisTool_SetPlayerOutFitIsModifiedMedicine = function(bIsModifiedMedicine)
  recordLogData.PlayerOutfitFlowData.IsModifiedMedicine = bIsModifiedMedicine
end

-- Original source @LogAnalysisTool.lua, lines 729-731.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPlayerOutFitIsModifiedOther]
LogAnalysisTool.LogAnalysisTool_SetPlayerOutFitIsModifiedOther = function(bIsModifiedOther)
  recordLogData.PlayerOutfitFlowData.IsModifiedOther = bIsModifiedOther
end

-- Original source @LogAnalysisTool.lua, lines 733-735.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetPlayerOutFitIsModifiedMedicine]
LogAnalysisTool.LogAnalysisTool_GetPlayerOutFitIsModifiedMedicine = function()
  return recordLogData.PlayerOutfitFlowData.IsModifiedMedicine
end

-- Original source @LogAnalysisTool.lua, lines 737-739.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetPlayerOutFitIsModifiedOther]
LogAnalysisTool.LogAnalysisTool_GetPlayerOutFitIsModifiedOther = function()
  return recordLogData.PlayerOutfitFlowData.IsModifiedOther
end

-- Original source @LogAnalysisTool.lua, lines 741-745.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ResetPlayerOutFitLogData]
LogAnalysisTool.LogAnalysisTool_ResetPlayerOutFitLogData = function()
  for key, data in pairs(recordLogData.PlayerOutfitFlowData) do
    recordLogData.PlayerOutfitFlowData[key] = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 747-749.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPlayerOutFitOutfitID]
LogAnalysisTool.LogAnalysisTool_SetPlayerOutFitOutfitID = function(outfitID)
  recordLogData.PlayerOutfitFlowData.OutfitID = outfitID
end

-- Original source @LogAnalysisTool.lua, lines 751-753.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPlayerOutFitIsNotModify]
LogAnalysisTool.LogAnalysisTool_SetPlayerOutFitIsNotModify = function(bIsNotModify)
  recordLogData.PlayerOutfitFlowData.IsNotModify = bIsNotModify
end

-- Original source @LogAnalysisTool.lua, lines 755-757.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetPlayerOutFitOutfitID]
LogAnalysisTool.LogAnalysisTool_GetPlayerOutFitOutfitID = function()
  return recordLogData.PlayerOutfitFlowData.OutfitID
end

-- Original source @LogAnalysisTool.lua, lines 759-761.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetPlayerOutFitIsNotModify]
LogAnalysisTool.LogAnalysisTool_GetPlayerOutFitIsNotModify = function()
  return recordLogData.PlayerOutfitFlowData.IsNotModify
end

-- Original source @LogAnalysisTool.lua, lines 763-775.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPlayerOutFitModified]
LogAnalysisTool.LogAnalysisTool_SetPlayerOutFitModified = function(slotType, bDiff)
  if slotType == ESlotType.MainWeaponLeft or slotType == ESlotType.MainWeaponRight then
    recordLogData.PlayerOutfitFlowData.IsModifiedWeapon = bDiff
  elseif slotType == ESlotType.Helmet then
    recordLogData.PlayerOutfitFlowData.IsModifiedHelmet = bDiff
  elseif slotType == ESlotType.BreastPlate then
    recordLogData.PlayerOutfitFlowData.IsModifiedBreastPlate = bDiff
  elseif slotType == ESlotType.Bag then
    recordLogData.PlayerOutfitFlowData.IsModifiedBag = bDiff
  elseif slotType == ESlotType.ChestHanging then
    recordLogData.PlayerOutfitFlowData.IsModifiedChestHanging = bDiff
  end
end

-- Original source @LogAnalysisTool.lua, lines 789-815.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendActivityClientReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendActivityClientReportLog = function(Time, TabID, ActivityID, LeavingWay, GameMode, ActivityName, ActivitySort)
  if GameMode == nil then
    if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
      GameMode = 1
    else
      GameMode = 2
    end
  end
  if ActivityName == nil and ActivityID ~= nil then
    local actIDNum = tonumber(ActivityID)
    if actIDNum and Server and Server.ActivityServer and Server.ActivityServer.GetActivityName then
      ActivityName = Server.ActivityServer:GetActivityName(actIDNum)
    end
  end
  loginfo("[DoSendActivityClientReportLog]", Time, TabID, ActivityID, LeavingWay, GameMode, ActivityName, ActivitySort)
  local activityClientReport = pb.ActivityClientReport:New()
  activityClientReport.Time = Time
  activityClientReport.TabID = TabID
  activityClientReport.ActivityID = ActivityID
  activityClientReport.LeavingWay = LeavingWay
  activityClientReport.GameMode = GameMode
  activityClientReport.ActivityName = ActivityName
  activityClientReport.ActivitySort = ActivitySort
  LogAnalysisTool.AddTglog(activityClientReport)
end

-- Original source @LogAnalysisTool.lua, lines 827-860.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendActivityClientCustomReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendActivityClientCustomReportLog = function(Time, ActivityID, GameMode, ActivityName, ActivitySort, Content, ConnectedID, ID, Value)
  if GameMode == nil then
    local currentGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    if currentGameFlow == EGameFlowStageType.SafeHouse or currentGameFlow == EGameFlowStageType.LobbySOLChallenge then
      GameMode = 1
    else
      GameMode = 2
    end
  end
  local activityName = ActivityName or ""
  if ActivityName == nil and ActivityID ~= nil then
    local actIDNum = tonumber(ActivityID)
    if actIDNum and Server and Server.ActivityServer and Server.ActivityServer.GetActivityName then
      local serverActivityName = Server.ActivityServer:GetActivityName(actIDNum)
      if serverActivityName ~= nil then
        activityName = tostring(serverActivityName)
      end
    end
  end
  loginfo("[DoSendActivityClientCustomReportLog]", Time, ActivityID, GameMode, activityName, ActivitySort, Content, ConnectedID, ID, Value)
  local activityClientCustomReport = pb.ActivityClientCustomReport:New()
  activityClientCustomReport.Time = Time
  activityClientCustomReport.ActivityID = ActivityID
  activityClientCustomReport.GameMode = GameMode
  activityClientCustomReport.ActivityName = activityName
  activityClientCustomReport.ActivitySort = ActivitySort
  activityClientCustomReport.Content = Content
  activityClientCustomReport.ConnectedID = ConnectedID
  activityClientCustomReport.ID = ID
  activityClientCustomReport.Value = Value
  LogAnalysisTool.AddTglog(activityClientCustomReport)
end

-- Original source @LogAnalysisTool.lua, lines 863-873.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendActivityClientSBCReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendActivityClientSBCReportLog = function(ActivityID, NameID, Sequence, Channel, StayTime, ReportTime)
  loginfo("[DoSendActivityClientSBCReportLog]", ActivityID, NameID, Sequence, Channel, StayTime, ReportTime)
  local activityClientSBCReport = pb.ActivityClientSBCReport:New()
  activityClientSBCReport.ActivityID = ActivityID
  activityClientSBCReport.NameID = NameID
  activityClientSBCReport.Sequence = Sequence
  activityClientSBCReport.Channel = Channel
  activityClientSBCReport.StayTime = StayTime
  activityClientSBCReport.ReportTime = ReportTime
  LogAnalysisTool.AddTglog(activityClientSBCReport)
end

-- Original source @LogAnalysisTool.lua, lines 878-886.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSettlementGuideVideoClientReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendSettlementGuideVideoClientReportLog = function(playVideoID, playVideoType, playVideoDuration, isVideoPlayFinished, isHDWithGamePad)
  local settlementGuideVideoClientReport = pb.SettlementGuideVideoClientReport:New()
  settlementGuideVideoClientReport.PlayVideoID = playVideoID
  settlementGuideVideoClientReport.PlayVideoType = playVideoType
  settlementGuideVideoClientReport.PlayVideoDuration = playVideoDuration
  settlementGuideVideoClientReport.IsVideoPlayFinished = isVideoPlayFinished
  settlementGuideVideoClientReport.IsHDWithGamePad = isHDWithGamePad
  LogAnalysisTool.AddTglog(settlementGuideVideoClientReport)
end

-- Original source @LogAnalysisTool.lua, lines 889-893.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendGuideEvacuationPointInstructReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendGuideEvacuationPointInstructReportLog = function(evacuationType)
  local log = pb.GuideEvacuationPointInstructReport:New()
  log.EvacuationType = evacuationType
  LogAnalysisTool.AddTglog(log)
end

-- Original source @LogAnalysisTool.lua, lines 906-913.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendStoreViewPageReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendStoreViewPageReportLog = function(PageID, PageParam, ViewType, ViewID)
  local storeViewPage = pb.StoreViewPageFlow:New()
  storeViewPage.PageID = PageID
  storeViewPage.PageParam = PageParam
  storeViewPage.ViewType = ViewType
  storeViewPage.ViewID = ViewID
  LogAnalysisTool.AddTglog(storeViewPage)
end

-- Original source @LogAnalysisTool.lua, lines 920-927.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendStoreBannerEventReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendStoreBannerEventReportLog = function(BannerArea, BindID, BindName, EventType)
  local storeBannerEvent = pb.StoreBannerEventFlow:New()
  storeBannerEvent.BannerArea = BannerArea
  storeBannerEvent.BindID = BindID
  storeBannerEvent.BindName = tostring(BindName)
  storeBannerEvent.EventType = EventType
  LogAnalysisTool.AddTglog(storeBannerEvent)
end

-- Original source @LogAnalysisTool.lua, lines 936-945.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendStoreViewDetailEventReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendStoreViewDetailEventReportLog = function(BindType, BindID, EventType, EventParam, PayType, PayParam)
  local storeViewDetailEvent = pb.StoreViewDetailEventFlow:New()
  storeViewDetailEvent.BindType = BindType
  storeViewDetailEvent.BindID = BindID
  storeViewDetailEvent.EventType = EventType
  storeViewDetailEvent.EventParam = EventParam
  storeViewDetailEvent.PayType = PayType
  storeViewDetailEvent.PayParam = PayParam
  LogAnalysisTool.AddTglog(storeViewDetailEvent)
end

-- Original source @LogAnalysisTool.lua, lines 951-957.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendStoreVideoEventReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendStoreVideoEventReportLog = function(VideoArea, VideoKey, EventType)
  local storeVideoEvent = pb.StoreVideoEventFlow:New()
  storeVideoEvent.VideoArea = VideoArea
  storeVideoEvent.VideoKey = VideoKey
  storeVideoEvent.EventType = EventType
  LogAnalysisTool.AddTglog(storeVideoEvent)
end

-- Original source @LogAnalysisTool.lua, lines 962-967.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLuckyNestSelectReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendLuckyNestSelectReportLog = function(BirdNestId, BirdEggid)
  local LuckyNestSelectEvent = pb.ShopLuckyNestClickFlow:New()
  LuckyNestSelectEvent.BirdNestID = BirdNestId
  LuckyNestSelectEvent.BirdEggID = BirdEggid
  LogAnalysisTool.AddTglog(LuckyNestSelectEvent)
end

-- Original source @LogAnalysisTool.lua, lines 973-983.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendStoreRechargePageEventReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendStoreRechargePageEventReportLog = function(ClickGear, ProductID)
  if ClickGear == nil or ClickGear == "" then
    ClickGear = 0
  end
  local reprotClickGear = string.format("%.2f", ClickGear)
  local storeRechargePageEvent = pb.StoreRechargePageEventFlow:New()
  storeRechargePageEvent.ClickGear = reprotClickGear
  storeRechargePageEvent.ProductID = ProductID or ""
  LogAnalysisTool.AddTglog(storeRechargePageEvent)
end

-- Original source @LogAnalysisTool.lua, lines 985-996.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendStoreMoneyFlow]
LogAnalysisTool.LogAnalysisTool_DoSendStoreMoneyFlow = function(AfterMoneyNew, IMoneyNew, OnlyChargeMoney, PlayerLevel, SubReason)
  local moenyflow = pb.MoneyFlow:New()
  moenyflow.IMoneyType = 17888808888
  moenyflow.AddOrReduce = 0
  moenyflow.AfterMoneyNew = AfterMoneyNew
  moenyflow.IMoneyNew = IMoneyNew
  moenyflow.Level = PlayerLevel
  moenyflow.Reason = 888
  moenyflow.SubReason = SubReason or 0
  moenyflow.OnlyChargeMoney = OnlyChargeMoney
  LogAnalysisTool.AddTglog(moenyflow)
end

-- Original source @LogAnalysisTool.lua, lines 1006-1016.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendStorePaddedGoodsEventReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendStorePaddedGoodsEventReportLog = function(LotteryID, MandelID, MandelKeyID, MandelNumPrice, MandelKeyNumPrice, BuyResult, BuyFaildReason)
  local storePaddedGoodsEvent = pb.StorePaddedGoodsEvent:New()
  storePaddedGoodsEvent.LotteryID = LotteryID
  storePaddedGoodsEvent.MandelID = MandelID
  storePaddedGoodsEvent.MandelKeyID = MandelKeyID
  storePaddedGoodsEvent.MandelNumPrice = MandelNumPrice
  storePaddedGoodsEvent.MandelKeyNumPrice = MandelKeyNumPrice
  storePaddedGoodsEvent.BuyResult = BuyResult
  storePaddedGoodsEvent.BuyFaildReason = BuyFaildReason
  LogAnalysisTool.AddTglog(storePaddedGoodsEvent)
end

-- Original source @LogAnalysisTool.lua, lines 1030-1056.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLiteDownloadEvent]
LogAnalysisTool.LogAnalysisTool_DoSendLiteDownloadEvent = function(QuestID, ModuleKey, DownloadStyle, DownloadTrigger, DownloadResult, DownloadedAllQuestID, ErrorCode, DeviceName, DiskSpace)
  local downloadEvent = pb.LiteDownloadEvent:New()
  downloadEvent.QuestID = QuestID
  downloadEvent.ModuleKey = ModuleKey
  downloadEvent.DownloadStyle = DownloadStyle
  downloadEvent.DownloadTrigger = DownloadTrigger
  downloadEvent.DownloadedAllQuestID = DownloadedAllQuestID
  downloadEvent.ErrorCode = ErrorCode
  downloadEvent.DeviceName = DeviceName
  downloadEvent.DiskSpace = DiskSpace
  if PLATFORM_WINDOWS then
    downloadEvent.PlatID = 2
  elseif PLATFORM_ANDROID then
    downloadEvent.PlatID = 1
  elseif PLATFORM_OPENHARMONY then
    downloadEvent.PlatID = 12
  elseif PLATFORM_IOS then
    downloadEvent.PlatID = 0
  elseif IsXboxSeries() then
    downloadEvent.PlatID = 9
  elseif IsPS5Family() then
    downloadEvent.PlatID = 8
  end
  LogAnalysisTool.AddTglog(downloadEvent)
end

-- Original source @LogAnalysisTool.lua, lines 1063-1099.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLiteDownloadEventPC]
LogAnalysisTool.LogAnalysisTool_DoSendLiteDownloadEventPC = function(ModuleKey, DownloadStyle, DownloadTrigger)
  if not PLATFORM_WINDOWS then
    return
  end
  if not Facade.ModuleManager:IsModuleValid("WeGameSDK") or not Facade.ModuleManager:IsModuleValid("DFOnlineService") then
    return
  end
  if VersionUtil.IsGameChannelSteam() then
    local dlcID
    if Module.WeGameSDK:IsExpansionDLC(ModuleKey) then
      dlcID = ModuleKey
    else
      dlcID = Module.WeGameSDK:ConvertModuleNameToSteamDLCID(ModuleKey)
    end
    local ModuleNames = Module.WeGameSDK:ConvertSteamDLCIDToModuleNames(dlcID)
    if 0 < #ModuleNames then
      for i, v in pairs(ModuleNames) do
        LogAnalysisTool._DoAddLiteDownloadEventPC(v, DownloadStyle, DownloadTrigger)
      end
    end
  else
    LogAnalysisTool._DoAddLiteDownloadEventPC(ModuleKey, DownloadStyle, DownloadTrigger)
  end
end

-- Original source @LogAnalysisTool.lua, lines 1101-1114.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_DoAddLiteDownloadEventPC]
LogAnalysisTool.LogAnalysisTool_DoAddLiteDownloadEventPC = function(ModuleKey, DownloadStyle, DownloadTrigger)
  local downloadEvent = pb.LiteDownloadEvent:New()
  downloadEvent.ModuleKey = ModuleKey
  downloadEvent.DownloadStyle = DownloadStyle
  downloadEvent.DownloadTrigger = DownloadTrigger
  downloadEvent.PlatID = 2
  LogAnalysisTool.AddTglog(downloadEvent)
end

-- Original source @LogAnalysisTool.lua, lines 1116-1132.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLiteDownloadFinishedEventPC]
LogAnalysisTool.LogAnalysisTool_DoSendLiteDownloadFinishedEventPC = function(ModuleKey, DownloadResult)
  if not PLATFORM_WINDOWS then
    return
  end
  local downloadEvent = pb.LiteDownloadEvent:New()
  downloadEvent.ModuleKey = ModuleKey
  downloadEvent.DownloadResult = DownloadResult
  downloadEvent.PlatID = 2
  LogAnalysisTool.AddTglog(downloadEvent)
end

-- Original source @LogAnalysisTool.lua, lines 1137-1142.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendClickBtnOpenWeaponAttrLog]
LogAnalysisTool.LogAnalysisTool_DoSendClickBtnOpenWeaponAttrLog = function()
  local weaponDetailPageClickFlow = pb.WeaponDetailPageClickFlow:New()
  weaponDetailPageClickFlow.WeaponID = recordLogData.WeaponDetailPageClickFlow.WeaponID
  weaponDetailPageClickFlow.IsEffectiveClick = recordLogData.WeaponDetailPageClickFlow.IsEffectiveClick
  LogAnalysisTool.AddTglog(weaponDetailPageClickFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1144-1146.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetWeaponAttiPageWeaponID]
LogAnalysisTool.LogAnalysisTool_SetWeaponAttiPageWeaponID = function(weaponId)
  recordLogData.WeaponDetailPageClickFlow.WeaponID = weaponId
end

-- Original source @LogAnalysisTool.lua, lines 1150-1155.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendOpenUILog]
LogAnalysisTool.LogAnalysisTool_DoSendOpenUILog = function(fromUI)
  local pagesMayWithDetailClickFlow = pb.PagesMayWithDetailClickFlow:New()
  pagesMayWithDetailClickFlow.PageID = fromUI
  LogAnalysisTool.AddTglog(pagesMayWithDetailClickFlow)
  log("[Add Tglog] DoSendOpenUILog", pagesMayWithDetailClickFlow.PageID)
end

-- Original source @LogAnalysisTool.lua, lines 1159-1161.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetCurHaveItemDetailUI]
LogAnalysisTool.LogAnalysisTool_SetCurHaveItemDetailUI = function(fromUI)
  recordLogData.ItemDetailInfo.FromUI = fromUI
end

-- Original source @LogAnalysisTool.lua, lines 1164-1166.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ClearCurHaveItemDetailUI]
LogAnalysisTool.LogAnalysisTool_ClearCurHaveItemDetailUI = function()
  recordLogData.ItemDetailInfo.FromUI = LogAnalysisTool.EItemDetailFromUIType.Unknow
end

-- Original source @LogAnalysisTool.lua, lines 1169-1171.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetCurCurHaveItemDetailUI]
LogAnalysisTool.LogAnalysisTool_GetCurCurHaveItemDetailUI = function()
  return recordLogData.ItemDetailInfo.FromUI
end

-- Original source @LogAnalysisTool.lua, lines 1175-1177.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetCurItemDetailItemId]
LogAnalysisTool.LogAnalysisTool_SetCurItemDetailItemId = function(itemId)
  recordLogData.ItemDetailInfo.CurItemId = itemId
end

-- Original source @LogAnalysisTool.lua, lines 1180-1187.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendOpenItemDetailUILog]
LogAnalysisTool.LogAnalysisTool_DoSendOpenItemDetailUILog = function(itemId)
  local detailPagesClickFlow = pb.DetailPagesClickFlow:New()
  detailPagesClickFlow.PageID = recordLogData.ItemDetailInfo.FromUI
  detailPagesClickFlow.ItemId = itemId
  LogAnalysisTool.AddTglog(detailPagesClickFlow)
  LogAnalysisTool._CheckFromUI()
  log("[Add Tglog] DoSendOpenItemDetailUILog", detailPagesClickFlow.PageID, detailPagesClickFlow.ItemId)
end

-- Original source @LogAnalysisTool.lua, lines 1191-1200.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendOpenItemSourceUILog]
LogAnalysisTool.LogAnalysisTool_DoSendOpenItemSourceUILog = function(btnType)
  local popupClickFlow = pb.PopupClickFlow:New()
  popupClickFlow.PopupType = Module.ItemDetail.Config.EItemDetailPopUIType.Source
  popupClickFlow.PageID = recordLogData.ItemDetailInfo.FromUI
  popupClickFlow.ItemId = recordLogData.ItemDetailInfo.CurItemId
  popupClickFlow.FunctionBtnID = btnType
  LogAnalysisTool.AddTglog(popupClickFlow)
  LogAnalysisTool._CheckFromUI()
  log("[Add Tglog] DoSendOpenItemSourceUILog", popupClickFlow.PopupType, popupClickFlow.PageID, popupClickFlow.ItemId, popupClickFlow.FunctionBtnID)
end

-- Original source @LogAnalysisTool.lua, lines 1204-1213.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendOpenItemUsePlaceUILog]
LogAnalysisTool.LogAnalysisTool_DoSendOpenItemUsePlaceUILog = function(btnType)
  local popupClickFlow = pb.PopupClickFlow:New()
  popupClickFlow.PopupType = Module.ItemDetail.Config.EItemDetailPopUIType.UsePlace
  popupClickFlow.PageID = recordLogData.ItemDetailInfo.FromUI
  popupClickFlow.ItemId = recordLogData.ItemDetailInfo.CurItemId
  popupClickFlow.FunctionBtnID = btnType
  LogAnalysisTool.AddTglog(popupClickFlow)
  LogAnalysisTool._CheckFromUI()
  log("[Add Tglog] DoSendOpenItemUsePlaceUILog", popupClickFlow.PopupType, popupClickFlow.PageID, popupClickFlow.ItemId, popupClickFlow.FunctionBtnID)
end

-- Original source @LogAnalysisTool.lua, lines 1217-1229.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendJumpItemSourceUILog]
LogAnalysisTool.LogAnalysisTool_DoSendJumpItemSourceUILog = function(btnType)
  local pageJumpFlow = pb.PageJumpFlow:New()
  pageJumpFlow.PopupType = Module.ItemDetail.Config.EItemDetailPopUIType.Source
  pageJumpFlow.PageID = recordLogData.ItemDetailInfo.FromUI
  pageJumpFlow.ItemId = recordLogData.ItemDetailInfo.CurItemId
  pageJumpFlow.FunctionBtnID = btnType
  if DFMGameTss ~= nil then
    pageJumpFlow.SecReportData = DFMGameTss:GetSdkCoreData()
  end
  LogAnalysisTool.AddTglog(pageJumpFlow)
  LogAnalysisTool._CheckFromUI()
  log("[Add Tglog] DoSendJumpItemSourceUILog", pageJumpFlow.PopupType, pageJumpFlow.PageID, pageJumpFlow.ItemId, pageJumpFlow.FunctionBtnID)
end

-- Original source @LogAnalysisTool.lua, lines 1232-1241.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendJumpItemUsePlaceUILog]
LogAnalysisTool.LogAnalysisTool_DoSendJumpItemUsePlaceUILog = function(btnType)
  local pageJumpFlow = pb.PageJumpFlow:New()
  pageJumpFlow.PopupType = Module.ItemDetail.Config.EItemDetailPopUIType.UsePlace
  pageJumpFlow.PageID = recordLogData.ItemDetailInfo.FromUI
  pageJumpFlow.ItemId = recordLogData.ItemDetailInfo.CurItemId
  pageJumpFlow.FunctionBtnID = btnType
  LogAnalysisTool.AddTglog(pageJumpFlow)
  LogAnalysisTool._CheckFromUI()
  log("[Add Tglog] DoSendJumpItemUsePlaceUILog", pageJumpFlow.PopupType, pageJumpFlow.PageID, pageJumpFlow.ItemId, pageJumpFlow.FunctionBtnID)
end

-- Original source @LogAnalysisTool.lua, lines 1243-1247.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_CheckFromUI]
LogAnalysisTool.LogAnalysisTool_CheckFromUI = function()
  if recordLogData.ItemDetailInfo.FromUI == LogAnalysisTool.EItemDetailFromUIType.Unknow then
    logwarning("[Add Tglog] LogAnalysisTool._CheckFromUI, cur item detail from ui is nil")
  end
end

-- Original source @LogAnalysisTool.lua, lines 1256-1263.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SignMatchMapInfo]
LogAnalysisTool.LogAnalysisTool_SignMatchMapInfo = function(modeIdList, groupId, gameMode)
end

-- Original source @LogAnalysisTool.lua, lines 1268-1278.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSelectionWeaponClickFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendSelectionWeaponClickFlowLog = function()
  local weaponClickFlow = pb.WeaponClickFlow:New()
  weaponClickFlow.TypID = recordLogData.WeaponClickFlow.TypID
  weaponClickFlow.WeaponID = recordLogData.WeaponClickFlow.WeaponID
  weaponClickFlow.ClickID = recordLogData.WeaponClickFlow.ClickID
  weaponClickFlow.BagID = recordLogData.WeaponClickFlow.BagID
  if DFMGameTss ~= nil then
    weaponClickFlow.SecReportData = DFMGameTss:GetSdkCoreData()
  end
  LogAnalysisTool.AddTglog(weaponClickFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1280-1282.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSelectionWeaponID]
LogAnalysisTool.LogAnalysisTool_SetSelectionWeaponID = function(weaponId)
  recordLogData.WeaponClickFlow.WeaponID = weaponId
end

-- Original source @LogAnalysisTool.lua, lines 1284-1286.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSelectionBagID]
LogAnalysisTool.LogAnalysisTool_SetSelectionBagID = function(bagId)
  recordLogData.WeaponClickFlow.BagID = bagId
end

-- Original source @LogAnalysisTool.lua, lines 1288-1290.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSelectionTypID]
LogAnalysisTool.LogAnalysisTool_SetSelectionTypID = function(armedForceMode)
  recordLogData.WeaponClickFlow.TypID = armedForceMode
end

-- Original source @LogAnalysisTool.lua, lines 1292-1294.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetSelectionButtonID]
LogAnalysisTool.LogAnalysisTool_SetSelectionButtonID = function(buttonId)
  recordLogData.WeaponClickFlow.ClickID = buttonId
end

-- Original source @LogAnalysisTool.lua, lines 1299-1308.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendMallClickFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendMallClickFlowLog = function()
  local mallClickFlow = pb.MallClickFlow:New()
  mallClickFlow.ExchangeType = recordLogData.MallClickFlow.ExchangeType
  mallClickFlow.EntranceType = recordLogData.MallClickFlow.EntranceType
  mallClickFlow.BuyItemId = recordLogData.MallClickFlow.BuyItemId
  mallClickFlow.BuyItemNum = recordLogData.MallClickFlow.BuyItemNum
  mallClickFlow.CostItemId = recordLogData.MallClickFlow.CostItemId
  mallClickFlow.CostItemNum = recordLogData.MallClickFlow.CostItemNum
  LogAnalysisTool.AddTglog(mallClickFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1310-1317.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetMallClickInfo]
LogAnalysisTool.LogAnalysisTool_SetMallClickInfo = function(exchangeType, entranceType, buyItemId, buyItemNum)
  recordLogData.MallClickFlow.ExchangeType = exchangeType
  recordLogData.MallClickFlow.EntranceType = entranceType
  recordLogData.MallClickFlow.BuyItemId = buyItemId
  recordLogData.MallClickFlow.BuyItemNum = buyItemNum
end

-- Original source @LogAnalysisTool.lua, lines 1322-1327.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendAuctionPlayerSearchPropFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendAuctionPlayerSearchPropFlowLog = function(PropID)
  local auctionPlayerSearchPropFlow = pb.AuctionPlayerSearchPropFlow:New()
  auctionPlayerSearchPropFlow.PropID = PropID
  LogAnalysisTool.AddTglog(auctionPlayerSearchPropFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1332-1337.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendAuctionEnterCountFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendAuctionEnterCountFlowLog = function()
  local auctionEnterCountFlow = pb.AuctionEnterCountFlow:New()
  auctionEnterCountFlow.PlayerID = 0
  LogAnalysisTool.AddTglog(auctionEnterCountFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1342-1348.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendAuctionShelveFeeErrorLog]
LogAnalysisTool.LogAnalysisTool_DoSendAuctionShelveFeeErrorLog = function(errStr, propID)
  local auctionErrorFlow = pb.AuctionErrorFlow:New()
  auctionErrorFlow.AuctionErrorEvent = 6
  auctionErrorFlow.ErrMsg = errStr
  auctionErrorFlow.PropID = propID
  LogAnalysisTool.AddTglog(auctionErrorFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1354-1361.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendMarketClientActionLog]
LogAnalysisTool.LogAnalysisTool_DoSendMarketClientActionLog = function(marketClientActionType)
  if not marketClientActionType then
    return
  end
  local marketClientActionFlow = pb.MarketClientActionFlow:New()
  marketClientActionFlow.Scene = marketClientActionType
  LogAnalysisTool.AddTglog(marketClientActionFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1364-1376.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendMarketScreeningParamsLog]
LogAnalysisTool.LogAnalysisTool_DoSendMarketScreeningParamsLog = function(mysticalSkinId, screeningParams)
  local marketClientSkinFilterFlow = pb.MarketClientSkinFilterFlow:New()
  marketClientSkinFilterFlow.PropID = mysticalSkinId
  marketClientSkinFilterFlow.Rarity = screeningParams and screeningParams.rarityId
  marketClientSkinFilterFlow.WearLow = screeningParams and screeningParams.minWear
  marketClientSkinFilterFlow.WearHigh = screeningParams and screeningParams.maxWear
  marketClientSkinFilterFlow.MaterialId1 = screeningParams and screeningParams.materialIds and screeningParams.materialIds[1] or 0
  marketClientSkinFilterFlow.MaterialId2 = screeningParams and screeningParams.materialIds and screeningParams.materialIds[2] or 0
  marketClientSkinFilterFlow.ColorId1 = screeningParams and screeningParams.colorIds and screeningParams.colorIds[1] or 0
  marketClientSkinFilterFlow.ColorId2 = screeningParams and screeningParams.colorIds and screeningParams.colorIds[2] or 0
  marketClientSkinFilterFlow.SpecialTypeId = screeningParams and screeningParams.specialTypeId
  LogAnalysisTool.AddTglog(marketClientSkinFilterFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1380-1394.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPresetTipLog]
LogAnalysisTool.LogAnalysisTool_DoSendPresetTipLog = function()
  local presetTip = pb.PresetTip:New()
  presetTip.IsTipShow = recordLogData.PresetTip.IsTipShow
  presetTip.IsIgnoreTip = recordLogData.PresetTip.IsIgnoreTip
  presetTip.TipSafeBoxNotClear = recordLogData.PresetTip.TipSafeBoxNotClear
  presetTip.TipBagNoSpace = recordLogData.PresetTip.TipBagNoSpace
  presetTip.TipNoHealthMedicine = recordLogData.PresetTip.TipNoHealthMedicine
  presetTip.TipNoStatusMedicine = recordLogData.PresetTip.TipNoStatusMedicine
  presetTip.TipNoArmorMedicine = recordLogData.PresetTip.TipNoArmorMedicine
  presetTip.TipNoBullet = recordLogData.PresetTip.TipNoBullet
  presetTip.TipBreastPlateHealth = recordLogData.PresetTip.TipBreastPlateHealth
  presetTip.TipHelmetHealth = recordLogData.PresetTip.TipHelmetHealth
  LogAnalysisTool.AddTglog(presetTip)
  LogAnalysisTool.ReSetPresetTipValue()
end

-- Original source @LogAnalysisTool.lua, lines 1396-1400.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPresetTipValueByStr]
LogAnalysisTool.LogAnalysisTool_SetPresetTipValueByStr = function(str, value)
  if recordLogData.PresetTip[str] then
    recordLogData.PresetTip[str] = value
  end
end

-- Original source @LogAnalysisTool.lua, lines 1402-1406.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ReSetPresetTipValue]
LogAnalysisTool.LogAnalysisTool_ReSetPresetTipValue = function()
  for key, value in pairs(recordLogData.PresetTip) do
    recordLogData.PresetTip[key] = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 1410-1432.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPresetModuleUseLog]
LogAnalysisTool.LogAnalysisTool_DoSendPresetModuleUseLog = function()
  local presetModuleUse = pb.PresetModuleUse:New()
  presetModuleUse.TakeMedicine = recordLogData.PresetModuleUse.TakeMedicine
  presetModuleUse.CheckBag = recordLogData.PresetModuleUse.CheckBag
  presetModuleUse.Preset2Deposit = recordLogData.PresetModuleUse.Preset2Deposit
  presetModuleUse.Bag2Deposit = recordLogData.PresetModuleUse.Bag2Deposit
  presetModuleUse.UseLastPreset = recordLogData.PresetModuleUse.UseLastPreset
  presetModuleUse.UseLowPreset = recordLogData.PresetModuleUse.UseLowPreset
  presetModuleUse.UseMidPreset = recordLogData.PresetModuleUse.UseMidPreset
  presetModuleUse.UseHighPreset = recordLogData.PresetModuleUse.UseHighPreset
  presetModuleUse.UseDiyPreset = recordLogData.PresetModuleUse.UseDiyPreset
  presetModuleUse.ChangeHero = recordLogData.PresetModuleUse.ChangeHero
  presetModuleUse.Bullet2SlotCnt = recordLogData.PresetModuleUse.Bullet2SlotCnt
  presetModuleUse.Bullet2BagCnt = recordLogData.PresetModuleUse.Bullet2BagCnt
  presetModuleUse.Bullet2SafeBoxCnt = recordLogData.PresetModuleUse.Bullet2SafeBoxCnt
  presetModuleUse.BulletCarryNum1 = recordLogData.PresetModuleUse.BulletCarryNum1
  presetModuleUse.BulletCarryNum2 = recordLogData.PresetModuleUse.BulletCarryNum2
  if DFMGameTss ~= nil then
    presetModuleUse.SecReportData = DFMGameTss:GetSdkCoreData()
  end
  LogAnalysisTool.AddTglog(presetModuleUse)
  LogAnalysisTool.ReSetPresetModuleUseValue()
end

-- Original source @LogAnalysisTool.lua, lines 1434-1438.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPresetModuleUseValueByStr]
LogAnalysisTool.LogAnalysisTool_SetPresetModuleUseValueByStr = function(str, value)
  if recordLogData.PresetModuleUse[str] then
    recordLogData.PresetModuleUse[str] = value
  end
end

-- Original source @LogAnalysisTool.lua, lines 1440-1444.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ReSetPresetModuleUseValue]
LogAnalysisTool.LogAnalysisTool_ReSetPresetModuleUseValue = function()
  for key, value in pairs(recordLogData.PresetModuleUse) do
    value = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 1448-1452.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendDiyPresetSaveLog]
LogAnalysisTool.LogAnalysisTool_DoSendDiyPresetSaveLog = function(num)
  local diyPresetSave = pb.DiyPresetSave:New()
  diyPresetSave.SavedDiyPreset = num
  LogAnalysisTool.AddTglog(diyPresetSave)
end

-- Original source @LogAnalysisTool.lua, lines 1456-1465.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPresetPriceFluctuationFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendPresetPriceFluctuationFlowLog = function()
  if recordLogData.PresetPriceFluctuationFlow.PresetScene ~= -1 then
    log(string.format("配装时价格波动弹窗情况 DoSendPresetPriceFluctuationFlowLog 场景:%s,次数:%s", recordLogData.PresetPriceFluctuationFlow.PresetScene, recordLogData.PresetPriceFluctuationFlow.TipCnt))
    local presetPriceFluctuationFlow = pb.PresetPriceFluctuationFlow:New()
    presetPriceFluctuationFlow.PresetScene = recordLogData.PresetPriceFluctuationFlow.PresetScene
    presetPriceFluctuationFlow.TipCnt = recordLogData.PresetPriceFluctuationFlow.TipCnt
    LogAnalysisTool.AddTglog(presetPriceFluctuationFlow)
    LogAnalysisTool.RePresetPriceFluctuationFlowValue()
  end
end

-- Original source @LogAnalysisTool.lua, lines 1467-1472.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPresetPriceFluctuationFlowValueByStr]
LogAnalysisTool.LogAnalysisTool_SetPresetPriceFluctuationFlowValueByStr = function(str, value)
  log(string.format("配装时价格波动弹窗情况 SetPresetPriceFluctuationFlowValueByStr str:%s ,value:%s", str, value))
  if recordLogData.PresetPriceFluctuationFlow[str] then
    recordLogData.PresetPriceFluctuationFlow[str] = value
  end
end

-- Original source @LogAnalysisTool.lua, lines 1474-1476.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetPresetPriceFluctuationFlowTipCnt]
LogAnalysisTool.LogAnalysisTool_GetPresetPriceFluctuationFlowTipCnt = function()
  return recordLogData.PresetPriceFluctuationFlow.TipCnt
end

-- Original source @LogAnalysisTool.lua, lines 1478-1480.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetPresetPriceFluctuationFlowPresetScene]
LogAnalysisTool.LogAnalysisTool_GetPresetPriceFluctuationFlowPresetScene = function()
  return recordLogData.PresetPriceFluctuationFlow.PresetScene
end

-- Original source @LogAnalysisTool.lua, lines 1482-1485.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:RePresetPriceFluctuationFlowValue]
LogAnalysisTool.LogAnalysisTool_RePresetPriceFluctuationFlowValue = function()
  recordLogData.PresetPriceFluctuationFlow.PresetScene = -1
  recordLogData.PresetPriceFluctuationFlow.TipCnt = 0
end

-- Original source @LogAnalysisTool.lua, lines 1489-1524.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPresetMatchBeginFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendPresetMatchBeginFlowLog = function(mainWeaponValue, secondWeaponValue, breastplateLvl, helmetLvl, bagLvl, chesthangingLvl, carryMedicineTypeStrs, carryBulletLevelStr)
  logwarning(string.format("LogAnalysisTool.DoSendPresetMatchBeginFlowLog ==>主武器价值：%s, 副武器价值：%s, 护甲等级：%s, 头盔等级：%s, 背包等级：%s, 胸挂等级：%s", mainWeaponValue, secondWeaponValue, breastplateLvl, helmetLvl, bagLvl, chesthangingLvl))
  logwarning(string.format("LogAnalysisTool.DoSendPresetMatchBeginFlowLog ==>伤害救治药品id与数量：%s, 异常清除药品id与数量：%s, 护甲修复药品id与数量：%s, 携带子弹等级和数量：%s", carryMedicineTypeStrs[EDispensingMedicineType.HP] or "", carryMedicineTypeStrs[EDispensingMedicineType.BUFF] or "", carryMedicineTypeStrs[EDispensingMedicineType.Armor] or "", carryBulletLevelStr))
  local presetMatchBeginFlow = pb.PresetMatchBeginFlow:New()
  presetMatchBeginFlow.MainWeaponValue = mainWeaponValue
  presetMatchBeginFlow.SecondWeaponValue = secondWeaponValue
  presetMatchBeginFlow.BreastplateLvl = breastplateLvl
  presetMatchBeginFlow.HelmetLvl = helmetLvl
  presetMatchBeginFlow.BagLvl = bagLvl
  presetMatchBeginFlow.ChesthangingLvl = chesthangingLvl
  presetMatchBeginFlow.HealthMedicine = carryMedicineTypeStrs[EDispensingMedicineType.HP] or ""
  presetMatchBeginFlow.StatusMedicine = carryMedicineTypeStrs[EDispensingMedicineType.BUFF] or ""
  presetMatchBeginFlow.ArmorMedicine = carryMedicineTypeStrs[EDispensingMedicineType.Armor] or ""
  presetMatchBeginFlow.BulletLvl = carryBulletLevelStr
  LogAnalysisTool.AddTglog(presetMatchBeginFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1528-1533.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendEquipRentalReFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendEquipRentalReFlowLog = function(consumableID, reflowUsage)
  local equipRentalReFlow = pb.EquipRentalReFlow:New()
  equipRentalReFlow.ReflowUsage = reflowUsage
  equipRentalReFlow.ConsumableID = consumableID
  LogAnalysisTool.AddTglog(equipRentalReFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1537-1542.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendArmedForceRecommendOutfitClickFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendArmedForceRecommendOutfitClickFlowLog = function(id, userInterface)
  local armedForceRecommendOutfitClickFlow = pb.ArmedForceRecommendOutfitClickFlow:New()
  armedForceRecommendOutfitClickFlow.PropId = id
  armedForceRecommendOutfitClickFlow.UserInterface = userInterface
  LogAnalysisTool.AddTglog(armedForceRecommendOutfitClickFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1545-1551.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendArmedForceRecommendOutfitBuyFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendArmedForceRecommendOutfitBuyFlowLog = function(id, propLevel, userInterface)
  local armedForceRecommendOutfitBuyFlow = pb.ArmedForceRecommendOutfitBuyFlow:New()
  armedForceRecommendOutfitBuyFlow.PropId = id
  armedForceRecommendOutfitBuyFlow.PropLevel = propLevel
  armedForceRecommendOutfitBuyFlow.UserInterface = userInterface
  LogAnalysisTool.AddTglog(armedForceRecommendOutfitBuyFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1555-1560.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendEquipDurabilityBuyReportLog]
LogAnalysisTool.LogAnalysisTool_DoSendEquipDurabilityBuyReportLog = function(id, durability)
  local equipDurabilityBuyReport = pb.EquipDurabilityBuyReport:New()
  equipDurabilityBuyReport.PropID = id
  equipDurabilityBuyReport.Durability = durability
  LogAnalysisTool.AddTglog(equipDurabilityBuyReport)
end

-- Original source @LogAnalysisTool.lua, lines 1573-1611.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendClientCommonEventLog]
LogAnalysisTool.LogAnalysisTool_DoSendClientCommonEventLog__L1573_1611 = function(eventID, bImmediately, payload)
  if not eventID or eventID <= 0 then
    err("DoSendClientCommonEventLog event id invalid", eventID, bImmediately)
    return
  end
  if eventID > lowerBound and eventID < upperBound then
    if not IsHD() then
      eventID = eventID + lowerBound
    elseif WidgetUtil.IsGamepad() then
      eventID = eventID + upperBound
    end
  end
  log("DoSendClientCommonEventLog", eventID, bImmediately)
  bImmediately = setdefault(bImmediately, true)
  local ClientCommonEventData = pb.ClientCommonEvent:New()
  ClientCommonEventData.Level = recordLogData.PlayerInfo.Level
  ClientCommonEventData.EventID = eventID
  if DFMGameTss ~= nil then
    ClientCommonEventData.SecReportData = DFMGameTss:GetSdkCoreData()
  end
  if payload ~= nil then
    ClientCommonEventData.Payload = payload
  end
  LogAnalysisTool.AddTglog(ClientCommonEventData)
  if LogAnalysisTool._sendCommonLogNextFrameTimer then
  else
    LogAnalysisTool._sendCommonLogNextFrameTimer = Timer.DelayCall(0, LogAnalysisTool._RealSendClientCommonEventLog)
  end
end

-- Original source @LogAnalysisTool.lua, lines 1613-1617.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_RealSendClientCommonEventLog]
LogAnalysisTool.LogAnalysisTool_RealSendClientCommonEventLog = function()
  LogAnalysisTool._DoSend(true, true)
  LogAnalysisTool._sendCommonLogNextFrameTimer = nil
end

-- Original source @LogAnalysisTool.lua, lines 1619-1622.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendBeginSeamlessLog]
LogAnalysisTool.LogAnalysisTool_DoSendBeginSeamlessLog = function()
  if Server.GuideServer:IsForceNewPlayerGuideFinished() then
    return
  end
  LogAnalysisTool.DoSendClientCommonEventLog(Module.Guide.Config.ESpecCommonEventLogId.BeginSeamlessMatch, true)
end

-- Original source @LogAnalysisTool.lua, lines 1624-1627.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetPlayerInfoLevel]
LogAnalysisTool.LogAnalysisTool_SetPlayerInfoLevel = function(level)
  if not level or level < 0 then
    return
  end
  recordLogData.PlayerInfo.Level = level
end

-- Original source @LogAnalysisTool.lua, lines 1635-1637.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithTLog_SetWassemblyTriggerTime]
LogAnalysisTool.LogAnalysisTool_GunsmithTLog_SetWassemblyTriggerTime = function(WassemblyTriggerTime)
  recordLogData.GunsmithClientActionReportTLog.WassemblyTriggerTime = WassemblyTriggerTime
end

-- Original source @LogAnalysisTool.lua, lines 1639-1641.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithTLog_SetExitGunsmithWay]
LogAnalysisTool.LogAnalysisTool_GunsmithTLog_SetExitGunsmithWay = function(ExitGunsmithWay)
  recordLogData.GunsmithClientActionReportTLog.ExitGunsmithWay = ExitGunsmithWay
end

-- Original source @LogAnalysisTool.lua, lines 1643-1645.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithTLog_SetExitPreAssemblyWay]
LogAnalysisTool.LogAnalysisTool_GunsmithTLog_SetExitPreAssemblyWay = function(ExitPreAssemblyWay)
  recordLogData.GunsmithClientActionReportTLog.ExitPreAssemblyWay = ExitPreAssemblyWay
end

-- Original source @LogAnalysisTool.lua, lines 1647-1649.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithTLog_SetSaveSettingInfo]
LogAnalysisTool.LogAnalysisTool_GunsmithTLog_SetSaveSettingInfo = function(SaveSettingInfo)
  recordLogData.GunsmithClientActionReportTLog.SaveSettingInfo = SaveSettingInfo
end

-- Original source @LogAnalysisTool.lua, lines 1651-1653.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithTLog_SetOneClickUnlockInfo]
LogAnalysisTool.LogAnalysisTool_GunsmithTLog_SetOneClickUnlockInfo = function(OneClickUnlockInfo)
  recordLogData.GunsmithClientActionReportTLog.OneClickUnlockInfo = OneClickUnlockInfo
end

-- Original source @LogAnalysisTool.lua, lines 1655-1657.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithTLog_SetSkinInfo]
LogAnalysisTool.LogAnalysisTool_GunsmithTLog_SetSkinInfo = function(SkinInfo)
  recordLogData.GunsmithClientActionReportTLog.SkinInfo = SkinInfo
end

-- Original source @LogAnalysisTool.lua, lines 1659-1678.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithTLog]
LogAnalysisTool.LogAnalysisTool_GunsmithTLog = function()
  local GunsmithClientActionReport = pb.GunsmithClientActionReport:New()
  GunsmithClientActionReport.WassemblyTriggerTime = recordLogData.GunsmithClientActionReportTLog.WassemblyTriggerTime
  GunsmithClientActionReport.ExitGunsmithWay = recordLogData.GunsmithClientActionReportTLog.ExitGunsmithWay
  GunsmithClientActionReport.ExitPreAssemblyWay = recordLogData.GunsmithClientActionReportTLog.ExitPreAssemblyWay
  GunsmithClientActionReport.SaveSettingInfo = recordLogData.GunsmithClientActionReportTLog.SaveSettingInfo
  GunsmithClientActionReport.OneClickUnlockInfo = recordLogData.GunsmithClientActionReportTLog.OneClickUnlockInfo
  GunsmithClientActionReport.SkinInfo = recordLogData.GunsmithClientActionReportTLog.SkinInfo
  if DFMGameTss ~= nil then
    GunsmithClientActionReport.SecReportData = DFMGameTss:GetSdkCoreData()
  end
  LogAnalysisTool.AddTglog(GunsmithClientActionReport)
  LogAnalysisTool.ReSetPresetModuleUseValue()
end

-- Original source @LogAnalysisTool.lua, lines 1680-1687.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ResetGunsmithTLog]
LogAnalysisTool.LogAnalysisTool_ResetGunsmithTLog = function()
  LogAnalysisTool.GunsmithTLog_SetWassemblyTriggerTime(0)
  LogAnalysisTool.GunsmithTLog_SetExitGunsmithWay(0)
  LogAnalysisTool.GunsmithTLog_SetExitPreAssemblyWay(0)
  LogAnalysisTool.GunsmithTLog_SetSaveSettingInfo(0)
  LogAnalysisTool.GunsmithTLog_SetOneClickUnlockInfo(0)
  LogAnalysisTool.GunsmithTLog_SetSkinInfo("")
end

-- Original source @LogAnalysisTool.lua, lines 1689-1694.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:UObjectMonitorTLog]
LogAnalysisTool.LogAnalysisTool_UObjectMonitorTLog = function(uobjectCount, luaMemory)
  local UObjectMonitorData = pb.UObjectMonitor:New()
  UObjectMonitorData.UObjectCount = uobjectCount
  UObjectMonitorData.LuaMemorySize = uobjectCount
  LogAnalysisTool.AddTglog(UObjectMonitorData)
end

-- Original source @LogAnalysisTool.lua, lines 1699-1703.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:MPExpertSkillInfoFlowTLog_SignClickTime]
LogAnalysisTool.LogAnalysisTool_MPExpertSkillInfoFlowTLog_SignClickTime = function(playerId)
  local clickTime = recordLogData.ViewExpertSkillInfoFlow.ClickTime
  recordLogData.ViewExpertSkillInfoFlow.ClickTime = clickTime + 1
  recordLogData.PlayerId = playerId
end

-- Original source @LogAnalysisTool.lua, lines 1705-1707.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:MPExpertSkillInfoFlowTLog_SetClickTime]
LogAnalysisTool.LogAnalysisTool_MPExpertSkillInfoFlowTLog_SetClickTime = function(clickTime)
  recordLogData.ViewExpertSkillInfoFlow.ClickTime = clickTime
end

-- Original source @LogAnalysisTool.lua, lines 1709-1713.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:MPExpertSkillInfoFlowTLog]
LogAnalysisTool.LogAnalysisTool_MPExpertSkillInfoFlowTLog = function()
  local ViewExpertSkillInfoFlow = pb.ViewExpertSkillInfoFlow:New()
  ViewExpertSkillInfoFlow.ClickTime = recordLogData.ViewExpertSkillInfoFlow.ClickTime
  LogAnalysisTool.AddTglog(ViewExpertSkillInfoFlow)
end

-- Original source @LogAnalysisTool.lua, lines 1715-1717.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ResetMPExpertSkillInfoFlowTLog]
LogAnalysisTool.LogAnalysisTool_ResetMPExpertSkillInfoFlowTLog = function()
  LogAnalysisTool.MPExpertSkillInfoFlowTLog_SetClickTime(0)
end

-- Original source @LogAnalysisTool.lua, lines 1723-1738.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SignButtonClicked]
LogAnalysisTool.LogAnalysisTool_SignButtonClicked = function(buttonId)
  if LogAnalysisTool._bIsTimerExist then
    LogAnalysisTool._AddButtonClickNumById(buttonId)
  elseif table.isempty(LogAnalysisTool._buttonIDataArray) then
    local ButtonIDataStruct = LogAnalysisTool._NewButtonClickData(buttonId)
    table.insert(LogAnalysisTool._buttonIDataArray, ButtonIDataStruct)
    Timer.DelayCall(TGLOG_SEND_DELAY_TIME, LogAnalysisTool._SendButtonIData, LogAnalysisTool)
    LogAnalysisTool._bIsTimerExist = true
  else
    logerror("ButtonIDataArray Not Empty, Please Check Out If Not Sended!")
  end
end

-- Original source @LogAnalysisTool.lua, lines 1741-1751.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_NewButtonClickData]
LogAnalysisTool.LogAnalysisTool_NewButtonClickData = function(buttonId)
  log("LogAnalysisTool._NewButtonClickData()", buttonId)
  local ButtonIDataStruct = pb.ButtonClickFlow:New()
  ButtonIDataStruct.ButtonID = buttonId or 0
  ButtonIDataStruct.ClickNum = 1
  if DFMGameTss ~= nil then
    ButtonIDataStruct.SecReportData = DFMGameTss:GetSdkCoreData()
  end
  return ButtonIDataStruct
end

-- Original source @LogAnalysisTool.lua, lines 1755-1767.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_AddButtonClickNumById]
LogAnalysisTool.LogAnalysisTool_AddButtonClickNumById = function(buttonId)
  log("LogAnalysisTool._AddButtonClickNumById()", buttonId)
  for _, pbDataIns in ipairs(LogAnalysisTool._buttonIDataArray) do
    if pbDataIns.ButtonID == buttonId then
      pbDataIns.ClickNum = pbDataIns.ClickNum + 1
      return
    end
  end
  local ButtonIDataStruct = LogAnalysisTool._NewButtonClickData(buttonId)
  table.insert(LogAnalysisTool._buttonIDataArray, ButtonIDataStruct)
end

-- Original source @LogAnalysisTool.lua, lines 1770-1790.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_SendButtonIData]
LogAnalysisTool.LogAnalysisTool_SendButtonIData = function()
  log("LogAnalysisTool._SendButtonIData()")
  local req = pb.CSTlogAgentTglogReq:New()
  local entry_array = {}
  for _, IDataIns in ipairs(LogAnalysisTool._buttonIDataArray) do
    loginfo("LogAnalysisTool: ButtonId = ", IDataIns.ButtonID, "ClickNum = ", IDataIns.ClickNum)
    local pb_TgLogEntry = pb.TgLogEntry:New()
    pb_TgLogEntry.name = "pb.ButtonClickFlow"
    pb_TgLogEntry.pbtlog = LogAnalysisTool._EncodeProtoData(IDataIns)
    table.insert(entry_array, pb_TgLogEntry)
  end
  req.player_id = Server.AccountServer:GetPlayerId()
  req.entry_array = entry_array
  req:SendNtf()
  LogAnalysisTool._bIsTimerExist = false
  LogAnalysisTool._buttonIDataArray = {}
end

-- Original source @LogAnalysisTool.lua, lines 1795-1910.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetClientInfoLog]
LogAnalysisTool.LogAnalysisTool_GetClientInfoLog = function()
  local ScreenSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
  local client_info = {}
  client_info.screen_width = tostring(ScreenSize.X)
  client_info.screen_height = tostring(ScreenSize.Y)
  client_info.denisty = UWidgetLayoutLibrary.GetViewportScale(GetWorld())
  client_info.login_channel = Server.SDKInfoServer:GetConfigChannelIdNumber()
  client_info.game_language = LocalizeTool.GetCurrentCulture()
  client_info.mobile_network = Server.SDKInfoServer:GetNetWorkDetailInfo()
  if IsBuildRegionCN() then
    client_info.game_center = Server.SDKInfoServer:GetLaunchChannelId()
  else
    client_info.game_center = 0
  end
  client_info = ULuaExtension.Ext_GetPlatformClientInfo(client_info)
  local newclient_info = {}
  local intValues = {
    "screen_width",
    "screen_height",
    "memory",
    "login_channel",
    "mobile_network"
  }
  for k, v in pairs(client_info) do
    newclient_info[k] = client_info:Get(k)
    if table.contains(intValues, k) then
      if newclient_info[k] and tonumber(newclient_info[k]) then
        newclient_info[k] = math.ceil(tonumber(newclient_info[k]))
      else
        logerror("get cient info error: k : v:", k, newclient_info[k])
      end
    end
    if k == "denisty" and newclient_info[k] then
      newclient_info[k] = tonumber(newclient_info[k])
    end
    if k == "client_ip" then
      Server.SDKInfoServer:SetClientIp(newclient_info[k])
    end
    if k == "mobile_network" and not IsMobile() then
      newclient_info[k] = ""
    end
    if k == "network" then
      Server.SDKInfoServer:SetNetworkType(newclient_info[k])
    end
  end
  local xwid = ""
  local UDFMGameGPM = import("DFMGameGPM")
  if UDFMGameGPM then
    xwid = UDFMGameGPM:GetXID()
  end
  newclient_info.xid = xwid
  if Module.Login:IsServiceAgree() and IsMobile() then
    local UDFMGameTDM = import("DFMGameTDM")
    local tdmIns = UDFMGameTDM.Get(GetGameInstance())
    local device_id = ""
    local oaid = ""
    local caid = ""
    local user_agent = ""
    local idfv = ""
    local vendor_id = ""
    local device_imei = ""
    if tdmIns == nil then
      logerror("LogAnalysisTool.GetClientInfoLog:UDFMGameTDM.Get(GetGameInstance())=nil!")
    elseif PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
      if IsBuildRegionCN() then
        device_id = tdmIns:GetIEMI() or ""
      else
        device_id = xwid or ""
      end
      vendor_id = LogAnalysisTool.GetTDMDeviceInfo("AndroidID")
      device_imei = device_id
      logerror("LogAnalysisTool.GetClientInfoLog: vendor_id", vendor_id)
    elseif PLATFORM_IOS then
      device_id = tdmIns:GetIDFA() or ""
      user_agent = tdmIns:GetUserAgent() or ""
      idfv = tdmIns:GetIDFV() or ""
      vendor_id = idfv
      device_imei = LogAnalysisTool.GetTDMDeviceInfo("UUID")
    end
    if UDFMGameGPM then
      oaid = UDFMGameGPM.GetOAID() or ""
      caid = UDFMGameGPM:GetCAID() or ""
      loginfo("OAID is " .. oaid)
    end
    newclient_info.device_id = device_id
    newclient_info.oaid = oaid
    newclient_info.caid = caid
    newclient_info.user_agent = user_agent
    newclient_info.idfv = idfv
    newclient_info.vendor_id = vendor_id
    newclient_info.device_imei = device_imei
  end
  return newclient_info
end

-- Original source @LogAnalysisTool.lua, lines 1913-1923.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetTDMDeviceInfo]
LogAnalysisTool.LogAnalysisTool_GetTDMDeviceInfo = function(deviceName)
  local deviceInfo = _tdmDeviceInfo[deviceName]
  if deviceInfo then
  else
    local UDFMGameTDM = import("DFMGameTDM")
    local tdmIns = UDFMGameTDM.Get(GetGameInstance())
    deviceInfo = tdmIns:GetDeiceInfo(deviceName)
    _tdmDeviceInfo[deviceName] = deviceInfo
  end
  return deviceInfo
end

-- Original source @LogAnalysisTool.lua, lines 1927-1940.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_EncodeProtoData]
LogAnalysisTool.LogAnalysisTool_EncodeProtoData = function(protoData)
  if not protoData then
    logerror("tglog data could not be nil!")
    return
  end
  local buffer
  if __proto_require_editor_file == true then
    buffer = LogAnalysisTool._LuaEncodeProtoData(protoData)
  else
    buffer = LogAnalysisTool._CppEncodeProtoData(protoData)
  end
  return buffer
end

-- Original source @LogAnalysisTool.lua, lines 1942-1947.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_CppEncodeProtoData]
LogAnalysisTool.LogAnalysisTool_CppEncodeProtoData = function(protoData)
  local msgName = protoData.__name
  logerror("LogAnalysisTool._CppEncodeProtoData: msgName", msgName)
  local buffer = g_cpp_pb.serialize(msgName, protoData)
  return buffer
end

-- Original source @LogAnalysisTool.lua, lines 1949-1963.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_LuaEncodeProtoData]
LogAnalysisTool.LogAnalysisTool_LuaEncodeProtoData = function(protoData)
  local msgName = protoData.__name
  local encodeFuncName = "pb_" .. msgName .. "Encode"
  local encodeFunc = pb[encodeFuncName]
  local headEncoder = PbEncoder()
  local buffer
  if encodeFunc then
    encodeFunc(protoData, headEncoder)
    buffer = headEncoder:encode()
  else
    log("LogAnalysisTool:ProtoProcess EncodeFunc is nil")
  end
  return buffer
end

-- Original source @LogAnalysisTool.lua, lines 1965-1971.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_GetPbName]
LogAnalysisTool.LogAnalysisTool_GetPbName = function(pbData)
  if pbData then
    return "pb." .. pbData.__name
  end
  return nil
end

-- Original source @LogAnalysisTool.lua, lines 1974-1987.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_DecodeProtoData]
LogAnalysisTool.LogAnalysisTool_DecodeProtoData = function(buffer, msgName)
  if not buffer or not msgName then
    logerror("LogAnalysisTool._DecodeProtoData: buffer or msgName is nil!")
    return nil
  end
  local decodedData
  if __proto_require_editor_file == true then
    decodedData = LogAnalysisTool._LuaDecodeProtoData(buffer, msgName)
  else
    decodedData = LogAnalysisTool._CppDecodeProtoData(buffer, msgName)
  end
  return decodedData
end

-- Original source @LogAnalysisTool.lua, lines 1990-1994.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_CppDecodeProtoData]
LogAnalysisTool.LogAnalysisTool_CppDecodeProtoData = function(buffer, msgName)
  logerror("LogAnalysisTool._CppDecodeProtoData: msgName", msgName)
  local decodedData = g_cpp_pb.deserialize(msgName, buffer)
  return decodedData
end

-- Original source @LogAnalysisTool.lua, lines 1997-2009.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:_LuaDecodeProtoData]
LogAnalysisTool.LogAnalysisTool_LuaDecodeProtoData = function(buffer, msgName)
  local decodeFuncName = "pb_" .. msgName .. "Decode"
  local decodeFunc = pb[decodeFuncName]
  local decodedData
  if decodeFunc then
    local decoder = PbDecoder(buffer)
    decodedData = decodeFunc(decoder)
  else
    logerror("LogAnalysisTool._LuaDecodeProtoData: DecodeFunc is nil", decodeFuncName)
  end
  return decodedData
end

-- Original source @LogAnalysisTool.lua, lines 2012-2042.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SafeHouseReportedData]
LogAnalysisTool.LogAnalysisTool_SafeHouseReportedData = function(data)
  local safeHouseReportedData = pb.SafehouseClickEventFlow:New()
  safeHouseReportedData.GameSvrId = data.GameSvrId
  safeHouseReportedData.DtEventTime = data.DtEventTime
  safeHouseReportedData.VGameAppid = data.VGameAppid
  safeHouseReportedData.PlatID = data.PlatID
  safeHouseReportedData.IZoneAreaID = data.IZoneAreaID
  safeHouseReportedData.Vopenid = data.Vopenid
  safeHouseReportedData.PlayerId = data.PlayerId
  safeHouseReportedData.SafehouseScene = data.SafehouseScene
  safeHouseReportedData.SafehouseButtonClick1 = data.SafehouseButtonClick1
  safeHouseReportedData.SafehouseButtonClick2 = data.SafehouseButtonClick2
  safeHouseReportedData.SafehouseButtonClick3 = data.SafehouseButtonClick3
  safeHouseReportedData.SafehouseButtonClick4 = data.SafehouseButtonClick4
  safeHouseReportedData.SafehouseButtonClick5 = data.SafehouseButtonClick5
  safeHouseReportedData.CheckedValue = data.CheckedValue
  safeHouseReportedData.UncheckedValue = data.UncheckedValue
  safeHouseReportedData.TotalValue = data.TotalValue
  safeHouseReportedData.Cost = data.Cost
  safeHouseReportedData.ItemID = data.ItemID
  safeHouseReportedData.ItemValue = data.ItemValue
  safeHouseReportedData.Link = data.Link
  safeHouseReportedData.MapId = data.MapId
  safeHouseReportedData.BuildType = data.BuildType
  safeHouseReportedData.Conditions = data.Conditions
  safeHouseReportedData.ProdTime = data.ProdTime
  LogAnalysisTool.AddTglog(safeHouseReportedData)
  LogAnalysisTool._DoSend(true)
end

-- Original source @LogAnalysisTool.lua, lines 2045-2049.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendBlackSiteInteractiveData]
LogAnalysisTool.LogAnalysisTool_DoSendBlackSiteInteractiveData = function(interactiveType)
  local safehouseBlackSiteInteractiveFlow = pb.SafehouseBlackSiteInteractiveFlow:New()
  safehouseBlackSiteInteractiveFlow.InteractiveType = interactiveType or 0
  LogAnalysisTool.AddTglog(safehouseBlackSiteInteractiveFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2052-2124.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:O2ASAReportedData]
LogAnalysisTool.LogAnalysisTool_O2ASAReportedData = function(data)
  if Module.Login:IsServiceAgree() and PLATFORM_IOS then
    data = data or {}
    local ASAIdInfoData = pb.ASAIdInfo:New()
    ASAIdInfoData.GameSvrId = data.GameSvrId
    ASAIdInfoData.DtEventTime = data.DtEventTime
    ASAIdInfoData.VGameAppid = data.VGameAppid
    ASAIdInfoData.PlatID = data.PlatID
    ASAIdInfoData.IZoneAreaID = data.IZoneAreaID
    ASAIdInfoData.Vopenid = data.Vopenid
    ASAIdInfoData.PlayerId = data.PlayerId
    local UDFMGameTDM = import("DFMGameTDM")
    local tdmIns = UDFMGameTDM.Get(GetGameInstance())
    if tdmIns == nil then
      loginfo("LogAnalysisTool.O2ASAReportedData:UDFMGameTDM.Get(GetGameInstance())=nil!")
      return
    end
    local asaJson = tdmIns:GetAppleASA()
    logerror("LogAnalysisTool.O2ASAReportedData:GetAppleASA->", asaJson)
    if asaJson == "" then
      return
    end
    local Json = require("DFM.YxFramework.Plugin.Json.Json").createJson()
    local asaTable = Json.decode(asaJson)
    if asaTable ~= nil then
      local Attribution = asaTable["iad-attribution"] or false
      local OrgID = asaTable["iad-org-id"] or ""
      local OrgName = asaTable["iad-org-name"] or ""
      local CampaignID = asaTable["iad-campaign-id"] or ""
      local CampaignName = asaTable["iad-campaign-name"] or ""
      local AdgroupID = asaTable["iad-adgroup-id"] or ""
      local AdgroupName = asaTable["iad-adgroup-name"] or ""
      local KeywordID = asaTable["iad-keyword-id"] or ""
      local Keyword = asaTable["iad-keyword"] or ""
      local KeywordMatchtype = asaTable["iad-keyword-matchtype"] or ""
      local AdId = asaTable["iad-adId"] or ""
      local CreativesetName = ""
      local ClickDate = asaTable.clickDate or asaTable["iad-click-date"] or ""
      local PurchaseDate = asaTable["iad-purchase-date"] or ""
      local ConversionDate = asaTable["iad-conversion-date"] or ""
      local ConversionType = asaTable["iad-conversion-type"] or ""
      local CountryOrRegion = asaTable["iad-country-or-region"] or ""
      ASAIdInfoData.Attribution = Attribution and "1" or "0"
      ASAIdInfoData.OrgID = tostring(OrgID)
      ASAIdInfoData.OrgName = tostring(OrgName)
      ASAIdInfoData.CampaignID = tostring(CampaignID)
      ASAIdInfoData.CampaignName = tostring(CampaignName)
      ASAIdInfoData.AdgroupID = tostring(AdgroupID)
      ASAIdInfoData.AdgroupName = tostring(AdgroupName)
      ASAIdInfoData.KeywordID = tostring(KeywordID)
      ASAIdInfoData.Keyword = tostring(Keyword)
      ASAIdInfoData.KeywordMatchtype = tostring(KeywordMatchtype)
      ASAIdInfoData.AdId = tostring(AdId)
      ASAIdInfoData.CreativesetName = tostring(CreativesetName)
      ASAIdInfoData.ClickDate = tostring(ClickDate)
      ASAIdInfoData.PurchaseDate = tostring(PurchaseDate)
      ASAIdInfoData.ConversionDate = tostring(ConversionDate)
      ASAIdInfoData.ConversionType = tostring(ConversionType)
      ASAIdInfoData.CountryOrRegion = tostring(CountryOrRegion)
      LogAnalysisTool.AddTglog(ASAIdInfoData)
      LogAnalysisTool._DoSend(true)
    else
      loginfo("LogAnalysisTool.O2ASAReportedData:Could not resolve asaJson->", asaJson)
    end
  end
end

-- Original source @LogAnalysisTool.lua, lines 2127-2162.
-- First live path: PRIMARY.debug.registry[number:5864]
LogAnalysisTool.LogAnalysisTool = function(bImmediately, bHighFrequency)
  if not bImmediately and LogAnalysisTool._bIsInGame then
    return
  end
  log("[DoSend] Try send tglog data. Tglog num = ", tostring(#LogAnalysisTool._tgLogQueue))
  local req = pb.CSTlogAgentTglogReq:New()
  local entry_array = {}
  for _, data in ipairs(LogAnalysisTool._tgLogQueue) do
    local pb_TgLogEntry = pb.TgLogEntry:New()
    pb_TgLogEntry.name = LogAnalysisTool._GetPbName(data)
    local name2file = require("DFM.Business.Proto.Pb.msgnametofile_pb")
    local logfile = name2file[data.__name]
    logerror("[LogAnalysisTool._DoSend] pb_TgLogEntry.name", pb_TgLogEntry.name, data.__name, logfile)
    local buffer = LogAnalysisTool._EncodeProtoData(data)
    if buffer then
      pb_TgLogEntry.pbtlog = buffer
      table.insert(entry_array, pb_TgLogEntry)
    end
  end
  LogAnalysisTool._tgLogQueue = {}
  if 0 < #entry_array then
    req.player_id = Server.AccountServer:GetPlayerId()
    req.entry_array = entry_array
    if bHighFrequency then
      req:SendNtf({bEnableHighFrequency = true})
    else
      req:SendNtf()
    end
  end
end

-- Original source @LogAnalysisTool.lua, lines 2165-2175.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendAutoPurchaseSkuLog]
LogAnalysisTool.LogAnalysisTool_DoSendAutoPurchaseSkuLog = function(type, bAutoPurchaseSku, skuItemId, mapId, bossType)
  local autoPurchaseSkuFlow = pb.AutoPurchaseSkuFlow:New()
  autoPurchaseSkuFlow.Type = type
  autoPurchaseSkuFlow.SkuItemId = skuItemId
  autoPurchaseSkuFlow.MapId = mapId
  autoPurchaseSkuFlow.SandBoxAutoPurchaseState = bAutoPurchaseSku and 1 or 0
  autoPurchaseSkuFlow.LogoutAutoPurchaseState = bAutoPurchaseSku and 1 or 0
  autoPurchaseSkuFlow.BossType = bossType
  LogAnalysisTool.AddTglog(autoPurchaseSkuFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2178-2196.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendModeHallLog]
LogAnalysisTool.LogAnalysisTool_DoSendModeHallLog = function(secondEnterModeHallTimespan)
  local clientGameLobbyFlow = pb.ClientGameLobbyFlow:New()
  clientGameLobbyFlow.StayTime = secondEnterModeHallTimespan - recordLogData.ModeHallInfo.EnterModeHallTimespan
  clientGameLobbyFlow.ModeId = recordLogData.ModeHallInfo.ModeId
  clientGameLobbyFlow.DeviceArea = recordLogData.ModeHallInfo.DeviceArea
  clientGameLobbyFlow.EnterGameMode = recordLogData.ModeHallInfo.EnterGameMode
  local clickStr = ""
  for key, value in pairs(recordLogData.ModeHallInfo.ModeClickArray) do
    clickStr = clickStr .. value.Pos .. "," .. value.Name .. "," .. value.Count .. ";"
  end
  clientGameLobbyFlow.ModeClickArray = clickStr
  local exposureStr = ""
  for key, value in pairs(recordLogData.ModeHallInfo.ModeExposureArray) do
    exposureStr = exposureStr .. value.Pos .. "," .. value.Name .. ";"
  end
  clientGameLobbyFlow.ModeExposureArray = exposureStr
  LogAnalysisTool.AddTglog(clientGameLobbyFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2199-2205.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendModeMPGrowthLog]
LogAnalysisTool.LogAnalysisTool_DoSendModeMPGrowthLog = function(ClickWeaponCount, ViewDetailsCount)
  local MPGrowthViewClickFlow = pb.MPGrowthViewClickFlow:New()
  MPGrowthViewClickFlow.PlayerId = Server.AccountServer:GetPlayerId()
  MPGrowthViewClickFlow.ClickWeaponCount = ClickWeaponCount
  MPGrowthViewClickFlow.ViewDetailsCount = ViewDetailsCount
  LogAnalysisTool.AddTglog(MPGrowthViewClickFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2208-2215.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendModeSOLGrowthLog]
LogAnalysisTool.LogAnalysisTool_DoSendModeSOLGrowthLog = function(source, mode, duration)
  local GrowthViewLog = pb.GrowthViewFlow:New()
  GrowthViewLog.PlayerId = Server.AccountServer:GetPlayerId()
  GrowthViewLog.Source = source
  GrowthViewLog.Mode = mode
  GrowthViewLog.Duration = duration
  LogAnalysisTool.AddTglog(GrowthViewLog)
end

-- Original source @LogAnalysisTool.lua, lines 2218-2220.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetModeHallModeId]
LogAnalysisTool.LogAnalysisTool_SetModeHallModeId = function(modeId)
  recordLogData.ModeHallInfo.ModeId = modeId
end

-- Original source @LogAnalysisTool.lua, lines 2222-2230.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetModeHallTimespan]
LogAnalysisTool.LogAnalysisTool_SetModeHallTimespan = function(enterTimespan)
  recordLogData.ModeHallInfo.EnterModeHallTimespan = enterTimespan
  if enterTimespan == 0 then
    recordLogData.ModeHallInfo.ModeClickArray = {}
    recordLogData.ModeHallInfo.ModeExposureArray = {}
    recordLogData.ModeHallInfo.EnterGameMode = 0
    recordLogData.ModeHallInfo.ModeId = 0
  end
end

-- Original source @LogAnalysisTool.lua, lines 2232-2245.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetModeHallClickMode]
LogAnalysisTool.LogAnalysisTool_SetModeHallClickMode = function(pos, name, count)
  count = setdefault(count, 1)
  local bHad = false
  for key, value in pairs(recordLogData.ModeHallInfo.ModeClickArray) do
    if value.Pos == pos then
      value.Count = value.Count + count
      bHad = true
      break
    end
  end
  if not bHad then
    table.insert(recordLogData.ModeHallInfo.ModeClickArray, {
      Pos = pos,
      Name = name,
      Count = count
    })
  end
end

-- Original source @LogAnalysisTool.lua, lines 2247-2258.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetModeHallExposureMode]
LogAnalysisTool.LogAnalysisTool_SetModeHallExposureMode = function(pos, name)
  local bHad = false
  for key, value in pairs(recordLogData.ModeHallInfo.ModeExposureArray) do
    if value.Pos == pos then
      bHad = true
      break
    end
  end
  if not bHad then
    table.insert(recordLogData.ModeHallInfo.ModeExposureArray, {Pos = pos, Name = name})
  end
end

-- Original source @LogAnalysisTool.lua, lines 2260-2262.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetModeHallEnterGameMode]
LogAnalysisTool.LogAnalysisTool_SetModeHallEnterGameMode = function(gameMode)
  recordLogData.ModeHallInfo.EnterGameMode = gameMode
end

-- Original source @LogAnalysisTool.lua, lines 2264-2266.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetModeHallDeviceArea]
LogAnalysisTool.LogAnalysisTool_SetModeHallDeviceArea = function(DeviceArea)
  recordLogData.ModeHallInfo.DeviceArea = DeviceArea
end

-- Original source @LogAnalysisTool.lua, lines 2268-2270.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetModeHallTimespan]
LogAnalysisTool.LogAnalysisTool_GetModeHallTimespan = function()
  return recordLogData.ModeHallInfo.EnterModeHallTimespan
end

-- Original source @LogAnalysisTool.lua, lines 2273-2284.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendStrategicSelectionLog]
LogAnalysisTool.LogAnalysisTool_DoSendStrategicSelectionLog = function(mapId, roomId, stayTime, clickRewardCount, clickQuestionCount, bStartGame, entranceClickInfo)
  local clientMapBoardFlow = pb.ClientMapBoardFlow:New()
  clientMapBoardFlow.MapId = mapId
  clientMapBoardFlow.RoomID = roomId
  clientMapBoardFlow.StayTime = stayTime
  clientMapBoardFlow.ClickRewardCount = clickRewardCount
  clientMapBoardFlow.ClickQuestionCount = clickQuestionCount
  clientMapBoardFlow.StartGame = bStartGame
  clientMapBoardFlow.EntranceClickInfo = entranceClickInfo
  LogAnalysisTool.AddTglog(clientMapBoardFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2287-2295.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendIDCTimeoutLog]
LogAnalysisTool.LogAnalysisTool_DoSendIDCTimeoutLog = function(Idc, IP, Port, PlayerId, Result)
  local roundtripReportTime = pb.RoundtripReportTime:New()
  roundtripReportTime.Idc = Idc
  roundtripReportTime.IP = IP
  roundtripReportTime.Port = Port
  roundtripReportTime.PlayerId = PlayerId
  roundtripReportTime.Result = Result
  LogAnalysisTool.AddTglog(roundtripReportTime)
end

-- Original source @LogAnalysisTool.lua, lines 2300-2320.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendCollectionLog]
LogAnalysisTool.LogAnalysisTool_DoSendCollectionLog = function()
  local collectionViewFlow = pb.CollectionViewFlow:New()
  collectionViewFlow.PlayerId = Server.AccountServer:GetPlayerId()
  collectionViewFlow.CollectionTabEntryTime = ""
  for key, value in pairs(recordLogData.CollectionInfo.CollectionTabEntryTime) do
    collectionViewFlow.CollectionTabEntryTime = collectionViewFlow.CollectionTabEntryTime .. key .. ":" .. value .. ";"
  end
  collectionViewFlow.RecIDs = ""
  for key, value in pairs(recordLogData.CollectionInfo.RecIDs) do
    collectionViewFlow.RecIDs = collectionViewFlow.RecIDs .. key .. ":" .. value .. ";"
  end
  collectionViewFlow.SkinIDs = ""
  for key, value in pairs(recordLogData.CollectionInfo.SkinIDs) do
    collectionViewFlow.SkinIDs = collectionViewFlow.SkinIDs .. key .. ":" .. value .. ";"
  end
  collectionViewFlow.ClickSkinDefPreset = ""
  for key, value in pairs(recordLogData.CollectionInfo.ClickSkinDefPreset) do
    collectionViewFlow.ClickSkinDefPreset = collectionViewFlow.ClickSkinDefPreset .. key .. ":" .. value .. ";"
  end
  LogAnalysisTool.AddTglog(collectionViewFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2323-2329.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ResetCollectionLog]
LogAnalysisTool.LogAnalysisTool_ResetCollectionLog = function()
  recordLogData.CollectionInfo = {}
  recordLogData.CollectionInfo.CollectionTabEntryTime = {}
  recordLogData.CollectionInfo.RecIDs = {}
  recordLogData.CollectionInfo.SkinIDs = {}
  recordLogData.CollectionInfo.ClickSkinDefPreset = {}
end

-- Original source @LogAnalysisTool.lua, lines 2331-2334.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:AddCollectionTabEntryTime]
LogAnalysisTool.LogAnalysisTool_AddCollectionTabEntryTime = function(tabType)
  declare_if_nil(recordLogData.CollectionInfo.CollectionTabEntryTime, tabType, 0)
  recordLogData.CollectionInfo.CollectionTabEntryTime[tabType] = recordLogData.CollectionInfo.CollectionTabEntryTime[tabType] + 1
end

-- Original source @LogAnalysisTool.lua, lines 2336-2339.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:AddRecIDs]
LogAnalysisTool.LogAnalysisTool_AddRecIDs = function(RecID)
  declare_if_nil(recordLogData.CollectionInfo.RecIDs, RecID, 0)
  recordLogData.CollectionInfo.RecIDs[RecID] = recordLogData.CollectionInfo.RecIDs[RecID] + 1
end

-- Original source @LogAnalysisTool.lua, lines 2341-2344.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:AddSkinIDs]
LogAnalysisTool.LogAnalysisTool_AddSkinIDs = function(SkinID)
  declare_if_nil(recordLogData.CollectionInfo.SkinIDs, SkinID, 0)
  recordLogData.CollectionInfo.SkinIDs[SkinID] = recordLogData.CollectionInfo.SkinIDs[SkinID] + 1
end

-- Original source @LogAnalysisTool.lua, lines 2346-2351.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:AddClickSkinDefPreset]
LogAnalysisTool.LogAnalysisTool_AddClickSkinDefPreset = function(SkinID)
  if recordLogData.CollectionInfo ~= nil then
    declare_if_nil(recordLogData.CollectionInfo.ClickSkinDefPreset, SkinID, 0)
    recordLogData.CollectionInfo.ClickSkinDefPreset[SkinID] = recordLogData.CollectionInfo.ClickSkinDefPreset[SkinID] + 1
  end
end

-- Original source @LogAnalysisTool.lua, lines 2355-2364.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendEnterBlackSiteLog]
LogAnalysisTool.LogAnalysisTool_DoSendEnterBlackSiteLog = function()
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  recordLogData.BlackSiteInteractionInfo.BlackSiteEnterCounter = setdefault(recordLogData.BlackSiteInteractionInfo.BlackSiteEnterCounter, 0)
  recordLogData.BlackSiteInteractionInfo.BlackSiteEnterCounter = recordLogData.BlackSiteInteractionInfo.BlackSiteEnterCounter + 1
  local BlackSiteInteractionFlow = pb.PlayerBlackSiteInteractionFlow:New()
  BlackSiteInteractionFlow.PlayerId = Server.AccountServer:GetPlayerId()
  BlackSiteInteractionFlow.BlackSiteEnter = recordLogData.BlackSiteInteractionInfo.BlackSiteEnterCounter
  BlackSiteInteractionFlow.BlackSiteEnterTime = Facade.ClockManager:GetServerTimestamp()
  LogAnalysisTool.AddTglog(BlackSiteInteractionFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2366-2373.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendQuitBlackSiteLog]
LogAnalysisTool.LogAnalysisTool_DoSendQuitBlackSiteLog = function()
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  recordLogData.BlackSiteInteractionInfo.BlackSiteEnterCounter = setdefault(recordLogData.BlackSiteInteractionInfo.BlackSiteEnterCounter, 0)
  local BlackSiteInteractionFlow = pb.PlayerBlackSiteInteractionFlow:New()
  BlackSiteInteractionFlow.PlayerId = Server.AccountServer:GetPlayerId()
  BlackSiteInteractionFlow.BlackSiteQuitTime = Facade.ClockManager:GetServerTimestamp()
  LogAnalysisTool.AddTglog(BlackSiteInteractionFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2375-2378.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetBlackSiteEfficient]
LogAnalysisTool.LogAnalysisTool_SetBlackSiteEfficient = function(bIsEfficient)
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  recordLogData.BlackSiteInteractionInfo.BlackSiteEfficient = bIsEfficient == true and 1 or 0
end

-- Original source @LogAnalysisTool.lua, lines 2380-2383.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetBlackSiteEfficientAction]
LogAnalysisTool.LogAnalysisTool_SetBlackSiteEfficientAction = function(bIsEfficient)
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  recordLogData.BlackSiteInteractionInfo.BlackSiteEfficientAction = bIsEfficient == true and 1 or 0
end

-- Original source @LogAnalysisTool.lua, lines 2385-2388.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SetIsBlackSite3DInteraction]
LogAnalysisTool.LogAnalysisTool_SetIsBlackSite3DInteraction = function(b3DInteract)
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  recordLogData.BlackSiteInteractionInfo.bIsBlackSite3DInteraction = b3DInteract or false
end

-- Original source @LogAnalysisTool.lua, lines 2390-2393.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetIsBlackSite3DInteraction]
LogAnalysisTool.LogAnalysisTool_GetIsBlackSite3DInteraction = function()
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  return recordLogData.BlackSiteInteractionInfo.bIsBlackSite3DInteraction or false
end

-- Original source @LogAnalysisTool.lua, lines 2395-2403.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:AddBlackSiteDeviceInteraction]
LogAnalysisTool.LogAnalysisTool_AddBlackSiteDeviceInteraction = function(deviceId)
  if deviceId == nil then
    return
  end
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  recordLogData.BlackSiteInteractionInfo.DeviceInteractionMap = setdefault(recordLogData.BlackSiteInteractionInfo.DeviceInteractionMap, {})
  declare_if_nil(recordLogData.BlackSiteInteractionInfo.DeviceInteractionMap, deviceId, 0)
  recordLogData.BlackSiteInteractionInfo.DeviceInteractionMap[deviceId] = recordLogData.BlackSiteInteractionInfo.DeviceInteractionMap[deviceId] + 1
end

-- Original source @LogAnalysisTool.lua, lines 2405-2430.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GetBlackSiteDeviceInteractionInfoStr]
LogAnalysisTool.LogAnalysisTool_GetBlackSiteDeviceInteractionInfoStr = function()
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  local deviceMap = recordLogData.BlackSiteInteractionInfo.DeviceInteractionMap
  if deviceMap == nil then
    return ""
  end
  local MAX_LEN = 64
  local result = ""
  for deviceId, count in pairs(deviceMap) do
    if deviceId ~= nil and count ~= nil then
      local pairStr = tostring(deviceId) .. "," .. tostring(count)
      local appendLen = 0 < #result and #pairStr + 1 or #pairStr
      if MAX_LEN < #result + appendLen then
        break
      end
      if 0 < #result then
        result = result .. "," .. pairStr
      else
        result = pairStr
      end
    end
  end
  return result
end

-- Original source @LogAnalysisTool.lua, lines 2432-2446.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendBlackSiteInteractionLog]
LogAnalysisTool.LogAnalysisTool_DoSendBlackSiteInteractionLog = function()
  recordLogData.BlackSiteInteractionInfo = setdefault(recordLogData.BlackSiteInteractionInfo, {})
  recordLogData.BlackSiteInteractionInfo.BlackSiteEfficient = setdefault(recordLogData.BlackSiteInteractionInfo.BlackSiteEfficient, 0)
  recordLogData.BlackSiteInteractionInfo.BlackSiteTotalActionCounter = setdefault(recordLogData.BlackSiteInteractionInfo.BlackSiteTotalActionCounter, 0)
  recordLogData.BlackSiteInteractionInfo.BlackSiteEfficientAction = setdefault(recordLogData.BlackSiteInteractionInfo.BlackSiteEfficientAction, 0)
  recordLogData.BlackSiteInteractionInfo.BlackSiteTotalActionCounter = recordLogData.BlackSiteInteractionInfo.BlackSiteTotalActionCounter + 1
  local BlackSiteInteractionFlow = pb.PlayerBlackSiteInteractionFlow:New()
  BlackSiteInteractionFlow.PlayerId = Server.AccountServer:GetPlayerId()
  BlackSiteInteractionFlow.BlackSiteEfficient = recordLogData.BlackSiteInteractionInfo.BlackSiteEfficient
  BlackSiteInteractionFlow.BlackSiteTotalAction = recordLogData.BlackSiteInteractionInfo.BlackSiteTotalActionCounter
  BlackSiteInteractionFlow.BlackSiteEfficientAction = recordLogData.BlackSiteInteractionInfo.BlackSiteEfficientAction
  BlackSiteInteractionFlow.DeviceInteractionInfo = LogAnalysisTool.GetBlackSiteDeviceInteractionInfoStr()
  recordLogData.BlackSiteInteractionInfo.DeviceInteractionMap = nil
  LogAnalysisTool.AddTglog(BlackSiteInteractionFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2450-2467.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendItemOperateReport]
LogAnalysisTool.LogAnalysisTool_DoSendItemOperateReport = function(ActionMethod, Button)
  local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
  local ItemOperateReport = pb.ItemOperateReport:New()
  ItemOperateReport.PlayerId = Server.AccountServer:GetPlayerId()
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if ItemOperaTool.bInSettlement then
      ItemOperateReport.ReportTime = ItemOperateReportTime.ItemOperateReportTime_Settlement
    else
      ItemOperateReport.ReportTime = ItemOperateReportTime.ItemOperateReportTime_Deposition
    end
  else
    ItemOperateReport.ReportTime = ItemOperateReportTime.ItemOperateReportTime_Looting
  end
  ItemOperateReport.ActionMethod = ActionMethod or ItemOperateActionMethod.ItemOperateActionMethod_None
  ItemOperateReport.Button = Button or ButtonOperateMethod.ButtonOperateMethod_None
  ItemOperateReport.ActionLv = Server.RoleInfoServer.seasonLevel
  LogAnalysisTool.AddTglog(ItemOperateReport)
end

-- Original source @LogAnalysisTool.lua, lines 2470-2485.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendModelDisplayFlow]
LogAnalysisTool.LogAnalysisTool_DoSendModelDisplayFlow = function(TypeAfterChange)
  local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
  local ModelDisplayFlow = pb.ModelDisplayFlow:New()
  ModelDisplayFlow.PlayerId = Server.AccountServer:GetPlayerId()
  if ItemOperaTool.CheckRunWarehouseLogic() then
    if Facade.UIManager:GetCurrentStackUIId() == UIName2ID.WarehouseMain then
      ModelDisplayFlow.ChangedSite = 2
    else
      ModelDisplayFlow.ChangedSite = 1
    end
  else
    ModelDisplayFlow.ChangedSite = 3
  end
  ModelDisplayFlow.TypeAfterChange = TypeAfterChange
  LogAnalysisTool.AddTglog(ModelDisplayFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2488-2495.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLobbyTeamAnimShowFlow]
LogAnalysisTool.LogAnalysisTool_DoSendLobbyTeamAnimShowFlow = function(actionId)
  local report = pb.LobbyTeamAnimShowFlow:New()
  report.ActionID = actionId
  report.HeroID = Module.Hero:GetCurShowHeroId(false)
  report.GameMode = Server.ArmedForceServer:GetCurArmedForceMode()
  report.LobbyTeamNum = Server.TeamServer:GetTeamNum()
  LogAnalysisTool.AddTglog(report)
end

-- Original source @LogAnalysisTool.lua, lines 2497-2505.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendTournamentRewardClickReport]
LogAnalysisTool.LogAnalysisTool_DoSendTournamentRewardClickReport = function(clickData)
  local SeasonMPTournamentClientFlow = pb.SeasonMPTournamentClientFlow:New()
  SeasonMPTournamentClientFlow.SeasonNo = clickData.SeasonNo
  SeasonMPTournamentClientFlow.MajorLevel = clickData.MajorLevel
  SeasonMPTournamentClientFlow.ItemID = clickData.ItemID
  SeasonMPTournamentClientFlow.RewardType = clickData.RewardType
  LogAnalysisTool.AddTglog(SeasonMPTournamentClientFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2507-2515.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendRankingRewardClickReport]
LogAnalysisTool.LogAnalysisTool_DoSendRankingRewardClickReport = function(clickData)
  local SeasonSOLRankClientFlow = pb.SeasonSOLRankClientFlow:New()
  SeasonSOLRankClientFlow.SeasonNo = clickData.SeasonNo
  SeasonSOLRankClientFlow.MajorLevel = clickData.MajorLevel
  SeasonSOLRankClientFlow.ItemID = clickData.ItemID
  SeasonSOLRankClientFlow.RewardType = clickData.RewardType
  LogAnalysisTool.AddTglog(SeasonSOLRankClientFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2517-2523.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLobbyTeamJoinLog]
LogAnalysisTool.LogAnalysisTool_DoSendLobbyTeamJoinLog = function(inviterId, source, roomId)
  local LobbyTeamJoinFlow = pb.LobbyTeamJoinFlow:New()
  LobbyTeamJoinFlow.InviterID = inviterId
  LobbyTeamJoinFlow.Source = source
  LobbyTeamJoinFlow.RoomID = roomId
  LogAnalysisTool.AddTglog(LobbyTeamJoinFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2525-2544.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DOSendMatchDsCLB]
LogAnalysisTool.LogAnalysisTool_DOSendMatchDsCLB = function(playerId, roomId, domain, serverCLB, port, reconnectType)
  local DsConnectFlow = pb.DsConnectFlow:New()
  DsConnectFlow.RoomID = roomId
  DsConnectFlow.Domain = domain
  DsConnectFlow.ServerCLB = serverCLB
  DsConnectFlow.Port = port
  DsConnectFlow.MobileNetwork = Server.SDKInfoServer:GetNetWorkDetailInfo()
  DsConnectFlow.Network = Server.SDKInfoServer:GetNetworkType()
  DsConnectFlow.ClientVersion = VersionUtil.GetVersionFull()
  DsConnectFlow.IsReconnect = reconnectType
  if Module.NetworkBusiness:IsXunYouSpeedNow() then
    DsConnectFlow.IsUseXunYou = 1
  else
    DsConnectFlow.IsUseXunYou = 0
  end
  LogAnalysisTool.AddTglog(DsConnectFlow)
  LogAnalysisTool._DoSend(true, true)
end

-- Original source @LogAnalysisTool.lua, lines 2546-2567.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DOSendConnectDSFailed]
LogAnalysisTool.LogAnalysisTool_DOSendConnectDSFailed = function(info, dsroomId)
  local DsConnectFlow = pb.DsConnectFailedFlow:New()
  DsConnectFlow.RoomID = dsroomId
  DsConnectFlow.Domain = info.Domain
  DsConnectFlow.ServerCLB = info.Ip
  DsConnectFlow.Port = info.Port
  DsConnectFlow.MobileNetwork = Server.SDKInfoServer:GetNetWorkDetailInfo()
  DsConnectFlow.Network = Server.SDKInfoServer:GetNetworkType()
  DsConnectFlow.ClientVersion = VersionUtil.GetVersionFull()
  DsConnectFlow.KeyActorRepMask = info.ActorRepMask
  DsConnectFlow.TotalInPacketCnt = info.TotalInPackets
  DsConnectFlow.TotalInPacketListCnt = info.TotalInPacketsLost
  DsConnectFlow.TotalOutPacketCnt = info.TotalOutPackets
  DsConnectFlow.TotalOutPacketListCnt = info.TotalOutPacketsLost
  DsConnectFlow.LastRecvPacketSec = info.LastRecvPacketDeltaSecond
  DsConnectFlow.LastRecvAckSec = info.LastAckPakcetDeltaSecond
  DsConnectFlow.ConnectSec = info.ConntectedSecond
  LogAnalysisTool.AddTglog(DsConnectFlow)
  LogAnalysisTool._DoSend(true, true)
end

-- Original source @LogAnalysisTool.lua, lines 2570-2575.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendHeroSelectedReport]
LogAnalysisTool.LogAnalysisTool_DoSendHeroSelectedReport = function(mode, heroId)
  local HeroSelectedFlow = pb.HeroSelectedFlow:New()
  HeroSelectedFlow.Mode = mode
  HeroSelectedFlow.HeroID = heroId
  LogAnalysisTool.AddTglog(HeroSelectedFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2578-2586.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendHeroAccessorySelectedReport]
LogAnalysisTool.LogAnalysisTool_DoSendHeroAccessorySelectedReport = function(heroId, propId, slotId, isUnequipped, reason)
  local HeroAccessorySelectedFlow = pb.HeroAccessorySelectedFlow:New()
  HeroAccessorySelectedFlow.HeroID = heroId
  HeroAccessorySelectedFlow.PropID = propId
  HeroAccessorySelectedFlow.SlotID = slotId
  HeroAccessorySelectedFlow.IsUnequipped = isUnequipped
  HeroAccessorySelectedFlow.Reason = reason
  LogAnalysisTool.AddTglog(HeroAccessorySelectedFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2589-2594.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendHeroAccessoryClientClickReport]
LogAnalysisTool.LogAnalysisTool_DoSendHeroAccessoryClientClickReport = function(heroId, propId)
  local HeroAccessoryClientClick = pb.HeroAccessoryClientClick:New()
  HeroAccessoryClientClick.HeroID = heroId
  HeroAccessoryClientClick.PropID = propId
  LogAnalysisTool.AddTglog(HeroAccessoryClientClick)
end

-- Original source @LogAnalysisTool.lua, lines 2597-2604.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:HeroOpItemSysExpose]
LogAnalysisTool.LogAnalysisTool_HeroOpItemSysExpose = function(inHeroID, inHeroSkinIDe, inHeroSkinCon, inClickItem)
  local HeroOpItemSysExpose = pb.HeroOpItemSysExpose:New()
  HeroOpItemSysExpose.HeroID = inHeroID
  HeroOpItemSysExpose.HeroSkinID = inHeroSkinIDe
  HeroOpItemSysExpose.HeroSkinCon = inHeroSkinCon
  HeroOpItemSysExpose.ClickItem = inClickItem
  LogAnalysisTool.AddTglog(HeroOpItemSysExpose)
end

-- Original source @LogAnalysisTool.lua, lines 2607-2613.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:HeroClickFlow]
LogAnalysisTool.LogAnalysisTool_HeroClickFlow = function(inHeroID, inButtontype, inEnterOrNot)
  local HeroClickFlow = pb.HeroClickFlow:New()
  HeroClickFlow.HeroID = inHeroID
  HeroClickFlow.Buttontype = inButtontype
  HeroClickFlow.EnterOrNot = inEnterOrNot
  LogAnalysisTool.AddTglog(HeroClickFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2615-2630.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendMossUsingLog]
LogAnalysisTool.LogAnalysisTool_DoSendMossUsingLog = function(mossOpenCount, bMossUsed, mossAnswerCount, mossPressCount, mossPressValidCount, answerListStr, pressListStr, answerTimeListStr, pressTimeListStr, asrTimeListStr, selectListStr)
  local MossAIClientReport = pb.MossAIClientReport:New()
  MossAIClientReport.MossClick = mossOpenCount
  MossAIClientReport.MossTalkEfficient = bMossUsed and 1 or 0
  MossAIClientReport.MossTalk = mossAnswerCount
  MossAIClientReport.PressMicCount = mossPressCount
  MossAIClientReport.PressMicValidCount = mossPressValidCount
  MossAIClientReport.MossAISelectedArray = selectListStr
  MossAIClientReport.MossAIPressArray = pressListStr
  MossAIClientReport.MossAIAnswerArray = answerListStr
  MossAIClientReport.MossAIPressTimeArray = pressTimeListStr
  MossAIClientReport.MossAIAnswerTimeArray = answerTimeListStr
  MossAIClientReport.MossAIASRTimeArray = asrTimeListStr
  LogAnalysisTool.AddTglog(MossAIClientReport)
end

-- Original source @LogAnalysisTool.lua, lines 2632-2637.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendAppStoreReviewLog]
LogAnalysisTool.LogAnalysisTool_DoSendAppStoreReviewLog = function(confirmType, triggerType)
  local FeedBackPlayerChoiceFlow = pb.FeedBackPlayerChoiceFlow:New()
  FeedBackPlayerChoiceFlow.OptType = confirmType
  FeedBackPlayerChoiceFlow.TriggerType = triggerType
  LogAnalysisTool.AddTglog(FeedBackPlayerChoiceFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2639-2650.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLobbyNetworkStatus]
LogAnalysisTool.LogAnalysisTool_DoSendLobbyNetworkStatus = function(maxPing, minPing, avgPing, SDPing)
  if pb == nil then
    return
  end
  local PlayerLobbyNetworkStatus = pb.PlayerLobbyNetworkStatus:New()
  PlayerLobbyNetworkStatus.MaxPingMs = maxPing
  PlayerLobbyNetworkStatus.MinPingMs = minPing
  PlayerLobbyNetworkStatus.AvgPingMs = avgPing
  PlayerLobbyNetworkStatus.SDPingMs = SDPing
  PlayerLobbyNetworkStatus.CountryCode = Server.SDKInfoServer:GetLoginRegionCode()
  LogAnalysisTool.AddTglog(PlayerLobbyNetworkStatus)
end

-- Original source @LogAnalysisTool.lua, lines 2652-2665.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendCheckPlayerSeasonRecord]
LogAnalysisTool.LogAnalysisTool_DoSendCheckPlayerSeasonRecord = function(TargetVopenid, PlayMode, SkillLevel, TotalGameTime, TotalFight, TotalValue, WinValue, KillEnemy, ReceiveValue)
  local CheckPlayerSeasonRecord = pb.CheckPlayerSeasonRecord:New()
  CheckPlayerSeasonRecord.TargetVopenid = tostring(TargetVopenid)
  CheckPlayerSeasonRecord.PlayMode = tostring(PlayMode)
  CheckPlayerSeasonRecord.SkillLevel = tostring(SkillLevel)
  CheckPlayerSeasonRecord.TotalGameTime = tostring(TotalGameTime)
  CheckPlayerSeasonRecord.TotalFight = tostring(TotalFight)
  CheckPlayerSeasonRecord.TotalValue = tostring(TotalValue)
  CheckPlayerSeasonRecord.WinValue = tostring(WinValue)
  CheckPlayerSeasonRecord.KillEnemy = tostring(KillEnemy)
  CheckPlayerSeasonRecord.ReceiveValue = tostring(ReceiveValue)
  CheckPlayerSeasonRecord.Level = "0"
  LogAnalysisTool.AddTglog(CheckPlayerSeasonRecord)
end

-- Original source @LogAnalysisTool.lua, lines 2667-2704.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendCheckPlayerSeasonDetailRecord]
LogAnalysisTool.LogAnalysisTool_DoSendCheckPlayerSeasonDetailRecord = function(TargetVopenid, PlayMode, SeasonBest, TotalGameTime, TotalFight, DataTile1, DataDetail11, DataDetail12, DataDetail13, DataTile2, DataDetail21, DataDetail22, DataDetail23, DataTile3, DataDetail31, DataDetail32, DataDetail33)
  local CheckPlayerSeasonDetailRecord = pb.CheckPlayerSeasonDetailRecord:New()
  CheckPlayerSeasonDetailRecord.TargetVopenid = tostring(TargetVopenid)
  CheckPlayerSeasonDetailRecord.PlayMode = tostring(PlayMode)
  CheckPlayerSeasonDetailRecord.TotalGameTime = tostring(TotalGameTime)
  CheckPlayerSeasonDetailRecord.TotalFight = tostring(TotalFight)
  CheckPlayerSeasonDetailRecord.SeasonBest = tostring(SeasonBest)
  CheckPlayerSeasonDetailRecord.DataTile1 = tostring(DataTile1)
  CheckPlayerSeasonDetailRecord.DataDetail11 = tostring(DataDetail11)
  CheckPlayerSeasonDetailRecord.DataDetail12 = tostring(DataDetail12)
  CheckPlayerSeasonDetailRecord.DataDetail13 = tostring(DataDetail13)
  CheckPlayerSeasonDetailRecord.DataTile2 = tostring(DataTile2)
  CheckPlayerSeasonDetailRecord.DataDetail21 = tostring(DataDetail21)
  CheckPlayerSeasonDetailRecord.DataDetail22 = tostring(DataDetail22)
  CheckPlayerSeasonDetailRecord.DataDetail23 = tostring(DataDetail23)
  CheckPlayerSeasonDetailRecord.DataTile3 = tostring(DataTile3)
  CheckPlayerSeasonDetailRecord.DataDetail31 = tostring(DataDetail31)
  CheckPlayerSeasonDetailRecord.DataDetail32 = tostring(DataDetail32)
  CheckPlayerSeasonDetailRecord.DataDetail33 = tostring(DataDetail33)
  LogAnalysisTool.AddTglog(CheckPlayerSeasonDetailRecord)
end

-- Original source @LogAnalysisTool.lua, lines 2706-2726.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPlayerMatchFlows]
LogAnalysisTool.LogAnalysisTool_DoSendPlayerMatchFlows = function(param)
  if param and param.TraceID and param.TraceID ~= "" then
    local PlayerMatchFlow = pb.PlayerMatchFlow:New()
    PlayerMatchFlow.ChannelId = param.ChannelId or 0
    PlayerMatchFlow.ClientIp = param.ClientIp or ""
    PlayerMatchFlow.Code = param.Code or 0
    PlayerMatchFlow.DsIp = param.DsIp or ""
    PlayerMatchFlow.DsPort = param.DsPort or ""
    PlayerMatchFlow.Event = param.Event or 0
    PlayerMatchFlow.FlowId = param.FlowId or 0
    PlayerMatchFlow.IsCaptial = param.IsCaptial or 0
    PlayerMatchFlow.IsTeam = param.IsTeam or 0
    PlayerMatchFlow.ModeId = param.ModeId or 0
    PlayerMatchFlow.Msg = param.Msg or ""
    PlayerMatchFlow.PersonNum = param.PersonNum or 1
    PlayerMatchFlow.Status = param.Status or 1
    PlayerMatchFlow.TraceID = param.TraceID or ""
    PlayerMatchFlow.DsRoomId = param.DsRoomId or ""
    LogAnalysisTool.AddTglog(PlayerMatchFlow)
  end
end

-- Original source @LogAnalysisTool.lua, lines 2728-2737.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPlayerMatchError]
LogAnalysisTool.LogAnalysisTool_DoSendPlayerMatchError = function(param)
  if param and param.TraceID and param.TraceID ~= "" then
    local PlayerMatchError = pb.PlayerMatchError:New()
    PlayerMatchError.TraceID = param.TraceID or ""
    PlayerMatchError.Type = param.Type or 0
    PlayerMatchError.ErrorCode = param.ErrorCode or 0
    PlayerMatchError.ChannelId = param.ChannelId or 0
    LogAnalysisTool.AddTglog(PlayerMatchError)
  end
end

-- Original source @LogAnalysisTool.lua, lines 2739-2748.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendMatchFailedLog]
LogAnalysisTool.LogAnalysisTool_DoSendMatchFailedLog = function(logData)
  local clientLogFlow = pb.ClientLogNewFlow:New()
  clientLogFlow.ErrCode = logData.ErrCode
  clientLogFlow.GameMode = logData.GameMode
  clientLogFlow.MatchGrupId = logData.MatchGrupId
  clientLogFlow.MatchModeIds = logData.MatchModeIds
  clientLogFlow.LogContent = logData.LogContent
  LogAnalysisTool.AddTglog(clientLogFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2750-2764.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPlayerMachineMemory]
LogAnalysisTool.LogAnalysisTool_DoSendPlayerMachineMemory = function(memorySpace, totalSpace, dFUseSpace)
  if memorySpace then
    local PlayerMachineMemory = pb.PlayerMachineMemory:New()
    PlayerMachineMemory.MemorySpace = memorySpace
    PlayerMachineMemory.DFGameMemorySpace = dFUseSpace
    PlayerMachineMemory.DeviceTotalMemorySpace = totalSpace
    local ret = Facade.ConfigManager:GetBoolean("LiteDownloadHDFlag", false)
    if ret then
      PlayerMachineMemory.LiteDownloadHDFlag = 1
    else
      PlayerMachineMemory.LiteDownloadHDFlag = 0
    end
    LogAnalysisTool.AddTglog(PlayerMachineMemory)
  end
end

-- Original source @LogAnalysisTool.lua, lines 2766-2774.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendXunYouState]
LogAnalysisTool.LogAnalysisTool_DoSendXunYouState = function(eventID, curNetDalay, downloadState, result, speedNetDelay)
  local XunYouSpeedFlow = pb.XunYouSpeedFlow:New()
  XunYouSpeedFlow.EventID = eventID
  XunYouSpeedFlow.CurNetDelay = curNetDalay
  XunYouSpeedFlow.DownloadState = downloadState
  XunYouSpeedFlow.Result = result
  XunYouSpeedFlow.SpeedNetDelay = speedNetDelay
  LogAnalysisTool.AddTglog(XunYouSpeedFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2777-2787.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLobbyBannerLog]
LogAnalysisTool.LogAnalysisTool_DoSendLobbyBannerLog = function(bannerId, bannerIdList)
  local LobbyBannersBehaviorClient = pb.LobbyBannersBehaviorClient:New()
  LobbyBannersBehaviorClient.CurBanner = bannerId or 0
  LobbyBannersBehaviorClient.BannerIDs = ""
  if bannerIdList and 0 < #bannerIdList then
    for index, id in ipairs(bannerIdList) do
      LobbyBannersBehaviorClient.BannerIDs = LobbyBannersBehaviorClient.BannerIDs .. tostring(id) .. ";"
    end
  end
  LogAnalysisTool.AddTglog(LobbyBannersBehaviorClient)
end

-- Original source @LogAnalysisTool.lua, lines 2790-2802.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoRoleSkinLotteryLog]
LogAnalysisTool.LogAnalysisTool_DoRoleSkinLotteryLog = function(LotteryId, LotteryType, LotteryRound, CostItemId, CostItemNum, CostTotal, Rewards, IsLuck)
  local ShopRoleSkinLotteryFlow = pb.ShopRoleSkinLotteryFlow:New()
  ShopRoleSkinLotteryFlow.LotteryId = LotteryId
  ShopRoleSkinLotteryFlow.LotteryType = LotteryType
  ShopRoleSkinLotteryFlow.LotteryRound = LotteryRound
  ShopRoleSkinLotteryFlow.CostItemId = CostItemId
  ShopRoleSkinLotteryFlow.CostItemNum = CostItemNum
  ShopRoleSkinLotteryFlow.CostTotal = CostTotal
  ShopRoleSkinLotteryFlow.Rewards = Rewards
  ShopRoleSkinLotteryFlow.IsLuck = IsLuck
  LogAnalysisTool.AddTglog(ShopRoleSkinLotteryFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2805-2810.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendFriendApplyLog]
LogAnalysisTool.LogAnalysisTool_DoSendFriendApplyLog = function(friendApplySource)
  friendApplySource = friendApplySource or 99
  local friendApplyFlow = pb.FriendApplyFlow:New()
  friendApplyFlow.FriendApplySource = friendApplySource
  LogAnalysisTool.AddTglog(friendApplyFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2813-2818.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendTeamInviteAndApplyJoinReqLog]
LogAnalysisTool.LogAnalysisTool_DoSendTeamInviteAndApplyJoinReqLog = function(source)
  source = source or 99
  local reqInst = pb.LobbyTeamReleaseInviteFlow:New()
  reqInst.InviteSource = source
  LogAnalysisTool.AddTglog(reqInst)
end

-- Original source @LogAnalysisTool.lua, lines 2821-2826.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendTeamInviteAndApplyJoinResLog]
LogAnalysisTool.LogAnalysisTool_DoSendTeamInviteAndApplyJoinResLog = function(source)
  source = source or 99
  local reqInst = pb.LobbyTeamResponseInviteFlow:New()
  reqInst.InviteSource = source
  LogAnalysisTool.AddTglog(reqInst)
end

-- Original source @LogAnalysisTool.lua, lines 2829-2835.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendDiscordManulBindResLog]
LogAnalysisTool.LogAnalysisTool_DoSendDiscordManulBindResLog = function(bIsSuccess)
  local reqInst = pb.DicordFlow:New()
  reqInst.EventID = 1
  reqInst.Result = bIsSuccess and 1 or 2
  reqInst.Discordid = 0
  LogAnalysisTool.AddTglog(reqInst)
end

-- Original source @LogAnalysisTool.lua, lines 2838-2846.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoRankBoardExposureFlow]
LogAnalysisTool.LogAnalysisTool_DoRankBoardExposureFlow = function(source)
  local req = pb.RankBoardExposureFlow:New()
  req.ExposureType = source.ExposureType
  req.DataTypelD = source.DataTypelD
  req.RankBoardlD = source.RankBoardlD
  req.RankBoardRegion = source.RankBoardRegion
  req.RankBoardRegionAdcode = source.RankBoardRegionAdcode
  LogAnalysisTool.AddTglog(req)
end

-- Original source @LogAnalysisTool.lua, lines 2849-2853.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPlayerUsedGameVoiceLog]
LogAnalysisTool.LogAnalysisTool_DoSendPlayerUsedGameVoiceLog = function(voiceAudioKey)
  local reqInst = pb.PlayerUsedVoiceAudioFlow:New()
  reqInst.VoiceAudioKey = voiceAudioKey
  LogAnalysisTool.AddTglog(reqInst)
end

-- Original source @LogAnalysisTool.lua, lines 2855-2861.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendMysticalMiniGameTriggerFlow]
LogAnalysisTool.LogAnalysisTool_DoSendMysticalMiniGameTriggerFlow = function(skinid, gamemode, playingTime)
  local log = pb.CollectionMysticalMiniGameTirggerFlow:New()
  log.SkinID = skinid
  log.MiniGameModeID = gamemode
  log.DurationSec = tonumber(playingTime)
  LogAnalysisTool.AddTglog(log)
end

-- Original source @LogAnalysisTool.lua, lines 2865-2872.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:LogArmoryFilterSelection]
LogAnalysisTool.LogAnalysisTool_LogArmoryFilterSelection = function(itemType, seasonID)
  if IsBuildRegionGA() then
    local reqInst = pb.PlayerUsedVoiceAudioFlow:New()
    reqInst.VoiceAudioKey = voiceAudioKey
    LogAnalysisTool.AddTglog(reqInst)
  end
end

-- Original source @LogAnalysisTool.lua, lines 2879-2885.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithSolutionReportedData]
LogAnalysisTool.LogAnalysisTool_GunsmithSolutionReportedData = function(ConfigType, Mode, Name)
  local reqInst = pb.GunSmithCodeUsedFlow:New()
  reqInst.ConfigType = ConfigType
  reqInst.Mode = Mode
  reqInst.Name = tostring(Name)
  LogAnalysisTool.AddTglog(reqInst)
end

-- Original source @LogAnalysisTool.lua, lines 2887-2895.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:GunsmithSolutionShareCodeReportedData]
LogAnalysisTool.LogAnalysisTool_GunsmithSolutionShareCodeReportedData = function(SharingCode, Mode, RecID, Component)
  local reqInst = pb.GunSmithCodeUsedFlow:New()
  reqInst.SharingCode = tostring(SharingCode)
  reqInst.ConfigType = 3
  reqInst.Mode = Mode
  reqInst.RecID = RecID
  reqInst.Component = Component
  LogAnalysisTool.AddTglog(reqInst)
end

-- Original source @LogAnalysisTool.lua, lines 2902-2910.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ShopSetMandelBoxUpUIFlow]
LogAnalysisTool.LogAnalysisTool_ShopSetMandelBoxUpUIFlow = function(BoxId, GroupId, PropId, SourceUI)
  local reqInst = pb.ShopSetMandelBoxUpUIFlow:New()
  reqInst.BoxId = BoxId
  reqInst.GroupId = GroupId
  reqInst.PropId = PropId
  reqInst.SourceUI = SourceUI
  LogAnalysisTool.AddTglog(reqInst)
  LogAnalysisTool._DoSend(true, true)
end

-- Original source @LogAnalysisTool.lua, lines 2912-2919.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ShopEnterMandelBoxUpUIFlow]
LogAnalysisTool.LogAnalysisTool_ShopEnterMandelBoxUpUIFlow = function(BoxId, GroupId, SourceUI)
  local reqInst = pb.ShopEnterMandelBoxUpUIFlow:New()
  reqInst.BoxId = BoxId
  reqInst.GroupId = GroupId
  reqInst.SourceUI = SourceUI
  LogAnalysisTool.AddTglog(reqInst)
  LogAnalysisTool._DoSend(true, true)
end

-- Original source @LogAnalysisTool.lua, lines 2921-2927.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ShopEnterMandelOpenUIFlow]
LogAnalysisTool.LogAnalysisTool_ShopEnterMandelOpenUIFlow = function(BoxId, SourceUI)
  local reqInst = pb.ShopEnterMandelOpenUIFlow:New()
  reqInst.BoxId = BoxId
  reqInst.SourceUI = SourceUI
  LogAnalysisTool.AddTglog(reqInst)
  LogAnalysisTool._DoSend(true, true)
end

-- Original source @LogAnalysisTool.lua, lines 2935-2940.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:BattlePassUnlockVisitFlow]
LogAnalysisTool.LogAnalysisTool_BattlePassUnlockVisitFlow = function(Tier)
  local reqInst = pb.BattlePassUnlockVisitFlow:New()
  reqInst.Tier = Tier
  LogAnalysisTool.AddTglog(reqInst)
  LogAnalysisTool._DoSend(true, true)
end

-- Original source @LogAnalysisTool.lua, lines 2942-2947.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:BattlePassJumpSourceFlow]
LogAnalysisTool.LogAnalysisTool_BattlePassJumpSourceFlow = function(Source)
  local reqInst = pb.BattlePassJumpSourceFlow:New()
  reqInst.Source = Source
  LogAnalysisTool.AddTglog(reqInst)
  LogAnalysisTool._DoSend(true, true)
end

-- Original source @LogAnalysisTool.lua, lines 2952-2957.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ReportGamePing]
LogAnalysisTool.LogAnalysisTool_ReportGamePing = function(ping, bIsUseXunYou)
  local gameping = pb.GamePingFlow:New()
  gameping.Ping = ping
  gameping.IsUseXunYou = bIsUseXunYou and 1 or 0
  LogAnalysisTool.AddTglog(gameping)
end

-- Original source @LogAnalysisTool.lua, lines 2959-2963.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ReportXunYouWindows]
LogAnalysisTool.LogAnalysisTool_ReportXunYouWindows = function(bConfirm)
  local XunYouWindowFlow = pb.XunYouWindowsFlow:New()
  XunYouWindowFlow.OpType = bConfirm and 1 or 2
  LogAnalysisTool.AddTglog(XunYouWindowFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2965-2968.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ReportXunYouMail]
LogAnalysisTool.LogAnalysisTool_ReportXunYouMail = function()
  local XunYouMailFlow = pb.XunYouMailFlow:New()
  LogAnalysisTool.AddTglog(XunYouMailFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2970-2975.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ReportBootFlow]
LogAnalysisTool.LogAnalysisTool_ReportBootFlow = function(eventID, resultID)
  local BootFlow = pb.BootSecurityFlow:New()
  BootFlow.EventID = eventID
  BootFlow.ResultID = resultID
  LogAnalysisTool.AddTglog(BootFlow)
end

-- Original source @LogAnalysisTool.lua, lines 2990-2996.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ReportCollectionRoomButtonClickedFlow]
LogAnalysisTool.LogAnalysisTool_ReportCollectionRoomButtonClickedFlow = function(buttonType, extraInfo)
  log("ReportCollectionRoomButtonClickedFlow", buttonType, extraInfo)
  local reqInst = pb.CollectionRoomButtonClickedFlow:New()
  reqInst.ButtonType = buttonType or 0
  reqInst.ExtraInfo = extraInfo and tostring(extraInfo) or ""
  LogAnalysisTool.AddTglog(reqInst)
end

-- Original source @LogAnalysisTool.lua, lines 2999-3017.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SerializeCSPlatformSessionConnectionNtf]
LogAnalysisTool.LogAnalysisTool_SerializeCSPlatformSessionConnectionNtf = function(tb, encoder)
  if tb.PlayerName then
    encoder:addstr(1, tb.PlayerName)
  end
  if tb.PackQuestID then
    encoder:addi32(2, tb.PackQuestID)
  end
  if tb.IsRankedMatch then
    encoder:addbool(3, tb.IsRankedMatch)
  end
  if tb.AddMemberType then
    encoder:addu32(4, tb.AddMemberType)
  end
  if tb.create_token then
    encoder:addi64(5, tb.create_token)
  end
  if tb.InviterId then
    encoder:addu64(6, tb.InviterId)
  end
  if tb.IsFakeSession then
    encoder:addbool(7, tb.IsFakeSession)
  end
  if tb.RoomID then
    encoder:addu64(8, tb.RoomID)
  end
  if tb.TeamID then
    encoder:addu64(9, tb.TeamID)
  end
  if tb.GroupID then
    encoder:addu64(10, tb.GroupID)
  end
  if tb.CapitalID then
    encoder:addu64(11, tb.CapitalID)
  end
  if tb.InviteeId then
    encoder:addu64(12, tb.InviteeId)
  end
  if tb.Modes then
    for i = 1, #tb.Modes do
      LogAnalysisTool.SerializeMatchModeInfo(tb.Modes[i], encoder:addsubmsg(13))
    end
  end
end

-- Original source @LogAnalysisTool.lua, lines 3022-3053.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DeserializeCSPlatformSessionConnectionNtf]
LogAnalysisTool.LogAnalysisTool_DeserializeCSPlatformSessionConnectionNtf = function(decoder)
  local PB_USE_DYNAMIC_UD = _ENV.PB_USE_DYNAMIC_UD
  local tb = PB_USE_DYNAMIC_UD and setmetatable({}, pb.__pb_CSPlatformSessionConnectionNtf) or {}
  local __PlayerName = decoder:getstr(1)
  if not PB_USE_DYNAMIC_UD or __PlayerName ~= "" then
    tb.PlayerName = __PlayerName
  end
  tb.PackQuestID = decoder:geti32ary(2)
  local __IsRankedMatch = decoder:getbool(3)
  if not PB_USE_DYNAMIC_UD or __IsRankedMatch ~= false then
    tb.IsRankedMatch = __IsRankedMatch
  end
  local __AddMemberType = decoder:getu32(4)
  if not PB_USE_DYNAMIC_UD or __AddMemberType ~= 0 then
    tb.AddMemberType = __AddMemberType
  end
  local __create_token = decoder:geti64(5)
  if not PB_USE_DYNAMIC_UD or __create_token ~= 0 then
    tb.create_token = __create_token
  end
  local __InviterId = decoder:getu64(6)
  if not PB_USE_DYNAMIC_UD or __InviterId ~= 0 then
    tb.InviterId = __InviterId
  end
  local __IsFakeSession = decoder:getbool(7)
  if not PB_USE_DYNAMIC_UD or __IsFakeSession ~= false then
    tb.IsFakeSession = __IsFakeSession
  end
  local __RoomID = decoder:getu64(8)
  if not PB_USE_DYNAMIC_UD or __RoomID ~= 0 then
    tb.RoomID = __RoomID
  end
  local __TeamID = decoder:getu64(9)
  if not PB_USE_DYNAMIC_UD or __TeamID ~= 0 then
    tb.TeamID = __TeamID
  end
  local __GroupID = decoder:getu64(10)
  if not PB_USE_DYNAMIC_UD or __GroupID ~= 0 then
    tb.GroupID = __GroupID
  end
  local __CapitalID = decoder:getu64(11)
  if not PB_USE_DYNAMIC_UD or __CapitalID ~= 0 then
    tb.CapitalID = __CapitalID
  end
  local __InviteeId = decoder:getu64(12)
  if not PB_USE_DYNAMIC_UD or __InviteeId ~= 0 then
    tb.InviteeId = __InviteeId
  end
  tb.Modes = {}
  for k, v in pairs(decoder:getsubmsgary(13)) do
    tb.Modes[k] = LogAnalysisTool.DeserializeMatchModeInfo(v)
  end
  return tb
end

-- Original source @LogAnalysisTool.lua, lines 3057-3079.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SerializeCSTeamCreateForLeaderAndJoinReq]
LogAnalysisTool.LogAnalysisTool_SerializeCSTeamCreateForLeaderAndJoinReq = function(tb, encoder)
  if tb.MatchID then
    encoder:addu32(1, tb.MatchID)
  end
  if tb.Mode then
    LogAnalysisTool.SerializeMatchModeInfo(tb.Mode, encoder:addsubmsg(2))
  end
  if tb.Modes then
    for i = 1, #tb.Modes do
      LogAnalysisTool.SerializeMatchModeInfo(tb.Modes[i], encoder:addsubmsg(3))
    end
  end
  if tb.TargetLeaderID then
    encoder:addu64(4, tb.TargetLeaderID)
  end
  if tb.AddMemberType then
    encoder:addu32(5, tb.AddMemberType)
  end
  if tb.spawn_point then
    encoder:addu64(6, tb.spawn_point)
  end
  if tb.GroupID then
    encoder:addu64(7, tb.GroupID)
  end
  if tb.IsAddMember then
    encoder:addbool(8, tb.IsAddMember)
  end
  if tb.PackQuestID then
    encoder:addi32(9, tb.PackQuestID)
  end
  if tb.CreateType then
    encoder:addi32(10, tb.CreateType)
  end
  if tb.IsRankedMatch then
    encoder:addbool(11, tb.IsRankedMatch)
  end
  if tb.source then
    encoder:addu32(12, tb.source)
  end
  if tb.RoomID then
    encoder:addu64(13, tb.RoomID)
  end
  if tb.SpecialChannel then
    encoder:addi32(14, tb.SpecialChannel)
  end
  if tb.chat_room_id then
    encoder:addu64(15, tb.chat_room_id)
  end
  if tb.create_token then
    encoder:addi64(16, tb.create_token)
  end
  if tb.TargetMemberID then
    encoder:addu64(17, tb.TargetMemberID)
  end
end

-- Original source @LogAnalysisTool.lua, lines 3082-3120.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DeserializeCSTeamCreateForLeaderAndJoinReq]
LogAnalysisTool.LogAnalysisTool_DeserializeCSTeamCreateForLeaderAndJoinReq = function(decoder)
  local PB_USE_DYNAMIC_UD = _ENV.PB_USE_DYNAMIC_UD
  local tb = PB_USE_DYNAMIC_UD and setmetatable({}, pb.__pb_CSTeamCreateForLeaderAndJoinReq) or {}
  local __MatchID = decoder:getu32(1)
  if not PB_USE_DYNAMIC_UD or __MatchID ~= 0 then
    tb.MatchID = __MatchID
  end
  tb.Mode = LogAnalysisTool.DeserializeMatchModeInfo(decoder:getsubmsg(2))
  tb.Modes = {}
  for k, v in pairs(decoder:getsubmsgary(3)) do
    tb.Modes[k] = LogAnalysisTool.DeserializeMatchModeInfo(v)
  end
  local __TargetLeaderID = decoder:getu64(4)
  if not PB_USE_DYNAMIC_UD or __TargetLeaderID ~= 0 then
    tb.TargetLeaderID = __TargetLeaderID
  end
  local __AddMemberType = decoder:getu32(5)
  if not PB_USE_DYNAMIC_UD or __AddMemberType ~= 0 then
    tb.AddMemberType = __AddMemberType
  end
  local __spawn_point = decoder:getu64(6)
  if not PB_USE_DYNAMIC_UD or __spawn_point ~= 0 then
    tb.spawn_point = __spawn_point
  end
  local __GroupID = decoder:getu64(7)
  if not PB_USE_DYNAMIC_UD or __GroupID ~= 0 then
    tb.GroupID = __GroupID
  end
  local __IsAddMember = decoder:getbool(8)
  if not PB_USE_DYNAMIC_UD or __IsAddMember ~= false then
    tb.IsAddMember = __IsAddMember
  end
  tb.PackQuestID = decoder:geti32ary(9)
  local __CreateType = decoder:geti32(10)
  if not PB_USE_DYNAMIC_UD or __CreateType ~= 0 then
    tb.CreateType = __CreateType
  end
  local __IsRankedMatch = decoder:getbool(11)
  if not PB_USE_DYNAMIC_UD or __IsRankedMatch ~= false then
    tb.IsRankedMatch = __IsRankedMatch
  end
  local __source = decoder:getu32(12)
  if not PB_USE_DYNAMIC_UD or __source ~= 0 then
    tb.source = __source
  end
  local __RoomID = decoder:getu64(13)
  if not PB_USE_DYNAMIC_UD or __RoomID ~= 0 then
    tb.RoomID = __RoomID
  end
  local __SpecialChannel = decoder:geti32(14)
  if not PB_USE_DYNAMIC_UD or __SpecialChannel ~= 0 then
    tb.SpecialChannel = __SpecialChannel
  end
  local __chat_room_id = decoder:getu64(15)
  if not PB_USE_DYNAMIC_UD or __chat_room_id ~= 0 then
    tb.chat_room_id = __chat_room_id
  end
  local __create_token = decoder:geti64(16)
  if not PB_USE_DYNAMIC_UD or __create_token ~= 0 then
    tb.create_token = __create_token
  end
  local __TargetMemberID = decoder:getu64(17)
  if not PB_USE_DYNAMIC_UD or __TargetMemberID ~= 0 then
    tb.TargetMemberID = __TargetMemberID
  end
  return tb
end

-- Original source @LogAnalysisTool.lua, lines 3123-3132.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:SerializeMatchModeInfo]
LogAnalysisTool.LogAnalysisTool_SerializeMatchModeInfo = function(tb, encoder)
  if tb.game_mode then
    encoder:addu32(1, tb.game_mode)
  end
  if tb.game_rule then
    encoder:addu32(2, tb.game_rule)
  end
  if tb.sub_mode then
    encoder:addu32(3, tb.sub_mode)
  end
  if tb.team_mode then
    encoder:addu32(4, tb.team_mode)
  end
  if tb.raid_id then
    encoder:addu32(5, tb.raid_id)
  end
  if tb.map_id then
    encoder:addu32(6, tb.map_id)
  end
  if tb.match_mode_id then
    encoder:addu64(7, tb.match_mode_id)
  end
  if tb.scheme_pool_id then
    encoder:addi64(8, tb.scheme_pool_id)
  end
end

-- Original source @LogAnalysisTool.lua, lines 3135-3155.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DeserializeMatchModeInfo]
LogAnalysisTool.LogAnalysisTool_DeserializeMatchModeInfo = function(decoder)
  local PB_USE_DYNAMIC_UD = _ENV.PB_USE_DYNAMIC_UD
  local tb = PB_USE_DYNAMIC_UD and setmetatable({}, pb.__pb_MatchModeInfo) or {}
  local __game_mode = decoder:getu32(1)
  if not PB_USE_DYNAMIC_UD or __game_mode ~= 0 then
    tb.game_mode = __game_mode
  end
  local __game_rule = decoder:getu32(2)
  if not PB_USE_DYNAMIC_UD or __game_rule ~= 0 then
    tb.game_rule = __game_rule
  end
  local __sub_mode = decoder:getu32(3)
  if not PB_USE_DYNAMIC_UD or __sub_mode ~= 0 then
    tb.sub_mode = __sub_mode
  end
  local __team_mode = decoder:getu32(4)
  if not PB_USE_DYNAMIC_UD or __team_mode ~= 0 then
    tb.team_mode = __team_mode
  end
  local __raid_id = decoder:getu32(5)
  if not PB_USE_DYNAMIC_UD or __raid_id ~= 0 then
    tb.raid_id = __raid_id
  end
  local __map_id = decoder:getu32(6)
  if not PB_USE_DYNAMIC_UD or __map_id ~= 0 then
    tb.map_id = __map_id
  end
  local __match_mode_id = decoder:getu64(7)
  if not PB_USE_DYNAMIC_UD or __match_mode_id ~= 0 then
    tb.match_mode_id = __match_mode_id
  end
  local __scheme_pool_id = decoder:geti64(8)
  if not PB_USE_DYNAMIC_UD or __scheme_pool_id ~= 0 then
    tb.scheme_pool_id = __scheme_pool_id
  end
  return tb
end

-- Original source @LogAnalysisTool.lua, lines 3157-3164.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSteamExpansionPackTest]
LogAnalysisTool.LogAnalysisTool_DoSendSteamExpansionPackTest = function(IsInstalled, MarkerFile1, MarkerFile2, MarkerFile3)
  local SteamExpansionPackTestFlow = pb.SteamExpansionPackTest:New()
  SteamExpansionPackTestFlow.IsInstalled = IsInstalled
  SteamExpansionPackTestFlow.MarkerFile1 = MarkerFile1
  SteamExpansionPackTestFlow.MarkerFile2 = MarkerFile2
  SteamExpansionPackTestFlow.MarkerFile3 = MarkerFile3
  LogAnalysisTool.AddTglog(SteamExpansionPackTestFlow)
end

-- Original source @LogAnalysisTool.lua, lines 3166-3170.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSafePopWindowFlow]
LogAnalysisTool.LogAnalysisTool_DoSendSafePopWindowFlow = function(type)
  local SafePopWindowFlow = pb.SafePopWindowFlow:New()
  SafePopWindowFlow.Type = type or 0
  LogAnalysisTool.AddTglog(SafePopWindowFlow)
end

-- Original source @LogAnalysisTool.lua, lines 3173-3177.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPlayerHistoryInfo]
LogAnalysisTool.LogAnalysisTool_DoSendPlayerHistoryInfo = function(jumpSource)
  local tglog = pb.PlayerHistoryInfo:New()
  tglog.JumpSource = jumpSource or 0
  LogAnalysisTool.AddTglog(tglog)
end

-- Original source @LogAnalysisTool.lua, lines 3179-3188.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendLoadingTimeRecord]
LogAnalysisTool.LogAnalysisTool_DoSendLoadingTimeRecord = function(loadingContext)
  local tglog = pb.LoadingTimeRecordReq:New()
  tglog.MatchModeID = loadingContext.MatchModeId or 0
  tglog.RoomID = loadingContext.RoomId or 0
  tglog.Result = 1
  tglog.PlayerId = loadingContext.PlayerId or 0
  tglog.LoadingTime = loadingContext.endTime - loadingContext.startTime
  LogAnalysisTool.AddTglog(tglog)
  LogAnalysisTool._DoSend(true, true)
end

-- Original source @LogAnalysisTool.lua, lines 3194-3206.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSeasonQuestBoardViewFlowLog].<upvalue:_IsSeasonQuestParticipated>
LogAnalysisTool.LogAnalysisTool_DoSendSeasonQuestBoardViewFlowLog = function()
  local lineInfo = Server.QuestServer:GetCurrentSeasonLine()
  if not lineInfo then
    return 0
  end
  for _, groupId in ipairs(lineInfo:GetGroupIDList()) do
    for _, questId in ipairs(lineInfo:GetAllQuestIdsByGroupID(groupId) or {}) do
      local questInfo = Server.QuestServer:GetQuestInfoById(questId)
      if questInfo and questInfo.state and questInfo.state >= QuestState.Accepted then
        return 1
      end
    end
  end
  return 0
end

-- Original source @LogAnalysisTool.lua, lines 3211-3249.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSeasonQuestBoardViewFlowLog].<upvalue:_BuildUnlockedIdsStrings>
LogAnalysisTool.LogAnalysisTool_DoSendSeasonQuestBoardViewFlowLog__L3211_3249 = function()
  local boardData = Server.QuestServer:GetInvestigationBoardData()
  if not boardData then
    return "", "", ""
  end
  local parentIds = {}
  local childIds = {}
  local childTextIds = {}
  for interactionId, cache in pairs(boardData.cacheUnlock) do
    if cache.mainUnlocked then
      table.insert(parentIds, tostring(interactionId))
      local allSubs = boardData:GetAllSubItemsData(interactionId)
      for _, subEntry in ipairs(allSubs) do
        if subEntry.cardUnlocked and subEntry.subData.subId then
          local subId = subEntry.subData.subId
          table.insert(childIds, tostring(subId))
          local subState = boardData:BuildSubItemState(subEntry.subData, false)
          if subState and subState.subUnlockedFlags then
            local parts = {
              tostring(subId)
            }
            for i, unlocked in ipairs(subState.subUnlockedFlags) do
              if unlocked then
                table.insert(parts, tostring(i))
              end
            end
            if 1 < #parts then
              table.insert(childTextIds, table.concat(parts, ","))
            end
          end
        end
      end
    end
  end
  return table.concat(parentIds, ";"), table.concat(childIds, ";"), table.concat(childTextIds, ";")
end

-- Original source @LogAnalysisTool.lua, lines 3253-3269.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSeasonQuestBoardViewFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendSeasonQuestBoardViewFlowLog__L3253_3269 = function(boardType)
  if boardType ~= 1 and boardType ~= 2 and boardType ~= 3 then
    logerror("[LogAnalysisTool] DoSendSeasonQuestBoardViewFlowLog: invalid boardType =", tostring(boardType), "; expected 1/2/3, abort")
    return
  end
  local tglog = pb.SeasonQuestBoardViewFlow:New()
  tglog.BoardType = boardType
  local parentIds, childIds, childTextIds = _BuildUnlockedIdsStrings()
  tglog.UnlockedParentChapterIds = parentIds
  tglog.UnlockedChildChapterIds = childIds
  tglog.UnlockedChildChapterTextIds = childTextIds
  tglog.IsSeasonQuestParticipated = _IsSeasonQuestParticipated()
  LogAnalysisTool.AddTglog(tglog)
end

-- Original source @LogAnalysisTool.lua, lines 3273-3277.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSeasonQuestBoardParentChapterViewFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendSeasonQuestBoardParentChapterViewFlowLog = function(parentChapterId)
  local tglog = pb.SeasonQuestBoardParentChapterViewFlow:New()
  tglog.ParentChapterId = parentChapterId or 0
  LogAnalysisTool.AddTglog(tglog)
end

-- Original source @LogAnalysisTool.lua, lines 3282-3287.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendSeasonQuestBoardChildChapterViewFlowLog]
LogAnalysisTool.LogAnalysisTool_DoSendSeasonQuestBoardChildChapterViewFlowLog = function(parentChapterId, childChapterId)
  local tglog = pb.SeasonQuestBoardChildChapterViewFlow:New()
  tglog.ParentChapterId = parentChapterId or 0
  tglog.ChildChapterId = childChapterId or 0
  LogAnalysisTool.AddTglog(tglog)
end

-- Original source @LogAnalysisTool.lua, lines 3290-3293.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendOverseaFlow]
LogAnalysisTool.LogAnalysisTool_DoSendOverseaFlow = function(loginFlow, bImmediately, bHighFrequency)
  LogAnalysisTool.AddTglog(loginFlow)
  LogAnalysisTool._DoSend(bImmediately, bHighFrequency)
end

-- Original source @LogAnalysisTool.lua, lines 3297-3305.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:DoSendPendantCabinetLog]
LogAnalysisTool.LogAnalysisTool_DoSendPendantCabinetLog = function()
  local cabinetBtnFlow = pb.CabinetBtnFlow:New()
  cabinetBtnFlow.PlayerId = Server.AccountServer:GetPlayerId()
  cabinetBtnFlow.BtnClickRecord = ""
  for key, value in pairs(recordLogData.PendantCabinetInfo.BtnClickRecord) do
    cabinetBtnFlow.BtnClickRecord = cabinetBtnFlow.BtnClickRecord .. key .. ":" .. value .. ";"
  end
  LogAnalysisTool.AddTglog(cabinetBtnFlow)
end

-- Original source @LogAnalysisTool.lua, lines 3308-3311.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:ResetPendantCabinetLog]
LogAnalysisTool.LogAnalysisTool_ResetPendantCabinetLog = function()
  recordLogData.PendantCabinetInfo = {}
  recordLogData.PendantCabinetInfo.BtnClickRecord = {}
end

-- Original source @LogAnalysisTool.lua, lines 3313-3316.
-- First live path: PRIMARY._G[string:LogAnalysisTool][string:AddPendantCabinetBtnClickRecord]
LogAnalysisTool.LogAnalysisTool_AddPendantCabinetBtnClickRecord = function(btnID)
  declare_if_nil(recordLogData.PendantCabinetInfo.BtnClickRecord, btnID, 0)
  recordLogData.PendantCabinetInfo.BtnClickRecord[btnID] = recordLogData.PendantCabinetInfo.BtnClickRecord[btnID] + 1
end

return LogAnalysisTool
