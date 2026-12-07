-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AnnounceLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AnnounceLogic = {}

-- Original source @AnnounceLogic.lua, lines 124-131.
-- First live path: PRIMARY.debug.registry[number:265]
AnnounceLogic.AnnounceLogic = function(dfmNoticeRet)
  local isCN = Module.GCloudSDK.Field:IsCN()
  if isCN then
    AnnounceLogic.OnLoadNoticeData_Internal_CN(dfmNoticeRet)
  else
    AnnounceLogic.OnLoadNoticeData_Internal_INTL(dfmNoticeRet)
  end
end

return AnnounceLogic
