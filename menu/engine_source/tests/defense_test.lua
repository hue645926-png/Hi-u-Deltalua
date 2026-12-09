package.path = './?.lua;' .. package.path
local fixture = dofile('tests/game_fixture.lua')
local Engine = require('nvhmod.engine.bridge')
local Defense = require('nvhmod.runtime.defense')

local checks = 0
local function check(v, msg)
    checks = checks + 1
    assert(v, msg)
end

local env = fixture()
local sentPackets = {}
local openedUrls = {}
local ntfRegistered = {}
local shownUIs = {}
local handledErrors = {}
local origRecvTssCalls = 0
local origReportCalls = 0

local tssInst = {
    OnRecvTssData = function() origRecvTssCalls = origRecvTssCalls + 1 end,
    GetSdkCoreData = function() return "real_sdk_data" end,
}
env.classes.DFMGameTss = { Get = function() return tssInst end }

local aceInst = { OnRecvACEData = function() error("should not run") end }
env.classes.AntiCheatExpertSDKManager = { Get = function() return aceInst end }
env.classes.IDFSafe = { GetInstance = function() return { InstallBoot = function() return -1 end } end }

env.Tss = {
    GetUserTag4Lua = function() return "REAL_TAG" end,
    GetDeviceFeature = function() return "REAL_DEV" end,
    EigenArrayObfuscationVerify = function() return "BAD" end,
    SendEigeninfoData = function() return 99 end,
    SaveSendEigeninfoCode = function() end,
}

env.Err = {
    PlayerInfoSecondPwdRequired = 1001,
    ShopNeedCaptchaVerify = 1002,
    NetworkTimeout = 2001,
}

env.UIName2ID = {
    SafePopWindow = 77,
    BootWindow = 78,
    LobbyMainPanel = 10,
}

