-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel
-- Debug sources: @SystemSettingLitePackagePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingLitePackagePanel = {}

-- Original source @SystemSettingLitePackagePanel.lua, lines 32-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:Ctor]
SystemSettingLitePackagePanel.Ctor = function(self)
  self._wtUniformGridPanelWrapBox = self:Wnd("WrapBox_Download_Recommend", UIWidgetBase)
  self._wtUniformGridPanelWrapBoxMap = self:Wnd("WrapBox_Download_Map", UIWidgetBase)
  self._wtDownloadTitle = self:Wnd("WBP_TitleWithLine_C_1", UILightWidget)
  self._wtTitleDescBtn = self._wtDownloadTitle:Wnd("wtDescBtn", UIWidgetBase)
  self._wtHDResourceTipAnchor = UIUtil.WndTipsAnchor(self._wtDownloadTitle, "DFTipsAnchor_58", self._OnShowCDTips, self._OnHideCDTips, self)
  self._wtDownloadHDResourceBtn = self:Wnd("WBP_SetUpComponent_TwoBtn_WithIcon", SettingBtn)
  self._wtDeleteBtn = self:Wnd("wtCloudBtn", UIButton)
  self._wtDeleteBtn:Event("OnClicked", self._OnOpenDeletablePanelClick, self)
  self._wtDownLoadModeBtn = self:Wnd("WBP_SetUpComponent_ThreeBtnDragBox", SettingBtn)
  self.SortedDownloadTable = {}
  self.CategoryTable = {}
  self.DownloadDataInfo = {}
  self.LastHDState = EHDState.LowDefinition
  self._categoryPakItems = {}
  self:BindBtnEvent()
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 54-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:BindBtnEvent]
SystemSettingLitePackagePanel.BindBtnEvent = function(self)
  self._wtDownLoadModeBtn:SetBtnClickByIndex(1, self._OnSelectedDownloadType, self, EDownloadType.WifiOnly)
  self._wtDownLoadModeBtn:SetBtnClickByIndex(2, self._OnSelectedDownloadType, self, EDownloadType.DataAndWifi)
  self._wtDownLoadModeBtn:SetBtnClickByIndex(3, self._OnSelectedDownloadType, self, EDownloadType.Close)
  self._wtDownloadHDResourceBtn:SetBtnClickByIndex(1, self._OnDownloadHDResourceBtnClick, self, EHDState.LowDefinition)
  self._wtDownloadHDResourceBtn:SetBtnClickByIndex(2, self._OnDownloadHDResourceBtnClick, self, EHDState.HighDefinition)
  self._wtDownloadHDResourceBtn:SetSpecialBtnClick(self.OnDownloadHDBtnClick)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 64-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:InitDownloadBtn]
SystemSettingLitePackagePanel.InitDownloadBtn = function(self)
  self.LastDownloadMode = LitePackageLogic.GetDownloadType() - 1
  self._wtDownLoadModeBtn:InitSettingBtnByEume(LitePackageLogic.GetDownloadType() - 1)
  local state = self:CheckHDDownloadState()
  self._wtDownloadHDResourceBtn:SetSpecialBtnVisiable(state == EHDState.HighDefinition)
  self._wtDownloadHDResourceBtn:InitSettingBtnByEume(state)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 73-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:CheckHDDownloadState]
