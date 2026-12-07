-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GameletModule.Logic.GameletLogic
-- Debug sources: @GameletLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameletLogic = {}

-- Original source @GameletLogic.lua, lines 51-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraSimulateBindKeyEvent].<upvalue:DispatchPageLocalSimulateInput>.<upvalue:HasPageLocalInputTarget>
GameletLogic.pandoraSimulateBindKeyEvent = function(proto)
  local page = proto and (proto.page or proto.appPage)
  return proto and proto.parent ~= nil and page ~= nil and page ~= ""
end

-- Original source @GameletLogic.lua, lines 56-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraSimulateBindKeyEvent].<upvalue:DispatchPageLocalSimulateInput>
GameletLogic.pandoraSimulateBindKeyEvent__L56_63 = function(inputType, proto)
  if not HasPageLocalInputTarget(proto) then
    return false
  end
  Module.Gamelet.Config.evtPandoraSimulateInput:Invoke(inputType, proto)
  return true
end

-- Original source @GameletLogic.lua, lines 847-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraPlayVideo]
GameletLogic.pandoraPlayVideo = function(proto)
  local function OnVedioPlayEnd()
    GameletLogic.SendPandoraGameEvent(proto.appId, "MoviePlayEnd", proto.movieKey)
  end

  Module.CommonWidget:ShowFullScreenVideoView(proto.movieKey, proto.needProgressBar, proto.needSkipBtn, OnVedioPlayEnd, self, proto.defaultShowSkipDelay, proto.skipShowTime, proto.bAutoClose)
end

-- Original source @GameletLogic.lua, lines 855-857.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraPlayHero2DVoice]
GameletLogic.pandoraPlayHero2DVoice = function(proto)
  Module.Hero:PlayHero2DVoice(proto.heroId, proto.voiceId)
end

-- Original source @GameletLogic.lua, lines 859-862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraRefreshDownloadUI]
GameletLogic.pandoraRefreshDownloadUI = function(proto)
  logerror("GameletLogic.pandoraRefreshDownloadUI", proto.appId, proto.parent, proto.status, proto.itemID)
  Module.Gamelet.Config.evtPandoraRefreshDownloadUI:Invoke(proto.appId, proto.parent, proto.status, tonumber(proto.itemID))
end

-- Original source @GameletLogic.lua, lines 864-867.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraGamepadFocus]
GameletLogic.pandoraGamepadFocus = function(proto)
  logerror("GameletLogic.pandoraGamepadFocus", proto.appId, proto.parent, proto.panelID)
  Module.Gamelet.Config.evtPandoraGamepadFocus:Invoke(proto.appId, proto.parent, proto.panelID)
end

-- Original source @GameletLogic.lua, lines 869-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraGetSafeAreaReq]
GameletLogic.pandoraGetSafeAreaReq = function(proto)
  logerror("GameletLogic.pandoraGetSafeAreaReq", proto.appId, proto.parent)
  Module.Gamelet.Config.evtPandoraGetSafeAreaReq:Invoke(proto.appId, proto.parent)
end

-- Original source @GameletLogic.lua, lines 874-877.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraPopToParent]
GameletLogic.pandoraPopToParent = function(proto)
  logerror("GameletLogic.pandoraPopToParent", proto.appId, proto.parent)
  Module.Gamelet.Config.evtPandoraPopToParent:Invoke(proto.appId, proto.parent)
end

-- Original source @GameletLogic.lua, lines 879-893.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraShareCDN]
GameletLogic.pandoraShareCDN = function(proto)
  logerror("GameletLogic.pandoraShareCDN", proto.appId, proto.cdnUrl)
  Module.Share:ApplyCDNScreenshot(proto.cdnUrl, "GameletShareCDN", function()
    Module.CommonBar:SetTopBarVisible(false)
  end, function()
    Module.CommonBar:SetTopBarVisible(true)
  end)
end

-- Original source @GameletLogic.lua, lines 895-907.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraSimulateBindTouchEvent]
GameletLogic.pandoraSimulateBindTouchEvent = function(proto)
  if proto.PlayerIndex == nil then
    proto.PlayerIndex = 0
  end
  if DispatchPageLocalSimulateInput(EPandoraSimulateInputType.Touch, proto) then
    return
  end
  GameletLogic.CallGameletFunc("SimulateBindTouchEvent", proto.TouchIndex, proto.TouchType, proto.ScreenX, proto.ScreenY, proto.PlayerIndex)
end

-- Original source @GameletLogic.lua, lines 909-929.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraSimulateBindKeyEvent]
GameletLogic.pandoraSimulateBindKeyEvent__L909_929 = function(proto)
  if proto.AmountDepressed == nil then
    proto.AmountDepressed = 1.0
  end
  if proto.bGamepad == nil then
    proto.bGamepad = false
  end
  if proto.PlayerIndex == nil then
    proto.PlayerIndex = 0
  end
  if DispatchPageLocalSimulateInput(EPandoraSimulateInputType.Key, proto) then
    return
  end
  GameletLogic.CallGameletFunc("SimulateBindKeyEvent", proto.KeyName, proto.InputEvent, proto.AmountDepressed, proto.bGamepad, proto.PlayerIndex)
end

