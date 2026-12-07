-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView
-- Debug sources: @LobbyDrawView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyDrawView = {}

-- Original source @LobbyDrawView.lua, lines 16-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:Ctor]
LobbyDrawView.Ctor = function(self)
  self._wtHbAll = self:Wnd("DFHorizontalBox_All", UIWidgetBase)
  self._wtBtnSwitcher = self:Wnd("DFButton_switcher", UIButton)
  self._wtBtnSwitcher:Event("OnClicked", self.OnHandleClicked, self)
  self._wtImgArrow1 = self:Wnd("DFImage_Arrow1", UIImage)
  self._wtImgArrow2 = self:Wnd("DFImage_Arrow2", UIImage)
  self._bDrawOpen = true
  local bInReview = VersionUtil.IsInReview()
  self._bNeedDraw = not bInReview
  self:AddLuaEvent(Server.MatchServer.Events.evtStartMatching, self._OnStartMatching, self)
  self:AddLuaEvent(Server.MatchServer.Events.evtEndMatching, self._OnEndMatching, self)
  self.curDrawMaxIndx = 0
  self.drawCloseLength = 5
  self._reddotProxyTable = {}
  self._mapConfigIdx2BarIdx = {}
end

-- Original source @LobbyDrawView.lua, lines 41-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:OnOpen]
LobbyDrawView.OnOpen = function(self)
end

-- Original source @LobbyDrawView.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:OnShow]
LobbyDrawView.OnShow = function(self)
  self:InitAllTopBarButtons()
end

-- Original source @LobbyDrawView.lua, lines 48-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:OnHide]
LobbyDrawView.OnHide = function(self)
  loginfo("LobbyDrawView:OnHide")
  local bInReview = VersionUtil.IsInReview()
  self._bNeedDraw = not bInReview
  if self._curOpenTweener then
    self._curOpenTweener:cancel()
    self._curOpenTweener = nil
  end
  if self._curCloseTweener then
    self._curCloseTweener:cancel()
    self._curCloseTweener = nil
  end
  self:ReleaseReddotProxies()
end

-- Original source @LobbyDrawView.lua, lines 67-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:OnClose]
LobbyDrawView.OnClose = function(self)
  loginfo("LobbyDrawView:OnClose")
  if self._curOpenTweener then
    self._curOpenTweener:cancel()
    self._curOpenTweener = nil
  end
  if self._curCloseTweener then
    self._curCloseTweener:cancel()
    self._curCloseTweener = nil
  end
  self:ReleaseReddotProxies()
  self._wtFriendReddot = nil
  self._wtMallReddot = nil
end

-- Original source @LobbyDrawView.lua, lines 85-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:ReleaseReddotProxies]
LobbyDrawView.ReleaseReddotProxies = function(self)
  for _, proxy in pairs(self._reddotProxyTable) do
    Module.ReddotTrie:UnRegisterStaticReddotDot(proxy[2])
  end
  self._reddotProxyTable = {}
end

-- Original source @LobbyDrawView.lua, lines 92-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:InitAllTopBarButtons]
LobbyDrawView.InitAllTopBarButtons = function(self)
  local Config = Module.CommonBar.Config
  local minVisibleBtn
  local curDrawMaxIndx = 0
  local barIdx = 0
  Facade.UIManager:RemoveSubUIByParent(self, self._wtHbAll)
  self:ReleaseReddotProxies()
  self._mapConfigIdx2BarIdx = {}
  if Config.MobileTopDrawTabInfo and next(Config.MobileTopDrawTabInfo) then
    for index, tabInfo in ipairs(Config.MobileTopDrawTabInfo) do
      if Module.CommonBar.Field:CheckTabBtnShow(tabInfo) then
        barIdx = barIdx + 1
        self._mapConfigIdx2BarIdx[index] = barIdx
        local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.TopBarButton, self._wtHbAll, barIdx)
        local topBarButton = getfromweak(weakUIIns)
        if topBarButton then
          if tabInfo.iconID then
            topBarButton:SetBtnIcon(tabInfo.iconID)
          end
          if tabInfo.btnTitle then
            topBarButton:SetBtnTitle(tabInfo.btnTitle)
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
          topBarButton:SetLastBtnShow(false)
          curDrawMaxIndx = curDrawMaxIndx + 1
          if topBarButton:IsVisible() and minVisibleBtn == nil then
            minVisibleBtn = topBarButton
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
              local newProxy = Module.ReddotTrie:RegisterStaticReddotDotWithConfig(topBarButton:BP_GetReddotPanel(), reddotDataConfigWithStyleList)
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
      end
    end
    if minVisibleBtn and minVisibleBtn.SetLastBtnShow then
      minVisibleBtn:SetLastBtnShow(true)
    end
  end
  self:OnDrawBtnLengthChanged(curDrawMaxIndx)
