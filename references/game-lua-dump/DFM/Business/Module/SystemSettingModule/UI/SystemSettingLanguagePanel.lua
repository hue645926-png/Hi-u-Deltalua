-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel
-- Debug sources: @SystemSettingLanguagePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingLanguagePanel = {}

-- Original source @SystemSettingLanguagePanel.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:InitCultureList].<upvalue:log>
SystemSettingLanguagePanel.InitCultureList = function(...)
  loginfo("[SystemSettingLanguagePanel]", ...)
end

-- Original source @SystemSettingLanguagePanel.lua, lines 24-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:Ctor]
SystemSettingLanguagePanel.Ctor = function(self)
  self._curLanguage = LanguageSettingLogic.GetCurrentCulture()
  self._preLanguage = self._curLanguage
  local locMgr = UDFMLocalizationManager.Get(GetGameInstance())
  self._curVoiceLanguage = locMgr:GetCurrentVoiceCulture()
  self._preVoiceLanguage = self._curVoiceLanguage
  self._checkBoxMap = {}
  self._checkVoiceBoxMap = {}
  self._cultureKeyList = {}
  self._cultureWwise = {}
  self._wwiseDisplayNameTable = {}
  self._languageLine = self:Wnd("WBP_TitleWithLine_C_0", UIWidgetBase)
  if IsBuildRegionCN() and not IsInEditor() then
    self._languageLine:Collapsed()
  else
    self:InitCultureList()
  end
  self:InitVoiceList()
end

-- Original source @SystemSettingLanguagePanel.lua, lines 52-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:InitVoiceList]
SystemSettingLanguagePanel.InitVoiceList = function(self)
  self._voiceConfig = Facade.TableManager:GetTable("Localize/LocalizeVoiceConfig")
  for _, cultureInfo in pairs(self._voiceConfig) do
    if not self._wwiseDisplayNameTable[cultureInfo.CultureWwise] then
      if VersionUtil.IsShipping() then
        if table.contains(cultureInfo.Versions, EVersionType.Shipping) and LocalizeTool.CheckPlatform(cultureInfo.Platforms) then
          self._wwiseDisplayNameTable[cultureInfo.CultureWwise] = cultureInfo
        end
      elseif table.contains(cultureInfo.Versions, EVersionType.Test) and LocalizeTool.CheckPlatform(cultureInfo.Platforms) then
        self._wwiseDisplayNameTable[cultureInfo.CultureWwise] = cultureInfo
      end
    end
  end
  for key, value in pairs(self._wwiseDisplayNameTable) do
    local voInfo = {
      cultureWwise = key,
      downloadKey = value.DownloadKey,
      displayName = value.CultureWwiseDisplayName,
      SortNum = value.SortNum,
      has_H_or_L_res = true
    }
    table.insert(self._cultureWwise, voInfo)
  end
  table.sort(self._cultureWwise, function(a, b)
    return a.SortNum < b.SortNum
  end)
end

-- Original source @SystemSettingLanguagePanel.lua, lines 81-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:InitCultureList]
SystemSettingLanguagePanel.InitCultureList__L81_105 = function(self)
  log("InitCultureList()")
  self._cultureConfig = Facade.TableManager:GetTable("Localize/LocalizeCultureConfig")
  for cultureKey, cultureInfo in pairs(self._cultureConfig) do
    if self._curVoiceLanguage == "" and cultureInfo.CultureSign == self._curLanguage then
      self._curVoiceLanguage = cultureInfo.CultureWwise
    end
    if not self._cultureKeyList[cultureKey] then
      if VersionUtil.IsShipping() then
        if table.contains(cultureInfo.Versions, EVersionType.Shipping) and LocalizeTool.CheckPlatform(cultureInfo.Platforms) then
          table.insert(self._cultureKeyList, cultureKey)
        end
      elseif table.contains(cultureInfo.Versions, EVersionType.Test) and LocalizeTool.CheckPlatform(cultureInfo.Platforms) then
        table.insert(self._cultureKeyList, cultureKey)
      end
    end
  end
  table.sort(self._cultureKeyList, function(a, b)
    return a < b
  end)
end

-- Original source @SystemSettingLanguagePanel.lua, lines 107-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnOpen]
SystemSettingLanguagePanel.OnOpen = function(self)
  self:_InitScrollGridBox()
end

