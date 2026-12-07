-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic
-- Debug sources: @ControlSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ControlSettingLogic = {}

-- Original source @ControlSettingLogic.lua, lines 18-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessKeyLayoutType]
ControlSettingLogic.ProcessKeyLayoutType = function(keyLayoutType)
  if clientControlSetting then
    clientControlSetting.LayoutType = keyLayoutType
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 26-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessLeftJoystickMode]
ControlSettingLogic.ProcessLeftJoystickMode = function(leftJoystickMode)
  if clientControlSetting then
    clientControlSetting.LeftJoyStickMode = leftJoystickMode
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessRightFireMode]
ControlSettingLogic.ProcessRightFireMode = function(rightFireMode)
  if clientControlSetting then
    clientControlSetting.RightFireMode = rightFireMode
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 42-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessSensitivityChangeMode]
ControlSettingLogic.ProcessSensitivityChangeMode = function(sensitivityChangeMode)
  if clientControlSetting then
    clientControlSetting.SensitivityChangeMode = sensitivityChangeMode
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 50-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessJumpSplitMode]
ControlSettingLogic.ProcessJumpSplitMode = function(JumpSplitMode)
  if clientControlSetting then
    clientControlSetting.JumpSplitMode = JumpSplitMode
    clientControlSetting:SaveDataConfig()
    if DFMSystemSettingHelper then
      DFMSystemSettingHelper:ControlSettingChangeBroadcast()
    end
  end
end

-- Original source @ControlSettingLogic.lua, lines 61-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessSprintSensitivity]
ControlSettingLogic.ProcessSprintSensitivity = function(value)
  if clientControlSetting then
    clientControlSetting.SprintTriggerSensitivity = math.ceil(value)
    clientControlSetting:SaveDataConfig()
    if DFMSystemSettingHelper then
      DFMSystemSettingHelper:SprintTriggerSensitivityChangeBroadcast()
    end
  end
end

-- Original source @ControlSettingLogic.lua, lines 72-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessSprintSensitivityMP]
ControlSettingLogic.ProcessSprintSensitivityMP = function(value)
  if clientControlSetting then
    clientControlSetting.SprintTriggerSensitivityMP = math.ceil(value)
    clientControlSetting:SaveDataConfig()
    if DFMSystemSettingHelper then
      DFMSystemSettingHelper:SprintTriggerSensitivityChangeBroadcast()
    end
  end
end

-- Original source @ControlSettingLogic.lua, lines 83-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessFunctionBtnRotationMode]
ControlSettingLogic.ProcessFunctionBtnRotationMode = function(functionBtnRotationMode)
  if clientControlSetting then
    clientControlSetting.FunctionBtnRotationMode = functionBtnRotationMode
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 91-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessAutoUpRun]
ControlSettingLogic.ProcessAutoUpRun = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bAutoUpRun = bIsOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 99-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessAutoUpRunMP]
ControlSettingLogic.ProcessAutoUpRunMP = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bAutoUpRunMP = bIsOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessShowDamageHitHud]
ControlSettingLogic.ProcessShowDamageHitHud = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bShowDamageHitHud = bIsOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 115-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:GetRightFireMode]
ControlSettingLogic.GetRightFireMode = function()
  if clientControlSetting then
    return clientControlSetting.RightFireMode
  end
end

-- Original source @ControlSettingLogic.lua, lines 122-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:GetGlobalSteer]
ControlSettingLogic.GetGlobalSteer = function()
  if clientControlSetting then
    return clientControlSetting.bIsSteer
  end
end

-- Original source @ControlSettingLogic.lua, lines 130-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessLeanPeek]
ControlSettingLogic.ProcessLeanPeek = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bCanLeanPeek = bIsOpen
    clientControlSetting:SaveDataConfig()
    if DFMSystemSettingHelper then
      DFMSystemSettingHelper:LeanPeekChangeBroadcast()
    end
  end
end