end

-- Original source @LobbyDrawView.lua, lines 206-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:OnDrawBtnLengthChanged]
LobbyDrawView.OnDrawBtnLengthChanged = function(self, curDrawMaxIndx)
  if self._bNeedDraw and self._bDrawOpen then
    self._bNeedDraw = 8 <= curDrawMaxIndx
  end
  if self._bNeedDraw then
    self._wtBtnSwitcher:SetVisibility(ESlateVisibility.Visible)
    if self._bDrawOpen then
      self._wtImgArrow1:SetRenderTransformAngle(0)
      self._wtImgArrow2:SetRenderTransformAngle(0)
    else
      self._wtImgArrow1:SetRenderTransformAngle(180)
      self._wtImgArrow2:SetRenderTransformAngle(180)
    end
  else
    self._wtBtnSwitcher:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.curDrawMaxIndx = curDrawMaxIndx
  self:_UpdateDrawAnimInited()
end

-- Original source @LobbyDrawView.lua, lines 234-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:_UpdateDrawAnimInited]
LobbyDrawView.UpdateDrawAnimInited = function(self)
  local Config = Module.CommonBar.Config
  local needOperaLength = self.curDrawMaxIndx - self.drawCloseLength
  if not self._bDrawOpen and 0 < needOperaLength then
    local barIdxClac = 0
    for index, tabInfo in ipairs(Config.MobileTopDrawTabInfo) do
      if Module.CommonBar.Field:CheckTabBtnShow(tabInfo) then
        barIdxClac = barIdxClac + 1
        local barIdx = self._mapConfigIdx2BarIdx[index] or barIdxClac
        local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.TopBarButton, barIdx)
        local topBarButton = getfromweak(weakUIIns)
        if topBarButton then
          local bNeedCollapsed = needOperaLength >= barIdx
          topBarButton:SetTweenProcess(0, bNeedCollapsed)
          if bNeedCollapsed then
            topBarButton:SetVisibility(ESlateVisibility.Collapsed)
          else
            topBarButton:SetVisibility(ESlateVisibility.Visible)
          end
        end
        if not IsBuildRegionCN() and topBarButton.SetLengthType then
          topBarButton:SetLengthType(Config.ETopBarButtonLengthType.Short)
        end
      end
    end
  else
    local barIdxClac = 0
    for index, tabInfo in ipairs(Config.MobileTopDrawTabInfo) do
      if Module.CommonBar.Field:CheckTabBtnShow(tabInfo) then
        barIdxClac = barIdxClac + 1
        local barIdx = self._mapConfigIdx2BarIdx[index] or barIdxClac
        local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.TopBarButton, barIdx)
        local topBarButton = getfromweak(weakUIIns)
        if topBarButton then
          local bNeedCollapsed = needOperaLength >= barIdx
          topBarButton:SetTweenProcess(1, bNeedCollapsed)
          topBarButton:SetVisibility(ESlateVisibility.Visible)
        end
        if not IsBuildRegionCN() and topBarButton and topBarButton.SetLengthType then
          topBarButton:SetLengthType(Config.ETopBarButtonLengthType.Long)
        end
      end
    end
  end
end

-- Original source @LobbyDrawView.lua, lines 287-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:OnHandleClicked]
LobbyDrawView.OnHandleClicked = function(self)
  if self._bNeedDraw then
    if self._bDrawOpen then
      self:CloseDrawProcess()
    else
      self:OpenDrawProcess()
    end
    self._bDrawOpen = not self._bDrawOpen
    Module.CommonBar.Config.evtOnLobbyBarDrawChanged:Invoke(self._bDrawOpen)
  end
end

-- Original source @LobbyDrawView.lua, lines 303-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:OpenDrawProcess]
LobbyDrawView.OpenDrawProcess = function(self)
  if self._bNeedDraw then
    self._wtBtnSwitcher:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    self._wtBtnSwitcher:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self._curOpenTweener then
    self._curOpenTweener:cancel()
    self._curOpenTweener = nil
  end
  local needOperaLength = self.curDrawMaxIndx
  local deltaOperaTime = 0.05
  if IsBuildRegionCN() then
    needOperaLength = self.curDrawMaxIndx - self.drawCloseLength
    deltaOperaTime = 0.1
  end
  if 0 < needOperaLength then
    local totalTime = needOperaLength * deltaOperaTime
    self._openOperaIdx = nil
    self._curOpenTweener = Facade.TweenManager:CreateTweener(totalTime, {curVisibleDelta = needOperaLength}, {curVisibleDelta = 0}, "linear")
    self._curOpenTweener:OnUpdate(self, self._UpdateOpenDrawBtns)
  end
