-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.JumpModule.JumpModule
-- Debug sources: @JumpModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local JumpModule = {}

-- Original source @JumpModule.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:Ctor]
JumpModule.Ctor = function(self)
  self._bBindEvent = false
  self._bBindEventOther = false
  self._deepLinkJumpID = 0
  self._deepLinkJumpArgs = nil
end

-- Original source @JumpModule.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:OnInitModule]
JumpModule.OnInitModule = function(self)
  self:_BindEvent()
end

-- Original source @JumpModule.lua, lines 25-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:ProcessOnStackUIPop_Relay]
JumpModule.ProcessOnStackUIPop_Relay = function(self, ...)
  JumpLogic.ProcessOnStackUIPop(...)
end

-- Original source @JumpModule.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:JumpModeSucess_Relay]
JumpModule.JumpModeSucess_Relay = function(self, ...)
  JumpLogic.JumpModeSucess(...)
end

-- Original source @JumpModule.lua, lines 36-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:OnLoadModule]
JumpModule.OnLoadModule = function(self)
  if not self._bBindEventOther then
    Facade.UIManager.Events.evtStackUIChanged:AddListener(self.ProcessOnStackUIPop_Relay, self)
    self._bBindEventOther = true
  end
end

-- Original source @JumpModule.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:OnUnloadModule]
JumpModule.OnUnloadModule = function(self)
  if self._bBindEventOther then
    Facade.UIManager.Events.evtStackUIChanged:RemoveListener(self.ProcessOnStackUIPop_Relay, self)
    self._bBindEventOther = false
  end
end

-- Original source @JumpModule.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:OnDestroyModule]
JumpModule.OnDestroyModule = function(self)
  self:_UnBindEvent()
end

-- Original source @JumpModule.lua, lines 62-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:OnGameFlowChangeLeave]
JumpModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @JumpModule.lua, lines 69-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:OnGameFlowChangeEnter]
JumpModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
  if gameFlowType == EGameFlowStageType.ModeHall then
    Timer.DelayCall(0.5, function()
      Module.Jump:JumpByDeeplink()
    end)
  end
end

-- Original source @JumpModule.lua, lines 83-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:_BindEvent]
JumpModule.BindEvent = function(self)
  if not self._bBindEvent then
    self.Config.evtJumpModeCallback:AddListener(self.JumpModeSucess_Relay, self)
    Server.JumpServer.Events.evtGetJumpInfo:AddListener(self.AddCallbackForDeeplink, self)
    self._bBindEvent = true
  end
end

-- Original source @JumpModule.lua, lines 91-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:AddCallbackForDeeplink]
JumpModule.AddCallbackForDeeplink = function(self)
  local fURLCallbackIns = CreateCallBack(function(self, lastUrl)
    local jump_value, code_value
    if lastUrl:find("&code=") then
      jump_value, code_value = lastUrl:match("?jump=(.*)&code=(.*)")
      logerror("JumpModule:fURLCallbackIns, lastUrl:  jump_value  code_value", lastUrl, jump_value, code_value)
    else
      jump_value = lastUrl:match("?jump=(.*)")
      logerror("JumpModule:fURLCallbackIns, lastUrl:  jump_value", lastUrl, jump_value)
    end
    local jumpID = Server.JumpServer:GetJumpIdByDeepline(jump_value)
    if 0 < jumpID then
      self._deepLinkJumpID = jumpID
    end
    if code_value then
      self._deepLinkJumpArgs = code_value
    end
    if self._deepLinkJumpID and 0 < self._deepLinkJumpID then
      Module.Jump:JumpByID(self._deepLinkJumpID, self._deepLinkJumpArgs)
    end
    return true
  end, self)
  if self._deepLineHand == nil then
    logerror("JumpModule:AddDeepLinkCallback")
    self._deepLineHand = Module.DeepLink:AddDeepLinkCallback(fURLCallbackIns)
  end
end

-- Original source @JumpModule.lua, lines 126-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:JumpByDeeplink]
JumpModule.JumpByDeeplink = function(self)
  logerror("JumpModule:JumpByDeeplink, _deepLinkJumpID:", self._deepLinkJumpID)
  if self._deepLinkJumpID and self._deepLinkJumpID > 0 then
    Module.Jump:JumpByID(self._deepLinkJumpID, self._deepLinkJumpArgs)
    self._deepLinkJumpID = 0
    self._deepLinkJumpArgs = nil
  end
end

-- Original source @JumpModule.lua, lines 135-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:_UnBindEvent]
JumpModule.UnBindEvent = function(self)
  if self._bBindEvent then
    self.Config.evtJumpModeCallback:RemoveListener(self.JumpModeSucess_Relay, self)
    Server.JumpServer.Events.evtGetJumpInfo:RemoveListener(self.AddCallbackForDeeplink, self)
    self._bBindEvent = false
    if self._deepLineHand then
      logerror("JumpModule:RemoveDeepLinkCallback self._deepLineHand:", self._deepLineHand)
      Module.DeepLink:RemoveDeepLinkCallback(self._deepLineHand)
      self._deepLineHand = nil
    end
  end
end

-- Original source @JumpModule.lua, lines 157-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:JumpTo]
JumpModule.JumpTo = function(self, moduleName, jumpArgs, jumpCallback, jumpType, backType)
  return JumpLogic.JumpTo(moduleName, jumpArgs, jumpCallback, jumpType, backType)
end

-- Original source @JumpModule.lua, lines 161-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:CheckCanJumpByID]
JumpModule.CheckCanJumpByID = function(self, jumpID, checkJumpArgs, needTip, needCheck)
  return JumpLogic.CheckCanJumpByID(jumpID, checkJumpArgs, needTip, needCheck)
end

-- Original source @JumpModule.lua, lines 166-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:JumpByID]
JumpModule.JumpByID = function(self, jumpID, jumpArgs, jumpCallback, checkJumpArgs, jumpSource)
  return JumpLogic.JumpByID(jumpID, jumpArgs, jumpCallback, jumpSource)
end

-- Original source @JumpModule.lua, lines 171-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:TriggerJumpModeSuccess]
JumpModule.TriggerJumpModeSuccess = function(self)
  logerror("JumpModule:TriggerJumpModeSuccess")
  self.Config.evtJumpModeCallback:Invoke()
end

-- Original source @JumpModule.lua, lines 176-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.JumpModule.JumpModule][string:HasJumpSingleInWait]
JumpModule.HasJumpSingleInWait = function(self)
  local currentJumpIndex = Module.Jump.Field:GetCurrentJumpIndex()
  local data = Module.Jump.Field:GetCurrentJumpSingleData(currentJumpIndex)
  if data and data:InWaitStage() then
    logerror("JumpModule:HasJumpSingleInWait", data._id)
    return true
  end
  return false
end

return JumpModule
