-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SdkUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SdkUtil = {}

-- Original source @SdkUtil.lua, lines 5-10.
-- First live path: PRIMARY._G[string:SdkUtil][string:LogError].<upvalue:log>
SdkUtil.SdkUtil_LogError = function(...)
  if isvalid(UGameSDKManager) then
    local str = LogUtil.CatStrForLog(...)
    UGameSDKManager:Log(str)
  end
end

-- Original source @SdkUtil.lua, lines 12-14.
-- First live path: PRIMARY._G[string:SdkUtil][string:LogInfo]
SdkUtil.SdkUtil_LogInfo = function(...)
  log("lua loginfo:", ...)
end

-- Original source @SdkUtil.lua, lines 16-18.
-- First live path: PRIMARY._G[string:SdkUtil][string:LogWarning]
SdkUtil.SdkUtil_LogWarning = function(...)
  log("lua logwarning:", ...)
end

-- Original source @SdkUtil.lua, lines 20-22.
-- First live path: PRIMARY._G[string:SdkUtil][string:LogError]
SdkUtil.SdkUtil_LogError__L20_22 = function(...)
  log("lua logerror:", ...)
end

return SdkUtil
