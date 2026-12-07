-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ImGuiAPIRewrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ImGuiAPIRewrapper = {}

-- Original source @ImGuiAPIRewrapper.lua, lines 57-69.
-- First live path: PRIMARY.debug.registry[string:ImDrawList][string:AddImageQuad]
ImGuiAPIRewrapper.ImDrawList_AddImageQuad = function(...)
  local args = {
    ...
  }
  local realArgs = {
    args[1]
  }
  for i = 1, #argsMapTable do
    local arg = argsMapTable[i]
    if arg ~= nil then
      table.insert(realArgs, setdefault(args[i + 1], arg))
    else
      table.insert(realArgs, args[i + 1])
    end
  end
  return func(unpack(realArgs))
end

-- Original source @ImGuiAPIRewrapper.lua, lines 84-96.
-- First live path: PRIMARY._G[string:ImGizmo][string:DrawString]
ImGuiAPIRewrapper.ImGizmo_DrawString = function(...)
  local args = {
    ...
  }
  local realArgs = {}
  for i = 1, #argsMapTable do
    local arg = argsMapTable[i]
    if arg ~= nil then
      table.insert(realArgs, setdefault(args[i], arg))
    else
      table.insert(realArgs, args[i])
    end
  end
  return func(unpack(realArgs))
end

-- Original source @ImGuiAPIRewrapper.lua, lines 107-109.
-- First live path: PRIMARY._G[string:ImGui][string:InspectUObject]
ImGuiAPIRewrapper.ImGui_InspectUObject = function(...)
  return func(oldFunc, ...)
end

-- Original source @ImGuiAPIRewrapper.lua, lines 263-269.
-- First live path: PRIMARY._G[string:ImGui][string:BeginTabItem].<upvalue:func>
ImGuiAPIRewrapper.ImGui_BeginTabItem = function(oldFunc, label, flags)
  flags = setdefault(flags, 0)
  local selected = false
  local open = false
  selected, open = oldFunc(label, true, flags)
  return selected
end

-- Original source @ImGuiAPIRewrapper.lua, lines 274-278.
-- First live path: PRIMARY._G[string:ImGui][string:InputText].<upvalue:func>
ImGuiAPIRewrapper.ImGui_InputText = function(oldFunc, label, buf, flags)
  buf = setdefault(buf, ImGuiTextBuf(512))
  flags = setdefault(flags, 0)
  return oldFunc(label, buf, buf.size, flags)
end

-- Original source @ImGuiAPIRewrapper.lua, lines 283-288.
-- First live path: PRIMARY._G[string:ImGui][string:InputTextMultiline].<upvalue:func>
ImGuiAPIRewrapper.ImGui_InputTextMultiline = function(oldFunc, label, buf, size, flags)
  buf = setdefault(buf, ImGuiTextBuf(512))
  size = setdefault(size, ImVec2(0, 0))
  flags = setdefault(flags, 0)
  return oldFunc(label, buf, buf.size, size, flags)
end

-- Original source @ImGuiAPIRewrapper.lua, lines 293-297.
-- First live path: PRIMARY._G[string:ImGui][string:InputTextWithHint].<upvalue:func>
ImGuiAPIRewrapper.ImGui_InputTextWithHint = function(oldFunc, label, hint, buf, flags)
  buf = setdefault(buf, ImGuiTextBuf(512))
  flags = setdefault(flags, 0)
  return oldFunc(label, hint, buf, buf.size, flags)
end

-- Original source @ImGuiAPIRewrapper.lua, lines 302-306.
-- First live path: PRIMARY._G[string:ImGui][string:InspectUObject].<upvalue:func>
ImGuiAPIRewrapper.ImGui_InspectUObject__L302_306 = function(oldFunc, object, buf, categorized)
  buf = setdefault(buf, ImGuiTextBuf(0))
  categorized = setdefault(categorized, false)
  return oldFunc(object, buf, buf.size, categorized)
end

-- Original source @ImGuiAPIRewrapper.lua, lines 311-315.
-- First live path: PRIMARY._G[string:ImGui][string:InspectUObjectFor].<upvalue:func>
ImGuiAPIRewrapper.ImGui_InspectUObjectFor = function(oldFunc, object, categorized, ...)
  categorized = setdefault(categorized, false)
  return oldFunc(object, categorized, table.concat({
    ...
  }, ","))
end

