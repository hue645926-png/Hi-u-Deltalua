-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @PlayerReturnModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnModule = {}

-- Original source @PlayerReturnModule.lua, lines 22-34.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:Ctor]
PlayerReturnModule.PlayerReturnModule_Ctor = function(self)
  self.EVENT_DURATION_DAYS = 14
  self.SECONDS_IN_DAY = 86400
  self.EVENT_REFRESH_TIME_IN_DAY_LOCAL = 14400
  if IsBuildRegionCN() then
    self.EVENT_REFRESH_TIME_IN_DAY = (self.EVENT_REFRESH_TIME_IN_DAY_LOCAL - 28800) % self.SECONDS_IN_DAY
  else
    self.EVENT_REFRESH_TIME_IN_DAY = self.EVENT_REFRESH_TIME_IN_DAY_LOCAL
  end
end

-- Original source @PlayerReturnModule.lua, lines 36-52.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_OnHallMainPanelShowBegin]
PlayerReturnModule.PlayerReturnModule_OnHallMainPanelShowBegin = function(self)
  local tick = LuaTickController:Get():GetFrameIndex()
  logwarning("[PlayerReturn] _OnHallMainPanelShowBegin, Tick = ", tick)
  local tickLastEnteredMPLobby = Module.BattlefieldEntry.Field.tickLastEnteredLobby or 0
  local tickLastEnteredSOLLobby = Module.IrisSafeHouse.Field.tickLastEnteredLobby or 0
  local tickLastEnteredLobby = tickLastEnteredMPLobby > tickLastEnteredSOLLobby and tickLastEnteredMPLobby or tickLastEnteredSOLLobby
  if math.abs(tickLastEnteredLobby - tick) > 5 then
    logwarning("[PlayerReturn] _OnMPMainPanelShowBegin")
    Module.PopupSequencer:ShowPopup("PlayerReturnLobbyPopup")
  else
    logwarning("[PlayerReturn] _OnMPMainPanelShowBegin - cancelled")
  end
end

-- Original source @PlayerReturnModule.lua, lines 54-64.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:IsForcedGuideActive_Special]
PlayerReturnModule.PlayerReturnModule_IsForcedGuideActive_Special = function()
  if not GuideLogic.IsGuidingOrWaitGuide() then
    return false
  end
  local guideData = Module.Guide.Field:GetCurGuideData()
  if not guideData then
    return false
  end
  logerror("IsForcedGuideActive_Special ", GuideLogic.IsForceGuideByData(guideData), guideData:GetGuideId())
  return GuideLogic.IsForceGuideByData(guideData) and guideData:GetGuideId() ~= 47001 and guideData:GetGuideId() ~= 137001
end

-- Original source @PlayerReturnModule.lua, lines 67-80.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:FetchRestartNewPlayerMatchServerFlag]
PlayerReturnModule.PlayerReturnModule_FetchRestartNewPlayerMatchServerFlag = function(self)
  Promise.ProtoReq(pb.CSPlayerBackLevelStatusReq:New()):Then(CreateCPlusCallBack(function(_, res)
    self._restartNewPlayerMatchServerFlag = res.is_need_back_level
    loginfo("FetchRestartNewPlayerMatchServerFlag", self._restartNewPlayerMatchServerFlag)
  end, self), CreateCPlusCallBack(function()
    self._restartNewPlayerMatchServerFlag = false
    loginfo("FetchRestartNewPlayerMatchServerFlag fail")
  end, self))
end

-- Original source @PlayerReturnModule.lua, lines 82-84.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:LoadingGame2Frontend]
PlayerReturnModule.PlayerReturnModule_LoadingGame2Frontend = function(self)
  self:FetchRestartNewPlayerMatchServerFlag()
end

-- Original source @PlayerReturnModule.lua, lines 86-91.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ShowPendingRewardTip]
PlayerReturnModule.PlayerReturnModule_ShowPendingRewardTip = function(self)
  if self._pendingTutorialRewardTip then
    Module.CommonTips:ShowSimpleTip(PlayerReturnConfig.Localization.TutorialRewardReceived)
    self._pendingTutorialRewardTip = nil
  end
end

-- Original source @PlayerReturnModule.lua, lines 94-103.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_OnPlayerBackLevelRewardNtf]
PlayerReturnModule.PlayerReturnModule_OnPlayerBackLevelRewardNtf = function(self, ntf)
  if ntf.result ~= 0 then
    return
  end
  if Facade.GameFlowManager:CheckIsInFrontEnd() then
    Module.CommonTips:ShowSimpleTip(PlayerReturnConfig.Localization.TutorialRewardReceived)
  else
    self._pendingTutorialRewardTip = true
  end
end

-- Original source @PlayerReturnModule.lua, lines 107-112.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_CheckAndShowLobbyMainPanel]
PlayerReturnModule.PlayerReturnModule_CheckAndShowLobbyMainPanel = function(self)
  local currMode = Server.ArmedForceServer:GetCurArmedForceMode()
  if IsHD() and currMode == EArmedForceMode.SOL and Facade.GameFlowManager:GetCurrentSubStage() == ESubStage.SafeHouse3D then
    Module.IrisSafeHouse:JumpToMainPanelHD()
  end
end

