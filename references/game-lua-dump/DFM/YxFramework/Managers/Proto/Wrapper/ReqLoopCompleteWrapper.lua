-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper
-- Debug sources: @ReqLoopCompleteWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReqLoopCompleteWrapper = {}

-- Original source @ReqLoopCompleteWrapper.lua, lines 24-51.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper][string:Ctor]
ReqLoopCompleteWrapper.Ctor = function(self, reqIns, reqCompleteParam)
  assertlog(reqIns, "请求指定Loop拉取的协议不允许为空")
  reqCompleteParam = reqCompleteParam or {}
  self._reqLoopName = reqIns.__name
  self._reqLoopCountTime = reqCompleteParam.maxLoopCountTime or math.huge
  self._reqFlagChecker = FlagChecker:NewIns(self._reqLoopName)
  loginfo("[ ReqLoopCompleteWrapper ]------------------------------FlagChecker 准备开始", self._reqLoopName)
  self.time = DefaultReqStartTime
  self.reqIns = reqIns
  self.Events = {
    evtOnHandleReqFetchRes = LuaEvent:NewIns("ReqLoopCompleteWrapper.evtOnHandleReqFetchRes", false),
    evtOnPartFetchSuccess = LuaEvent:NewIns("ReqLoopCompleteWrapper.evtOnPartFetchSuccess", false),
    evtOnPartFetchFailure = LuaEvent:NewIns("ReqLoopCompleteWrapper.evtOnPartFetchFailure", false)
  }
  if reqCompleteParam.fOnReqResCallback then
    self.Events.evtOnHandleReqFetchRes:Bind(reqCompleteParam.fOnReqResCallback)
  end
  if reqCompleteParam.fOnSuccessCallback then
    self.Events.evtOnPartFetchSuccess:Bind(reqCompleteParam.fOnSuccessCallback)
  end
  if reqCompleteParam.fOnFailureCallback then
    self.Events.evtOnPartFetchFailure:Bind(reqCompleteParam.fOnFailureCallback)
  end
end

-- Original source @ReqLoopCompleteWrapper.lua, lines 53-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper][string:_OnCompleteWrapperHandleReqLoop]
ReqLoopCompleteWrapper.OnCompleteWrapperHandleReqLoop = function(self, resData)
  self.time = self.time + 1
  loginfo("[ ReqLoopCompleteWrapper ]------------------------------FlagChecker  正在检查：", self._reqLoopName, " 拉取次数 : ", self.time, ", flag : ", resData.end_flag)
  local bComplete = self._reqFlagChecker:PostCheckIsComplete(resData)
  if bComplete then
    self.Events.evtOnPartFetchSuccess:Invoke(self.time, self)
    loginfo("[ ReqLoopCompleteWrapper ]------------------------------FlagChecker  完结撒花~ ", self._reqLoopName, " 拉取次数 : ", self.time, ", flag : ", resData.end_flag)
    self:Reset()
  elseif self.time >= self._reqLoopCountTime then
    self:OnReqLoopCompleteTimeOut()
  else
    self:LoopRequest(self._reqSendParam)
  end
end

-- Original source @ReqLoopCompleteWrapper.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper][string:OnReqLoopCompleteTimeOut]
ReqLoopCompleteWrapper.OnReqLoopCompleteTimeOut = function(self)
  self.Events.evtOnPartFetchFailure:Invoke(self.time, self)
end

-- Original source @ReqLoopCompleteWrapper.lua, lines 75-89.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper][string:LoopRequest]
ReqLoopCompleteWrapper.LoopRequest = function(self, sendParam)
  self._reqSendParam = sendParam or {}

  local function fOnReqProtoRes(res)
    self.Events.evtOnHandleReqFetchRes:Invoke(res, self)
    if res.result ~= 0 then
      self.Events.evtOnPartFetchFailure:Invoke(self.time, self)
    end
    self:_OnCompleteWrapperHandleReqLoop(res)
  end

  if self.reqIns then
    self.reqIns:Request(fOnReqProtoRes, sendParam)
  else
    logwarning("ReqLoopCompleteWrapper:LoopRequest(sendParam) has stoped, reqIns is nil")
  end
end

-- Original source @ReqLoopCompleteWrapper.lua, lines 91-105.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper][string:Reset]
ReqLoopCompleteWrapper.Reset = function(self)
  self._reqLoopName = nil
  self._reqFlagChecker:Reset()
  self._reqSendParam = {}
  self.time = DefaultReqStartTime
  self.reqIns = nil
  if self.Events then
    for _, evt in pairs(self.Events) do
      if not hasdestroy(evt) and evt:IsOwnerAlive() then
        evt:RemoveAllListener()
      end
    end
  end
end

-- Original source @ReqLoopCompleteWrapper.lua, lines 107-117.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqLoopCompleteWrapper][string:Destroy]
ReqLoopCompleteWrapper.Destroy = function(self)
  self._reqFlagChecker:Destroy()
  if self.Events then
    for _, evt in pairs(self.Events) do
      if not hasdestroy(evt) and evt:IsOwnerAlive() then
        evt:RemoveAllListener()
      end
      evt:Release()
    end
  end
end

return ReqLoopCompleteWrapper
