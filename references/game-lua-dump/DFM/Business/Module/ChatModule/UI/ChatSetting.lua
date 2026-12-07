-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.ChatSetting
-- Debug sources: @ChatSetting.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ChatSetting = {}

-- Original source @ChatSetting.lua, lines 12-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:Ctor]
ChatSetting.Ctor = function(self)
  self._wtCBShowWorld = self:Wnd("WBP_Chat_CheckBox_6", DFCheckBoxWithText)
  self._wtCBShowWorld:Event("OnCheckStateChanged", self._WorldShowChanged, self)
  self._wtCBShowPrivate = self:Wnd("WBP_Chat_CheckBox_9", DFCheckBoxWithText)
  self._wtCBShowPrivate:Event("OnCheckStateChanged", self._PrivateShowChanged, self)
  self._wtCBShowTeam = self:Wnd("WBP_Chat_CheckBox_8", DFCheckBoxWithText)
  self._wtCBShowTeam:Event("OnCheckStateChanged", self._TeamShowChanged, self)
  self._wtCBAutoPlayWorld = self:Wnd("WBP_Chat_CheckBox_12", DFCheckBoxWithText)
  self._wtCBAutoPlayWorld:Event("OnCheckStateChanged", self._WorldAutoPlayChanged, self)
  self._wtCBAutoPlayCollege = self:Wnd("WBP_Chat_CheckBox", DFCheckBoxWithText)
  self._wtCBAutoPlayCollege:Event("OnCheckStateChanged", self._CollegeAutoPlayChanged, self)
  self._wtCBAutoPlayPrivate = self:Wnd("WBP_Chat_CheckBox_15", DFCheckBoxWithText)
  self._wtCBAutoPlayPrivate:Event("OnCheckStateChanged", self._PrivateAutoPlayChanged, self)
  self._wtCBAutoPlayTeam = self:Wnd("WBP_Chat_CheckBox_14", DFCheckBoxWithText)
  self._wtCBAutoPlayTeam:Event("OnCheckStateChanged", self._TeamAutoPlayChanged, self)
  self._wtCBForbiddenStranger = self:Wnd("WBP_Chat_CheckBox_18", DFCheckBoxWithText)
  self._wtCBForbiddenStranger:Event("OnCheckStateChanged", self._ForbiddenStrangerChanged, self)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", UIWidgetBase)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
end

-- Original source @ChatSetting.lua, lines 71-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:OnInitExtraData]
ChatSetting.OnInitExtraData = function(self)
end

-- Original source @ChatSetting.lua, lines 74-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:OnOpen]
ChatSetting.OnOpen = function(self)
  self._chatSetting = UClientChatSetting.Get(GetWorld())
  self:InitWidget()
  if not Server.FrontEndChatServer:IsStudentPrivilege() then
    self._wtCBAutoPlayCollege:Collapsed()
  end
end

-- Original source @ChatSetting.lua, lines 83-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:InitWidget]
ChatSetting.InitWidget = function(self)
  self._wtCBShowWorld:SetIsChecked(self._chatSetting.bShowWorld, false)
  self._wtCBShowPrivate:SetIsChecked(self._chatSetting.bShowPrivate, false)
  self._wtCBShowTeam:SetIsChecked(self._chatSetting.bShowTeam, false)
  self._wtCBAutoPlayWorld:SetIsChecked(self._chatSetting.bAutoPlayWorld, false)
  self._wtCBAutoPlayCollege:SetIsChecked(self._chatSetting.bAutoPlayCollege, false)
  self._wtCBAutoPlayPrivate:SetIsChecked(self._chatSetting.bAutoPlayPrivate, false)
  self._wtCBAutoPlayTeam:SetIsChecked(self._chatSetting.bAutoPlayTeam, false)
  self._wtCBForbiddenStranger:SetIsChecked(self._chatSetting.bForbiddenStranger, true)
end

-- Original source @ChatSetting.lua, lines 104-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_WorldShowChanged]
ChatSetting.WorldShowChanged = function(self, bIsChecked)
  self._chatSetting.bShowWorld = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 111-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_NearShowChanged]
ChatSetting.NearShowChanged = function(self, bIsChecked)
  self._chatSetting.bShowNear = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 118-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_PrivateShowChanged]
ChatSetting.PrivateShowChanged = function(self, bIsChecked)
  self._chatSetting.bShowPrivate = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 124-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_TeamShowChanged]
ChatSetting.TeamShowChanged = function(self, bIsChecked)
  self._chatSetting.bShowTeam = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 130-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_UnionShowChanged]
ChatSetting.UnionShowChanged = function(self, bIsChecked)
  self._chatSetting.bShowUnion = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 141-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_WorldAutoPlayChanged]
ChatSetting.WorldAutoPlayChanged = function(self, bIsChecked)
  self._chatSetting.bAutoPlayWorld = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 147-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_CollegeAutoPlayChanged]
ChatSetting.CollegeAutoPlayChanged = function(self, bIsChecked)
  self._chatSetting.bAutoPlayCollege = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_NearAutoPlayChanged]
ChatSetting.NearAutoPlayChanged = function(self, bIsChecked)
  self._chatSetting.bAutoPlayNear = bIsChecked
end

-- Original source @ChatSetting.lua, lines 158-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_PrivateAutoPlayChanged]
ChatSetting.PrivateAutoPlayChanged = function(self, bIsChecked)
  self._chatSetting.bAutoPlayPrivate = bIsChecked
end

-- Original source @ChatSetting.lua, lines 163-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_TeamAutoPlayChanged]
ChatSetting.TeamAutoPlayChanged = function(self, bIsChecked)
  self._chatSetting.bAutoPlayTeam = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 169-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_UnionAutoPlayChanged]
ChatSetting.UnionAutoPlayChanged = function(self, bIsChecked)
  self._chatSetting.bAutoPlayUnion = bIsChecked
  self._chatSetting:SaveDataConfig()
end

-- Original source @ChatSetting.lua, lines 175-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_ForbiddenStrangerChanged]
ChatSetting.ForbiddenStrangerChanged = function(self, bIsChecked)
  self._chatSetting.bForbiddenStranger = bIsChecked
  self._chatSetting:SaveDataConfig()
  Server.FrontEndChatServer:ForbiddenStrangerChat(bIsChecked)
end

-- Original source @ChatSetting.lua, lines 181-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:_OnCloseBtnClick]
ChatSetting.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ChatSetting.lua, lines 185-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:OnClose]
ChatSetting.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ChatSetting.lua, lines 189-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.ChatSetting][string:OnNavBack]
ChatSetting.OnNavBack = function(self)
  return false
end

return ChatSetting
