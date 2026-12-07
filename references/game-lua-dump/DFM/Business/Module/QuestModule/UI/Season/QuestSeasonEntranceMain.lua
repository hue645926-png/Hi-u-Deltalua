-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceMain
-- Debug sources: @QuestSeasonEntranceMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestSeasonEntranceMain = {}

-- Original source @QuestSeasonEntranceMain.lua, lines 11-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceMain][string:Ctor]
QuestSeasonEntranceMain.Ctor = function(self)
  self._wtStageText = self:Wnd("DFTextBlock_112", UITextBlock)
  self._wtStageIconList = {
    self:Wnd("WBP_SeasonalTasks_PhaseItem", UIWidgetBase),
    self:Wnd("WBP_SeasonalTasks_PhaseItem_1", UIWidgetBase),
    self:Wnd("WBP_SeasonalTasks_PhaseItem_2", UIWidgetBase),
    self:Wnd("WBP_SeasonalTasks_PhaseItem_3", UIWidgetBase)
  }
  self._wtUnlockConditionPanel = self:Wnd("DFCanvasPanel", UIWidgetBase)
  self._wtMissionText = self:Wnd("DFTextBlock_122", UIWidgetBase)
  self._wtStarText = self:Wnd("DFTextBlock_1", UIWidgetBase)
  self._wtContentPanel = self:Wnd("DFCanvas_Content", UIWidgetBase)
  self._wtLockPanel = self:Wnd("WBP_SlotCompMaskLock", UIWidgetBase)
  self._wtBtn = self:Wnd("DFBtn", UIButton)
  if self._wtBtn then
    self._wtBtn:Event("OnClicked", self._OnBtnClicked, self)
  end
  self._wtBgImg = self:Wnd("DFImage_Icon", UIImage)
  self._lineInfo = nil
  self._bIsLocked = true
  self._openLevel = nil
end

-- Original source @QuestSeasonEntranceMain.lua, lines 39-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceMain][string:OnHide]
QuestSeasonEntranceMain.OnHide = function(self)
  if self.curReddotProxy ~= nil then
    Module.ReddotTrie:UnRegisterDynamicReddot(EReddotTrieObserverType.Quest, EQuestDynamicDataType.EQuestSeasonReddot, self.curReddotProxy)
    self.curReddotProxy = nil
  end
end

-- Original source @QuestSeasonEntranceMain.lua, lines 46-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceMain][string:InitInfo]
QuestSeasonEntranceMain.InitInfo = function(self, lineInfo)
  local curStageIcon = self._wtStageIconList[1]
  local curStage
  for index, value in pairs(lineInfo.table_StageArry) do
    if value.order == 1 then
      curStage = value.stageID
      break
    end
  end
  for index, value in pairs(lineInfo.table_StageArry) do
    local stageIcon = self._wtStageIconList[value.order]
    if stageIcon then
      if lineInfo:IsUnLockByStageID(value.stageID) then
        local text = stageIcon:Wnd("DFTextBlock_42", UITextBlock)
        text:SetText("0" .. value.order)
        text:Visible()
        stageIcon:SetStateType(2)
        if curStage then
          local curOrder = lineInfo:GetStageInfoByID(curStage).order
          if curOrder < value.order then
            curStage = value.stageID
            curStageIcon = stageIcon
          end
        elseif value.order == 1 then
          curStage = value.stageID
        end
      else
        stageIcon:SetStateType(0)
      end
    end
  end
  curStageIcon:SetStateType(1)
  local stageInfo = lineInfo:GetStageInfoByID(curStage)
  self._wtStageText:SetText(stageInfo.name)
  local nextStage = lineInfo:GetNextStageInfoByID(curStage)
  if nextStage then
    self._wtStarText:SetText(string.format(Module.Quest.Config.Loc.QuestSeasonStarProgress, lineInfo:CalGainStarByStageID(curStage), nextStage.unlockNeedStar))
    local mainGroupID = lineInfo:GetMainGroupIDByStageID(curStage)
    local total = lineInfo:GetAllQuestIdsByGroupID(mainGroupID)
    self._wtMissionText:SetText(string.format(Module.Quest.Config.Loc.QuestSeasonStarProgress, lineInfo:GetCompletedQuestNum(mainGroupID), #total))
    self._wtUnlockConditionPanel:SelfHitTestInvisible()
  else
    self._wtUnlockConditionPanel:Collapsed()
  end
  self._lineInfo = lineInfo
  self:_RegisterReddot()
end

-- Original source @QuestSeasonEntranceMain.lua, lines 108-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceMain][string:SetIsLocked]
QuestSeasonEntranceMain.SetIsLocked = function(self, bIsLocked, levelNum)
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

-- Original source @QuestSeasonEntranceMain.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceMain][string:SetBgImg]
QuestSeasonEntranceMain.SetBgImg = function(self, path)
  self._wtBgImg:AsyncSetImagePath(path)
end

-- Original source @QuestSeasonEntranceMain.lua, lines 125-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceMain][string:_OnBtnClicked]
QuestSeasonEntranceMain.OnBtnClicked = function(self)
  if self._bIsLocked then
    Module.CommonTips:ShowSimpleTip(string.format(Module.Quest.Config.Loc.QuestSeasonLocked, self._openLevel))
    return
  end
  if self._lineInfo then
    Module.Quest:OpenSeasonListPanel(self._lineInfo, nil, nil)
  end
end

-- Original source @QuestSeasonEntranceMain.lua, lines 136-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.Season.QuestSeasonEntranceMain][string:_RegisterReddot]
QuestSeasonEntranceMain.RegisterReddot = function(self)
  if self.curReddotProxy == nil then
    local function fCheckReddot(lineInfo)
      local needRet = Server.QuestServer:GetNotifyQuestInSeasonLine(lineInfo)
      
      return needRet
    end
    
    local styleParams = {
      placeMode = EReddotPlaceMode.Custom,
      placeOffset = FVector2D(0, 12)
    }
    self.curReddotProxy = Module.ReddotTrie:RegisterDynamicReddot(EReddotTrieObserverType.Quest, EQuestDynamicDataType.EQuestSeasonReddot, fCheckReddot, self._lineInfo, self, styleParams)
  end
end

return QuestSeasonEntranceMain
