-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GameletModule.GameletModule
-- Debug sources: @ModuleBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameletModule = {}

-- Original source @ModuleBase.lua, lines 166-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:LoadingGame2Frontend]
GameletModule.LoadingGame2Frontend = function(self, gameFlowType)
  if not self._bAutoLoading then
    return
  end
  self:OnLoadingGame2Frontend(gameFlowType)
end

return GameletModule
