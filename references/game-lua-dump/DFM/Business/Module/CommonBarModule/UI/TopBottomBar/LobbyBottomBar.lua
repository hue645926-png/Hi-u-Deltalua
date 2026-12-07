-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar
-- Debug sources: @LobbyBottomBar.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBottomBar = {}

-- Original source @LobbyBottomBar.lua, lines 18-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:Ctor]
LobbyBottomBar.Ctor = function(self)
  self._wtHallBtn = self:Wnd("WBP_Hall_Button", LuaUIBaseView)
  ChatActionPanel.InitMobileEntryInParentPanel(self, self._wtHallBtn)
  self._wtMossPanel = self:Wnd("WBP_Moss_Main_62", LuaUIBaseView)
  self._wtLine = self:Wnd("DFImage_3", UIWidgetBase)
  if IsHD() then
    self._wtHallBtn:Collapsed()
    if self._wtMossPanel then
      self._wtMossPanel:Collapsed()
      self._wtMossPanel:SetNotNeedInit(true)
    end
  end
  self._wtBtnsPanel = self:Wnd("DFHorizontalBox_74", UIWidgetBase)
  self._wtRecruitBtn = self:Wnd("WBP_CommonIconButton_Recruit", DFCommonButtonOnly)
  self._wtRecruitBtn:Event("OnClicked", self._OnRecuitBtnClicked, self)
  self._wtInviteBtn = self:Wnd("WBP_CommonIconButton_Invite", DFCommonButtonOnly)
  self._wtInviteBtn:Event("OnClicked", self._OnInviteBtnClicked, self)
  self._wtRankBtn = self:Wnd("WBP_CommonIconButton_Rank", DFCommonButtonOnly)
  self._wtRankBtn:Event("OnClicked", self._OnRankListBtnClicked, self)
  self._wtHbBtn = self:Wnd("DFHorizontalBox_btn", UIWidgetBase)
  self._reddotProxyTable = {}
  self._lockDataCacheList = {}
end

-- Original source @LobbyBottomBar.lua, lines 45-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:OnInitExtraData]
LobbyBottomBar.OnInitExtraData = function(self)
end

-- Original source @LobbyBottomBar.lua, lines 52-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:UpdateBarByCurStackUI]
LobbyBottomBar.UpdateBarByCurStackUI = function(self, curUIInst)
  if not hasdestroy(curUIInst) then
    local tabGroupRegInfo = CommonBarRegLogic.GetStackUIBottomBarTabGroupRegInfoProcess(curUIInst)
    if _IsValidTabInfo(tabGroupRegInfo) then
      self:Show(false)
      self:SetBottomTabGroup(tabGroupRegInfo)
    else
      self:Hide(true, true)
    end
  else
    self:Hide(true, true)
  end
end

-- Original source @LobbyBottomBar.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:SetBottomTabGroup].<upvalue:_IsValidTabInfo>
LobbyBottomBar.SetBottomTabGroup = function(info)
  return info and info.tabTxtList and next(info.tabTxtList)
end

-- Original source @LobbyBottomBar.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:OnOpen]
LobbyBottomBar.OnOpen = function(self)
  loginfo("LobbyBottomBar:OnOpen")
end

-- Original source @LobbyBottomBar.lua, lines 74-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:OnClose]
LobbyBottomBar.OnClose = function(self)
  loginfo("LobbyBottomBar:OnClose")
  ChatActionPanel.DestroyInParentPanel(self)
  self:ReleaseLockData()
  self:RemoveAllLuaEvent()
  if self._wtRankingListReddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._wtRankingListReddot)
  end
  self._wtRankingListReddot = nil
end

-- Original source @LobbyBottomBar.lua, lines 85-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:OnShow]
LobbyBottomBar.OnShow = function(self)
  loginfo("LobbyBottomBar:OnShow")
  if not IsHD() then
    self:AddLuaEvent(Module.Moss.Config.evtOnMossClose, self._OnMossClose, self)
    if self._wtMossPanel then
      self._wtMossPanel:Show()
    end
  end
  self:_CheckRankingListOpen()
  if not self._wtRankingListReddot then
    local RankingListData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.RankingList, "RankingListMessage_Type0")
    if RankingListData then
      self._wtRankingListReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtRankBtn, {
        {
          reddotData = RankingListData,
          reddotStyle = {
            placeMode = EReddotPlaceMode.LeftTop
          }
        }
      })
      loginfo("TopBarAvatarMainHD:RegisterReddots Rankinglist Flag = ", RankingListData.reddotFlag)
    else
      logerror("TopBarAvatarMainHD:RegisterReddots RankingListdata is nil")
    end
  end
  self:LobbySOLChallengeModeChange()
  if Server.SDKInfoServer:GetShouldBlockGAMinorChat() then
    self:CloseActionPanel(false)
    self._wtHallBtn:Collapsed()
    return
  end
