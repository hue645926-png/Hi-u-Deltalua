-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.CommonTipsLogic
-- Debug sources: @CommonTipsLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTipsLogic = {}

-- Original source @CommonTipsLogic.lua, lines 19-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:DoCommonPopTipShowWithGrid].<upvalue:log>
CommonTipsLogic.DoCommonPopTipShowWithGrid = function(...)
  print("[CommonTipsLogic]", ...)
end

-- Original source @CommonTipsLogic.lua, lines 25-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_OnForceShowErrInfo]
CommonTipsLogic.OnForceShowErrInfo = function(errStr)
  if NEED_LOG_GLOBAL then
    Module.CommonTips.Field:CacheErrInfo(errStr)
  end
end

-- Original source @CommonTipsLogic.lua, lines 31-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_OnServerShowCommonTip]
CommonTipsLogic.OnServerShowCommonTip = function(tipStr, duration)
  if tipStr == "-1" then
    return
  end
  CommonTipsLogic.DoCommonPopTipShow(tipStr, duration)
end

-- Original source @CommonTipsLogic.lua, lines 38-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_OnManagerShowCommonTip]
CommonTipsLogic.OnManagerShowCommonTip = function(tipStr, duration)
  CommonTipsLogic.DoCommonPopTipShow(tipStr, duration)
end

-- Original source @CommonTipsLogic.lua, lines 42-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_OnManagerShowConfirmWindow_Network]
CommonTipsLogic.OnManagerShowConfirmWindow_Network = function(ConfirmFunc, CancelFunc)
  logerror("CommonTipsLogic._OnManagerShowConfirmWindow_Network")
  if IsConsole() then
    local function BtnFunc()
      Module.Login:BackToLogin(true)
    end
    
    Module.CommonTips:ShowConfirmWindowWithSingleBtnAlwaysCallback(Module.CommonTips.Config.Loc.ConnectNotLinkBackToLogin, BtnFunc, NSLOCTEXT("CommonTipsModule", "Lua_Proto_BackToLogin", "返回登录"))
    if IsPS5Family() then
      local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
      local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetWorld())
      DFMOnlineIdentityManager:SetUsingPlatformPremiumFeatures(EPlatformPremiumFeaturesType.RealtimeMultiplay, false)
    end
  else
    Module.GCloudSDK:ShowCommonTip(NSLOCTEXT("CommonTipsModule", "Console_Lua_Proto_ConnectNotLink", "与三角洲行动网络断开，是否尝试再次连接"), NSLOCTEXT("CommonTipsModule", "Lua_Proto_ConfirmReconnect", "确认重连"), NSLOCTEXT("CommonTipsModule", "Lua_Proto_BackToLogin", "返回登录"), false, ConfirmFunc, CancelFunc, true)
  end
end

-- Original source @CommonTipsLogic.lua, lines 69-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_OnManagerShowConfirmWindow]
CommonTipsLogic.OnManagerShowConfirmWindow = function(text, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound, ignoreGc)
  return CommonTipsLogic.DoConfirmWindowShow(text, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound, ignoreGc)
end

-- Original source @CommonTipsLogic.lua, lines 93-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_ShowLoading]
CommonTipsLogic.ShowLoading = function(bShow, delay)
  CommonTipsLogic.NetworkLoading(bShow, delay)
end

-- Original source @CommonTipsLogic.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_OnReconnected]
CommonTipsLogic.OnReconnected = function()
  LuaGlobalEvents.evtShowProtoWaitLoading:Invoke(false, true)
end

-- Original source @CommonTipsLogic.lua, lines 99-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_ShowProtoWaitLoading]
CommonTipsLogic.ShowProtoWaitLoading = function(bShow, bIsReconnect)
  log("CommonTipsLogic._ShowProtoWaitLoading", bShow, bIsReconnect)
  local gameSDKManager = UGameSDKManager.Get(GetGameInstance())
  if gameSDKManager == nil then
    return
  end
  if bShow then
    if Facade.GameFlowManager:CheckIsInFrontEnd() then
      if bIsReconnect and IsMobile() then
        gameSDKManager:ShowReconnectView()
      else
        gameSDKManager:ShowWaitingView()
      end
    else
      log("局内不显示loading图")
    end
  elseif IsMobile() and bIsReconnect then
    gameSDKManager:RemoveReconnectView()
  else
    gameSDKManager:RemoveWaitingView()
  end
