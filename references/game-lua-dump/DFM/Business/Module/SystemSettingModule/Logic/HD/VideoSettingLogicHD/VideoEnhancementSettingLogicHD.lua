-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD
-- Debug sources: @VideoEnhancementSettingLogicHD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoSettingLogicHD = {}

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 105-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandSuperResolutionSetting].<upvalue:_FFXFSR3Library>
VideoSettingLogicHD.RecommandSuperResolutionSetting = function()
  if not UFFXFSR3Library then
    UFFXFSR3Library = import("FFXFSR3Library")
  end
  return UFFXFSR3Library
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 112-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandSuperResolutionSetting].<upvalue:_FSR2TemporalUpscalingLibrary>
VideoSettingLogicHD.RecommandSuperResolutionSetting__L112_117 = function()
  if not FSR2TemporalUpscalingLibrary then
    FSR2TemporalUpscalingLibrary = import("FSR2TemporalUpscalingLibrary")
  end
  return FSR2TemporalUpscalingLibrary
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandSuperResolutionSetting].<upvalue:_XeSSLibrary>
VideoSettingLogicHD.RecommandSuperResolutionSetting__L119_124 = function()
  if not UXeSSLibrary then
    UXeSSLibrary = import("XeSS2BlueprintLibrary")
  end
  return UXeSSLibrary
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetTSRQuality]
VideoSettingLogicHD.SetTSRQuality = function(quality)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetParamGroupQuality("TSRQuality", quality)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 136-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetDLSSQuality]
VideoSettingLogicHD.SetDLSSQuality = function(quality)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetParamGroupQuality("DLSSQuality", quality)
  if quality == 0 then
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 148-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetFSR2Quality]
VideoSettingLogicHD.SetFSR2Quality = function(quality)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetParamGroupQuality("FSR2Quality", quality)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 156-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetFSR3Quality]
VideoSettingLogicHD.SetFSR3Quality = function(quality)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  UAdvancedVideoSetting:SetParamGroupQuality("FSR3Quality", quality)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 164-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetXeSSQuality]
VideoSettingLogicHD.SetXeSSQuality = function(quality)
  if isinvalid(UAdvancedVideoSetting) then
    log("Error : UAdvancedVideoSetting is not valid")
    return
  end
  local level = tonumber(UAdvancedVideoSetting:GetParamQualityValue("XeSS.Quality", quality))
  if level then
    _XeSSLibrary().SetXeSSQualityMode(level)
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 181-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetSuperResolutionQualityDLSS]
VideoSettingLogicHD.SetSuperResolutionQualityDLSS = function(method, quality)
  if method == DFHD_SUPERRES_VALUE.DLSS then
    VideoSettingLogicHD.SetDLSSQuality(quality)
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 188-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetSuperResolutionQualityTSR]
VideoSettingLogicHD.SetSuperResolutionQualityTSR = function(method, quality)
  if method == DFHD_SUPERRES_VALUE.TSR then
    VideoSettingLogicHD.SetTSRQuality(quality)
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 194-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetSuperResolutionQualityFSR2]
VideoSettingLogicHD.SetSuperResolutionQualityFSR2 = function(method, quality)
  if method == DFHD_SUPERRES_VALUE.FSR2 then
    VideoSettingLogicHD.SetFSR2Quality(quality)
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 200-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetSuperResolutionQualityFSR3]
VideoSettingLogicHD.SetSuperResolutionQualityFSR3 = function(method, quality)
  if method == DFHD_SUPERRES_VALUE.FSR3 then
    VideoSettingLogicHD.SetFSR3Quality(quality)
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 206-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetSuperResolutionQualityXESS]
VideoSettingLogicHD.SetSuperResolutionQualityXESS = function(method, quality)
  if method == DFHD_SUPERRES_VALUE.XESS then
    VideoSettingLogicHD.SetXeSSQuality(quality)
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 212-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegSuperResolutionQualityDLSSBatch>.<upvalue:_SuperResolutionQualityDLSSApplyFunc>
VideoSettingLogicHD.Register2 = function(settingObj, key, value)
  local method = settingObj.SuperResolutionMethod
  local quality = value
  VideoSettingLogicHD.SetSuperResolutionQualityDLSS(method, quality)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 224-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:VerifySettings2].<upvalue:_IsTSRSupported>
VideoSettingLogicHD.VerifySettings2 = function()
  return UGPGlobalUtil.IsTSRSupported()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 228-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegSuperResolutionQualityTSRBatch>.<upvalue:_SuperResolutionQualityTSRApplyFunc>
VideoSettingLogicHD.Register2__L228_232 = function(settingObj, key, value)
  local method = settingObj.SuperResolutionMethod
  local quality = value
  VideoSettingLogicHD.SetSuperResolutionQualityTSR(method, quality)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 234-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_SuperResolutionQualityFSR2ApplyFunc]
VideoSettingLogicHD.SuperResolutionQualityFSR2ApplyFunc = function(settingObj, key, value)
  local method = settingObj.SuperResolutionMethod
  local quality = value
  VideoSettingLogicHD.SetSuperResolutionQualityFSR2(method, quality)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 240-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_SuperResolutionQualityFSR3ApplyFunc]
VideoSettingLogicHD.SuperResolutionQualityFSR3ApplyFunc = function(settingObj, key, value)
  local method = settingObj.SuperResolutionMethod
  local quality = value
  VideoSettingLogicHD.SetSuperResolutionQualityFSR3(method, quality)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 246-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegSuperResolutionQualityXESSBatch>.<upvalue:_SuperResolutionQualityXESSApplyFunc>
VideoSettingLogicHD.Register2__L246_250 = function(settingObj, key, value)
  local method = settingObj.SuperResolutionMethod
  local quality = value
  VideoSettingLogicHD.SetSuperResolutionQualityXESS(method, quality)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 252-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_SuperResolutionMethodApplyFunc].<upvalue:EnableTSR>