SystemSettingLitePackagePanel.CheckHDDownloadState = function(self)
  if LiteDownloadManager:IsDownloadingByModuleName("HDRuntimeCollection") or LiteDownloadManager:IsHDDownloadStatus() or LiteDownloadManager:IsHDBeginDownload() then
    self.LastHDState = EHDState.HighDefinition
    return EHDState.HighDefinition
  else
    self.LastHDState = EHDState.LowDefinition
    return EHDState.LowDefinition
  end
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:InitHDResourceBtn]
SystemSettingLitePackagePanel.InitHDResourceBtn = function(self)
  self._wtDownloadHDResourceBtn:SetBtnTxt(2, LitePackageConfig.Loc.LitePackageMainPanel_Download_HDResourceDownloaded)
  LiteDownloadManager:CheckHDCollectionHasbeenUpdate()
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 91-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:OnDownloadHDBtnClick]
SystemSettingLitePackagePanel.OnDownloadHDBtnClick = function(self)
  logerror("[SystemSettingLitePackagePanel] OnDownloadHDBtnClick")
  if LiteDownloadManager:IsDownloadingByModuleName("HDRuntimeCollection") then
    Facade.ConfigManager:SetBoolean("AutoBeginDownloadHD", false)
    LiteDownloadManager:CancelDownloadHDCollection()
  else
    local totalSize = Module.LitePackage:GetHDCollectionNeedDownloadSize()
    local freeSpace = LiteDownloadManager:GetDeviceFreeSpace()
    local spaceGB = freeSpace / LiteDownloadGBNum
    local questSize = totalSize / LiteDownloadGBNum
    if spaceGB < WIFI_DOWNLOAD_SPACE_GB + questSize then
      local function confirmHandle()
        Facade.ConfigManager:SetBoolean("AutoBeginDownloadHD", false)
        
        Module.SystemSetting.Config.Event.evtSettingPanelDownloadHDFailed:Invoke()
      end
      
      LogAnalysisTool.SignButtonClicked(10200001)
      local content = LitePackageConfig.Loc.LITE_DOWNLOAD_CHECK_SPACE_NOT_ENOUGH
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(content, confirmHandle, nil)
      return
    end
    LiteDownloadManager:DownloadHDCollection()
  end
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 118-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:_OnDownloadHDResourceBtnClick]
SystemSettingLitePackagePanel.OnDownloadHDResourceBtnClick = function(self, HDState)
  if HDState == EHDState.HighDefinition then
    self._wtDownloadHDResourceBtn:SetSpecialBtnVisiable(true)
    Module.LitePackage:SendDownloadSettingInfo("DefinitionChange", 1)
    if HDState ~= self.LastHDState then
      self:ChangeToHD()
    end
  else
    Module.LitePackage:SendDownloadSettingInfo("DefinitionChange", 4)
    self._wtDownloadHDResourceBtn:SetSpecialBtnVisiable(false)
    if HDState ~= self.LastHDState then
      if LiteDownloadManager:IsDownloadingByModuleName("HDRuntimeCollection") then
        Facade.ConfigManager:SetBoolean("AutoBeginDownloadHD", false)
        LiteDownloadManager:CancelDownloadHDCollection()
      end
      self:ChangeToLowDefination()
    end
  end
  self.LastHDState = HDState
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 140-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:ChangeToHD]
SystemSettingLitePackagePanel.ChangeToHD = function(self)
  local totalSize = Module.LitePackage:GetHDCollectionNeedDownloadSize()
  local freeSpace = LiteDownloadManager:GetDeviceFreeSpace()
  local spaceGB = freeSpace / LiteDownloadGBNum
  local questSize = totalSize / LiteDownloadGBNum
  if spaceGB < WIFI_DOWNLOAD_SPACE_GB + questSize then
    local function confirmHandle()
      Facade.ConfigManager:SetBoolean("AutoBeginDownloadHD", false)
      
      self:InitDownloadBtn()
    end
    
    LogAnalysisTool.SignButtonClicked(10200001)
    local content = LitePackageConfig.Loc.LITE_DOWNLOAD_CHECK_SPACE_NOT_ENOUGH
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(content, confirmHandle, nil)
    return
  end

  local function confirmHandle()
    Facade.ConfigManager:SetBoolean("AutoBeginDownloadHD", true)
    Facade.ConfigManager:SetBoolean("HasBeenDownloadHDSHE4", true)
    LiteDownloadManager:DownloadHDCollection()
    self.LastHDState = EHDState.HighDefinition
    Module.LitePackage:SendDownloadSettingInfo("DefinitionChange", 3)
  end

  local function cancelHandle()
    Facade.ConfigManager:SetBoolean("AutoBeginDownloadHD", false)
    self:InitDownloadBtn()
    Module.LitePackage:SendDownloadSettingInfo("DefinitionChange", 2)
  end

  LitePackageLogic.DownLoadWithCheck(string.format(LitePackageConfig.Loc.LitePackageMainPanel_Download_DownLoadResource, Module.LitePackage:GetSizeStr(totalSize)), confirmHandle, cancelHandle)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 177-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:ChangeToLowDefination]