end

-- Original source @CommonTipsLogic.lua, lines 127-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:_ShowCommonErrorTip]
CommonTipsLogic.ShowCommonErrorTip = function(errorCode, msgName)
  if table.indexof(ProtoDefaultConfig.NoNeedTipsCode, errorCode) > 0 then
    return
  end
  errorCode = setdefault(errorCode, "NO_ERROR_CODE")
  local errCodeStr = Module.CommonTips:GetErrCode2String(errorCode)
  local lastErrorStr = string.format("Receive %s with error code [%d : %s]", msgName, errorCode, errCodeStr)
  logwarning(lastErrorStr)
  if errCodeStr and errCodeStr ~= "" then
    local gameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
    local isMSDKError = 0 <= errorCode and errorCode <= 601
    if IsHD() and gameFlow == EGameFlowStageType.Login then
      if isMSDKError then
        local reconnectTimes = Facade.ProtoManager:GetReconnectTimes()
        if errorCode == 3 and reconnectTimes < 3 then
          logerror("connector bugfix for pc:", reconnectTimes)
          Facade.ProtoManager:StartReconnectingNtf()
        else
          errCodeStr = string.format(Module.CommonTips.Config.Loc.LoginFailed, errCodeStr)
          Module.CommonTips:ShowConfirmWindowWithSingleBtn(errCodeStr, function()
            local UKismetSystemLibrary = import("KismetSystemLibrary")
            local EQuitPreference = import("EQuitPreference")
            UKismetSystemLibrary.QuitGame(GetGameInstance(), nil, EQuitPreference.Quit, false)
          end)
        end
      end
    elseif gameFlow == EGameFlowStageType.Game and isMSDKError then
      logerror("errorTips:", lastErrorStr)
    elseif errorCode == Err.MallGetPlayerRollFailed then
      logerror("errorTips:", errCodeStr)
    else
      CommonTipsLogic.DoCommonPopTipShow(errCodeStr)
    end
  end
end

-- Original source @CommonTipsLogic.lua, lines 174-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:AddEventListener]
CommonTipsLogic.AddEventListener = function()
  LogUtil.OnLogMsgBox:AddListener(CommonTipsLogic._OnForceShowErrInfo)
  LuaGlobalEvents.evtXpcallErrorEvent:AddListener(CommonTipsLogic._OnForceShowErrInfo)
  LuaGlobalEvents.evtAsyncLoadingFlush:AddListener(CommonTipsLogic._OnForceShowErrInfo)
  LuaGlobalEvents.evtServerShowTip:AddListener(CommonTipsLogic._OnServerShowCommonTip)
  LuaGlobalEvents.evtManagerShowTip:AddListener(CommonTipsLogic._OnManagerShowCommonTip)
  LuaGlobalEvents.evtManagerShowConfirm:AddListener(CommonTipsLogic._OnManagerShowConfirmWindow)
  LuaGlobalEvents.evtManagerShowConfirm_Network:AddListener(CommonTipsLogic._OnManagerShowConfirmWindow_Network)
  LuaGlobalEvents.evtShowLoading:AddListener(CommonTipsLogic._ShowLoading)
  LuaGlobalEvents.evtShowProtoWaitLoading:AddListener(CommonTipsLogic._ShowProtoWaitLoading)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(CommonTipsLogic._OnReconnected)
  ErrHandler.OnErrHandleShowTip:Bind(CommonTipsLogic._ShowCommonErrorTip)
end

