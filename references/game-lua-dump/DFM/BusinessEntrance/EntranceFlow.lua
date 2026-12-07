-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.BusinessEntrance.EntranceFlow
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local EntranceFlow = {}

-- Original source =?, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:GPUCrashDebuggingWarning].<upvalue:(*no name)>
EntranceFlow.GPUCrashDebuggingWarning = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = print
  L1_1 = "[FlowLog - EntranceFlow]  "
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 16-56.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:LuaWarmupEntrance]
EntranceFlow.LuaWarmupEntrance = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "LuaWarmupEntrance"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.SetBool
  L1_1 = "ConsoleVariables"
  L2_1 = "s.FastSyncLoad"
  L3_1 = false
  L4_1 = "Engine"
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE1_.SetBool
  L1_1 = "ConsoleVariables"
  L2_1 = "s.FastSyncLoad.SkipUnrelatedPostload"
  L3_1 = false
  L4_1 = "Engine"
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE2_.FConfigCacheIni
  L0_1 = L0_1.LoadGlobalIni
  L1_1 = "Engine"
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE2_.FConfigCacheIni
  L1_1 = L1_1.GetGlobalConfig
  L1_1 = L1_1()
  L3_1 = L1_1
  L2_1 = L1_1.Flush
  L4_1 = false
  L5_1 = L0_1
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.UKismetSystemLibrary
  L2_1 = L2_1.ExecuteConsoleCommand
  L3_1 = _UPVALUE2_.GetGameInstance
  L3_1 = L3_1()
  L4_1 = "s.FastSyncLoad 0"
  L5_1 = nil
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.UKismetSystemLibrary
  L2_1 = L2_1.ExecuteConsoleCommand
  L3_1 = _UPVALUE2_.GetGameInstance
  L3_1 = L3_1()
  L4_1 = "s.FastSyncLoad.SkipUnrelatedPostload 0"
  L5_1 = nil
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.UKismetSystemLibrary
  L2_1 = L2_1.ExecuteConsoleCommand
  L3_1 = _UPVALUE2_.GetGameInstance
  L3_1 = L3_1()
  L4_1 = "r.ThreadSafeConstructTickable 0"
  L5_1 = nil
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.UKismetSystemLibrary
  L2_1 = L2_1.ExecuteConsoleCommand
  L3_1 = _UPVALUE2_.GetGameInstance
  L3_1 = L3_1()
  L4_1 = "r.SkipGetTickableGameObjectWorld 1"
  L5_1 = nil
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.logerror
  L3_1 = "[viper]LuaWarmupEntrance, close fastload!!!!!"
  L2_1(L3_1)
  L2_1 = _UPVALUE2_.UKismetSystemLibrary
  L2_1 = L2_1.ExecuteConsoleCommand
  L3_1 = _UPVALUE2_.GetGameInstance
  L3_1 = L3_1()
  L4_1 = "Weapon.Fallback.CheckBaseItemLoadStatus false"
  L5_1 = nil
  L2_1(L3_1, L4_1, L5_1)
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.IsFrameRootAvailable
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE2_.Facade
    L2_1 = L2_1.UIManager
    L3_1 = L2_1
    L2_1 = L2_1.InitUILayers
    L2_1(L3_1)
  end
  L2_1 = _UPVALUE3_.GCloudEntrance
  L2_1()
  L2_1 = _UPVALUE2_.IsHD
  L2_1 = L2_1()
  if not L2_1 then
    L2_1 = _UPVALUE4_
    if L2_1 then
      L2_1 = _UPVALUE2_.Facade
      L2_1 = L2_1.SoundManager
      L3_1 = L2_1
      L2_1 = L2_1.PlayLoginStartBGM
      L2_1(L3_1)
    end
  end
  L2_1 = _UPVALUE2_.REGION_OVERSEAS
  if L2_1 then
    L2_1 = _UPVALUE2_.pcall
    L3_1 = _UPVALUE2_.require
    L4_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS"
    L2_1, L3_1 = L2_1(L3_1, L4_1)
    if L2_1 and L3_1 then
      L4_1 = L3_1.ReportLaunchStep_ClientLaunch
      if L4_1 then
        L4_1 = L3_1.ReportLaunchStep_ClientLaunch
        L4_1()
      end
    end
  end
end

-- Original source =?, lines 59-62.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:HotFixEntrance]
EntranceFlow.HotFixEntrance = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "GFHotfix_InitHotfixBusiness"
  L0_1(L1_1)
end

-- Original source =?, lines 64-74.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:GCloudEntrance]
EntranceFlow.GCloudEntrance = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "GFHotfix_InitGCloudBusiness"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.UKismetSystemLibrary
  L0_1 = L0_1.ExecuteConsoleCommand
  L1_1 = _UPVALUE1_.GetGameInstance
  L1_1 = L1_1()
  L2_1 = "log LogSdk Display"
  L3_1 = nil
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.ModuleManager
  L1_1 = L0_1
  L0_1 = L0_1.IsModuleValid
  L2_1 = "CommonUILibrary"
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = _UPVALUE1_.trycall
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "CommonUILibrary"
    L4_1 = false
    L5_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  end
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ServerManager
  L1_1 = L1_1.InitServer
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L3_1 = "SDKInfo"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.ModuleManager
  L1_1 = L0_1
  L0_1 = L0_1.IsModuleValid
  L2_1 = "GCloudSDK"
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = _UPVALUE1_.trycall
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "GCloudSDK"
    L0_1(L1_1, L2_1, L3_1)
  end
end

-- Original source =?, lines 81-114.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:DeviceCheckEntrance]
EntranceFlow.DeviceCheckEntrance = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L0_1 = _ENV
  L1_1 = "GFDeviceCheck_CheckDevice"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.GCloudEntrance
  L0_1()
  L0_1 = _UPVALUE2_.PLATFORM_IOS
  if L0_1 then
    L0_1 = _UPVALUE2_.ULuaExtension
    L0_1 = L0_1.PrintLuaHotFixFiles
    L0_1()
  end
  L0_1 = _UPVALUE2_.ULuaExtension
  L0_1 = L0_1.GetLuaErrTipsFlag
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE2_.VersionUtil
    L0_1 = L0_1.IsPreRelease
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_46
    end
  end
  L0_1 = _UPVALUE2_.ULuaExtension
  L0_1 = L0_1.IsLuaDebug
  L0_1 = L0_1()
  L1_1 = _UPVALUE2_.ULuaExtension
  L1_1 = L1_1.GetLuaDebugPath
  L1_1 = L1_1()
  L2_1 = ""
  if L0_1 then
    L3_1 = "你正在使用LuaDebug！"
    L4_1 = L1_1
    L3_1 = L3_1 .. L4_1
    L4_1 = "我知道了，继续"
    L5_1 = _UPVALUE2_.Module
    L5_1 = L5_1.GCloudSDK
    L6_1 = L5_1
    L5_1 = L5_1.ShowCommonTip
    L7_1 = L3_1
    L8_1 = L4_1
    L9_1 = nil
    L10_1 = true
    
    function L11_1()
      local L0_2, L1_2
    end
    
    L12_1 = nil
    L13_1 = true
    L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  end
  ::lbl_46::
  L0_1 = _UPVALUE2_.VersionUtil
  L0_1 = L0_1.IsRelease
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE2_.VersionUtil
    L0_1 = L0_1.IsPreRelease
    L0_1 = L0_1()
    if L0_1 then
      L0_1 = _UPVALUE3_
      L1_1 = L0_1
      L0_1 = L0_1.GetMoLiFlag
      L0_1 = L0_1(L1_1)
      if L0_1 == 1 then
        L0_1 = _UPVALUE4_.GetCDNInfoMgrIns
        L1_1 = _UPVALUE2_.GetGameInstance
        L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L1_1()
        L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
        if L0_1 then
          L2_1 = L0_1
          L1_1 = L0_1.GetCachedMetaVersion
          L1_1 = L1_1(L2_1)
          if L1_1 ~= 0 then
            L1_1 = "【致命错误】此次Lua热更没有拉到任何内容！！！如果你在验证某个热更内容，请手动重启再试。如果重启之后还报错请在群里截图并@xxwwzhang"
            L2_1 = "我知道了，马上重启"
            L3_1 = _UPVALUE2_.Module
            L3_1 = L3_1.GCloudSDK
            L4_1 = L3_1
            L3_1 = L3_1.ShowCommonTip
            L5_1 = L1_1
            L6_1 = L2_1
            L7_1 = nil
            L8_1 = true
            
            function L9_1()
              local L0_2, L1_2
            end
            
            L10_1 = nil
            L11_1 = true
            L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
          end
        end
      end
    end
  end
  L0_1 = _UPVALUE1_.DoDeviceCheck
  L0_1()
end

-- Original source =?, lines 116-188.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:DoDeviceCheck]
EntranceFlow.DoDeviceCheck = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
  L0_1 = trycall
  L1_1 = require
  L2_1 = "DFM.YxFramework.Util.ApmUtil"
  L0_1(L1_1, L2_1)
  L0_1 = import
  L1_1 = "DFMGameplayGlobalDelegates"
  L0_1 = L0_1(L1_1)
  L0_1 = L0_1.Get
  L1_1 = GetGameInstance
  L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  L1_1 = VersionUtil
  L1_1 = L1_1.IsVersionUsable
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = VersionUtil
    L1_1 = L1_1.GetVersionFull
    L1_1 = L1_1()
    L2_1 = NSLOCTEXT
    L3_1 = "GlobalText"
    L4_1 = "Lua_EntranceFlow_AppVersionLimitText"
    L5_1 = "当前版本已停止维护，请前往应用商店下载最新版本"
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    L3_1 = NSLOCTEXT
    L4_1 = "GlobalText"
    L5_1 = "Lua_EntranceFlow_QuitGame"
    L6_1 = "确定"
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    L4_1 = Module
    L4_1 = L4_1.GCloudSDK
    L5_1 = L4_1
    L4_1 = L4_1.ShowCommonTip
    L6_1 = L2_1
    L7_1 = L3_1
    L8_1 = nil
    L9_1 = true
    
    function L10_1()
      local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
      L0_2 = logerror
      L1_2 = "[aidenliao] Cur Version not available, set from maple!"
      L0_2(L1_2)
      L0_2 = import
      L1_2 = "EQuitPreference"
      L0_2 = L0_2(L1_2)
      L1_2 = UKismetSystemLibrary
      L1_2 = L1_2.QuitGame
      L2_2 = GetGameInstance
      L2_2 = L2_2()
      L3_2 = nil
      L4_2 = L0_2.Quit
      L5_2 = false
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
    
    L11_1 = nil
    L12_1 = false
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
    L4_1 = _UPVALUE1_
    if L4_1 then
      L4_1 = _UPVALUE1_
      L5_1 = L4_1
      L4_1 = L4_1.FinishStep
      L6_1 = "DeviceCheck"
      L7_1 = _UPVALUE2_.ELSR_Failed
      L8_1 = "App Version Limit "
      L9_1 = L1_1
      L8_1 = L8_1 .. L9_1
      L4_1(L5_1, L6_1, L7_1, L8_1)
    end
    return
  end
  L1_1 = ApmUtil
  L1_1 = L1_1.IsDeviceCanLogin
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = NSLOCTEXT
    L2_1 = "GlobalText"
    L3_1 = "Lua_EntranceFlow_DeviceLimitText"
    L4_1 = "您当前的机型不在此版本的适配范围内，后续会开放更多机型。\n《三角洲行动》支持多端互通，您可以尝试使用其他平台进行游戏，详细信息请前往官网（df.qq.com）获取。"
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L2_1 = NSLOCTEXT
    L3_1 = "GlobalText"
    L4_1 = "Lua_EntranceFlow_QuitGame"
    L5_1 = "确定"
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    L3_1 = Module
    L3_1 = L3_1.GCloudSDK
    L4_1 = L3_1
    L3_1 = L3_1.ShowCommonTip
    L5_1 = L1_1
    L6_1 = L2_1
    L7_1 = nil
    L8_1 = true
    
    function L9_1()
      local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
      L0_2 = _UPVALUE0_
      L1_2 = "[aidenliao]当前设备不满足运行要求，强制退出。"
      L0_2(L1_2)
      L0_2 = import
      L1_2 = "EQuitPreference"
      L0_2 = L0_2(L1_2)
      L1_2 = UKismetSystemLibrary
      L1_2 = L1_2.QuitGame
      L2_2 = GetGameInstance
      L2_2 = L2_2()
      L3_2 = nil
      L4_2 = L0_2.Quit
      L5_2 = false
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
    
    L10_1 = nil
    L11_1 = false
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
    L3_1 = _UPVALUE1_
    if L3_1 then
      L3_1 = _UPVALUE1_
      L4_1 = L3_1
      L3_1 = L3_1.FinishStep
      L5_1 = "DeviceCheck"
      L6_1 = _UPVALUE2_.ELSR_Failed
      L7_1 = "Device Check Limit"
      L3_1(L4_1, L5_1, L6_1, L7_1)
    end
    return
  end
  L1_1 = ApmUtil
  L1_1 = L1_1.DoesDeviceNeedToUpgrade
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = Facade
    L1_1 = L1_1.ConfigManager
    L2_1 = L1_1
    L1_1 = L1_1.GetUserInt
    L3_1 = "TipCount"
    L4_1 = 0
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    if L1_1 < 3 then
      L2_1 = Facade
      L2_1 = L2_1.ConfigManager
      L3_1 = L2_1
      L2_1 = L2_1.SetUserInt
      L4_1 = "TipCount"
      L5_1 = L1_1 + 1
      L2_1(L3_1, L4_1, L5_1)
      L2_1 = NSLOCTEXT
      L3_1 = "GlobalText"
      L4_1 = "Lua_EntranceFlow_DeviceNeedUpdate"
      L5_1 = "亲爱的干员，您的手机驱动版本过低，会影响游戏画面质量和稳定性，建议您升级手机系统到最新版本。"
      L2_1 = L2_1(L3_1, L4_1, L5_1)
      L3_1 = NSLOCTEXT
      L4_1 = "GlobalText"
      L5_1 = "Lua_EntranceFlow_QuitGame"
      L6_1 = "确定"
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      L4_1 = Module
      L4_1 = L4_1.GCloudSDK
      L5_1 = L4_1
      L4_1 = L4_1.ShowCommonTip
      L6_1 = L2_1
      L7_1 = L3_1
      L8_1 = nil
      L9_1 = true
      
      function L10_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = _UPVALUE0_
        if L0_2 then
          L0_2 = _UPVALUE0_
          L1_2 = L0_2
          L0_2 = L0_2.FinishStep
          L2_2 = "DeviceCheck"
          L3_2 = _UPVALUE1_.ELSR_Success
          L4_2 = ""
          L0_2(L1_2, L2_2, L3_2, L4_2)
        end
      end
      
      L11_1 = nil
      L12_1 = true
      L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
      return
    end
  end
  L1_1 = ApmUtil
  L1_1 = L1_1.CheckOSVersion
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = NSLOCTEXT
    L2_1 = "GlobalText"
    L3_1 = "Lua_EntranceFlow_OSVersionIsLow"
    L4_1 = "亲爱的干员，当前系统版本过低，为提供更好的游戏体验，建议您升级系统版本"
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L2_1 = NSLOCTEXT
    L3_1 = "GlobalText"
    L4_1 = "Lua_EntranceFlow_QuitGame"
    L5_1 = "确定"
    L2_1 = L2_1(L3_1, L4_1, L5_1)
    L3_1 = logwarning
    L4_1 = "[bryanyang]ApmUtil.CheckOSVersion"
    L3_1(L4_1)
    L3_1 = Module
    L3_1 = L3_1.GCloudSDK
    L4_1 = L3_1
    L3_1 = L3_1.ShowCommonTip
    L5_1 = L1_1
    L6_1 = L2_1
    L7_1 = nil
    L8_1 = true
    L9_1 = nil
    L10_1 = nil
    L11_1 = true
    L12_1 = true
    L13_1 = true
    L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1)
  end
  L1_1 = _UPVALUE1_
  if L1_1 then
    L1_1 = _UPVALUE1_
    L2_1 = L1_1
    L1_1 = L1_1.FinishStep
    L3_1 = "DeviceCheck"
    L4_1 = _UPVALUE2_.ELSR_Success
    L5_1 = ""
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.OnDeviceCheckEnd
    L3_1 = true
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 190-229.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:InstallPathCheckEntrance]
EntranceFlow.InstallPathCheckEntrance = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "GFInstallPathCheck_CheckPath"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.import
  L1_1 = "DFMGameplayGlobalDelegates"
  L0_1 = L0_1(L1_1)
  L0_1 = L0_1.Get
  L1_1 = _UPVALUE1_.GetGameInstance
  L1_1, L2_1, L3_1, L4_1, L5_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE2_
  if L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = L1_1
    L1_1 = L1_1.FinishStep
    L3_1 = "InstallPathCheck"
    L4_1 = _UPVALUE3_.ELSR_Success
    L5_1 = ""
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.OnInstallPathCheckEnd
    L3_1 = true
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 231-238.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:VersionUpdateEntrance]
EntranceFlow.VersionUpdateEntrance = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "GFVersionUpdate_InitVersionUpdateBusiness"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.UKismetSystemLibrary
  L0_1 = L0_1.ExecuteConsoleCommand
  L1_1 = _UPVALUE1_.GetGameInstance
  L1_1 = L1_1()
  L2_1 = "log LogSdkDolphin Display"
  L3_1 = nil
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "VersionUpdate"
  L0_1(L1_1, L2_1, L3_1)