SystemSettingLitePackagePanel.ChangeToLowDefination = function(self)
  local function confirmHandle()
    Facade.ConfigManager:SetBoolean("AutoBeginDownloadHD", false)
    
    Facade.ConfigManager:SetBoolean("HasBeenDownloadHDSHE4", false)
    self:ClearTimer()
    self.LastHDState = EHDState.LowDefinition
    LiteDownloadManager:SetDeleteHDRes(true)
    Module.LitePackage:SendDownloadSettingInfo("DefinitionChange", 6)
    if PLATFORM_IOS then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPAudio.GMTestCrash")
    else
      UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
    end
  end

  local function cancelHandle()
    self:InitDownloadBtn()
    Module.LitePackage:SendDownloadSettingInfo("DefinitionChange", 5)
  end

  local nowSize = LiteDownloadManager:GetHDResourceSize()
  LitePackageLogic.DownLoadWithCheck(string.format(LitePackageConfig.Loc.LitePackageMainPanel_Download_ChangeToLowDefination, Module.LitePackage:GetSizeStr(nowSize)), confirmHandle, cancelHandle)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 199-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:_OnOpenDeletablePanelClick]
SystemSettingLitePackagePanel.OnOpenDeletablePanelClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingLitePackageCleanUpPanel)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 208-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:_OnSelectedDownloadType]
SystemSettingLitePackagePanel.OnSelectedDownloadType = function(self, downloadType)
  if downloadType == EDownloadType.Close then
    if self.LastDownloadMode == downloadType then
      return
    end
    
    local function confirmHandle()
      Module.LitePackage:SendDownloadSettingInfo("DownLoadMode", downloadType)
      LitePackageLogic.SetDownloadType(downloadType)
      self.LastDownloadMode = downloadType
      if LiteDownloadManager:IsSupportLitePackage() then
        if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
          LiteDownloadManager:CancelAll()
          LiteDownloadManager:CheckWIFIDownloadQuests(1)
        elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
          LiteDownloadManager:CancelAll()
          LiteDownloadManager:CheckWIFIDownloadQuests(2)
        end
      end
    end
    
    local function cancelHandle()
      self._wtDownLoadModeBtn:InitSettingBtnByEume(self.LastDownloadMode)
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.LitePackage.Config.Loc.LitePackageMainPanel_Download_ConfirmSwitchDownloadMode, confirmHandle, cancelHandle)
    return
  else
    Module.LitePackage:SendDownloadSettingInfo("DownLoadMode", downloadType)
    LitePackageLogic.SetDownloadType(downloadType)
    self.LastDownloadMode = downloadType
    local netState = LiteDownloadManager:GetNetworkState()
    if downloadType == EDownloadType.WifiOnly and netState ~= 1 then
      LiteDownloadManager:CancelAll()
    end
    if LiteDownloadManager:IsSupportLitePackage() then
      local hasQuestDownloading = LiteDownloadManager:IsQuestDownloading()
      if hasQuestDownloading == false then
        if Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) then
          LiteDownloadManager:CheckWIFIDownloadQuests(1)
        elseif Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Lobby then
          LiteDownloadManager:CheckWIFIDownloadQuests(2)
        end
      end
    end
  end
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 258-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:OnOpen]
SystemSettingLitePackagePanel.OnOpen = function(self)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 261-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:OnShowBegin]
SystemSettingLitePackagePanel.OnShowBegin = function(self)
  self:AddListeners()
  self:RefreshData()
  self:RefreshUI()
  self:InitHDResourceBtn()
  self:InitDownloadBtn()
  self:AddTimer()
  if self._wtTitleDescBtn then
    self._wtTitleDescBtn:SelfHitTestInvisible()
  end
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 279-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:OnHide]
SystemSettingLitePackagePanel.OnHide = function(self)
  self:_OnHideCDTips()
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 284-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:OnClose]
SystemSettingLitePackagePanel.OnClose = function(self)
  LiteDownloadManager:CheckToCalcChildModuleState()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtUniformGridPanelWrapBox)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtUniformGridPanelWrapBoxMap)
  self._categoryPakItems = {}
  self:ClearTimer()
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 292-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:AddTimer]
SystemSettingLitePackagePanel.AddTimer = function(self)
  self.tickHandle = Timer:NewIns(0.5, 0)
  self.tickHandle:AddListener(function()
    self:RefreshHDDownloadState()
  end, self)
  self.tickHandle:Start()
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 300-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:ClearTimer]
SystemSettingLitePackagePanel.ClearTimer = function(self)
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
  end
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 307-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:RefreshHDDownloadState]
SystemSettingLitePackagePanel.RefreshHDDownloadState = function(self)
  local txt = LitePackageConfig.Loc.LitePackageMainPanel_Download_HDResourceDownloaded
  if LiteDownloadManager:IsDownloadingByModuleName("HDRuntimeCollection") then
    local nowSize = LiteDownloadManager:GetNowSizeByModuleName(LiteDownloadManager:GetHDCollectionModuleName()) / LiteDownloadMBNum
    local totalSize = LiteDownloadManager:GetTotalSizeByModuleName(LiteDownloadManager:GetHDCollectionModuleName()) / LiteDownloadMBNum
    local percent = math.round(nowSize / totalSize * 100)
    txt = string.format(LitePackageConfig.Loc.LitePackageMainPanel_Download_HDResourceDownloading, nowSize, totalSize, percent)
    self._wtDownloadHDResourceBtn:SetBtnRefImageIcon(2)
    self.bHDhasBeendownload = true
  elseif LiteDownloadManager:IsWaitingByModuleName("HDRuntimeCollection") then
    self._wtDownloadHDResourceBtn:SetBtnRefImageIcon(3)
  elseif LiteDownloadManager:IsDownloadedByModuleName("HDRuntimeCollection") == false then
    if self.bHDhasBeendownload == true then
      self._wtDownloadHDResourceBtn:SetBtnRefImageIcon(3)
    else
      self._wtDownloadHDResourceBtn:SetBtnRefImageIcon(1)
    end
  else
    self._wtDownloadHDResourceBtn:SetBtnRefImageIcon(-1)
    self:ClearTimer()
  end
  self._wtDownloadHDResourceBtn:SetBtnTxt(2, txt)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 335-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:RefreshData]
