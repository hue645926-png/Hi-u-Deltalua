-- Vô hiệu hoá các kênh báo cáo, telemetry và kiểm tra bảo mật phía client (TSS/ACE/Safe/Report).
local Defense = {}
Defense.__index = Defense

local BLOCKED_PACKETS = {
    report_unrealnet_exception = true,
    report_dh_calc_key_error = true,
    report_client_net_continuous_saturate = true,
    report_player_ip = true,
    report_unrealnet_clientstats = true,
    shutdown_after_error = true,
    CSAceAntiDataTransferNtf = true,
    CSASendAntiDataNtf = true,
    CSASendLightFeatureDataNtf = true,
    CSAqNotifyNtf = true,
}

local BLOCKED_NTF = {
    CSAqNotifyNtf = true,
    CSAceAntiDataTransferNtf = true,
    CSASendAntiDataNtf = true,
    CSASendLightFeatureDataNtf = true,
    CSDirectPurchaseShippingNtf = true,
}

local BLOCKED_ERROR_FIELDS = {
    "PlayerInfoSecondPwdRequired",
    "AuctionNeedFaceVerify", "ShopNeedFaceVerify", "MarketNeedFaceVerify",
    "ShopNeedCaptchaVerify", "AuctionNeedCaptchaVerify", "MarketNeedCaptchaVerify",
}

local BLOCKED_UI_NAMES = {
    "SecondPwdVerifyPanel", "SecondPwdSetPanel", "SecondPwdProtectPanel",
    "SecondPwdFreeLitmitSetPanel", "AccountLimitPop", "BootWindow",
    "SafePopWindow", "SafeCommonPopWindow",
}

local MISSING = {}
local function restoreField(target, field, original)
    if original == MISSING then
        target[field] = nil
    else
        target[field] = original
    end
end

function Defense.new(engine)
    return setmetatable({
        engine = engine,
        originals = {},
        wrapped = {},
        resolved = {},
        lastTick = -1,
        interval = 1.0,
        lastError = nil,
        lastBlocked = nil,
        dirty = false,
        status = "",
        resolvedSummary = "none",
        stats = { modules = 0, hooks_ok = 0, hooks_fail = 0, patches_ok = 0, patches_fail = 0, userdata_skip = 0 },
        blocked = { calls = 0, packets = 0, ntf = 0, ui = 0, urls = 0, errs = 0 },
    }, Defense)
end

function Defense:recordError(tag, name)
    self.lastError = tostring(tag) .. ": " .. tostring(name)
    self.dirty = true
end

function Defense:hit(kind, label)
    self.blocked[kind] = (self.blocked[kind] or 0) + 1
    self.lastBlocked = tostring(label)
    self.dirty = true
end

function Defense:markResolved(tag)
    if tag and not self.resolved[tag] then
        self.resolved[tag] = true
        self.dirty = true
    end
end

function Defense:saveOriginal(target, field)
    local byTarget = self.originals[target]
    if not byTarget then
        byTarget = {}
        self.originals[target] = byTarget
    end
    if byTarget[field] == nil then
        local current = self.engine:read(target, field)
        byTarget[field] = current == nil and MISSING or current
    end
end

function Defense:makeStub(label, retVal, hasRet)
    if hasRet then
        return function()
            self:hit("calls", label)
            return retVal
        end
    end
    return function()
        self:hit("calls", label)
    end
end

function Defense:patch(target, field, fnOrVal, tag, hasRet)
    local kind = type(target)
    if kind == "userdata" then
        self.stats.userdata_skip = self.stats.userdata_skip + 1
        return false
    end
    if kind ~= "table" then
        self.stats.patches_fail = self.stats.patches_fail + 1
        return false
    end
    local label = tag or field
    local current = self.engine:read(target, field)
    if (type(current) == "function" and self.wrapped[current]) or current == fnOrVal then
        self.stats.patches_ok = self.stats.patches_ok + 1
        return true
    end
    local fn = type(fnOrVal) == "function" and fnOrVal or self:makeStub(label, fnOrVal, hasRet)
    self:saveOriginal(target, field)
    local ok = pcall(function() target[field] = fn end)
    if ok then
        self.wrapped[fn] = true
        self.stats.patches_ok = self.stats.patches_ok + 1
        self.dirty = true
        return true
    end
    self.stats.patches_fail = self.stats.patches_fail + 1
    self:recordError("SafePatch", label)
    return false
end

