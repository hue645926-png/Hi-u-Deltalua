-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GPToolGUIUtils.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GPToolGUIUtils = {}

-- Original source @GPToolGUIUtils.lua, lines 9-16.
-- First live path: PRIMARY._G[string:GPToolGUIUtils][string:DrawCmdGroupWithArgs]
GPToolGUIUtils.GPToolGUIUtils_DrawCmdGroupWithArgs = function(CmdStr, ArgList, SelectedArg, Scope)
  local n = #ArgList
  for i = 1, n do
    GPToolGUIUtils.DrawOneCmdCombine(CmdStr, ArgList[i], " ", SelectedArg, Scope)
    UGPToolGUI.SameLine()
  end
  UGPToolGUI.NewLine()
end

-- Original source @GPToolGUIUtils.lua, lines 18-25.
-- First live path: PRIMARY._G[string:GPToolGUIUtils][string:DrawCmdGroupWithDot]
GPToolGUIUtils.GPToolGUIUtils_DrawCmdGroupWithDot = function(CmdStr, ArgList, SelectedArg, Scope)
  local n = #ArgList
  for i = 1, n do
    GPToolGUIUtils.DrawOneCmdCombine(CmdStr, ArgList[i], ".", SelectedArg, Scope)
    UGPToolGUI.SameLine()
  end
  UGPToolGUI.NewLine()
end

-- Original source @GPToolGUIUtils.lua, lines 27-40.
-- First live path: PRIMARY._G[string:GPToolGUIUtils][string:DrawOneCmdCombine]
GPToolGUIUtils.GPToolGUIUtils_DrawOneCmdCombine = function(CmdStr, ArgValue, Separator, SelectedArg, Scope)
  if Scope == nil or Scope < 0 or 2 < Scope then
    Scope = EGPTConsoleCommandScope.Client
  end
  if ArgValue == SelectedArg then
    if UGPToolGUI.ButtonEx("[" .. tostring(ArgValue) .. "]##" .. CmdStr, 200, 50) then
      GPToolManager:ExecConsoleCommand(CmdStr .. Separator .. tostring(ArgValue), Scope)
    end
  elseif UGPToolGUI.ButtonEx(tostring(ArgValue) .. "##" .. CmdStr, 200, 50) then
    GPToolManager:ExecConsoleCommand(CmdStr .. Separator .. tostring(ArgValue), Scope)
  end
end

-- Original source @GPToolGUIUtils.lua, lines 42-49.
-- First live path: PRIMARY._G[string:GPToolGUIUtils][string:DrawCmdGroup]
GPToolGUIUtils.GPToolGUIUtils_DrawCmdGroup = function(CmdStrList, Scope)
  local n = #CmdStrList
  for i = 1, n do
    GPToolGUIUtils.DrawOneCmd(CmdStrList[i], Scope)
    UGPToolGUI.SameLine()
  end
  UGPToolGUI.NewLine()
end

-- Original source @GPToolGUIUtils.lua, lines 51-58.
-- First live path: PRIMARY._G[string:GPToolGUIUtils][string:DrawOneCmd]
GPToolGUIUtils.GPToolGUIUtils_DrawOneCmd = function(CmdStr, Scope)
  if UGPToolGUI.ButtonEx(CmdStr, 200, 50) then
    if Scope == nil or Scope < 0 or 2 < Scope then
      Scope = EGPTConsoleCommandScope.Client
    end
    GPToolManager:ExecConsoleCommand(CmdStr, Scope)
  end
end

-- Original source @GPToolGUIUtils.lua, lines 60-67.
-- First live path: PRIMARY._G[string:GPToolGUIUtils][string:DrawCmdGroupAutoWidth]
GPToolGUIUtils.GPToolGUIUtils_DrawCmdGroupAutoWidth = function(CmdStrList, Scope)
  local n = #CmdStrList
  for i = 1, n do
    GPToolGUIUtils.DrawOneCmdAutoWidth(CmdStrList[i], Scope)
    UGPToolGUI.SameLine()
  end
  UGPToolGUI.NewLine()
end

-- Original source @GPToolGUIUtils.lua, lines 69-76.
-- First live path: PRIMARY._G[string:GPToolGUIUtils][string:DrawOneCmdAutoWidth]
GPToolGUIUtils.GPToolGUIUtils_DrawOneCmdAutoWidth = function(CmdStr, Scope)
  if UGPToolGUI.ButtonEx(CmdStr, 0, 50) then
    if Scope == nil or Scope < 0 or 2 < Scope then
      Scope = EGPTConsoleCommandScope.Client
    end
    GPToolManager:ExecConsoleCommand(CmdStr, Scope)
  end
end

return GPToolGUIUtils
