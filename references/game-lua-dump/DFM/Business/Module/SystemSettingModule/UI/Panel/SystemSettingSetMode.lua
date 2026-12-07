-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode
-- Debug sources: @SystemSettingSetMode.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingSetMode = {}

-- Original source @SystemSettingSetMode.lua, lines 14-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:Ctor]
SystemSettingSetMode.Ctor = function(self)
  self._SOLModeItem = self:Wnd("WBP_SetUp_ModeItem", UIWidgetBase)
  self._SOLModeItemBG = self._SOLModeItem:Wnd("DFImage_bg", UIWidgetBase)
  self._SOLModeItem:Wnd("DFButton_0", UIButton):Event("Onclicked", self._OnSelectSOLMode, self)
  self._SOLDownloadItem = self._SOLModeItem:Wnd("WBP_CommonDownload", LiteCommonDownload)
  self._SOLDownloadItem:Wnd("DFMButton_DownloadBtn", UIButton):RemoveEvent("OnClicked")
  self._SOLDownloadItem:Wnd("DFMButton_DownloadBtn", UIButton):Event("Onclicked", self._OnClickedDownloadBtnSOL, self)
  self._MPModeItem = self:Wnd("WBP_SetUp_ModeItem_1", UIWidgetBase)
  self._MPModeItemBG = self._MPModeItem:Wnd("DFImage_bg", UIWidgetBase)
  self._MPModeItem:Wnd("DFButton_0", UIButton):Event("Onclicked", self._OnSelectMPMode, self)
  self._MPDownloadItem = self._MPModeItem:Wnd("WBP_CommonDownload", LiteCommonDownload)
  self._MPDownloadItem:Wnd("DFMButton_DownloadBtn", UIButton):RemoveEvent("OnClicked")
  self._MPDownloadItem:Wnd("DFMButton_DownloadBtn", UIButton):Event("Onclicked", self._OnClickedDownloadBtnMP, self)
  self._wtMusicPlayerWidget = self:Wnd("WBP_MusicPlayer_Main", UIWidgetBase)
  self._wtMusicPlayerWidget:Visible()
  self._wtIdcDesc = self:Wnd("DFRichTextBlock", UITextBlock)
  self._wtSwitchIdcBtn = self:Wnd("SwitchIDCButton", UIButton)
  self._wtSwitchIdcBtn:Event("OnClicked", self.OpenSwitchIDCPanel, self)
end

-- Original source @SystemSettingSetMode.lua, lines 42-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:OnShowBegin]
SystemSettingSetMode.OnShowBegin = function(self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._RefreshDownloadBtn, self)
  self:AddLuaEvent(Module.NetworkBusiness.Config.Events.evtOnIdcConfirmBtnClicked, self._RefreshIdcInfo, self)
  self._gameMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if self._gameMode == EArmedForceMode.SOL then
    self._SOLModeItem:SetType(1)
    self._SOLModeItemBG:Collapsed()
  elseif self._gameMode == EArmedForceMode.MP then
    self._MPModeItem:SetType(1)
    self._MPModeItemBG:Collapsed()
  end
  self._SOLModeItem:SetLocked(not Module.GameMode:IsModeUnlocked(EArmedForceMode.SOL))
  self._MPModeItem:SetLocked(not Module.GameMode:IsModeUnlocked(EArmedForceMode.MP))
  self:_RefreshDownloadBtn()
  self._wtMusicPlayerWidget:RefreshView()
  self._wtMusicPlayerWidget:SetParentWidget(self)
  self:_UpdateIdcInfo()
end

-- Original source @SystemSettingSetMode.lua, lines 64-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:OnShow]
SystemSettingSetMode.OnShow = function(self)
end

-- Original source @SystemSettingSetMode.lua, lines 68-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:_OnSelectSOLMode]
SystemSettingSetMode.OnSelectSOLMode = function(self)
  local function fOnConfirmCallBack()
    Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.SOL)
  end

  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if self._gameMode == EArmedForceMode.SOL and Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow, EMainFlowStageType.SOL) then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.ModeSelect.AlreadyIn)
    return
  end
  if not Module.GameMode:IsModeUnlocked(EArmedForceMode.SOL) then
    local unlockConfig = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(SwitchSystemID.SwitchSyetemLobbyEntranceSOL)
    if unlockConfig and unlockConfig.unlock_timestamp ~= 0 then
      local unlockTimestamp = Module.ModuleSwitcher:GetSystemEnableTime(SwitchSystemID.SwitchSyetemLobbyEntranceSOL)
      if unlockTimestamp then
        Module.CommonTips:ShowSimpleTip(string.format(Module.IrisSafeHouse.Config.Loc.ModeLockedTip, TimeUtil.TransUnixTimestamp2YYMMDDHHMMSSString(unlockTimestamp + TimeUtil.GetTimeOffsetInSeconds())))
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.SOLLockReasonForOld)
    end
    return
  end
  local solModuelName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
  local bDownloaded = self._SOLDownloadItem:InitModuleKey(solModuelName)
  if not bDownloaded then
    self:_OnClickedDownloadBtnSOL()
    return
  end
  Module.CommonTips:ShowConfirmWindow(string.format(Module.SystemSetting.Config.Loc.ModeSelect.Confirm, tostring(Module.SystemSetting.Config.Loc.ModeSelect.SOL)), fOnConfirmCallBack)
