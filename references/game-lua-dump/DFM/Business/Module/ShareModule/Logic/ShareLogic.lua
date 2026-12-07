-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShareModule.Logic.ShareLogic
-- Debug sources: @ShareLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShareLogic = {}

-- Original source @ShareLogic.lua, lines 23-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:ShowMainPanelProcess]
ShareLogic.ShowMainPanelProcess = function(...)
end

-- Original source @ShareLogic.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:OnMainPanelCreateFinished]
ShareLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Share.Field:SetMainPanel(uiIns)
end

-- Original source @ShareLogic.lua, lines 45-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:CloseMainPanelProcess]
ShareLogic.CloseMainPanelProcess = function()
end

-- Original source @ShareLogic.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:ChannelSendImageMessage]
ShareLogic.ChannelSendImageMessage = function(channel, type, user, title, desc, link, thumbPath, extraJson, imagePath)
  UGameFriend.SendImageMessage(channel, type, user, title, desc, link, thumbPath, extraJson, imagePath)
end

-- Original source @ShareLogic.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:ChannelShareImage]
ShareLogic.ChannelShareImage = function(channel, type, imagePath)
  UGameFriend.ShareImageMessage(channel, type, imagePath)
end

-- Original source @ShareLogic.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:ChannelSendMessage]
ShareLogic.ChannelSendMessage = function(channel, type, user, title, desc, link, thumbPath, extraJson)
  UGameFriend.SendMessage(channel, type, user, title, desc, link, thumbPath, extraJson)
end

-- Original source @ShareLogic.lua, lines 65-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:ChannelShare]
ShareLogic.ChannelShare = function(channel, type, user, title, desc, imagePath, thumbPath, mediaPath, link, extraJson)
  UGameFriend.ShareLua(channel, type, user, title, desc, imagePath, thumbPath, mediaPath, link, extraJson)
end

-- Original source @ShareLogic.lua, lines 69-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:WechatNativeSend]
ShareLogic.WechatNativeSend = function(channel, thumbPath)
  local contentType = 10017
  local extraJson = ShareLogic.ConstructNativeExtrajson()
  thumbPath = "https://cdn.df.qq.com/G/CN/Resource/Texture/SocialShare/C=0B6F28FAB3456464DCC39723BBFCA3C8A3DC9B39DEAAD43BDC72BDFF24C72E60.jpg"
  Module.Login:FriendSendMessage(channel, contentType, "", tostring(Module.Share.Config.Loc.WechatNativeSendDesc), Module.Share:GetNativeShareDesc(), "", thumbPath, extraJson)
end

-- Original source @ShareLogic.lua, lines 76-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:WechatNativeShare]
ShareLogic.WechatNativeShare = function(channel)
  local contentType = 10017
  local extraJson = ShareLogic.ConstructNativeExtrajson()
  local thumbPath = "https://cdn.df.qq.com/G/CN/Resource/Texture/SocialShare/C=0B6F28FAB3456464DCC39723BBFCA3C8A3DC9B39DEAAD43BDC72BDFF24C72E60.jpg"
  UGameFriend.ShareLua(channel, contentType, "", tostring(Module.Share.Config.Loc.WechatNativeSendDesc), Module.Share:GetNativeShareDesc(), "", thumbPath, "", extraJson, "")
end

-- Original source @ShareLogic.lua, lines 83-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:ConstructNativeExtrajson]
ShareLogic.ConstructNativeExtrajson = function()
  local shareData = {
    appid = "wx39308a0a1bd83d22",
    share_image_tpl = ShareLogic.ConstructNativeImageParam()
  }
  local extraInfo = {
    message_action = "",
    game_data = "",
    media_tag_name = "MSG_INVITE",
    isVideo = 0,
    videoDuration = 0,
    shareData = Json.encode(shareData)
  }
  return Json.encode(extraInfo)
end

-- Original source @ShareLogic.lua, lines 101-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:ConstructFaceExtraJson]
ShareLogic.ConstructFaceExtraJson = function(appletCode, openId, accesstoken)
  local extraInfo = {
    applet_code = appletCode,
    gopenid = openId,
    access_token = accesstoken,
    weapp_id = "gh_e52645511ea7"
  }
  return Json.encode(extraInfo)
end

-- Original source @ShareLogic.lua, lines 110-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:ConstructNativeImageParam]
ShareLogic.ConstructNativeImageParam = function()
  local share_img_list = {
    {
      img_url = "https://cdn.df.qq.com/G/CN/Resource/Texture/SocialShare/C=0B6F28FAB3456464DCC39723BBFCA3C8A3DC9B39DEAAD43BDC72BDFF24C72E60.jpg",
      width = 1280,
      height = 720
    }
  }
  local user_card = {
    content = Module.Share:GetNativeShareDesc()
  }
  local share_image_tpl = {share_img_list = share_img_list, user_card = user_card}
  return share_image_tpl
end

-- Original source @ShareLogic.lua, lines 128-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:QzoneTailShare]
ShareLogic.QzoneTailShare = function(channel, thumbPath)
  local contentType = 10003
  local shareTitle = tostring(Module.Share.Config.Loc.QzoneTailShareTitle)
  local shareDesc = tostring(Module.Share.Config.Loc.QzoneTailShareDesc)
  local shareLink = "https://df.qq.com/?_sharetype=1&_shareid=kj&_appid=1110543085&_other=1&_jumptype=1"
  UGameFriend.ShareLua(channel, contentType, "", shareTitle, shareDesc, shareLink, thumbPath, "", "", "")
end

-- Original source @ShareLogic.lua, lines 136-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShareModule.Logic.ShareLogic][string:OpenGameSafeProgram]
ShareLogic.OpenGameSafeProgram = function(url)
  local appletCode = url:match("applet_code=([^&]+)")
  local openId = Server.SDKInfoServer:GetOpenId()
  local assess_token = Server.SDKInfoServer:GetAccessToken()
  local contentType = 10007
  local extraJson = ShareLogic.ConstructFaceExtraJson(appletCode, openId, accesstoken)
  UGameFriend.SendMessageLua("WeChat", contentType, "", "", "", url, "", url, extraJson)
end

return ShareLogic
