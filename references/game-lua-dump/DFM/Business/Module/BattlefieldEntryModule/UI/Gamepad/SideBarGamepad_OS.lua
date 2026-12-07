-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS
-- Debug sources: @SideBarGamepad_OS.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SideBarGamepad_OS = {}

-- Original source @SideBarGamepad_OS.lua, lines 24-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_GetSwitchModeNavWidget].<upvalue:_GetFrontChatPanelPC>
SideBarGamepad_OS.GetSwitchModeNavWidget = function()
  if not (Facade and Facade.UIManager) or not Facade.UIManager.GetLayerControllerByType then
    return nil
  end
  local controller = Facade.UIManager:GetLayerControllerByType(EUILayer.Top)
  if not controller then
    return nil
  end
  if controller.TryGetUIInsByNavID then
    return controller:TryGetUIInsByNavID(UIName2ID.FrontChatMainPanel_PC, true)
  end
  if not controller.GetLayerList then
    return nil
  end
  local targetUIList = controller:GetLayerList(EUILayer.Top)
  if not targetUIList then
    return nil
  end
  for _, uiIns in pairs(targetUIList) do
    if not hasdestroy(uiIns) and uiIns.UINavID == UIName2ID.FrontChatMainPanel_PC then
      return uiIns
    end
  end
  return nil
end

-- Original source @SideBarGamepad_OS.lua, lines 83-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:ResolveLobbyRowNeighborGroup]
SideBarGamepad_OS.ResolveLobbyRowNeighborGroup = function(navMgr, selfGroupId, navDirection)
  if not navMgr or not navMgr.Get then
    return nil
  end
  if navDirection ~= EUINavigation.Left and navDirection ~= EUINavigation.Right then
    return nil
  end
  local selfIdx
  for i, id in ipairs(LOBBY_ROW_GROUP_IDS) do
    if id == selfGroupId then
      selfIdx = i
      break
    end
  end
  if not selfIdx then
    return nil
  end
  local step = navDirection == EUINavigation.Right and 1 or -1
  local i = selfIdx + step
  while 1 <= i and i <= #LOBBY_ROW_GROUP_IDS do
    local neighbor = navMgr:Get(LOBBY_ROW_GROUP_IDS[i])
    if neighbor then
      return neighbor
    end
    i = i + step
  end
  if navDirection == EUINavigation.Left then
    return navMgr:Get(LEFT_COLUMN_ID)
  end
  return nil
end

-- Original source @SideBarGamepad_OS.lua, lines 119-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:Ctor]
SideBarGamepad_OS.Ctor = function(self)
  if IsBuildRegionCN() then
    self:Collapsed()
    self._bDisabledByRegion = true
    return
  end
  SideBarGamepad.Ctor(self)
  self._bSideBarExpanded = false
  self._bSwitchModeInNavGroup = false
  self._lobbyReturnFocusBound = {}
end

-- Original source @SideBarGamepad_OS.lua, lines 131-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:OnClose]
SideBarGamepad_OS.OnClose = function(self)
  if self._entryFocusHandle then
    Timer.CancelDelay(self._entryFocusHandle)
    self._entryFocusHandle = nil
  end
  self:_CancelSwitchModeNavRefresh()
  SideBarGamepad.OnClose(self)
end

-- Original source @SideBarGamepad_OS.lua, lines 141-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:OnShowBegin]
SideBarGamepad_OS.OnShowBegin = function(self)
  if WidgetUtil.IsGamepad() then
    self:_EnsureSideBarExpanded()
  else
    SideBarGamepad.OnShowBegin(self)
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 150-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_CollapsedSideBar]
SideBarGamepad_OS.CollapsedSideBar = function(self)
  if WidgetUtil.IsGamepad() then
    if self.timeHandel then
      Timer.CancelDelay(self.timeHandel)
      self.timeHandel = nil
    end
    return
  end
  self._bSideBarExpanded = false
  SideBarGamepad._CollapsedSideBar(self)
end

