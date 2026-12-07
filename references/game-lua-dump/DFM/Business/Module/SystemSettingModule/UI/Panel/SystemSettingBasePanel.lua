-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel
-- Debug sources: @SystemSettingBasePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingBasePanel = {}

-- Original source @SystemSettingBasePanel.lua, lines 25-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:Ctor]
SystemSettingBasePanel.Ctor = function(self)
  self._clientBaseSetting = ClientBaseSetting.Get(GetWorld())
  self._clientControlSetting = ClientControlSetting.Get(GetWorld())
  self._wtScrollBox = self:Wnd("ScrollBox_206", UIWidgetBase)
  self._wtRootPanel = self:Wnd("wtRootPanel", UIWidgetBase)
  self._wtFighting = nil
  self._wtControl = nil
  self._wtGroupTab = self:Wnd("wtGroupBox", UIWidgetBase)
  self._wtGroupTab:Event("OnTabIndexChanged", self._GroupClick, self)
  self._shouldSave = false
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSettingBtnClick, self._SetShouldSave, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSettingSliderValueChange, self._SetShouldSave, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtMarkItemChanged, self._SetShouldSave, self)
  self._uiNavIDList = {
    UIName2ID.SystemSettingBaseFightPanel,
    UIName2ID.SystemSettingBaseControlPanel,
    UIName2ID.SystemSettingBaseCrosshairPanel
  }
  if CrosshairSettingDefine.bDisable then
    table.remove(self._uiNavIDList, 3)
    self._wtGroupTab.TabContents:Remove(2)
    self._wtGroupTab:RefreshTab()
  end
  Facade.UIManager:RegSwitchSubUI(self, self._uiNavIDList)
  local uiIns = Facade.UIManager:SwitchSubUIByIndex(self, 1, self._wtRootPanel)
  local widget = getfromweak(uiIns)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(widget)
  if canvasSlot then
    canvasSlot:SetAutoSize(true)
  end
  NameValidationLogic.ReqAccountUnicodeConf()
end

-- Original source @SystemSettingBasePanel.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:OnShowBegin]
SystemSettingBasePanel.OnShowBegin = function(self)
  self._wtScrollBox:ScrollToStart()
  self._wtScrollBox:EndInertialscrolling()
end

-- Original source @SystemSettingBasePanel.lua, lines 70-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:OnShow]
SystemSettingBasePanel.OnShow = function(self)
  if not self._timerHandle then
    self._timerHandle = Timer:NewIns(1, 0)
    self._timerHandle:AddListener(self._SaveBaseSetting, self)
    self._timerHandle:Start()
  end
end

-- Original source @SystemSettingBasePanel.lua, lines 78-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:OnHide]
SystemSettingBasePanel.OnHide = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @SystemSettingBasePanel.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:_SetShouldSave]
SystemSettingBasePanel.SetShouldSave = function(self)
  self._shouldSave = true
end

-- Original source @SystemSettingBasePanel.lua, lines 93-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:OnActivate]
SystemSettingBasePanel.OnActivate = function(self)
  Facade.UIManager:RegSwitchSubUI(self, self._uiNavIDList)
  if self._index then
    Facade.UIManager:SwitchSubUIByIndex(self, self._index, self._wtRootPanel)
  else
    Facade.UIManager:SwitchSubUIByIndex(self, 1, self._wtRootPanel)
  end
end

-- Original source @SystemSettingBasePanel.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:OnDeactivate]
SystemSettingBasePanel.OnDeactivate = function(self)
  Facade.UIManager:UnRegSwitchSubUI(self)
end

-- Original source @SystemSettingBasePanel.lua, lines 106-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:_SaveBaseSetting]
SystemSettingBasePanel.SaveBaseSetting = function(self)
  if self._shouldSave then
    Server.SystemSettingServer:AutoSaveBaseInfo()
    Server.SystemSettingServer:AutoSaveSOLMarkingItems()
    self._shouldSave = false
  end
end

-- Original source @SystemSettingBasePanel.lua, lines 114-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:_GroupClick]
SystemSettingBasePanel.GroupClick = function(self, index)
  self._index = index + 1
  local uiIns = Facade.UIManager:SwitchSubUIByIndex(self, self._index, self._wtRootPanel)
  local widget = getfromweak(uiIns)
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(widget)
  if canvasSlot then
    canvasSlot:SetAutoSize(true)
  end
  self._preActiveIndex = index
  self._wtScrollBox:ScrollToStart()
  self._wtScrollBox:EndInertialscrolling()
  self:PlayAnimation(self.WBP_SetUp_Basic_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @SystemSettingBasePanel.lua, lines 129-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:_OnQuitGameClick]
SystemSettingBasePanel.OnQuitGameClick = function(self)
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.ConfirmQuitLogin, function()
      Module.Login:BackToLogin()
    end)
  else
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.ConfirmQuitGame, function()
      Module.IrisSafeHouse:SendModeHallLogOnQuit()
      Module.Settlement:QuitGame()
    end)
  end
end

-- Original source @SystemSettingBasePanel.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:_ShowBug]
SystemSettingBasePanel.ShowBug = function(self)
  Module.GCloudSDK:SimpleOpenUrl("https://m.gamer.qq.com/v2/task/detail/842/10068")
end

-- Original source @SystemSettingBasePanel.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:_OnBreakthroughKillSelfClick]
SystemSettingBasePanel.OnBreakthroughKillSelfClick = function(self)
  self:BP_BreakthroughKillSelf()
end

-- Original source @SystemSettingBasePanel.lua, lines 159-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:OnClose]
SystemSettingBasePanel.OnClose = function(self)
end

-- Original source @SystemSettingBasePanel.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBasePanel][string:_OnInstructionsPanelClick]
SystemSettingBasePanel.OnInstructionsPanelClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingProgramManage, nil, nil, Module.SystemSetting.Config.ESystemSettingPanel.BaseSetting)
end

return SystemSettingBasePanel
