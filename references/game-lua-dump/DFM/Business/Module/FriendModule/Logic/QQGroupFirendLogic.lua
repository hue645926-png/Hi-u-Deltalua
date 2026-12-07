-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic
-- Debug sources: @QQGroupFirendLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QQGroupFirendLogic = {}

-- Original source @QQGroupFirendLogic.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:JoinNewQQGroup].<upvalue:IsQQChannel>
QQGroupFirendLogic.JoinNewQQGroup = function()
  return Server.SDKInfoServer:GetChannel() == EChannelType.kChannelQQ
end

-- Original source @QQGroupFirendLogic.lua, lines 30-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:InitQQGroupFriendLogic]
QQGroupFirendLogic.InitQQGroupFriendLogic = function()
  Server.FriendServer.Events.evtQQGroupHasAuthGroupResult:AddListener(QQGroupFriendLogic._OnQQGroupHasAuthGroupResult)
  Server.FriendServer.Events.evtQQGroupAuthURLResult:AddListener(QQGroupFriendLogic._OnQQGroupAuthURLResult)
  QQGroupFriendLogic._deepLinkHandle = Module.DeepLink:AddDeepLinkCallback(QQGroupFriendLogic._OnQQGroupDeepLinkCallback)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose:AddListener(QQGroupFriendLogic._OnSDKWebBrowserClose)
end

-- Original source @QQGroupFirendLogic.lua, lines 37-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:DeInitQQGroupFriendLogic]
QQGroupFirendLogic.DeInitQQGroupFriendLogic = function()
  Server.FriendServer.Events.evtQQGroupHasAuthGroupResult:RemoveListener(QQGroupFriendLogic._OnQQGroupHasAuthGroupResult)
  Server.FriendServer.Events.evtQQGroupAuthURLResult:RemoveListener(QQGroupFriendLogic._OnQQGroupAuthURLResult)
  Module.GCloudSDK.Config.Events.evtOnSDKWebBrowserClose:RemoveListener(QQGroupFriendLogic._OnSDKWebBrowserClose)
  if QQGroupFriendLogic._deepLinkHandle then
    Module.DeepLink:RemoveDeepLinkCallback(QQGroupFriendLogic._deepLinkHandle)
    QQGroupFriendLogic._deepLinkHandle = nil
  end
end

-- Original source @QQGroupFirendLogic.lua, lines 55-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:QueryQQGroupBindState]
QQGroupFirendLogic.QueryQQGroupBindState = function()
  loginfo("QQGroupFriendLogic.QueryQQGroupBindState")
  if not IsQQChannel() then
    logwarning("QQGroupFriendLogic.QueryQQGroupBindState: not QQ channel, skip")
    return
  end
  Server.FriendServer:ReqQQGroupHasAuthGroup()
end

-- Original source @QQGroupFirendLogic.lua, lines 64-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:_OnQQGroupHasAuthGroupResult]
QQGroupFirendLogic.OnQQGroupHasAuthGroupResult = function(has_auth_group)
  loginfo("QQGroupFriendLogic._OnQQGroupHasAuthGroupResult has_auth_group:", has_auth_group)
  Module.Friend.Config.Events.evtQQGroupBindResult:Invoke(has_auth_group)
end

-- Original source @QQGroupFirendLogic.lua, lines 78-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:BindQQGroup]
QQGroupFirendLogic.BindQQGroup = function()
  loginfo("QQGroupFriendLogic.BindQQGroup")
  if not IsQQChannel() then
    logwarning("QQGroupFriendLogic.BindQQGroup: not QQ channel, skip")
    return
  end
  QQGroupFriendLogic.ReportGroupChatFlow(EGroupChatClickForm.BindGroup)
  Server.FriendServer:ReqQQGroupAuthURL()
end

-- Original source @QQGroupFirendLogic.lua, lines 88-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:_OnQQGroupAuthURLResult]
QQGroupFirendLogic.OnQQGroupAuthURLResult = function(bSuccess, auth_url)
  loginfo("QQGroupFriendLogic._OnQQGroupAuthURLResult bSuccess:", bSuccess, "auth_url:", auth_url)
  if not bSuccess then
    Module.Friend.Config.Events.evtQQGroupBindResult:Invoke(false)
    return
  end
  local useSystemBrowser = true
  if PLATFORM_WINDOWS == 1 then
    QQGroupFriendLogic._isBindingQQGroup = true
    useSystemBrowser = false
  end
  Module.GCloudSDK:OpenUrl(auth_url, 3, false, false, "", useSystemBrowser)
end

-- Original source @QQGroupFirendLogic.lua, lines 105-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:_OnSDKWebBrowserClose]
QQGroupFirendLogic.OnSDKWebBrowserClose = function()
  if not QQGroupFriendLogic._isBindingQQGroup then
    return
  end
  QQGroupFriendLogic._isBindingQQGroup = false
  loginfo("QQGroupFriendLogic._OnSDKWebBrowserClose: query bind state after webview closed")
  QQGroupFriendLogic.QueryQQGroupBindState()
end

-- Original source @QQGroupFirendLogic.lua, lines 118-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:_OnQQGroupDeepLinkCallback]
QQGroupFirendLogic.OnQQGroupDeepLinkCallback = function(absoluteUrl)
  loginfo("QQGroupFriendLogic._OnQQGroupDeepLinkCallback url:", absoluteUrl)
  if not absoluteUrl:find(QQ_GROUP_AUTH_DEEPLINK_HOST, 1, true) then
    return false
  end
  if not absoluteUrl:find(QQ_GROUP_AUTH_ACTION, 1, true) then
    return false
  end
  local bSuccess = absoluteUrl:find("result=complete", 1, true) ~= nil
  loginfo("QQGroupFriendLogic._OnQQGroupDeepLinkCallback bSuccess:", bSuccess)
  Module.Friend.Config.Events.evtQQGroupBindResult:Invoke(bSuccess)
  return true
end

-- Original source @QQGroupFirendLogic.lua, lines 141-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:JoinNewQQGroup]
QQGroupFirendLogic.JoinNewQQGroup__L141_149 = function()
  loginfo("QQGroupFriendLogic.JoinNewQQGroup")
  if not IsQQChannel() then
    logwarning("QQGroupFriendLogic.JoinNewQQGroup: not QQ channel, skip")
    return
  end
  QQGroupFriendLogic.ReportGroupChatFlow(EGroupChatClickForm.JoinGroup)
  Module.GCloudSDK:OpenUrl("https://static.gamecenter.qq.com/social-web/okc/index.html?redirect_url=https%3A%2F%2Fqun.qq.com%2Fgame-group-recommend%2Findex.html%3F_wwv%3D8192%26_wv%3D16777216%26appid%3D1110543085")
end

-- Original source @QQGroupFirendLogic.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FriendModule.Logic.QQGroupFirendLogic][string:ReportGroupChatFlow]
QQGroupFirendLogic.ReportGroupChatFlow = function(clickForm)
  Server.FriendServer:ReportGroupChatFlow(clickForm)
end

return QQGroupFirendLogic
