-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel
-- Debug sources: @SystemSettingBaseFightPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingBaseFightPanel = {}

-- Original source @SystemSettingBaseFightPanel.lua, lines 27-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:Ctor]
SystemSettingBaseFightPanel.Ctor = function(self)
  self._clientBaseSetting = ClientBaseSetting.Get(GetWorld())
  self._wtBtnAimAssitOption = self:Wnd("AimAssitOption", UIWidgetBase)
  self._wtBtnAimMagnify = self:Wnd("AimMagnify", UIWidgetBase)
  self._wtBtnAimMagnifyAssist = self:Wnd("AimMagnifyAssist", UIWidgetBase)
  self._wtBtnScopeModeOption = self:Wnd("ScopeOpenMode", UIWidgetBase)
  self._wtBtnQuickScopeOption = self:Wnd("QuickScopeOpenOption", UIWidgetBase)
  self._wtBtnReloadBreakMirror = self:Wnd("ReloadBreakMirror", UIWidgetBase)
  self._wtBtnHoldRunBreakMirror_Sol = self:Wnd("HoldRunBreakMirror_Sol", UIWidgetBase)
  self._wtBtnHoldRunBreakMirror_MP = self:Wnd("HoldRunBreakMirror_MP", UIWidgetBase)
  self._wtBtnHoldRunBreakCure = self:Wnd("HoldRunBreakCure", UIWidgetBase)
  self._wtBtnAutoReleaseDebuff = self:Wnd("AutoReleaseDebuff", UIWidgetBase)
  self._wtBtnRepairMerge = self:Wnd("RepairMerge", UIWidgetBase)
  self._wtBtnCompleteArmorFirst = self:Wnd("CompleteArmorFirst", UIWidgetBase)
  self._wtBtnAutoFireOption = self:Wnd("AutoFireOption", UIWidgetBase)
  self._wtBtnAutoHoldBreath = self:Wnd("AutoHoldBreath", UIWidgetBase)
  self._wtCheckBoxIcon = self:Wnd("WBP_SetUp_BtnListTitle_Throw", UIWidgetBase):Wnd("wtDescBtn", UIWidgetBase)
  self._wtTitle_Btn = self._wtCheckBoxIcon:Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  self._wtTitle_Btn:Event("OnUnCheckedClicked", self._titleBtnClicked, self)
  self._wtBtnThrowMode_1 = self:Wnd("ThrowMode_1", UIWidgetBase)
  self._wtBtnThrowMode_2 = self:Wnd("ThrowMode_2", UIWidgetBase)
  self._wtBtnThrowMode_3 = self:Wnd("ThrowMode_3", UIWidgetBase)
  self._wtBtnQuickScopeOption:SetDragImage()
  self._wtBtnQuickScopeOption:SetDragBtnClick(function(isDrag)
    if isDrag then
      self.QuickScopeOpen_CustomDetail:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.QuickScopeOpen_CustomDetail:SetVisibility(ESlateVisibility.Collapsed)
    end
  end)
  self._wtBtnFireQuickOption = self:Wnd("FireOnQuickScopeOpen_Option", UIWidgetBase)
  self._wtAbilityItemFireModeOption = self:Wnd("AbilityItemFireModeOption", UIWidgetBase)
  self._wtBtnFixedWeaponQuickScope = self:Wnd("FixedWeaponQuickScope", UIWidgetBase)
  self._wtShotGunFireModeOption = self:Wnd("ShotGunFireModeOption", UIWidgetBase)
  self._wtBtnSRFireOption = self:Wnd("SRFireModeOption", UIWidgetBase)
  self._wtBtnCompoundBowFireOption = self:Wnd("CompoundBowFireModeOption", UIWidgetBase)
  self._wtBtnFireBreakReload = self:Wnd("FireBreakReload", UIWidgetBase)
  self._wtBtnGroundObstacleCrossing = self:Wnd("GroundObstacleCrossing", UIWidgetBase)
  self._wtBtnMixedLoading = self:Wnd("MixedLoading", UIWidgetBase)
  self._wtBtnRifle = self:Wnd("QuickScope_Rifle", UIWidgetBase)
  self._wtBtnShotgun = self:Wnd("QuickScope_Shotgun", UIWidgetBase)
  self._wtBtnSniper = self:Wnd("QuickScope_Sniper", UIWidgetBase)
  self._wtBtnPrecisionRifle = self:Wnd("QuickScope_PrecisionRifle", UIWidgetBase)
  self._wtBtnSubmachine = self:Wnd("QuickScope_Submachine", UIWidgetBase)
  self._wtBtnPistol = self:Wnd("QuickScope_Pistol", UIWidgetBase)
  self._wtBtnAbilityItem = self:Wnd("QuickScope_ArmoryProp", UIWidgetBase)
  self._wtBtnCompoundBow = self:Wnd("QuickScope_CompoundBow", UIWidgetBase)
  self._wtBtnLightMachine = self:Wnd("QuickScope_LightMachine", UIWidgetBase)
  self._wtFPPViewOption = self:Wnd("FPPViewOption", UIWidgetBase)
  self._wtBtnReloadOption = self:Wnd("ReloadOption", UIWidgetBase)
  self._wtBtnRifle_MP = self:Wnd("QuickScope_Rifle_MP", UIWidgetBase)
  self._wtBtnShotgun_MP = self:Wnd("QuickScope_Shotgun_MP", UIWidgetBase)
  self._wtBtnSniper_MP = self:Wnd("QuickScope_Sniper_MP", UIWidgetBase)
  self._wtBtnPrecisionRifle_MP = self:Wnd("QuickScope_PrecisionRifle_MP", UIWidgetBase)
  self._wtBtnSubmachine_MP = self:Wnd("QuickScope_Submachine_MP", UIWidgetBase)
  self._wtBtnPistol_MP = self:Wnd("QuickScope_Pistol_MP", UIWidgetBase)
  self._wtBtnAbilityItem_MP = self:Wnd("QuickScope_ArmoryProp_MP", UIWidgetBase)
  self._wtBtnCompoundBow_MP = self:Wnd("QuickScope_CompoundBow_MP", UIWidgetBase)
  self._wtBtnLightMachine_MP = self:Wnd("QuickScope_LightMachine_MP", UIWidgetBase)
  self._wtFPPViewOption_MP = self:Wnd("FPPViewOption_MP", UIWidgetBase)
  self._wtBtnQuickScopeOption_MP = self:Wnd("QuickScopeOpenOption_MP", UIWidgetBase)
  self._wtBtnFireQuickOption_MP = self:Wnd("FireOnQuickScopeOpen_Option_MP", UIWidgetBase)
  self._wtAbilityItemFireModeOption_MP = self:Wnd("AbilityItemFireModeOption_MP", UIWidgetBase)
  self._wtBtnFixedWeaponQuickScope_MP = self:Wnd("FixedWeaponQuickScope_MP", UIWidgetBase)
  self._wtShotGunFireModeOption_MP = self:Wnd("ShotGunFireModeOption_MP", UIWidgetBase)
  self._wtBtnSRFireOption_MP = self:Wnd("SRFireModeOption_MP", UIWidgetBase)
  self._wtBtnCompoundBowFireOption_MP = self:Wnd("CompoundBowFireModeOption_MP", UIWidgetBase)
  self._wtBtnQuickScopeOption_MP:SetDragImage()
  self._wtBtnQuickScopeOption_MP:SetDragBtnClick(function(isDrag)
    if isDrag then
      self.QuickScopeOpen_CustomDetail_MP:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.QuickScopeOpen_CustomDetail_MP:SetVisibility(ESlateVisibility.Collapsed)
    end
  end)
  self._wtBtnScopeHoldBreath_SOL = self:Wnd("ScopeHoldBreath_SOL", UIWidgetBase)
  self._wtBtnHoldBreathRifle = self:Wnd("QuickScope_Rifle_1", UIWidgetBase)
  self._wtBtnHoldBreathShotgun = self:Wnd("QuickScope_Shotgun_1", UIWidgetBase)
  self._wtBtnHoldBreathSniper = self:Wnd("QuickScope_Sniper_1", UIWidgetBase)
  self._wtBtnHoldBreathPrecisionRifle = self:Wnd("QuickScope_PrecisionRifle_1", UIWidgetBase)
  self._wtBtnHoldBreathSubmachine = self:Wnd("QuickScope_Submachine_1", UIWidgetBase)
  self._wtBtnHoldBreathPistol = self:Wnd("QuickScope_Pistol_1", UIWidgetBase)
  self._wtBtnHoldBreathCompoundBow = self:Wnd("QuickScope_CompoundBow_1", UIWidgetBase)
  self._wtBtnHoldBreathLightMachine = self:Wnd("QuickScope_LightMachine_1", UIWidgetBase)
  self._wtBtnScopeHoldBreath_SOL:SetDragImage()
  self._wtBtnScopeHoldBreath_SOL:SetDragBtnClick(function(isDrag)
    if isDrag then
      self.QuickScopeOpen_CustomizeBreathHolding_SOL:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.QuickScopeOpen_CustomizeBreathHolding_SOL:SetVisibility(ESlateVisibility.Collapsed)
    end
  end)
  self._wtBtnScopeHoldBreath_MP = self:Wnd("ScopeHoldBreath_MP", UIWidgetBase)
  self._wtBtnHoldBreathRifle_MP = self:Wnd("QuickScope_Rifle_4", UIWidgetBase)
  self._wtBtnHoldBreathShotgun_MP = self:Wnd("QuickScope_Shotgun_4", UIWidgetBase)
  self._wtBtnHoldBreathSniper_MP = self:Wnd("QuickScope_Sniper_4", UIWidgetBase)
  self._wtBtnHoldBreathPrecisionRifle_MP = self:Wnd("QuickScope_PrecisionRifle_4", UIWidgetBase)
  self._wtBtnHoldBreathSubmachine_MP = self:Wnd("QuickScope_Submachine_4", UIWidgetBase)
  self._wtBtnHoldBreathPistol_MP = self:Wnd("QuickScope_Pistol_4", UIWidgetBase)
  self._wtBtnHoldBreathCompoundBow_MP = self:Wnd("QuickScope_CompoundBow_4", UIWidgetBase)
  self._wtBtnHoldBreathLightMachine_MP = self:Wnd("QuickScope_LightMachine_4", UIWidgetBase)
  self._wtBtnMarkerNumber = self:Wnd("MarkerNumber", UIWidgetBase)
  self._wtBtnScopeHoldBreath_MP:SetDragImage()
  self._wtBtnScopeHoldBreath_MP:SetDragBtnClick(function(isDrag)
    if isDrag then
      self.QuickScopeOpen_CustomizeBreathHolding_Mp:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.QuickScopeOpen_CustomizeBreathHolding_Mp:SetVisibility(ESlateVisibility.Collapsed)
    end
  end)
  self:BindFightBtnEvent()
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 158-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:OnInitExtraData]
SystemSettingBaseFightPanel.OnInitExtraData = function(self)
  Facade.LuaFramingManager:RegisterFrameTask(self.InitSetting, self)
  Facade.LuaFramingManager:RegisterFrameTask(self.InitSettingSOl, self)
  Facade.LuaFramingManager:RegisterFrameTask(self.InitSettingMP, self)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 166-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:OnShowBegin]