function Defense:patchList(target, names, retVal, tag, hasRet)
    if not target then return false end
    local label = type(target) == "userdata" and (tag .. "(userdata)") or tag
    self:markResolved(label)
    if type(target) == "userdata" then
        self.stats.userdata_skip = self.stats.userdata_skip + #names
        return false
    end
    for _, name in ipairs(names) do
        self:patch(target, name, retVal, tag .. "." .. name, hasRet)
    end
    self.stats.modules = self.stats.modules + 1
    return true
end

function Defense:wrap(target, field, builder, tag)
    if type(target) ~= "table" and type(target) ~= "userdata" then
        self.stats.hooks_fail = self.stats.hooks_fail + 1
        return false
    end
    local current = self.engine:read(target, field)
    if type(current) ~= "function" then
        return false
    end
    if self.wrapped[current] then
        self.stats.hooks_ok = self.stats.hooks_ok + 1
        return true
    end
    self:saveOriginal(target, field)
    local wrapper = builder(current)
    local ok = pcall(function() target[field] = wrapper end)
    if ok then
        self.wrapped[wrapper] = true
        self.stats.hooks_ok = self.stats.hooks_ok + 1
        self.dirty = true
        return true
    end
    self.stats.hooks_fail = self.stats.hooks_fail + 1
    self:recordError("SafeHook", tag or field)
    return false
end

function Defense:resolveSingleton(className, getterName)
    local cls = self.engine:resolve(className)
    if not cls then return nil end
    local getter = self.engine:read(cls, getterName or "Get")
    if type(getter) ~= "function" then return nil end
    local getGI = self.engine:read(self.engine.environment, "GetGameInstance")
    local gi = type(getGI) == "function" and select(2, pcall(getGI)) or nil
    local ok, inst = pcall(getter, gi)
    if ok and inst then return inst end
    ok, inst = pcall(getter, cls, gi)
    if ok and inst then return inst end
    return nil
end

function Defense:applyTss()
    local env = self.engine.environment
    local tssInst = self:resolveSingleton("DFMGameTss", "Get")
    if tssInst then
        self:patchList(tssInst, {
            "OnRecvTssData", "OnRecvTssSignature", "OnStartAntiDataTransfer",
            "SetUserTicket", "SetUserInfo", "InitTss", "RequestCmdIdCommQuery",
            "SetUserAgreedPS", "Logout", "OnRecvACEData",
        }, nil, "TSS")
        self:patch(tssInst, "GetSdkCoreData", "", "TSS.GetSdkCoreData", true)
    end

    local tssLogic = self.engine:module("DFM.Business.Module.TssModule.TssLogic")
    self:patchList(tssLogic, {
        "CallGameTssFunc", "SetUserTicket", "TssSetUserInfo", "InitTss",
        "_OnRecvTssData", "_OnGetLightFeatureRes", "RecordTouchEnable",
        "RecordTouchStart", "RecordTouchStop", "RequestCmdIdCommQuery",
        "SetUserAgreedPS", "Logout",
    }, nil, "TssLogic")

    local tssModule = self.engine:module("DFM.Business.Module.TssModule.TssModule")
    self:patchList(tssModule, {
        "TssOnPause", "TssOnResume", "RecordTouchStart", "RecordTouchStop",
    }, nil, "TssModule")

    local tssGlobal = self.engine:read(env, "Tss")
    if tssGlobal then
        self:markResolved("Tss")
        self:patch(tssGlobal, "GetUserTag4Lua", "NVH_SAFE", "Tss.GetUserTag4Lua", true)
        self:patch(tssGlobal, "GetDeviceFeature", "VALID_DEVICE", "Tss.GetDeviceFeature", true)
        self:patch(tssGlobal, "EigenArrayObfuscationVerify", "VALID", "Tss.EigenArrayObfuscationVerify", true)
        self:patch(tssGlobal, "SendEigeninfoData", 0, "Tss.SendEigeninfoData", true)
        self:patch(tssGlobal, "SaveSendEigeninfoCode", nil, "Tss.SaveSendEigeninfoCode")
        self.stats.modules = self.stats.modules + 1
    end

    local server = self.engine:read(env, "Server")
    local accountServer = self.engine:read(server, "AccountServer")
    if accountServer then
        self:markResolved("AccountServer")
        self:patch(accountServer, "GetACETicket", "", "AccountServer.GetACETicket", true)
        self.stats.modules = self.stats.modules + 1
    end
end

