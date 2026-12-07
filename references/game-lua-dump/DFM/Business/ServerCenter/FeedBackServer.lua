-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.FeedBackServer
-- Debug sources: @FeedBackServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FeedBackServer = {}

-- Original source @FeedBackServer.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FeedBackServer][string:Ctor]
FeedBackServer.Ctor = function(self)
  self.Events = {
    evtGetFeedbackLogUploadParams = LuaEvent:NewIns("FeedBackServer.evtGetFeedbackLogUploadParams"),
    evtSubmitFeedback = LuaEvent:NewIns("FeedBackServer.evtSubmitFeedback")
  }
  self._pendingSubmitMap = {}
end

-- Original source @FeedBackServer.lua, lines 46-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FeedBackServer][string:OnInitServer]
FeedBackServer.OnInitServer = function(self)
  self._csPlayerInfoGetFeedbackLogUploadParams = pb.CSPlayerInfoGetFeedbackLogUploadParamsReq:New()
  self._csPlayerInfoSubmitFeedback = pb.CSPlayerInfoSubmitFeedbackReq:New()
  UUploadToolsModuleDelegates.Get(GetWorld()).OnUploadFinish:Add(self._OnFeedbackLogUploadFinish, self)
end

-- Original source @FeedBackServer.lua, lines 53-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FeedBackServer][string:OnDestroyServer]
FeedBackServer.OnDestroyServer = function(self)
  self._csPlayerInfoGetFeedbackLogUploadParams = nil
  self._csPlayerInfoSubmitFeedback = nil
  self._pendingSubmitMap = {}
  UUploadToolsModuleDelegates.Get(GetWorld()).OnUploadFinish:Remove(self._OnFeedbackLogUploadFinish, self)
end

-- Original source @FeedBackServer.lua, lines 61-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FeedBackServer][string:GetFeedbackLogUploadParams]
FeedBackServer.GetFeedbackLogUploadParams = function(self)
  if self._csPlayerInfoGetFeedbackLogUploadParams then
    self._csPlayerInfoGetFeedbackLogUploadParams:Request(function(res)
      loginfo("FeedBackServer GetFeedbackLogUploadParams callback result:", res.result, " bucket:", res.bucket_name_app_id, " region:", res.region, " upload_path:", res.upload_path)
      self.Events.evtGetFeedbackLogUploadParams:Invoke(res.result, res.bucket_name_app_id, res.region, res.tmp_secret_id, res.tmp_secret_key, res.session_token, res.upload_path)
    end, {bNeedResendAfterReconnected = false, iDefaultSendNum = 0})
  else
    logwarning("FeedBackServer GetFeedbackLogUploadParams _csPlayerInfoGetFeedbackLogUploadParams is nil")
  end
end

-- Original source @FeedBackServer.lua, lines 79-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FeedBackServer][string:SubmitFeedback]
FeedBackServer.SubmitFeedback = function(self, params)
  if not (self._csPlayerInfoSubmitFeedback and params and params.feedback_type) or not params.problem_desc then
    logwarning("FeedBackServer SubmitFeedback _csPlayerInfoSubmitFeedback is nil or required params missing")
    return
  end
  loginfo("FeedBackServer SubmitFeedback feedback_type:", params.feedback_type, " problem_type:", params.problem_type, " problem_desc:", params.problem_desc)
  local req = self._csPlayerInfoSubmitFeedback
  req.feedback_type = params.feedback_type
  req.problem_type = params.problem_type or ""
  req.problem_desc = params.problem_desc
  req.log_upload_url = params.log_upload_url or ""
  req.room_id = params.room_id or ""
  req.openid = params.openid or ""
  req.area_id = params.area_id or ""
  req.mode_id = params.mode_id or ""
  req.map_id = params.map_id or ""
  req.match_duration = params.match_duration or 0
  req.hero_used = params.hero_used or ""
  req.match_time = params.match_time or 0
  req.log_upload_status = params.log_upload_status or 0
  req.device_model = params.device_model or ""
  req.os_type = params.os_type or ""
  req.os_version = params.os_version or ""
  req.cpu_model = params.cpu_model or ""
  req.cpu_cores = params.cpu_cores or 0
  req.ram_size_mb = params.ram_size_mb or 0
  req.storage_size_mb = params.storage_size_mb or 0
  req.screen_resolution = params.screen_resolution or ""
  req.network_type = params.network_type or ""
  req.network_band = params.network_band or ""
  req.app_arch = params.app_arch or ""
  req.app_version = params.app_version or ""
  req.gpu_model = params.gpu_model or ""
  req:Request(function(res)
    loginfo("FeedBackServer SubmitFeedback callback feedback_type:", params.feedback_type, " result:", res.result)
    self.Events.evtSubmitFeedback:Invoke(res.result)
  end, {bNeedResendAfterReconnected = true})