end

-- Original source =?, lines 240-252.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:PufferUpdateEntrance]
EntranceFlow.PufferUpdateEntrance = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "GFVersionUpdate_PufferUpdateBusiness"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.IsMobile
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE1_.trycall
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "Permission"
    L4_1 = false
    L0_1(L1_1, L2_1, L3_1, L4_1)
  end
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "LitePackage"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
end

-- Original source =?, lines 254-468.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:ApplyShippingLogRule]
EntranceFlow.ApplyShippingLogRule = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = GetGameInstance
  L0_1 = L0_1()
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log global log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log global error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogTemp Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogCheckComponents Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log GameCore Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogCheckSubobjects Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogAbilitySystem Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogRuntimeIconMaker Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogStreaming Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMovieScene Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMHUD Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogDeadBody Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogDFMAbility Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogUObjectBase Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogStreamableManager Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMaterial Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSkeletalMesh Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogProperty Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log HotUpdate Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMaple Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGarbage Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogCDNInfoMgr Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGameLoading Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogDFGameLaunch Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogCharacterMovement Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogRuntimeSkeletalMesh Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponSystem Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponZoom Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponPAnim Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponDecal Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponCrosshair Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponStable Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFile Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogOpenWorldStreaming Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeGame Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogACE Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogDFMGameTss Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogPSOCacheSys Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPVehicle Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log DFLogDFMGameHud Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSdk Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMinimap Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogBlueprintPlunder Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSeamlessTravel Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogReconnect Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSeamlessEnter Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogStartSpotAlloc Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogRemapNetGUID Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPActorChannel Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSeamlessObj Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log GPSequence Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPCharacter Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGpCharacterMovement Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogRedeploy Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogRedeployPoint Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogRedeployHudLogic Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogRedeployView Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogPlayerExit Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogAirDropVehicle Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogStatistics Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPQuest Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogQuestClientProxy Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMarkerManager Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMarkerItem Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSubtitleSubsystem Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSeamlessEnterUI Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogCharacterAppearance Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGameVersionUtils Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSdkGVoice Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMGVoice Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log GameCoreDataTable Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogReplay Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPReplay Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log DFLogDFMVehicle Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogCharacterFSM Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPHighlightMoment Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log DFLogArena Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = L0_1
    L3_1 = "log LogGPInput Display"
    L4_1 = nil
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = L0_1
    L3_1 = "log LogGamepadInput Display"
    L4_1 = nil
    L1_1(L2_1, L3_1, L4_1)
  else
    L1_1 = UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = L0_1
    L3_1 = "log LogGPInput Warning"
    L4_1 = nil
    L1_1(L2_1, L3_1, L4_1)
  end
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogInput Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPAudio Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogAkAudio Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMGuide Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSGuide Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMLitePackage Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMGunsmith Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMSettlement Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSSettlement Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMVehicle Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMArmedForce Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSArmedForce Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSInventory Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogLoad Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogInit Fatal"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogFSR2 Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogFSR3 Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMemory Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWindows Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log InputHelper Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogPerfGear Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogD3D11RHI Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogD3D12RHI Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMetaperf Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogETWCapture Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPGameFlow Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogETWCapture Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogD3D11Bridge Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogD3D12Bridge Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogPerfMonitor Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogHardwareParamHelper Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogStreamlineD3D12RHIPreInit Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogDataTableHotFix Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogInteractSystem Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogFootball Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogHudFramework Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = UKismetSystemLibrary
    L1_1 = L1_1.ExecuteConsoleCommand
    L2_1 = L0_1
    L3_1 = "log LogGlassOpt Log"
    L4_1 = nil
    L1_1(L2_1, L3_1, L4_1)
  end
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogRelink2 Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogLoadAniOnCommand Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogFortificationSystem Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogSkeletalMeshMergeRuntime Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogDisplayInputAction Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPAttribute Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogItem Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogBuffSystem Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponSkin Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponMeshProxy Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponOb Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponManager Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponProjectileReplicate Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogMLobbyDisplay Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogHall Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMLogin Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMReconcile Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMPay Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSPay Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMGCloudSDK Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMReward Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogKeySetting Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogCrashSightWin Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGamelet Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponThermalImaging Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponAdapterScopeSceneCapture Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponAdapterScope Display"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponAdapterScopeMask Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeaponBarHudView Warning"
  L1_1(L2_1, L3_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogWeatherManager Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogOpenWorldCore Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFResourceManagerStub Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFResourceManager Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerRule Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerTheme Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerNav Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerStack Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerPop Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerSub Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerHUD Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerLayer Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerLink Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerAliveCount Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerRes Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerAnim Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerIns Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFUIManagerInput Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log HallSceneVideoPlayerComponent Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFGameFlowManager Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFGameFlowManagerBHD Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaFBHDController Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMLobbyBHD Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMReconnect Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSBHD Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSMatch Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSTeam Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaSAccount Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log DFLogDFMGameSDK Log"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LuaMCommonTips Error"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogDFLoading Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = L0_1
  L3_1 = "log LogGPGameLoading Warning"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = LogUtil
  L1_1 = L1_1.updateLogCategoryCurLevel
  L1_1()
end

-- Original source =?, lines 751-771.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:InitCommonUIModules]
EntranceFlow.InitCommonUIModules = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.IsFrameRootAvailable
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L0_1 = Facade
    L0_1 = L0_1.UIManager
    L1_1 = L0_1
    L0_1 = L0_1.InitUILayers
    L0_1(L1_1)
  end
  L0_1 = Facade
  L0_1 = L0_1.ModuleManager
  L1_1 = L0_1
  L0_1 = L0_1.IsModuleValid
  L2_1 = "CommonUILibrary"
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = trycall
    L1_1 = Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "CommonUILibrary"
    L4_1 = false
    L5_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  end
  L0_1 = Facade
  L0_1 = L0_1.ModuleManager
  L1_1 = L0_1
  L0_1 = L0_1.IsModuleValid
  L2_1 = "CommonWidget"
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = trycall
    L1_1 = Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "CommonWidget"
    L4_1 = false
    L5_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  end
  L0_1 = Facade
  L0_1 = L0_1.ModuleManager
  L1_1 = L0_1
  L0_1 = L0_1.IsModuleValid
  L2_1 = "CommonTips"
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = trycall
    L1_1 = Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "CommonTips"
    L4_1 = false
    L5_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  end
  L0_1 = Facade
  L0_1 = L0_1.ModuleManager
  L1_1 = L0_1
  L0_1 = L0_1.IsModuleValid
  L2_1 = "CommonBar"
  L0_1 = L0_1(L1_1, L2_1)
  if not L0_1 then
    L0_1 = trycall
    L1_1 = Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "CommonBar"
    L4_1 = nil
    L5_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 773-829.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:CheckSystemVersionHD]
EntranceFlow.CheckSystemVersionHD = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
  L0_1 = _ENV
  L1_1 = "CheckSystemVersionHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_._WITH_EDITOR
  if L0_1 == 1 then
    L0_1 = _UPVALUE2_
    if L0_1 then
      L0_1 = _UPVALUE2_
      L1_1 = L0_1
      L0_1 = L0_1.FinishStep
      L2_1 = "CheckSystemVersion"
      L3_1 = _UPVALUE3_.ELSR_Success
      L4_1 = "Editor Skip"
      L0_1(L1_1, L2_1, L3_1, L4_1)
    end
    return
  end
  L0_1 = _UPVALUE1_.import
  L1_1 = "LuaExtension"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.Ext_FileExists
  L2_1 = "C:/DFMTemp/479239F6766A9DE42696B6EDB3EC39D44AF16B18873248D3F28B687F4DACF556.txt"
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _ENV
    L2_1 = "通过后门跳过操作系统版本检查"
    L1_1(L2_1)
    L1_1 = _UPVALUE2_
    if L1_1 then
      L1_1 = _UPVALUE2_
      L2_1 = L1_1
      L1_1 = L1_1.FinishStep
      L3_1 = "CheckSystemVersion"
      L4_1 = _UPVALUE3_.ELSR_Success
      L5_1 = "SecretDoor"
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
    return
  end
  L1_1 = false
  L2_1 = _UPVALUE1_.import
  L3_1 = "VideoSettingHelper"
  L2_1 = L2_1(L3_1)
  if L1_1 then
    L3_1 = L2_1.IsWindowsVerOrGreater
    L4_1 = 10
    L5_1 = 0
    L6_1 = 0
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    if not L3_1 then
      function L3_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
        
        L0_2 = _UPVALUE0_.import
        L1_2 = "KismetSystemLibrary"
        L0_2 = L0_2(L1_2)
        L1_2 = _UPVALUE0_.import
        L2_2 = "EQuitPreference"
        L1_2 = L1_2(L2_2)
        L2_2 = L0_2.QuitGame
        L3_2 = _UPVALUE0_.GetGameInstance
        L3_2 = L3_2()
        L4_2 = nil
        L5_2 = L1_2.Quit
        L6_2 = false
        L2_2(L3_2, L4_2, L5_2, L6_2)
      end
      
      L4_1 = _UPVALUE1_.NSLOCTEXT
      L5_1 = "GlobalText"
      L6_1 = "Lua_EntranceFlowSystemVersionWarningHD"
      L7_1 = "检测到当前操作系统版本过低，请升级后重试。"
      L4_1 = L4_1(L5_1, L6_1, L7_1)
      L5_1 = _UPVALUE1_.string
      L5_1 = L5_1.format
      L6_1 = L4_1
      L7_1 = _UPVALUE1_.minRam
      L5_1 = L5_1(L6_1, L7_1)
      L4_1 = L5_1
      L5_1 = _UPVALUE1_.NSLOCTEXT
      L6_1 = "GlobalText"
      L7_1 = "Lua_EntranceFlow_QuitGameHD"
      L8_1 = "退出游戏"
      L5_1 = L5_1(L6_1, L7_1, L8_1)
      L6_1 = {}
      L7_1 = _UPVALUE1_.NSLOCTEXT
      L8_1 = "GlobalText"
      L9_1 = "Lua_EntranceFlow_DeviceNotice"
      L10_1 = "登录提示"
      L7_1 = L7_1(L8_1, L9_1, L10_1)
      L6_1.title = L7_1
      L6_1.content = L4_1
      L6_1.btnStyle = 1
      L6_1.hideCloseBtn = true
      L6_1.hideEscBtn = true
      L6_1.backgroudUnableClick = true
      L7_1 = {}
      L8_1 = L5_1
      L7_1[1] = L8_1
      L6_1.btnText = L7_1
      L7_1 = {}
      L8_1 = L3_1
      L7_1[1] = L8_1
      L6_1.btnClick = L7_1
      L7_1 = _UPVALUE1_.Facade
      L7_1 = L7_1.UIManager
      L8_1 = L7_1
      L7_1 = L7_1.AsyncShowUI
      L9_1 = _UPVALUE1_.UIName2ID
      L9_1 = L9_1.CommonSetUpPopWindows
      L10_1 = nil
      L11_1 = nil
      L12_1 = L6_1
      L7_1(L8_1, L9_1, L10_1, L11_1, L12_1)
      L7_1 = _UPVALUE2_
      if L7_1 then
        L7_1 = _UPVALUE2_
        L8_1 = L7_1
        L7_1 = L7_1.FinishStep
        L9_1 = "CheckSystemVersion"
        L10_1 = _UPVALUE3_.ELSR_Failed
        L11_1 = "Old System Version"
        L7_1(L8_1, L9_1, L10_1, L11_1)
      end
  end
  else
    L3_1 = _UPVALUE2_
    if L3_1 then
      L3_1 = _UPVALUE2_
      L4_1 = L3_1
      L3_1 = L3_1.FinishStep
      L5_1 = "CheckSystemVersion"
      L6_1 = _UPVALUE3_.ELSR_Success
      L7_1 = ""
      L3_1(L4_1, L5_1, L6_1, L7_1)
    end
  end
