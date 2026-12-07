-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2
-- Debug sources: @TopBarHD2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarHD2 = {}

-- Original source @TopBarHD2.lua, lines 33-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnStackViewChange].<upvalue:romzhang_>
TopBarHD2.OnStackViewChange = function(...)
  loginfo("[romzhang] ", ...)
end

-- Original source @TopBarHD2.lua, lines 49-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:Ctor]
TopBarHD2.Ctor = function(self)
  self.bViewInitialHide = true
  self._bEnableAutoStackUIResponse = true
  self._currencyTipHandle = nil
  self._reddotProxiesArr = {
    {},
    {},
    {}
  }
  self._lockDataCacheArr = {
    {},
    {},
    {}
  }
  self._tabGroupRegInfoCacheArr = {
    nil,
    nil,
    nil
  }
  self._onTabChangedProxyArr = {
    nil,
    nil,
    nil
  }
  self._preIDForShowList = nil
  self._cachedTabIndex = {}
  self._curTabGroupMode = ETabGroupMode.None
  self._cacheBackText = Module.CommonBar.Config.Loc.BackText
  self.currentViewUINavID = 0
  self._wtRetainerBoxTitle = self:Wnd("DFRetainerBox_1", UIWidgetBase)
  self._wtRetainerBoxTitle:SetCppValue("RenderOnInvalidation", true)
  self._wtCPTile = self:Wnd("CanvasPanel_Title", UIWidgetBase)
  self._wtTitle = self:Wnd("Text_Title", UITextBlock)
  self._wtTextureImg = self:Wnd("RTBg01", UIWidgetBase)
  self._wtDFImage_Mask = self:Wnd("DFImage_Mask", UIWidgetBase)
  self._wtCanvasRoot = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtHbAll = self:Wnd("HorizontalBox_All", UIWidgetBase)
  self._mapId2InstanceId = {}
  self._wtGP_Currency = self:Wnd("GP_Currency", UIWidgetBase)
  self._wtGP_Currency:ClearChildren()
  self._wtBtn_Currency = self:Wnd("Btn_Currency", UIButton)
  self._wtTipsAnchor_Currency = UIUtil.WndTipsAnchor(self, "_wtTipsAnchor_Currency", self._OnShowCurrencyTips, self._OnHideCurrencyTips)
  self._wtAvatarPanel = self:Wnd("_wtAvatarPanel", UILightWidget)
  self._wtAvatarBackground = self:Wnd("_wtAvatarBackground", UIImage)
  self._wtHbCurrencyRight = self:Wnd("DFHb_CurrencyRight", UIWidgetBase)
  self._wtWBP_ButtonSet = self:Wnd("WBP_ButtonSet", UIWidgetBase)
  self._wtBtn_Settings_Icon = self._wtWBP_ButtonSet:Wnd("Image_5", UIImage)
  self._wtBtn_Settings = self._wtWBP_ButtonSet:Wnd("Button_4", UIButton)
  self._wtBtn_Settings:Event("OnClicked", self._OnOpenSettings, self)
  self._wtTipsAnchor_Settings = UIUtil.WndTipsAnchor(self._wtWBP_ButtonSet, "_wtTipsAnchor", self._OnShowSettingTips, self._OnHideSettingTips, self)
  self._wtWBP_ButtonMail = self:Wnd("WBP_ButtonMail", UIWidgetBase)
  self._wtButtonSetIcon = self._wtWBP_ButtonSet:Wnd("KeyIcon", HDKeyIconBox)
  self._wtButtonMailIcon = self._wtWBP_ButtonMail:Wnd("KeyIcon", HDKeyIconBox)
  self._wtBtn_Mail = self._wtWBP_ButtonMail:Wnd("Button_1", UIButton)
  self._wtBtn_Mail:Event("OnClicked", self._OnOpenMail, self)
  self._wtTipsAnchor_Mail = UIUtil.WndTipsAnchor(self._wtWBP_ButtonMail, "_wtTipsAnchor", self._OnShowMailTips, self._OnHideMailTips, self)
  self._wtHbCurrencyLeft = self:Wnd("DFHb_CurrencyLeft", UIWidgetBase)
  self._reddotProxyTable = {}
  self._mapConfigIdx2BarIdx = {}
  self:InitTabGroups()
  self:AddLuaEventListeners()
end

-- Original source @TopBarHD2.lua, lines 145-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:InitTabGroups]
TopBarHD2.InitTabGroups = function(self)
  self._wtTabGroupPrimary = UIUtil.WndTabGroupBox(self, "_wtTabGroupPrimary", function()
    return self:_OnGetTabItemCount(1)
  end, function(_, position, itemWidget)
    return self:_OnProcessTabItem(position, itemWidget, 1)
  end, function(_, tabIndex, lastTabIndex)
    return self:_OnTabIndexChanged(tabIndex, lastTabIndex, 1)
  end)
  self._wtTabNavigatorPrimary = self:Wnd("_wtTabNavigatorPrimary", UILightWidget)
  self._wtTabNavigatorPrimary:SetCppValue("ActionPriority", EDisplayInputActionPriority.UI_Stack)
  self._wtTabGroupSecondary = UIUtil.WndTabGroupBox(self, "_wtTabGroupSecondary", function()
    return self:_OnGetTabItemCount(2)
  end, function(_, position, itemWidget)
    return self:_OnProcessTabItem(position, itemWidget, 2)
  end, function(_, tabIndex, lastTabIndex)
    return self:_OnTabIndexChanged(tabIndex, lastTabIndex, 2)
  end)
  self._wtTabGroupSecondary2 = UIUtil.WndTabGroupBox(self, "_wtTabGroupSecondary2", function()
    return self:_OnGetTabItemCount(2)
  end, function(_, position, itemWidget)
    return self:_OnProcessTabItem(position, itemWidget, 2)
  end, function(_, tabIndex, lastTabIndex)
    return self:_OnTabIndexChanged(tabIndex, lastTabIndex, 2)
  end)
  self._wtTabNavigatorSecondary = self:Wnd("_wtTabNavigatorSecondary", UILightWidget)
  self._wtTabNavigatorSecondary:SetCppValue("ActionPriority", EDisplayInputActionPriority.UI_Stack)
  self._wtTabNavigatorSecondary2 = self:Wnd("_wtTabNavigatorSecondary2", UILightWidget)
  self._wtTabNavigatorSecondary2:SetCppValue("ActionPriority", EDisplayInputActionPriority.UI_Stack)
  self._wtTabGroupTertiary = UIUtil.WndTabGroupBox(self, "_wtTabGroupTertiary", function()
    return self:_OnGetTabItemCount(3)
  end, function(_, position, itemWidget)
    return self:_OnProcessTabItem(position, itemWidget, 3)
  end, function(_, tabIndex, lastTabIndex)
    return self:_OnTabIndexChanged(tabIndex, lastTabIndex, 3)
  end)
  self._wtTabNavigatorTertiary = self:Wnd("_wtTabNavigatorTertiary", UILightWidget)
  self._wtTabNavigatorTertiary:SetCppValue("ActionPriority", EDisplayInputActionPriority.UI_Stack)
  self._wtTabNavigatorPrimary:Collapsed()
  self._wtTabNavigatorSecondary:Collapsed()
  self._wtTabNavigatorSecondary2:Collapsed()
  self._wtTabNavigatorTertiary:Collapsed()
  self._wtTabGroupPrimary:SelfHitTestInvisible()
  self._wtTabGroupSecondary:SelfHitTestInvisible()
  self._wtTabGroupSecondary2:SelfHitTestInvisible()
  self._wtTabGroupTertiary:SelfHitTestInvisible()
  self._tabsPanelMap = {
    {
      navigator = self._wtTabNavigatorPrimary,
      group = self._wtTabGroupPrimary
    },
    {
      navigator = self._wtTabNavigatorSecondary,
      group = self._wtTabGroupSecondary
    },
    {
      navigator = self._wtTabNavigatorSecondary2,
      group = self._wtTabGroupSecondary2
    },
    {
      navigator = self._wtTabNavigatorTertiary,
      group = self._wtTabGroupTertiary
    }
  }
  for i = 1, #self._tabsPanelMap do
    local panel = self._tabsPanelMap[i]
    panel.group._wtTabContainer = panel.group:Wnd("CustomTabContainer", UIWidgetBase)
    panel.navigator._wtPrevKeyIcon = panel.navigator:Wnd("PrevKeyIcon", HDKeyIconBox)
    panel.navigator._wtNextKeyIcon = panel.navigator:Wnd("NextKeyIcon", HDKeyIconBox)
  end
end

-- Original source @TopBarHD2.lua, lines 243-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:AddLuaEventListeners]
TopBarHD2.AddLuaEventListeners = function(self)
  self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIBeforeChange, self.OnStackViewBeforeChange, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self.OnStackViewChange, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPopUIChanged, self.OnPopViewChange, self)
  if rawget(Server, "ModuleUnlockServer") then
    self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self._ShowModuleNtf, self)
  end
  if rawget(Server, "RoleInfoServer") then
    local debugOldNetbarPriv, debugOldCollegePriv
    if debugNetbar then
      debugOldNetbarPriv = Server.RoleInfoServer.netbarPriv
      debugOldCollegePriv = Server.RoleInfoServer.stuPriv
      Server.RoleInfoServer.netbarPriv = 2
      Server.RoleInfoServer.stuPriv = 1
    end
    loginfo("[TopBar] GetNetBarPrivilegeLevel:", Server.RoleInfoServer:GetNetBarPrivilegeLevel())
    loginfo("[TopBar] CollegePrivilegeValid:", Server.RoleInfoServer:IsCollegePrivilegeValid())
    if debugNetbar then
      Server.RoleInfoServer.netbarPriv = debugOldNetbarPriv
      Server.RoleInfoServer.stuPriv = debugOldCollegePriv
    end
  end
  if rawget(Server, "RecoveryServer") then
    self:AddLuaEvent(Server.RecoveryServer.Events.evtUpdateRecoveryAmount, self._OnUpdateRecoveryAmount, self)
    self:AddLuaEvent(Server.RecoveryServer.Events.evtSumbitedRecoverySuccess, self._OnUpdateRecoveryAmount, self)
  end
  if rawget(Server, "HopeServer") then
    self:AddLuaEvent(Server.HopeServer.Events.evtNetworkPingChange, self._OnUpdateNetworkStatus, self)
  end