SystemSettingBaseFightPanel.OnShowBegin = function(self)
  if self._wtCheckBoxIcon then
    self._wtCheckBoxIcon:SelfHitTestInvisible()
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 178-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:OnClose]
SystemSettingBaseFightPanel.OnClose = function(self)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 182-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:BindFightBtnEvent]
SystemSettingBaseFightPanel.BindFightBtnEvent = function(self)
  self._wtBtnAimAssitOption:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAimAssist(true)
  end)
  self._wtBtnAimAssitOption:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAimAssist(false)
  end)
  self._wtBtnAimMagnify:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAimMagnify(true)
  end)
  self._wtBtnAimMagnify:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAimMagnify(false)
  end)
  self._wtBtnAimMagnifyAssist:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAimMagnifyAssist(true)
  end)
  self._wtBtnAimMagnifyAssist:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAimMagnifyAssist(false)
  end)
  self._wtBtnScopeModeOption:SetBtnClickByIndex(1, self._OnScopeOpenMode, self, EScopeOpenMode.Click)
  self._wtBtnScopeModeOption:SetBtnClickByIndex(2, self._OnScopeOpenMode, self, EScopeOpenMode.Hold)
  self._wtBtnScopeModeOption:SetBtnClickByIndex(3, self._OnScopeOpenMode, self, EScopeOpenMode.Mix)
  self._wtBtnQuickScopeOption:SetBtnClickByIndex(1, self._OnQuickScopeMode, self, EQuickScopeOpenMode.AllOpen)
  self._wtBtnQuickScopeOption:SetBtnClickByIndex(2, self._OnQuickScopeMode, self, EQuickScopeOpenMode.AllClose)
  self._wtBtnQuickScopeOption:SetBtnClickByIndex(3, self._OnQuickScopeMode, self, EQuickScopeOpenMode.Custom)
  self._wtBtnFireQuickOption:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessFireOnQuickScopeOpen(true)
  end)
  self._wtBtnFireQuickOption:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessFireOnQuickScopeOpen(false)
  end)
  self._wtAbilityItemFireModeOption:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenAbilityItem(true)
  end)
  self._wtAbilityItemFireModeOption:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenAbilityItem(false)
  end)
  self._wtBtnFixedWeaponQuickScope:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessFixedWeaponQuickScope(true)
  end)
  self._wtBtnFixedWeaponQuickScope:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessFixedWeaponQuickScope(false)
  end)
  self._wtShotGunFireModeOption:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessShotGunFireMode(EFireMode.Press)
  end)
  self._wtShotGunFireModeOption:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessShotGunFireMode(EFireMode.Release)
  end)
  self._wtBtnSRFireOption:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessSRFireMode(EFireMode.Press)
  end)
  self._wtBtnSRFireOption:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessSRFireMode(EFireMode.Release)
  end)
  self._wtBtnCompoundBowFireOption:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessompoundBowFireMode(EFireMode.Press)
  end)
  self._wtBtnCompoundBowFireOption:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessompoundBowFireMode(EFireMode.Release)
  end)
  self._wtBtnReloadBreakMirror:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessReloadBreakMirror(true)
  end)
  self._wtBtnReloadBreakMirror:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessReloadBreakMirror(false)
  end)
  self._wtBtnHoldRunBreakMirror_Sol:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessHoldRunBreakMirror_Sol(true)
  end)
  self._wtBtnHoldRunBreakMirror_Sol:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessHoldRunBreakMirror_Sol(false)
  end)
  self._wtBtnHoldRunBreakMirror_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessHoldRunBreakMirror_MP(true)
  end)
  self._wtBtnHoldRunBreakMirror_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessHoldRunBreakMirror_MP(false)
  end)
  self._wtBtnHoldRunBreakCure:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessSprintBreakUsingItem(true)
  end)
  self._wtBtnHoldRunBreakCure:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessSprintBreakUsingItem(false)
  end)
  self._wtBtnAutoReleaseDebuff:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoReleaseDebuff(true)
  end)
  self._wtBtnAutoReleaseDebuff:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoReleaseDebuff(false)
  end)
  self._wtBtnRepairMerge:SetBtnClickByIndex(1, self.OnRepairMergeChanged, self, true)
  self._wtBtnRepairMerge:SetBtnClickByIndex(2, self.OnRepairMergeChanged, self, false)
  self._wtBtnCompleteArmorFirst:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessCompleteArmorFirst(true)
  end)
  self._wtBtnCompleteArmorFirst:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessCompleteArmorFirst(false)
  end)
  self._wtBtnAutoFireOption:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoFire(true)
  end)
  self._wtBtnAutoFireOption:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoFire(false)
  end)
  self._wtBtnAutoHoldBreath:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoHoldBreath(true)
  end)
  self._wtBtnAutoHoldBreath:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoHoldBreath(false)
  end)
  self._wtBtnThrowMode_1:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessThrowMode(1, EThrowMode.Default)
  end)
  self._wtBtnThrowMode_1:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessThrowMode(1, EThrowMode.IdleToThrow)
  end)
  self._wtBtnThrowMode_1:SetBtnClickByIndex(3, function()
    BaseSettingLogic.ProcessThrowMode(1, EThrowMode.DirectThrow)
  end)
  self._wtBtnThrowMode_2:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessThrowMode(2, EThrowMode.Default)
  end)
  self._wtBtnThrowMode_2:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessThrowMode(2, EThrowMode.IdleToThrow)
  end)
  self._wtBtnThrowMode_2:SetBtnClickByIndex(3, function()
    BaseSettingLogic.ProcessThrowMode(2, EThrowMode.DirectThrow)
  end)
  self._wtBtnThrowMode_3:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessThrowMode(3, EThrowMode.Default)
  end)
  self._wtBtnThrowMode_3:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessThrowMode(3, EThrowMode.IdleToThrow)
  end)
  self._wtBtnThrowMode_3:SetBtnClickByIndex(3, function()
    BaseSettingLogic.ProcessThrowMode(3, EThrowMode.DirectThrow)
  end)
  self._wtBtnFireBreakReload:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessFireBreakReload(EFireBreakReload.Close)
  end)
  self._wtBtnFireBreakReload:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessFireBreakReload(EFireBreakReload.BreakReload)
  end)
  self._wtBtnFireBreakReload:SetBtnClickByIndex(3, function()
    BaseSettingLogic.ProcessFireBreakReload(EFireBreakReload.FireBreakReload)
  end)
  self._wtBtnFireBreakReload:SetBtnClickByIndex(4, function()
    BaseSettingLogic.ProcessFireBreakReload(EFireBreakReload.MixReload)
  end)
  self._wtBtnGroundObstacleCrossing:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessObstacleCrossing(EAutoCrossMode.Close)
  end)
  self._wtBtnGroundObstacleCrossing:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessObstacleCrossing(EAutoCrossMode.LowObstacle)
  end)
  self._wtBtnGroundObstacleCrossing:SetBtnClickByIndex(3, function()
    BaseSettingLogic.ProcessObstacleCrossing(EAutoCrossMode.HighObstacle)
  end)
  self._wtBtnMixedLoading:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessMixedLoading(true)
  end)
  self._wtBtnMixedLoading:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessMixedLoading(false)
  end)
  self._wtBtnReloadOption:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessReloadOption(true)
  end)
  self._wtBtnReloadOption:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessReloadOption(false)
  end)
  self._wtBtnQuickScopeOption_MP:SetBtnClickByIndex(1, self._OnQuickScopeMode_MP, self, EQuickScopeOpenMode.AllOpen)
  self._wtBtnQuickScopeOption_MP:SetBtnClickByIndex(2, self._OnQuickScopeMode_MP, self, EQuickScopeOpenMode.AllClose)
  self._wtBtnQuickScopeOption_MP:SetBtnClickByIndex(3, self._OnQuickScopeMode_MP, self, EQuickScopeOpenMode.Custom)
  self._wtBtnFireQuickOption_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessFireOnQuickScopeOpen_MP(true)
  end)
  self._wtBtnFireQuickOption_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessFireOnQuickScopeOpen_MP(false)
  end)
  self._wtAbilityItemFireModeOption_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenAbilityItem_MP(true)
  end)
  self._wtAbilityItemFireModeOption_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenAbilityItem_MP(false)
  end)
  self._wtBtnFixedWeaponQuickScope_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessFixedWeaponQuickScope_MP(true)
  end)
  self._wtBtnFixedWeaponQuickScope_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessFixedWeaponQuickScope_MP(false)
  end)
  self._wtShotGunFireModeOption_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessShotGunFireMode_MP(EFireMode.Press)
  end)
  self._wtShotGunFireModeOption_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessShotGunFireMode_MP(EFireMode.Release)
  end)
  self._wtBtnSRFireOption_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessSRFireMode_MP(EFireMode.Press)
  end)
  self._wtBtnSRFireOption_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessSRFireMode_MP(EFireMode.Release)
  end)
  self._wtBtnCompoundBowFireOption_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessSRFireMode_MP(EFireMode.Press)
  end)
  self._wtBtnCompoundBowFireOption_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessSRFireMode_MP(EFireMode.Release)
  end)
  self._wtBtnScopeHoldBreath_SOL:SetBtnClickByIndex(1, self._ScopeHoldBreath_SOL, self, EScopeBreathMode.AllOpen)
  self._wtBtnScopeHoldBreath_SOL:SetBtnClickByIndex(2, self._ScopeHoldBreath_SOL, self, EScopeBreathMode.AllClose)
  self._wtBtnScopeHoldBreath_SOL:SetBtnClickByIndex(3, self._ScopeHoldBreath_SOL, self, EScopeBreathMode.Custom)
  self._wtBtnScopeHoldBreath_MP:SetBtnClickByIndex(1, self._ScopeHoldBreath_MP, self, EScopeBreathMode.AllOpen)
  self._wtBtnScopeHoldBreath_MP:SetBtnClickByIndex(2, self._ScopeHoldBreath_MP, self, EScopeBreathMode.AllClose)
  self._wtBtnScopeHoldBreath_MP:SetBtnClickByIndex(3, self._ScopeHoldBreath_MP, self, EScopeBreathMode.Custom)
  self:BindGunSubBtnEvent()
  self:BindGunSubBtnEvent_MP()
  self:BindGunAutoBreathEvent()
  self:BindGunAutoBreathEvent_MP()
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 316-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:BindGunSubBtnEvent]
SystemSettingBaseFightPanel.BindGunSubBtnEvent = function(self)
  self._wtBtnRifle:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Rifle, true)
  end)
  self._wtBtnRifle:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Rifle, false)
  end)
  self._wtBtnShotgun:SetBtnClickByIndex(1, self._OnBtnShotgunClick, self, true)
  self._wtBtnShotgun:SetBtnClickByIndex(2, self._OnBtnShotgunClick, self, false)
  self._wtBtnSniper:SetBtnClickByIndex(1, self._OnBtnSniperClick, self, true)
  self._wtBtnSniper:SetBtnClickByIndex(2, self._OnBtnSniperClick, self, false)
  self._wtBtnPrecisionRifle:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.PrecisionShootingRifle, true)
  end)
  self._wtBtnPrecisionRifle:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.PrecisionShootingRifle, false)
  end)
  self._wtBtnSubmachine:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Submachine, true)
  end)
  self._wtBtnSubmachine:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Submachine, false)
  end)
  self._wtBtnPistol:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Pistol, true)
  end)
  self._wtBtnPistol:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Pistol, false)
  end)
  self._wtBtnAbilityItem:SetBtnClickByIndex(1, self._OnBtnAbilityClick, self, true)
  self._wtBtnAbilityItem:SetBtnClickByIndex(2, self._OnBtnAbilityClick, self, false)
  self._wtBtnLightMachine:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.LightMachine, true)
  end)
  self._wtBtnLightMachine:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.LightMachine, false)
  end)
  self._wtBtnCompoundBow:SetBtnClickByIndex(1, self._OnBtnCompoundBowClick, self, true)
  self._wtBtnCompoundBow:SetBtnClickByIndex(2, self._OnBtnCompoundBowClick, self, false)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 345-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:BindGunSubBtnEvent_MP]
