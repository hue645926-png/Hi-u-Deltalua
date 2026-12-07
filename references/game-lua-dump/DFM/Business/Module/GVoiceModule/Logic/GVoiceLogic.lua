-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GVoiceLogic = {}

-- Original source =?, lines 76-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ReportPlayer].<upvalue:(*no name)>
GVoiceLogic.ReportPlayer = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  if L0_1 then
    L0_1 = _UPVALUE1_.loginfo
    L1_1 = "GVoiceLogic.debug "
    L2_1 = ...
    L0_1(L1_1, L2_1)
  end
end

-- Original source =?, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsEnable]
GVoiceLogic.IsEnable = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    L0_1 = false
    return L0_1
  end
  L0_1 = _UPVALUE1_
  if L0_1 == nil then
    L0_1 = _ENV
    L1_1 = L0_1
    L0_1 = L0_1.IsSdkEnable
    L0_1 = L0_1(L1_1)
    _UPVALUE1_ = L0_1
  end
  L0_1 = _UPVALUE2_
  if L0_1 then
    L0_1 = _UPVALUE1_
  end
  return L0_1
end

-- Original source =?, lines 98-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsDebugMode]
GVoiceLogic.IsDebugMode = function()
  local L0_1, L1_1
  L0_1 = false
  return L0_1
end

-- Original source =?, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_RegisterInGameCppEvent].<upvalue:(*no name)>
GVoiceLogic.RegisterInGameCppEvent = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.Get
  return L0_1(L1_1)
end

-- Original source =?, lines 111-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OpenGVoicePlayByWwise]
GVoiceLogic.OpenGVoicePlayByWwise = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Invoke
  L1_1 = 8618
  L2_1 = 1
  L3_1 = 0
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = OpenAvPlay
  L0_1()
end

-- Original source =?, lines 116-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:CloseGVoicePlayByWwise]
GVoiceLogic.CloseGVoicePlayByWwise = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Invoke
  L1_1 = 8618
  L2_1 = 0
  L3_1 = 0
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = StopAvPlay
  L0_1()
end

-- Original source =?, lines 121-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_InitLocalASR]
GVoiceLogic.InitLocalASR = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = IsBuildRegionCN
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L0_1 = PLATFORM_WINDOWS
  if L0_1 then
    L0_1 = import
    L1_1 = "PerfGearPipeline"
    L0_1 = L0_1(L1_1)
    L1_1 = L0_1.Get
    L1_1 = L1_1()
    L3_1 = L1_1
    L2_1 = L1_1.GetDeviceLevel
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE1_
    L4_1 = "GVoiceLogic.InitLocalASR PLATFORM_WINDOWS deviceLevel"
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
    if 1 < L2_1 then
      L3_1 = true
      _UPVALUE2_ = L3_1
    end
  else
    L0_1 = PLATFORM_ANDROID
    if L0_1 then
      L0_1 = Facade
      L0_1 = L0_1.TableManager
      L1_1 = L0_1
      L0_1 = L0_1.GetTable
      L2_1 = "GVoiceMossConfig"
      L0_1 = L0_1(L1_1, L2_1)
      if L0_1 then
        L1_1 = import
        L2_1 = "DeviceSetting"
        L1_1 = L1_1(L2_1)
        L2_1 = L1_1.GetDeviceModel
        L2_1 = L2_1()
        L3_1 = _UPVALUE1_
        L4_1 = "GVoiceLogic.InitLocalASR PLATFORM_ANDROID deviceModel"
        L5_1 = L2_1
        L3_1(L4_1, L5_1)
        L3_1 = L0_1[L2_1]
        if L3_1 then
          L4_1 = L3_1.bEnable
          if L4_1 then
            L5_1 = L3_1.Url
            _UPVALUE3_ = L5_1
            L5_1 = L3_1.Hash
            _UPVALUE4_ = L5_1
            L5_1 = L3_1.CPU
            _UPVALUE5_ = L5_1
            L5_1 = true
            _UPVALUE2_ = L5_1
            L5_1 = _UPVALUE1_
            L6_1 = "GVoiceLogic.InitLocalASR PLATFORM_ANDROID deviceModel:"
            L7_1 = L2_1
            L8_1 = _UPVALUE3_
            L9_1 = _UPVALUE4_
            L10_1 = _UPVALUE5_
            L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
            L5_1 = _UPVALUE6_.DownloadMossAIResource
            L5_1()
          else
            L5_1 = _UPVALUE1_
            L6_1 = "GVoiceLogic.InitLocalASR PLATFORM_ANDROID not enable deviceModel:"
            L7_1 = L2_1
            L5_1(L6_1, L7_1)
          end
        end
      end
    end
  end
end

-- Original source =?, lines 193-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsLocalASREnable]
GVoiceLogic.IsLocalASREnable = function()
  local L0_1, L1_1
  L0_1 = PLATFORM_WINDOWS
  if L0_1 then
    L0_1 = _UPVALUE1_
    return L0_1
  else
    L0_1 = PLATFORM_ANDROID
    if L0_1 then
      L0_1 = _UPVALUE1_
      if L0_1 then
        L0_1 = _UPVALUE2_
      end
      return L0_1
    end
  end
  L0_1 = false
  return L0_1
end

-- Original source =?, lines 202-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GMSetLocalASREnable]
GVoiceLogic.GMSetLocalASREnable = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic.GMSetLocalASREnable bEnable:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  _UPVALUE1_ = A0_1
  if A0_1 then
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.ShowSimpleTip
    L3_1 = "GM Set Local ASR Enable"
    L1_1(L2_1, L3_1)
  else
    L1_1 = _UPVALUE2_.Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.ShowSimpleTip
    L3_1 = "GM Set Local ASR Disable"
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 212-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SetLocalASREnable]
GVoiceLogic.SetLocalASREnable = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic.SetLocalASREnable bEnable:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 then
    L1_1 = _UPVALUE1_.IsLocalASREnable
    L1_1 = L1_1()
    A0_1 = L1_1
  end
  L1_1 = _ENV
  L2_1 = "GVoiceLogic.SetLocalASREnable bEnable real:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  if A0_1 then
    L1_1 = _UPVALUE1_.Invoke
    L2_1 = 100025
    L3_1 = 1
    L4_1 = 0
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = _UPVALUE1_.Invoke
    L2_1 = 22
    L3_1 = 1
    L4_1 = 0
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = _UPVALUE2_.VersionUtil
    L1_1 = L1_1.IsShipping
    L1_1 = L1_1()
    if not L1_1 then
      L1_1 = _UPVALUE2_.Module
      L1_1 = L1_1.CommonTips
      L2_1 = L1_1
      L1_1 = L1_1.ShowSimpleTip
      L3_1 = "Local ASR Enable"
      L1_1(L2_1, L3_1)
    end
  else
    L1_1 = _UPVALUE1_.Invoke
    L2_1 = 100025
    L3_1 = 0
    L4_1 = 0
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = _UPVALUE1_.Invoke
    L2_1 = 22
    L3_1 = 0
    L4_1 = 0
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 231-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:DownloadMossAIResource]
GVoiceLogic.DownloadMossAIResource = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.DownloadMossAIResource "
  L2_1 = _UPVALUE1_
  L3_1 = _UPVALUE2_
  L4_1 = _UPVALUE3_
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE4_.Facade
  L0_1 = L0_1.ConfigManager
  L1_1 = L0_1
  L0_1 = L0_1.GetString
  L2_1 = "localASRDownloadHash"
  L3_1 = ""
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L1_1 = _UPVALUE2_
  if L0_1 == L1_1 then
    L1_1 = _UPVALUE5_._TrySetLocalASRSavePath
    L1_1 = L1_1()
    if L1_1 then
      L1_1 = true
      _UPVALUE6_ = L1_1
  end
  else
    L1_1 = _UPVALUE7_
    if L1_1 then
      L1_1 = _UPVALUE7_
      L2_1 = L1_1
      L1_1 = L1_1.DownloadMossAIResource
      L3_1 = _UPVALUE1_
      L4_1 = _UPVALUE2_
      L5_1 = _UPVALUE3_
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 260-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_TrySetLocalASRSavePath]
GVoiceLogic.TrySetLocalASRSavePath = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L0_1 = import
  L1_1 = "GameSDKManager"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.Get
  L2_1 = GetGameInstance
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L3_1 = L1_1
  L2_1 = L1_1.GetSavedPath
  L4_1 = true
  L5_1 = _UPVALUE1_
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = _UPVALUE2_
  L4_1 = "GVoiceLogic._TrySetLocalASRSavePath localSavePath"
  L5_1 = L2_1
  L6_1 = " _localASRCPU:"
  L7_1 = _UPVALUE3_
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = import
  L4_1 = "LuaExtension"
  L3_1 = L3_1(L4_1)
  L4_1 = nil
  L5_1 = string
  L5_1 = L5_1.isempty
  L6_1 = _UPVALUE3_
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L5_1 = _UPVALUE2_
    L6_1 = "GVoiceLogic._TrySetLocalASRSavePath _localASRCPU is nil"
    L5_1(L6_1)
    L5_1 = false
    return L5_1
  else
    L5_1 = string
    L5_1 = L5_1.starts_with
    L6_1 = _UPVALUE3_
    L7_1 = "MTK"
    L5_1 = L5_1(L6_1, L7_1)
    if L5_1 then
      L5_1 = {}
      L6_1 = L2_1
      L7_1 = "/asr_units.txt"
      L6_1 = L6_1 .. L7_1
      L5_1[100022] = L6_1
      L6_1 = L2_1
      L7_1 = "/asr_hotwords.txt"
      L6_1 = L6_1 .. L7_1
      L5_1[100023] = L6_1
      L6_1 = L2_1
      L7_1 = "/asr_model.dla"
      L6_1 = L6_1 .. L7_1
      L5_1[100021] = L6_1
      L6_1 = L2_1
      L7_1 = "/libasr_backend_api.so"
      L6_1 = L6_1 .. L7_1
      L5_1[100026] = L6_1
      L4_1 = L5_1
    else
      L5_1 = _UPVALUE3_
      if L5_1 == "SM8750" then
        L5_1 = {}
        L6_1 = L2_1
        L7_1 = "/asr_units.txt"
        L6_1 = L6_1 .. L7_1
        L5_1[100022] = L6_1
        L6_1 = L2_1
        L7_1 = "/asr_hotwords.txt"
        L6_1 = L6_1 .. L7_1
        L5_1[100023] = L6_1
        L6_1 = L2_1
        L7_1 = "/libQnnAsrModelPacked.serialized.bin"
        L6_1 = L6_1 .. L7_1
        L5_1[100028] = L6_1
        L6_1 = L2_1
        L7_1 = "/libQnnAsr.so"
        L6_1 = L6_1 .. L7_1
        L5_1[100039] = L6_1
        L6_1 = L2_1
        L7_1 = "/libQnnHtp.so"
        L6_1 = L6_1 .. L7_1
        L5_1[100029] = L6_1
        L6_1 = L2_1
        L7_1 = "/libQnnSystem.so"
        L6_1 = L6_1 .. L7_1
        L5_1[100030] = L6_1
        L6_1 = L2_1
        L7_1 = "/libQnnHtpV79Skel.so"
        L6_1 = L6_1 .. L7_1
        L5_1[100037] = L6_1
        L6_1 = L2_1
        L7_1 = "/libQnnHtpV79Stub.so"
        L6_1 = L6_1 .. L7_1
        L5_1[100038] = L6_1
        L4_1 = L5_1
      else
        L5_1 = _UPVALUE3_
        if L5_1 == "SM8850" then
          L5_1 = {}
          L6_1 = L2_1
          L7_1 = "/asr_units.txt"
          L6_1 = L6_1 .. L7_1
          L5_1[100022] = L6_1
          L6_1 = L2_1
          L7_1 = "/asr_hotwords.txt"
          L6_1 = L6_1 .. L7_1
          L5_1[100023] = L6_1
          L6_1 = L2_1
          L7_1 = "/libQnnAsrModelPacked.serialized.bin"
          L6_1 = L6_1 .. L7_1
          L5_1[100028] = L6_1
          L6_1 = L2_1
          L7_1 = "/libQnnAsr.so"
          L6_1 = L6_1 .. L7_1
          L5_1[100039] = L6_1
          L6_1 = L2_1
          L7_1 = "/libQnnHtp.so"
          L6_1 = L6_1 .. L7_1
          L5_1[100029] = L6_1
          L6_1 = L2_1
          L7_1 = "/libQnnSystem.so"
          L6_1 = L6_1 .. L7_1
          L5_1[100030] = L6_1
          L6_1 = L2_1
          L7_1 = "/libQnnHtpV81Skel.so"
          L6_1 = L6_1 .. L7_1
          L5_1[100037] = L6_1
          L6_1 = L2_1
          L7_1 = "/libQnnHtpV81Stub.so"
          L6_1 = L6_1 .. L7_1
          L5_1[100038] = L6_1
          L4_1 = L5_1
        end
      end
    end
  end
  if L4_1 == nil then
    L5_1 = _UPVALUE2_
    L6_1 = "GVoiceLogic._TrySetLocalASRSavePath files is nil"
    L5_1(L6_1)
    L5_1 = false
    return L5_1
  end
  L5_1 = pairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = L3_1.Ext_FileExists
    L11_1 = L9_1
    L10_1 = L10_1(L11_1)
    if L10_1 then
    else
      L11_1 = _UPVALUE2_
      L12_1 = "GVoiceLogic._TrySetLocalASRSavePath file not exist:"
      L13_1 = L9_1
      L11_1(L12_1, L13_1)
      L11_1 = false
      return L11_1
    end
  end
  L5_1 = pairs
  L6_1 = L4_1
  L5_1, L6_1, L7_1 = L5_1(L6_1)
  for L8_1, L9_1 in L5_1, L6_1, L7_1 do
    L10_1 = _UPVALUE4_.Invoke
    L11_1 = L8_1
    L12_1 = string
    L12_1 = L12_1.len
    L13_1 = L9_1
    L12_1 = L12_1(L13_1)
    L13_1 = 0
    L14_1 = L9_1
    L10_1(L11_1, L12_1, L13_1, L14_1)
  end
  L5_1 = true
  return L5_1
end

-- Original source =?, lines 354-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnGVoiceUnzipProgress]
GVoiceLogic.OnGVoiceUnzipProgress = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "GVoiceLogic._OnGVoiceUnzipProgress"
  L4_1 = A0_1
  L5_1 = A1_1
  L6_1 = _UPVALUE1_
  L2_1(L3_1, L4_1, L5_1, L6_1)
  if A0_1 then
    L2_1 = _UPVALUE2_._TrySetLocalASRSavePath
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE3_.Facade
      L2_1 = L2_1.ConfigManager
      L3_1 = L2_1
      L2_1 = L2_1.SetString
      L4_1 = "localASRDownloadHash"
      L5_1 = _UPVALUE1_
      L2_1(L3_1, L4_1, L5_1)
      L2_1 = true
      _UPVALUE4_ = L2_1
    end
  end
end

-- Original source =?, lines 368-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OpenAvPlay]
GVoiceLogic.OpenAvPlay = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.OpenAvPlay"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.SoundManager
  L1_1 = L0_1
  L0_1 = L0_1.PlayUIAudioEvent
  L2_1 = _UPVALUE1_.DFMAudioRes
  L2_1 = L2_1.avPlay
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 374-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:StopAvPlay]
GVoiceLogic.StopAvPlay = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.StopAvPlay"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.SoundManager
  L1_1 = L0_1
  L0_1 = L0_1.PlayUIAudioEvent
  L2_1 = _UPVALUE1_.DFMAudioRes
  L2_1 = L2_1.avStop
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 380-389.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:Invoke]
GVoiceLogic.Invoke = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = _ENV
  if L4_1 == nil then
    return
  end
  if A3_1 then
    L4_1 = _ENV
    L5_1 = L4_1
    L4_1 = L4_1.InvokeWithStr
    L6_1 = A0_1
    L7_1 = A1_1
    L8_1 = A2_1
    L9_1 = A3_1
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  else
    L4_1 = _ENV
    L5_1 = L4_1
    L4_1 = L4_1.Invoke
    L6_1 = A0_1
    L7_1 = A1_1
    L8_1 = A2_1
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
end

-- Original source =?, lines 391-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnOpenLobby]
GVoiceLogic.OnOpenLobby = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.OnOpenLobby"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.AccountServer
  L1_1 = L0_1
  L0_1 = L0_1.ReqAccountAllowRealTimeVoice
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.QuitRoomByType
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Config
  L1_1 = L1_1.EGVoiceRoomType
  L1_1 = L1_1.InGame
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.AccountServer
  L1_1 = L0_1
  L0_1 = L0_1.IsInTeam
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = _UPVALUE2_._JoinLobbyRoom
    L0_1()
  end
end

-- Original source =?, lines 402-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnPreEnterGame]
GVoiceLogic.OnPreEnterGame = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.OnPreEnterGame"
  L0_1(L1_1)
  L0_1 = 0
  _UPVALUE1_ = L0_1
  L0_1 = false
  _UPVALUE2_ = L0_1
  L0_1 = _UPVALUE3_.IsCommanderGameMode
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE3_._JoinInGameRoom_All
    L0_1()
  end
end

-- Original source =?, lines 412-438.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnEnterGame]
GVoiceLogic.OnEnterGame = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.OnEnterGame"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  if L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = L0_1
    L0_1 = L0_1.OnEnterGame
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE2_._RegisterInGameCppEvent
  L0_1()
  L0_1 = _UPVALUE2_._InGameSpeakDurationStart
  L0_1()
  L0_1 = _UPVALUE2_._JoinInGameRoom
  L0_1()
  L0_1 = _UPVALUE2_.IsDebugMode
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE3_.Timer
    L0_1 = L0_1.DelayCall
    L1_1 = 3
    
    function L2_1()
      local L0_2, L1_2, L2_2
      L0_2 = _UPVALUE0_.Facade
      L0_2 = L0_2.GameFlowManager
      L1_2 = L0_2
      L0_2 = L0_2.GetPlayerState
      L0_2 = L0_2(L1_2)
      L1_2 = _UPVALUE1_.DebugLocalDS
      L2_2 = L0_2.Uin
      L1_2(L2_2)
    end
    
    L0_1(L1_1, L2_1)
  end
end

-- Original source =?, lines 440-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnQuitGame]
GVoiceLogic.OnQuitGame = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.OnQuitGame"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  if L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = L0_1
    L0_1 = L0_1.OnQuitGame
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE2_._UnregisterInGameCppEvent
  L0_1()
  L0_1 = _UPVALUE2_._QuitInGameRoom
  L0_1()
  L0_1 = _UPVALUE2_._InGameSpeakDurationFinish
  L0_1()
  L0_1 = _UPVALUE2_.ResetCampButtonTypeToNarmal
  L0_1()
  L0_1 = _UPVALUE3_.Module
  L0_1 = L0_1.GVoice
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ResetIdentity
  L0_1(L1_1)
end

-- Original source =?, lines 454-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnBackToLogin]
GVoiceLogic.OnBackToLogin = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.OnBackToLogin"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.QuitAllRoom
  L0_1()
end

-- Original source =?, lines 460-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_InitVoiceEngine]
GVoiceLogic.InitVoiceEngine = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = _ENV
  L1_1 = "_InitVoiceEngine:"
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.SDKInfoServer
  L3_1 = L2_1
  L2_1 = L2_1.GetOpenIdStr
  L2_1, L3_1, L4_1, L5_1, L6_1 = L2_1(L3_1)
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1)
  L0_1 = _UPVALUE2_
  if L0_1 == nil then
    L0_1 = _UPVALUE3_
    L1_1 = "GVoiceLogic._InitVoiceEngine GVoice _gvoiceManager is nil"
    L0_1(L1_1)
    return
  end
  L0_1 = _UPVALUE4_.bGVoiceInit
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE3_
    L1_1 = "GVoiceLogic._InitVoiceEngine GVoice bGVoiceInit not enable"
    L0_1(L1_1)
    return
  end
  L0_1 = _UPVALUE5_.IsEnable
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE3_
    L1_1 = "GVoiceLogic._InitVoiceEngine GVoice _isGVoiceEnable %s _isGVoiceSdkEnable %s"
    L2_1 = _UPVALUE1_.tostring
    L3_1 = _UPVALUE6_
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE1_.tostring
    L4_1 = _UPVALUE7_
    L3_1, L4_1, L5_1, L6_1 = L3_1(L4_1)
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1)
    return
  end
  _UPVALUE2_.bUseTicker = true
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.SDKInfoServer
  L1_1 = L0_1
  L0_1 = L0_1.GetGVoiceURL
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.string
  L1_1 = L1_1.isempty
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = L1_1
    L1_1 = L1_1.SetGVoiceURL
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  else
    L1_1 = _UPVALUE8_
    L2_1 = "GVoiceLogic._InitVoiceEngine server gvoiceURL is nil"
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.VersionUtil
  L1_1 = L1_1.IsShipping
  L1_1 = L1_1()
  L1_1 = not L1_1
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.InitVoiceEngine
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.SDKInfoServer
  L5_1 = L4_1
  L4_1 = L4_1.GetOpenIdStr
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.SetVoiceLog
  L4_1 = _UPVALUE9_
  if L4_1 then
    L4_1 = L1_1
  end
  L5_1 = _UPVALUE10_
  if L5_1 then
    L5_1 = L1_1
  end
  L6_1 = _UPVALUE11_
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.EnableMultiRoom
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.SetDefaultMemberVolume
  L4_1 = _UPVALUE12_
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE5_.OpenGVoicePlayByWwise
  L2_1()
  L2_1 = _UPVALUE5_._InitLocalASR
  L2_1()
  L2_1 = _UPVALUE5_._SetupSettingButtonType
  L2_1()
  L2_1 = _UPVALUE5_._SetupSettingVolume
  L2_1()
  L2_1 = _UPVALUE5_._InitAllDeviceCount
  L2_1()
