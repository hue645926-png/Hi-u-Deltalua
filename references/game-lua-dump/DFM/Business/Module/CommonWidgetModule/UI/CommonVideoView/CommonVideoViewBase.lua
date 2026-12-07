-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase
-- Debug sources: @CommonVideoViewBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonVideoViewBase = {}

-- Original source @CommonVideoViewBase.lua, lines 13-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:Ctor]
CommonVideoViewBase.Ctor = function(self)
  self._cachedRowName = ""
  self._videoUrl = ""
  self._videoTexPath = ""
  self._videoTexUrl = ""
  self._isDownloading = false
  self._audioName = ""
  self._bOnlySkipPlayStop = false
  Module.LitePackage.Config.evtDownloadManagerNtfModuleCheckResult:AddListener(self.ResDownloadNtfModuleCheckResult, self)
  Module.SystemSetting.Config.Event.evtSettingVolumeChanged:AddListener(self.OnSystemSettingVolumeChanged, self)
end

-- Original source @CommonVideoViewBase.lua, lines 40-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:OnClose]
CommonVideoViewBase.OnClose = function(self)
  Module.LitePackage.Config.evtDownloadManagerNtfModuleCheckResult:RemoveListener(self.ResDownloadNtfModuleCheckResult, self)
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadProgress:RemoveListener(self.ResDownloadSizeUpdate, self)
  Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:RemoveListener(self.ResDownloadResultCallback, self)
  Module.SystemSetting.Config.Event.evtSettingVolumeChanged:RemoveListener(self.OnSystemSettingVolumeChanged, self)
end

-- Original source @CommonVideoViewBase.lua, lines 53-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:OnMediaResDownloadBegin]
CommonVideoViewBase.OnMediaResDownloadBegin = function(self, nowSize, totalSize)
end

-- Original source @CommonVideoViewBase.lua, lines 61-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:OnMediaResDownloadEnd]
CommonVideoViewBase.OnMediaResDownloadEnd = function(self, bIsSuccess)
end

-- Original source @CommonVideoViewBase.lua, lines 65-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:OnSystemSettingVolumeChanged]
CommonVideoViewBase.OnSystemSettingVolumeChanged = function(self)
end

-- Original source @CommonVideoViewBase.lua, lines 76-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:_CheckDataValid]
CommonVideoViewBase.CheckDataValid = function(self, videoConfigData)
  local curConfigData = videoConfigData.MediaResList:Get(0)
  if not curConfigData then
    logerror("[CommonVideoViewBase][_CheckDataValid]", "Get Config Data Failed!")
    return false
  end
  if curConfigData.MediaUrl == "" then
    logwarning("[CommonVideoViewBase][_CheckDataValid]", "Target Default Video Url Is Empty!")
  end
  logwarning("[CommonVideoViewBase][_CheckDataValid]", self._cachedRowName, " url:", curConfigData.MediaUrl, curConfigData.MediaUrl_HD, curConfigData.MediaUrl_Console)
  self._videoUrl = curConfigData.MediaUrl
  if IsHD() and curConfigData.MediaUrl_HD ~= "" then
    self._videoUrl = curConfigData.MediaUrl_HD
  end
  if IsConsole() and curConfigData.MediaUrl_Console ~= "" then
    self._videoUrl = curConfigData.MediaUrl_Console
  end
  if self._videoUrl == "" then
    logerror("[CommonVideoViewBase][_CheckDataValid]", "Vedio Url Is Empty!", self._cachedRowName)
    return false
  end
  self._audioName = curConfigData.AudioAssetKey
  if self._audioName == "" then
    logwarning("[CommonVideoViewBase][_CheckDataValid]", "Audio do not have config!", self._videoUrl)
  end
  self._bOnlySkipPlayStop = videoConfigData.bOnlySkipPlayStop
  self._videoTexUrl = curConfigData.MediaTexUrl
  if self._videoTexUrl == "" then
    logwarning("[CommonVideoViewBase][_CheckDataValid]", "Video Texture Url Is Empty!", self._videoUrl)
  end
  self._videoTexPath = FLuaHelper.SoftObjectPtrToString(curConfigData.MediaTexRes)
  if self._videoTexPath == "" then
    logwarning("[CommonVideoViewBase][_CheckDataValid]", "Video Texture Path Is Empty!", self._videoUrl)
  end
  return true
end

-- Original source @CommonVideoViewBase.lua, lines 130-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:_CheckPufferResDownload]
CommonVideoViewBase.CheckPufferResDownload = function(self)
  if not LiteDownloadManager:IsSupportLitePackage() then
    return
  end
  logwarning("[CommonVideoViewBase][_CheckPufferResDownload] Start Async check module download:", self._cachedRowName)
  LiteDownloadManager:CheckModuleAsync(self._cachedRowName)
end

-- Original source @CommonVideoViewBase.lua, lines 146-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:ResDownloadNtfModuleCheckResult]
CommonVideoViewBase.ResDownloadNtfModuleCheckResult = function(self, moduleName, bDownloaded, nowSize, totalSize, errCode)
  if moduleName ~= self._cachedRowName then
    return
  end
  logerror("CommonVideoViewBase:ResDownloadNtfModuleCheckResult", moduleName, bDownloaded, nowSize, totalSize, errCode)
  if 99 <= errCode or totalSize == 0 then
    logerror("[CommonVideoViewBase][ResDownloadNtfModuleCheckResult]", "Download Media Res Failed! Errocode:", errCode, "rowname:", self._cachedRowName)
    self:OnMediaResDownloadEnd(false)
    return
  end
  self._isDownloading = true
  if bDownloaded then
    self:OnMediaResDownloadEnd(true)
  else
    Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadProgress:AddListener(self.ResDownloadSizeUpdate, self)
    Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult:AddListener(self.ResDownloadResultCallback, self)
    LiteDownloadManager:DownloadByModuleName(self._cachedRowName)
    self:OnMediaResDownloadBegin(nowSize, totalSize)
    self._isDownloading = true
  end
end

-- Original source @CommonVideoViewBase.lua, lines 177-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:ResDownloadSizeUpdate]
CommonVideoViewBase.ResDownloadSizeUpdate = function(self, moduleName, nowSize, totalSize)
  if moduleName ~= self._cachedRowName then
    return
  end
  self:OnMediaResDownloadSizeUpdate(nowSize, totalSize)
end

-- Original source @CommonVideoViewBase.lua, lines 187-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoViewBase][string:ResDownloadResultCallback]
CommonVideoViewBase.ResDownloadResultCallback = function(self, moduleName, bSuccess, errorCode)
  logerror("CommonVideoViewBase:ResDownloadResultCallback", moduleName, bSuccess, errorCode)
  if moduleName ~= self._cachedRowName then
    return
  end
  if errorCode ~= 0 or bSuccess ~= true then
    logerror("[CommonVideoViewBase][ResDownloadResultCallback]", "Download Error! ErrorCode:", errorCode)
  end
  if errorCode ~= 0 then
    self:OnMediaResDownloadEnd(bSuccess)
    self._isDownloading = false
  end
  if bSuccess then
    self:OnMediaResDownloadEnd(bSuccess)
    self._isDownloading = false
  end
end

return CommonVideoViewBase