end

-- Original source @LobbyBottomBar.lua, lines 116-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:LobbySOLChallengeModeChange]
LobbyBottomBar.LobbySOLChallengeModeChange = function(self)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self._wtRecruitBtn:Collapsed()
    self._wtRecruitBtnLine = self:Wnd("DFImage_74", UIImage)
    self._wtRecruitBtnLine:Collapsed()
  end
end

-- Original source @LobbyBottomBar.lua, lines 124-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:OnHide]
LobbyBottomBar.OnHide = function(self)
  loginfo("LobbyBottomBar:OnHide")
  self:CloseActionPanel(false)
  if not IsHD() then
    self:RemoveLuaEvent(Module.Moss.Config.evtOnMossClose)
  end
  self:ReleaseReddotProxies()
end

-- Original source @LobbyBottomBar.lua, lines 133-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:_CheckRankingListOpen]
LobbyBottomBar.CheckRankingListOpen = function(self)
  if Facade.ModuleManager:IsModuleValid("RankingList") then
    if Module.RankingList:CheckRankingListOpen() then
      self._wtRankBtn:Visible()
    else
      self._wtRankBtn:Collapsed()
    end
  end
end

-- Original source @LobbyBottomBar.lua, lines 143-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:ReleaseReddotProxies]
LobbyBottomBar.ReleaseReddotProxies = function(self)
  for _, proxy in pairs(self._reddotProxyTable) do
    if proxy.bNewReddotTrie then
      Module.ReddotTrie:UnRegisterStaticReddotDot(proxy[2])
    else
      logerror("LobbyBottomBar:ReleaseReddotProxies 旧红点遗址")
    end
  end
  self._reddotProxyTable = {}
end

-- Original source @LobbyBottomBar.lua, lines 157-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:SetBottomTabGroup]
LobbyBottomBar.SetBottomTabGroup__L157_267 = function(self, topTabGroupRegInfo, overrideIndex, bInvoke)
  topTabGroupRegInfo = CommonBarReddotLogic.NormalizeTopTabGroupRegInfo(topTabGroupRegInfo)
  local curCacheRegInfo = self._cacheBottomRegInfo
  Facade.UIManager:RemoveSubUIByParent(self, self._wtHbBtn)
  self:ReleaseReddotProxies()
  local maxVisibleBtn
  if _IsValidTabInfo(topTabGroupRegInfo) then
    if curCacheRegInfo ~= topTabGroupRegInfo then
      self:ReleaseLockData()
      topTabGroupRegInfo.imgPathList = topTabGroupRegInfo.imgPathList or {}
      local idx = 0
      for k, tabIdx in ipairs(topTabGroupRegInfo.tabIdxListGen) do
        local tabTxt = topTabGroupRegInfo.tabTxtList[k]
        local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.BottomBarButton, self._wtHbBtn, k)
        local uiIns = getfromweak(weakUIIns)
        if uiIns then
          uiIns:SetBtnTitle(tabTxt)
          if topTabGroupRegInfo.tabTxtEnList and topTabGroupRegInfo.tabTxtEnList[k] then
            uiIns:SetBtnEnTitle(topTabGroupRegInfo.tabTxtEnList[k])
          end
          local fSuccessOperaCallbackIns = CreateCallBack(function(self)
            if topTabGroupRegInfo.fCallbackIns then
              topTabGroupRegInfo.fCallbackIns(k, 0)
            end
          end, self)
          if topTabGroupRegInfo.lockDataList then
            local lockData = topTabGroupRegInfo.lockDataList[k]
            local firstLockID = lockData.firstLockID or false
            local secondLockID = lockData.secondLockID or false
            local uiNavID = lockData.uiNavID
            logwarning("Init Lock State: tab idx:", k, "firstLockID:", firstLockID, "secondLockID:", secondLockID, "uiNavID:", uiNavID)
            CommonBarUnlockLogic.InitBarBtnClickedState(uiIns, fSuccessOperaCallbackIns, lockData)
          end
          if uiIns:IsVisible() and uiIns:GetRenderOpacity() > 0 then
            maxVisibleBtn = uiIns
          end
          
          local function placeOperation1(reddot)
            local anchors = FAnchors()
            anchors.Minimum = FVector2D(1, 0)
            anchors.Maximum = FVector2D(1, 0)
            local canvasSlot = reddot.Slot
            canvasSlot:SetAnchors(anchors)
            canvasSlot:SetPosition(FVector2D(0, 0))
            canvasSlot:SetAlignment(FVector2D(1, 0))
          end
          
          local reddotTrieRegItem = topTabGroupRegInfo.reddotTrieRegItemList[k]
          if topTabGroupRegInfo.reddotTrieRegItemList and next(topTabGroupRegInfo.reddotTrieRegItemList) and not self._reddotProxyTable[k] and next(reddotTrieRegItem) then
            local newProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(uiIns:BP_GetReddotPanel(), reddotTrieRegItem.reddotDataConfigWithStyleList)
            newProxy:SetDotPlaceMode(EReddotPlaceMode.Custom, placeOperation1)
            self._reddotProxyTable[k] = {
              reddotTrieRegItem.uiNavId,
              newProxy,
              bNewReddotTrie = topTabGroupRegInfo.bNewReddotTrie
            }
          end
          uiIns:SetLastBtnShow(false)
        end
        local lockDataCache = self._lockDataCacheList
        if not lockDataCache[k] and topTabGroupRegInfo.lockDataList and topTabGroupRegInfo.lockDataList[k] then
          local lockData = topTabGroupRegInfo.lockDataList[k]
          if next(lockData) then
            local newLockData = UILockData:NewIns(nil, lockData.firstLockID, lockData.secondLockID, lockData.uiNavID, lockData.fFailedCallback, lockData.failedCallbackCaller, lockData.fCustomLockChecker, lockData.customLockCheckerCaller)
            lockDataCache[k] = newLockData
          end
        end
        CommonBarUnlockLogic.TryUpdateWithLockData(self._lockDataCacheList, k, uiIns)
        Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget[string.format("guideProxyBottomBarPrimary%d", idx)], uiIns)
        idx = idx + 1
      end
      if maxVisibleBtn and maxVisibleBtn.SetLastBtnShow then
        maxVisibleBtn:SetLastBtnShow(true)
      end
    end
    self._wtHbBtn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._cacheBottomRegInfo = topTabGroupRegInfo
  else
    self._wtHbBtn:SetVisibility(ESlateVisibility.Collapsed)
    self._cacheBottomRegInfo = nil
  end
