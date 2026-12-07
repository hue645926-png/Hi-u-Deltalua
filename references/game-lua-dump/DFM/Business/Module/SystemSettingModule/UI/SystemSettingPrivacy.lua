-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy
-- Debug sources: @SystemSettingPrivacy.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingPrivacy = {}

-- Original source @SystemSettingPrivacy.lua, lines 24-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:Ctor]
SystemSettingPrivacy.Ctor = function(self)
  self._cultureKeyList = {}
  self._cultureKeyListManagement = {}
  self._secondPasswordBtns = {}
  self._wtSecondPassword = UIUtil.WndScrollGridBox(self, "CultureList_Management_1", self._OnGetSecondPasswordBtns, self._OnProcessSecondPasswordBtns)
  self._wtCultureListManaagement = UIUtil.WndScrollGridBox(self, "CultureList_Management", self._OnGetManagementItemCount, self._OnProcessManagementItemWidget)
  self._wtCultureList = UIUtil.WndScrollGridBox(self, "CultureList", self._OnGetItemCount, self._OnProcessItemWidget)
  self._wtSecondPwd = self:Wnd("SecondPwd_TwoBtn", UIWidgetBase)
  self._wtSecondPwdTxt = self._wtSecondPwd:Wnd("DFTextBlock_81", UITextBlock)
  self._wtSecondPwdTxtIcon = self._wtSecondPwd:Wnd("DFImage_86", UIImage)
  self._wtFreelimitCanvas = self:Wnd("DFVerticalBox_131", UIWidgetBase)
  self._wtFreelimitCount = self:Wnd("WBP_SetUp_FreeCount", UIWidgetBase)
  self._wtFreelimitCount:Wnd("Button_231", UIButton):Event("OnClicked", self.OnClickFreelimitCountBtn, self)
  self._wtFreelimitCountTxt = self:Wnd("DFRichTextBlock_229", UITextBlock)
  self._wtProbeModeOption = self:Wnd("ProbeModeOption", UIWidgetBase)
  self._wtRankingInformation = self:Wnd("RankingInformation", UIWidgetBase)
  self._wtStrangerPrivateChat = self:Wnd("StrangerPrivateChat", UIWidgetBase)
  self._wtStrangerApplyFriends = self:Wnd("StrangerApplyFriends", UIWidgetBase)
  self._wtSpectatingLooting = self:Wnd("SpectatingLooting", UIWidgetBase)
  self._wtInvisibleState = self:Wnd("InvisibleState", UIWidgetBase)
  self._nickName = Server.RoleInfoServer.nickName
  self._secondpasswordBtnsList = {
    {
      Title = "ChangePassword",
      Text = SystemConfig.Loc.SecondpasswordBtns.ChangePassword,
      callback = function()
        Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:Invoke(UIName2ID.SecondPwdSetPanel, false)
      end
    },
    {
      Title = "unlockScene",
      Text = SystemConfig.Loc.SecondpasswordBtns.unlockScene,
      callback = function()
        Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:Invoke(UIName2ID.SecondPwdVerifyPanel, false)
      end
    },
    {
      Title = "ExchangeScene",
      Text = SystemConfig.Loc.SecondpasswordBtns.ExchangeScene,
      callback = function()
        Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:Invoke(UIName2ID.SecondPwdProtectPanel, false)
      end
    },
    {
      Title = "ClosePassword",
      Text = SystemConfig.Loc.SecondpasswordBtns.ClosePassword,
      callback = function()
        Module.SystemSetting.Config.Event.evtSecondaryPasswordForceClosePwdClicked:Invoke(false)
        self:InitSecondPasswordBtns()
        self._wtSecondPassword:RefreshAllItems()
      end
    }
  }
  self._secondpasswordBtnsList_ForceWithdrawApply = {
    {
      Text = SystemConfig.Loc.SecondpasswordBtns.ForceWithdrawApply,
      callback = function()
        Module.SystemSetting.Config.Event.evtSecondaryPasswordForceClosePwdClicked:Invoke(true)
      end
    }
  }
  self._userProtos_Mangement = {
    {
      Text = SystemConfig.Loc.UserProtoTxtTbl.UserInfoManagement,
      callback = self.ShowInfoManagementPanel,
      url = nil
    },
    {
      Text = SystemConfig.Loc.UserProtoTxtTbl.PrivacyAuthorityManagement,
      callback = function()
        Module.Permission:ShowPermissionSetting()
      end,
      url = nil
    }
  }
  self._privacyBtnList = {
    [1] = self._wtProbeModeOption,
    [5] = self._wtRankingInformation,
    [6] = self._wtStrangerPrivateChat,
    [7] = self._wtStrangerApplyFriends,
    [8] = self._wtInvisibleState
  }
  self._PrivacyReverseList = {
    [PrivacyType.ProbeModeOption] = true,
    [PrivacyType.RankingInformation] = true,
    [PrivacyType.StrangerPrivateChat] = true,
    [PrivacyType.StrangerApplyFriends] = true,
    [PrivacyType.Invisible] = false
  }
  self._protoListIndex = {
    TencentProto = 1,
    PrivacyDefend = 2,
    ChildProvacyDefend = 3,
    ThirdParty = 4,
    InformationDel = 5,
    Other = 6,
    PrivacyHelper = 7,
    TencentCredit = 8,
    PersonalList = 9
  }
  self._clientprivacySetting = ClientPrivacySetting.Get()
  if IsBuildRegionCN() then
    self._userProtos = {
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.TencentProto,
        callback = nil,
        url = "https://df.qq.com/cp/a20240125main/tencent_other_contract.shtml"
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.PrivacyDefend,
        callback = nil,
        url = "https://df.qq.com/cp/a20240125main/tencent_other_privacy_mobile.shtml"
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.ChildProvacyDefend,
        callback = nil,
        url = "https://df.qq.com/cp/a20240125main/tencent_other_children_privacy.shtml"
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.ThirdParty,
        callback = nil,
        url = "https://df.qq.com/cp/a20240125main/tencent_other_privacy_SDK_mobile.shtml"
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.InformationDel,
        callback = function()
          Module.Login:DeleteAccount()
        end
      },
      {
        Text = self:SetOtherTxt(),
        callback = nil,
        url = "https://beian.miit.gov.cn"
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.PrivacyHelper,
        callback = function()
          local originUrl = "https://xyapi.game.qq.com/xiaoyue/service/redirect"
          local game_id = 21198
          local source = "xy_privacy"
          local login_type = "msdk"
          local system_id = PLATFORM_WINDOWS and 2 or Server.SDKInfoServer:GetChannel() == EChannelType.kChannelQQ and 1 or 2
          local plat_id = PLATFORM_WINDOWS and 2 or (PLATFORM_ANDROID or PLATFORM_OPENHARMONY) and 1 or 0
          local role_id = Server.SDKInfoServer:GetOpenIdStr()
          local url = string.format("%s?game_id=%d&source=%s&login_type=%s&system_id=%d&plat_id=%d&role_id=%s", originUrl, game_id, source, login_type, system_id, plat_id, role_id)
          Module.GCloudSDK:OpenUrl(url, 1, false, true, "", false)
        end,
        url = nil
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.TencentCredit,
        callback = function()
          local url = "https://gamecredit.qq.com/static/games/index.htm?rolename="
          local nameLen = string.utf8len(self._nickName)
          local full_url = url .. nameLen
          Module.GCloudSDK:OpenUrl(full_url)
        end,
        url = nil
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.PersonalList,
        callback = nil,
        url = "https://df.qq.com/cp/a20240906main/tencent_other_personal_privacy.shtml"
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.ProblemFeedback,
        callback = function()
          Module.FeedBack:ShowMainPanel()
        end,
        url = nil,
        Visibility = self:CheckFeedBackVisibility()
      }
    }
    if VersionUtil.IsInReview() or self:BuildInExper() then
      table.remove(self._userProtos, 8)
    end
  else
    self._userProtos = {
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.PrivacyPolicy,
        callback = PrivacySettingCommonLogic.OpenPrivacyPolicy,
        url = nil
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.UserAgreement,
        callback = PrivacySettingCommonLogic.OpenTermsOfUse,
        url = nil
      },
      {
        Text = SystemConfig.Loc.UserProtoTxtTbl.InformationDel,
        callback = function()
          Module.Login:DeleteAccount()
        end
      }
    }
  end
  self._privacyList = {}
  self:InitCulturelistManagement()
  self:InitCulturelist()
  self:BindEvent()