end

-- Original source @LobbyDrawView.lua, lines 332-385.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:_UpdateOpenDrawBtns]
LobbyDrawView.UpdateOpenDrawBtns = function(self, tween)
  local curOperaDelta = tween.subject.curVisibleDelta
  local needOperaLength = self.curDrawMaxIndx - self.drawCloseLength
  local curOperaIdx = math.ceil(curOperaDelta)
  if 0 <= curOperaDelta then
    local bNeedCollapsed = curOperaDelta <= needOperaLength
    if 0 < curOperaIdx then
      local x, y = math.modf(curOperaDelta)
      local yFinal = setdefault(y, 0)
      if curOperaIdx > x + 1 then
        yFinal = 1
      else
        yFinal = 1 - y
      end
      local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.TopBarButton, curOperaIdx)
      local topBarButton = getfromweak(weakUIIns)
      if topBarButton then
        topBarButton:SetTweenProcess(yFinal, bNeedCollapsed)
        logwarning("LobbyDrawView:_UpdateOpenDrawBtns(tween) SetTweenProcess", yFinal)
        if bNeedCollapsed then
          if yFinal == 1 then
            topBarButton:SetVisibility(ESlateVisibility.Visible)
          else
            topBarButton:SetVisibility(ESlateVisibility.HitTestInvisible)
          end
        else
          topBarButton:SetVisibility(ESlateVisibility.Visible)
        end
      end
    end
  end
  if self._openOperaIdx ~= curOperaIdx then
    if self._openOperaIdx ~= nil then
      local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.TopBarButton, self._openOperaIdx)
      local topBarButtonPre = getfromweak(weakUIIns)
      if topBarButtonPre then
        local bNeedCollapsed = needOperaLength > self._openOperaIdx
        topBarButtonPre:SetTweenProcess(1, bNeedCollapsed)
        logwarning("LobbyDrawView:_UpdateOpenDrawBtns(tween) 上一个 已结束 SetTweenProcess", self._openOperaIdx)
        topBarButtonPre:SetVisibility(ESlateVisibility.Visible)
      end
    end
    self._openOperaIdx = curOperaIdx
  end
  if curOperaDelta == 0 then
    logwarning("LobbyDrawView:_UpdateOpenDrawBtns(tween) 全部结束 needOperaLength", needOperaLength)
    self:OnDrawBtnLengthChanged(self.curDrawMaxIndx)
  end
end

-- Original source @LobbyDrawView.lua, lines 387-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:CloseDrawProcess]
LobbyDrawView.CloseDrawProcess = function(self)
  if self._bNeedDraw then
    self._wtBtnSwitcher:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    self._wtBtnSwitcher:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self._curCloseTweener then
    self._curCloseTweener:cancel()
    self._curCloseTweener = nil
  end
  local needOperaLength = self.curDrawMaxIndx
  local deltaOperaTime = 0.05
  if IsBuildRegionCN() then
    needOperaLength = self.curDrawMaxIndx - self.drawCloseLength
    deltaOperaTime = 0.1
  end
  if 0 < needOperaLength then
    local totalTime = needOperaLength * deltaOperaTime
    self._closeOperaIdx = nil
    self._curCloseTweener = Facade.TweenManager:CreateTweener(totalTime, {curVisibleDelta = 1}, {
      curVisibleDelta = needOperaLength + 1
    }, "linear")
    self._curCloseTweener:OnUpdate(self, self._UpdateCloseDrawBtns)
  end
end

