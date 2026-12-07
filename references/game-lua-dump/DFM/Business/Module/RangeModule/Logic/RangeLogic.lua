-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RangeModule.Logic.RangeLogic
-- Debug sources: =?
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RangeLogic = {}

-- Original source =?, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:CheckRangePakDownload].<upvalue:(*no name)>
RangeLogic.CheckRangePakDownload = function(...)
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "[RangeLogic]"
  L2_1 = ...
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 70-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:AddEvents]
RangeLogic.AddEvents = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetInputMonitor
  L0_1 = L0_1(L1_1)
  L1_1 = IsHD
  L1_1 = L1_1()
  if L1_1 then
    L1_1 = _UPVALUE1_._OnNotifyInputTypeChangedHandle
    if not L1_1 then
      L1_1 = _UPVALUE2_.Get
      L2_1 = GetGameInstance
      L2_1, L3_1, L4_1 = L2_1()
      L1_1 = L1_1(L2_1, L3_1, L4_1)
      L1_1 = L1_1.OnInputTypeChanged
      L2_1 = L1_1
      L1_1 = L1_1.Add
      L3_1 = _UPVALUE1_._OnInputTypeChanged
      L1_1 = L1_1(L2_1, L3_1)
      _UPVALUE1_._OnNotifyInputTypeChangedHandle = L1_1
      L1_1 = _UPVALUE3_.GetCurrentInputType
      L1_1 = L1_1()
      L2_1 = _UPVALUE1_._OnInputTypeChanged
      L3_1 = L1_1
      L2_1(L3_1)
    end
    L1_1 = _UPVALUE4_.Get
    L2_1 = GetGameInstance
    L2_1, L3_1, L4_1 = L2_1()
    L1_1 = L1_1(L2_1, L3_1, L4_1)
    L1_1 = L1_1.OnOpenSystemSettingHDEntrance
    L2_1 = L1_1
    L1_1 = L1_1.Bind
    L3_1 = _UPVALUE1_.ToggleSettingEntrance
    L4_1 = self
    L1_1(L2_1, L3_1, L4_1)
  end
  L1_1 = Module
  L1_1 = L1_1.Gunsmith
  L1_1 = L1_1.Config
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtGunsmithOnRangeAddOrUpdateAssembleWeapon
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = _UPVALUE5_.OnRangeAddOrUpdateAssembleWeapon
  L1_1(L2_1, L3_1)
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtStackUIChanged
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = _UPVALUE1_.OnStackUIChanged
  L1_1(L2_1, L3_1)
  L1_1 = Server
  L1_1 = L1_1.HeroServer
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtSOLUsedHeroIdChanged
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = _UPVALUE1_.OnSOLUsedHeroIdChanged
  L1_1(L2_1, L3_1)
  L1_1 = Server
  L1_1 = L1_1.HeroServer
  L1_1 = L1_1.Events
  L1_1 = L1_1.evtMPUsedHeroIdChanged
  L2_1 = L1_1
  L1_1 = L1_1.AddListener
  L3_1 = _UPVALUE1_.OnSOLUsedHeroIdChanged
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE6_.Get
  L2_1 = GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L1_1 = L1_1.OnRangeTargetHit
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE7_.OnRangeTargetHit
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE4_.Get
  L2_1 = GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L1_1 = L1_1.OnWeaponPostFire
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE7_.OnWeaponPostFire
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE6_.Get
  L2_1 = GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L1_1 = L1_1.OnProcessRangeManageWeapon
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE1_.OnProcessRangeManageWeapon
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE8_.Get
  L2_1 = GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L1_1 = L1_1.PostOnGameHudStateChanged
  L2_1 = L1_1
  L1_1 = L1_1.Add
  L3_1 = _UPVALUE1_.PostOnGameHudStateChanged
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 104-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:RemoveEvents]
RangeLogic.RemoveEvents = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = actionBackHandle
  if L0_1 then
    L0_1 = _UPVALUE1_.Facade
    L0_1 = L0_1.UIManager
    L1_1 = L0_1
    L0_1 = L0_1.GetInputMonitor
    L0_1 = L0_1(L1_1)
    L2_1 = L0_1
    L1_1 = L0_1.RemoveDisplayActoinBingingForHandle
    L3_1 = actionBackHandle
    L1_1(L2_1, L3_1)
    actionBackHandle = nil
  end
  L0_1 = _UPVALUE1_.Module
  L0_1 = L0_1.Gunsmith
  L0_1 = L0_1.Config
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtGunsmithOnRangeAddOrUpdateAssembleWeapon
  L1_1 = L0_1
  L0_1 = L0_1.RemoveAllListener
  L2_1 = _UPVALUE2_.OnRangeAddOrUpdateAssembleWeapon
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Facade
  L0_1 = L0_1.UIManager
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtStackUIChanged
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = OnStackUIChanged
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.HeroServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtSOLUsedHeroIdChanged
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = OnSOLUsedHeroIdChanged
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.Server
  L0_1 = L0_1.HeroServer
  L0_1 = L0_1.Events
  L0_1 = L0_1.evtMPUsedHeroIdChanged
  L1_1 = L0_1
  L0_1 = L0_1.RemoveListener
  L2_1 = OnSOLUsedHeroIdChanged
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE3_.Get
    L1_1 = _UPVALUE1_.GetGameInstance
    L1_1, L2_1, L3_1 = L1_1()
    L0_1 = L0_1(L1_1, L2_1, L3_1)
    L0_1 = L0_1.OnOpenSystemSettingHDEntrance
    L1_1 = L0_1
    L0_1 = L0_1.Clear
    L0_1(L1_1)
    L0_1 = _OnNotifyInputTypeChangedHandle
    if L0_1 then
      L0_1 = _UPVALUE4_.Get
      L1_1 = _UPVALUE1_.GetGameInstance
      L1_1, L2_1, L3_1 = L1_1()
      L0_1 = L0_1(L1_1, L2_1, L3_1)
      L0_1 = L0_1.OnInputTypeChanged
      L1_1 = L0_1
      L0_1 = L0_1.Remove
      L2_1 = _OnNotifyInputTypeChangedHandle
      L0_1(L1_1, L2_1)
      _OnNotifyInputTypeChangedHandle = nil
    end
  end
  L0_1 = _UPVALUE5_.Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnRangeTargetHit
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE6_.OnRangeTargetHit
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE3_.Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnWeaponPostFire
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = _UPVALUE6_.OnWeaponPostFire
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE5_.Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.OnProcessRangeManageWeapon
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = OnProcessRangeManageWeapon
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE7_.Get
  L1_1 = _UPVALUE1_.GetWorld
  L1_1, L2_1, L3_1 = L1_1()
  L0_1 = L0_1(L1_1, L2_1, L3_1)
  L0_1 = L0_1.PostOnGameHudStateChanged
  L1_1 = L0_1
  L0_1 = L0_1.Remove
  L2_1 = PostOnGameHudStateChanged
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 144-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnGameFlowChangeLeave]
RangeLogic.OnGameFlowChangeLeave = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.CheckMainFlowSOL
  L3_1 = A0_1
  L1_1 = L1_1(L2_1, L3_1)
  if not L1_1 then
    L1_1 = EGameFlowStageType
    L1_1 = L1_1.Lobby
    if A0_1 ~= L1_1 then
      goto lbl_20
    end
  end
  L1_1 = _UPVALUE1_
  L2_1 = "_OnMatchStateChanged CheckLeaveRange on game flow leave."
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.CheckLeaveRange
  L2_1 = false
  L1_1(L2_1)
  L1_1 = _UPVALUE2_.CheckRangeHUDShouldReset
  L1_1()
  ::lbl_20::
end

-- Original source =?, lines 153-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnSubStageChangeEnter]
RangeLogic.OnSubStageChangeEnter = function(A0_1)
  local L1_1
  L1_1 = ESubStage
  L1_1 = L1_1.Range
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE1_.OnEnterRangeStage
    L1_1()
  end
end

-- Original source =?, lines 159-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnSubStageChangeLeave]
RangeLogic.OnSubStageChangeLeave = function(A0_1)
  local L1_1
  L1_1 = ESubStage
  L1_1 = L1_1.Range
  if A0_1 == L1_1 then
    L1_1 = _UPVALUE1_.OnLeaveRangeStage
    L1_1()
  end
end

-- Original source =?, lines 165-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnEnterRangeStage]
RangeLogic.OnEnterRangeStage = function()
  local L0_1, L1_1, L2_1
  L0_1 = _ENV
  L1_1 = "OnEnterRange"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.MarkEnterRange
  L0_1()
  L0_1 = _UPVALUE2_.DFHD_LUA
  if L0_1 == 1 then
    L0_1 = _UPVALUE3_.ClearInputMode
    L1_1 = _UPVALUE2_.GetGameInstance
    L1_1 = L1_1()
    L2_1 = false
    L0_1(L1_1, L2_1)
  end
  L0_1 = _UPVALUE2_.LightUtil
  L0_1 = L0_1.SetMiniWorld
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE4_._SetHUDState
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE4_._SetCharacter
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE4_._SetController
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE4_._SetConsoleVars
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE4_._SetSound
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE5_.OnEnterRangeSubStage
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE6_.OnEnterRangeStage
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE4_._NotifyEnterRange
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE4_._ReportTGPA
  L1_1 = true
  L0_1(L1_1)
  L0_1 = _UPVALUE2_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE7_.GetPlayerController
    L1_1 = _UPVALUE2_.GetWorld
    L1_1 = L1_1()
    L2_1 = 0
    L0_1 = L0_1(L1_1, L2_1)
    if L0_1 then
      L2_1 = L0_1
      L1_1 = L0_1.PrintNextInputCompStack
      L1_1(L2_1)
    end
  end
  L0_1 = _UPVALUE4_._DebugPrintDisplayInput
  L0_1()
  L0_1 = _UPVALUE6_.InitRangeTargets
  L0_1()
