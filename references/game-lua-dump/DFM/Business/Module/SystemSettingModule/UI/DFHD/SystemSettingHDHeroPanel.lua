-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel
-- Debug sources: @SystemSettingHDHeroPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDHeroPanel = {}

-- Original source @SystemSettingHDHeroPanel.lua, lines 21-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:Ctor]
SystemSettingHDHeroPanel.Ctor = function(self)
  self:_BindWidget()
  self:_BindBtnEvent()
  self._armedForceGroups = {}
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 28-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_BindWidget]
SystemSettingHDHeroPanel.BindWidget = function(self)
  self._wtHeroScrollBox = UIUtil.WndScrollGridBox(self, "DFScrollBox_Hero", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtCanvas_Empty = self:Wnd("DFCanvasPanel_NoSettings", UIWidgetBase)
  self._heroSettingUIs = {}
  local serverHeroData = Server.HeroServer:GetHeroData()
  local editorUsedHeroData = {
    {hero_id = 88000000025},
    {hero_id = 88000000026},
    {hero_id = 88000000027},
    {hero_id = 88000000028},
    {hero_id = 88000000029},
    {hero_id = 88000000030},
    {hero_id = 88000000035},
    {hero_id = 88000000036},
    {hero_id = 88000000037},
    {hero_id = 88000000038},
    {hero_id = 88000000039},
    {hero_id = 88000000040},
    {hero_id = 88000000041}
  }
  local HeroData = editorUsedHeroData
  local serverHeroNum = 0
  for key, value in pairs(serverHeroData) do
    serverHeroNum = serverHeroNum + 1
  end
  if 0 < serverHeroNum then
    HeroData = serverHeroData
  else
    logwarning("SystemSettingHDHeroPanel:_BindWidget, serverHeroData num 0!")
  end
  for _, v in pairs(HeroData) do
    self._heroSettingUIs[tostring(v.hero_id)] = {}
  end
  self._wtCheck_88000000025_1 = self:Wnd("WBP_SetUpComponent_Check_C302", UIWidgetBase)
  table.insert(self._heroSettingUIs["88000000025"], self._wtCheck_88000000025_1)
  self._wtSplitBtn_88000000035_1 = self:Wnd("WBP_SetUpComponent_SplitBtn_C402", UIWidgetBase)
  table.insert(self._heroSettingUIs["88000000035"], self._wtSplitBtn_88000000035_1)
  self._wtCheck_88000000039_1 = self:Wnd("WBP_SetUpComponent_Check_C304", UIWidgetBase)
  table.insert(self._heroSettingUIs["88000000039"], self._wtCheck_88000000039_1)
  self._wtSplitBtn_88000000040_1 = self:Wnd("WBP_SetUpComponent_SplitBtn_C203", UIWidgetBase)
  table.insert(self._heroSettingUIs["88000000040"], self._wtSplitBtn_88000000040_1)
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_BindBtnEvent]
SystemSettingHDHeroPanel.BindBtnEvent = function(self)
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:OnOpen]
SystemSettingHDHeroPanel.OnOpen = function(self)
  self._wtHeroScrollBox:RefreshAllItems()
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 84-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:OnShowBegin]
SystemSettingHDHeroPanel.OnShowBegin = function(self)
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.HeroPreference then
    self:_OnChangeHero(Module.SystemSetting.Field:GetCurrentHero())
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
    local list = {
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

-- Original source @SystemSettingHDHeroPanel.lua, lines 103-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:OnShow]
SystemSettingHDHeroPanel.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 110-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:OnHide]
SystemSettingHDHeroPanel.OnHide = function(self)
  Module.SystemSetting.Field:SetCurrentHero(nil)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:_RemoveNavGroup()
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 121-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_OnChangeHero]
SystemSettingHDHeroPanel.OnChangeHero = function(self, heroId)
  if heroId == nil or heroId == "0" then
    heroId = SystemSettingLogic.HDGetCurHeroID()
  end
  heroId = setdefault(heroId, "88000000025")
  heroId = tostring(heroId)
  Module.SystemSetting.Field:SetCurrentHero(heroId)
  for _, armedForceGroup in pairs(self._armedForceGroups) do
    local selectedHeroWidget = armedForceGroup:UpdateSelected()
    if selectedHeroWidget ~= nil then
      self.curSelectedHeroWidget = selectedHeroWidget
    end
  end
  local bAnythingVisible = false
  for heroIdStr, uiArr in pairs(self._heroSettingUIs) do
    for index, ui in ipairs(uiArr) do
      if heroIdStr == heroId then
        ui:SelfHitTestInvisible()
        bAnythingVisible = true
      else
        ui:Collapsed()
      end
    end
  end
  if bAnythingVisible then
    self._wtCanvas_Empty:Collapsed()
  else
    self._wtCanvas_Empty:SelfHitTestInvisible()
  end
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 164-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_OnGetItemCount]
SystemSettingHDHeroPanel.OnGetItemCount = function(self)
  local count = 0
  for _ in pairs(ArmedForceDataTable) do
    count = count + 1
  end
  return count
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 170-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_OnProcessItemWidget]
SystemSettingHDHeroPanel.OnProcessItemWidget = function(self, position, itemWidget)
  local function OnSelected(heroId)
    self:_OnChangeHero(heroId)
  end

  local function OnHovered(heroId, bIn)
  end

  itemWidget:InitData(position + 1, OnSelected, OnHovered)
  local selectedHeroWidget = itemWidget:UpdateSelected()
  if selectedHeroWidget ~= nil then
    self.curSelectedHeroWidget = selectedHeroWidget
  end
  table.insert(self._armedForceGroups, itemWidget)
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 190-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_OnReset]
SystemSettingHDHeroPanel.OnReset = function(self)
  local function fReset()
    SettingLogicHD.ResetCurrentSettings()
  end

  local resetContentTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetHeroPreferenceTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  Module.CommonTips:ShowConfirmWindow(resetContentTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 200-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_RegisterNavGroup]
