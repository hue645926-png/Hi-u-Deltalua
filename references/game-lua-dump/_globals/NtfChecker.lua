-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @NtfChecker.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NtfChecker = {}

-- Original source @NtfChecker.lua, lines 9-13.
-- First live path: PRIMARY._G[string:NtfChecker][string:Ctor]
NtfChecker.NtfChecker_Ctor = function(self, ntfName, ntfHandleId)
  self.ntfName = ntfName
  self.ntfHandleId = ntfHandleId
  self.maxIdx = 1
end

-- Original source @NtfChecker.lua, lines 15-21.
-- First live path: PRIMARY._G[string:NtfChecker][string:SetMaxIdx]
NtfChecker.NtfChecker_SetMaxIdx = function(self, maxIdx)
  self.maxIdx = maxIdx
  self._completeMap = {}
  for i = 1, maxIdx do
    self._completeMap[i] = false
  end
end

-- Original source @NtfChecker.lua, lines 23-38.
-- First live path: PRIMARY._G[string:NtfChecker][string:PostCheckIsComplete]
NtfChecker.NtfChecker_PostCheckIsComplete = function(self, curIdx)
  self._completeMap[curIdx] = true
  local bComplete = true
  for k, v in pairs(self._completeMap) do
    if not v then
      bComplete = false
      logwarning("[ ReqNtfCompleteWrapper ]------------------------------NtfChecker 当前Ntf未更新完全 RemoveNtfListenerByHandleId", self.ntfName, self.ntfHandleId)
      break
    end
  end
  if bComplete then
    Facade.ProtoManager:RemoveNtfListenerByHandleId(self.ntfName, self.ntfHandleId)
    loginfo("[ ReqNtfCompleteWrapper ]------------------------------NtfChecker 当前Ntf已经全部拉新 RemoveNtfListenerByHandleId", self.ntfName, self.ntfHandleId)
  end
  return bComplete
end

-- Original source @NtfChecker.lua, lines 40-46.
-- First live path: PRIMARY._G[string:NtfChecker][string:Reset]
NtfChecker.NtfChecker_Reset = function(self)
  self.maxIdx = 1
  self._completeMap = {}
  for i = 1, self.maxIdx do
    self._completeMap[i] = false
  end
end

-- Original source @NtfChecker.lua, lines 48-50.
-- First live path: PRIMARY._G[string:NtfChecker][string:Destroy]
NtfChecker.NtfChecker_Destroy = function(self)
  self:Reset()
end

return NtfChecker