end

-- Original source =?, lines 831-853.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:ShowDriverWarningHD]
EntranceFlow.ShowDriverWarningHD = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = NSLOCTEXT
  L2_1 = "GlobalText"
  L3_1 = "Lua_EntranceFlow_ConfirmHD"
  L4_1 = "确定"
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = NSLOCTEXT
  L3_1 = "GlobalText"
  L4_1 = "Lua_EntranceFlowGPUDriverWarning2HD"
  L5_1 = "检测到显卡驱动版本过低：%s，请更新驱动以获取最佳体验。"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = string
  L3_1 = L3_1.format
  L4_1 = L2_1
  L5_1 = A0_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1 = L3_1
  L3_1 = {}
  L4_1 = title
  L3_1.title = L4_1
  L3_1.content = L2_1
  L3_1.btnStyle = 1
  L3_1.hideCloseBtn = true
  L3_1.backgroudUnableClick = true
  L3_1.hideEscBtn = true
  L4_1 = {}
  L5_1 = L1_1
  L4_1[1] = L5_1
  L3_1.btnText = L4_1
  L4_1 = {}

  function L5_1()
    local L0_2, L1_2
    L0_2 = _UPVALUE0_
    L1_2 = "ShowDriverWarningHD Close"
    L0_2(L1_2)
  end

  L4_1[1] = L5_1
  L3_1.btnClick = L4_1
  L4_1 = Facade
  L4_1 = L4_1.UIManager
  L5_1 = L4_1
  L4_1 = L4_1.AsyncShowUI
  L6_1 = UIName2ID
  L6_1 = L6_1.CommonSetUpPopWindows
  L7_1 = nil
  L8_1 = nil
  L9_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
end

-- Original source =?, lines 855-950.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:GPUDriverWarningAndQuitHD]
EntranceFlow.GPUDriverWarningAndQuitHD = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
  L0_1 = _ENV
  L1_1 = "GPUDriverWarningAndQuitHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_._WITH_EDITOR
  if L0_1 == 1 then
    L0_1 = _UPVALUE2_
    L1_1 = L0_1
    L0_1 = L0_1.FinishStep
    L2_1 = "CheckGPUDriver"
    L3_1 = _UPVALUE3_.ELSR_Success
    L4_1 = "Editor Skip"
    L0_1(L1_1, L2_1, L3_1, L4_1)
    return
  end
  L0_1 = _UPVALUE1_.import
  L1_1 = "LuaExtension"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.Ext_FileExists
  L2_1 = "C:/DFMTemp/479239F6766A9DE42696B6EDB3EC39D44AF16B18873248D3F28B687F4DACF556.txt"
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _ENV
    L2_1 = "通过后门跳过驱动检查"
    L1_1(L2_1)
    L1_1 = _UPVALUE2_
    if L1_1 then
      L1_1 = _UPVALUE2_
      L2_1 = L1_1
      L1_1 = L1_1.FinishStep
      L3_1 = "CheckGPUDriver"
      L4_1 = _UPVALUE3_.ELSR_Success
      L5_1 = "SecretDoor"
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
    return
  end
  L1_1 = false
  if not L1_1 then
    L2_1 = _UPVALUE2_
    L3_1 = L2_1
    L2_1 = L2_1.FinishStep
    L4_1 = "CheckGPUDriver"
    L5_1 = _UPVALUE3_.ELSR_Success
    L6_1 = ""
    L2_1(L3_1, L4_1, L5_1, L6_1)
    return
  end

  function L2_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = _UPVALUE0_.import
    L1_2 = "KismetSystemLibrary"
    L0_2 = L0_2(L1_2)
    L1_2 = _UPVALUE0_.import
    L2_2 = "EQuitPreference"
    L1_2 = L1_2(L2_2)
    L2_2 = L0_2.QuitGame
    L3_2 = _UPVALUE0_.GetGameInstance
    L3_2 = L3_2()
    L4_2 = nil
    L5_2 = L1_2.Quit
    L6_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end

  L3_1 = _UPVALUE1_.import
  L4_1 = "VideoSettingHelper"
  L3_1 = L3_1(L4_1)
  L4_1 = _UPVALUE4_.InitCommonUIModules
  L4_1()
  L4_1 = _UPVALUE1_.import
  L5_1 = "EGPDriverCompatibilityHandleMethod"
  L4_1 = L4_1(L5_1)
  L5_1 = _UPVALUE1_.NSLOCTEXT
  L6_1 = "GlobalText"
  L7_1 = "Lua_EntranceFlow_DeviceNotice"
  L8_1 = "登录提示"
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L6_1 = L3_1.CheckGPUDriverVersionV2
  L7_1 = nil
  L8_1 = nil
  L9_1 = nil
  L6_1, L7_1, L8_1, L9_1 = L6_1(L7_1, L8_1, L9_1)
  if L6_1 then
    L10_1 = _UPVALUE2_
    L11_1 = L10_1
    L10_1 = L10_1.FinishStep
    L12_1 = "CheckGPUDriver"
    L13_1 = _UPVALUE3_.ELSR_Success
    L14_1 = ""
    L10_1(L11_1, L12_1, L13_1, L14_1)
  else
    L10_1 = L4_1.Warning
    if L7_1 == L10_1 then
      L10_1 = _UPVALUE1_.import
      L11_1 = "ClientVideoSettingHD"
      L10_1 = L10_1(L11_1)
      L10_1 = L10_1.Get
      L10_1 = L10_1()
      L11_1 = L10_1.bOnceGPUDriverWarning
      if L11_1 then
        L11_1 = _UPVALUE2_
        L12_1 = L11_1
        L11_1 = L11_1.FinishStep
        L13_1 = "CheckGPUDriver"
        L14_1 = _UPVALUE3_.ELSR_Success
        L15_1 = "Once Warned"
        L11_1(L12_1, L13_1, L14_1, L15_1)
        return
      else
        L10_1.bOnceGPUDriverWarning = true
        L12_1 = L10_1
        L11_1 = L10_1.SaveToSaved
        L11_1(L12_1)
      end
      L11_1 = _UPVALUE1_.NSLOCTEXT
      L12_1 = "GlobalText"
      L13_1 = "Lua_EntranceFlow_ConfirmHD"
      L14_1 = "确定"
      L11_1 = L11_1(L12_1, L13_1, L14_1)
      L12_1 = _UPVALUE1_.NSLOCTEXT
      L13_1 = "GlobalText"
      L14_1 = "Lua_EntranceFlowGPUDriverWarning2HD"
      L15_1 = "检测到显卡驱动版本过低：%s，请更新驱动以获取最佳体验。"
      L12_1 = L12_1(L13_1, L14_1, L15_1)
      L13_1 = _UPVALUE1_.string
      L13_1 = L13_1.format
      L14_1 = L12_1
      L15_1 = L9_1
      L13_1 = L13_1(L14_1, L15_1)
      L12_1 = L13_1
      L13_1 = {}
      L13_1.title = L5_1
      L13_1.content = L12_1
      L13_1.btnStyle = 1
      L13_1.hideCloseBtn = true
      L13_1.backgroudUnableClick = true
      L13_1.hideEscBtn = true
      L14_1 = {}
      L15_1 = L11_1
      L14_1[1] = L15_1
      L13_1.btnText = L14_1
      L14_1 = {}
      
      function L15_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = _UPVALUE0_
        L1_2 = L0_2
        L0_2 = L0_2.FinishStep
        L2_2 = "CheckGPUDriver"
        L3_2 = _UPVALUE1_.ELSR_Success
        L4_2 = ""
        L0_2(L1_2, L2_2, L3_2, L4_2)
      end
      
      L14_1[1] = L15_1
      L13_1.btnClick = L14_1
      L14_1 = _UPVALUE1_.Facade
      L14_1 = L14_1.UIManager
      L15_1 = L14_1
      L14_1 = L14_1.AsyncShowUI
      L16_1 = _UPVALUE1_.UIName2ID
      L16_1 = L16_1.CommonSetUpPopWindows
      L17_1 = nil
      L18_1 = nil
      L19_1 = L13_1
      L14_1(L15_1, L16_1, L17_1, L18_1, L19_1)
    else
      L10_1 = _UPVALUE1_.NSLOCTEXT
      L11_1 = "GlobalText"
      L12_1 = "Lua_EntranceFlow_QuitGameHD"
      L13_1 = "退出游戏"
      L10_1 = L10_1(L11_1, L12_1, L13_1)
      L11_1 = _UPVALUE1_.NSLOCTEXT
      L12_1 = "GlobalText"
      L13_1 = "Lua_EntranceFlowGPUDriverWarningHD"
      L14_1 = "检测到不受支持的显卡驱动版本：%s，请更新驱动程序后重试。"
      L11_1 = L11_1(L12_1, L13_1, L14_1)
      L12_1 = _UPVALUE1_.string
      L12_1 = L12_1.format
      L13_1 = L11_1
      L14_1 = L9_1
      L12_1 = L12_1(L13_1, L14_1)
      L11_1 = L12_1
      L12_1 = {}
      L12_1.title = L5_1
      L12_1.content = L11_1
      L12_1.btnStyle = 1
      L12_1.hideCloseBtn = true
      L12_1.backgroudUnableClick = true
      L12_1.hideEscBtn = true
      L13_1 = {}
      L14_1 = L10_1
      L13_1[1] = L14_1
      L12_1.btnText = L13_1
      L13_1 = {}
      L14_1 = L2_1
      L13_1[1] = L14_1
      L12_1.btnClick = L13_1
      L13_1 = _UPVALUE1_.Facade
      L13_1 = L13_1.UIManager
      L14_1 = L13_1
      L13_1 = L13_1.AsyncShowUI
      L15_1 = _UPVALUE1_.UIName2ID
      L15_1 = L15_1.CommonSetUpPopWindows
      L16_1 = nil
      L17_1 = nil
      L18_1 = L12_1
      L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
      L13_1 = _UPVALUE2_
      L14_1 = L13_1
      L13_1 = L13_1.FinishStep
      L15_1 = "CheckGPUDriver"
      L16_1 = _UPVALUE3_.ELSR_Failed
      L17_1 = "Driver Out Of Date"
      L13_1(L14_1, L15_1, L16_1, L17_1)
    end
  end
end

-- Original source =?, lines 981-996.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:CheckSystemVersionAndGPUDriverHD].<upvalue:(*no name)>
EntranceFlow.CheckSystemVersionAndGPUDriverHD = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = type
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  if L1_1 ~= "string" or A0_1 == "" then
    L1_1 = false
    return L1_1
  end
  L1_1 = string
  L1_1 = L1_1.upper
  L2_1 = A0_1
  L1_1 = L1_1(L2_1)
  L2_1 = string
  L2_1 = L2_1.find
  L3_1 = L1_1
  L4_1 = "RTX"
  L5_1 = 1
  L6_1 = true
  L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
  if not L2_1 then
    L2_1 = false
    return L2_1
  end
  L2_1 = ipairs
  L3_1 = _UPVALUE1_
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = string
    L7_1 = L7_1.find
    L8_1 = L1_1
    L9_1 = L6_1
    L10_1 = 1
    L11_1 = true
    L7_1 = L7_1(L8_1, L9_1, L10_1, L11_1)
    if L7_1 then
      L7_1 = true
      return L7_1
    end
  end
  L2_1 = false
  return L2_1
end