-- Original source @SystemSettingLanguagePanel.lua, lines 111-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:_InitScrollGridBox]
SystemSettingLanguagePanel.InitScrollGridBox = function(self)
  log("LanguagePopView:_InitScrollGridBox()")
  self._wtCultureList = UIUtil.WndScrollGridBox(self, "CultureList", self.OnGetItemCount, self.OnProcessItemWidget)
  if IsBuildRegionCN() and not IsInEditor() then
    self._wtCultureList:Collapsed()
  else
    self._wtCultureList:RefreshAllItems()
  end
  self._wtCultureVoiceList = UIUtil.WndScrollGridBox(self, "CultureVoiceList", self.OnGetVoiceItemCount, self.OnProcessVoiceItemWidget)
  self._wtCultureVoiceList:RefreshAllItems()
end

-- Original source @SystemSettingLanguagePanel.lua, lines 125-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnGetItemCount]
SystemSettingLanguagePanel.OnGetItemCount = function(self)
  log("LanguagePopView:OnGetItemCount()", #self._cultureKeyList)
  return #self._cultureKeyList
end

-- Original source @SystemSettingLanguagePanel.lua, lines 130-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnGetVoiceItemCount]
SystemSettingLanguagePanel.OnGetVoiceItemCount = function(self)
  log("LanguagePopView:OnGetVoiceItemCount()", #self._cultureWwise)
  return #self._cultureWwise
end

-- Original source @SystemSettingLanguagePanel.lua, lines 136-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnProcessItemWidget]
SystemSettingLanguagePanel.OnProcessItemWidget = function(self, position, itemWidget)
  log("LanguagePopView:OnProcessItemWidget()", position, itemWidget)
  local cultureInfo = self._cultureConfig[self._cultureKeyList[position + 1]]
  if cultureInfo then
    local cultureSign = cultureInfo.CultureSign
    
    local function OnWidgetClicked()
      self._curLanguage = cultureSign
      self:RefrshView(cultureSign, self._checkBoxMap)
      self:ShowConfirmWindow()
    end
    
    local displayLanguageText = string.format("<dfmrichtext type=\"img\" id=\"SetUpText_%s\"/>", cultureSign)
    if cultureSign == "zh-Hans" then
      displayLanguageText = "<dfmrichtext type=\"img\" id=\"SetUpText_zh\"/>"
    end
    local cultureDownloadInfo = {
      cultureWwise = cultureSign,
      downloadKey = "",
      displayName = displayLanguageText
    }
    if cultureSign ~= "en" and cultureSign ~= "zh-Hans" then
      local pakCulture = string.lower(cultureSign)
      pakCulture = string.gsub(pakCulture, "-", "_")
      if not IsHD() and not IsInEditor() then
        cultureDownloadInfo.downloadKey = "Loc_" .. pakCulture
      end
    end
    
    local function onCultureResDownloadFinished()
      loginfo("Culture res download finished!", cultureSign, cultureDownloadInfo.downloadKey)
      LocalizeTool.DecompressCultureDb(cultureSign)
      Module.CommonTips:ShowSimpleTip(StringUtil.Key2StrFormat(Module.CommonWidget.Config.Loc.CultureResDownloadFinished, {CultureName = displayLanguageText}))
      itemWidget:OnItemClicked()
    end
    
    itemWidget:InitItem(cultureSign, cultureDownloadInfo, OnWidgetClicked, nil, onCultureResDownloadFinished)
    if string.lower(cultureSign) == string.lower(self._curLanguage) then
      itemWidget:SetSelected(true)
    else
      itemWidget:SetSelected(false)
    end
    self._checkBoxMap[cultureSign] = itemWidget
  end
end

-- Original source @SystemSettingLanguagePanel.lua, lines 187-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:RefrshView]
SystemSettingLanguagePanel.RefrshView = function(self, selectedCulture, checkBoxMap)
  for culture, itemWidget in pairs(checkBoxMap) do
    if string.lower(culture) == string.lower(selectedCulture) then
      itemWidget:SetSelected(true)
    else
      itemWidget:SetSelected(false)
    end
  end
end

