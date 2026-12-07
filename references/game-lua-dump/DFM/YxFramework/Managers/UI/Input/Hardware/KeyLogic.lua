-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic
-- Debug sources: @KeyLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyLogic = {}

-- Original source @KeyLogic.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister].<upvalue:KeyInputRegister>[string:Ctor]
KeyLogic.NewRegister_Ctor = function(self, widget)
  self._widget = makeweak(widget)
  self._innerRegs = {}
end

-- Original source @KeyLogic.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister].<upvalue:KeyInputRegister>[string:AddKeyListener]
KeyLogic.NewRegister_AddKeyListener = function(self, keyName, func, caller, ...)
  self._innerRegs[keyName] = CreateCallBack(func, caller, ...)
end

-- Original source @KeyLogic.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister].<upvalue:KeyInputRegister>[string:AddKeyListener_Callback]
KeyLogic.NewRegister_AddKeyListener_Callback = function(self, keyName, callback)
  self._innerRegs[keyName] = callback
end

-- Original source @KeyLogic.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister].<upvalue:KeyInputRegister>[string:RemoveKeyListener]
KeyLogic.NewRegister_RemoveKeyListener = function(self, keyName)
  self._innerRegs[keyName] = nil
end

-- Original source @KeyLogic.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister].<upvalue:KeyInputRegister>[string:RemoveAllListeners]
KeyLogic.NewRegister_RemoveAllListeners = function(self)
  self._innerRegs = {}
end

-- Original source @KeyLogic.lua, lines 47-62.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister].<upvalue:KeyInputRegister>[string:InvokeKey]
KeyLogic.NewRegister_InvokeKey = function(self, keyName)
  if not VersionUtil.IsShipping() then
    local curInputMode = UGPInputHelper.GetCurrentInputMode(GetGameInstance())
    loginfo("[ Platform Input ] 触发了Key", keyName, "Current GPInputMode", MapGPInputModeType2Name[curInputMode])
    local Cmd = "DumpDisplayInputActions"
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), Cmd)
  end
  local cb = self._innerRegs[keyName]
  if cb then
    cb()
    return true
  end
  return false
end

-- Original source @KeyLogic.lua, lines 66-79.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister].<upvalue:_ListenKeyDown>.<upvalue:_OnKeyDown>
KeyLogic.NewRegister = function(_, InKey)
  local keyName = InKey:GetFName()
  local bAnyHandled = false
  for register, _ in pairs(_allKeyInputRegisters) do
    local bThisHandled = register:InvokeKey(keyName)
    bAnyHandled = bAnyHandled or bThisHandled
  end
  return bAnyHandled
end

-- Original source @KeyLogic.lua, lines 81-85.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister].<upvalue:_ListenKeyDown>
KeyLogic.NewRegister__L81_85 = function()
  if not _onKeyDownEventHandle then
    _onKeyDownEventHandle = GetGameInstance():GetGameViewportClient().PreKeyDown:Bind(_OnKeyDown, nil)
  end
end

-- Original source @KeyLogic.lua, lines 94-110.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister_KeyEvent].<upvalue:_ListenKeyDown_KeyEvent>.<upvalue:_OnKeyDown_KeyEvent>
KeyLogic.NewRegister_KeyEvent = function(_, InKeyEvent)
  local key = UKismetInputLibrary.GetKey(InKeyEvent)
  local keyName = key:GetFName()
  if not VersionUtil.IsShipping() and IsConsole() then
    local curInputMode = UGPInputHelper.GetCurrentInputMode(GetGameInstance())
    loginfo("[ Platform Input ][KeyDownEvent] Key=", keyName, " GPInputMode=", curInputMode)
  end
  local bAnyHandled = false
  for register, _ in pairs(_allKeyInputRegisters_KeyEvent) do
    local bThisHandled = register:InvokeKey(keyName)
    bAnyHandled = bAnyHandled or bThisHandled
  end
  return bAnyHandled
end

-- Original source @KeyLogic.lua, lines 112-117.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister_KeyEvent].<upvalue:_ListenKeyDown_KeyEvent>
KeyLogic.NewRegister_KeyEvent__L112_117 = function()
  if not _onKeyDownKeyEventHandle then
    local UDFMGameHudDelegates = import("DFMGameHudDelegates")
    _onKeyDownKeyEventHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleKeyDownEvent:Add(_OnKeyDown_KeyEvent, nil)
  end
end

-- Original source @KeyLogic.lua, lines 129-137.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister]
KeyLogic.NewRegister__L129_137 = function(widget)
  _ListenKeyDown()
  local newRegister = KeyInputRegister:NewIns(widget)
  _allKeyInputRegisters[newRegister] = true
  return newRegister
end

-- Original source @KeyLogic.lua, lines 140-145.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.Hardware.KeyLogic][string:NewRegister_KeyEvent]
KeyLogic.NewRegister_KeyEvent__L140_145 = function(widget)
  _ListenKeyDown_KeyEvent()
  local newRegister = KeyInputRegister:NewIns(widget)
  _allKeyInputRegisters_KeyEvent[newRegister] = true
  return newRegister
end

return KeyLogic
