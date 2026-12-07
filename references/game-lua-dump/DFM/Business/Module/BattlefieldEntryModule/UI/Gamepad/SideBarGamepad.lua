-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad
-- Debug sources: @SideBarGamepad.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SideBarGamepad = {}

-- Original source @SideBarGamepad.lua, lines 15-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:Ctor]
SideBarGamepad.Ctor = function(self)
  self._wtSideBarRootBox = self:Wnd("wt_SideBarPanel", UIWidgetBase)
  self.MainTabInputSummaryV2 = {}
  self._wtCollect = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_1", SideBarInputSummaryItemV2HD)
  self._wtMarket = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_2", SideBarInputSummaryItemV2HD)
  self._wtStore = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_3", SideBarInputSummaryItemV2HD)
  self._wtBasspass = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_4", SideBarInputSummaryItemV2HD)
  self._wtActivity = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_5", SideBarInputSummaryItemV2HD)
  self._wtRankingList = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_6", SideBarInputSummaryItemV2HD)
  self._wtRecruit = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_7", SideBarInputSummaryItemV2HD)
  self._wtRoom = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_8", SideBarInputSummaryItemV2HD)
  self._wtRoom:Collapsed()
  self._wtLiveRadio = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_9", SideBarInputSummaryItemV2HD)
  self._wtLiveRadio:Collapsed()
  self._wtEsports = self:Wnd("WBP_SideBarHDSlotPanelV2_Btn_10", SideBarInputSummaryItemV2HD)
  self._wtEsports:Collapsed()
  self:_ResetBtnList()
  self._mapActionName2LockData = {}
  self._mapActionName2DisplayData = {}
  self._num = 0
end

-- Original source @SideBarGamepad.lua, lines 51-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:OnClose]
SideBarGamepad.OnClose = function(self)
  self:ReleaseLockDatas()
  self:ReleaseDisplayDatas()
  self:_UnRegisterNavigation()
  for index, value in ipairs(self._btnList) do
    value:RemoveEvent("OnAddedToFocusPathEvent")
    value:RemoveEvent("OnRemovedFromFocusPathEvent")
  end
  self._num = 0
end

-- Original source @SideBarGamepad.lua, lines 67-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:_ResetBtnList]
SideBarGamepad.ResetBtnList = function(self)
  self._btnList = {
    self._wtCollect,
    self._wtMarket,
    self._wtStore,
    self._wtBasspass,
    self._wtActivity,
    self._wtRankingList
  }
  if not Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    table.insert(self._btnList, self._wtRecruit)
  end
end

-- Original source @SideBarGamepad.lua, lines 81-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:SetSideBar]
SideBarGamepad.SetSideBar = function(self, MainTabInputSummaryV2)
  self:ReleaseLockDatas()
  self:ReleaseDisplayDatas()
  self:_ResetBtnList()
  if MainTabInputSummaryV2 and 0 < #MainTabInputSummaryV2 then
    self._MainTabInputSummaries = MainTabInputSummaryV2
    for _, s in ipairs(self._MainTabInputSummaries) do
      self:_AddSideBarItem(s.actionName, s.func, s.caller, s.iconID, s.reddot, s.lockData, s.displayData)
    end
  end
end

-- Original source @SideBarGamepad.lua, lines 96-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:_AddSideBarItem]
SideBarGamepad.AddSideBarItem = function(self, actionName, func, caller, iconID, reddot, lockData, displayData)
  local eventProxy
  if func then
    if caller then
      eventProxy = SafeCallBack(func, caller)
    else
      eventProxy = func
    end
  end
  local summaryItem
  if actionName == "OpenCollection" then
    summaryItem = self._wtCollect
  end
  if actionName == "OpenMarket" then
    summaryItem = self._wtMarket
  end
  if actionName == "OpenStore" then
    summaryItem = self._wtStore
  end
  if actionName == "OpenBattlePass" then
    summaryItem = self._wtBasspass
  end
  if actionName == "OpenActivity" then
    summaryItem = self._wtActivity
  end
  if actionName == "MainMenu_OpenRankingList" then
    summaryItem = self._wtRankingList
  end
  if actionName == "MainMenu_OpenRecruit" then
    summaryItem = self._wtRecruit
  end
  if actionName == "OpenRoomSelectPanel" then
    summaryItem = self._wtRoom
    self._wtRoom:SelfHitTestInvisible()
    table.insert(self._btnList, self._wtRoom)
  end
  if actionName == "LiveRadio" then
    summaryItem = self._wtLiveRadio
    self._wtLiveRadio:SelfHitTestInvisible()
    table.insert(self._btnList, self._wtLiveRadio)
  end
  if actionName == "OpenEsports" then
    summaryItem = self._wtEsports
    self._wtEsports:SelfHitTestInvisible()
    table.insert(self._btnList, self._wtEsports)
  end
  if not summaryItem then
    return
  end
  local uiLockDataIns
  if lockData then
    uiLockDataIns = self._mapActionName2LockData[actionName]
    if not uiLockDataIns then
      uiLockDataIns = UILockData:NewIns(summaryItem, lockData.firstLockID, lockData.secondLockID, lockData.uiNavID, lockData.fFailedCallback, lockData.failedCallbackCaller, lockData.fCustomLockChecker, lockData.customLockCheckerCaller)
      self._mapActionName2LockData[actionName] = uiLockDataIns
    end
  else
    uiLockDataIns = self._mapActionName2LockData[actionName]
    if uiLockDataIns then
      uiLockDataIns:Release()
      self._mapActionName2LockData[actionName] = nil
    end
  end
  local uiDisplayDataIns
  if displayData then
    uiDisplayDataIns = self._mapActionName2DisplayData[actionName]
    if not uiDisplayDataIns then
      uiDisplayDataIns = UIDisplayData:NewIns(summaryItem, displayData.fcontrolFunc, displayData.controlFuncCaller, displayData.updateEvt)
      self._mapActionName2DisplayData[actionName] = uiDisplayDataIns
    end
  else
    uiDisplayDataIns = self._mapActionName2DisplayData[actionName]
    if uiDisplayDataIns then
      uiDisplayDataIns:Release()
      self._mapActionName2DisplayData[actionName] = nil
    end
  end
  summaryItem:SetData(actionName, eventProxy, iconID, reddot, uiLockDataIns, uiDisplayDataIns)
  local fCallbackIns = CreateCallBack(self._CollapsedSideBar, self)
  summaryItem:BindClickedCallBack(fCallbackIns)
  self._num = 0
