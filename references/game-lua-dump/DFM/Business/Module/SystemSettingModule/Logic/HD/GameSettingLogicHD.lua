-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD
-- Debug sources: @GameSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameSettingLogicHD = {}

-- Original source @GameSettingLogicHD.lua, lines 36-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:SceneFOVCalcOpenCameraFOV_MobileFunc>
GameSettingLogicHD.Register = function(settingMobileObj, value)
  settingMobileObj.bSceneFOVCalcOpenCameraFOV = value
end

-- Original source @GameSettingLogicHD.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:AutoUpRun_MobileFunc>
GameSettingLogicHD.Register__L40_42 = function(settingMobileObj, value)
  settingMobileObj.bAutoUpRun = value
end

-- Original source @GameSettingLogicHD.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:AutoUpRunMP_MobileFunc>
GameSettingLogicHD.Register__L44_46 = function(settingMobileObj, value)
  settingMobileObj.bAutoUpRunMP = value
end

-- Original source @GameSettingLogicHD.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:AutoParachute_MobileFunc>
GameSettingLogicHD.Register__L52_54 = function(settingMobileObj, value)
  settingMobileObj.bAutoParachute = value
end

-- Original source @GameSettingLogicHD.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:VaultTriggerMode_MobileFunc>
GameSettingLogicHD.Register__L56_58 = function(settingMobileObj, value)
  settingMobileObj.bVaultTriggerMode = value
end

-- Original source @GameSettingLogicHD.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:SensitivityChangeMode_MobileFunc>
GameSettingLogicHD.Register__L60_62 = function(settingMobileObj, value)
  settingMobileObj.SensitivityChangeMode = value
end

-- Original source @GameSettingLogicHD.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_VehicleCannonCamFollowApplyFunc>
GameSettingLogicHD.Register__L64_66 = function(settingObj, key, value)
  VehicleSettingLogic.ProcessCannonCamFollow(value)
end

-- Original source @GameSettingLogicHD.lua, lines 95-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_OpenFlagVoiceApplyFunc>
GameSettingLogicHD.Register__L95_99 = function(settingObj, value)
  for _, mode in ipairs(_PlayModes) do
    ComminicateSettingLogic.ProcessbOpenFlagVoice(mode, value)
  end
end

-- Original source @GameSettingLogicHD.lua, lines 102-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_OpenTextChatInGameApplyFunc>
GameSettingLogicHD.Register__L102_104 = function(settingObj, value)
  ComminicateSettingLogic.ProcessbOpenTextChatInGame(value)
end

-- Original source @GameSettingLogicHD.lua, lines 106-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_CrossplayTypeApplyFunc>
GameSettingLogicHD.Register__L106_110 = function(settingObj, key, value)
  if rawget(Server, "RoleInfoServer") then
    Server.RoleInfoServer:ReqSetCrossplay_V2(value)
  end
end

-- Original source @GameSettingLogicHD.lua, lines 112-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_MixedLoadingChangeFunc>
GameSettingLogicHD.Register__L112_116 = function(settingObj, key, value)
  if settingObj.NotifyChangeMixLoading then
    settingObj:NotifyChangeMixLoading()
  end
end

-- Original source @GameSettingLogicHD.lua, lines 118-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:GetDisassembleGun]
GameSettingLogicHD.GetDisassembleGun = function()
  local bCanDisassembleGun = false
  bCanDisassembleGun = CommonSettingLogicHD.GetDataByID("bCanDisassembleGun")
  return bCanDisassembleGun
end

-- Original source @GameSettingLogicHD.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_AutoMarkingTeammateWishItemApplyFunc>
GameSettingLogicHD.Register__L125_127 = function(settingObj, value)
  ComminicateSettingLogic.ProcessAutoMarkingTeammateWishItem(value)
end

-- Original source @GameSettingLogicHD.lua, lines 129-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_RouletteColorAApplyFunc>
GameSettingLogicHD.Register__L129_133 = function(settingObj, value)
  for _, mode in ipairs(_PlayModes) do
    ComminicateSettingLogic.ProcessRouletteColorA(mode, value)
  end
end

