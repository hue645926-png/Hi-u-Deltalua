-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.ServerCenter.CAPTCHAServer
-- Debug sources: @CAPTCHAServer.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CAPTCHAServer = {}

-- Original source @CAPTCHAServer.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CAPTCHAServer][string:Ctor]
CAPTCHAServer.Ctor = function(self)
end

-- Original source @CAPTCHAServer.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CAPTCHAServer][string:OnInitServer]
CAPTCHAServer.OnInitServer = function(self)
  self._csClientVerificationCodeSkipReq = pb.CSClientVerificationCodeSkipReq:New()
  self._csSendVerificationCodeTokenReq = pb.CSSendVerificationCodeTokenReq:New()
end

-- Original source @CAPTCHAServer.lua, lines 30-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CAPTCHAServer][string:OnDestroyServer]
CAPTCHAServer.OnDestroyServer = function(self)
  self._csClientVerificationCodeSkipReq = nil
  self._csSendVerificationCodeTokenReq = nil
end

-- Original source @CAPTCHAServer.lua, lines 42-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CAPTCHAServer][string:VerificationCodeSkipReq]
CAPTCHAServer.VerificationCodeSkipReq = function(self, reason, captcha_window_duration, skip_stage, network_status, client_window_size, trigger_scene)
  if self._csClientVerificationCodeSkipReq and reason then
    loginfo("CAPTCHAServer VerificationCodeSkipReq reason ", reason, " captcha_window_duration ", captcha_window_duration, " skip_stage ", skip_stage, " network_status ", network_status, " client_window_size ", client_window_size, " trigger_scene ", trigger_scene)
    self._csClientVerificationCodeSkipReq.reason = reason
    self._csClientVerificationCodeSkipReq.captcha_window_duration = captcha_window_duration
    self._csClientVerificationCodeSkipReq.skip_stage = skip_stage
    self._csClientVerificationCodeSkipReq.network_status = network_status
    self._csClientVerificationCodeSkipReq.client_window_size = client_window_size
    self._csClientVerificationCodeSkipReq.trigger_scene = trigger_scene
    self._csClientVerificationCodeSkipReq:Request(function(res)
      loginfo("CAPTCHAServer VerificationCodeSkipReq callback", res.result)
    end, {bNeedResendAfterReconnected = true})
  else
    logwarning("CAPTCHAServer VerificationCodeSkipReq reason or _csClientVerificationCodeSkipReq is nil")
  end
end

-- Original source @CAPTCHAServer.lua, lines 73-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CAPTCHAServer][string:SendVerificationCodeTokenReq]
CAPTCHAServer.SendVerificationCodeTokenReq = function(self, appid, token, rand_str, user_ip, need_get_captcha_time, extra_data, captcha_window_duration, trigger_scene, client_language)
  if self._csSendVerificationCodeTokenReq and appid and token and rand_str and user_ip and need_get_captcha_time and extra_data then
    loginfo("CAPTCHAServer SendVerificationCodeTokenReq appid ", appid, " token ", token, " rand_str ", rand_str, " user_ip ", user_ip, " need_get_captcha_time ", need_get_captcha_time, " extra_data ", extra_data, " captcha_window_duration ", captcha_window_duration, " trigger_scene ", trigger_scene, " client_language ", client_language)
    self._csSendVerificationCodeTokenReq.appid = appid
    self._csSendVerificationCodeTokenReq.token = token
    self._csSendVerificationCodeTokenReq.rand_str = rand_str
    self._csSendVerificationCodeTokenReq.user_ip = user_ip
    self._csSendVerificationCodeTokenReq.need_get_captcha_time = need_get_captcha_time
    self._csSendVerificationCodeTokenReq.extra_data = extra_data
    self._csSendVerificationCodeTokenReq.captcha_window_duration = captcha_window_duration
    self._csSendVerificationCodeTokenReq.trigger_scene = trigger_scene
    self._csSendVerificationCodeTokenReq.client_language = client_language
    self._csSendVerificationCodeTokenReq:Request(function(res)
      loginfo("CAPTCHAServer SendVerificationCodeTokenReq appid callback ", appid, " result ", res.result)
    end, {bNeedResendAfterReconnected = true})
  else
    logwarning("CAPTCHAServer SendVerificationCodeTokenReq appid or _csSendVerificationCodeTokenReq is nil")
  end
end

-- Original source @CAPTCHAServer.lua, lines 103-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.ServerCenter.CAPTCHAServer][string:VerificationCodeStatusFlowReq]
CAPTCHAServer.VerificationCodeStatusFlowReq = function(self, VerifyStatus, CaptchaWindowDuration, TriggerScene, ClientLanguage, DeviceId)
  local VerificationCodeStatusFlow = pb.VerificationCodeStatusFlow:New()
  if VerificationCodeStatusFlow then
    loginfo("VerificationCodeStatusFlow VerifyStatus ", VerifyStatus, " CaptchaWindowDuration ", CaptchaWindowDuration, " TriggerScene ", TriggerScene, " ClientLanguage ", ClientLanguage, " DeviceId ", DeviceId)
    VerificationCodeStatusFlow.VerifyStatus = VerifyStatus
    VerificationCodeStatusFlow.CaptchaWindowDuration = CaptchaWindowDuration
    VerificationCodeStatusFlow.TriggerScene = TriggerScene
    VerificationCodeStatusFlow.ClientLanguage = ClientLanguage
    VerificationCodeStatusFlow.DeviceId = DeviceId or ""
    LogAnalysisTool.AddTglog(VerificationCodeStatusFlow)
  end
end

return CAPTCHAServer
