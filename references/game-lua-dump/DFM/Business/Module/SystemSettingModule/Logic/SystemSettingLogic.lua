-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic
-- Debug sources: @SystemSettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingLogic = {}

-- Original source @SystemSettingLogic.lua, lines 13-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:OpenSystemSettingMainView]
SystemSettingLogic.OpenSystemSettingMainView = function(openTabType, isOffset)
  local function fOnLoadFinCallback(uiIns)
    Module.SystemSetting.Field:SetMobileRootPanel(uiIns)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingMainView, fOnLoadFinCallback, nil, openTabType, isOffset)
end

-- Original source @SystemSettingLogic.lua, lines 20-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:CloseSystemSettingMainView]
SystemSettingLogic.CloseSystemSettingMainView = function()
  local mainPanel = Module.SystemSetting.Field:GetMobileRootPanel()
  if mainPanel then
    Facade.UIManager:CloseUI(mainPanel)
    Module.SystemSetting.Field:SetMobileRootPanel(nil)
  end
end

-- Original source @SystemSettingLogic.lua, lines 29-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:CloseAllPanel]
SystemSettingLogic.CloseAllPanel = function()
  local allPaneluiIns = Module.SystemSetting.Field:GetAllPanels()
  for _, ui in pairs(allPaneluiIns) do
    if ui then
      Facade.UIManager:CloseUI(ui)
    end
  end
  Module.SystemSetting.Field:ClearField()
end

-- Original source @SystemSettingLogic.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:ResetCurrentPanel]
SystemSettingLogic.ResetCurrentPanel = function()
  Module.SystemSetting.Config.Event.evtResetSystemSetting:Invoke()
end

-- Original source @SystemSettingLogic.lua, lines 45-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:CloseCurrentPanel]
SystemSettingLogic.CloseCurrentPanel = function()
  local currentUI = Module.SystemSetting.Field:GetCurrentPanel()
  if currentUI.uiIns then
    Facade.UIManager:CloseUI(currentUI.uiIns)
  end
end

