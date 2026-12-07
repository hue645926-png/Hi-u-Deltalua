-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask
-- Debug sources: @ShopMysteryMask.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopMysteryMask = {}

-- Original source @ShopMysteryMask.lua, lines 19-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:Ctor]
ShopMysteryMask.Ctor = function(self)
  self._wtCountdowntxt = self:Wnd("DFTextBlock_CountDown", UITextBlock)
  self._wtCountdownTipCheckBox = self:Wnd("WBP_DFCommonCheckInstruction", DFCheckBoxOnly)
  self._wtCountdownTipAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_60", self._OnShowCDTips, self._OnHideCDTips)
  self._wtFlagImage = self:Wnd("DFImage_7", UIWidgetBase)
  self._wtGreatEarnText = self:Wnd("DFTextBlock_CountDown_1", UIWidgetBase)
  self._wtGapImage = self:Wnd("DFImage_427", UIWidgetBase)
  self._wtRusultRoot = self:Wnd("DFCanvasPanel_422", UIWidgetBase)
  if DFHD_LUA == 1 then
    self._wtCountdownTipCheckBox:ClearSound()
  else
    self._wtCountdownTipCheckBox:SetCallback(self._OnCheckStateChanged, self)
  end
  self._raffleBtn = self:Wnd("WBP_DFCommonButtonV1S1", DFCommonButtonOnly)
  if self._raffleBtn then
    self._raffleBtn:Collapsed()
  end
  if IsHD() then
    local wtKeyIconBox = self:Wnd("WBP_CommonKeyIconBox", HDKeyIconBox)
    if wtKeyIconBox then
      wtKeyIconBox:Visible()
      wtKeyIconBox:SetOnlyDisplayOnGamepad(true)
      wtKeyIconBox:InitByDisplayInputActionName("Common_ToggleTip", true, 0, true)
    end
  end
  self._maskBG = self:Wnd("CanvasPanel_42", LuaUIBaseView)
  self._fullCanvas = self:Wnd("CanvasPanel_13", LuaUIBaseView)
  self._mysteryCD = 0
end

-- Original source @ShopMysteryMask.lua, lines 57-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnInitExtraData]
ShopMysteryMask.OnInitExtraData = function(self)
  self:AddCountDownTimer()
  self:FreshMysteryShopItems()
  self:UpdateMysteryReddot()
end

-- Original source @ShopMysteryMask.lua, lines 63-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnDeactivate]
ShopMysteryMask.OnDeactivate = function(self)
  if self.timerHandler then
    self.timerHandler:Release()
    self.timerHandler = nil
  end
end

-- Original source @ShopMysteryMask.lua, lines 70-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnShowBegin]
ShopMysteryMask.OnShowBegin = function(self)
  self:AddLuaEvent(Module.Shop.Config.evtCurMerchanLabelIdChanged, self.OnCurLabelChanged, self)
  local mysteryState = Server.ShopMysteryServer:GetMysteryState()
  if mysteryState ~= EMysteryState.Raffled then
    self:PlayMaskAnim(self.WBP_Shop_Mask_in)
  end
  self:SetShowForm()
  self:FreshTipCheck()
  self:_VisibleGreatEarnFlag(false)
  self:_VisibleGreatEarnInfo(false)
  if DFHD_LUA == 0 then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(self._OnHandleMouseButtonUpEvent, self)
  end
  if IsHD() then
    self:_InitGamepadInputs()
  end
end

-- Original source @ShopMysteryMask.lua, lines 90-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:UpdateMysteryReddot]
ShopMysteryMask.UpdateMysteryReddot = function(self)
  local reddotData = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Shop, "DoRaffle")
  if reddotData and reddotData.reddotFlag then
    Timer.DelayCall(1, function()
      local timeStampList = Server.TipsRecordServer:GetArray(Server.TipsRecordServer.keys.ShopMysteryRaffleHintShownMap, 1)
      timeStampList = setdefault(timeStampList, {})
      local curTimeStamp = Facade.ClockManager:GetLocalTimestamp()
      for _, timeStamp in ipairs(timeStampList) do
        if tonumber(curTimeStamp) == tonumber(timeStamp) then
          return
        end
      end
      table.insert(timeStampList, curTimeStamp)
      Server.TipsRecordServer:SetArray(Server.TipsRecordServer.keys.ShopMysteryRaffleHintShownMap, timeStampList)
    end)
  end
end