end

-- Original source @SystemSettingPrivacy.lua, lines 276-300.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:BindEvent]
SystemSettingPrivacy.BindEvent = function(self)
  self:AddLuaEvent(Server.SystemSettingServer.Events.evtInitPlayerPrivacySetting, self.RefreshAllPrivacyBtn, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtSecondPwdStatusChanged, self.OnSecondPwdStatusChanged, self)
  self:AddLuaEvent(Module.SystemSetting.Config.Event.evtFreeLimitChanged, self.RefreshFreelimitCount, self)
  self._wtProbeModeOption:SetBtnClickByIndex(1, function()
    self:PrivacyListDataSet(1, true, true)
  end)
  self._wtProbeModeOption:SetBtnClickByIndex(2, function()
    self:PrivacyListDataSet(1, false, true)
  end)
  self._wtSecondPwd:SetBtnClickByIndex(1, function()
    PrivacySettingCommonLogic.ProcessSecondPassword(true)
  end)
  self._wtSecondPwd:SetBtnClickByIndex(2, function()
    PrivacySettingCommonLogic.ProcessSecondPassword(false)
  end)
  self._wtRankingInformation:SetBtnClickByIndex(1, function()
    self:PrivacyListDataSet(5, true, true)
  end)
  self._wtRankingInformation:SetBtnClickByIndex(2, function()
    self:PrivacyListDataSet(5, false, true)
  end)
  self._wtStrangerPrivateChat:SetBtnClickByIndex(1, function()
    self:PrivacyListDataSet(6, true, true)
  end)
  self._wtStrangerPrivateChat:SetBtnClickByIndex(2, function()
    self:PrivacyListDataSet(6, false, true)
  end)
  self._wtStrangerApplyFriends:SetBtnClickByIndex(1, function()
    self:PrivacyListDataSet(7, true, true)
  end)
  self._wtStrangerApplyFriends:SetBtnClickByIndex(2, function()
    self:PrivacyListDataSet(7, false, true)
  end)
  self._wtSpectatingLooting:SetBtnClickByIndex(1, function()
    PrivacySettingCommonLogic.ProcessLootingVisible(true)
  end)
  self._wtSpectatingLooting:SetBtnClickByIndex(2, function()
    PrivacySettingCommonLogic.ProcessLootingVisible(false)
  end)
  self._wtInvisibleState:SetBtnClickByIndex(1, function()
    self:SetInvisible(true)
  end)
  self._wtInvisibleState:SetBtnClickByIndex(2, function()
    self:SetInvisible(false)
  end)
