-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIWidgetSwitcher.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIWidgetSwitcher = {}

-- Original source @UIWidgetSwitcher.lua, lines 11-15.
-- First live path: PRIMARY._G[string:UIWidgetSwitcher][string:Ctor]
UIWidgetSwitcher.UIWidgetSwitcher_Ctor = function(self)
  self._tabTypes = {}
  self._indexMapping = {}
  self._bIsAsync = false
end

-- Original source @UIWidgetSwitcher.lua, lines 19-32.
-- First live path: PRIMARY._G[string:UIWidgetSwitcher][string:SetSelfInteractive]
UIWidgetSwitcher.UIWidgetSwitcher_SetSelfInteractive = function(self, isAsync, holder)
  self._bIsAsync = isAsync
  if isAsync then
    assertlog(holder, "UIWidgetSwitcher:SetSelfInteractive holder is nil")
    self.Holder = holder
    
    local function OnCreateSubUIFinished(uiIns)
      local holderUI = uiIns
      UWidgetSwitcher:AddChild(holderUI)
      self._indexMapping[0] = 0
    end
    
    Facade.UIManager:AsyncCreateSubUI(self.Holder, OnCreateSubUIFinished)
  end
end

-- Original source @UIWidgetSwitcher.lua, lines 38-57.
-- First live path: PRIMARY._G[string:UIWidgetSwitcher][string:InitTabs]
UIWidgetSwitcher.UIWidgetSwitcher_InitTabs = function(self, tabClassList, holder)
  self._bIsAsync = true
  if holder then
    self.Holder = holder
  else
    error("holder is nil")
  end

  local function OnCreateSubUIFinished(uiIns)
    local holderUI = uiIns
    self:AddChild(holderUI)
    self._indexMapping[0] = 0
  end

  Facade.UIManager:AsyncCreateSubUI(self.Holder, OnCreateSubUIFinished)
  self._tabTypes = {}
  for k, tabClass in ipairs(tabClassList) do
    table.insert(self._tabTypes, tabClass)
  end
end

-- Original source @UIWidgetSwitcher.lua, lines 60-67.
-- First live path: PRIMARY._G[string:UIWidgetSwitcher][string:GetNumWidgets]
UIWidgetSwitcher.UIWidgetSwitcher_GetNumWidgets = function(self)
  local actualNum = UWidgetSwitcher.GetNumWidgets(self)
  if self._bIsAsync then
    actualNum = actualNum - 1
  end
  return actualNum
end

return UIWidgetSwitcher