end

-- Original source @TopBarHD2.lua, lines 285-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnOpen]
TopBarHD2.OnOpen = function(self)
  romzhang_("TopBarHD:OnOpen")
  if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
    local weakUiIns = Facade.UIManager:AddSubUI(self, UIName2ID.TopBarAvatarMainHD, self._wtAvatarPanel, nil)
    self._wtAvatarMain = getfromweak(weakUiIns)
  else
  end
  self:_InitShortcuts()
  self:Reset()
end

-- Original source @TopBarHD2.lua, lines 301-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnHide]
TopBarHD2.OnHide = function(self)
  romzhang_("TopBarHD:OnHide")
  self._wtTabNavigatorPrimary:Collapsed()
  self._wtTabNavigatorSecondary:Collapsed()
  self._wtTabNavigatorSecondary2:Collapsed()
  self._wtTabNavigatorPrimary:UnbindActions()
  self._wtTabNavigatorSecondary:UnbindActions()
  self._wtTabNavigatorSecondary2:UnbindActions()
  self:_BindMailAction(false)
  self:_BindSettingsAction(false)
  self:_BindCurrencyAction(false)
  self:ReleaseReddotProxies(1)
  self:ReleaseReddotProxies(2)
  self:ReleaseReddotProxies(3)
  self:ReleaseLockData(1)
  self:ReleaseLockData(2)
  self:ReleaseLockData(3)
  self._wtTipsAnchor_Currency:HideTipsManually()
  self._wtTipsAnchor_Settings:HideTipsManually()
  self._wtTipsAnchor_Mail:HideTipsManually()
  local Config = Module.CommonBar.Config
  if Config.PCTopCurrencyLeftInfo and next(Config.PCTopCurrencyLeftInfo) then
    self:ReleaseCurrencyLeftReddotProxies()
    for configIdx, tabInfo in ipairs(Config.PCTopCurrencyLeftInfo) do
      local barIndex = self._mapConfigIdx2BarIdx[configIdx]
      local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.TopBarHDIconBtn, barIndex)
      local topBarButton = getfromweak(weakUIIns)
      if topBarButton then
        topBarButton:Reset()
      end
    end
  end
end

-- Original source @TopBarHD2.lua, lines 344-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnClose]
TopBarHD2.OnClose = function(self)
  romzhang_("TopBarHD:OnClose")
  self._tabGroupRegInfoCacheArr = {
    nil,
    nil,
    nil
  }
  self._onTabChangedProxyArr = {
    nil,
    nil,
    nil
  }
  Module.CommonBar.Field:SetTabGroupRegInfoCache(1, nil)
  Module.CommonBar.Field:SetTabGroupRegInfoCache(2, nil)
  Module.CommonBar.Field:SetTabGroupRegInfoCache(3, nil)
  self._preIDForShowList = nil
  self._wtAvatarMain = nil
  self:RemoveAllLuaEvent()
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  self:Reset()
  self:_RemoveShortcuts()
  Module.CommonBar:CloseBarSwitchMode()
  self._wtAvatarPanel = nil
  if self._mailReddotProxy then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._mailReddotProxy)
    self._mailReddotProxy = nil
  end
end

-- Original source @TopBarHD2.lua, lines 371-402.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_BindMailAction]
TopBarHD2.BindMailAction = function(self, bEnable)
  if bEnable then
    if not self._hActionMail then
      self._hActionMail = self:AddInputActionBinding("OpenMail", EInputEvent.IE_Pressed, self._OnOpenMail, self, EDisplayInputActionPriority.UI_Stack)
    end
    self._wtButtonMailIcon:InitKeyIcon("OpenMail")
    if not self._hActionMailNav then
      self._hActionMailNav = WidgetUtil.RegisterNavigationGroup(self._wtBtn_Mail, self, "Hittest")
      if self._hActionMailNav then
        self._hActionMailNav:AddNavWidgetToArray(self._wtBtn_Mail)
        self._hActionMailNav:MarkIsGlobalGroup(true)
        self._hActionMailNav:BindDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default)
      end
    end
  else
    if self._hActionMailNav then
      WidgetUtil.RemoveOneNavigationGroup(self._hActionMailNav)
      self._hActionMailNav = nil
    end
    if self._hActionMail then
      self:RemoveInputActionBinding(self._hActionMail)
      self._hActionMail = nil
    end
  end
end

-- Original source @TopBarHD2.lua, lines 404-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_BindCurrencyAction]
TopBarHD2.BindCurrencyAction = function(self, bEnable)
  if bEnable then
    if not self._hActionCurrency then
      self._hActionCurrency = WidgetUtil.RegisterNavigationGroup(self._wtGP_Currency, self, "Hittest")
      if self._hActionCurrency then
        self._hActionCurrency:AddNavWidgetToArray(self._wtGP_Currency)
        self._hActionCurrency:MarkIsGlobalGroup(true)
        self._hActionCurrency:BindDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default)
      end
    end
  elseif self._hActionCurrency then
    WidgetUtil.RemoveOneNavigationGroup(self._hActionCurrency)
    self._hActionCurrency = nil
  end
end

-- Original source @TopBarHD2.lua, lines 423-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_BindSettingsAction]
TopBarHD2.BindSettingsAction = function(self, bEnable)
  if bEnable then
    if not self._ActionSettings then
      self._ActionSettings = self:AddInputActionBinding("OpenSettings", EInputEvent.IE_Pressed, self._OnOpenSettings, self, EDisplayInputActionPriority.UI_Stack)
    end
    self._wtButtonSetIcon:InitKeyIcon("OpenSettings")
    if not self._ActionSettingsNav then
      self._ActionSettingsNav = WidgetUtil.RegisterNavigationGroup(self._wtBtn_Settings, self, "Hittest")
      if self._ActionSettingsNav then
        self._ActionSettingsNav:AddNavWidgetToArray(self._wtBtn_Settings)
        self._ActionSettingsNav:MarkIsGlobalGroup(true)
        self._ActionSettingsNav:BindDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default)
      end
    end
  else
    if self._ActionSettingsNav then
      WidgetUtil.RemoveOneNavigationGroup(self._ActionSettingsNav)
      self._ActionSettingsNav = nil
    end
    if self._ActionSettings then
      self:RemoveInputActionBinding(self._ActionSettings)
      self._ActionSettings = nil
    end
  end
end

-- Original source @TopBarHD2.lua, lines 457-480.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnShow]
TopBarHD2.OnShow = function(self)
  romzhang_("TopBarHD:OnShow")
  if self._wtAvatarMain then
    self._wtAvatarMain:SetAddBtnVisible(true)
  end
  if IsPS5Family() and self._wtDFImage_Mask then
    self._wtDFImage_Mask:Collapsed()
  end
  if Facade.ModuleManager:IsModuleValid("ExpansionPackCoordinator") then
    if VersionUtil.IsGameChannelSteam() then
      self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionSteamDlcStateChanged, self._OnPackStateChanged, self)
    else
      self:AddLuaEvent(Module.ExpansionPackCoordinator.Config.Events.evtExpansionPackStateChanged, self._OnPackStateChanged, self)
    end
  end
  self:_RefreshSettingButtonState()
end

-- Original source @TopBarHD2.lua, lines 482-495.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:Reset]
TopBarHD2.Reset = function(self)
  self._wtTabGroupPrimary:RevertAllTabOriginalSoundNames()
  self._wtTabGroupSecondary:RevertAllTabOriginalSoundNames()
  self._wtTabGroupSecondary2:RevertAllTabOriginalSoundNames()
  self._wtTabGroupTertiary:RevertAllTabOriginalSoundNames()
  self:SetTopRenderOpacity(1)
  self:SetTopSideStyle(Config.ETopBarStyleFlag.None)
  self._wtTipsAnchor_Currency:HideTipsManually()
  self._curStyle = 0
  self:SetCurrencyLeftIcons(self._curStyle, false)
end

-- Original source @TopBarHD2.lua, lines 497-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:ResetStyle]
TopBarHD2.ResetStyle = function(self)
  self:SetTopSideStyle(Config.ETopBarStyleFlag.None)
end

-- Original source @TopBarHD2.lua, lines 512-513.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_RemoveShortcuts]
TopBarHD2.RemoveShortcuts = function(self)
end

-- Original source @TopBarHD2.lua, lines 518-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnOpenSettings]
TopBarHD2.OnOpenSettings = function(self)
  Module.Guide:SendMsg(EGuideMsgSig.SystemSettingBtnClicked)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDMainView, nil, nil, nil)
  local topbarGameMode = Module.CommonBar:GetTopbarGameMode()
  if topbarGameMode == 1 then
    LogAnalysisTool.SignButtonClicked(10120006)
    loginfo("[CommonBar] mp click setting")
  elseif topbarGameMode == 2 then
    LogAnalysisTool.SignButtonClicked(10030010)
    loginfo("[CommonBar] safehouse click setting")
  end
end

