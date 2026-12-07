-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload
-- Debug sources: @LiteCommonDownload.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiteCommonDownload = {}

-- Original source @LiteCommonDownload.lua, lines 16-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:Ctor]
LiteCommonDownload.Ctor = function(self)
  self._wtDownloadBtn = self:Wnd("DFMButton_DownloadBtn", UIButton)
  self._wtDownloadBtn:Event("OnClicked", self.OnDownloadBtnClicked, self)
  self._wtDownloadText = self:Wnd("DFTextBlock_DownloadText", UITextBlock)
  self._wtDownloadProgressText = self:Wnd("DFTextBlock_ProgressNum", UITextBlock)
  self._wtDownloadProgressImage = self:Wnd("DFImage_Progress", UIImage)
  if self._wtDownloadProgressImage ~= nil then
    self.DynamicMatIns = self._wtDownloadProgressImage:GetDynamicMaterial()
  end
end

-- Original source @LiteCommonDownload.lua, lines 36-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:OnShow]
LiteCommonDownload.OnShow = function(self)
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    self.tickTime = 0
    self.isPlayAni = false
    LuaTickController:Get():RemoveTick(self)
    LuaTickController:Get():RegisterTick(self)
    self:AddLuaEvent(LitePackageConfig.evtDownloadManagerNtfModuleCheckResult, self.DownloadManagerNtfModuleCheckResult, self)
    self:AddLuaEvent(LitePackageConfig.evtDownloadManagerNtfModuleDownloadResult, self.ModuleDownloadResult, self)
    self:AddLuaEvent(Module.Share.Config.Events.evtShareBeforeScreenshot, self._OnShareBeforeScreenshot, self)
    self:AddLuaEvent(Module.Share.Config.Events.evtShareAfterScreenshot, self._OnShareAfterScreenshot, self)
    self:AddLuaEvent(Module.Share.Config.Events.evtShareFlowFinish, self._OnShareAfterScreenshot, self)
    self:_InitializeGamepadFeature()
  end
end

-- Original source @LiteCommonDownload.lua, lines 56-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:OnHide]
LiteCommonDownload.OnHide = function(self)
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    LuaTickController:Get():RemoveTick(self)
    self:RemoveLuaEvent(LitePackageConfig.evtDownloadManagerNtfModuleCheckResult, self.DownloadManagerNtfModuleCheckResult)
    self:RemoveLuaEvent(LitePackageConfig.evtDownloadManagerNtfModuleDownloadResult, self.ModuleDownloadResult)
    self:RemoveLuaEvent(Module.Share.Config.Events.evtShareBeforeScreenshot, self._OnShareBeforeScreenshot)
    self:RemoveLuaEvent(Module.Share.Config.Events.evtShareAfterScreenshot, self._OnShareAfterScreenshot)
    self:RemoveLuaEvent(Module.Share.Config.Events.evtShareFlowFinish, self._OnShareAfterScreenshot)
    self:_DisableGamepadFeature()
  end
end

-- Original source @LiteCommonDownload.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:OnClose]
LiteCommonDownload.OnClose = function(self)
end

-- Original source @LiteCommonDownload.lua, lines 73-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:Update]
LiteCommonDownload.Update = function(self, delta)
  if self.ModuleKey == nil or self.ModuleKey == "" then
    return
  end
  self.tickTime = self.tickTime + delta
  if self.tickTime > 0.5 then
    self.tickTime = 0
    self:RefreshState()
  end
end

-- Original source @LiteCommonDownload.lua, lines 87-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_IsTrackingModuleKey]
LiteCommonDownload.IsTrackingModuleKey = function(self, ModuleKey)
  if self.ModuleKey == ModuleKey then
    return true
  end
  if self.ModuleKeys then
    for _, k in ipairs(self.ModuleKeys) do
      if k == ModuleKey then
        return true
      end
    end
  end
  return false
end