-- Original source =?, lines 998-1114.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:CheckSystemVersionAndGPUDriverHD]
EntranceFlow.CheckSystemVersionAndGPUDriverHD__L998_1114 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
  L0_1 = _ENV
  L1_1 = "CheckSystemVersionAndGPUDriverHD"
  L0_1(L1_1)
  L0_1 = "CheckSystemVersionAndGPUDriverHD"
  L1_1 = _UPVALUE1_._WITH_EDITOR
  if L1_1 == 1 then
    L1_1 = _UPVALUE2_
    if L1_1 then
      L1_1 = _UPVALUE2_
      L2_1 = L1_1
      L1_1 = L1_1.FinishStep
      L3_1 = L0_1
      L4_1 = _UPVALUE3_.ELSR_Success
      L5_1 = "Editor Skip"
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
    return
  end
  L1_1 = _UPVALUE1_.import
  L2_1 = "LuaExtension"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.Ext_FileExists
  L3_1 = "C:/DFMTemp/479239F6766A9DE42696B6EDB3EC39D44AF16B18873248D3F28B687F4DACF556.txt"
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = _ENV
    L3_1 = "通过后门跳过系统版本与显卡驱动联合检查"
    L2_1(L3_1)
    L2_1 = _UPVALUE2_
    if L2_1 then
      L2_1 = _UPVALUE2_
      L3_1 = L2_1
      L2_1 = L2_1.FinishStep
      L4_1 = L0_1
      L5_1 = _UPVALUE3_.ELSR_Success
      L6_1 = "SecretDoor"
      L2_1(L3_1, L4_1, L5_1, L6_1)
    end
    return
  end
  L2_1 = L1_1.GetOSVersion
  L2_1 = L2_1()
  L3_1 = _ENV
  L4_1 = "CheckSystemVersionAndGPUDriverHD OSVersion"
  L5_1 = L2_1
  L3_1(L4_1, L5_1)

  function L3_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = _UPVALUE0_
    if L1_2 then
      L1_2 = _UPVALUE0_
      L2_2 = L1_2
      L1_2 = L1_2.FinishStep
      L3_2 = L0_1
      L4_2 = _UPVALUE2_.ELSR_Success
      L5_2 = A0_2 or L5_2
      if not A0_2 then
        L5_2 = ""
      end
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
  end

  L4_1 = _UPVALUE1_.IsHD
  L4_1 = L4_1()
  if not L4_1 then
    L4_1 = L3_1
    L5_1 = "Not HD"
    L4_1(L5_1)
    return
  end
  L4_1 = _UPVALUE4_.InitCommonUIModules
  L4_1()
  L4_1 = _UPVALUE1_.import
  L5_1 = "VideoSettingHelper"
  L4_1 = L4_1(L5_1)
  L5_1 = {}
  L6_1 = L4_1.IsWindowsVerOrGreater
  L7_1 = 10
  L8_1 = 0
  L9_1 = 18363
  L6_1 = L6_1(L7_1, L8_1, L9_1)
  if not L6_1 then
    L7_1 = _UPVALUE1_.NSLOCTEXT
    L8_1 = "GlobalText"
    L9_1 = "Lua_StartupTip_OSLow"
    L10_1 = "<dfmrichtext type=\"img\" width=\"48\" height=\"48\" id=\"Warning\" align=\"0\"/>该设备暂不满足游戏最低要求\n<customstyle color=\"C002\" size=\"Size_BoldTitle03\">win10（10.0.18363）Windows操作系统版本及以下，可能运行不稳定，建议您升级以获得最好的游戏体验</>"
    L7_1 = L7_1(L8_1, L9_1, L10_1)
    L8_1 = _UPVALUE1_.table
    L8_1 = L8_1.insert
    L9_1 = L5_1
    L10_1 = L7_1
    L8_1(L9_1, L10_1)
  end
  L7_1 = false
  L8_1 = nil
  L9_1 = ""
  L10_1 = ""
  L11_1 = ""
  L12_1 = L4_1.CheckGPUDriverVersionV2
  L13_1 = false
  L14_1 = nil
  L15_1 = nil
  L16_1 = nil
  L17_1 = nil
  L12_1, L13_1, L14_1, L15_1, L16_1 = L12_1(L13_1, L14_1, L15_1, L16_1, L17_1)
  L11_1 = L16_1
  L10_1 = L15_1
  L9_1 = L14_1
  L8_1 = L13_1
  L7_1 = L12_1
  L12_1 = false
  L13_1 = "none"
  if L7_1 == false then
    L12_1 = true
    L13_1 = "datatable"
  end
  L14_1 = L4_1.IsWindows11OrGreater
  L14_1 = L14_1()
  if not L12_1 and L10_1 and L10_1 ~= "" and L14_1 then
    L15_1 = _UPVALUE5_[L10_1]
    if L15_1 then
      L12_1 = true
      L15_1 = "win11_"
      L16_1 = L10_1
      L13_1 = L15_1 .. L16_1
    end
  end
  if not L12_1 and L10_1 and L10_1 ~= "" and L9_1 then
    L15_1 = _UPVALUE6_
    L16_1 = L9_1
    L15_1 = L15_1(L16_1)
    if L15_1 then
      L15_1 = _UPVALUE7_[L10_1]
      if L15_1 then
        L12_1 = true
        L15_1 = "rtx50_"
        L16_1 = L10_1
        L13_1 = L15_1 .. L16_1
      end
    end
  end
  if L12_1 then
    L15_1 = _UPVALUE1_.NSLOCTEXT
    L16_1 = "GlobalText"
    L17_1 = "Lua_StartupTip_DriverLow"
    L18_1 = "<dfmrichtext type=\"img\" width=\"48\" height=\"48\" id=\"Warning\" align=\"0\"/>该设备可能运行不稳定\n<customstyle color=\"C002\" size=\"Size_BoldTitle03\">检测到您的显卡驱动不是最新版本，可能运行不稳定，建议您升级以获得最好的游戏体验</>"
    L15_1 = L15_1(L16_1, L17_1, L18_1)
    L16_1 = _UPVALUE1_.table
    L16_1 = L16_1.insert
    L17_1 = L5_1
    L18_1 = L15_1
    L16_1(L17_1, L18_1)
  end
  L15_1 = _ENV
  L16_1 = _UPVALUE1_.string
  L16_1 = L16_1.format
  L17_1 = "CheckSystemVersionAndGPUDriverHD bOSOk=%s bDriverWarn=%s adapter=%s driver=%s"
  L18_1 = _UPVALUE1_.tostring
  L19_1 = L6_1
  L18_1 = L18_1(L19_1)
  L19_1 = _UPVALUE1_.tostring
  L20_1 = L12_1
  L19_1 = L19_1(L20_1)
  L20_1 = _UPVALUE1_.tostring
  L21_1 = L9_1
  L20_1 = L20_1(L21_1)
  L21_1 = _UPVALUE1_.tostring
  L22_1 = L10_1
  L21_1, L22_1 = L21_1(L22_1)
  L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L16_1(L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
  L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
  L15_1 = 3
  L16_1 = _UPVALUE1_.require
  L17_1 = "DFM.Business.Module.WeGameSDKModule.Logic.StartupTipsReportLogic"
  L16_1 = L16_1(L17_1)
  L17_1 = L16_1.BuildAndCacheReport
  L18_1 = {}
  L19_1 = not L6_1
  L18_1.bOSWarn = L19_1
  L18_1.bDriverWarn = L12_1
  L18_1.driverWarnReason = L13_1
  L18_1.adapterName = L9_1
  L18_1.driverVersion = L10_1
  L18_1.isWin11 = L14_1
  L19_1 = #L5_1
  L18_1.tipsCount = L19_1
  L18_1.osVersion = L2_1
  L18_1.autoCloseSeconds = L15_1
  L17_1(L18_1)
  L17_1 = #L5_1
  if 0 < L17_1 then
    L17_1 = _ENV
    L18_1 = "CheckSystemVersionAndGPUDriverHD ShowTips via UGameSDKManager"
    L17_1(L18_1)
    L17_1 = _UPVALUE1_.import
    L18_1 = "GameSDKManager"
    L17_1 = L17_1(L18_1)
    if L17_1 then
      L18_1 = L17_1.Get
      L19_1 = _UPVALUE1_.GetGameInstance
      L19_1, L20_1, L21_1, L22_1 = L19_1()
      L18_1 = L18_1(L19_1, L20_1, L21_1, L22_1)
      if L18_1 then
        goto lbl_200
      end
    end
    L18_1 = nil
    ::lbl_200::
    if L18_1 then
      L20_1 = L18_1
      L19_1 = L18_1.ShowStartupTipPopup
      L21_1 = L5_1
      L22_1 = L15_1
      L19_1(L20_1, L21_1, L22_1)
    else
      L19_1 = _UPVALUE1_.logerror
      L20_1 = "CheckSystemVersionAndGPUDriverHD UGameSDKManager.Get returned nil, skip popup"
      L19_1(L20_1)
    end
    L19_1 = L3_1
    L20_1 = "TipsShown"
    L19_1(L20_1)
  else
    L17_1 = L3_1
    L18_1 = "NoTipsShown"
    L17_1(L18_1)
  end
end

-- Original source =?, lines 1116-1268.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:CheckHardwareModelHD]
EntranceFlow.CheckHardwareModelHD = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
  L0_1 = _ENV
  L1_1 = "CheckHardwareModelHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.IsPS5Family
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_.IsXboxSeries
    L0_1 = L0_1()
    if not L0_1 then
      goto lbl_19
    end
  end
  L0_1 = _UPVALUE2_
  L1_1 = L0_1
  L0_1 = L0_1.FinishStep
  L2_1 = "CheckHardwareModel"
  L3_1 = _UPVALUE3_.ELSR_Success
  L4_1 = "XSX does not require hardware checks"
  L0_1(L1_1, L2_1, L3_1, L4_1)
  do return end
  ::lbl_19::
  L0_1 = _UPVALUE1_._WITH_EDITOR
  if L0_1 == 1 then
    L0_1 = _UPVALUE2_
    L1_1 = L0_1
    L0_1 = L0_1.FinishStep
    L2_1 = "CheckHardwareModel"
    L3_1 = _UPVALUE3_.ELSR_Success
    L4_1 = "Editor Skip"
    L0_1(L1_1, L2_1, L3_1, L4_1)
    return
  end
  L0_1 = _UPVALUE1_.import
  L1_1 = "LuaExtension"
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1.Ext_FileExists
  L2_1 = "C:/DFMTemp/479239F6766A9DE42696B6EDB3EC39D44AF16B18873248D3F28B687F4DACF556.txt"
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = _ENV
    L2_1 = "通过后门跳过了硬件检查"
    L1_1(L2_1)
    L1_1 = _UPVALUE2_
    if L1_1 then
      L1_1 = _UPVALUE2_
      L2_1 = L1_1
      L1_1 = L1_1.FinishStep
      L3_1 = "CheckHardwareModel"
      L4_1 = _UPVALUE3_.ELSR_Success
      L5_1 = "SecretDoor"
      L1_1(L2_1, L3_1, L4_1, L5_1)
    end
    return
  end
  L1_1 = _UPVALUE4_.InitCommonUIModules
  L1_1()
  L1_1 = _UPVALUE1_.import
  L2_1 = "VideoSettingHelper"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.GetSystemInfoHD
  L2_1 = L2_1()

  function L3_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = _UPVALUE0_.import
    L1_2 = "KismetSystemLibrary"
    L0_2 = L0_2(L1_2)
    L1_2 = _UPVALUE0_.import
    L2_2 = "EQuitPreference"
    L1_2 = L1_2(L2_2)
    L2_2 = L0_2.QuitGame
    L3_2 = _UPVALUE0_.GetGameInstance
    L3_2 = L3_2()
    L4_2 = nil
    L5_2 = L1_2.Quit
    L6_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end

  L4_1 = false
  L5_1 = false
  L6_1 = false
  L7_1 = false
  if L4_1 then
    L8_1 = L1_1.OnlyOneIntegratedAdapter
    L8_1 = L8_1()
    if L8_1 then
      L8_1 = _UPVALUE1_.NSLOCTEXT
      L9_1 = "GlobalText"
      L10_1 = "Lua_EntranceFlowIntegratedAdapterWarningHD"
      L11_1 = "亲爱的玩家，我们的游戏暂时需要独立显卡才能运行。请升级您的硬件以获得最佳体验，感谢理解与支持！"
      L8_1 = L8_1(L9_1, L10_1, L11_1)
      L9_1 = _UPVALUE1_.string
      L9_1 = L9_1.format
      L10_1 = L8_1
      L11_1 = _UPVALUE1_.minRam
      L9_1 = L9_1(L10_1, L11_1)
      L8_1 = L9_1
      L9_1 = _UPVALUE1_.NSLOCTEXT
      L10_1 = "GlobalText"
      L11_1 = "Lua_EntranceFlow_QuitGameHD"
      L12_1 = "退出游戏"
      L9_1 = L9_1(L10_1, L11_1, L12_1)
      L10_1 = {}
      L11_1 = _UPVALUE1_.NSLOCTEXT
      L12_1 = "GlobalText"
      L13_1 = "Lua_EntranceFlow_DeviceNotice"
      L14_1 = "登录提示"
      L11_1 = L11_1(L12_1, L13_1, L14_1)
      L10_1.title = L11_1
      L10_1.content = L8_1
      L10_1.btnStyle = 1
      L10_1.hideCloseBtn = true
      L10_1.hideEscBtn = true
      L10_1.backgroudUnableClick = true
      L11_1 = {}
      L12_1 = L9_1
      L11_1[1] = L12_1
      L10_1.btnText = L11_1
      L11_1 = {}
      L12_1 = L3_1
      L11_1[1] = L12_1
      L10_1.btnClick = L11_1
      L11_1 = _UPVALUE1_.Facade
      L11_1 = L11_1.UIManager
      L12_1 = L11_1
      L11_1 = L11_1.AsyncShowUI
      L13_1 = _UPVALUE1_.UIName2ID
      L13_1 = L13_1.CommonSetUpPopWindows
      L14_1 = nil
      L15_1 = nil
      L16_1 = L10_1
      L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
      L11_1 = _UPVALUE2_
      if L11_1 then
        L11_1 = _UPVALUE2_
        L12_1 = L11_1
        L11_1 = L11_1.FinishStep
        L13_1 = "CheckHardwareModel"
        L14_1 = _UPVALUE3_.ELSR_Failed
        L15_1 = "Integrated Adapter Check Failed"
        L11_1(L12_1, L13_1, L14_1, L15_1)
      end
  end
  else
    L8_1 = 15
    if L5_1 then
      L9_1 = L2_1.Ram
      if L8_1 > L9_1 then
        L9_1 = _UPVALUE1_.NSLOCTEXT
        L10_1 = "GlobalText"
        L11_1 = "Lua_EntranceFlowRamWarningHD"
        L12_1 = "检测到内存低于%dGB。"
        L9_1 = L9_1(L10_1, L11_1, L12_1)
        L10_1 = _UPVALUE1_.string
        L10_1 = L10_1.format
        L11_1 = L9_1
        L12_1 = L8_1
        L10_1 = L10_1(L11_1, L12_1)
        L9_1 = L10_1
        L10_1 = _UPVALUE1_.NSLOCTEXT
        L11_1 = "GlobalText"
        L12_1 = "Lua_EntranceFlow_QuitGameHD"
        L13_1 = "退出游戏"
        L10_1 = L10_1(L11_1, L12_1, L13_1)
        L11_1 = {}
        L12_1 = _UPVALUE1_.NSLOCTEXT
        L13_1 = "GlobalText"
        L14_1 = "Lua_EntranceFlow_DeviceNotice"
        L15_1 = "登录提示"
        L12_1 = L12_1(L13_1, L14_1, L15_1)
        L11_1.title = L12_1
        L11_1.content = L9_1
        L11_1.btnStyle = 1
        L11_1.hideCloseBtn = true
        L11_1.hideEscBtn = true
        L11_1.backgroudUnableClick = true
        L12_1 = {}
        L13_1 = L10_1
        L12_1[1] = L13_1
        L11_1.btnText = L12_1
        L12_1 = {}
        L13_1 = L3_1
        L12_1[1] = L13_1
        L11_1.btnClick = L12_1
        L12_1 = _UPVALUE1_.Facade
        L12_1 = L12_1.UIManager
        L13_1 = L12_1
        L12_1 = L12_1.AsyncShowUI
        L14_1 = _UPVALUE1_.UIName2ID
        L14_1 = L14_1.CommonSetUpPopWindows
        L15_1 = nil
        L16_1 = nil
        L17_1 = L11_1
        L12_1(L13_1, L14_1, L15_1, L16_1, L17_1)
        L12_1 = _UPVALUE2_
        if L12_1 then
          L12_1 = _UPVALUE2_
          L13_1 = L12_1
          L12_1 = L12_1.FinishStep
          L14_1 = "CheckHardwareModel"
          L15_1 = _UPVALUE3_.ELSR_Failed
          L16_1 = "Ram Model Check Failed"
          L12_1(L13_1, L14_1, L15_1, L16_1)
        end
    end
    else
      L9_1 = 4
      if L6_1 then
        L10_1 = L2_1.CPUCores
        if L9_1 > L10_1 then
          L10_1 = _UPVALUE1_.NSLOCTEXT
          L11_1 = "GlobalText"
          L12_1 = "Lua_EntranceFlowCPUModalWarningHD"
          L13_1 = "检测到CPU核心少于%d核。"
          L10_1 = L10_1(L11_1, L12_1, L13_1)
          L11_1 = _UPVALUE1_.string
          L11_1 = L11_1.format
          L12_1 = L10_1
          L13_1 = L9_1
          L11_1 = L11_1(L12_1, L13_1)
          L10_1 = L11_1
          L11_1 = _UPVALUE1_.NSLOCTEXT
          L12_1 = "GlobalText"
          L13_1 = "Lua_EntranceFlow_QuitGameHD"
          L14_1 = "退出游戏"
          L11_1 = L11_1(L12_1, L13_1, L14_1)
          L12_1 = {}
          L13_1 = _UPVALUE1_.NSLOCTEXT
          L14_1 = "GlobalText"
          L15_1 = "Lua_EntranceFlow_DeviceNotice"
          L16_1 = "登录提示"
          L13_1 = L13_1(L14_1, L15_1, L16_1)
          L12_1.title = L13_1
          L12_1.content = L10_1
          L12_1.btnStyle = 1
          L12_1.hideCloseBtn = true
          L12_1.hideEscBtn = true
          L12_1.backgroudUnableClick = true
          L13_1 = {}
          L14_1 = L11_1
          L13_1[1] = L14_1
          L12_1.btnText = L13_1
          L13_1 = {}
          L14_1 = L3_1
          L13_1[1] = L14_1
          L12_1.btnClick = L13_1
          L13_1 = _UPVALUE1_.Facade
          L13_1 = L13_1.UIManager
          L14_1 = L13_1
          L13_1 = L13_1.AsyncShowUI
          L15_1 = _UPVALUE1_.UIName2ID
          L15_1 = L15_1.CommonSetUpPopWindows
          L16_1 = nil
          L17_1 = nil
          L18_1 = L12_1
          L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
          L13_1 = _UPVALUE2_
          if L13_1 then
            L13_1 = _UPVALUE2_
            L14_1 = L13_1
            L13_1 = L13_1.FinishStep
            L15_1 = "CheckHardwareModel"
            L16_1 = _UPVALUE3_.ELSR_Failed
            L17_1 = "CPU Model Check Failed"
            L13_1(L14_1, L15_1, L16_1, L17_1)
          end
      end
      else
        if L7_1 then
          L10_1 = L1_1.AnyGPUSupportedHD
          L10_1 = L10_1()
          if not L10_1 then
            L10_1 = _UPVALUE1_.NSLOCTEXT
            L11_1 = "GlobalText"
            L12_1 = "Lua_EntranceFlowGPUModalWarningHD"
            L13_1 = "检测到不受支持的显卡型号。"
            L10_1 = L10_1(L11_1, L12_1, L13_1)
            L11_1 = _UPVALUE1_.NSLOCTEXT
            L12_1 = "GlobalText"
            L13_1 = "Lua_EntranceFlow_QuitGameHD"
            L14_1 = "退出游戏"
            L11_1 = L11_1(L12_1, L13_1, L14_1)
            L12_1 = {}
            L13_1 = _UPVALUE1_.NSLOCTEXT
            L14_1 = "GlobalText"
            L15_1 = "Lua_EntranceFlow_DeviceNotice"
            L16_1 = "登录提示"
            L13_1 = L13_1(L14_1, L15_1, L16_1)
            L12_1.title = L13_1
            L12_1.content = L10_1
            L12_1.btnStyle = 1
            L12_1.hideCloseBtn = true
            L12_1.hideEscBtn = true
            L12_1.backgroudUnableClick = true
            L13_1 = {}
            L14_1 = L11_1
            L13_1[1] = L14_1
            L12_1.btnText = L13_1
            L13_1 = {}
            L14_1 = L3_1
            L13_1[1] = L14_1
            L12_1.btnClick = L13_1
            L13_1 = _UPVALUE1_.Facade
            L13_1 = L13_1.UIManager
            L14_1 = L13_1
            L13_1 = L13_1.AsyncShowUI
            L15_1 = _UPVALUE1_.UIName2ID
            L15_1 = L15_1.CommonSetUpPopWindows
            L16_1 = nil
            L17_1 = nil
            L18_1 = L12_1
            L13_1(L14_1, L15_1, L16_1, L17_1, L18_1)
            L13_1 = _UPVALUE2_
            if L13_1 then
              L13_1 = _UPVALUE2_
              L14_1 = L13_1
              L13_1 = L13_1.FinishStep
              L15_1 = "CheckHardwareModel"
              L16_1 = _UPVALUE3_.ELSR_Failed
              L17_1 = "GPU Model Check Failed"
              L13_1(L14_1, L15_1, L16_1, L17_1)
            end
        end
        else
          function L10_1()
            local L0_2, L1_2, L2_2, L3_2, L4_2
            
            L0_2 = _UPVALUE0_
            if L0_2 then
              L0_2 = _UPVALUE0_
              L1_2 = L0_2
              L0_2 = L0_2.FinishStep
              L2_2 = "CheckHardwareModel"
              L3_2 = _UPVALUE1_.ELSR_Success
              L4_2 = ""
              L0_2(L1_2, L2_2, L3_2, L4_2)
            end
          end
          
          L11_1 = _UPVALUE1_.Facade
          L11_1 = L11_1.ModuleManager
          L12_1 = L11_1
          L11_1 = L11_1.IsModuleValid
          L13_1 = "SystemSetting"
          L11_1 = L11_1(L12_1, L13_1)
          if not L11_1 then
            L11_1 = _UPVALUE1_.trycall
            L12_1 = _UPVALUE1_.Facade
            L12_1 = L12_1.ModuleManager
            L12_1 = L12_1.InitModule
            L13_1 = _UPVALUE1_.Facade
            L13_1 = L13_1.ModuleManager
            L14_1 = "SystemSetting"
            L15_1 = false
            L16_1 = true
            L11_1(L12_1, L13_1, L14_1, L15_1, L16_1)
          end
          L11_1 = _UPVALUE1_.Module
          L11_1 = L11_1.SystemSetting
          L12_1 = L11_1
          L11_1 = L11_1.CheckAndShowResizableBarWarningHD
          L13_1 = L10_1
          L11_1(L12_1, L13_1)
        end
      end
    end
  end