SystemSettingHDHeroPanel.RegisterNavGroup = function(self)
  if not self._HerosNavGroup then
    self._HerosNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtHeroScrollBox, self, "Hittest")
    self._HerosNavGroup:AddNavWidgetToArray(self._wtHeroScrollBox)
    self._HerosNavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.OnlyDPadClick)
    self._HerosNavGroup:SetScrollRecipient(self._wtHeroScrollBox)
  end
  local wtScrollBox = self:Wnd("wtRootScrollBox", UIWidgetBase)
  if wtScrollBox and not self._SettingItemsNavGroup then
    self._SettingItemsNavGroup = WidgetUtil.RegisterNavigationGroup(wtScrollBox, self, "Hittest")
    local NavWidgetTable = {}
    table.insert(NavWidgetTable, self._wtCheck_88000000025_1)
    self:_AddSliderWidgetToNavWidgetByName("WBP_SetUpComponent_SplitBtn_C402", NavWidgetTable)
    table.insert(NavWidgetTable, self._wtCheck_88000000039_1)
    self:_AddSliderWidgetToNavWidgetByName("WBP_SetUpComponent_SplitBtn_C203", NavWidgetTable)
    for index, value in ipairs(NavWidgetTable) do
      self._SettingItemsNavGroup:AddNavWidgetToArray(NavWidgetTable[index])
    end
    self._SettingItemsNavGroup:SetScrollRecipient(wtScrollBox)
    local navStrategy = self._SettingItemsNavGroup:GetOwnerNavStrategy()
    if navStrategy then
      navStrategy:SetDifferentParentTransStrategy(EGPUINavGroupTransSimpleStrategy.LastFocusedOrHittestOrDistance)
    end
  end
  if self.curSelectedHeroWidget then
    WidgetUtil.SetUserFocusToWidget(self.curSelectedHeroWidget, true)
  end
end

-- Original source @SystemSettingHDHeroPanel.lua, lines 237-251.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_AddSliderWidgetToNavWidgetByName]
SystemSettingHDHeroPanel.AddSliderWidgetToNavWidgetByName = function(self, WidgetName, NavWidgetTable)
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

-- Original source @SystemSettingHDHeroPanel.lua, lines 253-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDHeroPanel][string:_RemoveNavGroup]
SystemSettingHDHeroPanel.RemoveNavGroup = function(self)
  if self._HerosNavGroup then
    self._HerosNavGroup = nil
  end
  if self._SettingItemsNavGroup then
    self._SettingItemsNavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

return SystemSettingHDHeroPanel
