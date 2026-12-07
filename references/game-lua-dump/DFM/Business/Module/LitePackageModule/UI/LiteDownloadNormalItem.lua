-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem
-- Debug sources: @LiteDownloadNormalItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiteDownloadNormalItem = {}

-- Original source @LiteDownloadNormalItem.lua, lines 29-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:Ctor]
LiteDownloadNormalItem.Ctor = function(self)
  self._wtQuestName = self:Wnd("TextBlock_QuestName", UITextBlock)
  self:SetCppValue("bPreciseClick", true)
  self._wtOverlapIcon = self:Wnd("Image_Icon", UIWidgetBase)
  self._wtDownloadBtn = self:Wnd("WBP_Common_DownloadButton", CommonDownloadBtn)
  self._wtDownloadBtn:Wnd("Button_Download", UIButton):Event("OnClicked", self._OnDownloadBtnClick, self)
  self._wtDownloadBtnTxt = self._wtDownloadBtn:Wnd("TextBlock_DownloadInfo", UITextBlock)
  self._wtOverLapBtn = self:Wnd("DFButton_Download", UIButton)
  self._wtOverLapBtn:Event("OnClicked", self._SetUnfoldState, self)
  self._wtPakGrid = self:Wnd("DFUniformGridPanel_41", UIWidgetBase)
  self._wtCleaningCheckBox = self:Wnd("wtDFCommonCheckBoxWithText", UICheckBox)
  self._wtCleaningCheckBox:Event("OnCheckStateChanged", self.SelectedCleanUp, self)
  self._wtCleaningTxt = self:Wnd("TextBlock_NormalSize", UITextBlock)
  self._wtReddotRoot = self:Wnd("DFCanvasPanel_110", UIWidgetBase)
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Login then
    self._wtRedDotWidget = Module.ReddotTrie:CreateReddotIns(self._wtReddotRoot)
  end
  self.downloadBtnType = DownLoadBtnType.WaitDownload
  self._wtDownloadBtn:SetType(0)
  self._PakItems = {}
  self._pakItemsInfo = {}
  self._bSelected = false
  self.panelType = PanelType.LobbyDownload
  self._cleanUpNum = 0
  self._row = 0
  self._column = 0
  self._bUnfold = false
  self._bShowReddot = false
end

-- Original source @LiteDownloadNormalItem.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:OnOpen]
LiteDownloadNormalItem.OnOpen = function(self)
  self:AddListeners()
end

-- Original source @LiteDownloadNormalItem.lua, lines 64-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:OnShowBegin]
LiteDownloadNormalItem.OnShowBegin = function(self)
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
  end
  self:RefreshState()
  local randomtick = math.random(400, 1000)
  local rand = randomtick * 1.0 / 1000
  self.tickHandle = Timer:NewIns(rand, 0)
  self.tickHandle:AddListener(function()
    self:RefreshState()
  end, self)
  self.tickHandle:Start()
end

-- Original source @LiteDownloadNormalItem.lua, lines 81-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:OnHide]
LiteDownloadNormalItem.OnHide = function(self)
  if self.tickHandle then
    self.tickHandle:Release()
    self.tickHandle = nil
  end
  Facade.UIManager:RemoveSubUIByParent(self, self._wtPakGrid)
end

