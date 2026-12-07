-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView
-- Debug sources: @LobbyDrawStaticView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyDrawStaticView = {}

-- Original source @LobbyDrawStaticView.lua, lines 17-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView][string:Ctor]
LobbyDrawStaticView.Ctor = function(self)
  self._reddotProxyTable = {}
  self._mapConfigIdx2BarIdx = {}
  self._mapConfigIdx2bVisible = {}
  self._wtCanvasGroup1 = self:Wnd("DFCanvasPanel_1", UIWidgetBase)
  self._wtCanvasGroup2 = self:Wnd("DFCanvasPanel_65", UIWidgetBase)
  self._wtCanvasGroup3 = self:Wnd("DFCanvasPanel_64", UIWidgetBase)
  self._wtCanvasGroup4 = self:Wnd("DFCanvasPanel_2", UIWidgetBase)
end

-- Original source @LobbyDrawStaticView.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView][string:OnInitExtraData]
LobbyDrawStaticView.OnInitExtraData = function(self)
end

-- Original source @LobbyDrawStaticView.lua, lines 34-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView][string:OnShow]
LobbyDrawStaticView.OnShow = function(self)
  self:InitAllTopBarButtons()
  self:AddLuaEvent(Server.ModuleUnlockServer.Events.evtSwitchMoudleUnlock, self.InitAllTopBarButtons, self)
end

-- Original source @LobbyDrawStaticView.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView][string:OnHide]
LobbyDrawStaticView.OnHide = function(self)
  loginfo("LobbyDrawStaticView:OnHide")
  self:ReleaseReddotProxies()
  self:RemoveAllLuaEvent()
end

-- Original source @LobbyDrawStaticView.lua, lines 45-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView][string:OnClose]
LobbyDrawStaticView.OnClose = function(self)
  loginfo("LobbyDrawStaticView:OnClose")
  self:ReleaseReddotProxies()
  self._wtFriendReddot = nil
  self._wtMallReddot = nil
end

-- Original source @LobbyDrawStaticView.lua, lines 52-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView][string:ReleaseReddotProxies]
LobbyDrawStaticView.ReleaseReddotProxies = function(self)
  for _, proxy in pairs(self._reddotProxyTable) do
    Module.ReddotTrie:UnRegisterStaticReddotDot(proxy[2])
  end
  self._reddotProxyTable = {}
end