SystemSettingBaseFightPanel.BindGunSubBtnEvent_MP = function(self)
  self._wtBtnRifle_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Rifle, true)
  end)
  self._wtBtnRifle_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Rifle, false)
  end)
  self._wtBtnShotgun_MP:SetBtnClickByIndex(1, self._OnBtnShotgunClick_MP, self, true)
  self._wtBtnShotgun_MP:SetBtnClickByIndex(2, self._OnBtnShotgunClick_MP, self, false)
  self._wtBtnSniper_MP:SetBtnClickByIndex(1, self._OnBtnSniperClick_MP, self, true)
  self._wtBtnSniper_MP:SetBtnClickByIndex(2, self._OnBtnSniperClick_MP, self, false)
  self._wtBtnPrecisionRifle_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.PrecisionShootingRifle, true)
  end)
  self._wtBtnPrecisionRifle_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.PrecisionShootingRifle, false)
  end)
  self._wtBtnSubmachine_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Submachine, true)
  end)
  self._wtBtnSubmachine_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Submachine, false)
  end)
  self._wtBtnPistol_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Pistol, true)
  end)
  self._wtBtnPistol_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Pistol, false)
  end)
  self._wtBtnAbilityItem_MP:SetBtnClickByIndex(1, self._OnBtnAbilityClick_MP, self, true)
  self._wtBtnAbilityItem_MP:SetBtnClickByIndex(2, self._OnBtnAbilityClick_MP, self, false)
  self._wtBtnLightMachine_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.LightMachine, true)
  end)
  self._wtBtnLightMachine_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.LightMachine, false)
  end)
  self._wtBtnCompoundBow_MP:SetBtnClickByIndex(1, self._OnBtnCompoundBowClick_MP, self, true)
  self._wtBtnCompoundBow_MP:SetBtnClickByIndex(2, self._OnBtnCompoundBowClick_MP, self, false)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 374-398.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:BindGunAutoBreathEvent]
