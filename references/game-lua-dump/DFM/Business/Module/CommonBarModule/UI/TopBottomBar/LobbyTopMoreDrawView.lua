-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView
-- Debug sources: @LobbyTopMoreDrawView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyTopMoreDrawView = {}

-- Original source @LobbyTopMoreDrawView.lua, lines 13-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:Ctor]
LobbyTopMoreDrawView.Ctor = function(self)
  self._wtCanvasDraw = self:Wnd("DFCanvasPanel_Draw", UIWidgetBase)
  self._wtWrapBoxMore = self:Wnd("DFWrapBox_More", UIWidgetBase)
  self._wtMoreBtnWidget = self:Wnd("WBP_Common_TopBarV1_LiveStreaming", UIWidgetBase)
  self._wtMoreBtn = self._wtMoreBtnWidget:Wnd("wtSetupBtn", UIButton)
  self._wtMoreBtn:Event("OnClicked", self._OnMoreBtnClick, self)
  self._bDrawOpen = false
  self._bDrawNotEmpty = false
  self._bInMatching = false
  self:AddLuaEvent(Server.MatchServer.Events.evtStartMatching, self._OnStartMatching, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtEndMatching, self._OnEndMatching, self)
  self._reddotProxyTable = {}
end

-- Original source @LobbyTopMoreDrawView.lua, lines 32-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:OnShow]
LobbyTopMoreDrawView.OnShow = function(self)
  local gameInst = GetGameInstance()
  self._buttonUpHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  self:InitAllTopBarButtons()
  self:_SyncVideoInspectReddot()
end

-- Original source @LobbyTopMoreDrawView.lua, lines 39-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:_SyncVideoInspectReddot]
LobbyTopMoreDrawView.SyncVideoInspectReddot = function(self)
  if not rawget(Server, "VideoInspectServer") then
    return
  end
  Server.VideoInspectServer:GetVideoInspectRedDot()
end

-- Original source @LobbyTopMoreDrawView.lua, lines 46-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:InitAllTopBarButtons]
LobbyTopMoreDrawView.InitAllTopBarButtons = function(self)
  local Config = Module.CommonBar.Config
  local minVisibleBtn
  local curVisibleLength = 0
  local idx = 0
  local rootReddotConfigList = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtWrapBoxMore)
  self:ReleaseReddotProxies()

  local function placeOperation(reddot)
    local anchors = FAnchors()
    anchors.Minimum = FVector2D(1, 0)
    anchors.Maximum = FVector2D(1, 0)
    local canvasSlot = reddot.Slot
    canvasSlot:SetAnchors(anchors)
    canvasSlot:SetPosition(FVector2D(0, 0))
    canvasSlot:SetAlignment(FVector2D(1, 0))
  end

  if Config.MobileTopMoreDrawTabInfo and next(Config.MobileTopMoreDrawTabInfo) then
    for index, tabInfo in ipairs(Config.MobileTopMoreDrawTabInfo) do
      if Module.CommonBar.Field:CheckTabBtnShow(tabInfo) then
        local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.LobbyTopMoreItemButton, self._wtWrapBoxMore, index)
        local moreItemButton = getfromweak(weakUIIns)
        if moreItemButton then
          if tabInfo.iconID then
            moreItemButton:SetBtnIcon(tabInfo.iconID)
          end
          if tabInfo.btnTitle then
            moreItemButton:SetBtnTitle(tabInfo.btnTitle)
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
          CommonBarUnlockLogic.InitBarBtnClickedState(moreItemButton, tabInfo.openFunc, lockData)
          moreItemButton:SetLastBtnShow(false)
          if moreItemButton:IsVisible() and 0 < moreItemButton:GetRenderOpacity() then
            curVisibleLength = curVisibleLength + 1
            if minVisibleBtn == nil then
              minVisibleBtn = moreItemButton
            end
          end
          local reddotTrieTabRegItem = tabInfo.reddotTrieTabRegItem
          if reddotTrieTabRegItem and next(reddotTrieTabRegItem) then
            local reddotDataConfigWithStyleList = reddotTrieTabRegItem.reddotDataConfigWithStyleList
            if reddotDataConfigWithStyleList then
              for _, config in ipairs(reddotDataConfigWithStyleList) do
                table.insert(rootReddotConfigList, config)
              end
            end
            if not self._reddotProxyTable[index] then
              local reddotPanel = moreItemButton:BP_GetReddotPanel()
              if reddotPanel then
                local newProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(reddotPanel, reddotDataConfigWithStyleList)
                if newProxy then
                  newProxy:SetDotPlaceMode(EReddotPlaceMode.Custom, placeOperation)
                  self._reddotProxyTable[index] = {
                    reddotTrieTabRegItem.uiNavId,
                    newProxy,
                    bNewReddotTrie = true
                  }
                end
              end
            end
          end
          idx = idx + 1
        end
        if minVisibleBtn and minVisibleBtn.SetLastBtnShow then
          minVisibleBtn:SetLastBtnShow(true)
        end
      end
    end
    if minVisibleBtn and minVisibleBtn.SetLastBtnShow then
      minVisibleBtn:SetLastBtnShow(true)
    end
  end
  if 0 < #rootReddotConfigList and self._wtMoreBtnWidget then
    local reddotPanel = self._wtMoreBtnWidget:BP_GetReddotPanel()
    if reddotPanel then
      local newProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(reddotPanel, rootReddotConfigList)
      if newProxy then
        newProxy:SetDotPlaceMode(EReddotPlaceMode.Custom, placeOperation)
        self._reddotProxyTable.root = {
          UIName2ID.TopBar,
          newProxy,
          bNewReddotTrie = true
        }
      end
    end
  end
  self._bDrawNotEmpty = 1 <= curVisibleLength
  self:_InternalUpdateDraw()
