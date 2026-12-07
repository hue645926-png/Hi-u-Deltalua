-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @LuaGameFlowEvent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LuaGameFlowEvent = {}

-- Original source @LuaGameFlowEvent.lua, lines 15-21.
-- First live path: PRIMARY._G[string:LuaGameFlowEvent][string:Ctor]
LuaGameFlowEvent.LuaGameFlowEvent_Ctor = function(self, EvtName, MdlName)
  self.EvtName = EvtName
  self.MdlName = MdlName
  self._bMulticast = false
  self._bTryCall = false
  self._cachedArgStr = ""
end

-- Original source @LuaGameFlowEvent.lua, lines 29-77.
-- First live path: PRIMARY._G[string:LuaGameFlowEvent][string:Invoke]
LuaGameFlowEvent.LuaGameFlowEvent_Invoke = function(self, flowArg, levelUrl, flowName, destination, ...)
  local argStr = flowArg or ""
  if (...) then
    for i, v in ipairs({
      ...
    }) do
      argStr = argStr .. tostring(v)
    end
  end
  local bLog = setdefault(G_LuaGameFlowEventDebug, VersionUtil and not VersionUtil.IsShipping())
  if bLog then
    logwarning("[LogGPGameFlow]LuaGameFlowEvent:Invoke() ", self.MdlName, self.EvtName, argStr, levelUrl, flowName, destination, ...)
    logwarning("[LogGPGameFlow]LuaGameFlowEvent:", debug.traceback())
  end
  self:Super().Invoke(self, flowArg, ...)
  if DFMGameLoadingManager:EnableNewDFLoading() then
    if DFMGameLoadingManager:IsEnableSeamlessTravel(GetGameInstance()) and levelUrl ~= "" and not self:IsBlackListLoadingUrl(levelUrl) then
      GameFlowGraph.OnLuaGameFlowEvent(GetGameInstance(), self.MdlName, self.EvtName, argStr)
      return
    end
    if GPGameLoadingManager and GPGameLoadingDelegates and flowName and flowName ~= "" then
      self._cachedArgStr = argStr
      local curSetDestination = GPGameLoadingManager:GetPendingLoadDestination()
      if curSetDestination == EGPLoadingDestination.EGPLD_NONE then
        curSetDestination = EGPLoadingDestination.EGPLD_MainHall
      end
      destination = destination or curSetDestination
      GPGameLoadingDelegates.OnGPGameLoadingStart:Add(self.OnGPGameLoadingStart, self)
      GPGameLoadingDelegates.OnGPGameLoadingEnd:Add(self.OnGPGameLoadingEnd, self)
      GPGameLoadingManager.LoadingContext:UpdateLoadingDestination(destination)
      if flowName == "TransitionLobby" then
        GPGameLoadingManager.LoadingContext:UpdateIsHallTransition(true)
      end
      GPGameLoadingManager:LoadingToLevel(flowName, levelUrl)
      return
    end
  end
  GameFlowGraph.OnLuaGameFlowEvent(GetGameInstance(), self.MdlName, self.EvtName, argStr)
end

-- Original source @LuaGameFlowEvent.lua, lines 79-87.
-- First live path: PRIMARY._G[string:LuaGameFlowEvent][string:OnGPGameLoadingStart]
LuaGameFlowEvent.LuaGameFlowEvent_OnGPGameLoadingStart = function(self)
  logwarning("[LogGPGameFlow]LuaGameFlowEvent:OnGPGameLoadingStart()", self.MdlName, self.EvtName, self._cachedArgStr)
  if GPGameLoadingDelegates then
    GPGameLoadingDelegates.OnGPGameLoadingStart:Remove(self.OnGPGameLoadingStart, self)
    GPGameLoadingDelegates.OnGPGameLoadingEnd:Remove(self.OnGPGameLoadingEnd, self)
  end
  GameFlowGraph.OnLuaGameFlowEvent(GetGameInstance(), self.MdlName, self.EvtName, self._cachedArgStr)
end

-- Original source @LuaGameFlowEvent.lua, lines 89-95.
-- First live path: PRIMARY._G[string:LuaGameFlowEvent][string:OnGPGameLoadingEnd]
LuaGameFlowEvent.LuaGameFlowEvent_OnGPGameLoadingEnd = function(self)
  logwarning("[LogGPGameFlow]LuaGameFlowEvent:OnGPGameLoadingEnd()", self.MdlName, self.EvtName)
  if GPGameLoadingDelegates then
    GPGameLoadingDelegates.OnGPGameLoadingStart:Remove(self.OnGPGameLoadingStart, self)
    GPGameLoadingDelegates.OnGPGameLoadingEnd:Remove(self.OnGPGameLoadingEnd, self)
  end
end

-- Original source @LuaGameFlowEvent.lua, lines 98-100.
-- First live path: PRIMARY._G[string:LuaGameFlowEvent][string:IsBlackListLoadingUrl]
LuaGameFlowEvent.LuaGameFlowEvent_IsBlackListLoadingUrl = function(self, inUrl)
  return table.contains(GGameLevelUrl, inUrl)
end

return LuaGameFlowEvent
