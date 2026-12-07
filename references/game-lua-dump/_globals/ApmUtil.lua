-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ApmUtil.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ApmUtil = {}

-- Original source @ApmUtil.lua, lines 116-430.
-- First live path: PRIMARY._G[string:ApmUtil][string:GetDeviceLevel]
ApmUtil.ApmUtil_GetDeviceLevel = function()
  local PerfGearInst = UPerfGearFuncLib.GetPerfGearInst()
  local DeviceName = PerfGearInst:GetDeviceName()
  local LowDeviceName = string.lower(DeviceName)
  local LowGpuBrandName = string.lower(PerfGearInst:GetGPUBrand())
  local UnSpaceLowGpuBrandName = string.gsub(LowGpuBrandName, "%s+", "")
  local PlatformName = PerfGearInst:GetPlatformName()
  local APMLevel = 0
  UDFMGameGPM.Get(GetWorld())
  if PLATFORM_IOS then
    APMLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
    logwarning("[oricai] ios GetDeviceLevelByQcc: ", APMLevel)
  elseif PLATFORM_OPENHARMONY then
    APMLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
    logwarning("[oricai] OpenHarmony GetDeviceLevelByQcc : ", APMLevel)
    if not VersionUtil.IsShipping() and APMLevel < 0 then
      APMLevel = 1
    end
  elseif PLATFORM_ANDROID then
    APMLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
    logwarning("[oricai] OpenHarmony GetDeviceLevelByQcc level6: ", APMLevel)
    if APMLevel == 0 then
      APMLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6_regex")
      logwarning("[oricai] OpenHarmony GetDeviceLevelByQcc level6_regex: ", APMLevel)
    end
  else
    APMLevel = 4
    logwarning("[oricai] pc GetDeviceLevelByQcc : ", APMLevel)
  end
  local PerfGearLevel = EPerfGearLevel.EQuality_High
  if ApmLevelToPerfGearLevel[APMLevel] ~= nil then
    PerfGearLevel = ApmLevelToPerfGearLevel[APMLevel]
  end
  if UnSpaceLowGpuBrandName == "adreno(tm)650" or UnSpaceLowGpuBrandName == "adreno(tm)620" or UnSpaceLowGpuBrandName == "adreno(tm)630" or UnSpaceLowGpuBrandName == "adreno(tm)616" then
    local gpu_driver_version = PerfGearInst:GetDriverVersion()
    local version_str_list = {}
    for match in string.gmatch(gpu_driver_version, "([^%.]+)") do
      table.insert(version_str_list, match)
    end
    if version_str_list[2] ~= nil then
      minor_version = tonumber(version_str_list[2])
      if UnSpaceLowGpuBrandName == "adreno(tm)630" or UnSpaceLowGpuBrandName == "adreno(tm)616" then
        if LowDeviceName == "asus_z01qd" then
          local major_version = tonumber(version_str_list[1])
          if major_version == 58 and minor_version <= 589 then
            UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ForceAndroidPlatform 1", nil)
            logerror("force GLES for Adreno630")
          end
        end
        if LowDeviceName == "mi 8 se" then
          local major_version = tonumber(version_str_list[1])
          if major_version == 30 and minor_version <= 913 then
            UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ForceAndroidPlatform 1", nil)
            logerror("force GLES for Adreno616")
          end
        end
      elseif minor_version <= 444 then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "perfgear.max_perfgear_quality_limit 0", nil)
      elseif minor_version < 528 then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "perfgear.max_perfgear_quality_limit 2", nil)
      end
    end
  end
  if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
    local RHI = PerfGearInst:GetRHIInfo()
    logwarning("[walker] RHI: ", RHI, "DeviceLevel:", APMLevel)
    if RHI == 1 then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ForceDisableLightmapAO 1", nil)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "Game.DisableDeviceSeamless 2", nil)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "pso.AllowPSOPrecompileSkip 0", nil)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.MobileForceAverageUseBuffer 1", nil)
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ShaderPipelineCache.MinBindCount 0", nil)
      if APMLevel == 0 then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.OpenGL.AllowRHIThread 1", nil)
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.RHIThread.Enable 1", nil)
      end
      if not VersionUtil.IsShipping() and APMLevel < 0 then
        APMLevel = 1
      end
      local is_open_emulatebuffer = UKismetSystemLibrary.GetConsoleVariableIntValue("OpenGL.UseEmulatedUBs")
      if is_open_emulatebuffer == 1 then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "OpenWorld.Foliage.EnableBillboardBatching 0", nil)
      end
    end
  end
  PerfGearInst:SetDeviceLevel(APMLevel)
  PerfGearInst:AddForceUpdateConsoleName("r.MobileMSAA")
  if UnSpaceLowGpuBrandName == "adreno(tm)730" then
    local gpu_driver_version = PerfGearInst:GetDriverVersion()
    local version_str_list = {}
    for match in string.gmatch(gpu_driver_version, "([^%.]+)") do
      table.insert(version_str_list, match)
    end
    if version_str_list[2] ~= nil then
      minor_version = tonumber(version_str_list[2])
      if minor_version >= 613 and minor_version < 630 then
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUTextureMerge.TextureNeverStream 1", nil)
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUTextureMerge.ForceMipNum 1", nil)
        UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "GPUTextureMerge.ForceTextureSize 1024", nil)
        logwarning("[oricai] fix gpu merge texture in 8gen1 between driver minor version [614,630)")
      end
    end
  end
  if PLATFORM_IOS then
    local HasFirstSetDeviceLevel = false
    local FirstSetDeviceLevel = -1
    HasFirstSetDeviceLevel, FirstSetDeviceLevel = UGPGConfigUtils.GetInt("AndroidRHIPlatformInfo", "DeviceLevel", nil, "Engine")
    if not HasFirstSetDeviceLevel then
      local forcequality = 3
      local forcefps = 2
      local is_iphone11_or_iphone12 = false
      local is_iphone13 = false
      local is_set_something = false
      iphone11_or_12list = {
        "iphone12,1",
        "iphone12,3",
        "iphone12,5",
        "iphone13,1",
        "iphone13,2",
        "iphone13,3",
        "iphone13,4"
      }
      iphone13_list = {
        "iphone14,2",
        "iphone14,3",
        "iphone14,4",
        "iphone14,5"
      }
      for _, dname in ipairs(iphone11_or_12list) do
        if dname == LowDeviceName then
          is_iphone11_or_iphone12 = true
          break
        end
      end
      for _, dname in ipairs(iphone13_list) do
        if dname == LowDeviceName then
          is_iphone13 = true
          break
        end
      end
      logerror("[oricai] is_iphone11_or_12 ", is_iphone11_or_iphone12, "is_iphone13 ", is_iphone13)
      if is_iphone11_or_iphone12 then
        UGPGConfigUtils.SetInt("DFMPerfGearConfig", "DFMFPSLevel", forcefps, "Engine")
        is_set_something = true
        logerror("[oricai] set quality high and fps 40(iphone11,12)")
      end
      if is_iphone11_or_iphone12 or is_iphone13 then
        UGPGConfigUtils.SetBool("PerfGearSwitch", "InGame_MSAANumSample", false, "Engine")
        UGPGConfigUtils.SetBool("PerfGearSwitch", "InMPGame_MSAANumSample", false, "Engine")
        is_set_something = true
        logerror("[oricai] set msaa off (iphone11,12,13)")
      end
      if is_set_something then
        local GConfig = FConfigCacheIni.GetGlobalConfig()
        local EngineIni = FConfigCacheIni.LoadGloablIni("Engine")
        GConfig:Flush(false, EngineIni)
        logerror("[oricai] has set something")
      end
    end
  end
  local IOS_CPU_EYEADAPTATION_LIST = {
    "iphone7",
    "iphone8",
    "iphone9",
    "ipad4",
    "ipad5",
    "ipad6",
    "ipad7"
  }
  if PLATFORM_IOS then
    for _, ios_device_name in ipairs(IOS_CPU_EYEADAPTATION_LIST) do
      if LowDeviceName:find(ios_device_name, 1, true) ~= nil then
        PerfGearInst:AddBlackVarListAllLevel("CpuEyeAdaptation", "1", EBlackVarPriority.EBLACK_HIGHEST, {})
        logwarning("[oricai] A9/A10 chipset force cpu eyeadaptation")
      end
    end
  end
  if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
    if LowDeviceName == "grl-al10" or LowDeviceName == "hbn-al00" or LowDeviceName == "hbn-al10" or LowDeviceName == "hbn-al80" or LowDeviceName == "hbp-al00" or LowDeviceName == "bra-al00" or LowDeviceName == "aln-al00" or LowDeviceName == "aln-al80" or LowDeviceName == "aln-al10" or LowDeviceName == "ady-al10" or LowDeviceName == "ady-al00" then
      PerfGearInst:AddBlackVarListAllLevel("MSAANumSample", "1", EBlackVarPriority.EBLACK_HIGHEST, {})
      logerror("[oricai] mate xt force msaa 1")
    end
    if APMLevel == 0 then
      PerfGearInst:AddBlackVarListSubLevel("FPS", {
        [EPerfGearLevel.EQuality_VeryLow] = "25",
        [EPerfGearLevel.EQuality_Low] = "25"
      }, EBlackVarPriority.EBLACK_HIGHEST, {
        "Default",
        "LobbyDisplay",
        "Lobby",
        "SafeHouse",
        "Settlement"
      })
    end
  end
  if (PLATFORM_ANDROID or PLATFORM_OPENHARMONY) and APMLevel <= 3 then
    PerfGearInst:AddBlackVarListAllLevel("AutoPowerOpt", "0", EBlackVarPriority.EBLACK_HIGHEST, {})
  end
  if IsMobile() then
    local OverrideFpsSetting = {}
    local CanOverride = true
    if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
      if AndroidMPNotOverrideList[UnSpaceLowGpuBrandName] ~= nil then
        CanOverride = false
      end
    elseif IOSMPNotOverrideList[LowDeviceName] ~= nil then
      CanOverride = false
    end
    if CanOverride then
      if PLATFORM_IOS then
        if MP_FPS_OVERRIDE_SETTING_IOS[APMLevel] ~= nil then
          OverrideFpsSetting = MP_FPS_OVERRIDE_SETTING_IOS[APMLevel]
        end
      elseif MP_FPS_OVERRIDE_SETTING_ANDROID[APMLevel] ~= nil then
        OverrideFpsSetting = MP_FPS_OVERRIDE_SETTING_ANDROID[APMLevel]
      end
      if next(OverrideFpsSetting) ~= nil then
        PerfGearInst:SetMPOverrideSetting(OverrideFpsSetting)
      end
    end
  end
  Facade.LevelLoadManager:InitSubStageStrategy()
  if PlatformName == "IOS" then
    for _, BlackModel in ipairs(IOS_BLACK_VAR_LIST) do
      LowBlackModelStr = string.lower(BlackModel)
      if LowDeviceName:find(LowBlackModelStr, 1, true) ~= nil then
        PerfGearInst:AddBlackVarListAllLevel("ResolutionScale", "1080", EBlackVarPriority.EBLACK_HIGHEST, {})
        break
      end
    end
  end
  PerfGearInst:Apply(false, false, false)
  return APMLevel
