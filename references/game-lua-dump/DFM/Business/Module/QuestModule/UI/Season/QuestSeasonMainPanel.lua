-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel
-- Debug sources: @QuestSeasonMainPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestSeasonMainPanel = {}

-- Original source @QuestSeasonMainPanel.lua, lines 16-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:Ctor]
QuestSeasonMainPanel.Ctor = function(self)
  self._wtSeasonNameText = self:Wnd("DFTextBlock_156", UITextBlock)
  self._wtSeasonRemainTime = self:Wnd("DFTextBlock_52", UITextBlock)
  self._wtEntranceMain = self:Wnd("SeasonalTasks_Entrance", UIWidgetBase)
  self._wtEntranceCollection = self:Wnd("SeasonalTasks_Entrance_01", UIWidgetBase)
  self._wtEntranceFactContract = self:Wnd("SeasonalTasks_Entrance_02", UIWidgetBase)
  self._wtCommonBg = self:Wnd("DFImage_265", UIWidgetBase)
  self._wtOvertimeBg = self:Wnd("WBP_SeasonalTasks_BG_01", UIWidgetBase)
  self._wtNormalCanvas = self:Wnd("DFCanvas_Normal", UIWidgetBase)
  self._wtEmptyCanvas = self:Wnd("DFCanvas_Empty", UIWidgetBase)
  self._wtEmptySlot = self:Wnd("EmptySlot", UIWidgetBase)
  self._wtGoalTitleText = self:Wnd("wtValueTxt", UITextBlock)
  self._wtItemPanelIcon = self:Wnd("DFCanvas_Item01_1", UIWidgetBase)
  self._wtItemPanel = self:Wnd("DFCanvas_Item01", UIWidgetBase)
  self._wtItemIcon = self:Wnd("WBP_CommonItemTemplate_1", IVCommonItemTemplate)
  self._wtItemIcon:BindCustomOnClicked(self._OnGoalClicked, self)
  self._wtGoalText = self:Wnd("DFTextBlock_98", UITextBlock)
  self._wtInvestigationBtn = self:Wnd("DFButton_0", UIButton)
  self._wtInvestigationBtn:Event("OnClicked", self._OnInvestigationBtnClicked, self)
  self._wtInvestigationProgressText = self._wtInvestigationBtn:Wnd("DFTextBlock", UITextBlock)
  self._wtCarouselBtnList = {
    self:Wnd("WBP_DFCommonButtonCarousel_1", DFButtonCarousel2),
    self:Wnd("WBP_DFCommonButtonCarousel_2", DFButtonCarousel2),
    self:Wnd("WBP_DFCommonButtonCarousel_3", DFButtonCarousel2)
  }
  self._wtKeyIcon = self:Wnd("CarouselKeyIcon", HDKeyIconBox)
  for index, value in ipairs(self._wtCarouselBtnList) do
    if IsHD() then
      value:Event("OnHovered", self._OnTabHovered, self, index)
    else
      value:Event("OnClicked", self._OnTabClicked, self, index)
    end
  end
  self._wtGoalBtnLeft = self:Wnd("DFButton_Left", UIButton)
  self._wtGoalBtnLeft:Event("OnClicked", self._TurnLeft, self)
  self._wtGoalBtnRight = self:Wnd("DFButton_Right", UIButton)
  self._wtGoalBtnRight:Event("OnClicked", self._TurnRight, self)
  self._wtConditionList = self:Wnd("DFVerticalBox_316", UIWidgetBase)
  self._wtTutorialBtn = self:Wnd("WBP_CommonButtonV3S1", DFCommonButtonOnly)
  self._wtTutorialBtn:Event("OnClicked", self._ShowTutorial, self)
  self._wtRightPanel = self:Wnd("DFCanvasPanel_6", UIWidgetBase)
  self._lineInfo = nil
  self._canTakeReward = false
  self._bIsFinalRewarded = false
  self._phaseIndex = 0
  if IsHD() then
    self._wtCanvasPanel = self:Wnd("DFCanvasPanel_87", UIWidgetBase)
    self:InjectLua()
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 88-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:OnShowBegin]
QuestSeasonMainPanel.OnShowBegin = function(self)
  Server.QuestServer:GetAllQuest()
  Server.QuestServer:GetQuestLineSeasonDataReq()
  Module.Quest:OpenSeasonalQuestTutorial(Module.Quest.Config.EQuestSeasonGuideType.Main, Server.TipsRecordServer.keys.QuestSeasonalTutorial)
  self._lineInfo = Server.QuestServer:GetCurrentSeasonLine()
  if self._lineInfo == nil then
    logerror("Invalid Current Season Questline")
    self._wtNormalCanvas:Collapsed()
    Facade.UIManager:RemoveSubUIByParent(self, self._wtEmptySlot)
    local weak, ins = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtEmptySlot)
    local widget = getfromweak(weak)
    if widget then
      local text = widget:Wnd("RichTextBlock_50", UITextBlock)
      text:SetText(Module.Quest.Config.Loc.QuestSeasonEmpty)
    end
    self._wtEmptyCanvas:Visible()
    return
  end
  self._wtSeasonNameText:SetText(self._lineInfo.name)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
  self:_UpdateRemainTime()
  self._timerHandle = Timer:NewIns(5, 0)
  self._timerHandle:AddListener(self._UpdateRemainTime, self)
  self._timerHandle:Start()
  self._canTakeReward = false
  self._bIsFinalRewarded = false
  self._phaseIndex = 0
  local initIndex = 1
  if Module.Quest.Field:IsUnlockConditionFulfilled() then
    if Server.QuestServer:IsQuestRewarded({
      self._lineInfo._finalQuestID
    }) then
      initIndex = 3
      self._bIsFinalRewarded = true
    else
      initIndex = 2
    end
  else
    initIndex = 1
  end
  self:_UpdateGoalByIndex(initIndex)
  self._bIsShowOvertime = self._phaseIndex == 3
  local prevOvertimveState = Module.Quest.Field:GetIsShowSeasonOvertime()
  if prevOvertimveState ~= self._bIsShowOvertime then
    Module.Quest.Field:SetIsShowSeasonOvertime(self._bIsShowOvertime)
    Module.Quest.Field:SetIsPlayingSeasonMusic(false)
  end
  if self._bIsShowOvertime then
    self._wtCommonBg:Collapsed()
    self._wtOvertimeBg:Visible()
  else
    self._wtCommonBg:Visible()
    self._wtOvertimeBg:Collapsed()
  end
  self._wtEntranceMain:SetBgImg(self._lineInfo._seasonQuestGuideImg1.AssetPathName)
  self._wtEntranceCollection:SetBgImg(self._lineInfo._seasonQuestGuideImg2.AssetPathName)
  self._wtEntranceFactContract:SetBgImg(self._lineInfo._seasonQuestGuideImg3.AssetPathName)
  local seasonLevel = Server.RoleInfoServer.seasonLevel
  local openLevel = self._lineInfo.openLevel
  if seasonLevel >= openLevel then
    self:_SetIsLocked(false, openLevel)
    self._wtEntranceMain:InitInfo(self._lineInfo)
    self._wtEntranceCollection:InitInfo(true, self._lineInfo)
    self._wtEntranceFactContract:InitInfo(false, self._lineInfo)
  else
    self:_SetIsLocked(true, openLevel)
  end
  self._wtEmptyCanvas:Collapsed()
  self._wtNormalCanvas:Visible()
  self:_AddListeners()
  self:_RefreshInvestigationProgress()
  if self._wtInvestigationReddot == nil then
    local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Quest, "InvestigationBoard")
    if data then
      self._wtInvestigationReddot = Module.ReddotTrie:RegisterStaticReddotDot(self._wtInvestigationBtn, {
        {reddotData = data}
      })
    end
  end
  if IsHD() then
    self:_EnableGamepad()
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 197-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:OnShow]
QuestSeasonMainPanel.OnShow = function(self)
end

