-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GameletModule.GameletModule
-- Debug sources: @GameletModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GameletModule = {}

-- Original source @GameletModule.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnBaseResultNotifyEvent].<upvalue:log>
GameletModule.OnBaseResultNotifyEvent = function(...)
  loginfo("[GameletModule]", ...)
end

-- Original source @GameletModule.lua, lines 21-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:Ctor]
GameletModule.Ctor = function(self)
  self._tLastTickTime = TimeUtil.GetCurrentTimeMillis()
  self.MicroOfficialClickTime = 0
  self._simulateDragTestTimer = nil
  self._simulateDragTestMouseDown = false
  self._simulateTouchDragTestTimer = nil
  self._simulateTouchDragTestState = nil
end

-- Original source @GameletModule.lua, lines 35-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnInitModule]
GameletModule.OnInitModule = function(self)
  GameletLogic.AddListener()
  self:AddLuaEvent(Module.Pay.Config.Events.evtOnPayFinished, self._OnPayFinishedEvent, self)
  self:AddLuaEvent(Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback, self._OnGCloudSDKWebBrowserCallback, self)
  self:AddLuaEvent(Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback, self._OnSDKWebBrowserCallback, self)
  self:AddLuaEvent(Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose, self._OnSDKWebBrowserClose, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPopUIChanged, self._OnPopUIChanged, self)
  self:StartTick()
end

-- Original source @GameletModule.lua, lines 50-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnLoadModule]
GameletModule.OnLoadModule = function(self)
end

-- Original source @GameletModule.lua, lines 61-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnDestroyModule]
GameletModule.OnDestroyModule = function(self)
  self:_StopSimulateTouchDragTest(true)
  self:_StopSimulateDragTest(true)
  self:StopTick()
  GameletLogic.RemoveListener()
  self:RemoveLuaEvent(Module.Pay.Config.Events.evtOnPayFinished)
  self:RemoveLuaEvent(Module.GCloudSDK.Config.Events.evtOnGCloudSDKWebBrowserCallback)
  self:RemoveLuaEvent(Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserCallback)
  self:RemoveLuaEvent(Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose)
  self:RemoveLuaEvent(Facade.UIManager.Events.evtPopUIChanged)
end

-- Original source @GameletModule.lua, lines 74-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnGameFlowChangeLeave]
GameletModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  GameletLogic.SendAllActivePandoraGameEvent("GameFlowLeave", gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @GameletModule.lua, lines 82-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnGameFlowChangeEnter]
GameletModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  logerror("GameletModule:OnGameFlowChangeEnter", "gameFlowType", gameFlowType)
  if not Module.Gamelet.Field:IsPandoraOpen() then
    logerror("GameletModule:OnGameFlowChangeEnter Pandora is closed")
    return
  end
  GameletLogic.SendAllActivePandoraGameEvent("GameFlowEnter", gameFlowType)
  self:RestoreMusicVolume()
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    if gameFlowType == EGameFlowStageType.LobbyToLogin then
      log("局外切换到登录")
      GameletLogic.CloseSDK()
    else
      if Module.Gamelet.Field:GetSdkStatus() == 1 and MemoryUtil.IsLogicLowMemoryDevice() then
        logerror("Lobby，open SDK")
        GameletLogic.OpenSDK()
        LogAnalysisTool.SignButtonClicked(ButtonIdEnum.PandoraOpenSDKLessMemory)
      end
      self:StartTick()
    end
  else
    if Module.Gamelet.Field:GetSdkStatus() == 2 and MemoryUtil.IsLogicLowMemoryDevice() then
      logerror("Game，close SDK")
      GameletLogic.CloseSDK()
    end
    self:StopTick()
  end
end

-- Original source @GameletModule.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:_OnPayFinishedEvent]
GameletModule.OnPayFinishedEvent = function(self, resultCode)
  GameletLogic.SendPandoraPayRsp(resultCode)
end

