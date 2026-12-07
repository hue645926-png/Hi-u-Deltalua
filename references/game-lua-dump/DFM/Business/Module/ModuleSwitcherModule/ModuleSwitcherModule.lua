-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule
-- Debug sources: @ModuleSwitcherModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleSwitcherModule = {}

-- Original source @ModuleSwitcherModule.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:Ctor]
ModuleSwitcherModule.Ctor = function(self)
  self._timerHandle = nil
end

-- Original source @ModuleSwitcherModule.lua, lines 20-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:OnInitModule]
ModuleSwitcherModule.OnInitModule = function(self)
  ModuleSwitcherLogic._AddListeners()
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self.ReqModuleSwitcher, self)
end

-- Original source @ModuleSwitcherModule.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:OnLoadModule]
ModuleSwitcherModule.OnLoadModule = function(self)
end

-- Original source @ModuleSwitcherModule.lua, lines 39-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:OnDestroyModule]
ModuleSwitcherModule.OnDestroyModule = function(self)
  ModuleSwitcherLogic._RemoveListeners()
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self.ReqModuleSwitcher, self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @ModuleSwitcherModule.lua, lines 49-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:OnGameFlowChangeLeave]
ModuleSwitcherModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) and self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @ModuleSwitcherModule.lua, lines 59-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:OnGameFlowChangeEnter]
ModuleSwitcherModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    if not GF_CheckIsLoadingFlowType(gameFlowType) and self.ReqModuleSwitcher then
      logwarning("[ GameMode Lock Check ] OnGameFlowChangeEnter Server.ModuleSwitcherServer:FetchServerData()")
      Server.ModuleSwitcherServer:FetchServerData()
    end
    if self._timerHandle then
      self._timerHandle:Release()
      self._timerHandle = nil
    end
    self._timerHandle = Timer:NewIns(180, 0)
    self._timerHandle:AddListener(self.ReqModuleSwitcher, self)
    self._timerHandle:Start()
  end
end

-- Original source @ModuleSwitcherModule.lua, lines 79-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:ReqModuleSwitcher]
ModuleSwitcherModule.ReqModuleSwitcher = function(self)
  logwarning("[ GameMode Lock Check ] _timerHandle 180s Server.ModuleSwitcherServer:FetchServerData()")
  Server.ModuleSwitcherServer:FetchServerData()
end

-- Original source @ModuleSwitcherModule.lua, lines 103-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:SetObjectModuleSwitcher]
ModuleSwitcherModule.SetObjectModuleSwitcher = function(self, object, lockObject, moduleID, uiNavID)
  local checkResult = Server.ModuleSwitcherServer:CheckModuleSwitcher(moduleID, uiNavID)
  if checkResult == EFirstLockResult.Disappear then
    if lockObject then
      lockObject:Collapsed()
    end
    if object then
      object:Collapsed()
    end
  elseif checkResult == EFirstLockResult.Close_Lock then
    if lockObject then
      lockObject:Visible()
    end
    if object then
      object:SelfHitTestInvisible()
    end
  else
    if lockObject then
      lockObject:Collapsed()
    end
    if object then
      object:Visible()
    end
  end
end

-- Original source @ModuleSwitcherModule.lua, lines 134-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:CheckModuleSwitcherHelp]
ModuleSwitcherModule.CheckModuleSwitcherHelp = function(self, moduleID, uiNavID, openCb, CloseCb, disappearCb)
  local checkResult = Server.ModuleSwitcherServer:CheckModuleSwitcher(moduleID, uiNavID)
  if checkResult == EFirstLockResult.Disappear then
    if disappearCb then
      disappearCb()
    end
  elseif checkResult == EFirstLockResult.Close_Lock then
    if CloseCb then
      CloseCb()
    end
  elseif openCb then
    openCb()
  end
end

-- Original source @ModuleSwitcherModule.lua, lines 156-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:CheckModuleSwitcher]
ModuleSwitcherModule.CheckModuleSwitcher = function(self, moduleID, uiNavID, fFailureOperaCallbackIns, bNeedDefultTip)
  local checkResult = Server.ModuleSwitcherServer:CheckModuleSwitcher(moduleID, uiNavID)
  if checkResult ~= EFirstLockResult.Open then
    if fFailureOperaCallbackIns then
      fFailureOperaCallbackIns()
    elseif bNeedDefultTip and checkResult == EFirstLockResult.Close_Lock then
      local info = Server.ModuleSwitcherServer:GetModuleSwitcherConfigById(moduleID)
      if info and info.bIsUnlocked and Server.ModuleSwitcherServer:CheckModulePlaygoSwitcherTable(moduleID) then
        Module.CommonTips:ShowSimpleTip(self.Config.Loc.ModuleCheckPlaygoClose)
      else
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(self.Config.Loc.ModuleCheckClose)
      end
    end
  end
  return checkResult
end

-- Original source @ModuleSwitcherModule.lua, lines 181-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:ModuleOpenByCheck]
ModuleSwitcherModule.ModuleOpenByCheck = function(self, moduleID, uiNavID, fFailureOperaCallbackIns, ...)
  local checkResult = self:CheckModuleSwitcher(moduleID, uiNavID, fFailureOperaCallbackIns, true)
  if checkResult ~= EFirstLockResult.Open then
    return nil
  end
  return Facade.UIManager:AsyncShowUI(uiNavID, ...)
end

-- Original source @ModuleSwitcherModule.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:ShowDefaultTip]
ModuleSwitcherModule.ShowDefaultTip = function(self)
  Module.CommonTips:ShowConfirmWindowWithSingleBtn(self.Config.Loc.ModuleCheckClose)
end

-- Original source @ModuleSwitcherModule.lua, lines 193-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleSwitcherModule.ModuleSwitcherModule][string:GetSystemEnableTime]
ModuleSwitcherModule.GetSystemEnableTime = function(self, moduleID)
  return Server.ModuleSwitcherServer:GetSystemEnableTime(moduleID)
end

return ModuleSwitcherModule