SystemSettingBaseFightPanel.BindGunAutoBreathEvent = function(self)
  self._wtBtnHoldBreathRifle:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Rifle, true)
  end)
  self._wtBtnHoldBreathRifle:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Rifle, false)
  end)
  self._wtBtnHoldBreathShotgun:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Shotgun, true)
  end)
  self._wtBtnHoldBreathShotgun:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Shotgun, false)
  end)
  self._wtBtnHoldBreathSniper:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Sniper, true)
  end)
  self._wtBtnHoldBreathSniper:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Sniper, false)
  end)
  self._wtBtnHoldBreathPrecisionRifle:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.PrecisionShootingRifle, true)
  end)
  self._wtBtnHoldBreathPrecisionRifle:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.PrecisionShootingRifle, false)
  end)
  self._wtBtnHoldBreathSubmachine:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Submachine, true)
  end)
  self._wtBtnHoldBreathSubmachine:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Submachine, false)
  end)
  self._wtBtnHoldBreathPistol:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Pistol, true)
  end)
  self._wtBtnHoldBreathPistol:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Pistol, false)
  end)
  self._wtBtnHoldBreathCompoundBow:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Universal, true)
  end)
  self._wtBtnHoldBreathCompoundBow:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.Universal, false)
  end)
  self._wtBtnHoldBreathLightMachine:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.LightMachine, true)
  end)
  self._wtBtnHoldBreathLightMachine:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap(ItemConfig.EWeaponItemType.LightMachine, false)
  end)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 400-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:BindGunAutoBreathEvent_MP]
SystemSettingBaseFightPanel.BindGunAutoBreathEvent_MP = function(self)
  self._wtBtnHoldBreathRifle_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Rifle, true)
  end)
  self._wtBtnHoldBreathRifle_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Rifle, false)
  end)
  self._wtBtnHoldBreathShotgun_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Shotgun, true)
  end)
  self._wtBtnHoldBreathShotgun_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Shotgun, false)
  end)
  self._wtBtnHoldBreathSniper_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Sniper, true)
  end)
  self._wtBtnHoldBreathSniper_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Sniper, false)
  end)
  self._wtBtnHoldBreathPrecisionRifle_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.PrecisionShootingRifle, true)
  end)
  self._wtBtnHoldBreathPrecisionRifle_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.PrecisionShootingRifle, false)
  end)
  self._wtBtnHoldBreathSubmachine_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Submachine, true)
  end)
  self._wtBtnHoldBreathSubmachine_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Submachine, false)
  end)
  self._wtBtnHoldBreathPistol_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Pistol, true)
  end)
  self._wtBtnHoldBreathPistol_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Pistol, false)
  end)
  self._wtBtnHoldBreathCompoundBow_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Universal, true)
  end)
  self._wtBtnHoldBreathCompoundBow_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.Universal, false)
  end)
  self._wtBtnHoldBreathLightMachine_MP:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.LightMachine, true)
  end)
  self._wtBtnHoldBreathLightMachine_MP:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessAutoBreathOpenMap_MP(ItemConfig.EWeaponItemType.LightMachine, false)
  end)
  self._wtBtnMarkerNumber:SetBtnClickByIndex(1, function()
    BaseSettingLogic.ProcessMarkerNumber(ERoletteItemNums.FourNum)
  end)
  self._wtBtnMarkerNumber:SetBtnClickByIndex(2, function()
    BaseSettingLogic.ProcessMarkerNumber(ERoletteItemNums.EightNum)
  end)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 430-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:InitSetting]
