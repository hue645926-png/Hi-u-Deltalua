-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Input.DisplayActionLogic
-- Debug sources: @DisplayActionLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplayActionLogic = {}

-- Original source @DisplayActionLogic.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:GetActionManger]
DisplayActionLogic.GetActionManger = function()
  if not _cppMgr then
    _cppMgr = UDFHDDisplayInputActionManager.Get(GetGameInstance())
  end
  return _cppMgr
end

-- Original source @DisplayActionLogic.lua, lines 46-57.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:GetFunctionInfo]
DisplayActionLogic.GetFunctionInfo = function(func)
  if func and not VersionUtil.IsShipping() then
    local info = debug.getinfo(func, "nSl")
    if info then
      local source = info.short_src or "unknown"
      local linedefined = info.linedefined or 0
      local debugText = string.format("%s/%d", source, linedefined)
      return debugText
    end
  end
  return "unknown"
end

-- Original source @DisplayActionLogic.lua, lines 60-149.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:AddActionBinding]
DisplayActionLogic.AddActionBinding = function(actionName, keyEvent, func, caller, priority, bPersistent, validate)
  if func == nil or type(func) ~= "function" then
    logbox("DisplayActionLogic.AddActionBinding  func is nil, 注册Action失败")
    return
  end
  priority = priority or EDisplayInputActionPriority.UI_Stack
  bPersistent = bPersistent or false
  validate = validate or FDisplayInputActionValidate()
  local curGPInputMode = UGPInputHelper.GetCurrentInputMode(GetGameInstance())
  loginfo("[ Platform Input ] AddActionBinding", actionName, keyEvent, func, caller, priority, bPersistent, MapGPInputModeType2Name[curGPInputMode])
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    local cb = func
    if not VersionUtil.IsShipping() then
      if caller then
        cb = CreateCallBack(function(caller)
          local curGPInputMode = UGPInputHelper.GetCurrentInputMode(GetGameInstance())
          logwarning("[ Platform Input ] 触发了DisplayAction", actionName, "Current GPInputMode", MapGPInputModeType2Name[curGPInputMode])
          local Cmd = "DumpDisplayInputActions"
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), Cmd)
          if func then
            func(caller)
          end
        end, caller)
      else
        cb = SafeCallBack(function()
          local curGPInputMode = UGPInputHelper.GetCurrentInputMode(GetGameInstance())
          logwarning("[ Platform Input ] 触发了DisplayAction", actionName, "Current GPInputMode", MapGPInputModeType2Name[curGPInputMode])
          local Cmd = "DumpDisplayInputActions"
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), Cmd)
          if func then
            func()
          end
        end)
      end
    elseif caller then
      cb = CreateCallBack(func, caller)
    else
      cb = SafeCallBack(func)
    end
    local funcInfo = DisplayActionLogic.GetFunctionInfo(func)
    local handle = mgr:AddActionBinding(actionName, keyEvent, cb, priority, bPersistent, funcInfo, validate)
    local logStr = string.format("Lua AddActionBinding ActionName:%s, Handle:%d, Priority:%d, bPersistent:%s", actionName, handle, priority, tostring(bPersistent))
    if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
      logStr = logStr .. string.format(", Trace:%s", debug.traceback())
    end
    UDFHDDisplayInputActionManager.AddLuaLog(logStr)
    return handle
  end
  return -1
end

-- Original source @DisplayActionLogic.lua, lines 151-163.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:RemoveActoinBingingForHandle]
DisplayActionLogic.RemoveActoinBingingForHandle = function(handle)
  local mgr = DisplayActionLogic.GetActionManger()
  if isvalid(mgr) then
    mgr:RemoveActoinBingingForHandle(handle)
    local logStr = string.format("Lua RemoveActoinBingingForHandle Handle:%d", handle)
    if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
      logStr = logStr .. string.format(", Trace:%s", debug.traceback())
    end
    UDFHDDisplayInputActionManager.AddLuaLog(logStr)
  else
    logwarning("mgr:RemoveActoinBingingForHandle(handle) but mgr is not valid")
  end
