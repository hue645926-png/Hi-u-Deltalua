-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.DataStruct.Common.Agent.NavigationAgent
-- Debug source: @NavigationAgent.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/DataStruct/Common/Agent/NavigationAgent.lua
-- Native chunk: module_bytecode/000021_NavigationAgent.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmory)
local InjectionAgentBase = require("DFM.Business.DataStruct.Common.Agent.InjectionAgentBase")
local NavigationAgent = class("NavigationAgent", InjectionAgentBase)
local UGPInputHelper = import("GPInputHelper")
local EGPInputType = import("EGPInputType")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local EGPUINavWidgetFocusedAction = import("EGPUINavWidgetFocusedAction")
local EGPUINavScrollingCondition = import("EGPUINavScrollingCondition")

function NavigationAgent:Ctor(...)
  self:Init(...)
end

function NavigationAgent:AgentType()
  return "NavigationAgent"
end

function NavigationAgent:DestroyAgent()
  self:RemoveAllGroups(true)
  NavigationAgent.DestroyAgent(self)
end

function NavigationAgent:GetInjectionList()
  return {
    CreateNavigationGroup = "CreateGroup",
    RemoveNavigationGroup = "RemoveGroup",
    FocusNavigationGroup = "FocusGroup",
    SetNavigationInputMapping = "SetNavigationInputMapping",
    AddNavigationItem = "AddToGroup",
    GetNavigationGroup = "Get",
    AddExistingNavigationGroup = "AddExistingGroup",
    RemoveAllNavigationGroups = "RemoveAllGroups",
    BuildNavigationGroupTree = "BuildGroupTree"
  }
end

NavigationAgent.NavigationInputMapping = WidgetUtil.EUINavDynamicType

function NavigationAgent:MakeStaticCustomBoundaryGroupRule(staticConfigTable)
  local function ruleFunc(navMgr, beginGroup, baseGroup, navDirection)
    if not navMgr then
      return nil
    end
    local desiredGroupID
    for index, value in ipairs(staticConfigTable) do
      if value.dir == navDirection then
        desiredGroupID = value.id
        break
      end
    end
    if not desiredGroupID then
      return nil
    end
    local desiredGroup = navMgr:Get(desiredGroupID)
    return desiredGroup
  end
  
  return ruleFunc
end

function NavigationAgent.IsGamepad()
  return WidgetUtil.IsGamepad()
end

function NavigationAgent.IsKeyMouse()
  return not WidgetUtil.IsGamepad()
end

NavigationAgent.NavigationStrategy = {
  Hittest = "Hittest",
  Closest = "Closest",
  Default = "Hittest",
  Grid1D = "Grid1D"
}
local NavigationStrategy = NavigationAgent.NavigationStrategy

function NavigationAgent.Create(owner, bDisableInjection, rootWidget)
  return NavigationAgent:NewIns(owner, true, rootWidget)
end

function NavigationAgent:Init(owner, bDisableInjection, rootWidget)
  self.owner = owner
  self.navGroups = {}
  self.navConfigs = {}
  self.internalKeys = {}
  self.rootWidget = rootWidget or owner
end

function NavigationAgent:BuildGroupTree(widget)
  if not IsHD() then
    return
  end
  widget = widget or self.rootWidget
  if not widget then
    return
  end
  WidgetUtil.BuildGroupTree(widget)
end

function NavigationAgent:SetWrapBoundaryRule(groupID, wrapDirections)
  if not IsHD() then
    return
  end
  if not self.navGroups[groupID] then
    return
  end
  WidgetUtil.WrapNavBoundary(self.navGroups[groupID], wrapDirections)
end

function NavigationAgent:SetCustomBoundaryRule(groupID, fGetNextFocusWidget, caller)
  if not IsHD() then
    return
  end
  if not self.navGroups[groupID] then
    return
  end
  WidgetUtil.BindCustomBoundaryNavRule(self.navGroups[groupID], fGetNextFocusWidget, caller)
end

function NavigationAgent:Get(groupID)
  if not IsHD() then
    return
  end
  return self.navGroups[groupID]
end

function NavigationAgent:GetGroupId(group)
  if not IsHD() then
    return
  end
  local groupID
  for key, value in pairs(self.navGroups) do
    if value == group then
      groupID = key
      break
    end
  end
  return groupID
end

function NavigationAgent:CreateGroup(config)
  if not IsHD() then
    return
  end
  if self.navGroups[config.id] then
    return self.navGroups[config.id]
  end
  return self:AddExistingGroup(config.id, NavigationAgent.StaticCreateGroup(self.owner, config), true)
end

function NavigationAgent:AddExistingGroup(id, navGroup, isInternal)
  if not IsHD() then
    return
  end
  assert(self.navGroups[id] == nil)
  self.navGroups[id] = navGroup
  if isInternal then
    self.internalKeys[id] = true
  end
  return navGroup
