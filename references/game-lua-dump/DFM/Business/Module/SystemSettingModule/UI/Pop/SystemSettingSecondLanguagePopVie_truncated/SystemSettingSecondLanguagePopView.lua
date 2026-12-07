-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>
-- Debug sources: @SystemSettingSecondLanguagePopView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingSecondLanguagePopVie_truncated = {}

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:InitCultureList].<upvalue:log>
SystemSettingSecondLanguagePopVie_truncated.InitCultureList = function(...)
  loginfo("[SystemSettingSecondLanguagePopView]", ...)
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 22-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:Ctor]
SystemSettingSecondLanguagePopVie_truncated.Ctor = function(self)
  self._checkBoxMap = {}
  self._cultureKeyList = {}
  self._wtRootScrollBox = self:Wnd("CultureList", UILightWidget)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self.CloseSelf, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self:InitCultureList()
  self:SetBtnType()
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 35-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:InitExtraData]
SystemSettingSecondLanguagePopVie_truncated.InitExtraData = function(self)
  if IsHD() then
    self._Setting = import("ClientGameSettingHD").Get()
  else
    self._Setting = import("ClientComminicateSetting").Get()
  end
  if self._Setting then
    self._secondLanguage = self._Setting.SecondLanguage
    self._preLanguage = self._secondLanguage
  end
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 47-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:SetBtnType]
SystemSettingSecondLanguagePopVie_truncated.SetBtnType = function(self)
  local btnIns = self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = SettingConfig.Loc.confirmBtnText,
      fClickCallback = self._OnConfirmBtnClick,
      caller = self,
      bNeedClose = false
    }
  }, true)
  if btnIns ~= nil then
    self._wtConfirmBtn = btnIns[2]
    if IsHD() then
      self._inputMonitor = Facade.UIManager:GetInputMonitor()
      self._wtCommonPopWinV2:OverrideGamepadSetting("Common_ButtonLeft", nil, WidgetUtil.EUINavDynamicType.Default)
      if not self._ReceiveHandle then
        self._ReceiveHandle = self._inputMonitor:AddDisplayActionBinding("SecondLanguageConfirm", EInputEvent.IE_Pressed, self._OnConfirmBtnClick, self, EDisplayInputActionPriority.UI_Pop)
      end
      self._wtConfirmBtn:SetDisplayInputAction("SecondLanguageConfirm", true, nil, true)
    end
  end
  if self._wtConfirmBtn and self._wtConfirmBtn.Button_Common then
    self._wtConfirmBtn.Button_Common:OverLoadSound(DFMAudioRes.UIConfirm)
  end
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 73-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:InitCultureList]
SystemSettingSecondLanguagePopVie_truncated.InitCultureList__L73_95 = function(self)
  log("InitCultureList()")
  self._cultureKeyList = {}
  self._cultureConfig = Facade.TableManager:GetTable("Localize/LocalizeCultureConfig")
  for cultureKey, value in pairs(self._cultureConfig) do
    if not self._cultureKeyList[cultureKey] then
      if VersionUtil.IsShipping() then
        if table.contains(value.Versions, EVersionType.Shipping) and LocalizeTool.CheckPlatform(value.Platforms) then
          table.insert(self._cultureKeyList, cultureKey)
        end
      elseif table.contains(value.Versions, EVersionType.Test) and LocalizeTool.CheckPlatform(value.Platforms) then
        table.insert(self._cultureKeyList, cultureKey)
      end
    end
  end
  table.sort(self._cultureKeyList, function(a, b)
    return a < b
  end)
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 97-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:OnOpen]
SystemSettingSecondLanguagePopVie_truncated.OnOpen = function(self)
  self:_InitScrollGridBox()
  self._wtCommonPopWinV2:SetTitle(SettingConfig.Loc.SecondLanguageTitle)
  self:_RegisterNavGroup()
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:OnClose]
SystemSettingSecondLanguagePopVie_truncated.OnClose = function(self)
  self:_RemoveNavGroup()
  if IsHD() then
    self._inputMonitor:RemoveDisplayActoinBingingForHandle(self._ReceiveHandle)
  end
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 110-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:_InitScrollGridBox]
SystemSettingSecondLanguagePopVie_truncated.InitScrollGridBox = function(self)
  log("SystemSettingSecondLanguagePopView:_InitScrollGridBox()")
  self._wtCultureList = UIUtil.WndScrollGridBox(self, "CultureList", self.OnGetItemCount, self.OnProcessItemWidget)
  self._wtCultureList:RefreshAllItems()
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 116-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:OnGetItemCount]
SystemSettingSecondLanguagePopVie_truncated.OnGetItemCount = function(self)
  log("SystemSettingSecondLanguagePopView:OnGetItemCount()", #self._cultureKeyList)
  return #self._cultureKeyList
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 122-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:OnProcessItemWidget]
SystemSettingSecondLanguagePopVie_truncated.OnProcessItemWidget = function(self, position, itemWidget)
  log("SystemSettingSecondLanguagePopView:OnProcessItemWidget()", position, itemWidget)
  local cultureInfo = self._cultureConfig[self._cultureKeyList[position]]
  if cultureInfo then
    local cultureSign = cultureInfo.CultureSign
    
    local function OnWidgetClicked()
      self._secondLanguage = cultureSign
      self:RefrshView(cultureSign, self._checkBoxMap)
    end
    
    local displayLanguageText = string.format("<dfmrichtext type=\"img\" id=\"SetUpText_%s\"/>", cultureSign)
    if cultureSign == "zh-Hans" then
      displayLanguageText = "<dfmrichtext type=\"img\" id=\"SetUpText_zh\"/>"
    end
    local downloadInfo = {
      cultureWwise = cultureSign,
      downloadKey = "",
      displayName = displayLanguageText
    }
    itemWidget:InitItem(cultureSign, downloadInfo, OnWidgetClicked, nil)
    if string.lower(cultureSign) == string.lower(self._secondLanguage) then
      itemWidget:SetSelected(true)
    else
      itemWidget:SetSelected(false)
    end
    self._checkBoxMap[cultureSign] = itemWidget
  end
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 153-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:RefrshView]
SystemSettingSecondLanguagePopVie_truncated.RefrshView = function(self, selectedCulture)
  for culture, itemWidget in pairs(self._checkBoxMap) do
    if string.lower(culture) == string.lower(selectedCulture) then
      itemWidget:SetSelected(true)
    else
      itemWidget:SetSelected(false)
    end
  end
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 163-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:CloseSelf]
SystemSettingSecondLanguagePopVie_truncated.CloseSelf = function(self)
  self._wtCommonPopWinV2:PlayAnimation(self._wtCommonPopWinV2.Ani_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  Timer.DelayCall(0.4, function()
    Facade.UIManager:CloseUI(self)
  end)
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 171-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:_GetTextByCultureSign]
SystemSettingSecondLanguagePopVie_truncated.GetTextByCultureSign = function(self, culture)
  log("GetTextByCultureSign", culture)
  for _, cultureKey in pairs(self._cultureKeyList) do
    if self._cultureConfig[cultureKey].CultureSign == culture then
      return self._cultureConfig[cultureKey].CultureDisplayName
    end
  end
  return "Miss Culture Text"
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 182-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:_OnConfirmBtnClick]
SystemSettingSecondLanguagePopVie_truncated.OnConfirmBtnClick = function(self)
  log("SystemSettingSecondLanguagePopView:_OnConfirmBtnClick()")
  if self._secondLanguage == self._preLanguage or self._secondLanguage == "" then
    self:CloseSelf()
    return
  end
  if IsHD() then
    GameSettingLogicHD.ProcessSecondLanguage(self._secondLanguage)
  else
    ComminicateSettingLogic.ProcessSecondLanguage(self._secondLanguage)
  end
  local displayLanguageText = string.format("<dfmrichtext type=\"img\" id=\"SetUpText_%s\"/>", self._secondLanguage)
  if self._secondLanguage == "zh-Hans" then
    displayLanguageText = "<dfmrichtext type=\"img\" id=\"SetUpText_zh\"/>"
  end
  Module.SystemSetting:SendSecondLanguage()
  Module.SystemSetting.Config.Event.evtSetSecondLanguage:Invoke(displayLanguageText)
  self:CloseSelf()
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:OnNavBack]
SystemSettingSecondLanguagePopVie_truncated.OnNavBack = function(self)
  return false
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 206-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:_RegisterNavGroup]
SystemSettingSecondLanguagePopVie_truncated.RegisterNavGroup = function(self)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtRootScrollBox, self, "Hittest")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(self._wtRootScrollBox)
    self._NavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
    self._NavGroup:SetScrollRecipient(self._wtRootScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingSecondLanguagePopView.lua, lines 220-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Pop.SystemSettingSecondLanguagePopVie<truncated>][string:_RemoveNavGroup]
SystemSettingSecondLanguagePopVie_truncated.RemoveNavGroup = function(self)
  WidgetUtil.RemoveNavigationGroup(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
end

return SystemSettingSecondLanguagePopVie_truncated
