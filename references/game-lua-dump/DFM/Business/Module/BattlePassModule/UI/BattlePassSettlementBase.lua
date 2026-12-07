-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase
-- Debug sources: @BattlePassSettlementBase.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattlePassSettlementBase = {}

-- Original source @BattlePassSettlementBase.lua, lines 23-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:Ctor]
BattlePassSettlementBase.Ctor = function(self)
  self._wtTxtTitle = self:Wnd("DFTextBlock_85", UITextBlock)
  self._wtSecondaryPanel = self:Wnd("Panel_Bottom", UIWidgetBase)
  self._wtAdvanceUnlockSubPanel = self:Wnd("Panel_AdvancedBP", UIWidgetBase)
  self._wtTxtSecondaryHint = self:Wnd("wStateText_1", UITextBlock)
  self._wtBtnSecondaryAction = self:Wnd("WBP_DFCommonButtonV2S1_C_0", DFCommonButtonOnly)
  self._wtTxtSecondaryExtraA = self:Wnd("DFTextBlock_127", UITextBlock)
  self._wtTxtSecondaryExtraB = self:Wnd("wStateText_2", UITextBlock)
  self._wtTxtOldLevel = self:Wnd("DFTextBlock_112", UITextBlock)
  self._wtTxtUpToLevel = self:Wnd("DFTextBlock", UITextBlock)
  self._wtExpBonusTipsCheckBox = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtExpBonusTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_114", self.ShowExpBonusTips, self.HideExpBonusTips)
  else
    self._wtExpBonusTipsAnchor = self:Wnd("DFTipsAnchor_114", UIWidgetBase)
    self._wtExpBonusTipsCheckBox:Event("OnCheckStateChanged", self.OnExpBonusTipsCheckBoxStateChanged, self)
  end
  self._wtTxtExp = self:Wnd("richtext", UITextBlock)
  self._wtDFExpProgressBar = self:Wnd("WBP_DFCommonProgressBarV1", DFCommonProgressBarOnly)
  if self._wtDFExpProgressBar then
    self._wtExpProgressBar = self._wtDFExpProgressBar.wtCommonProgressBar
    self._wtExpProgressBar:SetType(2)
  end
  self._wtImgExpBonusArrow1 = self:Wnd("DFImage_8", UIImage)
  self._wtImgExpBonusArrow2 = self:Wnd("DFImage_9", UIImage)
  self._wtImgExpBonusArrow3 = self:Wnd("DFImage_10", UIImage)
  self._wtTxtExpBonusDesc = self:Wnd("DFTextBlock_1", UITextBlock)
  self._wtExpSourceCanvasPanel = self:Wnd("DFCanvasPanel_158", UIWidgetBase)
  self._wtTxtExpSource = self:Wnd("wStateText", UITextBlock)
  self._wtContinueBtn = self:Wnd("wtSkipBtn", UIWidgetBase)
  self._wtRewardScrollBox = self:Wnd("DFScrollBox_157", UIWidgetBase)
  self._wtSecondaryItemList = UIUtil.WndWaterfallScrollBox(self, "DFWaterfallScrollView", self._OnSecondaryItemListGetItemCount, self._OnSecondaryItemListProcessItemWidget, UIName2ID.IVCommonItemTemplate)
  self._wtContinueBtn:SetKeepSelfOnClick(true)
  self._wtContinueBtn:BindClickEvent(self.OnContinueBtnClicked, self)
  self._wtImgMode = self:Wnd("Image_Icon", UIImage)
  self._tExpBonusTipsHandler = {}
  self._iBaseLevel = 0
  self._iUpToLevel = 0
  self._fBaseExpPercent = 0
  self._iBaseExP = 0
  self._fCurrExpPercent = 0
  self._fUpToExpPercent = 0
  self._iUpToExP = 0
  self._tLevelUpAnm = {}
  self._iCurrFrame = 1
  self._iAnimType = 1
  self._iLevelAdd = 0
  self._tReward = {}
  self._iRewardCount = 0
  self._iExpChgNum = 0
  self._iBeginSoundFrame = -1
  self._iEndSoundFrame = -1
  self._iLevelShowTime = 75
  self._iLevelUpShowTime = 50
  self._iSettlementStage = 0
  self._bGetAniFinished = false
  self._bGetCircleReward = false
  self._bCanContinue = false
  self._tSecondaryItems = {}
  self._iSecondaryItemCount = 0
  self._tRewardGetSubUIInsIDList = {}
  self._bSecondaryPanelRevealed = false
  self._iLevelUpShowMax = 10
  self._iLevelUpShowPerLevel = 25
  self._iLevelLastLevelShow = 50
  Module.CommonBar:RegStackUITopBarStyle(self, Module.CommonBar.Config.TopBarStyle.Hidden)
  self.bExpBonusTipsShown = false
  self._wtImgMode:Collapsed()