-- Original source @QuestSeasonMainPanel.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_AddListeners]
QuestSeasonMainPanel.AddListeners = function(self)
  self:AddLuaEvent(Server.QuestServer.Events.evtInvestigationBoardUnlockChanged, self._RefreshInvestigationProgress, self)
end

-- Original source @QuestSeasonMainPanel.lua, lines 204-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:OnHide]
QuestSeasonMainPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self._wtItemIcon:BindCustomOnClicked(nil, nil)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtEmptySlot)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtConditionList)
  if IsHD() then
    self:_DisableGamepad()
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 214-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:OnClose]
QuestSeasonMainPanel.OnClose = function(self)
  if self._wtInvestigationReddot then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self._wtInvestigationReddot)
    self._wtInvestigationReddot = nil
  end
  if IsHD() then
    Facade.UIManager:ClearSubUIByParent(self, self._wtEmptySlot)
    Facade.UIManager:ClearSubUIByParent(self, self._wtConditionList)
  else
    Facade.UIManager:RemoveSubUIByParent(self, self._wtEmptySlot)
    Facade.UIManager:RemoveSubUIByParent(self, self._wtConditionList)
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 230-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_UpdateRemainTime]
QuestSeasonMainPanel.UpdateRemainTime = function(self)
  if self._lineInfo == nil then
    return
  end
  local remainTime = self._lineInfo:GetSeasonTimeDelta()
  if remainTime <= 0 then
    self._wtSeasonRemainTime:SetText(string.format(Module.Quest.Config.Loc.QuestSeasonRemainTimeOver))
    return
  end
  local str = ""
  local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(remainTime)
  if 0 < day then
    str = string.format(Module.Quest.Config.Loc.TaskLineRefreshTimeSimpleDay, day)
  elseif 0 < hour then
    str = string.format(Module.Quest.Config.Loc.TaskLineRefreshTimeSimpleHour, hour)
  elseif 0 < min then
    str = string.format(Module.Quest.Config.Loc.TaskLineRefreshTimeMin, 0 < sec and min + 1 or min)
  else
    str = string.format(Module.Quest.Config.Loc.TaskLineRefreshTimeMin, 1)
  end
  self._wtSeasonRemainTime:SetText(string.format(Module.Quest.Config.Loc.QuestSeasonRemainTime) .. str)