end

-- Original source =?, lines 205-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnLeaveRangeStage]
RangeLogic.OnLeaveRangeStage = function()
  local L0_1, L1_1
  L0_1 = _ENV
  L1_1 = "OnLeaveRange"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.LightUtil
  L0_1 = L0_1.SetMiniWorld
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._SetHUDState
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._SetCharacter
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._SetController
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._SetConsoleVars
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._SetSound
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE3_.OnEnterRangeSubStage
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE4_.OnEnterRangeStage
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._NotifyEnterRange
  L1_1 = false
  L0_1(L1_1)
  L0_1 = _UPVALUE2_._ReportTGPA
  L1_1 = false
  L0_1(L1_1)
end

-- Original source =?, lines 226-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ToggleSettingEntrance]
RangeLogic.ToggleSettingEntrance = function()
  local L0_1, L1_1, L2_1
  L0_1 = Facade
  L0_1 = L0_1.SoundManager
  L1_1 = L0_1
  L0_1 = L0_1.PlayUIAudioEvent
  L2_1 = DFMAudioRes
  L2_1 = L2_1.UIBack
  L0_1(L1_1, L2_1)
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetStackUICount
  L0_1 = L0_1(L1_1)
  if 0 < L0_1 then
    return
  end
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.AsyncShowUI
  L2_1 = UIName2ID
  L2_1 = L2_1.SafeHouse3DExitPanel
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 239-270.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:CheckRangePakDownload]
RangeLogic.CheckRangePakDownload__L239_270 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L0_1 = IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = true
    return L0_1
  end
  L0_1 = _UPVALUE1_
  L1_1 = L0_1
  L0_1 = L0_1.GetSystemDownloadModuleName
  L2_1 = EDownloadSystem
  L2_1 = L2_1.SafeHouse
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.GetModuleStateByModuleName
  L3_1 = L0_1
  L1_1 = L1_1(L2_1, L3_1)
  L1_1 = L1_1 == 1
  if L1_1 then
    L2_1 = true
    return L2_1
  end
  L2_1 = _UPVALUE1_
  L3_1 = L2_1
  L2_1 = L2_1.IsDownloadingByModuleName
  L4_1 = L0_1
  L2_1 = L2_1(L3_1, L4_1)
  L3_1 = _UPVALUE2_
  L4_1 = "CheckRangePakDownload"
  L5_1 = L2_1
  L3_1(L4_1, L5_1)
  if L2_1 then
    L3_1 = Module
    L3_1 = L3_1.LitePackage
    L4_1 = L3_1
    L3_1 = L3_1.ShowMainPanel
    L3_1(L4_1)
  else
    function L3_1()
      local L0_2, L1_2, L2_2
      
      L0_2 = _UPVALUE0_
      L1_2 = "CheckRangePakDownload Confirm download."
      L0_2(L1_2)
      L0_2 = _UPVALUE1_
      L1_2 = L0_2
      L0_2 = L0_2.DownloadByModuleName
      L2_2 = L0_1
      L0_2(L1_2, L2_2)
      L0_2 = Module
      L0_2 = L0_2.LitePackage
      L1_2 = L0_2
      L0_2 = L0_2.ShowMainPanel
      L0_2(L1_2)
    end
    
    L4_1 = _UPVALUE1_
    L5_1 = L4_1
    L4_1 = L4_1.GetRemainderSizeByModuleName
    L6_1 = L0_1
    L4_1 = L4_1(L5_1, L6_1)
    L5_1 = string
    L5_1 = L5_1.format
    L6_1 = "%.1f"
    L7_1 = L4_1 / 1024
    L7_1 = L7_1 / 1024
    L5_1 = L5_1(L6_1, L7_1)
    L6_1 = StringUtil
    L6_1 = L6_1.Key2StrFormat
    L7_1 = _UPVALUE3_.Loc
    L7_1 = L7_1.RangePakDownloadConfirmText
    L8_1 = {}
    L8_1.PakSize = L5_1
    L6_1 = L6_1(L7_1, L8_1)
    L7_1 = Module
    L7_1 = L7_1.CommonTips
    L8_1 = L7_1
    L7_1 = L7_1.ShowConfirmWindow
    L9_1 = L6_1
    L10_1 = L3_1
    L7_1(L8_1, L9_1, L10_1)
  end
  L3_1 = false
  return L3_1
end

-- Original source =?, lines 272-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnPakDownloadResult]
RangeLogic.OnPakDownloadResult = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  L2_1 = _ENV
  L3_1 = L2_1
  L2_1 = L2_1.GetSystemDownloadModuleName
  L4_1 = _UPVALUE1_.EDownloadSystem
  L4_1 = L4_1.SafeHouse
  L2_1 = L2_1(L3_1, L4_1)
  if A0_1 == L2_1 and A1_1 then
    L3_1 = _UPVALUE2_
    L4_1 = "OnPakDownloadResult success."
    L3_1(L4_1)
    L3_1 = _UPVALUE1_.GetWorld
    L3_1 = L3_1()
    L3_1 = L3_1.WorldComposition
    if L3_1 then
      L5_1 = L3_1
      L4_1 = L3_1.Reinitialize
      L4_1(L5_1)
    end
  end
end

-- Original source =?, lines 288-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:CheckRangeLevelLoaded]
RangeLogic.CheckRangeLevelLoaded = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = GetMapSceneName2SceneSubLevelNames
  L1_1 = _UPVALUE1_.MAP_SCENE_NAME
  L0_1, L1_1 = L0_1(L1_1)
  L2_1 = ipairs
  L3_1 = L0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = Facade
    L7_1 = L7_1.LevelLoadManager
    L8_1 = L7_1
    L7_1 = L7_1.CheckIsStreamLevelLoadedByName
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if not L7_1 then
      L7_1 = false
      return L7_1
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 299-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:CheckRangeLevelConfig]
RangeLogic.CheckRangeLevelConfig = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
  L0_1 = GetMapSceneName2SceneSubLevelNames
  L1_1 = _UPVALUE1_.MAP_SCENE_NAME
  L0_1, L1_1 = L0_1(L1_1)
  L2_1 = ipairs
  L3_1 = L0_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE2_.GetStreamingLevel
    L8_1 = GetWorld
    L8_1 = L8_1()
    L9_1 = L6_1
    L7_1 = L7_1(L8_1, L9_1)
    if L7_1 == nil then
      L7_1 = false
      return L7_1
    end
  end
  L2_1 = true
  return L2_1
end

-- Original source =?, lines 309-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:LoadRangeLvls]
RangeLogic.LoadRangeLvls = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L3_1 = loadState
  if L3_1 ~= 1 then
    L3_1 = loadState
    if L3_1 ~= 2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  loadState = 1

  function L3_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = _UPVALUE0_
    L3_2 = "LoadRangeLvls fAllFinishCallback"
    L4_2 = #A0_2
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = _UPVALUE1_.EOperateStreamLevelReason
    L2_2 = L2_2.Success
    if A1_2 == L2_2 then
      L2_2 = loadState
      if L2_2 ~= 2 then
        loadState = 2
        L2_2 = _UPVALUE1_.Facade
        L2_2 = L2_2.UIManager
        L3_2 = L2_2
        L2_2 = L2_2.CommitTransition
        L4_2 = true
        L2_2(L3_2, L4_2)
        L2_2 = _UPVALUE1_.Timer
        L2_2 = L2_2.DelayCall
        L3_2 = 0.1
        
        function L4_2()
          local L0_3, L1_3, L2_3
          L0_3 = _UPVALUE0_.Facade
          L0_3 = L0_3.UIManager
          L1_3 = L0_3
          L0_3 = L0_3.CommitTransition
          L2_3 = false
          L0_3(L1_3, L2_3)
        end
        
        L2_2(L3_2, L4_2)
        L2_2 = InitRangeSceneConfig
        L2_2()
        L2_2 = _UPVALUE3_.SpawnRangeTargets
        L2_2()
        L2_2 = EnterRange
        L3_2 = A0_1
        L4_2 = _UPVALUE5_
        L5_2 = _UPVALUE6_
        L2_2(L3_2, L4_2, L5_2)
      end
    else
      loadState = 0
    end
  end

  L4_1 = _UPVALUE2_.Facade
  L4_1 = L4_1.LevelLoadManager
  L5_1 = L4_1
  L4_1 = L4_1.AsyncOperateStreamLevelsByMapSceneName
  L6_1 = MAP_SCENE_NAME
  L7_1 = true
  L8_1 = nil
  L9_1 = L3_1
  L10_1 = false
  L11_1 = SCENE_LOAD_TIMEOUT
  L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1)
end

-- Original source =?, lines 341-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ShouldUnloadRange]
RangeLogic.ShouldUnloadRange = function()
  local L0_1, L1_1
  L0_1 = IsLogicLowMemoryDevice
  L0_1 = L0_1()
  L1_1 = IsLogicLowMemoryDevice
  return L1_1()
end

