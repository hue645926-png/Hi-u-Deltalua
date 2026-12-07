-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.Data.GuideDataBase
-- Debug sources: @GuideDataBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDataBase = {}

-- Original source @GuideDataBase.lua, lines 20-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataBase][string:Ctor]
GuideDataBase.Ctor = function(self, guideId, guideCfg)
  self._guideId = guideId
  self._guideCfg = guideCfg
  self._bPause = false
  self._bEnd = false
  self._delayTimer = nil
  self._guideType = guideCfg and guideCfg.GuideType
end

-- Original source @GuideDataBase.lua, lines 32-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.Data.GuideDataBase][string:Destroy]
GuideDataBase.Destroy = function(self)
  self._bEnd = true
  self:ReleaseTimer()
  self:RemoveAllLuaEvent()
end

return GuideDataBase