end

-- Original source =?, lines 496-503.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:DebugLocalDS]
GVoiceLogic.DebugLocalDS = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic.DebugLocalDS openId:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_._InitVoiceEngine_Debug
  L2_1 = A0_1
  L1_1(L2_1)
  L1_1 = "DF_GVOICE_TEST"
  L2_1 = _UPVALUE2_.EGVoiceRoomChannel
  L2_1 = L2_1.All
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Config
  L3_1 = L3_1.EGVoiceRoomType
  L3_1 = L3_1.InGame
  L4_1 = _UPVALUE1_.JoinRoom
  L5_1 = L1_1
  L6_1 = L2_1
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
end

-- Original source =?, lines 505-528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_InitVoiceEngine_Debug]
GVoiceLogic.InitVoiceEngine_Debug = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._InitVoiceEngine_Debug"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_
  if L1_1 == nil then
    L1_1 = _UPVALUE2_
    L2_1 = "GVoiceLogic._InitVoiceEngine_Debug GVoice _gvoiceManager is nil"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE3_.bGVoiceInit
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "GVoiceLogic._InitVoiceEngine_Debug GVoice bGVoiceInit not enable"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE4_.IsEnable
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "_GVoiceLogic.InitVoiceEngine_Debug GVoice _isGVoiceEnable %s _isGVoiceSdkEnable %s"
    L3_1 = _UPVALUE5_.tostring
    L4_1 = _UPVALUE6_
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE5_.tostring
    L5_1 = _UPVALUE7_
    L4_1, L5_1 = L4_1(L5_1)
    L1_1(L2_1, L3_1, L4_1, L5_1)
    return
  end
  _UPVALUE1_.bUseTicker = true
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.InitVoiceEngine
  L3_1 = _UPVALUE5_.tostring
  L4_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.SetVoiceLog
  L3_1 = true
  L4_1 = true
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.EnableMultiRoom
  L3_1 = true
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.SetDefaultMemberVolume
  L3_1 = _UPVALUE8_
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_._SetupSettingButtonType
  L1_1()
  L1_1 = _UPVALUE4_._SetupSettingVolume
  L1_1()
  L1_1 = _UPVALUE4_._InitAllDeviceCount
  L1_1()
end

-- Original source =?, lines 531-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OpenIdToString]
GVoiceLogic.OpenIdToString = function(A0_1)
  local L1_1, L2_1
  L1_1 = type
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 == "number" then
    L1_1 = _UPVALUE1_.GetOverInt64String
    L2_1 = A0_1
    L1_1 = L1_1(L2_1)
    A0_1 = L1_1
  end
  return A0_1
end

-- Original source =?, lines 543-584.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_RegisterCppEvent]
GVoiceLogic.RegisterCppEvent = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _UPVALUE1_
  L1_1 = "GVoiceLogic._RegisterCppEvent"
  L0_1(L1_1)
  L0_1 = OnGVoiceRoomStateChangeDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceRoomStateChange
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceSpeakStateChangeDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceSpeakStateChange
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceRoomMemberRoomStateChangeDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceRoomMemberRoomStateChange
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceRoomMemberSpeakStateChangeDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceRoomMemberSpeakStateChange
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceEventDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Clear
  L0_1(L1_1)
  L0_1 = OnGVoiceEventDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceEvent
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceStreamSpeechToTextDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceStreamSpeechToText
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceUploadVoiceFileDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceUploadVoiceFile
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceDownloadVoiceFileDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceDownloadVoiceFile
  L0_1(L1_1, L2_1)
  L0_1 = OnPlayRecordedFileDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnPlayRecordedFileDelegate
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceReportPlayerDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnReportPlayer
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceDeviceDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceDevice
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceGetDeviceCountDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceGetDeviceCount
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceTextTranslateDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnTextTranslated
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceApplicationActiveDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceApplicationActive
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceDownloaderResultDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_._OnGVoiceDownloaderResult
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceDownloaderProgressDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE2_.OnGVoiceDownloaderProgress
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 586-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_UnregisterCppEvent]
GVoiceLogic.UnregisterCppEvent = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _UPVALUE1_
  L1_1 = "GVoiceLogic._UnregisterCppEvent"
  L0_1(L1_1)
  L0_1 = OnGVoiceRoomStateChangeDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceRoomStateChange
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceSpeakStateChangeDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceSpeakStateChange
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceRoomMemberRoomStateChangeDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceRoomMemberRoomStateChange
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceRoomMemberSpeakStateChangeDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceRoomMemberSpeakStateChange
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceEventDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceEvent
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceStreamSpeechToTextDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceStreamSpeechToText
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceUploadVoiceFileDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceUploadVoiceFile
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceDownloadVoiceFileDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceDownloadVoiceFile
  L0_1(L1_1, L2_1)
  L0_1 = OnPlayRecordedFileDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnPlayRecordedFileDelegate
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceReportPlayerDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnReportPlayer
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceDeviceDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceDevice
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceGetDeviceCountDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceGetDeviceCount
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceTextTranslateDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnTextTranslated
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceApplicationActiveDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceApplicationActive
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceDownloaderResultDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_._OnGVoiceDownloaderResult
  L0_1(L1_1, L2_1)
  L0_1 = OnGVoiceDownloaderProgressDelegate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE2_.OnGVoiceDownloaderProgress
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 613-624.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_RegisterInGameCppEvent]
GVoiceLogic.RegisterInGameCppEvent__L613_624 = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._RegisterInGameCppEvent"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Get
  L1_1 = _UPVALUE2_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnPlayerStateMemberInfoListLengthChanged
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE3_._OnPlayerStateMemberInfoListLengthChanged
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Get
  L1_1 = _UPVALUE2_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnTeamIdentityReplicate
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE3_._OnTeamIdentityReplicate
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE4_.Get
  L1_1 = _UPVALUE2_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnCommanderChannelVoiceAuthorityChanged
  L1_1 = L0_1
  L0_1 = L0_1.Add
  L2_1 = _UPVALUE3_._OnCommanderChannelVoiceAuthorityChanged
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE5_
  L0_1 = L0_1()
  L1_1 = L0_1
  L0_1 = L0_1.GetGameState
  L0_1 = L0_1(L1_1)
  if L0_1 ~= nil then
    L1_1 = L0_1.onCurStage
    if L1_1 ~= nil then
      L1_1 = L0_1.onCurStage
      L2_1 = L1_1
      L1_1 = L1_1.Add
      L3_1 = _UPVALUE3_._OnCurStageChanged
      L1_1(L2_1, L3_1)
      L1_1 = L0_1.CurStage
      if not L1_1 then
        L1_1 = 0
      end
      _UPVALUE6_ = L1_1
      L1_1 = _ENV
      L2_1 = "GVoiceLogic._RegisterInGameCppEvent _curStage"
      L3_1 = _UPVALUE6_
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 626-635.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_UnregisterInGameCppEvent]
GVoiceLogic.UnregisterInGameCppEvent = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._UnregisterInGameCppEvent"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Get
  L1_1 = _UPVALUE2_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnPlayerStateMemberInfoListLengthChanged
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE3_._OnPlayerStateMemberInfoListLengthChanged
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Get
  L1_1 = _UPVALUE2_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnTeamIdentityReplicate
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE3_._OnTeamIdentityReplicate
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE4_.Get
  L1_1 = _UPVALUE2_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnCommanderChannelVoiceAuthorityChanged
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE3_._OnCommanderChannelVoiceAuthorityChanged
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE5_
  L0_1 = L0_1()
  L1_1 = L0_1
  L0_1 = L0_1.GetGameState
  L0_1 = L0_1(L1_1)
  if L0_1 ~= nil then
    L1_1 = L0_1.onCurStage
    if L1_1 ~= nil then
      L1_1 = L0_1.onCurStage
      L2_1 = L1_1
      L1_1 = L1_1.Remove
      L3_1 = _UPVALUE3_._OnCurStageChanged
      L1_1(L2_1, L3_1)
    end
  end
end

-- Original source =?, lines 727-729.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnGVoiceSpeechToText]
GVoiceLogic.OnGVoiceSpeechToText = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = Module
  L2_1 = L2_1.GVoice
  L2_1 = L2_1.Config
  L2_1 = L2_1.Events
  L2_1 = L2_1.evtGVoiceSpeechToText
  L3_1 = L2_1
  L2_1 = L2_1.Invoke
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 765-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:AddListener]
GVoiceLogic.AddListener = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.AddListener"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Login
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnLoginSuccess
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnLoginSuccess
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtTeamCreated
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnTeamCreated
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtTeamInfosUpdated
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._TeamInfosUpdated
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtJoinTeam
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._JoinLobbyRoom
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtYouAreKicked
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnYouAreKicked
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtYouLeaveTeam
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnYouLeaveTeam
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtTeammateJoined
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnTeammateJoined
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtTeammateLeft
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnTeammateLeft
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtPrepareJoinMatch
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._PrepareJoinMatch
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMatchReconnect
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnMatchReconnect
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.ProtoManager
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnRelayConnected
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnRelayConnected
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.AccountServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnGVoicePunish
  L1_1 = L0_1
  L0_1 = L0_1.AddListener
  L2_1 = _UPVALUE2_._OnAccountGVoicePunish
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_._RegisterCppEvent
  L0_1()
end

-- Original source =?, lines 789-807.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:RemoveListener]
GVoiceLogic.RemoveListener = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic.RemoveListener"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Login
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnLoginSuccess
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnLoginSuccess
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtTeamCreated
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnTeamCreated
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtTeamInfosUpdated
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._TeamInfosUpdated
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtJoinTeam
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._JoinLobbyRoom
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtYouAreKicked
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnYouAreKicked
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtYouLeaveTeam
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnYouLeaveTeam
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtTeammateJoined
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnTeammateJoined
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.TeamServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtTeammateLeft
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnTeammateLeft
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtPrepareJoinMatch
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._PrepareJoinMatch
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.MatchServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMatchReconnect
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnMatchReconnect
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.ProtoManager
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnRelayConnected
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnRelayConnected
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.AccountServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtOnGVoicePunish
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = _UPVALUE2_._OnAccountGVoicePunish
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_._UnregisterCppEvent
  L0_1()
end

-- Original source =?, lines 809-811.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnLoginSuccess]
GVoiceLogic.OnLoginSuccess = function()
  local L0_1, L1_1
  L0_1 = _InitVoiceEngine
  L0_1()
end

-- Original source =?, lines 813-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnTeamCreated]
GVoiceLogic.OnTeamCreated = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._OnTeamCreated teamId:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_._JoinLobbyRoom
  L1_1()
end

-- Original source =?, lines 818-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_TeamInfosUpdated]
GVoiceLogic.TeamInfosUpdated = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._TeamInfosUpdated teamId:"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_._JoinLobbyRoom
  L1_1()
end

-- Original source =?, lines 823-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnYouAreKicked]
GVoiceLogic.OnYouAreKicked = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "GVoiceLogic._OnYouAreKicked "
  L4_1 = "curTeamId:"
  L5_1 = _UPVALUE1_.tostring
  L6_1 = A0_1
  L5_1 = L5_1(L6_1)
  L6_1 = " kickedTeamId:"
  L7_1 = _UPVALUE1_.tostring
  L8_1 = A1_1
  L7_1, L8_1 = L7_1(L8_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1 = _UPVALUE2_._QuitLobbyRoom
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 828-831.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnYouLeaveTeam]
GVoiceLogic.OnYouLeaveTeam = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "GVoiceLogic._OnYouLeaveTeam "
  L4_1 = "curTeamId:"
  L5_1 = _UPVALUE1_.tostring
  L6_1 = A0_1
  L5_1 = L5_1(L6_1)
  L6_1 = " leaveTeamId:"
  L7_1 = _UPVALUE1_.tostring
  L8_1 = A1_1
  L7_1, L8_1 = L7_1(L8_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1 = _UPVALUE2_._QuitLobbyRoom
  L3_1 = A1_1
  L2_1(L3_1)
end

-- Original source =?, lines 833-857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnTeammateJoined]
GVoiceLogic.OnTeammateJoined = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._OnTeammateJoined "
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = " teamNum:"
  L5_1 = _UPVALUE1_.tostring
  L6_1 = _UPVALUE1_.Server
  L6_1 = L6_1.TeamServer
  L7_1 = L6_1
  L6_1 = L6_1.GetTeamNum
  L6_1, L7_1 = L6_1(L7_1)
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  L1_1 = _UPVALUE1_.IsConsole
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.ULuautils
    L1_1 = L1_1.GetOverInt64String
    L2_1 = A0_1
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.AccountServer
    L3_1 = L2_1
    L2_1 = L2_1.GetPlayerId
    L2_1 = L2_1(L3_1)
    if A0_1 ~= L2_1 then
      L2_1 = _UPVALUE2_.ConsoleSetPlayerMuteState
      L3_1 = L1_1
      L4_1 = true
      L2_1(L3_1, L4_1)
      L2_1 = _UPVALUE2_._CheckVoicePermissionWithPlayer
      L3_1 = A0_1
      
      function L4_1(A0_2)
        local L1_2, L2_2, L3_2
        if A0_2 then
          L1_2 = _UPVALUE0_.ConsoleSetPlayerMuteState
          L2_2 = _UPVALUE1_
          L3_2 = false
          L1_2(L2_2, L3_2)
        end
      end
      
      L2_1(L3_1, L4_1)
    end
  end
  L1_1 = _UPVALUE2_._JoinLobbyRoom
  L1_1()
end

-- Original source =?, lines 859-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnTeammateLeft]
GVoiceLogic.OnTeammateLeft = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._OnTeammateLeft "
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = " teamNum:"
  L5_1 = _UPVALUE1_.tostring
  L6_1 = _UPVALUE1_.Server
  L6_1 = L6_1.TeamServer
  L7_1 = L6_1
  L6_1 = L6_1.GetTeamNum
  L6_1, L7_1 = L6_1(L7_1)
  L5_1, L6_1, L7_1 = L5_1(L6_1, L7_1)
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TeamServer
  L2_1 = L1_1
  L1_1 = L1_1.GetTeamNum
  L1_1 = L1_1(L2_1)
  if L1_1 <= 1 then
    L1_1 = _UPVALUE2_._QuitLobbyRoom
    L1_1()
    L1_1 = _UPVALUE1_.IsHD
    L1_1 = L1_1()
    if L1_1 then
    else
      L1_1 = _UPVALUE3_
      if L1_1 ~= nil then
        L1_1 = _UPVALUE2_.SetMicrophoneButtonType
        L2_1 = _UPVALUE1_.EGVoiceButtonType
        L2_1 = L2_1.Close
        L1_1(L2_1)
        L1_1 = _UPVALUE2_.SetSpeakerButtonType
        L2_1 = _UPVALUE1_.EGVoiceButtonType
        L2_1 = L2_1.All
        L1_1(L2_1)
      end
    end
  end
end

-- Original source =?, lines 879-882.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_PrepareJoinMatch]
GVoiceLogic.PrepareJoinMatch = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = _ENV
  L3_1 = "GVoiceLogic._PrepareJoinMatch dsRoomId:"
  L4_1 = _UPVALUE1_.tostring
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  L5_1 = " teamId:"
  L6_1 = _UPVALUE1_.tostring
  L7_1 = A1_1
  L6_1, L7_1 = L6_1(L7_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1)
  L2_1 = _UPVALUE2_.OnPreEnterGame
  L2_1()
end

-- Original source =?, lines 885-888.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnMatchReconnect]
GVoiceLogic.OnMatchReconnect = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._OnMatchReconnect"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_._OnPlayerStateMemberInfoListLengthChanged
  L0_1()
end

-- Original source =?, lines 890-904.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_JoinLobbyRoom]
GVoiceLogic.JoinLobbyRoom = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L0_1 = Server
  L0_1 = L0_1.TeamServer
  L1_1 = L0_1
  L0_1 = L0_1.GetTeamId
  L0_1 = L0_1(L1_1)
  L1_1 = Server
  L1_1 = L1_1.TeamServer
  L2_1 = L1_1
  L1_1 = L1_1.GetTeamNum
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_
  L3_1 = "GVoiceLogic._JoinLobbyRoom teamId:"
  L4_1 = L0_1
  L5_1 = " teamNum:"
  L6_1 = L1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  if L0_1 == 0 or L1_1 <= 1 then
    L2_1 = _UPVALUE2_
    L3_1 = "GVoiceLogic._JoinLobbyRoom teamId is 0:"
    L4_1 = L0_1
    L2_1(L3_1, L4_1)
    return
  end
  L2_1 = Server
  L2_1 = L2_1.SDKInfoServer
  L3_1 = L2_1
  L2_1 = L2_1.GetZoneId
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L4_1 = "-"
  L5_1 = L0_1
  L3_1 = L3_1 .. L4_1 .. L5_1
  L4_1 = EGVoiceRoomChannel
  L4_1 = L4_1.Team
  L5_1 = Module
  L5_1 = L5_1.GVoice
  L5_1 = L5_1.Config
  L5_1 = L5_1.EGVoiceRoomType
  L5_1 = L5_1.Lobby
  L6_1 = _UPVALUE1_
  L7_1 = string
  L7_1 = L7_1.format
  L8_1 = "GVoiceLogic._JoinLobbyRoom roomName:%s, roomChannel:%d roomType:%d"
  L9_1 = L3_1
  L10_1 = L4_1
  L11_1 = L5_1
  L7_1, L8_1, L9_1, L10_1, L11_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
  L6_1(L7_1, L8_1, L9_1, L10_1, L11_1)
  L6_1 = _UPVALUE3_.JoinRoom
  L7_1 = L3_1
  L8_1 = L4_1
  L9_1 = L5_1
  L6_1(L7_1, L8_1, L9_1)
end

-- Original source =?, lines 907-921.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_QuitLobbyRoom]
GVoiceLogic.QuitLobbyRoom = function(A0_1)
  local L1_1, L2_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._QuitLobbyRoom"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.IsHD
  L1_1 = L1_1()
  if L1_1 then
  else
    L1_1 = _UPVALUE2_
    if L1_1 ~= nil then
      L1_1 = _UPVALUE2_
      L2_1 = L1_1
      L1_1 = L1_1.ResetButtonType
      L1_1(L2_1)
    end
  end
  L1_1 = _UPVALUE3_.QuitRoomByType
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.GVoice
  L2_1 = L2_1.Config
  L2_1 = L2_1.EGVoiceRoomType
  L2_1 = L2_1.Lobby
  L1_1(L2_1)
end

-- Original source =?, lines 926-941.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_JoinInGameRoom]
GVoiceLogic.JoinInGameRoom = function()
  local L0_1, L1_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.IsInOBMode
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "GVoiceLogic._JoinInGameRoom IsInOBMode"
    L0_1(L1_1)
    return
  end
  L0_1 = _UPVALUE2_.IsCommanderGameMode
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE2_.IsMicrophoneChannelAvailable
    L1_1 = ESpeakingChanel
    L1_1 = L1_1.All
    L0_1 = L0_1(L1_1)
    if L0_1 then
      L0_1 = _UPVALUE2_._JoinInGameRoom_All
      L0_1()
    end
    L0_1 = _UPVALUE2_._JoinInGameRoom_Camp
    L0_1()
    L0_1 = _UPVALUE3_
    L1_1 = "GVoiceLogic._JoinInGameRoom IsCommanderGameMode SetSpeakerButtonType"
    L0_1(L1_1)
    L0_1 = _UPVALUE2_.SetSpeakerButtonType
    L1_1 = EGVoiceButtonType
    L1_1 = L1_1.Camp
    L0_1(L1_1)
  else
    L0_1 = _UPVALUE2_._JoinInGameRoom_All
    L0_1()
  end
