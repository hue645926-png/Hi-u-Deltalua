-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.GameletServer
-- Debug sources: @GameletServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameletServer = {}

-- Original source @GameletServer.lua, lines 10-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:Ctor]
GameletServer.Ctor = function(self)
  self._tRedMap = {}
  self._tTaskFinishMap = {}
  self._activeAppTable = {}
  self._tAppDownloadInfo = {}
end

-- Original source @GameletServer.lua, lines 36-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnDestroyServer]
GameletServer.OnDestroyServer = function(self)
end

-- Original source @GameletServer.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:AddAppIDRedDot]
GameletServer.AddAppIDRedDot = function(self, AppID)
  self._tRedMap[AppID] = true
end

-- Original source @GameletServer.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:DelAppIDRedDot]
GameletServer.DelAppIDRedDot = function(self, AppID)
  self._tRedMap[AppID] = nil
end

-- Original source @GameletServer.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:IsAppIDRedDot]
GameletServer.IsAppIDRedDot = function(self, AppID)
  return self._tRedMap[AppID] ~= nil
end

-- Original source @GameletServer.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:AddAppIDTaskFinish]
GameletServer.AddAppIDTaskFinish = function(self, AppID)
  self._tTaskFinishMap[AppID] = true
end

-- Original source @GameletServer.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:DelAppIDTaskFinish]
GameletServer.DelAppIDTaskFinish = function(self, AppID)
  self._tTaskFinishMap[AppID] = nil
end

-- Original source @GameletServer.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:IsAppIDTaskFinish]
GameletServer.IsAppIDTaskFinish = function(self, AppID)
  return self._tTaskFinishMap[AppID] ~= nil
end

-- Original source @GameletServer.lua, lines 63-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:AddActiveApp]
GameletServer.AddActiveApp = function(self, sAppID, appInfo)
  self._activeAppTable[sAppID] = appInfo
end

-- Original source @GameletServer.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:RemoveActiveApp]
GameletServer.RemoveActiveApp = function(self, sAppID)
  self._activeAppTable[sAppID] = nil
end

-- Original source @GameletServer.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:GetActiveApp]
GameletServer.GetActiveApp = function(self, sAppID)
  return self._activeAppTable[sAppID]
end

-- Original source @GameletServer.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:GetActiveAppList]
GameletServer.GetActiveAppList = function(self)
  return self._activeAppTable
end

-- Original source @GameletServer.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:ClearActiveAppList]
GameletServer.ClearActiveAppList = function(self)
  self._activeAppTable = {}
end

-- Original source @GameletServer.lua, lines 103-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:_GetOrCreateAppDownloadInfo]
GameletServer.GetOrCreateAppDownloadInfo = function(self, appId)
  local info = self._tAppDownloadInfo[appId]
  if not info then
    info = {
      appId = appId,
      appStatus = GameletServer.EAppStatus.Pending,
      resources = {}
    }
    self._tAppDownloadInfo[appId] = info
  end
  return info
end

-- Original source @GameletServer.lua, lines 118-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:UpdateAppDownloadList]
GameletServer.UpdateAppDownloadList = function(self, appList)
  if type(appList) ~= "table" then
    return
  end
  for _, app in ipairs(appList) do
    if app and app.appId then
      local info = self:_GetOrCreateAppDownloadInfo(app.appId)
      if type(app.resources) == "table" then
        for _, res in ipairs(app.resources) do
          if res and res.resName then
            local existed = info.resources[res.resName]
            if existed then
              existed.resSize = res.resSize or existed.resSize or 0
              if existed.status == GameletServer.EResStatus.Success then
                existed.downloadedSize = existed.resSize
              end
            else
              info.resources[res.resName] = {
                resName = res.resName,
                resSize = res.resSize or 0,
                downloadedSize = 0,
                status = GameletServer.EResStatus.Pending,
                errCode = nil
              }
            end
          end
        end
      end
    end
  end
end

-- Original source @GameletServer.lua, lines 153-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnAppStartDownload]
GameletServer.OnAppStartDownload = function(self, appId)
  if not appId then
    return
  end
  local info = self:_GetOrCreateAppDownloadInfo(appId)
  if info.appStatus ~= GameletServer.EAppStatus.Complete then
    info.appStatus = GameletServer.EAppStatus.Downloading
  end
end

-- Original source @GameletServer.lua, lines 162-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnAppDownloadComplete]
GameletServer.OnAppDownloadComplete = function(self, appId)
  if not appId then
    return
  end
  local info = self:_GetOrCreateAppDownloadInfo(appId)
  info.appStatus = GameletServer.EAppStatus.Complete
