-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView
-- Debug sources: @ShopChooseDepartmentView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopChooseDepartmentView = {}

-- Original source @ShopChooseDepartmentView.lua, lines 10-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:Ctor]
ShopChooseDepartmentView.Ctor = function(self)
  self._wtShopChooseMerchantScrollBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox_merchant", self.OnGetMerchantItemCount, self.OnProcessMerchantItemWidget)
  self._wtTaskChooseLinePanel = self:Wnd("TaskPanel", UIWidgetBase)
  self._wtChapterScrollBox = UIUtil.WndScrollGridBox(self, "wChapterScrollBox", self.OnGetTaskItemCount, self.OnProcessTaskItemWidget)
  self._wtCanvasPanel = self:Wnd("CanvasPanel_0", UIWidgetBase)
  if DFHD_LUA == 0 then
    Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.DefaultSecondary)
  else
    logerror("出问题！ShopChooseDepartmentView 文件在PC端打开！")
  end
  self._PLAY_SHOW_ANIM_MAX_COUNT = 5
  self._CELL_ROW_COUNT = 1
  self._animStartDelayTime = self.BP_merchantInStartDelay or 0.05
  self._animDeltaTime = self.BP_merchantInDelta or 0.05
  self._showAnimFinishList = {}
  self._hideAnimFinishList = {}
  self._curSelectTab = EDepartmentType.Quest
end

-- Original source @ShopChooseDepartmentView.lua, lines 46-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnInitExtraData]
ShopChooseDepartmentView.OnInitExtraData = function(self, selectTabIndex, questType)
  self._curSelectTab = Module.Shop.Field:GetCurSelectedDepartmentType()
  if selectTabIndex and selectTabIndex ~= self._curSelectTab then
    Module.Shop.Field:SetCurSelectedDepartmentType(selectTabIndex)
    self._curSelectTab = selectTabIndex
  end
  self._merchantIdList = Server.ShopServer:GetMerchantIdList()
  self:_UpdateTaskChapter(questType)
  self._wtChapterScrollBox:SetScrollOffset(0, false, true, 15)
end

-- Original source @ShopChooseDepartmentView.lua, lines 62-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:_UpdateTaskChapter]
ShopChooseDepartmentView.UpdateTaskChapter = function(self, questType)
  self._questType = setdefault(questType, QuestType.Mission)
  self._questLineChapInfos = {}
  local questLineInfos = Server.QuestServer:GetQuestLineInfosByQuestType(self._questType)
  for _, lineInfo in ipairs(questLineInfos) do
    if lineInfo:IsLineOpend() or lineInfo.bUnopenShow then
      table.insert(self._questLineChapInfos, lineInfo)
    end
  end
  self._PLAY_SHOW_ANIM_MAX_COUNT = #self._questLineChapInfos
end

-- Original source @ShopChooseDepartmentView.lua, lines 74-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnShowBegin]
ShopChooseDepartmentView.OnShowBegin = function(self)
  self:AddLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self.OnMerchantDataFresh, self)
  self:AddLuaEvent(Server.ShopServer.Events.evtTimeChangeFresh, self.OnTimeChangeFresh, self)
  self:AddLuaEvent(Server.QuestServer.Events.evtLockedQuestLineOpen, self._OnLockedQuestLineOpen, self)
  Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyTopBar_0)
  Module.Guide:RemoveGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyTopBar_1)
  if Module.LobbySOLChallenge:CheckInSOLChallengeMode() then
    self:InitSOLChallengeGroupTab()
  else
    self:InitGroupTab()
  end
  self._showAnimFinishList = {}
  self._hideAnimFinishList = {}
  self:_FreshMerchantDataList()
  Server.ShopServer:FreshMerchantsOnly(CreateCallBack(function(self)
    self:_FreshMerchantDataList()
  end, self))
  if Module.Guide:IsNewPlayerGuiding() then
    self.oriOffset = self._wtChapterScrollBox:GetScrollOffset()
    self._wtChapterScrollBox:Event("OnUserScrolled", self.OnScrollBoxScrolled, self)
    self._wtChapterScrollBox:SetAllowOverscroll(false)
  else
    self._wtChapterScrollBox:Event("OnUserScrolled", nil, nil)
    self._wtChapterScrollBox:SetAllowOverscroll(true)
  end
  self:SwitchDepartment(self._curSelectTab)
  Server.QuestServer:GetQuestLineSeasonDataReq()
  self:ScrollToMerchantReddot()
  local arenaMode = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
  if arenaMode ~= nil then
    self:SetArenaPosition(arenaMode)
  end
end