-- Original source @GameletLogic.lua, lines 931-955.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraSimulateBindAxisKeyEvent]
GameletLogic.pandoraSimulateBindAxisKeyEvent = function(proto)
  if proto.DeltaTime == nil then
    proto.DeltaTime = 0.0
  end
  if proto.NumSamples == nil then
    proto.NumSamples = 1
  end
  if proto.bGamepad == nil then
    proto.bGamepad = false
  end
  if proto.PlayerIndex == nil then
    proto.PlayerIndex = 0
  end
  if DispatchPageLocalSimulateInput(EPandoraSimulateInputType.Axis, proto) then
    return
  end
  GameletLogic.CallGameletFunc("SimulateBindAxisKeyEvent", proto.AxisKeyName, proto.Delta, proto.DeltaTime, proto.NumSamples, proto.bGamepad, proto.PlayerIndex)
end

-- Original source @GameletLogic.lua, lines 957-959.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraEnableNTFCall]
GameletLogic.pandoraEnableNTFCall = function(proto)
  Module.Reward:EnableNTFCall(proto.Key, proto.isEnable)
end

-- Original source @GameletLogic.lua, lines 961-973.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraSimulateSetMouseLocation]
GameletLogic.pandoraSimulateSetMouseLocation = function(proto)
  if proto.PlayerIndex == nil then
    proto.PlayerIndex = 0
  end
  if DispatchPageLocalSimulateInput(EPandoraSimulateInputType.MouseLocation, proto) then
    return
  end
  GameletLogic.CallGameletFunc("SimulateSetMouseLocation", proto.ScreenX, proto.ScreenY, proto.PlayerIndex)
end

-- Original source @GameletLogic.lua, lines 980-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraAppDownloadList]
GameletLogic.pandoraAppDownloadList = function(proto)
  if not proto or type(proto.appList) ~= "table" then
    logerror("GameletLogic.pandoraAppDownloadList invalid proto")
    return
  end
  for _, app in ipairs(proto.appList) do
    local resCount = 0
    if type(app.resources) == "table" then
      resCount = #app.resources
    end
    loginfo("GameletLogic.pandoraAppDownloadList", "appId", app.appId, "resCount", resCount)
  end
  Server.GameletServer:UpdateAppDownloadList(proto.appList)
end

-- Original source @GameletLogic.lua, lines 997-1000.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraAppStartDownload]
GameletLogic.pandoraAppStartDownload = function(proto)
  loginfo("GameletLogic.pandoraAppStartDownload", proto.appId)
  Server.GameletServer:OnAppStartDownload(proto.appId)
end

-- Original source @GameletLogic.lua, lines 1003-1006.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraResStartDownload]
GameletLogic.pandoraResStartDownload = function(proto)
  loginfo("GameletLogic.pandoraResStartDownload", proto.appId, proto.resName)
  Server.GameletServer:OnResStartDownload(proto.appId, proto.resName)
end

-- Original source @GameletLogic.lua, lines 1009-1012.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraResDownloadFailed]
GameletLogic.pandoraResDownloadFailed = function(proto)
  logerror("GameletLogic.pandoraResDownloadFailed", proto.appId, proto.resName, proto.errCode)
  Server.GameletServer:OnResDownloadFailed(proto.appId, proto.resName, proto.errCode)
end

-- Original source @GameletLogic.lua, lines 1015-1018.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraResDownloadSuccess]
GameletLogic.pandoraResDownloadSuccess = function(proto)
  loginfo("GameletLogic.pandoraResDownloadSuccess", proto.appId, proto.resName)
  Server.GameletServer:OnResDownloadSuccess(proto.appId, proto.resName)
end

-- Original source @GameletLogic.lua, lines 1021-1027.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraResDownloadProgress]
GameletLogic.pandoraResDownloadProgress = function(proto)
  loginfo("GameletLogic.pandoraResDownloadProgress", proto.appId, proto.resName, proto.loadedBytes, proto.totalBytes)
  Server.GameletServer:OnResDownloadProgress(proto.appId, proto.resName, tonumber(proto.loadedBytes), tonumber(proto.totalBytes))
end

-- Original source @GameletLogic.lua, lines 1030-1033.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraAppDownloadComplete]
GameletLogic.pandoraAppDownloadComplete = function(proto)
  loginfo("GameletLogic.pandoraAppDownloadComplete", proto.appId)
  Server.GameletServer:OnAppDownloadComplete(proto.appId)
end

-- Original source @GameletLogic.lua, lines 1035-1038.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:pandoraTransition]
GameletLogic.pandoraTransition = function(proto)
  loginfo("GameletLogic.pandoraTransition", proto.appId, proto.IsCommit)
  Facade.UIManager:CommitTransition(proto.IsCommit)
end

-- Original source @GameletLogic.lua, lines 1182-1189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SendInputTypeChangeEvent]
GameletLogic.SendInputTypeChangeEvent = function(appID)
  local inputType = tostring(WidgetUtil.GetCurrentInputType())
  local gamepadInputType = tostring(WidgetUtil.GetCurrentGamepadInputType())
  local eventArgs = inputType .. ";" .. gamepadInputType
  GameletLogic.SendPandoraGameEvent(appID, "InputTypeChange", eventArgs)
end

-- Original source @GameletLogic.lua, lines 1191-1206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SendPandoraPayRsp]
GameletLogic.SendPandoraPayRsp = function(result)
  local json_info = {
    type = "pandoraPayRsp",
    result = result
  }
  if lastPayAppID then
    json_info.appId = lastPayAppID
    lastPayAppID = nil
  else
    return
  end
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(json_info.appId, json_args)
end