-- Original source @TopBarHD2.lua, lines 532-549.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnShowSettingTips]
TopBarHD2.OnShowSettingTips = function(self)
  if Module.ExpansionPackCoordinator:HaveInstallingQuests() then
    local function onTipLoaded(uiIns)
      self._wtTipsAnchor_Settings:BindTipsWidget(uiIns)
    end
    
    self._DownloadProgressTipHandle = Facade.UIManager:AsyncShowUI(UIName2ID.PackDownloadProgressTipsHD, onTipLoaded)
  else
    self._hSettingTips = Module.CommonTips:ShowAssembledTips({
      {
        id = UIName2ID.Assembled_CommonMessageTips_V2,
        data = {
          textContent = Module.CommonBar.Config.Loc.Setting
        }
      }
    }, self._wtTipsAnchor_Settings)
  end
end

-- Original source @TopBarHD2.lua, lines 551-561.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnHideSettingTips]
TopBarHD2.OnHideSettingTips = function(self)
  if self._hSettingTips then
    Module.CommonTips:RemoveAssembledTips(self._hSettingTips, self._wtTipsAnchor_Settings)
    self._hSettingTips = nil
  end
  if self._DownloadProgressTipHandle then
    Facade.UIManager:CloseUIByHandle(self._DownloadProgressTipHandle)
    self._DownloadProgressTipHandle = nil
  end
end

-- Original source @TopBarHD2.lua, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:ChangeTitle]
TopBarHD2.ChangeTitle = function(self, titleText)
  self._wtTitle:SetText(titleText)
end

-- Original source @TopBarHD2.lua, lines 571-573.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:ChangeBackBtnText]
TopBarHD2.ChangeBackBtnText = function(self, titleText)
  self:ChangeTitle(titleText)
end

-- Original source @TopBarHD2.lua, lines 575-577.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopBackBarTxtColor]
TopBarHD2.SetTopBackBarTxtColor = function(self, color)
  self._wtTitle:SetColorAndOpacity(color)
end

-- Original source @TopBarHD2.lua, lines 583-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetCurrencyVisible]
TopBarHD2.SetCurrencyVisible = function(self, bVisible)
  loginfo("TopBarHD:SetCurrencyVisible", bVisible)
  if bVisible then
    self._wtBtn_Currency:Visible()
    self._wtGP_Currency:SelfHitTestInvisible()
    self._wtTextureImg:SelfHitTestInvisible()
  else
    self._wtGP_Currency:Collapsed()
    self._wtBtn_Currency:Collapsed()
    self._wtTextureImg:Collapsed()
  end
end

-- Original source @TopBarHD2.lua, lines 596-655.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopCurrencyTypes]
TopBarHD2.SetTopCurrencyTypes = function(self, currencyIDForShowList, currentView)
  loginfo("TopBarHD:SetTopCurrencyTypes", currencyIDForShowList and #currencyIDForShowList, currentView and currentView._cname)
  if self._preIDForShowList ~= nil and table.equal(self._preIDForShowList, currencyIDForShowList) then
    return
  end
  for id, instanceId in pairs(self._mapId2InstanceId) do
    Facade.UIManager:RemoveSubUI(self, UIName2ID.CurrencyIconNumHD, instanceId)
  end
  self._mapId2InstanceId = {}
  if not Facade.ModuleManager:IsModuleValid("Currency") then
    return
  end
  local currencyIDForShowList = CommonBarRegLogic.SortCurrencyIdInOrder(currencyIDForShowList)
  for idx, currencyId in ipairs(currencyIDForShowList) do
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.CurrencyIconNumHD, self._wtGP_Currency)
    self._mapId2InstanceId[currencyId] = instanceId
    local currencyIconNum = getfromweak(weakUIIns)
    if currencyIconNum then
      local num = Facade.ModuleManager:IsModuleValid("Currency") and Module.Currency:GetRealNum(currencyId) or 0
      if currencyId == ECurrencyClientId.ConsumerCoupon then
        num = StoreLogic.GetConsumerCouponNum()
      end
      currencyIconNum:SetCurrencyInfoById(currencyId, num)
      if IsHD() then
      end
    end
    local col = idx - 1
    local row = 0
    currencyIconNum.Slot:SetColumn(col)
    currencyIconNum.Slot:SetRow(row)
  end
  self:BP_ArrangeCurrency()
  self._preIDForShowList = currencyIDForShowList
end

-- Original source @TopBarHD2.lua, lines 658-660.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopCurrencyTypesOrderly]
TopBarHD2.SetTopCurrencyTypesOrderly = function(self, currencyIDForShowList)
  self:SetTopCurrencyTypes(currencyIDForShowList)
end

-- Original source @TopBarHD2.lua, lines 662-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:RefreshCurrencyTypeList]
TopBarHD2.RefreshCurrencyTypeList = function(self, currencyTypeList)
  self:SetTopCurrencyTypesOrderly(currencyTypeList)
end

-- Original source @TopBarHD2.lua, lines 692-702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_ShouldDisplayRecoveryIcon]
TopBarHD2.ShouldDisplayRecoveryIcon = function(self)
  local armedForceMode, isInRecoveryState
  if rawget(Server, "ArmedForceServer") then
    armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  end
  if rawget(Server, "RecoveryServer") then
    isInRecoveryState = Server.RecoveryServer:IsInRecoveryState()
  end
  return armedForceMode and isInRecoveryState and armedForceMode == EArmedForceMode.SOL
end

-- Original source @TopBarHD2.lua, lines 705-709.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnUpdateRecoveryAmount]
TopBarHD2.OnUpdateRecoveryAmount = function(self, changes, bhasRecoveredAll)
  if bhasRecoveredAll then
    self:PlayWidgetAnim(self.WBP_TopBarHDSlotPanelV1_out_01)
  end
end

-- Original source @TopBarHD2.lua, lines 711-718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnAnimFinished]
TopBarHD2.OnAnimFinished = function(self, anim)
  if anim == self.WBP_TopBarHDSlotPanelV1_out_01 then
    local topBarButton = self:GetTopBarHDBtn("Recovery")
    if topBarButton then
      topBarButton:Hide(true, true)
    end
  end
end

-- Original source @TopBarHD2.lua, lines 725-740.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnOpenMail]
TopBarHD2.OnOpenMail = function(self)
  local topbarGameMode = Module.CommonBar:GetTopbarGameMode()
  if topbarGameMode == 1 then
    LogAnalysisTool.SignButtonClicked(10120005)
    loginfo("[CommonBar] mp click mail")
  elseif topbarGameMode == 2 then
    LogAnalysisTool.SignButtonClicked(10030009)
    loginfo("[CommonBar] safehouse click mail")
  end
  if Module.CommonBar:CheckAnyBlockUI() then
    return
  end
  Module.Mail:ShowMailPanel()
  self:ChangeTitle(Module.CommonBar.Config.Loc.Mail)
end

-- Original source @TopBarHD2.lua, lines 742-766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_ToggleMailReddot]
TopBarHD2.ToggleMailReddot = function(self, bEnalbe)
  if bEnalbe then
    if not self._mailReddotProxy then
      local reddotPanel = self._wtWBP_ButtonMail:Wnd("Pan1_4", UIWidgetBase)
      self._mailReddotProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(reddotPanel, {
        {
          obType = EReddotTrieObserverType.Mail,
          key = "ReceiveMail",
          reddotStyle = {
            placeOffset = FVector2D(10, 0)
          }
        }
      })
    end
  elseif self._mailReddotProxy then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._mailReddotProxy)
    self._mailReddotProxy = nil
  end
end

-- Original source @TopBarHD2.lua, lines 769-771.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnOpenTeam]
TopBarHD2.OnOpenTeam = function(self)
  Module.Social:OpenInvitePanel()
end

-- Original source @TopBarHD2.lua, lines 773-779.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnShowMailTips]
TopBarHD2.OnShowMailTips = function(self)
  self._hMailTips = Module.CommonTips:ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = Module.CommonBar.Config.Loc.Mail
      }
    }
  }, self._wtTipsAnchor_Mail)
end

-- Original source @TopBarHD2.lua, lines 781-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnHideMailTips]
TopBarHD2.OnHideMailTips = function(self)
  if self._hMailTips then
    Module.CommonTips:RemoveAssembledTips(self._hMailTips, self._wtTipsAnchor_Mail)
    self._hMailTips = nil
  end
end

-- Original source @TopBarHD2.lua, lines 788-800.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_CheckNetbarPrivilegeLevel]
TopBarHD2.CheckNetbarPrivilegeLevel = function(self, level)
  if not self.bNetbarPrivilege then
    return false
  end
  if self.netbarPrivilegeLevel == level or level == 0 then
    return true
  elseif level == nil then
    logerror("[TopBarHD] leonhxzhao PriorityTipsTable struct need update")
    return self.netbarPrivilegeLevel > 0
  end
  return false
end

-- Original source @TopBarHD2.lua, lines 806-822.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnOpenFriendPanel]
TopBarHD2.OnOpenFriendPanel = function(self)
  local topbarGameMode = Module.CommonBar:GetTopbarGameMode()
  if topbarGameMode == 1 then
    LogAnalysisTool.SignButtonClicked(10120011)
    loginfo("[CommonBar] mp click friend")
  elseif topbarGameMode == 2 then
    LogAnalysisTool.SignButtonClicked(10030013)
    loginfo("[CommonBar] safehouse click friend")
  end
  if Module.CommonBar:CheckAnyBlockUI() then
    return
  end
  Module.Mail:ShowMainPanel(Module.Mail.Config.ESocialType.Friend)
end

-- Original source @TopBarHD2.lua, lines 831-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopTabGroup].<upvalue:_IsValidTabInfo>
TopBarHD2.SetTopTabGroup = function(info)
  return info and (not info.tabTxtList or not next(info.tabTxtList)) and info.imgPathList and next(info.imgPathList)
