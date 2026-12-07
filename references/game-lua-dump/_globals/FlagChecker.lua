-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @FlagChecker.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FlagChecker = {}

-- Original source @FlagChecker.lua, lines 9-11.
-- First live path: PRIMARY._G[string:FlagChecker][string:Ctor]
FlagChecker.FlagChecker_Ctor = function(self, reqLoopName)
  self._reqLoopName = reqLoopName
end

-- Original source @FlagChecker.lua, lines 13-21.
-- First live path: PRIMARY._G[string:FlagChecker][string:PostCheckIsComplete]
FlagChecker.FlagChecker_PostCheckIsComplete = function(self, resData)
  local bEndFlag = resData.end_flag
  if bEndFlag then
    loginfo("[ ReqLoopCompleteWrapper ]------------------------------FlagChecker 当前ReqLoop已经全部拉新 ", self._reqLoopName)
  else
    logwarning("[ ReqLoopCompleteWrapper ]------------------------------FlagChecker 当前ReqLoop未更新完全 ", self._reqLoopName)
  end
  return bEndFlag
end

-- Original source @FlagChecker.lua, lines 23-24.
-- First live path: PRIMARY._G[string:FlagChecker][string:Reset]
FlagChecker.FlagChecker_Reset = function(self)
end

-- Original source @FlagChecker.lua, lines 26-28.
-- First live path: PRIMARY._G[string:FlagChecker][string:Destroy]
FlagChecker.FlagChecker_Destroy = function(self)
  self:Reset()
end

return FlagChecker
