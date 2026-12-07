-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>
-- Debug sources: @SystemSettingHDHeroListTopPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDHeroListTopPa_truncated = {}

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 33-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:Ctor]
SystemSettingHDHeroListTopPa_truncated.Ctor = function(self)
  self._wtScrollGridList = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_Hero", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtTbHeroName = self:Wnd("DFTextBlock_hName", UITextBlock)
  self._wtTbArmTitle = self:Wnd("DFTextBlock_armTitle", UITextBlock)
  self._wtImgArmIcon = self:Wnd("DFMImage_armIcon", UIImage)
  self._wtSkillIcon1 = self:Wnd("HeroSkill1", BattleHeroSkillIcon)
  self._wtSkillIcon2 = self:Wnd("HeroSkill2", BattleHeroSkillIcon)
  self._wtHeroPropItem1 = self:Wnd("WBP_Hero_PropsItem1", HeroPropItem)
  self._wtHeroPropItem2 = self:Wnd("WBP_Hero_PropsItem2", HeroPropItem)
  self._cachedHeroId = nil
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self._OnCloseHeroListPanel, self)
  self.bInEnd = false
  if DFHD_LUA == 1 then
  else
  end
  self:Wnd("wtGlobalText", UITextBlock):SetText(Module.SystemSetting.Config.Loc.HDSetting.HeroSpecificInput.GlobalTitle)
  self._wtHeroPanel = self:Wnd("wtHeroPanel", UIWidgetBase)
  self._wtGlobalPanel = self:Wnd("wtGlobalPanel", UIWidgetBase)
  self._wtExitBtn = self:Wnd("wtExitBtn", UIButton)
  self._wtExitBtn:Event("OnClicked", self._OnCloseHeroListPanel, self)
  self._hoveredHero = nil
  self._armedForceGroups = {}
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  self._UltimateSkillFunc = armedForceMode == EArmedForceMode.SOL and SkillHelperTool.GetSOLUltimateSkillID or SkillHelperTool.GetMPUltimateSkillID
  self._SupportSkillFunc = armedForceMode == EArmedForceMode.SOL and SkillHelperTool.GetSOLSupportSkillID or SkillHelperTool.GetMPSupportSkillID
  self._ActiveSkillFunc = armedForceMode == EArmedForceMode.SOL and SkillHelperTool.GetSOLActiveSkillID or SkillHelperTool.GetMPActiveSkillID
  self._PassiveSkillFunc = armedForceMode == EArmedForceMode.SOL and SkillHelperTool.GetSOLPassiveSkillID or SkillHelperTool.GetMPPassiveSkillID
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:OnInitExtraData]
SystemSettingHDHeroListTopPa_truncated.OnInitExtraData = function(self, herodesc, fOnSelectedHero)
  self._herodesc = herodesc
  self._fOnSelectedHero = fOnSelectedHero
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:OnOpen]
SystemSettingHDHeroListTopPa_truncated.OnOpen = function(self)
  self._wtScrollGridList:RefreshAllItems()
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 110-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_RegisterHeroPanelShortCuts]
SystemSettingHDHeroListTopPa_truncated.RegisterHeroPanelShortCuts = function(self, bForHero)
  local blockPrev02 = false
  if bForHero and self._hoveredHero then
    if SystemSettingLogic.HDIsHeroHasSetting(self._hoveredHero) then
      Module.CommonBar:SetBottomBarTempInputSummaryList({
        {
          actionName = "Back",
          func = self._OnCloseHeroListPanel,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        },
        {
          actionName = "SelectHero1",
          caller = self,
          bUIOnly = true,
          bHideIcon = false
        },
        {
          actionName = "ApplyGeneral",
          func = self._OnApplyGlobal,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        },
        {
          actionName = "Reset",
          func = self._OnReset,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        }
      }, true, true)
      blockPrev02 = false
    else
      Module.CommonBar:SetBottomBarTempInputSummaryList({
        {
          actionName = "Back",
          func = self._OnCloseHeroListPanel,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        },
        {
          actionName = "SelectHero1",
          caller = self,
          bUIOnly = true,
          bHideIcon = false
        },
        {
          actionName = "ApplyGeneral",
          func = self._OnApplyGlobal,
          caller = self,
          bHideIcon = false,
          disable = true
        },
        {
          actionName = "Reset",
          func = self._OnReset,
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        }
      }, true, true)
      blockPrev02 = true
    end
  else
    Module.CommonBar:SetBottomBarTempInputSummaryList({
      {
        actionName = "Back",
        func = self._OnCloseHeroListPanel,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      },
      {
        actionName = "SelectHero1",
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      },
      {
        actionName = "ApplyGeneral",
        func = self._OnApplyGlobal,
        caller = self,
        bHideIcon = false,
        disable = true
      },
      {
        actionName = "Reset",
        func = self._OnReset,
        caller = self,
        bHideIcon = false,
        disable = true
      }
    }, true, true)
    blockPrev02 = true
  end
  if blockPrev02 then
    if not self._handlePrev02 then
      self._handlePrev02 = self:AddInputActionBinding("Prev02", EInputEvent.IE_Pressed, self._DoNothing, self, EDisplayInputActionPriority.UI_Tip)
    end
  elseif self._handlePrev02 then
    self:RemoveInputActionBinding(self._handlePrev02)
    self._handlePrev02 = nil
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_DoNothing]
SystemSettingHDHeroListTopPa_truncated.DoNothing = function(self)
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 157-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_OnCloseHeroListPanel]
SystemSettingHDHeroListTopPa_truncated.OnCloseHeroListPanel = function(self, heroId)
  if self._fOnSelectedHero then
    self._fOnSelectedHero(heroId)
  end
  self._registerShortCuts = 0
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 165-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_OnApplyGlobal]
SystemSettingHDHeroListTopPa_truncated.OnApplyGlobal = function(self)
  if self._hoveredHero then
    local function fApplyGlobal()
      SystemSettingLogic.HDHeroSettingConfigApplyGlobal(self._hoveredHero)
      
      for _, widget in pairs(self._armedForceGroups) do
        widget:RefreshView()
      end
      self._herodesc:Init()
      Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged:Invoke()
    end
    
    local function fCancel()
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.HDSetting.HeroSpecificInput.ApplyGlobal, CreateCallBack(fApplyGlobal, self), CreateCallBack(fCancel, self))
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 181-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_OnReset]
SystemSettingHDHeroListTopPa_truncated.OnReset = function(self)
  if self._hoveredHero then
    local function fReset()
      SystemSettingLogic.HDHeroSettingConfigResetToDefault(self._hoveredHero)
      
      for _, widget in pairs(self._armedForceGroups) do
        widget:RefreshView()
      end
      self._herodesc:Init(true)
      Module.SystemSetting.Config.Event.evtCloudSettingKeySettingChanged:Invoke()
    end
    
    local function fCancel()
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.HDSetting.HeroSpecificInput.Reset, CreateCallBack(fReset, self), CreateCallBack(fCancel, self))
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 197-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_UnregisterHeroPanelShortCuts]
SystemSettingHDHeroListTopPa_truncated.UnregisterHeroPanelShortCuts = function(self)
  if self._hSnapshot then
    Module.CommonBar:ApplyBottomBarTempInputSummarySnapshot(self._hSnapshot, true)
    self._hSnapshot = nil
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 204-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:OnShowBegin]
SystemSettingHDHeroListTopPa_truncated.OnShowBegin = function(self)
  local curShowHeroId = Module.SystemSetting.Field:GetCurrentHero()
  self:_FreshHeroSkillInfo(curShowHeroId)
  self._hSnapshot = Module.CommonBar:TakeBottomBarTempInputSummarySnapshot()
  self:_RegisterHeroPanelShortCuts(false)
  self._handlePrev01 = self:AddInputActionBinding("Prev01", EInputEvent.IE_Pressed, self._DoNothing, self, EDisplayInputActionPriority.UI_Tip)
  self._handleNext01 = self:AddInputActionBinding("Next01", EInputEvent.IE_Pressed, self._DoNothing, self, EDisplayInputActionPriority.UI_Tip)
  self._handleNext02 = self:AddInputActionBinding("Next02", EInputEvent.IE_Pressed, self._DoNothing, self, EDisplayInputActionPriority.UI_Tip)
  if IsHD() then
    self:_EnableNavigation(true)
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 225-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_OnBackBtnClicked]
SystemSettingHDHeroListTopPa_truncated.OnBackBtnClicked = function(self)
  if self.bInEnd then
    Facade.UIManager:CloseUI(self)
    self.bInEnd = false
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 232-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:OnHideBegin]
SystemSettingHDHeroListTopPa_truncated.OnHideBegin = function(self)
  self._cachedHeroId = nil
  self:_UnregisterHeroPanelShortCuts()
  self:RemoveInputActionBinding(self._handlePrev01)
  if self._handlePrev02 then
    self:RemoveInputActionBinding(self._handlePrev02)
    self._handlePrev02 = nil
  end
  self:RemoveInputActionBinding(self._handleNext01)
  self:RemoveInputActionBinding(self._handleNext02)
  if IsHD() then
    self:_EnableNavigation(false)
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 262-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:OnAnimFinished]
SystemSettingHDHeroListTopPa_truncated.OnAnimFinished = function(self, anim)
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 268-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_OnHandleMouseButtonUpEvent]
SystemSettingHDHeroListTopPa_truncated.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 280-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_OnGetItemCount]
SystemSettingHDHeroListTopPa_truncated.OnGetItemCount = function(self)
  local count = 0
  for _ in pairs(ArmedForceDataTable) do
    count = count + 1
  end
  return count + 1
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 286-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_OnProcessItemWidget]
SystemSettingHDHeroListTopPa_truncated.OnProcessItemWidget = function(self, position, itemWidget)
  local dataIdx = position + 1

  local function onSelected(heroId)
    if self._OnCloseHeroListPanel then
      self:_OnCloseHeroListPanel(heroId)
    end
    Facade.UIManager:CloseUI(self)
  end

  local function onHover(heroId, bIn)
    if bIn then
      self:_FreshHeroSkillInfo(heroId)
    else
      self:_FreshHeroSkillInfo(Module.SystemSetting.Field:GetCurrentHero())
    end
    self._hoveredHero = heroId
    self:_RegisterHeroPanelShortCuts(bIn)
  end

  local function getIsConfiged(heroId)
    if heroId == nil or heroId == "0" then
      return false
    end
    return SystemSettingLogic.HDIsHeroHasSetting(heroId)
  end

  itemWidget:InitData(position, onSelected, onHover, getIsConfiged)
  table.insert(self._armedForceGroups, itemWidget)
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 357-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_FreshHeroSkillInfo]
SystemSettingHDHeroListTopPa_truncated.FreshHeroSkillInfo = function(self, heroId)
  if self._cachedHeroId ~= heroId then
    local heroInfo = HeroDataTable[tostring(heroId)]
    if heroInfo then
      self._wtHeroPanel:SetVisibility(ESlateVisibility.HitTestInvisible)
      self._wtGlobalPanel:SetVisibility(ESlateVisibility.Collapsed)
      self._wtTbHeroName:SetText(heroInfo.Name)
      self._wtTbArmTitle:SetText(heroInfo.Title)
      self._wtImgArmIcon:AsyncSetImagePath(heroInfo.ExpertIcon)
      local armedForceInfo = ArmedForceDataTable[tostring(heroInfo.armedForceId)]
      self._wtImgArmIcon:AsyncSetImagePath(armedForceInfo.Icon)
      self._wtImgArmIcon:SetColorAndOpacity(armedForceInfo.RedeployHeroViewColor)
      local textColor = Facade.ColorManager:GetSlateColorByRowName(armedForceInfo.RedeployHeroViewColorType)
      self._wtTbArmTitle:SetColorAndOpacity(textColor)
      self:_RefreshSkillAndArmPropInfo(heroId)
    else
      self._wtGlobalPanel:SetVisibility(ESlateVisibility.HitTestInvisible)
      self._wtHeroPanel:SetVisibility(ESlateVisibility.Collapsed)
    end
    self._cachedHeroId = heroId
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 385-432.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_RefreshSkillAndArmPropInfo]
SystemSettingHDHeroListTopPa_truncated.RefreshSkillAndArmPropInfo = function(self, heroId)
  if heroId == "" then
    return
  end
  if SkillHelperTool.CheckIsSkillDataValid(heroId) then
    local function fSkillIconClickCallback(SkillId, Idx)
    end
    
    local PassiveSkillId = self._PassiveSkillFunc(heroId)
    self._wtSkillIcon1:SetExtraData(PassiveSkillId, function()
      fSkillIconClickCallback(PassiveSkillId, 1)
    end)
    self._wtSkillIcon1:SetSkillText(SkillHelperTool.GetSkillNameById(PassiveSkillId), SkillHelperTool.GetSkillBuffNameById(PassiveSkillId))
    local armId = HeroHelperTool.GetHeroCategoryId(heroId)
    local armedForceInfo = ArmedForceDataTable[tostring(armId)]
    self._wtSkillIcon2:SetIconColor(armedForceInfo.RedeployHeroViewColor)
    local textColor = Facade.ColorManager:GetSlateColorByRowName(armedForceInfo.RedeployHeroViewColorType)
    self._wtSkillIcon2:SetTextColor(textColor)
    local UltimateSkillId = self._UltimateSkillFunc(heroId)
    self._wtSkillIcon2:SetExtraData(UltimateSkillId, function()
      fSkillIconClickCallback(UltimateSkillId, 2)
    end)
    self._wtSkillIcon2:SetSkillText(SkillHelperTool.GetSkillNameById(UltimateSkillId), SkillHelperTool.GetSkillBuffNameById(UltimateSkillId))
    
    local function fHeroPropIconClickCallback(SkillId, Idx)
    end
    
    local SkillId = self._SupportSkillFunc(heroId)
    self._wtHeroPropItem1:SetExtraData(SkillId, function()
      fHeroPropIconClickCallback(SkillId, 3)
    end)
    self._wtHeroPropItem1:SetSkillText(SkillHelperTool.GetSkillNameById(SkillId), SkillHelperTool.GetSkillBuffNameById(SkillId))
    local SkillId2 = self._ActiveSkillFunc(heroId)
    self._wtHeroPropItem2:SetExtraData(SkillId2, function()
      fHeroPropIconClickCallback(SkillId2, 4)
    end)
    self._wtHeroPropItem2:SetSkillText(SkillHelperTool.GetSkillNameById(SkillId2), SkillHelperTool.GetSkillBuffNameById(SkillId2))
  else
    logerror("SystemSettingHDHeroListTopPanel:_RefreshSkillAndArmPropInfo(heroId) - invalid heroId" .. heroId)
  end
end

-- Original source @SystemSettingHDHeroListTopPanel.lua, lines 477-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDHeroListTopPa<truncated>][string:_EnableNavigation]
SystemSettingHDHeroListTopPa_truncated.EnableNavigation = function(self, bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollGridList, self, "Hittest")
    self._wtNavGroup:AddNavWidgetToArray(self._wtScrollGridList)
    self._wtNavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.Default, self)
  else
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    WidgetUtil.RemoveNavigationGroup(self)
  end
end

return SystemSettingHDHeroListTopPa_truncated