end

function NavigationAgent.StaticCreateGroup(owner, config)
  if not IsHD() then
    return
  end
  local strategy = config.strategy or NavigationStrategy.Hittest
  local navGroup = WidgetUtil.RegisterNavigationGroup(config.rootWidget, owner, strategy)
  local defaultCaller = config.defaultCaller
  if navGroup then
    for _, member in pairs(config.members or {}) do
      navGroup:AddNavWidgetToArray(member)
    end
    if config.scrollRecipient then
      navGroup:SetScrollRecipient(config.scrollRecipient)
    end
    if config.bStack then
      navGroup:MarkIsStackControlGroup()
    end
    if config.bSimClick then
      navGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
    else
      navGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Default)
    end
    if config.wrapDirections then
      WidgetUtil.WrapNavBoundary(navGroup, config.wrapDirections)
    end
    if config.customBoundaryRule then
      WidgetUtil.BindCustomBoundaryNavRule(navGroup, config.customBoundaryRule, config.customBoundaryRuleCaller or defaultCaller)
    end
    if config.customBoundaryGroupRule then
      WidgetUtil.BindGroupTargetNavRule(navGroup, config.customBoundaryGroupRule, config.customBoundaryGroupRuleCaller or defaultCaller)
    end
    if config.analogCursorSpeedFactor then
      navGroup:SetAnalogCursorStickySlowdownFactor(config.analogCursorSpeedFactor)
    end
    if config.fMakeFocusProxy and config.fResolveFocusProxy then
      WidgetUtil.BindCustomFocusProxy(navGroup, config.fMakeFocusProxy, config.fResolveFocusProxy, config.focusProxyCaller or defaultCaller)
    end
    if config.bSimClickHovered ~= nil then
      navGroup:SetSimulatedClickIsIgnored(config.bSimClickHovered == false)
    end
    if config.scrollWithoutFocus and config.scrollRecipient then
      navGroup:SetScrollInfo(config.scrollRecipient, EGPUINavScrollingCondition.None)
    end
    if config.differentParentTransStrategy then
      local strategy = navGroup:GetOwnerNavStrategy()
      if strategy then
        strategy:SetDifferentParentTransStrategy(config.differentParentTransStrategy)
      end
    end
    navGroup:SetNavSelectorWidgetVisibility(config.bShowSelector == true)
  end
  return navGroup
end

function NavigationAgent:RemoveGroup(id)
  if not IsHD() then
    return
  end
  if not self.navGroups[id] then
    return
  end
  if self.internalKeys[id] then
    WidgetUtil.RemoveOneNavigationGroup(self.navGroups[id])
  end
  self.navGroups[id] = nil
  self.internalKeys[id] = nil
end

function NavigationAgent:RemoveAllGroups(bUnregisterExternal)
  if not IsHD() then
    return
  end
  for k in pairs(self.navGroups) do
    self:RemoveGroup(k)
  end
end

function NavigationAgent:FocusGroup(id)
  if not IsHD() then
    return
  end
  if not self.navGroups[id] then
    return
  end
  WidgetUtil.TryFocusDefaultWidgetByGroup(self.navGroups[id])
end

function NavigationAgent:FocusWidget(widget, bUseSelectedEffect)
  if not IsHD() then
    return
  end
  return WidgetUtil.SetUserFocusToWidget(widget, bUseSelectedEffect or false)
end

function NavigationAgent:AddToGroup(groupID, items, ...)
  if not IsHD() then
    return
  end
  if self.navGroups[groupID] then
    for _, member in pairs({
      items,
      ...
    } or {}) do
      self.navGroups[groupID]:AddNavWidgetToArray(member)
    end
  end
end

function NavigationAgent:SetNavigationInputMapping(navInputMapping)
  if not IsHD() then
    return
  end
  if self.hNavInputMapChange then
    WidgetUtil.DisableDynamicNavConfig(self.hNavInputMapChange)
    self.hNavInputMapChange = nil
  end
  if navInputMapping then
    self.hNavInputMapChange = WidgetUtil.EnableDynamicNavConfig(navInputMapping, self.owner)
  end
end

function NavigationAgent:RecoverFocusOrFocusToGroup(groupID)
  if not IsHD() then
    return
  end
  if not WidgetUtil.TryFocusLastGroupByOwner(self.owner) and self.navGroups[groupID] then
    WidgetUtil.TryFocusDefaultWidgetByGroup(self.navGroups[groupID])
  end
end

function NavigationAgent:TryRecoverFocus()
  if not IsHD() then
    return false
  end
  return WidgetUtil.TryFocusLastGroupByOwner(self.owner)
end

return NavigationAgent