-- Original source =?, lines 346-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:UnloadRangeLvls]
RangeLogic.UnloadRangeLvls = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = _ENV
  L1_1 = "UnloadRangeLvls"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.DestroyAllRangeTargets
  L0_1()
  _UPVALUE2_.loadState = 0

  function L0_1(A0_2, A1_2)
    local L2_2, L3_2
    L2_2 = _ENV
    L3_2 = "UnloadRangeLvls fAllFinishCallback"
    L2_2(L3_2)
  end

  L1_1 = _UPVALUE3_.Facade
  L1_1 = L1_1.LevelLoadManager
  L2_1 = L1_1
  L1_1 = L1_1.AsyncOperateStreamLevelsByMapSceneName
  L3_1 = _UPVALUE2_.MAP_SCENE_NAME
  L4_1 = false
  L5_1 = nil
  L6_1 = L0_1
  L7_1 = false
  L8_1 = _UPVALUE2_.SCENE_LOAD_TIMEOUT
  L1_1(L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L1_1 = _UPVALUE4_.GetPlayerController
  L2_1 = _UPVALUE3_.GetWorld
  L2_1 = L2_1()
  L3_1 = 0
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = _UPVALUE3_.isvalid
  L3_1 = L1_1
  L2_1 = L2_1(L3_1)
  if L2_1 then
    L2_1 = L1_1.CurrentHUDMode
    L3_1 = _UPVALUE5_.Range
    if L2_1 == L3_1 then
      L3_1 = L1_1
      L2_1 = L1_1.SetSafeHouseHUDMode
      L4_1 = _UPVALUE5_.None
      L5_1 = true
      L2_1(L3_1, L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 366-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:CheckCanEnterRange]
RangeLogic.CheckCanEnterRange = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Server
  L1_1 = L1_1.MatchServer
  L2_1 = L1_1
  L1_1 = L1_1.GetIsReadytoGo
  L1_1, L2_1 = L1_1(L2_1)
  if L1_1 then
    if A0_1 then
      if L2_1 == 1 then
        L3_1 = Module
        L3_1 = L3_1.CommonTips
        L4_1 = L3_1
        L3_1 = L3_1.ShowSimpleTip
        L5_1 = _UPVALUE1_.Loc
        L5_1 = L5_1.CannotEnterRange_InMatching
        L3_1(L4_1, L5_1)
      elseif L2_1 == 2 then
        L3_1 = Module
        L3_1 = L3_1.CommonTips
        L4_1 = L3_1
        L3_1 = L3_1.ShowSimpleTip
        L5_1 = _UPVALUE1_.Loc
        L5_1 = L5_1.CannotEnterRange_InReadying
        L3_1(L4_1, L5_1)
      end
    end
    L3_1 = false
    return L3_1
  end
  L3_1 = true
  return L3_1
end

-- Original source =?, lines 381-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ResetRangeState]
RangeLogic.ResetRangeState = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = _ENV
  L1_1 = "ResetRangeState"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.actionBackHandle
  if L0_1 then
    L0_1 = _UPVALUE2_.Facade
    L0_1 = L0_1.UIManager
    L1_1 = L0_1
    L0_1 = L0_1.GetInputMonitor
    L0_1 = L0_1(L1_1)
    L2_1 = L0_1
    L1_1 = L0_1.RemoveDisplayActoinBingingForHandle
    L3_1 = _UPVALUE1_.actionBackHandle
    L1_1(L2_1, L3_1)
    _UPVALUE1_.actionBackHandle = nil
  end
  _UPVALUE1_.loadState = 0
  _UPVALUE1_.weaponDirty = false
  _UPVALUE1_.bFromStackUI = false
  _UPVALUE1_.bFromStackUIIndex = -1
  _UPVALUE1_.FromSafeHouseLoc = nil
  L0_1 = {}
  _UPVALUE1_.enterContext = L0_1
  L0_1 = _UPVALUE2_.Server
  L0_1 = L0_1.IrisSafeHouseServer
  L1_1 = L0_1
  L0_1 = L0_1.ResetRangeData
  L2_1 = true
  L0_1(L1_1, L2_1)
end

-- Original source =?, lines 399-529.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:EnterRange]
RangeLogic.EnterRange = function(A0_1, A1_1, A2_1)
  local L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L3_1 = _ENV
  L4_1 = "EnterRange"
  L5_1 = A0_1
  L3_1(L4_1, L5_1)
  L3_1 = {}
  L3_1.weaponProp = A1_1
  L3_1.selectHeroId = A2_1
  L3_1.currentMPBagID = -1
  L4_1 = _UPVALUE1_.Server
  L4_1 = L4_1.IrisSafeHouseServer
  L4_1 = L4_1.bIsInRange
  if L4_1 then
    L4_1 = _UPVALUE2_
    L5_1 = "RangeLogic.EnterRange already in range."
    L4_1(L5_1)
    return
  end
  L4_1 = _UPVALUE3_.CheckRangePakDownload
  L4_1 = L4_1()
  if not L4_1 then
    L4_1 = _ENV
    L5_1 = "EnterRange range pak not download, don't enter."
    L4_1(L5_1)
    return
  end
  L4_1 = _UPVALUE3_.CheckCanEnterRange
  L5_1 = true
  L4_1 = L4_1(L5_1)
  if not L4_1 then
    L4_1 = _ENV
    L5_1 = "EnterRange not allowed, don't enter."
    L4_1(L5_1)
    return
  end
  L4_1 = _UPVALUE3_.CheckRangeLevelLoaded
  L4_1 = L4_1()
  if not L4_1 then
    L4_1 = _UPVALUE3_.loadState
    if L4_1 == 2 then
      L4_1 = _ENV
      L5_1 = "EnterRange reset loadState = 0 while levels not loaded"
      L4_1(L5_1)
      _UPVALUE3_.loadState = 0
    end
  end
  L4_1 = _UPVALUE3_.CheckRangeLevelConfig
  L4_1 = L4_1()
  if not L4_1 then
    L4_1 = _ENV
    L5_1 = "EnterRange range level config not correct(not streaming level), should rescan."
    L4_1(L5_1)
    L4_1 = _UPVALUE1_.GetWorld
    L4_1 = L4_1()
    L4_1 = L4_1.WorldComposition
    if L4_1 then
      L6_1 = L4_1
      L5_1 = L4_1.Reinitialize
      L5_1(L6_1)
    end
  end
  L4_1 = _UPVALUE1_.Module
  L4_1 = L4_1.IrisSafeHouse
  L5_1 = L4_1
  L4_1 = L4_1.PreloadWeaponBlueprints
  L6_1 = "Range"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE3_.loadState
  L5_1 = _UPVALUE3_.loadState
  if L5_1 == 0 then
    L5_1 = _UPVALUE3_.LoadRangeLvls
    L6_1 = A0_1
    L7_1 = A1_1
    L8_1 = A2_1
    L5_1(L6_1, L7_1, L8_1)
  end
  L5_1 = _UPVALUE4_.AddUseCharacterBusiness
  L6_1 = _UPVALUE4_.SafeHouseBusiness
  L6_1 = L6_1.Range
  L5_1(L6_1)
  L5_1 = _UPVALUE5_.GetPlayerController
  L6_1 = _UPVALUE1_.GetWorld
  L6_1 = L6_1()
  L7_1 = 0
  L5_1 = L5_1(L6_1, L7_1)
  if L5_1 then
    L6_1 = L5_1.bHasSpawnCharacter
    if not L6_1 then
      L7_1 = L5_1
      L6_1 = L5_1.SpawnDefaultCharacter
      L6_1(L7_1)
    end
  end
  if L4_1 == 0 or L4_1 == 1 then
    return
  end
  L6_1 = _UPVALUE1_.Facade
  L6_1 = L6_1.GameFlowManager
  L7_1 = L6_1
  L6_1 = L6_1.GetCurrentGameFlow
  L6_1 = L6_1(L7_1)
  L7_1 = _UPVALUE1_.Facade
  L7_1 = L7_1.GameFlowManager
  L8_1 = L7_1
  L7_1 = L7_1.CheckMainFlowSOL
  L9_1 = L6_1
  L7_1 = L7_1(L8_1, L9_1)
  if L7_1 then
    L7_1 = _UPVALUE1_.Server
    L7_1 = L7_1.IrisSafeHouseServer
    L7_1.bRangeSOLMode = true
  else
    L7_1 = _UPVALUE1_.EGameFlowStageType
    L7_1 = L7_1.Lobby
    if L6_1 == L7_1 then
      L7_1 = _UPVALUE1_.Server
      L7_1 = L7_1.IrisSafeHouseServer
      L7_1.bRangeSOLMode = false
    else
      L7_1 = _UPVALUE6_
      L8_1 = _UPVALUE1_.string
      L8_1 = L8_1.format
      L9_1 = "RangeLogic.EnterRange Invalid game flow=%d, please check!!!"
      L10_1 = L6_1
      L8_1, L9_1, L10_1 = L8_1(L9_1, L10_1)
      L7_1(L8_1, L9_1, L10_1)
    end
  end
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.IrisSafeHouseServer
  L7_1.bIsInRange = true
  L7_1 = _UPVALUE3_._InitRangeHUD
  L7_1()
  L7_1 = _UPVALUE1_.Server
  L7_1 = L7_1.IrisSafeHouseServer
  L7_1 = L7_1.bRangeSOLMode
  if L7_1 then
    L7_1 = _UPVALUE3_.EnterRange_SOLConfig
    L7_1()
  else
    L7_1 = _UPVALUE3_.EnterRange_MPConfig
    L7_1()
    L7_1 = _UPVALUE1_.Server
    L7_1 = L7_1.ArmedForceServer
    L8_1 = L7_1
    L7_1 = L7_1.GetBagIDFromUIContext
    L7_1, L8_1 = L7_1(L8_1)
    L3_1.currentMPBagID = L7_1
  end
  L7_1 = _UPVALUE7_.ResetData
  L7_1()
  _UPVALUE3_.bFromStackUI = A0_1
  if A0_1 then
    L7_1 = _ENV
    L8_1 = "SaveBlackBoxWithTransition"
    L7_1(L8_1)
    L7_1 = _UPVALUE1_.Facade
    L7_1 = L7_1.UIManager
    L8_1 = L7_1
    L7_1 = L7_1.SaveBlackBoxWithTransition
    L7_1(L8_1)
  end
  L7_1 = _UPVALUE1_.Facade
  L7_1 = L7_1.GameFlowManager
  L8_1 = L7_1
  L7_1 = L7_1.EnterSubStage
  L9_1 = _UPVALUE1_.ESubStage
  L9_1 = L9_1.Range
  L7_1(L8_1, L9_1)
  L7_1 = _UPVALUE3_.AddEvents
  L7_1()
  L7_1 = _UPVALUE8_.InitShowDamage
  L7_1()
  L7_1 = _UPVALUE1_.Facade
  L7_1 = L7_1.UIManager
  L8_1 = L7_1
  L7_1 = L7_1.SetStackBottomKeepMode
  L9_1 = false
  L10_1 = "Range"
  L7_1(L8_1, L9_1, L10_1)
  L7_1 = _UPVALUE3_._SetBGM
  L8_1 = true
  L7_1(L8_1)
  L7_1 = _UPVALUE8_.InitRangeTargets
  L7_1()
  L7_1 = _UPVALUE3_.Teleport
  L8_1 = true
  L7_1(L8_1)
  L7_1 = _UPVALUE9_.InitPlayer
  L8_1 = L3_1
  L7_1(L8_1)
  L7_1 = _UPVALUE10_
  L8_1 = L7_1
  L7_1 = L7_1.Get
  L7_1 = L7_1(L8_1)
  L8_1 = L7_1
  L7_1 = L7_1.GetGPCharacter
  L7_1 = L7_1(L8_1)
  L9_1 = L7_1
  L8_1 = L7_1.SafeHouseEnterRange
  L10_1 = true
  L8_1(L9_1, L10_1)
  L8_1 = _UPVALUE3_.ProcessCommercializationAsset
  L9_1 = true
  L8_1(L9_1)
  _UPVALUE3_.enterContext = L3_1
  L8_1 = _UPVALUE11_.evtEnterRange
  L9_1 = L8_1
  L8_1 = L8_1.Invoke
  L10_1 = true
  L8_1(L9_1, L10_1)
  L9_1 = L5_1
  L8_1 = L5_1.SetIsIn3DScene
  L10_1 = true
  L8_1(L9_1, L10_1)