end

-- Original source =?, lines 943-981.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_SetMatchGVoiceURL]
GVoiceLogic.SetMatchGVoiceURL = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L0_1 = IsBuildRegionCN
  L0_1 = L0_1()
  if L0_1 then
    return
  end
  L0_1 = _UPVALUE1_
  if L0_1 == nil then
    L0_1 = _UPVALUE2_
    L1_1 = "GVoiceLogic._SetMatchGVoiceURL _gvoiceManager is nil"
    L0_1(L1_1)
    return
  end

  function L0_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L0_2 = nil
    L1_2 = Server
    L1_2 = L1_2.MatchServer
    L2_2 = L1_2
    L1_2 = L1_2.GetDsTeamGVoiceInfo
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = {}
      L3_2 = 0
      L4_2 = ipairs
      L5_2 = L1_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.gvoice_url
        if L9_2 then
          L10_2 = L2_2[L9_2]
          if not L10_2 then
            L10_2 = 0
          end
          L10_2 = L10_2 + 1
          L2_2[L9_2] = L10_2
          L10_2 = L2_2[L9_2]
          if L3_2 < L10_2 then
            L3_2 = L2_2[L9_2]
            L0_2 = L9_2
          end
        end
      end
    else
      L2_2 = _UPVALUE1_
      L3_2 = "GVoiceLogic._SetMatchGVoiceURL findMostFrequentGVoiceUrl gvoiceUrlList is nil"
      L2_2(L3_2)
    end
    return L0_2
  end

  L1_1 = L0_1
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.GetGVoiceURL
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE3_
  L4_1 = "GVoiceLogic._SetMatchGVoiceURL matchUrl:"
  L5_1 = L1_1
  L6_1 = " oldGVoiceUrl:"
  L7_1 = L2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = string
  L3_1 = L3_1.isempty
  L4_1 = L1_1
  L3_1 = L3_1(L4_1)
  if not L3_1 and L2_1 ~= L1_1 then
    L3_1 = _UPVALUE1_
    L4_1 = L3_1
    L3_1 = L3_1.SetGVoiceURL
    L5_1 = L1_1
    L3_1(L4_1, L5_1)
  end
end

-- Original source =?, lines 983-1013.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_JoinInGameRoom_All]
GVoiceLogic.JoinInGameRoom_All = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L0_1 = GetPlayerStateMemberInfoListLength
  L0_1 = L0_1()
  L1_1 = _UPVALUE1_
  L2_1 = "GVoiceLogic._JoinInGameRoom_All len:"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  if L0_1 <= 1 then
    return
  end
  L1_1 = _UPVALUE2_.Server
  L1_1 = L1_1.SDKInfoServer
  L2_1 = L1_1
  L1_1 = L1_1.GetZoneId
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE2_.Server
  L2_1 = L2_1.MatchServer
  L3_1 = L2_1
  L2_1 = L2_1.GetDsRoomId
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.Server
  L3_1 = L3_1.MatchServer
  L4_1 = L3_1
  L3_1 = L3_1.GetDsTeamId
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_.Server
  L4_1 = L4_1.MatchServer
  L5_1 = L4_1
  L4_1 = L4_1.GetCampId
  L4_1 = L4_1(L5_1)
  if L4_1 < 0 then
    L5_1 = _UPVALUE3_
    L6_1 = "GVoiceLogic._JoinInGameRoom_All campId < 0"
    L5_1(L6_1)
    return
  end
  L5_1 = _UPVALUE1_
  L6_1 = "GVoiceLogic._JoinInGameRoom_All dsRoomId:"
  L7_1 = _UPVALUE2_.tostring
  L8_1 = L2_1
  L7_1 = L7_1(L8_1)
  L8_1 = " dsTeamId:"
  L9_1 = _UPVALUE2_.tostring
  L10_1 = L3_1
  L9_1 = L9_1(L10_1)
  L10_1 = " campId:"
  L11_1 = _UPVALUE2_.tostring
  L12_1 = L4_1
  L11_1, L12_1 = L11_1(L12_1)
  L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
  if L2_1 == nil or L3_1 == nil then
    L5_1 = _UPVALUE3_
    L6_1 = "GVoiceLogic._JoinInGameRoom_All dsRoomId dsTeamId nil"
    L5_1(L6_1)
    return
  end
  L5_1 = L1_1
  L6_1 = "-"
  L7_1 = L2_1
  L8_1 = "-"
  L9_1 = L4_1
  L10_1 = "-"
  L11_1 = L3_1
  L5_1 = L5_1 .. L6_1 .. L7_1 .. L8_1 .. L9_1 .. L10_1 .. L11_1
  L6_1 = _UPVALUE2_.EGVoiceRoomChannel
  L6_1 = L6_1.All
  L7_1 = _UPVALUE2_.Module
  L7_1 = L7_1.GVoice
  L7_1 = L7_1.Config
  L7_1 = L7_1.EGVoiceRoomType
  L7_1 = L7_1.InGame
  L8_1 = _SetMatchGVoiceURL
  L8_1()
  L8_1 = JoinRoom
  L9_1 = L5_1
  L10_1 = L6_1
  L11_1 = L7_1
  L8_1(L9_1, L10_1, L11_1)
end

-- Original source =?, lines 1015-1041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_JoinInGameRoom_Camp]
GVoiceLogic.JoinInGameRoom_Camp = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._JoinInGameRoom_Camp"
  L0_1(L1_1)
  L0_1 = false
  _UPVALUE1_ = L0_1
  L0_1 = _UPVALUE2_.IsSelfHasCommanderChannelVoiceAuthority
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE2_._OnCommanderChannelVoiceAuthorityChanged
    L1_1 = true
    L0_1(L1_1)
    L0_1 = _ENV
    L1_1 = "GVoiceLogic._JoinInGameRoom_Camp _bCampChannelEnable"
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE2_.IsCommanderGameMode
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE3_.Server
    L0_1 = L0_1.SDKInfoServer
    L1_1 = L0_1
    L0_1 = L0_1.GetZoneId
    L0_1 = L0_1(L1_1)
    L1_1 = _UPVALUE3_.Server
    L1_1 = L1_1.MatchServer
    L2_1 = L1_1
    L1_1 = L1_1.GetDsRoomId
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE3_.Server
    L2_1 = L2_1.MatchServer
    L3_1 = L2_1
    L2_1 = L2_1.GetDsTeamId
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE3_.Server
    L3_1 = L3_1.MatchServer
    L4_1 = L3_1
    L3_1 = L3_1.GetCampId
    L3_1 = L3_1(L4_1)
    if L3_1 < 0 then
      L4_1 = _UPVALUE4_
      L5_1 = "GVoiceLogic._JoinInGameRoom_Camp campId < 0"
      L4_1(L5_1)
      return
    end
    L4_1 = _ENV
    L5_1 = "GVoiceLogic._JoinInGameRoom_Camp dsRoomId:"
    L6_1 = _UPVALUE3_.tostring
    L7_1 = L1_1
    L6_1 = L6_1(L7_1)
    L7_1 = " dsTeamId:"
    L8_1 = _UPVALUE3_.tostring
    L9_1 = L2_1
    L8_1 = L8_1(L9_1)
    L9_1 = " campId:"
    L10_1 = _UPVALUE3_.tostring
    L11_1 = L3_1
    L10_1, L11_1 = L10_1(L11_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L4_1 = L0_1
    L5_1 = "-"
    L6_1 = L1_1
    L7_1 = "-"
    L8_1 = L3_1
    L4_1 = L4_1 .. L5_1 .. L6_1 .. L7_1 .. L8_1
    L5_1 = _UPVALUE3_.EGVoiceRoomChannel
    L5_1 = L5_1.Camp
    L6_1 = _UPVALUE3_.Module
    L6_1 = L6_1.GVoice
    L6_1 = L6_1.Config
    L6_1 = L6_1.EGVoiceRoomType
    L6_1 = L6_1.InGame
    L7_1 = _UPVALUE2_.JoinRoom
    L8_1 = L4_1
    L9_1 = L5_1
    L10_1 = L6_1
    L7_1(L8_1, L9_1, L10_1)
  end
end

-- Original source =?, lines 1044-1055.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_QuitInGameRoom]
GVoiceLogic.QuitInGameRoom = function(A0_1)
  local L1_1, L2_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = Module
    L1_1 = L1_1.GVoice
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.ResetMute_PC
    L1_1(L2_1)
    L1_1 = _UPVALUE1_
    if L1_1 then
      L1_1 = _UPVALUE1_
      L2_1 = L1_1
      L1_1 = L1_1.ResetForbidAllState
      L1_1(L2_1)
    end
  end
  L1_1 = _UPVALUE2_
  L2_1 = "GVoiceLogic._QuitInGameRoom"
  L1_1(L2_1)
  L1_1 = _UPVALUE3_.QuitRoomByType
  L2_1 = Module
  L2_1 = L2_1.GVoice
  L2_1 = L2_1.Config
  L2_1 = L2_1.EGVoiceRoomType
  L2_1 = L2_1.InGame
  L1_1(L2_1)
end

-- Original source =?, lines 1058-1064.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnRelayConnected]
GVoiceLogic.OnRelayConnected = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._OnRelayConnected"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_
  if L0_1 == nil then
    return
  end
  L0_1 = _UPVALUE1_
  L1_1 = L0_1
  L0_1 = L0_1.HandleReconnect
  L0_1(L1_1)
end

-- Original source =?, lines 1067-1095.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:CheckMicrophonePermission]
GVoiceLogic.CheckMicrophonePermission = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = Module
  L2_1 = L2_1.Permission
  L3_1 = L2_1
  L2_1 = L2_1.IfPermissionGranted
  L4_1 = _UPVALUE1_.RecordAudio
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE2_
    L3_1 = "GVoiceLogic.CheckMicrophonePermission has RecordAudio permission"
    L2_1(L3_1)
    L2_1 = Module
    L2_1 = L2_1.Permission
    L3_1 = L2_1
    L2_1 = L2_1.IfPermissionGranted
    L4_1 = _UPVALUE1_.BlueTooth
    L2_1 = L2_1(L3_1, L4_1)
    if L2_1 then
      L2_1 = _UPVALUE2_
      L3_1 = "GVoiceLogic.CheckMicrophonePermission has BlueTooth permission"
      L2_1(L3_1)
      L2_1 = true
      return L2_1
    else
      L2_1 = PLATFORM_ANDROID
      if L2_1 then
        L2_1 = Facade
        L2_1 = L2_1.ConfigManager
        L3_1 = L2_1
        L2_1 = L2_1.GetBoolean
        L4_1 = "GVoiceRequestBlueTooth"
        L5_1 = false
        L2_1 = L2_1(L3_1, L4_1, L5_1)
        L3_1 = _UPVALUE2_
        L4_1 = "GVoiceLogic.CheckMicrophonePermission no BlueTooth permission bRequestBlueToothPermission:"
        L5_1 = L2_1
        L3_1(L4_1, L5_1)
        if not L2_1 then
          L3_1 = _UPVALUE3_._RequestBlueToothPermission
          L3_1()
          L3_1 = Facade
          L3_1 = L3_1.ConfigManager
          L4_1 = L3_1
          L3_1 = L3_1.SetBoolean
          L5_1 = "GVoiceRequestBlueTooth"
          L6_1 = true
          L3_1(L4_1, L5_1, L6_1)
          L3_1 = false
          return L3_1
        end
      end
      L2_1 = true
      return L2_1
    end
  else
    L2_1 = _UPVALUE2_
    L3_1 = "GVoiceLogic.CheckMicrophonePermission no RecordAudio permission"
    L2_1(L3_1)
    if A0_1 then
      L2_1 = _UPVALUE2_
      L3_1 = "GVoiceLogic.CheckMicrophonePermission no RecordAudio permission and request"
      L2_1(L3_1)
      L2_1 = Module
      L2_1 = L2_1.Permission
      L3_1 = L2_1
      L2_1 = L2_1.AsyncRequestPermissions
      L4_1 = _UPVALUE1_.RecordAudio
      L2_1(L3_1, L4_1)
    end
    L2_1 = false
    return L2_1
  end
end

-- Original source =?, lines 1097-1112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ShowPermissionTips]
GVoiceLogic.ShowPermissionTips = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if not A1_1 then
    return
  end
  L2_1 = Module
  L2_1 = L2_1.Permission
  L3_1 = L2_1
  L2_1 = L2_1.IsFirstTimeRequest
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = "GVoiceLogic.ShowPermissionTips IsFirstTimeRequest"
    L4_1 = tostring
    L5_1 = A0_1
    L4_1, L5_1 = L4_1(L5_1)
    L2_1(L3_1, L4_1, L5_1)
    return
  end
  L2_1 = Module
  L2_1 = L2_1.Permission
  L3_1 = L2_1
  L2_1 = L2_1.GetPermissionJumpSettingDisplayText
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = string
  L3_1 = L3_1.isempty
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "GVoiceLogic.ShowPermissionTips tips isempty"
    L3_1(L4_1)
    return
  end
  L3_1 = Module
  L3_1 = L3_1.CommonTips
  L4_1 = L3_1
  L3_1 = L3_1.ShowSimpleTip
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
end

-- Original source =?, lines 1114-1125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_RequestBlueToothPermission]
GVoiceLogic.RequestBlueToothPermission = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1

  function L0_1()
    local L0_2, L1_2
    L0_2 = _OpenBlueToothMode
    L0_2()
  end

  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Permission
  L2_1 = L1_1
  L1_1 = L1_1.IfPermissionGranted
  L3_1 = _UPVALUE2_.BlueTooth
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L1_1 = _UPVALUE3_
    L2_1 = "GVoiceLogic._RequestBlueToothPermission has BlueTooth permission"
    L1_1(L2_1)
    L1_1 = L0_1
    L1_1()
  else
    L1_1 = _UPVALUE3_
    L2_1 = "GVoiceLogic._RequestBlueToothPermission no BlueTooth permission"
    L1_1(L2_1)
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.Permission
    L2_1 = L1_1
    L1_1 = L1_1.AsyncRequestPermissions
    L3_1 = _UPVALUE2_.BlueTooth
    L4_1 = L0_1
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 1128-1158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_CheckBlueToothState]
GVoiceLogic.CheckBlueToothState = function(A0_1)
  local L1_1
end

-- Original source =?, lines 1160-1175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OpenBlueToothMode]
GVoiceLogic.OpenBlueToothMode = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._OpenBlueToothMode"
  L2_1 = _UPVALUE1_
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE2_.PLATFORM_ANDROID
  if L0_1 then
    L0_1 = _UPVALUE2_.IsBuildRegionCN
    L0_1 = L0_1()
    if L0_1 then
      L0_1 = _UPVALUE1_
      if not L0_1 then
        L0_1 = _UPVALUE2_.Module
        L0_1 = L0_1.Permission
        L1_1 = L0_1
        L0_1 = L0_1.IfPermissionGranted
        L2_1 = _UPVALUE3_.BlueTooth
        L0_1 = L0_1(L1_1, L2_1)
        if L0_1 then
          L0_1 = _UPVALUE4_
          L1_1 = L0_1
          L0_1 = L0_1.GetAudioDeviceConnectionState
          L0_1 = L0_1(L1_1)
          L1_1 = _UPVALUE2_.Module
          L1_1 = L1_1.GVoice
          L1_1 = L1_1.Config
          L1_1 = L1_1.EDeviceConnectionState
          L1_1 = L1_1.Bluetooth
          L1_1 = L1_1 == L0_1
          L2_1 = _ENV
          L3_1 = "GVoiceLogic._OpenBlueToothMode bConnectedBlueTooth:"
          L4_1 = L1_1
          L5_1 = L0_1
          L2_1(L3_1, L4_1, L5_1)
          if L1_1 then
            L2_1 = true
            _UPVALUE1_ = L2_1
            L2_1 = _UPVALUE5_.Invoke
            L3_1 = 9020
            L4_1 = 1
            L5_1 = 0
            L2_1(L3_1, L4_1, L5_1)
          end
        else
          L0_1 = _ENV
          L1_1 = "GVoiceLogic._OpenBlueToothMode but no permission"
          L0_1(L1_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1178-1203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsMicrophoneAvailable]
GVoiceLogic.IsMicrophoneAvailable = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1
  L3_1 = Module
  L3_1 = L3_1.Chat
  L4_1 = L3_1
  L3_1 = L3_1.AllowVoiceUse
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "GVoiceLogic.IsMicrophoneAvailable not AllowVoiceUse"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE2_.CheckAccountGVoicePunish
  L4_1 = A1_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "GVoiceLogic.IsMicrophoneAvailable no CheckAccountGVoicePunish"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE2_.CheckMicrophonePermission
  L4_1 = A0_1
  L5_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L3_1 = _UPVALUE1_
    L4_1 = "GVoiceLogic.IsMicrophoneAvailable no Microphone Permission"
    L3_1(L4_1)
    L3_1 = false
    return L3_1
  end
  L3_1 = _UPVALUE3_
  L4_1 = "GVoiceLogic.IsMicrophoneAvailable"
  L3_1(L4_1)
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 1265-1270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:QuitRoom]
GVoiceLogic.QuitRoom = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 == nil then
    return
  end
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.QuitRoom
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1274-1279.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:QuitRoomByType]
GVoiceLogic.QuitRoomByType = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 == nil then
    return
  end
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.QuitRoomByType
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1282-1287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:QuitAllRoom]
GVoiceLogic.QuitAllRoom = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.QuitAllRoom
  L0_1(L1_1)
end

-- Original source =?, lines 1291-1296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsMicrophoneOpen]
GVoiceLogic.IsMicrophoneOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    L0_1 = false
    return L0_1
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.IsMicrophoneOpen
  return L0_1(L1_1)
end

-- Original source =?, lines 1300-1305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsSpeakerOpen]
GVoiceLogic.IsSpeakerOpen = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    L0_1 = false
    return L0_1
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.IsSpeakerOpen
  return L0_1(L1_1)
end

-- Original source =?, lines 1309-1314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsSpeaking]
GVoiceLogic.IsSpeaking = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    L0_1 = false
    return L0_1
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.IsSpeaking
  return L0_1(L1_1)
end