SystemSettingBaseFightPanel.InitSetting = function(self)
  self._wtBtnAimAssitOption:InitSettingBtnByBool(self._clientBaseSetting.bIsAimAssistOpen)
  self._wtBtnAimMagnify:InitSettingBtnByBool(self._clientBaseSetting.bIsAimMagnify)
  self._wtBtnAimMagnifyAssist:InitSettingBtnByBool(self._clientBaseSetting.bSceneFOVCalcOpenCameraFOV)
  self._wtBtnAutoFireOption:InitSettingBtnByBool(self._clientBaseSetting.bEnableAutoFire)
  self._wtBtnAutoHoldBreath:InitSettingBtnByBool(self._clientBaseSetting.bAutoHoldBreathOnZoom)
  self._wtBtnThrowMode_1:InitSettingBtnByEume(self._clientBaseSetting.SkillWeaponThrowMode_support)
  self._wtBtnThrowMode_2:InitSettingBtnByEume(self._clientBaseSetting.SkillWeaponThrowMode_active)
  self._wtBtnThrowMode_3:InitSettingBtnByEume(self._clientBaseSetting.SkillWeaponThrowMode_BattleField)
  self._wtBtnScopeModeOption:InitSettingBtnByEume(self._clientBaseSetting.ScopeOpenMode)
  self._wtBtnHoldRunBreakMirror_Sol:InitSettingBtnByBool(self._clientBaseSetting.bCanSprintBreakZoom)
  self._wtBtnHoldRunBreakMirror_MP:InitSettingBtnByBool(self._clientBaseSetting.bCanSprintBreakZoomMP)
  self._wtBtnHoldRunBreakCure:InitSettingBtnByBool(self._clientBaseSetting.bCanSprintBreakUsingItem)
  self._wtBtnAutoReleaseDebuff:InitSettingBtnByBool(self._clientBaseSetting.bAutoCancel)
  self._wtBtnRepairMerge:InitSettingBtnByBool(self._clientBaseSetting.bRepairMerge)
  self._wtBtnCompleteArmorFirst:InitSettingBtnByBool(self._clientBaseSetting.bCompleteArmorFirst)
  self._wtBtnFireBreakReload:InitSettingBtnByEume(self._clientBaseSetting.FireBreakReload)
  self._wtBtnGroundObstacleCrossing:InitSettingBtnByEume(self._clientBaseSetting.AutoCrossMode)
  self._wtBtnMixedLoading:InitSettingBtnByBool(self._clientBaseSetting.bMixedLoading)
  self._wtBtnReloadOption:InitSettingBtnByBool(self._clientBaseSetting.bReloadOption)
  self._wtBtnFireQuickOption:InitSettingBtnByBool(self._clientBaseSetting.bCanFireOnQuickScopeOpen)
  self._wtBtnScopeHoldBreath_SOL:InitSettingBtnByEume(self._clientBaseSetting.ScopeBreathMode_SOL)
  self._wtBtnScopeHoldBreath_MP:InitSettingBtnByEume(self._clientBaseSetting.ScopeBreathMode_MP)
  self._wtFPPViewOption:InitSettingSlider(70, 100, self._clientBaseSetting.FPPViewRange, BaseSettingLogic.ProcessFPPViewRange)
  self._wtBtnMarkerNumber:InitSettingBtnByEume(self._clientBaseSetting.SOLMarkingRouletteUseItem)
  self:InitQuickScopeOpen()
  self:_InitReloadOnAiming()
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 464-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:InitSettingSOl]
SystemSettingBaseFightPanel.InitSettingSOl = function(self)
  self:_InitFireQuick(self._quickScopenVal)
  self:_InitShotGunFire(self._quickScopenVal)
  self:_InitSRFire(self._quickScopenVal)
  self:_InitBowFire(self._quickScopenVal)
  self:_InitGunSubSetting()
  self:_InitHeavySightOnFire()
  self:_InitFixedSightOnFire()
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 475-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:InitSettingMP]
SystemSettingBaseFightPanel.InitSettingMP = function(self)
  self:_InitFireQuick_MP(self._quickScopenMPVal)
  self:_InitShotGunFire_MP(self._quickScopenMPVal)
  self:_InitSRFire_MP(self._quickScopenMPVal)
  self:_InitBowFire_MP(self._quickScopenMPVal)
  self:_InitGunSubSetting_MP()
  self:_InitHeavySightOnFire_MP()
  self:_InitFixedSightOnFire_MP()
  self:_InitAutoBreathSetting()
  self:_InitAutoBreathSetting_MP()
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 488-501.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:InitQuickScopeOpen]
SystemSettingBaseFightPanel.InitQuickScopeOpen = function(self)
  if UGameplayBlueprintHelper.IsRegionCN() then
    self._wtBtnQuickScopeOption:InitSettingBtnByEume(self._clientBaseSetting.QuickScopeOpen)
    self._wtBtnQuickScopeOption_MP:InitSettingBtnByEume(self._clientBaseSetting.QuickScopeOpen_MP)
    self._quickScopenVal = self._clientBaseSetting.QuickScopeOpen
    self._quickScopenMPVal = self._clientBaseSetting.QuickScopeOpen_MP
  else
    self._wtBtnQuickScopeOption:InitSettingBtnByEume(self._clientBaseSetting.QuickScopeOpen_Overseas)
    self._wtBtnQuickScopeOption_MP:InitSettingBtnByEume(self._clientBaseSetting.QuickScopeOpen_MP_Overseas)
    self._quickScopenVal = self._clientBaseSetting.QuickScopeOpen_Overseas
    self._quickScopenMPVal = self._clientBaseSetting.QuickScopeOpen_MP_Overseas
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 506-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitGunSubSetting]
SystemSettingBaseFightPanel.InitGunSubSetting = function(self)
  local quickScopeOpenMap = self._clientBaseSetting.QuickScopeOpenMap
  self._wtBtnRifle:InitSettingBtnByBool((quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Rifle)))
  self._wtBtnShotgun:InitSettingBtnByBool((quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Shotgun)))
  self._wtBtnSniper:InitSettingBtnByBool((quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Sniper)))
  self._wtBtnPrecisionRifle:InitSettingBtnByBool((quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.PrecisionShootingRifle)))
  self._wtBtnSubmachine:InitSettingBtnByBool((quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Submachine)))
  self._wtBtnPistol:InitSettingBtnByBool((quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Pistol)))
  self._wtBtnLightMachine:InitSettingBtnByBool((quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.LightMachine)))
  self._wtBtnCompoundBow:InitSettingBtnByBool((quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Universal)))
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 519-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitGunSubSetting_MP]
SystemSettingBaseFightPanel.InitGunSubSetting_MP = function(self)
  local quickScopeOpenMap_MP = self._clientBaseSetting.QuickScopeOpenMap_MP
  self._wtBtnRifle_MP:InitSettingBtnByBool((quickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Rifle)))
  self._wtBtnShotgun_MP:InitSettingBtnByBool((quickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Shotgun)))
  self._wtBtnSniper_MP:InitSettingBtnByBool((quickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Sniper)))
  self._wtBtnPrecisionRifle_MP:InitSettingBtnByBool((quickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.PrecisionShootingRifle)))
  self._wtBtnSubmachine_MP:InitSettingBtnByBool((quickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Submachine)))
  self._wtBtnPistol_MP:InitSettingBtnByBool((quickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Pistol)))
  self._wtBtnLightMachine_MP:InitSettingBtnByBool((quickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.LightMachine)))
  self._wtBtnCompoundBow_MP:InitSettingBtnByBool((quickScopeOpenMap_MP:Get(ItemConfig.EWeaponItemType.Universal)))
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 532-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitAutoBreathSetting]
SystemSettingBaseFightPanel.InitAutoBreathSetting = function(self)
  local autoHoldBreathOnZoomOpenMap = self._clientBaseSetting.AutoHoldBreathOnZoomOpenMap
  self._wtBtnHoldBreathRifle:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap:Get(ItemConfig.EWeaponItemType.Rifle)))
  self._wtBtnHoldBreathShotgun:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap:Get(ItemConfig.EWeaponItemType.Shotgun)))
  self._wtBtnHoldBreathSniper:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap:Get(ItemConfig.EWeaponItemType.Sniper)))
  self._wtBtnHoldBreathPrecisionRifle:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap:Get(ItemConfig.EWeaponItemType.PrecisionShootingRifle)))
  self._wtBtnHoldBreathSubmachine:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap:Get(ItemConfig.EWeaponItemType.Submachine)))
  self._wtBtnHoldBreathPistol:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap:Get(ItemConfig.EWeaponItemType.Pistol)))
  self._wtBtnHoldBreathCompoundBow:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap:Get(ItemConfig.EWeaponItemType.Universal)))
  self._wtBtnHoldBreathLightMachine:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap:Get(ItemConfig.EWeaponItemType.LightMachine)))
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 545-555.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitAutoBreathSetting_MP]
SystemSettingBaseFightPanel.InitAutoBreathSetting_MP = function(self)
  local autoHoldBreathOnZoomOpenMap_MP = self._clientBaseSetting.AutoHoldBreathOnZoomOpenMap_MP
  self._wtBtnHoldBreathRifle_MP:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap_MP:Get(ItemConfig.EWeaponItemType.Rifle)))
  self._wtBtnHoldBreathShotgun_MP:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap_MP:Get(ItemConfig.EWeaponItemType.Shotgun)))
  self._wtBtnHoldBreathSniper_MP:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap_MP:Get(ItemConfig.EWeaponItemType.Sniper)))
  self._wtBtnHoldBreathPrecisionRifle_MP:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap_MP:Get(ItemConfig.EWeaponItemType.PrecisionShootingRifle)))
  self._wtBtnHoldBreathSubmachine_MP:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap_MP:Get(ItemConfig.EWeaponItemType.Submachine)))
  self._wtBtnHoldBreathPistol_MP:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap_MP:Get(ItemConfig.EWeaponItemType.Pistol)))
  self._wtBtnHoldBreathCompoundBow_MP:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap_MP:Get(ItemConfig.EWeaponItemType.Universal)))
  self._wtBtnHoldBreathLightMachine_MP:InitSettingBtnByBool((autoHoldBreathOnZoomOpenMap_MP:Get(ItemConfig.EWeaponItemType.LightMachine)))
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 557-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnScopeOpenMode]
SystemSettingBaseFightPanel.OnScopeOpenMode = function(self, mode)
  BaseSettingLogic.ProcessScopeOpenMode(mode)
  self:_InitReloadOnAiming()
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 562-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnQuickScopeMode]
SystemSettingBaseFightPanel.OnQuickScopeMode = function(self, quickScopeOpenMode)
  BaseSettingLogic.ProcessQuickScopeOpen(quickScopeOpenMode)
  if quickScopeOpenMode == EQuickScopeOpenMode.Custom then
    if not self._wtBtnQuickScopeOption:GetIsDragOpen() then
      self.QuickScopeOpen_CustomDetail:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtBtnQuickScopeOption:SetIsDragOpen(true)
    else
      self.QuickScopeOpen_CustomDetail:SetVisibility(ESlateVisibility.Collapsed)
      self._wtBtnQuickScopeOption:SetIsDragOpen(false)
    end
  else
    self:_InitGunSubSetting()
    self.QuickScopeOpen_CustomDetail:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnQuickScopeOption:SetIsDragOpen(false)
  end
  self._quickScopenVal = quickScopeOpenMode
  self:_InitFireQuick(self._quickScopenVal)
  self:_InitShotGunFire(self._quickScopenVal)
  self:_InitSRFire(self._quickScopenVal)
  self:_InitBowFire(self._quickScopenVal)
  self:_InitHeavySightOnFire()
  self:_InitFixedSightOnFire()
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 588-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnBtnSniperClick]
SystemSettingBaseFightPanel.OnBtnSniperClick = function(self, isOpen)
  BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Sniper, isOpen)
  self:_InitSRFire(self._quickScopenVal)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 595-599.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnBtnCompoundBowClick]