-- Original source @GameletModule.lua, lines 122-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:_OnGCloudSDKWebBrowserCallback]
GameletModule.OnGCloudSDKWebBrowserCallback = function(self, type, jsonData)
  loginfo("GameletModule._OnThirdSDKWebBrowserCallback type:", type, " jsonData:", jsonData)
  if type == nil then
    type = ""
  end
  if string.isempty(jsonData) then
    GameletLogic.SendAllActivePandoraGameEvent("GCloudSDKWebBrowserCallback", type, "")
    return
  end
  local JsonData = Json.decode(jsonData)
  if JsonData.goToRecharge then
    GameletLogic.SendAllActivePandoraGameEvent("GCloudSDKWebBrowserCallback", type, jsonData)
  end
end

-- Original source @GameletModule.lua, lines 137-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:_OnSDKWebBrowserCallback]
GameletModule.OnSDKWebBrowserCallback = function(self, param)
  loginfo("GameletModule._OnSDKWebBrowserCallback param:", param)
  if param == nil then
    param = ""
  end
  if param == "goToRecharge" then
    loginfo("GameletModule._OnSDKWebBrowserCallback goToRecharge")
    GameletLogic.SendAllActivePandoraGameEvent("SDKWebBrowserCallback", param)
  else
    loginfo("GameletModule._OnSDKWebBrowserCallback ", param)
    GameletLogic.SendAllActivePandoraGameEvent("SDKWebBrowserCallback", param)
  end
end

-- Original source @GameletModule.lua, lines 151-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:_OnSDKWebBrowserClose]
GameletModule.OnSDKWebBrowserClose = function(self)
  logerror("GameletModule _OnSDKWebBrowserClose")
  GameletLogic.SendAllActivePandoraGameEvent("SDKWebBrowserClose")
end

-- Original source @GameletModule.lua, lines 156-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:_OnPopUIChanged]
GameletModule.OnPopUIChanged = function(self, curLastPopIdx)
  logerror("GameletModule _OnPopUIChanged", "curLastPopIdx", curLastPopIdx)
  GameletLogic.SendAllUIReadyAppPandoraGameEvent("PopUIChange", curLastPopIdx)
end

-- Original source @GameletModule.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnLoadingLogin2Frontend]
GameletModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
  GameletLogic.OnLoadingLogin2FrontendProcess(gameFlowType)
end

-- Original source @GameletModule.lua, lines 172-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnLoadingGame2Frontend]
GameletModule.OnLoadingGame2Frontend = function(self, gameFlowType)
  GameletLogic.OnLoadingGame2FrontendProcess(gameFlowType)
end

-- Original source @GameletModule.lua, lines 177-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnLoadingFrontend2Game]
GameletModule.OnLoadingFrontend2Game = function(self, gameFlowType)
  GameletLogic.OnLoadingFrontend2GameProcess(gameFlowType)
end

-- Original source @GameletModule.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:IsShowGameletEntrance]
GameletModule.IsShowGameletEntrance = function(self, appId)
  return self.Field:GetActiveApp(appId)
end

-- Original source @GameletModule.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OpenApp]
GameletModule.OpenApp = function(self, appId, openArgs)
  GameletLogic.OpenApp(appId, openArgs)
end

-- Original source @GameletModule.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:CloseApp]
GameletModule.CloseApp = function(self, appId)
  GameletLogic.CloseApp(appId)
end

-- Original source @GameletModule.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:ShowGameletStackNoCB]
GameletModule.ShowGameletStackNoCB = function(self, appId, openArgs, parent)
  return GameletLogic.ShowGameletStack(appId, openArgs, UIName2ID.PandoraStackNoCB, parent)
end

-- Original source @GameletModule.lua, lines 205-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:ShowGameletStackCB]
GameletModule.ShowGameletStackCB = function(self, appId, openArgs, parent)
  return GameletLogic.ShowGameletStack(appId, openArgs, UIName2ID.PandoraStackCB, parent)
end