-- Original source @PlayerReturnModule.lua, lines 117-300.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnInitModule].<upvalue:trunkOnInitModule>
PlayerReturnModule.PlayerReturnModule_OnInitModule = function(self)
  self:FetchRestartNewPlayerMatchServerFlag()
  self._CSCollectionBattleConsumeChangeNtfListener = Facade.ProtoManager:AddNtfListener("CSCollectionBattleConsumeChangeNtf", self._OnCollectionBattleConsumeChangeNtf, self)
  self._CSPlayerBackLevelRewardNtfListener = Facade.ProtoManager:AddNtfListener("CSPlayerBackLevelRewardNtf", self._OnPlayerBackLevelRewardNtf, self)
  self._stringTableResStub = ResStub:NewIns("ResStub")
  Facade.ResourceManager:AsyncLoadResources(self._stringTableResStub, {
    "/Game/StringTables/STForDataTable/Common/Base/LOC_ActivityReturnNewContent.LOC_ActivityReturnNewContent"
  }, nil)
  Server.ActivityServer.Events.evtActivityTaskChange:AddListener(self._OnActivityTaskChange, self)
  Server.ActivityServer.Events.evtActivityInfoUpdate:AddListener(self._OnActivityInfoUpdate, self)
  self:InitPopupControl()
  Module.PopupSequencer:RegisterCancelCondition("PlayerReturn_ForcedGuideSpecial", self.IsForcedGuideActive_Special)
  Module.PopupSequencer:RegisterInterruptEvent("PlayerReturn_ForcedGuideSpecial")
  self:AddLuaEvent(GuideConfig.EGuideEvent.evtGuideStart, function()
    if self.IsForcedGuideActive_Special() then
      Module.PopupSequencer:NotifyInterruptEvent("PlayerReturn_ForcedGuideSpecial")
    end
  end, self)
  Module.PopupSequencer:RegisterPopupProvider({
    id = "PlayerReturnLobbyPopup",
    priority = 0,
    cancelConditions = {
      "PlayerReturn_ForcedGuideSpecial",
      "ImportantGuide",
      "SOLChallengeMode"
    },
    interruptEvents = {
      "PlayerReturn_ForcedGuideSpecial",
      "ImportantGuide"
    },
    fPopup = function(timingID, extraParam, interruptPromise)
      local currMode = Server.ArmedForceServer:GetCurArmedForceMode()
      local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeAttend, currMode)
      extraParam = extraParam or {}
      local bIsForced = extraParam.bForceReturnPopup
      if bIsForced then
        actv:SetLastPopupTime(0)
      end
      local now = Facade.ClockManager:GetLocalTimestamp()
      if now - actv:GetLastPopupTime() <= 60 and not bForced then
        return Promise.NewResolved({
          reply = EPopupReply.Continue,
          success = false,
          extraInfo = "ConditionNotSatisfied"
        })
      end
      local needSignInPopup = Module.PlayerReturn:IsActive(currMode) and actv:GetRedDotState() and not actv:HasShownLobbyPopupToday() and actv:GetPopupDay() ~= -1
      if not needSignInPopup then
        return Promise.NewResolved({
          reply = EPopupReply.Continue,
          success = false,
          extraInfo = "ConditionNotSatisfied"
        })
      else
        logwarning("[PlayerReturn] _suppressHallCharacterVoice true")
        self._suppressHallCharacterVoice = true
        local popupPromise = Promise.New()
        self:_CheckAndShowLobbyMainPanel()
        Facade.UIManager:AsyncShowUI(UIName2ID.PlayerReturnLobbyPopup, function(ins)
          Module.PlayerReturn.Field._lobbyPopupUiIns = ins
          ins:SetPopupPromises(popupPromise, interruptPromise)
        end)
        popupPromise:Then(function()
          self._suppressHallCharacterVoice = false
          logwarning("[PlayerReturn] _suppressHallCharacterVoice false")
        end)
        return popupPromise
      end
    end
  })
  Module.PopupSequencer:RegisterPopupProvider({
    id = "PlayerReturnDailyMatchPopup",
    priority = 0,
    cancelConditions = {
      "PlayerReturn_ForcedGuideSpecial",
      "ImportantGuide",
      "SOLChallengeMode"
    },
    interruptEvents = {
      "PlayerReturn_ForcedGuideSpecial",
      "ImportantGuide"
    },
    fPopup = function(timingID, extraParam, interruptPromise)
      local bForced = (extraParam or {}).bForceReturnPopup
      local waitForLobbyStackUI = (extraParam or {}).waitForLobbyStackUI
      local currMode = Server.ArmedForceServer:GetCurArmedForceMode()
      local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeFight, currMode)
      local activityInfo = actv:GetActivityInfo()
      local now = Facade.ClockManager:GetLocalTimestamp()
      if now - actv:GetLastPopupTime() <= 60 and not bForced then
        return Promise.NewResolved({
          reply = EPopupReply.Continue,
          success = false,
          extraInfo = "ConditionNotSatisfied"
        })
      end
      local infoCheck = activityInfo and Filter.AnyMatch(activityInfo.task_info, F.Get("state"):Eq(F.V(ActivityTaskState.ActivityTaskStateAccepted))) and Module.PlayerReturn:IsActive(currMode)
      if not infoCheck then
        return Promise.NewResolved({
          reply = EPopupReply.Continue,
          success = false,
          extraInfo = "ConditionNotSatisfied"
        })
      end
      self:_CheckAndShowLobbyMainPanel()
      local waitToShowUI = Promise.NewResolved()
      if waitForLobbyStackUI then
        waitToShowUI = Promise.Poll(function()
          local SOLMain = Facade.UIManager:GetStackUIByUINavId(UIName2ID.IrisWorldEntryMainPanel)
          local MPMain = Facade.UIManager:GetStackUIByUINavId(UIName2ID.BattlefieldEntryMainPanel)
          local interrupted = interruptPromise and interruptPromise:IsResolved()
          if SOLMain or MPMain then
            return "continue"
          elseif interrupted then
            logwarning("PlayerReturnDailyMatchPopup interrupted while waiting for lobby stack UI")
            return Promise.NewRejected()
          end
        end, 0.2, 3)
        waitToShowUI:Else(function()
          logwarning("PlayerReturnDailyMatchPopup failed waiting for lobby stack UI")
        end)
      end
      local popupPromise = Promise.New()
      waitToShowUI:Then(function()
        logwarning("PlayerReturnDailyMatchPopup AsyncShowUI")
        Facade.UIManager:AsyncShowUI(UIName2ID.PlayerReturnDailyMatchPopup, function(ins)
          ins:SetPopupPromises(popupPromise, interruptPromise)
        end)
      end, function()
        popupPromise:Resolve({
          reply = EPopupReply.Continue,
          success = false,
          extraInfo = "Error"
        })
      end)
      return popupPromise
    end
  })
