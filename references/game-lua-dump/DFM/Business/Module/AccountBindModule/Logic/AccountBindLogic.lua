-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.AccountBindModule.Logic.AccountBindLogic
-- Debug source: @AccountBindLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/AccountBindModule/Logic/AccountBindLogic.lua
-- Native chunk: module_bytecode/000146_AccountBindLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMAccountBind)
local AccountBindLogic = {}
local AccountBindField
local UGameLogin = import("DFMGameLogin")
local UGameLoginIns
if UGameLogin then
  UGameLoginIns = UGameLogin.Get(GetGameInstance())
end
local lastBindChannel

function AccountBindLogic.OnInitModule()
  loginfo("AccountBindLogic.OnInitModule")
  AccountBindField = Module.AccountBind.Field
  if UGameLoginIns then
    UGameLoginIns.OnLoginRetDelegate:Add(AccountBindLogic.AccountBindCallback)
    UGameLoginIns.OnExtendRetDelegate:Add(AccountBindLogic.GarenaPlatformBindingInfoCallback)
  end
end

function AccountBindLogic.AccountBindCallback(ret)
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

function AccountBindLogic.ShowMainPanelProcess(...)
  Facade.UIManager:AsyncShowUI(UIName2ID.AccountBindPanel, AccountBindLogic.OnMainPanelCreateFinished, nil, ...)
end

function AccountBindLogic.OnMainPanelCreateFinished(uiIns)
  if AccountBindField then
    AccountBindField:SetMainPanel(uiIns)
  end
end

function AccountBindLogic.CloseMainPanelProcess()
  if AccountBindField then
    local mainPanel = AccountBindField:GetMainPanel()
    if mainPanel then
      Facade.UIManager:CloseUI(mainPanel)
      AccountBindField:SetMainPanel(nil)
    end
  end
end

function AccountBindLogic.Bind(ChannelID, Permission, ExtraJson)
  if AccountBindField and AccountBindField._bIsBinding == true then
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(Module.AccountBind.Config.Loc.GarenaAccountBindingInfo)
  elseif UGameLoginIns and ChannelID then
    Permission = Permission or ""
    ExtraJson = ExtraJson or ""
    lastBindChannel = ChannelID
    return UGameLoginIns:Bind(ChannelID, Permission, ExtraJson)
  end
  return false
end

function AccountBindLogic.ResetGarenaGuest()
  loginfo("AccountBindLogic.ResetGarenaGuest")
  if UGameLoginIns then
    return UGameLoginIns:ExtendInvoke(EChannelType.kChannelGarena, "resetGuest", "")
  end
  return ""
end

function AccountBindLogic.RequestGarenaPlatformBindingInfo()
  loginfo("AccountBindLogic.RequestGarenaPlatformBindingInfo")
  if UGameLoginIns then
    return UGameLoginIns:ExtendInvoke(EChannelType.kChannelGarena, "requestPlatformBindingInfo", "")
  end
  return ""
end

function AccountBindLogic.GarenaPlatformBindingInfoCallback(ret)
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

function AccountBindLogic.CheckChannelAvailable(ChannelID)
  loginfo("AccountBindLogic.CheckChannelAvailable ChannelID", ChannelID)
  if IsBuildRegionGA() and Server.SDKInfoServer:GetLoginSubChannelID() == EChannelType.kChannelGuest then
    loginfo("AccountBindLogic.CheckChannelAvailable Garena Guest")
    return true
  end
  if AccountBindField and AccountBindField._available_platforms then
    local channelName = Module.AccountBind.Config.ChannelName[ChannelID]
    loginfo("AccountBindLogic.CheckChannelAvailable ChannelName", channelName)
    if channelName then
      loginfo("AccountBindLogic.CheckChannelAvailable ", channelName, AccountBindField._available_platforms[channelName])
      return AccountBindField._available_platforms[channelName]
    end
  end
  return false
end

function AccountBindLogic.ParseJson(json)
  if IsBuildRegionGA() then
    local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
    local Json = JsonFactory.createJson()
    local ret = Json.decode(json, 1)
    return ret
  end
  return {}
end

return AccountBindLogic