-- Original source @LobbyDrawView.lua, lines 416-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:_UpdateCloseDrawBtns]
LobbyDrawView.UpdateCloseDrawBtns = function(self, tween)
  local curOperaDelta = tween.subject.curVisibleDelta
  local needOperaLength = self.curDrawMaxIndx - self.drawCloseLength
  local curOperaIdx = math.floor(curOperaDelta)
  if 1 <= curOperaDelta then
    local bNeedCollapsed = curOperaDelta <= needOperaLength + 1
    if 0 < curOperaIdx then
      local x, y = math.modf(curOperaDelta)
      local yFinal = setdefault(y, 0)
      if curOperaIdx < x then
        yFinal = 0
      else
        yFinal = 1 - y
      end
      local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.TopBarButton, curOperaIdx)
      local topBarButton = getfromweak(weakUIIns)
      if topBarButton then
        topBarButton:SetTweenProcess(yFinal, bNeedCollapsed)
        logwarning("LobbyDrawView:_UpdateCloseDrawBtns(tween) SetTweenProcess", yFinal)
        if bNeedCollapsed then
          if yFinal == 0 then
            topBarButton:SetVisibility(ESlateVisibility.Collapsed)
          else
            topBarButton:SetVisibility(ESlateVisibility.HitTestInvisible)
          end
        else
          topBarButton:SetVisibility(ESlateVisibility.HitTestInvisible)
        end
      end
    end
  end
  if self._closeOperaIdx ~= curOperaIdx then
    if self._closeOperaIdx ~= nil then
      local weakUIIns = Facade.UIManager:GetSubUI(self, UIName2ID.TopBarButton, self._closeOperaIdx)
      local topBarButtonPre = getfromweak(weakUIIns)
      if topBarButtonPre then
        local bNeedCollapsed = self._closeOperaIdx < needOperaLength + 1
        topBarButtonPre:SetTweenProcess(0, bNeedCollapsed)
        logwarning("LobbyDrawView:_UpdateCloseDrawBtns(tween) 上一个 已结束 SetTweenProcess", self._closeOperaIdx)
        if bNeedCollapsed then
          topBarButtonPre:SetVisibility(ESlateVisibility.Collapsed)
        else
          topBarButtonPre:SetVisibility(ESlateVisibility.Visible)
        end
      end
    end
    self._closeOperaIdx = curOperaIdx
  end
  local finishIndx = self.curDrawMaxIndx + 1
  if IsBuildRegionCN() then
    finishIndx = needOperaLength + 1
  end
  if curOperaDelta == finishIndx then
    logwarning("LobbyDrawView:_UpdateOpenDrawBtns(tween) 全部结束 needOperaLength", needOperaLength)
    self:OnDrawBtnLengthChanged(self.curDrawMaxIndx)
  end
end

-- Original source @LobbyDrawView.lua, lines 479-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:_OnStartMatching]
LobbyDrawView.OnStartMatching = function(self)
  if self._bNeedDraw and self._bDrawOpen then
    self:CloseDrawProcess()
    self._bDrawOpen = not self._bDrawOpen
    Module.CommonBar.Config.evtOnLobbyBarDrawChanged:Invoke(self._bDrawOpen)
  end
end

-- Original source @LobbyDrawView.lua, lines 490-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:_OnEndMatching]
LobbyDrawView.OnEndMatching = function(self)
  if not self._bNeedDraw or not self._bDrawOpen then
  end
end

-- Original source @LobbyDrawView.lua, lines 501-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:_RefreshMailAndFriendRedDot]
LobbyDrawView.RefreshMailAndFriendRedDot = function(self)
  local totalNewMail = Server.MailServer:GetNewMailTotalNum()
  local applyNewFriend = Module.Friend:GetNewFriendApplyNum()
  if self._wtFriendReddot then
    self:_SetLabelRedDot(applyNewFriend, self._wtFriendReddot, false)
  end
  if self._wtMallReddot then
    self:_SetLabelRedDot(totalNewMail, self._wtMallReddot, false)
  end
end

-- Original source @LobbyDrawView.lua, lines 512-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:_SetLabelRedDot]
LobbyDrawView.SetLabelRedDot = function(self, num, dotWidget, showNum)
  showNum = setdefault(showNum, true)
  dotWidget:Visible()
  if not showNum then
    if num <= 0 then
      dotWidget:Hidden()
      return
    end
    dotWidget:BpSetReddotType(1)
    return
  else
    dotWidget:BpSetReddotType(3)
  end
  if num <= 0 then
    dotWidget:Hidden()
  elseif 99 <= num then
    local numTxt = dotWidget:Wnd("wReddotText", UITextBlock)
    numTxt:SetText("99")
  else
    local numTxt = dotWidget:Wnd("wReddotText", UITextBlock)
    numTxt:SetText(num)
  end
end

-- Original source @LobbyDrawView.lua, lines 537-540.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.LobbyDrawView][string:OnAnimFinished]
LobbyDrawView.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Common_LobbyDraw_drawOpen or anim == self.WBP_Common_LobbyDraw_drawClose then
  end
end

return LobbyDrawView