-- Original source @LiteCommonDownload.lua, lines 98-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_IsAnyModuleDownloaded]
LiteCommonDownload.IsAnyModuleDownloaded = function(self)
  if not self.ModuleKeys then
    return Module.ExpansionPackCoordinator:IsDownloadedByModuleName(self.ModuleKey)
  end
  for _, k in ipairs(self.ModuleKeys) do
    if Module.ExpansionPackCoordinator:IsDownloadedByModuleName(k) then
      return true
    end
  end
  return false
end

-- Original source @LiteCommonDownload.lua, lines 109-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_IsAllModuleDownloaded]
LiteCommonDownload.IsAllModuleDownloaded = function(self)
  if not self.ModuleKeys then
    return Module.ExpansionPackCoordinator:IsDownloadedByModuleName(self.ModuleKey)
  end
  for _, k in ipairs(self.ModuleKeys) do
    if not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(k) then
      return false
    end
  end
  return true
end

-- Original source @LiteCommonDownload.lua, lines 122-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_PickPrimaryModuleKey]
LiteCommonDownload.PickPrimaryModuleKey = function(self)
  if not self.ModuleKeys then
    return self.ModuleKey
  end
  for _, k in ipairs(self.ModuleKeys) do
    if not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(k) and not Module.ExpansionPackCoordinator:IsDownloadingByModuleName(k) then
      return k
    end
  end
  for _, k in ipairs(self.ModuleKeys) do
    if Module.ExpansionPackCoordinator:IsDownloadingByModuleName(k) then
      return k
    end
  end
  return self.ModuleKeys[#self.ModuleKeys]
end

-- Original source @LiteCommonDownload.lua, lines 140-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:InitModuleKeys]
LiteCommonDownload.InitModuleKeys = function(self, ModuleKeys)
  self._wtDownloadProgressText:SetText("")
  self._wtDownloadText:SetText("")
  if self.DynamicMatIns then
    self.DynamicMatIns:SetScalarParameterValue("Progress", 0)
  end
  local validKeys = {}
  if type(ModuleKeys) == "table" then
    for _, k in ipairs(ModuleKeys) do
      if self:_isModuleKeyValid(k) then
        table.insert(validKeys, k)
      end
    end
  end
  if #validKeys == 0 then
    self.ModuleKeys = nil
    self.ModuleKey = nil
    self:Collapsed()
    return true
  end
  self.ModuleKeys = validKeys
  self._bUserPaused = false
  self.ModuleKey = self:_PickPrimaryModuleKey()
  local bAllDownloaded = self:_IsAllModuleDownloaded()
  logerror(string.format("[LiteCommonDownload] InitModuleKeys count=%d primary=%s bAllDownloaded=%s", #validKeys, tostring(self.ModuleKey), tostring(bAllDownloaded)))
  self:RefreshState()
  if bAllDownloaded then
    self:CheckChildModuleState()
  end
  return bAllDownloaded
end

-- Original source @LiteCommonDownload.lua, lines 182-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_isModuleKeyValid]
LiteCommonDownload.isModuleKeyValid = function(self, moduleKey)
  if string.isempty(moduleKey) or moduleKey == "None" then
    loginfo("LiteCommonDownload:_isModuleKeyValid invalid,moduleKey:" .. tostring(moduleKey))
    return false
  end
  return true
end

-- Original source @LiteCommonDownload.lua, lines 190-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:InitByItemID]
LiteCommonDownload.InitByItemID = function(self, itemID)
  self:Collapsed()
  if not itemID then
    return
  end
  local moduleKey = Module.ExpansionPackCoordinator:GetDownloadCategary(itemID)
  if not self:_isModuleKeyValid(moduleKey) then
    return
  end
  local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(moduleKey)
  if not bDownloaded then
    self:InitModuleKey(moduleKey)
    self:SelfHitTestInvisible()
  end
end

