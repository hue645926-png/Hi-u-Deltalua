-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CDNIconModule.CDNIconModule
-- Debug sources: @CDNIconModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CDNIconModule = {}

-- Original source @CDNIconModule.lua, lines 13-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:Ctor]
CDNIconModule.Ctor = function(self)
  self.CDNIconMgr = URuntimeFilesDownloaderLibrary.GetCDNIconDownManager()
end

-- Original source @CDNIconModule.lua, lines 22-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:OnInitModule]
CDNIconModule.OnInitModule = function(self)
end

-- Original source @CDNIconModule.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:OnUnloadModule]
CDNIconModule.OnUnloadModule = function(self)
  self:_UnBindEvent()
end

-- Original source @CDNIconModule.lua, lines 45-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:OnGameFlowChangeLeave]
CDNIconModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  self:ClearAll()
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    self:_UnBindEvent()
  end
end

-- Original source @CDNIconModule.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:OnGameFlowChangeEnter]
CDNIconModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    self:_BindEvent()
  end
end

-- Original source @CDNIconModule.lua, lines 59-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:_BindEvent]
CDNIconModule.BindEvent = function(self)
  Facade.UIManager.Events.evtStackUIBeforeChangePhase2:AddListener(self.ClearAll, self)
  if Module.NetworkControl:GetNetworkControlEvent() and not self.onNetworlCtrlChange then
    self.onNetworlCtrlChange = Module.NetworkControl:GetNetworkControlEvent():Add(CreateCPlusCallBack(self.OnNetworkCtrlChange, self))
  end
end

-- Original source @CDNIconModule.lua, lines 71-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:_UnBindEvent]
CDNIconModule.UnBindEvent = function(self)
  Facade.UIManager.Events.evtStackUIBeforeChangePhase2:RemoveListener(self.ClearAll, self)
  if Module.NetworkControl:GetNetworkControlEvent() and self.onNetworlCtrlChange then
    Module.NetworkControl:GetNetworkControlEvent():Remove(self.onNetworlCtrlChange)
    self.onNetworlCtrlChange = nil
  end
end

-- Original source @CDNIconModule.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:_OnCdnImageDownloadSuccess]
CDNIconModule.OnCdnImageDownloadSuccess = function(self, Path)
  logerror("_OnCdnImageDownloadSuccess", Path)
  self.Config.Events.evtOnCDNImgDownloaded:Invoke(Path)
end

-- Original source @CDNIconModule.lua, lines 85-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:GetCDNIconMgr]
CDNIconModule.GetCDNIconMgr = function(self)
  if self.CDNIconMgr == nil then
    self.CDNIconMgr = URuntimeFilesDownloaderLibrary.GetCDNIconDownManager()
  end
  if self.CDNIconMgr then
    return true
  end
  logerror("CDNIconModule:GetCDNIconMgr cdnIconMgr is nil")
  return false
end

-- Original source @CDNIconModule.lua, lines 96-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:ClearAll]
CDNIconModule.ClearAll = function(self)
  if self:GetCDNIconMgr() then
    self.CDNIconMgr:ClearPool()
    logerror("CDNIconModule:ClearAll true")
  else
    logerror("CDNIconModule:ClearAll false")
  end
end

-- Original source @CDNIconModule.lua, lines 105-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:RefreshAllUI]
CDNIconModule.RefreshAllUI = function(self)
  if self:GetCDNIconMgr() then
    loginfo("CDNIconModule:RefreshAllUI")
    self.CDNIconMgr:RefreshAllUI()
  end
end

-- Original source @CDNIconModule.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:AddClearPoolNoExistTag]
CDNIconModule.AddClearPoolNoExistTag = function(self, tag)
  if self:GetCDNIconMgr() then
    logerror("CDNIconModule:AddClearPoolNoExistTag tag = ", tag)
    self.CDNIconMgr:AddClearPoolNoExistTag(tag)
  end
end

-- Original source @CDNIconModule.lua, lines 120-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:RemoveClearPoolNoExistTag]
CDNIconModule.RemoveClearPoolNoExistTag = function(self, tag)
  if self:GetCDNIconMgr() then
    logerror("CDNIconModule:RemoveClearPoolNoExistTag tag = ", tag)
    self.CDNIconMgr:RemoveClearPoolNoExistTag(tag)
  end
end

-- Original source @CDNIconModule.lua, lines 127-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:ClearTexWithTag]
CDNIconModule.ClearTexWithTag = function(self, tag)
  if self:GetCDNIconMgr() then
    logerror("CDNIconModule:ClearTexWithTag tag = ", tag)
    self.CDNIconMgr:ClearTexWithTag(tag)
  end
end

-- Original source @CDNIconModule.lua, lines 134-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:ReqCdnDownload]
CDNIconModule.ReqCdnDownload = function(self, url)
  if self:GetCDNIconMgr() and not self:IsDownloadInDisk(url) then
    loginfo("CDNIconModule:ReqCdnDownload url = ", url)
    self.CDNIconMgr:ReqCdnDownload(self.CDNIconMgr:GetCDNUrl(url), self.CDNIconMgr:GetFinalDiskPath(url))
  end
end

-- Original source @CDNIconModule.lua, lines 141-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:GetFullCDNUrl]
CDNIconModule.GetFullCDNUrl = function(self, url)
  if self:GetCDNIconMgr() then
    self.CDNIconMgr:GetCDNUrl(url)
  end
end

-- Original source @CDNIconModule.lua, lines 147-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:GetFullDisPath]
CDNIconModule.GetFullDisPath = function(self, url)
  if self:GetCDNIconMgr() then
    self.CDNIconMgr:GetFinalDiskPath(url)
  end
end

-- Original source @CDNIconModule.lua, lines 153-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:IsDownloadInDisk]
CDNIconModule.IsDownloadInDisk = function(self, url)
  if self:GetCDNIconMgr() then
    loginfo("CDNIconModule:IsDownloadInDisk url = ", url)
    return self.CDNIconMgr:IsDownloadInDisk(url)
  end
  return false
end

-- Original source @CDNIconModule.lua, lines 161-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CDNIconModule.CDNIconModule][string:OnNetworkCtrlChange]
CDNIconModule.OnNetworkCtrlChange = function(self, type, ret)
  if not self:GetCDNIconMgr() then
    return
  end
  if ret then
    self.CDNIconMgr:StopCDNDownLoadProgress()
  else
    self.CDNIconMgr:RecoverCDNDownLoadProgress()
  end
end

return CDNIconModule