VideoSettingLogicHD.SuperResolutionMethodApplyFunc = function()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("r.AntiAliasingMethod %d", UE_AAM_VALUE.TemporalSuperResolution))
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS.Enabled 0")
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 264-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_SuperResolutionMethodApplyFunc].<upvalue:EnableDLSS>
VideoSettingLogicHD.SuperResolutionMethodApplyFunc__L264_274 = function()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("r.AntiAliasingMethod %d", UE_AAM_VALUE.TemporalAA))
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 1")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS.Enabled 0")
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 276-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:EnableFSR2]
VideoSettingLogicHD.EnableFSR2 = function()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("r.AntiAliasingMethod %d", UE_AAM_VALUE.TemporalAA))
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.Enabled 1")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.CreateReactiveMask 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.SeparateTranslucency 0")
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 291-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:EnableFSR3]
VideoSettingLogicHD.EnableFSR3 = function()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("r.AntiAliasingMethod %d", UE_AAM_VALUE.TemporalAA))
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.Enabled 1")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.CreateReactiveMask 2")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.AutoExposure 1")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.SeparateTranslucency 0")
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 307-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_SuperResolutionMethodApplyFunc].<upvalue:EnableXeSS>
VideoSettingLogicHD.SuperResolutionMethodApplyFunc__L307_317 = function()
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), string.format("r.AntiAliasingMethod %d", UE_AAM_VALUE.TemporalAA))
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.Enabled 0")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enabled 1")
  UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS.Enabled 0")
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 319-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_SuperResolutionMethodApplyFunc]
VideoSettingLogicHD.SuperResolutionMethodApplyFunc__L319_440 = function(settingObj, key, value)
  local method = value
  if method == DFHD_SUPERRES_VALUE.None then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.GlobalSuperResolutionMethod 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.Enabled 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.Enabled 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enabled 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS.Enabled 0")
    VideoSettingLogicHD._RenderScaleApplyFunc(settingObj, "RenderScale", CommonSettingLogicHD.GetDataByID("RenderScale"))
    VideoSettingLogicHD._AntiAliasingMethodApplyFunc(settingObj, "AntiAliasingMethod", CommonSettingLogicHD.GetDataByID("AntiAliasingMethod"))
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.GlobalSuperResolutionMethod 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.ScreenPercentage 100")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.PostProcessAAQuality 4")
    local FSR2Enabled = UKismetSystemLibrary.GetConsoleVariableIntValue("r.FidelityFX.FSR2.Enabled") ~= 0
    local DLSSEnabled = UKismetSystemLibrary.GetConsoleVariableIntValue("r.NGX.DLSS.Enable") ~= 0
    local XeSSEnabled = UKismetSystemLibrary.GetConsoleVariableIntValue("r.XeSS2.Enable") ~= 0
    local FSR3Enabled = false
    if method == DFHD_SUPERRES_VALUE.DLSS then
      if FSR2Enabled or XeSSEnabled or FSR3Enabled then
        if FSR2Enabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.Enabled 0")
        elseif FSR3Enabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.Enabled 0")
        elseif XeSSEnabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enable 0")
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS.Enabled 0")
        end
        Timer.DelayCall(0, function()
          EnableDLSS()
          VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
        end)
      else
        EnableDLSS()
        VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
      end
    elseif method == DFHD_SUPERRES_VALUE.TSR then
      EnableTSR()
      VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
    elseif method == DFHD_SUPERRES_VALUE.FSR2 then
      if DLSSEnabled or XeSSEnabled then
        if DLSSEnabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
        elseif XeSSEnabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enable 0")
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS.Enabled 0")
        end
        Timer.DelayCall(0, function()
          VideoSettingLogicHD.EnableFSR2()
          VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
        end)
      else
        VideoSettingLogicHD.EnableFSR2()
        VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
      end
    elseif method == DFHD_SUPERRES_VALUE.FSR3 then
      if DLSSEnabled or XeSSEnabled then
        if DLSSEnabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
        elseif XeSSEnabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeSS2.Enable 0")
        end
        Timer.DelayCall(0, function()
          VideoSettingLogicHD.EnableFSR3()
          VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
        end)
      else
        VideoSettingLogicHD.EnableFSR3()
        VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
      end
    elseif method == DFHD_SUPERRES_VALUE.XESS then
      if DLSSEnabled or FSR2Enabled then
        if DLSSEnabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.NGX.DLSS.Enable 0")
        elseif FSR2Enabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR2.Enabled 0")
        elseif FSR3Enabled then
          UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FSR3.Enabled 0")
        end
        Timer.DelayCall(0, function()
          EnableXeSS()
          VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
        end)
      else
        EnableXeSS()
        VideoSettingLogicHD.ApplySuperResolutionQualities(method, quality)
      end
    end
  end
  VideoSettingLogicHD.ApplyFrameGeneration()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 443-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:OnOrthoProjectionStateChanged]
