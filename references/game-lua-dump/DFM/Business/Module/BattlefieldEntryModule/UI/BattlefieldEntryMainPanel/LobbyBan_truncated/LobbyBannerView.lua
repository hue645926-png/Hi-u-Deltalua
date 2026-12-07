-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>
-- Debug sources: @LobbyBannerView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBan_truncated = {}

-- Original source @LobbyBannerView.lua, lines 23-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:Ctor]
LobbyBan_truncated.Ctor = function(self)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtCarouseView = UIUtil.WndCarouselPro(self, "wtCarouseView", self._OnGetCarouselItemCount, self._OnProcessCarouselItemWidget, self._OnCarouselIndexChanged)
  self._wtCarouseView:SetCppValue("bIsAutoScroll", true)
  self._wtCarouseView:SetCppValue("ScrollInterval", 6)
  self._wtCarouseView:SetCppValue("bIsSupportDrag", true)
  self._wtCarouseView:SetCppValue("bIsSupportClick", true)
  self._wtCarouseView:Event("OnHovered", self._OnHoverCarouselPro, self)
  self._wtCarouseView:Event("OnUnHovered", self._OnUnHoverCarouselPro, self)
  UIUtil.BindCarouselProClickEvent(self._wtCarouseView, self, self._OnCarouselItemClicked)
  self._wtTabPanel = self:Wnd("wtTabPanel", UIWidgetBase)
  self._wtTabBox = self:Wnd("wtTabBox", UIWidgetBase)
  self._bannerInfoList = {}
  self._tabInstanceIds = {}
  self._selectedIndex = -1
  self._bAutoScroll = true
  if IsHD() then
    self._wtKeyIcon = self:Wnd("KeyIcon", UIWidgetBase)
    self._wtKeyIcon:Collapsed()
    self._wtCarouselKeyIcon = self:Wnd("CarouselKeyIcon", UIWidgetBase)
    self._wtCarouselKeyIcon:InitByDisplayInputActionName("SwitchCarousel", true, 0.0, true)
  end
end

-- Original source @LobbyBannerView.lua, lines 50-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:OnOpen]
LobbyBan_truncated.OnOpen = function(self)
  self._wtTitle:SetText("")
  if self._bIsLoading then
    self._wtCarouseView:RefreshAllItems()
  end
  self._bIsLoading = false
end

-- Original source @LobbyBannerView.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:OnClose]
LobbyBan_truncated.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtTabBox)
  self._bIsLoading = false
end

-- Original source @LobbyBannerView.lua, lines 63-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:OnShowBegin]
LobbyBan_truncated.OnShowBegin = function(self)
  Module.CDNIcon:AddClearPoolNoExistTag(Module.CDNIcon.Config.ECdnTagEnum.HallActivity)
  if not self._inputTypeChangedHandle then
    self._inputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  self:_EnableGamepadFeature()
end

-- Original source @LobbyBannerView.lua, lines 71-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:OnHideBegin]
LobbyBan_truncated.OnHideBegin = function(self)
  if self._inputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
    self._inputTypeChangedHandle = nil
  end
  self:_DisableGamepadFeature()
end

-- Original source @LobbyBannerView.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:OnHide]
LobbyBan_truncated.OnHide = function(self)
  self._wtCarouseView:EndAutoScrolling()
  Module.CDNIcon:ClearTexWithTag(Module.CDNIcon.Config.ECdnTagEnum.HallActivity)
end

-- Original source @LobbyBannerView.lua, lines 88-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_EnableGamepadFeature]
LobbyBan_truncated.EnableGamepadFeature = function(self)
  if not (IsHD() and WidgetUtil.IsGamepad()) or self._wtKeyIcon then
  end
  self:_SyncGamepadTabPanelVisibility()
end

-- Original source @LobbyBannerView.lua, lines 100-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_SyncGamepadTabPanelVisibility]
LobbyBan_truncated.SyncGamepadTabPanelVisibility = function(self)
  if not (REGION_OVERSEAS and IsHD()) or not self._wtTabPanel then
    return
  end
  if WidgetUtil.IsGamepad() then
    self._wtTabPanel:Collapsed()
  elseif #self._bannerInfoList > 1 then
    self._wtTabPanel:SelfHitTestInvisible()
  else
    self._wtTabPanel:Collapsed()
  end
end

-- Original source @LobbyBannerView.lua, lines 114-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:SetNavGroup]
LobbyBan_truncated.SetNavGroup = function(self, navMgr)
  navMgr:CreateGroup({
    id = "LobbyBannerView",
    rootWidget = self,
    members = {self},
    customBoundaryGroupRuleCaller = navMgr,
    customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
      {
        dir = EUINavigation.Left,
        id = "SideBarGamepad1"
      }
    })
  })
end

-- Original source @LobbyBannerView.lua, lines 130-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_DisableGamepadFeature]
LobbyBan_truncated.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
end