end

-- Original source @SideBarGamepad.lua, lines 205-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:ReleaseLockDatas]
SideBarGamepad.ReleaseLockDatas = function(self)
  for actionName, lockDataIns in pairs(self._mapActionName2LockData) do
    lockDataIns:Release()
  end
  self._mapActionName2LockData = {}
end

-- Original source @SideBarGamepad.lua, lines 212-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:ReleaseDisplayDatas]
SideBarGamepad.ReleaseDisplayDatas = function(self)
  for actionName, displayDataIns in pairs(self._mapActionName2DisplayData) do
    displayDataIns:Release()
  end
  self._mapActionName2DisplayData = {}
end

-- Original source @SideBarGamepad.lua, lines 219-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:OnHideBegin]
SideBarGamepad.OnHideBegin = function(self)
  self:_CollapsedSideBar()
end

-- Original source @SideBarGamepad.lua, lines 223-303.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:SetNavGroup]
SideBarGamepad.SetNavGroup = function(self, navMgr)
  local OnAddedToFocusPathEvent = CreateCallBack(function(self, item)
    if WidgetUtil.IsGamepad() then
      local lastNum = self._num
      self._num = self._num + 1
      if lastNum <= 0 and self._num > 0 then
        self:_ExpandSideBar()
      end
    end
  end, self)
  local OnRemovedFromFocusPathEvent = CreateCallBack(function(self, item)
    if WidgetUtil.IsGamepad() then
      self._num = self._num - 1
      if self._num <= 0 then
        if self.timeHandel then
          Timer.CancelDelay(self.timeHandel)
          self.timeHandel = nil
        end
        self.timeHandel = Timer.DelayCall(0.5, function()
          if self._num <= 0 then
            self:_CollapsedSideBar()
          end
        end)
      end
    end
  end, self)
  table.sort(self._btnList, function(a, b)
    local parent = a:GetParent()
    return parent:GetChildIndex(a) < parent:GetChildIndex(b)
  end)
  for index, value in ipairs(self._btnList) do
    local config = {
      id = "SideBarGamepad" .. index,
      rootWidget = value,
      members = {value}
    }
    if index == 1 then
      config.customBoundaryGroupRuleCaller = navMgr
      config.customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
        {
          dir = EUINavigation.Up,
          id = "SideBarGamepad" .. #self._btnList
        }
      })
    end
    if index == #self._btnList then
      config.customBoundaryGroupRuleCaller = navMgr
      config.customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
        {
          dir = EUINavigation.Down,
          id = "SideBarGamepad1"
        }
      })
    end
    navMgr:CreateGroup(config)
    value:RemoveEvent("OnAddedToFocusPathEvent")
    value:RemoveEvent("OnRemovedFromFocusPathEvent")
    value:Event("OnAddedToFocusPathEvent", OnAddedToFocusPathEvent, self)
    value:Event("OnRemovedFromFocusPathEvent", OnRemovedFromFocusPathEvent, self)
  end
end

-- Original source @SideBarGamepad.lua, lines 305-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:_UnRegisterNavigation]
SideBarGamepad.UnRegisterNavigation = function(self)
end

-- Original source @SideBarGamepad.lua, lines 309-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:_ExpandSideBar]
SideBarGamepad.ExpandSideBar = function(self)
  local popController = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  if popController then
    local popUI = popController:TryGetLastPopUI()
    if popUI ~= nil then
      return
    end
  end
  Module.BattlefieldEntry.Config.evtOnSideBarExpand:Invoke()
end

-- Original source @SideBarGamepad.lua, lines 321-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.Gamepad.SideBarGamepad][string:_CollapsedSideBar]
SideBarGamepad.CollapsedSideBar = function(self)
  self:_UnRegisterNavigation()
  Module.BattlefieldEntry.Config.evtOnSideBarCollapsed:Invoke()
  if self.timeHandel then
    Timer.CancelDelay(self.timeHandel)
    self.timeHandel = nil
  end
end

return SideBarGamepad
