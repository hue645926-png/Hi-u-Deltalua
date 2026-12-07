-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule
-- Debug sources: @ModuleUnlockModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ModuleUnlockModule = {}

-- Original source @ModuleUnlockModule.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:Ctor]
ModuleUnlockModule.Ctor = function(self)
  self._timerHandle = nil
end

-- Original source @ModuleUnlockModule.lua, lines 19-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:OnInitModule]
ModuleUnlockModule.OnInitModule = function(self)
  ModuleUnlockLogic._AddListeners()
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self.ReqModuleUnLock, self)
  Facade.UIManager.Events.evtOnCultureChanged:AddListener(self.ReqModuleUnLock, self)
end

-- Original source @ModuleUnlockModule.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:OnLoadModule]
ModuleUnlockModule.OnLoadModule = function(self)
end

-- Original source @ModuleUnlockModule.lua, lines 39-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:OnDestroyModule]
ModuleUnlockModule.OnDestroyModule = function(self)
  ModuleUnlockLogic._RemoveListeners()
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self.ReqModuleUnLock, self)
  Facade.UIManager.Events.evtOnCultureChanged:RemoveListener(self.ReqModuleUnLock, self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @ModuleUnlockModule.lua, lines 50-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:OnGameFlowChangeLeave]
ModuleUnlockModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) and self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
end

-- Original source @ModuleUnlockModule.lua, lines 60-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:OnGameFlowChangeEnter]
ModuleUnlockModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    if self._timerHandle then
      self._timerHandle:Release()
      self._timerHandle = nil
    end
    self._timerHandle = Timer:NewIns(300, 0)
    self._timerHandle:AddListener(self.ReqModuleUnLock, self)
    self._timerHandle:Start()
  end
end

-- Original source @ModuleUnlockModule.lua, lines 73-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:ReqModuleUnLock]
ModuleUnlockModule.ReqModuleUnLock = function(self)
  Server.ModuleUnlockServer:FetchServerData()
end

-- Original source @ModuleUnlockModule.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:IsModuleUnlock]
ModuleUnlockModule.IsModuleUnlock = function(self, moduleID)
  return ModuleUnlockLogic.IsModuleUnlock(moduleID)
end

-- Original source @ModuleUnlockModule.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:SetButtonModuleUnlock]
ModuleUnlockModule.SetButtonModuleUnlock = function(self, button, moduleData)
  ModuleUnlockLogic.SetButtonModuleUnlock(button, moduleData)
end

-- Original source @ModuleUnlockModule.lua, lines 106-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:SetCheckBoxModuleUnlock]
ModuleUnlockModule.SetCheckBoxModuleUnlock = function(self, checkBox, checkBoxWidget, moduleData)
  ModuleUnlockLogic.SetCheckBoxModuleUnlock(checkBox, checkBoxWidget, moduleData)
end

-- Original source @ModuleUnlockModule.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:SetCheckButtonModuleUnlock]
ModuleUnlockModule.SetCheckButtonModuleUnlock = function(self, checkButton, moduleData)
  ModuleUnlockLogic.SetCheckButtonModuleUnlock(checkButton, moduleData)
end

-- Original source @ModuleUnlockModule.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:RemoveWidgetByModuleID]
ModuleUnlockModule.RemoveWidgetByModuleID = function(self, widget, moduleID)
  Module.ModuleUnlock.Field:RemoveWidgetByModuleID(widget, moduleID)
end

-- Original source @ModuleUnlockModule.lua, lines 126-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:InitGroupBoxModuleUnlock]
ModuleUnlockModule.InitGroupBoxModuleUnlock = function(self, GroupBoxIns, checkBoxDatas)
  ModuleUnlockLogic.InitGroupBoxModuleUnlock(GroupBoxIns, checkBoxDatas)
end

-- Original source @ModuleUnlockModule.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:RemoveGroupBoxModuleUnlock]
ModuleUnlockModule.RemoveGroupBoxModuleUnlock = function(self, GroupBoxIns)
  ModuleUnlockLogic.RemoveGroupBoxModuleUnlock(GroupBoxIns)
end

-- Original source @ModuleUnlockModule.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:InitCommonTabWidgetModuleUnlock]
ModuleUnlockModule.InitCommonTabWidgetModuleUnlock = function(self, commonTabWidget, checkBoxDatas)
  ModuleUnlockLogic.InitCommonTabWidgetModuleUnlock(commonTabWidget, checkBoxDatas)
end

-- Original source @ModuleUnlockModule.lua, lines 141-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:RemoveCommonTabWidgetModuleUnlock]
ModuleUnlockModule.RemoveCommonTabWidgetModuleUnlock = function(self, commonTabWidget)
  ModuleUnlockLogic.RemoveCommonTabWidgetModuleUnlock(commonTabWidget)
end

-- Original source @ModuleUnlockModule.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:GetModuleUnlockInfoById]
ModuleUnlockModule.GetModuleUnlockInfoById = function(self, moduleID)
  return ModuleUnlockLogic.GetModuleUnlockInfoById(moduleID)
end

-- Original source @ModuleUnlockModule.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ModuleUnlockModule.ModuleUnlockModule][string:NotifyUnlockStateChanged]
ModuleUnlockModule.NotifyUnlockStateChanged = function(self)
  ModuleUnlockLogic.NotifyUnlockStateChanged()
end

return ModuleUnlockModule