-- Original source @GameletModule.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:ShowGameletStackCBStoreHR]
GameletModule.ShowGameletStackCBStoreHR = function(self, appId, openArgs, parent)
  return GameletLogic.ShowGameletStack(appId, openArgs, UIName2ID.PandoraStackCBStoreHR, parent)
end

-- Original source @GameletModule.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:IsAppRedDot]
GameletModule.IsAppRedDot = function(self, appId)
  return self.Field:IsAppIDRedDot(appId)
end

-- Original source @GameletModule.lua, lines 218-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:IsAppIDTaskFinish]
GameletModule.IsAppIDTaskFinish = function(self, appId)
  return self.Field:IsAppIDTaskFinish(appId)
end

-- Original source @GameletModule.lua, lines 223-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:SendAppShow]
GameletModule.SendAppShow = function(self, appId)
  GameletLogic.SendAppShow(appId)
end

-- Original source @GameletModule.lua, lines 228-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:SendPandoraGameEvent]
GameletModule.SendPandoraGameEvent = function(self, appID, eventName, eventArgs)
  GameletLogic.SendPandoraGameEvent(appID, eventName, eventArgs)
end

-- Original source @GameletModule.lua, lines 233-235.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:SendAllActivePandoraGameEvent]
GameletModule.SendAllActivePandoraGameEvent = function(self, eventName, eventArgs)
  GameletLogic.SendAllActivePandoraGameEvent(eventName, eventArgs)
end

-- Original source @GameletModule.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:IsAppReady]
GameletModule.IsAppReady = function(self, appId)
  return Module.Gamelet.Field:GetActiveApp(appId) ~= nil
end

-- Original source @GameletModule.lua, lines 255-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:ShowAppDownloadTip].<upvalue:FormatBytes>
GameletModule.ShowAppDownloadTip = function(bytes)
  bytes = bytes or 0
  if bytes < 0 then
    bytes = 0
  end
  local KB = 1024
  local MB = 1048576
  if bytes < MB then
    local kb = math.floor(bytes / KB + 0.5)
    if kb < 1 and 0 < bytes then
      kb = 1
    end
    return string.format("%dKB", kb)
  else
    local mb = bytes / MB
    return string.format("%.1fMB", mb)
  end
end

-- Original source @GameletModule.lua, lines 276-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:ShowAppDownloadTip]
GameletModule.ShowAppDownloadTip__L276_321 = function(self, appId)
  self:PrintAppDownloadInfo()
  if not appId then
    logerror("GameletModule:ShowAppDownloadTip appId is nil")
    return GameletModule.EAppDownloadTipState.AllComplete
  end
  if not Server.GameletServer:GetAppDownloadInfo(appId) then
    Module.CommonTips:ShowSimpleTip(self.Config.Loc.AppResListFetching)
    return GameletModule.EAppDownloadTipState.ResListFetching
  end
  local downloaded, total, hasFailed, allResSuccess = Server.GameletServer:GetAppResourceSummary(appId)
  local appComplete = Server.GameletServer:IsAppDownloadComplete(appId)
  if hasFailed then
    Module.CommonTips:ShowSimpleTip(self.Config.Loc.AppResDownloadFailed)
    return GameletModule.EAppDownloadTipState.ResFailed
  end
  if not allResSuccess then
    local tipText = string.format(self.Config.Loc.AppResDownloading, FormatBytes(downloaded), FormatBytes(total))
    Module.CommonTips:ShowSimpleTip(tipText)
    return GameletModule.EAppDownloadTipState.ResDownloading
  end
  if not appComplete then
    Module.CommonTips:ShowSimpleTip(self.Config.Loc.AppDataDownloading)
    return GameletModule.EAppDownloadTipState.AppDownloading
  end
  Module.CommonTips:ShowSimpleTip(self.Config.Loc.AppResOrganizing)
  return GameletModule.EAppDownloadTipState.AllComplete
end

