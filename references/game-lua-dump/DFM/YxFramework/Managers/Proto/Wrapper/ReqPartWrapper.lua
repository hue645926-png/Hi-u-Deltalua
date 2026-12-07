-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.Wrapper.ReqPartWrapper
-- Debug sources: @ReqPartWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReqPartWrapper = {}

-- Original source @ReqPartWrapper.lua, lines 27-50.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartWrapper][string:Ctor]
ReqPartWrapper.Ctor = function(self, reqIns, partParam)
  assertlog(reqIns, "分段拉取的协议不允许为空")
  partParam = partParam or {}
  self.start_index = partParam.start_index or DefaultPartProtoStartIndex
  self.get_num = partParam.get_num or DefaultPartProtoGetNum
  self.time = partParam.time or DefaultPartProtoStartTime
  self.reqIns = reqIns
  self.Events = {
    evtOnPartFetchRes = LuaEvent:NewIns("ReqPartWrapper.evtOnPartFetchRes", false),
    evtOnPartFetchSuccess = LuaEvent:NewIns("ReqPartWrapper.evtOnPartFetchSuccess", false),
    evtOnPartFetchFailure = LuaEvent:NewIns("ReqPartWrapper.evtOnPartFetchFailure", false)
  }
  if partParam.fOnPartResCallback then
    self.Events.evtOnPartFetchRes:Bind(partParam.fOnPartResCallback)
  end
  if partParam.fOnSuccessCallback then
    self.Events.evtOnPartFetchSuccess:Bind(partParam.fOnSuccessCallback)
  end
  if partParam.fOnFailureCallback then
    self.Events.evtOnPartFetchFailure:Bind(partParam.fOnFailureCallback)
  end
end

-- Original source @ReqPartWrapper.lua, lines 52-78.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartWrapper][string:PartRequest]
ReqPartWrapper.PartRequest = function(self, sendParam)
  local function fOnPartProtoRes(res)
    self.time = self.time + 1
    
    self.Events.evtOnPartFetchRes:Invoke(res, self)
    if res.result == 0 then
      if res.is_finish then
        self.Events.evtOnPartFetchSuccess:Invoke(self.time)
      elseif self.get_num ~= 0 then
        self:PartRequest(sendParam)
      end
    else
      self.Events.evtOnPartFetchFailure:Invoke(self.time)
    end
    if res.is_finish then
      self:Reset()
    end
  end

  if self.reqIns then
    self.reqIns.start_index = self.start_index + self.get_num * self.time
    self.reqIns.get_num = self.get_num
    self.reqIns:Request(fOnPartProtoRes, sendParam)
  else
    logwarning("ReqPartWrapper:PartRequest(sendParam) has stoped, reqIns is nil")
  end
end

-- Original source @ReqPartWrapper.lua, lines 80-92.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartWrapper][string:Reset]
ReqPartWrapper.Reset = function(self)
  self.reqIns = nil
  self.start_index = DefaultPartProtoStartIndex
  self.get_num = DefaultPartProtoGetNum
  self.time = DefaultPartProtoStartTime
  if self.Events then
    for _, evt in pairs(self.Events) do
      if not hasdestroy(evt) and evt:IsOwnerAlive() then
        evt:RemoveAllListener()
      end
    end
  end
end

-- Original source @ReqPartWrapper.lua, lines 94-103.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartWrapper][string:Destroy]
ReqPartWrapper.Destroy = function(self)
  if self.Events then
    for _, evt in pairs(self.Events) do
      if not hasdestroy(evt) and evt:IsOwnerAlive() then
        evt:RemoveAllListener()
      end
      evt:Release()
    end
  end
end

return ReqPartWrapper