end

-- Original source =?, lines 1270-1339.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:MemoryWarningHD]
EntranceFlow.MemoryWarningHD = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
  L0_1 = _ENV
  L1_1 = "MemoryWarningHD"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.InitCommonUIModules
  L0_1()
  L0_1 = "4.5G"
  L1_1 = 4608
  L2_1 = _UPVALUE2_.NSLOCTEXT
  L3_1 = "GlobalText"
  L4_1 = "Lua_EntranceFlowMemoryWarningHD"
  L5_1 = "系统检测到您的设备剩余可用物理内存低于%s，将会影响游戏性能，建议您关闭一些电脑进程。"
  L2_1 = L2_1(L3_1, L4_1, L5_1)
  L3_1 = _UPVALUE2_.NSLOCTEXT
  L4_1 = "GlobalText"
  L5_1 = "Lua_EntranceFlow_ConfirmHD"
  L6_1 = "确定"
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = _UPVALUE2_.string
  L4_1 = L4_1.format
  L5_1 = L2_1
  L6_1 = L0_1
  L4_1 = L4_1(L5_1, L6_1)
  L2_1 = L4_1
  L4_1 = _UPVALUE2_.import
  L5_1 = "HardwareParamHelper"
  L4_1 = L4_1(L5_1)
  L5_1 = L4_1.GetPlatformPhysicalMemoryLeft
  L5_1 = L5_1()
  L6_1 = L4_1.GetPlatformCommittedMemoryLeft
  L6_1 = L6_1()
  L7_1 = L4_1.Log
  L8_1 = "PhyscMemLeftMB:"
  L9_1 = L5_1
  L8_1 = L8_1 .. L9_1
  L7_1(L8_1)
  L7_1 = L4_1.Log
  L8_1 = "CommitedMemLeftMB:"
  L9_1 = L6_1
  L8_1 = L8_1 .. L9_1
  L7_1(L8_1)

  function L7_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = _UPVALUE0_.import
    L1_2 = "DFMGameplayGlobalDelegates"
    L0_2 = L0_2(L1_2)
    L0_2 = L0_2.Get
    L1_2 = _UPVALUE0_.GetGameInstance
    L1_2, L2_2, L3_2, L4_2, L5_2 = L1_2()
    L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
    if L0_2 then
      L2_2 = L0_2
      L1_2 = L0_2.OnCheckMemoryEnd
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE1_
    if L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = L1_2
      L1_2 = L1_2.FinishStep
      L3_2 = "CheckMemory"
      L4_2 = _UPVALUE2_.ELSR_Failed
      L5_2 = "Memory Warning"
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
  end

  function L8_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = _UPVALUE0_.import
    L1_2 = "KismetSystemLibrary"
    L0_2 = L0_2(L1_2)
    L1_2 = _UPVALUE0_.import
    L2_2 = "EQuitPreference"
    L1_2 = L1_2(L2_2)
    L2_2 = L0_2.QuitGame
    L3_2 = _UPVALUE0_.GetGameInstance
    L3_2 = L3_2()
    L4_2 = nil
    L5_2 = L1_2.Quit
    L6_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end

  L9_1 = _UPVALUE2_.import
  L10_1 = "DFMGameGPM"
  L9_1 = L9_1(L10_1)
  L10_1 = L9_1.ReportOneParam
  L11_1 = "EntranceFlow"
  L12_1 = "PhyscMemLeftMB"
  L13_1 = L5_1
  L14_1 = 0
  L10_1(L11_1, L12_1, L13_1, L14_1)
  L10_1 = L9_1.ReportOneParam
  L11_1 = "EntranceFlow"
  L12_1 = "CommitedMemLeftMB"
  L13_1 = L6_1
  L14_1 = 0
  L10_1(L11_1, L12_1, L13_1, L14_1)
  if L1_1 >= L5_1 then
    L10_1 = L7_1
    L10_1()
  else
    L10_1 = _UPVALUE2_.import
    L11_1 = "DFMGameplayGlobalDelegates"
    L10_1 = L10_1(L11_1)
    L10_1 = L10_1.Get
    L11_1 = _UPVALUE2_.GetGameInstance
    L11_1, L12_1, L13_1, L14_1, L15_1 = L11_1()
    L10_1 = L10_1(L11_1, L12_1, L13_1, L14_1, L15_1)
    if L10_1 then
      L12_1 = L10_1
      L11_1 = L10_1.OnCheckMemoryEnd
      L11_1(L12_1)
    end
    L11_1 = _UPVALUE3_
    if L11_1 then
      L11_1 = _UPVALUE3_
      L12_1 = L11_1
      L11_1 = L11_1.FinishStep
      L13_1 = "CheckMemory"
      L14_1 = _UPVALUE4_.ELSR_Success
      L15_1 = ""
      L11_1(L12_1, L13_1, L14_1, L15_1)
    end
  end