-- Original source =?, lines 1318-1375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SetMicrophoneButtonType]
GVoiceLogic.SetMicrophoneButtonType = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L3_1 = _ENV
  L4_1 = "GVoiceLogic.SetMicrophoneButtonType"
  L5_1 = A0_1
  L6_1 = A1_1
  L7_1 = A2_1
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = _UPVALUE1_.IsDebugMode
  L3_1 = L3_1()
  if not L3_1 then
    L3_1 = _UPVALUE2_.EGVoiceButtonType
    L3_1 = L3_1.Close
    if A0_1 ~= L3_1 then
      L3_1 = _UPVALUE2_.EGVoiceButtonType
      L3_1 = L3_1.ClosePress
      if A0_1 ~= L3_1 then
        L3_1 = _UPVALUE2_.Facade
        L3_1 = L3_1.GameFlowManager
        L4_1 = L3_1
        L3_1 = L3_1.GetCurrentGameFlow
        L3_1 = L3_1(L4_1)
        L4_1 = _UPVALUE2_.EGameFlowStageType
        L4_1 = L4_1.Game
        L4_1 = L3_1 == L4_1
        L5_1 = _UPVALUE1_.IsMicrophoneAvailable
        L6_1 = true
        L7_1 = L4_1
        L8_1 = false
        L5_1 = L5_1(L6_1, L7_1, L8_1)
        if not L5_1 then
          return
        end
        L5_1 = _UPVALUE2_.EGVoiceButtonType
        L5_1 = L5_1.Team
        if A0_1 ~= L5_1 then
          L5_1 = _UPVALUE2_.EGVoiceButtonType
          L5_1 = L5_1.All
          if A0_1 ~= L5_1 then
            goto lbl_83
          end
        end
        L5_1 = _UPVALUE2_.Module
        L5_1 = L5_1.Chat
        L6_1 = L5_1
        L5_1 = L5_1.CheckIfMinorChatAllowed
        L7_1 = true
        L5_1 = L5_1(L6_1, L7_1)
        if not L5_1 then
          L5_1 = _UPVALUE1_.IsInGame
          L5_1 = L5_1()
          L6_1 = _UPVALUE2_.Server
          L6_1 = L6_1.AccountServer
          L7_1 = L6_1
          L6_1 = L6_1.IsInTeam
          L6_1 = L6_1(L7_1)
          if L6_1 or L5_1 then
            L6_1 = _UPVALUE2_.Module
            L6_1 = L6_1.CommonTips
            L7_1 = L6_1
            L6_1 = L6_1.ShowSimpleTip
            L8_1 = _UPVALUE2_.Module
            L8_1 = L8_1.Chat
            L8_1 = L8_1.Config
            L8_1 = L8_1.Loc
            L8_1 = L8_1.MinorGetAuthorized
            L6_1(L7_1, L8_1)
          end
          return
        end
      end
    end
  end
  ::lbl_83::
  L3_1 = _UPVALUE3_
  if L3_1 ~= nil then
    L3_1 = _UPVALUE3_
    L4_1 = L3_1
    L3_1 = L3_1.SetMicrophoneButtonType
    L5_1 = A0_1
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE1_.IsPressButtonType
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE2_.loginfo
    L4_1 = "GVoiceLogic.SetMicrophoneButtonType reset press state"
    L3_1(L4_1)
    L3_1 = _UPVALUE1_.SetMicrophoneButtonPress
    L4_1 = false
    L3_1(L4_1)
  end
  L3_1 = _UPVALUE1_.GetRoomChannelFromButtonType
  L4_1 = A0_1
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE2_.Module
  L4_1 = L4_1.GVoice
  L4_1 = L4_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.SetSpeakerRoomChannel
  L6_1 = L3_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE4_.GetPlayerController
  L5_1 = _UPVALUE2_.GetWorld
  L5_1 = L5_1()
  L6_1 = 0
  L4_1 = L4_1(L5_1, L6_1)
  L5_1 = _UPVALUE2_.isvalid
  L6_1 = L4_1
  L5_1 = L5_1(L6_1)
  if L5_1 then
    L6_1 = L4_1
    L5_1 = L4_1.GetPawn
    L5_1 = L5_1(L6_1)
    L6_1 = _UPVALUE2_.isvalid
    L7_1 = L5_1
    L6_1 = L6_1(L7_1)
    if L6_1 then
      L6_1 = L5_1.NotifyMicStateChange
      if L6_1 ~= nil then
        L7_1 = L5_1
        L6_1 = L5_1.NotifyMicStateChange
        L8_1 = A0_1
        L6_1(L7_1, L8_1)
      end
    end
  end
  L5_1 = _UPVALUE2_.Module
  L5_1 = L5_1.GVoice
  L5_1 = L5_1.Config
  L5_1 = L5_1.Events
  L5_1 = L5_1.evtMicrophoneButtonTypeChange
  L6_1 = L5_1
  L5_1 = L5_1.Invoke
  L7_1 = A0_1
  L5_1(L6_1, L7_1)
  L5_1 = _UPVALUE1_._OnInGameMicrophoneButtonTypeChange
  L6_1 = A0_1
  L5_1(L6_1)
  L5_1 = _UPVALUE2_.Module
  L5_1 = L5_1.GVoice
  L5_1 = L5_1.Field
  L5_1 = L5_1._microphoneButtonType
  if L5_1 then
    L5_1 = _UPVALUE2_.Module
    L5_1 = L5_1.GVoice
    L5_1 = L5_1.Field
    L5_1 = L5_1._microphoneButtonType
    if L5_1 ~= A0_1 then
      L5_1 = _UPVALUE2_.Module
      L5_1 = L5_1.GVoice
      L5_1._micState = 3
    end
  end
  L5_1 = _UPVALUE2_.IsHD
  L5_1 = L5_1()
  if L5_1 and not A1_1 then
    L5_1 = _UPVALUE2_.EGVoiceButtonType
    L5_1 = L5_1.MossPress
    if A0_1 ~= L5_1 then
      L5_1 = _UPVALUE1_.ApplyMicrophoneButtonTypeSetting
      L6_1 = A0_1
      L5_1(L6_1)
    end
  end
  L5_1 = _UPVALUE1_.SyncMicrophoneButtonTypeToSpeaker
  L6_1 = A0_1
  L7_1 = A1_1
  L5_1(L6_1, L7_1)
end

-- Original source =?, lines 1378-1391.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SyncMicrophoneButtonTypeToSpeaker]
GVoiceLogic.SyncMicrophoneButtonTypeToSpeaker = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L2_1 = EGVoiceButtonType
  L2_1 = L2_1.MossPress
  if A0_1 ~= L2_1 then
    L2_1 = _UPVALUE1_.GetSpeakerButtonType
    L2_1 = L2_1()
    L3_1 = _UPVALUE1_.ConvertPressButtonTypeToNormal
    L4_1 = A0_1
    L3_1 = L3_1(L4_1)
    A0_1 = L3_1
    L3_1 = EGVoiceButtonType
    L3_1 = L3_1.Close
    if A0_1 ~= L3_1 and L2_1 < A0_1 then
      L3_1 = EGVoiceButtonType
      L3_1 = L3_1.Team
      if A0_1 == L3_1 then
        L3_1 = EGVoiceButtonType
        A0_1 = L3_1.All
      end
      L3_1 = _UPVALUE2_
      L4_1 = "GVoiceLogic.SetMicrophoneButtonType speakerButtonType:"
      L5_1 = L2_1
      L6_1 = " microphoneButtonType:"
      L7_1 = A0_1
      L3_1(L4_1, L5_1, L6_1, L7_1)
      L3_1 = _UPVALUE1_.SetSpeakerButtonType
      L4_1 = A0_1
      L5_1 = A1_1
      L3_1(L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 1395-1400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetMicrophoneButtonType]
GVoiceLogic.GetMicrophoneButtonType = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    L0_1 = 0
    return L0_1
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.GetMicrophoneButtonType
  return L0_1(L1_1)
end

-- Original source =?, lines 1404-1411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetMicrophoneRoomChannel]
GVoiceLogic.GetMicrophoneRoomChannel = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.GVoice
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetMicrophoneRoomChannel
  L0_1 = L0_1(L1_1)
  if L0_1 == nil then
    L1_1 = _UPVALUE1_.GetRoomChannelFromButtonType
    L2_1 = _UPVALUE1_.GetMicrophoneButtonType
    L2_1, L3_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1)
    L0_1 = L1_1
    L1_1 = Module
    L1_1 = L1_1.GVoice
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.SetMicrophoneRoomChannel
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
  return L0_1
end

-- Original source =?, lines 1415-1439.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SetSpeakerButtonType]
GVoiceLogic.SetSpeakerButtonType = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = GetMicrophoneButtonType
  L2_1 = L2_1()
  L3_1 = ConvertPressButtonTypeToNormal
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if A0_1 < L3_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "GVoiceLogic.SetSpeakerButtonType speakerButtonType:"
    L6_1 = A0_1
    L7_1 = " microphoneButtonType:"
    L8_1 = L2_1
    L9_1 = " convertMicrophoneButtonType:"
    L10_1 = L3_1
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
    L4_1 = _UPVALUE2_.Module
    L4_1 = L4_1.GVoice
    L5_1 = L4_1
    L4_1 = L4_1.GetButtonText
    L6_1 = L2_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = _UPVALUE2_.Module
    L5_1 = L5_1.GVoice
    L6_1 = L5_1
    L5_1 = L5_1.GetButtonText
    L7_1 = A0_1
    L5_1 = L5_1(L6_1, L7_1)
    L6_1 = _UPVALUE2_.Module
    L6_1 = L6_1.GVoice
    L6_1 = L6_1.Config
    L6_1 = L6_1.Loc
    L6_1 = L6_1.SpeakerChannelChangeTips
    L7_1 = _UPVALUE2_.Module
    L7_1 = L7_1.CommonTips
    L8_1 = L7_1
    L7_1 = L7_1.ShowSimpleTip
    L9_1 = L6_1
    L7_1(L8_1, L9_1)
    return
  end
  L4_1 = _UPVALUE3_
  if L4_1 ~= nil then
    L4_1 = _UPVALUE3_
    L5_1 = L4_1
    L4_1 = L4_1.SetSpeakerButtonType
    L6_1 = A0_1
    L4_1(L5_1, L6_1)
  end
  L4_1 = GetRoomChannelFromButtonType
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE2_.Module
  L5_1 = L5_1.GVoice
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.SetSpeakerRoomChannel
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
  L5_1 = _UPVALUE2_.Module
  L5_1 = L5_1.GVoice
  L5_1 = L5_1.Config
  L5_1 = L5_1.Events
  L5_1 = L5_1.evtSpeakerButtonTypeChange
  L6_1 = L5_1
  L5_1 = L5_1.Invoke
  L7_1 = A0_1
  L5_1(L6_1, L7_1)
  L5_1 = _UPVALUE2_.IsHD
  L5_1 = L5_1()
  if L5_1 and not A1_1 then
    L5_1 = ApplySpeakereButtonTypeSetting
    L6_1 = A0_1
    L5_1(L6_1)
  end
  L5_1 = CloseSpeakerListPanel
  L5_1()
end

-- Original source =?, lines 1443-1448.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetSpeakerButtonType]
GVoiceLogic.GetSpeakerButtonType = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    L0_1 = 0
    return L0_1
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.GetSpeakerButtonType
  return L0_1(L1_1)
end

-- Original source =?, lines 1452-1459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetSpeakerRoomChannel]
GVoiceLogic.GetSpeakerRoomChannel = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = Module
  L0_1 = L0_1.GVoice
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetSpeakerRoomChannel
  L0_1 = L0_1(L1_1)
  if L0_1 == nil then
    L1_1 = _UPVALUE1_.GetRoomChannelFromButtonType
    L2_1 = _UPVALUE1_.GetSpeakerButtonType
    L2_1, L3_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1)
    L0_1 = L1_1
    L1_1 = Module
    L1_1 = L1_1.GVoice
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.SetSpeakerRoomChannel
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
  end
  return L0_1
end

-- Original source =?, lines 1463-1472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsPressButtonType]
GVoiceLogic.IsPressButtonType = function(A0_1)
  local L1_1
  L1_1 = EGVoiceButtonType
  L1_1 = L1_1.ClosePress
  if A0_1 ~= L1_1 then
    L1_1 = EGVoiceButtonType
    L1_1 = L1_1.MossPress
    if A0_1 ~= L1_1 then
      L1_1 = EGVoiceButtonType
      L1_1 = L1_1.TeamPress
      if A0_1 ~= L1_1 then
        L1_1 = EGVoiceButtonType
        L1_1 = L1_1.AllPress
        if A0_1 ~= L1_1 then
          L1_1 = EGVoiceButtonType
          L1_1 = L1_1.CampPress
          if A0_1 ~= L1_1 then
            goto lbl_23
          end
        end
      end
    end
  end
  L1_1 = true
  do return L1_1 end
  ::lbl_23::
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 1475-1481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetRoomChannelFromButtonType]
GVoiceLogic.GetRoomChannelFromButtonType = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 == nil then
    L1_1 = 0
    return L1_1
  end
  if not A0_1 then
    A0_1 = 0
  end
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetRoomChannelFromButtonType
  L3_1 = A0_1
  return L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1485-1496.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ConvertPressButtonTypeToNormal]
GVoiceLogic.ConvertPressButtonTypeToNormal = function(A0_1)
  local L1_1
  L1_1 = EGVoiceButtonType
  L1_1 = L1_1.ClosePress
  if A0_1 == L1_1 then
    L1_1 = EGVoiceButtonType
    A0_1 = L1_1.Close
  else
    L1_1 = EGVoiceButtonType
    L1_1 = L1_1.TeamPress
    if A0_1 == L1_1 then
      L1_1 = EGVoiceButtonType
      A0_1 = L1_1.Team
    else
      L1_1 = EGVoiceButtonType
      L1_1 = L1_1.AllPress
      if A0_1 == L1_1 then
        L1_1 = EGVoiceButtonType
        A0_1 = L1_1.All
      else
        L1_1 = EGVoiceButtonType
        L1_1 = L1_1.CampPress
        if A0_1 == L1_1 then
          L1_1 = EGVoiceButtonType
          A0_1 = L1_1.Camp
        end
      end
    end
  end
  return A0_1
end

-- Original source =?, lines 1500-1541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SetMicrophoneButtonPress]
GVoiceLogic.SetMicrophoneButtonPress = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic.SetMicrophoneButtonPress bPress:"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = A0_1
  L3_1, L4_1, L5_1, L6_1, L7_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  L1_1 = _UPVALUE2_.GetMicrophoneButtonType
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_.EGVoiceButtonType
  L2_1 = L2_1.MossPress
  if L1_1 == L2_1 then
    if A0_1 then
      L1_1 = _UPVALUE1_.Module
      L1_1 = L1_1.GVoice
      L2_1 = L1_1
      L1_1 = L1_1.StartRecording
      L1_1(L2_1)
    else
      L1_1 = _UPVALUE1_.Module
      L1_1 = L1_1.GVoice
      L2_1 = L1_1
      L1_1 = L1_1.StopRecording
      L1_1(L2_1)
    end
    return
  end
  L1_1 = _UPVALUE2_.IsPressButtonType
  L2_1 = _UPVALUE2_.GetMicrophoneButtonType
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
  if not L1_1 then
    L1_1 = _ENV
    L2_1 = "GVoiceLogic.SetMicrophoneButtonPress not press type bPress:"
    L3_1 = _UPVALUE1_.tostring
    L4_1 = A0_1
    L3_1, L4_1, L5_1, L6_1, L7_1 = L3_1(L4_1)
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1)
    return
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCurrentGameFlow
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE2_.IsInGame
  L2_1 = L2_1()
  if A0_1 == true then
    L3_1 = _UPVALUE1_.Server
    L3_1 = L3_1.AccountServer
    L4_1 = L3_1
    L3_1 = L3_1.IsInTeam
    L3_1 = L3_1(L4_1)
    if L3_1 or L2_1 then
      L3_1 = _UPVALUE1_.Module
      L3_1 = L3_1.Chat
      L4_1 = L3_1
      L3_1 = L3_1.CheckIfMinorChatAllowed
      L5_1 = true
      L3_1 = L3_1(L4_1, L5_1)
      if not L3_1 then
        L3_1 = _UPVALUE1_.Module
        L3_1 = L3_1.CommonTips
        L4_1 = L3_1
        L3_1 = L3_1.ShowSimpleTip
        L5_1 = _UPVALUE1_.Module
        L5_1 = L5_1.Chat
        L5_1 = L5_1.Config
        L5_1 = L5_1.Loc
        L5_1 = L5_1.MinorGetAuthorized
        L3_1(L4_1, L5_1)
        return
      end
    end
  end
  L3_1 = _UPVALUE3_
  if L3_1 then
    L3_1 = _UPVALUE3_
    L4_1 = L3_1
    L3_1 = L3_1.SetMicrophoneButtonPress
    L5_1 = A0_1
    L3_1(L4_1, L5_1)
  end
  _UPVALUE4_ = A0_1
  L3_1 = _UPVALUE2_._OnInGameMicrophoneButtonTypeChange
  L4_1 = _UPVALUE2_.GetMicrophoneButtonType
  L4_1, L5_1, L6_1, L7_1 = L4_1()
  L3_1(L4_1, L5_1, L6_1, L7_1)
  if not A0_1 then
    L3_1 = _UPVALUE2_.UpdateSpeakerListPanel
    L4_1 = "press_fake"
    L5_1 = _UPVALUE2_.GetMicrophoneRoomChannel
    L5_1 = L5_1()
    L6_1 = _UPVALUE1_.Server
    L6_1 = L6_1.SDKInfoServer
    L7_1 = L6_1
    L6_1 = L6_1.GetOpenIdStr
    L6_1 = L6_1(L7_1)
    L7_1 = false
    L3_1(L4_1, L5_1, L6_1, L7_1)
  else
  end
  L3_1 = _UPVALUE2_._OnGVoiceSpeakStateChange
  L4_1 = A0_1
  L3_1(L4_1)
end

-- Original source =?, lines 1545-1550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SetMicrophoneVolume]
GVoiceLogic.SetMicrophoneVolume = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 == nil then
    return
  end
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.SetMicrophoneVolume
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1554-1559.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SetSpeakerVolume]
GVoiceLogic.SetSpeakerVolume = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 == nil then
    return
  end
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.SetSpeakerVolume
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1564-1571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SetRoomMemberVolume]
GVoiceLogic.SetRoomMemberVolume = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  if L2_1 == nil then
    return
  end
  L2_1 = _UPVALUE1_.OpenIdToString
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  A0_1 = L2_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetRoomMemberVolume
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.GVoice
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.SetRoomMemberVolume
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1576-1596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetRoomMemberVolume]
GVoiceLogic.GetRoomMemberVolume = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  if L1_1 == nil then
    L1_1 = 0
    return L1_1
  end
  L1_1 = _UPVALUE1_.OpenIdToString
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  A0_1 = L1_1
  L1_1 = _UPVALUE2_.Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetRoomMemberVolume
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 < 0 then
    L2_1 = _UPVALUE2_.Module
    L2_1 = L2_1.GVoice
    L2_1 = L2_1.Field
    L3_1 = L2_1
    L2_1 = L2_1.SetRoomMemberVolume
    L4_1 = A0_1
    L5_1 = _UPVALUE3_
    L2_1(L3_1, L4_1, L5_1)
    L1_1 = _UPVALUE3_
  end
  return L1_1
end

-- Original source =?, lines 1599-1611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_SetupSettingButtonType]
GVoiceLogic.SetupSettingButtonType = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = IsHD
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE1_
  if L0_1 == nil then
    return
  end
  L0_1 = _UPVALUE2_.GetSettingMicrophoneButtonType
  L0_1 = L0_1()
  L1_1 = _UPVALUE2_.GetSettingSpeakerButtonType
  L1_1 = L1_1()
  L2_1 = _UPVALUE3_
  L3_1 = "GVoiceLogic._SetupSettingButtonType settingMicrophoneButtonType:"
  L4_1 = L0_1
  L5_1 = " settingSpeakerButtonType:"
  L6_1 = L1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE2_.SetMicrophoneButtonType
  L3_1 = L0_1
  L2_1(L3_1)
  L2_1 = _UPVALUE2_.SetSpeakerButtonType
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 1614-1619.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetSettingMicrophoneButtonType]
GVoiceLogic.GetSettingMicrophoneButtonType = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Module
  L0_1 = L0_1.SystemSetting
  L1_1 = L0_1
  L0_1 = L0_1.GetDataByIDHD
  L2_1 = "SpeakingChanel"
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = Module
  L1_1 = L1_1.SystemSetting
  L2_1 = L1_1
  L1_1 = L1_1.GetDataByIDHD
  L3_1 = "MicrophoneButtonType"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_.ConvertSettingTypeToMicrophoneButtonType
  L3_1 = L0_1
  L4_1 = L1_1
  L2_1 = L2_1(L3_1, L4_1)
  return L2_1
end

-- Original source =?, lines 1622-1628.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ApplyMicrophoneButtonTypeSetting]
GVoiceLogic.ApplyMicrophoneButtonTypeSetting = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = ConvertMicrophoneButtonTypeToSettingType
  L2_1 = A0_1
  L1_1, L2_1 = L1_1(L2_1)
  L3_1 = _UPVALUE1_
  L4_1 = "GVoiceLogic.ApplyMicrophoneButtonTypeSetting channel:"
  L5_1 = L1_1
  L6_1 = " pressType:"
  L7_1 = L2_1
  L8_1 = " buttonType:"
  L9_1 = A0_1
  L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.SystemSetting
  L4_1 = L3_1
  L3_1 = L3_1.SetDataByIDHD
  L5_1 = "SpeakingChanel"
  L6_1 = L1_1
  L7_1 = true
  L3_1(L4_1, L5_1, L6_1, L7_1)
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.SystemSetting
  L4_1 = L3_1
  L3_1 = L3_1.SetDataByIDHD
  L5_1 = "MicrophoneButtonType"
  L6_1 = L2_1
  L7_1 = true
  L3_1(L4_1, L5_1, L6_1, L7_1)
end

