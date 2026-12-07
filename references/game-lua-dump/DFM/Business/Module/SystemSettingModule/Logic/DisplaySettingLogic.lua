-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic
-- Debug sources: @DisplaySettingLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplaySettingLogic = {}

-- Original source @DisplaySettingLogic.lua, lines 28-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ProcessDisplayQuity]
DisplaySettingLogic.ProcessDisplayQuity = function(displayQuality)
  if clientDisplaySetting and perfGearPipeline then
    perfGearPipeline:SetQualityLevel(displayQuality)
    DisplaySettingLogic.InitDisplayQuality = displayQuality
    Module.GCloudSDK:SetPerfGearData("ImageLevel", tostring(displayQuality))
  end
end

-- Original source @DisplaySettingLogic.lua, lines 37-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ProcessFrameQuity]
DisplaySettingLogic.ProcessFrameQuity = function(frameQuality)
  if clientDisplaySetting and perfGearPipeline then
    perfGearPipeline:SetFPSLevel(frameQuality)
    DisplaySettingLogic.InitFrameQuality = frameQuality
    clientDisplaySetting:SaveDataConfig()
    Module.GCloudSDK:SetPerfGearData("FrameLevel", tostring(frameQuality))
  end
end

-- Original source @DisplaySettingLogic.lua, lines 60-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ProcessDisplayStyle]
DisplaySettingLogic.ProcessDisplayStyle = function(displayStyle)
  local GPPostEffectManagerIns = GPPostEffectManager.Get(GetWorld())
  if GPPostEffectManagerIns then
    GPPostEffectManagerIns:SwitchDisplayStyle(displayStyle)
  end
  if clientDisplaySetting then
    clientDisplaySetting.DisplayStyle = displayStyle
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 72-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:UpdateFrameStyle]
DisplaySettingLogic.UpdateFrameStyle = function(FrameStyle)
  if clientDisplaySetting then
    clientDisplaySetting.FrameStyle = FrameStyle
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 79-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetDisplayStyle]
DisplaySettingLogic.GetDisplayStyle = function()
  if clientDisplaySetting then
    return clientDisplaySetting.DisplayStyle
  end
  return nil
end

-- Original source @DisplaySettingLogic.lua, lines 87-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:UpdateLevel]
DisplaySettingLogic.UpdateLevel = function()
  if clientDisplaySetting and perfGearPipeline then
    DisplaySettingLogic.InitDisplayQuality = perfGearPipeline:GetQualityLevel()
    DisplaySettingLogic.InitFrameQuality = perfGearPipeline:GetFPSLevel()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetDeviceUnSupportQualityLevel]
DisplaySettingLogic.GetDeviceUnSupportQualityLevel = function()
  local unSupportTbl = PerfGearInst:GetDeviceUnSupportQualityLevel()
  return unSupportTbl
end

-- Original source @DisplaySettingLogic.lua, lines 103-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetDeviceUnSupportFPSLevel]
DisplaySettingLogic.GetDeviceUnSupportFPSLevel = function()
  local unSupportTbl = PerfGearInst:GetDeviceUnSupportFPSLevel()
  return unSupportTbl
end

-- Original source @DisplaySettingLogic.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:SetDeviceLevel]
DisplaySettingLogic.SetDeviceLevel = function(level)
  PerfGearInst:SetDeviceLevel(level)
end

-- Original source @DisplaySettingLogic.lua, lines 122-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetMaxQualityLevelByFPS]
DisplaySettingLogic.GetMaxQualityLevelByFPS = function(fps)
  local maxQuality = PerfGearInst:GetMaxQualityLevelByFPS(fps)
  return maxQuality
end

-- Original source @DisplaySettingLogic.lua, lines 127-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetMaxFPSLevelByQulaity]
DisplaySettingLogic.GetMaxFPSLevelByQulaity = function(quality)
  local maxFPS = PerfGearInst:GetMaxFPSLevelByQulaity(quality)
  return maxFPS
end

-- Original source @DisplaySettingLogic.lua, lines 132-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetCurrentRefreshRateEnable]
DisplaySettingLogic.GetCurrentRefreshRateEnable = function(fps)
  local curRefreshRate = PerfGearInst:GetCurrentRefreshRate()
  return fps <= curRefreshRate
end

-- Original source @DisplaySettingLogic.lua, lines 138-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ProcessSafeZoneValue]
DisplaySettingLogic.ProcessSafeZoneValue = function(value)
  if clientDisplaySetting then
    clientDisplaySetting:SetSafeZoneValue(value)
  end
end

-- Original source @DisplaySettingLogic.lua, lines 145-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ProcessHudSafeZoneValue]
DisplaySettingLogic.ProcessHudSafeZoneValue = function(value)
  if clientDisplaySetting then
    clientDisplaySetting.HudSafeZone = value
    clientDisplaySetting:SaveDataConfig()
    local BaseHUD = ABaseHUD.GetHUD(GetWorld(), 0)
    if BaseHUD then
      BaseHUD:SetRootUISafeZone(value)
    end
  end
end

-- Original source @DisplaySettingLogic.lua, lines 157-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ProcessScreenVibrates]
DisplaySettingLogic.ProcessScreenVibrates = function(value)
  if clientDisplaySetting then
    clientDisplaySetting.ScreenVibrates = value
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 165-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetSwitchStatus]
DisplaySettingLogic.GetSwitchStatus = function(paramName)
  if perfGearPipeline then
    local isOpen = perfGearPipeline:GetSwitchStatus(paramName, "InGame")
    if isOpen == ESwitchStatus.ESwitchStatus_OFF then
      return false
    end
    return true
  end
end