-- Original source @LiteDownloadNormalItem.lua, lines 90-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:RefreshItem]
LiteDownloadNormalItem.RefreshItem = function(self, CategoryPaks, categoryID, autoDownloadCategoryId, autoDownloadModuleKey, bShowReddot, index, bUnfold, fAutoDownloadCallback)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtPakGrid)
  self._PakItems = {}
  self._pakItemsInfo = {}
  self._category = categoryID
  self._categoryPaks = CategoryPaks
  self._index = index
  self._bUnfold = bUnfold or categoryID == autoDownloadCategoryId
  self._bShowReddot = bShowReddot
  if self._bUnfold then
    self._wtPakGrid:SelfHitTestInvisible()
    self._wtOverlapIcon:SetRenderTransformAngle(90)
    if categoryID == autoDownloadCategoryId and not self._autodownloadOverlap then
      self._autodownloadOverlap = true
      Module.LitePackage.Config.evtDownloadCategoryOverlaped:Invoke(categoryID, self._bUnfold)
      self._autodownloadOverlap = false
    end
  else
    self._wtPakGrid:Collapsed()
    self._wtOverlapIcon:SetRenderTransformAngle(0)
  end
  if not CategoryPaks.CategoryTitle then
    CategoryPaks.CategoryTitle = ""
  end
  self._wtQuestName:SetText(CategoryPaks.CategoryTitle)
  local i = 1
  for _, pak in pairs(CategoryPaks.Paks) do
    local row_index = (i - 1) // num_per_row
    local column_index = (i - 1) % num_per_row
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.LitePackageDownloadItem, self._wtPakGrid)
    local DownloadItem = getfromweak(weakUIIns)
    pak.bShowReddot = self:GetReddotStr(pak.ModuleKey, pak.bShowReddot)
    if DownloadItem then
      local PakInfo = {
        DisplayName = pak.QuestName,
        ModuleKey = pak.ModuleKey,
        Category = pak.ShowCategory,
        bShowReddot = pak.bShowReddot
      }
      local isAutoDownload = self._category == autoDownloadCategoryId and pak.ModuleKey == autoDownloadModuleKey
      DownloadItem:InitItem(PakInfo, nil, isAutoDownload, bShowReddot, fAutoDownloadCallback)
      DownloadItem.Slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
      DownloadItem.Slot:SetRow(row_index)
      DownloadItem.Slot:SetColumn(column_index)
      table.insert(self._PakItems, DownloadItem)
      table.insert(self._pakItemsInfo, pak)
    end
    i = i + 1
  end
  self:RefreshState()
  self:OnReddotStatechanged(self._category)
end

-- Original source @LiteDownloadNormalItem.lua, lines 148-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:GetReddotStr]
LiteDownloadNormalItem.GetReddotStr = function(self, moduleKey, bShowReddot)
  if LiteDownloadManager:IsHDDownloadStatus() then
    moduleKey = LiteDownloadManager:GetHDRuntimeNameByModuleName(moduleKey)
  end
  local key = moduleKey .. "ShowReddot"
  local bShow = Facade.ConfigManager:GetString(key, "") == "true" and true or false
  bShow = bShow and not LiteDownloadManager:IsDownloadedByModuleName(moduleKey)
  return bShow
end

-- Original source @LiteDownloadNormalItem.lua, lines 166-201.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:SetPaksDownloadState]
LiteDownloadNormalItem.SetPaksDownloadState = function(self)
  local moduleKeys = {}
  for i = 1, #self._PakItems do
    if not LiteDownloadManager:IsDownloadedByModuleName(self._pakItemsInfo[i].ModuleKey) then
      table.insert(moduleKeys, self._pakItemsInfo[i].ModuleKey)
    end
  end
  if self.downloadBtnType == DownLoadBtnType.Downloading then
    local WIFI_DOWNLOAD_SPACE_GB = 3
    local LiteDownloadGBNum = 1073741824
    local freeSpace = LiteDownloadManager:GetDeviceFreeSpace()
    local spaceGB = freeSpace / LiteDownloadGBNum
    local allTotalSizeToDownlaod = LiteDownloadManager:GetMultiModuleRemainderSize(moduleKeys)
    local questSize = allTotalSizeToDownlaod / LiteDownloadGBNum
    if spaceGB < WIFI_DOWNLOAD_SPACE_GB + questSize then
      local function confirmHandle()
      end
      
      LogAnalysisTool.SignButtonClicked(10200001)
      local content = LitePackageConfig.Loc.LITE_DOWNLOAD_CHECK_SPACE_NOT_ENOUGH
      Module.CommonTips:ShowConfirmWindowWithSingleBtn(content, confirmHandle, nil)
      return
    else
      LiteDownloadManager:CheckAndDownloadAll(moduleKeys)
    end
  elseif self.downloadBtnType == DownLoadBtnType.WaitDownload then
    for _, modulekey in pairs(moduleKeys) do
      LiteDownloadManager:CancelByModuleName(modulekey)
    end
  end