-- Original source =?, lines 1631-1658.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ConvertMicrophoneButtonTypeToSettingType]
GVoiceLogic.ConvertMicrophoneButtonTypeToSettingType = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = ESpeakingChanel
  L1_1 = L1_1.Team
  L2_1 = EMicrophoneButtonType
  L2_1 = L2_1.Press
  L3_1 = EGVoiceButtonType
  L3_1 = L3_1.Team
  if A0_1 == L3_1 then
    L3_1 = ESpeakingChanel
    L1_1 = L3_1.Team
    L3_1 = EMicrophoneButtonType
    L2_1 = L3_1.Always
  else
    L3_1 = EGVoiceButtonType
    L3_1 = L3_1.TeamPress
    if A0_1 == L3_1 then
      L3_1 = ESpeakingChanel
      L1_1 = L3_1.Team
      L3_1 = EMicrophoneButtonType
      L2_1 = L3_1.Press
    else
      L3_1 = EGVoiceButtonType
      L3_1 = L3_1.All
      if A0_1 == L3_1 then
        L3_1 = ESpeakingChanel
        L1_1 = L3_1.All
        L3_1 = EMicrophoneButtonType
        L2_1 = L3_1.Always
      else
        L3_1 = EGVoiceButtonType
        L3_1 = L3_1.AllPress
        if A0_1 == L3_1 then
          L3_1 = ESpeakingChanel
          L1_1 = L3_1.All
          L3_1 = EMicrophoneButtonType
          L2_1 = L3_1.Press
        else
          L3_1 = EGVoiceButtonType
          L3_1 = L3_1.Camp
          if A0_1 == L3_1 then
            L3_1 = ESpeakingChanel
            L1_1 = L3_1.Camp
            L3_1 = EMicrophoneButtonType
            L2_1 = L3_1.Always
          else
            L3_1 = EGVoiceButtonType
            L3_1 = L3_1.CampPress
            if A0_1 == L3_1 then
              L3_1 = ESpeakingChanel
              L1_1 = L3_1.Camp
              L3_1 = EMicrophoneButtonType
              L2_1 = L3_1.Press
            else
              L3_1 = EGVoiceButtonType
              L3_1 = L3_1.Close
              if A0_1 == L3_1 then
                L3_1 = Module
                L3_1 = L3_1.SystemSetting
                L4_1 = L3_1
                L3_1 = L3_1.GetDataByIDHD
                L5_1 = "SpeakingChanel"
                L3_1 = L3_1(L4_1, L5_1)
                L1_1 = L3_1
                L3_1 = EMicrophoneButtonType
                L2_1 = L3_1.Close
              end
            end
          end
        end
      end
    end
  end
  L3_1 = L1_1
  L4_1 = L2_1
  return L3_1, L4_1
end

-- Original source =?, lines 1661-1681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ConvertSettingTypeToMicrophoneButtonType]
GVoiceLogic.ConvertSettingTypeToMicrophoneButtonType = function(A0_1, A1_1)
  local L2_1, L3_1
  L2_1 = EGVoiceButtonType
  L2_1 = L2_1.Close
  L3_1 = EMicrophoneButtonType
  L3_1 = L3_1.Always
  if A1_1 == L3_1 then
    L3_1 = ESpeakingChanel
    L3_1 = L3_1.Team
    if A0_1 == L3_1 then
      L3_1 = EGVoiceButtonType
      L2_1 = L3_1.Team
    else
      L3_1 = ESpeakingChanel
      L3_1 = L3_1.All
      if A0_1 == L3_1 then
        L3_1 = EGVoiceButtonType
        L2_1 = L3_1.All
      else
        L3_1 = ESpeakingChanel
        L3_1 = L3_1.Camp
        if A0_1 == L3_1 then
          L3_1 = EGVoiceButtonType
          L2_1 = L3_1.Camp
        end
      end
    end
  else
    L3_1 = EMicrophoneButtonType
    L3_1 = L3_1.Press
    if A1_1 == L3_1 then
      L3_1 = ESpeakingChanel
      L3_1 = L3_1.Team
      if A0_1 == L3_1 then
        L3_1 = EGVoiceButtonType
        L2_1 = L3_1.TeamPress
      else
        L3_1 = ESpeakingChanel
        L3_1 = L3_1.All
        if A0_1 == L3_1 then
          L3_1 = EGVoiceButtonType
          L2_1 = L3_1.AllPress
        else
          L3_1 = ESpeakingChanel
          L3_1 = L3_1.Camp
          if A0_1 == L3_1 then
            L3_1 = EGVoiceButtonType
            L2_1 = L3_1.CampPress
          end
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 1684-1688.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetSettingSpeakerButtonType]
GVoiceLogic.GetSettingSpeakerButtonType = function()
  local L0_1, L1_1, L2_1
  L0_1 = Module
  L0_1 = L0_1.SystemSetting
  L1_1 = L0_1
  L0_1 = L0_1.GetDataByIDHD
  L2_1 = "ListeningChanel"
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_.ConvertSettingTypeToSpeakerButtonType
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  return L1_1
end

-- Original source =?, lines 1691-1696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ApplySpeakereButtonTypeSetting]
GVoiceLogic.ApplySpeakereButtonTypeSetting = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = ConvertSpeakerButtonTypeToSettingType
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_
  L3_1 = "GVoiceLogic.ApplySpeakereButtonTypeSetting channel:"
  L4_1 = L1_1
  L5_1 = " buttonType:"
  L6_1 = A0_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.SystemSetting
  L3_1 = L2_1
  L2_1 = L2_1.SetDataByIDHD
  L4_1 = "ListeningChanel"
  L5_1 = L1_1
  L6_1 = true
  L2_1(L3_1, L4_1, L5_1, L6_1)
end

-- Original source =?, lines 1699-1715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ConvertSpeakerButtonTypeToSettingType]
GVoiceLogic.ConvertSpeakerButtonTypeToSettingType = function(A0_1)
  local L1_1, L2_1
  L1_1 = EListenChanel
  L1_1 = L1_1.Close
  L2_1 = EGVoiceButtonType
  L2_1 = L2_1.Team
  if A0_1 == L2_1 then
    L2_1 = EListenChanel
    L1_1 = L2_1.Team
  else
    L2_1 = EGVoiceButtonType
    L2_1 = L2_1.TeamPress
    if A0_1 == L2_1 then
      L2_1 = EListenChanel
      L1_1 = L2_1.Team
    else
      L2_1 = EGVoiceButtonType
      L2_1 = L2_1.All
      if A0_1 == L2_1 then
        L2_1 = EListenChanel
        L1_1 = L2_1.All
      else
        L2_1 = EGVoiceButtonType
        L2_1 = L2_1.AllPress
        if A0_1 == L2_1 then
          L2_1 = EListenChanel
          L1_1 = L2_1.All
        else
          L2_1 = EGVoiceButtonType
          L2_1 = L2_1.Camp
          if A0_1 == L2_1 then
            L2_1 = EListenChanel
            L1_1 = L2_1.Camp
          else
            L2_1 = EGVoiceButtonType
            L2_1 = L2_1.CampPress
            if A0_1 == L2_1 then
              L2_1 = EListenChanel
              L1_1 = L2_1.Camp
            end
          end
        end
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 1718-1726.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ConvertSettingTypeToSpeakerButtonType]
GVoiceLogic.ConvertSettingTypeToSpeakerButtonType = function(A0_1)
  local L1_1, L2_1
  L1_1 = EGVoiceButtonType
  L1_1 = L1_1.Close
  L2_1 = EListenChanel
  L2_1 = L2_1.All
  if A0_1 == L2_1 then
    L2_1 = EGVoiceButtonType
    L1_1 = L2_1.All
  else
    L2_1 = EListenChanel
    L2_1 = L2_1.Camp
    if A0_1 == L2_1 then
      L2_1 = EGVoiceButtonType
      L1_1 = L2_1.Camp
    end
  end
  return L1_1
end

-- Original source =?, lines 1729-1737.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_SetupSettingVolume]
GVoiceLogic.SetupSettingVolume = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.SystemSetting
  L1_1 = L0_1
  L0_1 = L0_1.GetMicrophoneVolume
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L0_1 = _UPVALUE2_
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.SystemSetting
  L2_1 = L1_1
  L1_1 = L1_1.GetSpeakerVolume
  L1_1 = L1_1(L2_1)
  if not L1_1 then
    L1_1 = _UPVALUE2_
  end
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetMicrophoneVolume
  L4_1 = L0_1
  L2_1(L3_1, L4_1)
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SetSpeakerVolume
  L4_1 = L1_1
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 1744-1749.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:StartRecording]
GVoiceLogic.StartRecording = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.StartRecording
  L0_1(L1_1)
end

-- Original source =?, lines 1752-1757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:StopRecording]
GVoiceLogic.StopRecording = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.StopRecording
  L0_1(L1_1)
end

-- Original source =?, lines 1760-1765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:UploadRecordedFile]
GVoiceLogic.UploadRecordedFile = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.UploadRecordedFile
  L0_1(L1_1)
end

-- Original source =?, lines 1769-1774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:DownloadRecordedFile]
GVoiceLogic.DownloadRecordedFile = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 == nil then
    return
  end
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.DownloadRecordedFile
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1778-1783.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:PlayRecordedFile]
GVoiceLogic.PlayRecordedFile = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 == nil then
    return
  end
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.PlayRecordedFile
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1786-1791.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:StopPlayRecordFile]
GVoiceLogic.StopPlayRecordFile = function()
  local L0_1, L1_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.StopPlayRecordFile
  L0_1(L1_1)
end

-- Original source =?, lines 1794-1799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:TextTranslate]
GVoiceLogic.TextTranslate = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L4_1 = _ENV
  if L4_1 == nil then
    return
  end
  L4_1 = _ENV
  L5_1 = L4_1
  L4_1 = L4_1.TextTranslate
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = A2_1
  L9_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 1804-1809.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SendMessageToMossAI]
GVoiceLogic.SendMessageToMossAI = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  if L2_1 == nil then
    return
  end
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.SendMessageToMossAI
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1814-1827.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnToggleMicrophone_PC]
GVoiceLogic.OnToggleMicrophone_PC = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = Module
  L0_1 = L0_1.SystemSetting
  L1_1 = L0_1
  L0_1 = L0_1.GetDataByIDHD
  L2_1 = "MicrophoneButtonType"
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = 0
  end
  L1_1 = L0_1 + 1
  L2_1 = table
  L2_1 = L2_1.nums
  L3_1 = EMicrophoneButtonType
  L2_1 = L2_1(L3_1)
  L1_1 = L1_1 % L2_1
  L2_1 = _UPVALUE1_
  L3_1 = "GVoiceLogic.OnToggleMicrophone_PC pressType:"
  L4_1 = L0_1
  L5_1 = " nextPressType:"
  L6_1 = L1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = Module
  L2_1 = L2_1.SystemSetting
  L3_1 = L2_1
  L2_1 = L2_1.SetDataByIDHD
  L4_1 = "MicrophoneButtonType"
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = EMicrophoneButtonType
  L2_1 = L2_1.Close
  if L1_1 == L2_1 then
    L2_1 = Module
    L2_1 = L2_1.CommonTips
    L3_1 = L2_1
    L2_1 = L2_1.ShowSimpleTip
    L4_1 = Module
    L4_1 = L4_1.GVoice
    L4_1 = L4_1.Config
    L4_1 = L4_1.Loc
    L4_1 = L4_1.GVoiceChangeMicType_Close_HD
    L2_1(L3_1, L4_1)
  else
    L2_1 = EMicrophoneButtonType
    L2_1 = L2_1.Press
    if L1_1 == L2_1 then
      L2_1 = Module
      L2_1 = L2_1.CommonTips
      L3_1 = L2_1
      L2_1 = L2_1.ShowSimpleTip
      L4_1 = Module
      L4_1 = L4_1.GVoice
      L4_1 = L4_1.Config
      L4_1 = L4_1.Loc
      L4_1 = L4_1.GVoiceChangeMicType_Press_HD
      L2_1(L3_1, L4_1)
    else
      L2_1 = EMicrophoneButtonType
      L2_1 = L2_1.Always
      if L1_1 == L2_1 then
        L2_1 = Module
        L2_1 = L2_1.CommonTips
        L3_1 = L2_1
        L2_1 = L2_1.ShowSimpleTip
        L4_1 = Module
        L4_1 = L4_1.GVoice
        L4_1 = L4_1.Config
        L4_1 = L4_1.Loc
        L4_1 = L4_1.GVoiceChangeMicType_Open_HD
        L2_1(L3_1, L4_1)
      end
    end
  end
end

-- Original source =?, lines 1829-1838.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsMicrophoneChannelAvailable]
GVoiceLogic.IsMicrophoneChannelAvailable = function(A0_1)
  local L1_1, L2_1
  L1_1 = ESpeakingChanel
  L1_1 = L1_1.Camp
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE1_
    if L1_1 then
      L1_1 = _UPVALUE2_.IsCommanderGameMode
      L1_1 = L1_1()
    end
    return L1_1
  else
    L1_1 = ESpeakingChanel
    L1_1 = L1_1.All
    if A0_1 == L1_1 then
      L1_1 = _UPVALUE2_.IsCommanderGameMode
      L1_1 = L1_1()
      if L1_1 then
        L1_1 = _UPVALUE3_
        if L1_1 then
          L1_1 = _UPVALUE3_
          L2_1 = _UPVALUE4_.PreMatch
          L1_1 = L1_1 >= L2_1
        end
        return L1_1
      end
    end
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 1840-1842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsCampChannelEnable]
GVoiceLogic.IsCampChannelEnable = function()
  local L0_1, L1_1
  L0_1 = IsMicrophoneChannelAvailable
  L1_1 = _UPVALUE1_.ESpeakingChanel
  L1_1 = L1_1.Camp
  return L0_1(L1_1)
end

-- Original source =?, lines 1850-1889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnToggleMicrophoneRoomChannel_PC]
GVoiceLogic.OnToggleMicrophoneRoomChannel_PC = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L0_1 = Module
  L0_1 = L0_1.SystemSetting
  L1_1 = L0_1
  L0_1 = L0_1.GetDataByIDHD
  L2_1 = "SpeakingChanel"
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = 0
  end
  L1_1 = 1
  L2_1 = ipairs
  L3_1 = _UPVALUE1_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    if L6_1 == L0_1 then
      L1_1 = L5_1
      break
    end
  end
  L2_1 = _UPVALUE1_
  L2_1 = #L2_1
  L3_1 = L0_1
  L4_1 = 1
  L5_1 = L2_1
  L6_1 = 1
  for L7_1 = L4_1, L5_1, L6_1 do
    L8_1 = L1_1 + L7_1
    L8_1 = L8_1 - 1
    L8_1 = L8_1 % L2_1
    L8_1 = L8_1 + 1
    L9_1 = _UPVALUE1_[L8_1]
    L10_1 = _UPVALUE2_.IsMicrophoneChannelAvailable
    L11_1 = L9_1
    L10_1 = L10_1(L11_1)
    if L10_1 then
      L3_1 = L9_1
      break
    else
      L10_1 = _UPVALUE3_
      L11_1 = "GVoiceLogic.OnToggleMicrophoneRoomChannel_PC not IsMicrophoneChannelAvailable:"
      L12_1 = L9_1
      L10_1(L11_1, L12_1)
    end
  end
  L4_1 = _UPVALUE3_
  L5_1 = "GVoiceLogic.OnToggleMicrophoneRoomChannel_PC speakingChanel:"
  L6_1 = L0_1
  L7_1 = " nextSpeakingChanel:"
  L8_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = Module
  L4_1 = L4_1.SystemSetting
  L5_1 = L4_1
  L4_1 = L4_1.SetDataByIDHD
  L6_1 = "SpeakingChanel"
  L7_1 = L3_1
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = ESpeakingChanel
  L4_1 = L4_1.Close
  if L3_1 == L4_1 then
    L4_1 = Module
    L4_1 = L4_1.CommonTips
    L5_1 = L4_1
    L4_1 = L4_1.ShowSimpleTip
    L6_1 = Module
    L6_1 = L6_1.GVoice
    L6_1 = L6_1.Config
    L6_1 = L6_1.Loc
    L6_1 = L6_1.GVoiceChangeMicChannel_Close_HD
    L4_1(L5_1, L6_1)
  else
    L4_1 = ESpeakingChanel
    L4_1 = L4_1.Team
    if L3_1 == L4_1 then
      L4_1 = Module
      L4_1 = L4_1.CommonTips
      L5_1 = L4_1
      L4_1 = L4_1.ShowSimpleTip
      L6_1 = Module
      L6_1 = L6_1.GVoice
      L6_1 = L6_1.Config
      L6_1 = L6_1.Loc
      L6_1 = L6_1.GVoiceChangeMicChannel_Team_HD
      L4_1(L5_1, L6_1)
    else
      L4_1 = ESpeakingChanel
      L4_1 = L4_1.All
      if L3_1 == L4_1 then
        L4_1 = Module
        L4_1 = L4_1.CommonTips
        L5_1 = L4_1
        L4_1 = L4_1.ShowSimpleTip
        L6_1 = Module
        L6_1 = L6_1.GVoice
        L6_1 = L6_1.Config
        L6_1 = L6_1.Loc
        L6_1 = L6_1.GVoiceChangeMicChannel_All_HD
        L4_1(L5_1, L6_1)
      else
        L4_1 = ESpeakingChanel
        L4_1 = L4_1.Camp
        if L3_1 == L4_1 then
          L4_1 = Module
          L4_1 = L4_1.CommonTips
          L5_1 = L4_1
          L4_1 = L4_1.ShowSimpleTip
          L6_1 = Module
          L6_1 = L6_1.GVoice
          L6_1 = L6_1.Config
          L6_1 = L6_1.Loc
          L6_1 = L6_1.GVoiceChangeMicChannel_Camp_HD
          L4_1(L5_1, L6_1)
        end
      end
    end
  end
  L4_1 = _UPVALUE2_.CloseSpeakerListPanel
  L4_1()
end

-- Original source =?, lines 1892-1895.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ApplyMicrophoneButtonTypeBySetting_PC]
GVoiceLogic.ApplyMicrophoneButtonTypeBySetting_PC = function(A0_1)
  local L1_1, L2_1
  L1_1 = SetMicrophoneButtonType
  L2_1 = A0_1
  L1_1(L2_1)
end

-- Original source =?, lines 1899-1903.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnButtonMicrophonePress_PC]
GVoiceLogic.OnButtonMicrophonePress_PC = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = GetMicrophoneButtonType
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = "GVoiceLogic.OnButtonMicrophonePress_PC:"
  L4_1 = _UPVALUE2_.tostring
  L5_1 = A0_1
  L4_1 = L4_1(L5_1)
  L5_1 = " buttonType:"
  L6_1 = L1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = SetMicrophoneButtonPress
  L3_1 = A0_1
  L2_1(L3_1)
end

-- Original source =?, lines 1906-1920.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnToggleMuteAll_PC]
GVoiceLogic.OnToggleMuteAll_PC = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.GVoice
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.ToggleMuteAll_PC
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.GVoice
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.IsMuteAll_PC
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L0_1 = false
  end
  L1_1 = _UPVALUE2_
  L2_1 = "OGVoiceLogic.OnToggleMuteAll_PC isMute:"
  L3_1 = _UPVALUE1_.tostring
  L4_1 = L0_1
  L3_1, L4_1 = L3_1(L4_1)
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.ForbidAllRoomMembersVoice
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtOnMuteAllMember
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  if L0_1 then
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.ShowSimpleTip
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.GVoice
    L3_1 = L3_1.Config
    L3_1 = L3_1.Loc
    L3_1 = L3_1.OnToggleMuteAll_Mute_HD
    L1_1(L2_1, L3_1)
  else
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.CommonTips
    L2_1 = L1_1
    L1_1 = L1_1.ShowSimpleTip
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.GVoice
    L3_1 = L3_1.Config
    L3_1 = L3_1.Loc
    L3_1 = L3_1.OnToggleMuteAll_Not_Mute_HD
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 1923-1936.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_CheckForibidRoomMembersVoice]
GVoiceLogic.CheckForibidRoomMembersVoice = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L3_1 = _ENV
  if L3_1 == nil then
    return
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.IsMuteAll_PC
  L3_1 = L3_1(L4_1)
  if not L3_1 then
    L3_1 = false
  end
  if L3_1 then
    L4_1 = _UPVALUE2_
    L5_1 = "OGVoiceLogic._CheckForibidRoomMembersVoice openId:"
    L6_1 = A2_1
    L7_1 = A0_1
    L8_1 = A1_1
    L4_1(L5_1, L6_1, L7_1, L8_1)
    L4_1 = _ENV
    L5_1 = L4_1
    L4_1 = L4_1.ForbidRoomMemberVoice
    L6_1 = A2_1
    L7_1 = L3_1
    L4_1(L5_1, L6_1, L7_1)
  else
    L4_1 = _UPVALUE3_.GetRoomMemberVolume
    L5_1 = A2_1
    L4_1 = L4_1(L5_1)
    L5_1 = _UPVALUE3_.SetRoomMemberVolume
    L6_1 = A2_1
    L7_1 = L4_1
    L5_1(L6_1, L7_1)
    L5_1 = _UPVALUE2_
    L6_1 = "OGVoiceLogic._CheckForibidRoomMembersVoice SetRoomMemberVolume"
    L7_1 = A2_1
    L8_1 = A0_1
    L9_1 = L4_1
    L5_1(L6_1, L7_1, L8_1, L9_1)
  end
end

-- Original source =?, lines 1940-1951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ConsoleSetPlayerMuteState]
GVoiceLogic.ConsoleSetPlayerMuteState = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1
  L2_1 = IsConsole
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = loginfo
    L3_1 = "ConsoleSetPlayerMuteState not console"
    L2_1(L3_1)
    return
  end
  L2_1 = loginfo
  L3_1 = "ConsoleSetPlayerMuteState ismute"
  L4_1 = A1_1
  L2_1(L3_1, L4_1)
  if A1_1 then
    L2_1 = _UPVALUE1_.PlatformMutePlayer
    L3_1 = A0_1
    L2_1(L3_1)
  else
    L2_1 = _UPVALUE1_.PlatformUnmutePlayer
    L3_1 = A0_1
    L2_1(L3_1)
  end