-- Original source @LiteCommonDownload.lua, lines 208-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:OnDownloadBtnClicked]
LiteCommonDownload.OnDownloadBtnClicked = function(self)
  if not self:_isModuleKeyValid(self.ModuleKey) then
    return
  end
  if Module.ExpansionPackCoordinator:IsMobileOrMobileEditor() then
    local pufferInitSucceed = LiteDownloadManager:IsPufferInitSucceed()
    if pufferInitSucceed == false then
      logerror("[LiteCommonDownload] OnDownloadBtnClicked pufferInitSucceed == false")
      return
    end
  end
  if self.ModuleKeys and #self.ModuleKeys > 0 and REGION_OVERSEAS then
    for _, k in ipairs(self.ModuleKeys) do
      if Module.ExpansionPackCoordinator:IsDownloadingByModuleName(k) or Module.ExpansionPackCoordinator:IsWaitingByModuleName(k) then
        Module.ExpansionPackCoordinator:PauseByModuleName(k)
        self._bUserPaused = true
        self:RefreshState()
        return
      end
    end
    self._bUserPaused = false
    for _, k in ipairs(self.ModuleKeys) do
      if not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(k) then
        Module.ExpansionPackCoordinator:DownloadByModuleName(k)
        self.ModuleKey = k
        break
      end
    end
    self:RefreshState()
    return
  end
  local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(self.ModuleKey)
  if bDownloaded then
    return
  end
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  local isWaiting = Module.ExpansionPackCoordinator:IsWaitingByModuleName(self.ModuleKey)
  if isDownloading or isWaiting then
    Module.ExpansionPackCoordinator:PauseByModuleName(self.ModuleKey)
  else
    Module.ExpansionPackCoordinator:DownloadByModuleName(self.ModuleKey)
  end
  self:RefreshState()
end