-- Original source @CommonTipsLogic.lua, lines 191-205.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:RemoveEventListener]
CommonTipsLogic.RemoveEventListener = function()
  LogUtil.OnLogMsgBox:RemoveListener(CommonTipsLogic._OnForceShowErrInfo)
  LuaGlobalEvents.evtXpcallErrorEvent:RemoveListener(CommonTipsLogic._OnForceShowErrInfo)
  LuaGlobalEvents.evtAsyncLoadingFlush:RemoveListener(CommonTipsLogic._OnForceShowErrInfo)
  LuaGlobalEvents.evtServerShowTip:RemoveListener(CommonTipsLogic._OnServerShowCommonTip)
  LuaGlobalEvents.evtManagerShowTip:RemoveListener(CommonTipsLogic._OnManagerShowCommonTip)
  LuaGlobalEvents.evtShowLoading:RemoveListener(CommonTipsLogic._ShowLoading)
  LuaGlobalEvents.evtShowProtoWaitLoading:RemoveListener(CommonTipsLogic._ShowProtoWaitLoading)
  LuaGlobalEvents.evtManagerShowConfirm:RemoveListener(CommonTipsLogic._OnManagerShowConfirmWindow)
  ErrHandler.OnErrHandleShowTip:Unbind(CommonTipsLogic._ShowCommonErrorTip)
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(CommonTipsLogic._OnReconnected)
end

-- Original source @CommonTipsLogic.lua, lines 207-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowLuaScriptErrWindow]
CommonTipsLogic.ShowLuaScriptErrWindow = function(traceback)
end

-- Original source @CommonTipsLogic.lua, lines 217-242.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:DoConfirmWindowShow]
CommonTipsLogic.DoConfirmWindowShow = function(text, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound, ignoreGc)
  return Facade.UIManager:AsyncShowUI(UIName2ID.ConfirmWindows, nil, nil, text, nil, confirmHandle, cancelHandle, cancelText, confirmText, confirmSound, cancelSound, nil, nil, ignoreGc)
end

-- Original source @CommonTipsLogic.lua, lines 248-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:DoCommonStrongPopTipShow]
CommonTipsLogic.DoCommonStrongPopTipShow = function(text, caller, bCloseByCaller)
  local weakCallerUIIns = makeweak(caller)
  logerror("DoCommonStrongPopTip", text)
  return Facade.UIManager:AsyncShowUI(UIName2ID.CommonStrongPopTips, nil, nil, text, weakCallerUIIns, bCloseByCaller)
end

-- Original source @CommonTipsLogic.lua, lines 261-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:DoCommonStrongPopTipClose]
CommonTipsLogic.DoCommonStrongPopTipClose = function()
  Module.CommonTips.Field:CheckAndClearStrongTipHandle()
end

-- Original source @CommonTipsLogic.lua, lines 271-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:DoCommonPopTipShow]
CommonTipsLogic.DoCommonPopTipShow = function(text, duration, bPositive, bDFMShow, bDFHDShow)
  CommonTipsLogic.DoCommonPopTipShowWithGrid(text, duration, false, 0, 0, bPositive, bDFMShow, bDFHDShow)
end

-- Original source @CommonTipsLogic.lua, lines 284-332.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:DoCommonPopTipShowWithGrid]
CommonTipsLogic.DoCommonPopTipShowWithGrid__L284_332 = function(text, duration, bShowGrid, length, width, bPositive, bDFMShow, bDFHDShow)
  logerror("DoCommonPopTipShow Tips content:", text, "  duration:", duration)
  if string.isempty(text) or text == " " then
    return
  end
  if not VersionUtil.IsShipping() and string.find(text, "MISSING STRING TABLE ENTRY") and IsLuaLoc(text) then
    local MISSING_KEY = text:GetNamespace() .. "," .. text:GetTextKey()
    logwarning("Found MISSING! ", MISSING_KEY, debug.traceback())
    text = MISSING_KEY
  end
  bDFMShow = setdefault(bDFMShow, true)
  bDFHDShow = setdefault(bDFHDShow, true)
  bShowGrid = false
  if DFHD_LUA ~= 1 and bDFMShow == false then
    log("Try to show commontips: ", text, " but NOT showed in Mobile")
    return
  end
  if DFHD_LUA == 1 and bDFHDShow == false then
    log("Try to show commontips: ", text, " but NOT showed in PC")
    return
  end
  if IsHD() and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game and (not CommonTipsLogic.GetShouldShowPopTipsInGame_HD() or Module.CommonTips.Field.bAssignNextTipType and not Module.CommonTips.Field.bAssignNextTipPopTips) and CommonTipsLogic.GetShouldNOTShowHudTipsInGame_HD() then
    log("Try to show hud-type tips in PC: ", text, ", but current CANNOT be showed")
    return
  end
  duration = duration or 1

  local function fGetCommonTipsCallback(uiIns)
    if uiIns and uiIns.SetTipsParams then
      uiIns:SetTipsParams({
        text,
        duration,
        bShowGrid,
        length,
        width,
        bPositive
      })
      CommonTipsLogic.SetCommonTipsSpeed(uiIns)
      Module.CommonTips.Field.bAssignNextTipType = false
    end
  end

  Module.CommonTips.Field:GetCommonTips(fGetCommonTipsCallback)