end

-- Original source =?, lines 1953-1961.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:PlatformMutePlayer]
GVoiceLogic.PlatformMutePlayer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = GetRoomMemberVolume
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.loginfo
  L3_1 = "PlatformMutePlayer "
  L4_1 = A0_1
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_
  if L2_1 == nil then
    return
  end
  L2_1 = _UPVALUE2_
  L3_1 = L2_1
  L2_1 = L2_1.PlatformMutePlayer
  L4_1 = A0_1
  L5_1 = L1_1
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 1963-1975.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:PlatformUnmutePlayer]
GVoiceLogic.PlatformUnmutePlayer = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = loginfo
  L2_1 = "PlatformUnmutePlayer "
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_
  if L1_1 == nil then
    return
  end
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.PlatformUnmutePlayer
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Field
  L1_1 = L1_1._memberVolumeList
  L2_1 = L1_1 or L2_1
  if L1_1 then
    L2_1 = L1_1[A0_1]
  end
  if L2_1 and 0 <= L2_1 then
    L3_1 = loginfo
    L4_1 = "[VoiceAuth] UnmuteRestoreVolume openId:"
    L5_1 = A0_1
    L6_1 = " volume:"
    L7_1 = L2_1
    L3_1(L4_1, L5_1, L6_1, L7_1)
    L3_1 = _UPVALUE1_
    L4_1 = L3_1
    L3_1 = L3_1.SetRoomMemberVolume
    L5_1 = A0_1
    L6_1 = L2_1
    L3_1(L4_1, L5_1, L6_1)
  end
end

-- Original source =?, lines 1984-2017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:UpdateSpeakerListPanel]
GVoiceLogic.UpdateSpeakerListPanel = function(A0_1, A1_1, A2_1, A3_1)
  local L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
  L4_1 = IsHD
  L4_1 = L4_1()
  if not L4_1 then
    return
  end
  if A3_1 then
    L4_1 = Server
    L4_1 = L4_1.SDKInfoServer
    L5_1 = L4_1
    L4_1 = L4_1.GetOpenIdStr
    L4_1 = L4_1(L5_1)
    if A2_1 == L4_1 then
      L4_1 = _UPVALUE1_.IsPressButtonType
      L5_1 = _UPVALUE1_.GetMicrophoneButtonType
      L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L5_1()
      L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
      if L4_1 then
        L4_1 = _UPVALUE2_
        L5_1 = "GVoiceLogic.UpdateSpeakerListPanel press error"
        L6_1 = A0_1
        L7_1 = A1_1
        L8_1 = A2_1
        L9_1 = A3_1
        L10_1 = _UPVALUE3_
        L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
        if A3_1 then
          A3_1 = _UPVALUE3_
        end
      end
    end
  end
  if A1_1 == 0 then
    L4_1 = _UPVALUE1_.GetSpeakerRoomChannel
    L4_1 = L4_1()
    A1_1 = L4_1
    L4_1 = _UPVALUE2_
    L5_1 = "GVoiceLogic.UpdateSpeakerListPanel roomChannel error"
    L6_1 = A1_1
    L4_1(L5_1, L6_1)
  end
  L4_1 = Module
  L4_1 = L4_1.GVoice
  L4_1 = L4_1.Field
  L5_1 = L4_1
  L4_1 = L4_1.SetSpeakerState
  L6_1 = A0_1
  L7_1 = A1_1
  L8_1 = _UPVALUE1_.GetSpeakerRoomChannel
  L8_1 = L8_1()
  L9_1 = A2_1
  L10_1 = A3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L4_1 = _UPVALUE1_.IsInGame
  L4_1 = L4_1()
  L5_1 = Module
  L5_1 = L5_1.GVoice
  L5_1 = L5_1.Field
  L6_1 = L5_1
  L5_1 = L5_1.GetSpeakerListPanel
  L5_1 = L5_1(L6_1)
  L6_1 = _UPVALUE1_.GetMemberIdentityInfo
  L7_1 = A2_1
  L6_1 = L6_1(L7_1)
  if L5_1 then
    L7_1 = _UPVALUE4_
    L8_1 = "GVoiceLogic.UpdateSpeakerListPanel IsInViewport"
    L9_1 = A2_1
    L10_1 = A3_1
    L11_1 = L4_1
    L12_1 = A1_1
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
    L8_1 = L5_1
    L7_1 = L5_1.GetUIIns
    L7_1 = L7_1(L8_1)
    if L7_1 then
      L8_1 = L5_1
      L7_1 = L5_1.GetUIIns
      L7_1 = L7_1(L8_1)
      L8_1 = L7_1
      L7_1 = L7_1.OnInitExtraData
      L9_1 = A2_1
      L10_1 = A3_1
      L11_1 = L4_1
      L12_1 = A1_1
      L13_1 = L6_1
      L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
    end
  else
    L7_1 = _UPVALUE4_
    L8_1 = "GVoiceLogic.UpdateSpeakerListPanel"
    L9_1 = A2_1
    L10_1 = A3_1
    L11_1 = L4_1
    L12_1 = A1_1
    L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
    L7_1 = Facade
    L7_1 = L7_1.UIManager
    L8_1 = L7_1
    L7_1 = L7_1.AsyncShowUI
    L9_1 = UIName2ID
    L9_1 = L9_1.SpeakerListPanel
    L10_1 = nil
    L11_1 = nil
    L12_1 = A2_1
    L13_1 = A3_1
    L14_1 = L4_1
    L15_1 = A1_1
    L16_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
    L5_1 = L7_1
    L7_1 = Module
    L7_1 = L7_1.GVoice
    L7_1 = L7_1.Field
    L8_1 = L7_1
    L7_1 = L7_1.SetSpeakerListPanel
    L9_1 = L5_1
    L7_1(L8_1, L9_1)
  end
end

-- Original source =?, lines 2019-2028.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:CloseSpeakerListPanel]
GVoiceLogic.CloseSpeakerListPanel = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = IsHD
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L0_1 = Module
  L0_1 = L0_1.GVoice
  L0_1 = L0_1.Field
  L1_1 = L0_1
  L0_1 = L0_1.GetSpeakerListPanel
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L1_1 = Facade
    L1_1 = L1_1.UIManager
    L2_1 = L1_1
    L1_1 = L1_1.CloseUIByHandle
    L3_1 = L0_1
    L1_1(L2_1, L3_1)
    L1_1 = Module
    L1_1 = L1_1.GVoice
    L1_1 = L1_1.Field
    L2_1 = L1_1
    L1_1 = L1_1.SetSpeakerListPanel
    L3_1 = nil
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 2035-2041.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_InitAllDeviceCount]
GVoiceLogic.InitAllDeviceCount = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  if L0_1 == nil then
    return
  end
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.GetDeviceCountAsync
  L2_1 = 0
  L0_1(L1_1, L2_1)
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.GetDeviceCountAsync
  L2_1 = 1
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 2046-2048.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetDeviceCount]
GVoiceLogic.GetDeviceCount = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetDeviceCount
  L3_1 = A0_1
  return L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2055-2063.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:DescribleDevice]
GVoiceLogic.DescribleDevice = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = ""
  L3_1 = ""
  L4_1 = _ENV
  if L4_1 ~= nil then
    L4_1 = _ENV
    L5_1 = L4_1
    L4_1 = L4_1.DescribleDevice
    L6_1 = A0_1
    L7_1 = A1_1
    L8_1 = L2_1
    L9_1 = L3_1
    L4_1, L5_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
    L3_1 = L5_1
    L2_1 = L4_1
    L4_1 = _UPVALUE1_
    L5_1 = _UPVALUE2_.string
    L5_1 = L5_1.format
    L6_1 = "GVoiceLogic.DescribleDevice deviceType:%d index:%d deviceId:%s deviceName:%s"
    L7_1 = A0_1
    L8_1 = A1_1
    L9_1 = L2_1
    L10_1 = L3_1
    L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  end
  L4_1 = L2_1
  L5_1 = L3_1
  return L4_1, L5_1
end

-- Original source =?, lines 2068-2082.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:SelectDevice]
GVoiceLogic.SelectDevice = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "GVoiceLogic.SelectDevice deviceType:"
  L4_1 = A0_1
  L5_1 = " deviceId:"
  L6_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE1_
  if L2_1 == nil then
    return
  end
  if A0_1 ~= nil then
    L2_1 = _UPVALUE2_.string
    L2_1 = L2_1.isempty
    L3_1 = A1_1
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      goto lbl_26
    end
  end
  L2_1 = _UPVALUE3_
  L3_1 = "GVoiceLogic.SelectDevice error deviceType:"
  L4_1 = A0_1
  L5_1 = " deviceId:"
  L6_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  do return end
  ::lbl_26::
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.SelectDevice
  L4_1 = A0_1
  L5_1 = A1_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.IsXboxSeries
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = _UPVALUE2_.IsPS5Family
    L2_1 = L2_1()
    if not L2_1 then
      goto lbl_41
    end
  end
  L2_1 = _UPVALUE4_._SetupSettingButtonType
  L2_1()
  ::lbl_41::
end

-- Original source =?, lines 2087-2092.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetSelectDeviceIndex]
GVoiceLogic.GetSelectDeviceIndex = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if L1_1 == nil then
    L1_1 = -1
    return L1_1
  end
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.GetSelectDeviceIndex
  L3_1 = A0_1
  return L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2145-2153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:PauseVoiceEngine]
GVoiceLogic.PauseVoiceEngine = function()
  local L0_1, L1_1
  L0_1 = PLATFORM_IOS
  if L0_1 then
    L0_1 = _UPVALUE1_.OpenIosBackgroundMode
    L0_1()
  else
    L0_1 = _UPVALUE2_
    if L0_1 then
      L0_1 = _UPVALUE2_
      L1_1 = L0_1
      L0_1 = L0_1.PauseVoiceEngine
      L0_1(L1_1)
    end
  end
end

-- Original source =?, lines 2155-2163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ResumeVoiceEngine]
GVoiceLogic.ResumeVoiceEngine = function()
  local L0_1, L1_1
  L0_1 = PLATFORM_IOS
  if L0_1 then
    L0_1 = _UPVALUE1_.CloseIosBackgroundMode
    L0_1()
  else
    L0_1 = _UPVALUE2_
    if L0_1 then
      L0_1 = _UPVALUE2_
      L1_1 = L0_1
      L0_1 = L0_1.ResumeVoiceEngine
      L0_1(L1_1)
    end
  end
end

-- Original source =?, lines 2165-2170.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OpenIosBackgroundMode]
GVoiceLogic.OpenIosBackgroundMode = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = PLATFORM_IOS
  if L0_1 then
    L0_1 = _UPVALUE1_.Invoke
    L1_1 = 9500
    L2_1 = 1
    L3_1 = 0
    L0_1(L1_1, L2_1, L3_1)
    L0_1 = _UPVALUE1_.Invoke
    L1_1 = 20
    L2_1 = 1
    L3_1 = 0
    L0_1(L1_1, L2_1, L3_1)
  end
end

-- Original source =?, lines 2172-2177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:CloseIosBackgroundMode]
GVoiceLogic.CloseIosBackgroundMode = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = PLATFORM_IOS
  if L0_1 then
    L0_1 = _UPVALUE1_.Invoke
    L1_1 = 9500
    L2_1 = 0
    L3_1 = 0
    L0_1(L1_1, L2_1, L3_1)
    L0_1 = _UPVALUE1_.Invoke
    L1_1 = 20
    L2_1 = 0
    L3_1 = 0
    L0_1(L1_1, L2_1, L3_1)
  end
end

-- Original source =?, lines 2184-2225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnAccountGVoicePunish]
GVoiceLogic.OnAccountGVoicePunish = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  if A0_1 == nil then
    L1_1 = _ENV
    L2_1 = "GVoiceLogic._OnAccountGVoicePunish punish_info is nil"
    L1_1(L2_1)
    return
  end
  L1_1 = A0_1.punish_end
  if not L1_1 then
    L1_1 = 0
  end
  _UPVALUE1_ = L1_1
  L1_1 = _UPVALUE2_.TimeUtil
  L1_1 = L1_1.TransTimestamp2YYMMDDHHMMSSStr
  L2_1 = _UPVALUE1_
  L1_1 = L1_1(L2_1)
  L2_1 = _ENV
  L3_1 = "GVoiceLogic._OnAccountGVoicePunish punish_info _end:"
  L4_1 = L1_1
  L3_1 = L3_1 .. L4_1
  L4_1 = "_accountPunishEndTime:"
  L5_1 = _UPVALUE1_
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE1_
  if 0 < L2_1 then
    L2_1 = _UPVALUE1_
    L3_1 = _UPVALUE2_.Facade
    L3_1 = L3_1.ClockManager
    L4_1 = L3_1
    L3_1 = L3_1.GetServerTimestamp
    L3_1 = L3_1(L4_1)
    if L2_1 >= L3_1 then
      L2_1 = _UPVALUE3_.SetMicrophoneButtonType
      L3_1 = _UPVALUE2_.EGVoiceButtonType
      L3_1 = L3_1.Close
      L2_1(L3_1)
      L2_1 = _UPVALUE2_.tostring
      L3_1 = _UPVALUE1_
      L2_1 = L2_1(L3_1)
      L3_1 = _UPVALUE2_.Facade
      L3_1 = L3_1.ConfigManager
      L4_1 = L3_1
      L3_1 = L3_1.GetString
      L5_1 = "GVoicePunishTime"
      L6_1 = ""
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      if L3_1 == L2_1 then
        L4_1 = _UPVALUE4_
        L5_1 = "GVoiceLogic._OnAccountGVoicePunish alreay show window:"
        L6_1 = L3_1
        L5_1 = L5_1 .. L6_1
        L4_1(L5_1)
        return
      end
      L4_1 = _UPVALUE2_.Facade
      L4_1 = L4_1.ConfigManager
      L5_1 = L4_1
      L4_1 = L4_1.SetString
      L6_1 = "GVoicePunishTime"
      L7_1 = L2_1
      L4_1(L5_1, L6_1, L7_1)
      L4_1 = _UPVALUE2_.string
      L4_1 = L4_1.format
      L5_1 = _UPVALUE2_.Module
      L5_1 = L5_1.GVoice
      L5_1 = L5_1.Config
      L5_1 = L5_1.Loc
      L5_1 = L5_1.AccountGVoicePunishWindow
      L6_1 = L1_1
      L4_1 = L4_1(L5_1, L6_1)
      L5_1 = A0_1.reason
      if L5_1 then
        L5_1 = A0_1.reason
        if L5_1 ~= 0 then
          L5_1 = {}
          L6_1 = A0_1.reason
          L5_1.reason = L6_1
          L6_1 = _UPVALUE1_
          L5_1.over_time = L6_1
          L6_1 = _UPVALUE2_.Server
          L6_1 = L6_1.AccountServer
          L7_1 = L6_1
          L6_1 = L6_1.SerializePunishNtfMessage
          L8_1 = L5_1
          L6_1 = L6_1(L7_1, L8_1)
          if L6_1 then
            L4_1 = L6_1
          else
            L7_1 = _UPVALUE2_.Facade
            L7_1 = L7_1.TableManager
            L8_1 = L7_1
            L7_1 = L7_1.GetTable
            L9_1 = "AccountPunishReason"
            L7_1 = L7_1(L8_1, L9_1)
            L8_1 = _UPVALUE2_.table
            L8_1 = L8_1.find
            L9_1 = L7_1
            
            function L10_1(A0_2, A1_2)
              local L2_2, L3_2
              L2_2 = _UPVALUE0_.tostring
              L3_2 = A0_1.reason
              L2_2 = L2_2(L3_2)
              L2_2 = A1_2 == L2_2
              return L2_2
            end
            
            L8_1 = L8_1(L9_1, L10_1)
            if L8_1 then
              L4_1 = L8_1.Message
            end
          end
        end
      end
      L5_1 = _UPVALUE2_.Module
      L5_1 = L5_1.CommonTips
      L6_1 = L5_1
      L5_1 = L5_1.ShowConfirmWindowWithSingleBtn
      L7_1 = L4_1
      L8_1 = nil
      L9_1 = _UPVALUE2_.Module
      L9_1 = L9_1.Login
      L9_1 = L9_1.Config
      L9_1 = L9_1.Loc
      L9_1 = L9_1.ConfirmBtnText
      L5_1(L6_1, L7_1, L8_1, L9_1)
    end
  end
end

-- Original source =?, lines 2228-2236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:CheckAccountGVoicePunish]
GVoiceLogic.CheckAccountGVoicePunish = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = _ENV
  if 0 < L1_1 then
    L1_1 = _ENV
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ClockManager
    L3_1 = L2_1
    L2_1 = L2_1.GetServerTimestamp
    L2_1 = L2_1(L3_1)
    if L1_1 >= L2_1 then
      if A0_1 then
        L1_1 = _UPVALUE1_.Module
        L1_1 = L1_1.CommonTips
        L2_1 = L1_1
        L1_1 = L1_1.ShowSimpleTip
        L3_1 = _UPVALUE1_.Module
        L3_1 = L3_1.GVoice
        L3_1 = L3_1.Config
        L3_1 = L3_1.Loc
        L3_1 = L3_1.AccountGVoicePunishTips
        L1_1(L2_1, L3_1)
      end
      L1_1 = true
      return L1_1
    end
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2241-2270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ReportPlayer]
GVoiceLogic.ReportPlayer__L2241_2270 = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L2_1 = _ENV
  if L2_1 == nil then
    return
  end
  L2_1 = {}
  L3_1 = _UPVALUE1_.ipairs
  L4_1 = A0_1
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE2_.OpenIdToString
    L9_1 = L7_1
    L8_1 = L8_1(L9_1)
    L9_1 = _UPVALUE3_
    L10_1 = "GVoiceLogic.ReportPlayerList opendId num:"
    L11_1 = _UPVALUE1_.tostring
    L12_1 = L7_1
    L11_1 = L11_1(L12_1)
    L12_1 = " | str:"
    L13_1 = L8_1
    L9_1(L10_1, L11_1, L12_1, L13_1)
    L9_1 = _UPVALUE1_.table
    L9_1 = L9_1.insert
    L10_1 = L2_1
    L11_1 = L8_1
    L9_1(L10_1, L11_1)
  end
  L3_1 = _UPVALUE1_.Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.IsPlayerEndCD
  L5_1 = L2_1
  L3_1 = L3_1(L4_1, L5_1)
  if not L3_1 then
    L3_1 = _UPVALUE1_.Module
    L3_1 = L3_1.CommonTips
    L4_1 = L3_1
    L3_1 = L3_1.ShowSimpleTip
    L5_1 = _UPVALUE1_.Module
    L5_1 = L5_1.GVoice
    L5_1 = L5_1.Config
    L5_1 = L5_1.Loc
    L5_1 = L5_1.ReportPlayerOften
    L3_1(L4_1, L5_1)
    return
  end
  L3_1 = _ENV
  L4_1 = L3_1
  L3_1 = L3_1.ReportPlayer
  L5_1 = L2_1
  L6_1 = A1_1
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = _UPVALUE4_
  L5_1 = "GVoiceLogic.ReportPlayer info:"
  L6_1 = A1_1
  L7_1 = " code:"
  L8_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.GVoice
  L4_1 = L4_1.Config
  L4_1 = L4_1.GCloudVoiceErrno
  L4_1 = L4_1.GCLOUD_VOICE_SUCC
  if L3_1 == L4_1 then
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.CommonTips
    L5_1 = L4_1
    L4_1 = L4_1.ShowSimpleTip
    L6_1 = _UPVALUE1_.Module
    L6_1 = L6_1.GVoice
    L6_1 = L6_1.Config
    L6_1 = L6_1.Loc
    L6_1 = L6_1.ReportPlayerSuc
    L4_1(L5_1, L6_1)
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.GVoice
    L4_1 = L4_1.Field
    L5_1 = L4_1
    L4_1 = L4_1.RecordReportTime
    L6_1 = L2_1
    L4_1(L5_1, L6_1)
  else
    L4_1 = _UPVALUE1_.Module
    L4_1 = L4_1.GVoice
    L4_1 = L4_1.Config
    L4_1 = L4_1.GCloudVoiceErrno
    L4_1 = L4_1.GCLOUD_VOICE_NOTHING_TO_REPORT
    if L3_1 == L4_1 then
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.CommonTips
      L5_1 = L4_1
      L4_1 = L4_1.ShowSimpleTip
      L6_1 = _UPVALUE1_.Module
      L6_1 = L6_1.GVoice
      L6_1 = L6_1.Config
      L6_1 = L6_1.Loc
      L6_1 = L6_1.ReportPlayerNoThing
      L4_1(L5_1, L6_1)
    else
      L4_1 = _UPVALUE1_.Module
      L4_1 = L4_1.CommonTips
      L5_1 = L4_1
      L4_1 = L4_1.ShowSimpleTip
      L6_1 = _UPVALUE1_.Module
      L6_1 = L6_1.GVoice
      L6_1 = L6_1.Config
      L6_1 = L6_1.Loc
      L6_1 = L6_1.ReportPlayerFail
      L4_1(L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 2285-2287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetRoomMemberMicroState]
