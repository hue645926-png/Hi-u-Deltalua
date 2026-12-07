-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem
-- Debug sources: @SystemSettingHDExpansionPackItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDExpansionPackItem = {}

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 10-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:Ctor]
SystemSettingHDExpansionPackItem.Ctor = function(self)
  self._wtQuestIcon = self:Wnd("Image_Icon", UIImage)
  self._wtQuestName = self:Wnd("TextBlock_QuestName", UITextBlock)
  self._wtQuestDownloadPanel = self:Wnd("DFCanvasPanel_29", UIWidgetBase)
  self._wtQuestDownloadedSize = self:Wnd("TextBlock_NormalSize", UITextBlock)
  self._wtQuestDownloadProgressBar = self:Wnd("DFProgressBar_DownloadPercent", UIProgressBar)
  self._wtQuestDownloadBtn = self:Wnd("DFButton_Download", UIButton)
  self._wtQuestDownloadBtn:Event("OnClicked", self._OnDownloadBtnClick, self)
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:OnOpen]
SystemSettingHDExpansionPackItem.OnOpen = function(self)
  self:AddListeners()
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:OnShowBegin]
SystemSettingHDExpansionPackItem.OnShowBegin = function(self)
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:OnClose]
SystemSettingHDExpansionPackItem.OnClose = function(self)
  self:RemoveListeners()
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 35-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:AddListeners]
SystemSettingHDExpansionPackItem.AddListeners = function(self)
  if VersionUtil.IsGameChannelSteam() then
    self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionSteamDlcStateChanged, self._OnPackStateChanged, self)
    self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionSteamDlcInstallProgress, self._OnInstallProgress, self)
  else
    self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged, self._OnPackStateChanged, self)
    self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackInstallProgress, self._OnInstallProgress, self)
  end
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 45-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:RemoveListeners]
SystemSettingHDExpansionPackItem.RemoveListeners = function(self)
  if VersionUtil.IsGameChannelSteam() then
    self:RemoveLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionSteamDlcStateChanged, self)
    self:RemoveLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionSteamDlcInstallProgress, self)
  else
    self:RemoveLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged, self)
    self:RemoveLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackInstallProgress, self)
  end
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 55-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:InitItem]
SystemSettingHDExpansionPackItem.InitItem = function(self, questID)
  local packTableData = Module.ExpansionPackCoordinator:GetExpansionPackTableDataByQuestID(questID)
  if packTableData then
    self._packTableData = packTableData
    if VersionUtil.IsGameChannelSteam() then
      self._packTableDataPackID = Module.WeGameSDK:GetSteamDLCIdByID(questID)
    else
      self._packTableDataPackID = packTableData.ModuleKey
    end
    if self._packTableData.PostName and string.len(self._packTableData.PostName) > 0 then
      loginfo("SystemSettingHDExpansionPackItem InitItem self._packTableData.PostName:" .. self._packTableData.PostName)
      self._wtQuestIcon:AsyncSetImagePath(self._packTableData.PostName)
    end
    self._wtQuestName:SetText(self._packTableData.QuestName)
    self:_RefreshItemState()
  end
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 75-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:_OnDownloadBtnClick]
SystemSettingHDExpansionPackItem.OnDownloadBtnClick = function(self)
  if self._bAlreadyClickDownload then
    logerror("SystemSettingHDExpansionPackItem _OnDownloadBtnClick click later!")
    return
  end
  self._bAlreadyClickDownload = true

  local function fClickCallback()
    if isvalid(self) then
      self._bAlreadyClickDownload = false
    end
  end

  Timer.DelayCall(0.2, fClickCallback)
  local packInfo = Module.ExpansionPackCoordinator:GetPlatformExpansionPackInfoByPackID(self._packTableDataPackID)
  if packInfo then
    if packInfo.InstallState == Module.ExpansionPackCoordinator.Config.PackState.Installing then
      if Module.ExpansionPackCoordinator:PauseByModuleName(packInfo.PackID) then
        LogAnalysisTool.DoSendLiteDownloadEventPC(packInfo.PackID, 2, 1)
      end
    elseif packInfo.InstallState == Module.ExpansionPackCoordinator.Config.PackState.Paused or packInfo.InstallState == Module.ExpansionPackCoordinator.Config.PackState.Wait then
      if Module.ExpansionPackCoordinator:DownloadByModuleName(packInfo.PackID) then
        LogAnalysisTool.DoSendLiteDownloadEventPC(packInfo.PackID, 1, 1)
      end
    elseif packInfo.InstallState == Module.ExpansionPackCoordinator.Config.PackState.Installed then
      logerror("SystemSettingHDExpansionPackItem already installed" .. packInfo.PackID)
    elseif Module.ExpansionPackCoordinator:DownloadByModuleName(packInfo.PackID) then
      LogAnalysisTool.DoSendLiteDownloadEventPC(packInfo.PackID, 1, 1)
    end
  end
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 109-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:_RefreshItemState]
SystemSettingHDExpansionPackItem.RefreshItemState = function(self)
  loginfo("SystemSettingHDExpansionPackItem._RefreshItemState")
  local packInfo = Module.ExpansionPackCoordinator:GetPlatformExpansionPackInfoByPackID(self._packTableDataPackID)
  if packInfo then
    LogUtil.LogTable(packInfo)
    if packInfo.InstallState == Module.ExpansionPackCoordinator.Config.PackState.Installing then
      self:BP_SetStyle(2)
    elseif packInfo.InstallState == Module.ExpansionPackCoordinator.Config.PackState.Paused then
      self:BP_SetStyle(3)
    elseif packInfo.InstallState == Module.ExpansionPackCoordinator.Config.PackState.Installed then
      self:BP_SetStyle(6)
    else
      self:BP_SetStyle(1)
    end
    local progressInfo = Module.ExpansionPackCoordinator:MakeDownloadProgressInfoByPackInfo(packInfo)
    self._wtQuestDownloadProgressBar:SetPercent((progressInfo.PercentValue or 0) / 100)
    if Module.ExpansionPackCoordinator:IsInitiatingInstallByModuleName(self._packTableDataPackID) then
      self._wtQuestDownloadedSize:SetText(Module.ExpansionPackCoordinator.Config.Loc.ExpansionPackInitiatingInstall)
    elseif string.isempty(progressInfo.FormatSize) then
      self._wtQuestDownloadedSize:SetText(Module.ExpansionPackCoordinator.Config.Loc.ExpansionPackClickToInstall)
    else
      self._wtQuestDownloadedSize:SetText(progressInfo.FormatSize)
    end
  end
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 138-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:_OnPackStateChanged]
SystemSettingHDExpansionPackItem.OnPackStateChanged = function(self, packID, packState)
  loginfo("SystemSettingHDExpansionPackItem._OnPackStateChanged packID" .. packID)
  if self._packTableData and packID == self._packTableDataPackID then
    self:_RefreshItemState()
  end
end

-- Original source @SystemSettingHDExpansionPackItem.lua, lines 145-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDExpansionPackItem][string:_OnInstallProgress]
SystemSettingHDExpansionPackItem.OnInstallProgress = function(self, progressData)
  loginfo("SystemSettingHDExpansionPackItem._OnInstallProgress packID:" .. progressData.PackID)
  LogUtil.LogTable(progressData)
  if self._packTableData and progressData.PackID == self._packTableDataPackID then
    local progressInfo = Module.ExpansionPackCoordinator:MakeDownloadProgressInfoByPackInfo(progressData)
    self._wtQuestDownloadProgressBar:SetPercent((progressInfo.PercentValue or 0) / 100)
    self._wtQuestDownloadedSize:SetText(progressInfo.FormatSize)
  end
end

return SystemSettingHDExpansionPackItem
