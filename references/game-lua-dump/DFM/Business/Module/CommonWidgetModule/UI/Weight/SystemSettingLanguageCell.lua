-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell
-- Debug sources: @SystemSettingLanguageCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingLanguageCell = {}

-- Original source @SystemSettingLanguageCell.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:InitItem].<upvalue:log>
SystemSettingLanguageCell.InitItem = function(...)
  loginfo("[SystemSettingLanguageCell]", ...)
end

-- Original source @SystemSettingLanguageCell.lua, lines 16-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:Ctor]
SystemSettingLanguageCell.Ctor = function(self)
  self._wtMainBtn = self:Wnd("Button_231", UIButton)
  self._wtCheckBox = self:Wnd("CheckBox_01", UICheckBox)
  self._wtMainText = self:Wnd("CultureText", UITextBlock)
  self._wtCurProgressImg = self:Wnd("wtCurRankScoreScheduleImg", UIProgressBar)
  self._wtWaitDownBtn = self:Wnd("DFButton_0", UIButton)
  self._wtDowningBtn = self:Wnd("DFButton_1", UIButton)
  self._wtPauseDownBtn = self:Wnd("DFButton", UIButton)
  self._wtMainBtn:Event("OnClicked", self.OnItemClicked, self)
  self._wtCheckBox:SetCallback(self.OnItemClicked, self)
  self._wtWaitDownBtn:Event("OnClicked", self.OnWaitDownClicked, self)
  self._wtDowningBtn:Event("OnClicked", self.OnDowningClicked, self)
  self._wtPauseDownBtn:Event("OnClicked", self.OnPauseClicked, self)
  self.displayName = ""
  self._OnDownloadingPausedCb = nil
  self._OnDownloadingFinishedCb = nil
end

-- Original source @SystemSettingLanguageCell.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:GetCulture]
SystemSettingLanguageCell.GetCulture = function(self)
  return self.savedCulture
end

-- Original source @SystemSettingLanguageCell.lua, lines 42-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:StartRefreshStateTimer]
SystemSettingLanguageCell.StartRefreshStateTimer = function(self)
  loginfo("SystemSettingLanguageCell:StartRefreshStateTimer()")
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
    loginfo("SystemSettingLanguageCell:self.tickHandle:Release()")
  end
  self.tickHandle = Timer:NewIns(0.5, 0)
  self.tickHandle:AddListener(function()
    self:RefreshState()
  end, self)
  self.tickHandle:Start()
  loginfo("SystemSettingLanguageCell:self.tickHandle:Start()")
  self:RefreshState()
end

-- Original source @SystemSettingLanguageCell.lua, lines 59-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:OnHide]
SystemSettingLanguageCell.OnHide = function(self)
  self:ClearTimer()
  self.has_high_low_res = nil
end

-- Original source @SystemSettingLanguageCell.lua, lines 64-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:ClearTimer]
SystemSettingLanguageCell.ClearTimer = function(self)
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
    loginfo("SystemSettingLanguageCell:ClearTimer")
  end
end

-- Original source @SystemSettingLanguageCell.lua, lines 74-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:InitItem]
SystemSettingLanguageCell.InitItem__L74_91 = function(self, culture, displayInfo, fItemSelectCb, fOnDownloadingPausedCb, fOnDownloadingFinishedCb)
  log("Cur Cell Culture = ", culture, displayInfo.downloadKey)
  self.savedCulture = culture
  self:InitText(displayInfo)
  self.displayName = displayInfo.displayName
  self.ModuleKey = displayInfo.downloadKey
  self.itemSelectedCb = fItemSelectCb
  self._OnDownloadingPausedCb = fOnDownloadingPausedCb
  self._OnDownloadingFinishedCb = fOnDownloadingFinishedCb
  self.has_high_low_res = displayInfo.has_H_or_L_res
  if self.ModuleKey ~= nil and self.ModuleKey ~= "" then
    LiteDownloadManager:CheckModuleAsyncWithQueue(self.ModuleKey)
  end
  self:StartRefreshStateTimer()
end

-- Original source @SystemSettingLanguageCell.lua, lines 93-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:InitText]
SystemSettingLanguageCell.InitText = function(self, displayInfo)
  log("Cur Cell Text = ", displayInfo)
  self._wtMainText:SetText(displayInfo.displayName)
end

-- Original source @SystemSettingLanguageCell.lua, lines 98-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:OnItemClicked]
SystemSettingLanguageCell.OnItemClicked = function(self)
  if self.btnStateType == Module.CommonWidget.Config.EVODownloadType.Downloaded then
    if self.itemSelectedCb then
      local func = self.itemSelectedCb
      func(self.savedCulture)
    end
  elseif self.btnStateType == Module.CommonWidget.Config.EVODownloadType.WaitDown then
    self:OnWaitDownClicked()
  elseif self.btnStateType == Module.CommonWidget.Config.EVODownloadType.Donwing then
    self:OnDowningClicked()
  elseif self.btnStateType == Module.CommonWidget.Config.EVODownloadType.PauseDown then
    self:OnWaitDownClicked()
  end
end

-- Original source @SystemSettingLanguageCell.lua, lines 115-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:SetSelected]
SystemSettingLanguageCell.SetSelected = function(self, bSelected)
  self:SetCppValue("BP_Selected", bSelected or false)
  if self.BP_Set_Type then
    self:BP_Set_Type()
  end
end

-- Original source @SystemSettingLanguageCell.lua, lines 124-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:SetDownLoadType]
SystemSettingLanguageCell.SetDownLoadType = function(self, down_type)
  if self.SetType then
    self:SetType(down_type, false)
  end