VideoSettingLogicHD.OnOrthoProjectionStateChanged = function(bOrtho)
  if bOrtho then
    VideoSettingLogicHD._SuperResolutionMethodApplyFunc(_videoSetting, "SuperResolutionMethod", DFHD_SUPERRES_VALUE.None)
  else
    VideoSettingLogicHD._SuperResolutionMethodApplyFunc(_videoSetting, "SuperResolutionMethod", CommonSettingLogicHD.GetDataByID("SuperResolutionMethod"))
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 459-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ApplySuperResolutionQualities]
VideoSettingLogicHD.ApplySuperResolutionQualities = function(method, quality)
  local quality = 0
  if method == DFHD_SUPERRES_VALUE.DLSS then
    quality = _videoSetting.SuperResolutionQualityDLSS
    VideoSettingLogicHD.SetSuperResolutionQualityDLSS(method, quality)
  elseif method == DFHD_SUPERRES_VALUE.TSR then
    quality = _videoSetting.SuperResolutionQualityTSR
    VideoSettingLogicHD.SetSuperResolutionQualityTSR(method, quality)
  elseif method == DFHD_SUPERRES_VALUE.FSR2 then
    quality = _videoSetting.SuperResolutionQualityFSR2
    VideoSettingLogicHD.SetSuperResolutionQualityFSR2(method, quality)
  elseif method == DFHD_SUPERRES_VALUE.FSR3 then
    quality = _videoSetting.SuperResolutionQualityFSR3
    VideoSettingLogicHD.SetSuperResolutionQualityFSR3(method, quality)
  elseif method == DFHD_SUPERRES_VALUE.XESS then
    quality = _videoSetting.SuperResolutionQualityXESS
    VideoSettingLogicHD.SetSuperResolutionQualityXESS(method, quality)
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 484-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetSuperResolutionMethodByIndex].<upvalue:TryInitSuperResolutionTable>
VideoSettingLogicHD.GetSuperResolutionMethodByIndex = function()
  if SUPERRES_METHOD_INDICES == nil and SUPERRES_INDEX_METHOD == nil then
    SUPERRES_METHOD_INDICES = {}
    SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.None] = 0
    SUPERRES_INDEX_METHOD = {}
    SUPERRES_INDEX_METHOD[0] = DFHD_SUPERRES_VALUE.None
    local index = 1
    if _IsTSRSupported() then
      SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.TSR] = index
      SUPERRES_INDEX_METHOD[index] = DFHD_SUPERRES_VALUE.TSR
      index = index + 1
    else
      SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.TSR] = 0
    end
    if _FSR2TemporalUpscalingLibrary().IsFSR2Supported() then
      SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.FSR2] = index
      SUPERRES_INDEX_METHOD[index] = DFHD_SUPERRES_VALUE.FSR2
      index = index + 1
    else
      SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.FSR2] = 0
    end
    if PLATFORM_WINDOWS == 1 then
      if _FFXFSR3Library().IsFSR3Supported() then
        SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.FSR3] = index
        SUPERRES_INDEX_METHOD[index] = DFHD_SUPERRES_VALUE.FSR3
        index = index + 1
      else
        SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.FSR3] = 0
      end
      if _UDLssLibrary().IsDLSSSupported() then
        SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.DLSS] = index
        SUPERRES_INDEX_METHOD[index] = DFHD_SUPERRES_VALUE.DLSS
        index = index + 1
      else
        SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.DLSS] = 0
      end
      if _XeSSLibrary().IsXeSSSupported() then
        SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.XESS] = index
        SUPERRES_INDEX_METHOD[index] = DFHD_SUPERRES_VALUE.XESS
        index = index + 1
      else
        SUPERRES_METHOD_INDICES[DFHD_SUPERRES_VALUE.XESS] = 0
      end
    end
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 544-547.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetSuperResolutionMethodByIndex]
VideoSettingLogicHD.GetSuperResolutionMethodByIndex__L544_547 = function(Index)
  TryInitSuperResolutionTable()
  return SUPERRES_INDEX_METHOD[Index]
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 549-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetSuperResolutionMethodIndex]
VideoSettingLogicHD.GetSuperResolutionMethodIndex = function(method)
  TryInitSuperResolutionTable()
  return SUPERRES_METHOD_INDICES[method]
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 554-590.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetSuperResolutionMethodOptions]
VideoSettingLogicHD.GetSuperResolutionMethodOptions = function()
  local rawOptions = CommonSettingLogicHD.GetDropDownOptionsByID("SuperResolutionMethod")
  local staticOptionNum = 4
  local options = {}
  for i = 1, staticOptionNum do
    if i == DFHD_SUPERRES_VALUE.TSR + 1 then
      if _IsTSRSupported() then
        table.insert(options, rawOptions[i])
      end
    elseif i == DFHD_SUPERRES_VALUE.FSR2 + 1 then
      if _FSR2TemporalUpscalingLibrary().IsFSR2Supported() then
        table.insert(options, rawOptions[i])
      end
    elseif i == DFHD_SUPERRES_VALUE.FSR3 + 1 then
      if _FFXFSR3Library().IsFSR3Supported() then
        table.insert(options, rawOptions[i])
      end
    else
      table.insert(options, rawOptions[i])
    end
  end
  if PLATFORM_WINDOWS == 1 then
    if _UDLssLibrary().IsDLSSSupported() then
      table.insert(options, rawOptions[DFHD_SUPERRES_VALUE.DLSS + 1])
    end
    if _XeSSLibrary().IsXeSSSupported() then
      table.insert(options, rawOptions[DFHD_SUPERRES_VALUE.XESS + 1])
    end
  end
  return options
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 592-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegSuperResolutionMethodBatch>
VideoSettingLogicHD.Register2__L592_597 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegPassThroughSetMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _SuperResolutionMethodApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 599-604.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegSuperResolutionQualityDLSSBatch>
VideoSettingLogicHD.Register2__L599_604 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegPassThroughSetMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _SuperResolutionQualityDLSSApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 613-618.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegSuperResolutionQualityTSRBatch>
VideoSettingLogicHD.Register2__L613_618 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegPassThroughSetMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _SuperResolutionQualityTSRApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 620-625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_RegSuperResolutionQualityFSR2Batch]
VideoSettingLogicHD.RegSuperResolutionQualityFSR2Batch = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegPassThroughSetMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, VideoSettingLogicHD._SuperResolutionQualityFSR2ApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 627-632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_RegSuperResolutionQualityFSR3Batch]
VideoSettingLogicHD.RegSuperResolutionQualityFSR3Batch = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegPassThroughSetMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, VideoSettingLogicHD._SuperResolutionQualityFSR3ApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 634-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegSuperResolutionQualityXESSBatch>
VideoSettingLogicHD.Register2__L634_639 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughGetMapping(id, key)
  SettingRegLogicHD.RegPassThroughSetMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _SuperResolutionQualityXESSApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 643-646.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:VerifySettings2].<upvalue:IsReflexSupported>
VideoSettingLogicHD.VerifySettings2__L643_646 = function()
  return UHardwareParamHelper.HasNVIDIADevice()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 652-658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetNVIDIAReflex]
VideoSettingLogicHD.SetNVIDIAReflex = function(isOpen)
  if isOpen then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.Streamline.Reflex.Enable 1")
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.Streamline.Reflex.Enable 0")
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 664-666.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegNVIDIAReflexBatch>.<upvalue:_NVIDIAReflexApplyFunc>
VideoSettingLogicHD.Register2__L664_666 = function(settingObj, key, value)
  VideoSettingLogicHD.SetNVIDIAReflex(value)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 668-671.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegNVIDIAReflexBatch>
VideoSettingLogicHD.Register2__L668_671 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _NVIDIAReflexGetter, _NVIDIAReflexSetter, _NVIDIAReflexApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 674-685.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegNVIDIAReflexModeBatch>.<upvalue:_NVIDIAReflexModeApplyFunc>
VideoSettingLogicHD.Register2__L674_685 = function(settingObj, key, value)
  if value == 0 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.Streamline.Reflex.Enable 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.Streamline.Reflex.Mode 0")
  elseif value == 1 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.Streamline.Reflex.Enable 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.Streamline.Reflex.Mode 1")
  elseif value == 2 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.Streamline.Reflex.Enable 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "t.Streamline.Reflex.Mode 2")
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 687-691.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegNVIDIAReflexModeBatch>
VideoSettingLogicHD.Register2__L687_691 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _NVIDIAReflexModeApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 713-723.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:UpdateExtraFrameGenerationConditions]
VideoSettingLogicHD.UpdateExtraFrameGenerationConditions = function()
  if CommonSettingLogicHD.GetDataByID("FSR3FrameGeneration") then
    local superResMethod = CommonSettingLogicHD.GetDataByID("SuperResolutionMethod")
    if superResMethod == DFHD_SUPERRES_VALUE.FSR3 then
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FI.EnabledWithOtherUpscale 0")
    else
      UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FI.EnabledWithOtherUpscale 1")
    end
  end
  VideoSettingLogicHD.RefreshSyncAndFPS(false)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 725-737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:SetFSRFrameGenerationOverrideSwapChain]
VideoSettingLogicHD.SetFSRFrameGenerationOverrideSwapChain = function(enable)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 739-794.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:ApplyFrameGeneration]
VideoSettingLogicHD.ApplyFrameGeneration = function()
  local gType = EFrameGenerationType.None
  local superResMethod = CommonSettingLogicHD.GetDataByID("SuperResolutionMethod")
  if superResMethod == DFHD_SUPERRES_VALUE.DLSS and CommonSettingLogicHD.GetDataByID("DLSSFrameGeneration") then
    gType = EFrameGenerationType.DLSS
  elseif superResMethod == DFHD_SUPERRES_VALUE.FSR3 and CommonSettingLogicHD.GetDataByID("FSR3FrameGeneration") then
    gType = EFrameGenerationType.FSR3
  elseif CommonSettingLogicHD.GetDataByID("XESSFrameGeneration") then
    gType = EFrameGenerationType.XESS
  end
  if gType == EFrameGenerationType.None then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Streamline.DLSSG.Enable 0")
    UMetaperfUploader.SetDLSSGOpen(false)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FI.Enabled 0")
    VideoSettingLogicHD.SetFSRFrameGenerationOverrideSwapChain(false)
    UMetaperfUploader.SetFFXFIOpen(false)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeFG.Enabled 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.EnableLatencyMarkers 0")
  elseif gType == EFrameGenerationType.DLSS then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Streamline.DLSSG.Enable 1")
    UMetaperfUploader.SetDLSSGOpen(true)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FI.Enabled 0")
    VideoSettingLogicHD.SetFSRFrameGenerationOverrideSwapChain(false)
    UMetaperfUploader.SetFFXFIOpen(false)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeFG.Enabled 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.EnableLatencyMarkers 1")
  elseif gType == EFrameGenerationType.XESS then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Streamline.DLSSG.Enable 0")
    UMetaperfUploader.SetDLSSGOpen(false)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FI.Enabled 0")
    VideoSettingLogicHD.SetFSRFrameGenerationOverrideSwapChain(false)
    UMetaperfUploader.SetFFXFIOpen(false)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeFG.Enabled 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.EnableLatencyMarkers 1")
  elseif gType == EFrameGenerationType.FSR3 then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.Streamline.DLSSG.Enable 0")
    UMetaperfUploader.SetDLSSGOpen(false)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.FidelityFX.FI.Enabled 1")
    VideoSettingLogicHD.SetFSRFrameGenerationOverrideSwapChain(true)
    UMetaperfUploader.SetFFXFIOpen(true)
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeFG.Enabled 0")
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.EnableLatencyMarkers 0")
  end
  VideoSettingLogicHD.UpdateExtraFrameGenerationConditions()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 797-818.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:AnyFrameGenerationEnabled]
VideoSettingLogicHD.AnyFrameGenerationEnabled = function()
  local superResMethod = CommonSettingLogicHD.GetDataByID("SuperResolutionMethod")
  if superResMethod == DFHD_SUPERRES_VALUE.DLSS and CommonSettingLogicHD.GetDataByID("DLSSFrameGeneration") and UKismetSystemLibrary.GetConsoleVariableBoolValue("r.Streamline.OverrideSwapChain") then
    return true
  end
  if superResMethod == DFHD_SUPERRES_VALUE.FSR3 and CommonSettingLogicHD.GetDataByID("XESSFrameGeneration") and UKismetSystemLibrary.GetConsoleVariableBoolValue("r.XeFG.OverrideSwapChain") then
    return true
  end
  if CommonSettingLogicHD.GetDataByID("FSR3FrameGeneration") and UKismetSystemLibrary.GetConsoleVariableBoolValue("r.FidelityFX.FI.OverrideSwapChainDX12") then
    return true
  end
  return false
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 820-828.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:VerifySettings2].<upvalue:IsDLSSFrameGenerationSupported>
VideoSettingLogicHD.VerifySettings2__L820_828 = function()
  if PLATFORM_WINDOWS == 1 then
    return UStreamlineLibraryDLSSG.IsDLSSGSupported() and IsReflexSupported()
  else
    return false
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 830-832.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegDLSSFrameGenerationBatch>.<upvalue:_DLSSFrameGenerationGetter>
VideoSettingLogicHD.Register2__L830_832 = function(settingObj, key, _)
  return settingObj[key]
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 834-836.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegDLSSFrameGenerationBatch>.<upvalue:_DLSSFrameGenerationSetter>
VideoSettingLogicHD.Register2__L834_836 = function(settingObj, key, value)
  settingObj[key] = value
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 850-860.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegDLSSFrameGenerationBatch>
VideoSettingLogicHD.Register2__L850_860 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegMapping(id, settingObj, key, _DLSSFrameGenerationGetter, _DLSSFrameGenerationSetter, _DLSSFrameGenerationApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 865-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetMaxDLSSFrameGenerationRangeIndex]
VideoSettingLogicHD.GetMaxDLSSFrameGenerationRangeIndex = function()
  if _MaxDLSSFrameGenerationRangeIndex then
    return _MaxDLSSFrameGenerationRangeIndex
  end
  local EStreamlineDLSSGMode = import("EStreamlineDLSSGMode")
  local modes = UStreamlineLibraryDLSSG.GetSupportedDLSSGModes()
  local maxIndex = 1
  for _, mode in pairs(modes) do
    if mode == EStreamlineDLSSGMode.On3X then
      maxIndex = 2
    elseif mode == EStreamlineDLSSGMode.On4X then
      maxIndex = 3
    end
  end
  _MaxDLSSFrameGenerationRangeIndex = maxIndex
  return maxIndex
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 884-900.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetDLSSFrameGenerationRangeOptions]
VideoSettingLogicHD.GetDLSSFrameGenerationRangeOptions = function()
  if _DLSSFrameGenerationRangeOptions then
    return _DLSSFrameGenerationRangeOptions
  end
  local rawOptions = CommonSettingLogicHD.GetDropDownOptionsByID("DLSSFrameGenerationRange")
  local optionsToAdd = VideoSettingLogicHD.GetMaxDLSSFrameGenerationRangeIndex()
  local options = {}
  for i = 1, optionsToAdd do
    table.insert(options, rawOptions[i])
  end
  _DLSSFrameGenerationRangeOptions = options
  return options
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 902-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegDLSSFrameGenerationRangeBatch>.<upvalue:_DLSSFrameGenerationRangeApplyFunc>
VideoSettingLogicHD.Register2__L902_904 = function(settingObj, key, value)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 906-908.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegDLSSFrameGenerationRangeBatch>
VideoSettingLogicHD.Register2__L906_908 = function(id, key)
  SettingRegLogicHD.RegPassThroughMappingWithFunc(id, key, _DLSSFrameGenerationRangeApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 912-914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:IsFSR3FrameGenerationSupported]
