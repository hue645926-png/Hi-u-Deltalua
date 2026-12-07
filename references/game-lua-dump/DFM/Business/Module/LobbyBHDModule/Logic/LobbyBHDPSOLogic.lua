-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic
-- Debug sources: @LobbyBHDPSOLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDPSOLogic = {}

-- Original source @LobbyBHDPSOLogic.lua, lines 27-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:_GetBHDVersion]
LobbyBHDPSOLogic.GetBHDVersion = function()
  local version = ""
  if PLATFORM_WINDOWS and IsWeGameEnabled() then
    version = VersionUtil.GetBHDVersion()
  else
    version = BHDHelperTool.GetLocalBHDClientVersion()
  end
  if version == "" then
    return false, ""
  else
    return true, version
  end
end

-- Original source @LobbyBHDPSOLogic.lua, lines 42-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:_IsPSODone]
LobbyBHDPSOLogic.IsPSODone = function()
  local configItem = Module.LobbyBHD.Config.PSO.IniItemPSODone
  local iniResult, enabled = UGPGConfigUtils.GetBool(configItem.section, configItem.enableKey, nil, configItem.ini)
  if iniResult and not enabled then
    return true
  end
  local bExist
  bExist, BHD_build_version = LobbyBHDPSOLogic._GetBHDVersion()
  if BHD_build_version == "" or BHD_build_version == nil then
    logerror("BHD_build_version read fail")
    return true
  end
  if not LobbyBHDPSOLogic._SkipGPUDriverVersionCheck() then
    GPUDriverVersion = LobbyBHDPSOLogic._GetGPUDriverVersion()
    if GPUDriverVersion ~= "" then
      local LastGPUDriverVersion = LobbyBHDPSOLogic._GetLastGPUDriverVersion()
      if LastGPUDriverVersion ~= "" then
        if LastGPUDriverVersion ~= GPUDriverVersion then
          return false
        end
        GPUDriverVersion = ""
      end
    end
  end
  local PSODoneVersion = "0.0.0.0"
  local result = false
  result, PSODoneVersion = UGPGConfigUtils.GetString(configItem.section, configItem.key, nil, configItem.ini)
  loginfo("read " .. configItem.key .. " " .. tostring(result) .. " " .. PSODoneVersion)
  return result and PSODoneVersion == BHD_build_version
end

-- Original source @LobbyBHDPSOLogic.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:IsPSODone]
LobbyBHDPSOLogic.IsPSODone__L81_83 = function()
  return LobbyBHDPSOLogic._IsPSODone()
end

-- Original source @LobbyBHDPSOLogic.lua, lines 85-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:IsDriverCompatible]
LobbyBHDPSOLogic.IsDriverCompatible = function()
  if ULuaExtension.Ext_FileExists("C:/DFMTemp/479239F6766A9DE42696B6EDB3EC39D44AF16B18873248D3F28B687F4DACF556.txt") then
    loginfo("通过后门跳过驱动检查")
    return true
  end
  local bSuccess, handleMethod, adapterName, driverVersion, driverDate = UVideoSettingHelper.CheckGPUDriverVersionV2(true, nil, nil, nil, nil)
  if bSuccess then
    return true
  elseif handleMethod == EGPDriverCompatibilityHandleMethod.Warning then
    return true
  else
    return false, driverVersion, driverDate
  end
  return true
end

-- Original source @LobbyBHDPSOLogic.lua, lines 104-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:CheckAndShowDriverWarningTipOnce]
LobbyBHDPSOLogic.CheckAndShowDriverWarningTipOnce = function(bForce)
  if not LobbyBHDPSOLogic.IsDriverCompatible() then
    local bOnce = Module.LobbyBHD.Field:GetShowDriverWarningTipOnce(bOnce)
    if bForce or not bOnce then
      Module.CommonTips:ShowSimpleTip(Module.LobbyBHD.Config.Loc.GPUDriverWarning, 5)
      Module.LobbyBHD.Field:SetShowDriverWarningTipOnce(true)
    end
    return false
  end
  return true
end

-- Original source @LobbyBHDPSOLogic.lua, lines 116-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:CheckPSODone].<upvalue:_UploadAPM>
LobbyBHDPSOLogic.CheckPSODone = function(result, driverVersion, driverDate)
  local data = "" .. tostring(result)
  if not result then
    data = data .. " " .. driverVersion .. " " .. driverDate
  end
  UDFMGameGPM.ReportStringParam("VideoSetting", "BHDDriver", data, 0)
end