SystemSettingLitePackagePanel.RefreshData = function(self)
  if not LiteDownloadDataTable then
    LiteDownloadDataTable = Facade.TableManager:GetTable("LitePackageDownload")
  end
  if not LitePackCategoryTable then
    LitePackCategoryTable = Facade.TableManager:GetTable("LitePackageCategory")
  end
  self.CategoryTable = {}
  for _, v in pairs(LitePackCategoryTable) do
    local categoryTable = {}
    categoryTable.CategoryTitle = v.CategoryTitle
    categoryTable.ShowCategoryID = v.ShowCategoryID
    categoryTable.Priority = v.Priority
    categoryTable.Paks = {}
    for _, pak in pairs(LiteDownloadDataTable) do
      local pakTableItem = LitePackageDownloadTableItem:New(pak)
      pakTableItem.ModuleKey = self:SetPakModuleKey(pakTableItem.ModuleKey)
      if pakTableItem.ShowCategory == v.ShowCategoryID and pakTableItem.IsShow > 0 then
        table.insert(categoryTable.Paks, pakTableItem)
        if VersionUtil.IsShipping() and pakTableItem.MapOrModeDownload == 3 then
          table.remove(categoryTable.Paks)
        end
      end
      table.sort(categoryTable.Paks, function(a, b)
        return a.Priority > b.Priority
      end)
    end
    if categoryTable.Paks and #categoryTable.Paks > 0 then
      table.insert(self.CategoryTable, categoryTable)
    end
  end
  table.sort(self.CategoryTable, function(a, b)
    return a.Priority > b.Priority
  end)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 377-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:RefreshUI]
