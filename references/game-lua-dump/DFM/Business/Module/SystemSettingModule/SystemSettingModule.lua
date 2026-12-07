-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.SystemSettingModule
-- Debug sources: @SystemSettingModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingModule = {}

-- Original source @SystemSettingModule.lua, lines 67-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:Ctor]
SystemSettingModule.Ctor = function(self)
  loginfo("SystemSettingModule:Ctor()")
  self._clientBaseSetting = UClientBaseSetting.Get()
  self._clientControlSetting = UClientControlSetting.Get()
  self._clientVehicleSetting = UClientVehicleSetting.Get()
  self._clientSensitivitySetting = UClientSensitivitySetting.Get()
  self._clientSolSetting = UClientSolSetting.Get()
  self.gameHudState_cutscene_existed = false
end

-- Original source @SystemSettingModule.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ShowSystemSettingHDEntrance]
SystemSettingModule.ShowSystemSettingHDEntrance = function(self)
  return SystemSettingLogic.ShowSystemSettingHDEntrance()
end

-- Original source @SystemSettingModule.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:HideSystemSettingHDEntrance]
SystemSettingModule.HideSystemSettingHDEntrance = function(self)
  return SystemSettingLogic.HideSystemSettingHDEntrance()
end

-- Original source @SystemSettingModule.lua, lines 87-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ShowSystemSettingMainView]
SystemSettingModule.ShowSystemSettingMainView = function(self, openTabType, isOffset)
  isOffset = setdefault(isOffset, false)
  if DFHD_LUA == 1 then
    SystemSettingLogic.OpenSystemSettingHDMainView(openTabType)
  else
    SystemSettingLogic.OpenSystemSettingMainView(openTabType, isOffset)
  end
end

-- Original source @SystemSettingModule.lua, lines 96-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnInitModule]
SystemSettingModule.OnInitModule = function(self)
  print("SystemSettingModule:OnInitModule")
  if DFHD_LUA == 0 then
    self:AddLuaEvent(Server.SystemSettingServer.Events.evtRecvShareLayoutGUID, self.OpenShareLayoutPanel, self)
    self:AddLuaEvent(Server.SystemSettingServer.Events.evtInitPlayerSensititySetting, self._SetSensititySetting, self)
    if self:ShouldResetSensitity() then
      DFMSystemSettingHelper:SettingPanelReset({
        "Sensitivity"
      })
      logerror("SensitityDataError Don't load Server Data")
    end
    self:AddLuaEvent(Server.SystemSettingServer.Events.evtInitPlayerBaseSetting, self._SetBaseSetting, self)
    self:AddLuaEvent(Server.SystemSettingServer.Events.evtInventoryAutoLine, self._SetInventoryAutoNewLine, self)
    self:AddLuaEvent(Server.SystemSettingServer.Events.evtInitSOLMarkingItems, self._SetMarkItems, self)
    self:SendAnalysisData()
    self:SendAnalysisDataMobile()
    VolumeSettingLogic.SetVolumeSettingData()
    BaseSettingLogic.InitFPPViewRange()
    if BUILD_REGION_CN_EXPER then
      self._clientBaseSetting:SetOpenFlutterVal(true)
    else
      self._clientBaseSetting:SetOpenFlutterVal(false)
    end
    local CrosshairSettingDefine = require("DFM.Business.Module.SystemSettingModule.Logic.CloudSetting.CrosshairSettingDefine")
    CrosshairSettingDefine.UpgradeLogic.UpgradeForIni()
  else
    self:AddLuaEvent(LuaGlobalEvents.evtDFConnectBHDStageChanged, self.OnDFConnectBHDStageChanged, self)
    local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
    if bhdGameController then
      bhdGameController:RegJsonProtoHandler("BHD_SYNC_SETTINGS", self.ApplyBHDSettingData, self)
    end
    SettingLogicHD.Init()
    if VersionUtil.IsShipping() and VersionUtil.Data.gameBuildConfiguration ~= EGameBuildConfiguration.ShippingTest then
      logwarning("VersionUtil.Data.gameBuildConfiguration: " .. tostring(VersionUtil.Data.gameBuildConfiguration))
      logwarning("Publish Shipping Need Clear Console Keys")
      local UInputSettings = import("InputSettings")
      local InputSettings = UInputSettings.GetInputSettings()
      InputSettings.ConsoleKeys = {}
    end
    if IsXboxSeries() then
      logwarning("Disable XBox Mouse acceleration")
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GDK.MouseSensitivity 0")
    end
    local Config = require("DFM.Business.Module.LoginModule.LoginConfig")
    self:AddLuaEvent(Config.Events.evtOnLoginSuccess, self._OnLogin, self)
    self:AddLuaEvent(Config.Events.evtOnLoginFailed, self._OnLogin, self)
  end
  LuaGlobalEvents.evtServerShowCreditTip:AddListener(self.IsXinYongLimit, self)
  LuaGlobalEvents.evtLogUploadResult:AddListener(self._OnGetLogUploadResult, self)
end

-- Original source @SystemSettingModule.lua, lines 153-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ShouldResetSensitity]
SystemSettingModule.ShouldResetSensitity = function(self)
  local Num1 = self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomZoomratedMDVFactor:Num()
  local Num2 = self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomZoomratedMDVFactor:Num()
  local Num3 = self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomZoomratedMDVFactor:Num()
  local Num4 = self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomZoomratedMDVFactor:Num()
  if Num1 <= 0 or Num2 <= 0 or Num3 <= 0 or Num4 <= 0 then
    return true
  end
  return false
end

-- Original source @SystemSettingModule.lua, lines 164-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnLoadModule]
SystemSettingModule.OnLoadModule = function(self)
end

-- Original source @SystemSettingModule.lua, lines 172-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnLoadingLogin2Frontend]
SystemSettingModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  SystemSettingEvtLogic:AddRewardListeners()
  SystemSettingLoadLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
  Server.SystemSettingServer:InitPlayerBaseSetting()
  Server.SystemSettingServer:InitSOLMarkingItems()
  Server.SystemSettingServer:InitPlayerSensititySetting()
  Server.SystemSettingServer:InitInventoryAutoLine()
  if DFHD_LUA == 1 then
    SettingLogicHD.FetchSetting()
    Server.SystemSettingServer:InitPlayerPrivacyData()
    if IsConsole() then
      BHDSettingLogic.FetchSetting()
    end
  else
    local CloudSettingLogic = require("DFM.Business.Module.SystemSettingModule.Logic.CloudSettingLogic")
    CloudSettingLogic.ReqAllUploadedSettingData()
  end
end

-- Original source @SystemSettingModule.lua, lines 194-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnLoadingGame2Frontend]
SystemSettingModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  SystemSettingLoadLogic.OnLoadingGame2FrontendProcess(gameFlowType)
  if DFHD_LUA == 1 then
    SettingLogicHD.ApplyOutOfGameSettingData()
  end
end