-- Original source @GameletLogic.lua, lines 1532-1535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:CallGameletFunc]
GameletLogic.CallGameletFunc = function(funcName, ...)
  loginfo("GameletLogic.CallGameletFunc:" .. funcName)
  GameletLogic.CallGameletFuncPure(funcName, ...)
end

-- Original source @GameletLogic.lua, lines 1537-1550.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:CallGameletFuncPure]
GameletLogic.CallGameletFuncPure = function(funcName, ...)
  local gameletIns = UGamelet.Get(GetGameInstance())
  if gameletIns then
    local func = gameletIns[funcName]
    if func then
      func(gameletIns, ...)
    else
      log(funcName, "找不到方法")
    end
  else
    log("GameletModule:Gamelet Error Nogamelet")
  end
end

-- Original source @GameletLogic.lua, lines 1552-1558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:AddListener]
GameletLogic.AddListener = function()
  if Module.Gamelet.Field:IsPandoraOpen() then
    Module.Login.Config.Events.evtOnLoginSuccess:AddListener(this.OpenSDK)
    GameletLogic.InitSDK()
  end
end

-- Original source @GameletLogic.lua, lines 1560-1562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:RemoveListener]
GameletLogic.RemoveListener = function()
  Module.Login.Config.Events.evtOnLoginSuccess:RemoveListener(this.OpenSDK)
end

-- Original source @GameletLogic.lua, lines 1565-1580.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:InitDelegate]
GameletLogic.InitDelegate = function()
  local gameletSettingsIns = UGameletSettings.Get()
  if gameletSettingsIns then
    logerror("GameletLogic.InitDelegate")
    gameletSettingsIns.OnSDKMessage:Clear()
    gameletSettingsIns.OnSDKMessage:Bind(this._OnSDKMsg)
    gameletSettingsIns.OnRefreshUserdata:Clear()
    gameletSettingsIns.OnRefreshUserdata:Bind(this._OnRefreshUserData)
    gameletSettingsIns.OnViewCreated:Clear()
    gameletSettingsIns.OnViewCreated:Bind(this._OnViewCreated)
    gameletSettingsIns.OnViewAboutToDestroy:Clear()
    gameletSettingsIns.OnViewAboutToDestroy:Bind(this._OnViewAboutToDestroy)
    gameletSettingsIns.OnReportData:Clear()
    gameletSettingsIns.OnReportData:Bind(this._OnReportData)
  end
end

-- Original source @GameletLogic.lua, lines 1583-1625.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:OpenSDK]
GameletLogic.OpenSDK = function()
  local env = 0
  local userData = GetUserData()
  if string.isempty(userData.sAppId) then
    log("appid 为空")
    return
  end
  if IsBuildRegionCN() then
    if VersionUtil.IsShipping() then
      env = 1
    else
      env = 0
    end
  elseif IsBuildRegionGlobal() then
    if VersionUtil.IsShipping() then
      env = 3
    else
      env = 2
    end
  elseif IsBuildRegionGA() then
    if VersionUtil.IsShipping() then
      env = 5
    else
      env = 4
    end
  end
  logerror("GameletLogic.OpenSDK() env", env)
  GameletLogic.CallGameletFunc("OpenSDK", userData, env)
  Module.Gamelet.Field:SetSdkStatus(2)
  GameFriendMgr.OnBaseResultNotifyEvent:Add(CreateCPlusCallBack(Module.Gamelet.OnBaseResultNotifyEvent, Module.Gamelet))
  LogAnalysisTool.SignButtonClicked(ButtonIdEnum.PandoraOpenSDK)
end