-- Original source @SystemSettingLanguagePanel.lua, lines 200-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:ShowConfirmWindow]
SystemSettingLanguagePanel.ShowConfirmWindow = function(self)
  if self._curLanguage == self._preLanguage then
    return
  end
  local fOnConfirm = CreateCallBack(function()
    loginfo("OnLanguageChange Confirm")
    self:OnLanguageChangeConfirm()
  end, self)
  local fOnCancel = CreateCallBack(function()
    loginfo("OnLanguageChange Cancel")
    self:OnLanguageChangeCancel()
  end, self)
  LanguageSettingLogic.ShowConfirmWindow(self._curLanguage, fOnConfirm, fOnCancel)
end

-- Original source @SystemSettingLanguagePanel.lua, lines 220-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnLanguageChangeConfirm]
SystemSettingLanguagePanel.OnLanguageChangeConfirm = function(self)
  LocalizeTool.DecompressCultureDb(self._curLanguage)
  local retVal = LocalizeTool.SetCurrentCulture(self._curLanguage)
  if retVal then
    self._preLanguage = self._curLanguage
    local language2VoiceCulture = LocalizeTool.GetLanguageVoiceCulture()
    if IsBuildRegionGA() then
      local donwload_key = LitePackageLogic.GetLocalizationVoiceModuleName(language2VoiceCulture)
      local modulestate = LiteDownloadManager:GetModuleStateByModuleName(donwload_key)
      local bDownloaded = tonumber(modulestate) == 1
      if not bDownloaded then
        language2VoiceCulture = LocalizeTool.GetCurrentAudioCulture()
      end
    end
    LocalizeTool.SetCurrentAudioCulture(language2VoiceCulture)
    self._curVoiceLanguage = language2VoiceCulture
    self:RefrshView(language2VoiceCulture, self._checkVoiceBoxMap)
  else
    self._curLanguage = self._preLanguage
    self:RefrshView(self._curLanguage, self._checkBoxMap)
  end
end

-- Original source @SystemSettingLanguagePanel.lua, lines 257-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnLanguageChangeCancel]
SystemSettingLanguagePanel.OnLanguageChangeCancel = function(self)
  self._curLanguage = self._preLanguage
  self:RefrshView(self._curLanguage, self._checkBoxMap)
end

-- Original source @SystemSettingLanguagePanel.lua, lines 265-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnProcessVoiceItemWidget]
SystemSettingLanguagePanel.OnProcessVoiceItemWidget = function(self, position, itemWidget)
  log("LanguagePopView:OnProcessItemWidget()", position, itemWidget)
  local voInfo = self._cultureWwise[position + 1]
  local curCultureWwise = voInfo.cultureWwise

  local function OnWidgetClicked()
    self._curVoiceLanguage = curCultureWwise
    self._CurVoiceAudioKey = voInfo.downloadKey
    LocalizeTool.SetCurrentAudioCulture(curCultureWwise)
    self:RefrshView(curCultureWwise, self._checkVoiceBoxMap)
  end

  local function onDownloadingPaused()
    local function confirm_func()
      Module.SystemSetting:CloseMainPanel()
    end
    
    local function cancel_func()
      itemWidget:OnWaitDownClicked()
    end
    
    Module.IrisSafeHouse:ShowVoiceDownBreakTipWindow(nil, cancel_func)
  end

  local function onVoDownloadFinished()
    Module.IrisSafeHouse:ShowVoDownFinishTipsWindow()
    itemWidget:OnItemClicked()
  end

  itemWidget:InitItem(curCultureWwise, voInfo or "INVALID", OnWidgetClicked, onDownloadingPaused, onVoDownloadFinished)
  if curCultureWwise == self._curVoiceLanguage then
    itemWidget:SetSelected(true)
  else
    itemWidget:SetSelected(false)
  end
  self._checkVoiceBoxMap[curCultureWwise] = itemWidget
end

-- Original source @SystemSettingLanguagePanel.lua, lines 302-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnVoiceLanguageChangeCancel]
SystemSettingLanguagePanel.OnVoiceLanguageChangeCancel = function(self)
  self._curVoiceLanguage = self._preVoiceLanguage
  self:RefrshView(self._curVoiceLanguage, self._checkVoiceBoxMap)
end

-- Original source @SystemSettingLanguagePanel.lua, lines 308-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingLanguagePanel][string:OnClose]
SystemSettingLanguagePanel.OnClose = function(self)
  if self._CurVoiceAudioKey and self._CurVoiceAudioKey ~= "" then
    LogAnalysisTool.DoSendPlayerUsedGameVoiceLog(self._CurVoiceAudioKey)
  end
end

return SystemSettingLanguagePanel
