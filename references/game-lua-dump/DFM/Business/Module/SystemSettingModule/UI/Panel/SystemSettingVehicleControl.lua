-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl
-- Debug sources: @SystemSettingVehicleControl.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingVehicleControl = {}

-- Original source @SystemSettingVehicleControl.lua, lines 30-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:Ctor]
SystemSettingVehicleControl.Ctor = function(self)
  self._wtBtnVehicleButton = self:Wnd("VehicleModeButton", UIWidgetBase)
  self._wtBtnVehicleGlider = self:Wnd("VehicleModeGlider", UIWidgetBase)
  self._wtBtnJetGlider = self:Wnd("VehicleModeGlider_1", UIWidgetBase)
  self._wtBtnJetJoyStickFollowing = self:Wnd("VehicleModeJoyStick_1", UIWidgetBase)
  self._wtBtnJetJoyStickFixed = self:Wnd("VehicleModeJoyStick_2", UIWidgetBase)
  self._wtBtnVehicleJoyStickStyle = self:Wnd("VehicleModeJoyStick", UIWidgetBase)
  self._wtHelicopter = self:Wnd("VehicleModeHelicopter", UIWidgetBase)
  self._wtBtnDriveAngleOption = self:Wnd("DriveAngleOption", UIWidgetBase)
  self._wtBtnFastSwitchWeaponOption = self:Wnd("FastSwitchWeaponOption", UIWidgetBase)
  self._wtBtnVehicleMusic = self:Wnd("VehicleMusicBtn", UIWidgetBase)
  self._wtBtnRollCamera = self:Wnd("RollCamera", UIWidgetBase)
  self._wtBtnCannonCamFollowOption = self:Wnd("CannonCamFollowOption", UIWidgetBase)
  self._wtBtnVehicleTurretLock = self:Wnd("VehicleTurretLock", UIWidgetBase)
  self._wtBtnTankCamFollowOption = self:Wnd("TankCamFollowOption", UIWidgetBase)
  self._wtBtnTankDirectionOption = self:Wnd("TankDirectionOption", UIWidgetBase)
  self._wtAimingAssist = self:Wnd("AimingAssist", UIImage)
  self._wtBtnAimingAssist_GroundVehicles = self:Wnd("AimingAssist_GroundVehicles", UIWidgetBase)
  self._wtBtnAimingAssist_AirVehicles = self:Wnd("AimingAssist_AirVehicles", UIWidgetBase)
  self._wtBtnAimingAssist_Fighter = self:Wnd("AimingAssist_Fighter", UIWidgetBase)
  self._wtBtnAimingAssist_gunner = self:Wnd("AimingAssist_gunner", UIWidgetBase)
  self._wtBtnFixedWingOption = self:Wnd("FixedWingOption_1", UIWidgetBase)
  self._wtBtnFixedWingVerticalFlip = self:Wnd("FixedWingOption_2", UIWidgetBase)
  self:BindBtnEvent()
  self._clientVehicleSetting = ClientVehicleSetting.Get(GetWorld())
end

-- Original source @SystemSettingVehicleControl.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:OnShowBegin]
SystemSettingVehicleControl.OnShowBegin = function(self)
  self:Init()
  self:RefreshWidget()
end

-- Original source @SystemSettingVehicleControl.lua, lines 69-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:OnShow]
SystemSettingVehicleControl.OnShow = function(self)
end