end

-- Original source @PlayerReturnModule.lua, lines 135-139.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_ins][string:_event_handle_map_][table:table: 000000031E4D1040][string:func]
PlayerReturnModule.ins_event_handle_map_func = function()
  if self.IsForcedGuideActive_Special() then
    Module.PopupSequencer:NotifyInterruptEvent("PlayerReturn_ForcedGuideSpecial")
  end
end

-- Original source @PlayerReturnModule.lua, lines 158-209.
-- First live path: PRIMARY._G[string:Module][string:PopupSequencer][string:_popupProvider][string:PlayerReturnLobbyPopup][string:fPopup]
PlayerReturnModule.popupProvider_PlayerReturnLobbyPopup_fPopup = function(timingID, extraParam, interruptPromise)
  local currMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeAttend, currMode)
  extraParam = extraParam or {}
  local bIsForced = extraParam.bForceReturnPopup
  if bIsForced then
    actv:SetLastPopupTime(0)
  end
  local now = Facade.ClockManager:GetLocalTimestamp()
  if now - actv:GetLastPopupTime() <= 60 and not bForced then
    return Promise.NewResolved({
      reply = EPopupReply.Continue,
      success = false,
      extraInfo = "ConditionNotSatisfied"
    })
  end
  local needSignInPopup = Module.PlayerReturn:IsActive(currMode) and actv:GetRedDotState() and not actv:HasShownLobbyPopupToday() and actv:GetPopupDay() ~= -1
  if not needSignInPopup then
    return Promise.NewResolved({
      reply = EPopupReply.Continue,
      success = false,
      extraInfo = "ConditionNotSatisfied"
    })
  else
    logwarning("[PlayerReturn] _suppressHallCharacterVoice true")
    self._suppressHallCharacterVoice = true
    local popupPromise = Promise.New()
    self:_CheckAndShowLobbyMainPanel()
    Facade.UIManager:AsyncShowUI(UIName2ID.PlayerReturnLobbyPopup, function(ins)
      Module.PlayerReturn.Field._lobbyPopupUiIns = ins
      ins:SetPopupPromises(popupPromise, interruptPromise)
    end)
    popupPromise:Then(function()
      self._suppressHallCharacterVoice = false
      logwarning("[PlayerReturn] _suppressHallCharacterVoice false")
    end)
    return popupPromise
  end
end

-- Original source @PlayerReturnModule.lua, lines 226-298.
-- First live path: PRIMARY._G[string:Module][string:PopupSequencer][string:_popupProvider][string:PlayerReturnDailyMatchPopup][string:fPopup]
PlayerReturnModule.popupProvider_PlayerReturnDailyMatchPopup_fPopup = function(timingID, extraParam, interruptPromise)
  local bForced = (extraParam or {}).bForceReturnPopup
  local waitForLobbyStackUI = (extraParam or {}).waitForLobbyStackUI
  local currMode = Server.ArmedForceServer:GetCurArmedForceMode()
  local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeFight, currMode)
  local activityInfo = actv:GetActivityInfo()
  local now = Facade.ClockManager:GetLocalTimestamp()
  if now - actv:GetLastPopupTime() <= 60 and not bForced then
    return Promise.NewResolved({
      reply = EPopupReply.Continue,
      success = false,
      extraInfo = "ConditionNotSatisfied"
    })
  end
  local infoCheck = activityInfo and Filter.AnyMatch(activityInfo.task_info, F.Get("state"):Eq(F.V(ActivityTaskState.ActivityTaskStateAccepted))) and Module.PlayerReturn:IsActive(currMode)
  if not infoCheck then
    return Promise.NewResolved({
      reply = EPopupReply.Continue,
      success = false,
      extraInfo = "ConditionNotSatisfied"
    })
  end
  self:_CheckAndShowLobbyMainPanel()
  local waitToShowUI = Promise.NewResolved()
  if waitForLobbyStackUI then
    waitToShowUI = Promise.Poll(function()
      local SOLMain = Facade.UIManager:GetStackUIByUINavId(UIName2ID.IrisWorldEntryMainPanel)
      local MPMain = Facade.UIManager:GetStackUIByUINavId(UIName2ID.BattlefieldEntryMainPanel)
      local interrupted = interruptPromise and interruptPromise:IsResolved()
      if SOLMain or MPMain then
        return "continue"
      elseif interrupted then
        logwarning("PlayerReturnDailyMatchPopup interrupted while waiting for lobby stack UI")
        return Promise.NewRejected()
      end
    end, 0.2, 3)
    waitToShowUI:Else(function()
      logwarning("PlayerReturnDailyMatchPopup failed waiting for lobby stack UI")
    end)
  end
  local popupPromise = Promise.New()
  waitToShowUI:Then(function()
    logwarning("PlayerReturnDailyMatchPopup AsyncShowUI")
    Facade.UIManager:AsyncShowUI(UIName2ID.PlayerReturnDailyMatchPopup, function(ins)
      ins:SetPopupPromises(popupPromise, interruptPromise)
    end)
  end, function()
    popupPromise:Resolve({
      reply = EPopupReply.Continue,
      success = false,
      extraInfo = "Error"
    })
  end)
  return popupPromise
