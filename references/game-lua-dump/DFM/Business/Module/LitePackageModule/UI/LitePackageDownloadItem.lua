-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem
-- Debug sources: @LitePackageDownloadItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LitePackageDownloadItem = {}

-- Original source @LitePackageDownloadItem.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:InitText].<upvalue:log>
LitePackageDownloadItem.InitText = function(...)
  loginfo("[LitePackageDownloadItem]", ...)
end

-- Original source @LitePackageDownloadItem.lua, lines 16-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:Ctor]
LitePackageDownloadItem.Ctor = function(self)
  self._wtMainBtn = self:Wnd("Button_231", UIButton)
  self._wtCheckBox = self:Wnd("CheckBox_01", UICheckBox)
  self._wtCheckBox_Cleaning = self:Wnd("CheckBox_Cleaning", UICheckBox)
  self._wtCheckBox_Cleaning:Event("OnCheckStateChanged", self.SelectedCleanUp, self)
  self._wtMainText = self:Wnd("CultureText", UITextBlock)
  self._wtCurProgressImg = self:Wnd("wtCurRankScoreScheduleImg", UIProgressBar)
  self._wtWaitDownBtn = self:Wnd("DFButton_0", UIButton)
  self._wtDowningBtn = self:Wnd("DFButton_1", UIButton)
  self._wtPauseDownBtn = self:Wnd("DFButton", UIButton)
  self._wtDownloadedImg = self:Wnd("DFImage_118", UIImage)
  self._wtReddotRoot = self:Wnd("DFCanvasPanel_110", UIWidgetBase)
  self._wtMainBtn:Event("OnClicked", self.OnMainBtnClicked, self)
  self._wtCheckBox:SetCallback(self.OnItemClicked, self)
  self._wtWaitDownBtn:Event("OnClicked", self.OnWaitDownClicked, self)
  self._wtDowningBtn:Event("OnClicked", self.OnDowningClicked, self)
  self._wtPauseDownBtn:Event("OnClicked", self.OnPauseClicked, self)
  self.displayName = ""
  self._bNeedCheck = true
  self._bInCleanUpState = false
  self.LiteDownloadMBNum = 1048576
end

-- Original source @LitePackageDownloadItem.lua, lines 43-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:OnShowBegin]
LitePackageDownloadItem.OnShowBegin = function(self)
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
  end
  local randomtick = math.random(400, 1000)
  local rand = randomtick * 1.0 / 1000
  self.tickHandle = Timer:NewIns(rand, 0)
  self.tickHandle:AddListener(function()
    self:RefreshState()
  end, self)
  self.tickHandle:Start()
  logerror("LitePackageDownloadItem:OnShowBegin randomtick:" .. tostring(rand))
end

-- Original source @LitePackageDownloadItem.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:OnHide]
LitePackageDownloadItem.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:ClearTimer()
end

-- Original source @LitePackageDownloadItem.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:OnClose]
LitePackageDownloadItem.OnClose = function(self)
  loginfo(111)
end

-- Original source @LitePackageDownloadItem.lua, lines 69-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:ClearTimer]
LitePackageDownloadItem.ClearTimer = function(self)
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
  end
end

-- Original source @LitePackageDownloadItem.lua, lines 76-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:DownLoadWithCheck]
LitePackageDownloadItem.DownLoadWithCheck = function(self, checkStr, confirmHandle)
  if self.btnStateType == Module.LitePackage.Config.EVODownloadType.WaitDown then
    Module.CommonTips:ShowConfirmWindow(checkStr, confirmHandle)
  else
    confirmHandle()
  end
end