-- Original source @GameSettingLogicHD.lua, lines 135-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_FlagColorAApplyFunc>
GameSettingLogicHD.Register__L135_139 = function(settingObj, value)
  for _, mode in ipairs(_PlayModes) do
    ComminicateSettingLogic.ProcessFlagColorA(mode, value)
  end
end

-- Original source @GameSettingLogicHD.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_MPSingleClickCreateLocMarkApplyFunc>
GameSettingLogicHD.Register__L141_143 = function(settingObj, value)
  ComminicateSettingLogic.ProcessMPSingleClickCreateLocMark(value)
end

-- Original source @GameSettingLogicHD.lua, lines 145-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_SafeBoxPreferMarkItemApplyFunc>
GameSettingLogicHD.Register__L145_149 = function(settingObj, key, value)
  if Facade.ModuleManager:IsModuleValid("Looting") then
    Module.Looting:SetSafeBoxPreferMarkItem(value)
  end
end

-- Original source @GameSettingLogicHD.lua, lines 151-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_SafeBoxPreferHighValueItemApplyFunc>
GameSettingLogicHD.Register__L151_155 = function(settingObj, key, value)
  if Facade.ModuleManager:IsModuleValid("Looting") then
    Module.Looting:SetSafeBoxPreferHighValueItem(value)
  end
end

-- Original source @GameSettingLogicHD.lua, lines 157-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_SafeBoxPriceThresholdApplyFunc>
GameSettingLogicHD.Register__L157_161 = function(settingObj, key, value)
  if Facade.ModuleManager:IsModuleValid("Looting") then
    Module.Looting:SetSafeBoxPriceThreshold(value)
  end
end

-- Original source @GameSettingLogicHD.lua, lines 163-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_AutoPickupPriceThresholdApplyFunc>
GameSettingLogicHD.Register__L163_167 = function(settingObj, key, value)
  if Facade.ModuleManager:IsModuleValid("Looting") then
    Module.Looting:SetAutoPickupPriceThreshold(value)
  end
end

-- Original source @GameSettingLogicHD.lua, lines 169-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_InventoryAutoNewlineApplyFunc>
GameSettingLogicHD.Register__L169_176 = function(settingObj, key, value)
  if rawget(Server, "InventoryServer") then
    Server.InventoryServer:LocalChangeSortStyle(value and eDepositSortStyle.class_first or eDepositSortStyle.space_first)
    Server.InventoryServer:DoChangeSortConfig()
  end
end

-- Original source @GameSettingLogicHD.lua, lines 178-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_InventorySortEveryEnterApplyFunc>
GameSettingLogicHD.Register__L178_183 = function(settingObj, key, value)
  if rawget(Server, "InventoryServer") then
    Server.InventoryServer:LocalSetSortEveryEnter(value)
    Server.InventoryServer:DoChangeSortConfig()
  end
end

-- Original source @GameSettingLogicHD.lua, lines 186-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_HitEffectColorApplyFunc>
GameSettingLogicHD.Register__L186_187 = function(settingObj, key, value)
end

-- Original source @GameSettingLogicHD.lua, lines 189-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_ChangeReloadOptionApplyFunc>
GameSettingLogicHD.Register__L189_193 = function(settingObj, key, value)
  if settingObj.NotifyChangeReloadOption then
    settingObj:NotifyChangeReloadOption()
  end
end

-- Original source @GameSettingLogicHD.lua, lines 195-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:ProcessSecondLanguage]
GameSettingLogicHD.ProcessSecondLanguage = function(secondLanguage)
  if _gameSetting then
    _gameSetting.SecondLanguage = secondLanguage
  end
end

-- Original source @GameSettingLogicHD.lua, lines 201-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:GetMarkingItems]
GameSettingLogicHD.GetMarkingItems = function(isFour)
  local SOLMarkingItems = {}
  if isFour then
    if _gameSetting and _gameSetting.SOLMarkingItemsFour then
      SOLMarkingItems = _gameSetting.SOLMarkingItemsFour
    end
  elseif _gameSetting and _gameSetting.SOLMarkingItems then
    SOLMarkingItems = _gameSetting.SOLMarkingItems
  end
  return SOLMarkingItems