-- Original source @SideBarGamepad_OS.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_GetFirstVisibleSideBarSummaryItem].<upvalue:_IsSideBarBtnVisible>
SideBarGamepad_OS.GetFirstVisibleSideBarSummaryItem = function(btn)
  return btn and not hasdestroy(btn) and btn.IsVisible and btn:IsVisible()
end

-- Original source @SideBarGamepad_OS.lua, lines 167-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_GetSideBarNavMember]
SideBarGamepad_OS.GetSideBarNavMember = function(self, summaryItem)
  if not _IsSideBarBtnVisible(summaryItem) then
    return nil
  end
  if summaryItem._wtBtn and not hasdestroy(summaryItem._wtBtn) then
    return summaryItem._wtBtn
  end
  return summaryItem
end

-- Original source @SideBarGamepad_OS.lua, lines 177-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_IsSideBarItemFocused]
SideBarGamepad_OS.IsSideBarItemFocused = function(self, summaryItem)
  local navMember = self:_GetSideBarNavMember(summaryItem)
  if navMember and UGPUINavigationUtils.IsWidgetInFocusPath(0, navMember) then
    return true
  end
  if summaryItem.HasFocusedDescendants and summaryItem:HasFocusedDescendants() then
    return true
  end
  return false
end

-- Original source @SideBarGamepad_OS.lua, lines 188-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_FocusFirstSideBarItemIfNeeded].<upvalue:_AnySideBarBtnHasFocus>
SideBarGamepad_OS.FocusFirstSideBarItemIfNeeded = function(self)
  for _, btn in ipairs(self._btnList) do
    if self:_IsSideBarItemFocused(btn) then
      return true
    end
  end
  return false
end

-- Original source @SideBarGamepad_OS.lua, lines 197-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_GetFirstVisibleSideBarSummaryItem]
SideBarGamepad_OS.GetFirstVisibleSideBarSummaryItem__L197_204 = function(self)
  for _, btn in ipairs(self._btnList) do
    if _IsSideBarBtnVisible(btn) then
      return btn
    end
  end
  return nil
end

-- Original source @SideBarGamepad_OS.lua, lines 206-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_GetLastVisibleSideBarSummaryItem]
SideBarGamepad_OS.GetLastVisibleSideBarSummaryItem = function(self)
  for i = #self._btnList, 1, -1 do
    local btn = self._btnList[i]
    if _IsSideBarBtnVisible(btn) then
      return btn
    end
  end
  return nil
end

-- Original source @SideBarGamepad_OS.lua, lines 216-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_GetFirstVisibleSideBarNavMember]
SideBarGamepad_OS.GetFirstVisibleSideBarNavMember = function(self)
  local item = self:_GetFirstVisibleSideBarSummaryItem()
  return item and self:_GetSideBarNavMember(item) or nil
end

-- Original source @SideBarGamepad_OS.lua, lines 221-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_GetLastVisibleSideBarNavMember]
SideBarGamepad_OS.GetLastVisibleSideBarNavMember = function(self)
  local item = self:_GetLastVisibleSideBarSummaryItem()
  return item and self:_GetSideBarNavMember(item) or nil
end

-- Original source @SideBarGamepad_OS.lua, lines 226-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_GetSwitchModeNavWidget]
SideBarGamepad_OS.GetSwitchModeNavWidget__L226_237 = function(self)
  if self._switchModeNavWidget and not hasdestroy(self._switchModeNavWidget) then
    return self._switchModeNavWidget
  end
  local chatPanel = _GetFrontChatPanelPC()
  if chatPanel and chatPanel._wtSwitchMode_OS and chatPanel._wtSwitchMode_OS.GetGamepadNavWidget then
    self._switchModeNavWidget = chatPanel._wtSwitchMode_OS:GetGamepadNavWidget()
  else
    self._switchModeNavWidget = nil
  end
  return self._switchModeNavWidget
end

