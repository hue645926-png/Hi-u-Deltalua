-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel
-- Debug sources: @SystemSettingHDPrivacyPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDPrivacyPanel = {}

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 21-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:CheckSecondaryPasswordbtnsVisibility].<upvalue:_switchVisbility>
SystemSettingHDPrivacyPanel.CheckSecondaryPasswordbtnsVisibility = function(item, bVisible)
  if not item then
    return
  end
  if bVisible then
    item:SetVisibility(ESlateVisibility.Visible)
  else
    item:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 41-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:Ctor]
SystemSettingHDPrivacyPanel.Ctor = function(self)
  self._wtWBP_SetUpComponent_Jump_V1 = self:Wnd("WBP_SetUpComponent_Jump_V1", UIWidgetBase)
  self._wtWBP_SetUpComponent_Jump_V1:Wnd("_wtJumpBtn", UIWidgetBase):Event("OnClicked", self.OnClickchangePassword, self)
  self._wtWBP_SetUpComponent_Jump_V1_138 = self:Wnd("WBP_SetUpComponent_Jump_V1_138", UIWidgetBase)
  self._wtWBP_SetUpComponent_Jump_V1_138:Wnd("_wtJumpBtn", UIWidgetBase):Event("OnClicked", self.OnClickExchangeScene, self)
  self._wtWBP_SetUpComponent_Jump_V1_428 = self:Wnd("WBP_SetUpComponent_Jump_V1_428", UIWidgetBase)
  self._wtWBP_SetUpComponent_Jump_V1_428:Wnd("_wtJumpBtn", UIWidgetBase):Event("OnClicked", self.OnClickClosePassword, self)
  self._wtWBP_SetUpComponent_Jump_V1_601 = self:Wnd("WBP_SetUpComponent_Jump_V1_601", UIWidgetBase)
  self._wtWBP_SetUpComponent_Jump_V1_601:Wnd("_wtJumpBtn", UIWidgetBase):Event("OnClicked", self.OnClickRemoveApply, self)
  self._wtWBP_SetUpComponent_Jump_V1_136 = self:Wnd("WBP_SetUpComponent_Jump_V1_136", UIWidgetBase)
  self._wtWBP_SetUpComponent_Jump_V1_136:Wnd("_wtJumpBtn", UIWidgetBase):Event("OnClicked", self.OnClickLimitCount, self)
  self._wtWBP_SetUpComponent_Jump_V1_62 = self:Wnd("WBP_SetUpComponent_Jump_V1_62", UIWidgetBase)
  self._wtWBP_SetUpComponent_Jump_V1_62:Wnd("_wtJumpBtn", UIWidgetBase):Event("OnClicked", self.OnClickLimitCount, self)
  self._wtWBP_SetUpComponent_Jump_V1_1 = self:Wnd("WBP_SetUpComponent_Jump_V1_1", UIWidgetBase)
  self._wtWBP_SetUpComponent_Jump_V1_1:Wnd("_wtJumpBtn", UIWidgetBase):Event("OnClicked", self.OnClickOneKeyUnlock, self)
  self._wtSecondPasswordBtn = self:Wnd("CN_SecondaryPassword", UIWidgetBase)
  self._wtCN_SecondaryPasswordBtnTxt = self:Wnd("CN_SecondaryPassword", UIWidgetBase):Wnd("DFHorizontalBox_2", UIWidgetBase)
  local bBuildRegionCN = IsBuildRegionCN() and not VersionUtil.IsGameChannelSteam()
  _switchVisbility(self.CN_ListTitle, true)
  _switchVisbility(self.CN_History_Check, true)
  _switchVisbility(self.CN_PersonalInformation, true)
  _switchVisbility(self.CN_StrangerPrivateChat, true)
  _switchVisbility(self.CN_StrangerApplyFriends, true)
  _switchVisbility(self.CN_SecondaryPassword, true)
  local bShowFeedBack = bBuildRegionCN and Server.AccountServer:IsPlayerInGame() == false and Facade.GameFlowManager:GetCurrentGameFlow() ~= EGameFlowStageType.Game
  _switchVisbility(self.ProblemFeedback, bShowFeedBack)
  if IsConsole() and not bBuildRegionCN then
    local bShowKRParentalControl = Server.SDKInfoServer:IsRegionKorea() and Server.SDKInfoServer:GetPlayerAdultState() == -1
    _switchVisbility(self.KR_ParentalControl, bShowKRParentalControl)
  end
  _switchVisbility(self.Oversea_TermsOfUse, not bBuildRegionCN)
  _switchVisbility(self.Oversea_PrivacyPolicy, not bBuildRegionCN)
  if IsConsole() then
    _switchVisbility(self.Oversea_ListTitle, true)
    local bHasBoundLiPass = Module.Login:GetHasBoundLiPass()
    _switchVisbility(self.Oversea_BindAccount, not bHasBoundLiPass)
    _switchVisbility(self.Oversea_UnbindAccount, bHasBoundLiPass)
  end
  _switchVisbility(self.CN_Contract, bBuildRegionCN)
  _switchVisbility(self.CN_Privacy, bBuildRegionCN)
  _switchVisbility(self.CN_Credit, bBuildRegionCN)
  _switchVisbility(self.CN_Children_Privacy, bBuildRegionCN)
  _switchVisbility(self.CN_Privacy_SDK, bBuildRegionCN)
  _switchVisbility(self.PrivacyAssistant, bBuildRegionCN)
  _switchVisbility(self.CN_RankingInformation, bBuildRegionCN)
  if DFHD_LUA == 1 then
    local bBuildRegionCN_Steam = IsBuildRegionCN() and VersionUtil.IsGameChannelSteam()
    _switchVisbility(self.CN_DeleteAccount, not bBuildRegionCN_Steam)
  else
    switchVisbility(self.CN_DeleteAccount, true)
  end
  self._privacyList = {}
  self._privacyBtnList = {
    [1] = self.CN_History_Check,
    [5] = self.CN_RankingInformation,
    [6] = self.CN_StrangerPrivateChat,
    [7] = self.CN_StrangerApplyFriends,
    [8] = self.CN_InvisibleState
  }
  self._privacySetFunc = {
    [1] = Module.SystemSetting.Field.SetIsShowHistoricalRecords,
    [5] = Module.SystemSetting.Field.SetIsShowRankingInformation,
    [6] = Module.SystemSetting.Field.SetIsPermitStrangerPrivateChat,
    [7] = Module.SystemSetting.Field.SetIsPermitStrangerApplyFriends,
    [8] = Module.SystemSetting.Field.SetInvisibleState
  }
  self._PrivacyReverseList = {
    [PrivacyType.ProbeModeOption] = true,
    [PrivacyType.RankingInformation] = true,
    [PrivacyType.StrangerPrivateChat] = true,
    [PrivacyType.StrangerApplyFriends] = true,
    [PrivacyType.Invisible] = false
  }
  if IsHD() then
    self._wtDescRootPanel = self:Wnd("DescRootPanel", UILightWidget)
    self._wtItemGPUCrashDebugging = self:Wnd("_wtItemGPUCrashDebugging", UIWidgetBase)
    self._wtAutoUploadWhenLag = self:Wnd("_wtAutoUploadWhenLag", UIWidgetBase)
    if IsConsole() then
      if self._wtItemGPUCrashDebugging.SetVisibility ~= nil then
        self._wtItemGPUCrashDebugging:SetVisibility(ESlateVisibility.Collapsed)
      end
      if self._wtAutoUploadWhenLag.SetVisibility ~= nil then
        self._wtAutoUploadWhenLag:SetVisibility(ESlateVisibility.Collapsed)
      end
      local _wtDevSettingHeader = self:Wnd("WBP_SetUpComponent_ListTitle_Dev", UIWidgetBase)
      if _wtDevSettingHeader ~= nil and _wtDevSettingHeader.SetVisibility ~= nil then
        _wtDevSettingHeader:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 181-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:BindEvent]
