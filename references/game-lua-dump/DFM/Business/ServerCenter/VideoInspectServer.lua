-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.VideoInspectServer
-- Debug sources: @VideoInspectServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoInspectServer = {}

-- Original source @VideoInspectServer.lua, lines 7-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:Ctor]
VideoInspectServer.Ctor = function(self)
  self.redDotType = nil
  self.Events = {
    evtVideoInspectReddotChanged = LuaEvent:NewIns("evtVideoInspectReddotChanged")
  }
end

-- Original source @VideoInspectServer.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:OnInitServer]
VideoInspectServer.OnInitServer = function(self)
  Facade.ProtoManager:AddNtfListener("CSVideoInspectRedDotNtf", self.OnCSVideoInspectRedDotNtf, self)
end

-- Original source @VideoInspectServer.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:OnDestroyServer]
VideoInspectServer.OnDestroyServer = function(self)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
end

-- Original source @VideoInspectServer.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:_ApplyRedDotType].<upvalue:_IsValidRedDotType>
VideoInspectServer.ApplyRedDotType = function(redDotType)
  return redDotType == EVideoInspecRedVisible.kVideoInspecRedVisibleShow or redDotType == EVideoInspecRedVisible.kVideoInspecRedVisibleHide
end

-- Original source @VideoInspectServer.lua, lines 27-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:_ApplyRedDotType]
VideoInspectServer.ApplyRedDotType__L27_39 = function(self, redDotType)
  if not _IsValidRedDotType(redDotType) then
    logwarning("[VideoInspectRedDot] invalid redDotType:", redDotType)
    return
  end
  self.redDotType = redDotType
  loginfo("[VideoInspectRedDot] ApplyRedDotType:", redDotType)
  self.Events.evtVideoInspectReddotChanged:Invoke(redDotType)
  if rawget(Server, "ActivityServer") then
    Server.ActivityServer.Events.evtActivityUpdateRedDot:Invoke()
  end
end

-- Original source @VideoInspectServer.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:GetRedDotType]
VideoInspectServer.GetRedDotType = function(self)
  return self.redDotType
end

-- Original source @VideoInspectServer.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:FetchServerData]
VideoInspectServer.FetchServerData = function(self)
  self:GetVideoInspectRedDot()
end

-- Original source @VideoInspectServer.lua, lines 50-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:OnCSVideoInspectRedDotNtf]
VideoInspectServer.OnCSVideoInspectRedDotNtf = function(self, res)
  if not res or res.result ~= 0 then
    logwarning("[VideoInspectRedDot] Ntf failed, result:", res.result)
    return
  end
  self:_ApplyRedDotType(res.type)
end

-- Original source @VideoInspectServer.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:GetVideoInspectRedDot]
VideoInspectServer.GetVideoInspectRedDot = function(self)
  local req = pb.CSVideoInspectRedDotGetReq:New()
  req:Request(CreateCallBack(self._OnCSVideoInspectRedDotGetRes, self), {bNeedResendAfterReconnected = true})
end

-- Original source @VideoInspectServer.lua, lines 64-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:_OnCSVideoInspectRedDotGetRes]
VideoInspectServer.OnCSVideoInspectRedDotGetRes = function(self, res)
  if not res or res.result ~= 0 then
    if res then
      logwarning("[VideoInspectRedDot] GetRes failed, result:", res.result)
    end
    return
  end
  self:_ApplyRedDotType(res.vedio_inspect_reddot_status)
end

-- Original source @VideoInspectServer.lua, lines 74-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:SetVideoInspectRedDot]
VideoInspectServer.SetVideoInspectRedDot = function(self, redDotType)
  if not _IsValidRedDotType(redDotType) then
    logwarning("[VideoInspectRedDot] SetVideoInspectRedDot invalid type:", redDotType)
    return
  end
  local req = pb.CSVideoInspectRedDotSetReq:New()
  req.type = redDotType
  req:Request(CreateCallBack(self._OnCSVideoInspectRedDotSetRes, self, redDotType))
end

-- Original source @VideoInspectServer.lua, lines 85-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:_OnCSVideoInspectRedDotSetRes]
VideoInspectServer.OnCSVideoInspectRedDotSetRes = function(self, redDotType, res)
  if res then
    loginfo("[VideoInspectRedDot] SetRes result:", res.result)
    if res.result == 0 then
      self:_ApplyRedDotType(redDotType)
    end
  end
end

-- Original source @VideoInspectServer.lua, lines 95-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.VideoInspectServer][string:ReportVideoInspectFlow]
VideoInspectServer.ReportVideoInspectFlow = function(self)
  local flow = pb.VideoInspectFlow:New()
  LogAnalysisTool.AddTglog(flow)
  loginfo("ReportVideoInspectFlow")
end

return VideoInspectServer