end

-- Original source @PlayerReturnModule.lua, lines 302-304.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GetPlayerTag]
PlayerReturnModule.PlayerReturnModule_GetPlayerTag = function(self)
  return Server.RoleInfoServer.return_user_tag or 0
end

-- Original source @PlayerReturnModule.lua, lines 306-312.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_OnActivityTaskChange]
PlayerReturnModule.PlayerReturnModule_OnActivityTaskChange = function(self, activityID)
  local activityInfo = Server.ActivityServer:GetActivityInfoByActivityID(activityID)
  if not (activityInfo and activityInfo.return_info) or activityInfo.return_info.type == 0 then
    return
  end
  local impl = IPlayerReturnSubActivity.Get(activityInfo.return_info.type, activityInfo.mode_tag)
  impl:UpdateRedDot(ReddotTrieLogic.GetObserver(EReddotTrieObserverType.PlayerReturn).manager)
end

-- Original source @PlayerReturnModule.lua, lines 314-335.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_OnActivityInfoUpdate]
PlayerReturnModule.PlayerReturnModule_OnActivityInfoUpdate = function(self, activityID)
  local rdMgr = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.PlayerReturn).manager
  for type, interface in pairs(IPlayerReturnSubActivity.GetRegisteredTypes()) do
    local impl = IPlayerReturnSubActivity.Get(type, Server.ArmedForceServer:GetCurArmedForceMode())
    impl:UpdateRedDot(rdMgr)
  end
  if not VersionUtil.IsShipping() then
    logwarning("[PlayerReturn] _OnActivityInfoUpdate BEGIN ---------------------------------")
    logwarning("[PlayerReturn] Tag = " .. tostring(self:GetPlayerTag()))
    for type, interface in pairs(IPlayerReturnSubActivity.GetRegisteredTypes()) do
      local impl = IPlayerReturnSubActivity.Get(type, Server.ArmedForceServer:GetCurArmedForceMode())
      local activityInfo = impl:GetActivityInfo()
      if activityInfo then
        logwarning("[PlayerReturn] Found activity " .. tostring(activityInfo.actv_id) .. ", type = " .. tostring(activityInfo.actv_type))
      end
    end
    logwarning("[PlayerReturn] _OnActivityInfoUpdate END ---------------------------------")
  end
end

-- Original source @PlayerReturnModule.lua, lines 337-340.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_OnPostSettlement]
PlayerReturnModule.PlayerReturnModule_OnPostSettlement = function(self)
  logwarning("[finnywxu] PlayerReturnModule:_OnPostSettlement")
  Module.PopupSequencer:ShowPopup("PlayerReturnDailyMatchPopup")
end

-- Original source @PlayerReturnModule.lua, lines 343-349.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GetRedDotAgent]
PlayerReturnModule.PlayerReturnModule_GetRedDotAgent = function(self)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.PlayerReturn)
  if observer then
    return observer.manager
  end
end

-- Original source @PlayerReturnModule.lua, lines 351-357.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:UpdateRedDot]
PlayerReturnModule.PlayerReturnModule_UpdateRedDot = function(self)
  local observer = ReddotTrieLogic.GetObserver(EReddotTrieObserverType.PlayerReturn)
  if observer then
    observer:Update()
  end
end

-- Original source @PlayerReturnModule.lua, lines 359-369.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnDestroyModule]
PlayerReturnModule.PlayerReturnModule_OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
  if self._CSCollectionBattleConsumeChangeNtfListener then
    Facade.ProtoManager:RemoveNtfListenerByHandleId(self._CSCollectionBattleConsumeChangeNtfListener)
    self._CSCollectionBattleConsumeChangeNtfListener = nil
  end
  if self._CSPlayerBackLevelRewardNtfListener then
    Facade.ProtoManager:RemoveNtfListenerByHandleId(self._CSPlayerBackLevelRewardNtfListener)
    self._CSPlayerBackLevelRewardNtfListener = nil
  end
end

-- Original source @PlayerReturnModule.lua, lines 371-390.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnActivityTaskReward]
PlayerReturnModule.PlayerReturnModule_OnActivityTaskReward = function(self, name, dataChange)
  if dataChange ~= nil and dataChange.prop_changes ~= nil and #dataChange.prop_changes > 0 or dataChange.currency_changes ~= nil and 0 < #dataChange.currency_changes then
    local itemList = {}
    local propNum = #dataChange.prop_changes
    for i = 1, propNum do
      local propInfo = dataChange.prop_changes[i].prop
      local giftItem = ItemBase:New(propInfo.id, propInfo.num, propInfo.gid, false)
      giftItem:SetRawPropInfo(propInfo)
      table.insert(itemList, giftItem)
    end
    local currency_changes = dataChange.currency_changes
    for _, currencyChange in ipairs(currency_changes) do
      if 0 < currencyChange.delta then
        local item = ItemBase:New(currencyChange.currency_id, currencyChange.delta)
        table.insert(itemList, item)
      end
    end
    Module.Reward:OpenRewardPanel(name, nil, itemList, nil, nil, nil, true)
  end
end