-- Original source @GameletModule.lua, lines 324-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:PrintAppDownloadInfo]
GameletModule.PrintAppDownloadInfo = function(self)
  local allInfo = Server.GameletServer:GetAllAppDownloadInfo()
  if not allInfo or next(allInfo) == nil then
    logerror("GameletModule:PrintAppDownloadInfo no app download info")
    return
  end
  for appId, info in pairs(allInfo) do
    local downloaded, total, hasFailed, allResSuccess = Server.GameletServer:GetAppResourceSummary(appId)
    logerror(string.format("GameletModule:PrintAppDownloadInfo appId:%s|appStatus:%s|resTotal:%d/%d bytes|hasFailed:%s|allResSuccess:%s", tostring(appId), tostring(info.appStatus), downloaded, total, tostring(hasFailed), tostring(allResSuccess)))
    if info.resources then
      for resName, res in pairs(info.resources) do
        logerror(string.format("    resName:%s|status:%s|size:%d/%d|errCode:%s", tostring(resName), tostring(res.status), res.downloadedSize or 0, res.resSize or 0, tostring(res.errCode)))
      end
    end
  end
end

-- Original source @GameletModule.lua, lines 360-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:OnBaseResultNotifyEvent]
GameletModule.OnBaseResultNotifyEvent__L360_404 = function(self, method_id, ret_code, ret_msg, third_code, third_msg, extra_json)
  log("GameletLogic.OnBaseResultNotifyEvent", method_id, ret_code, ret_msg, third_code, third_msg, extra_json)
  if extra_json ~= "" and extra_json then
    local appID = "10001"
    local type = "shareResult"
    local result = "success"
    local extra_json_tb = Json.decode(extra_json)
    if extra_json_tb ~= nil and extra_json_tb.DFMAppID ~= nil then
      appID = extra_json_tb.DFMAppID
    end
    if extra_json_tb ~= nil and extra_json_tb.DFMType ~= nil then
      type = extra_json_tb.DFMType
    end
    if ret_code ~= 0 then
      result = "fail"
    else
      result = "success"
    end
    if extra_json_tb == nil or extra_json_tb.DFMAppID == nil or extra_json_tb.DFMType == nil then
      GameletLogic.SendShareResult(result)
      return
    end
    local json_info = {
      type = type,
      content = appID,
      result = result
    }
    local json_args = Json.encode(json_info)
    GameletLogic.SendMessageToApp(appID, json_args)
  else
    local result = "success"
    if ret_code ~= 0 then
      result = "fail"
    else
      result = "success"
    end
    GameletLogic.SendShareResult(result)
  end
end

-- Original source @GameletModule.lua, lines 411-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:StartTick]
GameletModule.StartTick = function(self)
  self:StopTick()
  if Module.Gamelet.Field:IsPandoraOpen() then
    loginfo("GameletModulGameletModulee:StartTick(), fps", 1 / Module.Gamelet.Field:GetGameletFps())
    self.TimeHandleTick = Timer:NewIns(1 / Module.Gamelet.Field:GetGameletFps(), 0)
    self.TimeHandleTick:AddListener(self.TickFunc, self)
    self.TimeHandleTick:Start()
  end
end

-- Original source @GameletModule.lua, lines 423-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:StopTick]
GameletModule.StopTick = function(self)
  loginfo("GameletModule:StopTick()")
  if self.TimeHandleTick then
    self.TimeHandleTick:Release()
    self.TimeHandleTick = nil
  end
end

-- Original source @GameletModule.lua, lines 431-434.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:CloseSDK]
GameletModule.CloseSDK = function(self)
  GameletLogic.CloseSDK()
  logerror("GameletModule:StopSDK")
end

-- Original source @GameletModule.lua, lines 436-441.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:TickFunc]
GameletModule.TickFunc = function(self)
  local tNow = TimeUtil.GetCurrentTimeMillis()
  GameletLogic.Tick(tNow - self._tLastTickTime)
  self._tLastTickTime = tNow
end

-- Original source @GameletModule.lua, lines 443-446.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:RefreshTick]
GameletModule.RefreshTick = function(self)
  self:StopTick()
  self:StartTick()
end

