-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortPanelHD
-- Debug sources: @SystemSettingPanelSortPanelHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingPanelSortPanelHD = {}

-- Original source @SystemSettingPanelSortPanelHD.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortPanelHD][string:Ctor]
SystemSettingPanelSortPanelHD.Ctor = function(self)
  self.evtOnFocusLost = LuaEvent:NewIns("evtOnFocusLost")
  self:InjectLua()
end

-- Original source @SystemSettingPanelSortPanelHD.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortPanelHD][string:OnHide]
SystemSettingPanelSortPanelHD.OnHide = function(self)
  self:_RemoveOrderListShortCut()
end

-- Original source @SystemSettingPanelSortPanelHD.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortPanelHD][string:_InitOrderListShortCut]
SystemSettingPanelSortPanelHD.InitOrderListShortCut = function(self)
  self._lastInputSummary = Module.CommonBar:TakeBottomBarTempInputSummarySnapshot()
end

-- Original source @SystemSettingPanelSortPanelHD.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortPanelHD][string:_RemoveOrderListShortCut]
SystemSettingPanelSortPanelHD.RemoveOrderListShortCut = function(self)
  if self._lastInputSummary then
    Module.CommonBar:ApplyBottomBarTempInputSummarySnapshot(self._lastInputSummary, true)
    self._lastInputSummary = nil
  end
end

-- Original source @SystemSettingPanelSortPanelHD.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortPanelHD][string:Imp_OnAddedToFocusPath]
SystemSettingPanelSortPanelHD.Imp_OnAddedToFocusPath = function(self, inFocusEvent)
end

-- Original source @SystemSettingPanelSortPanelHD.lua, lines 42-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingPanelSortPanelHD][string:Imp_OnRemovedFromFocusPath]
SystemSettingPanelSortPanelHD.Imp_OnRemovedFromFocusPath = function(self, inFocusEvent)
  self.evtOnFocusLost:Invoke()
end

return SystemSettingPanelSortPanelHD
