-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel
-- Debug sources: @SystemSettingHDRadioPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDRadioPanel = {}

-- Original source @SystemSettingHDRadioPanel.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:Ctor]
SystemSettingHDRadioPanel.Ctor = function(self)
  self:_BindWidget()
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 20-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:_BindWidget]
SystemSettingHDRadioPanel.BindWidget = function(self)
  self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
  self._wtItemPanel = self:Wnd("wtItemPanel", UILightWidget)
  self._wtHRTFBtn = self:Wnd("WBP_SetUpComponent_MultipleChoice_3", UIWidgetBase)
  self._wtSpeakingChanelDropDownBox = self:Wnd("WBP_SetUpComponent_MultipleChoice_2", UIWidgetBase)
  self._wtListeningChanelDropDownBox = self:Wnd("WBP_SetUpComponent_MultipleChoice_4", UIWidgetBase)
  self._wtTeamPlayerList = self:Wnd("wtPlayerList", UIWidgetBase)
  self._wtPrompt = self:Wnd("_wtPrompt", UILightWidget)
  self._wtMuteWhenMinimize = self:Wnd("WBP_SetUpComponent_Mute", UILightWidget)
  self._wtMultiChannelOutput = self:Wnd("MultiChannelOutput", UIWidgetBase)
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 33-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:_BindBtnEvent]
SystemSettingHDRadioPanel.BindBtnEvent = function(self)
  self:AddLuaEvent(self._wtSpeakingChanelDropDownBox.evtOnOptionChanged, self._OnSpeakingChanelChanged, self)
  self:AddLuaEvent(self._wtListeningChanelDropDownBox.evtOnOptionChanged, self._OnListeningChanelChanged, self)
  self:AddLuaEvent(self._wtHRTFBtn.evtOnOptionChanged, self.SetMultiChannelState, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSetMemberListVolume, self.SetAllMemberVolume, self)
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 40-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:OnOpen]
SystemSettingHDRadioPanel.OnOpen = function(self)
  self:_BindBtnEvent()
  CommonSettingLogicHD.RefreshItemUIBackground(self._wtItemPanel)
  if UGPAudioStatics:IsUserMono() then
    self._vramPanel = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingHDRadioPrompt, self._wtPrompt, nil)
  end
  if IsConsole() then
    self._wtHRTFBtn:Collapsed()
    self._wtMultiChannelOutput:Collapsed()
  end
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 53-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:OnShowBegin]
SystemSettingHDRadioPanel.OnShowBegin = function(self)
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.RadioSetting then
    local list = {
      {
        actionName = "Setting_Confirm_Gamepad",
        func = nil,
        caller = nil,
        bUIOnly = true
      },
      {
        actionName = "Reset",
        func = self._OnReset,
        caller = self
      }
    }
    local globalList = Module.SystemSetting.Field:GetGlobalSummaryList()
    for _, v in ipairs(globalList) do
      table.insert(list, v)
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList(list, false)
    self:SetMultiChannelState(CommonSettingLogicHD.GetDataByID("ThreeDAudioType"))
    if IsConsole() and self._wtMuteWhenMinimize ~= nil then
      self._wtMuteWhenMinimize:Collapsed()
    end
    self:_RegisterNavGroup()
  end
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 76-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:OnShow]
SystemSettingHDRadioPanel.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
  if Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.RadioSetting then
    Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
  end
  self:RefreshTeamPlayerList()
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 88-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:OnHide]
SystemSettingHDRadioPanel.OnHide = function(self)
  CommonSettingLogicHD.RemoveDesc()
  Module.SystemSetting.Field:SetDescRootPanelHD(nil)
  Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 94-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:_OnReset]
SystemSettingHDRadioPanel.OnReset = function(self)
  local function fReset()
    Module.GVoice.Field:ResetRoomMemberVolume()
    
    SettingLogicHD.ResetCurrentSettings()
    self:RefreshTeamPlayerList()
    self:SetMultiChannelState(CommonSettingLogicHD.GetDataByID("ThreeDAudioType"))
  end

  local resetInputTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetRadioTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  Module.CommonTips:ShowConfirmWindow(resetInputTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 107-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:OnHideBegin]
