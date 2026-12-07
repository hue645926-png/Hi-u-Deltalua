-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.BHDBtnListLogic
-- Debug sources: @BHDBtnListLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BHDBtnListLogic = {}

-- Original source @BHDBtnListLogic.lua, lines 9-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.BHDBtnListLogic][string:AddFriend]
BHDBtnListLogic.AddFriend = function(playerInfo, friendSource, teamsource)
  Module.Friend:AddFriend(playerInfo, friendSource, nil, nil, nil, playerInfo.plat_id)
end

-- Original source @BHDBtnListLogic.lua, lines 13-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.BHDBtnListLogic][string:InviteTeam]
BHDBtnListLogic.InviteTeam = function(playerInfo, friendSource, teamSource)
  if Server.MatchServer:GetIsMatching() == true then
    Module.CommonTips:ShowSimpleTip(Module.Team.Config.Loc.CannotInviteDuringMatching)
  else
    Module.Social:TeamInvite(playerInfo, teamSource)
  end
end

-- Original source @BHDBtnListLogic.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.BHDBtnListLogic][string:AddBlack]
BHDBtnListLogic.AddBlack = function(playerInfo)
  Server.FriendServer:AddPlayerToBlackList(playerInfo.player_id)
end

-- Original source @BHDBtnListLogic.lua, lines 26-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.BHDBtnListLogic][string:DelFriend]
BHDBtnListLogic.DelFriend = function(playerInfo)
  local function fSecondProcess()
    Server.FriendServer:DeleteFriend(playerInfo.player_id)
  end

  Module.CommonTips:ShowConfirmWindow(string.format(Module.Friend.Config.delFriendMsg, playerInfo.nick_name), fSecondProcess, nil, Module.Friend.Config.backTxt, Module.Friend.Config.delFriendTxt)
end

-- Original source @BHDBtnListLogic.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.BHDBtnListLogic][string:CloseSimpleBtnListPanel]
BHDBtnListLogic.CloseSimpleBtnListPanel = function()
  local handle = Module.LobbyBHD.Field:GetFriendBtnHandle()
  Facade.UIManager:CloseUIByHandle(handle)
end

return BHDBtnListLogic
