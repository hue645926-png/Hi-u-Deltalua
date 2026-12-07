-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.Wrapper.ReqPartChunkedWrapper
-- Debug sources: @ReqPartChunkedWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReqPartChunkedWrapper = {}

-- Original source @ReqPartChunkedWrapper.lua, lines 24-30.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartChunkedWrapper][string:Ctor]
ReqPartChunkedWrapper.Ctor = function(self, reqIns, partParam)
  assertlog(reqIns, "分段拉取的协议不允许为空")
  partParam = partParam or {}
  self._reqID = partParam.reqID or DefaultReqID
  self._totalNum = DefaultTotalNum
  self._receiveds = {}
end

-- Original source @ReqPartChunkedWrapper.lua, lines 32-61.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartChunkedWrapper][string:PartRequest]
ReqPartChunkedWrapper.PartRequest = function(self, sendParam)
  local function fOnPartProtoRes(res)
    local bIsSameReq = self:_InternalIsSameReq(res)
    
    if not bIsSameReq then
      return
    end
    local bReceived, bFinish = self:_InternalFinishReq(res)
    if not bReceived then
      self.Events.evtOnPartFetchRes:Invoke(res, self)
    end
    if res.result == 0 then
      if bFinish then
        self:BroadcastReqPartChunkedFinish(res)
        self.Events.evtOnPartFetchSuccess:Invoke(res)
      end
    else
      self.Events.evtOnPartFetchFailure:Invoke(res)
    end
    if bFinish then
      self:Reset()
    end
  end

  if self.reqIns then
    self.reqIns.id = self._reqID
    self.reqIns:Request(fOnPartProtoRes, sendParam)
  else
    logwarning("ReqPartChunkedWrapper:PartRequest(sendParam) has stoped, reqIns is nil")
  end
end

-- Original source @ReqPartChunkedWrapper.lua, lines 63-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartChunkedWrapper][string:_InternalIsSameReq]
ReqPartChunkedWrapper.InternalIsSameReq = function(self, res)
  local reqID = -1
  if res and res.id then
    reqID = res.id
  end
  return reqID == self._reqID
end

-- Original source @ReqPartChunkedWrapper.lua, lines 72-113.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartChunkedWrapper][string:_InternalFinishReq]
ReqPartChunkedWrapper.InternalFinishReq = function(self, res)
  if res == nil or res.result ~= 0 then
    return true, false
  end
  local index = -1
  if res and res.index then
    index = res.index
  end
  local totalNum = DefaultTotalNum
  if res and res.total_num then
    totalNum = res.total_num
  end
  local bIsValid = totalNum >= StartIndex and totalNum <= MaxIndex
  bIsValid = bIsValid and index >= StartIndex and index <= MaxIndex
  if not bIsValid then
    return true, false
  end
  if self._totalNum == DefaultTotalNum then
    self._totalNum = totalNum
    self._receiveds = {}
  end
  loginfo("ReqPartChunkedWrapper:OnPartProtoRes(res) --- , Current received index: ", index, ", totalNum: ", totalNum, " self._reqID: ", self._reqID)
  local bReceived = true
  if not self._receiveds[index] then
    self._receiveds[index] = true
    bReceived = false
    loginfo("ReqPartChunkedWrapper:OnPartProtoRes(res), Current received index: ", index, ", totalNum: ", totalNum, " self._reqID: ", self._reqID)
  end
  local bFinish = true
  for i = StartIndex, self._totalNum do
    if not self._receiveds[i] then
      bFinish = false
      break
    end
  end
  loginfo("ReqPartChunkedWrapper:OnPartProtoRes(res) --- , Current received index: ", index, ", totalNum: ", totalNum, " self._reqID: ", self._reqID, " bFinish: ", bFinish)
  return bReceived, bFinish
end

-- Original source @ReqPartChunkedWrapper.lua, lines 115-122.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartChunkedWrapper][string:BroadcastReqPartChunkedFinish]
ReqPartChunkedWrapper.BroadcastReqPartChunkedFinish = function(self, res)
  local bIsValid = res ~= nil and res._header ~= nil and res._header.client_sequence_id ~= nil
  if not bIsValid then
    return
  end
  local seqId = res._header.client_sequence_id
  Facade.ProtoManager:BroadcastReqPartChunkedFinish(seqId)
end

-- Original source @ReqPartChunkedWrapper.lua, lines 124-129.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartChunkedWrapper][string:Reset]
ReqPartChunkedWrapper.Reset = function(self)
  ReqPartWrapper.Reset(self)
  self._reqID = DefaultReqID
  self._totalNum = DefaultTotalNum
  self._receiveds = {}
end

return ReqPartChunkedWrapper