end

-- Original source @LiteDownloadNormalItem.lua, lines 203-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:InitPanelState]
LiteDownloadNormalItem.InitPanelState = function(self)
  if self.panelType == PanelType.CleanUp then
    self._wtDownloadBtn:Collapsed()
    self._wtCleaningCheckBox:SelfHitTestInvisible()
    self._wtCleaningTxt:SelfHitTestInvisible()
    self:SetCategoryDownloadedSizeTxt(self._bSelected)
  end
end

-- Original source @LiteDownloadNormalItem.lua, lines 212-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:SetCategoryDownloadedSizeTxt]
LiteDownloadNormalItem.SetCategoryDownloadedSizeTxt = function(self, bSelected)
  local CategoryDownloadedSize = 0
  for i = 1, #self._categoryPaks.Paks do
    local totalSize = LiteDownloadManager:GetTotalSizeByModuleName(self._categoryPaks.Paks[i].ModuleKey)
    CategoryDownloadedSize = CategoryDownloadedSize + totalSize
  end
  if not bSelected then
    self._wtCleaningTxt:SetText(string.format("%.1fMB", CategoryDownloadedSize / LiteDownloadMBNum))
    return
  end
  self._wtCleaningTxt:SetText(string.format("%.1fMB", CategoryDownloadedSize / LiteDownloadMBNum))
end

-- Original source @LiteDownloadNormalItem.lua, lines 227-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:RefreshState]
LiteDownloadNormalItem.RefreshState = function(self)
  if self.panelType ~= PanelType.CleanUp then
    self:CheckIsDownloadedAll()
  end
end

-- Original source @LiteDownloadNormalItem.lua, lines 233-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:_OnDownloadBtnClick]
LiteDownloadNormalItem.OnDownloadBtnClick = function(self)
  local pufferInitSucceed = LiteDownloadManager:IsPufferInitSucceed()
  if pufferInitSucceed == false then
    return
  end
  self:CloseItemsReddot()
  if self.downloadBtnType == DownLoadBtnType.WaitDownload then
    self:ProceedDownload()
  elseif self.downloadBtnType == DownLoadBtnType.Downloading then
    self:WaitDownload()
  end
  self:SetPaksDownloadState()
  self:RefreshState()
  Module.LitePackage.Config.evtPakDownloadTrigged:Invoke()
  self:OnReddotStatechanged(self._category)
end

-- Original source @LiteDownloadNormalItem.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:_OnDownloadBtnDeClick]
LiteDownloadNormalItem.OnDownloadBtnDeClick = function(self)
  Module.CommonTips:ShowSimpleTip(LitePackageConfig.Loc.LitePackageMainPanel_Download_WaitForHDDownloading)
end

-- Original source @LiteDownloadNormalItem.lua, lines 254-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:_SetUnfoldState]
LiteDownloadNormalItem.SetUnfoldState = function(self)
  self._bUnfold = not self._bUnfold
  if self._bUnfold then
    self._wtPakGrid:SelfHitTestInvisible()
    self._wtOverlapIcon:SetRenderTransformAngle(90)
  else
    self._wtPakGrid:Collapsed()
    self._wtOverlapIcon:SetRenderTransformAngle(0)
  end
  LitePackageConfig.evtDownloadCategoryOverlaped:Invoke(self._categoryPaks.ShowCategoryID, self._bUnfold)
end

-- Original source @LiteDownloadNormalItem.lua, lines 269-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:ProceedDownload]
LiteDownloadNormalItem.ProceedDownload = function(self)
  self._wtDownloadBtn:SetType(1)
  self.downloadBtnType = DownLoadBtnType.Downloading
end

-- Original source @LiteDownloadNormalItem.lua, lines 274-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:WaitDownload]
LiteDownloadNormalItem.WaitDownload = function(self)
  self._wtDownloadBtn:SetType(2)
  self.downloadBtnType = DownLoadBtnType.WaitDownload
end

