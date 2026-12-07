-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>
-- Debug sources: @SystemSettingHDPersonalInformation.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDPersonalInfor_truncated = {}

-- Original source @SystemSettingHDPersonalInformation.lua, lines 12-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:Ctor]
SystemSettingHDPersonalInfor_truncated.Ctor = function(self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtNickName = self:Wnd("DFTextBlock_245", UITextBlock)
  self._wtPlayerIcon = self:Wnd("WBP_CommonHeadIcon", CommonHeadIcon)
  self._wtRenameButton = self:Wnd("WBP_CommonButtonV3S1", UIButton)
  self._wtRenameButton:Event("OnClicked", self.OnRenameButtonClicked, self)
  self._wtRoleInfoButton = self:Wnd("WBP_CommonButtonV3S1_1", UIButton)
  self._wtRoleInfoButton:Event("OnClicked", self.OnRoleInfoButtonClicked, self)
  self._wtDeletePanel = self:Wnd("_wtDeletePanel", UILightWidget)
  self._wtContactButton = self:Wnd("WBP_CommonButtonV3S1_2", UIButton)
  self._wtContactButton:Event("OnClicked", self.OnContactButtonClicked, self)
  self._wtNavBox = self:Wnd("DFVerticalBox_77", UIWidgetBase)
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 32-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnOpen]
SystemSettingHDPersonalInfor_truncated.OnOpen = function(self)
  self:AddLuaEvent(Module.Collection.Config.Events.evtOnJumpStore, self._OnJumpStore, self)
  self:AddLuaEvent(Module.Collection.Config.Events.evtOnPlayerRename, self._ReNickNameSuccess, self)
  if not IsBuildRegionCN() or not not VersionUtil.IsGameChannelSteam() then
    self._wtDeletePanel:Collapsed()
  end
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 41-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:_ReNickNameSuccess]
SystemSettingHDPersonalInfor_truncated.ReNickNameSuccess = function(self, player, newName)
  if newName then
    self._wtNickName:SetText(newName)
  end
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnClose]
SystemSettingHDPersonalInfor_truncated.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 51-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnShow]
SystemSettingHDPersonalInfor_truncated.OnShow = function(self)
  self._wtNickName:SetText(Server.RoleInfoServer.nickName)
  local playerSimpleInfo = {
    player_id = Server.RoleInfoServer.playerId,
    nick_name = Server.RoleInfoServer.nickName,
    pic_url = Server.RoleInfoServer.picUrl,
    level = Server.RoleInfoServer.seasonLevel
  }
  self._wtPlayerIcon:InitPortrait(playerSimpleInfo, HeadIconType.HeadNore)
  self._wtPlayerIcon._wtLevel:Collapsed()
  self._wtPlayerIcon._wtLevelBord:Collapsed()
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 65-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnShowBegin]
SystemSettingHDPersonalInfor_truncated.OnShowBegin = function(self)
  if not self._wtNavGroup then
    self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtNavBox, self, "Hittest")
  end
  self._wtNavGroup:AddNavWidgetToArray(self._wtRenameButton)
  self._wtNavGroup:AddNavWidgetToArray(self._wtRoleInfoButton)
  self._wtNavGroup:AddNavWidgetToArray(self._wtContactButton)
  WidgetUtil.BuildGroupTree(self._wtCommonPopWinV2._wtCanvasPanel)
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 76-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnHideBegin]
SystemSettingHDPersonalInfor_truncated.OnHideBegin = function(self)
  WidgetUtil.RemoveNavigationGroup(self)
  self._wtNavGroup = nil
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnHide]
SystemSettingHDPersonalInfor_truncated.OnHide = function(self)
  loginfo("SystemSettingHDPersonalInformation:OnHide")
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 86-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:_OnJumpStore]
SystemSettingHDPersonalInfor_truncated.OnJumpStore = function(self)
  Module.SystemSetting.Field:JumpBuyRecharge(true)
  self:_OnCloseBtnClicked()
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:_OnCloseBtnClicked]
SystemSettingHDPersonalInfor_truncated.OnCloseBtnClicked = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnNavBack]
SystemSettingHDPersonalInfor_truncated.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnContactButtonClicked]
SystemSettingHDPersonalInfor_truncated.OnContactButtonClicked = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SystemSettingHDPrivacyHelp)
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 104-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnRoleInfoButtonClicked]
SystemSettingHDPersonalInfor_truncated.OnRoleInfoButtonClicked = function(self)
  Module.RoleInfo:ShowMainPanel()
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingHDPersonalInformation.lua, lines 109-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDPersonalInfor<truncated>][string:OnRenameButtonClicked]
SystemSettingHDPersonalInfor_truncated.OnRenameButtonClicked = function(self)
  Module.Collection:OpenReNameCard()
end

return SystemSettingHDPersonalInfor_truncated
