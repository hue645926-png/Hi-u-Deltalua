-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2
-- Debug sources: @BottomBarHD2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BottomBarHD2 = {}

-- Original source @BottomBarHD2.lua, lines 15-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnHide].<upvalue:romzhang_>
BottomBarHD2.OnHide = function(...)
  loginfo("[romzhang_] ", ...)
end

-- Original source @BottomBarHD2.lua, lines 19-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:Ctor]
BottomBarHD2.Ctor = function(self)
  self._defaultNavActionRegs = {}
  self._outerNavActionRegs = {}
  self._stackActionRegs = {}
  self._tmpActionRegs = {}
  self._stackActionRegsV2 = {}
  self._replacingTmpActions = false
  self._replacingTmpActionsNavIncluded = false
  self._bEnableAutoStackUIResponse = true
  self._wtNavHB = self:Wnd("_wtNavHB", UIWidgetBase)
  self._wtStackHB = self:Wnd("_wtStackHB", UIWidgetBase)
  self._wtStackHBV2 = self:Wnd("_wtStackHBV2", UIWidgetBase)
  self._fBindBackCallbackIns = nil
  self._bPersistentBackHandler = false
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIBeforeChange, self.OnStackViewBeforeChange, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIBeforeChangePhase2, self.OnStackViewBeforeChangePhase2, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtStackUIChanged, self.OnStackViewChange, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPopUIBeforeChange, self.OnPopViewBeforeChange, self)
  self:AddLuaEvent(Facade.UIManager.Events.evtPopUIChanged, self.OnPopViewChange, self)
  self:BindLuaEvent(Module.CommonBar.Config.evtBackBtnClicked, self._OnForceBack, self)
  self:Reset()
end

-- Original source @BottomBarHD2.lua, lines 48-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:Reset]
BottomBarHD2.Reset = function(self)
  self:ClearInputSummaryList()
  self:ClearInputSummaryListV2()
  self:Show(false)
end

-- Original source @BottomBarHD2.lua, lines 54-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ClearStackSummaryList]
BottomBarHD2.ClearStackSummaryList = function(self)
  self:RemoveRegs(self._stackActionRegs)
  self:ClearTempSummaryList()
end

-- Original source @BottomBarHD2.lua, lines 59-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ClearTempSummaryList]
BottomBarHD2.ClearTempSummaryList = function(self)
  self:RemoveRegs(self._tmpActionRegs)
end

-- Original source @BottomBarHD2.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ClearNavSummaryList]
BottomBarHD2.ClearNavSummaryList = function(self)
  self:RemoveRegs(self._defaultNavActionRegs)
  self:RemoveRegs(self._outerNavActionRegs)
end

-- Original source @BottomBarHD2.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ClearOuterNavSummaryList]
BottomBarHD2.ClearOuterNavSummaryList = function(self)
  self:RemoveRegs(self._outerNavActionRegs)
end

-- Original source @BottomBarHD2.lua, lines 72-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ClearDefaultNavSummaryList]
BottomBarHD2.ClearDefaultNavSummaryList = function(self)
  self:RemoveRegs(self._defaultNavActionRegs)
end

-- Original source @BottomBarHD2.lua, lines 76-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ClearInputSummaryList]
BottomBarHD2.ClearInputSummaryList = function(self)
  self:ClearNavSummaryList()
  self:ClearStackSummaryList()
end

-- Original source @BottomBarHD2.lua, lines 83-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ClearInputSummaryListV2]
BottomBarHD2.ClearInputSummaryListV2 = function(self)
  self:RemoveRegsV2(self._stackActionRegsV2)
end

-- Original source @BottomBarHD2.lua, lines 87-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnClose]
BottomBarHD2.OnClose = function(self)
  romzhang_("BottomBarHD:OnClose")
  self:RemoveAllLuaEvent()
  self:ClearInputSummaryList()
  self:ClearInputSummaryListV2()
end

-- Original source @BottomBarHD2.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnOpen]
BottomBarHD2.OnOpen = function(self)
  romzhang_("BottomBarHD:OnOpen")
end

-- Original source @BottomBarHD2.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnHide]
BottomBarHD2.OnHide__L100_102 = function(self)
  romzhang_("BottomBarHD:OnHide")
end