-- Original source @SideBarGamepad_OS.lua, lines 239-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_CancelSwitchModeNavRefresh]
SideBarGamepad_OS.CancelSwitchModeNavRefresh = function(self)
  if self._switchModeNavRefreshHandle then
    Timer.CancelDelay(self._switchModeNavRefreshHandle)
    self._switchModeNavRefreshHandle = nil
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 247-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:TryRefreshSwitchModeNav]
SideBarGamepad_OS.TryRefreshSwitchModeNav = function(self)
  if not (not self._bDisabledByRegion and WidgetUtil.IsGamepad()) or not self._navMgr then
    return false
  end
  if not self.IsVisible or not self:IsVisible() then
    return false
  end
  if self._bSwitchModeInNavGroup then
    return false
  end
  self._switchModeNavWidget = nil
  local switchNav = self:_GetSwitchModeNavWidget()
  if not switchNav then
    return false
  end
  self:SetNavGroup(self._navMgr)
  if self._navMgr.BuildGroupTree then
    self._navMgr:BuildGroupTree()
  end
  return self._bSwitchModeInNavGroup == true
end

-- Original source @SideBarGamepad_OS.lua, lines 269-292.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_ScheduleSwitchModeNavRefresh]
SideBarGamepad_OS.ScheduleSwitchModeNavRefresh = function(self)
  if self._switchModeNavRefreshHandle or self._bSwitchModeInNavGroup then
    return
  end
  self._switchModeNavRefreshHandle = Timer.DelayCall(0, function()
    self._switchModeNavRefreshHandle = nil
    if not self:TryRefreshSwitchModeNav() and WidgetUtil.IsGamepad() then
      self._switchModeNavRefreshHandle = Timer.DelayCall(0.15, function()
        self._switchModeNavRefreshHandle = nil
        self:TryRefreshSwitchModeNav()
      end, self)
    end
  end, self)
end

-- Original source @SideBarGamepad_OS.lua, lines 295-307.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:TryRefreshActiveSwitchModeNav]
SideBarGamepad_OS.TryRefreshActiveSwitchModeNav = function()
  if not Module.CommonBar or not Module.CommonBar.Field then
    return
  end
  local topBar = Module.CommonBar.Field:GetTopBar()
  if not topBar or hasdestroy(topBar) or not topBar._wtSideBar then
    return
  end
  local sideBar = topBar._wtSideBar
  if sideBar.TryRefreshSwitchModeNav then
    sideBar:TryRefreshSwitchModeNav()
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 309-312.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_SideBarCustomBoundaryRule].<upvalue:_IsNavWidgetFocused>
SideBarGamepad_OS.SideBarCustomBoundaryRule = function(widget)
  return widget and not hasdestroy(widget) and UGPUINavigationUtils.IsWidgetInFocusPath(0, widget)
end

-- Original source @SideBarGamepad_OS.lua, lines 315-335.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_SideBarCustomBoundaryRule]
SideBarGamepad_OS.SideBarCustomBoundaryRule__L315_335 = function(self, navDirection)
  local switchNav = self:_GetSwitchModeNavWidget()
  local firstSide = self:_GetFirstVisibleSideBarNavMember()
  local lastSide = self:_GetLastVisibleSideBarNavMember()
  if navDirection == EUINavigation.Up then
    if switchNav and _IsNavWidgetFocused(switchNav) and lastSide then
      return lastSide
    end
    if firstSide and _IsNavWidgetFocused(firstSide) and switchNav then
      return switchNav
    end
  elseif navDirection == EUINavigation.Down then
    if lastSide and _IsNavWidgetFocused(lastSide) and switchNav then
      return switchNav
    end
    if switchNav and _IsNavWidgetFocused(switchNav) and firstSide then
      return firstSide
    end
  end
  return nil
end