-- Original source @ControlSettingLogic.lua, lines 141-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessProbeAutoOpen]
ControlSettingLogic.ProcessProbeAutoOpen = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bPeekAutoScopeOpen = bIsOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 148-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessScopeOpenAutoPeek]
ControlSettingLogic.ProcessScopeOpenAutoPeek = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bScopeOpenAutoPeek = bIsOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 155-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessProbeOpenMode]
ControlSettingLogic.ProcessProbeOpenMode = function(scopeOpenMode)
  if clientControlSetting then
    clientControlSetting.PeekOpenMode = scopeOpenMode
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 162-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessProbeRunMode]
ControlSettingLogic.ProcessProbeRunMode = function(Mode)
  if clientControlSetting then
    clientControlSetting.SuperSprintControlMode = Mode
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 169-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessProbeVaultTriggerMode]
ControlSettingLogic.ProcessProbeVaultTriggerMode = function(bMode)
  if clientControlSetting then
    clientControlSetting.bVaultTriggerMode = bMode
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 176-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessClimbAssistSOL]
ControlSettingLogic.ProcessClimbAssistSOL = function(value)
  if clientControlSetting then
    clientControlSetting.ClimbAssistModeSOL = value
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 183-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessClimbAssistMP]
ControlSettingLogic.ProcessClimbAssistMP = function(value)
  if clientControlSetting then
    clientControlSetting.ClimbAssistModeMP = value
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 190-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessClimbAssistSOLHeight]
ControlSettingLogic.ProcessClimbAssistSOLHeight = function(value)
  if clientControlSetting then
    clientControlSetting.ClimeAssist_SOL = value
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 197-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessClimbAssistMPHeight]
ControlSettingLogic.ProcessClimbAssistMPHeight = function(value)
  if clientControlSetting then
    clientControlSetting.ClimeAssist_MP = value
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 205-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessStaticStepMode]
ControlSettingLogic.ProcessStaticStepMode = function(silentWalkInputMode)
  if clientControlSetting then
    clientControlSetting.SilentWalkInputMode = silentWalkInputMode
    clientControlSetting:SaveDataConfig()
    if DFMSystemSettingHelper then
      DFMSystemSettingHelper:SilentWalkModeChangeBroadcast()
    end
  end
end

-- Original source @ControlSettingLogic.lua, lines 215-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessMoveRunMode]
ControlSettingLogic.ProcessMoveRunMode = function(indexTable, mode)
  if clientControlSetting then
    for _, index in pairs(indexTable) do
      loginfo("[jianwen] UMobileGameHandle::UpdateMoveFireModeSetting Lua" .. index, mode)
      clientControlSetting.MoveRunModeMap:Add(index, mode)
      clientControlSetting:SaveDataConfig()
      if DFMSystemSettingHelper then
        DFMSystemSettingHelper:MoveFireModeChangeBroadcast()
      end
    end
  end
end

-- Original source @ControlSettingLogic.lua, lines 230-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:UpdateBaseLayout]
ControlSettingLogic.UpdateBaseLayout = function(gameRule)
  loginfo("[jianwen] ControlSettingLogic.UpdateBaseLayout Mode" .. gameRule)
  if Module.SystemSetting.Config.EGameRule2LayoutName[gameRule] then
    logerror("[jianwen] ControlSettingLogic.UpdateBaseLayout LayoutName" .. Module.SystemSetting.Config.EGameRule2LayoutName[gameRule])
    MobileCustomLayoutDataCenter:SetCurrentBaseLayout(Module.SystemSetting.Config.EGameRule2LayoutName[gameRule])
  end
end

-- Original source @ControlSettingLogic.lua, lines 240-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessDownKeyToTurnOpen]
ControlSettingLogic.ProcessDownKeyToTurnOpen = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bCrouchBtnRotated = bIsOpen
    clientControlSetting:SaveDataConfig()
    UDFMMobileCustomLayoutBPLibrary.SetCustomLayoutButtonSteer(GetWorld(), "DragBtnCrouch", bIsOpen)
  end
end

-- Original source @ControlSettingLogic.lua, lines 249-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessKeyboardSteering]
ControlSettingLogic.ProcessKeyboardSteering = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bKeyboardSteering = bIsOpen
    clientControlSetting:SaveDataConfig()
    UDFMMobileCustomLayoutBPLibrary.SetCustomLayoutButtonSteer(GetWorld(), "DragBtnProne", bIsOpen)
  end
