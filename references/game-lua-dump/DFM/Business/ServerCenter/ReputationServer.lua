-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.ReputationServer
-- Debug sources: @ReputationServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ReputationServer = {}

-- Original source @ReputationServer.lua, lines 10-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReputationServer][string:Ctor]
ReputationServer.Ctor = function(self)
  self.Events = {
    evtBasicDataReqSucceed = LuaEvent:NewIns("FrontEndChatServer.evtBasicDataReqSucceed"),
    evtHistoryDataReqSucceed = LuaEvent:NewIns("FrontEndChatServer.evtHistoryDataReqSucceed"),
    evtRatingDataReqSucceed = LuaEvent:NewIns("FrontEndChatServer.evtRatingDataReqSucceed")
  }
  self._ReputationBasicDataStruct = ReputationBasicData:NewIns()
end

-- Original source @ReputationServer.lua, lines 22-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReputationServer][string:ReqReputationBasicData]
ReputationServer.ReqReputationBasicData = function(self)
  local function OnCSGetReputationInfoReq(res)
    if res and res.result == 0 then
      self._ReputationBasicDataStruct:InitReputationBasicData(res)
      
      self.Events.evtBasicDataReqSucceed:Invoke(self:GetBasicData())
    end
  end

  local req = pb.CSGetReputationInfoReq:New()
  req:Request(OnCSGetReputationInfoReq, {bShowErrTip = false})
end

-- Original source @ReputationServer.lua, lines 35-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReputationServer][string:ReqReputationHistoryData]
ReputationServer.ReqReputationHistoryData = function(self)
  local function OCSGetReputationHistoryReq(res)
    if res and res.result == 0 then
      self._ReputationBasicDataStruct:InitHistoryData(res)
      
      self.Events.evtHistoryDataReqSucceed:Invoke(self:GetHistoryData())
    end
  end

  local req = pb.CSGetReputationHistoryReq:New()
  req:Request(OCSGetReputationHistoryReq, {bShowErrTip = false})
end

-- Original source @ReputationServer.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReputationServer][string:ReqRatingData]
ReputationServer.ReqRatingData = function(self)
  self.Events.evtRatingDataReqSucceed:Invoke(self:GetRatingData())
end

-- Original source @ReputationServer.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReputationServer][string:GetBasicData]
ReputationServer.GetBasicData = function(self)
  return self._ReputationBasicDataStruct:GetAllBasicData()
end

-- Original source @ReputationServer.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReputationServer][string:GetHistoryData]
ReputationServer.GetHistoryData = function(self)
  return self._ReputationBasicDataStruct:GetHistoryData()
end

-- Original source @ReputationServer.lua, lines 60-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.ReputationServer][string:GetRatingData]
ReputationServer.GetRatingData = function(self)
  return self._ReputationBasicDataStruct:GetRatingData()
end

return ReputationServer
