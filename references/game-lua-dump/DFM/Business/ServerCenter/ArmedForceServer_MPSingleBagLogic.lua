-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmedForceServer_MPSingleBagLogic
-- Debug sources: @ArmedForceServer_MPSingleBagLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceServer_MPSingleBagLogic = {}

-- Original source @ArmedForceServer_MPSingleBagLogic.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer_MPSingleBagLogic][string:Ctor]
ArmedForceServer_MPSingleBagLogic.Ctor = function(self)
  self._cachedMpBagId = nil
  self._mapMPBagId2Props = {}
  self._mapMPArmdId2DefaultPageIdx = {}
  self._mapMPExpertId2DefaultPageIdx = {}
end

return ArmedForceServer_MPSingleBagLogic