SystemSettingLitePackagePanel.RefreshUI = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtUniformGridPanelWrapBoxMap)
  self._categoryPakItems = {}
  local num_per_row = 2
  local i = 1
  for k, v in pairs(self.CategoryTable) do
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.LitePackageNormalItem, self._wtUniformGridPanelWrapBoxMap)
    local litePackageNormalItem = getfromweak(weakUIIns)
    if litePackageNormalItem and #v.Paks > 0 then
      litePackageNormalItem:RefreshItem(v, v.ShowCategoryID)
      litePackageNormalItem:SetPanelType(0)
      table.insert(self._categoryPakItems, litePackageNormalItem)
      local CellGridSlot = UWidgetLayoutLibrary.SlotAsUniformGridSlot(litePackageNormalItem)
      if CellGridSlot then
        CellGridSlot:SetRow(1)
        CellGridSlot:SetColumn(i)
        i = i + 1
      end
    end
  end
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 403-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:AddListeners]
SystemSettingLitePackagePanel.AddListeners = function(self)
  self:AddLuaEvent(LitePackageConfig.evtWaitingCancelBtnClick, self.OnItemWaitingCancelClick, self)
  self:AddLuaEvent(LitePackageConfig.evtCancelBtnClick, self.OnItemCancelClick, self)
  self:AddLuaEvent(LitePackageConfig.evtHDDownloadCollectionFinish, self.OnHDDownloadCollectionFinish, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSettingPanelDownloadHDFailed, self.OnSettingPanelDownloadHDFailed, self)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 413-415.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:OnItemWaitingCancelClick]
SystemSettingLitePackagePanel.OnItemWaitingCancelClick = function(self, moduleName)
  LiteDownloadManager:CancelByModuleName(moduleName)
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 421-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:OnHDDownloadCollectionFinish]
SystemSettingLitePackagePanel.OnHDDownloadCollectionFinish = function(self)
  self._wtDownloadHDResourceBtn:SetBtnRefImageIcon(-1)
  self._wtDownloadHDResourceBtn:SetBtnTxt(2, LitePackageConfig.Loc.LitePackageMainPanel_Download_HDResourceDownloaded)
  self:ClearTimer()
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 429-433.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:OnSettingPanelDownloadHDFailed]
SystemSettingLitePackagePanel.OnSettingPanelDownloadHDFailed = function(self)
  self.LastHDState = EHDState.LowDefinition
  self:InitDownloadBtn()
  loginfo("[SystemSettingLitePackagePanel] OnSettingPanelDownloadHDFailed")
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 435-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:SetPaksEnabled]
SystemSettingLitePackagePanel.SetPaksEnabled = function(self, bEnabled)
  for _, categoryItem in pairs(self._categoryPakItems) do
    categoryItem:SetIsEnabled(bEnabled)
  end
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 442-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:_OnShowCDTips]
SystemSettingLitePackagePanel.OnShowCDTips = function(self)
  if not self._cdTipHandle then
    self._cdTipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(LitePackageConfig.Loc.LitePackageMainPanel_Download_DownloadResourceTip, self._wtHDResourceTipAnchor)
  end
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 448-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:SetPakModuleKey]
SystemSettingLitePackagePanel.SetPakModuleKey = function(self, moduleKey)
  if LiteDownloadManager:IsHDDownloadStatus() then
    return LiteDownloadManager:GetHDRuntimeNameByModuleName(moduleKey)
  end
  return moduleKey
end

-- Original source @SystemSettingLitePackagePanel.lua, lines 455-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackagePanel][string:_OnHideCDTips]
SystemSettingLitePackagePanel.OnHideCDTips = function(self)
  if self._cdTipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._cdTipHandle, self._wtHDResourceTipAnchor)
    self._cdTipHandle = nil
  end
end

return SystemSettingLitePackagePanel
