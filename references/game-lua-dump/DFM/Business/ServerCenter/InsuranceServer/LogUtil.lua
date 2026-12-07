-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.InsuranceServer
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InsuranceServer = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.InsuranceServer][string:OnCSInsuranceHasNewBatchNtf].<upvalue:logwarning>
InsuranceServer.OnCSInsuranceHasNewBatchNtf = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return InsuranceServer