end

-- Original source @QuestSeasonMainPanel.lua, lines 258-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_UpdateGoalByIndex]
QuestSeasonMainPanel.UpdateGoalByIndex = function(self, index)
  if self._phaseIndex == index then
    return
  end
  if index == 1 then
    self._wtItemPanel:Collapsed()
    self._wtItemPanelIcon:SelfHitTestInvisible()
    self._wtGoalBtnLeft:Collapsed()
    self._wtGoalBtnRight:Visible()
    self._wtGoalTitleText:SetText(Module.Quest.Config.Loc.QuestSeasonMainTitle1)
    self._wtGoalText:SetText(Module.Quest.Config.Loc.QuestSeasonMainPhase1)
    self:SetColor(0)
  elseif index == 2 then
    self._wtItemPanel:Visible()
    self._wtItemPanelIcon:Collapsed()
    self._wtGoalBtnLeft:Visible()
    self._wtGoalBtnRight:Visible()
    local finalQuest = Server.QuestServer:GetQuestInfoById(self._lineInfo._finalQuestID)
    if finalQuest then
      self._wtItemIcon:InitItem(finalQuest:GetRewardList()[1])
      self._wtItemIcon:UnsetAlreadyGetState()
      self._wtItemIcon:ClearIVAnimation()
      if Server.QuestServer:IsQuestRewarded({
        self._lineInfo._finalQuestID
      }) then
        self._wtItemIcon:SetAlreadyGetState()
        self._bIsFinalRewarded = true
      end
    end
    self._wtGoalTitleText:SetText(Module.Quest.Config.Loc.QuestSeasonMainTitle1)
    self._wtGoalText:SetText(Module.Quest.Config.Loc.QuestSeasonMainPhase2)
    self:SetColor(0)
  elseif index == 3 then
    self._wtItemPanel:Visible()
    self._wtItemPanelIcon:Collapsed()
    self._wtGoalBtnLeft:Visible()
    self._wtGoalBtnRight:Collapsed()
    local overtimeReward = Module.Quest.Field:GetRewardInfoById(self._lineInfo._overTimeRewardID)
    if overtimeReward then
      self._wtItemIcon:InitItem(ItemBase:New(overtimeReward.id, overtimeReward.num))
      self._wtItemIcon:UnsetAlreadyGetState()
      if Server.QuestServer._bIsTakeOvertimeReward then
        self._wtItemIcon:SetAlreadyGetState()
      elseif Server.QuestServer:IsAllConditionCompeleted(self._lineInfo._overConditionList) and self._bIsFinalRewarded == true then
        self._wtItemIcon:PlayIVAnimation("WBP_CommonItemTemplate_in_special_01", 0, EUMGSequencePlayMode.Forward, 1, true)
        self._canTakeReward = true
      end
    else
      logerror("[QuestSeasonMainPanel] Can't Find Overtime Reward Info")
    end
    self._wtGoalTitleText:SetText(Module.Quest.Config.Loc.QuestSeasonMainTitle2)
    self._wtGoalText:SetText(Module.Quest.Config.Loc.QuestSeasonMainPhase3)
    self:SetColor(1)
  end
  self._phaseIndex = index
  self:_SetCarouselBtn(index)
  self:_SetConditionByIndex(index)
  self:PlayWidgetAnim(self.WBP_SeasonalTasks_Main_Switch)