-- Original source @SideBarGamepad_OS.lua, lines 337-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_FocusSideBarSummaryItem]
SideBarGamepad_OS.FocusSideBarSummaryItem = function(self, summaryItem, bDefer)
  if not summaryItem then
    return
  end

  local function applyFocus()
    local navMember = self:_GetSideBarNavMember(summaryItem)
    if not navMember then
      return
    end
    WidgetUtil.SetUserFocusToWidget(navMember, true)
    if self._sideBarNavGroup then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._sideBarNavGroup)
    end
  end

  if bDefer then
    if self._entryFocusHandle then
      Timer.CancelDelay(self._entryFocusHandle)
    end
    self._entryFocusHandle = Timer.DelayCall(0, function()
      self._entryFocusHandle = nil
      applyFocus()
    end, self)
  else
    applyFocus()
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 364-370.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_EnsureSideBarExpanded]
SideBarGamepad_OS.EnsureSideBarExpanded = function(self)
  if not self._bSideBarExpanded then
    self._bSideBarExpanded = true
    SideBarGamepad._ExpandSideBar(self)
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 372-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_FocusFirstSideBarItemIfNeeded]
SideBarGamepad_OS.FocusFirstSideBarItemIfNeeded__L372_380 = function(self)
  if _AnySideBarBtnHasFocus(self) then
    return
  end
  local first = self:_GetFirstVisibleSideBarSummaryItem()
  if first then
    self:_FocusSideBarSummaryItem(first, true)
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 382-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_RememberLobbyFocus]
SideBarGamepad_OS.RememberLobbyFocus = function(self, fromGroup)
  if not fromGroup then
    return
  end
  self._lastLobbyNavGroup = fromGroup
  self._lastLobbyFocusWidget = nil
  if fromGroup.GetLastFocusUWidget then
    local w = fromGroup:GetLastFocusUWidget()
    if w and not hasdestroy(w) then
      self._lastLobbyFocusWidget = w
    end
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 396-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_IsExternalEntryToSideBar]
SideBarGamepad_OS.IsExternalEntryToSideBar = function(self, fromGroup, direction)
  if direction == EUINavigation.Up or direction == EUINavigation.Down then
    return false
  end
  if fromGroup and self._sideBarNavGroup and fromGroup == self._sideBarNavGroup then
    return false
  end
  return true
end

-- Original source @SideBarGamepad_OS.lua, lines 407-418.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_SideBarEnterFocusRule]
SideBarGamepad_OS.SideBarEnterFocusRule = function(self, fromGroup, toGroup, direction)
  if not toGroup then
    return nil
  end
  if not self:_IsExternalEntryToSideBar(fromGroup, direction) then
    return nil
  end
  self:_RememberLobbyFocus(fromGroup)
  self:_EnsureSideBarExpanded()
  local firstSummary = self:_GetFirstVisibleSideBarSummaryItem()
  return firstSummary and self:_GetSideBarNavMember(firstSummary) or nil
end

-- Original source @SideBarGamepad_OS.lua, lines 420-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_ResolveLobbyReturnFocusWidget].<upvalue:_WidgetFromNavGroup>
SideBarGamepad_OS.ResolveLobbyReturnFocusWidget = function(navGroup)
  if not navGroup or not navGroup.GetLastFocusUWidget then
    return nil
  end
  local w = navGroup:GetLastFocusUWidget()
  if w and not hasdestroy(w) then
    return w
  end
  return nil
end

-- Original source @SideBarGamepad_OS.lua, lines 432-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_ResolveLobbyReturnFocusWidget]
SideBarGamepad_OS.ResolveLobbyReturnFocusWidget__L432_437 = function(self)
  if self._lastLobbyFocusWidget and not hasdestroy(self._lastLobbyFocusWidget) then
    return self._lastLobbyFocusWidget
  end
  return _WidgetFromNavGroup(self._lastLobbyNavGroup)
end

-- Original source @SideBarGamepad_OS.lua, lines 440-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_ResolveLobbyReturnNavGroup]
SideBarGamepad_OS.ResolveLobbyReturnNavGroup = function(self)
  if self._lastLobbyNavGroup and not hasdestroy(self._lastLobbyNavGroup) then
    return self._lastLobbyNavGroup
  end
  if not self._navMgr or not self._navMgr.Get then
    return nil
  end
  local rightGroup = self._navMgr:Get(RIGHT_COLUMN_ID)
  if rightGroup then
    return rightGroup
  end
  for _, groupId in ipairs(LOBBY_NAV_GROUP_IDS) do
    if groupId ~= RIGHT_COLUMN_ID then
      local g = self._navMgr:Get(groupId)
      if g and _WidgetFromNavGroup(g) then
        return g
      end
    end
  end
  return self._navMgr:Get("HallPre3") or self._navMgr:Get("ActivityMainPage")