-- Original source @GameletLogic.lua, lines 1627-1738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:InitSDK]
GameletLogic.InitSDK = function()
  if not Module.Gamelet.Field:GetIsInit() then
    Module.Gamelet.Field:SetIsInit(true)
    GameletLogic.InitDelegate()
    local gameletSettings = UGameletSettings.Get()
    if gameletSettings then
      gameletSettings.DelayWndCallMsg = true
      logerror("GameletLogic.InitSDK gameletSettings.DelayWndCallMsg set true")
    end
    
    local function GetSocketEnablePoll()
      if UGameletPure == nil then
        logerror("GameletLogic.InitSDK UGameletPure is nil")
        return
      end
      local config = UGameletPure.GetProductConfig()
      if config == nil then
        logerror("GameletLogic.InitSDK GetProductConfig is nil")
        return
      end
      local configTable = Json.decode(config)
      if configTable == nil then
        logerror("GameletLogic.InitSDK GetProductConfig decode failed")
        return
      end
      if configTable.general == nil or configTable.general.socketEnablePoll == nil then
        logerror("GameletLogic.InitSDK GetProductConfig socketEnablePoll nil")
        return
      end
      logerror("GameletLogic.InitSDK GetProductConfig socketEnablePoll", tostring(configTable.general.socketEnablePoll))
      return configTable.general.socketEnablePoll
    end
    
    local function SetSocketEnablePoll(value)
      if UGameletPure == nil then
        logerror("GameletLogic.InitSDK UGameletPure is nil")
        return
      end
      local config = UGameletPure.GetProductConfig()
      if config == nil then
        logerror("GameletLogic.InitSDK GetProductConfig is nil")
        return
      end
      local configTable = Json.decode(config)
      if configTable == nil then
        logerror("GameletLogic.InitSDK GetProductConfig decode failed")
        return
      end
      if configTable.general == nil or configTable.general.socketEnablePoll == nil then
        logerror("GameletLogic.InitSDK GetProductConfig socketEnablePoll nil")
        return
      end
      logerror("GameletLogic.InitSDK GetProductConfig socketEnablePoll", tostring(configTable.general.socketEnablePoll))
      configTable.general.socketEnablePoll = value
      logerror("GameletLogic.InitSDK SetProductConfig socketEnablePoll set ", tostring(value), ", socketEnablePoll:", tostring(configTable.general.socketEnablePoll))
      local newConfig = Json.encode(configTable)
      UGameletPure.SetProductConfig(newConfig)
    end
    
    local socketEnablePoll = GetSocketEnablePoll()
    if socketEnablePoll ~= nil then
      SetSocketEnablePoll(true)
      local socketEnablePollAfter = GetSocketEnablePoll()
      logerror("GameletLogic.InitSDK socketEnablePollAfter:", tostring(socketEnablePollAfter))
    end
    local gamelet = UGamelet.Get(GetGameInstance())
    if gamelet then
      local ret = gamelet:InitSDK()
      if ret == 0 then
        log("小应用sdk初始化成功")
        Module.Gamelet.Field:SetSdkStatus(1)
        GameletLogic.CallGameletFunc("SetFont", "FZLTHJW_Font", "Font'/Game/UI/Fonts/FZLTHJW_Font.FZLTHJW_Font'")
        GameletLogic.CallGameletFunc("SetFont", "FZLTZHJW_ZH_Font", "Font'/Game/UI/Fonts/FZLTZHJW_ZH_Font.FZLTZHJW_ZH_Font'")
        GameletLogic.CallGameletFunc("SetPixUIMaxLayerId", 800)
        local gamelet = UGameletPure.Get()
        if gamelet then
          gamelet:SetDefaultFont("FZLTHJW_Font")
        end
      end
    end
    if UPixUIBPLibrary then
      UPixUIBPLibrary.PixUI_SetSpecialCapability("PxVirtualKeyboardEnterLostFocus=False")
    end
  end
end

-- Original source @GameletLogic.lua, lines 1741-1750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:CloseSDK]
GameletLogic.CloseSDK = function()
  if not Module.Gamelet.Field:GetIsInit() then
    return
  end
  GameletLogic.CallGameletFunc("CloseSDK")
  GameFriendMgr.OnBaseResultNotifyEvent:Clear()
  Module.Gamelet.Field:SetSdkStatus(1)
  Module.Gamelet.Field:ClearActiveAppList()
end

-- Original source @GameletLogic.lua, lines 1752-1764.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:OpenApp]
GameletLogic.OpenApp = function(appId, openArgs)
  local sAppId = appId
  if openArgs == nil then
    openArgs = "{}"
  end
  logerror("[GameletLogic] OpenApp, appID:", appId, "openArgs:", openArgs)
  if not sAppId then
    log("appid 为空")
    return
  end
  GameletLogic.CallGameletFunc("OpenApp", sAppId, openArgs)
  GameletLogic.SendPandoraGameEvent(sAppId, "OpenApp")
end

-- Original source @GameletLogic.lua, lines 1766-1770.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:CloseApp]
GameletLogic.CloseApp = function(appId)
  local sAppId = appId
  if not sAppId then
    return
  end
  GameletLogic.CallGameletFunc("CloseApp", sAppId)
end

-- Original source @GameletLogic.lua, lines 1772-1774.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SendMessageToApp]
GameletLogic.SendMessageToApp = function(appId, json_msg)
  GameletLogic.CallGameletFunc("SendMessageToApp", appId, json_msg)
end

-- Original source @GameletLogic.lua, lines 1944-1951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowEntrance]
GameletLogic.ShowEntrance = function()
  local function onEntranceCreated(uiIns)
    Module.Gamelet.Field:SetEntranceUIins(uiIns)
  end

  Timer.DelayCall(1, function()
    Facade.UIManager:AsyncShowUI(UIName2ID.GameletEntrance, onEntranceCreated, nil)
  end)
end

