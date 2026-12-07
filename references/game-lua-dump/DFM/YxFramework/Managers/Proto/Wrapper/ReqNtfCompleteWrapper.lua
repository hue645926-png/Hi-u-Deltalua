-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.Wrapper.ReqNtfCompleteWrapper
-- Debug sources: @ReqNtfCompleteWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReqNtfCompleteWrapper = {}

-- Original source @ReqNtfCompleteWrapper.lua, lines 27-60.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqNtfCompleteWrapper][string:Ctor]
ReqNtfCompleteWrapper.Ctor = function(self, reqIns, ntfCompleteParam)
  assertlog(reqIns, "请求指定Ntf拉取的协议不允许为空")
  ntfCompleteParam = ntfCompleteParam or {}
  self._ntfName = ntfCompleteParam.ntfName
  self._ntfHandleId = Facade.ProtoManager:AddNtfListener(ntfCompleteParam.ntfName, self._OnCompleteWrapperHandleNtf, self)
  self._ntfChecker = NtfChecker:NewIns(ntfCompleteParam.ntfName, self._ntfHandleId)
  self._ntfMaxWaitTime = ntfCompleteParam.ntfMaxWaitTime or DefaultNtfMaxWaitTime
  loginfo("[ ReqNtfCompleteWrapper ]------------------------------NtfChecker 准备开始", ntfCompleteParam.ntfName)
  self._ntfWaitTimerId = Timer.DelayCall(self._ntfMaxWaitTime, self.OnNtfCompleteTimeOut, self)
  self.time = DefaultNtfStartTime
  self.reqIns = reqIns
  self.Events = {
    evtOnHandleReqFetchRes = LuaEvent:NewIns("ReqNtfCompleteWrapper.evtOnHandleReqFetchRes", false),
    evtOnHandleNtfCallback = LuaEvent:NewIns("ReqNtfCompleteWrapper.evtOnHandleNtfCallback", false),
    evtOnPartFetchSuccess = LuaEvent:NewIns("ReqNtfCompleteWrapper.evtOnPartFetchSuccess", false),
    evtOnPartFetchFailure = LuaEvent:NewIns("ReqNtfCompleteWrapper.evtOnPartFetchFailure", false)
  }
  if ntfCompleteParam.fOnReqResCallback then
    self.Events.evtOnHandleReqFetchRes:Bind(ntfCompleteParam.fOnReqResCallback)
  end
  if ntfCompleteParam.fOnHandleNtfCallback then
    self.Events.evtOnHandleNtfCallback:Bind(ntfCompleteParam.fOnHandleNtfCallback)
  end
  if ntfCompleteParam.fOnSuccessCallback then
    self.Events.evtOnPartFetchSuccess:Bind(ntfCompleteParam.fOnSuccessCallback)
  end
  if ntfCompleteParam.fOnFailureCallback then
    self.Events.evtOnPartFetchFailure:Bind(ntfCompleteParam.fOnFailureCallback)
  end
end

-- Original source @ReqNtfCompleteWrapper.lua, lines 62-81.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqNtfCompleteWrapper][string:_OnCompleteWrapperHandleNtf]
ReqNtfCompleteWrapper.OnCompleteWrapperHandleNtf = function(self, ntfData)
  self.time = self.time + 1
  if self.time == 1 then
    local initMaxIdx = ntfData.max_index and ntfData.max_index or 1
    self._ntfChecker:SetMaxIdx(initMaxIdx)
  end
  loginfo("[ ReqNtfCompleteWrapper ]------------------------------NtfChecker  正在检查：", self._ntfName, " idx", ntfData.index, "maxidx", ntfData.max_index)
  local bComplete = self._ntfChecker:PostCheckIsComplete(ntfData.index)
  self.Events.evtOnHandleNtfCallback:Invoke(ntfData, self)
  if bComplete then
    Facade.ProtoManager:RemoveNtfListenerByHandleId(self._ntfHandleId)
    if self._ntfWaitTimerId then
      Timer.CancelDelay(self._ntfWaitTimerId)
    end
    self._ntfWaitTimerId = nil
    self.Events.evtOnPartFetchSuccess:Invoke(self.time, self)
    loginfo("[ ReqNtfCompleteWrapper ]------------------------------NtfChecker  完结撒花~ ", self._ntfName, " idx", ntfData.index, "maxidx", ntfData.max_index)
    self:Reset()
  end
end

-- Original source @ReqNtfCompleteWrapper.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqNtfCompleteWrapper][string:OnNtfCompleteTimeOut]
ReqNtfCompleteWrapper.OnNtfCompleteTimeOut = function(self)
  self.Events.evtOnPartFetchFailure:Invoke(self.time, self)
end

-- Original source @ReqNtfCompleteWrapper.lua, lines 87-99.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqNtfCompleteWrapper][string:NtfRequest]
ReqNtfCompleteWrapper.NtfRequest = function(self, sendParam)
  local function fOnReqProtoRes(res)
    self.Events.evtOnHandleReqFetchRes:Invoke(res, self)
    
    if res.result ~= 0 then
      self.Events.evtOnPartFetchFailure:Invoke(self.time, self)
    end
  end

  if self.reqIns then
    self.reqIns:Request(fOnReqProtoRes, sendParam)
  else
    logwarning("ReqNtfCompleteWrapper:NtfRequest(sendParam) has stoped, reqIns is nil")
  end
end

-- Original source @ReqNtfCompleteWrapper.lua, lines 101-120.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqNtfCompleteWrapper][string:Reset]
ReqNtfCompleteWrapper.Reset = function(self)
  self._ntfName = nil
  self._ntfHandleId = 0
  self._ntfChecker:Reset()
  self._ntfMaxWaitTime = DefaultNtfMaxWaitTime
  if self._ntfWaitTimerId then
    Timer.CancelDelay(self._ntfWaitTimerId)
  end
  self._ntfWaitTimerId = nil
  self.time = DefaultNtfStartTime
  self.reqIns = nil
  if self.Events then
    for _, evt in pairs(self.Events) do
      if not hasdestroy(evt) and evt:IsOwnerAlive() then
        evt:RemoveAllListener()
      end
    end
  end
end

-- Original source @ReqNtfCompleteWrapper.lua, lines 122-132.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqNtfCompleteWrapper][string:Destroy]
ReqNtfCompleteWrapper.Destroy = function(self)
  self._ntfChecker:Destroy()
  if self.Events then
    for _, evt in pairs(self.Events) do
      if not hasdestroy(evt) and evt:IsOwnerAlive() then
        evt:RemoveAllListener()
      end
      evt:Release()
    end
  end
end

return ReqNtfCompleteWrapper