end

-- Original source =?, lines 531-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:InitRangeSceneConfig]
RangeLogic.InitRangeSceneConfig = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = nil
  L1_1 = GetAllActorsOfClass
  L2_1 = _UPVALUE1_.GetWorld
  L2_1 = L2_1()
  L3_1 = _UPVALUE2_
  L4_1 = L0_1
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L0_1 = L1_1
  L1_1 = _UPVALUE1_.ensure
  L2_1 = #L0_1
  L2_1 = L2_1 == 1
  L1_1(L2_1)
  L1_1 = _UPVALUE1_.Server
  L1_1 = L1_1.IrisSafeHouseServer
  L2_1 = L0_1[1]
  L1_1.rangeDataCfg = L2_1
end

-- Original source =?, lines 538-550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:EnterRange_SOLConfig]
RangeLogic.EnterRange_SOLConfig = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.GetGameState
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.GamePlayMode_SOL
  L0_1.DFMGamePlayerMode = L1_1
  L2_1 = L0_1
  L1_1 = L0_1.UpdateClientGameModeConfig
  L3_1 = _UPVALUE1_.GamePlayMode_SOL
  L4_1 = "EnterExitRange"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE2_.GetGameMode
  L2_1 = _UPVALUE3_.GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = _UPVALUE4_.ItemAmmo
  L1_1.WeaponAmmoLogic = L2_1
  L2_1 = _UPVALUE5_.SetRangeDamageMode
  L3_1 = _UPVALUE3_.GetWorld
  L3_1 = L3_1()
  L4_1 = true
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE3_.Module
  L2_1 = L2_1.HUD
  L3_1 = L2_1
  L2_1 = L2_1.UpdateBaseLayout
  L4_1 = _UPVALUE3_.MatchGameRule
  L4_1 = L4_1.SOLGameRule
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 552-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:EnterRange_MPConfig]
RangeLogic.EnterRange_MPConfig = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.GetGameState
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.GamePlayMode_Conquest
  L0_1.DFMGamePlayerMode = L1_1
  L2_1 = L0_1
  L1_1 = L0_1.UpdateClientGameModeConfig
  L3_1 = _UPVALUE1_.GamePlayMode_Conquest
  L4_1 = "EnterExitRange"
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE2_.GetGameMode
  L2_1 = _UPVALUE3_.GetWorld
  L2_1, L3_1, L4_1 = L2_1()
  L1_1 = L1_1(L2_1, L3_1, L4_1)
  L2_1 = _UPVALUE4_.CommonAmmo
  L1_1.WeaponAmmoLogic = L2_1
  L2_1 = _UPVALUE5_.SetRangeDamageMode
  L3_1 = _UPVALUE3_.GetWorld
  L3_1 = L3_1()
  L4_1 = false
  L2_1(L3_1, L4_1)
  L2_1 = _UPVALUE3_.Module
  L2_1 = L2_1.HUD
  L3_1 = L2_1
  L2_1 = L2_1.UpdateBaseLayout
  L4_1 = _UPVALUE3_.MatchGameRule
  L4_1 = L4_1.TDMODGameRule
  L2_1(L3_1, L4_1)
end

-- Original source =?, lines 566-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:LeaveRange_Config]
RangeLogic.LeaveRange_Config = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = _ENV
  L1_1 = L0_1
  L0_1 = L0_1.Get
  L0_1 = L0_1(L1_1)
  L1_1 = L0_1
  L0_1 = L0_1.GetGameState
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.GamePlayMode_SafeHouse
  L0_1.DFMGamePlayerMode = L1_1
  L2_1 = L0_1
  L1_1 = L0_1.UpdateClientGameModeConfig
  L3_1 = _UPVALUE1_.GamePlayMode_SafeHouse
  L4_1 = "EnterExitRange"
  L1_1(L2_1, L3_1, L4_1)
end

-- Original source =?, lines 573-580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:CheckRangeHUDShouldReset]
RangeLogic.CheckRangeHUDShouldReset = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = GetPlayerController
  L1_1 = _UPVALUE1_.GetWorld
  L1_1 = L1_1()
  L2_1 = 0
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = L0_1.CurrentHUDMode
  L2_1 = _UPVALUE2_.Range
  if L1_1 == L2_1 then
    L1_1 = _UPVALUE3_
    L2_1 = "CheckRangeHUDShouldReset force set hud to none."
    L1_1(L2_1)
    L2_1 = L0_1
    L1_1 = L0_1.SetSafeHouseHUDMode
    L3_1 = _UPVALUE2_.None
    L4_1 = true
    L1_1(L2_1, L3_1, L4_1)
  end
end

-- Original source =?, lines 582-589.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:CheckLeaveRange]
RangeLogic.CheckLeaveRange = function(A0_1)
  local L1_1, L2_1
  L1_1 = Server
  L1_1 = L1_1.IrisSafeHouseServer
  L1_1 = L1_1.bIsInRange
  if L1_1 then
    L1_1 = _UPVALUE1_.LeaveRange
    L2_1 = A0_1
    L1_1(L2_1)
    L1_1 = true
    return L1_1
  end
  L1_1 = false
  return L1_1
end

