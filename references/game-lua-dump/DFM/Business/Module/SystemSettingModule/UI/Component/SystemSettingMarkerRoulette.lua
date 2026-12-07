-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette
-- Debug sources: @SystemSettingMarkerRoulette.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingMarkerRoulette = {}

-- Original source @SystemSettingMarkerRoulette.lua, lines 13-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette][string:Ctor]
SystemSettingMarkerRoulette.Ctor = function(self)
  self._wtTacticWarpBox = self:Wnd("WrapBox_1", UIWidgetBase)
  self._wtMemberWarpBox = self:Wnd("WrapBox", UIWidgetBase)
  self._wtMarkRoulette = self:Wnd("WBP_MarkRoulette_sol", UIWidgetBase)
  self._markingItems = {}
  self._itemUIs = {}
end

-- Original source @SystemSettingMarkerRoulette.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette][string:OnOpen]
SystemSettingMarkerRoulette.OnOpen = function(self)
  self:SetItems()
  self:RefreshWrapBox()
  self:BindEvent()
end

-- Original source @SystemSettingMarkerRoulette.lua, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette][string:OnClose]
SystemSettingMarkerRoulette.OnClose = function(self)
  self._markingItems = {}
  self._itemUIs = {}
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingMarkerRoulette.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette][string:BindEvent]
SystemSettingMarkerRoulette.BindEvent = function(self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtOnMarkRoletteChanged, self.RefreshWrapBox, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtOnMarkRoletteNumChanged, self.RefreshWrapBox, self)
end

-- Original source @SystemSettingMarkerRoulette.lua, lines 41-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette][string:RefreshWrapBox]
SystemSettingMarkerRoulette.RefreshWrapBox = function(self)
  self._playerRoletteTypes = Module.SystemSetting:GetMarkingItems()
  for i, Item in ipairs(self._markingItems) do
    local bSelected, selectedIndex = self:CheckSelected(Item.MarkingLocationType)
    local uIns = getfromweak(self._itemUIs[i])
    if uIns then
      if uIns.UpdateSelected then
        uIns:UpdateSelected(bSelected, selectedIndex)
      else
        uIns:Init(Item, bSelected, selectedIndex)
      end
    else
      self._itemUIs[i] = self:CreateSubUI(Item, bSelected, selectedIndex)
    end
  end
end

-- Original source @SystemSettingMarkerRoulette.lua, lines 59-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette][string:CreateSubUI]
SystemSettingMarkerRoulette.CreateSubUI = function(self, markerRouletteItem, bSelected, selectedIndex)
  local parentUI = self._wtTacticWarpBox
  if markerRouletteItem.MarkerType == EMarkerType.TeamMember then
    parentUI = self._wtMemberWarpBox
  end
  local weakIns
  if IsHD() then
    weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingMarkerRouletteItem, parentUI)
  else
    weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingMarkerRouletteItemMobile, parentUI)
  end
  local uIns = getfromweak(weakIns)
  if uIns then
    uIns:Init(markerRouletteItem, bSelected, selectedIndex)
  end
  return weakIns
end

-- Original source @SystemSettingMarkerRoulette.lua, lines 77-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette][string:CheckSelected]
SystemSettingMarkerRoulette.CheckSelected = function(self, markingLocationType)
  for index, value in pairs(self._playerRoletteTypes) do
    if value == markingLocationType then
      return true, index
    end
  end
  return false, -1
end

-- Original source @SystemSettingMarkerRoulette.lua, lines 87-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.SystemSettingMarkerRoulette][string:SetItems]
SystemSettingMarkerRoulette.SetItems = function(self)
  for _, MarkerItem in pairs(MarkingLocationTypeDataTable) do
    local markerRouletteItem = MarkerRouletteItem:New(MarkerItem)
    if markerRouletteItem.IsVisible then
      table.insert(self._markingItems, markerRouletteItem)
    end
  end
  table.sort(self._markingItems, function(a, b)
    return a.Priority < b.Priority
  end)
end

return SystemSettingMarkerRoulette