-- Original source @PlayerReturnModule.lua, lines 392-420.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnMilestoneAward]
PlayerReturnModule.PlayerReturnModule_OnMilestoneAward = function(self, name, dataChange, failed)
  if dataChange ~= nil and dataChange.prop_changes ~= nil and #dataChange.prop_changes > 0 or dataChange.currency_changes ~= nil and 0 < #dataChange.currency_changes then
    local itemList = {}
    local propNum = #dataChange.prop_changes
    for i = 1, propNum do
      local propInfo = dataChange.prop_changes[i].prop
      local giftItem = ItemBase:New(propInfo.id, propInfo.num, propInfo.gid, false)
      giftItem:SetRawPropInfo(propInfo)
      table.insert(itemList, giftItem)
    end
    local currency_changes = dataChange.currency_changes
    for _, currencyChange in ipairs(currency_changes) do
      if 0 < currencyChange.delta then
        local item = ItemBase:New(currencyChange.currency_id, currencyChange.delta)
        table.insert(itemList, item)
      end
    end
    Module.Reward:OpenRewardPanel(name, nil, itemList, nil, nil, nil, true)
  end
  if failed and 0 < #failed then
    for i = 1, #failed do
      local errorCode = failed[i].result
      local tipStr = Module.CommonTips:GetErrCode2String(errorCode)
      if tipStr ~= nil then
        Module.CommonTips:ShowSimpleTip(tipStr)
      end
    end
  end
end

-- Original source @PlayerReturnModule.lua, lines 422-427.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:IsLobbyEntranceOpen].<upvalue:UIValid>
PlayerReturnModule.PlayerReturnModule_IsLobbyEntranceOpen = function(maybeUIIns)
  if maybeUIIns and maybeUIIns.IsValid and maybeUIIns:IsValid() then
    return true
  end
  return false
end

-- Original source @PlayerReturnModule.lua, lines 429-431.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:IsLobbyPopupOpen]
PlayerReturnModule.PlayerReturnModule_IsLobbyPopupOpen = function(self)
  return UIValid(Module.PlayerReturn.Field._lobbyPopupUiIns)
end

-- Original source @PlayerReturnModule.lua, lines 433-435.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:IsMainPanelOpen]
PlayerReturnModule.PlayerReturnModule_IsMainPanelOpen = function(self)
  return UIValid(Module.PlayerReturn.Field._mainPanelUiIns)
end

-- Original source @PlayerReturnModule.lua, lines 437-439.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:IsLobbyEntranceOpen]
PlayerReturnModule.PlayerReturnModule_IsLobbyEntranceOpen__L437_439 = function(self)
  return UIValid(Module.PlayerReturn.Field._lobbyEntranceUiIns)
end

-- Original source @PlayerReturnModule.lua, lines 441-449.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnPlayerReturnTagDropped]
PlayerReturnModule.PlayerReturnModule_OnPlayerReturnTagDropped = function(self)
  local field = Module.PlayerReturn.Field
  local bShouldNotifyPlayer = self:IsLobbyPopupOpen() or self:IsMainPanelOpen()
  if bShouldNotifyPlayer then
    Module.CommonTips:ShowSimpleTip(Module.PlayerReturn.Config.Localization.ActivityEndPopMessage)
  end
end

-- Original source @PlayerReturnModule.lua, lines 451-453.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnRequestFailedFromExpiration]
PlayerReturnModule.PlayerReturnModule_OnRequestFailedFromExpiration = function(self)
  Module.CommonTips:ShowSimpleTip(Module.PlayerReturn.Config.Localization.ActivityEndPopMessage)
end

-- Original source @PlayerReturnModule.lua, lines 460-484.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:IsActive]
PlayerReturnModule.PlayerReturnModule_IsActive = function(self, optArmedForceMode)
  optArmedForceMode = optArmedForceMode or Server.ArmedForceServer:GetCurArmedForceMode()
  local returnInterface = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeMainPage, optArmedForceMode)
  local mainPageInfo = returnInterface:GetActivityInfo()
  local finished = returnInterface:IsFinished()
  local tag = Module.PlayerReturn:GetPlayerTag()
  local expireTime = Module.PlayerReturn:GetExpireTime()
  local now = Facade.ClockManager:GetLocalTimestamp()
  local result = mainPageInfo ~= nil and not finished and 0 < tag and expireTime > now
  logwarning("[PlayerReturn] IsActive: ", optArmedForceMode, mainPageInfo, finished, tag, expireTime, now, result)
  return result
end

-- Original source @PlayerReturnModule.lua, lines 497-502.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:SetShownLobbyPopupToday]
PlayerReturnModule.PlayerReturnModule_SetShownLobbyPopupToday = function(self)
  local tNow = Facade.ClockManager:GetLocalTimestamp()
  local eventDay = (tNow - EVENT_REFRESH_TIME_IN_DAY) // SECONDS_IN_DAY
  Server.TipsRecordServer:SetNumber(Server.TipsRecordServer.keys.PlayerReturnLastDayLobbyPopupShown, eventDay)
  loginfo(6, "SetShownLobbyPopupToday")
end

-- Original source @PlayerReturnModule.lua, lines 504-506.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GetExpireTime]
PlayerReturnModule.PlayerReturnModule_GetExpireTime = function(self)
  return Server.RoleInfoServer.return_user_expire_time
end

-- Original source @PlayerReturnModule.lua, lines 514-516.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GetDayText]
PlayerReturnModule.PlayerReturnModule_GetDayText = function(self, i)
  return StringUtil.FTextFormat(PlayerReturnConfig.Localization.DailyMatch.DayFormat, {day = i})
end

-- Original source @PlayerReturnModule.lua, lines 519-521.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ShowLobbyPopup]
PlayerReturnModule.PlayerReturnModule_ShowLobbyPopup = function(self)
  Module.PopupSequencer:ShowPopup("PlayerReturnLobbyPopup")
end

-- Original source @PlayerReturnModule.lua, lines 523-528.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:CloseLobbyPopup].<upvalue:_origCloseLobbyPopup>
PlayerReturnModule.PlayerReturnModule_CloseLobbyPopup = function(self)
  if Module.PlayerReturn.Field._lobbyPopupUiIns then
    Facade.UIManager:CloseUI(Module.PlayerReturn.Field._lobbyPopupUiIns)
    Module.PlayerReturn.Field._lobbyPopupUiIns = nil
  end
