-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingOtherPanel
-- Debug sources: @SystemSettingOtherPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingOtherPanel = {}

-- Original source @SystemSettingOtherPanel.lua, lines 11-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingOtherPanel][string:Ctor]
SystemSettingOtherPanel.Ctor = function(self)
  self._wtCanvasFrontEnd = self:Wnd("FrontEnd", UIWidgetBase)
  self._wtCanvasInGame = self:Wnd("InGame", UIWidgetBase)
  self._gmCheckBox = self:Wnd("GMCheckBox", UICheckBox)
  self._gmCheckBox:SetCallback(self._OnCheckStateChanged, self)
  if not VersionUtil.IsShipping() then
    self._gmCheckBox:SetIsChecked(Module.GM:IsGMButtonPanelOpened(), false)
  end
  self._gmCheckBoxIngame = self:Wnd("GMCheckBox_1", UICheckBox)
  self._wtBtnReturnModeHall = self:Wnd("ReturnModeHall", UIButton)
  self._wtBtnReturnModeHall:Event("OnClicked", self._OnReturnModeHallClick, self)
  self._wtLogoutAccountBtn = self:Wnd("LogoutAccountBtn", UIButton)
  self._wtLogoutAccountBtn:Event("OnClicked", self._OnLogoutAccountBtnClick, self)
  self._wtLogoutAccountTBWidget = self:Wnd("CommonButton_V1_1", UIWidgetBase)
  if CloseModuleType.bIsCloseGM then
    self._gmCheckBox:Collapsed()
  end
  self._hideListCE = {
    self._gmCheckBox,
    self._gmCheckBoxIngame
  }
end

-- Original source @SystemSettingOtherPanel.lua, lines 43-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingOtherPanel][string:OnOpen]
SystemSettingOtherPanel.OnOpen = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    logerror("horis SystemSettingOtherPanel: GameFlow Is FrontEnd Show FrontEndOther")
    self._wtCanvasFrontEnd:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtCanvasInGame:Collapsed()
    self._wtLogoutAccountTBWidget:SetName(string.format("<Btn_1_Default>%s</>", Module.SystemSetting.Config.Loc.BtnQuitGame))
  else
    logerror("horis SystemSettingOtherPanel: GameFlow Is Game Show GameOther")
    self._wtCanvasFrontEnd:Collapsed()
    self._wtCanvasInGame:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  if not SystemSettingLogic.IsLogin() then
    local log = string.format("horis SystemSettingOtherPanel: PlayerId Is %d Show GameOther", Server.AccountServer:GetPlayerId())
    logerror(log)
    self._wtCanvasFrontEnd:Collapsed()
    self._wtCanvasInGame:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  self:_HideButton()
end

-- Original source @SystemSettingOtherPanel.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingOtherPanel][string:_HideButton]
SystemSettingOtherPanel.HideButton = function(self)
  if CloseModuleType.bIsCloseGM then
    for _, widget in pairs(self._hideListCE) do
      widget:Collapsed()
    end
  end
end

-- Original source @SystemSettingOtherPanel.lua, lines 74-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingOtherPanel][string:_OnCheckStateChanged]
SystemSettingOtherPanel.OnCheckStateChanged = function(self, bIsChecked)
  if not VersionUtil.IsShipping() then
    if bIsChecked then
      Module.GM:OpenGMButtonPanel()
    else
      Module.GM:CloseGMButtonPanel()
    end
  end
end

-- Original source @SystemSettingOtherPanel.lua, lines 84-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingOtherPanel][string:_OnReturnModeHallClick]
SystemSettingOtherPanel.OnReturnModeHallClick = function(self)
  logwarning("SystemSettingOtherPanel:_OnReturnModeHallClick")
  Module.IrisSafeHouse:EnterModeHallFlow()
end

-- Original source @SystemSettingOtherPanel.lua, lines 89-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingOtherPanel][string:_OnLogoutAccountBtnClick]
SystemSettingOtherPanel.OnLogoutAccountBtnClick = function(self)
  loginfo("GMHandleLogic.ExitAccount", _WITH_EDITOR == 1)

  local function confirmFunc()
  end

  if _WITH_EDITOR == 1 then
    function confirmFunc()
      Module.Login:BackToLogin()
    end
  else
    function confirmFunc()
      Module.Login:Logout()
    end
  end
  LuaGlobalEvents.evtManagerShowConfirm:Invoke(Module.SystemSetting.Config.Loc.QuitGame, SafeCallBack(confirmFunc), nil, Module.SystemSetting.Config.Loc.Cancel, Module.SystemSetting.Config.Loc.Confirm)
end

return SystemSettingOtherPanel