-- Original source @ShopChooseDepartmentView.lua, lines 127-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnShow]
ShopChooseDepartmentView.OnShow = function(self)
  if self._curSelectTab == EDepartmentType.Quest then
    Server.TipsRecordServer:SetBoolean(Server.TipsRecordServer.keys.GuideDepartmentOpened, true)
    self:_OpenQusetOpenPanel()
  elseif self._curSelectTab == EDepartmentType.Shop then
  end
end

-- Original source @ShopChooseDepartmentView.lua, lines 135-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnHideBegin]
ShopChooseDepartmentView.OnHideBegin = function(self)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtMerchantDataChanged, self.OnMerchantDataFresh)
  self:RemoveLuaEvent(Server.ShopServer.Events.evtTimeChangeFresh, self.OnTimeChangeFresh)
  self:RemoveLuaEvent(Server.QuestServer.Events.evtLockedQuestLineOpen)
  self._showAnimFinishList = {}
  self._hideAnimFinishList = {}
  self.bHideProcess = true
  self._wtShopChooseMerchantScrollBox:RefreshVisibleItems()
  self._wtChapterScrollBox:RefreshVisibleItems()
  Module.Shop.Field:SetCurSelectedDepartmentType(self._curSelectTab)
  if Module.Quest:GetToDetailFromSource() ~= Module.Quest.Config.EEnterToDetailType.Chapter then
    Server.QuestServer.Events.evtQuestExitDetailView:Invoke()
    loginfo("ShopChooseDepartmentView:OnHide Clear")
  end
  if self._seasonPanel then
    Facade.UIManager:RemoveSubUI(self, UIName2ID.QuestSeasonMainPanel, self._seasonPanel)
    self._seasonPanel = nil
  end
end

-- Original source @ShopChooseDepartmentView.lua, lines 158-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnClose]
ShopChooseDepartmentView.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtCanvasPanel)
  self._merchantIdList = {}
  self._questLineChapInfos = {}
  self._wtShopChooseMerchantScrollBox:RefreshAllItems()
  self._wtChapterScrollBox:RefreshAllItems()
end

-- Original source @ShopChooseDepartmentView.lua, lines 166-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:InitGroupTab]
ShopChooseDepartmentView.InitGroupTab = function(self)
  Module.CommonBar:RegStackUITopBarTitle(self, Module.Shop.Config.Loc.DepartmentTitle)
  local reddotTrieRegItemList = {
    [1] = {
      uiNavId = UIName2ID.TopBar,
      reddotDataConfigWithStyleList = {
        {
          obType = EReddotTrieObserverType.Quest,
          key = "TakeAndReward"
        }
      }
    },
    [2] = {
      uiNavId = UIName2ID.TopBar,
      reddotDataConfigWithStyleList = {
        {
          obType = EReddotTrieObserverType.Quest,
          key = "TakeAndRewardSeason"
        }
      }
    },
    [3] = {
      uiNavId = UIName2ID.TopBar,
      reddotDataConfigWithStyleList = {
        {
          obType = EReddotTrieObserverType.Shop,
          key = ""
        }
      }
    }
  }
  local topTabGroupRegInfo = {
    tabTxtList = {
      Module.Quest.Config.Loc.quest,
      Module.Quest.Config.Loc.QuestSeason,
      Module.Shop.Config.Loc.MerchantTitle
    },
    imgPathList = Module.Shop.Config.DepartmentImgList,
    fCallbackIns = SafeCallBack(self._OnTabChanged, self),
    defalutIdx = self._curSelectTab,
    tabGroupSize = FVector2D(1904, 96),
    tabSpaceMargin = FMargin(0, 0, 16, 0),
    bTriggerCallback = true,
    bNewReddotTrie = true,
    reddotTrieRegItemList = reddotTrieRegItemList,
    lockDataList = {
      {},
      {
        firstLockID = SwitchSystemID.SwitchSystemSeasonTask
      },
      {}
    }
  }
  Module.CommonBar:RegStackUITopBarTabGroupRegInfo(self, topTabGroupRegInfo)
end

-- Original source @ShopChooseDepartmentView.lua, lines 206-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:InitSOLChallengeGroupTab]
ShopChooseDepartmentView.InitSOLChallengeGroupTab = function(self)
  logwarning("ShopChooseDepartmentView:InitSOLChallengeGroupTab()")
  local tab = Module.IrisSafeHouse.Config.MobileSOLChallengeMainPanelTabInfo[2]
  if tab then
    Module.CommonBar:RegStackUITopBarTitle(self, tab.name)
  end
  self:_OnTabChanged(self._curSelectTab)
end