-- Original source @SystemSettingVehicleControl.lua, lines 77-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:BindBtnEvent]
SystemSettingVehicleControl.BindBtnEvent = function(self)
  self._wtBtnVehicleButton:Wnd("Button_1", UIButton):Event("OnClicked", self._ChangeVehicleMode, self, EVehicleMode.Button)
  self._wtBtnVehicleGlider:Wnd("Button_1", UIButton):Event("OnClicked", self._ChangeVehicleMode, self, EVehicleMode.Glider)
  self._wtBtnVehicleJoyStickStyle:Wnd("Button_1", UIButton):Event("OnClicked", self._ChangeVehicleMode, self, EVehicleMode.JoyStick)
  self._wtBtnVehicleButton:Wnd("Button_143", UIButton):Event("OnClicked", self._OpenVehicleLayout, self, EVehicleMode.Button)
  self._wtBtnVehicleGlider:Wnd("Button_143", UIButton):Event("OnClicked", self._OpenVehicleLayout, self, EVehicleMode.Glider)
  self._wtBtnVehicleJoyStickStyle:Wnd("Button_143", UIButton):Event("OnClicked", self._OpenVehicleLayout, self, EVehicleMode.JoyStick)
  self._wtHelicopter:Wnd("Button_143", UIButton):Event("OnClicked", self._OpenHelicopterLayout, self)
  self._wtBtnJetGlider:Wnd("Button_1", UIButton):Event("OnClicked", self._ChangeJetMode, self, EVehicleMode.Glider, false)
  self._wtBtnJetJoyStickFollowing:Wnd("Button_1", UIButton):Event("OnClicked", self._ChangeJetMode, self, EVehicleMode.JoyStick, true)
  self._wtBtnJetJoyStickFixed:Wnd("Button_1", UIButton):Event("OnClicked", self._ChangeJetMode, self, EVehicleMode.JoyStick, false)
  self._wtBtnJetGlider:Wnd("Button_143", UIButton):Event("OnClicked", self._OpenJetLayout, self, EVehicleMode.Glider)
  self._wtBtnJetJoyStickFollowing:Wnd("Button_143", UIButton):Event("OnClicked", self._OpenJetLayout, self, EVehicleMode.JoyStick)
  self._wtBtnJetJoyStickFixed:Wnd("Button_143", UIButton):Event("OnClicked", self._OpenJetLayout, self, EVehicleMode.JoyStick)
  self._wtBtnDriveAngleOption:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessDriveAngle(EDriveAngle.Follow)
  end)
  self._wtBtnDriveAngleOption:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessDriveAngle(EDriveAngle.Free)
  end)
  self._wtBtnTankCamFollowOption:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessTankCamFollow(true)
  end)
  self._wtBtnTankCamFollowOption:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessTankCamFollow(false)
  end)
  self._wtAimingAssist:SetBtnClickByIndex(1, self._VehicleAimAssist, self, EVehicleAimAssistMode.AllOpen)
  self._wtAimingAssist:SetBtnClickByIndex(2, self._VehicleAimAssist, self, EVehicleAimAssistMode.AllClose)
  self._wtAimingAssist:SetBtnClickByIndex(3, self._VehicleAimAssist, self, EVehicleAimAssistMode.Custom)
  self._wtBtnAimingAssist_GroundVehicles:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessAimAssistMap(EVehicleAimAssistType.GroundVehicle, true)
  end)
  self._wtBtnAimingAssist_GroundVehicles:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessAimAssistMap(EVehicleAimAssistType.GroundVehicle, false)
  end)
  self._wtBtnAimingAssist_AirVehicles:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessAimAssistMap(EVehicleAimAssistType.Helicopter, true)
  end)
  self._wtBtnAimingAssist_AirVehicles:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessAimAssistMap(EVehicleAimAssistType.Helicopter, false)
  end)
  self._wtBtnAimingAssist_Fighter:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessAimAssistMap(EVehicleAimAssistType.Jet, true)
  end)
  self._wtBtnAimingAssist_Fighter:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessAimAssistMap(EVehicleAimAssistType.Jet, false)
  end)
  self._wtBtnAimingAssist_gunner:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessAimAssistMap(EVehicleAimAssistType.Gunner, true)
  end)
  self._wtBtnAimingAssist_gunner:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessAimAssistMap(EVehicleAimAssistType.Gunner, false)
  end)
  self._wtBtnFixedWingOption:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessFixedWingOption(true)
  end)
  self._wtBtnFixedWingOption:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessFixedWingOption(false)
  end)
  self._wtBtnFixedWingVerticalFlip:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessFixedWingVerticalFlip(true)
  end)
  self._wtBtnFixedWingVerticalFlip:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessFixedWingVerticalFlip(false)
  end)
  self._wtBtnRollCamera:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessRollCameraMode(ERollCameraMode.Click)
  end)
  self._wtBtnRollCamera:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessRollCameraMode(ERollCameraMode.Mixed)
  end)
  self._wtBtnCannonCamFollowOption:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessCannonCamFollow(true)
  end)
  self._wtBtnCannonCamFollowOption:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessCannonCamFollow(false)
  end)
  self._wtBtnVehicleTurretLock:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessVehicleCannonLockMode(EVehicleCannonLockMode.Close)
  end)
  self._wtBtnVehicleTurretLock:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessVehicleCannonLockMode(EVehicleCannonLockMode.Click)
  end)
  self._wtBtnVehicleTurretLock:SetBtnClickByIndex(3, function()
    VehicleSettingLogic.ProcessVehicleCannonLockMode(EVehicleCannonLockMode.Press)
  end)
  self._wtBtnTankDirectionOption:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessTankDirection(true)
  end)
  self._wtBtnTankDirectionOption:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessTankDirection(false)
  end)
  self._wtBtnFastSwitchWeaponOption:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessEnableFastSwitchVehicleWeapon(ESecondWeaponFireBtn.Close)
  end)
  self._wtBtnFastSwitchWeaponOption:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessEnableFastSwitchVehicleWeapon(ESecondWeaponFireBtn.ChangeWeapon)
  end)
  self._wtBtnFastSwitchWeaponOption:SetBtnClickByIndex(3, function()
    VehicleSettingLogic.ProcessEnableFastSwitchVehicleWeapon(ESecondWeaponFireBtn.Fire)
  end)
  self._wtBtnVehicleMusic:SetBtnClickByIndex(1, function()
    VehicleSettingLogic.ProcessVehicleMusic(true)
  end)
  self._wtBtnVehicleMusic:SetBtnClickByIndex(2, function()
    VehicleSettingLogic.ProcessVehicleMusic(false)
  end)