end

-- Original source @TopBarHD2.lua, lines 835-850.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:ReleaseReddotProxies]
TopBarHD2.ReleaseReddotProxies = function(self, tabLevel)
  for _, proxy in pairs(self._reddotProxiesArr[tabLevel]) do
    if proxy.bNewReddotTrie then
      if proxy.bDynamicReddot then
        Module.ReddotTrie:UnRegisterDynamicReddot(proxy.observerType, proxy.dynamicType, proxy[2])
      else
        Module.ReddotTrie:UnRegisterStaticReddotDot(proxy[2])
      end
    else
      logerror("TopBarHD:ReleaseReddotProxies(tabLevel) 旧红点遗址")
    end
  end
  self._reddotProxiesArr[tabLevel] = {}
end

-- Original source @TopBarHD2.lua, lines 852-857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:ReleaseLockData]
TopBarHD2.ReleaseLockData = function(self, tabLevel)
  for _, cache in pairs(self._lockDataCacheArr[tabLevel]) do
    cache:Release()
  end
  self._lockDataCacheArr[tabLevel] = {}
end

-- Original source @TopBarHD2.lua, lines 859-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:RegTopTabGroupInitIdx]
TopBarHD2.RegTopTabGroupInitIdx = function(self, tabLevel, initIdx)
  local tabGroupRegInfo = self._tabGroupRegInfoCacheArr[tabLevel]
  if tabLevel == 3 then
    local parentTabGroupRegInfo = self._tabGroupRegInfoCacheArr[2]
    if parentTabGroupRegInfo and parentTabGroupRegInfo.tertiaryTabs then
      tabGroupRegInfo = parentTabGroupRegInfo.tertiaryTabs[parentTabGroupRegInfo.defalutIdx]
    end
  end
  if tabGroupRegInfo then
    CommonBarReddotLogic.OverrideTopTabGroupInfoIdx(tabGroupRegInfo, tabLevel, initIdx)
  else
    logerror("CommonBarReddotLogic.OverrideTopTabGroupInfoIdx [TopBarHD] initIdx & defalutIdx update failed", tabGroupRegInfo, initIdx, " tabLevel:", tabLevel)
  end
end

-- Original source @TopBarHD2.lua, lines 875-1009.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopTabGroup]
TopBarHD2.SetTopTabGroup__L875_1009 = function(self, topTabGroupRegInfo, tabLevel, overrideIndex, bInvoke)
  topTabGroupRegInfo = CommonBarReddotLogic.NormalizeTopTabGroupRegInfo(topTabGroupRegInfo, tabLevel)
  self:ReleaseReddotProxies(tabLevel)
  self:ReleaseLockData(tabLevel)
  self._tabGroupRegInfoCacheArr[tabLevel] = topTabGroupRegInfo
  Module.CommonBar.Field:SetTabGroupRegInfoCache(tabLevel, topTabGroupRegInfo)
  topTabGroupRegInfo.defalutIdx = setdefault(topTabGroupRegInfo.defalutIdx, 1)
  topTabGroupRegInfo.bTriggerCallback = setdefault(topTabGroupRegInfo.bTriggerCallback, true)
  topTabGroupRegInfo.bReInitChildWidgets = setdefault(topTabGroupRegInfo.bReInitChildWidgets, true)
  if _IsValidTabInfo(topTabGroupRegInfo) then
    if tabLevel == 1 then
      self._curTabGroupMode = self._curTabGroupMode | ETabGroupMode.Primary
    elseif tabLevel == 2 then
      self._curTabGroupMode = self._curTabGroupMode | ETabGroupMode.Secondary
    else
      self._curTabGroupMode = self._curTabGroupMode | ETabGroupMode.Tertiary
    end
    local curTabGroup = self:_GetCurTabGroup(tabLevel)
    local _forceSettingTabIndex, _initTab
    local OnTabChangedProxy = CreateCallBack(function(self, curIndex, lastIndex, bForceCallback, tabLevel)
      if not _forceSettingTabIndex and topTabGroupRegInfo.fCallbackIns and (curIndex ~= lastIndex or bForceCallback) then
        if topTabGroupRegInfo.operaAction == EStackAction.Push or tabLevel == 1 then
          topTabGroupRegInfo.fCallbackIns(curIndex, lastIndex, tabLevel)
        elseif topTabGroupRegInfo.bPostCallbackWhenPop then
          topTabGroupRegInfo.fCallbackIns(curIndex, lastIndex, tabLevel)
        end
        topTabGroupRegInfo.defalutIdx = curIndex
        if topTabGroupRegInfo.tertiaryTabs then
          if not _initTab then
            self:RecoverDefaultTabIndex(3)
          end
          local tertiaryTabGroupRegInfo = topTabGroupRegInfo.tertiaryTabs[curIndex]
          if tertiaryTabGroupRegInfo then
            tertiaryTabGroupRegInfo.operaAction = topTabGroupRegInfo.operaAction
            self:SetTopTabGroup(tertiaryTabGroupRegInfo, 3, nil, true)
          else
            self:SetTopTabGroup({}, 3)
          end
        elseif tabLevel ~= 3 then
          self:SetTopTabGroup({}, 3)
        end
        topTabGroupRegInfo.operaAction = EStackAction.Push
      end
    end, self)
    self._onTabChangedProxyArr[tabLevel] = OnTabChangedProxy
    _forceSettingTabIndex = true
    curTabGroup:SetTabIndex((overrideIndex or topTabGroupRegInfo.defalutIdx) - 1)
    curTabGroup:RefreshTab()
    _forceSettingTabIndex = nil
    if bInvoke and topTabGroupRegInfo.bTriggerCallback then
      _initTab = true
      OnTabChangedProxy(overrideIndex or topTabGroupRegInfo.defalutIdx, 0, false, tabLevel)
      _initTab = nil
    else
      topTabGroupRegInfo.operaAction = EStackAction.Push
    end
    if tabLevel == 2 then
      local tabNavigatorSecondary = self:_GetCurTabNavigator(2)
      if CommonBarHDTabGroupLogic.IsShowingPrimaryStackUI() then
        tabNavigatorSecondary:SetCppValue("PrevAction", "Prev02")
        tabNavigatorSecondary:SetCppValue("NextAction", "Next02")
      else
        tabNavigatorSecondary:SetCppValue("PrevAction", "Prev01")
        tabNavigatorSecondary:SetCppValue("NextAction", "Next01")
      end
      tabNavigatorSecondary:InitKeyIcons()
    elseif tabLevel == 3 then
      do
        local tabNavigatorTertiary = self:_GetCurTabNavigator(3)
        tabNavigatorTertiary:SetCppValue("PrevAction", "Prev02")
        tabNavigatorTertiary:SetCppValue("NextAction", "Next02")
        tabNavigatorTertiary:InitKeyIcons()
      end
    end
  else
    if tabLevel == 1 then
      if not CommonBarHDTabGroupLogic.IsChangingPrimaryTab() then
        self._curTabGroupMode = self._curTabGroupMode & ~ETabGroupMode.Primary
      end
    elseif tabLevel == 2 then
      self._curTabGroupMode = self._curTabGroupMode & ~ETabGroupMode.Secondary
      self:SetTopTabGroup({}, 3)
      local stackDefaultThemeID = topTabGroupRegInfo.stackDefaultThemeID
      if stackDefaultThemeID ~= NONE_THEME_ID then
        Facade.UIManager:SetAutoApplyThemeID(stackDefaultThemeID, EApplyThemeIDChangeReason.StackDefault)
      else
        Facade.UIManager:ResetAutoApplyThemeID()
      end
    else
      self._curTabGroupMode = self._curTabGroupMode & ~ETabGroupMode.Tertiary
    end
    self._onTabChangedProxyArr[tabLevel] = nil
    self._tabGroupRegInfoCacheArr[tabLevel] = nil
    Module.CommonBar.Field:SetTabGroupRegInfoCache(tabLevel, nil)
    local curTabGroup = self:_GetCurTabGroup(tabLevel)
    if curTabGroup then
      curTabGroup:RefreshTab()
    end
  end
  self:UpdateTabVisiblity()
end

-- Original source @TopBarHD2.lua, lines 1011-1020.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:AddTertiaryTabGroup]
TopBarHD2.AddTertiaryTabGroup = function(self, tabGroupInfo)
  if self._curTabGroupMode & ETabGroupMode.Primary == 0 then
    if 0 < self._curTabGroupMode & ETabGroupMode.Tertiary then
      self:RemoveTertiaryTabGroup()
    end
    self:SetTopTabGroup(tabGroupInfo, 3, nil, true)
  else
    logwarning("you cannot add Tertiary Tab when primary Tab is Existing")
  end
end

-- Original source @TopBarHD2.lua, lines 1022-1024.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:RemoveTertiaryTabGroup]
TopBarHD2.RemoveTertiaryTabGroup = function(self)
  self:SetTopTabGroup({}, 3, nil, nil)
end

-- Original source @TopBarHD2.lua, lines 1026-1030.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:IsTabGroupVisibile]
TopBarHD2.IsTabGroupVisibile = function(self, tabLevel)
  local tabNavigator = self:_GetCurTabNavigator(tabLevel)
  return tabNavigator:IsVisible()
end

-- Original source @TopBarHD2.lua, lines 1032-1037.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnGetTabItemCount]
TopBarHD2.OnGetTabItemCount = function(self, tabLevel)
  if self._tabGroupRegInfoCacheArr[tabLevel] and self._tabGroupRegInfoCacheArr[tabLevel].tabIdxListGen then
    return #self._tabGroupRegInfoCacheArr[tabLevel].tabIdxListGen
  end
  return 0
