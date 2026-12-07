-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>
-- Debug sources: @SystemSettingLitePackageCleanUpPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingLitePackageCleanUp_truncated = {}

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 5-7.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:OnOpen].<upvalue:log>
SystemSettingLitePackageCleanUp_truncated.OnOpen = function(...)
  loginfo("[SystemSettingLitePackageCleanUpPanel]", ...)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 28-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:Ctor]
SystemSettingLitePackageCleanUp_truncated.Ctor = function(self)
  local fCallbackIns = CreateCallBack(self.OnCloseBtnClick, self)
  self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows):BindCloseCallBack(fCallbackIns)
  self._rootWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local commonBtns = self._rootWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.RightConfirm, {
    {
      btnText = LitePackageConfig.Loc.SystemSettingLitePackageCleanUpPanel_DeleteComfirm,
      fClickCallback = self._OnDeleteComfirm,
      caller = self,
      bNeedClose = false,
      bNeedDeClose = false
    }
  }, true)
  self._wtSGBMailList = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView_1", self.OnGetCategoryCount, self._OnProcessCategoryWidget)
  self._delConfirmBtn = commonBtns[CommonPopWindows.EHandleBtnType.Confirm]
  self._delConfirmBtn:Event("OnDeClicked", self._OnDeclickedConfirm, self)
  self._wtCheckBox = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtCheckBox:Event("OnCheckStateChanged", self._OnSelectedAll, self)
  self._wtSelectedText = self:Wnd("DFTextBlock_52", UITextBlock)
  self._wtSlotForContent = self:Wnd("EmptySlot", UIWidgetBase)
  self.CategoryTable = {}
  self._deleltePaks = {}
  self._categoryCount = 0
  self._cleanUpSize = 0
  self._paksCount = 0
  self._allPaksNum = 0
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 54-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:AddListeners]
SystemSettingLitePackageCleanUp_truncated.AddListeners = function(self)
  self:AddLuaEvent(LitePackageConfig.evtSelectedAllCategoryPaks, self._OnSelectedCatrgoryPaks, self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadItemSelected, self._OnSelectedCleanPak, self)
  self:AddLuaEvent(LitePackageConfig.evtDownloadCategoryOverlaped, self.OnDownloadCategoryOverlaped, self)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 60-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:OnShowBegin]
SystemSettingLitePackageCleanUp_truncated.OnShowBegin = function(self)
  Module.LitePackage:SendDownloadSettingInfo("PackageCleanUP", 1)
  self._wtSGBMailList:RefreshAllItems()
  if self._rootWindow then
    self._delConfirmBtn:SetIsEnabledStyle(false)
  end
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 68-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:OnOpen]
SystemSettingLitePackageCleanUp_truncated.OnOpen__L68_72 = function(self)
  log("SystemSettingLitePackageCleanUpPanel:OnOpen")
  self:GetAllDeletablePaks()
  self:AddListeners()
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 74-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:OnClose]
SystemSettingLitePackageCleanUp_truncated.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:OnInitExtraData]
SystemSettingLitePackageCleanUp_truncated.OnInitExtraData = function(self, bShowDownloadCenter)
  self.bShowDownloadCenter = bShowDownloadCenter
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 83-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:GetAllDeletablePaks]
SystemSettingLitePackageCleanUp_truncated.GetAllDeletablePaks = function(self)
  if not LiteDownloadDataTable then
    LiteDownloadDataTable = Facade.TableManager:GetTable("LitePackageDownload")
  end
  if not LitePackCategoryTable then
    LitePackCategoryTable = Facade.TableManager:GetTable("LitePackageCategory")
  end
  for _, v in pairs(LitePackCategoryTable) do
    if v.ShowCategoryID == 6 or v.ShowCategoryID == 8 or v.ShowCategoryID == 9 then
      local categoryTable = {}
      categoryTable.CategoryTitle = v.CategoryTitle
      categoryTable.ShowCategoryID = v.ShowCategoryID
      categoryTable.Priority = v.Priority
      categoryTable.Paks = {}
      for _, pak in pairs(LiteDownloadDataTable) do
        local pakTableItem = LitePackageDownloadTableItem:New(pak)
        if pakTableItem.ShowCategory == v.ShowCategoryID and pakTableItem.IsShow > 0 then
          pakTableItem.ModuleKey = self:SetPakModuleKey(pakTableItem.ModuleKey)
          if self:CheckDownloadedAndDeletable(pakTableItem) then
            table.insert(categoryTable.Paks, pakTableItem)
            self._allPaksNum = self._allPaksNum + 1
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
  end
  table.sort(self.CategoryTable, function(a, b)
    return a.Priority > b.Priority
  end)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 126-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:CheckDownloadedAndDeletable]