end

-- Original source @SystemSettingVehicleControl.lua, lines 152-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:Init]
SystemSettingVehicleControl.Init = function(self)
  self._wtAimingAssist:InitSettingBtnByEume(self._clientVehicleSetting.VehicleAimAssistMode)
  self._wtBtnDriveAngleOption:InitSettingBtnByEume(self._clientVehicleSetting.DriveAngle)
  self._wtBtnRollCamera:InitSettingBtnByEume(self._clientVehicleSetting.RollCameraMode)
  self._wtBtnCannonCamFollowOption:InitSettingBtnByBool(self._clientVehicleSetting.CannonCamFollow)
  self._wtBtnVehicleTurretLock:InitSettingBtnByEume(self._clientVehicleSetting.VehicleCannonLockMode)
  self._wtBtnTankCamFollowOption:InitSettingBtnByBool(self._clientVehicleSetting.TankCamFollow)
  self._wtBtnTankDirectionOption:InitSettingBtnByBool(self._clientVehicleSetting.TankDirection)
  self._wtBtnFastSwitchWeaponOption:InitSettingBtnByEume(self._clientVehicleSetting.SecondWeaponFireBtn)
  self._wtBtnVehicleMusic:InitSettingBtnByBool(self._clientVehicleSetting.bVehicleMusic)
  self._wtBtnAimingAssist_GroundVehicles:InitSettingBtnByBool(self._clientVehicleSetting.VehicleAimAssistModeMap:Get(EVehicleAimAssistType.GroundVehicle))
  self._wtBtnAimingAssist_AirVehicles:InitSettingBtnByBool(self._clientVehicleSetting.VehicleAimAssistModeMap:Get(EVehicleAimAssistType.Helicopter))
  self._wtBtnAimingAssist_Fighter:InitSettingBtnByBool(self._clientVehicleSetting.VehicleAimAssistModeMap:Get(EVehicleAimAssistType.Jet))
  self._wtBtnAimingAssist_gunner:InitSettingBtnByBool(self._clientVehicleSetting.VehicleAimAssistModeMap:Get(EVehicleAimAssistType.Gunner))
  self._wtBtnFixedWingOption:InitSettingBtnByBool(self._clientVehicleSetting.bFixedWingOption)
  self._wtBtnFixedWingVerticalFlip:InitSettingBtnByBool(self._clientVehicleSetting.bFixedWingVerticalFlip)
end