end

-- Original source @CommonTipsLogic.lua, lines 336-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:SetCommonTipsSpeed]
CommonTipsLogic.SetCommonTipsSpeed = function(uiIns)
  local activateTipsUIInsList = Module.CommonTips.Field:GetActivateTips()
  local activateTipsNum = table.nums(activateTipsUIInsList)
  if 1 < activateTipsNum then
    if activateTipsNum >= FAST_NUM then
      uiIns:FadeIn(1.3)
    elseif activateTipsNum >= MIN_NUM then
      uiIns:FadeIn(1.2)
    end
    for key, activateTips in pairs(activateTipsUIInsList) do
      if not hasdestroy(activateTips) and activateTips ~= uiIns and not activateTips:IsAnimationPlaying(activateTips.Anima_AutoOut) and activateTips.FadeOut then
        if IsHD() and Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
          activateTips:Hide()
        else
          local speed = activateTipsNum >= FAST_NUM and 0.6 or activateTipsNum >= MIN_NUM and 0.5 or 1
          activateTips:FadeOut(speed)
        end
      end
    end
  else
    uiIns:FadeIn()
  end
end

-- Original source @CommonTipsLogic.lua, lines 363-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:HideActiveTips]
CommonTipsLogic.HideActiveTips = function()
  local activateTipsUIInsList = Module.CommonTips.Field:GetActivateTips()
  if activateTipsUIInsList == nil then
    return
  end
  local activateTipsNum = table.nums(activateTipsUIInsList)
  if activateTipsNum == 0 then
    return
  end
  for key, activateTips in pairs(activateTipsUIInsList) do
    if not hasdestroy(activateTips) then
      activateTips:StopAllAnimations()
      activateTips:Hide()
    end
  end
end

-- Original source @CommonTipsLogic.lua, lines 380-383.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:DoCommonPopTipClose]
CommonTipsLogic.DoCommonPopTipClose = function()
  log("ClearCommonTipsUIIns GetActivateTips Count:", table.nums(Module.CommonTips.Field:GetActivateTips()))
  Module.CommonTips.Field:ClearCommonTipsUIIns()
end

-- Original source @CommonTipsLogic.lua, lines 388-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:NetworkLoading]
CommonTipsLogic.NetworkLoading = function(bShow, delay)
  do return end
  local netLoadingHandle = Module.CommonTips.Field.netLoadingHandle
  if bShow then
    if not IsStandalone() then
      if netLoadingHandle == nil or hasdestroy(netLoadingHandle) then
        Module.CommonTips.Field.netLoadingHandle = Facade.UIManager:AsyncShowUI(UIName2ID.NetworkLoadingPanel)
      end
      Module.CommonTips.Field.netLoadingHandle:AddPendingDo("SetShowTime", delay)
    end
  elseif netLoadingHandle and not hasdestroy(netLoadingHandle) then
    Facade.UIManager:CloseUIByHandle(netLoadingHandle)
    Module.CommonTips.Field.netLoadingHandle = nil
  end
end

-- Original source @CommonTipsLogic.lua, lines 410-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:DelayWindow]
CommonTipsLogic.DelayWindow = function(delay)
  local delayWindHandle = Module.CommonTips.Field.delayWindHandle
  if delayWindHandle == nil or hasdestroy(delayWindHandle) then
    Module.CommonTips.Field.delayWindHandle = Facade.UIManager:AsyncShowUI(UIName2ID.NetworkLoadingPanel)
  end
  Module.CommonTips.Field.delayWindHandle:AddPendingDo("CloseSelf")