GVoiceLogic.GetRoomMemberMicroState = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Module
  L1_1 = L1_1.GVoice
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.GetRoomMemberMicroState
  L3_1 = A0_1
  return L1_1(L2_1, L3_1)
end

-- Original source =?, lines 2323-2352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ParseTeamMemberList]
GVoiceLogic.ParseTeamMemberList = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
  L1_1 = {}
  if A0_1 then
    L2_1 = ipairs
    L3_1 = A0_1
    L2_1, L3_1, L4_1 = L2_1(L3_1)
    for L5_1, L6_1 in L2_1, L3_1, L4_1 do
      L7_1 = _UPVALUE1_.GetOverInt64String
      L8_1 = L6_1.PlayerUin
      L7_1 = L7_1(L8_1)
      L8_1 = Server
      L8_1 = L8_1.SDKInfoServer
      L9_1 = L8_1
      L8_1 = L8_1.GetOpenIdStr
      L8_1 = L8_1(L9_1)
      if L7_1 ~= L8_1 then
        L8_1 = L6_1.InnerTeamIndex
        if not L8_1 then
          L8_1 = 0
        end
        L9_1 = ""
        L10_1 = 0
        L11_1 = isvalid
        L12_1 = L6_1.PS
        L11_1 = L11_1(L12_1)
        if L11_1 then
          L11_1 = L6_1.PS
          L12_1 = L11_1
          L11_1 = L11_1.GetPlayerName
          L11_1 = L11_1(L12_1)
          L9_1 = L11_1
          L11_1 = L6_1.PS
          L12_1 = L11_1
          L11_1 = L11_1.GetTeamIdentity
          L11_1 = L11_1(L12_1)
          L10_1 = L11_1
        end
        L11_1 = {}
        L12_1 = _UPVALUE1_.GetOverInt64String
        L13_1 = L6_1.PlayerUin
        L12_1 = L12_1(L13_1)
        L11_1.playerId = L12_1
        L11_1.playerName = L9_1
        L12_1 = L8_1 + 1
        L11_1.teamIndex = L12_1
        L11_1.teamIdentity = L10_1
        L12_1 = table
        L12_1 = L12_1.insert
        L13_1 = L1_1
        L14_1 = L11_1
        L12_1(L13_1, L14_1)
        L12_1 = _UPVALUE2_
        L13_1 = "GVoiceLogic.ParseTeamMemberList All openidStr is other:"
        L14_1 = L7_1
        L12_1(L13_1, L14_1)
      else
        L8_1 = _UPVALUE2_
        L9_1 = "GVoiceLogic.ParseTeamMemberList All openidStr is me:"
        L10_1 = L7_1
        L8_1(L9_1, L10_1)
      end
    end
  else
    L2_1 = _UPVALUE2_
    L3_1 = "GVoiceLogic.ParseTeamMemberList All no member"
    L2_1(L3_1)
  end
  return L1_1
end

-- Original source =?, lines 2354-2374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetMemberHasCommanderChannelVoiceAuthority]
GVoiceLogic.GetMemberHasCommanderChannelVoiceAuthority = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = {}
  L1_1 = GetGameState
  L2_1 = _UPVALUE1_.GetWorld
  L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  if not L1_1 then
    return L0_1
  end
  L2_1 = L1_1.GetCommanderComponent
  if L2_1 == nil then
    return L0_1
  end
  L3_1 = L1_1
  L2_1 = L1_1.GetCommanderComponent
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L3_1 = L2_1.CommanderChannelVoiceAuthority
    if L3_1 then
      L3_1 = _UPVALUE1_.ipairs
      L4_1 = L2_1.CommanderChannelVoiceAuthority
      L3_1, L4_1, L5_1 = L3_1(L4_1)
      for L6_1, L7_1 in L3_1, L4_1, L5_1 do
        L8_1 = _UPVALUE2_.GetOverInt64String
        L9_1 = L7_1
        L8_1 = L8_1(L9_1)
        if not L8_1 then
          L8_1 = ""
        end
        L0_1[L8_1] = true
      end
    end
  end
  return L0_1
end

-- Original source =?, lines 2376-2399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsSelfHasCommanderChannelVoiceAuthority]
GVoiceLogic.IsSelfHasCommanderChannelVoiceAuthority = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = GetGameState
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1)
  if not L0_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = L0_1.GetCommanderComponent
  if L1_1 == nil then
    L1_1 = false
    return L1_1
  end
  L2_1 = L0_1
  L1_1 = L0_1.GetCommanderComponent
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L1_1.CommanderChannelVoiceAuthority
    if L2_1 then
      L2_1 = _UPVALUE1_.ipairs
      L3_1 = L1_1.CommanderChannelVoiceAuthority
      L2_1, L3_1, L4_1 = L2_1(L3_1)
      for L5_1, L6_1 in L2_1, L3_1, L4_1 do
        L7_1 = _UPVALUE2_.GetOverInt64String
        L8_1 = L6_1
        L7_1 = L7_1(L8_1)
        if not L7_1 then
          L7_1 = ""
        end
        L8_1 = _UPVALUE1_.Server
        L8_1 = L8_1.SDKInfoServer
        L9_1 = L8_1
        L8_1 = L8_1.GetOpenIdStr
        L8_1 = L8_1(L9_1)
        if L7_1 == L8_1 then
          L8_1 = _UPVALUE3_
          L9_1 = "GVoiceLogic.IsSelfHasCommanderChannelVoiceAuthority"
          L8_1(L9_1)
          L8_1 = true
          return L8_1
        end
      end
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 2401-2437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ParseMemberIncommander]
GVoiceLogic.ParseMemberIncommander = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetPlayerState
  L1_1 = L1_1(L2_1)
  L2_1 = {}
  if L1_1 == nil then
    return L2_1
  end
  L3_1 = _UPVALUE1_.GetMemberHasCommanderChannelVoiceAuthority
  L3_1 = L3_1()
  if A0_1 then
    L4_1 = ipairs
    L5_1 = A0_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE2_.GetOverInt64String
      L10_1 = L8_1.PlayerUin
      L9_1 = L9_1(L10_1)
      L10_1 = Server
      L10_1 = L10_1.SDKInfoServer
      L11_1 = L10_1
      L10_1 = L10_1.GetOpenIdStr
      L10_1 = L10_1(L11_1)
      if L9_1 ~= L10_1 then
        L10_1 = L8_1.InnerTeamIndex
        if not L10_1 then
          L10_1 = 0
        end
        L11_1 = ""
        L12_1 = 0
        L13_1 = isvalid
        L14_1 = L8_1.PS
        L13_1 = L13_1(L14_1)
        if L13_1 then
          L13_1 = L8_1.PS
          L14_1 = L13_1
          L13_1 = L13_1.GetPlayerName
          L13_1 = L13_1(L14_1)
          L11_1 = L13_1
          L13_1 = L8_1.PS
          L14_1 = L13_1
          L13_1 = L13_1.GetTeamIdentity
          L13_1 = L13_1(L14_1)
          L12_1 = L13_1
        end
        L13_1 = L3_1[L9_1]
        if not L13_1 then
          L13_1 = L8_1.teamId
          L14_1 = L1_1.TeamId
        end
        if L13_1 == L14_1 then
          L13_1 = {}
          L13_1.playerId = L9_1
          L14_1 = L8_1.PlayerName
          if not L14_1 then
            L14_1 = _UPVALUE1_.GetTeamMemberName
            L15_1 = L9_1
            L14_1 = L14_1(L15_1)
          end
          L13_1.playerName = L14_1
          L14_1 = L10_1 + 1
          L13_1.teamIndex = L14_1
          L13_1.teamIdentity = L12_1
          L14_1 = table
          L14_1 = L14_1.insert
          L15_1 = L2_1
          L16_1 = L13_1
          L14_1(L15_1, L16_1)
          L14_1 = _UPVALUE3_
          L15_1 = "GVoiceLogic.ParseMemberIncommander Camp openidStr is other:"
          L16_1 = L9_1
          L17_1 = L13_1.playerName
          L18_1 = L8_1.PlayerName
          L14_1(L15_1, L16_1, L17_1, L18_1)
        end
      else
        L10_1 = _UPVALUE3_
        L11_1 = "GVoiceLogic.ParseMemberIncommander Camp openidStr is me:"
        L12_1 = L9_1
        L10_1(L11_1, L12_1)
      end
    end
  else
    L4_1 = _UPVALUE3_
    L5_1 = "GVoiceLogic.ParseMemberIncommander Camp no member"
    L4_1(L5_1)
  end
  return L2_1
end

-- Original source =?, lines 2441-2476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetTeamMemberName]
GVoiceLogic.GetTeamMemberName = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
  L1_1 = GetPlayerStateByUinStr
  L2_1 = _UPVALUE1_.GetWorld
  L2_1 = L2_1()
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 ~= nil then
    L2_1 = L1_1.TeamId
    if L2_1 ~= nil then
      L2_1 = L1_1.GetPlayerNameCustom
      if L2_1 then
        L3_1 = L1_1
        L2_1 = L1_1.GetPlayerNameCustom
        return L2_1(L3_1)
      end
    end
  end
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.SDKInfoServer
  L3_1 = L2_1
  L2_1 = L2_1.GetOpenIdStr
  L2_1 = L2_1(L3_1)
  if A0_1 == L2_1 then
    L2_1 = _UPVALUE1_.Server
    L2_1 = L2_1.SDKInfoServer
    L3_1 = L2_1
    L2_1 = L2_1.GetUserName
    return L2_1(L3_1)
  end
  L2_1 = _UPVALUE1_.Module
  L2_1 = L2_1.GVoice
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetRoomMemberName
  L4_1 = A0_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE1_.string
  L3_1 = L3_1.isempty
  L4_1 = L2_1
  L3_1 = L3_1(L4_1)
  if L3_1 then
    L3_1 = _UPVALUE1_.Server
    L3_1 = L3_1.MatchServer
    L4_1 = L3_1
    L3_1 = L3_1.GetDsPlayerName
    L5_1 = A0_1
    L3_1 = L3_1(L4_1, L5_1)
    L2_1 = L3_1
    L3_1 = _UPVALUE1_.string
    L3_1 = L3_1.isempty
    L4_1 = L2_1
    L3_1 = L3_1(L4_1)
    if L3_1 then
      L3_1 = _UPVALUE1_.Server
      L3_1 = L3_1.TeamServer
      L4_1 = L3_1
      L3_1 = L3_1.GetMemberByIdStr
      L5_1 = A0_1
      L3_1 = L3_1(L4_1, L5_1)
      if L3_1 then
        L4_1 = _UPVALUE1_.string
        L4_1 = L4_1.isempty
        L5_1 = L3_1.PlayerName
        L4_1 = L4_1(L5_1)
        if not L4_1 then
          L2_1 = L3_1.PlayerName
          L4_1 = _UPVALUE1_.Module
          L4_1 = L4_1.GVoice
          L4_1 = L4_1.Field
          L5_1 = L4_1
          L4_1 = L4_1.SetRoomMemberName
          L6_1 = A0_1
          L7_1 = L2_1
          L4_1(L5_1, L6_1, L7_1)
      end
      else
        L4_1 = _UPVALUE2_._GetPlayerStateMemberName
        L5_1 = A0_1
        L4_1 = L4_1(L5_1)
        L2_1 = L4_1
        L4_1 = _UPVALUE1_.string
        L4_1 = L4_1.isempty
        L5_1 = L2_1
        L4_1 = L4_1(L5_1)
        if not L4_1 then
          L4_1 = _UPVALUE1_.Module
          L4_1 = L4_1.GVoice
          L4_1 = L4_1.Field
          L5_1 = L4_1
          L4_1 = L4_1.SetRoomMemberName
          L6_1 = A0_1
          L7_1 = L2_1
          L4_1(L5_1, L6_1, L7_1)
        end
      end
    end
  end
  L3_1 = L2_1 or L3_1
  if not L2_1 then
    L3_1 = ""
  end
  return L3_1
end

-- Original source =?, lines 2478-2507.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_GetPlayerStateMemberName]
GVoiceLogic.GetPlayerStateMemberName = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetPlayerState
  L1_1 = L1_1(L2_1)
  if L1_1 == nil then
    L2_1 = _UPVALUE1_
    L3_1 = "GVoiceLogic._GetPlayerStateMemberName playerState is nil"
    L2_1(L3_1)
    L2_1 = nil
    return L2_1
  end
  L2_1 = ""
  L3_1 = L1_1.MemberInfoList
  if L3_1 then
    L4_1 = pairs
    L5_1 = L3_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE2_.GetOverInt64String
      L10_1 = L8_1.PlayerUin
      L9_1 = L9_1(L10_1)
      if L9_1 == A0_1 then
        L9_1 = isvalid
        L10_1 = L8_1.PS
        L9_1 = L9_1(L10_1)
        if L9_1 then
          L9_1 = L8_1.PS
          L10_1 = L9_1
          L9_1 = L9_1.GetPlayerName
          L9_1 = L9_1(L10_1)
          L2_1 = L9_1
        end
      end
    end
  end
  L3_1 = L1_1.CampMemberInfoList
  if L3_1 then
    L4_1 = pairs
    L5_1 = L3_1
    L4_1, L5_1, L6_1 = L4_1(L5_1)
    for L7_1, L8_1 in L4_1, L5_1, L6_1 do
      L9_1 = _UPVALUE2_.GetOverInt64String
      L10_1 = L8_1.PlayerUin
      L9_1 = L9_1(L10_1)
      if L9_1 == A0_1 then
        L9_1 = isvalid
        L10_1 = L8_1.PS
        L9_1 = L9_1(L10_1)
        if L9_1 then
          L9_1 = L8_1.PS
          L10_1 = L9_1
          L9_1 = L9_1.GetPlayerName
          L9_1 = L9_1(L10_1)
          L2_1 = L9_1
        end
      end
    end
  end
  return L2_1
end

-- Original source =?, lines 2510-2528.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_CheckVoicePermissionWithPlayer]
GVoiceLogic.CheckVoicePermissionWithPlayer = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1

  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    if A0_2 then
      L1_2 = Server
      L1_2 = L1_2.PlatformPrivilegeServer
      L2_2 = L1_2
      L1_2 = L1_2.CheckUserCommunicationPermissions
      L3_2 = EPlatformUserPermissionType
      L3_2 = L3_2.CommunicateUsingVoice
      L4_2 = false
      L5_2 = A0_1
      
      function L6_2(A0_3)
        local L1_3, L2_3
        L1_3 = _UPVALUE0_
        if L1_3 then
          L1_3 = _UPVALUE0_
          L2_3 = A0_3
          L1_3(L2_3)
        end
      end
      
      L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    else
      L1_2 = loginfo
      L2_2 = "Due to the in-game blacklist, there is no voice permission with the target player. openId: "
      L3_2 = A0_1
      L1_2(L2_2, L3_2)
      L1_2 = _UPVALUE2_
      if L1_2 then
        L1_2 = _UPVALUE2_
        L2_2 = false
        L1_2(L2_2)
      end
    end
  end

  L3_1 = Server
  L3_1 = L3_1.FriendServer
  L4_1 = L3_1
  L3_1 = L3_1.ReqFriendSpeechJudgment
  L5_1 = A0_1
  L6_1 = L2_1
  L3_1(L4_1, L5_1, L6_1)
end

-- Original source =?, lines 2531-2535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsInGame]
GVoiceLogic.IsInGame = function()
  local L0_1, L1_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentGameFlow
  L0_1 = L0_1(L1_1)
  L1_1 = EGameFlowStageType
  L1_1 = L1_1.Game
  L1_1 = L0_1 == L1_1
  return L1_1
end

-- Original source =?, lines 2542-2557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsCommanderGameMode]
GVoiceLogic.IsCommanderGameMode = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = IsInGame
  L0_1 = L0_1()
  if L0_1 then
    L1_1 = _UPVALUE1_
    L2_1 = L1_1
    L1_1 = L1_1.Get
    L1_1 = L1_1(L2_1)
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.IsCommander
      return L2_1(L3_1)
    end
  else
    L1_1 = _UPVALUE2_.Server
    L1_1 = L1_1.MatchServer
    L2_1 = L1_1
    L1_1 = L1_1.GetMatchId
    L1_1 = L1_1(L2_1)
    L2_1 = _UPVALUE2_.Module
    L2_1 = L2_1.GameMode
    L3_1 = L2_1
    L2_1 = L2_1.GetGameRuleByMatchModeId
    L4_1 = L1_1
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = _UPVALUE2_.MatchGameRule
    L3_1 = L3_1.TDMCommanderGameRule
    L2_1 = L2_1 == L3_1
    L3_1 = _UPVALUE2_.loginfo
    L4_1 = "GVoiceLogic.IsCommanderGameMode not isInGame"
    L5_1 = L1_1
    L6_1 = L2_1
    L3_1(L4_1, L5_1, L6_1)
    return L2_1
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2560-2565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:IsCampButton]
GVoiceLogic.IsCampButton = function(A0_1)
  local L1_1
  L1_1 = EGVoiceButtonType
  L1_1 = L1_1.Camp
  if A0_1 ~= L1_1 then
    L1_1 = EGVoiceButtonType
    L1_1 = L1_1.CampPress
    if A0_1 ~= L1_1 then
      goto lbl_11
    end
  end
  L1_1 = true
  do return L1_1 end
  ::lbl_11::
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 2568-2575.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetCamp]
GVoiceLogic.GetCamp = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetPlayerState
  L0_1 = L0_1(L1_1)
  if L0_1 ~= nil then
    L1_1 = L0_1.GetCamp
    if L1_1 then
      L2_1 = L0_1
      L1_1 = L0_1.GetCamp
      return L1_1(L2_1)
    end
  end
  L1_1 = _UPVALUE1_
  L2_1 = "GVoiceLogic.GetCamp playerState is nil"
  L1_1(L2_1)
  L1_1 = -1
  return L1_1
end

-- Original source =?, lines 2578-2607.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetMemberIdentityInfo]
GVoiceLogic.GetMemberIdentityInfo = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = {}
  L1_1.identity = 0
  L1_1.teamId = 0
  L1_1.innerTeamIndex = -1
  L2_1 = Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetPlayerState
  L2_1 = L2_1(L3_1)
  if L2_1 == nil then
    return L1_1
  end
  L3_1 = L2_1.CampMemberInfoList
  L4_1 = Server
  L4_1 = L4_1.ArmedForceServer
  L5_1 = L4_1
  L4_1 = L4_1.GetCurArmedForceMode
  L4_1 = L4_1(L5_1)
  L5_1 = EArmedForceMode
  L5_1 = L5_1.SOL
  L4_1 = L4_1 == L5_1
  if L4_1 then
    L3_1 = L2_1.MemberInfoList
  end
  if L3_1 then
    L5_1 = pairs
    L6_1 = L3_1
    L5_1, L6_1, L7_1 = L5_1(L6_1)
    for L8_1, L9_1 in L5_1, L6_1, L7_1 do
      L10_1 = _UPVALUE1_.GetOverInt64String
      L11_1 = L9_1.PlayerUin
      L10_1 = L10_1(L11_1)
      if L10_1 == A0_1 then
        L10_1 = L9_1.TeamId
        L1_1.teamId = L10_1
        L10_1 = isvalid
        L11_1 = L9_1.PS
        L10_1 = L10_1(L11_1)
        if L10_1 then
          L10_1 = L9_1.PS
          L11_1 = L10_1
          L10_1 = L10_1.GetTeamIdentity
          L10_1 = L10_1(L11_1)
          L1_1.identity = L10_1
        end
        L10_1 = L9_1.InnerTeamIndex
        if not L10_1 then
          L10_1 = -1
        end
        L1_1.innerTeamIndex = L10_1
        return L1_1
      end
    end
  end
  return L1_1
end

-- Original source =?, lines 2609-2612.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnPlayerStateMemberInfoListLengthChanged]
GVoiceLogic.OnPlayerStateMemberInfoListLengthChanged = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._OnPlayerStateMemberInfoListLengthChanged"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_._JoinInGameRoom
  L0_1()
end