-- Original source @SystemSettingVehicleControl.lua, lines 170-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:RefreshWidget]
SystemSettingVehicleControl.RefreshWidget = function(self)
  local weaponVehicleMode = self._clientVehicleSetting.WeaponVehicleMode
  local vehicleMode = self._clientVehicleSetting.VehicleMode
  local jetMode = self._clientVehicleSetting.JetMode
  local bJoyStickFollowing = self._clientVehicleSetting.bJoyStickFollowing
  self._wtBtnVehicleButton:BP_Set_Select(false)
  self._wtBtnVehicleGlider:BP_Set_Select(false)
  self._wtBtnVehicleJoyStickStyle:BP_Set_Select(false)
  self._wtBtnJetGlider:BP_Set_Select(false)
  self._wtBtnJetJoyStickFollowing:BP_Set_Select(false)
  self._wtBtnJetJoyStickFixed:BP_Set_Select(false)
  if vehicleMode == EVehicleMode.Button then
    self.VehicleModeButton:BP_Set_Select(true)
  elseif vehicleMode == EVehicleMode.Glider then
    self.VehicleModeGlider:BP_Set_Select(true)
  elseif vehicleMode == EVehicleMode.JoyStick then
    self.VehicleModeJoyStick:BP_Set_Select(true)
  end
  if weaponVehicleMode == EWeaponVehicleMode.JoyStick then
  elseif weaponVehicleMode == EWeaponVehicleMode.Button then
  end
  if jetMode == EVehicleMode.Glider then
    self._wtBtnJetGlider:BP_Set_Select(true)
  elseif jetMode == EVehicleMode.JoyStick then
    if bJoyStickFollowing then
      self._wtBtnJetJoyStickFollowing:BP_Set_Select(true)
    else
      self._wtBtnJetJoyStickFixed:BP_Set_Select(true)
    end
  end
  self._wtHelicopter:BP_Set_Select(true)
end

-- Original source @SystemSettingVehicleControl.lua, lines 211-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:_ChangeVehicleMode]
SystemSettingVehicleControl.ChangeVehicleMode = function(self, vehicleMode)
  VehicleSettingLogic.ProcessVehicleMode(vehicleMode)
  self:RefreshWidget()
  local layoutName = EVehicleMode2Name[vehicleMode]
  Server.SystemSettingServer:SendCurrentUsingLayout("VehicleLayout", layoutName, nil, "SystemSettingVehicleControl:_ChangeVehicleMode")
  UDFMMobileCustomLayoutBPLibrary.FetchAllCustomLayoutAppearance(GetWorld())
end

-- Original source @SystemSettingVehicleControl.lua, lines 222-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:_OpenVehicleLayout]
SystemSettingVehicleControl.OpenVehicleLayout = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.VehicleLayoutMain, nil, nil)
end

-- Original source @SystemSettingVehicleControl.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:_OpenHelicopterLayout]
SystemSettingVehicleControl.OpenHelicopterLayout = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.VehicleLayoutMain, nil, nil, EBattleVehicle.Helicopter)
end

-- Original source @SystemSettingVehicleControl.lua, lines 230-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:_ChangeJetMode]
SystemSettingVehicleControl.ChangeJetMode = function(self, JetMode, bJoyStickFollowing)
  VehicleSettingLogic.ProcessJetMode(JetMode)
  VehicleSettingLogic.ProcessJoyStickFollowing(bJoyStickFollowing)
  self:RefreshWidget()
end

-- Original source @SystemSettingVehicleControl.lua, lines 236-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:_OpenJetLayout]
SystemSettingVehicleControl.OpenJetLayout = function(self, controlMode)
  if controlMode == EVehicleMode.Glider then
    Facade.UIManager:AsyncShowUI(UIName2ID.VehicleLayoutMain, nil, nil, EBattleVehicle.Jet, EJetVehicleMode.Glider)
  elseif controlMode == EVehicleMode.JoyStick then
    Facade.UIManager:AsyncShowUI(UIName2ID.VehicleLayoutMain, nil, nil, EBattleVehicle.Jet, EJetVehicleMode.JoyStick)
  end
end

-- Original source @SystemSettingVehicleControl.lua, lines 244-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingVehicleControl][string:_VehicleAimAssist]
SystemSettingVehicleControl.VehicleAimAssist = function(self, vehicleAimAssistMode)
  VehicleSettingLogic.ProcessVehicleAimAssist(vehicleAimAssistMode)
  if vehicleAimAssistMode == EVehicleAimAssistMode.Custom then
    if not self._wtAimingAssist:GetIsDragOpen() then
      self.AimAssistCustomization:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtAimingAssist:SetIsDragOpen(true)
    else
      self.AimAssistCustomization:SetVisibility(ESlateVisibility.Collapsed)
      self._wtAimingAssist:SetIsDragOpen(false)
    end
  else
    self.AimAssistCustomization:SetVisibility(ESlateVisibility.Collapsed)
    self._wtAimingAssist:SetIsDragOpen(false)
  end
end

return SystemSettingVehicleControl