end

-- Original source @SystemSettingPrivacy.lua, lines 303-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:OnOpen]
SystemSettingPrivacy.OnOpen = function(self)
  self._wtSecondPassword:RefreshAllItems()
  self._wtCultureListManaagement:RefreshAllItems()
  self._wtCultureList:RefreshAllItems()
  self._wtProbeModeOption:Wnd("wtDescBtn", UICheckBox):Collapsed()
  self._wtProbeModeOption:InitSettingBtnByBool(true)
  self._wtSecondPwd:InitSettingBtnByBool(self._clientprivacySetting.bSecondaryPassword)
  self._wtRankingInformation:InitSettingBtnByBool(true)
  self._wtStrangerPrivateChat:InitSettingBtnByBool(true)
  self._wtStrangerApplyFriends:InitSettingBtnByBool(true)
  self._wtSpectatingLooting:InitSettingBtnByBool(self._clientprivacySetting.bLootingVisible)
  self._wtInvisibleState:InitSettingBtnByBool(self._clientprivacySetting.bInvisible)
end

-- Original source @SystemSettingPrivacy.lua, lines 318-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:OnShowBegin]
SystemSettingPrivacy.OnShowBegin = function(self)
  Module.SystemSetting:OpenRolesNews(true)
  Server.SystemSettingServer:GePlayerPrivacyData()
  if not IsBuildRegionCN() then
    self._wtRankingInformation:Collapsed()
  end
  self:CheckSecondaryPasswordVisibility()
  Module.SystemSetting.Config.Event.evtOnOpenPrivacy:Invoke(true)
