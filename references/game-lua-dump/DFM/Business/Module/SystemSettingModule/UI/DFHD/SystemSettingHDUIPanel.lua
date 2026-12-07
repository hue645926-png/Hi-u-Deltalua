-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel
-- Debug sources: @SystemSettingHDUIPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDUIPanel = {}

-- Original source @SystemSettingHDUIPanel.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:Ctor]
SystemSettingHDUIPanel.Ctor = function(self)
  self:_BindWidget()
end

-- Original source @SystemSettingHDUIPanel.lua, lines 21-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:_BindWidget]
SystemSettingHDUIPanel.BindWidget = function(self)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtItemPanel = self:Wnd("wtItemPanel", UILightWidget)
  self._wtItemTextLanuage = self:Wnd("_wtItemTextLanuage", UIWidgetBase)
  self._wtLanguagePanel = self:Wnd("_wtLanguagePanel", UILightWidget)
end

-- Original source @SystemSettingHDUIPanel.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:_BindBtnEvent]
SystemSettingHDUIPanel.BindBtnEvent = function(self)
end

-- Original source @SystemSettingHDUIPanel.lua, lines 31-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:OnOpen]
SystemSettingHDUIPanel.OnOpen = function(self)
  self:_BindBtnEvent()
  if IsBuildRegionCN() and not IsInEditor() then
    self._wtItemTextLanuage:Collapsed()
    self._wtLanguagePanel:Collapsed()
  else
    self._wtLanguagePanel:SelfHitTestInvisible()
    self._wtItemTextLanuage:SelfHitTestInvisible()
  end
  local countToContinue = CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
  CommonSettingLogicHD.RefreshItemUIBackground(self._wtLanguagePanel, countToContinue)
end

-- Original source @SystemSettingHDUIPanel.lua, lines 47-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:OnShowBegin]
SystemSettingHDUIPanel.OnShowBegin = function(self)
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.UISetting then
    local list = {
      {
        actionName = "Setting_Confirm_Gamepad",
        func = nil,
        caller = nil,
        bUIOnly = true
      },
      {
        actionName = "Reset",
        func = self._OnReset,
        caller = self
      }
    }
    local globalList = Module.SystemSetting.Field:GetGlobalSummaryList()
    for _, v in ipairs(globalList) do
      table.insert(list, v)
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(list, false)
    self:_RegisterNavGroup()
  end
end

-- Original source @SystemSettingHDUIPanel.lua, lines 66-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:OnShow]
SystemSettingHDUIPanel.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.UISetting then
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
  end
end

-- Original source @SystemSettingHDUIPanel.lua, lines 77-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:_OnReset]
SystemSettingHDUIPanel.OnReset = function(self)
  local function fReset()
    SettingLogicHD.ResetCurrentSettings()
  end

  local resetInputTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetUITxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  Module.CommonTips:ShowConfirmWindow(resetInputTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDUIPanel.lua, lines 87-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:OnHideBegin]
SystemSettingHDUIPanel.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:_RemoveNavGroup()
end

-- Original source @SystemSettingHDUIPanel.lua, lines 94-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:OnHide]
SystemSettingHDUIPanel.OnHide = function(self)
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
end

-- Original source @SystemSettingHDUIPanel.lua, lines 104-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:_RegisterNavGroup]
SystemSettingHDUIPanel.RegisterNavGroup = function(self)
  local wtScrollBox = self:Wnd("ScrollBox_206", UIWidgetBase)
  if wtScrollBox and not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(wtScrollBox, self, "Hittest")
  end
  if self._NavGroup then
    local NavWidgetTable = {}
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_Check_5", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("LocalNicknameDisplay", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("CustomLayoutPreset", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_Check", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_Check_1", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_Sprint", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_ListTitle_2", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_Perspective_1", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("RouletteType", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_Perspective_2", NavWidgetTable)
    self:_AddSliderWidgetToNavWidgetByName("WBP_SetUpComponent_Mp", NavWidgetTable)
    self:_AddSliderWidgetToNavWidgetByName("WBP_SetUpComponent_Mp_1", NavWidgetTable)
    self:_AddSliderWidgetToNavWidgetByName("WBP_SetUpComponent_Mp_2", NavWidgetTable)
    self:_AddSliderWidgetToNavWidgetByName("WBP_SetUpComponent_Mp_3", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_MultipleChoice_1", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("_wtItemTextLanuage", NavWidgetTable)
    self:_AddSelfWidgetToNavWidgetByName("WBP_SetUpComponent_MultipleChoice_2", NavWidgetTable)
    for index, value in ipairs(NavWidgetTable) do
      self._NavGroup:AddNavWidgetToArray(NavWidgetTable[index])
    end
    self._NavGroup:SetScrollRecipient(wtScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDUIPanel.lua, lines 145-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:_RemoveNavGroup]
SystemSettingHDUIPanel.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDUIPanel.lua, lines 153-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:_AddSelfWidgetToNavWidgetByName]
SystemSettingHDUIPanel.AddSelfWidgetToNavWidgetByName = function(self, WidgetName, NavWidgetTable)
  if WidgetName then
    local targetWidget = self:Wnd(WidgetName, UIWidgetBase)
    if targetWidget then
      table.insert(NavWidgetTable, targetWidget)
    end
  end
end

-- Original source @SystemSettingHDUIPanel.lua, lines 164-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDUIPanel][string:_AddSliderWidgetToNavWidgetByName]
SystemSettingHDUIPanel.AddSliderWidgetToNavWidgetByName = function(self, WidgetName, NavWidgetTable)
  if WidgetName then
    local targetWidget = self:Wnd(WidgetName, UIWidgetBase)
    if targetWidget then
      local Slider = targetWidget:Wnd("Slider", UIWidgetBase)
      if Slider then
        local subSlider = Slider:Wnd("Slider_167", UIWidgetBase)
        if subSlider then
          table.insert(NavWidgetTable, subSlider)
        end
      end
    end
  end
end

return SystemSettingHDUIPanel
