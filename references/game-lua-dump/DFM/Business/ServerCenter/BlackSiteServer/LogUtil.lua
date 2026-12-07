-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.BlackSiteServer
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BlackSiteServer = {}

-- Original source @LogUtil.lua, lines 398-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.BlackSiteServer][string:GetDeviceUpgradeDataRow].<upvalue:logerror>
BlackSiteServer.GetDeviceUpgradeDataRow = function(...)
  if checkLogOutputLevel(category, ELogLevel.Error) then
    _LogByCategoryAndLevel(ELogLevel.Error, category, ...)
  end
end

return BlackSiteServer