-- Original source @LiteDownloadNormalItem.lua, lines 279-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:CheckIsDownloadedAll]
LiteDownloadNormalItem.CheckIsDownloadedAll = function(self)
  if not self._categoryPaks then
    return
  end
  local bHasDownloadPak = false
  local bDownloadedAll = true
  local restOfCategorySize = 0
  local notFinishedNum = 0
  local nowSize = 0
  local totalSize = 0
  local allModulekeys = {}
  for i = 1, #self._categoryPaks.Paks do
    if LiteDownloadManager:IsDownloadingByModuleName(self._categoryPaks.Paks[i].ModuleKey) then
      bHasDownloadPak = true
    end
    if not LiteDownloadManager:IsDownloadedByModuleName(self._categoryPaks.Paks[i].ModuleKey) then
      bDownloadedAll = false
      notFinishedNum = notFinishedNum + 1
    end
    table.insert(allModulekeys, self._categoryPaks.Paks[i].ModuleKey)
    nowSize = nowSize + LiteDownloadManager:GetNowSizeByModuleName(self._categoryPaks.Paks[i].ModuleKey)
    totalSize = totalSize + LiteDownloadManager:GetTotalSizeByModuleName(self._categoryPaks.Paks[i].ModuleKey)
  end
  if bHasDownloadPak then
    self:ProceedDownload()
  elseif self.downloadBtnType ~= DownLoadBtnType.WaitDownload then
    self._wtDownloadBtn:SetType(0)
    self.downloadBtnType = DownLoadBtnType.WaitDownload
  end
  if bDownloadedAll then
    self._wtDownloadBtn:Collapsed()
  else
    self._wtDownloadBtn:SelfHitTestInvisible()
    restOfCategorySize = LiteDownloadManager:GetMultiModuleRemainderSize(allModulekeys)
    if 0 < restOfCategorySize then
      if 1 < restOfCategorySize / LiteDownloadGBNum then
        self._wtDownloadBtnTxt:SetText(string.format("%.1fGB", restOfCategorySize / LiteDownloadGBNum))
      else
        self._wtDownloadBtnTxt:SetText(string.format("%.1fMB", restOfCategorySize / LiteDownloadMBNum))
      end
    else
      self._wtDownloadBtnTxt:SetText("-MB")
    end
  end
  if self.panelType == PanelType.DownloadCenter then
    self._wtQuestName:SetText(string.format("%s (%s/%s)", self._categoryPaks.CategoryTitle, #self._categoryPaks.Paks - notFinishedNum, #self._categoryPaks.Paks))
  else
    self._wtQuestName:SetText(self._categoryPaks.CategoryTitle)
  end
  local info = {
    PercentValue = math.round(nowSize / totalSize * 1000) / 10
  }
  self:SetDownloadProgress(info)
end

-- Original source @LiteDownloadNormalItem.lua, lines 340-351.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:SelectedCleanUp]
LiteDownloadNormalItem.SelectedCleanUp = function(self, bSelected)
  for _, pakItem in pairs(self._PakItems) do
    pakItem:SetCleanUpCheck(bSelected)
  end
  if bSelected then
    self._cleanUpNum = #self._PakItems
  else
    self._cleanUpNum = 0
  end
  self:SetCategoryDownloadedSizeTxt(bSelected)
  LitePackageConfig.evtSelectedAllCategoryPaks:Invoke(bSelected, self._categoryPaks.ShowCategoryID)
end

-- Original source @LiteDownloadNormalItem.lua, lines 353-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:SetIsChecked]
LiteDownloadNormalItem.SetIsChecked = function(self, bSelected)
  self._wtCleaningCheckBox:SetIsChecked(bSelected, true)
end

-- Original source @LiteDownloadNormalItem.lua, lines 357-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:SetIsEnabled]
LiteDownloadNormalItem.SetIsEnabled = function(self, bEnabled)
  self._wtDownloadBtn:Wnd("Button_Download", UIButton):SetIsEnabled(bEnabled)
  for _, pakItem in pairs(self._PakItems) do
    pakItem:SetIsEnabled(bEnabled)
  end
