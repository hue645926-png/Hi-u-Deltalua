-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreparationModule.PreparationField
-- Debug sources: @PreparationField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreparationField = {}

-- Original source @PreparationField.lua, lines 12-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationField][string:Ctor]
PreparationField.Ctor = function(self)
  self._curCarryToRoomPageIdx = 1
  self._curDSRoomId = 0
end

-- Original source @PreparationField.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationField][string:GetCurDSRoomId]
PreparationField.GetCurDSRoomId = function(self)
  return self._curDSRoomId
end

-- Original source @PreparationField.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationField][string:SetCurDSRoomId]
PreparationField.SetCurDSRoomId = function(self, curDSRoomId)
  self._curDSRoomId = curDSRoomId
end

-- Original source @PreparationField.lua, lines 31-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreparationModule.PreparationField][string:OnDestroyField]
PreparationField.OnDestroyField = function(self)
end

return PreparationField