-- Original source @SystemSettingLogic.lua, lines 85-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:SendAnalysisData]
SystemSettingLogic.SendAnalysisData = function(param)
  if param then
    local controlMode = 0
    if param.LeftJoyStickMode == 0 and param.RightFireMode == 0 then
      controlMode = 1
    elseif param.LeftJoyStickMode == 1 and param.RightFireMode == 1 then
      controlMode = 2
    end
    LogAnalysisTool.SetScopeOpenMode(param.bScopeOpenMode)
    LogAnalysisTool.SetControlMode(controlMode)
    LogAnalysisTool.SetBtnChangeView(param.FunctionBtnRotationMode)
    LogAnalysisTool.SetIsLeanPeek(param.IsLeanPeek)
    LogAnalysisTool.SetSettingLeanPeekMode(param.LeanPeekMode)
    LogAnalysisTool.SetIsPeekAutoScope(param.IsPeekAutoScope)
    LogAnalysisTool.SetSettingSilentWalkInputMode(param.SilentWalkMode)
    LogAnalysisTool.SetSettingVaultTriggerMode(param.VaultTriggerMode)
    LogAnalysisTool.SetSettingSensitivityMode(param.SensitivityMode)
    LogAnalysisTool.SetSettingGyroOpenMode(param.SettingGyroOpenMode)
    LogAnalysisTool.SetSettingIsAimAssistOpen(param.IsAimAssistOpen)
    LogAnalysisTool.SetSettingEnableReloadOnAiming(param.EnableReloadOnAiming)
    LogAnalysisTool.SetSettingEnableAutoFire(param.EnableAutoFire)
    LogAnalysisTool.SetSettingCanFireOnQuickScopeOpen(param.CanFireOnQuickScopeOpen)
    LogAnalysisTool.SetSettingAbilityItemFireMode(param.AbilityItemFireMode)
    LogAnalysisTool.SetSettingShotGunFireMode(param.ShotGunFireMode)
    LogAnalysisTool.SetSettingSRFireMode(param.SRFireMode)
    LogAnalysisTool.SetSettingIsSRInstantFire(param.IsSRInstantFire)
    LogAnalysisTool.SetSettingCanSwitchXPP(param.CanSwitchXPP)
    LogAnalysisTool.SetSettingFireBreakReload(param.FireBreakReload)
    LogAnalysisTool.SetSettingIsAutoUpRun(param.IsAutoUpRun)
    LogAnalysisTool.SetSettingIsFireBtnRotated(param.IsFireBtnRotated)
    LogAnalysisTool.SetSettingIsAimBtnRotated(param.IsAimBtnRotated)
    LogAnalysisTool.SetSettingIsPeekBtnRotated(param.IsPeekBtnRotated)
    LogAnalysisTool.SetSettingIsCrouchBtnRotated(param.IsCrouchBtnRotated)
    LogAnalysisTool.SetSettingIsGyroScopeReverseX(param.IsGyroScopeReverseX)
    LogAnalysisTool.SetSettingIsGyroScopeReverseY(param.IsGyroScopeReverseY)
    LogAnalysisTool.SetSettingMoveRunModeSOL(param.MoveRunModeSOL)
    LogAnalysisTool.SetSettingMoveRunModeRaid(param.MoveRunModeRaid)
    LogAnalysisTool.SetSettingMoveRunModeBattleField(param.MoveRunModeBattleField)
    LogAnalysisTool.SetSettingMoveRunModeBreakthrought(param.MoveRunModeBreakthrought)
    LogAnalysisTool.SetSettingCarrierVehicleMode(param.CarrierVehicleMode)
    LogAnalysisTool.SetSettingQuickSPCustomPistol(param.QuickSPCustomPistol)
    LogAnalysisTool.SetSettingQuickSPCustomLightMachine(param.QuickSPCustomLightMachine)
    LogAnalysisTool.SetSettingQuickSPCustomSubmachine(param.QuickSPCustomSubmachine)
    LogAnalysisTool.SetSettingQuickSPCustomPrecisionShootingRifle(param.QuickSPCustomPrecisionShootingRifle)
    LogAnalysisTool.SetSettingQuickSPCustomSniper(param.QuickSPCustomSniper)
    LogAnalysisTool.SetSettingQuickSPCustomShotgun(param.QuickSPCustomShotgun)
    LogAnalysisTool.SetSettingQuickSPCustomRifle(param.QuickSPCustomRifle)
    LogAnalysisTool.SetSettingQuickSPCustomAbilityItem(param.QuickSPCustomAbilityItem)
    LogAnalysisTool.SetSettingSensitivityChangeMode(param.SensitivityChangeMode)
    LogAnalysisTool.SetSettingFireWithOpenSights(param.FireWithOpenSights)
    LogAnalysisTool.DoSendSettingsLog()
  else
    logerror("LogAnalysisTool Data is nil!")
  end
end

-- Original source @SystemSettingLogic.lua, lines 146-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:SendSensityData]
SystemSettingLogic.SendSensityData = function(param)
  if param then
    LogAnalysisTool.SetNormalVeer(param.normalDefaultValue)
    LogAnalysisTool.SetFireVeer(param.fireDefaultValue)
    LogAnalysisTool.SetNormalValueList(param.fireValueList)
    LogAnalysisTool.SetFireValueList(param.normalValueList)
    LogAnalysisTool.SetGyroVeer(param.GroyNormalValue)
    LogAnalysisTool.SetGyroFireVeer(param.GroyFireValue)
    LogAnalysisTool.SetGroyNormalValueList(param.GroyNormalList)
    LogAnalysisTool.SetGroyFireValueList(param.GroyFireList)
    LogAnalysisTool.DoSendSensitityLog()
  else
    logerror("LogAnalysisTool Data is nil!")
  end