-- Original source @SystemSettingModule.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnLoadingFrontend2Game]
SystemSettingModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  SystemSettingLoadLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @SystemSettingModule.lua, lines 206-269.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:SendAnalysisData]
SystemSettingModule.SendAnalysisData = function(self)
  loginfo("SystemSettingModule:SendAnalysisData()")
  if self._clientBaseSetting and self._clientControlSetting then
    local param = {}
    param.LeftJoyStickMode = self._clientControlSetting.LeftJoyStickMode
    param.RightFireMode = self._clientControlSetting.RightFireMode
    param.bScopeOpenMode = self._clientBaseSetting.ScopeOpenMode
    param.FunctionBtnRotationMode = self._clientControlSetting.FunctionBtnRotationMode
    param.IsLeanPeek = self._clientControlSetting.bCanLeanPeek
    param.LeanPeekMode = self._clientControlSetting.PeekOpenMode
    param.IsPeekAutoScope = self._clientControlSetting.bPeekAutoScopeOpen
    param.SilentWalkMode = self._clientControlSetting.SilentWalkInputMode
    param.VaultTriggerMode = self._clientControlSetting.bVaultTriggerMode
    param.SensitivityMode = self._clientSensitivitySetting.RotationSensitivityMode
    param.SettingGyroOpenMode = self._clientControlSetting.GyroScopeOpenMode
    param.IsAimAssistOpen = self._clientBaseSetting.bIsAimAssistOpen
    param.EnableReloadOnAiming = self._clientBaseSetting.bEnableReloadOnAiming
    param.EnableAutoFire = self._clientBaseSetting.bEnableAutoFire
    param.CanFireOnQuickScopeOpen = self._clientBaseSetting.bCanFireOnQuickScopeOpen
    param.AbilityItemFireMode = self._clientBaseSetting.AbilityItemFireMode
    param.ShotGunFireMode = self._clientBaseSetting.ShotGunFireMode
    param.SRFireMode = self._clientBaseSetting.SRFireMode
    param.IsSRInstantFire = self._clientBaseSetting.bSRInstantFire
    param.CanSwitchXPP = self._clientBaseSetting.bCanSwitchXPP
    param.FireBreakReload = self._clientBaseSetting.FireBreakReload
    param.IsAutoUpRun = self._clientControlSetting.bAutoUpRun
    param.IsFireBtnRotated = self._clientControlSetting.bFireBtnRotated
    param.IsAimBtnRotated = self._clientControlSetting.bAimBtnRotated
    param.IsPeekBtnRotated = self._clientControlSetting.bPeekBtnRotated
    param.IsCrouchBtnRotated = self._clientControlSetting.bCrouchBtnRotated
    param.IsGyroScopeReverseX = self._clientControlSetting.bGyroScopeReverseX
    param.IsGyroScopeReverseY = self._clientControlSetting.bGyroScopeReverseY
    param.CarrierVehicleMode = self._clientVehicleSetting.VehicleMode
    param.FireWithOpenSights = self._clientBaseSetting.QuickScopeOpen
    param.MoveRunModeSOL = self._clientControlSetting.MoveRunModeMap:Get(0)
    param.MoveRunModeRaid = self._clientControlSetting.MoveRunModeMap:Get(1)
    param.MoveRunModeBattleField = self._clientControlSetting.MoveRunModeMap:Get(3)
    param.MoveRunModeBreakthrought = self._clientControlSetting.MoveRunModeMap:Get(4)
    param.QuickSPCustomPistol = self._clientBaseSetting.quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Pistol)
    param.QuickSPCustomLightMachine = self._clientBaseSetting.quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.LightMachine)
    param.QuickSPCustomSubmachine = self._clientBaseSetting.quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Submachine)
    param.QuickSPCustomPrecisionShootingRifle = self._clientBaseSetting.quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.PrecisionShootingRifle)
    param.QuickSPCustomShotgun = self._clientBaseSetting.quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Shotgun)
    param.QuickSPCustomRifle = self._clientBaseSetting.quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Rifle)
    param.QuickSPCustomAbilityItem = self._clientBaseSetting.QuickScopeOpenAbilityItem
    param.SensitivityChangeMode = self._clientControlSetting.SensitivityChangeMode
    SystemSettingLogic.SendAnalysisData(param)
    local sensitityTbl = {}
    sensitityTbl.normalDefaultValue = self._clientSensitivitySetting:GetCurrentCustomDefaultSensitivity(false)
    sensitityTbl.fireDefaultValue = self._clientSensitivitySetting:GetCurrentCustomDefaultSensitivity(true)
    sensitityTbl.fireValueList = self._clientSensitivitySetting:GetCurrentCustomSensitivityArray(true)
    sensitityTbl.normalValueList = self._clientSensitivitySetting:GetCurrentCustomSensitivityArray(false)
    sensitityTbl.GroyNormalValue = self._clientSensitivitySetting:GetCurrentGyroCustomDefaultSensitivity(false)
    sensitityTbl.GroyFireValue = self._clientSensitivitySetting:GetCurrentGyroCustomDefaultSensitivity(true)
    sensitityTbl.GroyFireList = self._clientSensitivitySetting:GetCurrentGyroCustomSensitivityArray(true)
    sensitityTbl.GroyNormalList = self._clientSensitivitySetting:GetCurrentGyroCustomSensitivityArray(false)
    SystemSettingLogic.SendSensityData(sensitityTbl)
  else
    logerror("LogAnalysisTool Data is nil!")
  end
end