-- Original source @DisplaySettingLogic.lua, lines 175-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:SetSwitchStatus]
DisplaySettingLogic.SetSwitchStatus = function(paramName, isOpen)
  if perfGearPipeline then
    if isOpen then
      perfGearPipeline:SetSwitchStatus(paramName, "InGame", ESwitchStatus.ESwitchStatus_ON)
      perfGearPipeline:SetSwitchStatus(paramName, "InMPGame", ESwitchStatus.ESwitchStatus_ON)
      perfGearPipeline:SetSwitchStatus(paramName, "InRaidGame", ESwitchStatus.ESwitchStatus_ON)
    else
      perfGearPipeline:SetSwitchStatus(paramName, "InGame", ESwitchStatus.ESwitchStatus_OFF)
      perfGearPipeline:SetSwitchStatus(paramName, "InMPGame", ESwitchStatus.ESwitchStatus_OFF)
      perfGearPipeline:SetSwitchStatus(paramName, "InRaidGame", ESwitchStatus.ESwitchStatus_OFF)
    end
  end
end

-- Original source @DisplaySettingLogic.lua, lines 189-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetSwitchMinLevel]
DisplaySettingLogic.GetSwitchMinLevel = function(paramName)
  if perfGearPipeline then
    local level = perfGearPipeline:GetSwitchMinLevel(paramName)
    return level
  end
end

-- Original source @DisplaySettingLogic.lua, lines 196-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ProcessEyesProtection]
DisplaySettingLogic.ProcessEyesProtection = function(bOpen)
  if clientDisplaySetting then
    clientDisplaySetting.bEyesProtection = bOpen
  end
end

-- Original source @DisplaySettingLogic.lua, lines 203-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:SetHitEffectColor]
DisplaySettingLogic.SetHitEffectColor = function(value)
  if clientDisplaySetting then
    clientDisplaySetting.HitEffectColor = value
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 211-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:InitSafeZoneValue]
DisplaySettingLogic.InitSafeZoneValue = function()
  if not clientDisplaySetting:GetSafeZoneIsSet() then
    DisplaySettingLogic.ResetSafeZoneValue()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 217-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ResetSafeZoneValue]
DisplaySettingLogic.ResetSafeZoneValue = function()
  clientDisplaySetting:SetSafeZoneValue(DFMGameNotch:GetApplicationSafeZoneX())
end

-- Original source @DisplaySettingLogic.lua, lines 221-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ResetHitEffectColor]
DisplaySettingLogic.ResetHitEffectColor = function()
  if clientDisplaySetting then
    clientDisplaySetting.HitEffectColor = EHitEffectColor.Default
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:SaveFlushConfig]
DisplaySettingLogic.SaveFlushConfig = function()
  clientDisplaySetting:SaveFlushConfig()
end

-- Original source @DisplaySettingLogic.lua, lines 232-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:SetShowNickName]
DisplaySettingLogic.SetShowNickName = function(bOpen)
  if clientDisplaySetting then
    clientDisplaySetting.bShowNickName = bOpen
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 239-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:SetRouletteType]
DisplaySettingLogic.SetRouletteType = function(bOpen)
  if clientDisplaySetting then
    clientDisplaySetting.SOLMarkingRouletteStyle = bOpen
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 246-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:ProcessUseDefaultMargin]
DisplaySettingLogic.ProcessUseDefaultMargin = function(bOpen)
  if clientDisplaySetting then
    clientDisplaySetting.bUseDefaultMargin = bOpen
    DisplaySettingLogic.TriggerSafeZoneAdjust(bOpen and 0 or DisplaySettingLogic.GetScreenMargin())
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 257-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetIsUseDefaultMargin]
DisplaySettingLogic.GetIsUseDefaultMargin = function()
  local bUseDefaultMargin = true
  if clientDisplaySetting then
    bUseDefaultMargin = clientDisplaySetting.bUseDefaultMargin
  end
  return bUseDefaultMargin
end

-- Original source @DisplaySettingLogic.lua, lines 266-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:SetScreenMargin]
DisplaySettingLogic.SetScreenMargin = function(screenMargin)
  if clientDisplaySetting then
    clientDisplaySetting.ScreenMargin = screenMargin
    clientDisplaySetting:SaveDataConfig()
  end
end

-- Original source @DisplaySettingLogic.lua, lines 274-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:GetScreenMargin]
DisplaySettingLogic.GetScreenMargin = function()
  local screenMargin = 0
  if clientDisplaySetting then
    screenMargin = clientDisplaySetting.ScreenMargin
  end
  return screenMargin
end

-- Original source @DisplaySettingLogic.lua, lines 284-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:CanUseSafeZoneAdjust]
DisplaySettingLogic.CanUseSafeZoneAdjust = function()
  if IsHD() then
    return false
  end
  if DFMGameNotch:GetMultiWindowModeStatus() then
    return false
  end
  if DFMGameNotch:IsFoldDevice() and DFMGameNotch:GetFoldStatus() ~= 2 then
    return false
  end
  return true
end

-- Original source @DisplaySettingLogic.lua, lines 303-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.DisplaySettingLogic][string:TriggerSafeZoneAdjust]
DisplaySettingLogic.TriggerSafeZoneAdjust = function(inValue)
  if IsHD() then
    return
  end
  if inValue and 0 <= inValue then
    DFMGameNotch:AdditionUserCustomSafeZoneX(inValue)
    DFMGameNotch:NotifyEngineSafeZoneValueChange()
  end
  local frameRootUI = Facade.UIManager:GetFrameRoot()
  if frameRootUI then
    frameRootUI:ForceLayoutPrepass()
  end
end

return DisplaySettingLogic