end

-- Original source @LobbyTopMoreDrawView.lua, lines 167-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:OnHideBegin]
LobbyTopMoreDrawView.OnHideBegin = function(self)
  self:_InternalUpdateDraw()
  if self._buttonUpHandle then
    local gameInst = GetGameInstance()
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonUpEvent:Remove(self._buttonUpHandle)
    self._buttonUpHandle = nil
  end
end

-- Original source @LobbyTopMoreDrawView.lua, lines 176-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:_OnHandleMouseButtonUpEvent]
LobbyTopMoreDrawView.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  local sceenPos = mouseEvent:GetScreenSpacePosition()
  local geometry = self._wtCanvasDraw:GetCachedGeometry()
  local isUnder = USlateBlueprintLibrary.IsUnderLocation(geometry, sceenPos)
  local geometry2 = self._wtMoreBtn:GetCachedGeometry()
  local isUnder2 = USlateBlueprintLibrary.IsUnderLocation(geometry2, sceenPos)
  if not isUnder and not isUnder2 and self.bInEnd then
    if self._bDrawNotEmpty and self._bDrawOpen then
      self:StopWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawClose)
      self:PlayWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawOpen)
      if self._wtMoreBtnWidget.SetType then
        self._wtMoreBtnWidget:SetType(0)
      end
      self._bDrawOpen = not self._bDrawOpen
      Module.CommonBar.Config.evtOnLobbyMoreDrawChanged:Invoke(self._bDrawOpen)
    end
    self.bInEnd = false
  end
end

-- Original source @LobbyTopMoreDrawView.lua, lines 200-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:OnHide]
LobbyTopMoreDrawView.OnHide = function(self)
  loginfo("LobbyTopMoreDrawView:OnHide")
  self:ReleaseReddotProxies()
end

-- Original source @LobbyTopMoreDrawView.lua, lines 205-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:ReleaseReddotProxies]
LobbyTopMoreDrawView.ReleaseReddotProxies = function(self)
  for _, proxy in pairs(self._reddotProxyTable) do
    Module.ReddotTrie:UnRegisterStaticReddotDot(proxy[2])
  end
  self._reddotProxyTable = {}
end

