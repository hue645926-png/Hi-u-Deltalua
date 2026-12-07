-- Tool By : t.me/xvaluex 
-- Official channel: t.me/UltimateEngine
-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @AccountBindLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AccountBindLogic = {}

-- Original source @AccountBindLogic.lua, lines 34-85.
-- First live path: PRIMARY.debug.registry[number:1059]
AccountBindLogic.AccountBindLogic = function(ret)
  if IsBuildRegionGA() and ret then
    local tab = LoginUtil.ParseLoginRet(ret)
    loginfo("AccountBindLogic.AccountBindCallback", tab.methodID, tab.retCode, tab.thirdCode)
    if tab.methodID == 103 then
      lastBindChannel = lastBindChannel or EChannelType.kChannelGarena
      if tab.retCode == 0 then
        Module.CommonTips:ShowConfirmWindowWithSingleBtnAlwaysCallback(string.format(Module.AccountBind.Config.Loc.GarenaAccountBindSuccessedInfo, Module.AccountBind.Config.ChannelName[lastBindChannel]), function()
          if Server.SDKInfoServer:GetLoginSubChannelID() == EChannelType.kChannelGuest then
            AccountBindLogic.ResetGarenaGuest()
          end
          Module.Login:BackToLogin()
        end, Module.AccountBind.Config.Loc.GarenaAccountBindBackToLogin)
        Server.AccountServer:OnCSSocialAccountFlowReq(lastBindChannel, 1)
      elseif tab.retCode == 5 and (tab.thirdCode == 1403 or tab.thirdCode == 1013) then
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.AccountBind.Config.Loc.GarenaAccountBindFailedInfo, function()
          if Server.SDKInfoServer:GetLoginSubChannelID() == EChannelType.kChannelGuest then
            Module.Login:SDKLogin(EChannelType.kChannelGuest)
            if AccountBindField then
              AccountBindField._bIsBinding = true
            end
          end
        end)
        Server.AccountServer:OnCSSocialAccountFlowReq(lastBindChannel, 2)
      else
        Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.AccountBind.Config.Loc.GarenaAccountBindCancelledInfo, function()
          if Server.SDKInfoServer:GetLoginSubChannelID() == EChannelType.kChannelGuest then
            Module.Login:SDKLogin(EChannelType.kChannelGuest)
            if AccountBindField then
              AccountBindField._bIsBinding = true
            end
          end
        end)
        Server.AccountServer:OnCSSocialAccountFlowReq(lastBindChannel, 0)
      end
    elseif IsBuildRegionGA() and (tab.methodID == 13100 or tab.methodID == 102 or tab.methodID == 13101 or tab.methodID == 101) then
      if AccountBindField then
        AccountBindField._bIsBinding = false
      end
      if tab.retCode == 0 then
        AccountBindLogic.RequestGarenaPlatformBindingInfo()
      end
    end
  end
end

-- Original source @AccountBindLogic.lua, lines 144-175.
-- First live path: PRIMARY.debug.registry[number:1061]
AccountBindLogic.AccountBindLogic__L144_175 = function(ret)
  loginfo("AccountBindLogic.GarenaPlatformBindingInfoCallback")
  if IsBuildRegionGA() and ret then
    loginfo("AccountBindLogic.GarenaPlatformBindingInfoCallback", ret.ExtendChannelID, ret.ExtendMethodName)
    if ret.ExtendChannelID == EChannelType.kChannelGarena and ret.ExtendMethodName == "requestPlatformBindingInfo" and ret.retMsg then
      loginfo("AccountBindLogic.GarenaPlatformBindingInfoCallback", ret.retMsg)
      local retMsg = AccountBindLogic.ParseJson(ret.retMsg)
      if retMsg and AccountBindField then
        if retMsg.bound_accounts then
          AccountBindField._bounded_accounts = retMsg.bound_accounts
        end
        if retMsg.primary_platform then
          AccountBindField._primary_platform = retMsg.primary_platform
        end
        if retMsg.available_platforms then
          AccountBindField._available_platforms = {}
          for _, _channelName in pairs(retMsg.available_platforms) do
            AccountBindField._available_platforms[_channelName] = true
          end
        end
      end
    end
  end
end

return AccountBindLogic
