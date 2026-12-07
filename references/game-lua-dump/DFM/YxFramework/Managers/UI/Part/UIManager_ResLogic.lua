-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Part.UIManager_ResLogic
-- Debug sources: @UIManager_ResLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_ResLogic = {}

-- Original source @UIManager_ResLogic.lua, lines 49-74.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Part.UIManager_ResLogic][string:Ctor]
UIManager_ResLogic.Ctor = function(self)
  local bWeakRef = false
  self.stubPermanentUIRes = ResStub:NewIns("stubPermanentUIRes", bWeakRef)
  self.stubLoadingUIRes = ResStub:NewIns("stubLoadingUIRes", bWeakRef)
  self.stubRuntimeUIRes = ResStub:NewIns("stubRuntimeUIRes", bWeakRef)
  self.stubRuntimeSubUIRes = ResStub:NewIns("stubRuntimeSubUIRes", bWeakRef)
  self.stubDynamicSubUIRes = ResStub:NewIns("stubDynamicSubUIRes", bWeakRef)
  self.stubUIImageRes = ResStub:NewIns("stubUIImageRes")
  local bResponsibleWeakRef = true
  self.stubResponsibleSubUIRes = ResStub:NewIns("stubResponsibleSubUIRes", bResponsibleWeakRef)
  self._mapUIId2DynamicSubUIIdList = {}
  self._is_enable_lua_preload_uis = true
end

return UIManager_ResLogic