end

-- Original source @GameSettingLogicHD.lua, lines 217-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register].<upvalue:_RouletteNumApplyFunc>
GameSettingLogicHD.Register__L217_219 = function(settingObj, key, value)
  Module.SystemSetting.Config.Event.evtOnMarkRoletteNumChanged:Invoke(value)
end

-- Original source @GameSettingLogicHD.lua, lines 221-239.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:ApplyLateSettings]
GameSettingLogicHD.ApplyLateSettings = function()
  local bSafeBoxPreferMarkItem = CommonSettingLogicHD.GetDataByID("bSafeBoxPreferMarkItem")
  _SafeBoxPreferMarkItemApplyFunc(_gameSetting, nil, bSafeBoxPreferMarkItem)
  local bSafeBoxPreferHighValueItem = CommonSettingLogicHD.GetDataByID("bSafeBoxPreferHighValueItem")
  _SafeBoxPreferHighValueItemApplyFunc(_gameSetting, nil, bSafeBoxPreferHighValueItem)
  local SafeBoxPriceThreshold = CommonSettingLogicHD.GetDataByID("SafeBoxPriceThreshold")
  _SafeBoxPriceThresholdApplyFunc(_gameSetting, nil, SafeBoxPriceThreshold)
  local AutoPickupPriceThreshold = CommonSettingLogicHD.GetDataByID("AutoPickupPriceThreshold")
  _AutoPickupPriceThresholdApplyFunc(_gameSetting, nil, AutoPickupPriceThreshold)
  local bInventoryAutoNewline = CommonSettingLogicHD.GetDataByID("bInventoryAutoNewline")
  _InventoryAutoNewlineApplyFunc(_gameSetting, nil, bInventoryAutoNewline)
  local bInventorySortEveryEnter = CommonSettingLogicHD.GetDataByID("bInventorySortEveryEnter")
  _InventorySortEveryEnterApplyFunc(_gameSetting, nil, bInventorySortEveryEnter)
end