end

-- Original source @BattlePassSettlementBase.lua, lines 140-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnInitExtraData]
BattlePassSettlementBase.OnInitExtraData = function(self, iBeginLevel, iUpToLevel, fBeginExp, fUpToExp, _, iExpChgNum, bCache)
  loginfo("BattlePassSettlementBase:OnInitExtraData")
  local iExpPerLevel = self:GetExpPerLevel()
  self._iBaseLevel = iBeginLevel
  self._iUpToLevel = iUpToLevel
  self._fCurrExpPercent = fBeginExp / iExpPerLevel
  self._fBaseExpPercent = fBeginExp / iExpPerLevel
  self._fUpToExpPercent = fUpToExp / iExpPerLevel
  self._iBaseExP = fBeginExp
  self._iUpToExP = fUpToExp
  self._iLevelAdd = iUpToLevel - self._iBaseLevel
  self._iExpChgNum = iExpChgNum
  if iBeginLevel == iUpToLevel then
    self._iAnimType = 1
  else
    self._iAnimType = 2
  end
  self:RefreshUI()
  self:MakeAnimParam()
  self:MakeLevelUpAnmTable()
  self._bGetCircleReward = self:IsLevelRangeIncludeCircle(iBeginLevel + 1, iUpToLevel)
  if not bCache then
    self:ShowSpecialReward()
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 180-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnOpen]
BattlePassSettlementBase.OnOpen = function(self)
  loginfo("BattlePassSettlementBase:OnOpen")
  self:AddListeners()
  self._wtContinueBtn:Visible()
  self:AddMouseButtonDownEvent()
end

-- Original source @BattlePassSettlementBase.lua, lines 195-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:AddListeners]
BattlePassSettlementBase.AddListeners = function(self)
end

-- Original source @BattlePassSettlementBase.lua, lines 201-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnClose]
BattlePassSettlementBase.OnClose = function(self)
  loginfo("BattlePassSettlementBase:OnClose")
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Bar)
  self:StopTick()
  self:RemoveAllLuaEvent()
  Module.Reward:ShowNextRewards()
  self:RemoveMouseButtonDownEvent()
end

-- Original source @BattlePassSettlementBase.lua, lines 220-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:AddMouseButtonDownEvent]
BattlePassSettlementBase.AddMouseButtonDownEvent = function(self)
  loginfo("BattlePassSettlementBase:AddMouseButtonDownEvent")
  self:RemoveMouseButtonDownEvent()
  local gameInst = GetGameInstance()
  if gameInst then
    self._mouseButtonDownHandle = UDFMGameHudDelegates.Get(GetGameInstance()).OnHandleMouseButtonDownEvent:Add(self._OnMouseButtonDown, self)
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 231-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RemoveMouseButtonDownEvent]
BattlePassSettlementBase.RemoveMouseButtonDownEvent = function(self)
  loginfo("BattlePassSettlementBase:RemoveMouseButtonDownEvent")
  if self._mouseButtonDownHandle then
    local gameInst = GetGameInstance()
    if gameInst then
      self._mouseButtonDownHandle = UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(self._OnMouseButtonDown)
      self._mouseButtonDownHandle = nil
    end
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 245-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnShowBegin]
BattlePassSettlementBase.OnShowBegin = function(self)
  loginfo("BattlePassSettlementBase:OnShow")
  if IsHD() then
    self._inputMonitor = Facade.UIManager:GetInputMonitor()
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self, WidgetUtil.ENavConfigPriority.UI_Pop)
    if not self._JumpOverHandle then
      self._JumpOverHandle = self:AddInputActionBinding("JumpOver", EInputEvent.IE_Pressed, self.OnContinueBtnClicked, self, EDisplayInputActionPriority.UI_Pop)
    end
    if not self._scorePromptHandle then
      self._scorePromptHandle = self:AddInputActionBinding("ScorePrompt", EInputEvent.IE_Pressed, self.OnTipsStateChanged_GamePad, self, EDisplayInputActionPriority.UI_Pop)
    end
    if self._wtContinueBtn then
      self._wtContinueBtn:RemoveSummaries()
      self._wtContinueBtn:AddSummaries({"JumpOver"})
    end
  end
  self:RefreshOnShow()
  self:FetchServerData()
  self._wtRewardScrollBox:Hidden()
  self._wtSecondaryItemList:Hidden()
  self._bSecondaryPanelRevealed = false
  self:PlayAudio()