SystemSettingBaseFightPanel.OnBtnCompoundBowClick = function(self, isOpen)
  BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Universal, isOpen)
  self:_InitBowFire(self._quickScopenVal)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 602-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnBtnShotgunClick]
SystemSettingBaseFightPanel.OnBtnShotgunClick = function(self, isOpen)
  BaseSettingLogic.ProcessQuickScopeOpenMap(ItemConfig.EWeaponItemType.Shotgun, isOpen)
  self:_InitShotGunFire(self._quickScopenVal)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 608-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnBtnAbilityClick]
SystemSettingBaseFightPanel.OnBtnAbilityClick = function(self, isOpen)
  BaseSettingLogic.ProcessQuickScopeOpenAbilityItem(isOpen)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 613-617.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnBtnSniperClick_MP]
SystemSettingBaseFightPanel.OnBtnSniperClick_MP = function(self, isOpen)
  BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Sniper, isOpen)
  self:_InitSRFire_MP(self._quickScopenMPVal)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 620-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnBtnCompoundBowClick_MP]
SystemSettingBaseFightPanel.OnBtnCompoundBowClick_MP = function(self, isOpen)
  BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Universal, isOpen)
  self:_InitBowFire_MP(self._quickScopenMPVal)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 627-630.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnBtnShotgunClick_MP]
SystemSettingBaseFightPanel.OnBtnShotgunClick_MP = function(self, isOpen)
  BaseSettingLogic.ProcessQuickScopeOpenMap_MP(ItemConfig.EWeaponItemType.Shotgun, isOpen)
  self:_InitShotGunFire_MP(self._quickScopenMPVal)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 633-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnBtnAbilityClick_MP]
SystemSettingBaseFightPanel.OnBtnAbilityClick_MP = function(self, isOpen)
  BaseSettingLogic.ProcessQuickScopeOpenAbilityItem_MP(isOpen)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 640-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_OnQuickScopeMode_MP]