-- Original source @SystemSettingModule.lua, lines 271-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:SendAnalysisDataMobile]
SystemSettingModule.SendAnalysisDataMobile = function(self)
  if self._clientBaseSetting and self._clientControlSetting and self._clientSensitivitySetting then
    local params = {}
    params.MoveRunMode = self._clientControlSetting.MoveRunModeMap[0]
    params.MoveRunModeMP = self._clientControlSetting.MoveRunModeMap[1]
    params.bIsAimAssistOpen = self:Bool2Num(self._clientBaseSetting.bIsAimAssistOpen)
    params.bIsAimMagnify = self:Bool2Num(self._clientBaseSetting.bIsAimMagnify)
    params.QuickScopeOpen = self._clientBaseSetting.QuickScopeOpen
    params.QuickScope_Rifle = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Rifle))
    params.QuickScope_Shotgun = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Shotgun))
    params.QuickScope_Sniper = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Sniper))
    params.QuickScope_PrecisionRifle = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap:Get(ItemConfig.EWeaponItemType.PrecisionShootingRifle))
    params.QuickScope_Submachine = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Submachine))
    params.QuickScope_LightMachine = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap:Get(ItemConfig.EWeaponItemType.LightMachine))
    params.QuickScope_Pistol = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Pistol))
    params.QuickScope_ArmoryProp = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenAbilityItem)
    params.bCanFireOnQuickScopeOpen = self:Bool2Num(self._clientBaseSetting.bCanFireOnQuickScopeOpen)
    params.ShotGunFireMode = self._clientBaseSetting.ShotGunFireMode
    params.SRFireMode = self._clientBaseSetting.SRFireMode
    params.QuickScopeOpen_MP = self._clientBaseSetting.QuickScopeOpen_MP
    params.QuickScope_Rifle_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Rifle))
    params.QuickScope_Shotgun_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Shotgun))
    params.QuickScope_Sniper_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Sniper))
    params.QuickScope_PrecisionRifle_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.PrecisionShootingRifle))
    params.QuickScope_Submachine_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Submachine))
    params.QuickScope_LightMachine_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.LightMachine))
    params.QuickScope_Pistol_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Pistol))
    params.QuickScope_ArmoryProp_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenAbilityItem_MP)
    params.FixedWeaponQuickScope_MP = self:Bool2Num(self._clientBaseSetting.QuickScopeOpenFixedWeapon)
    params.bCanFireOnQuickScopeOpen_MP = self:Bool2Num(self._clientBaseSetting.bCanFireOnQuickScopeOpen_MP)
    params.ShotGunFireMode_MP = self._clientBaseSetting.ShotGunFireMode_MP
    params.SRFireMode_MP = self._clientBaseSetting.SRFireMode_MP
    params.RollCameraMode = self._clientBaseSetting.RollCameraMode
    params.bReloadBreakMirror = self:Bool2Num(self._clientBaseSetting.bReloadBreakMirror)
    params.bCanSprintBreakZoom = self:Bool2Num(self._clientBaseSetting.bCanSprintBreakZoom)
    params.bCanSprintBreakZoom_MP = self:Bool2Num(self._clientBaseSetting.bCanSprintBreakZoomMP)
    params.bCanSprintBreakUsingItem = self:Bool2Num(self._clientBaseSetting.bCanSprintBreakUsingItem)
    params.FireBreakReload = self._clientBaseSetting.FireBreakReload
    params.bAutoHoldBreathOnZoom = self:Bool2Num(self._clientBaseSetting.bAutoHoldBreathOnZoom)
    params.bCanLeanPeek = self:Bool2Num(self._clientControlSetting.bCanLeanPeek)
    params.PeekOpenMode = self._clientControlSetting.PeekOpenMode
    params.bPeekAutoScopeOpen = self:Bool2Num(self._clientControlSetting.bPeekAutoScopeOpen)
    params.GyroScopeOpenMode = self._clientControlSetting.GyroScopeOpenMode
    params.bGyroScopeReverseX = self:Bool2Num(self._clientControlSetting.bGyroScopeReverseX)
    params.bGyroScopeReverseY = self:Bool2Num(self._clientControlSetting.bGyroScopeReverseY)
    params.bFireBtnRotated = self:Bool2Num(self._clientControlSetting.bFireBtnRotated)
    params.bAimBtnRotated = self:Bool2Num(self._clientControlSetting.bAimBtnRotated)
    params.bPeekBtnRotated = self:Bool2Num(self._clientControlSetting.bPeekBtnRotated)
    params.bCrouchBtnRotated = self:Bool2Num(self._clientControlSetting.bCrouchBtnRotated)
    params.bAutoUpRun = self:Bool2Num(self._clientControlSetting.bAutoUpRun)
    params.bAutoUpRun_MP = self:Bool2Num(self._clientControlSetting.bAutoUpRunMP)
    params.SilentWalkInputMode = self._clientControlSetting.SilentWalkInputMode
    params.bVaultTriggerMode = self:Bool2Num(self._clientControlSetting.bVaultTriggerMode)
    params.SensitivityChangeMode = self._clientControlSetting.SensitivityChangeMode
    params.OpenQuicklySwitchButton = self:Bool2Num(self._clientBaseSetting.OpenQuicklySwitchButton)
    params.bAutoParachute = self:Bool2Num(self._clientControlSetting.bAutoParachute)
    params.OpenFlutter = self:Bool2Num(self._clientBaseSetting.OpenFlutter)
    params.RotationSensitivityMode = self._clientSensitivitySetting.RotationSensitivityMode
    params.RotationSpeedAccelerationSensitivity = self._clientSensitivitySetting:GetCustomSpeedAccExtraAngle(false)
    params.FireSpeedAccelerationSensitivity = self._clientSensitivitySetting:GetCustomSpeedAccExtraAngle(true)
    params.CustomSensitivityFactor = self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomSensitivityFactor
    params.CustomZoomratedMDVFactor = self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomZoomratedMDVFactor:Get(0)
    params.CustomVerticalSensitivityFactor = self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomVerticalSensitivityFactor
    params.CustomHorizontalSensitivityFactor = self._clientSensitivitySetting.NormalSetting.SensitivitySetting.CustomHorizontalSensitivityFactor
    params.FireCustomSensitivityFactor = self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomSensitivityFactor
    params.FireCustomZoomratedMDVFactor = self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomZoomratedMDVFactor:Get(0)
    params.FireCustomVerticalSensitivityFactor = self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomVerticalSensitivityFactor
    params.FireCustomHorizontalSensitivityFactor = self._clientSensitivitySetting.FireSetting.SensitivitySetting.CustomHorizontalSensitivityFactor
    params.RotationSensitivityArray0 = self._clientSensitivitySetting.NormalSetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(0)
    params.RotationSensitivityArray1 = self._clientSensitivitySetting.NormalSetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(1)
    params.RotationSensitivityArray = self:Array2Str(self._clientSensitivitySetting.NormalSetting.SensitivitySetting.RotationSensitivityArray_Custom, 2, table.nums(self._clientSensitivitySetting.NormalSetting.SensitivitySetting.RotationSensitivityArray_Custom))
    params.FireRotationSensitivityArray0 = self._clientSensitivitySetting.FireSetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(0)
    params.FireRotationSensitivityArray1 = self._clientSensitivitySetting.FireSetting.SensitivitySetting.RotationSensitivityArray_Custom:Get(1)
    params.FireRotationSensitivityArray = self:Array2Str(self._clientSensitivitySetting.FireSetting.SensitivitySetting.RotationSensitivityArray_Custom, 2, table.nums(self._clientSensitivitySetting.FireSetting.SensitivitySetting.RotationSensitivityArray_Custom))
    params.GyroCustomSensitivityFactor = self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomSensitivityFactor
    params.GyroFireCustomZoomratedMDVFactor = self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomZoomratedMDVFactor:Get(0)
    params.GyroFireCustomVerticalSensitivityFactor = self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomVerticalSensitivityFactor
    params.GyroFireCustomHorizontalSensitivityFactor = self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.CustomHorizontalSensitivityFactor
    params.GyroFireCustomSensitivityFactor = self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomSensitivityFactor
    params.GyroFireCustomZoomratedMDVFactor = self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomZoomratedMDVFactor:Get(0)
    params.GyroFireCustomVerticalSensitivityFactor = self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomVerticalSensitivityFactor
    params.GyroFireCustomHorizontalSensitivityFactor = self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.CustomHorizontalSensitivityFactor
    params.GyroRotationSensitivityArray0 = self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.RotationSensitivityArray_Custom:Get(0)
    params.GyroRotationSensitivityArray1 = self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.RotationSensitivityArray_Custom:Get(1)
    params.GyroRotationSensitivityArray = self:Array2Str(self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.RotationSensitivityArray_Custom, 2, table.nums(self._clientSensitivitySetting.NormalSetting.GyroSensitivitySetting.RotationSensitivityArray_Custom))
    params.GyroFireRotationSensitivityArray0 = self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.RotationSensitivityArray_Custom:Get(0)
    params.GyroFireRotationSensitivityArray1 = self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.RotationSensitivityArray_Custom:Get(1)
    params.GyroFireRotationSensitivityArray = self:Array2Str(self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.RotationSensitivityArray_Custom, 2, table.nums(self._clientSensitivitySetting.FireSetting.GyroSensitivitySetting.RotationSensitivityArray_Custom))
    LogAnalysisTool.DoSendMobileSensitityLog(params)
  end
end

-- Original source @SystemSettingModule.lua, lines 373-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:Bool2Num]
SystemSettingModule.Bool2Num = function(self, param)
  if param == true then
    return 1
  elseif param == false then
    return 0
  else
    return -1
  end
