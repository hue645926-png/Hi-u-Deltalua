-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DiscordBindLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DiscordBindLogic = {}

-- Original source @DiscordBindLogic.lua, lines 43-64.
-- First live path: PRIMARY.debug.registry[number:2934]
DiscordBindLogic.DiscordBindLogic = function(tab)
  loginfo("DiscordBindLogic.QueryUserInfoCallback CheckDiscordBindInfo")
  logtable(tab)
  local bIsDiscordBinded = false
  local discordOpenId = 0
  if tab.bindList ~= "" then
    local JsonFactory = require("DFM.YxFramework.Plugin.Json.Json")
    local Json = JsonFactory.createJson()
    local bindList = Json.decode(tab.bindList)
    if bindList then
      for _, bindInfo in pairs(bindList) do
        if bindInfo and bindInfo.channelid == EChannelType.kChannelDiscord then
          loginfo("DiscordBindLogic.CheckDiscordBindInfo Discord Binded!")
          bIsDiscordBinded = true
          discordOpenId = bindInfo.openid
        end
      end
    end
  end
  Module.Friend.Field:SetIsDiscordBinded(bIsDiscordBinded)
end

-- Original source @DiscordBindLogic.lua, lines 95-138.
-- First live path: PRIMARY.debug.registry[number:2936]
DiscordBindLogic.DiscordBindLogic__L95_138 = function(method_id, ret_code, ret_msg, third_code, third_msg, extra_json)
  loginfo("DiscordBindLogic.OnDiscordBaseResult", ret_code)
  if ret_code == 0 then
    Module.Friend.Field:SetIsDiscordBinded(true)
    Module.Friend.Field:SetIsDiscordFriendBinded(true)
    UGameFriend.SetDiscordOnline()
    Server.FriendServer:SDKFetchDiscordFriendByClient(1)
  else
    Module.Friend.Field:SetIsDiscordBinded(false)
    Module.Friend.Field:SetIsDiscordFriendBinded(false)
    Module.CommonTips:ShowSimpleTip(Module.AccountBind.Config.Loc.GarenaAccountBindCancelledInfo)
    if not VersionUtil.IsShipping() then
      if ret_code == 9999 then
        loginfo("DiscordBindLogic.OnDiscordBaseResult third_code", third_code)
        loginfo("DiscordBindLogic.OnDiscordBaseResult third_msg", third_msg)
        Module.CommonTips:ShowSimpleTip("NoShippingTips : Third-party error, Message has been copied to Clipboard")
        ULuautils.ClipboardCopy(tostring(third_code))
      elseif ret_code == 5 then
        loginfo("DiscordBindLogic.OnDiscordBaseResult ret_msg", ret_msg)
        Module.CommonTips:ShowSimpleTip("NoShippingTips : INTL-Server error")
        ULuautils.ClipboardCopy(tostring(ret_msg))
      else
        loginfo("DiscordBindLogic.OnDiscordBaseResult ret_msg", ret_msg)
        Module.CommonTips:ShowSimpleTip("NoShippingTips : Other error")
        ULuautils.ClipboardCopy(tostring(ret_msg))
      end
    end
  end
  Module.Friend.Field:SetIsBindingDiscord(false)
  DiscordBindLogic.evtDiscordBindFriendSuccess:Invoke()
  if Module.Friend.Field:GetIsManulBindDiscordFriend() then
    LogAnalysisTool.DoSendDiscordManulBindResLog(ret_code == 0)
    Module.Friend.Field:SetIsManulBindDiscordFriend(false)
  end
end

return DiscordBindLogic