end

-- Original source @FeedBackServer.lua, lines 132-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FeedBackServer][string:SubmitFeedbackWithLog]
FeedBackServer.SubmitFeedbackWithLog = function(self, isUploadLog, params)
  loginfo("FeedBackServer SubmitFeedbackWithLog isUploadLog:", isUploadLog, " feedback_type:", params.feedback_type)
  if isUploadLog then
    if self._csPlayerInfoGetFeedbackLogUploadParams then
      self._csPlayerInfoGetFeedbackLogUploadParams:Request(function(res)
        loginfo("FeedBackServer SubmitFeedbackWithLog GetFeedbackLogUploadParams result:", res.result, " bucket:", res.bucket_name_app_id, " upload_path:", res.upload_path)
        if res.result == 0 then
          local uploadPath = res.upload_path
          self:GenerateUploadPath(res, params)
          self._pendingSubmitMap[uploadPath] = params
          local UploadFileNtf = FUploadFileNtf()
          UploadFileNtf.bucket_name_app_id = res.bucket_name_app_id
          UploadFileNtf.region = res.region
          UploadFileNtf.secret_id = res.tmp_secret_id
          UploadFileNtf.secret_key = res.tmp_secret_key
          UploadFileNtf.session_token = res.session_token
          UploadFileNtf.upload_path = uploadPath
          UploadFileNtf.size_limit = 1073741824
          UUploadToolsModuleBPTools.UploadZippedFile(UploadFileNtf, EUploadFileType.LogAndDump)
        else
          logerror("FeedBackServer SubmitFeedbackWithLog GetFeedbackLogUploadParams failed, result:", res.result)
          params.log_upload_status = 2
          self:SubmitFeedback(params)
        end
      end, {bNeedResendAfterReconnected = false, iDefaultSendNum = 0})
    else
      logwarning("FeedBackServer SubmitFeedbackWithLog _csPlayerInfoGetFeedbackLogUploadParams is nil, submit without log")
      params.log_upload_status = 2
      self:SubmitFeedback(params)
    end
  else
    params.log_upload_status = 0
    self:SubmitFeedback(params)
  end
end

-- Original source @FeedBackServer.lua, lines 204-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FeedBackServer][string:FeedbackFlowReq]
FeedBackServer.FeedbackFlowReq = function(self, feedbackType, media, isUploadLog, confirm)
  local feedbackFlow = pb.FeedbackFlow:New()
  if feedbackFlow then
    feedbackFlow.FeedbackType = feedbackType or 0
    feedbackFlow.Media = media or 0
    feedbackFlow.Log = isUploadLog and 1 or 0
    feedbackFlow.Confirm = confirm or EFeedbackFlowConfirm.OtherFail
    loginfo("FeedBackServer FeedbackFlowReq FeedbackType:", feedbackFlow.FeedbackType, " Log:", feedbackFlow.Log, " Confirm:", feedbackFlow.Confirm)
    LogAnalysisTool.AddTglog(feedbackFlow)
  else
    logwarning("FeedBackServer FeedbackFlowReq feedbackFlow is nil")
  end
end

-- Original source @FeedBackServer.lua, lines 222-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.FeedBackServer][string:GenerateUploadPath]
FeedBackServer.GenerateUploadPath = function(self, res, params)
  local upload_url = ""
  if IsBuildRegionCN() then
    upload_url = string.format("https://%s.cos-internal.%s.tencentcos.cn/%s", res.bucket_name_app_id, res.region, res.upload_path)
  end
  loginfo("FeedBackServer GenerateUploadPath upload_url:", upload_url)
  params.log_upload_url = upload_url
end

return FeedBackServer