function Defense:applyAce()
    local aceModule = self.engine:module("DFM.Business.Module.ACEModule.ACEModule")
    if aceModule then
        self:patchList(aceModule, {
            "SendAceData", "SendLightFeatureData", "OnGetConnectResult", "OnDisConnect", "LogOn",
        }, nil, "ACEModule")
        self:patch(aceModule, "GetACETicket", "", "ACEModule.GetACETicket", true)
    end

    local aceLogic = self.engine:module("DFM.Business.Module.ACEModule.ACELogic")
    self:patchList(aceLogic, {
        "CallGameTssFunc", "_OnRecvACEData", "_OnStartAntiDataTransfer", "Init",
    }, nil, "ACELogic")

    local aceMgr = self:resolveSingleton("AntiCheatExpertSDKManager", "Get")
    self:patchList(aceMgr, {
        "OnRecvACEData", "OnStartAntiDataTransfer", "OnGetConnectResult", "OnDisConnect",
    }, nil, "ACE")
end

function Defense:applySafe()
    local env = self.engine.environment
    local safeModule = self.engine:module("DFM.Business.Module.SafeModule.SafeModule")
    if safeModule then
        self:patchList(safeModule, {
            "ShowAccountLimitWindow", "ShowAccountRiskTips", "ShowKickOutWindow",
            "ShowBootWindow", "InstallBoot", "ShowSafePopWindow",
            "ShowAccountProtectionWindow", "ReshowAccountLimit", "OpenCustomerService",
            "CheckNtfs", "ShowSecondPwdSetPanel", "ShowSecondPwdVerifyPanel",
            "ShowSecondPwdProtectPanel", "ShowFreeLimitSetPanel",
        }, nil, "SafeModule")
        self:patch(safeModule, "CheckBootInstalled", true, "SafeModule.CheckBootInstalled", true)
        self:patch(safeModule, "CheckWeakBoot", nil, "SafeModule.CheckWeakBoot", true)
    end

    local safeLogic = self.engine:module("DFM.Business.Module.SafeModule.SafeLogic")
    if safeLogic then
        self:patchList(safeLogic, {
            "ShowVerifyPanel", "ShowForceCloseWindow", "ShowCancelCloseWindow",
            "_OnCSAqNotifyNtf", "CheckNtfs", "FetchAqNotifyCallback",
            "OpenCustomerService", "InstallBoot", "ProcessMatchFailedBySecondPwdLimit",
            "OnWebViewBackToGame", "OpenGameSafeProgram", "UpdateSecondPwdInfo",
            "OnRelayConnected", "ProcessOpenSecondPwd", "ProcessCloseSecondPwd",
            "ProcessVerifyCallback", "ProcessPwdKeyCallBack",
            "OnSecondaryPasswordStateChanged", "OnSecondaryPasswordPwdClicked",
            "OnSecondaryPasswordForceClosePwdClicked", "BackToLogin",
        }, nil, "SafeLogic")
        self:wrap(safeLogic, "OnProcessErrorCode", function(orig)
            return function(code, extra)
                local errTbl = self.engine:read(env, "Err")
                if errTbl then
                    for _, field in ipairs(BLOCKED_ERROR_FIELDS) do
                        if code == self.engine:read(errTbl, field) then
                            self:hit("errs", "err:" .. tostring(field))
                            return
                        end
                    end
                end
                return orig(code, extra)
            end
        end, "SafeLogic.OnProcessErrorCode")
    end

    local modTbl = self.engine:read(env, "Module")
    local gcloud = self.engine:module("DFM.Business.Module.GCloudSDKModule.GCloudSDKModule")
        or self.engine:read(modTbl, "GCloudSDK")
    if gcloud then
        self:markResolved("GCloudSDK")
        self:patch(gcloud, "ShowCommonTip", nil, "GCloudSDK.ShowCommonTip")
        self:patch(gcloud, "ShowFaceWindow", nil, "GCloudSDK.ShowFaceWindow")
        self:wrap(gcloud, "OpenUrl", function(orig)
            return function(url, ...)
                if type(url) == "string" and (
                    url:find("gamesafe.qq.com", 1, true)
                    or url:find("playdeltaforce.com", 1, true)
                    or url:find("anti-cheat", 1, true)
                ) then
                    self:hit("urls", "url:" .. url:sub(1, 48))
                    return
                end
                return orig(url, ...)
            end
        end, "GCloudSDK.OpenUrl")
        self.stats.modules = self.stats.modules + 1
    end

    local captcha = self.engine:read(modTbl, "CAPTCHA")
        or self.engine:module("DFM.Business.Module.CAPTCHAModule.CAPTCHAModule")
    if captcha then
        self:markResolved("CAPTCHA")
        self:patch(captcha, "ShowCAPTCHA", nil, "CAPTCHA.ShowCAPTCHA")
        self.stats.modules = self.stats.modules + 1
    end

    local idfSafe = self:resolveSingleton("IDFSafe", "GetInstance")
    if idfSafe then
        if type(idfSafe) == "userdata" then
            self:markResolved("IDFSafe(userdata)")
            self.stats.userdata_skip = self.stats.userdata_skip + 1
        else
            self:markResolved("IDFSafe")
            self:patch(idfSafe, "InstallBoot", 0, "IDFSafe.InstallBoot", true)
            self.stats.modules = self.stats.modules + 1
        end
    end

    local server = self.engine:read(env, "Server")
    local roleServer = self.engine:read(server, "RoleInfoServer")
    if roleServer then
        self:markResolved("RoleInfoServer")
        self:patch(roleServer, "IsAccountObserved", false, "RoleInfoServer.IsAccountObserved", true)
        self:patch(roleServer, "GetObservedEndTime", 0, "RoleInfoServer.GetObservedEndTime", true)
    end
    local accountServer = self.engine:read(server, "AccountServer")
    if accountServer then
        self:markResolved("AccountServer")
        self:patch(accountServer, "GetAqNotify", nil, "AccountServer.GetAqNotify", true)
        self:patch(accountServer, "FetchAqNotify", nil, "AccountServer.FetchAqNotify")
        self:patch(accountServer, "ReqSecondPwdGetStatus", nil, "AccountServer.ReqSecondPwdGetStatus")
    end

    local commonTips = self.engine:read(modTbl, "CommonTips")
    if commonTips and type(self.engine:read(commonTips, "ShowCommonTip")) == "function" then
        self:markResolved("CommonTips")
        self:patch(commonTips, "ShowCommonTip", nil, "CommonTips.ShowCommonTip")
    end