end

-- Original source @PlayerReturnModule.lua, lines 540-552.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:CloseMainPanel].<upvalue:_origCloseMainPanel>
PlayerReturnModule.PlayerReturnModule_CloseMainPanel = function(self, opt_bClearSavedSubPanelSelection)
  local field = Module.PlayerReturn.Field
  if not field._mainPanelUiIns then
    return
  end
  if opt_bClearSavedSubPanelSelection == nil then
    opt_bClearSavedSubPanelSelection = true
  end
  Facade.UIManager:CloseUI(field._mainPanelUiIns)
  field._mainPanelUiIns = nil
  if opt_bClearSavedSubPanelSelection then
    field._mainPanel.restoreSubPanelSelection = field.mainPanelSubPanelIndex.Main
  end
end

-- Original source @PlayerReturnModule.lua, lines 555-562.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GetCountdownText].<upvalue:_origGetCountdownText>.<upvalue:GetRemainTimeDHMSAsArray>
PlayerReturnModule.PlayerReturnModule_GetCountdownText = function(endTimestamp, currentTimestamp)
  local remainTime = endTimestamp - currentTimestamp
  if remainTime <= 0 then
    return {
      0,
      0,
      0,
      0
    }
  end
  local M = 60
  local H = M * 60
  local D = H * 24
  return {
    remainTime // D,
    remainTime % D // H,
    remainTime % H // M,
    remainTime % M
  }
end

-- Original source @PlayerReturnModule.lua, lines 564-584.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GetCountdownText].<upvalue:_origGetCountdownText>
PlayerReturnModule.PlayerReturnModule_GetCountdownText__L564_584 = function(self, bExcludeMinute)
  local expireTime = Server.RoleInfoServer.return_user_expire_time
  local dhms = GetRemainTimeDHMSAsArray(expireTime, Facade.ClockManager:GetLocalTimestamp())
  if not bExcludeMinute then
    return StringUtil.FTextFormat(Module.PlayerReturn.Config.Localization.CountDownDHMFmtStr, {
      d = dhms[1],
      h = dhms[2],
      m = dhms[3]
    })
  else
    return StringUtil.FTextFormat(Module.PlayerReturn.Config.Localization.CountDownDHFmtStr, {
      d = dhms[1],
      h = dhms[2]
    })
  end
end

-- Original source @PlayerReturnModule.lua, lines 587-594.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ActivityAwardResultToItemBaseArr]
PlayerReturnModule.PlayerReturnModule_ActivityAwardResultToItemBaseArr = function(self, CSActivityTaskReceiveAwardRes)
  local res = CSActivityTaskReceiveAwardRes
  local result = {}
  for _, prop_change in ipairs(res.data_change.prop_changes) do
    table.insert(result, ItemBase:NewIns(prop_change.prop.id, prop_change.prop.num, prop_change.prop.gid))
  end
  return result
end

-- Original source @PlayerReturnModule.lua, lines 597-614.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:GetActivityTaskProgress]
PlayerReturnModule.PlayerReturnModule_GetActivityTaskProgress = function(self, activityInfo)
  local progress = 0
  local total = 0
  if activityInfo then
    for _, taskInfo in ipairs(activityInfo.task_info) do
      total = total + 1
      local countProgress = taskInfo.state == ActivityTaskState.ActivityTaskStateCompleted or taskInfo.state == ActivityTaskState.ActivityTaskStateRewarded
      progress = progress + (countProgress and 1 or 0)
    end
  end
  return progress, total
end

-- Original source @PlayerReturnModule.lua, lines 617-691.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:JumpToDailyMatch]
PlayerReturnModule.PlayerReturnModule_JumpToDailyMatch = function(self, activityInfo, day)
  if day == 1 then
    if activityInfo.mode_tag == EArmedForceMode.SOL then
      local prevMatchModeID = Server.GameModeServer:GetMatchModeID()
      local matchModeID = activityInfo.return_info.match_mode_id
      local matchModeInfo
      if Server.GameModeServer:CheckMatchModeIsLocked(matchModeID) then
        _, matchModeInfo = Server.GameModeServer:GenMatchModeByWorldEntrancCfg(1, MatchSubMode.SOLPMC)
      else
        matchModeInfo = Server.GameModeServer:GenMatchModeByMatchModeID(matchModeID)
      end
      Promise.New(function(resolve, reject)
        if not Server.TeamServer:IsInTeam() then
          Server.GameModeServer:SetMatchMode(matchModeInfo)
          Server.GameModeServer:SetMatchModes({matchModeInfo})
          resolve()
        elseif Server.TeamServer:IsCaptial() then
          resolve(Server.TeamServer:AsyncChangeTeamMatchMode(Server.TeamServer:GetTeamID(), {matchModeInfo}, Server.TeamServer:GetAutoMatchTeamMates()))
        else
          resolve()
        end
      end):PromiseDbgName("JumpToDailyMatch_SetMap"):Then(function()
        if prevMatchModeID ~= matchModeID then
          local map_name = Module.GameMode:GetFullMapNameByMatchModeId(matchModeID)
          Module.CommonTips:ShowSimpleTip(StringUtil.FTextFormat(PlayerReturnConfig.Localization.DailyMatch.TipsMapSelected, {map_name = map_name}))
        end
        Module.SandBoxMap:Jump(Module.GameMode:GetMapIdByMatchModeId(matchModeID))
        local consumableId = activityInfo.return_info.consumable_id
        return Module.ArmedForce:ReflowSupport(consumableId, activityInfo.return_info.type_id)
      end):PromiseDbgName("JumpToDailyMatch_UseEquipVoucher"):Then(function()
        LogAnalysisTool.DoSendEquipRentalReFlowLog(consumableId, 1)
        logwarning("Module.ArmedForce:ReflowSupport success" .. tostring(reason))
        GuideConfig.EGuideEvent.evtOnGuideMsg:Invoke(EGuideMsgSig.PlayerReturnDailyMatchPopupJumpToSolArmedForce)
      end, function(reason)
        LogAnalysisTool.DoSendEquipRentalReFlowLog(consumableId, reason)
        logerror("Module.ArmedForce:ReflowSupport failed reason=" .. tostring(reason))
      end):PromiseDbgName("JumpToDailyMatch_ProcessFinalResult")
    else
      Module.PlayerReturn.Config.Events.CloseMainPanel:Invoke()
      Module.Jump:JumpByID(activityInfo.task_info[day].jump_id)
      GuideConfig.EGuideEvent.evtOnGuideMsg:Invoke(EGuideMsgSig.PlayerReturnDailyMatchPopupJumpToMpHall)
    end
  else
    Module.Jump:JumpByID(activityInfo.task_info[day].jump_id)
  end