end

-- Original source @BattlePassSettlementBase.lua, lines 296-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnHideBegin]
BattlePassSettlementBase.OnHideBegin = function(self)
  if IsHD() then
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    if self._scorePromptHandle then
      self:RemoveInputActionBinding(self._scorePromptHandle)
      self._scorePromptHandle = nil
    end
    if self._JumpOverHandle then
      self:RemoveInputActionBinding(self._JumpOverHandle)
      self._JumpOverHandle = nil
    end
    if self._wtContinueBtn then
      self._wtContinueBtn:RemoveSummaries()
    end
    self.bExpBonusTipsShown = false
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 322-338.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnHide]
BattlePassSettlementBase.OnHide = function(self)
  loginfo("BattlePassSettlementBase:OnHide")
  self._wtExpBonusTipsCheckBox:SetIsChecked(false)
  self:HideExpBonusTips()
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Bar)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Tab)
  self:StopTick()
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @BattlePassSettlementBase.lua, lines 343-345.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:ShowExpBonusTips]
BattlePassSettlementBase.ShowExpBonusTips = function(self)
  BattlePassLogic.ShowExpBonusTips(self._tExpBonusTipsHandler, self._wtExpBonusTipsAnchor)
end

-- Original source @BattlePassSettlementBase.lua, lines 347-349.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:HideExpBonusTips]
BattlePassSettlementBase.HideExpBonusTips = function(self)
  BattlePassLogic.HideExpBonusTips(self._tExpBonusTipsHandler, self._wtExpBonusTipsAnchor, self._wtExpBonusTipsCheckBox)
end

-- Original source @BattlePassSettlementBase.lua, lines 351-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnExpBonusTipsCheckBoxStateChanged]
BattlePassSettlementBase.OnExpBonusTipsCheckBoxStateChanged = function(self, bCheck)
  if bCheck then
    self:ShowExpBonusTips()
  else
    self:HideExpBonusTips()
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 359-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnContinueBtnClicked]
BattlePassSettlementBase.OnContinueBtnClicked = function(self)
  loginfo("BattlePassSettlementBase:OnContinueBtnClicked")
  if not self._bCanContinue then
    loginfo("BattlePassSettlementBase:OnContinueBtnClicked, can not continue")
    return
  end
  if self._iSettlementStage == 0 then
    loginfo("BattlePassSettlementBase:OnContinueBtnClicked, stage 0")
    self:StopTick()
    self:RefreshExpAfterAnim()
    self:OnQuickEndProcess()
    self._iSettlementStage = 1
    self:RefreshType()
    self:OnExpProgressBarFinish()
  elseif self._iSettlementStage == 1 then
    loginfo("BattlePassSettlementBase:OnContinueBtnClicked, stage 1")
    self:OnQuickEndProcess2()
    self._iSettlementStage = 2
    self:OnRewardWaterFallFinish()
  elseif self._iSettlementStage == 2 then
    loginfo("BattlePassSettlementBase:OnContinueBtnClicked, stage 2")
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 398-400.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnBattlePassInfoUpdate]
BattlePassSettlementBase.OnBattlePassInfoUpdate = function(self)
  self:RefreshOnServerDataUpdate()
end

-- Original source @BattlePassSettlementBase.lua, lines 404-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshUI]
BattlePassSettlementBase.RefreshUI = function(self)
  self._wtTxtTitle:SetText(self:GetTitleText())
  self:RefreshExp()
end

-- Original source @BattlePassSettlementBase.lua, lines 413-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshExp]
BattlePassSettlementBase.RefreshExp = function(self)
  self._wtTxtExp:SelfHitTestInvisible()
  self._wtTxtOldLevel:SetText(tostring(self._iBaseLevel))
  self._wtTxtUpToLevel:SetText(tostring(self:_ClampNextLevel(self._iBaseLevel)))
  self._wtExpProgressBar:SetPercent(self._fBaseExpPercent)
  self:SetExpTxt(self._fBaseExpPercent)
  if self:IsExpBonusValid() then
    self._wtTxtExpBonusDesc:SetText(BattlePassConfig.Loc.ExpBonusTxtUp)
    self._wtImgExpBonusArrow1:SelfHitTestInvisible()
    self._wtImgExpBonusArrow2:SelfHitTestInvisible()
    self._wtImgExpBonusArrow3:SelfHitTestInvisible()
  else
    self._wtTxtExpBonusDesc:SetText(BattlePassConfig.Loc.ExpBonusTxtNormal)
    self._wtImgExpBonusArrow1:Collapsed()
    self._wtImgExpBonusArrow2:Collapsed()
    self._wtImgExpBonusArrow3:Collapsed()
  end
  self._wtExpSourceCanvasPanel:SelfHitTestInvisible()
  self._wtTxtExpSource:SelfHitTestInvisible()
  self._wtTxtExpSource:SetText(self:FormatExpDisplay(self._iExpChgNum))