end

-- Original source @DisplayActionLogic.lua, lines 166-199.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:AddHoldActionBinding]
DisplayActionLogic.AddHoldActionBinding = function(actionName, func, caller, priority, bPersistent, validate)
  if func == nil or type(func) ~= "function" then
    logbox("DisplayActionLogic.AddHoldActionBinding  func is nil, 注册Action失败")
    return
  end
  priority = priority or EDisplayInputActionPriority.UI_Stack
  bPersistent = bPersistent or false
  validate = validate or FDisplayInputActionValidate()
  loginfo("[ Platform Input ] AddHoldActionBinding", actionName, func, caller, priority, bPersistent)
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    local cb = func
    if caller then
      cb = CreateCallBack(func, caller)
    end
    local funcInfo = DisplayActionLogic.GetFunctionInfo(func)
    local handle = mgr:AddHoldActionBinding(actionName, cb, priority, bPersistent, funcInfo, validate)
    local logStr = string.format("Lua AddHoldActionBinding ActionName:%s, Handle:%d, Priority:%d, bPersistent:%s", actionName, handle, priority, tostring(bPersistent))
    if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
      logStr = logStr .. string.format(", Trace:%s", debug.traceback())
    end
    UDFHDDisplayInputActionManager.AddLuaLog(logStr)
    return handle
  end
  return -1
end

-- Original source @DisplayActionLogic.lua, lines 201-216.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:AddHoldActionPressedBinding]
DisplayActionLogic.AddHoldActionPressedBinding = function(actionHandle, func, caller)
  if func == nil or type(func) ~= "function" then
    logbox("DisplayActionLogic.AddHoldActionPressedBinding  func is nil, 注册Action失败")
    return
  end
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    local cb = func
    if caller then
      cb = CreateCallBack(func, caller)
    end
    local result = mgr:AddHoldActionPressedBinding(actionHandle, cb)
    return result
  end
  return false
end

-- Original source @DisplayActionLogic.lua, lines 218-233.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:AddHoldActionReleaseBinding]
DisplayActionLogic.AddHoldActionReleaseBinding = function(actionHandle, func, caller)
  if func == nil or type(func) ~= "function" then
    logbox("DisplayActionLogic.AddHoldActionReleaseBinding  func is nil, 注册Action失败")
    return
  end
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    local cb = func
    if caller then
      cb = CreateCallBack(func, caller)
    end
    local result = mgr:AddHoldActionReleaseBinding(actionHandle, cb)
    return result
  end
  return false
end

-- Original source @DisplayActionLogic.lua, lines 235-250.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:AddHoldActionProgressedBinding]
DisplayActionLogic.AddHoldActionProgressedBinding = function(actionHandle, func, caller)
  if func == nil or type(func) ~= "function" then
    logbox("DisplayActionLogic.AddHoldActionProgressedBinding  func is nil, 注册Action失败")
    return
  end
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    local cb = func
    if caller then
      cb = CreateCallBack(func, caller)
    end
    local result = mgr:AddHoldActionProgressedBinding(actionHandle, cb)
    return result
  end
  return false
end

-- Original source @DisplayActionLogic.lua, lines 253-265.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:RemoveHoldActoinBingingForHandle]
DisplayActionLogic.RemoveHoldActoinBingingForHandle = function(handle)
  local mgr = DisplayActionLogic.GetActionManger()
  if isvalid(mgr) then
    mgr:RemoveHoldActoinBingingForHandle(handle)
    local logStr = string.format("Lua RemoveHoldActoinBingingForHandle Handle:%d", handle)
    if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
      logStr = logStr .. string.format(", Trace:%s", debug.traceback())
    end
    UDFHDDisplayInputActionManager.AddLuaLog(logStr)
  else
    logwarning("mgr:RemoveHoldActoinBingingForHandle(handle) but mgr is not valid")
  end