end

-- Original source @SystemSettingPrivacy.lua, lines 336-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:OnShow]
SystemSettingPrivacy.OnShow = function(self)
end

-- Original source @SystemSettingPrivacy.lua, lines 340-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:OnHide]
SystemSettingPrivacy.OnHide = function(self)
  Server.SystemSettingServer:SetPlayerPrivacyData(self._privacyList)
end

-- Original source @SystemSettingPrivacy.lua, lines 345-347.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:OnClose]
SystemSettingPrivacy.OnClose = function(self)
  self._privacyBtnList = {}
end

-- Original source @SystemSettingPrivacy.lua, lines 349-355.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:SetOtherTxt]
SystemSettingPrivacy.SetOtherTxt = function(self)
  if PLATFORM_OPENHARMONY then
    return SystemConfig.Loc.UserProtoTxtTbl.Harmony
  else
    return SystemConfig.Loc.UserProtoTxtTbl.Other
  end
end

-- Original source @SystemSettingPrivacy.lua, lines 357-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:_OnGetManagementItemCount]
SystemSettingPrivacy.OnGetManagementItemCount = function(self)
  return #self._cultureKeyListManagement
end

-- Original source @SystemSettingPrivacy.lua, lines 361-364.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:_OnProcessManagementItemWidget]
SystemSettingPrivacy.OnProcessManagementItemWidget = function(self, position, itemWidget)
  local protoInfo = self._cultureKeyListManagement[position + 1]
  itemWidget:SetInfo(protoInfo)
end

-- Original source @SystemSettingPrivacy.lua, lines 366-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:InitSecondPasswordBtns]
SystemSettingPrivacy.InitSecondPasswordBtns = function(self)
  local secondPwdInfo = Server.AccountServer:GetSecondPwdInfo()
  self._secondPasswordBtns = {}
  local bshowSecondPassword = secondPwdInfo.enabled
  if not bshowSecondPassword then
    return
  end
  local bForceClose = true
  bForceClose = secondPwdInfo and secondPwdInfo.status and secondPwdInfo.status == SecondPwdStatus.ForceClose and true or false
  local List = bForceClose and self._secondpasswordBtnsList_ForceWithdrawApply or self._secondpasswordBtnsList
  if bForceClose then
    self._wtSecondPwdTxt:SetVisibility(ESlateVisibility.Visible)
    self._wtSecondPwdTxtIcon:SetVisibility(ESlateVisibility.Visible)
  else
    self._wtSecondPwdTxt:SetVisibility(ESlateVisibility.Collapsed)
    self._wtSecondPwdTxtIcon:SetVisibility(ESlateVisibility.Collapsed)
  end
  for _, Btn in pairs(List) do
    table.insert(self._secondPasswordBtns, Btn)
  end
  local bGetSecondPassward = Module.SystemSetting:GetPwdState()
  if bGetSecondPassward then
    self._wtSecondPassword:SelfHitTestInvisible()
    self._wtFreelimitCanvas:SelfHitTestInvisible()
  else
    if bForceClose then
      self._wtSecondPassword:SelfHitTestInvisible()
    else
      self._wtSecondPassword:Collapsed()
    end
    self._wtFreelimitCanvas:Collapsed()
  end
  self._wtSecondPassword:RefreshAllItems()
  self:RefreshFreelimitCount()