-- Original source @ShopMysteryMask.lua, lines 111-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnHideBegin]
ShopMysteryMask.OnHideBegin = function(self)
  if DFHD_LUA == 0 then
    UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnHandleMouseButtonUpEvent, self)
  end
  self:RemoveLuaEvent(Module.Shop.Config.evtCurMerchanLabelIdChanged, self.OnCurLabelChanged)
end

-- Original source @ShopMysteryMask.lua, lines 119-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnClose]
ShopMysteryMask.OnClose = function(self)
  if self.timerHandler then
    self.timerHandler:Release()
    self.timerHandler = nil
  end
  if IsHD() then
    self:_DisableGamepadInputs()
  end
end

-- Original source @ShopMysteryMask.lua, lines 132-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnCurLabelChanged]
ShopMysteryMask.OnCurLabelChanged = function(self)
  self._isMystery = Module.Shop.Field:GetIsMystery()
  self:_VisibleGreatEarnInfo(false)
  if not self._isMystery then
    self:StopAnimation(self.WBP_Shop_Mask_in)
    self:StopAnimation(self.WBP_Shop_Mask_loop)
    self:StopAnimation(self.WBP_Shop_Mask_yfout)
    self:StopAnimation(self.WBP_Shop_Mask_special_in)
    self:_VisibleGreatEarnFlag(false)
  end
end

-- Original source @ShopMysteryMask.lua, lines 144-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:FreshTipCheck]
ShopMysteryMask.FreshTipCheck = function(self)
  self:_OnHideCDTips()
  if self._wtCDTipCheckBox then
    self._wtCDTipCheckBox:SetIsChecked(false)
  end
end

-- Original source @ShopMysteryMask.lua, lines 151-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:AddCountDownTimer]
ShopMysteryMask.AddCountDownTimer = function(self)
  self._mysteryCD = self:GetCountDownRefreshTimeStamp()
  if self.timerHandler then
    self.timerHandler:Release()
    self.timerHandler = nil
  end
  self.timerHandler = Timer:NewIns(1, 0)
  self.timerHandler:AddListener(self.CountTime, self)
  self.timerHandler:Start()
end

-- Original source @ShopMysteryMask.lua, lines 164-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:FreshMysteryShopItems]
ShopMysteryMask.FreshMysteryShopItems = function(self)
  local function checkFCallback(nextPeriod)
    local serverTimeStamp = Facade.ClockManager:GetLocalTimestamp()
    
    local cd = nextPeriod - serverTimeStamp
    if cd ~= self._mysteryCD then
      loginfo(string.format("ShopMysteryMask:AddCountDownTimer() ServerCD = %s myCD = %s", cd, self._mysteryCD))
      self._mysteryCD = cd
    end
    self:SetCountDownText(self._mysteryCD)
    self:SetShowForm()
  end

  Server.ShopMysteryServer:FetchMysteryData(checkFCallback)
end

-- Original source @ShopMysteryMask.lua, lines 178-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:SetShowForm]
ShopMysteryMask.SetShowForm = function(self)
  local mysteryState = Server.ShopMysteryServer:GetMysteryState()
  local isGreatEarn = Server.ShopMysteryServer:GetHasGreatEarn()
  if mysteryState == EMysteryState.Raffled then
    self:SetMaskBGVisible(false)
    self:_VisibleGreatEarnFlag(isGreatEarn)
    self:_VisibleGreatEarnInfo(false)
  else
    self:SetMaskBGVisible(true)
  end
end

-- Original source @ShopMysteryMask.lua, lines 190-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:CountTime]
ShopMysteryMask.CountTime = function(self, dt)
  self:SetCurCD()
  self:SetCountDownText(self._mysteryCD)
end

-- Original source @ShopMysteryMask.lua, lines 195-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:SetCurCD]
ShopMysteryMask.SetCurCD = function(self)
  if self._mysteryCD == 0 and not self.isCDUp then
    self.isCDUp = true
    self._mysteryCD = self:GetCountDownRefreshTimeStamp()
    local fCallback = CreateCallBack(function(self, nextPeriod)
      local serverTimeStamp = Facade.ClockManager:GetLocalTimestamp()
      local cd = nextPeriod - serverTimeStamp
      if self._mysteryCD ~= cd then
        self._mysteryCD = cd
        self:SetCountDownText(self._mysteryCD)
      end
      Module.Shop.Config.evtShopMysteryCDUp:Invoke()
      self:CDUp()
      self:UpdateMysteryReddot()
    end, self)
    Server.ShopMysteryServer:FetchMysteryData(fCallback)
  elseif 0 < self._mysteryCD then
    self._mysteryCD = self._mysteryCD - 1
  end
  if self._mysteryCD ~= 0 and self.isCDUp then
    self.isCDUp = false
  end
