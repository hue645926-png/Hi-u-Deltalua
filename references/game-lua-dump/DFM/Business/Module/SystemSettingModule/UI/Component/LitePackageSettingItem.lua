-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem
-- Debug sources: @LitePackageSettingItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LitePackageSettingItem = {}

-- Original source @LitePackageSettingItem.lua, lines 11-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:Ctor]
LitePackageSettingItem.Ctor = function(self)
  self._icon = self:Wnd("Image_Icon", UIImage)
  self._wtQuestName = self:Wnd("TextBlock_QuestName", UITextBlock)
  self.DownloadPercentBar = self:Wnd("DFProgressBar_DownloadPercent", UIProgressBar)
  self._wtDownloadingSize = self:Wnd("TextBlock_NormalSize", UITextBlock)
  self._wtNormalDownloadBtn = self:Wnd("DFButton_Download", UIButton)
  self._wtNormalDownloadBtn:Event("OnClicked", self._OnDownloadBtnClick, self)
  self._wtDleteBtn = self:Wnd("Button_86", UIWidgetBase)
  self._wtDleteBtn:Event("OnClicked", self._OnDleteBtnClick, self)
end

-- Original source @LitePackageSettingItem.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:OnShow]
LitePackageSettingItem.OnShow = function(self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleCheckResult, self.OnDownloadManagerNtfModuleCheckResult, self)
end

-- Original source @LitePackageSettingItem.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:OnHide]
LitePackageSettingItem.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @LitePackageSettingItem.lua, lines 35-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:RefreshItem]
LitePackageSettingItem.RefreshItem = function(self, liteDownloadConfig)
  self.tickTime = 0
  self._wtQuestName:SetText(liteDownloadConfig.QuestName)
  self.ModuleKey = liteDownloadConfig.ModuleKey
  if liteDownloadConfig.PostName ~= nil and liteDownloadConfig.PostName ~= "" then
    self._icon:AsyncSetImagePath(liteDownloadConfig.PostName)
  end
  self:RefreshState()
  LuaTickController:Get():RemoveTick(self)
  LuaTickController:Get():RegisterTick(self)
end

-- Original source @LitePackageSettingItem.lua, lines 49-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:Update]
LitePackageSettingItem.Update = function(self, delta)
  self.tickTime = self.tickTime + delta
  if self.tickTime > 0.1 then
    self.tickTime = 0
    self:RefreshState()
  end
end

-- Original source @LitePackageSettingItem.lua, lines 57-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:RefreshState]
LitePackageSettingItem.RefreshState = function(self)
  local pufferInitSucceed = LiteDownloadManager:IsPufferInitSucceed()
  if pufferInitSucceed == false then
    self:BP_SetStyle(1)
    self._wtDownloadingSize:SetText("puffer is initializing.")
    return
  end
  local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(self.ModuleKey)
  if bDownloaded then
    self:BP_SetStyle(0)
    LuaTickController:Get():RemoveTick(self)
  else
    local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(self.ModuleKey)
    local isWaiting = LiteDownloadManager:IsWaitingByModuleName(self.ModuleKey)
    local nowSize = LiteDownloadManager:GetNowSizeByModuleName(self.ModuleKey)
    local totalSize = LiteDownloadManager:GetTotalSizeByModuleName(self.ModuleKey)
    if totalSize == nil or totalSize <= 0 then
      self:BP_SetStyle(1)
      self._wtDownloadingSize:SetText("- / -MB")
      return
    end
    local percent = math.round(nowSize / totalSize * 1000) / 1000
    if percent < 0.01 then
      self._wtDownloadingSize:SetText("- / -MB")
    end
    if isDownloading then
      self:BP_SetStyle(2)
      local downloadSpeed = LiteDownloadManager:GetDownlaodSpeed()
      local showStr = string.format("%.1f / %.1fMB %.1f  mb/s", nowSize / LiteDownloadMBNum, totalSize / LiteDownloadMBNum, downloadSpeed / 1024 / 1024)
      self._wtDownloadingSize:SetText(showStr)
      if self.DownloadPercentBar ~= nil then
        self.DownloadPercentBar:SetPercent(percent)
      end
    elseif isWaiting then
      self:BP_SetStyle(3)
      self._wtDownloadingSize:SetText("waitting...")
      if self.DownloadPercentBar ~= nil then
        self.DownloadPercentBar:SetPercent(percent)
      end
    else
      self:BP_SetStyle(1)
      local percentShow = math.round(nowSize / totalSize * 1000) / 10
      local showStr = string.format("%.1f / %.1fMB (%.1f%%)", nowSize / LiteDownloadMBNum, totalSize / LiteDownloadMBNum, percentShow)
      self._wtDownloadingSize:SetText(showStr)
    end
  end
end

-- Original source @LitePackageSettingItem.lua, lines 113-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:_OnDownloadBtnClick]
LitePackageSettingItem.OnDownloadBtnClick = function(self)
  local pufferInitSucceed = LiteDownloadManager:IsPufferInitSucceed()
  if pufferInitSucceed == false then
    return
  end
  local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(self.ModuleKey)
  if bDownloaded then
    self:BP_SetStyle(0)
    return
  end
  local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(self.ModuleKey)
  local isWaiting = LiteDownloadManager:IsWaitingByModuleName(self.ModuleKey)
  if isDownloading or isWaiting then
    Module.LitePackage.Config.evtCancelBtnClick:Invoke(self.ModuleKey)
  else
    Module.LitePackage.Config.evtDownloadBtnClick:Invoke(self.ModuleKey)
  end
  self:RefreshState()
end

-- Original source @LitePackageSettingItem.lua, lines 137-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:_OnDeleteFileBtnClick]
LitePackageSettingItem.OnDeleteFileBtnClick = function(self)
  LiteDownloadManager:DeleteFileByModuleName(self.ModuleKey)
  self:RefreshState()
end

-- Original source @LitePackageSettingItem.lua, lines 142-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:_OnWaitingCancelBtnClick]
LitePackageSettingItem.OnWaitingCancelBtnClick = function(self)
  Module.LitePackage.Config.evtWaitingCancelBtnClick:Invoke(self.ModuleKey)
  self:RefreshState()
end

-- Original source @LitePackageSettingItem.lua, lines 147-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:_OnCancelBtnClick]
LitePackageSettingItem.OnCancelBtnClick = function(self)
  Module.LitePackage.Config.evtCancelBtnClick:Invoke(self.ModuleKey)
  self:RefreshState()
end

-- Original source @LitePackageSettingItem.lua, lines 152-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:_OnDleteBtnClick]
LitePackageSettingItem.OnDleteBtnClick = function(self)
  local callBack = CreateCallBack(self._DleteFile, self)
  Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.DleteFileTxt, callBack, nil, Module.SystemSetting.Config.Loc.CancleResetTxt, Module.SystemSetting.Config.Loc.EnterTxt)
end

-- Original source @LitePackageSettingItem.lua, lines 161-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:_DleteFile]
LitePackageSettingItem.DleteFile = function(self)
  Module.LitePackage.Config.evtDleteBtnClick:Invoke(self.ModuleKey)
  self:RefreshState()
end

-- Original source @LitePackageSettingItem.lua, lines 166-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Component.LitePackageSettingItem][string:OnDownloadManagerNtfModuleCheckResult]
LitePackageSettingItem.OnDownloadManagerNtfModuleCheckResult = function(self, moduleName, bDownloaded, nowSize, totalSize, errorCode)
  if moduleName == nil then
    return
  end
  if self.ModuleKey ~= nil and self.ModuleKey == moduleName then
    self:RefreshState()
  end
end

return LitePackageSettingItem