end

-- Original source @QuestSeasonMainPanel.lua, lines 328-344.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:Imp_OnMouseWheel]
QuestSeasonMainPanel.Imp_OnMouseWheel = function(self, inGeometry, inGestureEvent)
  local absolutePosition = inGestureEvent:GetScreenSpacePosition()
  local lineCanvasGeo = self._wtRightPanel:GetCachedGeometry()
  local localPosition = UE.SlateBlueprintLibrary.AbsoluteToLocal(lineCanvasGeo, absolutePosition)
  self._lineBorderSize = lineCanvasGeo:GetLocalSize()
  local touchBox = FBox2D(FVector2D(0, 0), self._lineBorderSize)
  if touchBox:IsInside(localPosition) then
    local delta = UKismetInputLibrary.PointerEvent_GetWheelDelta(inGestureEvent)
    if 0 < delta then
      self:_TurnLeft()
    else
      self:_TurnRight()
    end
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 346-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_TurnLeft]
QuestSeasonMainPanel.TurnLeft = function(self)
  local index = self._phaseIndex - 1
  if index < 1 then
    index = 1
  end
  self:_UpdateGoalByIndex(index)
end

-- Original source @QuestSeasonMainPanel.lua, lines 354-360.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_TurnRight]
QuestSeasonMainPanel.TurnRight = function(self)
  local index = self._phaseIndex + 1
  if 3 < index then
    index = 3
  end
  self:_UpdateGoalByIndex(index)
end

-- Original source @QuestSeasonMainPanel.lua, lines 366-368.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_OnTabClicked]
QuestSeasonMainPanel.OnTabClicked = function(self, index)
  self:_UpdateGoalByIndex(index)
end

-- Original source @QuestSeasonMainPanel.lua, lines 370-378.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_SetCarouselBtn]
QuestSeasonMainPanel.SetCarouselBtn = function(self, index)
  for i, value in ipairs(self._wtCarouselBtnList) do
    if index == i then
      value:SetIsEnabledStyle(false)
    else
      value:SetIsEnabledStyle(true)
    end
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 380-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_OnInvestigationBtnClicked]
QuestSeasonMainPanel.OnInvestigationBtnClicked = function(self)
  Module.Quest:OpenSeasonInvestigationEntry()
end

-- Original source @QuestSeasonMainPanel.lua, lines 384-390.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_RefreshInvestigationProgress]
QuestSeasonMainPanel.RefreshInvestigationProgress = function(self)
  local boardData = Server.QuestServer:GetInvestigationBoardData()
  if not boardData then
    return
  end
  local unlocked, total = boardData:GetProgressCount()
  local v = unlocked / total
  self._wtInvestigationProgressText:SetText(string.format("%.0f%%", v * 100))
end