-- Original source @GameletModule.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:TestProto]
GameletModule.TestProto = function(self, proto)
  GameletLogic.ProcessSDKProtoLogic(proto)
end

-- Original source @GameletModule.lua, lines 452-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:_SendSimulateTestProto]
GameletModule.SendSimulateTestProto = function(self, proto)
  GameletLogic.ProcessSDKProtoLogic(Json.encode(proto))
end

-- Original source @GameletModule.lua, lines 456-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:_StopSimulateDragTest]
GameletModule.StopSimulateDragTest = function(self, bReleaseMouse)
  if self._simulateDragTestTimer then
    Timer.CancelDelay(self._simulateDragTestTimer)
    self._simulateDragTestTimer = nil
  end
  if bReleaseMouse and self._simulateDragTestMouseDown then
    self:_SendSimulateTestProto({
      type = "pandoraSimulateBindKeyEvent",
      KeyName = "LeftMouseButton",
      InputEvent = 1,
      AmountDepressed = 0,
      bGamepad = false,
      PlayerIndex = 0
    })
  end
  self._simulateDragTestMouseDown = false
end

-- Original source @GameletModule.lua, lines 476-565.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:TestSimulateDragRightToLeft]
GameletModule.TestSimulateDragRightToLeft = function(self, startX, endX, screenY, duration, stepCount)
  self:_StopSimulateDragTest(true)
  local viewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
  if not viewportSize or viewportSize.X <= 0 or 0 >= viewportSize.Y then
    logerror("GameletModule:TestSimulateDragRightToLeft invalid viewport size")
    return
  end
  startX = math.floor(startX or viewportSize.X * 0.75)
  endX = math.floor(endX or viewportSize.X * 0.25)
  screenY = math.floor(screenY or viewportSize.Y * 0.5)
  duration = math.max(tonumber(duration) or 0.6, 0.1)
  stepCount = math.max(math.floor(tonumber(stepCount) or 36), 1)
  if startX <= endX then
    logerror("GameletModule:TestSimulateDragRightToLeft startX must be greater than endX", startX, endX)
    return
  end
  local playerIndex = 0
  local interval = duration / stepCount
  local step = 0
  local previousX = startX
  self:_SendSimulateTestProto({
    type = "pandoraSimulateSetMouseLocation",
    ScreenX = startX,
    ScreenY = screenY,
    PlayerIndex = playerIndex
  })
  self:_SendSimulateTestProto({
    type = "pandoraSimulateBindKeyEvent",
    KeyName = "LeftMouseButton",
    InputEvent = 0,
    AmountDepressed = 1,
    bGamepad = false,
    PlayerIndex = playerIndex
  })
  self._simulateDragTestMouseDown = true
  self._simulateDragTestTimer = Timer.DelayCallSomeTimes(interval, stepCount, function(this)
    step = step + 1
    local progress = step / stepCount
    local currentX = math.floor(startX + (endX - startX) * progress + 0.5)
    local deltaX = currentX - previousX
    previousX = currentX
    this:_SendSimulateTestProto({
      type = "pandoraSimulateSetMouseLocation",
      ScreenX = currentX,
      ScreenY = screenY,
      PlayerIndex = playerIndex
    })
    this:_SendSimulateTestProto({
      type = "pandoraSimulateBindAxisKeyEvent",
      AxisKeyName = "MouseX",
      Delta = deltaX,
      DeltaTime = interval,
      NumSamples = 1,
      bGamepad = false,
      PlayerIndex = playerIndex
    })
    if step >= stepCount then
      this:_SendSimulateTestProto({
        type = "pandoraSimulateBindKeyEvent",
        KeyName = "LeftMouseButton",
        InputEvent = 1,
        AmountDepressed = 0,
        bGamepad = false,
        PlayerIndex = playerIndex
      })
      this._simulateDragTestMouseDown = false
      this._simulateDragTestTimer = nil
      loginfo("GameletModule:TestSimulateDragRightToLeft finished", startX, endX, screenY, duration, stepCount)
    end
  end, self)
end