-- Original source @BottomBarHD2.lua, lines 104-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:BindBackHandler]
BottomBarHD2.BindBackHandler = function(self, callback, caller, ...)
  if callback then
    self._bindBackCallValid = true
    self._fBindBackCallbackIns = SafeCallBack(callback, caller, ...)
    self._bPersistentBackHandler = false
  else
    self:ResetBackBtnHandler()
  end
end

-- Original source @BottomBarHD2.lua, lines 114-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:BindPersistentBackHandler]
BottomBarHD2.BindPersistentBackHandler = function(self, callback, caller, ...)
  if callback then
    self._bindBackCallValid = true
    self._fBindBackCallbackIns = SafeCallBack(callback, caller, ...)
    self._bPersistentBackHandler = true
  else
    self:ResetBackBtnHandler()
  end
end

-- Original source @BottomBarHD2.lua, lines 124-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ResetBackBtnHandler]
BottomBarHD2.ResetBackBtnHandler = function(self)
  self._bindBackCallValid = false
  self._fBindBackCallbackIns = nil
  self._bPersistentBackHandler = false
end

-- Original source @BottomBarHD2.lua, lines 130-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_OnForceBack]
BottomBarHD2.OnForceBack = function(self)
  self:ResetBackBtnHandler()
  self:_OnStackBack()
end

-- Original source @BottomBarHD2.lua, lines 136-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_OnStackBack]
BottomBarHD2.OnStackBack = function(self)
  if Module.CommonBar.Field:GetTopbarGameMode() == 1 then
    LogAnalysisTool.SignButtonClicked(10120010)
    logwarning("[BottomBar] mp click esc")
  elseif Module.CommonBar.Field:GetTopbarGameMode() == 2 then
    LogAnalysisTool.SignButtonClicked(10030012)
    logwarning("[BottomBar] safehouse click esc")
  end
  local defaultBackSound = DFMAudioRes.UIBack
  local curStackViewWeakIns = Facade.UIManager:GetCurrentStackUI()
  local curUIInst, curUINavID
  if curStackViewWeakIns then
    curUIInst = getfromweak(curStackViewWeakIns)
    curUINavID = curUIInst and curUIInst.UINavID or nil
  end
  if not self._fBindBackCallbackIns or not self._bindBackCallValid then
    if not hasdestroy(curUIInst) and curUIInst:VerifyClose() and curUINavID and Module.CommonBar.Config.MapUINavID2BackSound then
      local customBackSound = Module.CommonBar.Config.MapUINavID2BackSound[curUINavID]
      defaultBackSound = customBackSound or defaultBackSound
    end
    local uiIndex = Module.CommonBar:GetUIIndexInPrimaryTabGroupHD(curUIInst)
    if uiIndex and uiIndex ~= 1 and Facade.UIManager:GetStackUICount() == 1 then
      if Server.IrisSafeHouseServer.bInSafeHouse3D then
        Module.IrisSafeHouse:Enter3DSafeHouse()
      else
        CommonBarHDTabGroupLogic.BackToFirstPrimaryTab()
      end
    else
      if Facade.UIManager:GetStackBottomKeepMode() and Facade.UIManager:GetStackUICount() == 1 then
        return
      end
      if not hasdestroy(curUIInst) and curUIInst:VerifyClose() then
        Facade.UIManager:CloseUI(curUIInst)
        print("[CommonBar]  close ui/return ui to pool :", curUIInst.__cppinst, curUIInst._cname)
      end
    end
  elseif self._bindBackCallValid then
    local _fBindBackCallbackIns = self._fBindBackCallbackIns
    if not self._bPersistentBackHandler then
      self:ResetBackBtnHandler()
    end
    _fBindBackCallbackIns()
  end
  Facade.SoundManager:PlayUIAudioEvent(defaultBackSound)
end

-- Original source @BottomBarHD2.lua, lines 199-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:AddDefaultStackBackSummary]
BottomBarHD2.AddDefaultStackBackSummary = function(self, func, caller, bHide)
  for _, reg in ipairs(self._defaultNavActionRegs) do
    if reg.actionName == "Back" then
      return
    end
  end

  local function callback()
    local curUIInst = Facade.UIManager:GetCurrentStackUI()
    curUIInst = getfromweak(curUIInst)
    self:_OnStackBack()
    if func then
      func(caller)
    end
  end

  self:_AddSummary(self._defaultNavActionRegs, "Back", callback, self, nil, bHide)
