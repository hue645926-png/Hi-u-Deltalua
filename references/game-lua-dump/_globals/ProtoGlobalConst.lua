-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ProtoGlobalConst.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProtoGlobalConst = {}

-- Original source @ProtoGlobalConst.lua, lines 73-125.
-- First live path: PRIMARY._G[string:PbFuncTable][string:Request].<upvalue:PbRequest>
ProtoGlobalConst.PbFuncTable_Request = function(t, fCallback, sendParam)
  local defaultConfig = ProtoDefaultConfig.Request.Default
  local protoConfig = {}
  local protoName = t.__name
  if sendParam then
    sendParam.fCallback = fCallback
    sendParam.maxWaitTime = sendParam.maxWaitTime or DefaultMaxProtoSendWaitTime
    sendParam.bShowLoading = setdefault(sendParam.bShowLoading, true)
    sendParam.loadingDelay = sendParam.loadingDelay or DefaultMaxProtoSendWaitTime
    sendParam.bBuildEmptyRecv = setdefault(sendParam.bBuildEmptyRecv, true)
    sendParam.bShowErrTip = setdefault(sendParam.bShowErrTip, true)
    sendParam.iDefaultSendNum = setdefault(sendParam.iDefaultSendNum, DefaultMaxSendNum)
    sendParam.bNeedResendAfterReconnected = setdefault(sendParam.bNeedResendAfterReconnected, false)
    sendParam.bEnableHighFrequency = setdefault(sendParam.bEnableHighFrequency, false)
    sendParam.bIsLoopRequest = setdefault(sendParam.bIsLoopRequest, false)
    sendParam.bIsPartChunkedRequest = setdefault(sendParam.bIsPartChunkedRequest, false)
    sendParam.maxRemovePartChunkedRequestTime = setdefault(sendParam.maxRemovePartChunkedRequestTime, DefaultMaxRemovePartChunkedRequestTime)
    if sendParam.bIsGroupTask then
      local function GroupTaskCallback(res)
        Facade.ProtoManager:GroupRequestUnRegister(t, sendParam)
        
        fCallback(res)
      end
      
      sendParam.fCallback = GroupTaskCallback
      Facade.ProtoManager:GroupRequestRegister(t, sendParam)
    end
    return Facade.ProtoManager:LuaSendProto(t, sendParam)
  end
  if not ProtoDefaultConfig.Request[protoName] then
    protoConfig = ProtoDefaultConfig.Request.Default
  else
    protoConfig = ProtoDefaultConfig.Request[protoName]
  end
  sendParam = sendParam or {}
  sendParam.fCallback = fCallback
  sendParam.maxWaitTime = protoConfig.maxWaitTime or defaultConfig.maxWaitTime
  sendParam.bShowLoading = protoConfig.bShowLoading or defaultConfig.bShowLoading
  sendParam.loadingDelay = protoConfig.loadingDelay or defaultConfig.loadingDelay
  sendParam.bBuildEmptyRecv = protoConfig.bBuildEmptyRecv or defaultConfig.bBuildEmptyRecv
  sendParam.bShowErrTip = protoConfig.bShowErrTip or defaultConfig.bShowErrTip
  sendParam.iDefaultSendNum = protoConfig.iDefaultSendNum or defaultConfig.iDefaultSendNum
  sendParam.bNeedResendAfterReconnected = protoConfig.bNeedResendAfterReconnected or defaultConfig.bNeedResendAfterReconnected
  sendParam.bCanSendWhenDisconnect = protoConfig.bCanSendWhenDisconnect or defaultConfig.bCanSendWhenDisconnect
  sendParam.bEnableHighFrequency = protoConfig.bEnableHighFrequency
  sendParam.bIsLoopRequest = false
  sendParam.bIsGroupTask = false
  return Facade.ProtoManager:LuaSendProto(t, sendParam)
end

-- Original source @ProtoGlobalConst.lua, lines 127-129.
-- First live path: PRIMARY._G[string:PbFuncTable][string:Send]
ProtoGlobalConst.PbFuncTable_Send = function(proto, sendParam, fCallback)
  proto:Request(fCallback, sendParam)
end

-- Original source @ProtoGlobalConst.lua, lines 131-133.
-- First live path: PRIMARY._G[string:PbFuncTable][string:Request]
ProtoGlobalConst.PbFuncTable_Request__L131_133 = function(proto, fCallback, sendParam)
  return PbRequest(proto, fCallback, sendParam)
end

-- Original source @ProtoGlobalConst.lua, lines 135-143.
-- First live path: PRIMARY._G[string:PbFuncTable][string:PartRequest]
ProtoGlobalConst.PbFuncTable_PartRequest = function(proto, fCallback, sendParam, reqWrapperIns, partParam)
  partParam = partParam or {}
  partParam.fOnPartResCallback = fCallback
  sendParam.bEnableHighFrequency = true
  sendParam.bIsLoopRequest = true
  reqWrapperIns = reqWrapperIns or ReqPartWrapper:NewIns(proto, partParam)
  reqWrapperIns:PartRequest(sendParam)
  return reqWrapperIns