end

-- Original source @ApmUtil.lua, lines 442-516.
-- First live path: PRIMARY._G[string:ApmUtil][string:DoesDeviceNeedToUpgrade]
ApmUtil.ApmUtil_DoesDeviceNeedToUpgrade = function()
  local PerfGearInst = UPerfGearFuncLib.GetPerfGearInst()
  local LowGpuBrandName = string.lower(PerfGearInst:GetGPUBrand())
  local UnSpaceLowGpuBrandName = string.gsub(LowGpuBrandName, "%s+", "")
  local DeviceModelName = string.lower(PerfGearInst:GetDeviceName())
  local BlackDevicemodels = {"v1963a", "v2055a"}
  for _, BlackDevicemodel in ipairs(BlackDevicemodels) do
    if DeviceModelName == BlackDevicemodel then
      return false
    end
  end
  if UnSpaceLowGpuBrandName == "adreno(tm)650" or UnSpaceLowGpuBrandName == "adreno(tm)620" or UnSpaceLowGpuBrandName == "adreno(tm)630" then
    local gpu_driver_version = PerfGearInst:GetDriverVersion()
    local version_str_list = {}
    for match in string.gmatch(gpu_driver_version, "([^%.]+)") do
      table.insert(version_str_list, match)
    end
    if version_str_list[2] ~= nil then
      minor_version = tonumber(version_str_list[2])
      if minor_version < 528 then
        return true
      end
    end
  end
  if UnSpaceLowGpuBrandName == "adreno(tm)810" then
    local gpu_driver_version = PerfGearInst:GetDriverVersion()
    local version_str_list = {}
    for match in string.gmatch(gpu_driver_version, "([^%.]+)") do
      table.insert(version_str_list, match)
    end
    if version_str_list[2] ~= nil then
      minor_version = tonumber(version_str_list[2])
      if minor_version <= 784 then
        return true
      end
    end
  end
  if (DeviceModelName == "pjz110" or DeviceModelName == "pkx110") and UnSpaceLowGpuBrandName == "adreno(tm)830" then
    local gpu_driver_version = PerfGearInst:GetDriverVersion()
    local version_str_list = {}
    for match in string.gmatch(gpu_driver_version, "([^%.]+)") do
      table.insert(version_str_list, match)
    end
    if version_str_list[2] ~= nil then
      minor_version = tonumber(version_str_list[2])
      if minor_version <= 800 and version_str_list[3] ~= nil then
        patch_version = tonumber(version_str_list[3])
        if patch_version <= 55 then
          return true
        end
      end
    end
  end
  if UnSpaceLowGpuBrandName == "powervrroguege8320" or UnSpaceLowGpuBrandName == "powervrroguege8322" or UnSpaceLowGpuBrandName == "powervrroguege8300" then
    local gl_version = PerfGearInst:GetGLVersion()
    local major_version, minor_version = string.match(gl_version, "build (%d+)%.(%d+)")
    if minor_version ~= nil and tonumber(minor_version) <= 9 then
      return true
    end
  end
  return false
