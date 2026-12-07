-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InviteModule.Logic.InviteLogic
-- Debug sources: @InviteLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InviteLogic = {}

-- Original source @InviteLogic.lua, lines 21-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.Logic.InviteLogic][string:ShowMainPanelProcess]
InviteLogic.ShowMainPanelProcess = function(...)
end

-- Original source @InviteLogic.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.Logic.InviteLogic][string:OnMainPanelCreateFinished]
InviteLogic.OnMainPanelCreateFinished = function(uiIns)
  Module.Invite.Field:SetMainPanel(uiIns)
end

-- Original source @InviteLogic.lua, lines 43-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.Logic.InviteLogic][string:CloseMainPanelProcess]
InviteLogic.CloseMainPanelProcess = function()
end

-- Original source @InviteLogic.lua, lines 52-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.Logic.InviteLogic][string:InviteByWeChat]
InviteLogic.InviteByWeChat = function(playerId, teamId)
  logerror("[v_dzhanshen] InviteLogic.InviteByWeChat playerId=" .. (playerId and tostring(LuaUint64.new(playerId)) or "nil") .. " teamId=" .. tostring(LuaUint64.new(teamId)))
  local game_data = {
    playerId = playerId and tostring(LuaUint64.new(playerId)) or "",
    teamId = tostring(LuaUint64.new(teamId))
  }
  local extraJson = {
    weapp_id = "gh_62b229203eed",
    mini_program_type = 0,
    media_tag_name = "MSG_INVITE_ONLINE",
    userName = Server.RoleInfoServer.nickName or "",
    isFriendInGame = playerId ~= nil,
    game_data = Json.encode(game_data)
  }
  UGameFriend.SendMessageLua("WeChat", Module.Login.Config.MSDKFriendReqType.kMSDKFriendReqTypeMiniApp, playerId and tostring(LuaUint64.new(playerId)) or "", "好友正在组队，等你一起来打洲！", "好友正在组队，等你一起来打洲！", "https://df.qq.com/", math.random(1, 100) % 2 == 0 and "https://game.gtimg.cn/images/dfm/cp/a20240604team/shareIcon/shareIcon2.jpg" or "https://game.gtimg.cn/images/dfm/cp/a20240604team/shareIcon/shareIcon1.jpg", "pages/index/index?teamId=" .. tostring(LuaUint64.new(teamId)), Json.encode(extraJson))
end

-- Original source @InviteLogic.lua, lines 79-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.Logic.InviteLogic][string:InviteByQQ]
InviteLogic.InviteByQQ = function(playerId, teamId)
  logerror("[v_dzhanshen] InviteLogic.InviteByQQ playerId=" .. (playerId and tostring(LuaUint64.new(playerId)) or "nil") .. " teamId=" .. tostring(LuaUint64.new(teamId)))
  Server.FriendServer:ReqQQArkInvite(teamId, playerId, function(res)
    if res.result == 0 then
      Module.CommonTips:ShowSimpleTip(Module.Invite.Config.Loc.InviteSuccess)
    end
  end)
end

-- Original source @InviteLogic.lua, lines 89-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InviteModule.Logic.InviteLogic][string:InviteByQQFromClient]
InviteLogic.InviteByQQFromClient = function(teamId)
  logerror("[v_dzhanshen] InviteLogic.InviteByQQFromClient teamId=" .. tostring(LuaUint64.new(teamId)))
  Server.FriendServer:GetQQArkInviteData(teamId, function(res)
    if res.result == 0 and res.data ~= nil then
      logerror("[v_dzhanshen] InviteLogic.InviteByQQFromClient data=" .. tostring(res.data))
      UGameFriend.SendMessageLua("QQ", Module.Login.Config.MSDKFriendReqType.kMSDKFriendReqTypeArk, "", "好友正在组队，等你一起来打洲！", "好友正在组队，等你一起来打洲！", "https://df.qq.com/", "https://img.gamecenter.qq.com/gc_img/gc/formal/common/1110543085/thumImg.png", "pages/index/index?teamId=" .. tostring(LuaUint64.new(teamId)), res.data)
    end
  end)
end

return InviteLogic