-- Original source @LitePackageDownloadItem.lua, lines 86-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:InitItem]
LitePackageDownloadItem.InitItem = function(self, displayInfo, finishedCallback, isAutoDownload, bShowReddot, fAutoDownloadCallback)
  self:InitText(displayInfo)
  self.displayName = displayInfo.DisplayName
  self.ModuleKey = displayInfo.ModuleKey
  self.Category = displayInfo.Category
  self.bShowReddot = displayInfo.bShowReddot
  self.finishedCallback = finishedCallback
  if bShowReddot and Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Login then
    self._wtRedDotWidget = Module.ReddotTrie:CreateReddotIns(self._wtReddotRoot)
  end
  self:RefreshState()
  self:CheckToDownload(isAutoDownload, fAutoDownloadCallback)
  if self._wtRedDotWidget then
    if self.bShowReddot then
      self._wtRedDotWidget:SetReddotVisible(true, EReddotType.Normal)
    else
      self._wtRedDotWidget:SetReddotVisible(false, EReddotType.Normal)
    end
  end
end

-- Original source @LitePackageDownloadItem.lua, lines 108-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:CheckToDownload]
LitePackageDownloadItem.CheckToDownload = function(self, isAutoDownload, fAutoDownloadCallback)
  if isAutoDownload then
    if self.btnStateType == Module.LitePackage.Config.EVODownloadType.WaitDown then
      self:OnWaitDownClicked()
    end
    if fAutoDownloadCallback then
      fAutoDownloadCallback()
    end
  end
end

-- Original source @LitePackageDownloadItem.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:InitText]
LitePackageDownloadItem.InitText__L119_122 = function(self, displayInfo)
  log("Cur Cell Text = ", displayInfo)
  self._wtMainText:SetText(displayInfo.DisplayName)
end

-- Original source @LitePackageDownloadItem.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:OnMainBtnClicked]
LitePackageDownloadItem.OnMainBtnClicked = function(self)
  self:CloseReddot()
end

-- Original source @LitePackageDownloadItem.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:CloseReddot]
LitePackageDownloadItem.CloseReddot = function(self)
  if self._wtRedDotWidget then
    self._wtRedDotWidget:SetReddotVisible(false, EReddotType.Normal)
  end
  self:SetReddot(self.ModuleKey, false)
  Module.LitePackage.Config.evtReddotChanged:Invoke(self.Category)
end

-- Original source @LitePackageDownloadItem.lua, lines 136-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:OnItemClicked]
LitePackageDownloadItem.OnItemClicked = function(self)
  if self.btnStateType == Module.LitePackage.Config.EVODownloadType.Downloaded then
    if self.finishedCallback then
      local func = self.finishedCallback
      func()
    end
    Module.LitePackage.Config.evtPakDownloadFinish:Invoke()
  elseif self.btnStateType == Module.LitePackage.Config.EVODownloadType.WaitDown then
    self:OnWaitDownClicked()
  elseif self.btnStateType == Module.LitePackage.Config.EVODownloadType.Donwing then
    self:OnDowningClicked()
  end
  self:CloseReddot()
end

-- Original source @LitePackageDownloadItem.lua, lines 153-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:SetSelected]
LitePackageDownloadItem.SetSelected = function(self, bSelected)
  self:SetCppValue("BP_Selected", bSelected or false)
  if self.BP_Set_Type then
    self:BP_Set_Type()
  end
end

-- Original source @LitePackageDownloadItem.lua, lines 161-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:SetDownLoadType]
LitePackageDownloadItem.SetDownLoadType = function(self, down_type)
  if self.SetType then
    self:SetType(down_type, true)
  end
end

-- Original source @LitePackageDownloadItem.lua, lines 168-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:OnWaitDownClicked]
LitePackageDownloadItem.OnWaitDownClicked = function(self)
  self:DownloadResource()
  self:RefreshState()
  self:CloseReddot()
  Module.LitePackage.Config.evtPakDownloadTrigged:Invoke()
end

-- Original source @LitePackageDownloadItem.lua, lines 180-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:OnDowningClicked]
LitePackageDownloadItem.OnDowningClicked = function(self)
  LiteDownloadManager:CancelByModuleName(self.ModuleKey)
  self:RefreshState()
  self:CloseReddot()
  Module.LitePackage.Config.evtPakDownloadTrigged:Invoke()
