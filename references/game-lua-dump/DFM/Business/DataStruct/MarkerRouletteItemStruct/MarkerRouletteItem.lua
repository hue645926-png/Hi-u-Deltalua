-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.DataStruct.MarkerRouletteItemStruct.MarkerRouletteItem
-- Debug sources: @MarkerRouletteItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MarkerRouletteItem = {}

-- Original source @MarkerRouletteItem.lua, lines 3-5.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.MarkerRouletteItemStruct.MarkerRouletteItem][string:Ctor]
MarkerRouletteItem.Ctor = function(self, data)
  self:InitClientInfo(data)
end

-- Original source @MarkerRouletteItem.lua, lines 7-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.DataStruct.MarkerRouletteItemStruct.MarkerRouletteItem][string:InitClientInfo]
MarkerRouletteItem.InitClientInfo = function(self, data)
  if data == nil then
    return
  end
  self.ID = data.ID
  self.MarkingLocationType = data.MarkingLocationType
  self.SmallMarkerIconPath = data.SmallMarkerIconPath
  self.MarkerIconPath = data.MarkerIconPath
  self.RouletteIconPath = data.RouletteIconPath
  self.MarkerName = data.MarkerName
  self.RouletteInfoText = data.RouletteInfoText
  self.MarkerType = data.MarkerType
  self.IsVisible = data.bIsVisible
  self.Priority = data.Priority
end

return MarkerRouletteItem