SystemSettingLitePackageCleanUp_truncated.CheckDownloadedAndDeletable = function(self, pak)
  local bDownloaded = LiteDownloadManager:IsDownloadedByModuleName(pak.ModuleKey)
  local bDeletable = pak.IsDeletable > 0
  return bDownloaded and bDeletable
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 132-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:OnGetCategoryCount]
SystemSettingLitePackageCleanUp_truncated.OnGetCategoryCount = function(self)
  self._categoryCount = 0
  for _, category in pairs(self.CategoryTable) do
    if category.Paks and 0 < #category.Paks then
      self._categoryCount = self._categoryCount + 1
    end
  end
  self:SetNoAnything(self._categoryCount == 0)
  return self._categoryCount
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 143-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:_OnProcessCategoryWidget]
SystemSettingLitePackageCleanUp_truncated.OnProcessCategoryWidget = function(self, position, widget)
  if self.CategoryTable[position] then
    widget:RefreshItem(self.CategoryTable[position], self.CategoryTable[position].ShowCategoryID)
    widget:SetPanelType(2)
  end
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:OnCloseBtnClick]
SystemSettingLitePackageCleanUp_truncated.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:_OnSelectedAll]
SystemSettingLitePackageCleanUp_truncated.OnSelectedAll = function(self, bSelected)
  for _, categoryPaks in pairs(self.CategoryTable) do
    categoryPaks.bSelected = bSelected
  end
  self._wtSGBMailList:RefreshAllItems()
  self:_OnSelectedCatrgoryPaks(bSelected, -1)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 164-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:_OnDeclickedConfirm]
SystemSettingLitePackageCleanUp_truncated.OnDeclickedConfirm = function(self)
  Module.CommonTips:ShowSimpleTip(Module.LitePackage.Config.Loc.SystemSettingLitePackageCleanUpPanel_SelectPak)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 170-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:_OnDeleteComfirm]
SystemSettingLitePackageCleanUp_truncated.OnDeleteComfirm = function(self)
  local function confirmHandle()
    Module.LitePackage:SendDownloadSettingInfo("PackageCleanUP", 3)
    
    local deleteModuleNames = {}
    for _, moduleKey in pairs(self._deleltePaks) do
      table.insert(deleteModuleNames, moduleKey)
    end
    LiteDownloadManager:SetDeletePaksByModuleNames(deleteModuleNames)
    if PLATFORM_IOS then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPAudio.GMTestCrash")
    else
      UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
    end
  end

  local function cancelHandle()
    Module.LitePackage:SendDownloadSettingInfo("PackageCleanUP", 2)
  end

  self._cleanUpSize = 0
  for _, moduleKey in pairs(self._deleltePaks) do
    local couldBeDeleteSize = LiteDownloadManager:GetDeleteSizeByModuleName(moduleKey)
    self._cleanUpSize = self._cleanUpSize + couldBeDeleteSize
  end
  Module.CommonTips:ShowConfirmWindow(string.format(Module.LitePackage.Config.Loc.LitePackageMainPanel_Download_ConfirmCleanUp, self._cleanUpSize / LiteDownloadMBNum), confirmHandle, cancelHandle, nil, Module.Login.Config.Loc.FixPufferConfirmBtnText)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 198-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:_OnSelectedCatrgoryPaks]
SystemSettingLitePackageCleanUp_truncated.OnSelectedCatrgoryPaks = function(self, bSelected, showCategoryID)
  local deleteCount = 0
  if bSelected then
    self._cleanUpSize = 0
    for _, categoryPaks in pairs(self.CategoryTable) do
      if categoryPaks.ShowCategoryID == showCategoryID or showCategoryID == -1 then
        for _, pak in pairs(categoryPaks.Paks) do
          self._deleltePaks[pak.ModuleKey] = pak.ModuleKey
          self._cleanUpSize = self._cleanUpSize + LiteDownloadManager:GetDeleteSizeByModuleName(pak.ModuleKey)
        end
      end
    end
  else
    if showCategoryID == -1 then
      self._cleanUpSize = 0
      self._deleltePaks = {}
      deleteCount = self:GetPaksCount(self._deleltePaks)
      self._wtSelectedText:SetText(string.format(Module.LitePackage.Config.Loc.SystemSettingLitePackageCleanUpPanel_SelectedText, deleteCount))
      self:SetCleanUpBtnEnabled(0 < deleteCount)
      return
    end
    for _, categoryPaks in pairs(self.CategoryTable) do
      if categoryPaks.ShowCategoryID == showCategoryID or showCategoryID == -1 then
        for _, pak in pairs(categoryPaks.Paks) do
          self._deleltePaks[pak.ModuleKey] = nil
          self._cleanUpSize = self._cleanUpSize - LiteDownloadManager:GetDeleteSizeByModuleName(pak.ModuleKey)
        end
      end
    end
  end
  deleteCount = self:GetPaksCount(self._deleltePaks)
  if deleteCount == self._allPaksNum then
    self._wtCheckBox:SetIsChecked(true, false)
  else
    self._wtCheckBox:SetIsChecked(false, false)
  end
  self._wtSelectedText:SetText(string.format(Module.LitePackage.Config.Loc.SystemSettingLitePackageCleanUpPanel_SelectedText, deleteCount))
  self:SetCleanUpBtnEnabled(0 < deleteCount)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 239-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:_OnSelectedCleanPak]
