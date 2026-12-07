-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab
-- Debug sources: @CommonTab.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTab = {}

-- Original source @CommonTab.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:_ClickDisplay].<upvalue:log>
CommonTab.ClickDisplay = function(...)
  print("lyl", "[CommonTab]", ...)
end

-- Original source @CommonTab.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:Init].<upvalue:err>
CommonTab.Init = function(...)
  logerror("lyl", "[CommonTab]", ...)
end

-- Original source @CommonTab.lua, lines 29-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:Ctor]
CommonTab.Ctor = function(self)
  self._bEnabled = true
  self.tabWidget = {
    self.mainTabList
  }
  self.fMainTabCallback = nil
  self.fCallbacks = {
    self.fMainTabCallback
  }
  self.fMainTabSelectedDisplay = nil
  self.fSelectedDisplays = {
    self.fMainTabSelectedDisplay
  }
  self.defaultMainIndex = 1
  self.totalLevelTabNum = 1
  self.currentSelectIndex = {
    self.defaultMainIndex
  }
  self.clickState = EClickState.NotClicked
end

-- Original source @CommonTab.lua, lines 49-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:Destroy]
CommonTab.Destroy = function(self)
  self._bEnabled = false
  self.tabWidget = {}
  self.mainTabList = {}
  self.fMainTabCallback = nil
  self.fCallbacks = {}
  self.caller = nil
end

-- Original source @CommonTab.lua, lines 67-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:Init]
CommonTab.Init__L67_102 = function(self, params)
  if not self._bEnabled then
    return
  end
  log("CommonTab:Init")
  self.totalLevelTabNum = params.totalLevelTabNum
  self.tabWidget = params.tabWidget
  self.fCallbacks = params.tabCallbacks
  self.currentSelectIndex = params.selectIndexes
  self.caller = params.caller
  for i = 1, self.totalLevelTabNum do
    local selectLevelIndex = i
    local selectIndex = self.currentSelectIndex[i]
    local nextIndex = 1
    for _, widget in pairs(self.tabWidget[i]) do
      log("CommonTab tabWidget", i, nextIndex)
      local UButton = import("Button")
      local Button
      if widget:Class() == UIButton then
        Button = widget
      else
        Button = widget:ClassWnd(UButton, UIButton)
      end
      if not widget.Itf_SetClicked then
        err(i, nextIndex, "缺少Itf_SetClicked 需要查一下！")
      else
        widget:Itf_SetClicked(false)
      end
      Button:Event("OnClicked", self.ClickSingleIndex, self, selectLevelIndex, nextIndex)
      nextIndex = nextIndex + 1
    end
  end
  self:ClickIndexes(self.currentSelectIndex)
  return self
end

-- Original source @CommonTab.lua, lines 105-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:ClickIndexes]
CommonTab.ClickIndexes = function(self, selectIndexes)
  if not self._bEnabled then
    return
  end
  log("CommonTab:SetIndexs")
  for levelIndex, index in pairs(selectIndexes) do
    if index then
      local selectLevelIndex = levelIndex
      local selectIndex = index
      self.fCallbacks[selectLevelIndex](self.caller, selectIndex)
      self:_ClickDisplay(levelIndex, selectIndex)
      self.currentSelectIndex[levelIndex] = index
    end
  end
end

-- Original source @CommonTab.lua, lines 122-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:ClickSingleIndex]
CommonTab.ClickSingleIndex = function(self, tabLevelIndex, tabIndex)
  if not self._bEnabled then
    return
  end
  log("CommonTab:ClickSingleIndex")
  self.fCallbacks[tabLevelIndex](self.caller, tabIndex)
  self:_ClickDisplay(tabLevelIndex, tabIndex)
  self.currentSelectIndex[tabLevelIndex] = tabIndex
  if tabLevelIndex < self.totalLevelTabNum then
    local DefaultIndex = 0
    tabLevelIndex = tabLevelIndex + 1
    tabIndex = DefaultIndex
    self:ClickSingleIndex(tabLevelIndex, tabIndex)
  end
end

-- Original source @CommonTab.lua, lines 139-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:_ClickDisplay]
CommonTab.ClickDisplay__L139_191 = function(self, tabLevelIndex, tabIndex)
  if not self._bEnabled then
    return
  end
  log("CommonTab:_ClickDisplay", tabLevelIndex, tabIndex)
  local OriginIndex = self.currentSelectIndex[tabLevelIndex]
  if 0 < OriginIndex and self.clickState ~= EClickState.NotClicked then
    local OriginWidget = self.tabWidget[tabLevelIndex][OriginIndex]
    if OriginIndex == tabIndex and self.clickState == EClickState.ClickedAndShowNameSlot then
      OriginWidget:Itf_SetClicked(true)
      if OriginWidget.ArrowSwitcher then
        OriginWidget.ArrowSwitcher:SetActiveWidgetIndex(2)
      end
      if OriginWidget.NamedSlot_C then
        OriginWidget.NamedSlot_C:SetVisibility(ESlateVisibility.Collapsed)
      end
      if tabLevelIndex == 1 then
        self.clickState = EClickState.ClickedAndNotShowNameSlot
      end
      return
    elseif OriginIndex == tabIndex and self.clickState == EClickState.ClickedAndNotShowNameSlot then
      OriginWidget:Itf_SetClicked(true)
      if OriginWidget.ArrowSwitcher then
        OriginWidget.ArrowSwitcher:SetActiveWidgetIndex(0)
      end
      if OriginWidget.NamedSlot_C then
        OriginWidget.NamedSlot_C:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      end
      if tabLevelIndex == 1 then
        self.clickState = EClickState.ClickedAndShowNameSlot
      end
      return
    else
      OriginWidget:Itf_SetClicked(false)
      if tabLevelIndex == 1 then
        self.clickState = EClickState.ClickedAndNotShowNameSlot
      end
    end
  end
  if tabIndex == 0 then
    return
  end
  local FinalIndex = tabIndex
  local FinalWidget = self.tabWidget[tabLevelIndex][FinalIndex]
  FinalWidget:Itf_SetClicked(true)
  if tabLevelIndex == 1 then
    self.clickState = EClickState.ClickedAndShowNameSlot
  end
end

-- Original source @CommonTab.lua, lines 194-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Dynamic.CommonTab][string:GetCurrentSelectIndex]
CommonTab.GetCurrentSelectIndex = function(self)
  log("CommonTab:GetCurrentSelectIndex")
  return self.currentSelectIndex
end

return CommonTab