end

-- Original source @ControlSettingLogic.lua, lines 258-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessJumpSteering]
ControlSettingLogic.ProcessJumpSteering = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bJumpSteering = bIsOpen
    clientControlSetting:SaveDataConfig()
    UDFMMobileCustomLayoutBPLibrary.SetCustomLayoutButtonSteer(GetWorld(), "DragBtnJump", bIsOpen)
  end
end

-- Original source @ControlSettingLogic.lua, lines 267-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessThrowingDeflection]
ControlSettingLogic.ProcessThrowingDeflection = function(ThrowableWeaponBtnRotated)
  if clientControlSetting then
    clientControlSetting.ThrowableWeaponBtnRotated = ThrowableWeaponBtnRotated
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 276-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessMirrorKeyTurnMode]
ControlSettingLogic.ProcessMirrorKeyTurnMode = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bAimBtnRotated = bIsOpen
    clientControlSetting:SaveDataConfig()
    UDFMMobileCustomLayoutBPLibrary.SetCustomLayoutButtonSteer(GetWorld(), "DragBtnSight", bIsOpen)
  end
end

-- Original source @ControlSettingLogic.lua, lines 285-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessRightFireKeyToTurnOpen]
ControlSettingLogic.ProcessRightFireKeyToTurnOpen = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bFireBtnRotated = bIsOpen
    clientControlSetting:SaveDataConfig()
    UDFMMobileCustomLayoutBPLibrary.SetCustomLayoutButtonSteer(GetWorld(), "DragBtnFire", bIsOpen)
  end
end

-- Original source @ControlSettingLogic.lua, lines 294-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessProbeKeyTurnOpen]
ControlSettingLogic.ProcessProbeKeyTurnOpen = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bPeekBtnRotated = bIsOpen
    clientControlSetting:SaveDataConfig()
    UDFMMobileCustomLayoutBPLibrary.SetCustomLayoutButtonSteer(GetWorld(), "DragBtnLeftPeek", bIsOpen)
    UDFMMobileCustomLayoutBPLibrary.SetCustomLayoutButtonSteer(GetWorld(), "DragBtnRightPeek", bIsOpen)
  end
end

-- Original source @ControlSettingLogic.lua, lines 304-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessGroyScopeOpenMode]
ControlSettingLogic.ProcessGroyScopeOpenMode = function(EGyroScopeOpenMode)
  if clientControlSetting then
    clientControlSetting.GyroScopeOpenMode = EGyroScopeOpenMode
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 312-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessGyroScopeReverseX]
ControlSettingLogic.ProcessGyroScopeReverseX = function(isOpen)
  if clientControlSetting then
    clientControlSetting.bGyroScopeReverseX = isOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 320-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessGyroScopeReverseY]
ControlSettingLogic.ProcessGyroScopeReverseY = function(isOpen)
  if clientControlSetting then
    clientControlSetting.bGyroScopeReverseY = isOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 328-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessGyroScopeReverseXY]
ControlSettingLogic.ProcessGyroScopeReverseXY = function(isOpen)
  if clientControlSetting then
    clientControlSetting.bGyroXYReverse = isOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 335-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessAutoOpenParachute]
ControlSettingLogic.ProcessAutoOpenParachute = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bAutoParachute = bIsOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 342-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessGlideToGlideJump]
ControlSettingLogic.ProcessGlideToGlideJump = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bEnableSwipeSlidingTackleJump = bIsOpen
    clientControlSetting:SaveDataConfig()
  end
end

-- Original source @ControlSettingLogic.lua, lines 349-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.ControlSettingLogic][string:ProcessCrouchToSteering]
ControlSettingLogic.ProcessCrouchToSteering = function(bIsOpen)
  if clientControlSetting then
    clientControlSetting.bCrouchToSteering = bIsOpen
    DFMSystemSettingHelper:CrouchToSteeringChange()
    clientControlSetting:SaveDataConfig()
  end
end

return ControlSettingLogic