end

-- Original source @DisplayActionLogic.lua, lines 267-298.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:AddAxisActionBinding]
DisplayActionLogic.AddAxisActionBinding = function(actionName, func, caller, priority, bPersistent, validate)
  if func == nil or type(func) ~= "function" then
    logbox("DisplayActionLogic.AddAxisActionBinding  func is nil, 注册Action失败")
    return
  end
  local curGPInputMode = UGPInputHelper.GetCurrentInputMode(GetGameInstance())
  loginfo("[ Platform Input ] AddActionBinding", actionName, func, caller, priority, bPersistent, MapGPInputModeType2Name[curGPInputMode])
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    local cb = func
    if caller then
      cb = CreateCallBack(func, caller)
    end
    local funcInfo = DisplayActionLogic.GetFunctionInfo(func)
    local handle = mgr:AddAxisActionBinding(actionName, cb, priority, bPersistent, funcInfo, validate)
    local logStr = string.format("Lua AddActionBinding ActionName:%s, Handle:%d, Priority:%d, bPersistent:%s", actionName, handle, priority, tostring(bPersistent))
    if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
      logStr = logStr .. string.format(", Trace:%s", debug.traceback())
    end
    UDFHDDisplayInputActionManager.AddLuaLog(logStr)
    return handle
  end
  return -1
end

-- Original source @DisplayActionLogic.lua, lines 301-318.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:SetActionIsEnabledForHandle]
DisplayActionLogic.SetActionIsEnabledForHandle = function(handle, bIsEnabled)
  if not handle then
    logerror("DisplayActionLogic.SetActionIsEnabledForHandl, handle is nil")
    return
  end
  local mgr = DisplayActionLogic.GetActionManger()
  if isvalid(mgr) then
    mgr:SetActionIsEnabledForHandle(handle, bIsEnabled)
    local logStr = string.format("Lua SetActionIsEnabledForHandle Handle:%d, bIsEnabled:%s", handle, tostring(bIsEnabled))
    if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
      logStr = logStr .. string.format(", Trace:%s", debug.traceback())
    end
    UDFHDDisplayInputActionManager.AddLuaLog(logStr)
  else
    logwarning("mgr:SetActionIsEnabledForHandle(handle) but mgr is not valid")
  end
end

-- Original source @DisplayActionLogic.lua, lines 320-332.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:ClearActionBinding]
DisplayActionLogic.ClearActionBinding = function(bIncludePersistent)
  local mgr = DisplayActionLogic.GetActionManger()
  if isvalid(mgr) then
    mgr:ClearActionBinding(bIncludePersistent)
    local logStr = "Lua ClearActionBinding"
    if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
      logStr = logStr .. string.format(", Trace:%s", debug.traceback())
    end
    UDFHDDisplayInputActionManager.AddLuaLog(logStr)
  else
    logwarning("mgr:ClearActionBinding() but mgr is not valid")
  end
end

-- Original source @DisplayActionLogic.lua, lines 334-339.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:GetActionDisplayName]
DisplayActionLogic.GetActionDisplayName = function(actionName)
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    return mgr:GetActionDisplayName(actionName)
  end
end

-- Original source @DisplayActionLogic.lua, lines 341-346.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:GetBestKeyMappingForAction]
DisplayActionLogic.GetBestKeyMappingForAction = function(actionName)
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    return mgr:GetBestKeyMappingForAction(actionName)
  end
end

-- Original source @DisplayActionLogic.lua, lines 349-354.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:GetDisplayInputActionBindingRow]
DisplayActionLogic.GetDisplayInputActionBindingRow = function(actionName)
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    return mgr:GetDisplayInputActionBindingRow(actionName)
  end
end