-- Original source @QuestSeasonMainPanel.lua, lines 393-437.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_SetConditionByIndex]
QuestSeasonMainPanel.SetConditionByIndex = function(self, index)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtConditionList)
  if index == 1 then
    self:_UpdateConditionItems(self._lineInfo._unLockConditionList)
  elseif index == 2 then
    local finalQuest = Server.QuestServer:GetQuestInfoById(self._lineInfo._finalQuestID)
    if finalQuest then
      local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.QuestSeasonConditionItem, self._wtConditionList, nil, Module.Quest.Config.Loc.QuestSeasonFinalMissionCondition)
      local condWidget = getfromweak(uiIns)
      if condWidget then
        if Server.QuestServer:IsQuestRewarded({
          self._lineInfo._finalQuestID
        }) then
          condWidget:SetProgress(1, 1)
        else
          condWidget:SetProgress(0, 1)
        end
        condWidget:SetHideDecoLine(true)
      end
    end
  elseif index == 3 then
    local finalQuest = Server.QuestServer:GetQuestInfoById(self._lineInfo._finalQuestID)
    if finalQuest then
      local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.QuestSeasonConditionItem, self._wtConditionList, nil, Module.Quest.Config.Loc.QuestSeasonFinalMissionConditionOvertime)
      local condWidget = getfromweak(uiIns)
      if condWidget then
        if Server.QuestServer:IsQuestRewarded({
          self._lineInfo._finalQuestID
        }) then
          condWidget:SetProgress(1, 1)
        else
          condWidget:SetProgress(0, 1)
        end
        condWidget:SetHideDecoLine(false)
      end
    end
    self:_UpdateConditionItems(self._lineInfo._overConditionList)
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 439-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_UpdateConditionItems]
QuestSeasonMainPanel.UpdateConditionItems = function(self, conditionList)
  local sortedList = {}
  for index, param in pairs(conditionList) do
    sortedList[param.order] = {key = index, value = param}
  end
  local lastWidget
  for index, value in pairs(sortedList) do
    if value.key ~= 0 then
      local uiIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.QuestSeasonConditionItem, self._wtConditionList, nil, value.value.desc)
      local condWidget = getfromweak(uiIns)
      if condWidget then
        condWidget:SetProgressByType(value.key, value.value)
        lastWidget = condWidget
        condWidget:SetHideDecoLine(false)
      end
    end
  end
  lastWidget:SetHideDecoLine(true)
end

-- Original source @QuestSeasonMainPanel.lua, lines 460-464.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_SetIsLocked]
QuestSeasonMainPanel.SetIsLocked = function(self, bisLocked, openLevel)
  self._wtEntranceMain:SetIsLocked(bisLocked, openLevel)
  self._wtEntranceCollection:SetIsLocked(bisLocked, openLevel)
  self._wtEntranceFactContract:SetIsLocked(bisLocked, openLevel)
end

-- Original source @QuestSeasonMainPanel.lua, lines 466-468.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_ShowTutorial]
QuestSeasonMainPanel.ShowTutorial = function(self, bIsChecked)
  Module.Quest:OpenSeasonalQuestTutorial(Module.Quest.Config.EQuestSeasonGuideType.Main, nil)
end