VideoSettingLogicHD.IsFSR3FrameGenerationSupported = function()
  return UPerfGearPipeline.GetRHIType() == ERHIType.D3D12
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 920-924.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2].<upvalue:_RegFSR3FrameGenerationBatch>
VideoSettingLogicHD.Register2__L920_924 = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, _FSR3FrameGenerationApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 927-929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_XESSFrameGenerationApplyFunc]
VideoSettingLogicHD.XESSFrameGenerationApplyFunc = function(settingObj, key, value)
  VideoSettingLogicHD.ApplyFrameGeneration()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 931-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_RegXESSFrameGenerationBatch]
VideoSettingLogicHD.RegXESSFrameGenerationBatch = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, VideoSettingLogicHD._XESSFrameGenerationApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 939-945.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_XELLApplyFunc]
VideoSettingLogicHD.XELLApplyFunc = function(settingObj, key, value)
  if value then
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeLL.Enabled 1")
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(GetGameInstance(), "r.XeLL.Enabled 0")
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 947-951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_RegXELLBatch]
VideoSettingLogicHD.RegXELLBatch = function(id, key)
  local settingObj = _videoSetting
  SettingRegLogicHD.RegPassThroughMapping(id, key)
  SettingRegLogicHD.RegApplyMapping(id, settingObj, key, VideoSettingLogicHD._XELLApplyFunc)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 953-976.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_IsXESSFGAdjustable]