end

-- Original source @BottomBarHD2.lua, lines 257-288.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_GetKeyDisplayPriority]
BottomBarHD2.GetKeyDisplayPriority = function(self, actionName)
  local keyDisplayPriority = {
    "Gamepad_FaceButton_Right",
    "Escape"
  }
  local inputMonitor = Facade.UIManager:GetInputMonitor()
  local displayInputActionBindingRow = inputMonitor:GetDisplayInputActionBindingRow(actionName)
  if displayInputActionBindingRow then
    local keyName
    if #displayInputActionBindingRow.GamepadChords > 0 then
      keyName = displayInputActionBindingRow.GamepadChords[1].Key.KeyName
    end
    if 0 < #displayInputActionBindingRow.Chords then
      keyName = displayInputActionBindingRow.Chords[1].Key.KeyName
    end
    if keyName then
      for _, value in pairs(keyDisplayPriority) do
        if keyName == value then
          return true
        end
      end
    end
  end
  return false
end

-- Original source @BottomBarHD2.lua, lines 291-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_AddSummary]
BottomBarHD2.AddSummary = function(self, regTable, actionName, func, caller, bOnlyUI, bHide, bHideIcon, params, reddot, disable, optionalStr, displayName)
  if disable then
    bOnlyUI = true
  end
  params = params or {}
  local eventProxy
  if func then
    if caller then
      eventProxy = SafeCallBack(func, caller)
    else
      eventProxy = func
    end
  end
  local summaryItem, weakUIIns, instanceId
  if not bHide then
    local targeContainer
    if regTable == self._stackActionRegs or regTable == self._tmpActionRegs then
      targeContainer = self._wtStackHB
    else
      targeContainer = self._wtNavHB
    end
    if targeContainer == self._wtStackHB then
      local keyHasPriority = self:_GetKeyDisplayPriority(actionName)
      if keyHasPriority then
        weakUIIns, instanceId = Facade.UIManager:AddSubUIAtIndex(self, UIName2ID.InputSummaryItemHD, 0, targeContainer)
      else
        weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.InputSummaryItemHD, targeContainer)
      end
    elseif params.bFront then
      weakUIIns, instanceId = Facade.UIManager:AddSubUIAtIndex(self, UIName2ID.InputSummaryItemHD, 0, targeContainer)
    else
      weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.InputSummaryItemHD, targeContainer)
    end
    summaryItem = getfromweak(weakUIIns)
    if self.BP_ArrangeSummaryItem then
      self:BP_ArrangeSummaryItem(summaryItem)
    end
    summaryItem:SetData(actionName, eventProxy, bHideIcon, false, optionalStr, reddot, disable, displayName)
  end
  local actionHandle
  if not bOnlyUI then
    actionHandle = self:AddInputActionBinding(actionName, EInputEvent.IE_Pressed, eventProxy, nil, EDisplayInputActionPriority.UI_Stack)
  end
  if summaryItem then
    summaryItem:SetLongPressBinding(actionHandle, self, actionName)
  end
  table.insert(regTable, {
    actionName = actionName,
    actionHandle = actionHandle,
    eventProxy = eventProxy,
    summaryItemInsId = instanceId,
    func = func,
    caller = caller,
    bOnlyUI = bOnlyUI,
    bHide = bHide,
    bHideIcon = bHideIcon,
    reddot = reddot,
    disable = disable
  })
  return summaryItem
end

-- Original source @BottomBarHD2.lua, lines 376-424.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_AddSummaryV2]
BottomBarHD2.AddSummaryV2 = function(self, regTable, actionName, func, caller, iconID, reddot, lockData, displayData, tipsHideKeyIcon)
  local eventProxy
  if func then
    if caller then
      eventProxy = SafeCallBack(func, caller)
    else
      eventProxy = func
    end
  end
  local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.InputSummaryItemV2HD, self._wtStackHBV2)
  local summaryItem = getfromweak(weakUIIns)
  local newLockData
  if lockData then
    newLockData = UILockData:NewIns(summaryItem, lockData.firstLockID, lockData.secondLockID, lockData.uiNavID, lockData.fFailedCallback, lockData.failedCallbackCaller, lockData.fCustomLockChecker, lockData.customLockCheckerCaller)
  end
  local newDisplayData
  if displayData then
    newDisplayData = UIDisplayData:NewIns(summaryItem, displayData.fcontrolFunc, displayData.controlFuncCaller, displayData.updateEvt)
  end
  if summaryItem and summaryItem.SetData then
    summaryItem:SetData(actionName, eventProxy, iconID, reddot, newLockData, newDisplayData, tipsHideKeyIcon)
  end
  table.insert(regTable, {summaryItemInsId = instanceId, actionName = actionName})