end

-- Original source @SystemSettingSetMode.lua, lines 101-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:_OnSelectMPMode]
SystemSettingSetMode.OnSelectMPMode = function(self)
  local function fOnConfirmCallBack()
    Module.GameMode:TrySwitchMode(Module.GameMode.Config.ESwitchMode.MP)
  end

  if self._gameMode == EArmedForceMode.MP then
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.ModeSelect.AlreadyIn)
    return
  end
  if not Module.GameMode:IsModeUnlocked(EArmedForceMode.MP) then
    local unlockConfig = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(SwitchSystemID.SwitchSyetemLobbyEntranceMP)
    if unlockConfig and unlockConfig.unlock_timestamp ~= 0 then
      local unlockTimestamp = Module.ModuleSwitcher:GetSystemEnableTime(SwitchSystemID.SwitchSyetemLobbyEntranceMP)
      if unlockTimestamp then
        Module.CommonTips:ShowSimpleTip(string.format(Module.IrisSafeHouse.Config.Loc.ModeLockedTip, TimeUtil.TransUnixTimestamp2YYMMDDHHMMSSString(unlockTimestamp + TimeUtil.GetTimeOffsetInSeconds())))
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.IrisSafeHouse.Config.Loc.SOLLockReasonForOld)
    end
    return
  end
  local mpModuelName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
  local bDownloaded = self._MPDownloadItem:InitModuleKey(mpModuelName)
  if not bDownloaded then
    self:_OnClickedDownloadBtnMP()
    return
  end
  Module.CommonTips:ShowConfirmWindow(string.format(Module.SystemSetting.Config.Loc.ModeSelect.Confirm, tostring(Module.SystemSetting.Config.Loc.ModeSelect.MP)), fOnConfirmCallBack)
end

-- Original source @SystemSettingSetMode.lua, lines 134-170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:_OnClickedDownloadBtnSOL]
SystemSettingSetMode.OnClickedDownloadBtnSOL = function(self)
  if not self._SOLDownloadItem then
    return
  end
  local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(self._SOLDownloadItem.ModuleKey)
  local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(self._SOLDownloadItem.ModuleKey)
  local isWaiting = LiteDownloadManager:IsWaitingByModuleName(self._SOLDownloadItem.ModuleKey)
  if isDownloading or isWaiting then
    LiteDownloadManager:CancelByModuleName(self._SOLDownloadItem.ModuleKey)
  elseif not bDownloaded then
    local function fConfirm()
      if self._SOLDownloadItem.ModuleKey == nil or self._SOLDownloadItem.ModuleKey == "" then
        return
      end
      local pufferInitSucceed = LiteDownloadManager:IsPufferInitSucceed()
      if pufferInitSucceed == false then
        logerror("[LiteCommonDownload] OnDownloadBtnClicked pufferInitSucceed == false")
        return
      end
      self:CheckSpaceAndDownload(self._SOLDownloadItem.ModuleKey)
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.LitePOPToTipsDownloadSOL)
    end
    
    local LiteDownloadMBNum = 1048576
    local mainTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ModeResourceDownloadTip, Module.IrisSafeHouse.Config.Loc.IrisModeTitle)
    local showStr = string.format("%.1fMB", LiteDownloadManager:GetRemainderSizeByModuleName(self._SOLDownloadItem.ModuleKey) / LiteDownloadMBNum)
    local secondTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ResourceDownloadDetail, showStr)
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, nil, nil, mainTitle, secondTitle, false, fConfirm)
  else
    return
  end
  self._SOLDownloadItem:RefreshState()
end

-- Original source @SystemSettingSetMode.lua, lines 172-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:_OnClickedDownloadBtnMP]
SystemSettingSetMode.OnClickedDownloadBtnMP = function(self)
  if not self._MPDownloadItem then
    return
  end
  local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(self._MPDownloadItem.ModuleKey)
  local isDownloading = LiteDownloadManager:IsDownloadingByModuleName(self._MPDownloadItem.ModuleKey)
  local isWaiting = LiteDownloadManager:IsWaitingByModuleName(self._MPDownloadItem.ModuleKey)
  if isDownloading or isWaiting then
    LiteDownloadManager:CancelByModuleName(self._MPDownloadItem.ModuleKey)
  elseif not bDownloaded then
    local function fConfirm()
      if self._MPDownloadItem.ModuleKey == nil or self._MPDownloadItem.ModuleKey == "" then
        return
      end
      local pufferInitSucceed = LiteDownloadManager:IsPufferInitSucceed()
      if pufferInitSucceed == false then
        logerror("[LiteCommonDownload] OnDownloadBtnClicked pufferInitSucceed == false")
        return
      end
      self:CheckSpaceAndDownload(self._MPDownloadItem.ModuleKey)
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.LitePOPToTipsDownloadMP)
    end
    
    local LiteDownloadMBNum = 1048576
    local mainTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ModeResourceDownloadTip, Module.IrisSafeHouse.Config.Loc.BFModeTitle)
    local showStr = string.format("%.1fMB", LiteDownloadManager:GetRemainderSizeByModuleName(self._MPDownloadItem.ModuleKey) / LiteDownloadMBNum)
    local secondTitle = StringUtil.SequentialFormat(Module.LitePackage.Config.Loc.ResourceDownloadDetail, showStr)
    Facade.UIManager:AsyncShowUI(UIName2ID.SandBoxMapSOLMoneyLimitWindow, nil, nil, mainTitle, secondTitle, false, fConfirm)
  else
    return
  end
  self._MPDownloadItem:RefreshState()