-- Original source @ImGuiAPIRewrapper.lua, lines 320-323.
-- First live path: PRIMARY._G[string:ImGui][string:InspectConsoleVar].<upvalue:func>
ImGuiAPIRewrapper.ImGui_InspectConsoleVar = function(oldFunc, cvar_name, display_name)
  display_name = setdefault(display_name, cvar_name)
  return oldFunc(cvar_name, display_name)
end

-- Original source @ImGuiAPIRewrapper.lua, lines 328-332.
-- First live path: PRIMARY._G[string:ImGui][string:EditConsoleVar].<upvalue:func>
ImGuiAPIRewrapper.ImGui_EditConsoleVar = function(oldFunc, cvar_name, display_name, force_as_bool)
  display_name = setdefault(display_name, cvar_name)
  force_as_bool = setdefault(force_as_bool, false)
  return oldFunc(cvar_name, display_name, force_as_bool)
end

-- Original source @ImGuiAPIRewrapper.lua, lines 339-367.
-- First live path: PRIMARY._G[string:ImGui][string:EditConsoleVarCombo]
ImGuiAPIRewrapper.ImGui_EditConsoleVarCombo = function(cvar_name, display_name, combo_list)
  display_name = setdefault(display_name, cvar_name)
  local cvarType = ImGui.GetConsoleVariableType(cvar_name)
  if cvarType == -1 then
    ImGui.TextColored(ImVec4(1, 0, 0, 1), "%s : 控制台变量不存在-%s", display_name, cvar_name)
    return
  end
  local curVal
  if cvarType == 0 then
    curVal = UKismetSystemLibrary.GetConsoleVariableBoolValue(cvar_name)
  elseif cvarType == 1 then
    curVal = UKismetSystemLibrary.GetConsoleVariableIntValue(cvar_name)
  elseif cvarType == 2 then
    curVal = UKismetSystemLibrary.GetConsoleVariableFloatValue(cvar_name)
  elseif cvarType == 3 then
    curVal = UKismetSystemLibrary.GetConsoleVariableFloatValue(cvar_name)
  end
  if ImGui.BeginCombo(display_name, string.format("%s", curVal)) then
    for i, v in ipairs(combo_list) do
      local display = string.format("%s", v)
      if ImGui.Selectable(display, curVal == v) then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("%s %s", cvar_name, v))
      end
    end
    ImGui.EndCombo()
  end
end

-- Original source @ImGuiAPIRewrapper.lua, lines 369-371.
-- First live path: PRIMARY._G[string:ImGui][string:ToastInfo]
ImGuiAPIRewrapper.ImGui_ToastInfo = function(format, ...)
  return ImGui.ToastInfoWithContext(string.format(format, ...), GetGameInstance())
end

-- Original source @ImGuiAPIRewrapper.lua, lines 373-375.
-- First live path: PRIMARY._G[string:ImGui][string:ToastWarning]
ImGuiAPIRewrapper.ImGui_ToastWarning = function(format, ...)
  return ImGui.ToastWarningWithContext(string.format(format, ...), GetGameInstance())
end

-- Original source @ImGuiAPIRewrapper.lua, lines 377-379.
-- First live path: PRIMARY._G[string:ImGui][string:ToastError]
ImGuiAPIRewrapper.ImGui_ToastError = function(format, ...)
  return ImGui.ToastErrorWithContext(string.format(format, ...), GetGameInstance())
end

-- Original source @ImGuiAPIRewrapper.lua, lines 384-390.
-- First live path: PRIMARY._G[string:ImGui][string:PushStyleVar]
ImGuiAPIRewrapper.ImGui_PushStyleVar = function(idx, val)
  if type(val) == "number" then
    ImGui.PushStyleVarFloat(idx, val)
  else
    ImGui.PushStyleVarImVec2(idx, val)
  end
end

-- Original source @ImGuiAPIRewrapper.lua, lines 392-404.
-- First live path: PRIMARY._G[string:ImGui][string:TableCombo]
ImGuiAPIRewrapper.ImGui_TableCombo = function(label, TableDict, CurValue)
  local NewVal = CurValue
  if ImGui.BeginCombo(label, TableDict[CurValue]) then
    for k, v in pairs(TableDict) do
      if ImGui.Selectable(v, k == CurValue) then
        NewVal = k
      end
    end
    ImGui.EndCombo()
  end
  local changed = NewVal ~= CurValue
  return changed, NewVal
end

return ImGuiAPIRewrapper