-- Original source @ShopChooseDepartmentView.lua, lines 216-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:SwitchDepartment]
ShopChooseDepartmentView.SwitchDepartment = function(self, selectTabIndex)
  if selectTabIndex == EDepartmentType.Shop then
    self._wtShopChooseMerchantScrollBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtTaskChooseLinePanel:SetVisibility(ESlateVisibility.Collapsed)
    if self._seasonPanel then
      Facade.UIManager:RemoveSubUI(self, UIName2ID.QuestSeasonMainPanel, self._seasonPanel)
      self._seasonPanel = nil
    end
    self._hideAnimFinishList = {}
    self._showAnimFinishList = {}
    self._wtShopChooseMerchantScrollBox:RefreshVisibleItems()
    Module.Shop.Config.evtShopChooseOpenFinish:Invoke()
  elseif selectTabIndex == EDepartmentType.Quest then
    self:_UpdateTaskChapter()
    self._wtShopChooseMerchantScrollBox:SetVisibility(ESlateVisibility.Collapsed)
    if self._seasonPanel then
      Facade.UIManager:RemoveSubUI(self, UIName2ID.QuestSeasonMainPanel, self._seasonPanel)
      self._seasonPanel = nil
    end
    self._wtTaskChooseLinePanel:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._wtChapterScrollBox:RefreshVisibleItems()
  elseif selectTabIndex == EDepartmentType.QuestSeason then
    self._wtShopChooseMerchantScrollBox:SetVisibility(ESlateVisibility.Collapsed)
    self._wtTaskChooseLinePanel:SetVisibility(ESlateVisibility.Collapsed)
    local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.QuestSeasonMainPanel, self._wtCanvasPanel)
    local uiIns = getfromweak(weakUIIns)
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(uiIns)
    if not canvasSlot then
      return
    end
    local commonAnchor = FAnchors()
    local commonOffset = FMargin(0, 0, 0, 0)
    commonAnchor.Minimum = LuaGlobalConst.TOP_LEFT_VECTOR
    commonAnchor.Maximum = LuaGlobalConst.BOTTOM_RIGHT_VECTOR
    canvasSlot:SetAnchors(commonAnchor)
    canvasSlot:SetOffsets(commonOffset)
    self._seasonPanel = instanceId
  end
  Module.Shop.Config.evtSelectedDepartmentIdChanged:Invoke(selectTabIndex)
end

-- Original source @ShopChooseDepartmentView.lua, lines 257-266.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:_OnTabChanged]
ShopChooseDepartmentView.OnTabChanged = function(self, curActiveIndex, lastActiveIndex)
  if self._curSelectTab ~= curActiveIndex then
    self._curSelectTab = curActiveIndex
    self:SwitchDepartment(self._curSelectTab)
    if self._curSelectTab == EDepartmentType.Quest then
      self._wtChapterScrollBox:ScrollToStart(false, false, 0)
    end
  end
end

-- Original source @ShopChooseDepartmentView.lua, lines 268-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnGetMerchantItemCount]
ShopChooseDepartmentView.OnGetMerchantItemCount = function(self)
  local count = #self._merchantIdList
  return count
end

-- Original source @ShopChooseDepartmentView.lua, lines 273-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnGetTaskItemCount]
ShopChooseDepartmentView.OnGetTaskItemCount = function(self)
  return #self._questLineChapInfos
end

-- Original source @ShopChooseDepartmentView.lua, lines 277-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnProcessMerchantItemWidget]
ShopChooseDepartmentView.OnProcessMerchantItemWidget = function(self, position, itemWidget)
  loginfo("ShopChooseMerchantView:OnProcessMerchantItemWidget", position, itemWidget)
  local mid = self._merchantIdList[position + 1]
  if mid then
    self._curSelectedIndex = position
    itemWidget:FreshMerchantByMid(mid)
    local rowIdx = position / self._CELL_ROW_COUNT
    if self.bHideProcess then
      if rowIdx < self._PLAY_SHOW_ANIM_MAX_COUNT and not self._showAnimFinishList[position] then
        itemWidget:PlayHideAni(rowIdx * self._animDeltaTime + self._animStartDelayTime)
        self._showAnimFinishList[position] = true
      end
    elseif rowIdx < self._PLAY_SHOW_ANIM_MAX_COUNT and not self._hideAnimFinishList[position] then
      itemWidget:PlayShowAni(rowIdx * self._animDeltaTime + self._animStartDelayTime)
      self._hideAnimFinishList[position] = true
    end
    local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.merchantId)
    if specGuideItemInfo and mid == tonumber(specGuideItemInfo[1]) then
      Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyShopChoose, itemWidget)
    end
  else
    logwarning("Missing type info for position", position)
  end