end

-- Original source @SystemSettingPrivacy.lua, lines 407-419.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:CheckSecondaryPasswordVisibility]
SystemSettingPrivacy.CheckSecondaryPasswordVisibility = function(self)
  local secondPwdInfo = Server.AccountServer:GetSecondPwdInfo()
  loginfo("SystemSettingPrivacy:CheckSecondaryPasswordVisibility secondPwdInfo.enabled:%s", secondPwdInfo.enabled)
  if secondPwdInfo and secondPwdInfo.enabled then
    self._wtSecondPwd:SelfHitTestInvisible()
    return
  end
  self._wtSecondPwd:Collapsed()
  self._wtFreelimitCanvas:Collapsed()
  self._wtSecondPassword:Collapsed()
end

-- Original source @SystemSettingPrivacy.lua, lines 422-436.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:RefreshFreelimitCount]
SystemSettingPrivacy.RefreshFreelimitCount = function(self)
  local secondPwdInfo = Server.AccountServer:GetSecondPwdInfo()
  if not secondPwdInfo then
    logerror("SystemSettingPrivacy:RefreshFreelimitCount secondPwdInfo is nil")
    return
  end
  local limitused = secondPwdInfo.no_pwd_limit_used_today
  local limitAmount = secondPwdInfo.no_pwd_limit_amount
  if limitused > limitAmount then
    self._wtFreelimitCountTxt:SetText(string.format(Module.SystemSetting.Config.Loc.SecondpasswordBtns.CountAboveLimit, MathUtil.GetNumberFormatStr(limitAmount)))
  else
    self._wtFreelimitCountTxt:SetText(string.format(Module.SystemSetting.Config.Loc.SecondpasswordBtns.FreeLimitCount, MathUtil.GetNumberFormatStr(limitAmount), MathUtil.GetNumberFormatStr(limitused)))
  end
end

-- Original source @SystemSettingPrivacy.lua, lines 438-440.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:_OnGetSecondPasswordBtns]
SystemSettingPrivacy.OnGetSecondPasswordBtns = function(self)
  return #self._secondPasswordBtns
end

-- Original source @SystemSettingPrivacy.lua, lines 442-445.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:_OnProcessSecondPasswordBtns]
SystemSettingPrivacy.OnProcessSecondPasswordBtns = function(self, position, itemWidget)
  local protoInfo = self._secondPasswordBtns[position + 1]
  itemWidget:SetInfo(protoInfo)
end

-- Original source @SystemSettingPrivacy.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:_OnGetItemCount]
SystemSettingPrivacy.OnGetItemCount = function(self)
  return #self._cultureKeyList
end

-- Original source @SystemSettingPrivacy.lua, lines 453-456.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:_OnProcessItemWidget]
SystemSettingPrivacy.OnProcessItemWidget = function(self, position, itemWidget)
  local protoInfo = self._cultureKeyList[position + 1]
  itemWidget:SetInfo(protoInfo)
end

-- Original source @SystemSettingPrivacy.lua, lines 458-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:InitCulturelistManagement]
SystemSettingPrivacy.InitCulturelistManagement = function(self)
  for _, userProto in pairs(self._userProtos_Mangement) do
    table.insert(self._cultureKeyListManagement, userProto)
  end
end

-- Original source @SystemSettingPrivacy.lua, lines 464-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:InitCulturelist]
SystemSettingPrivacy.InitCulturelist = function(self)
  for _, userProto in pairs(self._userProtos) do
    table.insert(self._cultureKeyList, userProto)
  end
end

-- Original source @SystemSettingPrivacy.lua, lines 470-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:RefreshAllPrivacyBtn]
SystemSettingPrivacy.RefreshAllPrivacyBtn = function(self, privacyList)
  if not privacyList then
    return
  end
  self._privacyList = privacyList
  for _, PlayerPrivacyData in pairs(self._privacyList) do
    self:InitPrivacySetting(PlayerPrivacyData)
  end
end