end

-- Original source @LiteDownloadNormalItem.lua, lines 364-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:SetPanelType]
LiteDownloadNormalItem.SetPanelType = function(self, panelType)
  self.panelType = panelType
  self:InitPanelState()
  if self.panelType == PanelType.CleanUp then
    self:SetIsChecked(self._categoryPaks.bSelected)
    for _, pakItem in pairs(self._PakItems) do
      pakItem:InitCleanUpState()
      pakItem:SetCleanUpCheck(self._categoryPaks.bSelected)
    end
  end
  if self._categoryPaks.bSelected then
    self._cleanUpNum = #self._PakItems
  else
    self._cleanUpNum = 0
  end
end

-- Original source @LiteDownloadNormalItem.lua, lines 381-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:SetDownloadProgress]
LiteDownloadNormalItem.SetDownloadProgress = function(self, info)
  self._wtDownloadBtn:OnlySetPercent(info)
end

-- Original source @LiteDownloadNormalItem.lua, lines 386-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:_OnSelectedCleanPak]
LiteDownloadNormalItem.OnSelectedCleanPak = function(self, bSelected, moduleKey, category)
  if self._category and self._category == category then
    if bSelected then
      self._cleanUpNum = self._cleanUpNum + 1
    else
      self._cleanUpNum = self._cleanUpNum - 1
    end
    self:SetIsChecked(self._cleanUpNum == #self._pakItemsInfo)
  end
end

-- Original source @LiteDownloadNormalItem.lua, lines 399-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:OnClose]
LiteDownloadNormalItem.OnClose = function(self)
  self._PakItems = {}
  self._pakItemsInfo = {}
  self:RemoveAllLuaEvent()
end

-- Original source @LiteDownloadNormalItem.lua, lines 406-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:AddListeners]
LiteDownloadNormalItem.AddListeners = function(self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadItemSelected, self._OnSelectedCleanPak, self)
  self:AddLuaEvent(Module.LitePackage.Config.evtReddotChanged, self.OnReddotStatechanged, self)
end

-- Original source @LiteDownloadNormalItem.lua, lines 412-425.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:OnReddotStatechanged]
LiteDownloadNormalItem.OnReddotStatechanged = function(self, pakCategory)
  if pakCategory ~= self._category then
    return
  end
  local bShow = self:CheckCategoryReddot()
  if self._wtRedDotWidget and self._bShowReddot then
    if bShow then
      self._wtRedDotWidget:SetReddotVisible(true, EReddotType.Normal)
    else
      self._wtRedDotWidget:SetReddotVisible(false, EReddotType.Normal)
    end
  end
end

-- Original source @LiteDownloadNormalItem.lua, lines 427-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:CheckCategoryReddot]
LiteDownloadNormalItem.CheckCategoryReddot = function(self)
  local LiteDownloadDataTable = Facade.TableManager:GetTable("LitePackageDownload")
  for _, pak in pairs(LiteDownloadDataTable) do
    if pak.ShowCategory == self._category then
      local key = pak.ModuleKey
      local moduleName = ""
      if LiteDownloadManager:IsHDDownloadStatus() then
        moduleName = LiteDownloadManager:GetHDRuntimeNameByModuleName(key)
      else
        moduleName = pak.ModuleKey
      end
      key = moduleName .. "ShowReddot"
      if Facade.ConfigManager:GetString(key, "") == "true" and not LiteDownloadManager:IsDownloadedByModuleName(moduleName) then
        return true
      end
    end
  end
  return false
end

-- Original source @LiteDownloadNormalItem.lua, lines 447-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:CloseItemsReddot]
LiteDownloadNormalItem.CloseItemsReddot = function(self)
  for _, item in pairs(self._PakItems) do
    item:CloseReddot()
  end
end

-- Original source @LiteDownloadNormalItem.lua, lines 453-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LitePackageModule.UI.LiteDownloadNormalItem][string:GetCategoryIndex]
LiteDownloadNormalItem.GetCategoryIndex = function(self)
  return self._index
end

return LiteDownloadNormalItem