end

-- Original source @TopBarHD2.lua, lines 1039-1240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnProcessTabItem]
TopBarHD2.OnProcessTabItem = function(self, position, itemWidget, tabLevel)
  local tabGroupRegInfo = self._tabGroupRegInfoCacheArr[tabLevel]
  local index = position + 1
  local tabName = tabGroupRegInfo.tabTxtList[index]
  local checkButton = itemWidget.wtCommonCheckBtn
  local secondaryTxt = (tabGroupRegInfo.tabSecondaryTxt or {})[index]
  secondaryTxt = secondaryTxt or ""
  local wtSecondaryTxt = checkButton.TextBlockSecondary
  if wtSecondaryTxt then
    wtSecondaryTxt:SetText(secondaryTxt)
  end
  if tabName and tabName ~= Module.CommonUILibrary.Config.Loc.NoParam then
    checkButton:SetMainTitleText4AllState(tabName)
  end
  if tabGroupRegInfo.imgPathList and tabGroupRegInfo.imgPathList[index] then
    local imgPath = tabGroupRegInfo.imgPathList[index]
    if checkButton.BP_SetIsShowIcon then
      checkButton:BP_SetIsShowIcon(true)
    end
    checkButton:SetIsShowIcon(true)
    itemWidget:AsyncSetImageIconPathAllState(imgPath, true)
    if checkButton.BP_SetIconSize then
      if tabGroupRegInfo.imgSizeList and tabGroupRegInfo.imgSizeList[index] then
        checkButton:BP_SetIconSize(tabGroupRegInfo.imgSizeList[index])
      else
        checkButton:BP_SetIconSize(FVector2D(0, 0))
      end
    end
  else
    if checkButton.BP_SetIsShowIcon then
      checkButton:BP_SetIsShowIcon(false)
    end
    checkButton:SetIsShowIcon(false)
  end
  local proxyTable, placeOperation

  local function placeOperation1(reddot)
    local anchors = FAnchors()
    anchors.Minimum = FVector2D(1, 0)
    anchors.Maximum = FVector2D(1, 0)
    local canvasSlot = reddot.Slot
    canvasSlot:SetAnchors(anchors)
    canvasSlot:SetPosition(FVector2D(0, -8))
    canvasSlot:SetAlignment(FVector2D(1, 0))
  end

  proxyTable = self._reddotProxiesArr[tabLevel]
  placeOperation = placeOperation1
  if tabGroupRegInfo.bNewReddotTrie then
    local bCreateNew = false
    local reddotRegInfo = (tabGroupRegInfo.reddotTrieRegItemList or {})[index]
    local reddotProxy = (proxyTable[index] or {})[2]
    bCreateNew = reddotRegInfo ~= nil and reddotProxy == nil
    if reddotProxy then
      bCreateNew = bCreateNew or proxyTable[index].itemWidget ~= itemWidget
      bCreateNew = bCreateNew or reddotProxy:GetTargetWidget() ~= proxyTable[index].realTarget
    end
    if bCreateNew then
      if reddotProxy then
        reddotProxy:DestroyReddot()
      end
      proxyTable[index] = nil
      local reddotTrieRegItem = tabGroupRegInfo.reddotTrieRegItemList[index]
      if reddotTrieRegItem and next(reddotTrieRegItem) then
        local newProxy
        if reddotTrieRegItem.bDynamicReddot then
          newProxy = Module.ReddotTrie:RegisterDynamicReddot(reddotTrieRegItem.observerType, reddotTrieRegItem.dynamicType, reddotTrieRegItem.fCheckFunc, reddotTrieRegItem.param, itemWidget:BP_GetReddotPanel(), reddotTrieRegItem.styleParam)
        else
          newProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(itemWidget:BP_GetReddotPanel(), reddotTrieRegItem.reddotDataConfigWithStyleList)
        end
        if newProxy then
          newProxy:SetDotPlaceMode(EReddotPlaceMode.Custom, placeOperation)
          proxyTable[index] = {
            reddotTrieRegItem.uiNavId,
            newProxy,
            bNewReddotTrie = tabGroupRegInfo.bNewReddotTrie,
            itemWidget = itemWidget,
            realTarget = newProxy:GetTargetWidget(),
            bDynamicReddot = reddotTrieRegItem.bDynamicReddot,
            observerType = reddotTrieRegItem.observerType,
            dynamicType = reddotTrieRegItem.dynamicType
          }
        end
      end
    end
  elseif tabGroupRegInfo.reddotRegItemList and next(tabGroupRegInfo.reddotRegItemList) and not proxyTable[index] then
    local reddotRegItem = tabGroupRegInfo.reddotRegItemList[index]
    if next(reddotRegItem) then
      local newProxy = CommonBarReddotLogic.RegReddotOld(itemWidget:BP_GetReddotPanel(), "", reddotRegItem, function(reddot)
        local anchors = FAnchors()
        anchors.Minimum = FVector2D(1, 0)
        anchors.Maximum = FVector2D(1, 0)
        local canvasSlot = reddot.Slot
        canvasSlot:SetAnchors(anchors)
        canvasSlot:SetPosition(FVector2D(26, -22))
        canvasSlot:SetAlignment(FVector2D(1, 0))
      end)
      proxyTable[index] = {
        reddotRegItem.uiNavId,
        newProxy,
        bNewReddotTrie = tabGroupRegInfo.bNewReddotTrie
      }
    end
  end
  local lockDataCache = self._lockDataCacheArr[tabLevel]
  if not lockDataCache[index] and tabGroupRegInfo.lockDataList and tabGroupRegInfo.lockDataList[index] then
    local lockData = tabGroupRegInfo.lockDataList[index]
    if next(lockData) then
      local newLockData = UILockData:NewIns(itemWidget, lockData.firstLockID, lockData.secondLockID, lockData.uiNavID, lockData.fFailedCallback, lockData.failedCallbackCaller, lockData.fCustomLockChecker, lockData.customLockCheckerCaller)
      lockDataCache[index] = newLockData
    end
  end
  local lockDataCache = self._lockDataCacheArr and self._lockDataCacheArr[tabLevel] or nil
  CommonBarUnlockLogic.TryUpdateWithLockData(lockDataCache, index, itemWidget)
  local guideCfg = Module.Guide.Config
  if tabLevel == 1 then
    Module.Guide:AddGuideWidgetProxy(string.format(guideCfg.EGuideProxyWidget.guideProxyTopBarPrimaryFormat, position), itemWidget.UINavID == UIName2ID.DFCommonTabS1_HD and itemWidget._wtForGuide or itemWidget:BP_GetReddotPanel())
  end
  local key = string.format(guideCfg.EGuideProxyWidget.guideProxyTopBarHDFormat, tabLevel or 0, position or 0)
  Module.Guide:AddGuideWidgetProxy(key, itemWidget)
end

-- Original source @TopBarHD2.lua, lines 1242-1254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_GetCurTabGroup]
TopBarHD2.GetCurTabGroup = function(self, tabLevel)
  if tabLevel == 1 then
    return self._wtTabGroupPrimary
  elseif tabLevel == 2 then
    if self._curTabGroupMode & ETabGroupMode.Primary == 0 then
      return self._wtTabGroupSecondary
    else
      return self._wtTabGroupSecondary2
    end
  else
    return self._wtTabGroupTertiary
  end
end

-- Original source @TopBarHD2.lua, lines 1256-1268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_GetCurTabNavigator]
TopBarHD2.GetCurTabNavigator = function(self, tabLevel)
  if tabLevel == 1 then
    return self._wtTabNavigatorPrimary
  elseif tabLevel == 2 then
    if self._curTabGroupMode & ETabGroupMode.Primary == 0 then
      return self._wtTabNavigatorSecondary
    else
      return self._wtTabNavigatorSecondary2
    end
  else
    return self._wtTabNavigatorTertiary
  end
end

-- Original source @TopBarHD2.lua, lines 1270-1286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnTabIndexChanged]
TopBarHD2.OnTabIndexChanged = function(self, tabIndex, lastTabIndex, tabLevel)
  logframe("TopBarHD:_OnTabIndexChanged(tabIndex, lastTabIndex, tabLevel)", tabIndex, lastTabIndex, tabLevel)
  local dataIdx = tabIndex + 1
  if tabLevel == 1 or tabLevel == 2 then
    self:TryUpdateThemeID(dataIdx, tabLevel)
  end
  local proxy = self._onTabChangedProxyArr[tabLevel]
  Config.evtOnTopBarTabChanged:Invoke(tabIndex, lastTabIndex, tabLevel)
  if proxy then
    proxy(tabIndex + 1, lastTabIndex + 1, true, tabLevel)
  end
  Module.Guide:SendMsg(EGuideMsgSig.TopbarHDTabIndexChanged, tabLevel, tabIndex, lastTabIndex)
end

-- Original source @TopBarHD2.lua, lines 1288-1291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:CheckTopTabGroup]
TopBarHD2.CheckTopTabGroup = function(self, index, bForceCallback, tabLevel)
  local tabGroup = self:_GetCurTabGroup(tabLevel)
  tabGroup:SetTabIndex(index - 1, bForceCallback)
end

-- Original source @TopBarHD2.lua, lines 1294-1299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:NavigationSetTopTabGroup]
TopBarHD2.NavigationSetTopTabGroup = function(self, index, tabLevel)
  local tabGroup = self:_GetCurTabGroup(tabLevel)
  if tabGroup and tabGroup.NavigationClickByIndex then
    tabGroup:NavigationClickByIndex(index - 1)
  end
end