end

function Defense:applyReportAndNet()
    local env = self.engine.environment
    local reportModule = self.engine:module("DFM.Business.Module.ReportModule.ReportModule")
    self:patchList(reportModule, {
        "ReportPlayer", "ReportPlayers", "ReportPlayerDetailIngame", "ReportKillerPlayerDetail",
    }, nil, "RM", true)

    local reportServer = self.engine:module("DFM.Business.ServerCenter.ReportServer")
    self:patchList(reportServer, {
        "OnPlayerReportDataNTF", "AddSingleCacheReportData", "RemoveCacheReportData",
        "CanReportThisPerson", "FetchReportConfig", "FetchTssReport",
        "BindDSReportNTF", "RemoveBindDSReportNTF", "FetchServerData", "InitReportConfigTbl",
    }, nil, "RS")

    local reportPanel = self.engine:module("DFM.Business.Module.ReportModule.UI.ReportMainPanel")
    if reportPanel then
        self:markResolved("ReportMainPanel")
        self:patch(reportPanel, "_ReportBtnOnClick", nil, "RMP._ReportBtnOnClick")
        self.stats.modules = self.stats.modules + 1
    end

    local repHistory = self.engine:module("DFM.Business.Module.ReputationModule.UI.ReputationHistoryMain")
    if repHistory then
        self:markResolved("ReputationHistoryMain")
        self:patch(repHistory, "_OnTrackbtnClick", nil, "RHM._OnTrackbtnClick")
        self.stats.modules = self.stats.modules + 1
    end

    local facade = self.engine:read(env, "Facade")
    local protoMgr = self.engine:read(facade, "ProtoManager")
    if protoMgr then
        self:markResolved("ProtoManager")
        self:wrap(protoMgr, "AddNtfListener", function(orig)
            return function(selfArg, ntfName, cb)
                if BLOCKED_NTF[ntfName] then
                    self:hit("ntf", "ntf:" .. tostring(ntfName))
                    return
                end
                return orig(selfArg, ntfName, cb)
            end
        end, "ProtoManager.AddNtfListener")
        self.stats.modules = self.stats.modules + 1
    end

    local uiMgr = self.engine:read(facade, "UIManager")
    if uiMgr then
        self:markResolved("UIManager")
        local uiName2Id = self.engine:read(env, "UIName2ID")
        local function blockedUIName(uiId)
            if not uiName2Id or uiId == nil then return nil end
            for _, key in ipairs(BLOCKED_UI_NAMES) do
                if uiId == self.engine:read(uiName2Id, key) then return key end
            end
            return nil
        end
        for _, methodName in ipairs({ "AsyncShowUI", "ShowUI" }) do
            self:wrap(uiMgr, methodName, function(orig)
                return function(selfArg, uiId, ...)
                    local blocked = blockedUIName(uiId)
                    if blocked then
                        self:hit("ui", "ui:" .. blocked)
                        return nil
                    end
                    return orig(selfArg, uiId, ...)
                end
            end, "UIManager." .. methodName)
        end
        self.stats.modules = self.stats.modules + 1
    end

    local gc = self.engine:read(env, "GameplayCallbacks")
    if gc then
        self:patchList(gc, {
            "ReportPlayerIP", "SendClientStats", "ReportPlayerFramePingRecord",
            "OnDSConnectionSaturated", "ReportDSNetSaturation",
            "ReportNetContinuousSaturate", "ReportDSNetRate",
            "SendDSErrorLogToLobby", "SendDSHawkEyePatrolLogToLobby",
        }, nil, "GC")
        self:patch(gc, "SendTssSdkAntiDataToLobby", function(a0, a1, _, _, a4)
            self:hit("calls", "GC.SendTssSdkAntiDataToLobby")
            local netUtil = self.engine:read(env, "NetUtil")
            local sendPkt = self.engine:read(netUtil, "SendPacket")
            if type(sendPkt) == "function" then
                pcall(sendPkt, "on_tss_sdk_anti_data", a0, a1, "", 0, a4, { ErrorCode = 0, ReportLog = 0 })
            end
        end, "GC.SendTssSdkAntiDataToLobby")
    end

    local netUtil = self.engine:read(env, "NetUtil")
    if netUtil then
        self:markResolved("NetUtil")
        for _, fnName in ipairs({ "SendPacket", "SendPkg" }) do
            self:wrap(netUtil, fnName, function(orig)
                return function(pkt, ...)
                    if BLOCKED_PACKETS[pkt] then
                        self:hit("packets", "pkt:" .. tostring(pkt))
                        return nil
                    end
                    return orig(pkt, ...)
                end
            end, "NetUtil." .. fnName)
        end
    end

    if type(self.engine:read(env, "UECall_SendThreadCacheCheatReport")) == "function" then
        self:markResolved("UECall_SendThreadCacheCheatReport")
        self:patch(env, "UECall_SendThreadCacheCheatReport", nil, "UECall_SendThreadCacheCheatReport")
    end
    if type(self.engine:read(env, "ReportLuaErrTraceBack")) == "function" then
        self:markResolved("ReportLuaErrTraceBack")
        self:patch(env, "ReportLuaErrTraceBack", nil, "ReportLuaErrTraceBack")
    end
