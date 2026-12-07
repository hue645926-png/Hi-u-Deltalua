-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub
-- Debug sources: @QuestSeasonEntranceSub.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestSeasonEntranceSub = {}

-- Original source @QuestSeasonEntranceSub.lua, lines 11-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub][string:Ctor]
QuestSeasonEntranceSub.Ctor = function(self)
  self._wtTitleText = self:Wnd("DFTextBlock_55", UITextBlock)
  self._wtProgressText = self:Wnd("DFTextBlock_112", UITextBlock)
  self._wtTipText = self:Wnd("DFTextBlock", UITextBlock)
  self._wtLockPanel = self:Wnd("WBP_SlotCompMaskLock", UIWidgetBase)
  self._wtContentPanel = self:Wnd("DFCanvas_Content", UIWidgetBase)
  self._wtBtn = self:Wnd("DFBtn", UIButton)
  if self._wtBtn then
    self._wtBtn:Event("OnClicked", self._OnButtonClicked, self)
  end
  self._wtBgImg = self:Wnd("DFImage_Icon", UIImage)
  self._bisCollection = nil
  self._collectorData = nil
  self._bIsLocked = nil
  self._openLevel = nil
end

-- Original source @QuestSeasonEntranceSub.lua, lines 33-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub][string:OnHide]
QuestSeasonEntranceSub.OnHide = function(self)
  self:RemoveAllLuaEvent()
  if self.curReddotProxy ~= nil then
    Module.ReddotTrie:UnRegisterDynamicReddot(EReddotTrieObserverType.Quest, EQuestDynamicDataType.EQuestSeasonReddot, self.curReddotProxy)
    self.curReddotProxy = nil
  end
end

-- Original source @QuestSeasonEntranceSub.lua, lines 41-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub][string:InitInfo]
QuestSeasonEntranceSub.InitInfo = function(self, bisCollection, lineInfo)
  self._bisCollection = bisCollection
  if bisCollection then
    self._wtTitleText:SetText(Module.Quest.Config.Loc.QuestSeasonCollection)
    self._collectorData = Server.QuestServer:GetCollectorDataInfo()
    if self._collectorData then
      local finish = self._collectorData:GetCollectorProgress()
      local total = 0
      local goal = QuestLogic.GetCollectorGoalByStage()
      for key, value in pairs(lineInfo._overConditionList) do
        if key == Server.QuestServer.EQuestSeasonConditionType.Collection then
          total = value.param
          break
        end
      end
      self._wtProgressText:SetText(string.format(Module.Quest.Config.Loc.QuestSeasonContractProgress, finish, goal))
      if finish >= total then
        self._wtTipText:Collapsed()
      else
        self:_OnRefreshTimePanel()
        self:AddLuaEvent(Server.QuestServer.Events.evtQuestSeasonCollectorTimeRefresh, self._OnRefreshTimePanel, self)
      end
    else
      logerror("QuestSeasonEntranceSub: No Valid Collector Data")
    end
  else
    self._wtTitleText:SetText(Module.Quest.Config.Loc.QuestSeasonContract)
    local count, total, name, selectIndex = Server.QuestServer._questFactData:GetFactProgress()
    local goal = QuestLogic.GetContractGoalByStage()
    self._wtProgressText:SetText(string.format(Module.Quest.Config.Loc.QuestSeasonContractProgress, count, goal))
    if total <= count then
      self._wtTipText:Collapsed()
    else
      if selectIndex == nil then
        self._wtTipText:SetText(Module.Quest.Config.Loc.QuestSeasonContractNone)
      else
        self._wtTipText:SetText(name)
      end
      self._wtTipText:SelfHitTestInvisible()
    end
  end
  self:_RegisterReddot()
end

-- Original source @QuestSeasonEntranceSub.lua, lines 85-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub][string:SetIsLocked]
QuestSeasonEntranceSub.SetIsLocked = function(self, bIsLocked, levelNum)
  self._bIsLocked = bIsLocked
  self._openLevel = levelNum
  if bIsLocked then
    self._wtLockPanel:SelfHitTestInvisible()
    self._wtContentPanel:Collapsed()
    self._wtLockPanel:SetDescText(string.format(Module.Quest.Config.Loc.LvlLimitPureTxt, levelNum))
  else
    self._wtLockPanel:Collapsed()
    self._wtContentPanel:Visible()
  end
end

-- Original source @QuestSeasonEntranceSub.lua, lines 98-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub][string:_OnButtonClicked]
QuestSeasonEntranceSub.OnButtonClicked = function(self)
  if self._bIsLocked then
    Module.CommonTips:ShowSimpleTip(string.format(Module.Quest.Config.Loc.QuestSeasonLocked, self._openLevel))
    return
  end
  if self._bisCollection == true then
    Facade.UIManager:AsyncShowUI(UIName2ID.QuestSeasonCollectionPanel)
  else
    Facade.UIManager:AsyncShowUI(UIName2ID.QuestSeasonFactContractPanel)
  end
end

-- Original source @QuestSeasonEntranceSub.lua, lines 112-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub][string:_OnRefreshTimePanel]
QuestSeasonEntranceSub.OnRefreshTimePanel = function(self)
  if self._collectorData == nil then
    return
  end
  local delta = self._collectorData:GetAutoRefreshTimeDelta()
  local str = ""
  if 0 < delta then
    local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(delta)
    if 0 < day then
      str = string.format(Module.Quest.Config.Loc.TaskLineRefreshTimeDay, day, hour, min)
    elseif 0 < hour then
      str = string.format(Module.Quest.Config.Loc.TaskLineRefreshTimeHour, hour, min)
    elseif 0 < min then
      str = string.format(Module.Quest.Config.Loc.TaskLineRefreshTimeMin, 0 < sec and min + 1 or min)
    else
      str = string.format(Module.Quest.Config.Loc.TaskLineRefreshTimeMin, 1)
    end
    str = str .. Module.Quest.Config.Loc.QuestSeasonCollectionRefresh
    self._wtTipText:SetText(str)
    self._wtTipText:SelfHitTestInvisible()
  else
    Server.QuestServer:CollectorTaskRefreshReq()
  end
end

-- Original source @QuestSeasonEntranceSub.lua, lines 137-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub][string:SetBgImg]
QuestSeasonEntranceSub.SetBgImg = function(self, path)
  self._wtBgImg:AsyncSetImagePath(path)
end

-- Original source @QuestSeasonEntranceSub.lua, lines 141-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceSub][string:_RegisterReddot]
QuestSeasonEntranceSub.RegisterReddot = function(self)
  if self.curReddotProxy == nil then
    local function fCheckReddot()
      if self._bIsLocked then
        return false
      end
      local needRet = false
      if self._bisCollection and self._collectorData then
        needRet = self._collectorData:IsCanGainRewardExist()
      else
        needRet = Server.QuestServer._questFactData:IsCanGainRewardExist()
      end
      return needRet
    end
    
    local styleParams = {
      placeMode = EReddotPlaceMode.Custom,
      placeOffset = FVector2D(0, 12)
    }
    self.curReddotProxy = Module.ReddotTrie:RegisterDynamicReddot(EReddotTrieObserverType.Quest, EQuestDynamicDataType.EQuestSeasonReddot, fCheckReddot, nil, self, styleParams)
  end
end

return QuestSeasonEntranceSub
