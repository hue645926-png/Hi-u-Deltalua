-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemField
-- Debug sources: @SOLHealthSystemField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthSystemField = {}

-- Original source @SOLHealthSystemField.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemField][string:Ctor]
SOLHealthSystemField.Ctor = function(self)
  self:ClearState()
end

-- Original source @SOLHealthSystemField.lua, lines 14-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemField][string:ClearState]
SOLHealthSystemField.ClearState = function(self)
  self.curWantUseItem = nil
  self.useItemMgr = nil
  self.character = nil
  self.curWantUsePart = 0
  self.usableParts = {}
  self.bWaitChoicePart = false
  self.healthComponent = nil
  self.equipCom = nil
  self.cahceBreastPlate = {ItemId = 0}
  self.cahceHelmetInfo = {ItemId = 0}
  self.MedItemsMap = {}
  self._bMedItemsDirty = true
  self.wtSOLHealthMainView = nil
  self.hoverItemType = nil
end

-- Original source @SOLHealthSystemField.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemField][string:GetMedItemsMap]
SOLHealthSystemField.GetMedItemsMap = function(self)
  return self.MedItemsMap
end

return SOLHealthSystemField
