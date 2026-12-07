-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.SubscribeServer
-- Debug sources: @SubscribeServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubscribeServer = {}

-- Original source @SubscribeServer.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:Ctor]
SubscribeServer.Ctor = function(self)
end

-- Original source @SubscribeServer.lua, lines 29-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:OnInitServer]
SubscribeServer.OnInitServer = function(self)
  self.evtOnCheckGameEvent = LuaEvent:NewIns("evtOnCheckGameEvent")
  self.evtOnSubscribeGameEvent = LuaEvent:NewIns("evtOnSubscribeGameEvent")
  self.evtOnSubscribeOpenLinkEvent = LuaEvent:NewIns("evtOnSubscribeOpenLinkEvent")
  self._csPlayerCheckGameCenterSubscriptionStatusReq = pb.CSPlayerCheckGameCenterSubscriptionStatusReq:New()
  self._csPlayerSubscribeGameCenterReq = pb.CSPlayerSubscribeGameCenterReq:New()
  self._csPlayerGetGameCenterSubscriptionOpenLinkReq = pb.CSPlayerGetGameCenterSubscriptionOpenLinkReq:New()
  self._checkTimers = {}
end

-- Original source @SubscribeServer.lua, lines 40-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:OnDestroyServer]
SubscribeServer.OnDestroyServer = function(self)
  self.evtOnCheckGameEvent = nil
  self.evtOnSubscribeGameEvent = nil
  self.evtOnSubscribeOpenLinkEvent = nil
  self._csPlayerCheckGameCenterSubscriptionStatusReq = nil
  self._csPlayerSubscribeGameCenterReq = nil
  self._csPlayerGetGameCenterSubscriptionOpenLinkReq = nil
  self._checkTimers = nil
end

-- Original source @SubscribeServer.lua, lines 52-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:ReqCheckGameCenterSubscriptionStatus]
SubscribeServer.ReqCheckGameCenterSubscriptionStatus = function(self, eventID)
  if self._csPlayerCheckGameCenterSubscriptionStatusReq and eventID then
    loginfo("SubscribeServer ReqCheckGameCenterSubscriptionStatus event_ID " .. eventID)
    self._csPlayerCheckGameCenterSubscriptionStatusReq.event_id = eventID
    self._csPlayerCheckGameCenterSubscriptionStatusReq:Request(function(res)
      self:OnResCheckGameCenterSubscriptionStatus(res)
    end, {bNeedResendAfterReconnected = true})
    if Timer then
      self._checkTimers[eventID] = Timer.DelayCall(1.5, function()
        loginfo("SubscribeServer ReqCheckGameCenterSubscriptionStatus overtime event_ID " .. eventID)
        self:ReqCheckGameCenterSubscriptionStatus(eventID)
      end)
    end
  else
    logwarning("SubscribeServer ReqCheckGameCenterSubscriptionStatus event_ID or _csPlayerCheckGameCenterSubscriptionStatusReq is nil")
  end
end

-- Original source @SubscribeServer.lua, lines 76-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:OnResCheckGameCenterSubscriptionStatus]
SubscribeServer.OnResCheckGameCenterSubscriptionStatus = function(self, res)
  if res then
    if self.evtOnCheckGameEvent then
      if res.event_id then
        loginfo("SubscribeServer OnResCheckGameCenterSubscriptionStatus event_ID " .. res.event_id)
      else
        logwarning("SubscribeServer OnResCheckGameCenterSubscriptionStatus event_ID is nil")
      end
      self.evtOnCheckGameEvent:Invoke(res)
    end
    if res.event_id and self._checkTimers[res.event_id] then
      if Timer then
        Timer.CancelDelay(self._checkTimers[res.event_id])
      end
      self._checkTimers[res.event_id] = nil
    end
  end
end

-- Original source @SubscribeServer.lua, lines 98-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:ReqPlayerSubscribeGameCenter]
SubscribeServer.ReqPlayerSubscribeGameCenter = function(self, eventID)
  if self._csPlayerSubscribeGameCenterReq and eventID then
    loginfo("SubscribeServer ReqPlayerSubscribeGameCenter event_ID " .. eventID)
    self._csPlayerSubscribeGameCenterReq.event_id = eventID
    self._csPlayerSubscribeGameCenterReq:Request(function(res)
      self:OnResPlayerSubscribeGameCenter(res)
    end, {bNeedResendAfterReconnected = true})
  else
    logwarning("SubscribeServer ReqPlayerSubscribeGameCenter event_ID or _csPlayerSubscribeGameCenterReq is nil")
  end
end

-- Original source @SubscribeServer.lua, lines 114-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:OnResPlayerSubscribeGameCenter]
SubscribeServer.OnResPlayerSubscribeGameCenter = function(self, res)
  if res and self.evtOnSubscribeGameEvent then
    if res.event_id then
      loginfo("SubscribeServer OnResPlayerSubscribeGameCenter event_ID " .. res.event_id)
    else
      logwarning("SubscribeServer OnResPlayerSubscribeGameCenter event_ID is nil")
    end
    self.evtOnSubscribeGameEvent:Invoke(res)
  end
end

-- Original source @SubscribeServer.lua, lines 130-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:OnCSPlayerInfoSubscriptionReportReq]
SubscribeServer.OnCSPlayerInfoSubscriptionReportReq = function(self, eventID)
  local PlayerInfoSubscriptionFlow = pb.PlayerInfoSubscriptionFlow:New()
  if PlayerInfoSubscriptionFlow then
    loginfo("OnCSPlayerInfoSubscriptionReportReq event_ID " .. eventID)
    PlayerInfoSubscriptionFlow.EventId = eventID
    LogAnalysisTool.AddTglog(PlayerInfoSubscriptionFlow)
  end
end

-- Original source @SubscribeServer.lua, lines 141-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:ReqPlayerGetGameCenterSubscriptionOpenLink]
SubscribeServer.ReqPlayerGetGameCenterSubscriptionOpenLink = function(self, eventID)
  if self._csPlayerGetGameCenterSubscriptionOpenLinkReq and eventID then
    loginfo("SubscribeServer ReqPlayerGetGameCenterSubscriptionOpenLink event_ID " .. eventID)
    self._csPlayerGetGameCenterSubscriptionOpenLinkReq.event_id = eventID
    self._csPlayerGetGameCenterSubscriptionOpenLinkReq:Request(function(res)
      self:OnResPlayerGetGameCenterSubscriptionOpenLink(res)
    end, {bNeedResendAfterReconnected = true})
  else
    logwarning("SubscribeServer ReqPlayerGetGameCenterSubscriptionOpenLink event_ID or _csPlayerGetGameCenterSubscriptionOpenLinkReq is nil")
  end
end

-- Original source @SubscribeServer.lua, lines 157-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.SubscribeServer][string:OnResPlayerGetGameCenterSubscriptionOpenLink]
SubscribeServer.OnResPlayerGetGameCenterSubscriptionOpenLink = function(self, res)
  if res and self.evtOnSubscribeOpenLinkEvent then
    if res.event_id then
      loginfo("SubscribeServer OnResPlayerSubscribeGameCenter event_ID " .. res.event_id)
    else
      logwarning("SubscribeServer OnResPlayerSubscribeGameCenter event_ID is nil")
    end
    self.evtOnSubscribeOpenLinkEvent:Invoke(res)
  end
end

return SubscribeServer