end

-- Original source @BottomBarHD2.lua, lines 426-452.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_SetInputSummaryList]
BottomBarHD2.SetInputSummaryList = function(self, summaryList, bNavigation)
  local regTable
  if bNavigation then
    self:ClearOuterNavSummaryList()
    regTable = self._outerNavActionRegs
  else
    self:ClearStackSummaryList()
    regTable = self._stackActionRegs
  end
  for _, s in ipairs(summaryList) do
    self:_AddSummary(regTable, s.actionName, s.func, s.caller, s.bUIOnly, s.bHide, s.bHideIcon, s.params, s.reddot, s.disable, s.optionalStr, s.displayName)
  end
end

-- Original source @BottomBarHD2.lua, lines 454-469.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_SetInputSummaryListV2]
BottomBarHD2.SetInputSummaryListV2 = function(self, summaryList)
  self:ClearInputSummaryListV2()
  for _, s in ipairs(summaryList) do
    self:_AddSummaryV2(self._stackActionRegsV2, s.actionName, s.func, s.caller, s.iconID, s.reddot, s.lockData, s.displayData, s.tipsHideKeyIcon)
  end
end

-- Original source @BottomBarHD2.lua, lines 471-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:RemoveRegs]
BottomBarHD2.RemoveRegs = function(self, regTable)
  for _, reg in ipairs(regTable) do
    if reg.actionHandle then
      self:RemoveInputActionBinding(reg.actionHandle)
    end
    if reg.summaryItemInsId then
      local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.InputSummaryItemHD, reg.summaryItemInsId)
      local uiIns = getfromweak(weakUIIns)
      if uiIns then
        uiIns:RemoveBindings()
      end
      reg.summaryItemInsId = nil
    end
  end
  table.empty(regTable)
end

-- Original source @BottomBarHD2.lua, lines 488-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:RemoveRegsV2]
BottomBarHD2.RemoveRegsV2 = function(self, regTable)
  for _, reg in ipairs(regTable) do
    local weakUIIns = Facade.UIManager:RemoveSubUI(self, UIName2ID.InputSummaryItemV2HD, reg.summaryItemInsId)
    local uiIns = getfromweak(weakUIIns)
    if uiIns then
      uiIns:RemoveBindings()
    end
    reg.summaryItemInsId = nil
  end
  table.empty(regTable)
end

-- Original source @BottomBarHD2.lua, lines 500-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_RecoverTempRemovedInputSummaryList].<upvalue:_CopyActoinRegs>
BottomBarHD2.RecoverTempRemovedInputSummaryList = function(rawRegs)
  local newRegs = {}
  for _, reg in ipairs(rawRegs) do
    table.insert(newRegs, reg)
  end
  return newRegs
end

-- Original source @BottomBarHD2.lua, lines 508-526.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:TakeBottomBarTempInputSummarySnapshot]
BottomBarHD2.TakeBottomBarTempInputSummarySnapshot = function(self)
  local newSnapshot = {}
  local cpSummaryList = {}
  if self._pendingTempInputSummaryList then
    cpSummaryList = simpleclone(self._pendingTempInputSummaryList, false)
  else
    cpSummaryList = simpleclone(self._curTempInputSummaryList, false)
  end
  newSnapshot.summaryList = cpSummaryList
  if not newSnapshot.summaryList then
    return nil
  end
  newSnapshot.bReplace = self._replacingTmpActions
  newSnapshot.bNavIncluded = self._replacingTmpActionsNavIncluded
  return Module.CommonBar.Field:AddBottomBarTempInputSummarySnapshotHD(newSnapshot)
end