SystemSettingHDPrivacyPanel.BindEvent = function(self)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtInitPlayerPrivacySetting, self.RefreshAllPrivacyCheckBoxes, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSecondaryPasswordStateChanged, self.CheckSecondaryPasswordbtnsVisibility, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSecondPwdStatusChanged, self.OnSecondPwdStatusChanged, self)
  self.CN_History_Check:Event("OnStageChanged", self._OnStateChange, self, 1, true)
  self.CN_RankingInformation:Event("OnStageChanged", self._OnStateChange, self, 5, true)
  self.CN_StrangerPrivateChat:Event("OnStageChanged", self._OnStateChange, self, 6, true)
  self.CN_StrangerApplyFriends:Event("OnStageChanged", self._OnStateChange, self, 7, true)
  self.CN_InvisibleState:Event("OnStageChanged", self.SetInvisible, self)
  if IsConsole() == false then
    self:AddLuaEvent(self._wtItemGPUCrashDebugging.evtOnStateChanged, self._OnGPUCrashDebuggingStateChanged, self)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 196-199.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnOpen]
SystemSettingHDPrivacyPanel.OnOpen = function(self)
  self:BindEvent()
  Server.SystemSettingServer:GePlayerPrivacyData()
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 201-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnClose]
SystemSettingHDPrivacyPanel.OnClose = function(self)
  self:RemoveAllLuaEvent()
  self._privacyBtnList = {}
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 206-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnShow]
SystemSettingHDPrivacyPanel.OnShow = function(self)
  Module.CommonBar:BindBackHandler(function()
    local CloudSettingLogicHD = require("DFM.Business.Module.SystemSettingModule.Logic.HD.CloudSettingLogicHD")
    CloudSettingLogicHD.CheckUnsave()
  end, self)
  if IsConsole() then
    local gameLoginIns = UGameLogin.Get(GetGameInstance())
    if gameLoginIns then
      if not self._hOnBindAccountRetDelegate then
        self._hOnBindAccountRetDelegate = gameLoginIns.OnBindAccountRetDelegate:Add(CreateCPlusCallBack(self._OnBindAccountRet, self))
      end
      if not self._hOnGameGetFocusFromLIP then
        self._hOnGameGetFocusFromLIP = gameLoginIns.OnGameGetFocusFromLIP:Add(CreateCPlusCallBack(self._OnGameGetFocusFromLIP, self))
      end
    end
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 228-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnHide]
SystemSettingHDPrivacyPanel.OnHide = function(self)
  Server.SystemSettingServer:SetPlayerPrivacyData(self._privacyList)
  if IsConsole() then
    Module.Login:SetLIUIRoot(nil)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnInitExtraData]
