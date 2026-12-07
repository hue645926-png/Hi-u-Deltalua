-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Input.InputMonitor
-- Debug sources: @InputMonitor.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputMonitor = {}

-- Original source @InputMonitor.lua, lines 23-44.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:Ctor]
InputMonitor.Ctor = function(self)
  self.inputDisCount = 0
  self._mapReason2Unhandled = {}
  self._safeHandle = nil
  if DFHD_LUA == 1 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "UseNewEnableStatus 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUINav.FreeAnalogCursor 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUINav.AnalogCursorAcceleration 4000")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUINav.AnalogCursorMode 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUINav.AnalogCursorMaxSpeed 3000")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUINav.AnalogCursorDeadZone 0.3")
  end
  if UGameplayStatics.GetPlatformName() == "Windows" and DFHD_LUA == 0 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Input.EnableFakingTouch 1")
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Input.EnableFakingTouch 0")
  end
end

-- Original source @InputMonitor.lua, lines 49-50.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:Reset]
InputMonitor.Reset = function(self)
end

-- Original source @InputMonitor.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:Destroy]
InputMonitor.Destroy = function(self)
  self:Reset()
end

-- Original source @InputMonitor.lua, lines 56-72.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:OnGameFlowChangeLeave]
InputMonitor.OnGameFlowChangeLeave = function(self, gameFlowType)
  if DFHD_LUA == 1 or UGameplayStatics.GetPlatformName() == "Windows" and DFHD_LUA == 0 then
    UGPInputHelper.ClearInputMode(GetGameInstance(), false)
    self:ClearActionPriorityGates()
    self:ClearDisplayActoinBinging(false)
    loginfo("[george] DFHD_LUA OnGameFlowChangeLeave()", gameFlowType)
  end
  if DFHD_LUA == 1 and IsInEditor() and gameFlowType == EGameFlowStageType.Game then
    self:RemoveDisplayActoinBingingForHandle(self.EditorGameKeyESCCoverHandle)
  end
end

-- Original source @InputMonitor.lua, lines 74-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:OnGameFlowChangeEnter]
InputMonitor.OnGameFlowChangeEnter = function(self, gameFlowType)
  if DFHD_LUA == 1 then
    loginfo("[george] DFHD_LUA OnGameFlowChangeEnter()", gameFlowType)
    if Facade.GameFlowManager:CheckMainFlowSOL(gameFlowType) or gameFlowType == EGameFlowStageType.Game or gameFlowType == EGameFlowStageType.Lobby then
      UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "InputMonitor:OnGameFlowChangeEnter", false, false)
    else
      UGPInputHelper.WantInputMode_UIOnly(GetGameInstance(), "InputMonitor:OnGameFlowChangeEnter", true, false)
    end
    if IsInEditor() and gameFlowType == EGameFlowStageType.Game then
      local function func()
        local localPC = UGameplayStatics.GetPlayerController(GetWorld(), 0)
        
        if localPC.GPInputManager and localPC.GPInputManager.ProcessKeyESC then
          loginfo("[george] Editor ProcessKeyESC()")
          localPC.GPInputManager:ProcessKeyESC()
        end
      end
      
      loginfo("[george] OnGameFlowChangeEnter(), ProcessKeyESC(), PC Editor GameFlow_Game block ESC")
      self.EditorGameKeyESCCoverHandle = self:AddDisplayActionBinding("EditorGameKeyESCCover", EInputEvent.IE_Pressed, func, self, EDisplayInputActionPriority.Game)
    end
  end
end

-- Original source @InputMonitor.lua, lines 120-131.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:EnableInputProcess]
InputMonitor.EnableInputProcess = function(self, eInputChangeReason)
  local logfunc = not VersionUtil.IsShipping() and logwarning or loginfo
  eInputChangeReason = setdefault(eInputChangeReason, EInputChangeReason.BusinessPending)
  if self.inputDisCount > 0 then
    if eInputChangeReason ~= EInputChangeReason.AnimPlaying then
      logfunc("#[ 统一根节点RootUI Debug ]------------------------ Input【EnableInputProcess】", __DebugOnly_InputChangeReasonName(eInputChangeReason))
    end
    self.inputDisCount = self.inputDisCount - 1
    self._mapReason2Unhandled[eInputChangeReason] = false
    self:OnInputDisCountChanged(eInputChangeReason)
  end