end

-- Original source @SystemSettingModule.lua, lines 383-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:Array2Str]
SystemSettingModule.Array2Str = function(self, params, head, tail)
  local str = string.format("%s", params[head])
  for index = head + 1, tail do
    str = string.format("%s,%s", str, params[index])
  end
  return str
end

-- Original source @SystemSettingModule.lua, lines 391-482.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnGameFlowChangeEnter]
SystemSettingModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if DFHD_LUA == 0 then
    local mode = Server.ArmedForceServer:GetCurArmedForceMode()
    if mode == EArmedForceMode.MP then
      Server.SystemSettingServer:SendCurrentUsingLayout("BaseLayout", "BattleLayout", false, "OnGameFlowChangeEnter")
    else
      Server.SystemSettingServer:SendCurrentUsingLayout("BaseLayout", "SOLLayout", false, "OnGameFlowChangeEnter")
    end
  end
  if DFHD_LUA == 1 then
    UGPGameplayDelegates.Get(GetGameInstance()).OnOpenSystemSettingHDEntrance:Clear()
    UGPGameplayDelegates.Get(GetGameInstance()).OnOpenSystemSettingHDEntrance:Bind(CreateCallBack(self.ShowSystemSettingHDEntrance, self))
    if gameFlowType == EGameFlowStageType.ModeHall then
      SettingLogicHD.ApplyLateSettings()
      SettingLogicHD.TryHandlePendingOverwriteTask()
    end
    if Facade.ModuleManager:IsModuleValid("LobbyDisplay") then
      if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
        if not self._hOrthoProjectionStateChanged then
          self._hOrthoProjectionStateChanged = self:AddLuaEvent(Module.LobbyDisplay.Config.Events.evtHDSwitchSuperResolution, self.OnOrthoProjectionStateChanged, self)
        end
      else
        self:RemoveLuaEvent(Module.LobbyDisplay.Config.Events.evtHDSwitchSuperResolution, self)
        self._hOrthoProjectionStateChanged = nil
      end
    end
  end
  if DFHD_LUA == 1 then
    VideoSettingLogicHD.RefreshSyncAndFPS(true)
  end
  if gameFlowType == EGameFlowStageType.Game then
    if Facade.GameFlowManager:IsUseNewHUDFramework() then
      if not self._OnHUDStateChangedHandler then
        local newHudManager = ABaseHUD.GetHudMananger(GetWorld(), EHUDType.AutonomousHUD)
        if isvalid(newHudManager) then
          self._OnHUDStateChangedHandler = newHudManager.OnHUDStateChanged:Add(self._OnHUDStateChanged, self)
        end
      end
    else
      self._OnPostGameHUDStateChangedHandler = UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Add(CreateCallBack(self._OnPostGameHUDStateChanged, self))
    end
  end
  if gameFlowType == EGameFlowStageType.ModeHall and IsBuildRegionGA() and Server.SDKInfoServer:IsRegionVietnam() then
    if IsHD() then
      local curIndex = CommonSettingLogicHD.GetDataByID("HitEffectColor")
      logerror("SystemSettingModule:TweakVietnamHitEffectColor HitEffectColor:", curIndex)
      if curIndex == 0 then
        CommonSettingLogicHD.SetDataByID("HitEffectColor", 4)
        logerror("SystemSettingModule:TweakVietnamHitEffectColor Done")
      end
    else
      local EHitEffectColor = import("EHitEffectColor")
      local UClientDisplaySetting = import("ClientDisplaySetting")
      local clientDisplaySetting = UClientDisplaySetting.Get(GetWorld())
      logerror("SystemSettingModule:TweakVietnamHitEffectColor HitEffectColor:" .. tostring(clientDisplaySetting.HitEffectColor) .. "")
      if clientDisplaySetting.HitEffectColor == EHitEffectColor.Default then
        DisplaySettingLogic.SetHitEffectColor(EHitEffectColor.Color4)
        logerror("SystemSettingModule:TweakVietnamHitEffectColor Done")
      end
    end
  end
  RuntimeIconTool.UpdateRTIConfig()
  self:InitSafeZoneDataIfNeed(gameFlowType)
end

-- Original source @SystemSettingModule.lua, lines 484-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnGameFlowChangeLeave]
SystemSettingModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if DFHD_LUA == 1 and gameFlowType == EGameFlowStageType.ModeHall then
    self:_UnbindSystemSettingHDEntranceAction()
  end
  if gameFlowType == EGameFlowStageType.Game then
    if Facade.GameFlowManager:IsUseNewHUDFramework() then
      if self._OnHUDStateChangedHandler then
        local newHudManager = ABaseHUD.GetHudMananger(GetWorld(), EHUDType.AutonomousHUD)
        if isvalid(newHudManager) then
          newHudManager.OnHUDStateChanged:Remove(self._OnHUDStateChangedHandler)
        end
        self._OnHUDStateChangedHandler = nil
      end
    elseif isvalid(self._OnPostGameHUDStateChangedHandler) then
      UGPGameHudDelegates.Get(GetGameInstance()).PostOnGameHudStateChanged:Remove(self._OnPostGameHUDStateChangedHandler)
    end
  end
end

-- Original source @SystemSettingModule.lua, lines 510-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OpenAutoSortCheck]
SystemSettingModule.OpenAutoSortCheck = function(self)
  Module.Inventory:SwitchAutoSortMode(true)
end

-- Original source @SystemSettingModule.lua, lines 515-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:CloseAutoSortCheck]
SystemSettingModule.CloseAutoSortCheck = function(self)
  Module.Inventory:SwitchAutoSortMode(false)
end

-- Original source @SystemSettingModule.lua, lines 520-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OpenAuctionAutoSort]
SystemSettingModule.OpenAuctionAutoSort = function(self)
  Module.Auction:SwitchAutoSortMode(true)
end

-- Original source @SystemSettingModule.lua, lines 525-527.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:CloseAuctionAutoSort]
SystemSettingModule.CloseAuctionAutoSort = function(self)
  Module.Auction:SwitchAutoSortMode(false)
end

-- Original source @SystemSettingModule.lua, lines 533-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:IsPlayerHasShared]
SystemSettingModule.IsPlayerHasShared = function(self)
  return Server.SystemSettingServer:GetHasShared() ~= nil
end

-- Original source @SystemSettingModule.lua, lines 537-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:CopyComplete]
SystemSettingModule.CopyComplete = function(self)
  Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.shareCodeCopyComplete, 5)
end

-- Original source @SystemSettingModule.lua, lines 541-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:RemindPlayerSearchError]
SystemSettingModule.RemindPlayerSearchError = function(self)
  Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.checkShareCode, 5)
end

-- Original source @SystemSettingModule.lua, lines 545-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OpenShareLayoutPanel]
SystemSettingModule.OpenShareLayoutPanel = function(self, shareCode, layoutName, title)
  Facade.UIManager:AsyncShowUI(UIName2ID.CustomLayoutShareLayout, nil, nil, shareCode, layoutName, title)
end

-- Original source @SystemSettingModule.lua, lines 551-559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnSubStageChangeEnter]
SystemSettingModule.OnSubStageChangeEnter = function(self, curSubStageType)
  local bIsHallMain = curSubStageType == ESubStage.HallMain
  local bIsSendBoxMap = curSubStageType == ESubStage.SandBoxMap
  if bIsHallMain or bIsSendBoxMap then
    local curDisplayStyle = DisplaySettingLogic.GetDisplayStyle()
    self.Field:SetSavedForMiniWorldDisplayStyle(curDisplayStyle)
  end