end

-- Original source @ShopMysteryMask.lua, lines 220-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:CDUp]
ShopMysteryMask.CDUp = function(self)
  self:SetShowForm()
  self:PlayMaskAnim(self.WBP_Shop_Mask_in)
  self:Reset()
end

-- Original source @ShopMysteryMask.lua, lines 231-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnAnimFinished]
ShopMysteryMask.OnAnimFinished = function(self, anim)
  if anim == self.WBP_Shop_Mask_in then
    self:AutoRaffle()
  elseif anim == self.WBP_Shop_Mask_yfout then
    self:SetMaskBGVisible(false)
    Module.Shop.Config.evtShopMysteryContentFocus:Invoke(true)
  elseif anim == self.WBP_Shop_Mask_special_in then
    self._IsPlayingGreakEarn = false
    self:_VisibleGreatEarnInfo(false)
    self:SetMaskBGVisible(false)
    Module.Shop.Config.evtFreshShopItemList:Invoke()
    Module.Shop.Config.evtShopMysteryContentFocus:Invoke(true)
  end
end

-- Original source @ShopMysteryMask.lua, lines 248-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnHide]
ShopMysteryMask.OnHide = function(self)
  self:Reset()
end

-- Original source @ShopMysteryMask.lua, lines 252-260.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:AutoRaffle]
ShopMysteryMask.AutoRaffle = function(self)
  local mysteryState = Server.ShopMysteryServer:GetMysteryState()
  if mysteryState == EMysteryState.NotRaffled then
    Module.Shop.Config.evtShopMysteryContentFocus:Invoke(false)
    self:OnProcessRaffleBtnClicked()
  else
    Module.Shop.Config.evtShopMysteryContentFocus:Invoke(true)
  end
end

-- Original source @ShopMysteryMask.lua, lines 262-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:Reset]
ShopMysteryMask.Reset = function(self)
  self:_OnHideCDTips()
  self._isShownTip = false
  self:_VisibleGreatEarnInfo(false)
end

-- Original source @ShopMysteryMask.lua, lines 269-302.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:OnProcessRaffleBtnClicked]
ShopMysteryMask.OnProcessRaffleBtnClicked = function(self)
  local function fCloseAnimCallback(res)
    if res.result == 0 then
      local nextPeriod = res.count_down_seconds
      
      local serverTimeStamp = Facade.ClockManager:GetLocalTimestamp()
      local cd = nextPeriod - serverTimeStamp
      if cd and self._mysteryCD ~= cd then
        self._mysteryCD = cd
        self:SetCountDownText(self._mysteryCD)
      end
    end
    Module.Shop.Config.evtShopMysteryDoRaffle:Invoke()
    local isGreatEarn = Server.ShopMysteryServer:GetHasGreatEarn()
    if isGreatEarn then
      self:PlayMaskAnim(self.WBP_Shop_Mask_special_in)
      Facade.SoundManager:PlayUIAudioEvent("UI_Settlement_Lucky_Merchant_Box")
      self._IsPlayingGreakEarn = true
      Timer.DelayCall(1.3, function()
        if self._IsPlayingGreakEarn then
          self:_VisibleGreatEarnInfo(true)
          Facade.SoundManager:PlayUIAudioEvent("UI_Settlement_Lucky_Merchant_Button")
        end
      end)
    else
      self:PlayMaskAnim(self.WBP_Shop_Mask_yfout)
    end
  end

  Server.ShopMysteryServer:DoReqRaffleMysteryShopItems(fCloseAnimCallback)
  LogAnalysisTool.SignButtonClicked(ButtonIdEnum.ShopMysteryRaffle)
end

-- Original source @ShopMysteryMask.lua, lines 304-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:SetMaskBGVisible]
ShopMysteryMask.SetMaskBGVisible = function(self, isVisible)
  self._fullCanvas:SetVisibility(isVisible and ESlateVisibility.Visible or ESlateVisibility.SelfHitTestInvisible)
  self._maskBG:SetVisibility(isVisible and ESlateVisibility.Visible or ESlateVisibility.Collapsed)
  if IsHD() then
    self:_SetRaffleBtnGamepadInput(isVisible)
  end