VideoSettingLogicHD.IsXESSFGAdjustable = function()
  if IsConsole() then
    return false
  end
  if bXESSAdjustable ~= nil then
    return bXESSAdjustable
  end
  local UXeFGBlueprintLibrary = import("XeFGBlueprintLibrary")
  local bIsXeFGSupported = UXeFGBlueprintLibrary.IsXeFGSupported()
  local bEnoughVram = false
  local systemInfo = UVideoSettingHelper.GetSystemInfoHD()
  if systemInfo.GPUVendor == EGPUVendorHD.Intel then
    bEnoughVram = true
  else
    bEnoughVram = systemInfo.VRam >= 4
  end
  bXESSAdjustable = bIsXeFGSupported and bEnoughVram
  return bXESSAdjustable
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 978-989.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:_IsXELLAdjustable]
VideoSettingLogicHD.IsXELLAdjustable = function()
  if bXELLAdjustable ~= nil then
    return bXELLAdjustable
  end
  local EGPUVendorHD = import("EGPUVendorHD")
  local systemInfo = UVideoSettingHelper.GetSystemInfoHD()
  local bAdjustable = systemInfo.GPUVendor == EGPUVendorHD.Intel
  bXELLAdjustable = bAdjustable
  return bAdjustable
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 991-1139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Register2]
VideoSettingLogicHD.Register2__L991_1139 = function()
  _RegSuperResolutionMethodBatch("SuperResolutionMethod", "SuperResolutionMethod")
  _RegSuperResolutionQualityDLSSBatch("SuperResolutionQualityDLSS", "SuperResolutionQualityDLSS")
  _RegSuperResolutionQualityTSRBatch("SuperResolutionQualityTSR", "SuperResolutionQualityTSR")
  VideoSettingLogicHD._RegSuperResolutionQualityFSR2Batch("SuperResolutionQualityFSR2", "SuperResolutionQualityFSR2")
  VideoSettingLogicHD._RegSuperResolutionQualityFSR3Batch("SuperResolutionQualityFSR3", "SuperResolutionQualityFSR3")
  _RegSuperResolutionQualityXESSBatch("SuperResolutionQualityXESS", "SuperResolutionQualityXESS")
  _RegFSR3FrameGenerationBatch("FSR3FrameGeneration", "FSR3FrameGeneration")
  VideoSettingLogicHD._RegXESSFrameGenerationBatch("XESSFrameGeneration", "XESSFrameGeneration")
  VideoSettingLogicHD._RegXELLBatch("XELL", "XELL")
  _RegDLSSFrameGenerationBatch("DLSSFrameGeneration", "DLSSFrameGeneration")
  _RegDLSSFrameGenerationRangeBatch("DLSSFrameGenerationRange", "DLSSFrameGenerationRange")
  _RegNVIDIAReflexBatch("NVIDIAReflex", "NVIDIAReflex")
  _RegNVIDIAReflexModeBatch("NVIDIAReflexMode", "NVIDIAReflexMode")
  SettingRegLogicHD.RegPrerequisite("SuperResolutionQualityDLSS", "SuperResolutionMethod", function(value)
    return value == DFHD_SUPERRES_VALUE.DLSS
  end)
  SettingRegLogicHD.RegPrerequisite("SuperResolutionQualityTSR", "SuperResolutionMethod", function(value)
    return value == DFHD_SUPERRES_VALUE.TSR
  end)
  SettingRegLogicHD.RegPrerequisite("SuperResolutionQualityFSR2", "SuperResolutionMethod", function(value)
    return value == DFHD_SUPERRES_VALUE.FSR2
  end)
  SettingRegLogicHD.RegPrerequisite("SuperResolutionQualityFSR3", "SuperResolutionMethod", function(value)
    return value == DFHD_SUPERRES_VALUE.FSR3
  end)
  SettingRegLogicHD.RegPrerequisite("SuperResolutionQualityXESS", "SuperResolutionMethod", function(value)
    return value == DFHD_SUPERRES_VALUE.XESS
  end)
  SettingRegLogicHD.RegPrerequisite("FSR3FrameGeneration", nil, function(value)
    return VideoSettingLogicHD.IsFSR3FrameGenerationSupported()
  end)
  SettingRegLogicHD.RegPrerequisite("DLSSFrameGeneration", nil, function(value)
    return IsDLSSFrameGenerationSupported()
  end)
  SettingRegLogicHD.RegPrerequisite("DLSSFrameGeneration", "SuperResolutionMethod", function(value)
    return value == DFHD_SUPERRES_VALUE.DLSS
  end)
  SettingRegLogicHD.RegPrerequisite("NVIDIAReflexMode", "DLSSFrameGeneration", function(value)
    return IsReflexSupported() and not value
  end)
  SettingRegLogicHD.RegPrerequisite("XELL", "XESSFrameGeneration", function(value)
    return not value
  end)
  SettingRegLogicHD.RegPrerequisite("XESSFrameGeneration", nil, function()
    return VideoSettingLogicHD._IsXESSFGAdjustable()
  end)
  SettingRegLogicHD.RegPrerequisite("XELL", nil, function()
    return VideoSettingLogicHD._IsXELLAdjustable()
  end)
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1144-1145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:Uninit2]
VideoSettingLogicHD.Uninit2 = function()
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1147-1246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:VerifySettings2]
VideoSettingLogicHD.VerifySettings2__L1147_1246 = function()
  if CommonSettingLogicHD.GetDataByID("SuperResolutionMethod") == DFHD_SUPERRES_VALUE.TSR and not _IsTSRSupported() then
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionMethod", DFHD_SUPERRES_VALUE.None)
  end
  if CommonSettingLogicHD.GetDataByID("SuperResolutionMethod") == DFHD_SUPERRES_VALUE.DLSS and not _UDLssLibrary().IsDLSSSupported() then
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionMethod", DFHD_SUPERRES_VALUE.None)
  end
  if CommonSettingLogicHD.GetDataByID("SuperResolutionMethod") == DFHD_SUPERRES_VALUE.FSR2 and not _FSR2TemporalUpscalingLibrary().IsFSR2Supported() then
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionMethod", DFHD_SUPERRES_VALUE.None)
  end
  if CommonSettingLogicHD.GetDataByID("SuperResolutionMethod") == DFHD_SUPERRES_VALUE.FSR3 and not _FFXFSR3Library().IsFSR3Supported() then
    if _FSR2TemporalUpscalingLibrary().IsFSR2Supported() then
      CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionMethod", DFHD_SUPERRES_VALUE.FSR2)
    else
      CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionMethod", DFHD_SUPERRES_VALUE.None)
    end
  end
  if CommonSettingLogicHD.GetDataByID("SuperResolutionMethod") == DFHD_SUPERRES_VALUE.XESS and not _XeSSLibrary().IsXeSSSupported() then
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionMethod", DFHD_SUPERRES_VALUE.None)
  end
  if not IsReflexSupported() then
    CommonSettingLogicHD.SetDataByIDImmediately("NVIDIAReflexMode", 0)
  end
  if not IsDLSSFrameGenerationSupported() then
    CommonSettingLogicHD.SetDataByIDImmediately("DLSSFrameGeneration", false)
  else
  end
  if not VideoSettingLogicHD.IsFSR3FrameGenerationSupported() then
    CommonSettingLogicHD.SetDataByIDImmediately("FSR3FrameGeneration", false)
  end
  if CommonSettingLogicHD.GetDataByID("DLSSFrameGeneration") or CommonSettingLogicHD.GetDataByID("NVIDIAReflexMode") > 0 then
    CommonSettingLogicHD.SetDataByIDImmediately("XESSFrameGeneration", false)
    CommonSettingLogicHD.SetDataByIDImmediately("XELL", false)
    CommonSettingLogicHD.SetDataByIDImmediately("FSR3FrameGeneration", false)
  end
  if CommonSettingLogicHD.GetDataByID("DLSSFrameGeneration") and CommonSettingLogicHD.GetDataByID("NVIDIAReflexMode") == 0 then
    CommonSettingLogicHD.SetDataByIDImmediately("NVIDIAReflexMode", 1)
  end
  if CommonSettingLogicHD.GetDataByID("XESSFrameGeneration") or CommonSettingLogicHD.GetDataByID("XELL") then
    CommonSettingLogicHD.SetDataByIDImmediately("FSR3FrameGeneration", false)
  end
  if CommonSettingLogicHD.GetDataByID("XESSFrameGeneration") then
    CommonSettingLogicHD.SetDataByIDImmediately("XELL", true)
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1248-1295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:GetResolutionFraction]
VideoSettingLogicHD.GetResolutionFraction = function(method, quality)
  local superResMethod = method or CommonSettingLogicHD.GetDataByID("SuperResolutionMethod")
  local fraction = 1.0
  if superResMethod == DFHD_SUPERRES_VALUE.None then
    fraction = CommonSettingLogicHD.GetDataByID("RenderScale") / 100
  elseif superResMethod == DFHD_SUPERRES_VALUE.FSR2 then
    local fsrQuality = quality or CommonSettingLogicHD.GetDataByID("SuperResolutionQualityFSR2")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("FSR2.QualityMode", fsrQuality)
    if mapQuality ~= "" then
      mapQuality = tonumber(mapQuality)
      fraction = _FSR2TemporalUpscalingLibrary().GetResolutionFraction(mapQuality)
    end
  elseif superResMethod == DFHD_SUPERRES_VALUE.FSR3 then
    local fsrQuality = quality or CommonSettingLogicHD.GetDataByID("SuperResolutionQualityFSR3")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("FSR3.QualityMode", fsrQuality)
    if mapQuality ~= "" then
      mapQuality = tonumber(mapQuality)
      fraction = _FFXFSR3Library().GetResolutionFraction(mapQuality)
    end
  elseif superResMethod == DFHD_SUPERRES_VALUE.TSR then
    local tsrQuality = quality or CommonSettingLogicHD.GetDataByID("SuperResolutionQualityTSR")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("TSRScrPerc", tsrQuality)
    if mapQuality ~= "" then
      fraction = tonumber(mapQuality) / 100
    end
  elseif superResMethod == DFHD_SUPERRES_VALUE.DLSS then
    local dlssQuality = quality or CommonSettingLogicHD.GetDataByID("SuperResolutionQualityDLSS")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("DLSS.Quality", dlssQuality)
    if mapQuality ~= "" then
      mapQuality = tonumber(mapQuality)
      if _UDLssLibrary().IsDLSSQualityCVarSupported(mapQuality) then
        fraction = _UDLssLibrary().GetResolutionFractionForQuality(mapQuality)
      end
    end
  elseif superResMethod == DFHD_SUPERRES_VALUE.XESS then
    local xessQuality = quality or CommonSettingLogicHD.GetDataByID("SuperResolutionQualityXESS")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("XeSS.Quality", xessQuality)
    if mapQuality ~= "" then
      mapQuality = tonumber(mapQuality)
      local result, screenPercentage = _XeSSLibrary().GetXeSSQualityModeInformation(mapQuality, nil)
      if result then
        fraction = tonumber(screenPercentage) / 100
      end
    end
  end
  return fraction
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1314-1367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecordRealViewportResolution]
VideoSettingLogicHD.RecordRealViewportResolution = function(bSave)
  local vSize = UWidgetLayoutLibrary.GetViewportSize(GetGameInstance())
  local superResMethod = CommonSettingLogicHD.GetDataByID("SuperResolutionMethod")
  local fraction = 1.0
  local DFHD_SUPERRES_VALUE = VideoSettingLogicHD.DFHD_SUPERRES_VALUE
  if superResMethod == DFHD_SUPERRES_VALUE.None then
    fraction = CommonSettingLogicHD.GetDataByID("RenderScale") / 100
  elseif superResMethod == DFHD_SUPERRES_VALUE.TSR then
    local tsrQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityTSR")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("TSRScrPerc", tsrQuality)
    if mapQuality ~= "" then
      fraction = tonumber(mapQuality) / 100
    end
  elseif superResMethod == DFHD_SUPERRES_VALUE.FSR2 then
    local fsrQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityFSR2")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("FSR2.QualityMode", fsrQuality)
    if mapQuality ~= "" then
      mapQuality = tonumber(mapQuality)
      fraction = _FSR2TemporalUpscalingLibrary().GetResolutionFraction(mapQuality)
    end
  elseif superResMethod == DFHD_SUPERRES_VALUE.FSR3 then
    local fsrQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityFSR3")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("FSR3.QualityMode", fsrQuality)
    if mapQuality ~= "" then
      mapQuality = tonumber(mapQuality)
      fraction = _FFXFSR3Library().GetResolutionFraction(mapQuality)
    end
  elseif superResMethod == DFHD_SUPERRES_VALUE.DLSS then
    local dlssQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityDLSS")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("DLSS.Quality", dlssQuality)
    if mapQuality ~= "" then
      mapQuality = tonumber(mapQuality)
      if _UDLssLibrary().IsDLSSQualityCVarSupported(mapQuality) then
        fraction = _UDLssLibrary().GetResolutionFractionForQuality(mapQuality)
      end
    end
  elseif superResMethod == DFHD_SUPERRES_VALUE.XESS then
    local xessQuality = CommonSettingLogicHD.GetDataByID("SuperResolutionQualityXESS")
    local mapQuality = UAdvancedVideoSetting:GetParamQualityValue("XeSS.Quality", xessQuality)
    if mapQuality ~= "" then
      mapQuality = tonumber(mapQuality)
      local result, screenPercentage = _XeSSLibrary().GetXeSSQualityModeInformation(mapQuality, nil)
      if result then
        fraction = tonumber(screenPercentage) / 100
      end
    end
  end
  vSize = vSize * fraction
  _videoSetting.RealViewportResolution.X = math.floor(vSize.X)
  _videoSetting.RealViewportResolution.Y = math.floor(vSize.Y)
  if bSave then
    _videoSetting:SaveToSaved()
  end