end

-- Original source @SystemSettingLogic.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:IsLogin]
SystemSettingLogic.IsLogin = function()
  return Server.AccountServer:GetPlayerId() ~= 0
end

-- Original source @SystemSettingLogic.lua, lines 173-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:ShowSystemSettingHDEntrance]
SystemSettingLogic.ShowSystemSettingHDEntrance = function()
  if Facade.GameFlowManager:HasHUDState("GHS_SeamlessEntry") then
    return false
  end
  if Facade.GameFlowManager:HasHUDState("GHS_LoadingHideAllHUD") then
    return false
  end
  if IsConsole() and (Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.ModeHall or Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.GameSettlement) then
    return false
  end
  local entranceUiIns = Module.SystemSetting.Field:GetHDEntranceUiIns()
  if isvalid(entranceUiIns) and not hasdestroy(entranceUiIns) then
    if not entranceUiIns:IsVisible() then
      entranceUiIns:Show(true, false)
    end
  elseif not Module.SystemSetting.Field._bHDEntranceUiInsAsyncLoading then
    local function LoadDoneCallback(uiIns)
      Module.SystemSetting.Field:SetHDEntranceUiIns(uiIns)
      
      Module.SystemSetting.Field._bHDEntranceUiInsAsyncLoading = false
    end
    
    Module.SystemSetting.Field._bHDEntranceUiInsAsyncLoading = true
    Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDEntrance, LoadDoneCallback, nil)
  end
  return true
end

-- Original source @SystemSettingLogic.lua, lines 212-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:HideSystemSettingHDEntrance]
SystemSettingLogic.HideSystemSettingHDEntrance = function()
  local entranceUiIns = Module.SystemSetting.Field:GetHDEntranceUiIns()
  if isvalid(entranceUiIns) and not hasdestroy(entranceUiIns) and entranceUiIns:IsVisible() then
    if entranceUiIns.confirmWindowHandle ~= nil then
      local uiIns = entranceUiIns.confirmWindowHandle:GetUIIns()
      if uiIns ~= nil then
        Facade.UIManager:CloseUI(uiIns)
      end
    end
    Facade.UIManager:CloseUI(entranceUiIns)
    Module.SystemSetting.Field:SetHDEntranceUiIns(nil)
  end
  return true
end

-- Original source @SystemSettingLogic.lua, lines 231-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:OpenSystemSettingHDMainView]
SystemSettingLogic.OpenSystemSettingHDMainView = function(openTabType)
  local function LoadDoneCallback(uiIns)
    Module.SystemSetting.Field:SetHDSettingsUiIns(uiIns)
    
    if openTabType ~= nil then
      for index, value in pairs(uiIns.tabIndex2uiTypeMap) do
        if value == openTabType then
          local function func()
            Module.CommonBar:CheckTopTabGroup(index, true, 2)
          end
          
          Timer.DelayCall(0, func, self)
          break
        end
      end
    end
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDMainView, LoadDoneCallback, nil)
end

-- Original source @SystemSettingLogic.lua, lines 276-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:SetDetailDescHD]
SystemSettingLogic.SetDetailDescHD = function(txtTitle, txtDetail, img, settingName)
  local detail = Module.SystemSetting.Field:GetDetailDesc(settingName)
  if not detail then
    return
  end
  local title = string.gsub(detail.Title, "\\n", "\n")
  local desc = string.gsub(detail.Desc, "\\n", "\n")
  txtTitle:SetText(title)
  txtDetail:SetText(desc)
  local mediaUrl = detail.DescImgPath
  local path = mediaUrl.AssetPathName
  img:SetImg(path)
end

