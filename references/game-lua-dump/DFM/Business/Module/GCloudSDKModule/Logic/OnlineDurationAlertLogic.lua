-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.OnlineDurationAlertLogic
-- Debug sources: @OnlineDurationAlertLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local OnlineDurationAlertLogic = {}

-- Original source @OnlineDurationAlertLogic.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OnlineDurationAlertLogic][string:InitWhenLoginSuccess]
OnlineDurationAlertLogic.InitWhenLoginSuccess = function()
  Server.HopeServer.Events.evtRestRemindNtf:AddListener(this._OnRestRemind)
end

-- Original source @OnlineDurationAlertLogic.lua, lines 16-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OnlineDurationAlertLogic][string:CheckShowOnlineDurationAlertWindow]
OnlineDurationAlertLogic.CheckShowOnlineDurationAlertWindow = function()
  if _cacheData == nil then
    loginfo("OnlineDurationAlertLogic.OnGameFlowChangeEnter no cacheData")
    return
  end
  local promise = Promise.New()
  loginfo("OnlineDurationAlertLogic.OnGameFlowChangeEnter has cacheData")
  OnlineDurationAlertLogic.ShowOnlineDurationAlertWindow(_cacheData, promise)
  _cacheData = nil
  return promise
end

-- Original source @OnlineDurationAlertLogic.lua, lines 28-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OnlineDurationAlertLogic][string:_OnRestRemind]
OnlineDurationAlertLogic.OnRestRemind = function(data)
  local gameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  local isLobby = OnlineDurationAlertLogic.IsLobby(gameFlow)
  if isLobby then
    OnlineDurationAlertLogic.ShowOnlineDurationAlertWindow(data)
  else
    _cacheData = data
    logwarning("OnlineDurationAlertLogic._OnRestRemind not IsLobby:", isLobby, gameFlow)
  end
end

-- Original source @OnlineDurationAlertLogic.lua, lines 40-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OnlineDurationAlertLogic][string:IsLobby]
OnlineDurationAlertLogic.IsLobby = function(gameFlow)
  local isLobby = Facade.GameFlowManager:CheckMainFlowSOL(gameFlow) or gameFlow == EGameFlowStageType.Lobby or gameFlow == EGameFlowStageType.SafeHouse
  return isLobby
end

-- Original source @OnlineDurationAlertLogic.lua, lines 45-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.OnlineDurationAlertLogic][string:ShowOnlineDurationAlertWindow]
OnlineDurationAlertLogic.ShowOnlineDurationAlertWindow = function(data, promise)
  local uiHandle = Module.GCloudSDK.Field:GetOnlineDurationAlertHandle()
  if uiHandle then
    loginfo("OnlineDurationAlertLogic.ShowOnlineDurationAlertWindow uiHandle exsit")
    if uiHandle:GetUIIns() then
      loginfo("OnlineDurationAlertLogic.ShowOnlineDurationAlertWindow uiHandle ins exsit")
      uiHandle:GetUIIns():OnInitExtraData(data, promise)
      return
    end
  end
  loginfo("OnlineDurationAlertLogic.ShowOnlineDurationAlertWindow uiHandle create")
  uiHandle = Facade.UIManager:AsyncShowUI(UIName2ID.OnlineDurationAlertWindow, nil, nil, data, promise)
  Module.GCloudSDK.Field:SetOnlineDurationAlertHandle(uiHandle)
end

return OnlineDurationAlertLogic