end

-- Original source @CommonTipsLogic.lua, lines 418-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:CloseDelayWindow]
CommonTipsLogic.CloseDelayWindow = function()
  local delayWindHandle = Module.CommonTips.Field.delayWindHandle
  if delayWindHandle and not hasdestroy(delayWindHandle) then
    Facade.UIManager:CloseUIByHandle(delayWindHandle)
    Module.CommonTips.Field.delayWindHandle = nil
  end
end

-- Original source @CommonTipsLogic.lua, lines 463-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowDescriptionWindow]
CommonTipsLogic.ShowDescriptionWindow = function(parentWidget, title, subtitle, content, dataList, alignWidget, bAlignBorder, loadCallBack, bSourceOrUsePlace)
  if Module.ItemDetail:GetHandlebyButton(parentWidget) then
    local handle = Module.ItemDetail:GetHandlebyButton(parentWidget)
    Module.ItemDetail:CloseItemTipsByHandle(handle)
    Module.ItemDetail:DeleteHandle(parentWidget)
    return nil
  end
  local layerLevel = Module.ItemDetail:GetPanelHandleNum() + 1
  local handle

  local function loadFinCall(uiIns)
    if loadCallBack then
      loadCallBack(uiIns)
    end
    uiIns:SetTipsLayerLevel(layerLevel)
  end

  if not dataList then
    dataList = setdefault(dataList, {})
    local data = {descContent = content}
    table.insert(dataList, data)
  end
  handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonDescriptionTip, loadFinCall, nil, parentWidget, title, subtitle, dataList, alignWidget, bAlignBorder, bSourceOrUsePlace)
  Module.ItemDetail:SetPanelHandleByLevel(layerLevel, handle)
  Module.ItemDetail:AddHandletoButton(parentWidget, handle)
  return handle
end

-- Original source @CommonTipsLogic.lua, lines 493-494.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:CloseDescriptionWindow]
CommonTipsLogic.CloseDescriptionWindow = function()
end

-- Original source @CommonTipsLogic.lua, lines 547-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowCommonMessageWithAnchor]
CommonTipsLogic.ShowCommonMessageWithAnchor = function(content, tipsAnchor)
  return CommonTipsLogic.ShowAssembledTips({
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {textContent = content, styleRowId = "C002"}
    }
  }, tipsAnchor)
end

-- Original source @CommonTipsLogic.lua, lines 554-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowCommonMessagesWithAnchor]
CommonTipsLogic.ShowCommonMessagesWithAnchor = function(datas, tipsAnchor)
  local contents = {}
  for _, data in ipairs(datas) do
    table.insert(contents, {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = data
    })
  end
  return CommonTipsLogic.ShowAssembledTips(contents, tipsAnchor)
end

-- Original source @CommonTipsLogic.lua, lines 562-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowCommonLoadTipsWithAnchor]
CommonTipsLogic.ShowCommonLoadTipsWithAnchor = function(tipsAnchor)
  local function loadFinCall(uiIns)
    if isvalid(tipsAnchor) then
      tipsAnchor:BindTipsWidget(uiIns)
    else
      UIUtil.AttachWidgetToMouse2(uiIns, nil, FVector2D(10, 10))
    end
  end

  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonLoadTips, loadFinCall, nil)
  return handle
end

-- Original source @CommonTipsLogic.lua, lines 580-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowLootingRadiationTipsWithAnchor]
CommonTipsLogic.ShowLootingRadiationTipsWithAnchor = function(tipsAnchor)
  local function loadFinCall(uiIns)
    if isvalid(tipsAnchor) then
      tipsAnchor:BindTipsWidget(uiIns)
    else
      UIUtil.AttachWidgetToMouse2(uiIns, nil, FVector2D(10, 10))
    end
  end

  loginfo("CommonTipsLogic.ShowLootingRadiationTipsWithAnchor")
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.LootingRadiationTips, loadFinCall, nil)
  return handle