end

-- Original source @InputMonitor.lua, lines 133-147.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:DisableInputProcess]
InputMonitor.DisableInputProcess = function(self, eInputChangeReason)
  local logfunc = not VersionUtil.IsShipping() and logwarning or loginfo
  eInputChangeReason = setdefault(eInputChangeReason, EInputChangeReason.BusinessPending)
  if self.inputDisCount <= 0 then
    if eInputChangeReason ~= EInputChangeReason.AnimPlaying then
      logfunc("#[ 统一根节点RootUI Debug ]------------------------ Input【DisableInputProcess】", __DebugOnly_InputChangeReasonName(eInputChangeReason))
    end
    self.inputDisCount = self.inputDisCount + 1
    local debugInfo = debug.getinfo(3)
    self._mapReason2Unhandled[eInputChangeReason] = {debugInfo = debugInfo}
    self:OnInputDisCountChanged(eInputChangeReason)
  end
end

-- Original source @InputMonitor.lua, lines 149-191.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:OnInputDisCountChanged]
InputMonitor.OnInputDisCountChanged = function(self, eInputChangeReason)
  if Facade.UIManager:IsFrameRootAvailable() then
    local frameRootUI = Facade.UIManager:GetFrameRoot()
    Timer.CancelDelay(self._safeHandle)
    self._safeHandle = nil
    if eInputChangeReason ~= EInputChangeReason.AnimPlaying then
      logwarning("#[ 统一根节点RootUI Debug ]------------------------ Input【OnInputDisCountChanged】", self.inputDisCount)
    end
    if self.inputDisCount <= 0 then
      if DFHD_LUA == 1 then
        UGPInputHelper.SetInputGateEnabled(GetGameInstance(), false)
      elseif frameRootUI and frameRootUI.SetIsInterceptPreviewMouse then
        frameRootUI:SetIsInterceptPreviewMouse(false)
      end
    else
      if DFHD_LUA == 1 then
        UGPInputHelper.SetInputGateEnabled(GetGameInstance(), true)
      elseif frameRootUI and frameRootUI.SetIsInterceptPreviewMouse then
        frameRootUI:SetIsInterceptPreviewMouse(true)
      end
      if eInputChangeReason ~= EInputChangeReason.ProcessSleeping then
        self._safeHandle = Timer.DelayCall(MaxInterceptTime, self._ForceEnableInputProcess, self)
      end
    end
    if eInputChangeReason == EInputChangeReason.ProcessSleeping then
      loginfo("#[BHD断线重连 - EnableInput ProcessSleeping] Input【OnInputDisCountChanged】ProcessSleeping", self.inputDisCount)
    end
  else
    logerror("#[ 统一根节点RootUI Debug ]------------------------ Input【OnInputDisCountChanged】 but Facade.UIManager:IsFrameRootAvailable() == false", self.inputDisCount)
  end
end

-- Original source @InputMonitor.lua, lines 193-216.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:_ForceEnableInputProcess]
InputMonitor.ForceEnableInputProcess = function(self)
  if self.inputDisCount > 0 then
    for eInputChangeReason, unhandledInfo in pairs(self._mapReason2Unhandled) do
      if unhandledInfo then
        logwarning("#[ 统一根节点RootUI Debug ]------------------------ Input 未解锁交互屏蔽原因列表：", __DebugOnly_InputChangeReasonName(eInputChangeReason), unhandledInfo.source, unhandledInfo.short_src)
      end
    end
  else
    logwarning("#[ 统一根节点RootUI Debug ]------------------------ Input【_ForceEnableInput】超时，但是 self.inputDisCount 不正确", self.inputDisCount)
  end
  self.inputDisCount = 0
  self._mapReason2Unhandled = {}
  if DFHD_LUA == 1 then
    UGPInputHelper.SetInputGateEnabled(GetGameInstance(), false)
  elseif Facade.UIManager:IsFrameRootAvailable() then
    local frameRootUI = Facade.UIManager:GetFrameRoot()
    if frameRootUI and frameRootUI.SetIsInterceptPreviewMouse then
      frameRootUI:SetIsInterceptPreviewMouse(false)
    end
  end
  logwarning("#[ 统一根节点RootUI Debug ]------------------------ Input【_ForceEnableInput】超时，强制解除交互屏蔽，原因清空")