SystemSettingHDPrivacyPanel.OnInitExtraData = function(self)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 242-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnShowBegin]
SystemSettingHDPrivacyPanel.OnShowBegin = function(self)
  Module.SystemSetting.Config.Event.evtOnOpenPrivacy:Invoke(true)
  self:CheckSecondaryPasswordVisibility()
  self:CheckSecondaryPasswordbtnsVisibility()
  if not IsConsole() then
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
  end
  Module.SystemSetting:OpenRolesNews(true)
  self:CheckFeedBackVisibility()
  if IsHD() then
    local bInprivacyPlaySettingPanel = Module.SystemSetting.Field:GetCurrentTabTypeHD() == Module.SystemSetting.Config.ESystemSettingHDPanel.PrivacySetting
    if bInprivacyPlaySettingPanel then
      Module.SystemSetting.Field:SetDescRootPanelHD(self._wtDescRootPanel)
      Module.SystemSetting.Field:SetCurrentSettingPanelHD(self)
      if IsConsole() then
        Module.CommonBar:SetBottomBarTempInputSummaryList({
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
        }, false)
      end
    end
    self:_RegisterNavGroup()
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 294-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnHideBegin]
SystemSettingHDPrivacyPanel.OnHideBegin = function(self)
  if IsConsole() then
    local gameLoginIns = UGameLogin.Get(GetGameInstance())
    if gameLoginIns then
      if self._hOnBindAccountRetDelegate then
        gameLoginIns.OnBindAccountRetDelegate:Remove(self._hOnBindAccountRetDelegate)
        self._hOnBindAccountRetDelegate = nil
      end
      if self._hOnGameGetFocusFromLIP then
        gameLoginIns.OnGameGetFocusFromLIP:Remove(self._hOnGameGetFocusFromLIP)
        self._hOnGameGetFocusFromLIP = nil
      end
    end
  end
  Module.CommonBar:RecoverBottomBarInputSummaryList()
  if IsHD() then
    self:_RemoveNavGroup()
    CommonSettingLogicHD.RemoveDesc()
    Module.SystemSetting.Field:SetDescRootPanelHD(nil)
    Module.SystemSetting.Field:SetCurrentSettingPanelHD(nil)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 328-336.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:RefreshAllPrivacyCheckBoxes]