-- Original source =?, lines 591-721.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:LeaveRange]
RangeLogic.LeaveRange = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = setdefault
  L2_1 = A0_1
  L3_1 = true
  L1_1 = L1_1(L2_1, L3_1)
  A0_1 = L1_1
  L1_1 = _UPVALUE1_
  L2_1 = "LeaveRange"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = Server
  L1_1 = L1_1.IrisSafeHouseServer
  L1_1 = L1_1.bIsInRange
  if not L1_1 then
    L1_1 = _UPVALUE2_
    L2_1 = "RangeLogic.EnterRange not in range."
    L1_1(L2_1)
    return
  end
  L1_1 = Server
  L1_1 = L1_1.IrisSafeHouseServer
  L1_1.bIsInRange = false
  L1_1 = _UPVALUE3_.bFromStackUI
  if L1_1 then
    L1_1 = A0_1
  end
  if L1_1 then
    L2_1 = _UPVALUE3_.ProcessSavePropInfoByGunsmithEnter
    L2_1()
  end
  L2_1 = _UPVALUE4_
  L3_1 = L2_1
  L2_1 = L2_1.Get
  L2_1 = L2_1(L3_1)
  L3_1 = L2_1
  L2_1 = L2_1.GetGPCharacter
  L2_1 = L2_1(L3_1)
  L3_1 = _UPVALUE5_.GetPlayerController
  L4_1 = GetWorld
  L4_1 = L4_1()
  L5_1 = 0
  L3_1 = L3_1(L4_1, L5_1)
  L4_1 = _UPVALUE3_.LeaveRange_Config
  L4_1()
  L4_1 = Facade
  L4_1 = L4_1.GameFlowManager
  L5_1 = L4_1
  L4_1 = L4_1.GetCurrentSubStage
  L4_1 = L4_1(L5_1)
  L5_1 = ESubStage
  L5_1 = L5_1.Range
  if L4_1 == L5_1 then
    L4_1 = Facade
    L4_1 = L4_1.GameFlowManager
    L5_1 = L4_1
    L4_1 = L4_1.EnterSubStage
    L6_1 = ESubStage
    L6_1 = L6_1.None
    L4_1(L5_1, L6_1)
  end
  L4_1 = _UPVALUE3_.bFromStackUI
  if not L4_1 then
    L4_1 = Server
    L4_1 = L4_1.IrisSafeHouseServer
    L4_1 = L4_1.bRangeSOLMode
    if L4_1 then
      L4_1 = Facade
      L4_1 = L4_1.GameFlowManager
      L5_1 = L4_1
      L4_1 = L4_1.EnterSubStage
      L6_1 = ESubStage
      L6_1 = L6_1.SafeHouse3D
      L4_1(L5_1, L6_1)
    end
  end
  L4_1 = _UPVALUE3_.RemoveEvents
  L4_1()
  L4_1 = Module
  L4_1 = L4_1.IrisSafeHouse
  L5_1 = L4_1
  L4_1 = L4_1.ReleaseWeaponBlueprints
  L6_1 = "Range"
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE6_.SetShowDamage
  L5_1 = false
  L6_1 = false
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE7_.SetUnlimitedAmmo
  L5_1 = true
  L4_1(L5_1)
  L5_1 = L2_1
  L4_1 = L2_1.SafeHouseEnterRange
  L6_1 = false
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE3_.bFromStackUI
  if L4_1 then
    L4_1 = Facade
    L4_1 = L4_1.UIManager
    L5_1 = L4_1
    L4_1 = L4_1.SetStackBottomKeepMode
    L6_1 = true
    L7_1 = "Range"
    L4_1(L5_1, L6_1, L7_1)
  end
  L4_1 = _UPVALUE3_._SetBGM
  L5_1 = false
  L4_1(L5_1)
  if A0_1 then
    L4_1 = _UPVALUE3_.bFromStackUI
    if L4_1 then
      L4_1 = false
      L5_1 = REGION_OVERSEAS
      if L5_1 then
        L5_1 = IsHD
        L5_1 = L5_1()
        if not L5_1 then
          L5_1 = pcall
          L6_1 = require
          L7_1 = "DFM.Business.Module.LoginModule.Logic.DirectLoginLogic_OS"
          L5_1, L6_1 = L5_1(L6_1, L7_1)
          if L5_1 and L6_1 then
            L7_1 = L6_1.IsV2
            if L7_1 then
              L7_1 = L6_1.IsV2
              L7_1 = L7_1()
              if L7_1 then
                L4_1 = true
              end
            end
          end
        end
      end
      L6_1 = L3_1
      L5_1 = L3_1.SetSafeHouseHUDMode
      L7_1 = _UPVALUE8_.None
      L8_1 = L4_1
      L5_1(L6_1, L7_1, L8_1)
      L6_1 = L3_1
      L5_1 = L3_1.SetIsIn3DScene
      L7_1 = false
      L5_1(L6_1, L7_1)
    else
      L5_1 = L3_1
      L4_1 = L3_1.SetIsIn3DScene
      L6_1 = true
      L4_1(L5_1, L6_1)
    end
    L4_1 = _UPVALUE3_.Teleport
    L5_1 = false
    L4_1(L5_1)
    L4_1 = _UPVALUE3_.enterContext
    L4_1 = L4_1.weaponProp
    L5_1 = _UPVALUE3_.bFromStackUI
    if L5_1 then
      L5_1 = Timer
      L5_1 = L5_1.DelayCall
      L6_1 = 0
      L7_1 = _UPVALUE7_.Reset3DSafehousePlayer
      L5_1(L6_1, L7_1)
    else
      L5_1 = _UPVALUE7_.Reset3DSafehousePlayer
      L5_1()
    end
  else
    L3_1.bKeepLastHUD = false
    L5_1 = L3_1
    L4_1 = L3_1.SetSafeHouseHUDMode
    L6_1 = _UPVALUE8_.None
    L7_1 = false
    L4_1(L5_1, L6_1, L7_1)
    L5_1 = L3_1
    L4_1 = L3_1.SetIsIn3DScene
    L6_1 = false
    L4_1(L5_1, L6_1)
  end
  L4_1 = _UPVALUE3_.ShouldUnloadAsset
  L4_1 = L4_1()
  if L4_1 then
    L4_1 = _UPVALUE3_.ProcessCommercializationAsset
    L5_1 = false
    L4_1(L5_1)
  end
  L4_1 = Server
  L4_1 = L4_1.IrisSafeHouseServer
  L5_1 = L4_1
  L4_1 = L4_1.ResetRangeData
  L6_1 = false
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE9_.evtEnterRange
  L5_1 = L4_1
  L4_1 = L4_1.Invoke
  L6_1 = false
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE3_.bFromStackUI
  if L4_1 then
    L4_1 = _UPVALUE1_
    L5_1 = "RecoverBlackBoxWithTransition"
    L4_1(L5_1)
    
    function L4_1()
      local L0_2, L1_2
      L0_2 = _UPVALUE0_.RecoverBlackBoxWithTransitionLoadFinish
      L0_2()
    end
    
    if not L1_1 then
      L4_1 = nil
    end
    L5_1 = Facade
    L5_1 = L5_1.UIManager
    L6_1 = L5_1
    L5_1 = L5_1.RecoverBlackBoxWithTransition
    L7_1 = nil
    L8_1 = L4_1
    L5_1(L6_1, L7_1, L8_1)
  end
  L4_1 = _UPVALUE3_.ShouldUnloadRange
  L4_1 = L4_1()
  if L4_1 then
    L4_1 = _UPVALUE3_.UnloadRangeLvls
    L4_1()
  end
  L4_1 = _UPVALUE10_.RemoveUseCharacterBusiness
  L5_1 = _UPVALUE10_.SafeHouseBusiness
  L5_1 = L5_1.Range
  L4_1(L5_1)
  L4_1 = _UPVALUE11_.CleanupOnWorldLogicExit
  L4_1()
end

-- Original source =?, lines 723-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ShouldUnloadAsset]
RangeLogic.ShouldUnloadAsset = function()
  local L0_1, L1_1
  L0_1 = IsLogicLowMemoryDevice
  return L0_1()
end

-- Original source =?, lines 727-741.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ProcessCommercializationAsset]
RangeLogic.ProcessCommercializationAsset = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1
  L1_1 = _ENV
  L2_1 = "RangeLogic.ProcessCommercializationAsset"
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
  L1_1 = _UPVALUE1_.import
  L2_1 = "CommercializationSubsystem"
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.Get
  L3_1 = _UPVALUE1_.GetWorld
  L3_1, L4_1 = L3_1()
  L2_1 = L2_1(L3_1, L4_1)
  if L2_1 then
    if A0_1 then
      L3_1 = _UPVALUE2_
      L4_1 = "CommercializationSubsystem LoadAssets"
      L3_1(L4_1)
      L4_1 = L2_1
      L3_1 = L2_1.LoadAssets
      L3_1(L4_1)
    else
      L3_1 = _UPVALUE2_
      L4_1 = "CommercializationSubsystem UnloadAssets"
      L3_1(L4_1)
      L4_1 = L2_1
      L3_1 = L2_1.UnloadAssets
      L3_1(L4_1)
    end
  end
end

-- Original source =?, lines 744-746.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:RecoverBlackBoxWithTransitionLoadFinish]
RangeLogic.RecoverBlackBoxWithTransitionLoadFinish = function()
  local L0_1, L1_1
  L0_1 = ProcessRecoverBlackBoxWithTransitionLoadFinishByGunsmithEnter
  L0_1()
end

-- Original source =?, lines 748-758.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ProcessSavePropInfoByGunsmithEnter]
RangeLogic.ProcessSavePropInfoByGunsmithEnter = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L0_1 = IsGunsmithEnter
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L1_1 = enterContext
  L1_1 = L1_1.weaponProp
  L2_1 = GetCurrentPlayerWeaponPropinfo
  L2_1 = L2_1()
  L3_1 = _UPVALUE1_.GetRangeSlotGroup
  L3_1 = L3_1()
  L4_1 = _UPVALUE2_.Module
  L4_1 = L4_1.Gunsmith
  L5_1 = L4_1
  L4_1 = L4_1.ProcessSavePropinfoFromRange
  L6_1 = L1_1
  L7_1 = L2_1
  L8_1 = L3_1
  L4_1(L5_1, L6_1, L7_1, L8_1)
end

-- Original source =?, lines 760-766.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ProcessRecoverBlackBoxWithTransitionLoadFinishByGunsmithEnter]
RangeLogic.ProcessRecoverBlackBoxWithTransitionLoadFinishByGunsmithEnter = function()
  local L0_1, L1_1, L2_1
  L0_1 = IsGunsmithEnter
  L0_1 = L0_1()
  if not L0_1 then
    return
  end
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.Gunsmith
  L2_1 = L1_1
  L1_1 = L1_1.ResetRangetoGunsmith
  L1_1(L2_1)
end

-- Original source =?, lines 768-770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:IsGunsmithEnter]
RangeLogic.IsGunsmithEnter = function()
  local L0_1, L1_1
  L0_1 = isvalid
  L1_1 = _UPVALUE1_.enterContext
  L0_1 = L0_1(L1_1)
  if L0_1 then
    L0_1 = isvalid
    L1_1 = _UPVALUE1_.enterContext
    L1_1 = L1_1.weaponProp
    L0_1 = L0_1(L1_1)
  end
  return L0_1