-- Original source @TopBarHD2.lua, lines 1301-1309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:GetCurrentTopTabIndex]
TopBarHD2.GetCurrentTopTabIndex = function(self, tabLevel)
  local tabGroup = self:_GetCurTabGroup(tabLevel)
  if tabGroup and not hasdestroy(tabGroup) then
    return tabGroup:GetCurSelectedIndex() + 1
  else
    logwarning("TopBarHD:GetCurrentTopTabIndex tabGroup is nil")
    return 0
  end
end

-- Original source @TopBarHD2.lua, lines 1315-1330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_TrySetAvatarMainVisibility]
TopBarHD2.TrySetAvatarMainVisibility = function(self, bVisible)
  if bVisible then
    if WidgetUtil.IsGamepad() and self.currentViewUINavID and self.currentViewUINavID ~= UIName2ID.IrisWorldEntryMainPanel and self.currentViewUINavID ~= UIName2ID.BattlefieldEntryMainPanel then
      self._wtAvatarMain:Hide()
    else
      self._wtAvatarMain:Show()
      if WidgetUtil.IsGamepad() then
        self._wtAvatarMain:GamepadEnter()
      else
        self._wtAvatarMain:GamepadExit()
      end
    end
  else
    self._wtAvatarMain:Hide()
  end
end

-- Original source @TopBarHD2.lua, lines 1332-1435.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopSideStyle]
TopBarHD2.SetTopSideStyle = function(self, style, currentView)
  local ETopBarStyleFlag = Config.ETopBarStyleFlag
  if not Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow()) and Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Lobby then
    style = style & ~(ETopBarStyleFlag.Team | ETopBarStyleFlag.Friends | ETopBarStyleFlag.Mail | ETopBarStyleFlag.LiveRadio)
  end
  self:_BindCurrencyAction(false)
  self:_BindMailAction(false)
  self:_BindSettingsAction(false)
  if style & ETopBarStyleFlag.Currency == 0 then
    self:SetCurrencyVisible(false)
  else
    self:SetCurrencyVisible(true)
    self:_BindCurrencyAction(true)
  end
  if currentView then
    self.currentViewUINavID = currentView.UINavID
  end
  if self._wtAvatarMain then
    if style & ETopBarStyleFlag.Team == 0 then
      self:_TrySetAvatarMainVisibility(false)
    else
      self:_TrySetAvatarMainVisibility(true)
    end
  end
  if style & ETopBarStyleFlag.Mail == 0 then
    self._wtWBP_ButtonMail:Collapsed()
    self:_BindMailAction(false)
    self:_ToggleMailReddot(false)
  else
    self._wtWBP_ButtonMail:SelfHitTestInvisible()
    self:_BindMailAction(true)
    self:_ToggleMailReddot(true)
  end
  if style & ETopBarStyleFlag.Settings == 0 then
    self._wtWBP_ButtonSet:Collapsed()
    self:_BindSettingsAction(false)
  else
    self._wtWBP_ButtonSet:SelfHitTestInvisible()
    self:_BindSettingsAction(true)
  end
  if style & ETopBarStyleFlag.Title == 0 then
    self._wtCPTile:Collapsed()
    self:BP_ToggleBarLine(true)
  else
    self._wtCPTile:SelfHitTestInvisible()
    self:BP_ToggleBarLine(false)
  end
  local animMask = ETopBarStyleFlag.Friends | ETopBarStyleFlag.Team
  local playAnim = false
  if self._curStyle then
    if self._curStyle & animMask ~= style & animMask then
      playAnim = true
    end
  else
    playAnim = true
  end
  if playAnim then
    self:PlayWidgetAnim(self.WBP_TopBarHDSlotPanelV1_in_01)
  end
  self._curStyle = style
  self:UpdateBottomBg()
  local bShowNetSignal = CommonBarRegLogic.GetStackUITopBarNetSignal(currentView)
  self:SetCurrencyLeftIcons(style, bShowNetSignal)
end

-- Original source @TopBarHD2.lua, lines 1437-1439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:NeedBottomBg]
TopBarHD2.NeedBottomBg = function(self)
  return self._curStyle & Config.ETopBarStyleFlag.Team > 0
end

-- Original source @TopBarHD2.lua, lines 1441-1455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:UpdateBottomBg]
TopBarHD2.UpdateBottomBg = function(self)
  local bShow = self:NeedBottomBg()
  if not bShow then
    local bottomBar = Module.CommonBar.Field:GetBottomBar()
    if not hasdestroy(bottomBar) and not bShow then
      bShow = bottomBar:NeedBottomBg()
    end
  end
  if bShow then
    self._wtAvatarBackground:SelfHitTestInvisible()
  else
    self._wtAvatarBackground:Collapsed()
  end
end

-- Original source @TopBarHD2.lua, lines 1457-1459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetDefaultTopBackBarStyle]
TopBarHD2.SetDefaultTopBackBarStyle = function(self, bIsGreenStyle)
end

-- Original source @TopBarHD2.lua, lines 1461-1467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopBarVisible]
TopBarHD2.SetTopBarVisible = function(self, bVisible)
  if bVisible then
    self:Show(false)
  else
    self:Hide(true, true)
  end
end

-- Original source @TopBarHD2.lua, lines 1470-1472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:IsCurrencyTopBarVisible]
TopBarHD2.IsCurrencyTopBarVisible = function(self)
  return self._wtGP_Currency:IsVisible() and table.nums(self._mapId2InstanceId) > 0
end

-- Original source @TopBarHD2.lua, lines 1474-1485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopBarAndSecPanVisible]
TopBarHD2.SetTopBarAndSecPanVisible = function(self, bVisible)
  if bVisible then
    self._wtTabNavigatorSecondary:Visible()
    self._wtTabNavigatorSecondary:BindActions()
  else
    self._wtTabNavigatorSecondary:Collapsed()
    self._wtTabNavigatorSecondary:UnbindActions()
  end
end

-- Original source @TopBarHD2.lua, lines 1487-1489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopRenderOpacity]
TopBarHD2.SetTopRenderOpacity = function(self, renderOpacity)
  self:SetRenderOpacity(renderOpacity)
end

-- Original source @TopBarHD2.lua, lines 1491-1521.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetTopGroupTabVisible]
TopBarHD2.SetTopGroupTabVisible = function(self, bVisible, tabLevel)
  local tabNavigator = self:_GetCurTabNavigator(tabLevel)
  if tabNavigator == nil or hasdestroy(tabNavigator) then
    logwarning("TopBarHD:SetTopGroupTabVisible tabNavigator is nil")
    return
  end
  if bVisible then
    tabNavigator:BindActions()
    tabNavigator:SelfHitTestInvisible()
    if tabLevel == 1 then
      self._curTabGroupMode = self._curTabGroupMode | ETabGroupMode.Primary
    elseif tabLevel == 2 then
      self._curTabGroupMode = self._curTabGroupMode | ETabGroupMode.Secondary
    else
      self._curTabGroupMode = self._curTabGroupMode | ETabGroupMode.Tertiary
    end
    local tab = self:_GetCurTabGroup(tabLevel)
  else
    tabNavigator:UnbindActions()
    tabNavigator:Collapsed()
    if tabLevel == 1 then
      self._curTabGroupMode = self._curTabGroupMode & ~ETabGroupMode.Primary
    elseif tabLevel == 2 then
      self._curTabGroupMode = self._curTabGroupMode & ~ETabGroupMode.Secondary
    else
      self._curTabGroupMode = self._curTabGroupMode & ~ETabGroupMode.Tertiary
    end
  end
end

-- Original source @TopBarHD2.lua, lines 1523-1525.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:GetHDTopTabGroupMode]
TopBarHD2.GetHDTopTabGroupMode = function(self)
  return self._curTabGroupMode
end

-- Original source @TopBarHD2.lua, lines 1527-1529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnShowBegin]
TopBarHD2.OnShowBegin = function(self)
  romzhang_("TopBarHD:OnShowBegin")
end

-- Original source @TopBarHD2.lua, lines 1534-1593.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:UpdateTabVisiblity]
TopBarHD2.UpdateTabVisiblity = function(self)
  if self._curTabGroupMode & ETabGroupMode.Primary > 0 then
    self._wtTabNavigatorPrimary:SelfHitTestInvisible()
    self._wtTabNavigatorPrimary:BindActions()
  else
    self._wtTabNavigatorPrimary:Collapsed()
    self._wtTabNavigatorPrimary:UnbindActions()
  end
  if 0 < self._curTabGroupMode & ETabGroupMode.Secondary then
    if self._curTabGroupMode & ETabGroupMode.Primary == 0 then
      self._wtTabNavigatorSecondary:SelfHitTestInvisible()
      self._wtTabNavigatorSecondary:BindActions()
      self._wtTabNavigatorSecondary2:Collapsed()
      self._wtTabNavigatorSecondary2:UnbindActions()
    else
      self._wtTabNavigatorSecondary2:SelfHitTestInvisible()
      self._wtTabNavigatorSecondary2:BindActions()
      self._wtTabNavigatorSecondary:Collapsed()
      self._wtTabNavigatorSecondary:UnbindActions()
    end
  else
    self._wtTabNavigatorSecondary:Collapsed()
    self._wtTabNavigatorSecondary:UnbindActions()
    self._wtTabNavigatorSecondary2:Collapsed()
    self._wtTabNavigatorSecondary2:UnbindActions()
  end
  if 0 < self._curTabGroupMode & ETabGroupMode.Tertiary then
    self._wtTabNavigatorTertiary:SelfHitTestInvisible()
    self._wtTabNavigatorTertiary:BindActions()
  else
    self._wtTabNavigatorTertiary:Collapsed()
    self._wtTabNavigatorTertiary:UnbindActions()
  end
  for i = 1, #self._tabsPanelMap do
    local panel = self._tabsPanelMap[i]
    if panel.navigator:IsVisible() and 1 < panel.group._wtTabContainer:GetChildrenCount() then
      panel.navigator._wtPrevKeyIcon:Visible()
      panel.navigator._wtNextKeyIcon:Visible()
    else
      panel.navigator._wtPrevKeyIcon:Collapsed()
      panel.navigator._wtNextKeyIcon:Collapsed()
    end
  end
  self:BP_SetTabStyle(self._curTabGroupMode)
  if IsPS5Family() and self._wtDFImage_Mask then
    self._wtDFImage_Mask:Collapsed()
  end