-- Original source @GameSettingLogicHD.lua, lines 241-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:Register]
GameSettingLogicHD.Register__L241_416 = function()
  SettingRegLogicHD.BeginRegSection(_gameSetting)
  SettingRegLogicHD.RegPassThroughMapping("bSceneFOVCalcOpenCameraFOV", "bSceneFOVCalcOpenCameraFOV")
  SettingRegLogicHD.RegMobileMapping("bSceneFOVCalcOpenCameraFOV", _baseSettingMobile, SceneFOVCalcOpenCameraFOV_MobileFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("bAutoUpRun", "bAutoUpRun")
  SettingRegLogicHD.RegMobileMapping("bAutoUpRun", _controlSettingMobile, AutoUpRun_MobileFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("bAutoUpRunMP", "bAutoUpRunMP")
  SettingRegLogicHD.RegMobileMapping("bAutoUpRunMP", _controlSettingMobile, AutoUpRunMP_MobileFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("bVaultTriggerMode", "bVaultTriggerMode")
  SettingRegLogicHD.RegMobileMapping("bVaultTriggerMode", _controlSettingMobile, VaultTriggerMode_MobileFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("SensitivityChangeMode", "SensitivityChangeMode")
  SettingRegLogicHD.RegMobileMapping("SensitivityChangeMode", _controlSettingMobile, SensitivityChangeMode_MobileFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("bAutoParachute", "bAutoParachute")
  SettingRegLogicHD.RegPassThroughMapping("HelicopterScopeMode", "HelicopterScopeMode")
  SettingRegLogicHD.RegPassThroughMapping("JetScopeMode", "JetScopeMode")
  SettingRegLogicHD.RegMobileMapping("bAutoParachute", _controlSettingMobile, AutoParachute_MobileFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("bReloadBreakMirror", "bReloadBreakMirror")
  SettingRegLogicHD.RegPassThroughMapping("bMixedLoading", "bMixedLoading")
  SettingRegLogicHD.RegApplyMapping("bMixedLoading", _gameSetting, "bMixedLoading", _MixedLoadingChangeFunc)
  SettingRegLogicHD.RegApplyMapping("bReloadOption", _gameSetting, "bReloadOption", _ChangeReloadOptionApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("bReloadOption", "bReloadOption")
  SettingRegLogicHD.RegPassThroughMapping("bRepairMerge", "bRepairMerge")
  SettingRegLogicHD.RegPassThroughMapping("bCanMouseTurnMelee", "bCanMouseTurnMelee")
  SettingRegLogicHD.RegPassThroughMapping("bAirVehicleAutoBalanceAssist", "bAirVehicleAutoBalanceAssist")
  SettingRegLogicHD.RegPassThroughMapping("bFixedWingTPP", "bFixedWingTPP")
  SettingRegLogicHD.RegPassThroughMapping("bFixedWingTPPForOsprey", "bFixedWingTPPForOsprey")
  SettingRegLogicHD.RegPassThroughMapping("bAutoCancel", "bAutoCancel")
  SettingRegLogicHD.RegPassThroughMapping("bOpenFlagVoice", "bOpenFlagVoice")
  SettingRegLogicHD.RegMobileMapping("bOpenFlagVoice", _comminicateSettingMobile, _OpenFlagVoiceApplyFunc, nil)
  if IsPS5Family() or IsXboxSeries() then
    SettingRegLogicHD.RegPassThroughMapping("bOpenTextChatInGame", "bOpenTextChatInGame")
    SettingRegLogicHD.RegMobileMapping("bOpenTextChatInGame", _comminicateSettingMobile, _OpenTextChatInGameApplyFunc, nil)
    SettingRegLogicHD.RegPassThroughMapping("CrossplayType", "CrossplayType")
    SettingRegLogicHD.RegApplyMapping("CrossplayType", _gameSetting, "CrossplayType", _CrossplayTypeApplyFunc)
  end
  SettingRegLogicHD.RegPassThroughMapping("bAutoMarkingTeammateWishItem", "bAutoMarkingTeammateWishItem")
  SettingRegLogicHD.RegMobileMapping("bAutoMarkingTeammateWishItem", _comminicateSettingMobile, _AutoMarkingTeammateWishItemApplyFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("RouletteColorA", "RouletteColorA")
  SettingRegLogicHD.RegMobileMapping("RouletteColorA", _comminicateSettingMobile, _RouletteColorAApplyFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("FlagColorA", "FlagColorA")
  SettingRegLogicHD.RegMobileMapping("FlagColorA", _comminicateSettingMobile, _FlagColorAApplyFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("DrugDuration", "DrugDuration")
  SettingRegLogicHD.RegPassThroughMapping("bCanDisassembleGun", "bCanDisassembleGun")
  SettingRegLogicHD.RegPassThroughMapping("SOLMarkingRouletteUseItem", "SOLMarkingRouletteUseItem")
  SettingRegLogicHD.RegApplyMapping("SOLMarkingRouletteUseItem", _gameSetting, "SOLMarkingRouletteUseItem", _RouletteNumApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("bMPSingleClickCreateLocMark", "bMPSingleClickCreateLocMark")
  SettingRegLogicHD.RegMobileMapping("bMPSingleClickCreateLocMark", _comminicateSettingMobile, _MPSingleClickCreateLocMarkApplyFunc, nil)
  SettingRegLogicHD.RegPassThroughMapping("bSafeBoxPreferMarkItem", "bSafeBoxPreferMarkItem")
  SettingRegLogicHD.RegApplyMapping("bSafeBoxPreferMarkItem", _gameSetting, "bSafeBoxPreferMarkItem", _SafeBoxPreferMarkItemApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("bSafeBoxPreferHighValueItem", "bSafeBoxPreferHighValueItem")
  SettingRegLogicHD.RegApplyMapping("bSafeBoxPreferHighValueItem", _gameSetting, "bSafeBoxPreferHighValueItem", _SafeBoxPreferHighValueItemApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("SafeBoxPriceThreshold", "SafeBoxPriceThreshold")
  SettingRegLogicHD.RegApplyMapping("SafeBoxPriceThreshold", _gameSetting, "SafeBoxPriceThreshold", _SafeBoxPriceThresholdApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("AutoPickupPriceThreshold", "AutoPickupPriceThreshold")
  SettingRegLogicHD.RegApplyMapping("AutoPickupPriceThreshold", _gameSetting, "AutoPickupPriceThreshold", _AutoPickupPriceThresholdApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("bShareSpoils", "bShareSpoils")
  SettingRegLogicHD.RegPassThroughMapping("LootSharing", "LootSharing")
  SettingRegLogicHD.RegPassThroughMapping("bInventoryAutoNewline", "bInventoryAutoNewline")
  SettingRegLogicHD.RegApplyMapping("bInventoryAutoNewline", _gameSetting, "bInventoryAutoNewline", _InventoryAutoNewlineApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("bInventorySortEveryEnter", "bInventorySortEveryEnter")
  SettingRegLogicHD.RegApplyMapping("bInventorySortEveryEnter", _gameSetting, "bInventorySortEveryEnter", _InventorySortEveryEnterApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("bShareSpoilTeam", "bShareSpoilTeam")
  SettingRegLogicHD.RegPassThroughMapping("bShareSpoilAll", "bShareSpoilAll")
  SettingRegLogicHD.RegPassThroughMapping("HitEffectColor", "HitEffectColor")
  SettingRegLogicHD.RegApplyMapping("HitEffectColor", _gameSetting, "HitEffectColor", _HitEffectColorApplyFunc)
  SettingRegLogicHD.BeginRegSection(_vehicleSetting)
  SettingRegLogicHD.RegPassThroughMapping("CannonCamFollow", "CannonCamFollow")
  SettingRegLogicHD.RegApplyMapping("CannonCamFollow", _vehicleSetting, "CannonCamFollow", _VehicleCannonCamFollowApplyFunc)
  SettingRegLogicHD.RegPassThroughMapping("CannonCamFollowGamepad", "CannonCamFollowGamepad")
  SettingRegLogicHD.RegPassThroughMapping("FOVRatioTPP", "FOVRatioTPP")
  SettingRegLogicHD.RegApplyMapping("FOVRatioTPP", _vehicleSetting, "FOVRatioTPP", _VehicleFOVRatioTPPApplyFunc)
  SettingRegLogicHD.EndRegSection()
  GameSettingLogicHD._RegisterCrosshair()
end

-- Original source @GameSettingLogicHD.lua, lines 418-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:_GetUseCustomCrossHairFunc]
GameSettingLogicHD.GetUseCustomCrossHairFunc = function(settingObj)
  return settingObj.bUseCustomCrossHair and 1 or 0
end

-- Original source @GameSettingLogicHD.lua, lines 422-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:GetUseCustomCrossHair]
GameSettingLogicHD.GetUseCustomCrossHair = function()
  return GameSettingLogicHD._GetUseCustomCrossHairFunc(_crosshairSetting)
end

-- Original source @GameSettingLogicHD.lua, lines 426-439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:_RegisterCrosshair].<upvalue:ApplyCrosshairFunc>
GameSettingLogicHD.RegisterCrosshair = function(settingObj, key)
  if CrosshairSettingDefine.bApplying then
    return
  end
  local appliedIndex = CloudSettingCoreLogic.GetAppliedCloudSettingIndex(CrosshairSettingDefine)
  if appliedIndex then
    local setting = CloudSettingCoreLogic.GetSettingBySlotIndex(CrosshairSettingDefine, appliedIndex)
    if setting then
      setting[key] = settingObj[key]
      CloudSettingCoreLogic.SendSetting(CrosshairSettingDefine, appliedIndex)
    end
  end
  Module.SystemSetting.Config.Event.evtCloudCrossHairSettingSlotStateChanged:Invoke()
end

-- Original source @GameSettingLogicHD.lua, lines 441-786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.GameSettingLogicHD][string:_RegisterCrosshair]
GameSettingLogicHD.RegisterCrosshair__L441_786 = function()
  SettingRegLogicHD.RegMapping("bUseCustomCrossHair", _crosshairSetting, "bUseCustomCrossHair", GameSettingLogicHD._GetUseCustomCrossHairFunc, function(settingObj, key, value)
    settingObj[key] = value == 1 or value == true
  end, ApplyCrosshairFunc)
  SettingRegLogicHD.BeginRegSection(_crosshairSetting)
  SettingRegLogicHD.RegApplyMapping("bUseCustomCrossHair", _crosshairSetting, "bUseCustomCrossHair", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("bUseCustomCrossHair", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bUseCustomCrossHair = value == 1 or value == true
  end)
  SettingRegLogicHD.RegPassThroughMapping("bHideCustomCrossHairWhenRunning", "bHideCustomCrossHairWhenRunning")
  SettingRegLogicHD.RegMobileMapping("bHideCustomCrossHairWhenRunning", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bHideCustomCrossHairWhenRunning = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairStyle", "CustomCrossHairStyle")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairStyle", _crosshairSetting, "CustomCrossHairStyle", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairStyle", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairStyle = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("bShowCustomCrossHairMoveDelta", "bShowCustomCrossHairMoveDelta")
  SettingRegLogicHD.RegApplyMapping("bShowCustomCrossHairMoveDelta", _crosshairSetting, "bShowCustomCrossHairMoveDelta", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("bShowCustomCrossHairMoveDelta", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bShowCustomCrossHairMoveDelta = value
  end)
  SettingRegLogicHD.RegPrerequisite("bShowCustomCrossHairMoveDelta", "CustomCrossHairStyle", function(value)
    return value == ECrosshairStyle.Dynamic
  end)
  SettingRegLogicHD.RegPassThroughMapping("MoveDeltaCustomCrossHairFactor", "MoveDeltaCustomCrossHairFactor")
  SettingRegLogicHD.RegApplyMapping("MoveDeltaCustomCrossHairFactor", _crosshairSetting, "MoveDeltaCustomCrossHairFactor", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("MoveDeltaCustomCrossHairFactor", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.MoveDeltaCustomCrossHairFactor = value
  end)
  SettingRegLogicHD.RegPrerequisite("MoveDeltaCustomCrossHairFactor", "bShowCustomCrossHairMoveDelta", function(value)
    return value
  end)
  SettingRegLogicHD.RegPrerequisite("MoveDeltaCustomCrossHairFactor", "CustomCrossHairStyle", function(value)
    return value == ECrosshairStyle.Dynamic
  end)
  SettingRegLogicHD.RegPassThroughMapping("bShowCustomCrossHairFireDelta", "bShowCustomCrossHairFireDelta")
  SettingRegLogicHD.RegApplyMapping("bShowCustomCrossHairFireDelta", _crosshairSetting, "bShowCustomCrossHairFireDelta", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("bShowCustomCrossHairFireDelta", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bShowCustomCrossHairFireDelta = value
  end)
  SettingRegLogicHD.RegPrerequisite("bShowCustomCrossHairFireDelta", "CustomCrossHairStyle", function(value)
    return value == ECrosshairStyle.Dynamic
  end)
  SettingRegLogicHD.RegPassThroughMapping("FireDeltaCustomCrossHairFactor", "FireDeltaCustomCrossHairFactor")
  SettingRegLogicHD.RegApplyMapping("FireDeltaCustomCrossHairFactor", _crosshairSetting, "FireDeltaCustomCrossHairFactor", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("FireDeltaCustomCrossHairFactor", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.FireDeltaCustomCrossHairFactor = value
  end)
  SettingRegLogicHD.RegPrerequisite("FireDeltaCustomCrossHairFactor", "bShowCustomCrossHairFireDelta", function(value)
    return value
  end)
  SettingRegLogicHD.RegPrerequisite("FireDeltaCustomCrossHairFactor", "CustomCrossHairStyle", function(value)
    return value == ECrosshairStyle.Dynamic
  end)
  SettingRegLogicHD.RegPassThroughMapping("bAffectedByWeapon", "bAffectedByWeapon")
  SettingRegLogicHD.RegApplyMapping("bAffectedByWeapon", _crosshairSetting, "bAffectedByWeapon", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("bAffectedByWeapon", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bAffectedByWeapon = value
  end)
  SettingRegLogicHD.RegPrerequisite("bAffectedByWeapon", "CustomCrossHairStyle", function(value)
    return value == ECrosshairStyle.Dynamic
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairCategory", "CustomCrossHairCategory")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairCategory", _crosshairSetting, "CustomCrossHairCategory", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairCategory", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairCategory = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairColor", "CustomCrossHairColor")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairColor", _crosshairSetting, "CustomCrossHairColor", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairColor", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairColor = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairOuterLength", "CustomCrossHairOuterLength")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairOuterLength", _crosshairSetting, "CustomCrossHairOuterLength", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairOuterLength", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairOuterLength = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairOuterThickness", "CustomCrossHairOuterThickness")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairOuterThickness", _crosshairSetting, "CustomCrossHairOuterThickness", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairOuterThickness", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairOuterThickness = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairOuterSpacing", "CustomCrossHairOuterSpacing")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairOuterSpacing", _crosshairSetting, "CustomCrossHairOuterSpacing", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairOuterSpacing", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairOuterSpacing = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairOuterOpacity", "CustomCrossHairOuterOpacity")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairOuterOpacity", _crosshairSetting, "CustomCrossHairOuterOpacity", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairOuterOpacity", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairOuterOpacity = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("bCustomCrossHairOutline", "bCustomCrossHairOutline")
  SettingRegLogicHD.RegApplyMapping("bCustomCrossHairOutline", _crosshairSetting, "bCustomCrossHairOutline", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("bCustomCrossHairOutline", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bCustomCrossHairOutline = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairOutlineThickness", "CustomCrossHairOutlineThickness")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairOutlineThickness", _crosshairSetting, "CustomCrossHairOutlineThickness", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairOutlineThickness", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairOutlineThickness = value
  end)
  SettingRegLogicHD.RegPrerequisite("CustomCrossHairOutlineThickness", "bCustomCrossHairOutline", function(value)
    return value
  end)
  SettingRegLogicHD.RegPassThroughMapping("bCustomCrossHairCenterPoint", "bCustomCrossHairCenterPoint")
  SettingRegLogicHD.RegApplyMapping("bCustomCrossHairCenterPoint", _crosshairSetting, "bCustomCrossHairCenterPoint", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("bCustomCrossHairCenterPoint", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bCustomCrossHairCenterPoint = value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairCenterPointOpacity", "CustomCrossHairCenterPointOpacity")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairCenterPointOpacity", _crosshairSetting, "CustomCrossHairCenterPointOpacity", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairCenterPointOpacity", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairCenterPointOpacity = value
  end)
  SettingRegLogicHD.RegPrerequisite("CustomCrossHairCenterPointOpacity", "bCustomCrossHairCenterPoint", function(value)
    return value
  end)
  SettingRegLogicHD.RegPassThroughMapping("CustomCrossHairCenterPointThickness", "CustomCrossHairCenterPointThickness")
  SettingRegLogicHD.RegApplyMapping("CustomCrossHairCenterPointThickness", _crosshairSetting, "CustomCrossHairCenterPointThickness", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("CustomCrossHairCenterPointThickness", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.CustomCrossHairCenterPointThickness = value
  end)
  SettingRegLogicHD.RegPrerequisite("CustomCrossHairCenterPointThickness", "bCustomCrossHairCenterPoint", function(value)
    return value
  end)
  SettingRegLogicHD.RegPassThroughMapping("bUseCustomCrossHairForAbilityItem", "bUseCustomCrossHairForAbilityItem")
  SettingRegLogicHD.RegApplyMapping("bUseCustomCrossHairForAbilityItem", _crosshairSetting, "bUseCustomCrossHairForAbilityItem", ApplyCrosshairFunc)
  SettingRegLogicHD.RegMobileMapping("bUseCustomCrossHairForAbilityItem", _crosshairSettingMobile, function(settingMobileObj, value)
    settingMobileObj.bUseCustomCrossHairForAbilityItem = value
  end)
  SettingRegLogicHD.EndRegSection()
end

return GameSettingLogicHD