-- Original source @GameletLogic.lua, lines 1960-2061.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowGameletStack]
GameletLogic.ShowGameletStack = function(appID, openArgs, nameID, parentArg)
  appID = tostring(appID)
  Module.Gamelet:PrintAppDownloadInfo()
  local appActive = Module.Gamelet.Field:GetActiveApp(appID)
  if not appActive then
    log("该app 未准备好" .. appID)
    return -1
  end
  local parent = "DefaultStack"
  if not string.isempty(parentArg) then
    parent = parentArg
  end
  local app = Module.Gamelet.Field:IsUIReadyAppTable(appID)
  if app then
    local type = Module.Gamelet.Field:getAppParentType(appID, parent)
    if nameID == UIName2ID.PandoraStackCBStoreHR then
      if type ~= "GameletStackCBStoreHR" then
        log("该app 已打开" .. appID, "type:", type)
        return -2
      end
    elseif nameID == UIName2ID.PandoraStackCB then
      if type ~= "GameletStackCB" then
        log("该app 已打开" .. appID, "type:", type)
        return -2
      end
    elseif nameID == UIName2ID.PandoraStackNoCB and type ~= "GameletStackNoCB" then
      log("该app 已打开" .. appID, "type:", type)
      return -2
    end
  end
  local controller = Facade.UIManager:GetLayerControllerByType(EUILayer.Stack)
  local topStackViewId = controller:GetCurrentViewId()
  if nameID == UIName2ID.PandoraStackCBStoreHR then
    if rawget(UIName2ID, "GameletStackCBStoreHR" .. appID .. parent) == nil then
      UITable[UIName2ID["GameletStackCBStoreHR" .. appID .. parent]] = {
        UILayer = EUILayer.Stack,
        LuaPath = "DFM.Business.Module.GameletModule.UI.GameletStackCBStoreHR",
        BPKey = "WBP_GameletUIPanel",
        SubUIs = {
          UIName2ID.StaffLotteryVoice
        }
      }
      loginfo("GameletLogic.ShowGameletStack add UIName2ID", "GameletStackCBStoreHR" .. appID .. parent)
    end
    if topStackViewId == UIName2ID["GameletStackCBStoreHR" .. appID .. parent] then
      log("该app 界面已在最前端显示, GameletStackCBStoreHR" .. appID, "parent:", parent)
      return 0
    end
    Facade.UIManager:AsyncShowUI(UIName2ID["GameletStackCBStoreHR" .. appID .. parent], nil, nil, {
      iAppID = appID,
      tOpenArgs = openArgs,
      parent = parent
    })
  elseif nameID == UIName2ID.PandoraStackCB then
    if rawget(UIName2ID, "GameletStackCB" .. appID .. parent) == nil then
      UITable[UIName2ID["GameletStackCB" .. appID .. parent]] = {
        UILayer = EUILayer.Stack,
        LuaPath = "DFM.Business.Module.GameletModule.UI.GameletStackCB",
        BPKey = "WBP_GameletUIPanel"
      }
      loginfo("GameletLogic.ShowGameletStack add UIName2ID", "GameletStackCB" .. appID .. parent)
    end
    if topStackViewId == UIName2ID["GameletStackCB" .. appID .. parent] then
      log("该app 界面已在最前端显示, GameletStackCB" .. appID, "parent:", parent)
      return 0
    end
    Facade.UIManager:AsyncShowUI(UIName2ID["GameletStackCB" .. appID .. parent], nil, nil, {
      iAppID = appID,
      tOpenArgs = openArgs,
      parent = parent
    })
  elseif nameID == UIName2ID.PandoraStackNoCB then
    if rawget(UIName2ID, "GameletStackNoCB" .. appID .. parent) == nil then
      UITable[UIName2ID["GameletStackNoCB" .. appID .. parent]] = {
        UILayer = EUILayer.Stack,
        LuaPath = "DFM.Business.Module.GameletModule.UI.GameletStackNoCB",
        BPKey = "WBP_GameletUIPanel"
      }
      loginfo("GameletLogic.ShowGameletStack add UIName2ID", "GameletStackNoCB" .. appID .. parent)
    end
    if topStackViewId == UIName2ID["GameletStackNoCB" .. appID .. parent] then
      log("该app 界面已在最前端显示, GameletStackNoCB" .. appID, "parent:", parent)
      return 0
    end
    Facade.UIManager:AsyncShowUI(UIName2ID["GameletStackNoCB" .. appID .. parent], nil, nil, {
      iAppID = appID,
      tOpenArgs = openArgs,
      parent = parent
    })
  end
  return 0
end

-- Original source @GameletLogic.lua, lines 2063-2065.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:Tick]
GameletLogic.Tick = function(fDeltaTime)
  GameletLogic.CallGameletFuncPure("Tick", fDeltaTime)
end

-- Original source @GameletLogic.lua, lines 2067-2076.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SendShareResult]
GameletLogic.SendShareResult = function(result)
  local json_info = {
    type = LastShareType,
    content = LastShareAppID,
    result = result
  }
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(LastShareAppID, json_args)
end

-- Original source @GameletLogic.lua, lines 2078-2085.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SendAppShow]
GameletLogic.SendAppShow = function(appID)
  local json_info = {
    type = "pandoraAppShow"
  }
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(appID, json_args)
end

-- Original source @GameletLogic.lua, lines 2087-2093.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SendAllActivePandoraGameEvent]
GameletLogic.SendAllActivePandoraGameEvent = function(eventName, eventArgs, eventArgs2)
  logerror("GameletLogic.SendAllActivePandoraGameEvent eventName:", eventName, "eventArgs:", tostring(eventArgs), "eventArgs2:", tostring(eventArgs2))
  local ActiveAppList = Server.GameletServer:GetActiveAppList()
  for appID in pairs(ActiveAppList) do
    GameletLogic.SendPandoraGameEvent(appID, eventName, eventArgs, eventArgs2)
  end
end

-- Original source @GameletLogic.lua, lines 2095-2101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SendAllUIReadyAppPandoraGameEvent]
GameletLogic.SendAllUIReadyAppPandoraGameEvent = function(eventName, eventArgs, eventArgs2)
  logerror("GameletLogic.SendAllUIReadyAppPandoraGameEvent eventName:", eventName, "eventArgs:", tostring(eventArgs), "eventArgs2:", tostring(eventArgs2))
  local UIReadyAppList = Module.Gamelet.Field:GetUIReadAppTable()
  for appID in pairs(UIReadyAppList) do
    GameletLogic.SendPandoraGameEvent(appID, eventName, eventArgs, eventArgs2)
  end
end