end

-- Original source @TopBarHD2.lua, lines 1598-1604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnStackViewBeforeChange]
TopBarHD2.OnStackViewBeforeChange = function(self, operaViewId, proStackOperaAction)
  romzhang_("TopBarHD:OnStackViewBeforeChange start")
  if self._wtSideBar then
    self._wtSideBar:SetSideBar({})
    self._wtSideBar:Hide()
  end
end

-- Original source @TopBarHD2.lua, lines 1606-1638.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnStackViewChange].<upvalue:_HandleStackTab>
TopBarHD2.OnStackViewChange__L1606_1638 = function(self, uiInst, operaAction)
  local overrideIndex
  if not CommonBarHDTabGroupLogic.IsPrimaryTabUI(uiInst) then
    self:SetTopGroupTabVisible(false, 1)
  end
  if not CommonBarHDTabGroupLogic.HasPrimarySubTab(uiInst) then
    local tabGroupRegInfo = CommonBarRegLogic.GetStackUITopBarTabGroupRegInfoProcess(uiInst)
    tabGroupRegInfo.operaAction = operaAction
    self:SetTopTabGroup(tabGroupRegInfo, 2, overrideIndex, true)
  else
  end
end

-- Original source @TopBarHD2.lua, lines 1640-1651.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:RecoverDefaultTabIndex]
TopBarHD2.RecoverDefaultTabIndex = function(self, tabLevel)
  local regInfo = self._tabGroupRegInfoCacheArr[tabLevel]
  if tabLevel == 3 then
    local parentTabGroupRegInfo = self._tabGroupRegInfoCacheArr[2]
    if parentTabGroupRegInfo and parentTabGroupRegInfo.tertiaryTabs then
      regInfo = parentTabGroupRegInfo.tertiaryTabs[parentTabGroupRegInfo.defalutIdx]
    end
  end
  if regInfo then
    regInfo.defalutIdx = regInfo.initIdx
  end
end

-- Original source @TopBarHD2.lua, lines 1653-1714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnStackViewChange]
TopBarHD2.OnStackViewChange__L1653_1714 = function(self, operaViewId, operaAction)
  romzhang_("TopBarHD:OnStackViewChange finish", operaViewId, operaAction)
  local curUIInst = Facade.UIManager:GetCurrentStackUI()
  curUIInst = getfromweak(curUIInst)
  if operaAction == EStackAction.Pop then
    self:RecoverDefaultTabIndex(2)
    self:RecoverDefaultTabIndex(3)
  end
  if operaAction == EStackAction.Pop and not CommonBarHDTabGroupLogic.IsPrimaryTabUIID(operaViewId) then
    self:SetTopTabGroup({}, 2)
  end
  CommonBarHDTabGroupLogic.HookPrimaryTabChange(curUIInst)
  if not hasdestroy(curUIInst) then
    _HandleStackTab(self, curUIInst, operaAction)
    local bHide = CommonBarRegLogic.GetStackUIHideBarProcess(curUIInst)
    if bHide then
      self:Hide(true, true)
    else
      self:Show(false)
      local titleText = CommonBarRegLogic.GetStackUITopBarTitleProcess(curUIInst)
      if titleText ~= "" then
        self:ChangeTitle(titleText)
      end
      local style = CommonBarRegLogic.GetStackUITopBarStyleProcess(curUIInst)
      if CommonBarHDTabGroupLogic.IsPrimaryTabUI(curUIInst) then
        style = Module.CommonBar.Config.TopBarStyle.DefaultPrimary | style
        style = style & ~Module.CommonBar.Config.ETopBarStyleFlag.Title
      end
      self:SetTopSideStyle(style, curUIInst)
      local currencyIDForShowList = CommonBarRegLogic.GetStackUITopBarCurrencyTypeListProcess(curUIInst)
      self:SetTopCurrencyTypes(currencyIDForShowList, curUIInst)
    end
  elseif not CommonBarHDTabGroupLogic.IsChangingPrimaryTab() then
    self:Hide(true, true)
  end
  Timer.DelayCall(0.01, function()
    Module.CommonBar.Config.evtTopBarFreshFinished:Invoke()
    if table.nums(self._mapId2InstanceId) > 0 then
      Module.CommonBar.Config.evtTopBarCurrencyVisible:Invoke(true)
    end
  end, self)
end

-- Original source @TopBarHD2.lua, lines 1716-1717.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnPopViewChange]
TopBarHD2.OnPopViewChange = function(self, curLastPopIdx)
end

-- Original source @TopBarHD2.lua, lines 1719-1720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_ShowModuleNtf]
TopBarHD2.ShowModuleNtf = function(self, moduleId)
end

-- Original source @TopBarHD2.lua, lines 1722-1727.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:GetTabGroupWidget]
TopBarHD2.GetTabGroupWidget = function(self, tabLevel)
  if tabLevel == 1 then
    return self._wtHbTabGroup
  else
  end
end

-- Original source @TopBarHD2.lua, lines 1729-1736.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:GetTopNavigationEntrance]
TopBarHD2.GetTopNavigationEntrance = function(self)
  if self._wtBtn_Mail:IsVisible() then
    return self._wtBtn_Mail
  elseif self._wtBtn_Settings:IsVisible() then
    return self._wtBtn_Settings
  end
  return nil
end

-- Original source @TopBarHD2.lua, lines 1738-1742.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:GetBottomNavigationEntrance]
TopBarHD2.GetBottomNavigationEntrance = function(self)
  return nil
end

-- Original source @TopBarHD2.lua, lines 1744-1749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OpenRechargeTriangleCurrencyPage]
TopBarHD2.OpenRechargeTriangleCurrencyPage = function(self)
  if self._childCurrencyWidget1 then
    self._childCurrencyWidget1:OnCharge()
  end
  local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMCommonBar)
end

-- Original source @TopBarHD2.lua, lines 1751-1756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OpenRechargeMandelCurrencyPage]
TopBarHD2.OpenRechargeMandelCurrencyPage = function(self)
  if self._childCurrencyWidget2 then
    self._childCurrencyWidget2:OnCharge()
  end
  local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMCommonBar)
end

-- Original source @TopBarHD2.lua, lines 1758-1762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnConfirmBtnInLongPressing]
TopBarHD2.OnConfirmBtnInLongPressing = function(self, Percent)
  if self._wtCurrencyKeyIcon then
    self._wtCurrencyKeyIcon:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @TopBarHD2.lua, lines 1764-1768.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnConfirmBtnLongPressFinished]
TopBarHD2.OnConfirmBtnLongPressFinished = function(self)
  if self._wtCurrencyKeyIcon then
    self._wtCurrencyKeyIcon:BP_UpdateProgressBar(0)
  end
end

-- Original source @TopBarHD2.lua, lines 1770-1774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnConfirmBtnInLongPressing2]
TopBarHD2.OnConfirmBtnInLongPressing2 = function(self, Percent)
  if self._wtCurrencyKeyIcon2 then
    self._wtCurrencyKeyIcon2:BP_UpdateProgressBar(Percent)
  end
end

-- Original source @TopBarHD2.lua, lines 1776-1780.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:OnConfirmBtnLongPressFinished2]
TopBarHD2.OnConfirmBtnLongPressFinished2 = function(self)
  if self._wtCurrencyKeyIcon2 then
    self._wtCurrencyKeyIcon2:BP_UpdateProgressBar(0)
  end
end

-- Original source @TopBarHD2.lua, lines 1784-1794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnInputTypeChanged]
TopBarHD2.OnInputTypeChanged = function(self, inputType)
  local ETopBarStyleFlag = Config.ETopBarStyleFlag
  if self._wtAvatarMain then
    if self._curStyle & ETopBarStyleFlag.Team == 0 then
      self:_TrySetAvatarMainVisibility(false)
    else
      self:_TrySetAvatarMainVisibility(true)
    end
  end
end

-- Original source @TopBarHD2.lua, lines 1797-1806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:GetOrAddSideBar]
TopBarHD2.GetOrAddSideBar = function(self)
  if not self._wtSideBar then
    local weakSideBar = Facade.UIManager:AddSubUI(self, UIName2ID.SideBarGamepad, self._wtCanvasRoot, nil)
    self._wtSideBar = getfromweak(weakSideBar)
    self._wtSideBar.Slot:SetZOrder(1)
    UIUtil.SetWidgetToParent_Full(self._wtSideBar, self._wtCanvasRoot)
  end
  return self._wtSideBar
end

-- Original source @TopBarHD2.lua, lines 1808-1813.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetSideBar]
TopBarHD2.SetSideBar = function(self, MainTabInputSummaryV2)
  local sideBar = self:GetOrAddSideBar()
  if sideBar then
    sideBar:SetSideBar(MainTabInputSummaryV2)
  end
end

-- Original source @TopBarHD2.lua, lines 1815-1824.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetIsSideBarVisible]
TopBarHD2.SetIsSideBarVisible = function(self, bInVisible)
  local sideBar = self:GetOrAddSideBar()
  if sideBar then
    if bInVisible then
      sideBar:Show()
    else
      sideBar:Hide()
    end
  end