end

-- Original source @LobbyBottomBar.lua, lines 270-278.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:ShowChatPanel]
LobbyBottomBar.ShowChatPanel = function(self, bShow)
  bShow = setdefault(bShow, true)
  if bShow then
    self._wtHallBtn:SelfHitTestInvisible()
  else
    self:CloseActionPanel(false)
    self._wtHallBtn:Collapsed()
  end
end

-- Original source @LobbyBottomBar.lua, lines 280-282.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:ToggleActionPanelFromChatButton]
LobbyBottomBar.ToggleActionPanelFromChatButton = function(self, bForceOpen)
  ChatActionPanel.ToggleFromMobileEntryInParentPanel(self, bForceOpen)
end

-- Original source @LobbyBottomBar.lua, lines 284-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:OpenActionPanel]
LobbyBottomBar.OpenActionPanel = function(self)
  ChatActionPanel.ShowFromMobileEntryInParentPanel(self)
end

-- Original source @LobbyBottomBar.lua, lines 288-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:CloseActionPanel]
LobbyBottomBar.CloseActionPanel = function(self, bPlaySwitchAnim)
  ChatActionPanel.HideInParentPanel(self, false, bPlaySwitchAnim)
end

-- Original source @LobbyBottomBar.lua, lines 292-304.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:_OnRecuitBtnClicked]
LobbyBottomBar.OnRecuitBtnClicked = function(self)
  Module.Recruit:ShowMainPanel()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyRecruitment)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyRecruitment)
    end
  else
  end
end

-- Original source @LobbyBottomBar.lua, lines 306-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:_OnInviteBtnClicked]
LobbyBottomBar.OnInviteBtnClicked = function(self)
  Module.Social:OpenInvitePanel()
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if DFHD_LUA == 0 then
    if armedForceMode == EArmedForceMode.SOL then
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.SOLLobbyTeam)
    else
      LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPLobbyTeam)
    end
  else
  end
end

-- Original source @LobbyBottomBar.lua, lines 320-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:_OnRankListBtnClicked]
LobbyBottomBar.OnRankListBtnClicked = function(self)
  Module.RankingList:ShowRankListMainPanel()
end

-- Original source @LobbyBottomBar.lua, lines 324-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:ShowBtnsPanel]
LobbyBottomBar.ShowBtnsPanel = function(self, bShow)
  bShow = setdefault(bShow, true)
  if bShow then
    self._wtBtnsPanel:SelfHitTestInvisible()
  else
    self._wtBtnsPanel:Collapsed()
  end
end

-- Original source @LobbyBottomBar.lua, lines 333-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:ReleaseLockData]
LobbyBottomBar.ReleaseLockData = function(self)
  self._lockDataCacheList = {}
end

-- Original source @LobbyBottomBar.lua, lines 337-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyBottomBar][string:_OnMossClose]
LobbyBottomBar.OnMossClose = function(self, bClose)
  if bClose then
    self._wtLine:Collapsed()
  else
    self._wtLine:SelfHitTestInvisible()
  end
end

return LobbyBottomBar