-- Original source @GameletLogic.lua, lines 2103-2122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SendPandoraGameEvent]
GameletLogic.SendPandoraGameEvent = function(appID, eventName, eventArgs, eventArgs2)
  if eventArgs == nil then
    eventArgs = ""
  end
  if eventArgs2 == nil then
    eventArgs2 = ""
  end
  local json_info = {
    type = "pandoraGameEvent",
    appId = appID,
    eventName = eventName,
    eventArgs = eventArgs,
    eventArgs2 = eventArgs2
  }
  local json_args = Json.encode(json_info)
  GameletLogic.SendMessageToApp(appID, json_args)
end

-- Original source @GameletLogic.lua, lines 2131-2133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:OnLoadingGame2FrontendProcess]
GameletLogic.OnLoadingGame2FrontendProcess = function()
  GameletLogic.PreLoad()
end

-- Original source @GameletLogic.lua, lines 2135-2136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:OnLoadingFrontend2GameProcess]
GameletLogic.OnLoadingFrontend2GameProcess = function()
end

-- Original source @GameletLogic.lua, lines 2138-2145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:PreLoad]
GameletLogic.PreLoad = function()
  local loadingUIIdList = {
    UIName2ID.PandoraStackNoCB
  }
  logerror("GameletLogic.PreLoad()")
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
end

-- Original source @GameletLogic.lua, lines 2147-2149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ProcessSDKProtoLogic]
GameletLogic.ProcessSDKProtoLogic = function(proto)
  ProcessSDKProto(proto)
end

-- Original source @GameletLogic.lua, lines 2155-2217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowReward]
GameletLogic.ShowReward = function(ui, itemID, type, extraParam)
  local itemData = ItemBase:NewIns(itemID)
  if not itemData then
    logerror("GameletLogic.ShowReward itemData is nil, itemID: " .. itemID)
    return
  end
  Facade.HallSceneManager:ResetRootActorOffset()
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetCanInteractState", false)
  Module.Hero:ShowOperatorWatch("None")
  local wtImageRoot = ui:Wnd("DFScaleBox_0", UIWidgetBase)
  if wtImageRoot then
    wtImageRoot:Collapsed()
  end
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetIsAdapter", false)
  Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "ResetWeapon")
  local wtImageSprayBox = ui:Wnd("DFScaleBox_Spray", UIWidgetBase)
  if wtImageSprayBox then
    wtImageSprayBox:Collapsed()
  end
  local wtVoicePanel = ui:Wnd("PlatformPaddingBox_3", UIWidgetBase)
  if wtVoicePanel then
    wtVoicePanel:Collapsed()
  end
  local wtGesturePanel = ui:Wnd("WBP_Common_ScaleBg", UIWidgetBase)
  if wtGesturePanel then
    wtGesturePanel:Collapsed()
  end
  local extraParamString = Json.encode(extraParam)
  logerror("GameletLogic.ShowReward itemID: " .. itemID .. " type: " .. type .. " extraParam: " .. extraParamString)
  if itemData.itemMainType == EItemType.WeaponSkin then
    GameletLogic.ShowWeaponSkin(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.Adapter then
    GameletLogic.ShowAdapter(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.SocialAppearance and itemData.itemSubType == ESocialAppearanceType.SocialAvatarTab then
    GameletLogic.ShowSocialAvatarTab(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.SocialAppearance and itemData.itemSubType == ESocialAppearanceType.SocialMilitaryTab then
    GameletLogic.ShowSocialMilitaryTab(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.HeroAccessory and itemData.itemSubType == EHeroAccessroy.Card then
    GameletLogic.ShowCard(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.CollectionProp or itemData.id == ECurrencyItemId.Diamond then
    GameletLogic.ShowDiamond(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.Fashion then
    GameletLogic.ShowFashion(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.HeroAccessory and itemData.itemSubType == EHeroAccessroy.SparyPaint then
    GameletLogic.ShowSparyPaintInfo(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.HeroAccessory and itemData.itemSubType == EHeroAccessroy.Lines then
    GameletLogic.ShowVoice(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.VehicleSkin then
    GameletLogic.ShowVehicleSkin(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.HeroAccessory and itemData.itemSubType == EHeroAccessroy.Gesture then
    GameletLogic.ShowGesture(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.HeroAccessory and itemData.itemSubType == EHeroAccessroy.AnimShow then
    GameletLogic.ShowAnimShow(ui, itemData, type, extraParam)
  elseif itemData.itemMainType == EItemType.CollectableItem then
    GameletLogic.ShowCollectableItem(ui, itemData, type, extraParam)
  else
    GameletLogic.ShowOther(ui, itemData, type, extraParam)
  end
end

-- Original source @GameletLogic.lua, lines 2219-2236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowWeaponSkin]
GameletLogic.ShowWeaponSkin = function(ui, itemData, type, extraParam)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallMall)
    
    if extraParam and extraParam.tabID then
      Facade.HallSceneManager:SetDisplayBackground(extraParam.tabID, true)
    end
    Facade.HallSceneManager:SetBackgroundScale("WeaponShowBG")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetWeaponDisplayType", "")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetIsAdapter", false)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayWeaponAutoBoundAdapter", itemData:GetRawDescObj(), false, false)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "DestroyWatch")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetCanInteractState", true)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallMall, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2238-2258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowAdapter]
GameletLogic.ShowAdapter = function(ui, itemData, type, extraParam)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallMall)
    
    if extraParam and extraParam.tabID then
      Facade.HallSceneManager:SetDisplayBackground(extraParam.tabID, true)
    end
    Facade.HallSceneManager:SetBackgroundScale("WeaponShowBG")
    Facade.HallSceneManager:SetRootActorOffset("WatchMeshShow", 6, EOffsetType.ZOffset)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetEnableTrans", true)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetShowWeaponPendant", false)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetIsAdapter", true)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetDisplayPendant", itemData:GetRawDescObj(), itemData.id, true)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "DestroyWatch")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallMall, "SetCanInteractState", true)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallMall, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2260-2262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowSocialAvatarTab]