-- Original source @QuestSeasonMainPanel.lua, lines 470-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_OnGoalClicked]
QuestSeasonMainPanel.OnGoalClicked = function(self)
  if self._phaseIndex == 2 then
    self._wtItemIcon:_DefaultOnClicked(false)
    if IsHD() then
      WidgetUtil.SetUserFocusToWidget(self._wtItemIcon, false)
    end
  elseif self._phaseIndex == 3 then
    if Server.QuestServer:IsAllConditionCompeleted(self._lineInfo._overConditionList) and not Server.QuestServer._bIsTakeOvertimeReward and self._bIsFinalRewarded then
      local function fcallback()
        local overtimeReward = Module.Quest.Field:GetRewardInfoById(self._lineInfo._overTimeRewardID)
        
        if overtimeReward then
          local item = ItemBase:New(overtimeReward.id, overtimeReward.num)
          Module.Reward:OpenRewardPanel(Module.Quest.Config.Loc.QuestSeasonOvertimeReward, nil, {item}, nil, false, false, true)
        end
        self._wtItemIcon:SetAlreadyGetState()
        self._wtItemIcon:StopIVAnimation("WBP_CommonItemTemplate_in_special_01")
      end
      
      Server.QuestServer:GetOvertimeReward(fcallback)
      if self._PressTakeReward then
        self:RemoveInputActionBinding(self._PressTakeReward)
        self._PressTakeReward = nil
      end
      Module.CommonBar:RecoverBottomBarInputSummaryList()
    else
      self._wtItemIcon:_DefaultOnClicked(false)
      if IsHD() then
        WidgetUtil.SetUserFocusToWidget(self._wtItemIcon, false)
      end
    end
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 514-536.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_EnableGamepad]
QuestSeasonMainPanel.EnableGamepad = function(self)
  self._wtNavGroup1 = WidgetUtil.RegisterNavigationGroup(self._wtCanvasPanel, self, "Hittest")
  if self._wtNavGroup1 then
    self._wtNavGroup1:AddNavWidgetToArray(self._wtEntranceMain)
    self._wtNavGroup1:AddNavWidgetToArray(self._wtEntranceCollection)
    self._wtNavGroup1:AddNavWidgetToArray(self._wtEntranceFactContract)
    self._wtNavGroup1:AddNavWidgetToArray(self._wtInvestigationBtn)
    self._wtNavGroup1:SetAnalogCursorStickySlowdownFactor(1.0)
  end
  self._wtNavGroup2 = WidgetUtil.RegisterNavigationGroup(self._wtTutorialBtn, self, "Hittest")
  if self._wtNavGroup2 then
    self._wtNavGroup2:AddNavWidgetToArray(self._wtTutorialBtn)
  end
  self._wtNavGroup3 = WidgetUtil.RegisterNavigationGroup(self._wtItemPanel, self, "Hittest")
  if self._wtNavGroup3 then
    self._wtNavGroup3:AddNavWidgetToArray(self._wtItemIcon)
  end
  self:_InitShortcuts()
  WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup1)
end

-- Original source @QuestSeasonMainPanel.lua, lines 538-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_DisableGamepad]
QuestSeasonMainPanel.DisableGamepad = function(self)
  WidgetUtil.RemoveNavigationGroup(self)
  self._wtNavGroup1 = nil
  self._wtNavGroup2 = nil
  self:_RemoveShortcuts()
end

-- Original source @QuestSeasonMainPanel.lua, lines 545-563.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_InitShortcuts]
QuestSeasonMainPanel.InitShortcuts = function(self)
  if self._canTakeReward then
    if self._PressTakeReward == nil then
      self._PressTakeReward = self:AddInputActionBinding("QuestSeason_GetOvertimeReward", EInputEvent.IE_Pressed, self._OnOvertimeClicked, self, EDisplayInputActionPriority.UI_Stack)
    end
    Module.CommonBar:SetBottomBarTempInputSummaryList({
      {
        actionName = "QuestSeason_GetOvertimeReward",
        func = nil,
        caller = self,
        bUIOnly = true,
        bHideIcon = false
      }
    }, false, true)
  end
  if self._ScrollAction == nil then
    self._ScrollAction = self:AddAxisInputActionBinding("Common_Right_X", self._SetScrollOffsetX, self, EDisplayInputActionPriority.UI_Stack)
    self._wtKeyIcon:InitKeyIcon("Common_Right_X")
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 565-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_SetScrollOffsetX]
QuestSeasonMainPanel.SetScrollOffsetX = function(self, inValue)
  if self._delayHandle ~= nil then
    return
  end
  if inValue < 0 then
    self:_TurnLeft()
    self._delayHandle = Timer.DelayCall(0.3, self._ClearTimerHandle, self)
  elseif 0 < inValue then
    self:_TurnRight()
    self._delayHandle = Timer.DelayCall(0.3, self._ClearTimerHandle, self)
  end
end

-- Original source @QuestSeasonMainPanel.lua, lines 581-583.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_ClearTimerHandle]
QuestSeasonMainPanel.ClearTimerHandle = function(self)
  self._delayHandle = nil
end

-- Original source @QuestSeasonMainPanel.lua, lines 585-592.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonMainPanel][string:_RemoveShortcuts]
QuestSeasonMainPanel.RemoveShortcuts = function(self)
  if self._PressTakeReward then
    self:RemoveInputActionBinding(self._PressTakeReward)
    self._PressTakeReward = nil
  end
  Module.CommonBar:RecoverBottomBarInputSummaryList()
end

return QuestSeasonMainPanel