SystemSettingHDPrivacyPanel.RefreshAllPrivacyCheckBoxes = function(self, privacyList)
  if not privacyList then
    return
  end
  self._privacyList = privacyList
  for _, PlayerPrivacyData in pairs(self._privacyList) do
    self:InitPrivacySetting(PlayerPrivacyData)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 338-340.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:_OnStateChange]
SystemSettingHDPrivacyPanel.OnStateChange = function(self, privacyType, bReverse, bIsEnabled)
  self:PrivacyListDataSet(privacyType, bIsEnabled, bReverse)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 342-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:InitPrivacySetting]
SystemSettingHDPrivacyPanel.InitPrivacySetting = function(self, PlayerPrivacyData)
  if not self._privacyBtnList[PlayerPrivacyData.type] then
    return
  end
  if self._PrivacyReverseList[PlayerPrivacyData.type] then
    self._privacyBtnList[PlayerPrivacyData.type]:BP_SetIsEnabled(not PlayerPrivacyData.is_open)
    self._privacySetFunc[PlayerPrivacyData.type](Module.SystemSetting.Field, not PlayerPrivacyData.is_open)
  else
    self._privacyBtnList[PlayerPrivacyData.type]:BP_SetIsEnabled(PlayerPrivacyData.is_open)
    self._privacySetFunc[PlayerPrivacyData.type](Module.SystemSetting.Field, PlayerPrivacyData.is_open)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 355-375.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:PrivacyListDataSet]
SystemSettingHDPrivacyPanel.PrivacyListDataSet = function(self, privacyType, bOpen, bReverse)
  local bHaveType = false
  for index, PlayerPrivacyData in pairs(self._privacyList) do
    if PlayerPrivacyData.type == privacyType then
      if bReverse then
        self._privacyList[index].is_open = not bOpen
      else
        self._privacyList[index].is_open = bOpen
      end
      bHaveType = true
    end
  end
  if not bHaveType then
    if bReverse then
      table.insert(self._privacyList, {
        type = privacyType,
        is_open = not bOpen
      })
    else
      table.insert(self._privacyList, {type = privacyType, is_open = bOpen})
    end
  end
  self._privacySetFunc[privacyType](Module.SystemSetting.Field, bOpen)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 377-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:_OnReset]
SystemSettingHDPrivacyPanel.OnReset = function(self)
  local function fReset()
    self:PrivacyListDataSet(1, true, true)
    
    self:PrivacyListDataSet(5, false, true)
    self:PrivacyListDataSet(6, true, true)
    self:PrivacyListDataSet(7, true, true)
    self:PrivacyListDataSet(8, false, false)
    self.CN_History_Check:BP_SetIsEnabled(true)
    self.CN_RankingInformation:BP_SetIsEnabled(false)
    self.CN_StrangerPrivateChat:BP_SetIsEnabled(true)
    self.CN_StrangerApplyFriends:BP_SetIsEnabled(true)
    self.CN_InvisibleState:BP_SetIsEnabled(false)
    SettingLogicHD.ResetCurrentSettings()
    self:SetInvisible(false)
  end

  local resetInputTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetPrivacyTxt
  local cancelTxt = Module.SystemSetting.Config.Loc.HDEntrance.cancel
  local confirmTxt = Module.SystemSetting.Config.Loc.HDSetting.ResetTxt
  Module.CommonTips:ShowConfirmWindow(resetInputTxt, CreateCallBack(fReset, self), nil, cancelTxt, confirmTxt)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 399-416.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:_RegisterNavGroup]
