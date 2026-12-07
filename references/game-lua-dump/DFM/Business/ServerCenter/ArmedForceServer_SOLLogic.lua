-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmedForceServer_SOLLogic
-- Debug sources: @ArmedForceServer_SOLLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceServer_SOLLogic = {}

-- Original source @ArmedForceServer_SOLLogic.lua, lines 16-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer_SOLLogic][string:Ctor]
ArmedForceServer_SOLLogic.Ctor = function(self)
  self._mapPos2EquipmentList = {}
  self._styleRecord = nil
  self._outfitCheckItems = nil
  self._mapSlotType2outfitValues = {}
  self._loadLastEquipment = {}
  self._curRentalInfo = {
    curRentalPlan = nil,
    rentalDatas = {},
    nextRefreshTime = 9999999
  }
  self._bRentalStatus = false
  self._armorPrefs = nil
end

return ArmedForceServer_SOLLogic