end

-- Original source =?, lines 1341-1461.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:VideoMemoryWarningHD]
EntranceFlow.VideoMemoryWarningHD = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1
  L0_1 = import
  L1_1 = "HardwareParamHelper"
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_
  L2_1 = "VideoMemoryWarningHD"
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.InitCommonUIModules
  L1_1()
  L1_1 = "2G"
  L2_1 = 2048
  L3_1 = "3G"
  L4_1 = 3072
  L5_1 = "4G"
  L6_1 = 4096
  L7_1 = "5.6G"
  L8_1 = 5734
  L9_1 = "6G"
  L10_1 = 6144
  L11_1 = "7G"
  L12_1 = 7189
  L13_1 = 7189
  L14_1 = 300
  L15_1 = NSLOCTEXT
  L16_1 = "GlobalText"
  L17_1 = "Lua_EntranceFlowVedioMemoryWarningHD"
  L18_1 = "系统检测到您的设备剩余可用显存低于%s，将会影响游戏性能，建议您关闭一些电脑进程。"
  L15_1 = L15_1(L16_1, L17_1, L18_1)
  L16_1 = NSLOCTEXT
  L17_1 = "GlobalText"
  L18_1 = "Lua_EntranceFlow_ConfirmHD"
  L19_1 = "确定"
  L16_1 = L16_1(L17_1, L18_1, L19_1)
  L17_1 = 4
  L18_1 = 5
  L19_1 = 6
  L20_1 = 7
  L21_1 = 8
  L22_1 = 9
  L23_1 = import
  L24_1 = "VideoSettingHelper"
  L23_1 = L23_1(L24_1)
  L24_1 = L23_1.GetBenchmarkLevelHD
  L24_1 = L24_1()
  if L24_1 == L21_1 then
    L25_1 = L0_1.Log
    L26_1 = "BenchmarkLevel:Epic"
    L25_1(L26_1)
    L25_1 = string
    L25_1 = L25_1.format
    L26_1 = L15_1
    L27_1 = L9_1
    L25_1 = L25_1(L26_1, L27_1)
    L15_1 = L25_1
    L13_1 = L10_1
  elseif L24_1 == L20_1 then
    L25_1 = L0_1.Log
    L26_1 = "BenchmarkLevel:High"
    L25_1(L26_1)
    L25_1 = string
    L25_1 = L25_1.format
    L26_1 = L15_1
    L27_1 = L7_1
    L25_1 = L25_1(L26_1, L27_1)
    L15_1 = L25_1
    L13_1 = L8_1
  elseif L24_1 == L19_1 then
    L25_1 = L0_1.Log
    L26_1 = "BenchmarkLevel:Mid"
    L25_1(L26_1)
    L25_1 = string
    L25_1 = L25_1.format
    L26_1 = L15_1
    L27_1 = L5_1
    L25_1 = L25_1(L26_1, L27_1)
    L15_1 = L25_1
    L13_1 = L6_1
  else
    L25_1 = L0_1.Log
    L26_1 = "BenchmarkLevel:other"
    L25_1(L26_1)
    L25_1 = string
    L25_1 = L25_1.format
    L26_1 = L15_1
    L27_1 = L5_1
    L25_1 = L25_1(L26_1, L27_1)
    L15_1 = L25_1
    L13_1 = L6_1
  end
  L13_1 = L13_1 - L14_1
  L26_1 = L0_1
  L25_1 = L0_1.GetCurrentUsedVideoMemoryOnLogin
  L25_1 = L25_1(L26_1)
  L26_1 = L23_1.GetSystemInfoHD
  L26_1 = L26_1()
  L27_1 = L26_1.VRam
  L27_1 = L27_1 * 1024
  L27_1 = L27_1 - L25_1
  L28_1 = import
  L29_1 = "DFMGameGPM"
  L28_1 = L28_1(L29_1)
  L29_1 = L28_1.ReportOneParam
  L30_1 = "EntranceFlow"
  L31_1 = "VideoMemLeftMB"
  L32_1 = L27_1
  L33_1 = 0
  L29_1(L30_1, L31_1, L32_1, L33_1)
  L29_1 = L0_1.Log
  L30_1 = "SystemInfoHD.VRam(MB):"
  L29_1(L30_1)
  L29_1 = L0_1.Log
  L30_1 = L26_1.VRam
  L30_1 = L30_1 * 1024
  L29_1(L30_1)
  L29_1 = L0_1.Log
  L30_1 = "videoMemLeftMB:"
  L29_1(L30_1)
  L29_1 = L0_1.Log
  L30_1 = L27_1
  L29_1(L30_1)

  function L29_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = import
    L1_2 = "DFMGameplayGlobalDelegates"
    L0_2 = L0_2(L1_2)
    L0_2 = L0_2.Get
    L1_2 = GetGameInstance
    L1_2, L2_2, L3_2, L4_2, L5_2 = L1_2()
    L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
    if L0_2 then
      L2_2 = L0_2
      L1_2 = L0_2.OnCheckVideoMemoryEnd
      L1_2(L2_2)
    end
    L1_2 = _UPVALUE1_
    if L1_2 then
      L1_2 = _UPVALUE1_
      L2_2 = L1_2
      L1_2 = L1_2.FinishStep
      L3_2 = "CheckVideoMemory"
      L4_2 = _UPVALUE2_.ELSR_Failed
      L5_2 = "Memory Warning"
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
  end

  if L27_1 <= 0 then
    L30_1 = L29_1
    L30_1()
    return
  end
  if L13_1 >= L27_1 then
    L30_1 = L29_1
    L30_1()
  else
    L30_1 = import
    L31_1 = "DFMGameplayGlobalDelegates"
    L30_1 = L30_1(L31_1)
    L30_1 = L30_1.Get
    L31_1 = GetGameInstance
    L31_1, L32_1, L33_1, L34_1, L35_1 = L31_1()
    L30_1 = L30_1(L31_1, L32_1, L33_1, L34_1, L35_1)
    if L30_1 then
      L32_1 = L30_1
      L31_1 = L30_1.OnCheckVideoMemoryEnd
      L31_1(L32_1)
    end
    L31_1 = _UPVALUE3_
    if L31_1 then
      L31_1 = _UPVALUE3_
      L32_1 = L31_1
      L31_1 = L31_1.FinishStep
      L33_1 = "CheckVideoMemory"
      L34_1 = _UPVALUE4_.ELSR_Success
      L35_1 = ""
      L31_1(L32_1, L33_1, L34_1, L35_1)
    end
  end
end

-- Original source =?, lines 1463-1498.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:GPUCrashDebuggingWarning]
EntranceFlow.GPUCrashDebuggingWarning__L1463_1498 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = _ENV
  L1_1 = "GPUCrashDebuggingWarning"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.import
  L1_1 = "ClientVideoSettingHD"
  L0_1 = L0_1(L1_1)
  L0_1 = L0_1.Get
  L0_1 = L0_1()
  L2_1 = L0_1
  L1_1 = L0_1.IsGPUCrashDebuggingEnabled
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = L0_1.bOnceGPUCrashDebuggingWarning
    if L1_1 then
      L1_1 = _UPVALUE2_.InitCommonUIModules
      L1_1()
      L1_1 = _UPVALUE1_.NSLOCTEXT
      L2_1 = "GlobalText"
      L3_1 = "Lua_EntranceFlow_DeviceNotice"
      L4_1 = "登录提示"
      L1_1 = L1_1(L2_1, L3_1, L4_1)
      L2_1 = _UPVALUE1_.NSLOCTEXT
      L3_1 = "GlobalText"
      L4_1 = "Lua_SystemSetting_HDSetting_GPUCrashDebuggingOnceWarningTxt"
      L5_1 = "检测到您发生多次游戏崩溃，现已经打开GPU调试，这可以提供更多信息帮助我们提升游戏稳定性。如果引起游戏性能下降，您可以在设置中关闭。"
      L2_1 = L2_1(L3_1, L4_1, L5_1)
      L3_1 = _UPVALUE1_.NSLOCTEXT
      L4_1 = "GlobalText"
      L5_1 = "Lua_SystemSetting_HDSetting_GPUCrashDebuggingOnceWarningConfirmTxt"
      L6_1 = "确认"
      L3_1 = L3_1(L4_1, L5_1, L6_1)
      L4_1 = {}
      L4_1.title = L1_1
      L4_1.content = L2_1
      L4_1.btnStyle = 1
      L4_1.hideCloseBtn = true
      L4_1.backgroudUnableClick = true
      L4_1.hideEscBtn = true
      L5_1 = {}
      L6_1 = L3_1
      L5_1[1] = L6_1
      L4_1.btnText = L5_1
      L5_1 = {}
      
      function L6_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2
        L0_2 = _UPVALUE0_
        L1_2 = L0_2
        L0_2 = L0_2.FinishStep
        L2_2 = "GPUCrashDebuggingWarning"
        L3_2 = _UPVALUE1_.ELSR_Success
        L4_2 = ""
        L0_2(L1_2, L2_2, L3_2, L4_2)
      end
      
      L5_1[1] = L6_1
      L4_1.btnClick = L5_1
      L5_1 = _UPVALUE1_.Facade
      L5_1 = L5_1.UIManager
      L6_1 = L5_1
      L5_1 = L5_1.AsyncShowUI
      L7_1 = _UPVALUE1_.UIName2ID
      L7_1 = L7_1.CommonSetUpPopWindows
      L8_1 = nil
      L9_1 = nil
      L10_1 = L4_1
      L5_1(L6_1, L7_1, L8_1, L9_1, L10_1)
      L0_1.bOnceGPUCrashDebuggingWarning = false
      L6_1 = L0_1
      L5_1 = L0_1.SaveToSaved
      L5_1(L6_1)
  end
  else
    L1_1 = _UPVALUE3_
    L2_1 = L1_1
    L1_1 = L1_1.FinishStep
    L3_1 = "GPUCrashDebuggingWarning"
    L4_1 = _UPVALUE4_.ELSR_Success
    L5_1 = ""
    L1_1(L2_1, L3_1, L4_1, L5_1)
  end
end

