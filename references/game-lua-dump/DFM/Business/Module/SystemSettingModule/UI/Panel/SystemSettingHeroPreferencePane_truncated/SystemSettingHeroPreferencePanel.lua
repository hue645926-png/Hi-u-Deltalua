-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>
-- Debug sources: @SystemSettingHeroPreferencePanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHeroPreferencePane_truncated = {}

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 18-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:Ctor]
SystemSettingHeroPreferencePane_truncated.Ctor = function(self)
  self:_BindWidget()
  self._heroListItems = {}
  self._heroItems = {}
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 24-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:_BindWidget]
SystemSettingHeroPreferencePane_truncated.BindWidget = function(self)
  self._wtHeroScrollBox = UIUtil.WndScrollGridBox(self, "DFScrollBox_Hero", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtCanvas_Empty = self:Wnd("DFCanvasPanel_NoSettings", UIWidgetBase)
  self._wtCanvas_Settings = self:Wnd("DFGridPanel_0", UIWidgetBase)
  self._heroSettingItems = {}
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
  self.HeroData = editorUsedHeroData
  local serverHeroNum = 0
  for key, value in pairs(serverHeroData) do
    serverHeroNum = serverHeroNum + 1
  end
  if 0 < serverHeroNum then
    self.HeroData = serverHeroData
  else
    logwarning("SystemSettingHDHeroPanel:_BindWidget, serverHeroData num 0!")
  end
  for _, v in pairs(self.HeroData) do
    self._heroSettingUIs[tostring(v.hero_id)] = {}
  end
  self._ItemCategorys = {
    [ESystemSettingInputType.Switcher] = "SettingBtnTwo",
    [ESystemSettingInputType.FloatValue] = "SettingSlider"
  }
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:InitSetting]
SystemSettingHeroPreferencePane_truncated.InitSetting = function(self)
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 75-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:OnOpen]
SystemSettingHeroPreferencePane_truncated.OnOpen = function(self)
  self.curHeroId = setdefault(self.curHeroId, "88000000025")
  self._wtHeroScrollBox:RefreshAllItems()
  self:RefreshData()
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 82-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:OnShowBegin]
SystemSettingHeroPreferencePane_truncated.OnShowBegin = function(self)
  self._wtCanvas_Empty:Collapsed()
  self._wtCanvas_Settings:Collapsed()
  self:InitSetting()
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 92-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:OnShow]
SystemSettingHeroPreferencePane_truncated.OnShow = function(self)
  self._wtCanvas_Settings:SelfHitTestInvisible()
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 104-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:OnClose]
SystemSettingHeroPreferencePane_truncated.OnClose = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtCanvas_Settings)
  self._heroSettingItems = {}
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 109-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:_OnGetItemCount]
SystemSettingHeroPreferencePane_truncated.OnGetItemCount = function(self)
  local count = 0
  for _ in pairs(ArmedForceDataTable) do
    count = count + 1
  end
  return count
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 115-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:_OnProcessItemWidget]
SystemSettingHeroPreferencePane_truncated.OnProcessItemWidget = function(self, position, heroListItem)
  table.insert(self._heroListItems, heroListItem)
  heroListItem:SetTitle(ArmedForceDataTable[tostring(position + 1)].Name)
  for _, v in pairs(self.HeroData) do
    local vHeroData = HeroDataTable[tostring(v.hero_id)]
    if position + 1 == vHeroData.ArmedForceID then
      local insId = tonumber(v.hero_id)
      local heroItem = heroListItem and heroListItem:AddHeroItem(insId)
      self._heroItems[v.hero_id] = heroItem
      local data = {
        index = #self._heroItems,
        heroId = v.hero_id,
        insId = insId,
        caller = self,
        fCallback = CreateCallBack(self.OnHeroClicked, self),
        fHoverCallback = CreateCallBack(self.OnHeroHovered, self),
        fEnterCallback = CreateCallBack(self.OnHeroEnter, self),
        fLeaveCallback = CreateCallBack(self.OnHeroLeave, self),
        useSelectColor = true
      }
      if heroItem then
        heroItem:InitData(data, true)
        heroItem:ToggleLockMask(false)
        heroItem:SetAbandonDefaultSelect(true)
        loginfo("SystemSettingHeroPreferencePanel:OnProcessItemWidget, curHeroId: %s , heroItem._heroId: %s", self.curHeroId, tostring(heroItem._heroId))
        if self.curHeroId == tostring(heroItem._heroId) then
          self:OnHeroClicked(heroItem)
          loginfo("SystemSettingHeroPreferencePanel:OnHeroClicked, curHeroId: %s", self.curHeroId)
        end
      end
    end
  end
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 155-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:RefreshData]
SystemSettingHeroPreferencePane_truncated.RefreshData = function(self)
  for _, setting in pairs(HeroPreferenceTable) do
    local tabItem = HeroPreferenceMobileTableItem:New(setting)
    if not self._heroSettingItems[tabItem.HeroID] then
      self._heroSettingItems[tabItem.HeroID] = {}
    end
    if tabItem.IsActive then
      local instanceId = self:CreateSubUI(tabItem)
      table.insert(self._heroSettingItems[tabItem.HeroID], {
        instanceID = instanceId,
        InputType = tabItem.InputType
      })
    end
  end
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 168-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:CreateSubUI]
SystemSettingHeroPreferencePane_truncated.CreateSubUI = function(self, tabItem)
  local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID[self._ItemCategorys[tabItem.InputType]], self._wtCanvas_Settings)
  local uiIns = getfromweak(weakUIIns)
  uiIns._inputType = tabItem.InputType
  self:InitUIns(uiIns, tabItem)
  return instanceId
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 176-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:InitUIns]
SystemSettingHeroPreferencePane_truncated.InitUIns = function(self, uiIns, tabItem)
  if tabItem.InputType == ESystemSettingInputType.Switcher then
    uiIns:InitBtnDynamic(tabItem.DisplayName, Module.SystemSetting.Config.Loc.HeroPreferenceBtnTxt.HeroPreferenceBtnTxt1, Module.SystemSetting.Config.Loc.HeroPreferenceBtnTxt.HeroPreferenceBtnTxt2, clientHeroPreferenceSetting[tabItem.SettingName])
    uiIns:SetBtnClickByIndex(1, function()
      HeroPreferenceSettingLogic.ProcessPreferenceSetting(tabItem.SettingName, true)
    end)
    uiIns:SetBtnClickByIndex(2, function()
      HeroPreferenceSettingLogic.ProcessPreferenceSetting(tabItem.SettingName, false)
    end)
  elseif tabItem.InputType == ESystemSettingInputType.FloatValue then
    uiIns:InitSliderDynamic(tabItem.DisplayName, tabItem.Min, tabItem.Max, clientHeroPreferenceSetting[tabItem.SettingName] * 100, 1, function(value)
      HeroPreferenceSettingLogic.ProcessSensitivity(tabItem.SettingName, value / 100)
    end)
  end
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 188-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:OnHeroClicked]
SystemSettingHeroPreferencePane_truncated.OnHeroClicked = function(self, clbHeroItem)
  if not clbHeroItem or not clbHeroItem._heroId then
    return
  end
  for key, heroItem in pairs(self._heroItems) do
    if heroItem._heroId == self.curHeroId then
      heroItem:OnUnSelect()
    end
  end
  clbHeroItem:OnSelect()
  self.curHeroId = clbHeroItem._heroId
  local bAnythingVisible = false
  for heroIdStr, uiArr in pairs(self._heroSettingItems) do
    local i = 1
    for index, instanceTab in ipairs(uiArr) do
      local weakuIns = Facade.UIManager:GetSubUI(self, UIName2ID[self._ItemCategorys[instanceTab.InputType]], instanceTab.instanceID)
      local uiIns = getfromweak(weakuIns)
      if heroIdStr == tostring(clbHeroItem._heroId) then
        local row_index = (i - 1) // 2
        local column_index = (i - 1) % 2
        uiIns.Slot:SetRow(row_index)
        uiIns.Slot:SetColumn(column_index)
        uiIns:SelfHitTestInvisible()
        bAnythingVisible = true
        i = i + 1
      else
        uiIns:Collapsed()
      end
    end
  end
  if bAnythingVisible then
    self._wtCanvas_Empty:Collapsed()
  else
    self._wtCanvas_Empty:SelfHitTestInvisible()
  end
end

-- Original source @SystemSettingHeroPreferencePanel.lua, lines 236-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingHeroPreferencePane<truncated>][string:OnHeroLeave]
SystemSettingHeroPreferencePane_truncated.OnHeroLeave = function(self, clbHeroItem)
end

return SystemSettingHeroPreferencePane_truncated