-- Original source @LiteCommonDownload.lua, lines 263-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:RefreshState]
LiteCommonDownload.RefreshState = function(self)
  if self.ModuleKeys and #self.ModuleKeys > 0 and REGION_OVERSEAS then
    if self:_IsAllModuleDownloaded() then
      self:CheckChildModuleState()
      return
    end
    local agg
    if Module.ExpansionPackCoordinator:IsMobileOrMobileEditor() then
      agg = LiteDownloadManager:GetAggregatedDownloadProgressInfo(self.ModuleKeys)
    else
      agg = {
        NowSize = 0,
        TotalSize = 0,
        Percent = 0,
        AllDownloaded = true,
        AnyDownloading = false,
        AnyWaiting = false,
        AnyCheckingMD5 = false
      }
      for _, mk in ipairs(self.ModuleKeys) do
        local p = Module.ExpansionPackCoordinator:GetDownloadProgressInfoByModuleName(mk) or {}
        agg.NowSize = agg.NowSize + (p.NowSize or 0)
        agg.TotalSize = agg.TotalSize + (p.TotalSize or 0)
        if not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(mk) then
          agg.AllDownloaded = false
        end
        if Module.ExpansionPackCoordinator:IsDownloadingByModuleName(mk) then
          agg.AnyDownloading = true
        end
        if Module.ExpansionPackCoordinator:IsWaitingByModuleName(mk) then
          agg.AnyWaiting = true
        end
      end
      if 0 >= agg.TotalSize then
        agg.TotalSize = 1
      end
      agg.Percent = math.round(agg.NowSize / agg.TotalSize * 1000) / 10
    end
    local bAnyDone = self:_IsAnyModuleDownloaded()
    local bAnyActive = agg.AnyDownloading or agg.AnyWaiting or bAnyDone and not agg.AllDownloaded and not self._bUserPaused
    loginfo(string.format("[LiteCommonDownload] RefreshState(multi) bAnyActive=%s, AnyDownloading=%s, AnyWaiting=%s, bAnyDone=%s, AllDownloaded=%s, _bUserPaused=%s, Percent=%s, primary=%s", tostring(bAnyActive), tostring(agg.AnyDownloading), tostring(agg.AnyWaiting), tostring(bAnyDone), tostring(agg.AllDownloaded), tostring(self._bUserPaused), tostring(agg.Percent), tostring(self.ModuleKey)))
    if bAnyActive then
      self:SetUIStyle(true)
      local percent = agg.Percent or 0
      if self.DynamicMatIns then
        self.DynamicMatIns:SetScalarParameterValue("Progress", percent / 100)
      end
      self._wtDownloadProgressText:SetText(percent .. "%")
      if agg.AnyCheckingMD5 and agg.NowSize >= agg.TotalSize then
        self._wtDownloadText:SetText(LitePackageConfig.Loc.LITE_PAK_IN_MD5_CHECK_OR_COMBINE)
      else
        local showProgressInfo = string.format(LitePackageConfig.Loc.LiteCommonDownload_Downloading, agg.NowSize / LiteCommonDownloadMBNum, agg.TotalSize / LiteCommonDownloadMBNum)
        self._wtDownloadText:SetText(showProgressInfo)
      end
    else
      self._wtDownloadText:SetText(LitePackageConfig.Loc.LiteCommonDownload_Normal)
      self:SetUIStyle(false)
    end
    self.ModuleKey = self:_PickPrimaryModuleKey()
    return
  end
  if not self:_isModuleKeyValid(self.ModuleKey) then
    return
  end
  local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(self.ModuleKey)
  if bDownloaded then
    self:CheckChildModuleState()
    return
  end
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  local isWaiting = Module.ExpansionPackCoordinator:IsWaitingByModuleName(self.ModuleKey)
  if isDownloading then
    self:SetUIStyle(true)
    local nowSize = 0
    local totalSize = 0
    local bNowCheckMD5 = false
    if Module.ExpansionPackCoordinator:IsMobileOrMobileEditor() then
      local realTotalSize = LiteDownloadManager:GetCachRealTotalSize(self.ModuleKey)
      local realtodownloadSize = LiteDownloadManager:GetRemainderSizeByModuleName(self.ModuleKey)
      totalSize = Module.ExpansionPackCoordinator:GetTotalSizeByModuleName(self.ModuleKey)
      loginfo(string.format("[LiteCommonDownload] RefreshState realTotalSize:%s realtodownloadSize:%s totalSize:%s", realTotalSize, realtodownloadSize, totalSize))
      if 0 < realTotalSize and self.NowTotalSize == nil then
        self.NowTotalSize = realTotalSize
      end
      if self.NowTotalSize ~= nil then
        totalSize = self.NowTotalSize
      end
      if self.NowTotalSize ~= nil and realtodownloadSize < self.NowTotalSize then
        nowSize = self.NowTotalSize - realtodownloadSize
      end
      if realtodownloadSize <= 0 then
        bNowCheckMD5 = true
      end
    else
      local progressInfo = Module.ExpansionPackCoordinator:GetDownloadProgressInfoByModuleName(self.ModuleKey)
      nowSize = progressInfo.NowSize
      totalSize = progressInfo.TotalSize
    end
    if totalSize == 0 then
      totalSize = 1
    end
    local percent = math.round(nowSize / totalSize * 1000) / 10
    if self.DynamicMatIns then
      self.DynamicMatIns:SetScalarParameterValue("Progress", percent / 100)
    end
    self._wtDownloadProgressText:SetText(percent .. "%")
    if bNowCheckMD5 == false then
      local showProgressInfo = string.format(LitePackageConfig.Loc.LiteCommonDownload_Downloading, nowSize / LiteCommonDownloadMBNum, totalSize / LiteCommonDownloadMBNum)
      self._wtDownloadText:SetText(showProgressInfo)
    else
      self._wtDownloadText:SetText(LitePackageConfig.Loc.LITE_PAK_IN_MD5_CHECK_OR_COMBINE)
    end
  else
    self.NowTotalSize = nil
    if Module.ExpansionPackCoordinator:IsInitiatingInstallByModuleName(self.ModuleKey) then
      self._wtDownloadText:SetText(Module.ExpansionPackCoordinator.Config.Loc.ExpansionPackInitiatingInstall)
    else
      self._wtDownloadText:SetText(LitePackageConfig.Loc.LiteCommonDownload_Normal)
    end
    if Module.ExpansionPackCoordinator:IsMobileOrMobileEditor() then
      LiteDownloadManager:SetCachRealTotalSize(self.ModuleKey)
    end
    self:SetUIStyle(false)
  end
