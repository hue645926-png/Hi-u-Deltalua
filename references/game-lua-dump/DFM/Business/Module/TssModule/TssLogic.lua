-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.TssModule.TssLogic
-- Debug sources: @TssLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TssLogic = {}

-- Original source @TssLogic.lua, lines 7-9.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:RemoveListener].<upvalue:log>
TssLogic.RemoveListener = function(...)
  loginfo("[TssLogic]", ...)
end

-- Original source @TssLogic.lua, lines 15-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:CallGameTssFunc]
TssLogic.CallGameTssFunc = function(funcName, ...)
  log("TssLogic.CallGameTssFunc", funcName)
  local gameTssIns = UGameTss.Get(GetGameInstance())
  if gameTssIns then
    local func = gameTssIns[funcName]
    if func then
      func(gameTssIns, ...)
    else
      log(funcName, "找不到方法")
    end
  else
    log("TssModule:Tss Error NogameTss")
  end
end

-- Original source @TssLogic.lua, lines 31-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:AddListener]
TssLogic.AddListener = function()
  log("TssLogic.AddListener")
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(this._OnRelayConnected)
  Facade.ProtoManager:AddNtfListener("CSAceAntiDataTransferNtf", this._OnRecvTssData)
  Server.AccountServer.Events.evtOnGetLightFeatureRes:AddListener(this._OnGetLightFeatureRes)
  Module.Login.Config.Events.evtOnSetServiceAgree:AddListener(this._OnSetServiceAgree)
end

-- Original source @TssLogic.lua, lines 41-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:_OnRecvTssData]
TssLogic.OnRecvTssData = function(ntf)
  if ntf then
    local data = ntf.anti_data or "testTssData"
    TssLogic.CallGameTssFunc("OnRecvTssData", data)
  end
end

-- Original source @TssLogic.lua, lines 49-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:TssSetUserInfo]
TssLogic.TssSetUserInfo = function()
  local openId = Server.SDKInfoServer:GetOpenIdStr()
  if Server.SDKInfoServer:GetChannel() == EChannelType.kChannelQQ then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdQQ, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelWechat then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdMM, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelFacebook then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdFaceBook, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelLine then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdLINE, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelApple then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdApple, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelGarena then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdGarena, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelGooglePlay then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdGOOGLEPLAY, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelTwitter then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdTWITTER, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelLevelInfinite then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdEmail, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelGameCenter then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdGAMECENTER, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelNintendo then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdNintendo, openId)
  elseif Server.SDKInfoServer:GetChannel() == EChannelType.kChannelVKkChannelVK then
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdVK, openId)
  else
    this.SetUserInfo(Module.Tss.Config.TssSDKEntryId.kTssSDKEntryIdOthers, openId)
  end
end

-- Original source @TssLogic.lua, lines 80-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:InitTss]
TssLogic.InitTss = function()
  log("TssLogic.InitTss")
  TssLogic.CallGameTssFunc("InitTss")
end

-- Original source @TssLogic.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:SetUserInfo]
TssLogic.SetUserInfo = function(entryId, openId)
  log("TssLogic.SetUserInfo")
  this.CallGameTssFunc("SetUserInfo", entryId, openId)
end

-- Original source @TssLogic.lua, lines 92-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:RemoveListener]
TssLogic.RemoveListener__L92_99 = function()
  log("TssLogic.RemoveListener")
  Module.Login.Config.Events.evtOnLoginSuccess:RemoveListener(this.TssSetUserInfo)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(this._OnRelayConnected)
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  Server.AccountServer.Events.evtOnGetLightFeatureRes:RemoveListener(this._OnGetLightFeatureRes)
  Module.Login.Config.Events.evtOnSetServiceAgree:RemoveListener(this._OnSetServiceAgree)
end

-- Original source @TssLogic.lua, lines 102-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:_OnRelayConnected]
TssLogic.OnRelayConnected = function(resultInfo)
  log("TssLogic._OnRelayConnected")
end

-- Original source @TssLogic.lua, lines 111-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:_OnGetLightFeatureRes]
TssLogic.OnGetLightFeatureRes = function(res)
  this.TssSetUserInfo()
  this.RecordTouchEnable()
  local name = res.name
  local buf = res.data
  local crc = res.crc
  log("TssLogic._OnGetLightFeatureRes: name ", name, "crc", crc)
  if name ~= "" and name ~= nil then
    TssLogic.CallGameTssFunc("OnRecvTssSignature", name, buf, crc)
  end
end

-- Original source @TssLogic.lua, lines 125-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:GetSdkCoreData]
TssLogic.GetSdkCoreData = function()
  return TssLogic.CallGameTssFunc("GetSdkCoreData")
end

-- Original source @TssLogic.lua, lines 129-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:_OnSetServiceAgree]
TssLogic.OnSetServiceAgree = function(bAgree)
  loginfo("TssLogic._OnSetServiceAgree:", tostring(bAgree))
  if bAgree then
    TssLogic.SetUserAgreedPS()
  end
end

-- Original source @TssLogic.lua, lines 136-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:SetUserAgreedPS]
TssLogic.SetUserAgreedPS = function()
  loginfo("TssLogic.SetUserAgreedPS")
  TssLogic.CallGameTssFunc("SetUserAgreedPS")
end

-- Original source @TssLogic.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:Logout]
TssLogic.Logout = function()
  loginfo("TssLogic.Logout")
  TssLogic.CallGameTssFunc("Logout")
end

-- Original source @TssLogic.lua, lines 146-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:RequestCmdIdCommQuery]
TssLogic.RequestCmdIdCommQuery = function(cmd)
  loginfo("TssLogic.RequestCmdIdCommQuery:", cmd)
  TssLogic.CallGameTssFunc("RequestCmdIdCommQuery", cmd)
end

-- Original source @TssLogic.lua, lines 153-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:RecordTouchEnable]
TssLogic.RecordTouchEnable = function()
  loginfo("TssLogic.RecordTouchEnable")
  if PLATFORM_ANDROID ~= 1 then
    return
  end
  TssLogic.RequestCmdIdCommQuery("RecordTouchEnable")
end

-- Original source @TssLogic.lua, lines 161-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:RecordTouchStart]
TssLogic.RecordTouchStart = function(sceneName)
  loginfo("TssLogic.RecordTouchStart")
  if PLATFORM_ANDROID ~= 1 then
    return
  end
  if string.isempty(sceneName) then
    TssLogic.RequestCmdIdCommQuery("RecordTouchStart")
  else
    TssLogic.RequestCmdIdCommQuery("RecordTouchStart:name=" .. sceneName)
  end
end

-- Original source @TssLogic.lua, lines 173-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.TssModule.TssLogic][string:RecordTouchStop]
TssLogic.RecordTouchStop = function()
  loginfo("TssLogic.RecordTouchStop")
  if PLATFORM_ANDROID ~= 1 then
    return
  end
  TssLogic.RequestCmdIdCommQuery("RecordTouchStop")
end

return TssLogic