-- Original source @BottomBarHD2.lua, lines 528-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:ApplyBottomBarTempInputSummarySnapshot]
BottomBarHD2.ApplyBottomBarTempInputSummarySnapshot = function(self, inHandle, bReleaseSnapshot)
  local snapshot = Module.CommonBar.Field:GetBottomBarTempInputSummarySnapshotHD(inHandle)
  if snapshot then
    self:SetTempInputSummaryList(snapshot.summaryList, snapshot.bReplace, snapshot.bNavIncluded)
    if bReleaseSnapshot then
      Module.CommonBar.Field:RemoveBottomBarTempInputSummarySnapshotHD(inHandle)
    end
  end
end

-- Original source @BottomBarHD2.lua, lines 538-541.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnStackViewBeforeChange]
BottomBarHD2.OnStackViewBeforeChange = function(self)
  romzhang_("BottomBarHD:OnStackViewBeforeChange start")
  self:ResetBackBtnHandler()
end

-- Original source @BottomBarHD2.lua, lines 543-557.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnStackViewBeforeChangePhase2]
BottomBarHD2.OnStackViewBeforeChangePhase2 = function(self)
  self._pendingTempInputSummaryList = nil
  self._bStatckUIReady = false
  self:ClearNavSummaryList()
  self:ClearStackSummaryList()
  self._curTempInputSummaryList = nil
  self._replacingTmpActions = false
  self._replacingTmpActionsNavIncluded = false
  self:ClearInputSummaryListV2()
  self.stackBehindHandle = nil
  self._bStackSnapshotTaked = false
  Module.CommonBar.Field:ClearBottomBarTempInputSummarySnapshotsHD()
end

-- Original source @BottomBarHD2.lua, lines 559-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnStackViewChange]
BottomBarHD2.OnStackViewChange = function(self, operaViewId, operaAction)
  romzhang_("BottomBarHD:OnStackViewChange finish", operaViewId, operaAction)
  local curUIInst = Facade.UIManager:GetCurrentStackUI()
  curUIInst = getfromweak(curUIInst)
  if not hasdestroy(curUIInst) then
    local hideEsc = false
    if CommonBarHDTabGroupLogic.IsShowingPrimaryStackUI() then
      hideEsc = true
      if Facade.UIManager:GetStackUICount() > 1 then
        hideEsc = false
      end
    else
      hideEsc = false
    end
    if Facade.UIManager:GetStackBottomKeepMode() and Facade.UIManager:GetStackUICount() == 1 then
      hideEsc = true
    end
    local bEnableEsc = CommonBarRegLogic.GetStackUIDefaultEscProcess(curUIInst)
    if bEnableEsc ~= false then
      self:AddDefaultStackBackSummary(nil, nil, hideEsc)
    end
    local navActionList = {}
    local navSummaryList = CommonBarRegLogic.GetStackUINavInputSummaryProcess(curUIInst)
    if navSummaryList then
      table.append(navActionList, navSummaryList)
    end
    if CommonBarHDTabGroupLogic.IsPrimaryTabUI(curUIInst) then
      local actionList = Module.CommonBar.Field:GetPrimaryTabNavActionsHD()
      if actionList then
        table.append(navActionList, actionList)
      end
    end
    local actionList = Module.CommonBar.Field:GetPersistentNavActionsHD()
    if actionList then
      table.append(navActionList, actionList)
    end
    if next(navActionList) then
      self:_SetInputSummaryList(navActionList, true)
    end
  end
  if not hasdestroy(curUIInst) then
    local bHide = CommonBarRegLogic.GetStackUIHideBarProcess(curUIInst)
    if bHide then
      self:ClearDefaultNavSummaryList()
      self:Hide(true)
    else
      self:Show(false)
      local summaryList = CommonBarRegLogic.GetStackUIInputSummaryProcess(curUIInst)
      if summaryList then
        self:_SetInputSummaryList(summaryList, false)
      end
      local summaryListV2 = CommonBarRegLogic.GetStackUIInputSummaryV2Process(curUIInst)
      if summaryListV2 then
        self:_SetInputSummaryListV2(summaryListV2)
      else
        self:ClearInputSummaryListV2()
      end
      local bSOL = false
      if rawget(Server, "ArmedForceServer") and Server.ArmedForceServer:GetCurArmedForceMode() == EArmedForceMode.SOL then
        bSOL = true
      end
      self:BP_ArrangeSummaryItemV2(bSOL)
    end
  elseif not CommonBarHDTabGroupLogic.IsChangingPrimaryTab() then
    self:Hide(true)
  end
  self._bStatckUIReady = true
  if self._pendingTempInputSummaryList then
    self:_SetTempInputSummaryList(self._pendingTempInputSummaryList, self._replacingTmpActions, self._replacingTmpActionsNavIncluded)
    self._pendingTempInputSummaryList = nil
  end
  self:UpdateBottomBg()