end

-- Original source @BattlePassSettlementBase.lua, lines 447-455.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshExpAfterAnim]
BattlePassSettlementBase.RefreshExpAfterAnim = function(self)
  self._wtTxtOldLevel:SetText(tostring(self._iUpToLevel))
  self._wtTxtUpToLevel:SetText(tostring(self:_ClampNextLevel(self._iUpToLevel)))
  self._wtExpProgressBar:SetPercent(self._fUpToExpPercent)
  self:SetExpTxtByValue(self._iUpToExP)
end

-- Original source @BattlePassSettlementBase.lua, lines 458-463.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:SetExpTxt]
BattlePassSettlementBase.SetExpTxt = function(self, fPercent)
  local iExpPerLevel = self:GetExpPerLevel()
  self._wtTxtExp:SetText(string.format(BattlePassConfig.Loc.Exp, MathUtil.GetNumberFormatStr(math.floor(iExpPerLevel * fPercent)), MathUtil.GetNumberFormatStr(iExpPerLevel)))
end

-- Original source @BattlePassSettlementBase.lua, lines 465-476.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:SetExpTxtByValue]
BattlePassSettlementBase.SetExpTxtByValue = function(self, iExp)
  local iExpPerLevel = self:GetExpPerLevel()
  local iInLevelExp = iExp % iExpPerLevel
  if iInLevelExp == 0 and 0 < iExp then
    iInLevelExp = iExpPerLevel
  end
  self._wtTxtExp:SetText(string.format(BattlePassConfig.Loc.Exp, MathUtil.GetNumberFormatStr(iInLevelExp), MathUtil.GetNumberFormatStr(iExpPerLevel)))
end