end

-- Original source @SideBarGamepad_OS.lua, lines 464-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_SideBarBoundaryGroupRule]
SideBarGamepad_OS.SideBarBoundaryGroupRule = function(self, beginGroup, baseGroup, navDirection)
  if navDirection == EUINavigation.Up or navDirection == EUINavigation.Down then
    return baseGroup
  end
  if navDirection == EUINavigation.Right then
    return self:_SideBarRightBoundaryRule(beginGroup, baseGroup, navDirection)
  end
  return nil
end

-- Original source @SideBarGamepad_OS.lua, lines 479-490.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_SideBarRightBoundaryRule]
SideBarGamepad_OS.SideBarRightBoundaryRule = function(self, beginGroup, baseGroup, navDirection)
  if navDirection ~= EUINavigation.Right or not self._navMgr then
    return nil
  end
  if beginGroup and beginGroup.GetLastFocusUWidget then
    local w = beginGroup:GetLastFocusUWidget()
    if w and not hasdestroy(w) then
      self._lastSideBarFocusWidget = w
    end
  end
  return self:_ResolveLobbyReturnNavGroup()
end

-- Original source @SideBarGamepad_OS.lua, lines 492-504.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_LobbyReturnFocusRule]
SideBarGamepad_OS.LobbyReturnFocusRule = function(self, fromGroup, toGroup, direction)
  if not toGroup then
    return nil
  end
  if fromGroup and self._sideBarNavGroup and fromGroup == self._sideBarNavGroup then
    local target = self:_ResolveLobbyReturnFocusWidget()
    if target then
      return target
    end
    return _WidgetFromNavGroup(toGroup)
  end
  return nil
end

-- Original source @SideBarGamepad_OS.lua, lines 506-519.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_BindLobbyReturnFocusRules]
SideBarGamepad_OS.BindLobbyReturnFocusRules = function(self, navMgr)
  if not navMgr or not navMgr.Get then
    return
  end
  for _, groupId in ipairs(LOBBY_NAV_GROUP_IDS) do
    if not self._lobbyReturnFocusBound[groupId] then
      local lobbyGroup = navMgr:Get(groupId)
      if lobbyGroup then
        WidgetUtil.BindNavGroupJumpFocusRule(lobbyGroup, self._LobbyReturnFocusRule, self)
        self._lobbyReturnFocusBound[groupId] = true
      end
    end
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 521-531.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_LobbyLeftToSideBarTargetRule]
SideBarGamepad_OS.LobbyLeftToSideBarTargetRule = function(self, beginGroup, baseGroup, navDirection)
  if navDirection ~= EUINavigation.Left or not self._navMgr then
    return nil
  end
  local sideGroup = self._navMgr:Get(LEFT_COLUMN_ID)
  if not sideGroup then
    return nil
  end
  self:_RememberLobbyFocus(beginGroup)
  return sideGroup
end

-- Original source @SideBarGamepad_OS.lua, lines 533-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:_BindLobbyLeftToSideBarRules]
SideBarGamepad_OS.BindLobbyLeftToSideBarRules = function(self, navMgr)
  if not navMgr or not navMgr.Get then
    return
  end
  for _, groupId in ipairs(LOBBY_NAV_GROUP_IDS) do
    local lobbyGroup = navMgr:Get(groupId)
    if lobbyGroup then
      WidgetUtil.BindGroupTargetNavRule(lobbyGroup, self._LobbyLeftToSideBarTargetRule, self)
    end
  end
end