end

-- Original source @BottomBarHD2.lua, lines 664-675.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnPopViewBeforeChange]
BottomBarHD2.OnPopViewBeforeChange = function(self, curLastPopIdx, bModal)
  if curLastPopIdx == 0 and bModal and not self._bStackSnapshotTaked and self._bStatckUIReady and self.stackBehindHandle == nil then
    self.stackBehindHandle = self:TakeBottomBarTempInputSummarySnapshot()
    self._bStackSnapshotTaked = true
  end
end

-- Original source @BottomBarHD2.lua, lines 677-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:OnPopViewChange]
BottomBarHD2.OnPopViewChange = function(self, curLastPopIdx, bModal)
  if curLastPopIdx == 0 and self._bStackSnapshotTaked and self._bStatckUIReady and self.stackBehindHandle ~= nil then
    self:ApplyBottomBarTempInputSummarySnapshot(self.stackBehindHandle, true)
    self.stackBehindHandle = nil
    self._bStackSnapshotTaked = false
  end
end

-- Original source @BottomBarHD2.lua, lines 689-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:SetInputSummaryList]
BottomBarHD2.SetInputSummaryList__L689_692 = function(self, summaryList, bNavigation)
  self:_SetInputSummaryList(summaryList, bNavigation)
  self:UpdateBottomBg()
end

-- Original source @BottomBarHD2.lua, lines 694-704.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_TempRemoveInputSummaryList]
BottomBarHD2.TempRemoveInputSummaryList = function(self, regTable)
  for _, reg in ipairs(regTable) do
    if reg.actionHandle then
      self:RemoveInputActionBinding(reg.actionHandle)
    end
    if reg.summaryItemInsId then
      Facade.UIManager:RemoveSubUI(self, UIName2ID.InputSummaryItemHD, reg.summaryItemInsId)
      reg.summaryItemInsId = nil
    end
  end
end

-- Original source @BottomBarHD2.lua, lines 706-715.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_RecoverTempRemovedInputSummaryList]
BottomBarHD2.RecoverTempRemovedInputSummaryList__L706_715 = function(self, key)
  local copyRegs = _CopyActoinRegs(self[key])
  local newTable = {}
  self[key] = newTable
  for _, s in ipairs(copyRegs) do
    self:_AddSummary(newTable, s.actionName, s.func, s.caller, s.bOnlyUI, s.bHide, s.bHideIcon, s.optionalStr, nil, s.disable)
  end
end

-- Original source @BottomBarHD2.lua, lines 717-750.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:_SetTempInputSummaryList]
BottomBarHD2.SetTempInputSummaryList = function(self, summaryList, bReplace, bNavIncluded)
  self:RecoverInputSummaryList()
  self._curTempInputSummaryList = summaryList
  self._replacingTmpActions = bReplace
  self._replacingTmpActionsNavIncluded = bNavIncluded
  if bReplace then
    self:_TempRemoveInputSummaryList(self._stackActionRegs)
    if bNavIncluded then
      self:_TempRemoveInputSummaryList(self._defaultNavActionRegs)
      self:_TempRemoveInputSummaryList(self._outerNavActionRegs)
    end
  end
  self:ClearTempSummaryList()
  for idx, s in ipairs(summaryList) do
    local item = self:_AddSummary(self._tmpActionRegs, s.actionName, s.func, s.caller, s.bUIOnly, s.bHide, s.bHideIcon, s.optionalStr, s.reddot, s.disable, s.optionalStr, s.displayName)
    Module.Guide:AddGuideWidgetProxy(string.format("guideProxyBottomBarHDInputSummary%d", idx), item)
    Module.Guide:AddGuideWidgetProxy(string.format("guideProxyBottomBarHDInputSummary_%s", s.actionName), item)
  end