SystemSettingBaseFightPanel.OnQuickScopeMode_MP = function(self, quickScopeOpenMode)
  BaseSettingLogic.ProcessQuickScopeOpen_MP(quickScopeOpenMode)
  if quickScopeOpenMode == EQuickScopeOpenMode.Custom then
    if not self._wtBtnQuickScopeOption_MP:GetIsDragOpen() then
      self.QuickScopeOpen_CustomDetail_MP:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtBtnQuickScopeOption_MP:SetIsDragOpen(true)
    else
      self.QuickScopeOpen_CustomDetail_MP:SetVisibility(ESlateVisibility.Collapsed)
      self._wtBtnQuickScopeOption_MP:SetIsDragOpen(false)
    end
  else
    self:_InitGunSubSetting_MP()
    self.QuickScopeOpen_CustomDetail_MP:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnQuickScopeOption_MP:SetIsDragOpen(false)
  end
  self._quickScopenMPVal = quickScopeOpenMode
  self:_InitFireQuick_MP(self._quickScopenMPVal)
  self:_InitShotGunFire_MP(self._quickScopenMPVal)
  self:_InitSRFire_MP(self._quickScopenMPVal)
  self:_InitBowFire_MP(self._quickScopenMPVal)
  self:_InitHeavySightOnFire_MP()
  self:_InitFixedSightOnFire_MP()
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 664-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_ScopeHoldBreath_SOL]
SystemSettingBaseFightPanel.ScopeHoldBreath_SOL = function(self, quickScopeOpenMode)
  BaseSettingLogic.ProcessScopeBreathMode(quickScopeOpenMode)
  if quickScopeOpenMode == EScopeBreathMode.Custom then
    if not self._wtBtnScopeHoldBreath_SOL:GetIsDragOpen() then
      self.QuickScopeOpen_CustomizeBreathHolding_SOL:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtBtnScopeHoldBreath_SOL:SetIsDragOpen(true)
    else
      self.QuickScopeOpen_CustomizeBreathHolding_SOL:SetVisibility(ESlateVisibility.Collapsed)
      self._wtBtnScopeHoldBreath_SOL:SetIsDragOpen(false)
    end
  else
    self:_InitAutoBreathSetting()
    self.QuickScopeOpen_CustomizeBreathHolding_SOL:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnScopeHoldBreath_SOL:SetIsDragOpen(false)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 681-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_ScopeHoldBreath_MP]
SystemSettingBaseFightPanel.ScopeHoldBreath_MP = function(self, quickScopeOpenMode)
  BaseSettingLogic.ProcessScopeBreathMode_MP(quickScopeOpenMode)
  if quickScopeOpenMode == EScopeBreathMode.Custom then
    if not self._wtBtnScopeHoldBreath_MP:GetIsDragOpen() then
      self.QuickScopeOpen_CustomizeBreathHolding_MP:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtBtnScopeHoldBreath_MP:SetIsDragOpen(true)
    else
      self.QuickScopeOpen_CustomizeBreathHolding_MP:SetVisibility(ESlateVisibility.Collapsed)
      self._wtBtnScopeHoldBreath_MP:SetIsDragOpen(false)
    end
  else
    self:_InitAutoBreathSetting_MP()
    self.QuickScopeOpen_CustomizeBreathHolding_MP:SetVisibility(ESlateVisibility.Collapsed)
    self._wtBtnScopeHoldBreath_MP:SetIsDragOpen(false)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 704-720.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitFireQuick]
SystemSettingBaseFightPanel.InitFireQuick = function(self, quickScopeOpenVal)
  if not quickScopeOpenVal then
    return
  end
  local isOpen = self._clientBaseSetting.bCanFireOnQuickScopeOpen
  if quickScopeOpenVal == EQuickScopeOpenMode.AllClose then
    self._wtBtnFireQuickOption:InitSettingBtnByBool(false)
    BaseSettingLogic.ProcessFireOnQuickScopeOpen(false)
    self._wtBtnFireQuickOption:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting1Txt, SystemTxt.Setting3Txt))
    return
  else
    self._wtBtnFireQuickOption:SetIsEnabled(true)
    BaseSettingLogic.ProcessFireOnQuickScopeOpen(isOpen)
    self._wtBtnFireQuickOption:InitSettingBtnByBool(isOpen)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 723-734.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitReloadOnAiming]
SystemSettingBaseFightPanel.InitReloadOnAiming = function(self)
  local isOpen = self._clientBaseSetting.bReloadBreakMirror
  if self._clientBaseSetting.ScopeOpenMode == EScopeOpenMode.Hold or self._clientBaseSetting.ScopeOpenMode == EScopeOpenMode.Mix then
    self._wtBtnReloadBreakMirror:InitSettingBtnByBool(false)
    self._wtBtnReloadBreakMirror:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting4Txt, SystemTxt.Setting5Txt))
    BaseSettingLogic.ProcessReloadBreakMirror(false)
    return
  else
    self._wtBtnReloadBreakMirror:SetIsEnabled(true)
  end
  self._wtBtnReloadBreakMirror:InitSettingBtnByBool(isOpen)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 737-756.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitShotGunFire]
SystemSettingBaseFightPanel.InitShotGunFire = function(self, quickScopeOpenVal)
  if not quickScopeOpenVal then
    return
  end
  local fireMode = self._clientBaseSetting.ShotGunFireMode
  local quickScopeOpenMap = self._clientBaseSetting.QuickScopeOpenMap
  if quickScopeOpenVal == EQuickScopeOpenMode.AllOpen or quickScopeOpenVal == EQuickScopeOpenMode.Custom and quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Shotgun) then
    BaseSettingLogic.ProcessShotGunFireMode(EFireMode.Press)
    self._wtShotGunFireModeOption:InitSettingBtnByEume(EFireMode.Press)
    self._wtShotGunFireModeOption:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting1Txt, SystemTxt.Setting2Txt))
    return
  else
    BaseSettingLogic.ProcessShotGunFireMode(fireMode)
    self._wtShotGunFireModeOption:InitSettingBtnByEume(fireMode)
    self._wtShotGunFireModeOption:SetIsEnabled(true)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 759-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitSRFire]
SystemSettingBaseFightPanel.InitSRFire = function(self, quickScopeOpenVal)
  if not quickScopeOpenVal then
    return
  end
  local fireMode = self._clientBaseSetting.SRFireMode
  local quickScopeOpenMap = self._clientBaseSetting.QuickScopeOpenMap
  if quickScopeOpenVal == EQuickScopeOpenMode.AllOpen or quickScopeOpenVal == EQuickScopeOpenMode.Custom and quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Sniper) then
    BaseSettingLogic.ProcessSRFireMode(EFireMode.Release)
    self._wtBtnSRFireOption:InitSettingBtnByEume(EFireMode.Release)
    self._wtBtnSRFireOption:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting1Txt, SystemTxt.Setting2Txt))
    return
  else
    BaseSettingLogic.ProcessSRFireMode(fireMode)
    self._wtBtnSRFireOption:InitSettingBtnByEume(fireMode)
    self._wtBtnSRFireOption:SetIsEnabled(true)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 781-797.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitBowFire]
SystemSettingBaseFightPanel.InitBowFire = function(self, quickScopeOpenVal)
  if not quickScopeOpenVal then
    return
  end
  local fireMode = self._clientBaseSetting.CompoundBowFireMode
  local quickScopeOpenMap = self._clientBaseSetting.QuickScopeOpenMap
  if quickScopeOpenVal == EQuickScopeOpenMode.AllOpen or quickScopeOpenVal == EQuickScopeOpenMode.Custom and quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Universal) then
    self._wtBtnCompoundBowFireOption:InitSettingBtnByEume(EFireMode.Press)
    self._wtBtnCompoundBowFireOption:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting1Txt, SystemTxt.Setting2Txt))
    return
  else
    self._wtBtnCompoundBowFireOption:SetIsEnabled(true)
  end
  self._wtBtnCompoundBowFireOption:InitSettingBtnByEume(fireMode)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 800-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitHeavySightOnFire]