-- Original source @LobbyDrawStaticView.lua, lines 59-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView][string:InitAllTopBarButtons]
LobbyDrawStaticView.InitAllTopBarButtons = function(self)
  local Config = Module.CommonBar.Config
  local minVisibleBtn
  local curDrawMaxIndx = 0
  local barIdx = 0
  self:ReleaseReddotProxies()
  self._mapConfigIdx2BarIdx = {}
  self._mapConfigIdx2bVisible = {}
  if Config.MobileTopDrawTabInfo and next(Config.MobileTopDrawTabInfo) then
    for index, tabInfo in ipairs(Config.MobileTopDrawTabInfo) do
      barIdx = barIdx + 1
      self._mapConfigIdx2BarIdx[index] = barIdx
      local barBtnName = "WBP_Com_Item_" .. tabInfo.enName
      if barBtnName then
        local widgetName = "wtComItem" .. tabInfo.enName
        if self[widgetName] == nil then
          self[widgetName] = self:Wnd(barBtnName, TopBarButton)
        end
        local topBarButton = self[widgetName]
        if topBarButton then
          if tabInfo.iconID then
            topBarButton:SetBtnIcon(tabInfo.iconID)
          end
          if tabInfo.btnTitle then
            topBarButton:SetBtnTitle(tabInfo.btnTitle)
          end
          if not IsBuildRegionCN() and topBarButton and topBarButton.SetLengthType then
            topBarButton:SetLengthType(Config.ETopBarButtonLengthType.Long)
          end
          local firstLockID = tabInfo.firstLockID or false
          local secondLockID = tabInfo.secondLockID or false
          local lockData = {
            firstLockID = firstLockID,
            secondLockID = secondLockID,
            uiNavID = tabInfo.openUIID,
            fFailedCallback = tabInfo.openFaildFunc,
            failedCallbackCaller = nil,
            fCustomLockChecker = tabInfo.customCheckFunc,
            customLockCheckerCaller = nil
          }
          CommonBarUnlockLogic.InitBarBtnClickedState(topBarButton, tabInfo.openFunc, lockData)
          if not Module.CommonBar.Field:CheckTabBtnShow(tabInfo) then
            if not hasdestroy(topBarButton) and topBarButton:IsVisible() then
              topBarButton.bViewInitialHide = true
              topBarButton:SetVisibility(ESlateVisibility.Collapsed)
            end
            local barBtnData = topBarButton.barBtnData
            local firstLockID = barBtnData and barBtnData.firstLockID or 0
            local secondLockID = barBtnData and barBtnData.secondLockID or 0
            logerror("[ Lock State ] CommonBarUnlockLogic Module.CommonBar.Field:CheckTabBtnShow(tabInfo) 锁定不显示", topBarButton, CommonBarUnlockLogic.__DebugOnly_SwitchSystemID(firstLockID), CommonBarUnlockLogic.__DebugOnly_SwitchModuleID(secondLockID))
          end
          topBarButton:SetLastBtnShow(false)
          if not hasdestroy(topBarButton) and topBarButton:IsVisible() then
            self._mapConfigIdx2bVisible[index] = true
            if minVisibleBtn == nil then
              minVisibleBtn = topBarButton
            end
            curDrawMaxIndx = curDrawMaxIndx + 1
          else
            self._mapConfigIdx2bVisible[index] = false
          end
          if topBarButton.bCacheUnlock == true then
            local function placeOperation1(reddot)
              local anchors = FAnchors()
              
              anchors.Minimum = FVector2D(1, 0)
              anchors.Maximum = FVector2D(1, 0)
              local canvasSlot = reddot.Slot
              canvasSlot:SetAnchors(anchors)
              canvasSlot:SetPosition(FVector2D(0, 0))
              canvasSlot:SetAlignment(FVector2D(1, 0))
            end
            
            local reddotTrieTabRegItem = tabInfo.reddotTrieTabRegItem
            if reddotTrieTabRegItem and not self._reddotProxyTable[barIdx] and next(reddotTrieTabRegItem) then
              local reddotDataConfigWithStyleList = reddotTrieTabRegItem.reddotDataConfigWithStyleList
              if tabInfo.enName == "Activity" then
                local activityRedDotKey
                if Module.Activity.Field:IsFilterByModeOn() then
                  activityRedDotKey = ActivityRedDotLogic.KeyForMode(Server.ArmedForceServer:GetCurArmedForceMode())
                else
                  activityRedDotKey = ActivityRedDotLogic.KeyForRoot()
                end
                reddotDataConfigWithStyleList = {
                  {
                    obType = EReddotTrieObserverType.Activity,
                    key = activityRedDotKey
                  }
                }
              end
              local newProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(topBarButton:GetReddotPanel(), reddotDataConfigWithStyleList)
              if newProxy then
                newProxy:SetDotPlaceMode(EReddotPlaceMode.Custom, placeOperation1)
                self._reddotProxyTable[barIdx] = {
                  reddotTrieTabRegItem.uiNavId,
                  newProxy,
                  bNewReddotTrie = true
                }
                if tabInfo.enName == "Social" then
                  self._wtFriendReddot = newProxy
                  newProxy:SetReddotVisible(true, EReddotType.Number)
                  newProxy:UpdateDotVisibility()
                elseif tabInfo.enName == "Mail" then
                  self._wtMallReddot = newProxy
                end
              end
            end
          end
          Module.Guide:AddGuideWidgetProxy(string.format(Module.Guide.Config.EGuideProxyWidget.guideProxyLobbyTopBarDrawViewFormat, tabInfo.enName), topBarButton)
        else
          self._mapConfigIdx2bVisible[index] = false
        end
      else
        self._mapConfigIdx2bVisible[index] = false
      end
    end
    if minVisibleBtn and minVisibleBtn.SetLastBtnShow then
      minVisibleBtn:SetLastBtnShow(true)
    end
  end
  self:OnMapConfigIdx2bVisibleChanged()
end

-- Original source @LobbyDrawStaticView.lua, lines 215-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawStaticView][string:OnMapConfigIdx2bVisibleChanged]
LobbyDrawStaticView.OnMapConfigIdx2bVisibleChanged = function(self)
  local function setGroupVisibility(self, groupId, isVisible)
    local wtGroup = self["_wtCanvasGroup" .. groupId]
    
    if not hasdestroy(wtGroup) then
      local visibility = isVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed
      wtGroup:SetVisibility(visibility)
    end
  end

  local groupRanges = {
    {1, 3},
    {4, 6},
    {7, 9},
    {10, 10}
  }
  local groupVisibility = {}
  for index4Check, bVisible in pairs(self._mapConfigIdx2bVisible) do
    if bVisible then
      for groupId, range in ipairs(groupRanges) do
        if index4Check >= range[1] and index4Check <= range[2] then
          groupVisibility[groupId] = true
          break
        end
      end
    end
  end
  for groupId = 1, 4 do
    local isVisible = setdefault(groupVisibility[groupId], false)
    setGroupVisibility(self, groupId, isVisible)
  end
end

return LobbyDrawStaticView
