-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GamePushLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GamePushLogic = {}

-- Original source @GamePushLogic.lua, lines 62-74.
-- First live path: PRIMARY.debug.registry[number:267]
GamePushLogic.GamePushLogic = function(methodId, retCode, thirdCode, extraJson)
  logerror("GamePushLogic.OnGamePushOptNotify ", methodId, retCode, thirdCode, extraJson)
  if methodId == EMethodId.kMethodIDPushRegister and not string.isempty(extraJson) then
    local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
    local Json = JsonFactory.createJson()
    local extraJsonData = Json.decode(extraJson)
    if extraJsonData then
      _xgTpnsToken = extraJsonData.xgTpnsToken or ""
      logerror("GamePushLogic.OnGamePushOptNotify _xgTpnsToken", _xgTpnsToken)
      logtable(extraJsonData)
    end
  end
end

return GamePushLogic