SystemSettingHDPrivacyPanel.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  local wtScrollBox = self:Wnd("wtRootScrollBox", UIWidgetBase)
  if wtScrollBox and not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(wtScrollBox, self, "Hittest")
  end
  if self._NavGroup then
    self._NavGroup:AddNavWidgetToArray(wtScrollBox)
    self._NavGroup:SetScrollRecipient(wtScrollBox)
    self._NavGroup:MarkIsStackControlGroup()
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 418-427.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:_RemoveNavGroup]
SystemSettingHDPrivacyPanel.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 429-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:SetInvisible]
SystemSettingHDPrivacyPanel.SetInvisible = function(self, bOpen)
  if bOpen then
    local function confirmHandle()
      CommonSettingLogicHD.SetDataByIDImmediately("bInvisible", true)
      
      self:_OnStateChange(8, false, true)
    end
    
    local function cancelHandle()
      self.CN_InvisibleState:BP_SetIsEnabled(false)
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.InvisibleConfirmTxt, confirmHandle, cancelHandle, Module.SystemSetting.Config.Loc.cancelBtnText, Module.SystemSetting.Config.Loc.confirmBtnText)
  else
    CommonSettingLogicHD.SetDataByIDImmediately("bInvisible", false)
    self:_OnStateChange(8, false, false)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 447-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnClickchangePassword]
SystemSettingHDPrivacyPanel.OnClickchangePassword = function(self)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:Invoke(UIName2ID.SecondPwdSetPanel, false)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 451-453.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnClickExchangeScene]
SystemSettingHDPrivacyPanel.OnClickExchangeScene = function(self)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:Invoke(UIName2ID.SecondPwdProtectPanel, false)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 455-457.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnClickClosePassword]
SystemSettingHDPrivacyPanel.OnClickClosePassword = function(self)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordForceClosePwdClicked:Invoke(false)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 459-461.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnClickRemoveApply]
SystemSettingHDPrivacyPanel.OnClickRemoveApply = function(self)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordForceClosePwdClicked:Invoke(true)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 463-465.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnClickLimitCount]
SystemSettingHDPrivacyPanel.OnClickLimitCount = function(self)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:Invoke(UIName2ID.SecondPwdFreeLitmitSetPanel, false)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 467-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnClickOneKeyUnlock]
SystemSettingHDPrivacyPanel.OnClickOneKeyUnlock = function(self)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:Invoke(UIName2ID.SecondPwdVerifyPanel, false)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 472-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:CheckSecondaryPasswordVisibility]
SystemSettingHDPrivacyPanel.CheckSecondaryPasswordVisibility = function(self)
  local secondPwdInfo = Server.AccountServer:GetSecondPwdInfo()
  if secondPwdInfo and secondPwdInfo.enabled then
    _switchVisbility(self._wtSecondPasswordBtn, true)
    return
  end
  _switchVisbility(self._wtSecondPasswordBtn, false)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1, false)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_138, false)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_428, false)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_136, false)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_62, false)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_1, false)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_601, false)
  _switchVisbility(self._wtCN_SecondaryPasswordBtnTxt, false)
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 490-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:CheckSecondaryPasswordbtnsVisibility]
SystemSettingHDPrivacyPanel.CheckSecondaryPasswordbtnsVisibility__L490_511 = function(self)
  local secondPwdInfo = Server.AccountServer:GetSecondPwdInfo()
  if not secondPwdInfo or not secondPwdInfo.enabled then
    return
  end
  local bSecondaryPassword = false
  local bForceClose = true
  local limitEnabled = secondPwdInfo.no_pwd_limit_enabled
  bSecondaryPassword = CommonSettingLogicHD.GetDataByID("SecondaryPassword")
  bForceClose = secondPwdInfo and secondPwdInfo.status and secondPwdInfo.status == SecondPwdStatus.ForceClose and true or false
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1, bSecondaryPassword)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_138, bSecondaryPassword)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_428, bSecondaryPassword)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_136, bSecondaryPassword)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_62, bSecondaryPassword and limitEnabled)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_1, bSecondaryPassword)
  _switchVisbility(self._wtWBP_SetUpComponent_Jump_V1_601, bForceClose)
  _switchVisbility(self._wtCN_SecondaryPasswordBtnTxt, bForceClose)
  self:RefreshFreelimitCount()
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 513-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:OnSecondPwdStatusChanged]
SystemSettingHDPrivacyPanel.OnSecondPwdStatusChanged = function(self, state)
  self._wtSecondPasswordBtn:BP_SetIsEnabled(state)
  self:CheckSecondaryPasswordbtnsVisibility()
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 518-533.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:RefreshFreelimitCount]
SystemSettingHDPrivacyPanel.RefreshFreelimitCount = function(self)
  local secondPwdInfo = Server.AccountServer:GetSecondPwdInfo()
  if not secondPwdInfo then
    logerror("SystemSettingPrivacy:RefreshFreelimitCount secondPwdInfo is nil")
    return
  end
  local limitused = secondPwdInfo.no_pwd_limit_used_today
  local limitAmount = secondPwdInfo.no_pwd_limit_amount
  if limitused > limitAmount then
    self._wtWBP_SetUpComponent_Jump_V1_62:SetTxt(string.format(Module.SystemSetting.Config.Loc.SecondpasswordBtns.CountAboveLimit, MathUtil.GetNumberFormatStr(limitAmount)))
  else
    self._wtWBP_SetUpComponent_Jump_V1_62:SetTxt(string.format(Module.SystemSetting.Config.Loc.SecondpasswordBtns.FreeLimitCount, MathUtil.GetNumberFormatStr(limitAmount), MathUtil.GetNumberFormatStr(limitused)))
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 535-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:CheckFeedBackVisibility]
SystemSettingHDPrivacyPanel.CheckFeedBackVisibility = function(self)
  local checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SubFeedbackSettingPage)
  if checkResult == EFirstLockResult.Open then
    _switchVisbility(self.ProblemFeedback, true)
  else
    _switchVisbility(self.ProblemFeedback, false)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 545-558.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:_OnBindAccountRet]