end

-- Original source @SystemSettingModule.lua, lines 561-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnSubStageChangeLeave]
SystemSettingModule.OnSubStageChangeLeave = function(self, leaveSubStageType)
  local bIsHallMain = leaveSubStageType == ESubStage.HallMain
  local bIsSendBoxMap = leaveSubStageType == ESubStage.SandBoxMap
  if bIsHallMain or bIsSendBoxMap then
    local savedDisplayStyle = self.Field:GetSavedForMiniWorldDisplayStyle()
    self.Field:SetSavedForMiniWorldDisplayStyle(nil)
    if savedDisplayStyle then
    end
  end
end

-- Original source @SystemSettingModule.lua, lines 573-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnDestroyModule]
SystemSettingModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
  SystemSettingEvtLogic:RemoveRewardListeners()
  if DFHD_LUA == 1 then
    local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
    if bhdGameController then
      bhdGameController:RemoveAllJsonProtoListenerByCaller(self)
    end
    SettingLogicHD.Uninit()
    self:_UnbindSystemSettingHDEntranceAction()
  end
  self:CloseMainPanel()
end

-- Original source @SystemSettingModule.lua, lines 589-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetDataByIDHD]
SystemSettingModule.GetDataByIDHD = function(self, id)
  return CommonSettingLogicHD.GetDataByID(id)
end

-- Original source @SystemSettingModule.lua, lines 593-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:SetDataByIDHD]
SystemSettingModule.SetDataByIDHD = function(self, id, value, bSkipApply)
  CommonSettingLogicHD.SetDataByIDImmediately(id, value, bSkipApply)
  SettingRegLogicHD.FlushPendingSaveObjs()
end

-- Original source @SystemSettingModule.lua, lines 598-601.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ResetDataByIDHD]
SystemSettingModule.ResetDataByIDHD = function(self, id)
  CommonSettingLogicHD.ResetDataByIDImmediately(id)
  SettingRegLogicHD.FlushPendingSaveObjs()
end

-- Original source @SystemSettingModule.lua, lines 603-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetSettingDataRowHD]
SystemSettingModule.GetSettingDataRowHD = function(self, id)
  return SettingDataTableLogicHD.GetDataTableRow(id)
end

-- Original source @SystemSettingModule.lua, lines 607-609.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:IsValidIDHD]
SystemSettingModule.IsValidIDHD = function(self, id)
  return CommonSettingLogicHD.IsValidID(id)
end

-- Original source @SystemSettingModule.lua, lines 611-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetDropDownOptionsByIDHD]
SystemSettingModule.GetDropDownOptionsByIDHD = function(self, id)
  return CommonSettingLogicHD.GetDropDownOptionsByID(id)
end

-- Original source @SystemSettingModule.lua, lines 615-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetSliderContrainByIDHD]
SystemSettingModule.GetSliderContrainByIDHD = function(self, id)
  return CommonSettingLogicHD.GetSliderContrainByID(id)
end

-- Original source @SystemSettingModule.lua, lines 619-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ApplyRecommandGraphicsQulitySettingHD]
SystemSettingModule.ApplyRecommandGraphicsQulitySettingHD = function(self)
  if not IsPS5Family() and not IsXboxSeries() then
    SettingLogicHD.ApplyRecommandGraphicsQulitySetting(true)
  end
end

-- Original source @SystemSettingModule.lua, lines 627-629.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ApplyRecommandMaxFPSSettingHD]
SystemSettingModule.ApplyRecommandMaxFPSSettingHD = function(self)
  SettingLogicHD.ApplyRecommandMaxFPSSettingHD(true)
end

-- Original source @SystemSettingModule.lua, lines 631-633.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ApplyRecommandGraphicsSettingMiscHD]
SystemSettingModule.ApplyRecommandGraphicsSettingMiscHD = function(self, bForce)
  SettingLogicHD.ApplyRecommandGraphicsSettingMisc(bForce)
end

-- Original source @SystemSettingModule.lua, lines 635-637.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:CheckAndShowResizableBarWarningHD]
SystemSettingModule.CheckAndShowResizableBarWarningHD = function(self, fOnFinished)
  MiscSettingLogicHD.CheckAndShowResizableBarWarningHD(fOnFinished)
end

-- Original source @SystemSettingModule.lua, lines 639-654.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_BindSystemSettingHDEntranceAction]
SystemSettingModule.BindSystemSettingHDEntranceAction = function(self)
  if self._hSystemSettingHDEntrance then
    self:_UnbindSystemSettingHDEntranceAction()
  end
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  self._hSystemSettingHDEntrance = inputMonitor:AddDisplayActionBinding("Back", EInputEvent.IE_Pressed, self.HideSystemSettingHDEntrance, self, EDisplayInputActionPriority.UI_HUD, false)
end

-- Original source @SystemSettingModule.lua, lines 656-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_UnbindSystemSettingHDEntranceAction]
SystemSettingModule.UnbindSystemSettingHDEntranceAction = function(self)
  if self._hSystemSettingHDEntrance then
    local inputMonitor = Facade.UIManager:GetInputMonitor()
    inputMonitor:RemoveDisplayActoinBingingForHandle(self._hSystemSettingHDEntrance)
    self._hSystemSettingHDEntrance = nil
  end
end

-- Original source @SystemSettingModule.lua, lines 664-698.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_SetSettingByName]
SystemSettingModule.SetSettingByName = function(self, settingClass, settingTbl, settingNameTbl, keyTbl)
  for i, name in ipairs(settingNameTbl) do
    local setting = settingClass[name]
    if settingClass[name] ~= nil then
      if type(settingClass[name]) == "userdata" then
        if settingClass[name].__name == "LuaMap" then
          local tbl = Json.decode(settingTbl[i])
          for index, _ in pairs(settingClass[name]) do
            if tbl[index] then
              settingClass[name]:Add(index, tbl[index])
            end
          end
        end
      elseif type(settingClass[name]) == type(settingTbl[i]) then
        if keyTbl ~= "" then
          local key = keyTbl[i]
          if name == key then
            settingClass[name] = settingTbl[i]
          else
            xpcall_err_handle_lua("CloudSettingERROR NeedCheck")
            break
          end
        else
          settingClass[name] = settingTbl[i]
        end
      else
        break
      end
    end
  end
  settingClass:SaveDataConfig()
end

-- Original source @SystemSettingModule.lua, lines 700-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_SetBaseSetting]
SystemSettingModule.SetBaseSetting = function(self, cloudTbl, keyTbl)
  if not cloudTbl or cloudTbl == "" then
    return
  end
  local baseTbl = Json.decode(cloudTbl[1])
  local controlTbl = Json.decode(cloudTbl[2])
  local baseKeyTbl = ""
  local controlKeyTbl = ""
  if keyTbl and keyTbl ~= "" then
    loginfo("keyTbl is ", keyTbl)
    baseKeyTbl = Json.decode(keyTbl[1])
    controlKeyTbl = Json.decode(keyTbl[2])
  end
  self:_SetSettingByName(self._clientBaseSetting, baseTbl, Server.SystemSettingServer.BaseSettingName, baseKeyTbl)
  self:_SetSettingByName(self._clientControlSetting, controlTbl, Server.SystemSettingServer.ControlSettingName, controlKeyTbl)