end

-- Original source @PlayerReturnModule.lua, lines 694-702.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:CheckIsPlayerReturnTaskAndDoStatisticsReport]
PlayerReturnModule.PlayerReturnModule_CheckIsPlayerReturnTaskAndDoStatisticsReport = function(self, activityID)
  for gameMode = 1, 2 do
    local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeNormalTask, gameMode)
    local activityInfo = actv:GetActivityInfo()
    if activityInfo and activityInfo.actv_id == activityID then
      LogAnalysisTool.SignButtonClicked(PlayerReturnStatistics:GetMainPanelUIStatID(ReturnActivityType.ReturnActivityTypeNormalTask) + 1)
    end
  end
end

-- Original source @PlayerReturnModule.lua, lines 704-723.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_debug_DumpDailyMatchInfo]
PlayerReturnModule.PlayerReturnModule_debug_DumpDailyMatchInfo = function(self)
  local str = "PlayerReturnModule:_debug_DumpDailyMatchInfo\n"
  for gameMode = 1, 2 do
    local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeFight, gameMode)
    local activityInfo = actv:GetActivityInfo()
    if activityInfo then
      str = str .. tostring(activityInfo.actv_id) .. "\n"
      for _, taskInfo in ipairs(activityInfo.task_info) do
        str = str .. "  " .. tostring(taskInfo.task_id) .. " state=" .. tostring(taskInfo.state) .. "\n"
        for _, award in ipairs(taskInfo.awards) do
          str = str .. "    " .. tostring(ItemBase:NewIns(award.prop.id).name) .. "\n"
        end
        if #taskInfo.awards == 0 then
          assert(false, "对局爽打任务未配置奖励！" .. tostring(activityInfo.actv_id) .. " " .. tostring(taskInfo.task_id))
        end
      end
    end
  end
  logwarning(str)
end

-- Original source @PlayerReturnModule.lua, lines 725-727.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:Debug_TestLobbyPopup]
PlayerReturnModule.PlayerReturnModule_Debug_TestLobbyPopup = function(self)
  Module.PopupSequencer:ShowPopup("PlayerReturnLobbyPopup", 0, {bForceReturnPopup = true})
end

-- Original source @PlayerReturnModule.lua, lines 729-731.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:Debug_TestDailyMatchPopup]
PlayerReturnModule.PlayerReturnModule_Debug_TestDailyMatchPopup = function(self)
  Module.PopupSequencer:ShowPopup("PlayerReturnDailyMatchPopup", 0, {bForceReturnPopup = true})
end

-- Original source @PlayerReturnModule.lua, lines 736-750.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ShowBoostReceivedTips]
PlayerReturnModule.PlayerReturnModule_ShowBoostReceivedTips = function(self, bExpBoost, bScoreBoost)
  local msg
  local fmtExpBoostReceived = PlayerReturnConfig.Localization.DailyMatch.ExpBoostReceived
  local fmtMeritsBoostReceived = PlayerReturnConfig.Localization.DailyMatch.MeritsBoostReceived
  if bExpBoost then
    msg = StringUtil.PluralTextFormat(fmtExpBoostReceived, {count = 3})
    if bScoreBoost then
      msg = msg .. "\n" .. StringUtil.PluralTextFormat(fmtMeritsBoostReceived, {count = 3})
    end
  elseif bScoreBoost then
    msg = StringUtil.PluralTextFormat(fmtMeritsBoostReceived, {count = 3})
  end
  Module.CommonTips:ShowSimpleTip(msg)
end

-- Original source @PlayerReturnModule.lua, lines 753-755.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ShowTipsIfBoostReceived]
PlayerReturnModule.PlayerReturnModule_ShowTipsIfBoostReceived = function(self, dataChange)
end

-- Original source @PlayerReturnModule.lua, lines 758-776.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:_OnCollectionBattleConsumeChangeNtf]
PlayerReturnModule.PlayerReturnModule_OnCollectionBattleConsumeChangeNtf = function(self, ntf)
  local receivedExpBuff = false
  local receivedScoreBuff = false
  for _, consumeChange in pairs(ntf.data_change) do
    if consumeChange.prop_id == ID_RETURN_EXP_CARD then
      receivedExpBuff = true
    elseif consumeChange.prop_id == ID_RETURN_SCORE_CARD then
      receivedScoreBuff = true
    end
  end
  self:ShowBoostReceivedTips(receivedExpBuff, receivedScoreBuff)
  if (receivedExpBuff or receivedScoreBuff) and self:IsActive() then
    local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeFight, EArmedForceMode.MP)
    actv:SetBuffReceived(true)
  end