end

-- Original source @ApmUtil.lua, lines 521-558.
-- First live path: PRIMARY._G[string:ApmUtil][string:DoesDeviceNeedToReboot]
ApmUtil.ApmUtil_DoesDeviceNeedToReboot = function()
  if PLATFORM_ANDROID or PLATFORM_OPENHARMONY then
    local PerfGearInst = UPerfGearFuncLib.GetPerfGearInst()
    local RHI = PerfGearInst:GetRHIInfo()
    logwarning("[cobyli] android called DoesDeviceNeedToReboot RHI=", RHI)
    if RHI ~= 1 then
      return false
    end
    local LowDeviceName = string.lower(PerfGearInst:GetDeviceName())
    local UnSpaceLowDeviceName = string.gsub(LowDeviceName, "%s+", "")
    for _, DeviceModel in ipairs(need_reboot_devicemodel_name) do
      if UnSpaceLowDeviceName:find(DeviceModel, 1, true) ~= nil then
        local APMLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
        logwarning("[cobyli] android matched reboot device model :", UnSpaceLowDeviceName, " with: ", DeviceModel, "APMLevel: ", APMLevel)
        if 3 <= APMLevel and APMLevel <= 5 then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ForceAndroidPlatform 2", nil)
          logwarning("[cobyli] android set RHI to Vulkan for device APMLevel :", APMLevel)
          return true
        end
      end
    end
  end
  return false