end

-- Original source @LitePackageDownloadItem.lua, lines 192-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:OnPauseClicked]
LitePackageDownloadItem.OnPauseClicked = function(self)
  self:DownloadResource()
  self:CloseReddot()
  self:RefreshState()
end

-- Original source @LitePackageDownloadItem.lua, lines 202-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:RefreshState]
LitePackageDownloadItem.RefreshState = function(self)
  if self._bInCleanUpState then
    return
  end
  local pufferInitSucceed = LiteDownloadManager:IsPufferInitSucceed()
  if pufferInitSucceed == false then
    self.btnStateType = Module.LitePackage.Config.EVODownloadType.WaitDown
    self:SetDownLoadType(self.btnStateType)
    return
  end
  if self.ModuleKey == "" then
    self.btnStateType = Module.LitePackage.Config.EVODownloadType.Downloaded
    self:SetDownLoadType(self.btnStateType)
    self._wtMainText:SetText(self.displayName)
    return
  end
  local bDownloaded = LiteDownloadManager:GetModuleStateByModuleName(self.ModuleKey) == 1
  if self.ModuleKey == "HDRuntimeCollection" then
    bDownloaded = LiteDownloadManager:IsHDDownloadStatus()
  end
  local nowSize = LiteDownloadManager:GetNowSizeByModuleName(self.ModuleKey)
  local totalSize = LiteDownloadManager:GetTotalSizeByModuleName(self.ModuleKey)
  if bDownloaded then
    self.btnStateType = Module.LitePackage.Config.EVODownloadType.Downloaded
    self:SetDownLoadType(self.btnStateType)
    self._wtMainText:SetText(string.format("%s (%.1fMB)", self.displayName, totalSize / self.LiteDownloadMBNum))
    self:ClearTimer()
    self:CloseReddot()
    Module.LitePackage.Config.evtPakDownloadFinish:Invoke()
  else
    local remainderSize = LiteDownloadManager:GetRemainderSizeByModuleName(self.ModuleKey)
    local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(self.ModuleKey)
    local isWaiting = LiteDownloadManager:IsWaitingByModuleName(self.ModuleKey)
    if totalSize == nil or totalSize <= 0 then
      self.btnStateType = Module.LitePackage.Config.EVODownloadType.WaitDown
      self:SetDownLoadType(self.btnStateType)
      return
    end
    local progressInfo = LiteDownloadManager:GetDownloadProgressInfoByModuleName(self.ModuleKey)
    if isDownloading then
      local downloadSpeed = LiteDownloadManager:GetDownlaodSpeed()
      local showStr = string.format("%.1fMB %.1fMB/s", remainderSize / self.LiteDownloadMBNum, downloadSpeed / self.LiteDownloadMBNum)
      self.btnStateType = Module.LitePackage.Config.EVODownloadType.Donwing
      self:SetDownLoadType(self.btnStateType)
      self._wtMainText:SetText(string.format("%s (%s)", self.displayName, showStr))
    elseif isWaiting then
      self.btnStateType = Module.LitePackage.Config.EVODownloadType.WaitDown
      self:SetDownLoadType(self.btnStateType)
      if 0 < remainderSize then
        self._wtMainText:SetText(string.format("%s (%.1fMB)", self.displayName, remainderSize / self.LiteDownloadMBNum))
      else
        self._wtMainText:SetText(string.format("%s (0.1MB)", self.displayName))
      end
    elseif 0 < remainderSize then
      self.btnStateType = Module.LitePackage.Config.EVODownloadType.WaitDown
      self:SetDownLoadType(self.btnStateType)
      if 0 < remainderSize and remainderSize < 104857.6 then
        self._wtMainText:SetText(string.format("%s (0.1MB)", self.displayName))
      else
        self._wtMainText:SetText(string.format("%s (%.1fMB)", self.displayName, remainderSize / self.LiteDownloadMBNum))
      end
    else
      self.btnStateType = Module.LitePackage.Config.EVODownloadType.WaitDown
      self:SetDownLoadType(self.btnStateType)
      self._wtMainText:SetText(string.format("%s (%s)", self.displayName, Module.LitePackage.Config.Loc.LITE_PAK_IN_MD5_CHECK_OR_COMBINE))
    end
    if self._wtCurProgressImg ~= nil and progressInfo.PercentValue ~= nil then
      self._wtCurProgressImg:SetPercent(progressInfo.PercentValue / 100)
    end
  end