-- Original source @LobbyBHDPSOLogic.lua, lines 124-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:CheckPSODone]
LobbyBHDPSOLogic.CheckPSODone__L124_163 = function(fOnConfirmCallback)
  local result, driverVersion, driverDate = LobbyBHDPSOLogic.IsDriverCompatible()
  _UploadAPM(result, driverVersion, driverDate)
  if result then
  else
    EntranceFlow.ShowDriverWarningHD(driverVersion)
    return false
  end
  return true
end

-- Original source @LobbyBHDPSOLogic.lua, lines 165-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:OnPSOPrecompileDone]
LobbyBHDPSOLogic.OnPSOPrecompileDone = function(uiIns, jsonTable)
  if jsonTable.Type == "BHD_PSO_PRECOMPILE_DONE" then
    PSOPrecompileDone = true
    LobbyBHDPSOLogic.OnPSODone()
  end
end

-- Original source @LobbyBHDPSOLogic.lua, lines 173-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:OnPSODone]
LobbyBHDPSOLogic.OnPSODone = function()
  if PSOPrecompileDone then
    local bhdGameController = Facade.GameFlowManager:GetBHDGameController()
    local configItem = Module.LobbyBHD.Config.PSO.IniItemPSODone
    UGPGConfigUtils.SetString(configItem.section, configItem.key, BHD_build_version, configItem.ini)
    loginfo("write " .. configItem.key .. " " .. BHD_build_version)
    if GPUDriverVersion ~= "" then
      configItem = Module.LobbyBHD.Config.PSO.IniItemGPUDriverVersion
      UGPGConfigUtils.SetString(configItem.section, configItem.key, GPUDriverVersion, configItem.ini)
      loginfo("write " .. configItem.key .. " " .. GPUDriverVersion)
    end
  end
end

-- Original source @LobbyBHDPSOLogic.lua, lines 195-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:_GetGPUDriverVersion]
LobbyBHDPSOLogic.GetGPUDriverVersion = function()
  local UVideoSettingHelper = import("VideoSettingHelper")
  local CurrentGPUDriverVersion = UVideoSettingHelper.GetGPUDriverVersionHD("")
  local GPUDriverVersionStruct = UVideoSettingHelper.ParseGPUDriverHD(CurrentGPUDriverVersion)
  if GPUDriverVersionStruct.WDDM ~= 0 or GPUDriverVersionStruct.DX ~= 0 or GPUDriverVersionStruct.Base ~= 0 or GPUDriverVersionStruct.Build ~= 0 then
    loginfo("read from VideoSettingHelper CurrentGPUDriverVersion=" .. CurrentGPUDriverVersion)
    return string.trim(CurrentGPUDriverVersion)
  end
  return ""
end

-- Original source @LobbyBHDPSOLogic.lua, lines 206-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:_GetLastGPUDriverVersion]
LobbyBHDPSOLogic.GetLastGPUDriverVersion = function()
  local configItem = Module.LobbyBHD.Config.PSO.IniItemGPUDriverVersion
  local LastGPUDriverVersion = ""
  local result = false
  result, LastGPUDriverVersion = UGPGConfigUtils.GetString(configItem.section, configItem.key, nil, configItem.ini)
  loginfo(configItem.key .. " " .. tostring(result) .. " " .. LastGPUDriverVersion)
  if LastGPUDriverVersion ~= "" then
    local UVideoSettingHelper = import("VideoSettingHelper")
    local GPUDriverVersionStruct = UVideoSettingHelper.ParseGPUDriverHD(LastGPUDriverVersion)
    if GPUDriverVersionStruct.WDDM ~= 0 or GPUDriverVersionStruct.DX ~= 0 or GPUDriverVersionStruct.Base ~= 0 or GPUDriverVersionStruct.Build ~= 0 then
      return string.trim(LastGPUDriverVersion)
    end
  end
  return ""
end

-- Original source @LobbyBHDPSOLogic.lua, lines 222-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDPSOLogic][string:_SkipGPUDriverVersionCheck]
LobbyBHDPSOLogic.SkipGPUDriverVersionCheck = function()
  local UWeGameManager = import("WeGameSDKManager")
  if UWeGameManager then
    local PostLaunchConfig = require("DFM.Business.Module.PostLaunchModule.PostLaunchConfig")
    local WeGameManager = UWeGameManager.Get(GetGameInstance())
    local distributeID = WeGameManager:GetDistributeID()
    loginfo("distributeID " .. distributeID)
    local skipGPUDriverVersionCheck = false
    for _, v in pairs(PostLaunchConfig.WeGameDistributeID_InternetBar) do
      if distributeID == v then
        return true
      end
    end
  end
  return false
end

return LobbyBHDPSOLogic