end

-- Original source @InputMonitor.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:IsInputEnableProcess]
InputMonitor.IsInputEnableProcess = function(self)
  return self.inputDisCount <= 0
end

-- Original source @InputMonitor.lua, lines 222-232.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:ClearInputCountProcess]
InputMonitor.ClearInputCountProcess = function(self)
  for eInputChangeReason, unhandledInfo in pairs(self._mapReason2Unhandled) do
    if unhandledInfo then
      logerror("#[ 统一根节点RootUI Debug ]------------------------ Input 未解锁交互屏蔽原因列表：", __DebugOnly_InputChangeReasonName(eInputChangeReason), unhandledInfo.source, unhandledInfo.short_src)
    end
  end
  self.inputDisCount = 0
  self._mapReason2Unhandled = {}
  logwarning("#[ 统一根节点RootUI Debug ]------------------------ Input【ClearInputCountProcess】UIManager 重新激活根节点")
  self:OnInputDisCountChanged(EInputChangeReason.FrameRoot)
end

-- Original source @InputMonitor.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:_DispatchOnMouseMove]
InputMonitor.DispatchOnMouseMove = function(self, pointerEvent)
  Facade.UIManager.Events.evtOnMouseMove:Invoke(pointerEvent)
end

-- Original source @InputMonitor.lua, lines 246-254.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:AddMouseMoveListener]
InputMonitor.AddMouseMoveListener = function(self, func, caller)
  local evt = Facade.UIManager.Events.evtOnMouseMove
  if not evt:HasAnyListener() then
    self._OnMouseButtonMoveEventHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Add(self._DispatchOnMouseMove, self)
  end
  return evt:AddListener(func, caller)
end

-- Original source @InputMonitor.lua, lines 256-268.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:RemoveMouseMoveListener]
InputMonitor.RemoveMouseMoveListener = function(self, handle)
  local evt = Facade.UIManager.Events.evtOnMouseMove
  evt:RemoveListenerByHandle(handle)
  if not evt:HasAnyListener() and self._OnMouseButtonMoveEventHandle then
    UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseMoveEvent:Remove(self._OnMouseButtonMoveEventHandle)
    self._OnMouseButtonMoveEventHandle = nil
  end
end

-- Original source @InputMonitor.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:GetActionRegister]
InputMonitor.GetActionRegister = function(self)
  return KeyLogic.NewRegister()
end

-- Original source @InputMonitor.lua, lines 277-279.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:GetActionRegister_KeyEvent]
InputMonitor.GetActionRegister_KeyEvent = function(self)
  return KeyLogic.NewRegister_KeyEvent()
end

-- Original source @InputMonitor.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:AddDisplayActionBinding]
InputMonitor.AddDisplayActionBinding = function(self, actionName, keyEvent, func, caller, priority, bPersistent, validate)
  return DisplayActionLogic.AddActionBinding(actionName, keyEvent, func, caller, priority, bPersistent, validate)
end

-- Original source @InputMonitor.lua, lines 297-299.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:AddHoldDisplayActionBinding]
InputMonitor.AddHoldDisplayActionBinding = function(self, actionName, func, caller, priority, bPersistent, validate)
  return DisplayActionLogic.AddHoldActionBinding(actionName, func, caller, priority, bPersistent, validate)
end

-- Original source @InputMonitor.lua, lines 301-303.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:AddHoldDisplayActionPressedBinding]
InputMonitor.AddHoldDisplayActionPressedBinding = function(self, actionHandle, func, caller)
  return DisplayActionLogic.AddHoldActionPressedBinding(actionHandle, func, caller)
end

-- Original source @InputMonitor.lua, lines 305-307.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:AddHoldDisplayActionReleaseBinding]
InputMonitor.AddHoldDisplayActionReleaseBinding = function(self, actionHandle, func, caller)
  return DisplayActionLogic.AddHoldActionReleaseBinding(actionHandle, func, caller)
end

-- Original source @InputMonitor.lua, lines 309-311.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:AddHoldDisplayActionProgressedBinding]
InputMonitor.AddHoldDisplayActionProgressedBinding = function(self, actionHandle, func, caller)
  return DisplayActionLogic.AddHoldActionProgressedBinding(actionHandle, func, caller)