end

-- Original source @TopBarHD2.lua, lines 1826-1831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetNavGroup]
TopBarHD2.SetNavGroup = function(self, navMgr)
  local sideBar = self:GetOrAddSideBar()
  if sideBar then
    sideBar:SetNavGroup(navMgr)
  end
end

-- Original source @TopBarHD2.lua, lines 1835-1847.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:TryUpdateThemeID]
TopBarHD2.TryUpdateThemeID = function(self, dataIdx, tabLevel)
  local tabGroupRegInfo = self._tabGroupRegInfoCacheArr[tabLevel]
  if tabGroupRegInfo and tabGroupRegInfo.themeIDList then
    local themeID = tabGroupRegInfo.themeIDList[dataIdx]
    if themeID then
      Facade.UIManager:SetAutoApplyThemeID(themeID, EApplyThemeIDChangeReason.TabSelection)
    else
      Facade.UIManager:ResetAutoApplyThemeID()
    end
  else
    Facade.UIManager:ResetAutoApplyThemeID()
  end
end

-- Original source @TopBarHD2.lua, lines 1852-1855.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnPackStateChanged]
TopBarHD2.OnPackStateChanged = function(self, packID)
  loginfo("TopBarHD:_OnPackStateChanged" .. packID)
  self:_RefreshSettingButtonState()
end

-- Original source @TopBarHD2.lua, lines 1857-1873.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_RefreshSettingButtonState]
TopBarHD2.RefreshSettingButtonState = function(self)
  loginfo("TopBarHD:_RefreshSettingButtonState")
  if Facade.ModuleManager:IsModuleValid("ExpansionPackCoordinator") then
    if Module.ExpansionPackCoordinator:HaveInstallingQuests() then
      loginfo("TopBarHD:_RefreshSettingButtonState HaveInstallingQuests TRUE")
      self._wtBtn_Settings_Icon:AsyncSetImagePath(Module.CommonBar.Config.SettingButtonState.Download)
      self._wtWBP_ButtonSet:SetStyle(1)
    else
      loginfo("TopBarHD:_RefreshSettingButtonState HaveInstallingQuests NO")
      self._wtBtn_Settings_Icon:AsyncSetImagePath(Module.CommonBar.Config.SettingButtonState.Normal)
      self._wtWBP_ButtonSet:SetStyle(0)
    end
  else
    loginfo("TopBarHD:_RefreshSettingButtonState ExpansionPackCoordinator module not loaded")
  end
end

-- Original source @TopBarHD2.lua, lines 1878-1883.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:ReleaseCurrencyLeftReddotProxies]
TopBarHD2.ReleaseCurrencyLeftReddotProxies = function(self)
  for _, proxy in pairs(self._reddotProxyTable) do
    Module.ReddotTrie:UnRegisterStaticReddotDot(proxy[2])
  end
  self._reddotProxyTable = {}
end

-- Original source @TopBarHD2.lua, lines 1885-1897.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetNetSignVisible]
TopBarHD2.SetNetSignVisible = function(self, bVisible)
  if bVisible and not IsInEditor() and IsHD() and IsBuildRegionCN() then
    local topBarButton = self:GetTopBarHDBtn("WIFI")
    if topBarButton then
      topBarButton:Show(true, true)
    end
  else
    local topBarButton = self:GetTopBarHDBtn("WIFI")
    if topBarButton then
      topBarButton:Hide(true, true)
    end
  end
end

-- Original source @TopBarHD2.lua, lines 1899-2003.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:SetCurrencyLeftIcons]
TopBarHD2.SetCurrencyLeftIcons = function(self, curStyle, bShowNetSignal)
  bShowNetSignal = setdefault(bShowNetSignal, false)
  local Config = Module.CommonBar.Config
  local minVisibleBtn
  local curDrawMaxIndx = 0
  local barIdx = 0
  Facade.UIManager:RemoveSubUIByParent(self, self._wtHbCurrencyLeft)
  self:ReleaseCurrencyLeftReddotProxies()
  self._mapConfigIdx2BarIdx = {}
  if Config.PCTopCurrencyLeftInfo and next(Config.PCTopCurrencyLeftInfo) then
    for index, tabInfo in ipairs(Config.PCTopCurrencyLeftInfo) do
      if Module.CommonBar.Field:CheckTabBtnShow(tabInfo, curStyle, bShowNetSignal) then
        barIdx = barIdx + 1
        self._mapConfigIdx2BarIdx[index] = barIdx
        local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.TopBarHDIconBtn, self._wtHbCurrencyLeft, barIdx, tabInfo)
        local topBarButton = getfromweak(weakUIIns)
        if topBarButton then
          if tabInfo.iconID then
            topBarButton:SetBtnIcon(tabInfo.iconID)
          end
          if tabInfo.btnTitle then
            topBarButton:SetBtnTitle(tabInfo.btnTitle)
          end
          local firstLockID = tabInfo.firstLockID or false
          local secondLockID = tabInfo.secondLockID or false
          local lockData = {
            firstLockID = firstLockID,
            secondLockID = secondLockID,
            uiNavID = tabInfo.openUIID,
            fFailedCallback = tabInfo.openFaildFunc,
            failedCallbackCaller = nil,
            fCustomLockChecker = tabInfo.customCheckFunc,
            customLockCheckerCaller = nil
          }
          CommonBarUnlockLogic.InitBarBtnClickedState(topBarButton, tabInfo.openFunc, lockData)
          topBarButton:SetLastBtnShow(false)
          curDrawMaxIndx = curDrawMaxIndx + 1
          local hbSlot = UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(topBarButton)
          if hbSlot then
            local padding = self.BP_CurrencyLeftPadding and self.BP_CurrencyLeftPadding or FMargin(0, 0, 0, 0)
            local sizeRule = self.BP_CurrencyLeftSizeRule and self.BP_CurrencyLeftSizeRule or ESlateSizeRule.Automatic
            local horizontalAlign = self.BP_CurrencyLeftHorizontalAlign and self.BP_CurrencyLeftHorizontalAlign or EHorizontalAlignment.HAlign_Left
            local verticalAlign = self.BP_CurrencyLeftVerticalAlign and self.BP_CurrencyLeftVerticalAlign or EVerticalAlignment.VAlign_Center
            hbSlot:SetPadding(padding)
            hbSlot:SetSize(FSlateChildSize(sizeRule))
            hbSlot:SetHorizontalAlignment(horizontalAlign)
            hbSlot:SetVerticalAlignment(verticalAlign)
          end
          if topBarButton:IsVisible() and minVisibleBtn == nil then
            minVisibleBtn = topBarButton
          end
          if topBarButton.bCacheUnlock == true then
            local function placeOperation1(reddot)
              local anchors = FAnchors()
              
              anchors.Minimum = FVector2D(1, 0)
              anchors.Maximum = FVector2D(1, 0)
              local canvasSlot = reddot.Slot
              canvasSlot:SetAnchors(anchors)
              canvasSlot:SetPosition(FVector2D(0, 0))
              canvasSlot:SetAlignment(FVector2D(1, 0))
            end
            
            local reddotTrieTabRegItem = tabInfo.reddotTrieTabRegItem
            if reddotTrieTabRegItem and not self._reddotProxyTable[barIdx] and next(reddotTrieTabRegItem) then
              local reddotDataConfigWithStyleList = reddotTrieTabRegItem.reddotDataConfigWithStyleList
              local newProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(topBarButton:BP_GetReddotPanel(), reddotDataConfigWithStyleList)
              if newProxy then
                newProxy:SetDotPlaceMode(EReddotPlaceMode.Custom, placeOperation1)
                self._reddotProxyTable[barIdx] = {
                  reddotTrieTabRegItem.uiNavId,
                  newProxy,
                  bNewReddotTrie = true
                }
              end
            end
          end
        end
      end
    end
    if minVisibleBtn and minVisibleBtn.SetLastBtnShow then
      minVisibleBtn:SetLastBtnShow(true)
      local hbSlot = UWidgetLayoutLibrary.SlotAsVerticalBoxSlot(minVisibleBtn)
      if hbSlot then
        hbSlot:SetPadding(FMargin(0, 0, 0, 0))
      end
    end
  end
end

-- Original source @TopBarHD2.lua, lines 2005-2028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:GetTopBarHDBtn]
TopBarHD2.GetTopBarHDBtn = function(self, findEnGame)
  local configIdx
  local Config = Module.CommonBar.Config
  if Config.PCTopCurrencyLeftInfo and next(Config.PCTopCurrencyLeftInfo) then
    for index, tabInfo in ipairs(Config.PCTopCurrencyLeftInfo) do
      if tabInfo.enName == findEnGame then
        configIdx = index
        break
      end
    end
  end
  if configIdx then
    local barIndex = self._mapConfigIdx2BarIdx[configIdx]
    if barIndex then
      local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.TopBarHDIconBtn, barIndex)
      local topBarButton = getfromweak(weakUIIns)
      if topBarButton then
        return topBarButton
      end
    end
  end
  logwarning("TopBarHD:GetTopBarHDBtn: No button found for configIdx: " .. tostring(configIdx))
  return nil
end

-- Original source @TopBarHD2.lua, lines 2030-2038.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHD2][string:_OnUpdateNetworkStatus]
TopBarHD2.OnUpdateNetworkStatus = function(self, realPing, level)
  local imagePath = Module.CommonBar.Config.NetworkStatusImgPathList[level]
  if imagePath then
    local topBarButton = self:GetTopBarHDBtn("WIFI")
    if topBarButton then
      topBarButton:SetBtnIconByPath(imagePath)
    end
  end
end

return TopBarHD2
