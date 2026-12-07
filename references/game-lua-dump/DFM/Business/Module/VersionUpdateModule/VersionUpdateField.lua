-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VersionUpdateModule.VersionUpdateField
-- Debug sources: @VersionUpdateField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VersionUpdateField = {}

-- Original source @VersionUpdateField.lua, lines 13-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:Ctor]
VersionUpdateField.Ctor = function(self)
  self._updateStep = nil
  self._updateState = nil
  self._curSize = 0
  self._totalSize = 0
  self._lastSize = 0
  self._lastTime = 0
  self._dolphinStage = nil
  self._downloadPercent = 0
  self._downloadSpeed = 0
  self._remainTime = 0
  self.bNeedUpdateProgressDesc = false
end

-- Original source @VersionUpdateField.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:_Reset]
VersionUpdateField.Reset = function(self)
  self:_ResetSpeedCounter()
  self._updateStep = nil
  self._updateState = nil
  self._dolphinStage = nil
  self.bNeedUpdateProgressDesc = false
end

-- Original source @VersionUpdateField.lua, lines 38-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:_ResetSpeedCounter]
VersionUpdateField.ResetSpeedCounter = function(self)
  self._curSize = 0
  self._totalSize = 0
  self._lastSize = 0
  self._lastTime = 0
  self._downloadPercent = 0
  self._downloadSpeed = 0
  self._remainTime = 0
end

-- Original source @VersionUpdateField.lua, lines 48-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:SetUpdateStep]
VersionUpdateField.SetUpdateStep = function(self, step)
  self:_Reset()
  self._updateStep = step
  self.bNeedUpdateProgressDesc = true
end

-- Original source @VersionUpdateField.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:GetUpdateStep]
VersionUpdateField.GetUpdateStep = function(self)
  return self._updateStep
end

-- Original source @VersionUpdateField.lua, lines 58-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:SetUpdateState]
VersionUpdateField.SetUpdateState = function(self, state)
  self._updateState = state
end

-- Original source @VersionUpdateField.lua, lines 62-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:UpdateProgress]
VersionUpdateField.UpdateProgress = function(self, stage, totalSize, curSize)
  if self._dolphinStage ~= stage then
    self.bNeedUpdateProgressDesc = true
    self:_ResetSpeedCounter()
  end
  self._dolphinStage = stage
  self._totalSize = totalSize or 0
  self._curSize = curSize or 0
  if self._totalSize > 0 then
    self._downloadPercent = self._curSize / self._totalSize
  end
  local curTime = TimeUtil.GetCurrentTime()
  if 0 < self._lastTime then
    local interval = curTime - self._lastTime
    loginfo("VersionUpdateField:UpdateProgress-->", "interval:", interval)
    if interval > SPEED_COUNT_INTERVAL then
      local sizeDelta = self._curSize - self._lastSize
      if 0 < interval then
        self._downloadSpeed = sizeDelta / interval
        if 0 > self._downloadSpeed then
          self._downloadSpeed = 0
        end
        loginfo("VersionUpdateField:UpdateProgress-->", " sizeDelta:", sizeDelta, " interval:", interval, " _downloadSpeed:", self._downloadSpeed)
      end
      self._lastTime = curTime
      self._lastSize = self._curSize
    end
  else
    self._lastTime = curTime
    self._lastSize = self._curSize
  end
  loginfo("VersionUpdateField:UpdateProgress-->", " curTime:", curTime, " lastTime:", self._lastTime)
  if 0 < self._downloadSpeed then
    local remainSize = self._totalSize - self._curSize
    self._remainTime = remainSize / self._downloadSpeed
  end
end

-- Original source @VersionUpdateField.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:GetDownloadPercent]
VersionUpdateField.GetDownloadPercent = function(self)
  return self._downloadPercent
end

-- Original source @VersionUpdateField.lua, lines 105-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:GetDownloadPercentStr]
VersionUpdateField.GetDownloadPercentStr = function(self)
  local percent = "0"
  if self._downloadPercent <= 0 then
    percent = "0"
  elseif self._downloadPercent >= 1 then
    percent = "100"
  else
    percent = string.format("%.1f", self._downloadPercent * 100)
  end
  return percent .. "%"
end

-- Original source @VersionUpdateField.lua, lines 118-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:GetDownloadProgressInfo]
VersionUpdateField.GetDownloadProgressInfo = function(self)
  if self._curSize < 102.4 and 102.4 > self._totalSize then
    return ""
  end
  local locText = Module.VersionUpdate.Config.Loc.UpdateProgressInfo
  local param = {
    countNum = self:GetSizeStr(self._curSize),
    maxNum = self:GetSizeStr(self._totalSize)
  }
  local sizeStr = StringUtil.Key2StrFormat(Module.VersionUpdate.Config.Loc.NumFormat, param)
  local time = math.floor(self._remainTime)
  local remainTimeStr = tostring(time)
  if 3600 <= time then
    remainTimeStr = TimeUtil.GetSecondsFormatHHMMSSString(time)
  else
    remainTimeStr = TimeUtil.GetSecondsFormatMMSSStr(time)
  end
  local speedSizeStr = self:GetSizeStr(self._downloadSpeed)
  return string.format(locText, sizeStr, remainTimeStr, speedSizeStr)
end

-- Original source @VersionUpdateField.lua, lines 145-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:GetSizeStr]
VersionUpdateField.GetSizeStr = function(self, size)
  local str = ""
  if 1048576 <= size then
    str = string.format("%.1f", size / 1048576)
    str = str .. Module.VersionUpdate.Config.Loc.UpdateSizeMB
  else
    str = string.format("%.1f", size / 1024)
    str = str .. Module.VersionUpdate.Config.Loc.UpdateSizeKB
  end
  return str
end

-- Original source @VersionUpdateField.lua, lines 157-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:GetProgressDesc]
VersionUpdateField.GetProgressDesc = function(self)
  local locText = ""
  if self._dolphinStage then
    locText = Module.VersionUpdate.Config.Loc.UpdateProgressStageDesc[self._dolphinStage] or ""
  else
    locText = Module.VersionUpdate.Config.Loc.UpdateProgressStepDesc[self._updateStep] or ""
  end
  if Module.VersionUpdate:IsDebugMode() then
    locText = locText .. string.format(Module.VersionUpdate.Config.Loc.UpdateProgressDesc, tostring(self._updateStep), tostring(self._updateState), tostring(self._dolphinStage))
  end
  return locText
end

-- Original source @VersionUpdateField.lua, lines 181-182.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:OnDestroyField]
VersionUpdateField.OnDestroyField = function(self)
end

-- Original source @VersionUpdateField.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:CheckNeedUpdateProgressDesc]
VersionUpdateField.CheckNeedUpdateProgressDesc = function(self)
  return self.bNeedUpdateProgressDesc
end

-- Original source @VersionUpdateField.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VersionUpdateModule.VersionUpdateField][string:FinishUpdateProgressDesc]
VersionUpdateField.FinishUpdateProgressDesc = function(self)
  self.bNeedUpdateProgressDesc = false
end

return VersionUpdateField