SystemSettingHDRadioPanel.OnHideBegin = function(self)
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  self:_RemoveNavGroup()
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 114-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:OnClose]
SystemSettingHDRadioPanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtPrompt)
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 119-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:_OnClickBtn]
SystemSettingHDRadioPanel.OnClickBtn = function(self)
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 122-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:_OnSpeakingChanelChanged]
SystemSettingHDRadioPanel.OnSpeakingChanelChanged = function(self, index, lastIndex)
  if not Module.GVoice:IsMicrophoneChannelAvailable(ESpeakingChanel.All) and index == ESpeakingChanel.All then
    CommonSettingLogicHD.SetDataByID("SpeakingChanel", lastIndex)
    self._wtSpeakingChanelDropDownBox:ReloadSetting()
    Module.CommonTips:ShowSimpleTip(Module.SystemSetting.Config.Loc.ChangeChannelFailed)
    return
  end
  if index ~= ESpeakingChanel.Close and CommonSettingLogicHD.GetDataByID("ListeningChanel") == EListenChanel.Close then
    if index == ESpeakingChanel.Camp then
      CommonSettingLogicHD.SetDataByID("ListeningChanel", EListenChanel.Camp)
      self._wtListeningChanelDropDownBox:ReloadSetting()
      self:_OnListeningChanelChanged(EListenChanel.Camp)
      return
    end
    CommonSettingLogicHD.SetDataByID("ListeningChanel", EListenChanel.All)
    self._wtListeningChanelDropDownBox:ReloadSetting()
    self:_OnListeningChanelChanged(EListenChanel.All)
  else
    self:RefreshTeamPlayerList()
  end
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 146-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:_OnListeningChanelChanged]
SystemSettingHDRadioPanel.OnListeningChanelChanged = function(self, index)
  self:RefreshTeamPlayerList()
  if index == EListenChanel.All or index == EListenChanel.Camp then
    for i, item in ipairs(self._wtTeamPlayerList:GetAllChildren()) do
      item:DisableItem(false)
    end
  else
    for i, item in ipairs(self._wtTeamPlayerList:GetAllChildren()) do
      item:DisableItem(true)
    end
  end
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 159-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:RefreshTeamPlayerList]
SystemSettingHDRadioPanel.RefreshTeamPlayerList = function(self)
  self._memeberVolumeItems = {}
  local bInGame = not Facade.GameFlowManager:CheckIsInFrontEnd()
  local memberInfoList = {}
  local btnType = Module.GVoice:GetSpeakerButtonType()
  memberInfoList = Module.GVoice:GetTeamMemberList(btnType)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtTeamPlayerList)
  if Module.GVoice:IsCommanderGameMode() then
    memberInfoList = self:RefreshTeamPlayerInCommander(memberInfoList)
  end
  for _, memberInfo in pairs(memberInfoList) do
    local playerID = memberInfo.playerId or memberInfo.playerUin
    if not Server.TeamServer:IsMe(playerID) then
      local weakIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SystemSettingHDPlayerVolumeItem, self._wtTeamPlayerList)
      local item = getfromweak(weakIns)
      item:Init(memberInfo)
      table.insert(self._memeberVolumeItems, item)
    end
  end
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 188-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:RefreshTeamPlayerInCommander]
SystemSettingHDRadioPanel.RefreshTeamPlayerInCommander = function(self, memberInfoList)
  local memberList = {}
  for _, memberInfo in pairs(memberInfoList) do
    local playerID = memberInfo.playerId or memberInfo.playerUin
    if not Server.TeamServer:IsMe(playerID) and (Module.GVoice:GetTeamMemberName(playerID) or memberInfo.teamIdentity and memberInfo.teamIdentity > 1) then
      table.insert(memberList, memberInfo)
    end
  end
  return memberList
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 202-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:SetMultiChannelState]
SystemSettingHDRadioPanel.SetMultiChannelState = function(self, State)
  if 0 < State then
    self._wtMultiChannelOutput:BP_SetIsEnabled(false)
    CommonSettingLogicHD.SetDataByID("bMultiOutput", false)
  end
  self._wtMultiChannelOutput:DisableItem(0 < State)
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 210-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:SetAllMemberVolume]
SystemSettingHDRadioPanel.SetAllMemberVolume = function(self, value)
  for _, memberItem in pairs(self._memeberVolumeItems) do
    memberItem:_SetValue(value)
  end
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 220-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:_RegisterNavGroup]
SystemSettingHDRadioPanel.RegisterNavGroup = function(self)
  local wtScrollBox = self:Wnd("ScrollBox_206", UIWidgetBase)
  if not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(wtScrollBox, self, "Hittest")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(wtScrollBox)
    self._NavGroup:SetScrollRecipient(wtScrollBox)
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDRadioPanel.lua, lines 233-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDRadioPanel][string:_RemoveNavGroup]
SystemSettingHDRadioPanel.RemoveNavGroup = function(self)
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

return SystemSettingHDRadioPanel