SystemSettingHDPrivacyPanel.OnBindAccountRet = function(self, ret)
  logerror("_OnBindAccountRet ret=", ret.methodNameID, ret.retCode, ret.retMsg, ret.thirdCode, ret.thirdMsg, ret.extraJson)
  if IsConsole() and ret.retMsg ~= "User canceled" then
    Module.Login:SetHasBoundLiPass(true)
    _switchVisbility(self.Oversea_BindAccount, false)
    _switchVisbility(self.Oversea_UnbindAccount, true)
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 560-567.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:_OnGameGetFocusFromLIP]
SystemSettingHDPrivacyPanel.OnGameGetFocusFromLIP = function(self, bGameGetFocus)
  if bGameGetFocus then
    WidgetUtil.SetFreeAnalogCursorIsBlockedByKey("INTL", false)
    UDFNavigationSelectorBase.SetHighlight_DirectlyOrNavigation(false)
    self._NavGroup:RestoreFocus()
  end
end

-- Original source @SystemSettingHDPrivacyPanel.lua, lines 572-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.SystemSettingHDPrivacyPanel][string:_OnGPUCrashDebuggingStateChanged]
SystemSettingHDPrivacyPanel.OnGPUCrashDebuggingStateChanged = function(self, bEnable)
  if bEnable and not VideoSettingLogicHD.IsGPUCrashDebuggingRealEnabled() then
    local tipText = Module.SystemSetting.Config.Loc.HDSetting.GPUCrashDebuggingRebootTxt
    local confirmText = Module.SystemSetting.Config.Loc.HDSetting.GPUCrashDebuggingRebootConfirmTxt
    Module.CommonTips:ShowConfirmWindowWithSingleBtn(tipText, nil, confirmText)
  end
end

return SystemSettingHDPrivacyPanel