end

-- Original source @LiteCommonDownload.lua, lines 399-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:InitModuleKey]
LiteCommonDownload.InitModuleKey = function(self, ModuleKey)
  self._wtDownloadProgressText:SetText("")
  self._wtDownloadText:SetText("")
  if self.DynamicMatIns then
    self.DynamicMatIns:SetScalarParameterValue("Progress", 0)
  end
  if not self:_isModuleKeyValid(ModuleKey) then
    self:Collapsed()
    return true
  end
  self.ModuleKeys = nil
  self.ModuleKey = ModuleKey
  local bDownloaded = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(self.ModuleKey) == EPufferDownloadState.Ready
  logerror("[LiteCommonDownload] InitModuleKey self.ModuleKey:" .. self.ModuleKey .. ", bDownloaded:" .. tostring(bDownloaded))
  self:RefreshState()
  if bDownloaded then
    self:CheckChildModuleState()
  end
  return bDownloaded
end

-- Original source @LiteCommonDownload.lua, lines 423-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:ModuleDownloadResult]
LiteCommonDownload.ModuleDownloadResult = function(self, ModuleKey, bDownloaded, errorCode)
  if self:_IsTrackingModuleKey(ModuleKey) then
    if errorCode == 203423772 or errorCode == 327708 then
      Module.CommonTips:ShowSimpleTip(string.format(LitePackageConfig.Loc.PUFFER_ERROR_TIP_CODE_SPACE_NOT_ENOUGH, errorCode))
    end
    logerror("[LiteCommonDownload] ModuleDownloadResult errorCode:" .. tostring(errorCode))
  end
  if bDownloaded then
    logerror("[LiteCommonDownload] ModuleDownloadResult ModuleKey " .. ModuleKey .. " bDownloaded:" .. tostring(bDownloaded))
    LiteDownloadManager:CheckToCalcChildModuleState()
    LitePackageConfig.evtDownloadManagerNtfModuleStateMaybeChanged:Invoke(ModuleKey, bDownloaded)
    if REGION_OVERSEAS and self.ModuleKeys and self:_IsTrackingModuleKey(ModuleKey) and not self:_IsAllModuleDownloaded() then
      local nextKey = self:_PickPrimaryModuleKey()
      if nextKey and not Module.ExpansionPackCoordinator:IsDownloadedByModuleName(nextKey) and not Module.ExpansionPackCoordinator:IsDownloadingByModuleName(nextKey) and not Module.ExpansionPackCoordinator:IsWaitingByModuleName(nextKey) then
        Module.ExpansionPackCoordinator:DownloadByModuleName(nextKey)
        self.ModuleKey = nextKey
        logerror("[LiteCommonDownload] relay download next key: " .. tostring(nextKey))
      end
    end
  end
end

-- Original source @LiteCommonDownload.lua, lines 452-466.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:DownloadManagerNtfModuleCheckResult]
LiteCommonDownload.DownloadManagerNtfModuleCheckResult = function(self, ModuleKey, bIsDownloaded, nowSize, totalSize, errorcode)
  if self:_IsTrackingModuleKey(ModuleKey) then
    local modulestate = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(ModuleKey)
    if self.ModuleKeys == nil then
      self:RefreshState()
    end
    self:CheckChildModuleState()
    if modulestate ~= 2 then
      LitePackageConfig.evtDownloadManagerNtfModuleStateMaybeChanged:Invoke(ModuleKey, bIsDownloaded)
    end
  end
end