end

-- Original source @ApmUtil.lua, lines 560-649.
-- First live path: PRIMARY._G[string:ApmUtil][string:IsDeviceCanLogin]
ApmUtil.ApmUtil_IsDeviceCanLogin = function()
  local APMLevel = UDFMGameGPM.GetDeviceLevelByQcc("level6")
  local PerfGearInst = UPerfGearFuncLib.GetPerfGearInst()
  local deviceCheck = PerfGearInst:GetIsDeviceCheck()
  if not bEnableDeviceCheck or not deviceCheck then
    return true
  end
  if IsMobile() then
    UDFMGameGPM.Get(GetWorld())
    local platform_index = 0
    if PLATFORM_ANDROID then
      platform_index = 1
    elseif PLATFORM_OPENHARMONY then
      platform_index = 2
    end
    local LowDeviceName = string.lower(PerfGearInst:GetDeviceName())
    local LowGpuBrandName = string.lower(PerfGearInst:GetGPUBrand())
    local UnSpaceLowDeviceName = string.gsub(LowDeviceName, "%s+", "")
    local UnSpaceLowGpuBrandName = string.gsub(LowGpuBrandName, "%s+", "")
    local IsBlackLevel = false
    for _, Level in ipairs(black_level[platform_index]) do
      if APMLevel == Level then
        IsBlackLevel = true
        break
      end
    end
    local IsBlackGPU = false
    for _, GPU in ipairs(black_gpu[platform_index]) do
      if UnSpaceLowGpuBrandName:find(GPU, 1, true) ~= nil then
        IsBlackGPU = true
        break
      end
    end
    if IsBlackGPU and (UnSpaceLowDeviceName == "v2219a" or UnSpaceLowDeviceName == "v2278a" or UnSpaceLowDeviceName == "brc-an00") then
      IsBlackGPU = false
    end
    local IsBlackDeviceModel = false
    for _, DeviceName in ipairs(black_devicemodel_name[platform_index]) do
      if UnSpaceLowDeviceName == DeviceName then
        IsBlackDeviceModel = true
        break
      end
    end
    local OSMainVersion = PerfGearInst:GetOSMajorVersion()
    local TotalMemory = PerfGearInst:GetMemoryTotal()
    local IsBlackMemoryLimit = false
    for _, MemoryLimit in ipairs(black_memory_limit[platform_index]) do
      if MemoryLimit > TotalMemory then
        IsBlackMemoryLimit = true
        break
      end
    end
    local IsBlackOSMajorVersionLimit = false
    for _, OsVersionLimit in ipairs(black_os_version_limit[platform_index]) do
      if OsVersionLimit > OSMainVersion then
        IsBlackOSMajorVersionLimit = true
        break
      end
    end
    logwarning("[oricai] is black gpu", IsBlackGPU, "is black devicemodel", IsBlackDeviceModel, "is black level", IsBlackLevel, "is black memory limit", IsBlackMemoryLimit, "is black os versoin limit", IsBlackOSMajorVersionLimit)
    if IsBlackGPU or IsBlackDeviceModel or IsBlackLevel or IsBlackMemoryLimit or IsBlackOSMajorVersionLimit then
      return false
    else
      return true
    end
  else
    return true
  end
end

-- Original source @ApmUtil.lua, lines 653-661.
-- First live path: PRIMARY._G[string:ApmUtil][string:IsNeedReleaseAfterMountedPak]
ApmUtil.ApmUtil_IsNeedReleaseAfterMountedPak = function()
  logerror("[ApmUtil] IsNeedReleaseAfterMountedPak ")
  if IsMobile() then
    logerror("[ApmUtil] IsNeedReleaseAfterMountedPak  all release, all region, android and openharmony")
    return true
  end
  return false
end

-- Original source @ApmUtil.lua, lines 665-682.
-- First live path: PRIMARY._G[string:ApmUtil][string:CheckOSVersion]
ApmUtil.ApmUtil_CheckOSVersion = function()
  if IsMobile() then
    if PLATFORM_IOS then
      local PerfGearInst = UPerfGearFuncLib.GetPerfGearInst()
      local OSMainVersion = PerfGearInst:GetOSMajorVersion()
      logwarning("[bryanyang] ios version OSMainVersion<14.0:", OSMainVersion, OSMainVersion < 14.0)
      if OSMainVersion < 14.0 then
        return false
      else
        return true
      end
    else
      return true
    end
  else
    return true
  end
end

return ApmUtil