end

-- Original source @PlayerReturnModule.lua, lines 781-784.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:InitPopupControl]
PlayerReturnModule.PlayerReturnModule_InitPopupControl = function(self)
  Module.IrisSafeHouse.Config.evtSafeHouseHUDOpenAnimStart:AddListener(self.OnHallMainPanelShowBegin, self)
  Module.BattlefieldEntry.Config.evtMainPanelShowBegin:AddListener(self.OnHallMainPanelShowBegin, self)
end

-- Original source @PlayerReturnModule.lua, lines 787-797.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:OnHallMainPanelShowBegin]
PlayerReturnModule.PlayerReturnModule_OnHallMainPanelShowBegin__L787_797 = function(self)
  if Module.IrisSafeHouse.Field._bOpeningMainPanelByGameFlowChange or Module.BattlefieldEntry.Field._bOpeningMainPanelByGameFlowChange then
    logwarning("PlayerReturnPopup:OnHallMainPanelShowBegin - SKIP")
    return
  end
  logwarning("PlayerReturnPopup:OnHallMainPanelShowBegin - CONTINUE")
  self:DoPopupSequence()
end

-- Original source @PlayerReturnModule.lua, lines 802-885.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:DoPopupSequence]
PlayerReturnModule.PlayerReturnModule_DoPopupSequence = function(self, bIsAfterSettlement, bUserTriggered, bWaitForLobbyStackUILoaded)
  local armedForceMode = Server.ArmedForceServer:GetCurArmedForceMode()
  logwarning("PlayerReturnPopup: DoPopupSequence start, mode = ", armedForceMode)
  local actv = IPlayerReturnSubActivity.Get(ReturnActivityType.ReturnActivityTypeAttend, armedForceMode)
  local now = Facade.ClockManager:GetLocalTimestamp()
  if not bUserTriggered then
    if armedForceMode == EArmedForceMode.SOL and not Server.GuideServer:IsNewPlayerMatchFinished() then
      logwarning("PlayerReturnPopup: DoPopupSequence cancelled, IsNewPlayerMatchFinished = false")
      return Promise.NewResolved()
    end
    if now - actv:GetLastPopupTime() <= 60 then
      logwarning("PlayerReturnPopup: DoPopupSequence cancelled, interval too short: ", now - actv:GetLastPopupTime())
      return Promise.NewResolved()
    end
  end
  local signInDay = actv:GetPopupDay()
  local needSignInPopup = Module.PlayerReturn:IsActive(armedForceMode) and actv:GetRedDotState() and not actv:HasShownLobbyPopupToday() and signInDay ~= -1
  if needSignInPopup then
    local lobbyPopupConfirmed = false
    local dailyMatchPopupConfirmed = false
    logwarning("PlayerReturnPopup: checkpoint A")
    return Module.PopupSequencer:ShowPopup("PlayerReturnLobbyPopup", 0):Then(function(result1)
      logwarning("PlayerReturnPopup: checkpoint B")
      lobbyPopupConfirmed = result1 and result1.confirm
      return Module.PopupSequencer:ShowPopup("PlayerReturnDailyMatchPopup", 0, {waitForLobbyStackUI = bWaitForLobbyStackUILoaded})
    end):Then(function(result2)
      dailyMatchPopupConfirmed = result2 and result2.reply == EPopupReply.Jump
      logwarning("PlayerReturnPopup: checkpoint C, ", lobbyPopupConfirmed, dailyMatchPopupConfirmed)
      if dailyMatchPopupConfirmed then
        return {
          reply = EPopupReply.Jump
        }
      elseif lobbyPopupConfirmed then
        local enterPanel = signInDay == 1 and ReturnActivityType.ReturnActivityTypeNormalTask or ReturnActivityType.ReturnActivityTypeMainPage
        Module.PlayerReturn:ShowMainPanel(false, enterPanel)
        return {
          reply = EPopupReply.Jump
        }
      else
        return {
          reply = EPopupReply.Continue
        }
      end
    end)
  elseif bIsAfterSettlement then
    logwarning("PlayerReturnPopup: checkpoint D")
    return Module.PopupSequencer:ShowPopup("PlayerReturnDailyMatchPopup", 0, {waitForLobbyStackUI = bWaitForLobbyStackUILoaded})
  end
  return Promise.NewResolved({
    reply = EPopupReply.Continue
  })
end

-- Original source @PlayerReturnModule.lua, lines 895-932.
-- First live path: PRIMARY._G[string:PlayerReturnModule][string:ConditionalPromptForSOLGuideRestart]
PlayerReturnModule.PlayerReturnModule_ConditionalPromptForSOLGuideRestart = function(self)
  if not Module.Guide.Config.FlagEnableGuide then
    logwarning("ConditionalPromptForSOLGuideRestart: FlagEnableGuide is false")
    return Promise.NewResolved(false, false)
  end
  if Server.TeamServer:IsInTeam() and Server.TeamServer:HasOtherMembers() then
    return Promise.NewResolved(false, false)
  end
  if not Server.GuideServer:IsForceNewPlayerGuideFinished() then
    logwarning("ConditionalPromptForSOLGuideRestart: player is in force guide")
    return Promise.NewResolved(false, false)
  end
  loginfo("ConditionalPromptForSOLGuideRestart ", self._restartNewPlayerMatchServerFlag)
  if not self._restartNewPlayerMatchServerFlag then
    return Promise.NewResolved(false, false)
  end
  return PlayerReturnSOLGuidePrompt.DoPrompt():Then(function(playerAccepted)
    self._restartNewPlayerMatchServerFlag = false
    return true, playerAccepted
  end, function()
    return false, false
  end)
end

return PlayerReturnModule