end

-- Original source =?, lines 780-787.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:GetCurrentPlayerWeaponPropinfo]
RangeLogic.GetCurrentPlayerWeaponPropinfo = function()
  local L0_1, L1_1, L2_1, L3_1
  L0_1 = GetCurrentPlayerWeaponItem
  L1_1 = true
  L0_1 = L0_1(L1_1)
  L1_1 = _UPVALUE1_.isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L1_1 = L0_1.GetRawPropInfo
  end
  if not L1_1 then
    L2_1 = nil
    return L2_1
  end
  L3_1 = L0_1
  L2_1 = L0_1.GetRawPropInfo
  return L2_1(L3_1)
end

-- Original source =?, lines 791-829.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:Teleport]
RangeLogic.Teleport = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
  L1_1 = _ENV
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.GetGPCharacter
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.GetPlayerController
  L3_1 = _UPVALUE2_.GetWorld
  L3_1 = L3_1()
  L4_1 = 0
  L2_1 = L2_1(L3_1, L4_1)
  if A0_1 then
    L4_1 = L1_1
    L3_1 = L1_1.K2_GetActorLocation
    L3_1 = L3_1(L4_1)
    L4_1 = _UPVALUE1_.RebaseLocalOriginOntoZero
    L5_1 = L2_1
    L6_1 = L3_1
    L4_1 = L4_1(L5_1, L6_1)
    L3_1 = L4_1
    _UPVALUE3_.FromSafeHouseLoc = L3_1
    L4_1 = _UPVALUE4_
    L5_1 = "RangeLogic.Teleport record current location before enter"
    L6_1 = L3_1.X
    L7_1 = L3_1.Y
    L8_1 = L3_1.Z
    L4_1(L5_1, L6_1, L7_1, L8_1)
  end
  if A0_1 then
    L3_1 = "SafeHouseRangePS"
    if L3_1 then
      goto lbl_33
    end
  end
  L3_1 = "SafeHousePS0"
  ::lbl_33::
  L4_1 = nil
  L5_1 = _UPVALUE1_.GetAllActorsWithTag
  L6_1 = L2_1
  L7_1 = L3_1
  L8_1 = L4_1
  L5_1 = L5_1(L6_1, L7_1, L8_1)
  L4_1 = L5_1
  L6_1 = L4_1
  L5_1 = L4_1.Num
  L5_1 = L5_1(L6_1)
  if L5_1 == 1 then
    L6_1 = L4_1
    L5_1 = L4_1.Get
    L7_1 = 0
    L5_1 = L5_1(L6_1, L7_1)
    L7_1 = L5_1
    L6_1 = L5_1.K2_GetActorLocation
    L6_1 = L6_1(L7_1)
    L8_1 = L5_1
    L7_1 = L5_1.K2_GetActorRotation
    L7_1 = L7_1(L8_1)
    L8_1 = _UPVALUE1_.RebaseLocalOriginOntoZero
    L9_1 = L2_1
    L10_1 = L6_1
    L8_1 = L8_1(L9_1, L10_1)
    L6_1 = L8_1
    if A0_1 then
    else
      L8_1 = _UPVALUE3_.FromSafeHouseLoc
      if L8_1 then
        L6_1 = _UPVALUE3_.FromSafeHouseLoc
      else
        L8_1 = _UPVALUE2_.Module
        L8_1 = L8_1.IrisSafeHouse
        L9_1 = L8_1
        L8_1 = L8_1.Get3DSafeHouseDefaultLoc
        L8_1 = L8_1(L9_1)
        L6_1 = L8_1
      end
    end
    L9_1 = L2_1
    L8_1 = L2_1.ExecTeleport
    L10_1 = L6_1
    L8_1(L9_1, L10_1)
    L9_1 = L1_1
    L8_1 = L1_1.K2_SetActorRotation
    L10_1 = L7_1
    L11_1 = false
    L8_1(L9_1, L10_1, L11_1)
  end
end

-- Original source =?, lines 831-833.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnProcessRangeManageWeapon]
RangeLogic.OnProcessRangeManageWeapon = function()
  local L0_1, L1_1
  L0_1 = ShowRangeEquipProcess
  L0_1()
end

-- Original source =?, lines 835-845.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnStackUIChanged]
RangeLogic.OnStackUIChanged = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = Facade
  L0_1 = L0_1.UIManager
  L1_1 = L0_1
  L0_1 = L0_1.GetCurrentStackUI
  L0_1 = L0_1(L1_1)
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetStackUICount
  L1_1 = L1_1(L2_1)
  if L1_1 == 0 then
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.EnterSubStage
    L4_1 = ESubStage
    L4_1 = L4_1.Range
    L2_1(L3_1, L4_1)
  else
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.GetCurrentSubStage
    L2_1 = L2_1(L3_1)
    L3_1 = ESubStage
    L3_1 = L3_1.Range
    if L2_1 == L3_1 then
      L2_1 = Facade
      L2_1 = L2_1.GameFlowManager
      L3_1 = L2_1
      L2_1 = L2_1.LeaveSubStage
      L2_1(L3_1)
    end
  end
end

-- Original source =?, lines 847-851.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:OnSOLUsedHeroIdChanged]
RangeLogic.OnSOLUsedHeroIdChanged = function()
  local L0_1, L1_1, L2_1
  L0_1 = tonumber
  L1_1 = Server
  L1_1 = L1_1.HeroServer
  L2_1 = L1_1
  L1_1 = L1_1.GetCurUsedHeroId
  L1_1, L2_1 = L1_1(L2_1)
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_
  L2_1 = L1_1
  L1_1 = L1_1.Get
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1
  L1_1 = L1_1.GetPlayerState
  L1_1 = L1_1(L2_1)
  L1_1.HeroID = L0_1
end

-- Original source =?, lines 853-864.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:EnterRangeLane]
RangeLogic.EnterRangeLane = function(A0_1)
  local L1_1
end

-- Original source =?, lines 866-874.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:ShouldShowGunsmithEntrance]
RangeLogic.ShouldShowGunsmithEntrance = function()
  local L0_1, L1_1
  L0_1 = GetCurrentPlayerWeaponItem
  L1_1 = true
  L0_1 = L0_1(L1_1)
  if not L0_1 then
    L1_1 = false
    return L1_1
  end
  L1_1 = true
  return L1_1
end

-- Original source =?, lines 876-899.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:EnterGunsmith]
RangeLogic.EnterGunsmith = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = nil
  if A0_1 then
    L2_1 = Server
    L2_1 = L2_1.InventoryServer
    L3_1 = L2_1
    L2_1 = L2_1.GetSlot
    L4_1 = A0_1
    L5_1 = _UPVALUE1_.GetRangeSlotGroup
    L5_1, L6_1 = L5_1()
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
    L4_1 = L2_1
    L3_1 = L2_1.GetEquipItem
    L3_1 = L3_1(L4_1)
    L1_1 = L3_1
  else
    L2_1 = _UPVALUE1_.GetCurrentPlayerWeaponItem
    L3_1 = true
    L2_1 = L2_1(L3_1)
    L1_1 = L2_1
    A0_1 = L1_1 or A0_1
    if L1_1 then
      L2_1 = L1_1.InSlot
      A0_1 = L2_1.SlotType
    end
  end
  if L1_1 then
    L2_1 = L1_1.itemSubType
    L3_1 = ItemConfig
    L3_1 = L3_1.EWeaponItemType
    L3_1 = L3_1.Melee
    if L2_1 == L3_1 then
      return
    end
    L2_1 = require
    L3_1 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam"
    L2_1 = L2_1(L3_1)
    L3_1 = L2_1.SetFromItemBase
    L4_1 = L1_1
    L5_1 = _UPVALUE1_.GetRangeSlotGroup
    L5_1, L6_1 = L5_1()
    L3_1 = L3_1(L4_1, L5_1, L6_1)
    L5_1 = L3_1
    L4_1 = L3_1.SetFocusGUIDByItembase
    L6_1 = L1_1
    L4_1(L5_1, L6_1)
    L5_1 = L3_1
    L4_1 = L3_1.SetSlotType
    L6_1 = A0_1
    L4_1(L5_1, L6_1)
    L4_1 = Module
    L4_1 = L4_1.Gunsmith
    L5_1 = L4_1
    L4_1 = L4_1.OpenGunsmithMainUI
    L6_1 = L3_1
    L4_1(L5_1, L6_1)
  end
end

-- Original source =?, lines 901-909.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:EnterGunsmithWeaponSelection]
RangeLogic.EnterGunsmithWeaponSelection = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1
  L1_1 = Server
  L1_1 = L1_1.IrisSafeHouseServer
  L1_1 = L1_1.bRangeSOLMode
  if L1_1 then
    L1_1 = require
    L2_1 = "DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam"
    L1_1 = L1_1(L2_1)
    L2_1 = L1_1.DefaultRange
    L3_1 = _UPVALUE1_.GetRangeSlotGroup
    L3_1 = L3_1()
    L4_1 = A0_1
    L2_1 = L2_1(L3_1, L4_1)
    L3_1 = Module
    L3_1 = L3_1.Gunsmith
    L4_1 = L3_1
    L3_1 = L3_1.OpenInspectorMainUI
    L5_1 = L2_1
    L3_1(L4_1, L5_1)
  else
  end
end