end

-- Original source @VideoEnhancementSettingLogicHD.lua, lines 1369-1634.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.Logic.HD.VideoSettingLogicHD][string:RecommandSuperResolutionSetting]
VideoSettingLogicHD.RecommandSuperResolutionSetting__L1369_1634 = function(immediately)
  if UClientSettingHelperHD.IsEditor() then
    return
  end
  if IsPS5Family() or IsXboxSeries() then
    return
  end
  local recMethod
  if _UDLssLibrary().IsDLSSSupported() then
    recMethod = DFHD_SUPERRES_VALUE.DLSS
  elseif _FFXFSR3Library().IsFSR3Supported() then
    recMethod = DFHD_SUPERRES_VALUE.FSR3
  elseif _FSR2TemporalUpscalingLibrary().IsFSR2Supported() then
    recMethod = DFHD_SUPERRES_VALUE.FSR2
  elseif _XeSSLibrary().IsXeSSSupported() then
    recMethod = DFHD_SUPERRES_VALUE.XESS
  end
  local curRes = VideoSettingLogicHD.GetRealResolutionByIndex(CommonSettingLogicHD.GetDataByID("Resolution"))
  local preset
  local mappings = VideoSettingLogicHD.GetRecommandGraphicsQuality()
  preset = mappings.GraphicsPreset
  preset = preset or CommonSettingLogicHD.GetDataByID("GraphicsPreset")
  local tarPreset = math.clamp(preset, 1, 5)
  local tarRes
  if preset <= 2 or recMethod == nil then
    tarRes = renderScaleResTable[tarPreset]
  else
    tarRes = superResTable[tarPreset]
  end
  local quality = 0
  local rate = curRes.Y / tarRes
  local rateR = 1 / rate
  if recMethod == nil then
    quality = 0
  elseif tarPreset <= 1 then
    if curRes.Y > 1200 then
      recMethod = nil
      quality = 0
    elseif recMethod == DFHD_SUPERRES_VALUE.XESS then
      recMethod = nil
      quality = 0
    else
      quality = VideoSettingLogicHD.REC_SUPERRES_QUALITY_LOW
    end
  elseif tarPreset == 2 then
    if curRes.Y > 1200 then
      recMethod = nil
      quality = 0
    elseif recMethod == DFHD_SUPERRES_VALUE.XESS then
      recMethod = nil
      quality = 0
    else
      quality = VideoSettingLogicHD.REC_SUPERRES_QUALITY_MID
    end
  elseif recMethod == DFHD_SUPERRES_VALUE.DLSS then
    quality = 3
  elseif recMethod == DFHD_SUPERRES_VALUE.TSR then
    quality = 3
  elseif recMethod == DFHD_SUPERRES_VALUE.FSR2 then
    quality = 2
  elseif recMethod == DFHD_SUPERRES_VALUE.FSR3 then
    quality = 2
  elseif recMethod == DFHD_SUPERRES_VALUE.XESS then
    quality = 3
  end
  local curItems = Module.SystemSetting.Field:GetAllSettingItemHD()
  if quality ~= 0 then
    if immediately then
      CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionMethod", recMethod)
      if recMethod == DFHD_SUPERRES_VALUE.DLSS then
        CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityDLSS", quality)
      elseif recMethod == DFHD_SUPERRES_VALUE.TSR then
        CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityTSR", quality)
      elseif recMethod == DFHD_SUPERRES_VALUE.FSR2 then
        CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityFSR2", quality)
      elseif recMethod == DFHD_SUPERRES_VALUE.FSR3 then
        CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityFSR3", quality)
      elseif recMethod == DFHD_SUPERRES_VALUE.XESS then
        CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityXESS", quality)
      end
    else
      CommonSettingLogicHD.SetDataByID("SuperResolutionMethod", recMethod)
      if recMethod == DFHD_SUPERRES_VALUE.DLSS then
        CommonSettingLogicHD.SetDataByID("SuperResolutionQualityDLSS", quality)
      elseif recMethod == DFHD_SUPERRES_VALUE.TSR then
        CommonSettingLogicHD.SetDataByID("SuperResolutionQualityTSR", quality)
      elseif recMethod == DFHD_SUPERRES_VALUE.FSR2 then
        CommonSettingLogicHD.SetDataByID("SuperResolutionQualityFSR2", quality)
      elseif recMethod == DFHD_SUPERRES_VALUE.FSR3 then
        CommonSettingLogicHD.SetDataByID("SuperResolutionQualityFSR3", quality)
      elseif recMethod == DFHD_SUPERRES_VALUE.XESS then
        CommonSettingLogicHD.SetDataByID("SuperResolutionQualityXESS", quality)
      end
    end
  elseif immediately then
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionMethod", DFHD_SUPERRES_VALUE.None)
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityDLSS", 0)
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityTSR", 0)
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityFSR2", 0)
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityFSR3", 0)
    CommonSettingLogicHD.SetDataByIDImmediately("SuperResolutionQualityXESS", 0)
  else
    CommonSettingLogicHD.SetDataByID("SuperResolutionMethod", DFHD_SUPERRES_VALUE.None)
    CommonSettingLogicHD.SetDataByID("SuperResolutionQualityDLSS", 0)
    CommonSettingLogicHD.SetDataByID("SuperResolutionQualityTSR", 0)
    CommonSettingLogicHD.SetDataByID("SuperResolutionQualityFSR2", 0)
    CommonSettingLogicHD.SetDataByID("SuperResolutionQualityFSR3", 0)
    CommonSettingLogicHD.SetDataByID("SuperResolutionQualityXESS", 0)
  end
  local tarRenderScale = 100
  if recMethod == nil then
    tarRenderScale = math.floor(rateR * 100)
    tarRenderScale = math.min(tarRenderScale, 100)
  end
  if immediately then
    CommonSettingLogicHD.SetDataByIDImmediately("RenderScale", tarRenderScale)
  else
    CommonSettingLogicHD.SetDataByID("RenderScale", tarRenderScale)
  end
  local methodItem = curItems.SuperResolutionMethod
  local qualityItemDLSS = curItems.SuperResolutionQualityDLSS
  local qualityItemTSR = curItems.SuperResolutionQualityTSR
  local qualityItemFSR2 = curItems.SuperResolutionQualityFSR2
  local qualityItemFSR3 = curItems.SuperResolutionQualityFSR3
  local qualityItemXESS = curItems.SuperResolutionQualityXESS
  local renderScaleItem = curItems.RenderScale
  if not hasdestroy(methodItem) then
    methodItem:ReloadSetting()
  end
  if not hasdestroy(qualityItemDLSS) then
    qualityItemDLSS:ReloadSetting()
  end
  if not hasdestroy(qualityItemTSR) then
    qualityItemTSR:ReloadSetting()
  end
  if not hasdestroy(qualityItemFSR2) then
    qualityItemFSR2:ReloadSetting()
  end
  if not hasdestroy(qualityItemXESS) then
    qualityItemXESS:ReloadSetting()
  end
  if not hasdestroy(qualityItemFSR3) then
    qualityItemFSR3:ReloadSetting()
  end
  if not hasdestroy(renderScaleItem) then
    renderScaleItem:ReloadSetting()
  end
  if immediately then
    SettingRegLogicHD.FlushPendingSaveObjs()
  end
end

return VideoSettingLogicHD