end

-- Original source @ProtoGlobalConst.lua, lines 145-152.
-- First live path: PRIMARY._G[string:PbFuncTable][string:NtfRequest]
ProtoGlobalConst.PbFuncTable_NtfRequest = function(proto, fCallback, sendParam, reqWrapperIns, ntfCompleteParam)
  ntfCompleteParam = ntfCompleteParam or {}
  ntfCompleteParam.fOnReqResCallback = fCallback
  ntfCompleteParam.ntfName = proto.__name
  reqWrapperIns = reqWrapperIns or ReqNtfCompleteWrapper:NewIns(proto, ntfCompleteParam)
  reqWrapperIns:NtfRequest(sendParam)
  return reqWrapperIns
end

-- Original source @ProtoGlobalConst.lua, lines 154-162.
-- First live path: PRIMARY._G[string:PbFuncTable][string:LoopRequest]
ProtoGlobalConst.PbFuncTable_LoopRequest = function(proto, fCallback, sendParam, reqWrapperIns, reqCompleteParam)
  reqCompleteParam = reqCompleteParam or {}
  reqCompleteParam.fOnReqResCallback = fCallback
  sendParam.bEnableHighFrequency = true
  sendParam.bIsLoopRequest = true
  reqWrapperIns = reqWrapperIns or ReqLoopCompleteWrapper:NewIns(proto, reqCompleteParam)
  reqWrapperIns:LoopRequest(sendParam)
  return reqWrapperIns
end

-- Original source @ProtoGlobalConst.lua, lines 164-175.
-- First live path: PRIMARY._G[string:PbFuncTable][string:PRequest]
ProtoGlobalConst.PbFuncTable_PRequest = function(proto, sendParam)
  return Promise:NewIns(function(resolve, reject)
    proto:Request(function(Res)
      resolve(Res)
    end, sendParam)
  end)
end

-- Original source @ProtoGlobalConst.lua, lines 177-206.
-- First live path: PRIMARY._G[string:PbFuncTable][string:SendNtf]
ProtoGlobalConst.PbFuncTable_SendNtf = function(proto, sendParam)
  if sendParam then
    sendParam.maxWaitTime = 0
    sendParam.bShowLoading = false
    sendParam.loadingDelay = 0
    sendParam.bBuildEmptyRecv = false
    sendParam.bShowErrTip = false
    sendParam.bEnableHighFrequency = sendParam.bEnableHighFrequency or false
    return Facade.ProtoManager:LuaSendProto(proto, sendParam)
  end
  local protoName = proto.__name
  local defaultConfig = ProtoDefaultConfig.SendNtf.Default
  local protoConfig = {}
  if not ProtoDefaultConfig.SendNtf[protoName] then
    protoConfig = ProtoDefaultConfig.SendNtf.Default
  else
    protoConfig = ProtoDefaultConfig.SendNtf[protoName]
  end
  local sendParam = {}
  sendParam.maxWaitTime = protoConfig.maxWaitTime or defaultConfig.maxWaitTime
  sendParam.bShowLoading = protoConfig.bShowLoading or defaultConfig.bShowLoading
  sendParam.loadingDelay = protoConfig.loadingDelay or defaultConfig.loadingDelay
  sendParam.bBuildEmptyRecv = protoConfig.bBuildEmptyRecv or defaultConfig.bBuildEmptyRecv
  sendParam.bShowErrTip = protoConfig.bShowErrTip or defaultConfig.bShowErrTip
  sendParam.bEnableHighFrequency = protoConfig.bEnableHighFrequency or defaultConfig.bEnableHighFrequency
  sendParam.bIsLoopRequest = false
  return Facade.ProtoManager:LuaSendProto(proto, sendParam)
end

-- Original source @ProtoGlobalConst.lua, lines 208-210.
-- First live path: PRIMARY._G[string:PbFuncTable][string:YieldSend]
ProtoGlobalConst.PbFuncTable_YieldSend = function(proto, sendParam)
  assert(false, "请勿调用协程收发包接口")
end

-- Original source @ProtoGlobalConst.lua, lines 223-237.
-- First live path: PRIMARY._G[string:JustForProtoNew]
ProtoGlobalConst.JustForProtoNew = function(Proto)
  local t = {
    __name = Proto.__name,
    __service = Proto.__service
  }
  t.Send = ProtoSend
  t.Request = ProtoRequest
  t.PartRequest = ProtoPartRequest
  t.NtfRequest = ProtoNtfRequest
  t.LoopRequest = ProtoLoopRequest
  t.PRequest = ProtoPRequest
  t.SendNtf = ProtoSendNtf
  t.YieldSend = ProtoYieldSend
  return t
end

return ProtoGlobalConst