-- Original source =?, lines 914-935.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_InitRangeHUD]
RangeLogic.InitRangeHUD = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1
  L0_1 = GetPlayerController
  L1_1 = _UPVALUE1_.GetWorld
  L1_1 = L1_1()
  L2_1 = 0
  L0_1 = L0_1(L1_1, L2_1)
  L2_1 = L0_1
  L1_1 = L0_1.SetSafeHouseHUDMode
  L3_1 = _UPVALUE2_.Range
  L4_1 = false
  L1_1(L2_1, L3_1, L4_1)
  L1_1 = _UPVALUE1_.Module
  L1_1 = L1_1.IrisSafeHouse
  L1_1 = L1_1.Field
  L2_1 = L1_1
  L1_1 = L1_1.ClearAllOperators
  L1_1(L2_1)
end

-- Original source =?, lines 937-960.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:PostOnGameHudStateChanged]
RangeLogic.PostOnGameHudStateChanged = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L0_1 = _ENV
  L1_1 = "PostOnGameHudStateChanged"
  L0_1(L1_1)
  L0_1 = _UPVALUE1_.GetHUD
  L1_1 = _UPVALUE2_.GetWorld
  L1_1 = L1_1()
  L2_1 = 0
  L0_1 = L0_1(L1_1, L2_1)
  L2_1 = L0_1
  L1_1 = L0_1.GetPanel
  L3_1 = "LocalPlayerInfo"
  L1_1 = L1_1(L2_1, L3_1)
  L2_1 = #L1_1
  L2_1 = 0 < L2_1 and L2_1
  if L2_1 then
    L3_1 = _ENV
    L4_1 = "_SetHUDState set localPlayerInfoHud.bShowTalkingCanvas = false"
    L3_1(L4_1)
    L4_1 = L2_1
    L3_1 = L2_1.Reset
    L3_1(L4_1)
    L2_1.bShowTalkingCanvas = false
    L4_1 = L2_1
    L3_1 = L2_1.RefreshGVoiceIcon
    L3_1(L4_1)
    L3_1 = L2_1.wtHelmetStatusItem
    L4_1 = L3_1
    L3_1 = L3_1.SetVisibility
    L5_1 = _UPVALUE2_.ESlateVisibility
    L5_1 = L5_1.Collapsed
    L3_1(L4_1, L5_1)
    L3_1 = L2_1.wtBodyArmorStatusItem
    L4_1 = L3_1
    L3_1 = L3_1.SetVisibility
    L5_1 = _UPVALUE2_.ESlateVisibility
    L5_1 = L5_1.Collapsed
    L3_1(L4_1, L5_1)
  end
  L3_1 = _UPVALUE2_.Facade
  L3_1 = L3_1.UIManager
  L4_1 = L3_1
  L3_1 = L3_1.GetLayerControllerByType
  L5_1 = _UPVALUE2_.EUILayer
  L5_1 = L5_1.HUD
  L3_1 = L3_1(L4_1, L5_1)
  L5_1 = L3_1
  L4_1 = L3_1.GetHudByName
  L6_1 = "BuffAndStaminaViewPC"
  L4_1 = L4_1(L5_1, L6_1)
  if L4_1 then
    L4_1.bAlwayseShowHealthTipBox = false
  end
end

-- Original source =?, lines 962-993.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_SetHUDState]
RangeLogic.SetHUDState = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
  L1_1 = GetHUD
  L2_1 = _UPVALUE1_.GetWorld
  L2_1 = L2_1()
  L3_1 = 0
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.IsUseNewHudFramework
    L2_1 = L2_1(L3_1)
    if L2_1 then
      if A0_1 then
        L3_1 = L1_1
        L2_1 = L1_1.RemoveHudOrState
        L4_1 = "GHS_GlobalHideAllHUD"
        L5_1 = false
        L6_1 = false
        L2_1(L3_1, L4_1, L5_1, L6_1)
        L3_1 = L1_1
        L2_1 = L1_1.AddHudOrState
        L4_1 = "GHS_SafeHouseRange"
        L5_1 = nil
        L6_1 = false
        L2_1(L3_1, L4_1, L5_1, L6_1)
      else
        L3_1 = L1_1
        L2_1 = L1_1.AddHudOrState
        L4_1 = "GHS_GlobalHideAllHUD"
        L5_1 = nil
        L6_1 = false
        L2_1(L3_1, L4_1, L5_1, L6_1)
        L3_1 = L1_1
        L2_1 = L1_1.RemoveHudOrState
        L4_1 = "GHS_SafeHouseRange"
        L5_1 = false
        L6_1 = false
        L2_1(L3_1, L4_1, L5_1, L6_1)
      end
  end
  else
    L2_1 = _UPVALUE1_.UE
    L2_1 = L2_1.HUDStateManager
    L2_1 = L2_1.Get
    L3_1 = _UPVALUE1_.GetWorld
    L3_1, L4_1, L5_1, L6_1 = L3_1()
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1)
    if L2_1 then
      if A0_1 then
        L4_1 = L2_1
        L3_1 = L2_1.RemoveState
        L5_1 = _UPVALUE1_.UE
        L5_1 = L5_1.GameHUDSate
        L5_1 = L5_1.GHS_GlobalHideAllHUD
        L6_1 = false
        L3_1(L4_1, L5_1, L6_1)
        L4_1 = L2_1
        L3_1 = L2_1.AddState
        L5_1 = _UPVALUE1_.UE
        L5_1 = L5_1.GameHUDSate
        L5_1 = L5_1.GHS_SafeHouseRange
        L6_1 = false
        L3_1(L4_1, L5_1, L6_1)
        L4_1 = L2_1
        L3_1 = L2_1.AddState
        L5_1 = _UPVALUE1_.UE
        L5_1 = L5_1.GameHUDSate
        L5_1 = L5_1.GHS_SafeHouseRangeInLane
        L6_1 = false
        L3_1(L4_1, L5_1, L6_1)
      else
        L4_1 = L2_1
        L3_1 = L2_1.AddState
        L5_1 = _UPVALUE1_.UE
        L5_1 = L5_1.GameHUDSate
        L5_1 = L5_1.GHS_GlobalHideAllHUD
        L6_1 = false
        L3_1(L4_1, L5_1, L6_1)
        L4_1 = L2_1
        L3_1 = L2_1.RemoveState
        L5_1 = _UPVALUE1_.UE
        L5_1 = L5_1.GameHUDSate
        L5_1 = L5_1.GHS_SafeHouseRange
        L6_1 = false
        L3_1(L4_1, L5_1, L6_1)
        L4_1 = L2_1
        L3_1 = L2_1.RemoveState
        L5_1 = _UPVALUE1_.UE
        L5_1 = L5_1.GameHUDSate
        L5_1 = L5_1.GHS_SafeHouseRangeInLane
        L6_1 = false
        L3_1(L4_1, L5_1, L6_1)
      end
    end
  end
end

-- Original source =?, lines 995-1031.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_SetController]
RangeLogic.SetController = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = GetPlayerController
  L2_1 = _UPVALUE1_.GetWorld
  L2_1 = L2_1()
  L3_1 = 0
  L1_1 = L1_1(L2_1, L3_1)
  if L1_1 then
    L3_1 = L1_1
    L2_1 = L1_1.ChangeTouchControlMode
    L4_1 = A0_1
    L2_1(L3_1, L4_1)
    if A0_1 then
      L3_1 = L1_1
      L2_1 = L1_1.GPSetViewTargetWithBlend
      L5_1 = L1_1
      L4_1 = L1_1.GetPawn
      L4_1 = L4_1(L5_1)
      L5_1 = false
      L6_1 = true
      L7_1 = 0
      L8_1 = _UPVALUE2_.VTBlend_Linear
      L9_1 = 0
      L10_1 = false
      L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
      L3_1 = L1_1
      L2_1 = L1_1.SetProcessInputComp
      L4_1 = _UPVALUE3_.EProcessInputReason_Range
      L5_1 = true
      L2_1(L3_1, L4_1, L5_1)
    else
      L3_1 = L1_1
      L2_1 = L1_1.PlayerStopRequest
      L2_1(L3_1)
      L3_1 = L1_1
      L2_1 = L1_1.SetProcessInputComp
      L4_1 = _UPVALUE3_.EProcessInputReason_Range
      L5_1 = false
      L2_1(L3_1, L4_1, L5_1)
    end
  end
  L2_1 = L1_1.GPInputManager
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.OnHudInputAction
    L5_1 = _UPVALUE4_.EInputAction_RightFireBtnUp
    L6_1 = true
    L3_1(L4_1, L5_1, L6_1)
    L4_1 = L2_1
    L3_1 = L2_1.OnHudInputAction
    L5_1 = _UPVALUE4_.EInputAction_LeftFireBtnUp
    L6_1 = true
    L3_1(L4_1, L5_1, L6_1)
    L4_1 = L2_1
    L3_1 = L2_1.OnInputActionMoveForwardReleased
    L3_1(L4_1)
  end
end