GameletLogic.ShowSocialAvatarTab = function(ui, itemData, type, extraParam)
  GameletLogic.ShowIcon(ui, itemData, type, extraParam, 1)
end

-- Original source @GameletLogic.lua, lines 2264-2266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowSocialMilitaryTab]
GameletLogic.ShowSocialMilitaryTab = function(ui, itemData, type, extraParam)
  GameletLogic.ShowIcon(ui, itemData, type, extraParam, 3)
end

-- Original source @GameletLogic.lua, lines 2272-2274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowCard]
GameletLogic.ShowCard = function(ui, itemData, type, extraParam)
  GameletLogic.ShowIcon(ui, itemData, type, extraParam, 4)
end

-- Original source @GameletLogic.lua, lines 2276-2282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowDiamond]
GameletLogic.ShowDiamond = function(ui, itemData, type, extraParam)
  if IsHD() then
    GameletLogic.ShowIcon(ui, itemData, type, extraParam, 1)
  else
    GameletLogic.ShowIcon(ui, itemData, type, extraParam, 5)
  end
end

-- Original source @GameletLogic.lua, lines 2284-2293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowFashion]
GameletLogic.ShowFashion = function(ui, itemData, type, extraParam)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallHero)
    
    local HeroId = Server.HeroServer:GetBelongedHeroIdByHeroFashionId(tostring(itemData.id))
    Module.Hero:SetCurShowHeroById(HeroId)
    Module.Hero:PlayCharacterAnimSeqByFashionId(tostring(HeroId), itemData.id, false, "None", true)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallHero, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2295-2349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowSparyPaintInfo]
GameletLogic.ShowSparyPaintInfo = function(ui, itemData, type, extraParam)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallMall)
    
    if extraParam and extraParam.tabID then
      Facade.HallSceneManager:SetDisplayBackground(extraParam.tabID, true)
    end
    Facade.HallSceneManager:SetBackgroundScale("WeaponShowBG")
    local itemAsset = ItemConfigTool.GetItemAssetById(itemData.id)
    local iconPath
    if itemAsset and itemAsset.ItemIconPath then
      iconPath = itemAsset.ItemIconPath
    else
      return
    end
    if iconPath then
      local SprayPaintDatas = HeroHelperTool.GetAllSprayPaintData()
      local SprayPaintData = SprayPaintDatas[itemData.id]
      if SprayPaintData ~= nil then
        do
          local imgPath = SprayPaintData.SprayPaintDisplay
          if not imgPath or string.len(imgPath) <= 0 then
            return
          end
          
          local function SetTextureParam(self, imageAsset, bAutoResize)
            local wtImageSpray = self:Wnd("DFImage_Spray", UIImage)
            if wtImageSpray == nil then
              return
            end
            local wtImageSprayBox = ui:Wnd("DFScaleBox_Spray", UIWidgetBase)
            if wtImageSprayBox == nil then
              return
            end
            local DynamicMatIns = wtImageSpray:GetDynamicMaterial()
            wtImageSprayBox:SelfHitTestInvisible()
            if DynamicMatIns then
              DynamicMatIns:SetTextureParameterValue("Texture_Flipbook", imageAsset)
              DynamicMatIns:SetScalarParameterValue("X_Flipbook", SprayPaintData.SprayPaintOffset[1])
              DynamicMatIns:SetScalarParameterValue("Y_Flipbook", SprayPaintData.SprayPaintOffset[2])
            end
          end
          
          ResImageUtil.AsyncLoadImgObjByPath(imgPath, true, SetTextureParam, ui)
        end
      end
    else
      return
    end
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallMall, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2351-2394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowVoice]
GameletLogic.ShowVoice = function(ui, itemData, type, extraParam)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallMall)
    
    if extraParam and extraParam.tabID then
      Facade.HallSceneManager:SetDisplayBackground(extraParam.tabID, true)
    end
    Facade.HallSceneManager:SetBackgroundScale("WeaponShowBG")
    local wtVoicePanel = ui:Wnd("PlatformPaddingBox_3", UIWidgetBase)
    if wtVoicePanel then
      wtVoicePanel:SelfHitTestInvisible()
    end
    local wtStaffLotteryVoiceWidget = ui:Wnd("WBP_StaffLottery_Voice", UIWidgetBase)
    if not wtStaffLotteryVoiceWidget then
      logerror("GameletLogic.ShowVoice wtStaffLotteryVoiceWidget is nil")
      return
    end
    local itemIDList
    if extraParam and extraParam.itemIDList then
      itemIDList = string.split(extraParam.itemIDList, ",")
    end
    if not itemIDList or #itemIDList <= 0 then
      logerror("GameletLogic.ShowVoice itemIDList is nil")
      return
    end
    local linesDataRow = HeroHelperTool.GetLinesData(itemIDList[1])
    if not linesDataRow then
      logerror("GameletLogic.ShowVoice linesDataRow is nil, ID: " .. itemIDList[1])
      return
    end
    local belongedHeroID = linesDataRow.BelongedHeroIDs and linesDataRow.BelongedHeroIDs[1]
    wtStaffLotteryVoiceWidget:SetData(extraParam.itemIDList, tonumber(belongedHeroID))
    wtStaffLotteryVoiceWidget:Visible()
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallMall, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2396-2409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowVehicleSkin]
GameletLogic.ShowVehicleSkin = function(ui, itemData, type, extraParam)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallVehicle)
    
    local vehicleId = VehicleHelperTool.GetItemIdBySkinID(itemData.id)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "SetVehicleDisplayType", vehicleId, 1)
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallVehicle, "LoadVehicleLevel", itemData.id, vehicleId)
    Module.Vehicle:ProcessDisposeByActorID(1)
    Module.Vehicle:SetQualityEnv(itemData.id)
    Module.Vehicle:LoadVehicleFromSkinID(itemData.id, 1)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallVehicle, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2411-2422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowGesture]