-- Original source @LobbyBannerView.lua, lines 136-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnInputTypeChanged]
LobbyBan_truncated.OnInputTypeChanged = function(self, inputType)
  if IsHD() and inputType == EGPInputType.Gamepad then
    self:_EnableGamepadFeature()
  else
    self:_DisableGamepadFeature()
    self:_SyncGamepadTabPanelVisibility()
  end
end

-- Original source @LobbyBannerView.lua, lines 147-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:SetInfo]
LobbyBan_truncated.SetInfo = function(self, bannerInfoList)
  if self._bIsLoading then
    return
  end
  self._bIsLoading = true
  self._wtTitle:SetText("")
  self._bannerInfoList = bannerInfoList or {}
  table.sort(self._bannerInfoList, function(a, b)
    return a.weight > b.weight
  end)
  self._bannerIdList = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtTabBox)
  self._tabInstanceIds = {}
  self._wtTabBox:ClearChildren()
  self._wtTabPanel:Collapsed()
  if #self._bannerInfoList > 0 then
    self._wtCarouseView:SetCppValue("bIsSupportDrag", #self._bannerInfoList > 1)
    self._selectedIndex = 1
    for index, bannerInfo in ipairs(self._bannerInfoList) do
      table.insert(self._bannerIdList, bannerInfo.id)
      if index == self._selectedIndex then
        local localizedTitle = LocalizeTool.GetTransStr(bannerInfo.title)
        self._wtTitle:SetText(localizedTitle)
      end
      if #self._bannerInfoList > 1 then
        local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.DFButtonCarousel2, self._wtTabBox)
        local tabWidget = getfromweak(weakUIIns)
        table.insert(self._tabInstanceIds, instanceId)
        if tabWidget then
          tabWidget:RemoveEvent("OnClicked")
          tabWidget:RemoveEvent("OnHovered")
          tabWidget:RemoveEvent("OnUnHovered")
          if IsHD() then
            tabWidget:Event("OnHovered", self._OnTabHovered, self, index)
          else
            tabWidget:Event("OnClicked", self._OnTabClicked, self, index)
          end
          tabWidget:Event("OnUnHovered", self._OnTabUnHovered, self, index)
          tabWidget:SetIsEnabledStyle(self._selectedIndex ~= index)
        end
      end
    end
    if #self._bannerInfoList > 1 then
      self._wtTabPanel:SelfHitTestInvisible()
    end
  end
  self:_SyncGamepadTabPanelVisibility()
  self._wtCarouseView:RefreshAllItems()
  Timer.DelayCall(1, function()
    self._bIsLoading = false
  end, self)
end

-- Original source @LobbyBannerView.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnGetCarouselItemCount]
LobbyBan_truncated.OnGetCarouselItemCount = function(self)
  return #self._bannerInfoList
end

-- Original source @LobbyBannerView.lua, lines 206-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnProcessCarouselItemWidget]
LobbyBan_truncated.OnProcessCarouselItemWidget = function(self, carouselProWidget, index, itemWidget)
  local bannerInfo = self._bannerInfoList[index + 1]
  if bannerInfo then
    itemWidget:SetInfo(bannerInfo)
  end
  itemWidget:HitTestInvisible()
end

-- Original source @LobbyBannerView.lua, lines 214-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_ClearTabStatus]
LobbyBan_truncated.ClearTabStatus = function(self)
  for index, instanceId in ipairs(self._tabInstanceIds) do
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.DFButtonCarousel2, instanceId)
    local tabWidget = getfromweak(weakUIIns)
    if tabWidget then
      tabWidget:SetIsEnabledStyle(true)
    end
  end
end

-- Original source @LobbyBannerView.lua, lines 224-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnCarouselIndexChanged]
LobbyBan_truncated.OnCarouselIndexChanged = function(self, carouselProWidget, preIdx, curIdx, itemWidget)
  self._selectedIndex = curIdx + 1
  if 1 < #self._tabInstanceIds then
    for index, instanceId in ipairs(self._tabInstanceIds) do
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.DFButtonCarousel2, self._tabInstanceIds[index])
      local tabWidget = getfromweak(weakUIIns)
      if tabWidget then
        tabWidget:SetIsEnabledStyle(index ~= curIdx + 1)
      end
    end
  end
  local bannerInfo = self._bannerInfoList[self._selectedIndex]
  if bannerInfo then
    local localizedTitle = LocalizeTool.GetTransStr(bannerInfo.title)
    self._wtTitle:SetText(localizedTitle)
  end
end

-- Original source @LobbyBannerView.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnHoverCarouselPro]
LobbyBan_truncated.OnHoverCarouselPro = function(self)
  self._wtCarouseView:EndAutoScrolling()
end

