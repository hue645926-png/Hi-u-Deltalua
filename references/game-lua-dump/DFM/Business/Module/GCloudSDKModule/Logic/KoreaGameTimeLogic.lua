-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GCloudSDKModule.Logic.KoreaGameTimeLogic
-- Debug sources: @KoreaGameTimeLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KoreaGameTimeLogic = {}

-- Original source @KoreaGameTimeLogic.lua, lines 9-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.KoreaGameTimeLogic][string:AddListeners]
KoreaGameTimeLogic.AddListeners = function()
  if Module.Settlement.Config.Events then
    Module.Settlement.Config.Events.evtSettlementStart:AddListener(KoreaGameTimeLogic.ShowKoreaGameTimeBanner)
  end
end

-- Original source @KoreaGameTimeLogic.lua, lines 15-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.KoreaGameTimeLogic][string:RemoveListeners]
KoreaGameTimeLogic.RemoveListeners = function()
  if Module.Settlement.Config.Events then
    Module.Settlement.Config.Events.evtSettlementStart:RemoveListener(KoreaGameTimeLogic.ShowKoreaGameTimeBanner)
  end
end

-- Original source @KoreaGameTimeLogic.lua, lines 21-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.KoreaGameTimeLogic][string:InitWhenLoginSuccess]
KoreaGameTimeLogic.InitWhenLoginSuccess = function()
  Module.GCloudSDK.Field:SetLoginTime(Facade.ClockManager:GetLocalTimestamp())
  Module.GCloudSDK.Field:SetGameHour(0)
end

-- Original source @KoreaGameTimeLogic.lua, lines 26-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.KoreaGameTimeLogic][string:CheckGameTime]
KoreaGameTimeLogic.CheckGameTime = function()
  local timeSpan = Facade.ClockManager:GetLocalTimestamp() - Module.GCloudSDK.Field:GetLoginTime()
  local timeHour = math.floor(timeSpan / 3600)
  if timeHour > Module.GCloudSDK.Field:GetGameHour() then
    Module.GCloudSDK.Field:SetGameHour(timeHour)
    if Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game then
      KoreaGameTimeLogic.ShowKoreaGameTimeBanner(Server.MatchServer:GetIsMatching(), false)
    end
  end
end

-- Original source @KoreaGameTimeLogic.lua, lines 40-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.KoreaGameTimeLogic][string:ShowKoreaGameTimeBanner]
KoreaGameTimeLogic.ShowKoreaGameTimeBanner = function(bIsDown, bIsSettlement)
  local bDown = bIsDown or false
  local bIsSettlement = bIsSettlement or true
  local Handle = Facade.UIManager:AsyncShowUI(UIName2ID.KoreaGameTimeBanner, nil, nil, bDown, bIsSettlement)
end

-- Original source @KoreaGameTimeLogic.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GCloudSDKModule.Logic.KoreaGameTimeLogic][string:RemoveKoreaGameTimeBanner]
KoreaGameTimeLogic.RemoveKoreaGameTimeBanner = function()
  local Handle = Module.GCloudSDK.Field:GetKoreaTimeBannerHandle()
  if Handle then
    Facade.UIManager:CloseUIByHandle(Handle)
  end
end

return KoreaGameTimeLogic