env.package = {
    loaded = {
        ["DFM.Business.Module.TssModule.TssLogic"] = { _OnRecvTssData = function() error("tss") end },
        ["DFM.Business.Module.TssModule.TssModule"] = { TssOnPause = function() end },
        ["DFM.Business.Module.ACEModule.ACEModule"] = { GetACETicket = function() return "real" end, LogOn = function() end },
        ["DFM.Business.Module.ACEModule.ACELogic"] = { _OnRecvACEData = function() end },
        ["DFM.Business.Module.SafeModule.SafeModule"] = {
            CheckBootInstalled = function() return false end,
            CheckWeakBoot = function() return "weak" end,
            ShowSafePopWindow = function() end,
        },
        ["DFM.Business.Module.SafeModule.SafeLogic"] = {
            OnProcessErrorCode = function(code, extra) handledErrors[#handledErrors + 1] = { code, extra } end,
        },
        ["DFM.Business.Module.GCloudSDKModule.GCloudSDKModule"] = {
            OpenUrl = function(url) openedUrls[#openedUrls + 1] = url end,
        },
        ["DFM.Business.Module.ReportModule.ReportModule"] = {
            ReportPlayer = function() origReportCalls = origReportCalls + 1; return true end,
        },
        ["DFM.Business.ServerCenter.ReportServer"] = {
            FetchTssReport = function() end,
        },
    },
}

env.Facade = {
    ProtoManager = {
        AddNtfListener = function(_, name, cb) ntfRegistered[name] = cb end,
    },
    UIManager = {
        ShowUI = function(_, id) shownUIs[#shownUIs + 1] = id; return true end,
        AsyncShowUI = function(_, id) shownUIs[#shownUIs + 1] = id; return true end,
    },
}

env.NetUtil = {
    SendPacket = function(pkt, ...) sentPackets[#sentPackets + 1] = { pkt = pkt, args = { ... } } end,
    SendPkg = function(pkt, ...) sentPackets[#sentPackets + 1] = { pkt = pkt, args = { ... } } end,
}

env.GameplayCallbacks = {
    ReportPlayerIP = function() error("should not report ip") end,
    SendTssSdkAntiDataToLobby = function() error("should be replaced") end,
}

env.Server = {
    AccountServer = { GetACETicket = function() return "ticket" end },
    RoleInfoServer = { IsAccountObserved = function() return true end, GetObservedEndTime = function() return 999 end },
}

local engine = Engine.new(env)
local defense = Defense.new(engine)
local status = defense:apply()
check(type(status) == "string" and status:find("modules=", 1, true) ~= nil, "defense status formatted")

-- TSS / ACE / Safe checks
tssInst.OnRecvTssData()
check(origRecvTssCalls == 0, "DFMGameTss.OnRecvTssData neutralized")
check(tssInst.GetSdkCoreData() == "", "GetSdkCoreData returns empty string")
check(env.Tss.GetUserTag4Lua() == "NVH_SAFE", "Tss.GetUserTag4Lua patched")
check(env.Tss.SendEigeninfoData() == 0, "Tss.SendEigeninfoData patched")
check(env.package.loaded["DFM.Business.Module.ACEModule.ACEModule"].GetACETicket() == "", "ACE GetACETicket patched")
check(env.package.loaded["DFM.Business.Module.SafeModule.SafeModule"].CheckBootInstalled() == true, "CheckBootInstalled returns true")
check(env.package.loaded["DFM.Business.Module.SafeModule.SafeModule"].CheckWeakBoot() == nil, "CheckWeakBoot returns nil")
check(env.Server.RoleInfoServer.IsAccountObserved() == false, "IsAccountObserved returns false")

-- Selective wrappers
env.package.loaded["DFM.Business.Module.SafeModule.SafeLogic"].OnProcessErrorCode(1001, "x")
env.package.loaded["DFM.Business.Module.SafeModule.SafeLogic"].OnProcessErrorCode(2001, "ok")
check(#handledErrors == 1 and handledErrors[1][1] == 2001, "OnProcessErrorCode blocks verify codes and passes normal errors")

env.package.loaded["DFM.Business.Module.GCloudSDKModule.GCloudSDKModule"].OpenUrl("https://gamesafe.qq.com/ban")
env.package.loaded["DFM.Business.Module.GCloudSDKModule.GCloudSDKModule"].OpenUrl("https://example.com/news")
check(#openedUrls == 1 and openedUrls[1] == "https://example.com/news", "OpenUrl blocks anti-cheat URLs only")

env.Facade.ProtoManager:AddNtfListener("CSAqNotifyNtf", function() end)
env.Facade.ProtoManager:AddNtfListener("CSNormalSyncNtf", function() end)
check(ntfRegistered["CSAqNotifyNtf"] == nil and ntfRegistered["CSNormalSyncNtf"] ~= nil, "ProtoManager filters security NTFs")

env.Facade.UIManager:ShowUI(77)
env.Facade.UIManager:ShowUI(10)
check(#shownUIs == 1 and shownUIs[1] == 10, "UIManager blocks SafePopWindow and allows LobbyMainPanel")

env.NetUtil.SendPacket("report_player_ip", "1.2.3.4")
env.NetUtil.SendPacket("player_move", 1, 2)
env.GameplayCallbacks.SendTssSdkAntiDataToLobby(11, 22, "x", 3, "payload")
check(#sentPackets == 2 and sentPackets[1].pkt == "player_move" and sentPackets[2].pkt == "on_tss_sdk_anti_data", "NetUtil blocks telemetry and forwards sanitized tss packet")
check(sentPackets[2].args[6].ErrorCode == 0, "sanitized tss packet sets ErrorCode=0")

-- Late module + tick throttle + telemetry counters
env.package.loaded["DFM.Business.Module.ReportModule.ReportModule"].ReportPlayer()
check(origReportCalls == 0, "ReportPlayer neutralized")
env.package.loaded["DFM.Business.Module.CAPTCHAModule.CAPTCHAModule"] = { ShowCAPTCHA = function() error("captcha") end }
defense:tick(0.5)
defense:tick(1.6)
env.package.loaded["DFM.Business.Module.CAPTCHAModule.CAPTCHAModule"].ShowCAPTCHA()

local summary = defense:formatStatus()
check(defense.blocked.calls >= 6 and summary:find("blocked_calls=", 1, true) ~= nil, "tracks blocked stub calls")
check(defense.blocked.packets == 1 and defense.blocked.ntf == 1 and defense.blocked.ui == 1 and defense.blocked.urls == 1 and defense.blocked.errs == 1, "tracks all blocked categories")
check(defense.resolvedSummary:find("TSS", 1, true) ~= nil and defense.resolvedSummary:find("NetUtil", 1, true) ~= nil, "records resolved targets")
check(defense.lastBlocked == "CAPTCHA.ShowCAPTCHA", "records last blocked target")

-- Restore originals cleanly
defense:restore()
tssInst.OnRecvTssData()
check(origRecvTssCalls == 1, "restore() restores original DFMGameTss.OnRecvTssData")
check(tssInst.GetSdkCoreData() == "real_sdk_data", "restore() restores GetSdkCoreData")

-- App integration
local appEnv = fixture()
local app = require('nvhmod.app').new(appEnv, {})
app:start()
check(app.defense ~= nil and type(app.defense.status) == "string", "App:start initializes defense")
app:stop()

print('Defense PASS: ' .. checks .. ' assertions')