-- Original source @GameletModule.lua, lines 567-585.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:_StopSimulateTouchDragTest]
GameletModule.StopSimulateTouchDragTest = function(self, bEndTouch)
  if self._simulateTouchDragTestTimer then
    Timer.CancelDelay(self._simulateTouchDragTestTimer)
    self._simulateTouchDragTestTimer = nil
  end
  local state = self._simulateTouchDragTestState
  if bEndTouch and state then
    self:_SendSimulateTestProto({
      type = "pandoraSimulateBindTouchEvent",
      TouchIndex = state.touchIndex,
      TouchType = 5,
      ScreenX = state.screenX,
      ScreenY = state.screenY,
      PlayerIndex = state.playerIndex
    })
  end
  self._simulateTouchDragTestState = nil
end

-- Original source @GameletModule.lua, lines 588-678.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:TestSimulateTouchDragRightToLeft]
GameletModule.TestSimulateTouchDragRightToLeft = function(self, startX, endX, screenY, duration, stepCount, touchIndex)
  self:_StopSimulateTouchDragTest(true)
  local viewportSize = UWidgetLayoutLibrary.GetViewportSize(GetWorld())
  if not viewportSize or viewportSize.X <= 0 or 0 >= viewportSize.Y then
    logerror("GameletModule:TestSimulateTouchDragRightToLeft invalid viewport size")
    return
  end
  startX = math.floor(startX or viewportSize.X * 0.75)
  endX = math.floor(endX or viewportSize.X * 0.25)
  screenY = math.floor(screenY or viewportSize.Y * 0.5)
  duration = math.max(tonumber(duration) or 0.6, 0.1)
  stepCount = math.max(math.floor(tonumber(stepCount) or 36), 1)
  touchIndex = math.floor(tonumber(touchIndex) or 0)
  if startX <= endX then
    logerror("GameletModule:TestSimulateTouchDragRightToLeft startX must be greater than endX", startX, endX)
    return
  end
  if touchIndex < 0 or 9 < touchIndex then
    logerror("GameletModule:TestSimulateTouchDragRightToLeft invalid touchIndex", touchIndex)
    return
  end
  local playerIndex = 0
  local interval = duration / stepCount
  local step = 0
  self._simulateTouchDragTestState = {
    touchIndex = touchIndex,
    screenX = startX,
    screenY = screenY,
    playerIndex = playerIndex
  }
  self:_SendSimulateTestProto({
    type = "pandoraSimulateBindTouchEvent",
    TouchIndex = touchIndex,
    TouchType = 0,
    ScreenX = startX,
    ScreenY = screenY,
    PlayerIndex = playerIndex
  })
  self._simulateTouchDragTestTimer = Timer.DelayCallSomeTimes(interval, stepCount, function(this)
    step = step + 1
    local progress = step / stepCount
    local currentX = math.floor(startX + (endX - startX) * progress + 0.5)
    local state = this._simulateTouchDragTestState
    if not state then
      return
    end
    state.screenX = currentX
    this:_SendSimulateTestProto({
      type = "pandoraSimulateBindTouchEvent",
      TouchIndex = touchIndex,
      TouchType = 1,
      ScreenX = currentX,
      ScreenY = screenY,
      PlayerIndex = playerIndex
    })
    if step >= stepCount then
      this:_SendSimulateTestProto({
        type = "pandoraSimulateBindTouchEvent",
        TouchIndex = touchIndex,
        TouchType = 5,
        ScreenX = currentX,
        ScreenY = screenY,
        PlayerIndex = playerIndex
      })
      this._simulateTouchDragTestState = nil
      this._simulateTouchDragTestTimer = nil
      loginfo("GameletModule:TestSimulateTouchDragRightToLeft finished", startX, endX, screenY, duration, stepCount, touchIndex)
    end
  end, self)
end

-- Original source @GameletModule.lua, lines 682-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:TestAppReadyEvent]
GameletModule.TestAppReadyEvent = function(self, appID)
  local res = {appId = appID}
  Module.Gamelet.Config.evtPandoraShowEntrance:Invoke(res)