end

-- Original source @ShopMysteryMask.lua, lines 316-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:SetCountDownText]
ShopMysteryMask.SetCountDownText = function(self, cd)
  if self._wtCountdowntxt then
    local countdown = TimeUtil.GetSecondsFormatHHMMSSString(cd)
    self._wtCountdowntxt:SetText(string.format(Module.Shop.Config.Loc.RefreshTime, countdown))
  end
end

-- Original source @ShopMysteryMask.lua, lines 326-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:PlayMaskAnim]
ShopMysteryMask.PlayMaskAnim = function(self, anim, startTime, loopNumer, playMode, speedScale)
  startTime = setdefault(startTime, 0)
  loopNumer = setdefault(loopNumer, 1)
  playMode = setdefault(playMode, EUMGSequencePlayMode.Forward)
  speedScale = setdefault(speedScale, 1)
  self:PlayAnimation(anim, startTime, loopNumer, EUMGSequencePlayMode.Forward, 1, true)
end

-- Original source @ShopMysteryMask.lua, lines 339-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:GetRefreshTimeStampSec]
ShopMysteryMask.GetRefreshTimeStampSec = function(self)
  local refreshTable = Module.Shop.Config.ShopMysteryRefresh
end

-- Original source @ShopMysteryMask.lua, lines 343-380.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:GetCountDownRefreshTimeStamp]
ShopMysteryMask.GetCountDownRefreshTimeStamp = function(self)
  local refreshTable = Module.Shop.Config.ShopMysteryRefresh
  local refreshTimeStampList = {}
  local curTimeStamp = Facade.ClockManager:GetLocalTimestamp()
  for _, setting in pairs(refreshTable) do
    local currYear = os.date("%Y", curTimeStamp)
    local currMonth = os.date("%m", curTimeStamp)
    local currDay = os.date("%d", curTimeStamp)
    if setting.FirstRefreshTime then
      local firstRefreshTimeStrList = string.split(setting.FirstRefreshTime, ":")
      if #firstRefreshTimeStrList == 2 then
        local firstRefreshHour = tonumber(firstRefreshTimeStrList[1])
        local firstRefreshMin = tonumber(firstRefreshTimeStrList[2])
        local firstRefreshTimestamp = os.time({
          year = currYear,
          month = currMonth,
          day = currDay,
          hour = firstRefreshHour,
          min = firstRefreshMin,
          sec = 0
        })
        table.insert(refreshTimeStampList, firstRefreshTimestamp)
      end
    end
    if setting.secondRefreshTime then
      local secondRefreshTimeStrList = string.split(setting.secondRefreshTime, ":")
      if #secondRefreshTimeStrList == 2 then
        local secondRefreshHour = tonumber(secondRefreshTimeStrList[1])
        local secondRefreshMin = tonumber(secondRefreshTimeStrList[2])
        local secondRefreshTimestamp = os.time({
          year = currYear,
          month = currMonth,
          day = currDay,
          hour = secondRefreshHour,
          min = secondRefreshMin,
          sec = 0
        })
        table.insert(refreshTimeStampList, secondRefreshTimestamp)
      end
    end
  end
  table.sort(refreshTimeStampList, function(left, right)
    return left < right
  end)
  local nextDayFrirstRefreshTimestamp = refreshTimeStampList[1] + 86400
  table.insert(refreshTimeStampList, nextDayFrirstRefreshTimestamp)
  for idx, timestamp in ipairs(refreshTimeStampList) do
    if curTimeStamp < timestamp then
      return timestamp - curTimeStamp
    end
  end
  return 0
end

-- Original source @ShopMysteryMask.lua, lines 386-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_InitGamepadInputs]
ShopMysteryMask.InitGamepadInputs = function(self)
  if not self:IsVisible() then
    return
  end
  if not self._gamepadSummaryList then
    self._gamepadSummaryList = {
      {
        actionName = "ShopDetail",
        func = nil,
        caller = nil,
        bUIOnly = true
      },
      {
        actionName = "ShopDepartmentLevel",
        func = function()
          Module.Shop:ShowPrestigeUsagePanel(Module.Shop.Field:GetCurTargetMerchantId())
        end,
        caller = nil,
        bUIOnly = false
      }
    }
    Module.CommonBar:SetBottomBarTempInputSummaryList(self._gamepadSummaryList, false, false)
  end
  if not self._OnToggleTipHandle then
    self._OnToggleTipHandle = self:AddInputActionBinding("Common_ToggleTip", EInputEvent.IE_Pressed, self._ToggleTips, self, EDisplayInputActionPriority.UI_Pop)
  end
