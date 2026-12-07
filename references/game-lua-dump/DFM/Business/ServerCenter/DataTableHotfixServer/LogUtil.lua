-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.DataTableHotfixServer
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DataTableHotfixServer = {}

-- Original source @LogUtil.lua, lines 393-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.DataTableHotfixServer][string:OnLoadingLogin2Frontend].<upvalue:logwarning>
DataTableHotfixServer.OnLoadingLogin2Frontend = function(...)
  if checkLogOutputLevel(category, ELogLevel.Warning) then
    _LogByCategoryAndLevel(ELogLevel.Warning, category, ...)
  end
end

return DataTableHotfixServer