end

-- Original source @InputMonitor.lua, lines 313-315.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:AddDisplayAxisActionBinding]
InputMonitor.AddDisplayAxisActionBinding = function(self, actionName, func, caller, priority, bPersistent, validate)
  return DisplayActionLogic.AddAxisActionBinding(actionName, func, caller, priority, bPersistent, validate)
end

-- Original source @InputMonitor.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:SetDisplayActionIsEnabledForHandle]
InputMonitor.SetDisplayActionIsEnabledForHandle = function(self, handle, bIsEnabled)
  DisplayActionLogic.SetActionIsEnabledForHandle(handle, bIsEnabled)
end

-- Original source @InputMonitor.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:RemoveDisplayActoinBingingForHandle]
InputMonitor.RemoveDisplayActoinBingingForHandle = function(self, handle, bIsEnabled)
  DisplayActionLogic.RemoveActoinBingingForHandle(handle, bIsEnabled)
end

-- Original source @InputMonitor.lua, lines 329-331.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:RemoveHoldDisplayActoinBingingForHandle]
InputMonitor.RemoveHoldDisplayActoinBingingForHandle = function(self, handle, bIsEnabled)
  DisplayActionLogic.RemoveHoldActoinBingingForHandle(handle, bIsEnabled)
end

-- Original source @InputMonitor.lua, lines 334-336.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:ClearDisplayActoinBinging]
InputMonitor.ClearDisplayActoinBinging = function(self, bIncludePersistent)
  DisplayActionLogic.ClearActionBinding(bIncludePersistent)
end

-- Original source @InputMonitor.lua, lines 338-340.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:GetDisplayActionDisplayName]
InputMonitor.GetDisplayActionDisplayName = function(self, actionName)
  return DisplayActionLogic.GetActionDisplayName(actionName)
end

-- Original source @InputMonitor.lua, lines 342-344.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:GetBestKeyMappingForDisplayAction]
InputMonitor.GetBestKeyMappingForDisplayAction = function(self, actionName)
  return DisplayActionLogic.GetBestKeyMappingForAction(actionName)
end

-- Original source @InputMonitor.lua, lines 346-348.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:SetActionsPriorityGate]
InputMonitor.SetActionsPriorityGate = function(self, priority, bEnable)
  return DisplayActionLogic.SetActionsPriorityGate(priority, bEnable)
end

-- Original source @InputMonitor.lua, lines 350-352.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:ClearActionPriorityGates]
InputMonitor.ClearActionPriorityGates = function(self)
  DisplayActionLogic.ClearActionPriorityGates()
end

-- Original source @InputMonitor.lua, lines 354-356.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:AddValidateWhitelistWidget]
InputMonitor.AddValidateWhitelistWidget = function(self, inWidget)
  DisplayActionLogic.AddValidateWhitelistWidget(inWidget)
end

-- Original source @InputMonitor.lua, lines 358-360.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:RemoveValidateWhitelistWidget]
InputMonitor.RemoveValidateWhitelistWidget = function(self, inWidget)
  DisplayActionLogic.RemoveValidateWhitelistWidget(inWidget)
end

-- Original source @InputMonitor.lua, lines 363-365.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:GetDisplayInputActionBindingRow]
InputMonitor.GetDisplayInputActionBindingRow = function(self, actionName)
  return DisplayActionLogic.GetDisplayInputActionBindingRow(actionName)
end

-- Original source @InputMonitor.lua, lines 368-370.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:IsKeyPressedByName]
InputMonitor.IsKeyPressedByName = function(self, inKeyName)
  return DisplayActionLogic.IsKeyPressedByName(inKeyName)
end

-- Original source @InputMonitor.lua, lines 372-374.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:DefaultUIValidate]
InputMonitor.DefaultUIValidate = function(self, owner)
  return DisplayActionLogic.DefaultUIValidate(owner)
end

-- Original source @InputMonitor.lua, lines 376-378.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.InputMonitor][string:BuildValidateConditions]
InputMonitor.BuildValidateConditions = function(self, validateParams)
  return DisplayActionLogic.BuildValidateConditions(validateParams)
end

return InputMonitor