-- Original source @DisplayActionLogic.lua, lines 357-367.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:SetActionsPriorityGate]
DisplayActionLogic.SetActionsPriorityGate = function(priority, bEnalbe)
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    local logStr = string.format("Lua SetActionsPriorityGate Priority:%d, bEnalbe:%s", priority, tostring(bEnalbe))
    if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
      logStr = logStr .. string.format(", Trace:%s", debug.traceback())
    end
    UDFHDDisplayInputActionManager.AddLuaLog(logStr)
    return mgr:SetActionsPriorityGate(priority, bEnalbe)
  end
end

-- Original source @DisplayActionLogic.lua, lines 369-382.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:ClearActionPriorityGates]
DisplayActionLogic.ClearActionPriorityGates = function()
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    for _, priority in pairs(EDisplayInputActionPriority) do
      mgr:SetActionsPriorityGate(priority, false)
    end
  end
  local logStr = "Lua ClearActionPriorityGates"
  if UDFHDDisplayInputActionManager.IsDisplayInputActionDebugModeEnabled() then
    logStr = logStr .. string.format(", Trace:%s", debug.traceback())
  end
  UDFHDDisplayInputActionManager.AddLuaLog(logStr)
end

-- Original source @DisplayActionLogic.lua, lines 384-389.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:IsKeyPressedByName]
DisplayActionLogic.IsKeyPressedByName = function(inKeyName)
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    return mgr:IsKeyPressedByName(inKeyName)
  end
end

-- Original source @DisplayActionLogic.lua, lines 391-396.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:AddValidateWhitelistWidget]
DisplayActionLogic.AddValidateWhitelistWidget = function(inWidget)
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    return mgr:AddValidateWhitelistWidget(inWidget)
  end
end

-- Original source @DisplayActionLogic.lua, lines 398-403.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:RemoveValidateWhitelistWidget]
DisplayActionLogic.RemoveValidateWhitelistWidget = function(inWidget)
  local mgr = DisplayActionLogic.GetActionManger()
  if mgr then
    return mgr:RemoveValidateWhitelistWidget(inWidget)
  end
end

-- Original source @DisplayActionLogic.lua, lines 405-430.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:DefaultUIValidate]
DisplayActionLogic.DefaultUIValidate = function(owner)
  local parents = UGPUINavigationUtils.GetAllLuaParents(owner)
  local bIsModal = false
  for _, parent in pairs(parents) do
    if parent.GetUISettings then
      local uiSettings = parent:GetUISettings()
      if uiSettings and uiSettings.UILayer == EUILayer.Pop and uiSettings.IsModal then
        bIsModal = true
        break
      end
    end
  end
  if bIsModal then
    return {
      flags = EDisplayInputActionValidateFlag.UIDefault | EDisplayInputActionValidateFlag.UIModalPop,
      owner = owner
    }
  end
  return {
    flags = EDisplayInputActionValidateFlag.UIDefault,
    owner = owner
  }
end

-- Original source @DisplayActionLogic.lua, lines 432-535.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Input.DisplayActionLogic][string:BuildValidateConditions]
DisplayActionLogic.BuildValidateConditions = function(validateParams)
  if validateParams and validateParams.flags then
    local conditions = {}
    local weakOwner
    if validateParams.owner then
      weakOwner = makeweak(validateParams.owner)
    end
    local innerValidate = FDisplayInputActionValidate()
    innerValidate.Flags = validateParams.flags
    innerValidate.Owner = validateParams.owner
    if validateParams.fCustom then
      innerValidate.CustomChecker:Bind(validateParams.fCustom)
    end
    if validateParams.flags & EDisplayInputActionValidateFlag.UIModalPop ~= 0 then
      innerValidate.LuaChecker:Bind(function(owner)
        if owner then
          local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
          if popController then
            local modalWidget = popController:TryGetLastPopUIModal(true)
            if modalWidget then
              return UGPUINavigationUtils.IsWidgetInParent(owner, modalWidget)
            end
          end
        end
        return false
      end)
    end
    return innerValidate
  end
  return nil
end

return DisplayActionLogic