end

-- Original source @GameletServer.lua, lines 169-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnResStartDownload]
GameletServer.OnResStartDownload = function(self, appId, resName)
  if not appId or not resName then
    return
  end
  local info = self:_GetOrCreateAppDownloadInfo(appId)
  local res = info.resources[resName]
  if not res then
    res = {
      resName = resName,
      resSize = 0,
      downloadedSize = 0,
      status = GameletServer.EResStatus.Pending,
      errCode = nil
    }
    info.resources[resName] = res
  end
  if res.status ~= GameletServer.EResStatus.Success then
    res.status = GameletServer.EResStatus.Downloading
    res.errCode = nil
  end
end

-- Original source @GameletServer.lua, lines 191-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnResDownloadSuccess]
GameletServer.OnResDownloadSuccess = function(self, appId, resName)
  if not appId or not resName then
    return
  end
  local info = self:_GetOrCreateAppDownloadInfo(appId)
  local res = info.resources[resName]
  if not res then
    res = {
      resName = resName,
      resSize = 0,
      downloadedSize = 0,
      status = GameletServer.EResStatus.Pending,
      errCode = nil
    }
    info.resources[resName] = res
  end
  res.status = GameletServer.EResStatus.Success
  res.downloadedSize = res.resSize or 0
  res.errCode = nil
end

-- Original source @GameletServer.lua, lines 211-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnResDownloadFailed]
GameletServer.OnResDownloadFailed = function(self, appId, resName, errCode)
  if not appId or not resName then
    return
  end
  local info = self:_GetOrCreateAppDownloadInfo(appId)
  local res = info.resources[resName]
  if not res then
    res = {
      resName = resName,
      resSize = 0,
      downloadedSize = 0,
      status = GameletServer.EResStatus.Pending,
      errCode = nil
    }
    info.resources[resName] = res
  end
  res.status = GameletServer.EResStatus.Failed
  res.errCode = errCode
end

-- Original source @GameletServer.lua, lines 231-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:OnResDownloadProgress]
GameletServer.OnResDownloadProgress = function(self, appId, resName, loadedBytes, totalBytes)
  if not appId or not resName then
    return
  end
  local info = self:_GetOrCreateAppDownloadInfo(appId)
  local res = info.resources[resName]
  if not res then
    res = {
      resName = resName,
      resSize = 0,
      downloadedSize = 0,
      status = GameletServer.EResStatus.Pending,
      errCode = nil
    }
    info.resources[resName] = res
  end
  if res.status ~= GameletServer.EResStatus.Success then
    res.downloadedSize = loadedBytes or res.downloadedSize or 0
  end
  if totalBytes and 0 < totalBytes then
    res.resSize = totalBytes
  end
  if res.status == GameletServer.EResStatus.Pending then
    res.status = GameletServer.EResStatus.Downloading
  end
end

-- Original source @GameletServer.lua, lines 263-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:GetAppDownloadInfo]
GameletServer.GetAppDownloadInfo = function(self, appId)
  return self._tAppDownloadInfo[appId]
end

-- Original source @GameletServer.lua, lines 268-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:GetAllAppDownloadInfo]
GameletServer.GetAllAppDownloadInfo = function(self)
  return self._tAppDownloadInfo
end

-- Original source @GameletServer.lua, lines 274-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:GetAppResourceSummary]
GameletServer.GetAppResourceSummary = function(self, appId)
  local info = self._tAppDownloadInfo[appId]
  if not info then
    return 0, 0, false, true
  end
  local downloaded = 0
  local total = 0
  local hasFailed = false
  local allSuccess = true
  local hasAnyRes = false
  for _, res in pairs(info.resources) do
    hasAnyRes = true
    local size = res.resSize or 0
    total = total + size
    downloaded = downloaded + (res.downloadedSize or 0)
    if res.status == GameletServer.EResStatus.Failed then
      hasFailed = true
      allSuccess = false
    elseif res.status ~= GameletServer.EResStatus.Success then
      allSuccess = false
    end
  end
  if not hasAnyRes then
    allSuccess = true
  end
  return downloaded, total, hasFailed, allSuccess
end

-- Original source @GameletServer.lua, lines 302-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.GameletServer][string:IsAppDownloadComplete]
GameletServer.IsAppDownloadComplete = function(self, appId)
  local info = self._tAppDownloadInfo[appId]
  if not info then
    return false
  end
  return info.appStatus == GameletServer.EAppStatus.Complete
end

return GameletServer
