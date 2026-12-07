-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.Logic.CommonBarInputLogic
-- Debug sources: @CommonBarInputLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonBarInputLogic = {}

-- Original source @CommonBarInputLogic.lua, lines 9-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarInputLogic][string:SetAndroidInputEnableProcess]
CommonBarInputLogic.SetAndroidInputEnableProcess = function(bEnable)
  if DFHD_LUA == 0 then
    Facade.UIManager:SetFlagEnableAndroidBack(bEnable)
  end
end

-- Original source @CommonBarInputLogic.lua, lines 15-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarInputLogic][string:SetUseStarAppStateProcess]
CommonBarInputLogic.SetUseStarAppStateProcess = function(bUse, bNeedCloseAnim)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if localCtrl then
    local dfmCharacter = localCtrl:GetPawn()
    if dfmCharacter and dfmCharacter.UseStarApp then
      dfmCharacter:UseStarApp(bUse, bNeedCloseAnim)
    end
    if bUse then
      if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.ModeHallToLobbyBHD then
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBarEnterBHD)
      else
        Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBarEnter)
      end
    else
      Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIBarExit)
    end
    Module.CommonBar.Field:SetIsUseStarAppState(bUse, bNeedCloseAnim)
  end
end

-- Original source @CommonBarInputLogic.lua, lines 46-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.Logic.CommonBarInputLogic][string:CheckMemoryWhenBackStackUI]
CommonBarInputLogic.CheckMemoryWhenBackStackUI = function(curStackCount)
  if not bBackConfirmWindowShow then
    return
  end
  local bLowMemoryCVarState = Facade.UIManager:GetIsLowMemoryState()
  if not bLowMemoryCVarState then
    return
  end
  if curStackCount <= 1 then
    return
  end
  local currentTime = os.time()
  local remainTime = currentTime - lastPopAllOperationTime
  if remainTime < 30 and lastPopAllOperationTime ~= 0 then
    logwarning("[CommonBar] CheckMemoryWhenBackStackUI return because last check memory time is too close, remainTime:", remainTime)
    return
  end
  local availableMemoryMB = MemoryUtil.GetCurrentAvailableMemory()
  local memoryGuardedMB_poptobottom = memoryGuardedMBForceSet == 0 and Facade.UIManager:GetMemoryGuardedMB_PopToBottom() or memoryGuardedMBForceSet
  if availableMemoryMB < memoryGuardedMB_poptobottom then
    logwarning("[CommonBar] CheckMemoryWhenBackStackUI show confirm window, availableMemoryMB vs memoryGuardedMB_poptobottom: ", availableMemoryMB, " < ", memoryGuardedMB_poptobottom, "curStackCount:", curStackCount)
    Module.CommonTips:ShowConfirmWindowWithSingleBtnAlwaysCallback(Module.CommonBar.Config.Loc.ReturnToLobbyConfirm, function()
      Facade.UIManager:PopAllUI(false, true, MapPopAllUIReason2Str.BackActionToLobby)
      MemoryTool.ProcessReleaseResourceOnForceBackConfirm()
      lastPopAllOperationTime = os.time()
      logwarning("[CommonBar] heckMemoryWhenBackStackUI BackActionToLobby 回到栈底大厅，释放内存")
    end, Module.CommonBar.Config.Loc.ReturnToLobby)
  elseif not VersionUtil.IsShipping() then
    logwarning("[CommonBar] CheckMemoryWhenBackStackUI not show confirm window, availableMemoryMB vs memoryGuardedMB_poptobottom: ", availableMemoryMB, " > ", memoryGuardedMB_poptobottom, "curStackCount:", curStackCount)
  end
end

return CommonBarInputLogic
