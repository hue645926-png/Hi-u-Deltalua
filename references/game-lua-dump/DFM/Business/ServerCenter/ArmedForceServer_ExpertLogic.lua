-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ArmedForceServer_ExpertLogic
-- Debug sources: @ArmedForceServer_ExpertLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ArmedForceServer_ExpertLogic = {}

-- Original source @ArmedForceServer_ExpertLogic.lua, lines 17-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ArmedForceServer_ExpertLogic][string:Ctor]
ArmedForceServer_ExpertLogic.Ctor = function(self)
  self._curSOLUsedExpertId = 0
  self._curMPUsedExpertId = 0
  self._curMPTempExpertId = 0
  self.skillDataTable = Facade.TableManager:GetTable("SkillInfoData")
  self._mapModeSkillId2Info = {}
  self.mapMode2ExpertHeroInfo = {}
end

return ArmedForceServer_ExpertLogic