-- Original source @SideBarGamepad_OS.lua, lines 545-681.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad_OS][string:SetNavGroup]
SideBarGamepad_OS.SetNavGroup = function(self, navMgr)
  self._bSideBarExpanded = false
  self._navMgr = navMgr

  local function _SyncSideBarFocusState(self)
    if not WidgetUtil.IsGamepad() then
      return
    end
    local focusCount = 0
    for _, btn in ipairs(self._btnList) do
      if self:_IsSideBarItemFocused(btn) then
        focusCount = focusCount + 1
      end
    end
    local lastNum = self._num
    self._num = focusCount
    if 0 < focusCount then
      if self.timeHandel then
        Timer.CancelDelay(self.timeHandel)
        self.timeHandel = nil
      end
      self:_EnsureSideBarExpanded()
      if lastNum <= 0 then
        self:_FocusFirstSideBarItemIfNeeded()
      end
    elseif 0 < lastNum and self.timeHandel then
      Timer.CancelDelay(self.timeHandel)
      self.timeHandel = nil
    end
  end

  local OnAddedToFocusPathEvent = CreateCallBack(function(self, item)
    if self._sideBarFocusSyncHandle then
      Timer.CancelDelay(self._sideBarFocusSyncHandle)
    end
    self._sideBarFocusSyncHandle = Timer.DelayCall(0, function()
      self._sideBarFocusSyncHandle = nil
      _SyncSideBarFocusState(self)
    end, self)
  end, self)
  local OnRemovedFromFocusPathEvent = CreateCallBack(function(self, item)
    if self._sideBarFocusSyncHandle then
      Timer.CancelDelay(self._sideBarFocusSyncHandle)
    end
    self._sideBarFocusSyncHandle = Timer.DelayCall(0, function()
      self._sideBarFocusSyncHandle = nil
      _SyncSideBarFocusState(self)
    end, self)
  end, self)
  for index in ipairs(self._btnList) do
    if navMgr.RemoveGroup then
      navMgr:RemoveGroup("SideBarGamepad" .. index)
    end
  end
  if navMgr.RemoveGroup then
    navMgr:RemoveGroup(LEFT_COLUMN_ID)
  end
  self._switchModeNavWidget = nil
  table.sort(self._btnList, function(a, b)
    local parent = a:GetParent()
    if not parent or not parent.GetChildIndex then
      return false
    end
    return parent:GetChildIndex(a) < parent:GetChildIndex(b)
  end)
  local visibleMembers = {}
  for _, btn in ipairs(self._btnList) do
    local navMember = self:_GetSideBarNavMember(btn)
    if navMember then
      table.insert(visibleMembers, navMember)
    end
  end
  local switchNav = self:_GetSwitchModeNavWidget()
  self._bSwitchModeInNavGroup = switchNav ~= nil
  if switchNav then
    table.insert(visibleMembers, switchNav)
  elseif WidgetUtil.IsGamepad() then
    self:_ScheduleSwitchModeNavRefresh()
  end
  self._sideBarNavGroup = nil
  if 0 < #visibleMembers then
    navMgr:CreateGroup({
      id = LEFT_COLUMN_ID,
      rootWidget = self._wtSideBarRootBox or self,
      strategy = "Grid1D",
      members = visibleMembers,
      wrapDirections = {
        EUINavigation.Up,
        EUINavigation.Down
      },
      differentParentTransStrategy = EGPUINavGroupTransSimpleStrategy.HittestOrDistance,
      customBoundaryRuleCaller = self,
      customBoundaryRule = self._SideBarCustomBoundaryRule,
      customBoundaryGroupRuleCaller = self,
      customBoundaryGroupRule = self._SideBarBoundaryGroupRule
    })
    self._sideBarNavGroup = navMgr.Get and navMgr:Get(LEFT_COLUMN_ID) or nil
    if self._sideBarNavGroup then
      WidgetUtil.BindNavGroupJumpFocusRule(self._sideBarNavGroup, self._SideBarEnterFocusRule, self)
    end
  end
  self:_BindLobbyReturnFocusRules(navMgr)
  for _, value in ipairs(self._btnList) do
    value:RemoveEvent("OnAddedToFocusPathEvent")
    value:RemoveEvent("OnRemovedFromFocusPathEvent")
    value:Event("OnAddedToFocusPathEvent", OnAddedToFocusPathEvent, self)
    value:Event("OnRemovedFromFocusPathEvent", OnRemovedFromFocusPathEvent, self)
  end
  if WidgetUtil.IsGamepad() and self.IsVisible and self:IsVisible() then
    self:_EnsureSideBarExpanded()
  end
end

return SideBarGamepad_OS