end

-- Original source @ShopMysteryMask.lua, lines 408-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_DisableGamepadInputs]
ShopMysteryMask.DisableGamepadInputs = function(self)
  if self._gamepadSummaryList then
    Module.CommonBar:RecoverBottomBarInputSummaryList()
    self._gamepadSummaryList = nil
  end
  self:_SetRaffleBtnGamepadInput(false)
  if self._OnToggleTipHandle then
    self:RemoveInputActionBinding(self._OnToggleTipHandle)
    self._OnToggleTipHandle = nil
  end
end

-- Original source @ShopMysteryMask.lua, lines 422-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_SetRaffleBtnGamepadInput]
ShopMysteryMask.SetRaffleBtnGamepadInput = function(self, enabled)
  if enabled then
    if not self._raffleClickHandle then
      local raffleClick = SafeCallBack(function()
      end, self)
      self._raffleClickHandle = self:AddInputActionBinding("Confirm", EInputEvent.IE_Pressed, raffleClick, self, EDisplayInputActionPriority.UI_Pop)
      WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
    end
  elseif self._raffleClickHandle then
    self:RemoveInputActionBinding(self._raffleClickHandle)
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    self._raffleClickHandle = nil
  end
end

-- Original source @ShopMysteryMask.lua, lines 448-451.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_OnShowCDTips]
ShopMysteryMask.OnShowCDTips = function(self)
  self:_OnHideCDTips()
  self._cdTipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(Module.Shop.Config.Loc.ShopMysteryCDTip, self._wtCountdownTipAnchor)
end

-- Original source @ShopMysteryMask.lua, lines 453-459.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_OnHideCDTips]
ShopMysteryMask.OnHideCDTips = function(self)
  if self._cdTipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._cdTipHandle, self._wtCountdownTipAnchor)
    self._cdTipHandle = nil
  end
end

-- Original source @ShopMysteryMask.lua, lines 461-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_OnHandleMouseButtonUpEvent]
ShopMysteryMask.OnHandleMouseButtonUpEvent = function(self, mouseEvent)
  local absolutePoint = mouseEvent:GetScreenSpacePosition()
  if self._cdTipHandle then
    local bInsideTipBtn = UIUtil.CheckAbsolutePointInsideWidget(self._cdTipHandle:GetUIIns(), absolutePoint)
    local bInsideCheckBox = UIUtil.CheckAbsolutePointInsideWidget(self._wtCountdownTipCheckBox, absolutePoint)
    if not bInsideTipBtn and not bInsideCheckBox then
      self._wtCountdownTipCheckBox:SetIsChecked(false)
    end
  end
end

-- Original source @ShopMysteryMask.lua, lines 472-478.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_OnCheckStateChanged]
ShopMysteryMask.OnCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowCDTips()
  else
    self:_OnHideCDTips()
  end
end

-- Original source @ShopMysteryMask.lua, lines 480-493.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_ToggleTips]
ShopMysteryMask.ToggleTips = function(self)
  if not IsHD() then
    return
  end
  if self._wtCountdownTipCheckBox then
    if self._wtCountdownTipCheckBox:GetIsChecked() then
      self._wtCountdownTipCheckBox:SetIsChecked(false, false)
      self:_OnHideCDTips()
    else
      self._wtCountdownTipCheckBox:SetIsChecked(true, false)
      self:_OnShowCDTips()
    end
  end
end

-- Original source @ShopMysteryMask.lua, lines 496-498.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_VisibleGreatEarnInfo]
ShopMysteryMask.VisibleGreatEarnInfo = function(self, bShow)
  self._wtRusultRoot:SetVisibility(bShow and ESlateVisibility.HitTestSelfOnly or ESlateVisibility.Collapsed)
end

-- Original source @ShopMysteryMask.lua, lines 501-506.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopMysteryMask][string:_VisibleGreatEarnFlag]
ShopMysteryMask.VisibleGreatEarnFlag = function(self, bShow)
  local temp_visible = bShow and ESlateVisibility.HitTestSelfOnly or ESlateVisibility.Collapsed
  self._wtFlagImage:SetVisibility(temp_visible)
  self._wtGreatEarnText:SetVisibility(temp_visible)
  self._wtGapImage:SetVisibility(temp_visible)
end

return ShopMysteryMask
