-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Input.Debug.InputDebugHelper
-- Debug sources: @InputDebugHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InputDebugHelper = {}

-- Original source @InputDebugHelper.lua, lines 14-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Debug.InputDebugHelper][string:BindDebugButtons]
InputDebugHelper.BindDebugButtons = function(manager)
  local inputMonitor = manager:GetInputMonitor()
  if DFHD_LUA == 1 then
    _switchInputModeHandle = inputMonitor:AddDisplayActionBinding("SwitchInputMode", EInputEvent.IE_Pressed, InputDebugHelper._OnSwitchInputMode, nil, EDisplayInputActionPriority.Debug, true)
  else
    _switchInputModeHandle = inputMonitor:AddDisplayActionBinding("SwitchInputMode_Mobile", EInputEvent.IE_Pressed, InputDebugHelper._OnSwitchInputMode, nil, EDisplayInputActionPriority.Debug, true)
  end
end

-- Original source @InputDebugHelper.lua, lines 41-48.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Debug.InputDebugHelper][string:UnbindDebugButtons]
InputDebugHelper.UnbindDebugButtons = function(manager)
  if _switchInputModeHandle then
    local inputMonitor = manager:GetInputMonitor()
    inputMonitor:RemoveDisplayActoinBingingForHandle(_switchInputModeHandle)
    _switchInputModeHandle = nil
  end
end

-- Original source @InputDebugHelper.lua, lines 50-71.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Debug.InputDebugHelper][string:_OnSwitchInputMode]
InputDebugHelper.OnSwitchInputMode = function()
  local curMode = UGPInputHelper.GetCurrentInputMode(GetGameInstance())
  local nextMode = (curMode + 1) % (EGPInputModeType.Count - 1)
  if nextMode == 0 then
    nextMode = 1
  end
  if (_WITH_EDITOR ~= 1 or DFHD_LUA ~= 1) and nextMode == EGPInputModeType.UIOnly then
    nextMode = EGPInputModeType.GameAndUI
  end
  if nextMode == EGPInputModeType.GameOnly then
    UGPInputHelper.SetTempInputMode_GameOnly(GetGameInstance())
  elseif nextMode == EGPInputModeType.UIOnly then
    UGPInputHelper.SetTempInputMode_UIOnly(GetGameInstance())
  elseif nextMode == EGPInputModeType.GameAndUI then
    UGPInputHelper.SetTempInputMode_GameAndUI(GetGameInstance())
  end
end

return InputDebugHelper
