-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn
-- Debug sources: @CommonDownloadBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonDownloadBtn = {}

-- Original source @CommonDownloadBtn.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:Ctor]
CommonDownloadBtn.Ctor = function(self)
  self._wtDownloadBtn = self:Wnd("Button_Download", UIButton)
  self._wtDownloadBtn:Event("OnClicked", self.OnDownloadBtnClick, self)
  self._wtDownloadProgressBar = self:Wnd("ProgressBar_Download", UIWidgetBase)
  self._wtDownloadInfo = self:Wnd("TextBlock_DownloadInfo", UITextBlock)
  self.bNeedUpdateDownload = false
end

-- Original source @CommonDownloadBtn.lua, lines 26-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:CheckNeedDownload]
CommonDownloadBtn.CheckNeedDownload = function(self, moduleName, resourceName)
  self.bNeedUpdateDownload = false
  if LiteDownloadManager:IsSupportLitePackage() and moduleName then
    local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(moduleName)
    if bDownloaded == false then
      self.bNeedUpdateDownload = true
      self:RefreshDownloadState(moduleName, resourceName)
    end
  end
  return self.bNeedUpdateDownload
end

-- Original source @CommonDownloadBtn.lua, lines 38-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:OnDownloadBtnClick]
CommonDownloadBtn.OnDownloadBtnClick = function(self)
  if self._bAlreadyClickDownload then
    return
  end
  self._bAlreadyClickDownload = true

  local function fClickCallback()
    if isvalid(self) then
      self._bAlreadyClickDownload = false
    end
  end

  Timer.DelayCall(0.2, fClickCallback)
  local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(self.ModuleKey)
  if bDownloaded == true then
    self.bNeedUpdateDownload = false
    return
  end
  local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(self.ModuleKey)
  if isDownloading == true then
    LiteDownloadManager:CancelByModuleName(self.ModuleKey)
  else
    local function fConfirm()
      LiteDownloadManager:DownloadByModuleName(self.ModuleKey)
    end
    
    local mainTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ModeResourceDownloadTip, self._resourceName)
    local showStr = string.format("%.1fMB", LiteDownloadManager:GetRemainderSizeByModuleName(self.ModuleKey) / LiteDownloadMBNum)
    local secondTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ResourceDownloadDetail, showStr)
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, nil, nil, mainTitle, secondTitle, false, fConfirm)
  end
  self:RefreshDownloadState(self.ModuleKey, self._resourceName)
end

-- Original source @CommonDownloadBtn.lua, lines 73-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:RefreshDownloadState]
CommonDownloadBtn.RefreshDownloadState = function(self, moduleName, resourceName)
  self.ModuleKey = moduleName
  self._resourceName = resourceName
  if moduleName == nil then
    self.bNeedUpdateDownload = false
    return
  end
  local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(moduleName)
  if bDownloaded == true then
    self.bNeedUpdateDownload = false
    return
  end
  local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(moduleName)
  local isWaiting = LiteDownloadManager:IsWaitingByModuleName(moduleName)
  if isDownloading then
    self:SetType(1)
  elseif isWaiting then
    self:SetType(2)
  else
    self:SetType(0)
  end
  local downloadInfo = LiteDownloadManager:GetDownloadProgressInfoByModuleName(moduleName)
  local remainderSize = LiteDownloadManager:GetRemainderSizeByModuleName(moduleName)
  local strToDownloadSize = "-MB"
  if 0 <= remainderSize then
    strToDownloadSize = string.format("%.1fMB", remainderSize / LiteDownloadMBNum)
  end
  self:SetDownloadInfo(downloadInfo, strToDownloadSize)
end

-- Original source @CommonDownloadBtn.lua, lines 107-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:SetType]
CommonDownloadBtn.SetType = function(self, type)
  self:SetCppValue("Type", type)
  self:Set_Type()
end

-- Original source @CommonDownloadBtn.lua, lines 112-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:SetDownloadInfo]
CommonDownloadBtn.SetDownloadInfo = function(self, downloadInfo, strToDownloadSize)
  self._wtDownloadProgressBar:SetPercent(downloadInfo.PercentValue and downloadInfo.PercentValue / 100 or 0)
  self._wtDownloadInfo:SetText(strToDownloadSize or 0)
end

-- Original source @CommonDownloadBtn.lua, lines 117-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:GetIsDownloading]
CommonDownloadBtn.GetIsDownloading = function(self, moduleName)
  moduleName = moduleName or self.ModuleKey
  return LiteDownloadManager:IsDownloadingByModuleName(moduleName)
end

-- Original source @CommonDownloadBtn.lua, lines 122-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:GetDownloadInfo]
CommonDownloadBtn.GetDownloadInfo = function(self, moduleName)
  moduleName = moduleName or self.ModuleKey
  return LiteDownloadManager:GetDownloadProgressInfoByModuleName(moduleName)
end

-- Original source @CommonDownloadBtn.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.CommonDownloadBtn][string:OnlySetPercent]
CommonDownloadBtn.OnlySetPercent = function(self, downloadInfo)
  self._wtDownloadProgressBar:SetPercent(downloadInfo.PercentValue and downloadInfo.PercentValue / 100 or 0)
end

return CommonDownloadBtn