-- Original source =?, lines 1501-1685.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:LoginEntrance]
EntranceFlow.LoginEntrance = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = _ENV
  L2_1 = "-------------- Init [Login] Business Start --------------"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "Permission"
  L5_1 = false
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "CommonUILibrary"
  L5_1 = false
  L6_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "CommonTips"
  L5_1 = nil
  L6_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "CommonWidget"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "LitePack"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.IsXboxSeries
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE1_.IsPS5Family
    L1_1 = L1_1()
    if not L1_1 then
      L1_1 = _UPVALUE1_.trycall
      L2_1 = _UPVALUE1_.Facade
      L2_1 = L2_1.ModuleManager
      L2_1 = L2_1.InitModule
      L3_1 = _UPVALUE1_.Facade
      L3_1 = L3_1.ModuleManager
      L4_1 = "WeGameSDK"
      L1_1(L2_1, L3_1, L4_1)
    end
  end
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE1_.PLATFORM_WINDOWS
    if L1_1 == 1 then
      L1_1 = _UPVALUE1_.trycall
      L2_1 = _UPVALUE1_.Facade
      L2_1 = L2_1.ModuleManager
      L2_1 = L2_1.InitModule
      L3_1 = _UPVALUE1_.Facade
      L3_1 = L3_1.ModuleManager
      L4_1 = "DFOnlineService"
      L1_1(L2_1, L3_1, L4_1)
    end
  end
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "ExpansionPackCoordinator"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L2_1 = L1_1
  L1_1 = L1_1.IsModuleValid
  L3_1 = "CommonBar"
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L1_1 = _UPVALUE1_.trycall
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ModuleManager
    L2_1 = L2_1.InitModule
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.ModuleManager
    L4_1 = "CommonBar"
    L5_1 = nil
    L6_1 = true
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  end
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ExperienceData"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Account"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Match"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Hope"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "Login"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "GPM"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "Tss"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "CAPTCHA"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "FeedBack"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "AccountBind"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE1_.PLATFORM_WINDOWS
    if L1_1 == 1 then
      L1_1 = _UPVALUE1_.trycall
      L2_1 = _UPVALUE1_.Facade
      L2_1 = L2_1.ModuleManager
      L2_1 = L2_1.InitModule
      L3_1 = _UPVALUE1_.Facade
      L3_1 = L3_1.ModuleManager
      L4_1 = "ACE"
      L1_1(L2_1, L3_1, L4_1)
      L1_1 = _UPVALUE1_.trycall
      L2_1 = _UPVALUE1_.Facade
      L2_1 = L2_1.ModuleManager
      L2_1 = L2_1.InitModule
      L3_1 = _UPVALUE1_.Facade
      L3_1 = L3_1.ModuleManager
      L4_1 = "ParamAdjust"
      L1_1(L2_1, L3_1, L4_1)
      L1_1 = _UPVALUE1_.trycall
      L2_1 = _UPVALUE1_.Facade
      L2_1 = L2_1.ModuleManager
      L2_1 = L2_1.InitModule
      L3_1 = _UPVALUE1_.Facade
      L3_1 = L3_1.ModuleManager
      L4_1 = "Discord"
      L1_1(L2_1, L3_1, L4_1)
    end
  end
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "RuntimeDebug"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "LocalizeFont"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _ENV
  L2_1 = "-------------- Init [Login] Business End !! --------------"
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = "-------------- Init [Server] Business Start --------------"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.IsConsole
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_.trycall
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ServerManager
    L2_1 = L2_1.InitServer
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.ServerManager
    L4_1 = "PlatformPrivilege"
    L5_1 = true
    L1_1(L2_1, L3_1, L4_1, L5_1)
    L1_1 = _UPVALUE1_.trycall
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ModuleManager
    L2_1 = L2_1.InitModule
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.ModuleManager
    L4_1 = "ConsolePackage"
    L5_1 = false
    L6_1 = true
    L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  end
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ModuleSwitcher"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ModuleUnlock"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Jump"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Pay"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Collection"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Inventory"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Currency"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "RoleInfo"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "RankingList"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Store"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Gamelet"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ArmedForce"
  L5_1 = true
  L6_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ItemUnlockPath"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Equipment"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Looting"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ShopStation"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "GameMode"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ComparePrice"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Social"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "FrontEndChat"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Room"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Team"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Recruit"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Season"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Chat"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Settlement"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Reward"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Scav"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Property"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.VersionUtil
  L1_1 = L1_1.IsShipping
  L1_1 = L1_1()
  if not L1_1 then
    L1_1 = _UPVALUE1_.trycall
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ServerManager
    L2_1 = L2_1.InitServer
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.ServerManager
    L4_1 = "GM"
    L1_1(L2_1, L3_1, L4_1)
    L1_1 = _UPVALUE1_.trycall
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ModuleManager
    L2_1 = L2_1.InitModule
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.ModuleManager
    L4_1 = "GM"
    L1_1(L2_1, L3_1, L4_1)
  end
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Quest"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Shop"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ShopMystery"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Preset"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Mail"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Friend"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Report"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Reputation"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Hero"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "PVESettlement"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "PVEEntry"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "WeaponAssembly"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Gunsmith"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "WorldEntrance"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "IrisSafeHouse"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "BlackSite"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Auction"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Insurance"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "SystemSetting"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "IrisRaid"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Localize"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "QuickPatch"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "TipsRecord"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "VideoInspect"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Guide"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Activity"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "LogUpload"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "FacePop"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "DataTableHotfix"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ModeHall"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "Transition"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Vehicle"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "GrowthRoad"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Ranking"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Tournament"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Market"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "BattlePass"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "Achievement"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "CustomerServices"
  L5_1 = false
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Moss"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Armory"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Recovery"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "PopupSequencer"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.DFHD_LUA
  if L1_1 == 1 then
    L1_1 = _UPVALUE1_.trycall
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ServerManager
    L2_1 = L2_1.InitServer
    L3_1 = _UPVALUE1_.Facade
    L3_1 = L3_1.ServerManager
    L4_1 = "BHD"
    L1_1(L2_1, L3_1, L4_1)
  end
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "CollectionRoom"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "LobbySOLChallenge"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "RebornGrowthLine"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "Safe"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "ShopArena"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ServerManager
  L2_1 = L2_1.InitServer
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ServerManager
  L4_1 = "Esports"
  L5_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1)
  L1_1 = _UPVALUE1_.GetOnLoginBusinessInit
  L1_1 = L1_1()
  L2_1 = L1_1
  L1_1 = L1_1.Invoke
  L1_1(L2_1)
  if not A0_1 then
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.SoundManager
    L2_1 = L1_1
    L1_1 = L1_1.PlayLoginStartBGM
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.UKismetSystemLibrary
  L1_1 = L1_1.ExecuteConsoleCommand
  L2_1 = _UPVALUE1_.GetGameInstance
  L2_1 = L2_1()
  L3_1 = "slua.MaxLuaExecTime 10"
  L4_1 = nil
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.require
  L2_1 = "DFM.StandaloneLua.BusinessTool.LogAnalysis.LogAnalysisTool"
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = "-------------- Init [Server] Business End !! --------------"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.REGION_OVERSEAS
  if L1_1 then
    L1_1 = _UPVALUE1_.pcall
    L2_1 = _UPVALUE1_.require
    L3_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginTracker_OS"
    L1_1, L2_1 = L1_1(L2_1, L3_1)
    if L1_1 and L2_1 then
      L3_1 = L2_1.ReportClientStartup
      if L3_1 then
        L3_1 = L2_1.ReportClientStartup
        L3_1()
      end
    end
  end
  L1_1 = _ENV
  L2_1 = "-------------- Init [Login Dependence] Business Start --------------"
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.trycall
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L2_1 = L2_1.InitModule
  L3_1 = _UPVALUE1_.Facade
  L3_1 = L3_1.ModuleManager
  L4_1 = "LitePackage"
  L5_1 = false
  L6_1 = true
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1)
  L1_1 = _ENV
  L2_1 = "-------------- Init [Login Dependence] Business End --------------"
  L1_1(L2_1)
  _UPVALUE2_.bBaseInit = true
end

-- Original source =?, lines 1688-1696.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:LobbyEntrance]
EntranceFlow.LobbyEntrance = function()
  local L0_1, L1_1
  L0_1 = bLobbyInited
  if not L0_1 then
    L0_1 = DoLobbyEntrance
    L0_1()
    bLobbyInited = true
    L0_1 = _UPVALUE1_.GetOnLobbyBusinessInit
    L0_1 = L0_1()
    L1_1 = L0_1
    L0_1 = L0_1.Invoke
    L0_1(L1_1)
  else
    L0_1 = _UPVALUE2_
    L1_1 = "-------------- Lobby Business Has Inited !! --------------"
    L0_1(L1_1)
  end
end

-- Original source =?, lines 1698-1836.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:DoLobbyEntrance]
EntranceFlow.DoLobbyEntrance = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L1_1 = "-------------- Init [Lobby] Business Start --------------"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "NetworkControl"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "CDNIcon"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "ModuleSwitcher"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "ModuleUnlock"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "LiveRadio"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Pay"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Gamelet"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "ReddotTrie"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "ItemDetail"
  L4_1 = nil
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Invite"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Share"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Social"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Chat"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "LobbySOLChallenge"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Inventory"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Currency"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Looting"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Settlement"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "GVoice"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Hall"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "RoleInfo"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "RankingList"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Store"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "FastEquip"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Shop"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "ComparePrice"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "BattlefieldEntry"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "ArmedForce"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Preparation"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Room"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Archive"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Activity"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Reward"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Quest"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "StoryDialog"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "SystemSetting"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.DFHD_LUA
  if L0_1 == 1 then
    L0_1 = _UPVALUE1_.trycall
    L1_1 = _UPVALUE1_.Module
    L1_1 = L1_1.SystemSetting
    L1_1 = L1_1.ClientAddTgLog_HDSetting
    L2_1 = _UPVALUE1_.Module
    L2_1 = L2_1.SystemSetting
    L0_1(L1_1, L2_1)
  end
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Recruit"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Mail"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Auction"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "BlackSite"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "GameMode"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "PVESettlement"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Hero"
  L4_1 = false
  L0_1(L1_1, L2_1, L3_1, L4_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "WeaponAssembly"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Map"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Collection"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "AhsarahCard"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "IrisSafeHouse"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "HUD"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "HUDToolBar"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Range"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "DeepLink"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Team"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "LobbyDisplay"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Insurance"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Friend"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Report"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Reputation"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "SOL"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "SandBoxMap"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "IrisRaid"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "InGame"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "SOLHealthSystem"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Reconnect"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Jump"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "JumpRoute"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "WeaponDebugView"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "UISceneObject"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Gunsmith"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "PlayerReturn"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Armory"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.DFHD_LUA
  if L0_1 == 1 then
    L0_1 = _UPVALUE1_.trycall
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "Discovery"
    L0_1(L1_1, L2_1, L3_1)
  end
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Match"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "FacePop"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Vehicle"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Ranking"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Tournament"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.DFHD_LUA
  if L0_1 == 1 then
    L0_1 = _UPVALUE1_.trycall
    L1_1 = _UPVALUE1_.Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = _UPVALUE1_.Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "LobbyBHD"
    L4_1 = false
    L5_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  end
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Market"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "BattlePass"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Guide"
  L4_1 = nil
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Moss"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Recovery"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Subscribe"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "MusicPlayer"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActWeChatWelfare"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActWeChatPrivilege"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActWeChatVideoChannel"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActMinorProtection"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActQQChannel"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActQQPrivilege"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActQQBonusCenter"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActQQGameHub"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActXYClub"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActWeChatGameHub"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActPerks"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActXunYouClub"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "MicroOfficialWeb"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "OpActMiniProgram"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "VideoInspect"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "DFDevops"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "CollectionRoom"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "NetworkBusiness"
  L0_1(L1_1, L2_1, L3_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "RebornGrowthLine"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "PreviewRoom"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L1_1 = L1_1.InitModule
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.ModuleManager
  L3_1 = "Esports"
  L4_1 = false
  L5_1 = true
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
  L0_1 = _ENV
  L1_1 = "-------------- Init [lobby] Business End !! --------------"
  L0_1(L1_1)
end

-- Original source =?, lines 1839-1847.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:ServerFetchEntrance]
EntranceFlow.ServerFetchEntrance = function()
  local L0_1, L1_1
  L0_1 = print
  L1_1 = "Flow_FetchServerBusiness"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.bServerInited
  if not L0_1 then
    L0_1 = _UPVALUE1_.DoServerFetchEntrance
    L0_1()
    _UPVALUE1_.bServerInited = true
  else
    L0_1 = _UPVALUE2_
    L1_1 = "-------------- LoginToModeHall ServerBusiness Has Fetched !! --------------"
    L0_1(L1_1)
  end
end

-- Original source =?, lines 1850-1901.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:DoServerFetchEntrance]
EntranceFlow.DoServerFetchEntrance = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "-------------- Fetch [Server Data] Start --------------"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.JumpServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.JumpServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ModuleSwitcherServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ModuleSwitcherServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ModuleUnlockServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ModuleUnlockServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.InventoryServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.InventoryServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.CollectionServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.CollectionServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.RecruitServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.RecruitServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.CurrencyServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.CurrencyServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.RoleInfoServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.RoleInfoServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.PayServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.PayServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.StoreServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.StoreServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ShopServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ShopServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ShopMysteryServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ShopMysteryServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ArmedForceServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ArmedForceServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.PresetServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.PresetServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.HeroServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.HeroServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.QuestServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.QuestServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.AuctionServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.AuctionServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.MailServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.MailServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.FriendServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.FriendServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.PropertyServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.PropertyServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.FrontEndChatServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.FrontEndChatServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ActivityServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ActivityServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.VideoInspectServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.VideoInspectServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.SystemSettingServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.SystemSettingServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.WeaponAssemblyServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.WeaponAssemblyServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GunsmithServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GunsmithServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GameModeServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GameModeServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.LocalizeServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.LocalizeServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.QuickPatchServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.QuickPatchServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TipsRecordServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.TipsRecordServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ReportServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ReportServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ReputationServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ReputationServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GuideServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GuideServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.FacePopServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.FacePopServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.GrowthRoadServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.GrowthRoadServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.RankingServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.RankingServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.TournamentServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.TournamentServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.MarketServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.MarketServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.BattlePassServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.BattlePassServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.RecoveryServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.RecoveryServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.LobbySOLChallengeServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.LobbySOLChallengeServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.ShopArenaServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.ShopArenaServer
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.trycall
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.EsportsServer
  L1_1 = L1_1.FetchServerData
  L2_1 = _UPVALUE1_.Server
  L2_1 = L2_1.EsportsServer
  L0_1(L1_1, L2_1)
  L0_1 = _ENV
  L1_1 = "-------------- Fetch [Server Data] End !! --------------"
  L0_1(L1_1)
end

-- Original source =?, lines 1903-1916.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:SwitchLocEntrance]
EntranceFlow.SwitchLocEntrance = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "------------- ReLoad Config Loc Start --------------"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.ProtoManager
  L1_1 = L0_1
  L0_1 = L0_1.TryDisConnectServer
  L2_1 = true
  L0_1(L1_1, L2_1)
  L0_1 = _ENV
  L1_1 = "------------- ReLoad Config Loc End !! --------------"
  L0_1(L1_1)
end

-- Original source =?, lines 1918-1931.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:PostLaunchEntrance]
EntranceFlow.PostLaunchEntrance = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = DFHD_LUA
  if L0_1 == 1 then
    L0_1 = require
    L1_1 = "DFM.Business.Misc.DFMGlobalConst"
    L0_1(L1_1)
    L0_1 = require
    L1_1 = "DFM.Business.Misc.DFMAudioConst"
    L0_1(L1_1)
    L0_1 = trycall
    L1_1 = Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "CommonWidget"
    L0_1(L1_1, L2_1, L3_1)
    L0_1 = Facade
    L0_1 = L0_1.ModuleManager
    L1_1 = L0_1
    L0_1 = L0_1.IsModuleValid
    L2_1 = "CommonBar"
    L0_1 = L0_1(L1_1, L2_1)
    if not L0_1 then
      L0_1 = trycall
      L1_1 = Facade
      L1_1 = L1_1.ModuleManager
      L1_1 = L1_1.InitModule
      L2_1 = Facade
      L2_1 = L2_1.ModuleManager
      L3_1 = "CommonBar"
      L4_1 = nil
      L5_1 = true
      L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
    end
    L0_1 = trycall
    L1_1 = Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "CommonUILibrary"
    L4_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1)
    L0_1 = trycall
    L1_1 = Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "SystemSetting"
    L4_1 = true
    L5_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
    L0_1 = trycall
    L1_1 = Facade
    L1_1 = L1_1.ModuleManager
    L1_1 = L1_1.InitModule
    L2_1 = Facade
    L2_1 = L2_1.ModuleManager
    L3_1 = "PostLaunch"
    L4_1 = true
    L0_1(L1_1, L2_1, L3_1, L4_1)
    L0_1 = Module
    L0_1 = L0_1.PostLaunch
    L0_1 = L0_1.ShowFirstPanel
    L0_1()
  end