end

-- Original source @GameletModule.lua, lines 689-725.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:PrintAppLog]
GameletModule.PrintAppLog = function(self)
  logerror("GameletModule:PrintAppLog GameletSdk status:" .. Module.Gamelet.Field:GetSdkStatus())
  local ActiveAppList = Server.GameletServer:GetActiveAppList()
  for appID, v in pairs(ActiveAppList) do
    local app_info = Json.encode(v)
    logerror("GameletModule:PrintAppLog ActiveAppList appID:" .. appID .. "|info:" .. app_info)
  end
  local ActivityTable = Server.ActivityServer:GetActivityInfosByType(ActivityType.ActivityTypePandora)
  for index, actv in pairs(ActivityTable) do
    logerror("GameletModule:PrintAppLog ActivityTable appID:" .. actv.pandora_info.app_id .. "|openArgs:" .. actv.pandora_info.open_args .. "|activityID:" .. actv.actv_id .. "|start time:" .. actv.start_date .. "|end time:" .. actv.end_date)
  end
  ActivityTable = Server.ActivityServer:GetActivityInfosByType(ActivityType.ActivityTypePandoraWithTask)
  for index, actv in pairs(ActivityTable) do
    logerror("GameletModule:PrintAppLog ActivityTable appID:" .. actv.pandora_info.app_id .. "|openArgs:" .. actv.pandora_info.open_args .. "|activityID:" .. actv.actv_id .. "|start time:" .. actv.start_date .. "|end time:" .. actv.end_date)
  end
  local recommondata = Server.StoreServer:GetHotRecommendationDatas()
  for i, v in pairs(recommondata) do
    if v.BannerType == 3 then
      logerror("GameletModule:PrintAppLog recommondata JumpTo:" .. v.JumpTo .. "|TabId:" .. v.TabId .. "|BannerType:" .. v.BannerType .. "|OnlineTime:" .. v.OnlineTime .. "|OfflineTime:" .. v.OfflineTime)
    end
  end
end

-- Original source @GameletModule.lua, lines 727-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:IsAppIDActivity]
GameletModule.IsAppIDActivity = function(self, appID)
  local ActivityTable = Server.ActivityServer:GetActivityInfosByType(ActivityType.ActivityTypePandora)
  for index, actv in pairs(ActivityTable) do
    logerror("GameletModule:IsAppIDActivity ActivityTable appID:" .. actv.pandora_info.app_id .. "|openArgs:" .. actv.pandora_info.open_args .. "|activityID:" .. actv.actv_id .. "|start time:" .. actv.start_date .. "|end time:" .. actv.end_date)
    if actv.pandora_info.app_id == appID then
      return true
    end
  end
  ActivityTable = Server.ActivityServer:GetActivityInfosByType(ActivityType.ActivityTypePandoraWithTask)
  for index, actv in pairs(ActivityTable) do
    logerror("GameletModule:IsAppIDActivity ActivityTable appID:" .. actv.pandora_info.app_id .. "|openArgs:" .. actv.pandora_info.open_args .. "|activityID:" .. actv.actv_id .. "|start time:" .. actv.start_date .. "|end time:" .. actv.end_date)
    if actv.pandora_info.app_id == appID then
      return true
    end
  end
  return false
end

-- Original source @GameletModule.lua, lines 755-757.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:SetMicroOfficialClickTime]
GameletModule.SetMicroOfficialClickTime = function(self, t)
  self.MicroOfficialClickTime = t
end

-- Original source @GameletModule.lua, lines 759-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:GetMicroOfficialClickTime]
GameletModule.GetMicroOfficialClickTime = function(self)
  return self.MicroOfficialClickTime
end

-- Original source @GameletModule.lua, lines 763-765.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GameletModule.GameletModule][string:RestoreMusicVolume]
GameletModule.RestoreMusicVolume = function(self)
  GameletLogic.RestoreMusicVolume()
end

return GameletModule