end

-- Original source @ShopChooseDepartmentView.lua, lines 313-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnProcessTaskItemWidget]
ShopChooseDepartmentView.OnProcessTaskItemWidget = function(self, position, itemWidget)
  local idx = position + 1
  itemWidget:SetQuestLineChapInfo(idx, self._questLineChapInfos[idx])
  if idx <= self._PLAY_SHOW_ANIM_MAX_COUNT then
    itemWidget:PlayShowAni(self._animStartDelayTime + (idx - 1) * self._animDeltaTime)
  end
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.questChapter)
  if specGuideItemInfo and itemWidget:GetIndex() == tonumber(specGuideItemInfo[1]) then
    Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyQuestChapter, itemWidget._wtQuestChapButton)
  end
  local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.questChapter2)
  if specGuideItemInfo and itemWidget:GetIndex() == tonumber(specGuideItemInfo[1]) then
    Module.Guide:AddGuideWidgetProxy(Module.Guide.Config.EGuideProxyWidget.guideProxyQuestChapter2, itemWidget._wtQuestChapButton)
  end
end

-- Original source @ShopChooseDepartmentView.lua, lines 341-358.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:ScrollToMerchantReddot]
ShopChooseDepartmentView.ScrollToMerchantReddot = function(self)
  if self._merchantIdList then
    local data2 = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Shop, "DoRaffle")
    for idx, id in ipairs(self._merchantIdList) do
      local key = string.format("NewUnlock_Merchant%s", id)
      local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Shop, key)
      if data and data:GetReddotFlag() then
        self._wtShopChooseMerchantScrollBox:ScrollToItem(idx - 1, true, true, 10, 0, false)
        return
      end
    end
    if data2 and data2:GetReddotFlag() then
      self._wtShopChooseMerchantScrollBox:ScrollToItem(Module.Shop.Config.ResearchMerchantId - 1, true, true, 10, 0, false)
      return
    end
    self._wtShopChooseMerchantScrollBox:SetScrollOffset(0, false, true, 15)
  end
end

-- Original source @ShopChooseDepartmentView.lua, lines 364-366.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnMerchantDataFresh]
ShopChooseDepartmentView.OnMerchantDataFresh = function(self)
  self:_FreshMerchantDataList()
end

-- Original source @ShopChooseDepartmentView.lua, lines 368-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:_OnLockedQuestLineOpen]
ShopChooseDepartmentView.OnLockedQuestLineOpen = function(self, questLineInfos)
  self:_UpdateTaskChapter()
  self._wtChapterScrollBox:RefreshVisibleItems()
end

-- Original source @ShopChooseDepartmentView.lua, lines 373-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:_FreshMerchantDataList]
ShopChooseDepartmentView.FreshMerchantDataList = function(self)
  self._merchantIdList = Server.ShopServer:GetMerchantIdList()
  self.bHideProcess = false
  self._wtShopChooseMerchantScrollBox:RefreshVisibleItems()
end

-- Original source @ShopChooseDepartmentView.lua, lines 379-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:_OpenQusetOpenPanel]
ShopChooseDepartmentView.OpenQusetOpenPanel = function(self)
  local newlyOpenLineInfos = Module.Quest:PopNewlyOpenQuestLine()
  if newlyOpenLineInfos and 0 < #newlyOpenLineInfos then
    for _, newlyOpenQuestLine in ipairs(newlyOpenLineInfos) do
      local title = Module.Quest.Config.Loc.showQuestLineSucc
      local nameBgStyle = 0
      if newlyOpenQuestLine.bUnopenShow then
        title = Module.Quest.Config.Loc.openQuestLineSucc
        nameBgStyle = 1
      end
      Module.Reward:OpenSyetemOpenPanel(title, newlyOpenQuestLine.lineName, newlyOpenQuestLine.lineCover, CreateCallBack(self._OpenQusetOpenPanel, self), newlyOpenQuestLine)
    end
    Module.Quest:ResetNewlyOpenQuestLine()
  end
end

-- Original source @ShopChooseDepartmentView.lua, lines 402-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopChooseDepartmentView][string:OnScrollBoxScrolled]
ShopChooseDepartmentView.OnScrollBoxScrolled = function(self)
  if self._curSelectTab == EDepartmentType.Quest then
    if Module.Guide:IsNewPlayerGuiding() then
      self._wtChapterScrollBox:SetScrollOffset(self.oriOffset)
    else
      self._wtChapterScrollBox:SetAllowOverscroll(true)
      self._wtChapterScrollBox:Event("OnUserScrolled", nil, nil)
    end
  end
end

return ShopChooseDepartmentView