-- Original source @SystemSettingPrivacy.lua, lines 480-489.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:InitPrivacySetting]
SystemSettingPrivacy.InitPrivacySetting = function(self, PlayerPrivacyData)
  if not self._privacyBtnList[PlayerPrivacyData.type] then
    return
  end
  if self._PrivacyReverseList[PlayerPrivacyData.type] then
    self._privacyBtnList[PlayerPrivacyData.type]:InitSettingBtnByBool(not PlayerPrivacyData.is_open)
  else
    self._privacyBtnList[PlayerPrivacyData.type]:InitSettingBtnByBool(PlayerPrivacyData.is_open)
  end
end

-- Original source @SystemSettingPrivacy.lua, lines 491-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:PrivacyListDataSet]
SystemSettingPrivacy.PrivacyListDataSet = function(self, privacyType, bOpen, bReverse)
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
end

-- Original source @SystemSettingPrivacy.lua, lines 514-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:SetInvisible]
SystemSettingPrivacy.SetInvisible = function(self, bOpen)
  if bOpen then
    local function confirmHandle()
      self:PrivacyListDataSet(8, true, false)
      
      PrivacySettingCommonLogic.IsInvisible(true)
    end
    
    local function cancelHandle()
      self._wtInvisibleState:InitSettingBtnByBool(false)
    end
    
    Module.CommonTips:ShowConfirmWindow(Module.SystemSetting.Config.Loc.InvisibleConfirmTxt, confirmHandle, cancelHandle, Module.SystemSetting.Config.Loc.cancelBtnText, Module.SystemSetting.Config.Loc.confirmBtnText)
  else
    self:PrivacyListDataSet(8, false, false)
    PrivacySettingCommonLogic.IsInvisible(false)
  end
end

-- Original source @SystemSettingPrivacy.lua, lines 533-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:SetShowNickName]
SystemSettingPrivacy.SetShowNickName = function(self, bOpen)
  Facade.UIManager:AsyncShowUI(UIName2ID.SetUpPop_Management_V1)
end

-- Original source @SystemSettingPrivacy.lua, lines 537-539.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:ShowInfoManagementPanel]
SystemSettingPrivacy.ShowInfoManagementPanel = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.SetUpPop_Management_V1)
end

-- Original source @SystemSettingPrivacy.lua, lines 541-548.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:CheckFeedBackVisibility]
SystemSettingPrivacy.CheckFeedBackVisibility = function(self)
  local checkResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SubFeedbackSettingPage)
  if checkResult == EFirstLockResult.Open then
    return true
  else
    return false
  end
end

-- Original source @SystemSettingPrivacy.lua, lines 551-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:BuildInExper]
SystemSettingPrivacy.BuildInExper = function(self)
  return BUILD_REGION_CN_EXPER or BUILD_REGION_GLOBAL_EXPER or BUILD_REGION_GA_EXPER
end

-- Original source @SystemSettingPrivacy.lua, lines 555-581.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:OnSecondPwdStatusChanged]
SystemSettingPrivacy.OnSecondPwdStatusChanged = function(self, state)
  if self._wtSecondPwd then
    self._wtSecondPwd:SetIsEnabled(true)
  end
  local secondPwdInfo = Server.AccountServer:GetSecondPwdInfo()
  local bForceClose = secondPwdInfo and secondPwdInfo.status and secondPwdInfo.status == SecondPwdStatus.ForceClose and true or false
  if self._wtSecondPwd then
    self._wtSecondPwd:InitSettingBtnByBool(state)
    self._wtSecondPwd:SetIsEnabled(not bForceClose)
  end
  self:InitSecondPasswordBtns()
end

-- Original source @SystemSettingPrivacy.lua, lines 583-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.SystemSettingPrivacy][string:OnClickFreelimitCountBtn]
SystemSettingPrivacy.OnClickFreelimitCountBtn = function(self)
  Module.SystemSetting.Config.Event.evtSecondaryPasswordClicked:Invoke(UIName2ID.SecondPwdFreeLitmitSetPanel, false)
end

return SystemSettingPrivacy