-- Original source @BattlePassSettlementBase.lua, lines 485-488.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshSecondaryPanel]
BattlePassSettlementBase.RefreshSecondaryPanel = function(self)
  logerror("BattlePassSettlementBase:RefreshSecondaryPanel subclass must override")
  error("BattlePassSettlementBase:RefreshSecondaryPanel subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 494-499.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:_HideSecondaryPanel]
BattlePassSettlementBase.HideSecondaryPanel = function(self)
  if self._wtSecondaryPanel then
    self._wtSecondaryPanel:Collapsed()
  end
  self._bSecondaryPanelRevealed = false
end

-- Original source @BattlePassSettlementBase.lua, lines 504-516.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:_RevealSecondaryPanel]
BattlePassSettlementBase.RevealSecondaryPanel = function(self)
  if self._wtSecondaryPanel then
    self._wtSecondaryPanel:SelfHitTestInvisible()
  end
  if not self._bSecondaryPanelRevealed then
    self._bSecondaryPanelRevealed = true
    self:HideExpBonusTips()
    if self._wtContinueBtn then
      self._wtContinueBtn:RemoveSummaries()
      self._wtContinueBtn:AddSummaries({"JumpOver"})
    end
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 520-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshOnShow]
BattlePassSettlementBase.RefreshOnShow = function(self)
  logerror("BattlePassSettlementBase:RefreshOnShow subclass must override")
  error("BattlePassSettlementBase:RefreshOnShow subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 527-530.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshOnServerDataUpdate]
BattlePassSettlementBase.RefreshOnServerDataUpdate = function(self)
  logerror("BattlePassSettlementBase:RefreshOnServerDataUpdate subclass must override")
  error("BattlePassSettlementBase:RefreshOnServerDataUpdate subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 533-535.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshUIIcon]
BattlePassSettlementBase.RefreshUIIcon = function(self)
  self._wtImgMode:Collapsed()
end

-- Original source @BattlePassSettlementBase.lua, lines 537-543.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshType]
BattlePassSettlementBase.RefreshType = function(self)
  if self._iRewardCount > 0 then
    self:SetType(1)
  else
    self:SetType(2)
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 545-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:RefreshRewardList]
BattlePassSettlementBase.RefreshRewardList = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtRewardScrollBox)
  self._tRewardGetSubUIInsIDList = {}
  for index, item in pairs(self._tReward) do
    local uiweakIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonItemTemplate, self._wtRewardScrollBox)
    local Widget = getfromweak(uiweakIns)
    if not Widget then
      return
    end
    table.insert(self._tRewardGetSubUIInsIDList, instanceID)
    local ItemData = ItemBase:New(item.iID, item.iCount)
    Widget:InitItem(ItemData)
    if IsHD() then
      Widget:SetRootSize(332, 332)
    else
      Widget:SetRootSize(256, 256)
    end
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 572-662.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:MakeLevelUpAnmTable]
BattlePassSettlementBase.MakeLevelUpAnmTable = function(self)
  self._iBeginSoundFrame = 1
  local iExpPerLevel = self:GetExpPerLevel()
  if self._iAnimType == 1 then
    local fExpPercentChg = self._fUpToExpPercent - self._fBaseExpPercent
    for iIndex = 1, self._iLevelShowTime do
      self._tLevelUpAnm[iIndex] = {
        iLevel = self._iUpToLevel,
        fPercent = self._fBaseExpPercent + iIndex / self._iLevelShowTime * fExpPercentChg,
        bAnm = false,
        bEndAnm = false
      }
      if self._iEndSoundFrame < 0 and math.ceil(self._tLevelUpAnm[iIndex].fPercent * iExpPerLevel) == self._iUpToExP then
        self._iEndSoundFrame = iIndex
      end
    end
  elseif self._iAnimType == 2 then
    if self._iLevelAdd <= self._iLevelUpShowMax then
      local iFrame = 0
      for iIndex = 1, self._iLevelAdd do
        local iFrameBegin = iFrame + 1
        iFrame = math.floor(iIndex / self._iLevelAdd * self._iLevelUpShowTime)
        for iIndexPerLevel = iFrameBegin, iFrame do
          local fExpPercent = 0
          local fExpPercentChg = 1 - self._fBaseExpPercent
          if iIndex == 1 then
            fExpPercent = self._fBaseExpPercent + (iIndexPerLevel - iFrameBegin) / (iFrame - iFrameBegin) * fExpPercentChg
          else
            fExpPercent = (iIndexPerLevel - iFrameBegin) / (iFrame - iFrameBegin)
          end
          self._tLevelUpAnm[iIndexPerLevel] = {
            iLevel = self._iBaseLevel + iIndex - 1,
            fPercent = fExpPercent,
            bAnm = false,
            bEndAnm = false
          }
        end
      end
      for iIndex = iFrame + 1, self._iLevelShowTime do
        self._tLevelUpAnm[iIndex] = {
          iLevel = self._iUpToLevel,
          fPercent = (iIndex - iFrame) / (self._iLevelShowTime - iFrame) * self._fUpToExpPercent,
          bAnm = false,
          bEndAnm = false
        }
        if self._iEndSoundFrame < 0 and math.ceil(self._tLevelUpAnm[iIndex].fPercent * iExpPerLevel) == self._iUpToExP then
          self._iEndSoundFrame = iIndex
        end
      end
    else
      local iFrame = 0
      for iIndex = 1, self._iLevelUpShowMax do
        local iFrameBegin = iFrame + 1
        iFrame = math.floor(iIndex / self._iLevelUpShowMax * self._iLevelUpShowTime)
        for iIndexPerLevel = iFrameBegin, iFrame do
          local fExpPercent = 0
          local fExpPercentChg = 1 - self._fBaseExpPercent
          if iIndex == 1 then
            fExpPercent = self._fBaseExpPercent + (iIndexPerLevel - iFrameBegin) / (iFrame - iFrameBegin) * fExpPercentChg
          else
            fExpPercent = (iIndexPerLevel - iFrameBegin) / (iFrame - iFrameBegin)
          end
          self._tLevelUpAnm[iIndexPerLevel] = {
            iLevel = self._iBaseLevel + math.ceil(iIndex / self._iLevelUpShowMax * self._iLevelAdd) - 1,
            fPercent = fExpPercent,
            bAnm = false,
            bEndAnm = false
          }
        end
      end
      for iIndex = iFrame + 1, self._iLevelShowTime do
        self._tLevelUpAnm[iIndex] = {
          iLevel = self._iUpToLevel,
          fPercent = (iIndex - iFrame) / (self._iLevelShowTime - iFrame) * self._fUpToExpPercent,
          bAnm = false,
          bEndAnm = false
        }
        if self._iEndSoundFrame < 0 and math.ceil(self._tLevelUpAnm[iIndex].fPercent * iExpPerLevel) == self._iUpToExP then
          self._iEndSoundFrame = iIndex
        end
      end
    end
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 664-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:PlayLevelUpAnm]
BattlePassSettlementBase.PlayLevelUpAnm = function(self)
  local tPlayFrame = self._tLevelUpAnm[self._iCurrFrame]
  if tPlayFrame == nil then
    self._iCurrFrame = self._iCurrFrame + 1
    return
  end
  if self._iCurrFrame == self._iBeginSoundFrame then
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Bar)
  end
  if self._iCurrFrame == self._iEndSoundFrame then
    Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Bar)
  end
  if tPlayFrame.bAnm then
    self:PlayAnimation(self.WBP_BattlePass_Settlement_Flush, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
    if tPlayFrame.bEndAnm then
      self:StopTick()
    end
  end
  self._wtTxtOldLevel:SetText(tostring(tPlayFrame.iLevel))
  self._wtTxtUpToLevel:SetText(tostring(self:_ClampNextLevel(tPlayFrame.iLevel)))
  self._wtExpProgressBar:SetPercent(tPlayFrame.fPercent)
  self:SetExpTxt(tPlayFrame.fPercent)
  if self._iCurrFrame >= self._iLevelShowTime then
    self:SetExpTxtByValue(self._iUpToExP)
    self:StopTick()
    self:OnExpProgressBarFinish()
  end
  self._iCurrFrame = self._iCurrFrame + 1
end

-- Original source @BattlePassSettlementBase.lua, lines 708-714.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:StartTick]
BattlePassSettlementBase.StartTick = function(self)
  self:StopTick()
  self.TimeHandleTick = Timer:NewIns(0.02, 0)
  self.TimeHandleTick:AddListener(self.PlayLevelUpAnm, self)
  self.TimeHandleTick:Start()