end

-- Original source @BottomBarHD2.lua, lines 752-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:SetTempInputSummaryList]
BottomBarHD2.SetTempInputSummaryList__L752_761 = function(self, summaryList, bReplace, bNavIncluded)
  if not self._bStatckUIReady then
    self._pendingTempInputSummaryList = summaryList
    self._replacingTmpActions = bReplace
    self._replacingTmpActionsNavIncluded = bNavIncluded
  else
    self:_SetTempInputSummaryList(summaryList, bReplace, bNavIncluded)
  end
  self:UpdateBottomBg()
end

-- Original source @BottomBarHD2.lua, lines 763-785.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:RecoverInputSummaryList]
BottomBarHD2.RecoverInputSummaryList = function(self)
  if self._pendingTempInputSummaryList then
    self._pendingTempInputSummaryList = nil
    self._replacingTmpActions = false
    self._replacingTmpActionsNavIncluded = false
  else
    if next(self._tmpActionRegs) then
      self:ClearTempSummaryList()
      if self._replacingTmpActions then
        self:_RecoverTempRemovedInputSummaryList("_stackActionRegs")
        if self._replacingTmpActionsNavIncluded then
          self:_RecoverTempRemovedInputSummaryList("_defaultNavActionRegs")
          self:_RecoverTempRemovedInputSummaryList("_outerNavActionRegs")
        end
      end
    end
    self._replacingTmpActions = false
    self._replacingTmpActionsNavIncluded = false
  end
  self._curTempInputSummaryList = nil
  self:UpdateBottomBg()
end

-- Original source @BottomBarHD2.lua, lines 787-793.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:SetBottomBarVisible]
BottomBarHD2.SetBottomBarVisible = function(self, bVisible)
  if bVisible then
    self:Show(false)
  else
    self:Hide(true)
  end
end

-- Original source @BottomBarHD2.lua, lines 795-799.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:NeedBottomBg]
BottomBarHD2.NeedBottomBg = function(self)
  return next(self._defaultNavActionRegs) or next(self._outerNavActionRegs) or next(self._stackActionRegs) or next(self._tmpActionRegs) or next(self._stackActionRegsV2)
end

-- Original source @BottomBarHD2.lua, lines 801-806.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:UpdateBottomBg]
BottomBarHD2.UpdateBottomBg = function(self)
  local topBar = Module.CommonBar.Field:GetTopBar()
  if topBar then
    topBar:UpdateBottomBg()
  end
end

-- Original source @BottomBarHD2.lua, lines 808-849.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:GetItemByActionName]
BottomBarHD2.GetItemByActionName = function(self, actionName)
  if not actionName then
    return nil
  end
  local regs = {
    self._defaultNavActionRegs,
    self._outerNavActionRegs,
    self._stackActionRegs,
    self._tmpActionRegs
  }
  local regsV2 = {
    self._stackActionRegsV2
  }
  local ins, weakIns
  local instanceId = -1
  for _, reg in ipairs(regs) do
    for _, regElem in ipairs(reg) do
      if regElem.actionName == actionName then
        instanceId = regElem.summaryItemInsId
        weakIns, _ = Facade.UIManager:GetSubUI(self, UIName2ID.InputSummaryItemHD, instanceId)
        ins = getfromweak(weakIns)
        if ins then
          return ins
        end
      end
    end
  end
  for _, reg in ipairs(regsV2) do
    for _, regElem in ipairs(reg) do
      if regElem.actionName == actionName then
        instanceId = regElem.summaryItemInsId
        weakIns, _ = Facade.UIManager:GetSubUI(self, UIName2ID.InputSummaryItemV2HD, instanceId)
        ins = getfromweak(weakIns)
        if ins then
          return ins
        end
      end
    end
  end
  return nil
end

-- Original source @BottomBarHD2.lua, lines 852-858.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.BottomBarHD.BottomBarHD2][string:SetInputSummaryListV2]
BottomBarHD2.SetInputSummaryListV2__L852_858 = function(self, summaryListV2)
  if summaryListV2 then
    self:_SetInputSummaryListV2(summaryListV2)
  else
    self:ClearInputSummaryListV2()
  end
end

return BottomBarHD2
