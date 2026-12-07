-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.PVEEntryServer
-- Debug sources: @LogUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PVEEntryServer = {}

-- Original source @LogUtil.lua, lines 388-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.PVEEntryServer][string:ParseMissionDescriptions].<upvalue:loginfo>
PVEEntryServer.ParseMissionDescriptions = function(...)
  if checkLogOutputLevel(category, ELogLevel.Display) then
    _LogByCategoryAndLevel(ELogLevel.Log, category, ...)
  end
end

return PVEEntryServer