end

-- Original source @BattlePassSettlementBase.lua, lines 717-722.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:StopTick]
BattlePassSettlementBase.StopTick = function(self)
  if self.TimeHandleTick then
    self.TimeHandleTick:Release()
    self.TimeHandleTick = nil
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 724-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnAnimFinished]
BattlePassSettlementBase.OnAnimFinished = function(self, anim)
  loginfo("[BattlePassSettlementBase] OnAnimFinished", anim)
  if anim == self.WBP_BattlePass_Settlement_Flush then
    loginfo("[BattlePassSettlementBase] OnAnimFinished WBP_BattlePass_Settlement_Flush", self._iCurrFrame)
    local tPlayFrame = self._tLevelUpAnm[self._iCurrFrame - 1]
    if tPlayFrame ~= nil and tPlayFrame.bEndAnm then
      self._wtExpProgressBar:SetPercent(0)
      self:SetExpTxt(0)
      self:StartTick()
    end
  elseif anim == self.WBP_BattlePass_Settlement_in then
    loginfo("[BattlePassSettlementBase] OnAnimFinished WBP_BattlePass_Settlement_in")
    self._bCanContinue = true
    self:StartTick()
  elseif anim == self.WBP_BattlePass_Settlement_in_Trans then
    loginfo("[BattlePassSettlementBase] OnAnimFinished WBP_BattlePass_Settlement_in_Trans")
    self._iSettlementStage = 2
    self:OnRewardWaterFallFinish()
  elseif anim == self.WBP_BattlePass_Settlement_PC_S_in_Trans then
    loginfo("[BattlePassSettlementBase] OnAnimFinished WBP_BattlePass_Settlement_PC_S_in_Trans")
    self._iSettlementStage = 2
    self:OnRewardWaterFallFinish()
  elseif anim == self.WBP_BattlePass_Settlement_PC_S_in_Trans_03 then
    loginfo("[BattlePassSettlementBase] OnAnimFinished WBP_BattlePass_Settlement_PC_S_in_Trans_03")
    self._iSettlementStage = 2
    self:OnRewardWaterFallFinish()
  elseif anim == self.WBP_BattlePass_Settlement_in_Trans_03 then
    loginfo("[BattlePassSettlementBase] OnAnimFinished WBP_BattlePass_Settlement_in_Trans_03")
    self._iSettlementStage = 2
    self:OnRewardWaterFallFinish()
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 764-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnExpProgressBarFinish]
BattlePassSettlementBase.OnExpProgressBarFinish = function(self)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Icon_Popup_Season)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Season_Popup)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Bar)
  self._iSettlementStage = 1
  if self._iRewardCount > 0 then
    if IsHD() then
      self:PlayAnimation(self.WBP_BattlePass_Settlement_PC_S_in_Trans, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      self:PlayAnimation(self.WBP_BattlePass_Settlement_in_Trans, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  elseif IsHD() then
    self:PlayAnimation(self.WBP_BattlePass_Settlement_PC_S_in_Trans_03, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:PlayAnimation(self.WBP_BattlePass_Settlement_in_Trans_03, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
  Timer.DelayCall(0.13, function()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Bar_Fold)
  end, self)
  Timer.DelayCall(0.47, function()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Tab_Popup)
  end, self)
  self:RefreshSecondaryPanel()
  self._wtRewardScrollBox:SelfHitTestInvisible()
end

-- Original source @BattlePassSettlementBase.lua, lines 804-815.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnRewardWaterFallFinish]
BattlePassSettlementBase.OnRewardWaterFallFinish = function(self)
  self:RefreshSecondaryPanel()
  self._wtRewardScrollBox:SelfHitTestInvisible()
  Timer.DelayCall(0.1, function()
    self:PlayGetAnim()
  end, self)
end

-- Original source @BattlePassSettlementBase.lua, lines 818-821.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnQuickEndProcess]
BattlePassSettlementBase.OnQuickEndProcess = function(self)
  Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Bar)