-- Original source =?, lines 2614-2632.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:GetPlayerStateMemberInfoListLength]
GVoiceLogic.GetPlayerStateMemberInfoListLength = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = 0
  L1_1 = IsInGame
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.GameFlowManager
    L2_1 = L1_1
    L1_1 = L1_1.GetPlayerState
    L1_1 = L1_1(L2_1)
    if L1_1 == nil then
      L2_1 = _UPVALUE2_
      L3_1 = "GVoiceLogic.GetPlayerStateMemberInfoListLength playerState is nil"
      L2_1(L3_1)
      return L0_1
    end
    L2_1 = L1_1.MemberInfoList
    if L2_1 then
      L4_1 = L2_1
      L3_1 = L2_1.Num
      L3_1 = L3_1(L4_1)
      L0_1 = L3_1
    end
  else
    L1_1 = _UPVALUE1_.Server
    L1_1 = L1_1.MatchServer
    L2_1 = L1_1
    L1_1 = L1_1.GetDsTeamNum
    L1_1 = L1_1(L2_1)
    L0_1 = L1_1
  end
  L1_1 = _UPVALUE3_
  L2_1 = "GVoiceLogic.GetPlayerStateMemberInfoListLength num:"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
  return L0_1
end

-- Original source =?, lines 2635-2689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnCommanderChannelVoiceAuthorityChanged]
GVoiceLogic.OnCommanderChannelVoiceAuthorityChanged = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = GetMicrophoneButtonType
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_
  L3_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged _bCampChannelEnable"
  L4_1 = _UPVALUE2_
  L5_1 = "-new bVoiceAuthority:"
  L6_1 = A0_1
  L7_1 = "-microphoneButtonType:"
  L8_1 = L1_1
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  _UPVALUE2_ = A0_1
  L2_1 = _UPVALUE2_
  if L2_1 then
    L2_1 = _UPVALUE3_.IsHD
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE3_.Module
      L2_1 = L2_1.SystemSetting
      L3_1 = L2_1
      L2_1 = L2_1.SetDataByIDHD
      L4_1 = "SpeakingChanel"
      L5_1 = _UPVALUE3_.ESpeakingChanel
      L5_1 = L5_1.Camp
      L2_1(L3_1, L4_1, L5_1)
    else
      L2_1 = _UPVALUE3_.EGVoiceButtonType
      L2_1 = L2_1.Close
      if L1_1 ~= L2_1 then
        L2_1 = _UPVALUE3_.EGVoiceButtonType
        L2_1 = L2_1.ClosePress
        if L1_1 ~= L2_1 then
          goto lbl_39
        end
      end
      L2_1 = _UPVALUE1_
      L3_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged cur camp close"
      L2_1(L3_1)
      goto lbl_159
      ::lbl_39::
      L2_1 = IsPressButtonType
      L3_1 = L1_1
      L2_1 = L2_1(L3_1)
      if L2_1 then
        L2_1 = _UPVALUE1_
        L3_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged cur camp press"
        L2_1(L3_1)
        L2_1 = SetMicrophoneButtonType
        L3_1 = _UPVALUE3_.EGVoiceButtonType
        L3_1 = L3_1.CampPress
        L2_1(L3_1)
      else
        L2_1 = _UPVALUE1_
        L3_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged cur camp open"
        L2_1(L3_1)
        L2_1 = SetMicrophoneButtonType
        L3_1 = _UPVALUE3_.EGVoiceButtonType
        L3_1 = L3_1.Camp
        L2_1(L3_1)
      end
    end
  else
    L2_1 = _UPVALUE3_.IsHD
    L2_1 = L2_1()
    if L2_1 then
      L2_1 = _UPVALUE3_.Module
      L2_1 = L2_1.SystemSetting
      L3_1 = L2_1
      L2_1 = L2_1.GetDataByIDHD
      L4_1 = "SpeakingChanel"
      L2_1 = L2_1(L3_1, L4_1)
      if not L2_1 then
        L2_1 = 0
      end
      L3_1 = _UPVALUE3_.ESpeakingChanel
      L3_1 = L3_1.Camp
      if L2_1 == L3_1 then
        L3_1 = _UPVALUE1_
        L4_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged camp before"
        L3_1(L4_1)
        L3_1 = IsMicrophoneChannelAvailable
        L4_1 = _UPVALUE3_.ESpeakingChanel
        L4_1 = L4_1.All
        L3_1 = L3_1(L4_1)
        if L3_1 then
          L3_1 = _UPVALUE1_
          L4_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged camp to all"
          L3_1(L4_1)
          L3_1 = _UPVALUE3_.Module
          L3_1 = L3_1.SystemSetting
          L4_1 = L3_1
          L3_1 = L3_1.SetDataByIDHD
          L5_1 = "SpeakingChanel"
          L6_1 = _UPVALUE3_.ESpeakingChanel
          L6_1 = L6_1.All
          L3_1(L4_1, L5_1, L6_1)
        else
          L3_1 = _UPVALUE1_
          L4_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged camp to team"
          L3_1(L4_1)
          L3_1 = _UPVALUE3_.Module
          L3_1 = L3_1.SystemSetting
          L4_1 = L3_1
          L3_1 = L3_1.SetDataByIDHD
          L5_1 = "SpeakingChanel"
          L6_1 = _UPVALUE3_.ESpeakingChanel
          L6_1 = L6_1.Team
          L3_1(L4_1, L5_1, L6_1)
        end
      end
    else
      L2_1 = _UPVALUE3_.EGVoiceButtonType
      L2_1 = L2_1.Camp
      if L1_1 ~= L2_1 then
        L2_1 = _UPVALUE3_.EGVoiceButtonType
        L2_1 = L2_1.CampPress
        if L1_1 ~= L2_1 then
          goto lbl_159
        end
      end
      L2_1 = _UPVALUE3_.EGVoiceButtonType
      L2_1 = L2_1.CampPress
      L2_1 = L1_1 == L2_1
      L3_1 = _UPVALUE1_
      L4_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged camp before"
      L3_1(L4_1)
      L3_1 = IsMicrophoneChannelAvailable
      L4_1 = _UPVALUE3_.ESpeakingChanel
      L4_1 = L4_1.All
      L3_1 = L3_1(L4_1)
      if L3_1 then
        L3_1 = _UPVALUE1_
        L4_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged camp to all"
        L3_1(L4_1)
        if L2_1 then
          L3_1 = SetMicrophoneButtonType
          L4_1 = _UPVALUE3_.EGVoiceButtonType
          L4_1 = L4_1.AllPress
          L3_1(L4_1)
        else
          L3_1 = SetMicrophoneButtonType
          L4_1 = _UPVALUE3_.EGVoiceButtonType
          L4_1 = L4_1.All
          L3_1(L4_1)
        end
      else
        L3_1 = _UPVALUE1_
        L4_1 = "GVoiceLogic._OnCommanderChannelVoiceAuthorityChanged camp to team"
        L3_1(L4_1)
        if L2_1 then
          L3_1 = SetMicrophoneButtonType
          L4_1 = _UPVALUE3_.EGVoiceButtonType
          L4_1 = L4_1.TeamPress
          L3_1(L4_1)
        else
          L3_1 = SetMicrophoneButtonType
          L4_1 = _UPVALUE3_.EGVoiceButtonType
          L4_1 = L4_1.Team
          L3_1(L4_1)
        end
      end
    end
  end
  ::lbl_159::
end

-- Original source =?, lines 2691-2697.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnCurStageChanged]
GVoiceLogic.OnCurStageChanged = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._OnCurStageChanged _curStage"
  L3_1 = _UPVALUE1_
  L4_1 = "-new stage:"
  L5_1 = A0_1
  L1_1(L2_1, L3_1, L4_1, L5_1)
  _UPVALUE1_ = A0_1
  L1_1 = _UPVALUE2_.PreMatch
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE3_._JoinInGameRoom_All
    L1_1()
  end
end

-- Original source =?, lines 2700-2702.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnTeamIdentityReplicate]
GVoiceLogic.OnTeamIdentityReplicate = function()
  local L0_1, L1_1
end

-- Original source =?, lines 2704-2746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:OnIdentityChange]
GVoiceLogic.OnIdentityChange = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = IsCommanderGameMode
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_
    L1_1 = "GVoiceLogic.OnIdentityChange not IsCommanderGameMode"
    L0_1(L1_1)
    return
  end
  L0_1 = _UPVALUE2_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.GetPlayerState
  L0_1 = L0_1(L1_1)
  L1_1 = 0
  if L0_1 ~= nil then
    L3_1 = L0_1
    L2_1 = L0_1.GetTeamIdentity
    L2_1 = L2_1(L3_1)
    L1_1 = L2_1
  end
  if L1_1 == 0 then
    L2_1 = _UPVALUE3_
    L3_1 = "GVoiceLogic.OnIdentityChange identity == 0"
    L2_1(L3_1)
    return
  end
  L2_1 = _UPVALUE2_.Module
  L2_1 = L2_1.GVoice
  L2_1 = L2_1.Field
  L3_1 = L2_1
  L2_1 = L2_1.GetIdentity
  L2_1 = L2_1(L3_1)
  if L2_1 == L1_1 then
    return
  end
  L3_1 = _UPVALUE2_.Module
  L3_1 = L3_1.GVoice
  L3_1 = L3_1.Field
  L4_1 = L3_1
  L3_1 = L3_1.SetIdentity
  L5_1 = L1_1
  L3_1(L4_1, L5_1)
  L3_1 = GetMicrophoneButtonType
  L3_1 = L3_1()
  L4_1 = _UPVALUE1_
  L5_1 = "GVoiceLogic.OnIdentityChange identify:"
  L6_1 = L2_1
  L7_1 = L1_1
  L8_1 = "buttonType:"
  L9_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  if L1_1 <= 1 then
    L4_1 = IsCampButton
    L5_1 = L3_1
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = IsPressButtonType
      L5_1 = L3_1
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L4_1 = SetMicrophoneButtonType
        L5_1 = _UPVALUE2_.EGVoiceButtonType
        L5_1 = L5_1.AllPress
        L4_1(L5_1)
      else
        L4_1 = SetMicrophoneButtonType
        L5_1 = _UPVALUE2_.EGVoiceButtonType
        L5_1 = L5_1.All
        L4_1(L5_1)
      end
    end
  else
    L4_1 = IsCampButton
    L5_1 = L3_1
    L4_1 = L4_1(L5_1)
    if not L4_1 then
      L4_1 = IsPressButtonType
      L5_1 = L3_1
      L4_1 = L4_1(L5_1)
      if L4_1 then
        L4_1 = SetMicrophoneButtonType
        L5_1 = _UPVALUE2_.EGVoiceButtonType
        L5_1 = L5_1.CampPress
        L4_1(L5_1)
      else
        L4_1 = SetMicrophoneButtonType
        L5_1 = _UPVALUE2_.EGVoiceButtonType
        L5_1 = L5_1.Camp
        L4_1(L5_1)
      end
      L4_1 = _UPVALUE2_.IsMobile
      L4_1 = L4_1()
      if L4_1 then
        L4_1 = SetSpeakerButtonType
        L5_1 = _UPVALUE2_.EGVoiceButtonType
        L5_1 = L5_1.Camp
        L4_1(L5_1)
      end
    end
  end
end

-- Original source =?, lines 2748-2762.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:ResetCampButtonTypeToNarmal]
GVoiceLogic.ResetCampButtonTypeToNarmal = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = GetMicrophoneButtonType
  L0_1 = L0_1()
  L1_1 = GetSpeakerButtonType
  L1_1 = L1_1()
  L2_1 = _UPVALUE1_.EGVoiceButtonType
  L2_1 = L2_1.Camp
  if L0_1 == L2_1 then
    L2_1 = _UPVALUE1_.EGVoiceButtonType
    L0_1 = L2_1.All
    L2_1 = SetMicrophoneButtonType
    L3_1 = L0_1
    L2_1(L3_1)
  else
    L2_1 = _UPVALUE1_.EGVoiceButtonType
    L2_1 = L2_1.CampPress
    if L0_1 == L2_1 then
      L2_1 = _UPVALUE1_.EGVoiceButtonType
      L0_1 = L2_1.AllPress
      L2_1 = SetMicrophoneButtonType
      L3_1 = L0_1
      L2_1(L3_1)
    end
  end
  L2_1 = _UPVALUE1_.EGVoiceButtonType
  L2_1 = L2_1.Camp
  if L1_1 == L2_1 then
    L2_1 = _UPVALUE1_.EGVoiceButtonType
    L1_1 = L2_1.All
    L2_1 = SetSpeakerButtonType
    L3_1 = L1_1
    L2_1(L3_1)
  end
end

-- Original source =?, lines 2767-2775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_InGameSpeakDurationStart]
GVoiceLogic.InGameSpeakDurationStart = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._InGameSpeakDurationStart"
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.os
  L0_1 = L0_1.time
  L0_1 = L0_1()
  _UPVALUE1_ = L0_1
  L0_1 = _UPVALUE2_.os
  L0_1 = L0_1.time
  L0_1 = L0_1()
  _UPVALUE3_ = L0_1
  L0_1 = _UPVALUE5_.GetMicrophoneButtonType
  L0_1 = L0_1()
  _UPVALUE4_ = L0_1
  L0_1 = _UPVALUE5_._OnInGameMicrophoneButtonTypeChange
  L1_1 = _UPVALUE4_
  L0_1(L1_1)
  L0_1 = {}
  _UPVALUE6_ = L0_1
  L0_1 = true
  _UPVALUE7_ = L0_1
end

-- Original source =?, lines 2777-2786.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_InGameSpeakDurationFinish]
GVoiceLogic.InGameSpeakDurationFinish = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._InGameSpeakDurationFinish"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_._OnInGameMicrophoneButtonTypeChange
  L1_1 = _UPVALUE2_
  L0_1(L1_1)
  L0_1 = false
  _UPVALUE3_ = L0_1
  L0_1 = _UPVALUE1_._OnTlogReportGameSpeakDurations
  L0_1()
  L0_1 = 0
  _UPVALUE4_ = L0_1
  L0_1 = 0
  _UPVALUE5_ = L0_1
  L0_1 = 0
  _UPVALUE2_ = L0_1
  L0_1 = {}
  _UPVALUE6_ = L0_1
end

-- Original source =?, lines 2788-2819.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnInGameMicrophoneButtonTypeChange]
GVoiceLogic.OnInGameMicrophoneButtonTypeChange = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = _ENV
  L2_1 = "GVoiceLogic._OnTlogReportGameSpeakDurations buttonType"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_
  if not L1_1 then
    L1_1 = _ENV
    L2_1 = "GVoiceLogic._OnTlogReportGameSpeakDurations not _inGameSpeakDurationFlag"
    L1_1(L2_1)
    return
  end
  L1_1 = _UPVALUE2_.IsPressButtonType
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE3_.os
  L2_1 = L2_1.time
  L2_1 = L2_1()
  L3_1 = _UPVALUE4_
  L3_1 = L2_1 - L3_1
  L4_1 = _UPVALUE6_
  L4_1 = _UPVALUE5_[L4_1]
  if not L4_1 then
    L4_1 = _UPVALUE6_
    _UPVALUE5_[L4_1] = 0
  end
  if L1_1 then
    L4_1 = _UPVALUE7_
    if L4_1 then
      L4_1 = _UPVALUE6_
      L5_1 = _UPVALUE6_
      L5_1 = _UPVALUE5_[L5_1]
      L5_1 = L5_1 + L3_1
      _UPVALUE5_[L4_1] = L5_1
    end
  else
    L4_1 = _UPVALUE6_
    L5_1 = _UPVALUE6_
    L5_1 = _UPVALUE5_[L5_1]
    L5_1 = L5_1 + L3_1
    _UPVALUE5_[L4_1] = L5_1
  end
  _UPVALUE4_ = L2_1
  _UPVALUE6_ = A0_1
  L4_1 = _UPVALUE8_
  _UPVALUE7_ = L4_1
end

-- Original source =?, lines 2821-2861.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GVoiceModule.Logic.GVoiceLogic][string:_OnTlogReportGameSpeakDurations]
GVoiceLogic.OnTlogReportGameSpeakDurations = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = _ENV
  L1_1 = "GVoiceLogic._OnTlogReportGameSpeakDurations"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.MatchServer
  L1_1 = L0_1
  L0_1 = L0_1.GetMatchId
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.GameMode
  L2_1 = L1_1
  L1_1 = L1_1.GetGameRuleByMatchModeId
  L3_1 = L0_1
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE1_.pb
  L2_1 = L2_1.DSChatRealTimeVoiceFlow
  L3_1 = L2_1
  L2_1 = L2_1.New
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.MatchServer
  L4_1 = L3_1
  L3_1 = L3_1.GetDsRoomId
  L3_1 = L3_1(L4_1)
  L2_1.RoomID = L3_1
  L3_1 = _UPVALUE1_.Server
  L3_1 = L3_1.MatchServer
  L4_1 = L3_1
  L3_1 = L3_1.GetDsTeamId
  L3_1 = L3_1(L4_1)
  L2_1.TeamID = L3_1
  L3_1 = _UPVALUE2_
  L2_1.FirstStartTime = L3_1
  L3_1 = _UPVALUE3_
  L2_1.MicState = L3_1
  L2_1.VoiceDuration = 0
  L2_1.GroupVoiceDuration = 0
  L2_1.TeamVoiceDuration = 0
  L2_1.SideVoiceDuration = 0
  L2_1.MatchGameRule = L1_1
  L3_1 = _UPVALUE1_.pairs
  L4_1 = _UPVALUE4_
  L3_1, L4_1, L5_1 = L3_1(L4_1)
  for L6_1, L7_1 in L3_1, L4_1, L5_1 do
    L8_1 = _UPVALUE1_.EGVoiceButtonType
    L8_1 = L8_1.Close
    if L6_1 ~= L8_1 then
      L8_1 = _UPVALUE1_.EGVoiceButtonType
      L8_1 = L8_1.ClosePress
      if L6_1 == L8_1 then
      else
        L8_1 = _UPVALUE1_.EGVoiceButtonType
        L8_1 = L8_1.Team
        if L6_1 ~= L8_1 then
          L8_1 = _UPVALUE1_.EGVoiceButtonType
          L8_1 = L8_1.TeamPress
          if L6_1 ~= L8_1 then
            goto lbl_61
          end
        end
        L8_1 = L2_1.GroupVoiceDuration
        L8_1 = L8_1 + L7_1
        L2_1.GroupVoiceDuration = L8_1
        goto lbl_84
        ::lbl_61::
        L8_1 = _UPVALUE1_.EGVoiceButtonType
        L8_1 = L8_1.All
        if L6_1 ~= L8_1 then
          L8_1 = _UPVALUE1_.EGVoiceButtonType
          L8_1 = L8_1.AllPress
          if L6_1 ~= L8_1 then
            goto lbl_73
          end
        end
        L8_1 = L2_1.TeamVoiceDuration
        L8_1 = L8_1 + L7_1
        L2_1.TeamVoiceDuration = L8_1
        goto lbl_84
        ::lbl_73::
        L8_1 = _UPVALUE1_.EGVoiceButtonType
        L8_1 = L8_1.Camp
        if L6_1 ~= L8_1 then
          L8_1 = _UPVALUE1_.EGVoiceButtonType
          L8_1 = L8_1.CampPress
          if L6_1 ~= L8_1 then
            goto lbl_84
          end
        end
        L8_1 = L2_1.SideVoiceDuration
        L8_1 = L8_1 + L7_1
        L2_1.SideVoiceDuration = L8_1
      end
    end
    ::lbl_84::
  end
  L3_1 = L2_1.GroupVoiceDuration
  L4_1 = L2_1.TeamVoiceDuration
  L3_1 = L3_1 + L4_1
  L4_1 = L2_1.SideVoiceDuration
  L3_1 = L3_1 + L4_1
  L2_1.VoiceDuration = L3_1
  L3_1 = _UPVALUE1_.pb
  L3_1 = L3_1.CSFriendVoiceDurationReportReq
  L4_1 = L3_1
  L3_1 = L3_1.New
  L3_1 = L3_1(L4_1)

  function L4_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = _UPVALUE0_.loginfo
    L2_2 = "GVoiceLogic._OnTlogReportGameSpeakDurations CSFriendVoiceDurationReportReq res.result:"
    L3_2 = _UPVALUE0_.tostring
    L4_2 = A0_2.result
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
  end

  L5_1 = L2_1.GroupVoiceDuration
  L3_1.group_voice_duration = L5_1
  L5_1 = L2_1.TeamVoiceDuration
  L3_1.team_voice_duration = L5_1
  L5_1 = L2_1.SideVoiceDuration
  L3_1.side_voice_duration = L5_1
  L6_1 = L3_1
  L5_1 = L3_1.Request
  L7_1 = L4_1
  L5_1(L6_1, L7_1)
  L5_1 = _UPVALUE1_.logtable
  L6_1 = L2_1
  L5_1(L6_1)
  L5_1 = _UPVALUE5_.AddTglog
  L6_1 = L2_1
  L5_1(L6_1)
end

return GVoiceLogic
