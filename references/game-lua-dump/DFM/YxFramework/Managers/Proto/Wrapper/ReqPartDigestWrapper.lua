-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.Proto.Wrapper.ReqPartDigestWrapper
-- Debug sources: @ReqPartDigestWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReqPartDigestWrapper = {}

-- Original source @ReqPartDigestWrapper.lua, lines 27-33.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartDigestWrapper][string:Ctor]
ReqPartDigestWrapper.Ctor = function(self, reqIns, partParam)
  assertlog(reqIns, "分段拉取的协议不允许为空")
  partParam = partParam or {}
  self.start_digest = partParam.start_digest or DefaultPartDigest
  self.maxSendTime = partParam.maxSendTime or DefaultMaxPartProtoTime
  ReqPartWrapper.Ctor(self, reqIns, partParam)
end

-- Original source @ReqPartDigestWrapper.lua, lines 35-65.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartDigestWrapper][string:PartRequest]
ReqPartDigestWrapper.PartRequest = function(self, sendParam)
  local function fOnPartProtoRes(res)
    self.time = self.time + 1
    
    self.Events.evtOnPartFetchRes:Invoke(res, self)
    if self.time > self.maxSendTime then
      self.Events.evtOnPartFetchFailure:Invoke(res)
      self:Reset()
    end
    if res.result == 0 then
      if res.finish then
        self.Events.evtOnPartFetchSuccess:Invoke(res)
      else
        self.start_digest = res.new_sync_digest
        if self.start_digest ~= "" then
          self:PartRequest(sendParam)
        end
      end
    else
      self.Events.evtOnPartFetchFailure:Invoke(res)
    end
    if res.finish then
      self:Reset()
    end
  end

  if self.reqIns then
    self.reqIns.sync_digest = self.start_digest
    self.reqIns:Request(fOnPartProtoRes, sendParam)
  else
    logwarning("ReqPartDigestWrapper:PartRequest(sendParam) has stoped, reqIns is nil")
  end
end

-- Original source @ReqPartDigestWrapper.lua, lines 67-70.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.Proto.Wrapper.ReqPartDigestWrapper][string:Reset]
ReqPartDigestWrapper.Reset = function(self)
  ReqPartWrapper.Reset(self)
  self.start_digest = DefaultPartDigest
end

return ReqPartDigestWrapper