-- Original source @LobbyTopMoreDrawView.lua, lines 212-231.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:_InternalUpdateDraw]
LobbyTopMoreDrawView.InternalUpdateDraw = function(self)
  self:StopWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawClose)
  self:StopWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawOpen)
  if self._bDrawNotEmpty then
    if self.SetVisibility then
      self:SetVisibility(ESlateVisibility.Visible)
    end
    if self._wtCanvasDraw and self._wtCanvasDraw.SetVisibility then
      if self._bDrawOpen then
        self._wtCanvasDraw:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      else
        self._wtCanvasDraw:SetVisibility(ESlateVisibility.Hidden)
      end
    end
  elseif self.SetVisibility then
    self:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @LobbyTopMoreDrawView.lua, lines 233-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:OnOpen]
LobbyTopMoreDrawView.OnOpen = function(self)
end

-- Original source @LobbyTopMoreDrawView.lua, lines 236-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:_OnMoreBtnClick]
LobbyTopMoreDrawView.OnMoreBtnClick = function(self)
  if self._bDrawNotEmpty then
    if not self._bInMatching then
      if self._bDrawOpen then
        self:StopWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawClose)
        self:PlayWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawOpen)
        if self._wtMoreBtnWidget.SetType then
          self._wtMoreBtnWidget:SetType(0)
        end
      else
        self:StopWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawOpen)
        self:PlayWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawClose)
        if self._wtMoreBtnWidget.SetType then
          self._wtMoreBtnWidget:SetType(1)
        end
      end
      self._bDrawOpen = not self._bDrawOpen
      Module.CommonBar.Config.evtOnLobbyMoreDrawChanged:Invoke(self._bDrawOpen)
    else
      Module.CommonTips:ShowSimpleTip(Module.CommonBar.Config.Loc.AlreadyInMatching)
    end
  end
end

-- Original source @LobbyTopMoreDrawView.lua, lines 260-273.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:_OnStartMatching]
LobbyTopMoreDrawView.OnStartMatching = function(self)
  self._bInMatching = true
  if self._bDrawNotEmpty and self._bDrawOpen then
    self:StopWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawClose)
    self:PlayWidgetAnim(self.WBP_Common_TopBarV1_MoreDrawView_drawOpen)
    if self._wtMoreBtnWidget.SetType then
      self._wtMoreBtnWidget:SetType(0)
    end
    self._bDrawOpen = not self._bDrawOpen
    Module.CommonBar.Config.evtOnLobbyMoreDrawChanged:Invoke(self._bDrawOpen)
  end
end

-- Original source @LobbyTopMoreDrawView.lua, lines 275-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:_OnEndMatching]
LobbyTopMoreDrawView.OnEndMatching = function(self)
  self._bInMatching = false
  if not self._bDrawNotEmpty or not self._bDrawOpen then
  end
end

-- Original source @LobbyTopMoreDrawView.lua, lines 286-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:OnAnimStarted]
LobbyTopMoreDrawView.OnAnimStarted = function(self, anim)
  if anim == self.WBP_Common_TopBarV1_MoreDrawView_drawOpen or anim == self.WBP_Common_TopBarV1_MoreDrawView_drawClose then
    self.bInEnd = false
    if anim == self.WBP_Common_TopBarV1_MoreDrawView_drawClose and self._wtCanvasDraw and self._wtCanvasDraw.SetVisibility then
      self._wtCanvasDraw:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  end
end

-- Original source @LobbyTopMoreDrawView.lua, lines 297-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:OnAnimFinished]
LobbyTopMoreDrawView.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Common_TopBarV1_MoreDrawView_drawOpen or anim == self.WBP_Common_TopBarV1_MoreDrawView_drawClose then
    self.bInEnd = true
    if anim == self.WBP_Common_TopBarV1_MoreDrawView_drawOpen and self._wtCanvasDraw and self._wtCanvasDraw.SetVisibility then
      self._wtCanvasDraw:SetVisibility(ESlateVisibility.Hidden)
    end
  end
end

-- Original source @LobbyTopMoreDrawView.lua, lines 308-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyTopMoreDrawView][string:OnClose]
LobbyTopMoreDrawView.OnClose = function(self)
  loginfo("LobbyTopMoreDrawView:OnClose")
  self:ReleaseReddotProxies()
end

return LobbyTopMoreDrawView