end

-- Original source @LitePackageDownloadItem.lua, lines 288-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:InitCleanUpState]
LitePackageDownloadItem.InitCleanUpState = function(self)
  local totalSize = LiteDownloadManager:GetTotalSizeByModuleName(self.ModuleKey)
  self._bInCleanUpState = true
  self._wtCheckBox_Cleaning:Visible()
  self._wtCheckBox:Collapsed()
  self._wtWaitDownBtn:Collapsed()
  self._wtDowningBtn:Collapsed()
  self._wtPauseDownBtn:Collapsed()
  self._wtMainText:SetText(string.format(self.displayName, totalSize / self.LiteDownloadMBNum))
  self._wtDownloadedImg:Collapsed()
end

-- Original source @LitePackageDownloadItem.lua, lines 300-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:SetCleanUpCheck]
LitePackageDownloadItem.SetCleanUpCheck = function(self, bIscheck)
  self._wtCheckBox_Cleaning:SetIsChecked(bIscheck)
end

-- Original source @LitePackageDownloadItem.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:SelectedCleanUp]
LitePackageDownloadItem.SelectedCleanUp = function(self, bSelcted)
  Module.LitePackage.Config.evtDownloadItemSelected:Invoke(bSelcted, self.ModuleKey, self.Category)
end

-- Original source @LitePackageDownloadItem.lua, lines 308-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:SetIsEnabled]
LitePackageDownloadItem.SetIsEnabled = function(self, bEnabled)
  self._wtMainBtn:SetIsEnabled(bEnabled)
end

-- Original source @LitePackageDownloadItem.lua, lines 312-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:SetbtnType]
LitePackageDownloadItem.SetbtnType = function(self, btnType)
  self.btnStateType = btnType
end

-- Original source @LitePackageDownloadItem.lua, lines 316-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:DownloadResource]
LitePackageDownloadItem.DownloadResource = function(self)
  if self.DownLoadFunc then
    local func = self.DownLoadFunc
    func()
  else
    local WIFI_DOWNLOAD_SPACE_GB = 3
    local LiteDownloadGBNum = 1073741824
    local freeSpace = LiteDownloadManager:GetDeviceFreeSpace()
    local spaceGB = freeSpace / LiteDownloadGBNum
    local nowSize = LiteDownloadManager:GetNowSizeByModuleName(self.ModuleKey)
    local totalSize = LiteDownloadManager:GetTotalSizeByModuleName(self.ModuleKey)
    local questSize = (totalSize - nowSize) / LiteDownloadGBNum
    if spaceGB < WIFI_DOWNLOAD_SPACE_GB + questSize then
      local function confirmHandle()
      end
      
      LogAnalysisTool.SignButtonClicked(10200001)
      local content = Module.LitePackage.Config.Loc.LITE_DOWNLOAD_CHECK_SPACE_NOT_ENOUGH
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(content, confirmHandle, nil)
    else
      LiteDownloadManager:DownloadByModuleName(self.ModuleKey)
    end
  end
end

-- Original source @LitePackageDownloadItem.lua, lines 343-346.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LitePackageDownloadItem][string:SetReddot]
LitePackageDownloadItem.SetReddot = function(self, moduleKey, bShowReddot)
  local key = moduleKey .. "ShowReddot"
  Facade.ConfigManager:SetString(key, tostring(bShowReddot))
end

return LitePackageDownloadItem