-- Original source @LobbyBannerView.lua, lines 246-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnUnHoverCarouselPro]
LobbyBan_truncated.OnUnHoverCarouselPro = function(self)
  self._wtCarouseView:BeginAutoScrolling()
end

-- Original source @LobbyBannerView.lua, lines 250-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnCarouselItemClicked]
LobbyBan_truncated.OnCarouselItemClicked = function(self, carouselProWidget, curIdx, itemWidget)
  if Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemLobbyBanner, nil, nil, true) ~= EFirstLockResult.Open then
    return
  end
  local bannerInfo = self._bannerInfoList[self._selectedIndex]
  if bannerInfo and bannerInfo.redirection and bannerInfo.redirection > 0 then
    if REGION_OVERSEAS and self:_CheckBannerLiteDownload(bannerInfo.redirection) then
      return
    end
    if Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.MP then
      LogAnalysisTool.SignButtonClicked(IsHD() and 10120026 or 20120026)
    else
      LogAnalysisTool.SignButtonClicked(IsHD() and 10030024 or 20030024)
    end
    local bCanJump = Module.Jump:CheckCanJumpByID(bannerInfo.redirection, nil, true)
    if bCanJump then
      Module.Jump:JumpByID(bannerInfo.redirection, nil, nil, nil, Module.Jump.Config.EJumpSourceType.LobbyBanner)
      LogAnalysisTool.DoSendLobbyBannerLog(bannerInfo.id, self._bannerIdList)
    end
  end
end

-- Original source @LobbyBannerView.lua, lines 278-320.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_CheckBannerLiteDownload]
LobbyBan_truncated.CheckBannerLiteDownload = function(self, redirection)
  if not Module.ExpansionPackCoordinator:IsSupportLitePackage() then
    return false
  end
  local jumpCfg = Server.JumpServer:GetJumpConfigById(redirection)
  if not (jumpCfg and jumpCfg.ExParams) or jumpCfg.ExParams == "" then
    return false
  end
  local params = string.split(jumpCfg.ExParams, ",")
  local activityID = tonumber(params[1])
  if activityID ~= LITE_DOWNLOAD_ACTIVITY_ID then
    return false
  end
  local bDownloaded = Module.ExpansionPackCoordinator:IsDownloadedByModuleName(LITE_DOWNLOAD_MODULE_KEY)
  if bDownloaded then
    return false
  end
  local moduleKey = LITE_DOWNLOAD_MODULE_KEY

  local function fConfirm()
    Module.ExpansionPackCoordinator:DownloadByModuleName(moduleKey)
    Module.ExpansionPackCoordinator:ShowExpansionPackDownloadPanel()
  end

  local function fCancel()
  end

  local pakTotalSize = LiteDownloadManager:GetTotalSizeByModuleName(moduleKey)
  local pakNowSize = LiteDownloadManager:GetNowSizeByModuleName(moduleKey)
  local pakTotalSizeMBStr = string.format("%.1f", (pakTotalSize - pakNowSize) / 1024 / 1024)
  local msg = StringUtil.Key2StrFormat(ActivityConfig.Loc.OperatorSkinDownloadTips, {PakSize = pakTotalSizeMBStr})
  Module.CommonTips:ShowConfirmWindow(msg, fConfirm, fCancel, Module.SystemSetting.Config.Loc.cancelBtnText, Module.SystemSetting.Config.Loc.confirmBtnText)
  return true
end

-- Original source @LobbyBannerView.lua, lines 323-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnTabClicked]
LobbyBan_truncated.OnTabClicked = function(self, index)
  if self._bIsLoading then
    return
  end
  if index ~= self._selectedIndex and index <= #self._bannerInfoList then
    local targetIdx = index - 1
    UIUtil.SetActivePage(self._wtCarouseView, targetIdx)
  end
end

-- Original source @LobbyBannerView.lua, lines 333-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnTabHovered]
LobbyBan_truncated.OnTabHovered = function(self, index)
  if self._bIsLoading then
    return
  end
  if index ~= self._selectedIndex and index <= #self._bannerInfoList then
    local targetIdx = index - 1
    UIUtil.SetActivePage(self._wtCarouseView, targetIdx)
  end
  self._wtCarouseView:EndAutoScrolling()
end

-- Original source @LobbyBannerView.lua, lines 344-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:_OnTabUnHovered]
LobbyBan_truncated.OnTabUnHovered = function(self, index)
  if self._bIsLoading then
    return
  end
  self._wtCarouseView:BeginAutoScrolling()
end

-- Original source @LobbyBannerView.lua, lines 352-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.LobbyBan<truncated>][string:SimulateClickPageWithGamepad]
LobbyBan_truncated.SimulateClickPageWithGamepad = function(self)
  if not IsHD() then
    return
  end
  if self._wtCarouseView and self._selectedIndex > -1 then
    self._wtCarouseView:SimulateClickPageWithGamepad(self._selectedIndex)
  end
end

return LobbyBan_truncated
