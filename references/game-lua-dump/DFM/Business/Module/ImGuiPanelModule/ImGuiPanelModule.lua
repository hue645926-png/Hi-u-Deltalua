-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule
-- Debug sources: @ImGuiPanelModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ImGuiPanelModule = {}

-- Original source @ImGuiPanelModule.lua, lines 23-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:GetLuaPanelTable].<upvalue:GetImGuiClsMap>.<upvalue:TryInitializeImGuiClsMap>
ImGuiPanelModule.GetLuaPanelTable = function()
  if table.nums(ImGuiClsMap) == #PanelNamesConfig then
    return
  end
  local ULuaExtension = import("LuaExtension")
  local LuaErrorFlags = ULuaExtension.GetLuaErrTipsFlag()
  ULuaExtension.SetLuaErrTipsFlag(false)
  for i, PanelName in ipairs(PanelNamesConfig) do
    if ImGuiClsMap[PanelName] == nil then
      local panelModulePath = "DFM.Business.Module.ImGuiPanelModule.Panel." .. PanelName
      xpcall(function()
        local PanelCls = require(panelModulePath)
        if PanelCls ~= nil then
          ImGuiClsMap[PanelName] = PanelCls
        end
      end, function()
        logerror("Error when load package:" .. panelModulePath .. "stack trace:" .. debug.traceback())
        ImGui.ToastError("加载LuaPanel失败: %s", panelModulePath)
      end)
    end
  end
  ULuaExtension.SetLuaErrTipsFlag(LuaErrorFlags)
end

-- Original source @ImGuiPanelModule.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:GetLuaPanelTable].<upvalue:GetImGuiClsMap>
ImGuiPanelModule.GetLuaPanelTable__L50_53 = function()
  TryInitializeImGuiClsMap()
  return ImGuiClsMap
end

-- Original source @ImGuiPanelModule.lua, lines 56-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:OnGameFlowChangeLeave]
ImGuiPanelModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
  end
end

-- Original source @ImGuiPanelModule.lua, lines 69-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:OnSubStageChangeEnter]
ImGuiPanelModule.OnSubStageChangeEnter = function(self, enterSubStageType)
  if enterSubStageType == ESubStage.InGame then
  end
end

-- Original source @ImGuiPanelModule.lua, lines 75-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:OnSubStageChangeLeave]
ImGuiPanelModule.OnSubStageChangeLeave = function(self, leaveSubStageType)
  if leaveSubStageType == ESubStage.InGame then
  end
end

-- Original source @ImGuiPanelModule.lua, lines 84-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:BindLuaImGuiPanelObject]
ImGuiPanelModule.BindLuaImGuiPanelObject = function(self, LuaPanelName)
  if ActiveImGuiPanels[LuaPanelName] ~= nil then
    return
  end
  if GetImGuiClsMap()[LuaPanelName] == nil then
    return
  end
  ActiveImGuiPanels[LuaPanelName] = GetImGuiClsMap()[LuaPanelName]:NewIns()
  ActiveImGuiPanels[LuaPanelName].PanelName = LuaPanelName
  return ActiveImGuiPanels[LuaPanelName]
end

-- Original source @ImGuiPanelModule.lua, lines 100-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:ReloadLuaImGuiPanelObject]
ImGuiPanelModule.ReloadLuaImGuiPanelObject = function(self, LuaPanelName)
  if ActiveImGuiPanels[LuaPanelName] == nil then
    return
  end
  if GetImGuiClsMap()[LuaPanelName] == nil then
    return
  end
  local panelModulePath = "DFM.Business.Module.ImGuiPanelModule.Panel." .. LuaPanelName
  local originalCls = GetImGuiClsMap()[LuaPanelName]
  local originalPkg = package.loaded[panelModulePath]
  package.loaded[panelModulePath] = nil
  xpcall(function()
    GetImGuiClsMap()[LuaPanelName] = require(panelModulePath)
    ImGui.ToastInfo("重加载LuaPanel成功--%s", LuaPanelName)
  end, function()
    print("Error when load package:" .. panelModulePath)
    ImGui.ToastError("重加载LuaPanel失败: %s\nstack trace:\n%s", panelModulePath, debug.traceback())
    GetImGuiClsMap()[LuaPanelName] = originalCls
    package.loaded[panelModulePath] = originalPkg
  end)
  ActiveImGuiPanels[LuaPanelName] = GetImGuiClsMap()[LuaPanelName]:NewIns()
  ActiveImGuiPanels[LuaPanelName].PanelName = LuaPanelName
  return ActiveImGuiPanels[LuaPanelName]
end

-- Original source @ImGuiPanelModule.lua, lines 140-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:LoadQuickAccessSideMenuGMObject]
ImGuiPanelModule.LoadQuickAccessSideMenuGMObject = function(self)
  function LoadGM()
    require("DFM.Business.Module.ImGuiPanelModule.QuickAccessSideMenuGM")
  end

  xpcall(LoadGM, function()
  end)
end

-- Original source @ImGuiPanelModule.lua, lines 147-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:ReloadQuickAccessSideMenuGMObject]
ImGuiPanelModule.ReloadQuickAccessSideMenuGMObject = function(self)
  package.loaded["DFM.Business.Module.ImGuiPanelModule.QuickAccessSideMenuGM"] = nil
  require("DFM.Business.Module.ImGuiPanelModule.QuickAccessSideMenuGM")
end

-- Original source @ImGuiPanelModule.lua, lines 154-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:GetLuaPanelTable]
ImGuiPanelModule.GetLuaPanelTable__L154_163 = function(self)
  local ret = {}
  for i, panelName in ipairs(PanelNamesConfig) do
    local panelCls = GetImGuiClsMap()[panelName]
    if panelCls ~= nil then
      table.insert(ret, {
        panelName,
        panelCls.PanelWindowTitle
      })
    end
  end
  return ret
end

-- Original source @ImGuiPanelModule.lua, lines 166-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:RemoveLuaImGuiPanelObject]
ImGuiPanelModule.RemoveLuaImGuiPanelObject = function(self, LuaPanelName)
  if ActiveImGuiPanels[LuaPanelName] == nil then
    return
  end
  ActiveImGuiPanels[LuaPanelName] = nil
end

-- Original source @ImGuiPanelModule.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ImGuiPanelModule.ImGuiPanelModule][string:GetActiveImGuiPanel]
ImGuiPanelModule.GetActiveImGuiPanel = function(self, LuaPanelName)
  return ActiveImGuiPanels[LuaPanelName]
end

return ImGuiPanelModule
