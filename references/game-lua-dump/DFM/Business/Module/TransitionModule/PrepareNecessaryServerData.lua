-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TransitionModule.PrepareNecessaryServerData
-- Debug sources: @PrepareNecessaryServerData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PrepareNecessaryServerData = {}

-- Original source @PrepareNecessaryServerData.lua, lines 11-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:Ctor]
PrepareNecessaryServerData.Ctor = function(self)
  rawset(self, "_bIgnoreWorldForceGc", true)
  self:SetIsIgnoreWorldForceGc(true)
  self._timerHandle = nil
  self._inNewDFLoading = false
  self._bPopWindowOnShow = false
  self._bHasReconnected = false
end

-- Original source @PrepareNecessaryServerData.lua, lines 26-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:Imp_BP_Run]
PrepareNecessaryServerData.Imp_BP_Run = function(self)
  self._inNewDFLoading = true
  self:Imp_BP_OnFlowStart()
end

-- Original source @PrepareNecessaryServerData.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:Imp_BP_OnFinished]
PrepareNecessaryServerData.Imp_BP_OnFinished = function(self, result, extraMsg)
  logwarning("PrepareMainFlowLobbyMapWrapper:Imp_BP_OnFinished", result, extraMsg)
end

-- Original source @PrepareNecessaryServerData.lua, lines 42-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:Imp_BP_OnFlowStart]
PrepareNecessaryServerData.Imp_BP_OnFlowStart = function(self)
  logwarning("LF_PrepareNecessaryServerData:Imp_BP_OnFlowStart()")
  local bIsPrepared = Facade.ProtoManager:IsProtoReceived()
  logwarning("bIsPrepared = ", tostring(bIsPrepared))
  if bIsPrepared then
    if self._inNewDFLoading then
      self:Finished(EDFLoadingFlowStepResult.EDFLFR_Success, "")
    else
      self:OnFlowFinish(EFlowResult.EFR_Success)
    end
    return
  end
  logwarning("LF_PrepareNecessaryServerData: Waiting for main proto prepared!")
  LuaGlobalEvents.evtProtoLoadFinish:AddListener(self._OnProtoPrepared, self)
  self._timerHandle = Timer.DelayCall(10, self._OnProtoPrepared, self, true)
end

-- Original source @PrepareNecessaryServerData.lua, lines 61-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:_OnProtoPrepared]
PrepareNecessaryServerData.OnProtoPrepared = function(self, bIsOutTime)
  bIsOutTime = bIsOutTime or false
  if self._timerHandle then
    Timer.CancelDelay(self._timerHandle)
    self._timerHandle = nil
  end
  logwarning("LF_PrepareNecessaryServerData:_OnProtoPrepared()", tostring(bIsOutTime))
  if bIsOutTime and false then
    self:HandleOutOfTime()
    return
  end
  self._bHasReconnected = true
  LuaGlobalEvents.evtProtoLoadFinish:RemoveListener(self._OnProtoPrepared, self)
  if self._bPopWindowOnShow then
    logerror("LF_PrepareNecessaryServerData _bPopWindowOnShow==true, waiting for player confirm!")
    return
  end
  if self._inNewDFLoading then
    self:Finished(EDFLoadingFlowStepResult.EDFLFR_Success, "")
  else
    self:OnFlowFinish(EFlowResult.EFR_Success)
  end
end

-- Original source @PrepareNecessaryServerData.lua, lines 91-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:HandleOutOfTime]
PrepareNecessaryServerData.HandleOutOfTime = function(self)
  logwarning("PrepareNecessaryServerData: Handle Proto OutOfTime")
  local displayText = NSLOCTEXT("GlobalText", "Lua_Reconnect_ReconnectPanel", "网络中断, 是否尝试重新连接")
  local confirmBtnText = NSLOCTEXT("GlobalText", "Lua_Reconnect_ReconnectPanel_Retry", "重新连接")
  local cancelBtnText = NSLOCTEXT("GlobalText", "Lua_Proto_BackToLogin", "返回登录")
  local consoleDisplayText = NSLOCTEXT("CommonTipsModule", "Console_Lua_Proto_ConnectNotLink", "与三角洲行动网络断开，是否尝试再次连接")
  if IsConsole() then
    displayText = consoleDisplayText
  end
  if IsHD() then
    cancelBtnText = NSLOCTEXT("GlobalText", "Lua_EntranceFlow_QuitGameHD", "退出游戏")
  end

  local function fonCancelBtnClick()
    self._bPopWindowOnShow = false
    if self._inNewDFLoading then
      self:Finished(EDFLoadingFlowStepResult.EDFLFR_Failed, "PrepareNecessaryServerData OutofTime")
    else
      self:OnFlowFinish(EFlowResult.EFR_Failed)
    end
  end

  local function fonConfirmBtnClick()
    self._bPopWindowOnShow = false
    if self._bHasReconnected then
      logwarning("PrepareNecessaryServerData: Has connected! skip loading step!")
      if self._inNewDFLoading then
        self:Finished(EDFLoadingFlowStepResult.EDFLFR_Success, "")
      else
        self:OnFlowFinish(EFlowResult.EFR_Success)
      end
      return
    end
    self._timerHandle = Timer.DelayCall(10, self._OnProtoPrepared, self, true)
  end

  self._bPopWindowOnShow = true
  Module.GCloudSDK:ShowCommonTip(displayText, confirmBtnText, cancelBtnText, false, fonConfirmBtnClick, fonCancelBtnClick, true, true)
end

-- Original source @PrepareNecessaryServerData.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:Imp_BP_Tick]
PrepareNecessaryServerData.Imp_BP_Tick = function(self, delataSeconds)
end

-- Original source @PrepareNecessaryServerData.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:Imp_BP_IfStopOnError]
PrepareNecessaryServerData.Imp_BP_IfStopOnError = function(self)
  return true
end

-- Original source @PrepareNecessaryServerData.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TransitionModule.PrepareNecessaryServerData][string:Imp_BP_OnFlowFinish]
PrepareNecessaryServerData.Imp_BP_OnFlowFinish = function(self, result)
  LuaGlobalEvents.evtProtoLoadFinish:RemoveListener(self._OnProtoPrepared, self)
end

return PrepareNecessaryServerData