end

function Defense:formatStatus()
    local names = {}
    for k in pairs(self.resolved) do names[#names + 1] = k end
    table.sort(names)
    self.resolvedSummary = #names > 0 and table.concat(names, ",") or "none"
    self.status = string.format(
        "modules=%d hooks_ok=%d hooks_fail=%d patches_ok=%d patches_fail=%d userdata_skip=%d blocked_calls=%d blocked_pkt=%d blocked_ntf=%d blocked_ui=%d blocked_url=%d blocked_err=%d",
        self.stats.modules, self.stats.hooks_ok, self.stats.hooks_fail,
        self.stats.patches_ok, self.stats.patches_fail, self.stats.userdata_skip,
        self.blocked.calls, self.blocked.packets, self.blocked.ntf,
        self.blocked.ui, self.blocked.urls, self.blocked.errs
    )
    return self.status
end

function Defense:apply()
    self.stats.modules = 0
    self.stats.hooks_ok = 0
    self.stats.hooks_fail = 0
    self.stats.patches_ok = 0
    self.stats.patches_fail = 0
    self.stats.userdata_skip = 0
    pcall(function() self:applyTss() end)
    pcall(function() self:applyAce() end)
    pcall(function() self:applySafe() end)
    pcall(function() self:applyReportAndNet() end)
    return self:formatStatus()
end

function Defense:tick(clock)
    local now = tonumber(clock) or 0
    if self.lastTick >= 0 and (now - self.lastTick) < self.interval then
        return
    end
    self.lastTick = now
    self:apply()
end

function Defense:restore()
    local pending = {}
    for target, fields in pairs(self.originals) do
        for field, orig in pairs(fields) do
            local ok, message = pcall(restoreField, target, field, orig)
            if not ok then
                local remaining = pending[target]
                if not remaining then
                    remaining = {}
                    pending[target] = remaining
                end
                remaining[field] = orig
                self:recordError("Restore", tostring(field) .. ": " .. tostring(message))
            end
        end
    end
    self.originals = pending
    if next(pending) == nil then
        self.wrapped = {}
        self.resolved = {}
    end
    self.lastTick = -1
    self.dirty = true
    return next(pending) == nil
end

return Defense