end

-- Original source @SystemSettingModule.lua, lines 718-759.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_SetSensititySetting]
SystemSettingModule.SetSensititySetting = function(self, sensitityInfo)
  if #sensitityInfo < 25 then
    return
  end
  SensitivitySettingLogic.ProcessRotationSensitityMode(sensitityInfo[1])
  SensitivitySettingLogic.ProcessSensitityLevel(sensitityInfo[2])
  SensitivitySettingLogic.ProcessGroyLevel(sensitityInfo[3])
  for i = 1, table.nums(sensitityInfo[4]) - 1 do
    SensitivitySettingLogic.Process_SenslibilityValueChanged(sensitityInfo[4][i], i - 1, false)
    SensitivitySettingLogic.Process_SenslibilityValueChanged(sensitityInfo[5][i], i - 1, true)
  end
  for i = 1, table.nums(sensitityInfo[6]) - 1 do
    SensitivitySettingLogic.Process_GroySenslibilityValueChanged(sensitityInfo[6][i], i - 1, false)
    SensitivitySettingLogic.Process_GroySenslibilityValueChanged(sensitityInfo[7][i], i - 1, true)
  end
  if sensitityInfo[1] == ESensitivityMode.SpeedAcc then
    SensitivitySettingLogic.Process_AccValueChanged(sensitityInfo[8], true)
    SensitivitySettingLogic.Process_AccValueChanged(sensitityInfo[9], false)
  end
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[10] * 100, 1, false)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[11] * 100, 2, false)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[12] * 100, 3, false)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[13] * 100, 4, false)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[14] * 100, 5, false)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[15] * 100, 6, false)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[16] * 100, 7, false)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[17] * 100, 8, false)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[18] * 100, 1, true)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[19] * 100, 2, true)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[20] * 100, 3, true)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[21] * 100, 4, true)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[22] * 100, 5, true)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[23] * 100, 6, true)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[24] * 100, 7, true)
  SensitivitySettingLogic.ProcessGlobalSensitityLevel(sensitityInfo[25] * 100, 8, true)
end

-- Original source @SystemSettingModule.lua, lines 762-767.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ClientAddTgLog_HDSetting]
SystemSettingModule.ClientAddTgLog_HDSetting = function(self)
  local jsonStr = SettingLogicHD.GetHDSettingInfoJsonStr()
  local tglogData = pb.PcSettingsInfo:New()
  tglogData.Content = jsonStr
  LogAnalysisTool.AddTglog(tglogData)
end

-- Original source @SystemSettingModule.lua, lines 771-773.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ProcessMicrophoneVolume]
SystemSettingModule.ProcessMicrophoneVolume = function(self, value)
  return VolumeSettingLogic.ProcessMicrophoneVolume(value)
end

-- Original source @SystemSettingModule.lua, lines 775-777.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetMicrophoneVolume]
SystemSettingModule.GetMicrophoneVolume = function(self)
  return VolumeSettingLogic.GetMicrophoneVolume()
end

-- Original source @SystemSettingModule.lua, lines 779-781.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetSpeakerVolume]
SystemSettingModule.GetSpeakerVolume = function(self)
  return VolumeSettingLogic.GetSpeakerVolume()
end

-- Original source @SystemSettingModule.lua, lines 783-789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:IsXinYongLimit]
SystemSettingModule.IsXinYongLimit = function(self, limitType)
  if DFHD_LUA == 1 then
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDCreditSystem, nil, nil, limitType)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingCreditSystem, nil, nil, limitType)
  end
end

-- Original source @SystemSettingModule.lua, lines 791-810.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_OnGetLogUploadResult]
SystemSettingModule.OnGetLogUploadResult = function(self, res)
  if res == true then
    loginfo("SystemSettingModule:_OnGetLogUploadResult = true")
    local UploadFinishTips = Module.SystemSetting.Config.Loc.HDSetting.UploadSuccessTips
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(UploadFinishTips, nil, Module.Login.Config.Loc.ConfirmBtnText)
  else
    loginfo("SystemSettingModule:_OnGetLogUploadResult = false")
    local UploadFinishTips = Module.SystemSetting.Config.Loc.HDSetting.UploadFailTips
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(UploadFinishTips, nil, Module.Login.Config.Loc.ConfirmBtnText)
  end
end

-- Original source @SystemSettingModule.lua, lines 812-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:RequestQuitGame]
SystemSettingModule.RequestQuitGame = function(self, bImmediate)
  if bImmediate then
    self:_QuitGame()
  else
    local quitGameTxt = Module.SystemSetting.Config.Loc.HDEntrance.quitGame
    local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
    local confirmTxt = Module.SystemSetting.Config.Loc.HDEntrance.confirm
    self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(quitGameTxt, CreateCallBack(self._QuitGame, self), nil, cancelTxt, confirmTxt)
  end
end

-- Original source @SystemSettingModule.lua, lines 823-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_QuitGame]
SystemSettingModule.QuitGame = function(self)
  loginfo("[george] _QuitGame()")
  Module.IrisSafeHouse:SendModeHallLogOnQuit()
  SystemSettingLogic.HideSystemSettingHDEntrance()
  local UKismetSystemLibrary = import("KismetSystemLibrary")
  local EQuitPreference = import("EQuitPreference")
  UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
end

-- Original source @SystemSettingModule.lua, lines 834-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetDrugDuration]
SystemSettingModule.GetDrugDuration = function(self)
  local drugDuration = 0
  if IsHD() then
    drugDuration = CommonSettingLogicHD.GetDataByID("DrugDuration")
  else
    drugDuration = solSettingLogic.GetDataByID("DrugDuration")
  end
  return drugDuration
end

-- Original source @SystemSettingModule.lua, lines 846-865.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OpenRolesNews]
SystemSettingModule.OpenRolesNews = function(self, isJump)
  if isJump then
    local isBool = Module.SystemSetting.Field:JumpBuyRecharge()
    if isBool then
      if IsHD() then
        Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDPersonalInformation)
      else
        Facade.UIManager:AsyncShowUI(UIName2ID.SetUpPop_Management_V1)
      end
      Module.Collection:OpenReNameCard(true)
    end
    return
  end
  if IsHD() then
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDPersonalInformation)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.SetUpPop_Management_V1)
  end
end

-- Original source @SystemSettingModule.lua, lines 867-888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_OnHUDStateChanged]
SystemSettingModule.OnHUDStateChanged = function(self)
  if Facade.GameFlowManager:HasHUDState("GHS_EscPanel") then
    if not self.gameHudState_cutscene_existed and Facade.GameFlowManager:HasHUDState("GHS_CutScene") then
      self.gameHudState_cutscene_existed = true
      local want2CloseUiIns = Module.SystemSetting.Field:GetHDEntranceUiIns()
      if IsHD() then
        if not isvalid(want2CloseUiIns) or hasdestroy(want2CloseUiIns) then
          want2CloseUiIns = Module.SystemSetting.Field:GetHDSettingsUiIns()
        end
      else
        want2CloseUiIns = Module.SystemSetting.Field:GetMobileRootPanel()
      end
      if isvalid(want2CloseUiIns) then
        Facade.UIManager:CloseUI(want2CloseUiIns)
      end
    end
    if self.gameHudState_cutscene_existed and not Facade.GameFlowManager:HasHUDState("GHS_CutScene") then
      self.gameHudState_cutscene_existed = false
    end
  end
