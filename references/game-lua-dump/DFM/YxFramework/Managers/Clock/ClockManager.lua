-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Clock.ClockManager
-- Debug sources: @ClockManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ClockManager = {}

-- Original source @ClockManager.lua, lines 16-22.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:Ctor]
ClockManager.Ctor = function(self)
  self.serverTS_AtSync = 0
  self.localTS_AtSync = 0
  self.bHasSyncServerTime = false
  self:RegisterHeartbeatTimer()
  self.localTS_Heartbeat = 0
end

-- Original source @ClockManager.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:Destroy]
ClockManager.Destroy = function(self)
  self:StopHeartbeatTimer()
  self:UnregisterHeartbeatTimer()
end

-- Original source @ClockManager.lua, lines 29-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:OnGameFlowChangeEnter]
ClockManager.OnGameFlowChangeEnter = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    self:StopHeartbeatTimer()
  end
end

-- Original source @ClockManager.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:OnGameFlowChangeLeave]
ClockManager.OnGameFlowChangeLeave = function(self, gameFlowType)
  if gameFlowType == EGameFlowStageType.Game then
    self:StartHeartbeatTimer()
  end
end

-- Original source @ClockManager.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:RegisterHeartbeatTimer]
ClockManager.RegisterHeartbeatTimer = function(self)
  self.heartbeatTimerHandle = Timer:NewIns(1, 0)
  self.heartbeatTimerHandle:AddListener(self.UpdateHeartbeat, self)
end

-- Original source @ClockManager.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:StopHeartbeatTimer]
ClockManager.StopHeartbeatTimer = function(self)
  if self.heartbeatTimerHandle then
    self.heartbeatTimerHandle:Stop()
  end
end

-- Original source @ClockManager.lua, lines 52-60.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:StartHeartbeatTimer]
ClockManager.StartHeartbeatTimer = function(self)
  loginfo("ClockManager StartHeartbeatTimer", self.heartbeatTimerHandle)
  if self.heartbeatTimerHandle then
    self.heartbeatTimerHandle:Start()
  else
    self:RegisterHeartbeatTimer()
    self:StartHeartbeatTimer()
  end
end

-- Original source @ClockManager.lua, lines 62-67.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:UnregisterHeartbeatTimer]
ClockManager.UnregisterHeartbeatTimer = function(self)
  if self.heartbeatTimerHandle then
    self.heartbeatTimerHandle:Release()
    self.heartbeatTimerHandle = nil
  end
end

-- Original source @ClockManager.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:UpdateHeartbeat]
ClockManager.UpdateHeartbeat = function(self)
  self.localTS_Heartbeat = self.localTS_Heartbeat + 1
end

-- Original source @ClockManager.lua, lines 73-82.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:UpdateServerTime]
ClockManager.UpdateServerTime = function(self, timestamp)
  if not self.bHasSyncServerTime then
    self:StartHeartbeatTimer()
  end
  self.bHasSyncServerTime = true
  self.serverTS_AtSync = timestamp
  self.localTS_AtSync = TimeUtil.GetCurrentTime()
  self.localTS_Heartbeat = 0
end

-- Original source @ClockManager.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GetServerTimestamp]
ClockManager.GetServerTimestamp = function(self)
  return math.floor(self.serverTS_AtSync)
end

-- Original source @ClockManager.lua, lines 89-98.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GetLocalTimestamp]
ClockManager.GetLocalTimestamp = function(self)
  local currentTS = TimeUtil.GetCurrentTime()
  local ret = 0
  if self.bHasSyncServerTime then
    ret = self.serverTS_AtSync + (currentTS - self.localTS_AtSync)
  else
    ret = currentTS
  end
  return math.floor(ret)
end

-- Original source @ClockManager.lua, lines 100-106.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GetSafeLocalTimestamp]
ClockManager.GetSafeLocalTimestamp = function(self)
  if self.bHasSyncServerTime then
    return self.serverTS_AtSync + self.localTS_Heartbeat
  else
    return self:GetLocalTimestamp()
  end
end

-- Original source @ClockManager.lua, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GetFormattedServerTime]
ClockManager.GetFormattedServerTime = function(self)
  local timestamp = self:GetServerTimestamp()
  return os.date("%m-%d %H:%M:%S", timestamp)
end

-- Original source @ClockManager.lua, lines 115-118.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GetFormattedServerDate]
ClockManager.GetFormattedServerDate = function(self)
  local timestamp = self:GetServerTimestamp()
  return os.date("%m-%d", timestamp)
end

-- Original source @ClockManager.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GetFormattedLocalTime]
ClockManager.GetFormattedLocalTime = function(self)
  local timestamp = self:GetLocalTimestamp()
  return os.date("%m-%d %H:%M:%S", timestamp)
end

-- Original source @ClockManager.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:GetFormattedClientTime]
ClockManager.GetFormattedClientTime = function(self)
  return os.date("%m-%d %H:%M:%S", os.time())
end

-- Original source @ClockManager.lua, lines 131-137.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Clock.ClockManager][string:AdjustTime]
ClockManager.AdjustTime = function(self, res)
  local latestServerTime = tonumber(res.tip)
  if latestServerTime then
    self:UpdateServerTime(latestServerTime)
    loginfo("Server time adjusted, now is : " .. self:GetFormattedServerTime())
  end
end

return ClockManager
