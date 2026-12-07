-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.RangeField
-- Debug sources: @RangeField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeField = {}

-- Original source @RangeField.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeField][string:Ctor]
RangeField.Ctor = function(self)
  self._equipPanelHandle = nil
  self._bShowRangeTargetAvatar = false
end

-- Original source @RangeField.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeField][string:SetEquipPanelHandle]
RangeField.SetEquipPanelHandle = function(self, equipPanelHandle)
  self._equipPanelHandle = equipPanelHandle
end

-- Original source @RangeField.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeField][string:GetEquipPanelHandle]
RangeField.GetEquipPanelHandle = function(self)
  return self._equipPanelHandle
end

-- Original source @RangeField.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeField][string:GetShowRangeTargetAvatar]
RangeField.GetShowRangeTargetAvatar = function(self)
  return self._bShowRangeTargetAvatar
end

-- Original source @RangeField.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.RangeField][string:SetShowRangeTargetAvatar]
RangeField.SetShowRangeTargetAvatar = function(self, bShowRangeTargetAvatar)
  self._bShowRangeTargetAvatar = bShowRangeTargetAvatar
end

return RangeField