end

-- Original source @SystemSettingModule.lua, lines 890-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_OnPostGameHUDStateChanged]
SystemSettingModule.OnPostGameHUDStateChanged = function(self)
  if GetWorld() == nil then
    return
  end
  local hudLayerController = Facade.UIManager:GetHUDLayerController()
  local hudState = hudLayerController and hudLayerController.state or nil
  if hudState and hudState:HasState(EGameHUDState.GHS_EscPanel) then
    local entranceUiIns = Module.SystemSetting.Field:GetHDEntranceUiIns()
    if not (IsHD() and isvalid(entranceUiIns)) or hasdestroy(entranceUiIns) then
      local mainViewIns = Module.SystemSetting.Field:GetMobileRootPanel()
      if IsHD() then
        mainViewIns = Module.SystemSetting.Field:GetHDSettingsUiIns()
      end
      if not self.gameHudState_cutscene_existed and hudState:HasState(EGameHUDState.GHS_CutScene) then
        self.gameHudState_cutscene_existed = true
        if isvalid(mainViewIns) then
          Facade.UIManager:CloseUI(mainViewIns)
        end
      end
      if self.gameHudState_cutscene_existed and not hudState:HasState(EGameHUDState.GHS_CutScene) then
        self.gameHudState_cutscene_existed = false
      end
    end
  end
end

-- Original source @SystemSettingModule.lua, lines 918-920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ApplyBHDSettingData]
SystemSettingModule.ApplyBHDSettingData = function(self, inSettingData)
  BHDSettingLogic.ApplyBHDSettingData(inSettingData)
end

-- Original source @SystemSettingModule.lua, lines 922-924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:SendBHDSettingData]
SystemSettingModule.SendBHDSettingData = function(self)
  BHDSettingLogic.SendBHDSettingData()
end

-- Original source @SystemSettingModule.lua, lines 926-931.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnDFConnectBHDStageChanged]
SystemSettingModule.OnDFConnectBHDStageChanged = function(self, state)
  if state == EDFConnectBHDState.BHDStartSuccess then
    self:SendBHDSettingData()
  end
end

-- Original source @SystemSettingModule.lua, lines 933-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:CloseMainPanel]
SystemSettingModule.CloseMainPanel = function(self)
  SystemSettingLogic.CloseSystemSettingMainView()
end

-- Original source @SystemSettingModule.lua, lines 938-951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_InitInvisible]
SystemSettingModule.InitInvisible = function(self, privacyDataList, invisibleData)
  Module.SystemSetting.Field:SetPrivacyData(privacyDataList)
  if invisibleData then
    if IsHD() then
      local ClientPrivacySettingHD = import("ClientPrivacySettingHD").Get()
      self:SetDataByIDHD("bInvisible", invisibleData.is_open)
    else
      local ClientPrivacySetting = import("ClientPrivacySetting").Get()
      ClientPrivacySetting.bInvisible = invisibleData.is_open
      ClientPrivacySetting:SaveDataConfig()
    end
  end
end

-- Original source @SystemSettingModule.lua, lines 953-963.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetInvisibleState]
SystemSettingModule.GetInvisibleState = function(self)
  local bInvisible = false
  if IsHD() then
    local ClientPrivacySettingHD = import("ClientPrivacySettingHD").Get()
    bInvisible = ClientPrivacySettingHD.bInvisible
  else
    local ClientPrivacySetting = import("ClientPrivacySetting").Get()
    bInvisible = ClientPrivacySetting.bInvisible
  end
  return bInvisible
end

-- Original source @SystemSettingModule.lua, lines 965-986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_RoundValueByPrecision]
SystemSettingModule.RoundValueByPrecision = function(rawValue, precision)
  local bMinus = rawValue < 0
  rawValue = math.abs(rawValue)
  if precision == 0 then
    local value = math.floor(rawValue)
    if bMinus then
      value = value * -1
    end
    return value
  end
  local mult = 10 ^ precision
  local value = math.floor(rawValue * mult + 1.0E-5) / mult
  if bMinus then
    value = value * -1
  end
  return value
end

-- Original source @SystemSettingModule.lua, lines 988-990.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetSecondLanguage]
SystemSettingModule.GetSecondLanguage = function(self)
  SystemSettingLogic.GetSecondLanguage()
end

-- Original source @SystemSettingModule.lua, lines 992-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetCurrentCulture]
SystemSettingModule.GetCurrentCulture = function(self)
  LocalizeTool.GetCurrentCulture()
end

-- Original source @SystemSettingModule.lua, lines 996-1006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:SendSecondLanguage]
SystemSettingModule.SendSecondLanguage = function(self)
  local gameLanguage = LocalizeTool.GetCurrentCulture()
  local secondLanguage = SystemSettingLogic.GetSecondLanguage()
  if secondLanguage == "" then
    secondLanguage = gameLanguage
  end
  local tglog = pb.MatchLanguageFlow:New()
  tglog.GameLanguage = gameLanguage
  tglog.ChoosenLanguage = secondLanguage
  LogAnalysisTool.AddTglog(tglog)
end

-- Original source @SystemSettingModule.lua, lines 1008-1010.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnEvtSendSecondLanguage]
SystemSettingModule.OnEvtSendSecondLanguage = function(self)
  Module.SystemSetting:SendSecondLanguage(Module.SystemSetting:GetCurrentCulture(), Module.SystemSetting:GetSecondLanguage())
end

-- Original source @SystemSettingModule.lua, lines 1012-1014.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:ProcessVolumeMusic_temp]
SystemSettingModule.ProcessVolumeMusic_temp = function(self, value)
  VolumeSettingLogic.ProcessVolumeMusic_temp(value)
end

-- Original source @SystemSettingModule.lua, lines 1016-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetVolumeMusic]
SystemSettingModule.GetVolumeMusic = function(self, value)
  return self.Field:GetVolumeMusic()
end

-- Original source @SystemSettingModule.lua, lines 1020-1023.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:SendPlayerCustomInfo]
SystemSettingModule.SendPlayerCustomInfo = function(self, name, customValue)
  local CustomName = "CustomSettingValue_" .. name
  Server.SystemSettingServer:SendPlayerCustomInfo(name, customValue)
end

-- Original source @SystemSettingModule.lua, lines 1025-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:OnOrthoProjectionStateChanged]
SystemSettingModule.OnOrthoProjectionStateChanged = function(self, isOrtho)
  isOrtho = not isOrtho
  if IsHD() then
    if not IsConsole() then
      VideoSettingLogicHD.OnOrthoProjectionStateChanged(isOrtho)
    end
    if IsPS5Pro() then
      if isOrtho then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.SIE.PSSR.Enable 0")
      else
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.SIE.PSSR.Enable 1")
      end
    end
  end
end

-- Original source @SystemSettingModule.lua, lines 1043-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_SetInventoryAutoNewLine]
SystemSettingModule.SetInventoryAutoNewLine = function(self, cloudTbl)
  if not cloudTbl or cloudTbl == "" then
    return
  end
  local Tbl = Json.decode(cloudTbl)
  self._clientSolSetting.bInventoryAutoNewline = Tbl[1]
end