end

-- Original source @BattlePassSettlementBase.lua, lines 824-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnQuickEndProcess2]
BattlePassSettlementBase.OnQuickEndProcess2 = function(self)
  if self._iRewardCount > 0 then
    if IsHD() then
      self:PlayAnimation(self.WBP_BattlePass_Settlement_PC_S_in_Trans, 999, 1, EUMGSequencePlayMode.Forward, 1, false)
    else
      self:PlayAnimation(self.WBP_BattlePass_Settlement_in_Trans, 999, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  elseif IsHD() then
    self:PlayAnimation(self.WBP_BattlePass_Settlement_PC_S_in_Trans_03, 999, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:PlayAnimation(self.WBP_BattlePass_Settlement_in_Trans_03, 999, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @BattlePassSettlementBase.lua, lines 845-853.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:MakeAnimParam]
BattlePassSettlementBase.MakeAnimParam = function(self)
  local iLevelAdd = self._iUpToLevel - self._iBaseLevel
  if iLevelAdd < self._iLevelUpShowMax then
    self._iLevelUpShowTime = self._iLevelUpShowPerLevel * iLevelAdd
  else
    self._iLevelUpShowTime = self._iLevelUpShowPerLevel * self._iLevelUpShowMax
  end
  self._iLevelShowTime = self._iLevelUpShowTime + self._iLevelLastLevelShow
end

-- Original source @BattlePassSettlementBase.lua, lines 855-862.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:_OnSecondaryItemListGetItemCount]
BattlePassSettlementBase.OnSecondaryItemListGetItemCount = function(self)
  if not self:IsServerDataReady() then
    return 0
  end
  return #self._tSecondaryItems
end

-- Original source @BattlePassSettlementBase.lua, lines 864-887.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:_OnSecondaryItemListProcessItemWidget]
BattlePassSettlementBase.OnSecondaryItemListProcessItemWidget = function(self, iPosition, Widget)
  if not self:IsServerDataReady() then
    return
  end
  local tItemData = self._tSecondaryItems[iPosition]
  if tItemData == nil then
    return
  end
  local ItemData = ItemBase:New(tItemData.iID, tItemData.iCount)
  Widget:InitItem(ItemData)
  if IsHD() then
    Widget:SetRootSize(192, 192)
  else
    Widget:SetRootSize(168, 168)
  end
  BattlePassLogic.SetItemViewComp(Widget, false, true)
end

-- Original source @BattlePassSettlementBase.lua, lines 899-914.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:PlayGetAnim]
BattlePassSettlementBase.PlayGetAnim = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Tab)
  for index, instanceID in pairs(self._tRewardGetSubUIInsIDList) do
    local uiIns, instanceID = Facade.UIManager:GetSubUI(self, UIName2ID.IVCommonItemTemplate, instanceID)
    local Widget = getfromweak(uiIns)
    if Widget then
      Widget:PlayIVAnimation("WBP_CommonItemTemplate_in_special_BP")
    end
  end
  Timer.DelayCall(0.9, function()
    self._bGetAniFinished = true
    Facade.SoundManager:StopUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Tab)
  end, self)