end

-- Original source @CommonTipsLogic.lua, lines 593-595.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:RemoveCommonMessageWithAnchor]
CommonTipsLogic.RemoveCommonMessageWithAnchor = function(handle, tipsAnchor)
  CommonTipsLogic.RemoveAssembledTips(handle, tipsAnchor)
end

-- Original source @CommonTipsLogic.lua, lines 597-611.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowReplayPurchaseView]
CommonTipsLogic.ShowReplayPurchaseView = function(Desc, StartTimestamp, TimeLimit, PurchaseConfirmTips, GiveupConfirmTips, OnGiveupReplyDelegate, OnConfirmReplayDelegate)
  loginfo("CommonTipsLogic.ShowReplayPurchaseView")

  local function fOnLoadComplete(uiIns)
    logwarning("CommonTipsLogic.ShowReplayPurchaseView3")
    Module.CommonTips.Field.purchaseReplayView = uiIns
    uiIns.evtGiveupReplayPurchase:AddListener(OnGiveupReplyDelegate)
    uiIns.evtConfirmReplayPurchase:AddListener(OnConfirmReplayDelegate)
    uiIns.ConfirmPurchaseTips = PurchaseConfirmTips
    uiIns.ConfirmExitTips = GiveupConfirmTips
    uiIns:Show()
    uiIns:StartCountDown(Desc, StartTimestamp, TimeLimit)
  end

  Facade.UIManager:AsyncShowUI(UIName2ID.CommonReplayPurchase, fOnLoadComplete)
end

-- Original source @CommonTipsLogic.lua, lines 614-639.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:GetShouldShowPopTipsInGame_HD]
CommonTipsLogic.GetShouldShowPopTipsInGame_HD = function()
  local hud = ABaseHUD.GetHUD(GetWorld(), 0)
  if hud then
    local bUseHudFramework = hud:IsUseNewHudFramework()
    if bUseHudFramework then
      local HudManager = ABaseHUD.GetHudMananger(GetWorld(), 0)
      if isvalid(HudManager) then
        for index, value in ipairs(Module.CommonTips.Field.usePopTipsStates_hudframework) do
          local bHas = HudManager:HasState(value)
          if bHas then
            return true
          end
        end
      end
    else
      local stateArray = UE.HUDStateManager.Get(GetWorld()):GetStateArray()
      Module.CommonTips.Field.states:Reset()
      for _, state in pairs(stateArray) do
        Module.CommonTips.Field.states:AddState(state)
      end
      return Module.CommonTips.Field.states:HasSomeState(Module.CommonTips.Field.usePopTipsStates)
    end
  end
  return false
end

-- Original source @CommonTipsLogic.lua, lines 644-650.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:AssignNextTipType_HD]
CommonTipsLogic.AssignNextTipType_HD = function(bPopTips, bPopCenter)
  Module.CommonTips.Field.bAssignNextTipType = true
  Module.CommonTips.Field.bAssignNextTipPopTips = bPopTips
  if bPopTips then
    Module.CommonTips.Field.bAssignNextTipPopCenter = bPopCenter
  end
end

-- Original source @CommonTipsLogic.lua, lines 654-679.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:GetShouldNOTShowHudTipsInGame_HD]
CommonTipsLogic.GetShouldNOTShowHudTipsInGame_HD = function()
  local hud = ABaseHUD.GetHUD(GetWorld(), 0)
  if hud then
    local bUseHudFramework = hud:IsUseNewHudFramework()
    if bUseHudFramework then
      local HudManager = ABaseHUD.GetHudMananger(GetWorld(), 0)
      if isvalid(HudManager) then
        for index, value in ipairs(Module.CommonTips.Field.NOTShowHudTipsStates_hudframework) do
          local bHas = HudManager:HasState(value)
          if bHas then
            return true
          end
        end
      end
    else
      local stateArray = UE.HUDStateManager.Get(GetWorld()):GetStateArray()
      Module.CommonTips.Field.states:Reset()
      for _, state in pairs(stateArray) do
        Module.CommonTips.Field.states:AddState(state)
      end
      return Module.CommonTips.Field.states:HasSomeState(Module.CommonTips.Field.NOTShowHudTipsStates)
    end
  end
  return false