-- Original source =?, lines 1033-1069.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_SetCharacter]
RangeLogic.SetCharacter = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = Facade
  L1_1 = L1_1.GameFlowManager
  L2_1 = L1_1
  L1_1 = L1_1.GetCharacter
  L1_1 = L1_1(L2_1)
  L2_1 = L1_1.Blackboard
  if L2_1 then
    L4_1 = L2_1
    L3_1 = L2_1.SetIsInRange
    L5_1 = A0_1
    L3_1(L4_1, L5_1)
  end
  L4_1 = L1_1
  L3_1 = L1_1.GetComponentByClass
  L5_1 = _UPVALUE1_
  L3_1 = L3_1(L4_1, L5_1)
  if L3_1 then
    L4_1 = FVector
    L4_1 = L4_1.ZeroVector
    L3_1.Velocity = L4_1
    L5_1 = L3_1
    L4_1 = L3_1.SetDisablePlayerPerformMovement
    L6_1 = not A0_1
    L7_1 = "RangeLogicSetCharacter"
    L4_1(L5_1, L6_1, L7_1)
  end
  L5_1 = L1_1
  L4_1 = L1_1.SetActorHiddenInGame
  L6_1 = not A0_1
  L4_1(L5_1, L6_1)
  L4_1 = _UPVALUE2_.SetAllowAimOn
  L5_1 = L1_1
  L6_1 = A0_1
  L4_1(L5_1, L6_1)
  if A0_1 then
    L5_1 = L1_1
    L4_1 = L1_1.SendFSMTransitionEvent
    L6_1 = _UPVALUE3_.EGPFSMTransitionEvent_EndWeaponInspect
    L7_1 = true
    L8_1 = false
    L4_1(L5_1, L6_1, L7_1, L8_1)
  else
    L4_1 = isvalid
    L5_1 = L1_1
    L4_1 = L4_1(L5_1)
    if L4_1 then
      L4_1 = _UPVALUE2_.CancelWeaponZoom
      L5_1 = L1_1
      L6_1 = true
      L4_1(L5_1, L6_1)
    end
  end
end

-- Original source =?, lines 1071-1084.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_SetBGM]
RangeLogic.SetBGM = function(A0_1, A1_1)
  local L2_1, L3_1, L4_1, L5_1
  if A1_1 then
    L2_1 = Facade
    L2_1 = L2_1.SoundManager
    L3_1 = L2_1
    L2_1 = L2_1.StopBGM
    L2_1(L3_1)
  else
    L2_1 = Facade
    L2_1 = L2_1.GameFlowManager
    L3_1 = L2_1
    L2_1 = L2_1.GetCurrentGameFlow
    L2_1 = L2_1(L3_1)
    L3_1 = Facade
    L3_1 = L3_1.GameFlowManager
    L4_1 = L3_1
    L3_1 = L3_1.CheckMainFlowSOL
    L5_1 = L2_1
    L3_1 = L3_1(L4_1, L5_1)
    if L3_1 then
      L3_1 = Facade
      L3_1 = L3_1.SoundManager
      L4_1 = L3_1
      L3_1 = L3_1.PlaySafeHouseStartBGM
      L3_1(L4_1)
    else
      L3_1 = EGameFlowStageType
      L3_1 = L3_1.Lobby
      if L2_1 == L3_1 then
        L3_1 = Facade
        L3_1 = L3_1.SoundManager
        L4_1 = L3_1
        L3_1 = L3_1.PlayBattlefieldStartBGM
        L3_1(L4_1)
      end
    end
  end
end

-- Original source =?, lines 1086-1094.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_SetSound]
RangeLogic.SetSound = function(A0_1)
  local L1_1, L2_1, L3_1
  if A0_1 then
    L1_1 = Facade
    L1_1 = L1_1.SoundManager
    L2_1 = L1_1
    L1_1 = L1_1.PlayUIAudioEvent
    L3_1 = DFMAudioRes
    L3_1 = L3_1.IngameSoundOn
    L1_1(L2_1, L3_1)
  else
    L1_1 = Facade
    L1_1 = L1_1.SoundManager
    L2_1 = L1_1
    L1_1 = L1_1.PlayUIAudioEvent
    L3_1 = DFMAudioRes
    L3_1 = L3_1.IngameSoundOff
    L1_1(L2_1, L3_1)
  end
end

-- Original source =?, lines 1096-1117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_SetConsoleVars]
RangeLogic.SetConsoleVars = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
  L1_1 = {}
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = L1_1
  L4_1 = string
  L4_1 = L4_1.format
  L5_1 = "fx.PowerFlashFunction %d"
  if A0_1 then
    L6_1 = 1
    if L6_1 then
      goto lbl_14
    end
  end
  L6_1 = 0
  ::lbl_14::
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1(L5_1, L6_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = L1_1
  L4_1 = string
  L4_1 = L4_1.format
  L5_1 = "r.CullScreenSizeRatio %f"
  if A0_1 then
    L6_1 = 0
    if L6_1 then
      goto lbl_28
    end
  end
  L6_1 = 0.5
  ::lbl_28::
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1(L5_1, L6_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L2_1 = table
  L2_1 = L2_1.insert
  L3_1 = L1_1
  L4_1 = string
  L4_1 = L4_1.format
  L5_1 = "r.SeparateTranslucency %f"
  if A0_1 then
    L6_1 = 0
    if L6_1 then
      goto lbl_42
    end
  end
  L6_1 = 1
  ::lbl_42::
  L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1 = L4_1(L5_1, L6_1)
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1)
  L2_1 = ipairs
  L3_1 = L1_1
  L2_1, L3_1, L4_1 = L2_1(L3_1)
  for L5_1, L6_1 in L2_1, L3_1, L4_1 do
    L7_1 = _UPVALUE1_.ExecuteConsoleCommand
    L8_1 = GetGameInstance
    L8_1 = L8_1()
    L9_1 = L6_1
    L10_1 = nil
    L7_1(L8_1, L9_1, L10_1)
  end
end

-- Original source =?, lines 1119-1121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_NotifyEnterRange]
RangeLogic.NotifyEnterRange = function(A0_1)
  local L1_1, L2_1, L3_1
  L1_1 = NotifyEnterRange
  L2_1 = _UPVALUE1_.GetWorld
  L2_1 = L2_1()
  L3_1 = A0_1
  L1_1(L2_1, L3_1)
end

-- Original source =?, lines 1123-1126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_ReportTGPA]
RangeLogic.ReportTGPA = function(A0_1)
  local L1_1, L2_1, L3_1
  if A0_1 then
    L1_1 = CommonGame
    if L1_1 then
      goto lbl_7
    end
  end
  L1_1 = Lobby
  ::lbl_7::
  L2_1 = _UPVALUE1_.UpdateGameInfo
  L3_1 = L1_1
  L2_1(L3_1)
end

-- Original source =?, lines 1128-1133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_DebugPrintDisplayInput].<upvalue:(*no name)>
RangeLogic.DebugPrintDisplayInput = function()
  local L0_1, L1_1, L2_1
  L0_1 = GetPlayerController
  L1_1 = _UPVALUE1_.GetWorld
  L1_1 = L1_1()
  L2_1 = 0
  L0_1 = L0_1(L1_1, L2_1)
  L1_1 = _UPVALUE1_.isvalid
  L2_1 = L0_1
  L1_1 = L1_1(L2_1)
  if L1_1 then
    L2_1 = L0_1
    L1_1 = L0_1.PrintPartsFSMBitwiseValue
    L1_1(L2_1)
  end
end

-- Original source =?, lines 1135-1147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_DebugPrintDisplayInput]
RangeLogic.DebugPrintDisplayInput__L1135_1147 = function()
  local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
  L0_1 = _ENV
  L0_1()
  L0_1 = _UPVALUE1_.Timer
  L0_1 = L0_1.DelayCall
  L1_1 = 1
  L2_1 = _ENV
  L0_1(L1_1, L2_1)
  L0_1 = _UPVALUE1_.IsHD
  L0_1 = L0_1()
  if L0_1 then
    L0_1 = _UPVALUE2_.Get
    L1_1 = _UPVALUE1_.GetGameInstance
    L1_1, L2_1, L3_1, L4_1, L5_1 = L1_1()
    L0_1 = L0_1(L1_1, L2_1, L3_1, L4_1, L5_1)
    L1_1 = L0_1.ActionHandler
    if L1_1 then
      L3_1 = L1_1
      L2_1 = L1_1.GetStringFromActionBindings
      L2_1 = L2_1(L3_1)
      L3_1 = _UPVALUE3_
      L4_1 = "RangeLogic._DebugPrintDisplayInput()\n"
      L5_1 = L2_1
      L3_1(L4_1, L5_1)
    end
  end
end

-- Original source =?, lines 1150-1172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RangeModule.Logic.RangeLogic][string:_OnInputTypeChanged]
RangeLogic.OnInputTypeChanged = function(A0_1)
  local L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
  L1_1 = IsHD
  L1_1 = L1_1()
  if not L1_1 then
    return
  end
  L1_1 = Facade
  L1_1 = L1_1.UIManager
  L2_1 = L1_1
  L1_1 = L1_1.GetInputMonitor
  L1_1 = L1_1(L2_1)
  L2_1 = _UPVALUE1_.Gamepad
  if A0_1 == L2_1 then
    L2_1 = _UPVALUE2_.actionBackHandle
    if L2_1 then
      L3_1 = L1_1
      L2_1 = L1_1.RemoveDisplayActoinBingingForHandle
      L4_1 = _UPVALUE2_.actionBackHandle
      L2_1(L3_1, L4_1)
      _UPVALUE2_.actionBackHandle = nil
    end
  else
    L3_1 = L1_1
    L2_1 = L1_1.AddDisplayActionBinding
    L4_1 = "Back"
    L5_1 = EInputEvent
    L5_1 = L5_1.IE_Pressed
    L6_1 = _UPVALUE2_.ToggleSettingEntrance
    L7_1 = self
    L8_1 = EDisplayInputActionPriority
    L8_1 = L8_1.UI_HUD
    L2_1 = L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
    _UPVALUE2_.actionBackHandle = L2_1
  end
end

return RangeLogic
