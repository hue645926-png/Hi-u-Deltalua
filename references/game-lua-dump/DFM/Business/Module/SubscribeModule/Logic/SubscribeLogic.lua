-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SubscribeModule.Logic.SubscribeLogic
-- Debug sources: @SubscribeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubscribeLogic = {}

-- Original source @SubscribeLogic.lua, lines 16-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.Logic.SubscribeLogic][string:OnInitModule]
SubscribeLogic.OnInitModule = function()
  logwarning("SubscribeLogic.OnInitModule")
  trycall(Facade.ServerManager.InitServer, Facade.ServerManager, "Subscribe")
  SubscribeField = Module.Subscribe.Field
  if SubscribeField then
    SubscribeField:DealWithSubscribeServer()
  end
end

-- Original source @SubscribeLogic.lua, lines 25-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.Logic.SubscribeLogic][string:OnDestroyModule]
SubscribeLogic.OnDestroyModule = function()
  SubscribeField = nil
  logwarning("SubscribeLogic.OnDestroyModule")
end

-- Original source @SubscribeLogic.lua, lines 33-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.Logic.SubscribeLogic][string:CheckGameEventStatus]
SubscribeLogic.CheckGameEventStatus = function(eventID, callbackFunction)
  loginfo("SubscribeLogic.CheckGameEventStatus event_ID " .. eventID)
  if SubscribeField then
    if SubscribeField.mCheckGameEventTable[eventID] == nil then
      SubscribeField.mCheckGameEventTable[eventID] = {}
    end
    SubscribeField.mCheckGameEventTable[eventID][#SubscribeField.mCheckGameEventTable[eventID] + 1] = callbackFunction
    if #SubscribeField.mCheckGameEventTable[eventID] == 1 then
      Server.SubscribeServer:ReqCheckGameCenterSubscriptionStatus(eventID)
    end
  else
    logerror("CheckGameEventStatus SubscribeField is nil")
    callbackFunction(eventID, false)
  end
end

-- Original source @SubscribeLogic.lua, lines 57-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SubscribeModule.Logic.SubscribeLogic][string:SubscribeGameEvent]
SubscribeLogic.SubscribeGameEvent = function(eventID, callbackFunction)
  loginfo("SubscribeLogic.SubscribeGameEvent event_ID " .. eventID)
  if SubscribeField then
    local channel = Server.SDKInfoServer:GetChannel()
    loginfo("SubscribeLogic.SubscribeGameEvent channel " .. channel)
    if SubscribeField.mSubscribeGameEventTable[eventID] == nil then
      SubscribeField.mSubscribeGameEventTable[eventID] = {}
    end
    SubscribeField.mSubscribeGameEventTable[eventID][#SubscribeField.mSubscribeGameEventTable[eventID] + 1] = function(eventID, status, url)
      if status then
        callbackFunction(eventID, status)
      elseif SubscribeField.mOnResumeTable then
        SubscribeField.mOnResumeTable[#SubscribeField.mOnResumeTable + 1] = function()
          SubscribeLogic.CheckGameEventStatus(eventID, callbackFunction)
        end
        if #SubscribeField.mOnResumeTable == 1 then
          Module.GCloudSDK:OpenUrl(url, 1, false, false, "", channel == EChannelType.kChannelQQ, nil)
          Server.SubscribeServer:OnCSPlayerInfoSubscriptionReportReq(eventID)
        end
      end
    end
    if #SubscribeField.mSubscribeGameEventTable[eventID] == 1 then
      Server.SubscribeServer:ReqPlayerGetGameCenterSubscriptionOpenLink(eventID)
    end
  else
    logerror("SubscribeGameEvent SubscribeField is nil")
    callbackFunction(eventID, false)
  end
end

return SubscribeLogic