end

-- Original source @CommonTipsLogic.lua, lines 684-696.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowTipsFromTemplate].<upvalue:_TemplateRuleMap>[string:CommonMessage][string:Parser]
CommonTipsLogic.ShowTipsFromTemplate_CommonMessage_Parser = function(template)
  local dataTable
  if Facade.GameFlowManager:GetCurrentGameFlow() == EGameFlowStageType.Game then
    dataTable = Facade.TableManager:GetTable("Localize/CommonText_InGame")
  else
    dataTable = Facade.TableManager:GetTable("Localize/CommonText_OutGame")
  end
  local row = dataTable[template.TextKey]
  local outData = {
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = row.Text,
        styleRowId = template.StyleRowID
      }
    }
  }
  return outData
end

-- Original source @CommonTipsLogic.lua, lines 700-716.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowTipsFromTemplate]
CommonTipsLogic.ShowTipsFromTemplate = function(tipsAnchor)
  local function loadFinCall(uiIns)
    if isvalid(tipsAnchor) then
      tipsAnchor:BindTipsWidget(uiIns)
    end
  end

  local template = tipsAnchor:GetTemplate()
  if template then
    local templateRule = _TemplateRuleMap[template.TypeName]
    if templateRule then
      local data = templateRule.Parser(template)
      local handle = Facade.UIManager:AsyncShowUI(templateRule.UIID, loadFinCall, nil, data)
      return handle
    end
  end
  return nil
end

-- Original source @CommonTipsLogic.lua, lines 718-728.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:RemoveTipsFromTemplate]
CommonTipsLogic.RemoveTipsFromTemplate = function(handle, tipsAnchor)
  if handle then
    local uiIns = handle:GetUIIns()
    if uiIns and isvalid(tipsAnchor) then
      tipsAnchor:UnbindTipsWidget()
    end
    Facade.UIManager:CloseUIByHandle(handle)
  end
end

-- Original source @CommonTipsLogic.lua, lines 730-744.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowAssembledTips]
CommonTipsLogic.ShowAssembledTips = function(contents, tipsAnchor, maxDesiredWidth, loadCallBack)
  local function loadFinCall(uiIns)
    if loadCallBack then
      loadCallBack(uiIns)
    end
    if isvalid(tipsAnchor) then
      tipsAnchor:BindTipsWidget(uiIns)
    else
      logwarning("[heimu] CommonTipsLogic.ShowAssembledTips tipsAnchor isinvalid:", tostring(maxDesiredWidth))
      UIUtil.AttachWidgetToMouse2(uiIns, nil, FVector2D(10, 10))
    end
  end

  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.Assembled_CommonTipsFrame, loadFinCall, nil, contents, maxDesiredWidth)
  return handle
end

-- Original source @CommonTipsLogic.lua, lines 761-775.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:ShowTimeAssembledTips]
CommonTipsLogic.ShowTimeAssembledTips = function(contents, tipsAnchor, callback, maxDesiredWidth)
  local function loadFinCall(uiIns)
    if type(callback) == "function" then
      callback(uiIns)
    end
    if isvalid(tipsAnchor) then
      tipsAnchor:BindTipsWidget(uiIns)
    else
      UIUtil.AttachWidgetToMouse2(uiIns, nil, FVector2D(10, 10))
    end
  end

  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.Assembled_CommonTimeTipsFrame, loadFinCall, nil, contents, maxDesiredWidth)
  return handle
end

-- Original source @CommonTipsLogic.lua, lines 777-789.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.CommonTipsLogic][string:RemoveTimeAssembledTips]
CommonTipsLogic.RemoveTimeAssembledTips = function(handle, tipsAnchor)
  if handle then
    local uiIns = handle:GetUIIns()
    if uiIns then
      if isvalid(tipsAnchor) then
        tipsAnchor:UnbindTipsWidget()
      else
        UIUtil.DetachWidgetFromMouse(uiIns)
      end
    end
    Facade.UIManager:CloseUIByHandle(handle)
  end
end

return CommonTipsLogic
