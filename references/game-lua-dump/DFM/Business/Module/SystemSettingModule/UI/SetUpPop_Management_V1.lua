-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1
-- Debug sources: @SetUpPop_Management_V1.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SetUpPop_Management_V1 = {}

-- Original source @SetUpPop_Management_V1.lua, lines 10-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:Ctor]
SetUpPop_Management_V1.Ctor = function(self)
  self._wtRootWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  self._wtPlayerIcon = self:Wnd("WBP_CommonHeadIcon", CommonHeadIcon)
  self._wtPlayerLevel = self._wtPlayerIcon:Wnd("TextBlock_65", UITextBlock)
  self._wtNickname = self:Wnd("DFTextBlock_245", UITextBlock)
  self._wtChangeNickname = self:Wnd("WBP_CommonButtonV3S1", DFCommonButtonOnly)
  self._wtChangeNickname:Event("Onclicked", self.ChangeNickName, self)
  self._wtPersonalInfoBtn = self:Wnd("WBP_CommonButtonV3S1_1", DFCommonButtonOnly)
  self._wtPersonalInfoBtn:Event("Onclicked", self.PersonalInfo, self)
  if IsBuildRegionGlobal() or IsBuildRegionGA() then
    self._wtServicePanel = self:Wnd("_wtDeletePanel", UIWidgetBase)
    self._wtServicePanel:Collapsed()
  end
  self._wtService = self:Wnd("WBP_CommonButtonV3S1_2", DFCommonButtonOnly)
  self._wtService:Event("Onclicked", self.OpenServicePanel, self)
end

-- Original source @SetUpPop_Management_V1.lua, lines 30-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:ChangeNickName]
SetUpPop_Management_V1.ChangeNickName = function(self)
  Module.Collection:OpenReNameCard()
end

-- Original source @SetUpPop_Management_V1.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:PersonalInfo]
SetUpPop_Management_V1.PersonalInfo = function(self)
  local playerId = Server.AccountServer:GetPlayerId()
  playerId = setdefault(playerId, 0)
  Facade.UIManager:AsyncShowUI(UIName2ID.RoleInfoMainPanelSelf, nil, nil, playerId)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SetUpPop_Management_V1.lua, lines 54-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:OnOpen]
SetUpPop_Management_V1.OnOpen = function(self)
  self:AddLuaEvent(Module.Collection.Config.Events.evtOnJumpStore, self._OnJumpStore, self)
  self:AddLuaEvent(Module.Collection.Config.Events.evtOnPlayerRename, self._ReNickNameSuccess, self)
  self:InitPlayerSimpleInfo()
  self._wtRootWindow:BindCloseCallBack(function()
    Facade.UIManager:CloseUI(self)
  end)
end

-- Original source @SetUpPop_Management_V1.lua, lines 65-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:_ReNickNameSuccess]
SetUpPop_Management_V1.ReNickNameSuccess = function(self, player, newName)
  if newName then
    self._wtNickname:SetText(newName)
  end
end

-- Original source @SetUpPop_Management_V1.lua, lines 71-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:InitPlayerSimpleInfo]
SetUpPop_Management_V1.InitPlayerSimpleInfo = function(self)
  local playerSimpleInfo = {
    player_id = Server.RoleInfoServer.playerId,
    pic_url = Server.RoleInfoServer.picUrl
  }
  local nick_name = Server.RoleInfoServer.nickName or ""
  self._wtPlayerIcon:InitPortrait(playerSimpleInfo, HeadIconType.HeadList)
  self._wtNickname:SetText(nick_name)
  self._wtPlayerLevel:Collapsed()
end

-- Original source @SetUpPop_Management_V1.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:OpenServicePanel]
SetUpPop_Management_V1.OpenServicePanel = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingPrivacyHelp)
end

-- Original source @SetUpPop_Management_V1.lua, lines 86-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:OnClose]
SetUpPop_Management_V1.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SetUpPop_Management_V1.lua, lines 90-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SetUpPop_Management_V1][string:_OnJumpStore]
SetUpPop_Management_V1.OnJumpStore = function(self)
  Module.SystemSetting.Field:JumpBuyRecharge(true)
  Facade.UIManager:CloseUI(self)
end

return SetUpPop_Management_V1
