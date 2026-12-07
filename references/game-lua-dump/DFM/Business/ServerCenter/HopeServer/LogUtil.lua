-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.HopeServer
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HopeServer = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.HopeServer][string:OnCSHopeExecInstructionNtf].<upvalue:loginfo>
HopeServer.OnCSHopeExecInstructionNtf = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return HopeServer