end

-- Original source @BattlePassSettlementBase.lua, lines 922-932.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:PlayAudio]
BattlePassSettlementBase.PlayAudio = function(self)
  Timer.DelayCall(0, function()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Season_Popup)
  end, self)
  Timer.DelayCall(0.8, function()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Icon_Popup_Season)
  end, self)
  Timer.DelayCall(1.33, function()
    Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_BattlePass_1_0_Bar_Popup)
  end, self)
end

-- Original source @BattlePassSettlementBase.lua, lines 934-936.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnNavBack]
BattlePassSettlementBase.OnNavBack = function(self)
  return true
end

-- Original source @BattlePassSettlementBase.lua, lines 940-943.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:MakeCachedDataOfAcquiredRewards]
BattlePassSettlementBase.MakeCachedDataOfAcquiredRewards = function(self)
  logerror("BattlePassSettlementBase:MakeCachedDataOfAcquiredRewards subclass must override")
  error("BattlePassSettlementBase:MakeCachedDataOfAcquiredRewards subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 948-951.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:MakeCachedDataOfSecondaryItems]
BattlePassSettlementBase.MakeCachedDataOfSecondaryItems = function(self)
  logerror("BattlePassSettlementBase:MakeCachedDataOfSecondaryItems subclass must override")
  error("BattlePassSettlementBase:MakeCachedDataOfSecondaryItems subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 954-965.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:OnTipsStateChanged_GamePad]
BattlePassSettlementBase.OnTipsStateChanged_GamePad = function(self)
  if not IsHD() then
    return
  end
  if self.bExpBonusTipsShown then
    self:HideExpBonusTips()
  else
    self:ShowExpBonusTips()
  end
  self.bExpBonusTipsShown = not self.bExpBonusTipsShown
end

-- Original source @BattlePassSettlementBase.lua, lines 975-978.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:FormatExpDisplay]
BattlePassSettlementBase.FormatExpDisplay = function(self, iExp)
  assert(false, "BattlePassSettlementBase:FormatExpDisplay subclass must override")
  return ""
end

-- Original source @BattlePassSettlementBase.lua, lines 983-986.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:GetExpPerLevel]
BattlePassSettlementBase.GetExpPerLevel = function(self)
  logerror("BattlePassSettlementBase:GetExpPerLevel subclass must override")
  error("BattlePassSettlementBase:GetExpPerLevel subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 991-994.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:IsServerDataReady]
BattlePassSettlementBase.IsServerDataReady = function(self)
  logerror("BattlePassSettlementBase:IsServerDataReady subclass must override")
  error("BattlePassSettlementBase:IsServerDataReady subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 998-1001.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:FetchServerData]
BattlePassSettlementBase.FetchServerData = function(self)
  logerror("BattlePassSettlementBase:FetchServerData subclass must override")
  error("BattlePassSettlementBase:FetchServerData subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 1006-1009.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:GetTitleText]
BattlePassSettlementBase.GetTitleText = function(self)
  logerror("BattlePassSettlementBase:GetTitleText subclass must override")
  error("BattlePassSettlementBase:GetTitleText subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 1014-1017.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:IsExpBonusValid]
BattlePassSettlementBase.IsExpBonusValid = function(self)
  logerror("BattlePassSettlementBase:IsExpBonusValid subclass must override")
  error("BattlePassSettlementBase:IsExpBonusValid subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 1024-1027.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:IsLevelRangeIncludeCircle]
BattlePassSettlementBase.IsLevelRangeIncludeCircle = function(self, iLevelA, iLevelB)
  logerror("BattlePassSettlementBase:IsLevelRangeIncludeCircle subclass must override")
  error("BattlePassSettlementBase:IsLevelRangeIncludeCircle subclass must override")
end

-- Original source @BattlePassSettlementBase.lua, lines 1034-1036.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:GetMaxLevel]
BattlePassSettlementBase.GetMaxLevel = function(self)
  return nil
end

-- Original source @BattlePassSettlementBase.lua, lines 1043-1049.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlePassModule.UI.BattlePassSettlementBase][string:_ClampNextLevel]
BattlePassSettlementBase.ClampNextLevel = function(self, iLevel)
  local iMax = self:GetMaxLevel()
  if iMax and 0 < iMax and iLevel >= iMax then
    return iMax
  end
  return iLevel + 1
end

return BattlePassSettlementBase