GameletLogic.ShowGesture = function(ui, itemData, type, extraParam)
  local wtGesturePanel = ui:Wnd("WBP_Common_ScaleBg", UIWidgetBase)
  if wtGesturePanel then
    wtGesturePanel:SelfHitTestInvisible()
  end
  local CommonVideoComponent = require("DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoComponent")
  local mediaComponent = ui:Wnd("WBP_CommonVideoComponent", CommonVideoComponent)
  mediaComponent:InitComponent(false)
  mediaComponent:Play(itemData.id)
end

-- Original source @GameletLogic.lua, lines 2424-2445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowAnimShow]
GameletLogic.ShowAnimShow = function(ui, itemData, type, extraParam)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallHero)
    
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "ResetCharacterSequence")
    Facade.HallSceneManager:CallSceneCtrlFunctionBySubstage(ESubStage.HallHero, "StopCameraFade")
    local iItemID = itemData.id
    local HeroActionAnimData = HeroHelperTool.GetAllAnimShowData()
    if HeroActionAnimData[iItemID] then
      local belongedHeorIds = HeroActionAnimData[iItemID].BelongedHeroIDs
      local defFashionId = Server.HeroServer:GetHeroDefFashionID(belongedHeorIds[1])
      if defFashionId == 0 then
        defFashionId = 30000020002
      end
      local HeroId = Server.HeroServer:GetBelongedHeroIdByHeroFashionId(tostring(defFashionId))
      Module.Hero:PlayActionShowAnim(tostring(HeroId), iItemID)
    end
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallHero, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2447-2456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowCollectableItem]
GameletLogic.ShowCollectableItem = function(ui, itemData, type, extraParam)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.CollectionLibrary)
    
    Module.CollectionRoom:SpawnLimitedPickupActorAlwaysVisible(extraParam.collectionGridID, itemData.id)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.CollectionLibrary, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2458-2474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:ShowIcon]
GameletLogic.ShowIcon = function(ui, itemData, type, extraParam, size)
  local function fAllLevelFinishCallback()
    Facade.GameFlowManager:EnterSubStage(ESubStage.HallMall)
    
    if extraParam and extraParam.tabID then
      Facade.HallSceneManager:SetDisplayBackground(extraParam.tabID, true)
    end
    Facade.HallSceneManager:SetBackgroundScale("WeaponShowBG")
    local wtImageRoot = ui:Wnd("DFScaleBox_0", UIWidgetBase)
    wtImageRoot:SelfHitTestInvisible()
    ui:SetSize(size)
    GameletLogic.SetIcon(ui, itemData, type, extraParam)
  end

  Facade.LevelLoadManager:AsyncOperateStreamLevelsBySubStage(ESubStage.HallMall, true, nil, fAllLevelFinishCallback, false, 30)
end

-- Original source @GameletLogic.lua, lines 2476-2493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:SetIcon]
GameletLogic.SetIcon = function(ui, itemData, type, extraParam)
  local itemAsset = ItemConfigTool.GetItemAssetById(itemData.id)
  local iconPath = ""
  if itemAsset ~= nil then
    iconPath = itemAsset.ItemIconPath
  end
  local gameItemRow = ItemConfigTool.GetItemConfigById(itemData.id)
  if gameItemRow and gameItemRow.MallItemIcon and gameItemRow.MallItemIcon ~= "" then
    iconPath = gameItemRow.MallItemIcon
  end
  local wtImageIcon = ui:Wnd("DFImage_191", UIImage)
  if iconPath ~= "" then
    wtImageIcon:AsyncSetImagePath(iconPath, true)
  end
end

-- Original source @GameletLogic.lua, lines 2495-2505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.Logic.GameletLogic][string:RestoreMusicVolume]
GameletLogic.RestoreMusicVolume = function()
  local volume = Facade.ConfigManager:GetNumber("GameletValumeMusic", -1)
  if 0 <= volume then
    Module.SystemSetting:ProcessVolumeMusic_temp(volume)
    logerror("RestoreMusicVolume unmute music, restore volume", volume)
  else
    logerror("RestoreMusicVolume unmute music, no saved volume", volume)
  end
  Facade.ConfigManager:SetNumber("GameletValumeMusic", -1)
  logerror("RestoreMusicVolume unmute music, clear saved volume")
end

return GameletLogic