-- Original source @SystemSettingLogic.lua, lines 289-310.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:_RoundValueByPrecision]
SystemSettingLogic.RoundValueByPrecision = function(rawValue, precision)
  local bMinus = rawValue < 0
  rawValue = math.abs(rawValue)
  if precision == 0 then
    local value = math.floor(rawValue)
    if bMinus then
      value = value * -1
    end
    return value
  end
  local mult = 10 ^ precision
  local value = math.floor(rawValue * mult + 1.0E-5) / mult
  if bMinus then
    value = value * -1
  end
  return value
end

-- Original source @SystemSettingLogic.lua, lines 312-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:HDIsCurSettingPanelKeySetting]
SystemSettingLogic.HDIsCurSettingPanelKeySetting = function()
  local CurrentTabTypeHD = Module.SystemSetting.Field:GetCurrentTabTypeHD()
  local CurrentSubTabTypeHD = Module.SystemSetting.Field:GetCurrentSubTabTypeHD()
  if CurrentTabTypeHD == SettingConfig.ESystemSettingHDPanel.InputSetting and CurrentSubTabTypeHD ~= SettingConfig.ESystemSettingHDInputPanel.Sensitivity then
    return true
  else
    return false
  end
end

-- Original source @SystemSettingLogic.lua, lines 322-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:HDRefreshCurSettingPanel]
SystemSettingLogic.HDRefreshCurSettingPanel = function(heroId, skipRefreshNav)
  if SystemSettingLogic.HDIsCurSettingPanelKeySetting() then
    local keySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
    if isvalid(keySettingMgr) then
      keySettingMgr:OnCurSettingHeroChangedByStr(heroId)
    end
    local weakUIIns = Module.SystemSetting.Field:GetCurrentSettingPanelHD()
    if weakUIIns and weakUIIns.UpdateFunctionKeyMappingList then
      weakUIIns:UpdateFunctionKeyMappingList(skipRefreshNav)
    end
  else
  end
end

-- Original source @SystemSettingLogic.lua, lines 340-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:GetSecondLanguage]
SystemSettingLogic.GetSecondLanguage = function()
  local settingIns
  if IsHD() then
    settingIns = import("ClientGameSettingHD").Get()
  else
    settingIns = import("ClientComminicateSetting").Get()
  end
  if settingIns then
    return settingIns.SecondLanguage
  end
end

-- Original source @SystemSettingLogic.lua, lines 352-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:HDHeroSettingConfigApplyGlobal]
SystemSettingLogic.HDHeroSettingConfigApplyGlobal = function(heroId)
  local keySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  if isvalid(keySettingMgr) then
    keySettingMgr:ResetHeroSetting(heroId, true)
  end
  if Module.SystemSetting.Field:GetCurrentHero() == heroId then
    SystemSettingLogic.HDRefreshCurSettingPanel(heroId)
  end
end

-- Original source @SystemSettingLogic.lua, lines 366-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:HDHeroSettingConfigResetToDefault]
SystemSettingLogic.HDHeroSettingConfigResetToDefault = function(heroId)
  local keySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  if isvalid(keySettingMgr) then
    keySettingMgr:ResetHeroSetting(heroId, false)
  end
  if Module.SystemSetting.Field:GetCurrentHero() == heroId then
    SystemSettingLogic.HDRefreshCurSettingPanel(heroId)
  end
end

-- Original source @SystemSettingLogic.lua, lines 380-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:HDIsHeroHasSetting]
SystemSettingLogic.HDIsHeroHasSetting = function(heroId)
  if heroId ~= nil and heroId ~= "0" then
    local keySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
    if isvalid(keySettingMgr) and keySettingMgr:IsHeroHasKeySetting(heroId) then
      return true
    end
  end
  return false
end

-- Original source @SystemSettingLogic.lua, lines 394-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.SystemSettingLogic][string:HDGetCurHeroID]
SystemSettingLogic.HDGetCurHeroID = function()
  local keySettingMgr = UDFHDKeySettingManager.Get(GetGameInstance())
  if isvalid(keySettingMgr) then
    return keySettingMgr.CurUsingHeroId
  end
  return nil
end

return SystemSettingLogic