-- Original source @SystemSettingModule.lua, lines 1051-1063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_SetMarkItems]
SystemSettingModule.SetMarkItems = function(self, cloudTbl)
  if not cloudTbl or cloudTbl == "" then
    return
  end
  loginfo("SystemSettingModule:_SetMarkItems", cloudTbl)
  if cloudTbl and cloudTbl[1] then
    self._clientBaseSetting.SOLMarkingItemsFour = Json.decode(cloudTbl[1])
  end
  if cloudTbl and cloudTbl[2] then
    self._clientBaseSetting.SOLMarkingItems = Json.decode(cloudTbl[2])
  end
end

-- Original source @SystemSettingModule.lua, lines 1065-1071.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetVolumeSFX]
SystemSettingModule.GetVolumeSFX = function(self)
  if IsMobile() then
    return VolumeSettingLogic.GetVolumeSFX()
  else
    return AudioSettingLogicHD.GetVolumeSFX()
  end
end

-- Original source @SystemSettingModule.lua, lines 1073-1079.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetVolumeUI]
SystemSettingModule.GetVolumeUI = function(self)
  if IsMobile() then
    return VolumeSettingLogic.GetVolumeUI()
  else
    return AudioSettingLogicHD.GetVolumeUI()
  end
end

-- Original source @SystemSettingModule.lua, lines 1081-1087.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetVolumeAll]
SystemSettingModule.GetVolumeAll = function(self)
  if IsMobile() then
    return VolumeSettingLogic.GetVolumeAll()
  else
    return AudioSettingLogicHD.GetVolumeAll()
  end
end

-- Original source @SystemSettingModule.lua, lines 1089-1095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetDisassembleGun]
SystemSettingModule.GetDisassembleGun = function(self)
  if IsHD() then
    return GameSettingLogicHD.GetDisassembleGun()
  elseif IsMobile() then
    return solSettingLogic.GetDisassembleGun()
  end
end

-- Original source @SystemSettingModule.lua, lines 1097-1115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:InitSafeZoneDataIfNeed]
SystemSettingModule.InitSafeZoneDataIfNeed = function(self, gameFlowType)
  if IsHD() or DisplaySettingLogic.GetIsUseDefaultMargin() then
    return
  end
  if not DisplaySettingLogic.CanUseSafeZoneAdjust() then
    return
  end
  if gameFlowType == EGameFlowStageType.ModeHall then
    local marginValue = DisplaySettingLogic.GetScreenMargin()
    if marginValue and 0 < marginValue then
      DisplaySettingLogic.TriggerSafeZoneAdjust(marginValue)
      loginfo("SystemSettingModule:InitSafeZoneDataIfNeed TriggerSafeZoneAdjust marginValue:", marginValue)
    end
  end
end

-- Original source @SystemSettingModule.lua, lines 1117-1119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetMarkingItems]
SystemSettingModule.GetMarkingItems = function(self)
  return BaseSettingLogic.GetMarkingItems()
end

-- Original source @SystemSettingModule.lua, lines 1121-1123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetMarkingItemNum]
SystemSettingModule.GetMarkingItemNum = function(self)
  return BaseSettingLogic.GetMarkingItemNum()
end

-- Original source @SystemSettingModule.lua, lines 1128-1161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_OnLogin].<upvalue:_ReportVideoSettingOnLogin>
SystemSettingModule.OnLogin = function()
  local VersionUtil = require("DFM.YxFramework.Util.VersionUtil")
  local bIsShipping = VersionUtil.IsShipping()
  if bIsShipping and (not PLATFORM_WINDOWS or not IsWeGameEnabled()) then
    return
  end
  local bCanReport = PLATFORM_WINDOWS and IsWeGameEnabled()
  local weGameMgr
  if bCanReport then
    local UWeGameManager = import("WeGameSDKManager")
    weGameMgr = UWeGameManager and UWeGameManager.Get(GetGameInstance()) or nil
    if not weGameMgr then
      logwarning("[OnLogin] _ReportVideoSettingOnLogin: WeGameManager is nil, skip report")
      bCanReport = false
    end
  end
  local ok, err = pcall(function()
    local reportData = VideoSettingLogicHD.CollectVideoSettingReportDataWithOpenid()
    local extStr = JsonFactory.createJson().encode(reportData) or "{}"
    logwarning("[OnLogin] Report VideoSetting: action=VideoSettingOnLogin, status=success, extStr=" .. extStr)
    if bCanReport then
      weGameMgr:ReportToWeGame("VideoSettingOnLogin", "success", extStr)
    else
      logwarning("[OnLogin] 非WeGame环境，仅打印log，不执行实际上报")
    end
  end)
  if not ok then
    logwarning("[OnLogin] _ReportVideoSettingOnLogin failed, err=" .. tostring(err))
  end
end

-- Original source @SystemSettingModule.lua, lines 1163-1197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:_OnLogin]
SystemSettingModule.OnLogin__L1163_1197 = function(self)
  loginfo("SystemSettingModule:_OnLogin")
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    local data = Module.SystemSetting.Field:GetPSOReportData()
    if data then
      local WeGameManager
      local FWeGameAcccountInfo = import("WeGameAcccountInfo")
      local info = FWeGameAcccountInfo()
      local UWeGameManager = import("WeGameSDKManager")
      WeGameManager = UWeGameManager.Get(GetGameInstance())
      if WeGameManager then
        local successful, info = WeGameManager:GetAccountInfo(info)
        if successful and info then
          loginfo("GetAccountInfo successful:", successful, table.dump(info))
          if info.OpenID and info.OpenID ~= "" then
            data.gopenid = tostring(info.OpenID)
          else
            logerror("get openid fail")
          end
        end
        local ExtStr = JsonFactory.createJson().encode(data)
        loginfo("Report:", ExtStr)
        WeGameManager:ReportToWeGame("PrecompileAll", "success", ExtStr)
      end
      Module.SystemSetting.Field:SetPSOReportData(nil)
    end
  end
  local StartupTipsReportLogic = require("DFM.Business.Module.WeGameSDKModule.Logic.StartupTipsReportLogic")
  StartupTipsReportLogic.DoReport()
  _ReportVideoSettingOnLogin()
end

-- Original source @SystemSettingModule.lua, lines 1199-1209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:GetPwdState]
SystemSettingModule.GetPwdState = function(self)
  local state = false
  if IsHD() then
    local ClientPrivacySettingHD = import("ClientPrivacySettingHD").Get()
    state = CommonSettingLogicHD.GetDataByID("SecondaryPassword")
  else
    local ClientPrivacySetting = import("ClientPrivacySetting").Get()
    state = ClientPrivacySetting.bSecondaryPassword
  end
  return state
end

-- Original source @SystemSettingModule.lua, lines 1211-1221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.SystemSettingModule][string:SetPwdState]
SystemSettingModule.SetPwdState = function(self, state)
  if IsHD() then
    local ClientPrivacySettingHD = import("ClientPrivacySettingHD").Get()
    CommonSettingLogicHD.SetDataByIDImmediately("SecondaryPassword", state)
  else
    local ClientPrivacySetting = import("ClientPrivacySetting").Get()
    ClientPrivacySetting.bSecondaryPassword = state
    ClientPrivacySetting:SaveDataConfig()
  end
  Module.SystemSetting.Config.Event.evtSecondPwdStatusChanged:Invoke(state)
end

return SystemSettingModule