end

-- Original source @SystemSettingSetMode.lua, lines 211-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:_RefreshDownloadBtn]
SystemSettingSetMode.RefreshDownloadBtn = function(self)
  if self._SOLDownloadItem then
    self._SOLDownloadItem:Collapsed()
    local solModuelName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.SOLModule)
    local bDownloadedSOL = self._SOLDownloadItem:InitModuleKey(solModuelName)
    if not bDownloadedSOL then
      self._SOLDownloadItem:Visible()
    end
  end
  if self._MPDownloadItem then
    self._MPDownloadItem:Collapsed()
    local mpModuelName = LiteDownloadManager:GetSystemDownloadModuleName(EDownloadSystem.MPModule)
    local bDownloadedMP = self._MPDownloadItem:InitModuleKey(mpModuelName)
    if not bDownloadedMP then
      self._MPDownloadItem:Visible()
    end
  end
end

-- Original source @SystemSettingSetMode.lua, lines 230-233.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:OnHide]
SystemSettingSetMode.OnHide = function(self)
  self:RemoveLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._RefreshDownloadBtn, self)
  self:RemoveLuaEvent(Module.NetworkBusiness.Config.Events.evtOnIdcConfirmBtnClicked, self._RefreshIdcInfo, self)
end

-- Original source @SystemSettingSetMode.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:OpenSwitchIDCPanel]
SystemSettingSetMode.OpenSwitchIDCPanel = function(self)
  Module.NetworkBusiness:OpenSwitchIDCPanel()
end

-- Original source @SystemSettingSetMode.lua, lines 243-265.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:_UpdateIdcInfo]
SystemSettingSetMode.UpdateIdcInfo = function(self)
  local bEnableSwitch = Module.NetworkBusiness:IsEnableSwitchIDC()
  if bEnableSwitch then
    if isvalid(self._wtIdcDesc) then
      self._wtIdcDesc:Visible()
    end
    if isvalid(self._wtSwitchIdcBtn) then
      self._wtSwitchIdcBtn:Visible()
    end
    local callback = CreateCallBack(function(self, res)
      if res and self then
        local desc = Module.NetworkBusiness:GetIdcDesc(res.match_area, res.rtt)
        if isvalid(self._wtIdcDesc) then
          self._wtIdcDesc:SetText(desc)
        end
      end
    end, self)
    Module.NetworkBusiness:GetSelectIdcInfo(callback)
  else
    self._wtIdcDesc:Collapsed()
    self._wtSwitchIdcBtn:Collapsed()
  end
end

-- Original source @SystemSettingSetMode.lua, lines 267-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:_RefreshIdcInfo]
SystemSettingSetMode.RefreshIdcInfo = function(self)
  logerror("[SystemSettingSetMode] _RefreshIdcInfo")
  Timer.DelayCall(1, function()
    self:_UpdateIdcInfo()
  end)
end

-- Original source @SystemSettingSetMode.lua, lines 274-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingSetMode][string:CheckSpaceAndDownload]
SystemSettingSetMode.CheckSpaceAndDownload = function(self, moduleKey)
  local WIFI_DOWNLOAD_SPACE_GB = 3
  local LiteDownloadGBNum = 1073741824
  local freeSpace = LiteDownloadManager:GetDeviceFreeSpace()
  local spaceGB = freeSpace / LiteDownloadGBNum
  local nowSize = LiteDownloadManager:GetNowSizeByModuleName(moduleKey)
  local totalSize = LiteDownloadManager:GetTotalSizeByModuleName(moduleKey)
  local questSize = (totalSize - nowSize) / LiteDownloadGBNum
  if spaceGB < WIFI_DOWNLOAD_SPACE_GB + questSize then
    local function confirmHandle()
    end
    
    LogAnalysisTool.SignButtonClicked(10200001)
    local content = Module.LitePackage.Config.Loc.LITE_DOWNLOAD_CHECK_SPACE_NOT_ENOUGH
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(content, confirmHandle, nil)
  else
    LiteDownloadManager:DownloadByModuleName(moduleKey)
  end
end

return SystemSettingSetMode