end

-- Original source @SystemSettingLanguageCell.lua, lines 131-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:OnWaitDownClicked]
SystemSettingLanguageCell.OnWaitDownClicked = function(self)
  LiteDownloadManager:DownloadByModuleName(self.ModuleKey)
  local bHasBeenDownloadBase = LiteDownloadManager:CheckBaseModuleState(self.ModuleKey)
  if bHasBeenDownloadBase == false then
    Module.CommonTips:ShowSimpleTip(Module.LitePackage.Config.Loc.LITE_PAK_NOW_DOWNLOAD_SHADER)
    logerror("[SystemSettingLanguageCell] OnWaitDownClicked base module not downloaded")
  end
  self:RefreshState()
end

-- Original source @SystemSettingLanguageCell.lua, lines 144-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:OnDowningClicked]
SystemSettingLanguageCell.OnDowningClicked = function(self)
  LiteDownloadManager:CancelByModuleName(self.ModuleKey)
  self:RefreshState()
  if self._OnDownloadingPausedCb then
    self._OnDownloadingPausedCb()
  end
end

-- Original source @SystemSettingLanguageCell.lua, lines 154-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:OnPauseClicked]
SystemSettingLanguageCell.OnPauseClicked = function(self)
  LiteDownloadManager:DownloadByModuleName(self.ModuleKey)
  local bHasBeenDownloadBase = LiteDownloadManager:CheckBaseModuleState(self.ModuleKey)
  if bHasBeenDownloadBase == false then
    Module.CommonTips:ShowSimpleTip(Module.LitePackage.Config.Loc.LITE_PAK_NOW_DOWNLOAD_SHADER)
    logerror("[SystemSettingLanguageCell] OnPauseClicked base module not downloaded")
  end
  self:RefreshState()
end

-- Original source @SystemSettingLanguageCell.lua, lines 166-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.Weight.SystemSettingLanguageCell][string:RefreshState]
SystemSettingLanguageCell.RefreshState = function(self)
  if self.ModuleKey == "" or self.ModuleKey == nil then
    self.btnStateType = Module.CommonWidget.Config.EVODownloadType.Downloaded
    self:SetDownLoadType(self.btnStateType)
    self._wtMainText:SetText(self.displayName)
    self:ClearTimer()
    return
  end
  local pufferInitSucceed = LiteDownloadManager:IsPufferInitSucceed()
  if pufferInitSucceed == false then
    self.btnStateType = Module.CommonWidget.Config.EVODownloadType.WaitDown
    self:SetDownLoadType(self.btnStateType)
    return
  end
  if self.ModuleKey == "" then
    self.btnStateType = Module.CommonWidget.Config.EVODownloadType.Downloaded
    self:SetDownLoadType(self.btnStateType)
    self._wtMainText:SetText(self.displayName)
    return
  end
  local bHDHasBeenDownloaded = LiteDownloadManager:IsHDDownloadStatus()
  if bHDHasBeenDownloaded and self.has_high_low_res then
    self.ModuleKey = LiteDownloadManager:GetHDRuntimeNameByModuleName(self.ModuleKey)
  end
  local modulestate = LiteDownloadManager:GetModuleStateByModuleName(self.ModuleKey)
  local bDownloaded = tonumber(modulestate) == 1
  if bDownloaded then
    self.btnStateType = Module.CommonWidget.Config.EVODownloadType.Downloaded
    self:SetDownLoadType(self.btnStateType)
    self._wtMainText:SetText(self.displayName)
    if self._OnDownloadingFinishedCb and self.isNeedFinishTips then
      self._OnDownloadingFinishedCb()
      self.isNeedFinishTips = nil
    end
    self:ClearTimer()
  else
    local remainderSize = LiteDownloadManager:GetRemainderSizeByModuleName(self.ModuleKey)
    local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(self.ModuleKey)
    local isWaiting = LiteDownloadManager:IsWaitingByModuleName(self.ModuleKey)
    if remainderSize == nil or remainderSize <= 0 then
      self.btnStateType = Module.CommonWidget.Config.EVODownloadType.WaitDown
      self:SetDownLoadType(self.btnStateType)
      local parms = {
        cultureName = self.displayName,
        PackageSize = "-MB"
      }
      self._wtMainText:SetText(StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.LocalVOSizeTxt, parms))
      return
    end
    if isDownloading then
      self.isNeedFinishTips = true
      self.btnStateType = Module.CommonWidget.Config.EVODownloadType.Donwing
      self:SetDownLoadType(self.btnStateType)
    elseif isWaiting then
      self.btnStateType = Module.CommonWidget.Config.EVODownloadType.WaitDown
      self:SetDownLoadType(self.btnStateType)
    else
      self.btnStateType = Module.CommonWidget.Config.EVODownloadType.WaitDown
      self:SetDownLoadType(self.btnStateType)
    end
    if self._wtCurProgressImg ~= nil then
      local realTotalSize = LiteDownloadManager:GetCachRealTotalSize(self.ModuleKey)
      local diffSize = realTotalSize - remainderSize
      if diffSize < 0 then
        diffSize = 0
      end
      if realTotalSize < 0 then
        realTotalSize = 1
      end
      local percent = diffSize / realTotalSize
      self._wtCurProgressImg:SetPercent(percent)
    end
    local strRemainderSize = string.format("%.1fMB", remainderSize / 1024 / 1024)
    local parms = {
      cultureName = self.displayName,
      PackageSize = strRemainderSize
    }
    self._wtMainText:SetText(StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.LocalVOSizeTxt, parms))
  end
end

return SystemSettingLanguageCell