SystemSettingLitePackageCleanUp_truncated.OnSelectedCleanPak = function(self, bSelcted, moduleKey, category)
  if bSelcted then
    self._cleanUpSize = self._cleanUpSize + LiteDownloadManager:GetDeleteSizeByModuleName(moduleKey)
    self._deleltePaks[moduleKey] = moduleKey
  else
    self._cleanUpSize = self._cleanUpSize - LiteDownloadManager:GetDeleteSizeByModuleName(moduleKey)
    self._deleltePaks[moduleKey] = nil
  end
  local deleteCount = self:GetPaksCount(self._deleltePaks)
  if deleteCount == self._allPaksNum then
    self._wtCheckBox:SetIsChecked(true, false)
  else
    self._wtCheckBox:SetIsChecked(false, false)
  end
  self._wtSelectedText:SetText(string.format(Module.LitePackage.Config.Loc.SystemSettingLitePackageCleanUpPanel_SelectedText, deleteCount))
  self:SetCleanUpBtnEnabled(0 < deleteCount)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 259-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:GetPaksCount]
SystemSettingLitePackageCleanUp_truncated.GetPaksCount = function(self, deletePaks)
  local count = 0
  for _, pak in pairs(deletePaks) do
    if pak then
      count = count + 1
    end
  end
  return count
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 269-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:SetCleanUpBtnEnabled]
SystemSettingLitePackageCleanUp_truncated.SetCleanUpBtnEnabled = function(self, bEnabled)
  if self._rootWindow then
    self._delConfirmBtn:SetIsEnabledStyle(bEnabled)
  end
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 275-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:OnDownloadCategoryOverlaped]
SystemSettingLitePackageCleanUp_truncated.OnDownloadCategoryOverlaped = function(self)
  if self._RefreshItemHandler then
    Timer.CancelDelay(self._RefreshItemHandler)
    self._RefreshItemHandler = nil
  end

  local function f()
    self._wtSGBMailList:RefreshVisibleItemSizeAndPos()
  end

  self._RefreshItemHandler = Timer.DelayCall(0, f, self)
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 287-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:SetPakModuleKey]
SystemSettingLitePackageCleanUp_truncated.SetPakModuleKey = function(self, moduleKey)
  if LiteDownloadManager:IsHDDownloadStatus() then
    return LiteDownloadManager:GetHDRuntimeNameByModuleName(moduleKey)
  end
  return moduleKey
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 299-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:SetNoAnything]
SystemSettingLitePackageCleanUp_truncated.SetNoAnything = function(self, state)
  self:UpdateNoAnythingState(state)
  if state then
    self._wtCheckBox:Collapsed()
    self._wtSelectedText:Collapsed()
    self._delConfirmBtn:Collapsed()
  else
    self._wtCheckBox:SelfHitTestInvisible()
    self._wtSelectedText:SelfHitTestInvisible()
    self._delConfirmBtn:SelfHitTestInvisible()
  end
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 314-329.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:UpdateNoAnythingState]
SystemSettingLitePackageCleanUp_truncated.UpdateNoAnythingState = function(self, state)
  if state then
    self:_RemoveNoAnythingContent()
    self.emptyContent = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtSlotForContent)
    local emptyContent = getfromweak(self.emptyContent)
    if emptyContent then
      emptyContent:BP_SetText(Module.LitePackage.Config.Loc.SystemSettingLitePackageCleanUpPanel_NoDeletable_TIP)
      emptyContent:Visible()
      self.isContentOwner = true
    end
  else
    self:_RemoveNoAnythingContent()
  end
end

-- Original source @SystemSettingLitePackageCleanUpPanel.lua, lines 331-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingLitePackageCleanUp<truncated>][string:_RemoveNoAnythingContent]
SystemSettingLitePackageCleanUp_truncated.RemoveNoAnythingContent = function(self)
  self.emptyContent = nil
  if self.isContentOwner then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtSlotForContent)
  end
end

return SystemSettingLitePackageCleanUp_truncated