SystemSettingBaseFightPanel.InitHeavySightOnFire = function(self)
  self._wtAbilityItemFireModeOption:SetIsEnabled(true)
  if UGameplayBlueprintHelper.IsRegionCN() then
    self._wtAbilityItemFireModeOption:InitSettingBtnByBool(self._clientBaseSetting.QuickScopeOpenAbilityItem)
  else
    self._wtAbilityItemFireModeOption:InitSettingBtnByBool(self._clientBaseSetting.QuickScopeOpenAbilityItem_Overseas)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 810-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitFixedSightOnFire]
SystemSettingBaseFightPanel.InitFixedSightOnFire = function(self)
  self._wtBtnFixedWeaponQuickScope:SetIsEnabled(true)
  if UGameplayBlueprintHelper.IsRegionCN() then
    self._wtBtnFixedWeaponQuickScope:InitSettingBtnByBool(self._clientBaseSetting.QuickScopeOpenFixedWeapon)
  else
    self._wtBtnFixedWeaponQuickScope:InitSettingBtnByBool(self._clientBaseSetting.QuickScopeOpenFixedWeapon_Overseas)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 827-843.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitFireQuick_MP]
SystemSettingBaseFightPanel.InitFireQuick_MP = function(self, quickScopeOpenMPVal)
  if not quickScopeOpenMPVal then
    return
  end
  local isOpen = self._clientBaseSetting.bCanFireOnQuickScopeOpen_MP
  if quickScopeOpenMPVal == EQuickScopeOpenMode.AllClose then
    BaseSettingLogic.ProcessFireOnQuickScopeOpen_MP(false)
    self._wtBtnFireQuickOption_MP:InitSettingBtnByBool(false)
    self._wtBtnFireQuickOption_MP:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting1Txt, SystemTxt.Setting3Txt))
    return
  else
    BaseSettingLogic.ProcessFireOnQuickScopeOpen_MP(isOpen)
    self._wtBtnFireQuickOption_MP:InitSettingBtnByBool(isOpen)
    self._wtBtnFireQuickOption_MP:SetIsEnabled(true)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 846-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitShotGunFire_MP]
SystemSettingBaseFightPanel.InitShotGunFire_MP = function(self, quickScopeOpenMPVal)
  if not quickScopeOpenMPVal then
    return
  end
  local fireMode = self._clientBaseSetting.ShotGunFireMode_MP
  local quickScopeOpenMap = self._clientBaseSetting.QuickScopeOpenMap_MP
  if quickScopeOpenMPVal == EQuickScopeOpenMode.AllOpen or quickScopeOpenMPVal == EQuickScopeOpenMode.Custom and quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Shotgun) then
    BaseSettingLogic.ProcessShotGunFireMode_MP(EFireMode.Press)
    self._wtShotGunFireModeOption_MP:InitSettingBtnByEume(EFireMode.Press)
    self._wtShotGunFireModeOption_MP:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting1Txt, SystemTxt.Setting2Txt))
    return
  else
    BaseSettingLogic.ProcessShotGunFireMode_MP(fireMode)
    self._wtShotGunFireModeOption_MP:SetIsEnabled(true)
    self._wtShotGunFireModeOption_MP:InitSettingBtnByEume(fireMode)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 867-886.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitSRFire_MP]
SystemSettingBaseFightPanel.InitSRFire_MP = function(self, quickScopeOpenMPVal)
  if not quickScopeOpenMPVal then
    return
  end
  local fireMode = self._clientBaseSetting.SRFireMode_MP
  local quickScopeOpenMap = self._clientBaseSetting.QuickScopeOpenMap_MP
  if quickScopeOpenMPVal == EQuickScopeOpenMode.AllOpen or quickScopeOpenMPVal == EQuickScopeOpenMode.Custom and quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Sniper) then
    BaseSettingLogic.ProcessSRFireMode_MP(EFireMode.Release)
    self._wtBtnSRFireOption_MP:InitSettingBtnByEume(EFireMode.Release)
    self._wtBtnSRFireOption_MP:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting1Txt, SystemTxt.Setting2Txt))
    return
  else
    BaseSettingLogic.ProcessSRFireMode_MP(fireMode)
    self._wtBtnSRFireOption_MP:InitSettingBtnByEume(fireMode)
    self._wtBtnSRFireOption_MP:SetIsEnabled(true)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 889-905.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitBowFire_MP]
SystemSettingBaseFightPanel.InitBowFire_MP = function(self, quickScopeOpenVal)
  if not quickScopeOpenVal then
    return
  end
  local fireMode = self._clientBaseSetting.CompoundBowFireMode_MP
  local quickScopeOpenMap = self._clientBaseSetting.QuickScopeOpenMap_MP
  if quickScopeOpenVal == EQuickScopeOpenMode.AllOpen or quickScopeOpenVal == EQuickScopeOpenMode.Custom and quickScopeOpenMap:Get(ItemConfig.EWeaponItemType.Universal) then
    self._wtBtnCompoundBowFireOption_MP:InitSettingBtnByEume(EFireMode.Press)
    self._wtBtnCompoundBowFireOption_MP:SetIsEnabled(false, string.format(SystemTxt.SystemTipsTxt, SystemTxt.Setting1Txt, SystemTxt.Setting2Txt))
    return
  else
    self._wtBtnCompoundBowFireOption_MP:SetIsEnabled(true)
  end
  self._wtBtnCompoundBowFireOption_MP:InitSettingBtnByEume(fireMode)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 908-916.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitHeavySightOnFire_MP]
SystemSettingBaseFightPanel.InitHeavySightOnFire_MP = function(self)
  self._wtAbilityItemFireModeOption_MP:SetIsEnabled(true)
  if UGameplayBlueprintHelper.IsRegionCN() then
    self._wtAbilityItemFireModeOption_MP:InitSettingBtnByBool(self._clientBaseSetting.QuickScopeOpenAbilityItem_MP)
  else
    self._wtAbilityItemFireModeOption_MP:InitSettingBtnByBool(self._clientBaseSetting.QuickScopeOpenAbilityItem_MP_Overseas)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 919-927.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_InitFixedSightOnFire_MP]
SystemSettingBaseFightPanel.InitFixedSightOnFire_MP = function(self)
  self._wtBtnFixedWeaponQuickScope_MP:SetIsEnabled(true)
  if UGameplayBlueprintHelper.IsRegionCN() then
    self._wtBtnFixedWeaponQuickScope_MP:InitSettingBtnByBool(self._clientBaseSetting.QuickScopeOpenFixedWeapon_MP)
  else
    self._wtBtnFixedWeaponQuickScope_MP:InitSettingBtnByBool(self._clientBaseSetting.QuickScopeOpenFixedWeapon_MP_Overseas)
  end
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 932-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:_titleBtnClicked]
SystemSettingBaseFightPanel.titleBtnClicked = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SetUpPopWindowThrowMode)
  self._wtTitle_Btn:SetIsChecked(false, false)
end

-- Original source @SystemSettingBaseFightPanel.lua, lines 937-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.Panel.SystemSettingBaseFightPanel][string:OnRepairMergeChanged]
SystemSettingBaseFightPanel.OnRepairMergeChanged = function(self, bOpen)
  BaseSettingLogic.ProcessRepairMerge(bOpen)
  if bOpen then
    self._wtBtnCompleteArmorFirst:SelfHitTestInvisible()
  else
    self._wtBtnCompleteArmorFirst:Collapsed()
  end
end

return SystemSettingBaseFightPanel