end

-- Original source =?, lines 1935-1946.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:SingleLobbyEntrance]
EntranceFlow.SingleLobbyEntrance = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "-------------- Init [SingleLobby] Business Start --------------"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.Reset
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.ActorManager
  L1_1 = L0_1
  L0_1 = L0_1.Reset
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.VersionUtil
  L0_1 = L0_1.IsShipping
  L0_1 = L0_1()
  if not L0_1 then
    L0_1 = _UPVALUE1_.Module
    L0_1 = L0_1.GM
    L1_1 = L0_1
    L0_1 = L0_1.ShowPlayerInfoHint
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE2_.LobbyEntrance
  L0_1()
  L0_1 = _ENV
  L1_1 = "-------------- Init [SingleLobby] Business End !! --------------"
  L0_1(L1_1)
end

-- Original source =?, lines 1949-1985.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:StandaloneEntrance]
EntranceFlow.StandaloneEntrance = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L1_1 = import
  L2_1 = "GameplayStatics"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.GetCurrentLevelName
  L3_1 = GetGameInstance
  L3_1 = L3_1()
  L4_1 = true
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 == "Login" or L2_1 == "LoadingMap" then
    L3_1 = _UPVALUE1_
    L4_1 = "-------------- Skip [InGameDebug] Business --------------"
    L3_1(L4_1)
    return
  end
  L3_1 = L1_1.GetCurrentLevelName
  L4_1 = GetGameInstance
  L4_1 = L4_1()
  L5_1 = true
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 == "ExampleDisplayLevel" then
    L4_1 = trycall
    L5_1 = Facade
    L5_1 = L5_1.ModuleManager
    L5_1 = L5_1.InitModule
    L6_1 = Facade
    L6_1 = L6_1.ModuleManager
    L7_1 = "CommonUILibrary"
    L8_1 = false
    L9_1 = true
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
    L4_1 = trycall
    L5_1 = Facade
    L5_1 = L5_1.ModuleManager
    L5_1 = L5_1.InitModule
    L6_1 = Facade
    L6_1 = L6_1.ModuleManager
    L7_1 = "Example"
    L8_1 = false
    L9_1 = true
    L4_1(L5_1, L6_1, L7_1, L8_1, L9_1)
  end
  _UPVALUE2_.bStanalone = true
  L4_1 = _UPVALUE1_
  L5_1 = "-------------- Init [InGameDebug] Business Start --------------"
  L4_1(L5_1)
  L4_1 = _UPVALUE2_.HotFixEntrance
  L4_1()
  L4_1 = _UPVALUE2_.GCloudEntrance
  L4_1()
  L4_1 = _UPVALUE2_.VersionUpdateEntrance
  L4_1()
  L4_1 = _UPVALUE2_.PreloadEntrance
  L4_1()
  L4_1 = import
  L5_1 = "DataTableSystemManagerLite"
  L4_1 = L4_1(L5_1)
  L6_1 = L4_1
  L5_1 = L4_1.Get
  L5_1 = L5_1(L6_1)
  DataTableManagerInstance = L5_1
  L5_1 = DataTableManagerInstance
  L6_1 = L5_1
  L5_1 = L5_1.SyncPreloadAll
  L5_1(L6_1)
  L5_1 = _UPVALUE2_.LoginEntrance
  L6_1 = true
  L5_1(L6_1)
  L5_1 = _UPVALUE2_.LobbyEntrance
  L5_1()
  L5_1 = VersionUtil
  L5_1 = L5_1.IsShipping
  L5_1 = L5_1()
  if not L5_1 then
    L5_1 = Module
    L5_1 = L5_1.GM
    L6_1 = L5_1
    L5_1 = L5_1.ShowPlayerInfoHint
    L5_1(L6_1)
  end
  L5_1 = _UPVALUE1_
  L6_1 = "-------------- Init [InGameDebug] Business End !! --------------"
  L5_1(L6_1)
end

-- Original source =?, lines 1987-2007.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:InGameDebugEntrance]
EntranceFlow.InGameDebugEntrance = function()
  local L0_1, L1_1
end

-- Original source =?, lines 2012-2028.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:ShutDownBusinessEntrance]
EntranceFlow.ShutDownBusinessEntrance = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "-------------- ShutDown [DFM] Business Start --------------"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.DFMGlobalEvents
  if L0_1 then
    L0_1 = _UPVALUE1_.DFMGlobalEvents
    L0_1 = L0_1.evtBusinessShutDown
    L1_1 = L0_1
    L0_1 = L0_1.Invoke
    L0_1(L1_1)
  end
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetLayerControllerByType
  L2_1 = _UPVALUE1_.EUILayer
  L2_1 = L2_1.HUD
  L0_1 = L0_1(L1_1, L2_1)
  if L0_1 then
    L2_1 = L0_1
    L1_1 = L0_1.Reset
    L1_1(L2_1)
  end
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.Reset
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.ClearExUIResStub
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ModuleManager
  L2_1 = L1_1
  L1_1 = L1_1.Release
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Facade
  L1_1 = L1_1.ServerManager
  L2_1 = L1_1
  L1_1 = L1_1.Release
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.releaseevts
  L2_1 = _UPVALUE1_.DFMGlobalEvents
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.releaseevts
  L2_1 = _UPVALUE1_.EntranceGlobalEvents
  L1_1(L2_1)
  L1_1 = _ENV
  L2_1 = "-------------- ShutDown [DFM] Business End !! --------------"
  L1_1(L2_1)
end

-- Original source =?, lines 2033-2037.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:RestartLoginBusinessEntrance]
EntranceFlow.RestartLoginBusinessEntrance = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "------------- Restart [DFM] Business Start ------------------"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.LoginEntrance
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.RecoveryState
  L2_1 = false
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 2140-2145.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:RestartLobbyBusinessEntrance]
EntranceFlow.RestartLobbyBusinessEntrance = function()
  local L0_1, L1_1, L2_1
  L0_1 = LobbyEntrance
  L0_1()
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.GameFlowManager
  L1_1 = L0_1
  L0_1 = L0_1.RecoveryState
  L2_1 = true
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.LuaGlobalEvents
  L0_1 = L0_1.evtOnPostRestartSystem
  L1_1 = L0_1
  L0_1 = L0_1.Invoke
  L0_1(L1_1)
end

-- Original source =?, lines 2150-2160.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:DoForceCleanUpObjects]
EntranceFlow.DoForceCleanUpObjects = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = bBaseInit
  if not L0_1 then
    return
  end
  L0_1 = _UPVALUE1_.require
  L1_1 = "DFM.YxFramework.Plugin.Memory.MemTool"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.logerror
  L1_1 = "#[ GFChange VS WorldCleanUp ]-------------------------------CleanAllCppObjects【DoForceCleanUpObjects】"
  L2_1 = " gameFlowType:"
  L3_1 = _UPVALUE1_.__DebugOnly_GameFlowName
  L4_1 = _UPVALUE1_.Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.GetCurrentGameFlow
  L4_1, L5_1, L6_1 = L4_1(L5_1)
  L3_1 = L3_1(L4_1, L5_1, L6_1)
  L4_1 = "worldName:"
  L5_1 = _UPVALUE1_.UKismetSystemLibrary
  L5_1 = L5_1.GetObjectName
  L6_1 = _UPVALUE1_.GetWorld
  L6_1 = L6_1()
  L5_1, L6_1 = L5_1(L6_1)
  L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1)
  L0_1 = _UPVALUE1_.MemTool
  L0_1 = L0_1.CleanAllCppObjects
  L0_1()
end

-- Original source =?, lines 2183-2197.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:HUDOnConstructionEntrance]
EntranceFlow.HUDOnConstructionEntrance = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L2_1 = _ENV
  L3_1 = "UECall_CreateHUD_ADFMHUD_OnConstruction "
  L4_1 = A0_1
  L5_1 = " "
  L6_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE1_.string
  L2_1 = L2_1.isempty
  L3_1 = A0_1
  L2_1 = L2_1(L3_1)
  if not L2_1 then
    L2_1 = _UPVALUE1_.string
    L2_1 = L2_1.isempty
    L3_1 = A1_1
    L2_1 = L2_1(L3_1)
    if not L2_1 then
      L2_1 = _UPVALUE1_.HUDName2ID
      L2_1 = L2_1[A0_1]
      L3_1 = _UPVALUE1_.HUDName2ID
      L3_1 = L3_1[A1_1]
      L4_1 = _UPVALUE1_.setdefault
      L5_1 = L2_1
      L6_1 = _UPVALUE1_.HUDName2ID
      L6_1 = L6_1.BaseHUD
      L4_1 = L4_1(L5_1, L6_1)
      L2_1 = L4_1
      L4_1 = _UPVALUE1_.HUDTable
      L4_1 = L4_1[L3_1]
      L5_1 = _UPVALUE1_.HUDTable
      L5_1 = L5_1[L2_1]
      L6_1 = _UPVALUE1_.Facade
      L6_1 = L6_1.UIManager
      L7_1 = L6_1
      L6_1 = L6_1.GetLayerControllerByType
      L8_1 = _UPVALUE1_.EUILayer
      L8_1 = L8_1.HUD
      L6_1 = L6_1(L7_1, L8_1)
      if L6_1 then
        L8_1 = L6_1
        L7_1 = L6_1.PreSetHudSetting
        L9_1 = L4_1
        L10_1 = L5_1
        L7_1(L8_1, L9_1, L10_1)
      end
    end
  end
end

-- Original source =?, lines 2199-2211.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:HUDBeginPlayEntrance]
EntranceFlow.HUDBeginPlayEntrance = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "UECall_CreateHUD_ADFMHUD_BeginPlay "
  L4_1 = A0_1
  L5_1 = " "
  L6_1 = A1_1
  L7_1 = " "
  L8_1 = _UPVALUE1_.bLobbyInited
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.GameFlowManager
  L3_1 = L2_1
  L2_1 = L2_1.GetCurrentGameFlow
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE2_.EGameFlowStageType
  L3_1 = L3_1.LobbyToGame
  if L2_1 ~= L3_1 then
    L2_1 = _UPVALUE2_.Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.GetCurrentGameFlow
    L2_1 = L2_1(L3_1)
    L3_1 = _UPVALUE2_.EGameFlowStageType
    L3_1 = L3_1.Game
    if L2_1 ~= L3_1 then
      goto lbl_32
    end
  end
  L2_1 = _UPVALUE2_.require
  L3_1 = "DFM.Business.Module.PreloadModule.LuaInGamePreloadWrapper"
  L2_1 = L2_1(L3_1)
  L4_1 = L2_1
  L3_1 = L2_1.NewIns
  L3_1 = L3_1(L4_1)
  L5_1 = L3_1
  L4_1 = L3_1.Imp_BP_OnFlowStart
  L4_1(L5_1)
  ::lbl_32::
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.PreloadHUD
  L4_1 = _UPVALUE2_.HUDName2ID
  L4_1 = L4_1[A0_1]
  L5_1 = _UPVALUE2_.HUDName2ID
  L5_1 = L5_1[A1_1]
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2213-2217.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:HUDStartInGameEntrance]
EntranceFlow.HUDStartInGameEntrance = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L2_1 = _ENV
  L3_1 = "UECall_CreateHUD_ADFMHUD_StartInGame "
  L4_1 = A0_1
  L5_1 = " "
  L6_1 = A1_1
  L7_1 = " "
  L8_1 = _UPVALUE1_.bLobbyInited
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.RefreshHUD
  L4_1 = _UPVALUE2_.HUDName2ID
  L4_1 = L4_1[A0_1]
  L5_1 = _UPVALUE2_.HUDName2ID
  L5_1 = L5_1[A1_1]
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2219-2223.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:HUDEndPlayEntrance]
EntranceFlow.HUDEndPlayEntrance = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "UECall_DeleteHUD_ADFMHUD_EndPlay "
  L4_1 = A0_1
  L5_1 = " "
  L6_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  _UPVALUE1_.bHudInited = false
  L2_1 = _UPVALUE2_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.GetLayerControllerByType
  L4_1 = _UPVALUE2_.EUILayer
  L4_1 = L4_1.HUD
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = L2_1
  L2_1 = L2_1.Reset
  L2_1(L3_1)
end

-- Original source =?, lines 2225-2228.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:HUDPreloadRuleEntrance]
EntranceFlow.HUDPreloadRuleEntrance = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "UECall_CreateHUD_AIrisWorldHUD_PreloadRuleHud "
  L4_1 = A0_1
  L5_1 = " "
  L6_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE1_.Facade
  L2_1 = L2_1.UIManager
  L3_1 = L2_1
  L2_1 = L2_1.RefreshHUD
  L4_1 = _UPVALUE1_.HUDName2ID
  L4_1 = L4_1[A0_1]
  L5_1 = _UPVALUE1_.HUDName2ID
  L5_1 = L5_1[A1_1]
  L2_1(L3_1, L4_1, L5_1)
end

-- Original source =?, lines 2230-2234.
-- First live path: PRIMARY.package.loaded[string:DFM.BusinessEntrance.EntranceFlow][string:HUDDeletePanelsEntrance]
EntranceFlow.HUDDeletePanelsEntrance = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1, L6_1
  L2_1 = _ENV
  L3_1 = "UECall_DeleteHUD_AIrisWorldHUD_DeletePanels "
  L4_1 = A0_1
  L5_1 = " "
  L6_1 = A1_1
  L2_1(L3_1, L4_1, L5_1, L6_1)
  L2_1 = _UPVALUE1_.GetOnHudInit
  L2_1 = L2_1()
  L3_1 = L2_1
  L2_1 = L2_1.RemoveAllListener
  L2_1(L3_1)
end

return EntranceFlow