-- Original source @LiteCommonDownload.lua, lines 468-500.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:CheckChildModuleState]
LiteCommonDownload.CheckChildModuleState = function(self)
  if not Module.ExpansionPackCoordinator:IsMobileOrMobileEditor() then
    return
  end
  local keysToCheck = {}
  if self.ModuleKeys then
    for _, k in ipairs(self.ModuleKeys) do
      if self:_isModuleKeyValid(k) then
        table.insert(keysToCheck, k)
      end
    end
  elseif self:_isModuleKeyValid(self.ModuleKey) then
    table.insert(keysToCheck, self.ModuleKey)
  end
  for _, mk in ipairs(keysToCheck) do
    local modulestate = LiteDownloadManager:GetModuleStateByModuleName(mk)
    if modulestate == 1 then
      local childModules = LiteDownloadManager:GetRegisterRuntimeChildModules(mk)
      if childModules ~= nil then
        for index, childModule in ipairs(childModules) do
          local childModuleState = LiteDownloadManager:GetModuleStateByModuleName(childModule)
          if childModuleState ~= 1 then
            LiteDownloadManager:CheckModuleAsyncWithQueue(childModule)
            logerror("[LiteCommonDownload] CheckChildModuleState CheckModuleAsyncWithQueue childModule:" .. childModule)
          end
        end
      end
    end
  end
end

-- Original source @LiteCommonDownload.lua, lines 502-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_OnShareBeforeScreenshot]
LiteCommonDownload.OnShareBeforeScreenshot = function(self)
  self._wtDownloadBtn:Collapsed()
end

-- Original source @LiteCommonDownload.lua, lines 506-508.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_OnShareAfterScreenshot]
LiteCommonDownload.OnShareAfterScreenshot = function(self)
  self._wtDownloadBtn:Visible()
end

-- Original source @LiteCommonDownload.lua, lines 512-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:SetUIPositionType]
LiteCommonDownload.SetUIPositionType = function(self, type, OutFrameProcessing, ShowBg)
  OutFrameProcessing = setdefault(OutFrameProcessing, false)
  ShowBg = setdefault(ShowBg, false)
  self:SetPositionType(type, OutFrameProcessing, ShowBg)
end

-- Original source @LiteCommonDownload.lua, lines 519-521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:SetUIStyle]
LiteCommonDownload.SetUIStyle = function(self, bIsDownloading)
  self:SetType(bIsDownloading)
end

-- Original source @LiteCommonDownload.lua, lines 523-544.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_InitializeGamepadFeature]
LiteCommonDownload.InitializeGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._wtGamepadKeyIcon == nil then
    self._wtGamepadKeyIcon = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
  end
  if self._wtGamepadKeyIcon then
    self._wtGamepadKeyIcon:SelfHitTestInvisible()
    self._wtGamepadKeyIcon:SetOnlyDisplayOnGamepad(true)
    self._wtGamepadKeyIcon:InitByDisplayInputActionName("DownloadRes_Gamepad", true, 0, false)
    if not self._DownloadResHandle then
      self._DownloadResHandle = self:AddInputActionBinding("DownloadRes_Gamepad", EInputEvent.IE_Pressed, self.OnDownloadBtnClicked, self, EDisplayInputActionPriority.UI_Stack)
      self._wtGamepadKeyIcon:BP_ShowHoldProgressBarTips(true)
      self:AddHoldInputActionProgressedBinding(self._DownloadResHandle, self.OnConfirmBtnInLongPressing, self)
      self:AddHoldInputActionReleaseBinding(self._DownloadResHandle, self.OnConfirmBtnLongPressFinished, self)
    end
  end
end

-- Original source @LiteCommonDownload.lua, lines 546-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:_DisableGamepadFeature]
LiteCommonDownload.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._DownloadResHandle then
    self:RemoveInputActionBinding(self._DownloadResHandle)
    self._DownloadResHandle = nil
  end
end

-- Original source @LiteCommonDownload.lua, lines 556-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:OnConfirmBtnInLongPressing]
LiteCommonDownload.OnConfirmBtnInLongPressing = function(self, Percent)
  if self._wtGamepadKeyIcon then
    self._wtGamepadKeyIcon:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @LiteCommonDownload.lua, lines 562-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteCommonDownload][string:OnConfirmBtnLongPressFinished]
LiteCommonDownload.OnConfirmBtnLongPressFinished = function(self)
  if self._wtGamepadKeyIcon then
    self._wtGamepadKeyIcon:BP_UpdateProgressBar(0)
  end
end

return LiteCommonDownload
