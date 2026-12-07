-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.GameletServer
-- Debug sources: @ServerBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameletServer = {}

-- Original source @ServerBase.lua, lines 88-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:FetchServerData]
GameletServer.FetchServerData = function(self)
end

-- Original source @ServerBase.lua, lines 102-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnLoadingLogin2Frontend]
GameletServer.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @ServerBase.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnLoadingGame2Frontend]
GameletServer.OnLoadingGame2Frontend = function(self, gameFlowType)
  self:FetchServerData()
end

return GameletServer
