-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem
-- Debug sources: @QuestChapterItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestChapterItem = {}

-- Original source @QuestChapterItem.lua, lines 8-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:Ctor]
QuestChapterItem.Ctor = function(self)
  self._wtMerchantImage = self:Wnd("wMerchantImage", UIImage)
  self._wtQuestChapButton = self:Wnd("wQuestChapButton", UIButton)
  self._wtQuestChapButton:Event("OnClicked", self._OnQuestChapBtnClicked, self)
  self._wtLockTipsButton = self:Wnd("wLockTipsButton", UIButton)
  self._wtLockTipsButton:Event("OnClicked", self._OnTipsBtnClicked, self)
  self._wtPrestigeButton = self:Wnd("wPrestigeButton", UIButton)
  self._wtPrestigeButton:Event("OnClicked", self._OnPrestigeBtnClicked, self)
  self._wtPrestigeButton:Event("OnHovered", self._OnHoverBtn, self)
  self._wtPrestigeButton:Event("OnUnHovered", self._OnUnHoverBtn, self)
  self._wtPrestigeIcon = self:Wnd("wPrestigeIcon", UIImage)
  self._wtChapterNameTxt = self:Wnd("wChapterNameTxt", UITextBlock)
  self._wtLockCanvas = self:Wnd("wLockCanvas", UIWidgetBase)
  self._wtUnlockVertical = self:Wnd("wUnlockVertical", UIScrollBox)
  self._chapterIdx = 0
  self._wtTraderCenterType = self:Wnd("wTraderCenterType", UITextBlock)
  self._wtTraderCenterPrestige = self:Wnd("wTraderCenterPrestige", UITextBlock)
  self._wtPrestigeLV = self:Wnd("wPrestigeLV", UITextBlock)
  self._wtRedDotTipsWidget = self:Wnd("wredDotTipsWidget", UIWidgetBase)
  self._wtSeasonCountTimeTex = self:Wnd("DFTextBlock_CountDownTime", UITextBlock)
  self._bChapterOpened = false
  if DFHD_LUA == 1 then
    self._wtChapterNameTxt:SetCppValue("WrapTextAt", 600)
  else
    self._wtChapterNameTxt:SetCppValue("WrapTextAt", 400)
  end
  self._timerHandle = nil
end

-- Original source @QuestChapterItem.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:OnOpen]
QuestChapterItem.OnOpen = function(self)
end

-- Original source @QuestChapterItem.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:OnShow]
QuestChapterItem.OnShow = function(self)
  self:_AddEventListener()
end

-- Original source @QuestChapterItem.lua, lines 55-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:OnHide]
QuestChapterItem.OnHide = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
  self:_RemoveEventListener()
end

-- Original source @QuestChapterItem.lua, lines 64-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:OnClose]
QuestChapterItem.OnClose = function(self)
  self:_RemoveEventListener()
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
  if self.curReddotProxy ~= nil then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self.curReddotProxy)
    self.curReddotProxy = nil
  end
  Facade.UIManager:ClearSubUIByParent(self, self._wtUnlockVertical)
end

-- Original source @QuestChapterItem.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:GetIndex]
QuestChapterItem.GetIndex = function(self)
  return self._chapterIdx
end

-- Original source @QuestChapterItem.lua, lines 84-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:SetQuestLineChapInfo]
QuestChapterItem.SetQuestLineChapInfo = function(self, chapterIdx, lineInfo)
  if lineInfo == nil then
    return
  end
  self._bInLineOpenPanel = false
  self._lineInfo = lineInfo
  self._chapterIdx = chapterIdx or self._chapterIdx
  self:_SetClickable(false)
  self._wtPrestigeButton:Visible()
  self:_InitChapterInfo()
  self:_UpdateQuestChapterState()
  if IsHD() then
    Module.Quest.Config.evtQuestItemClickable:Invoke(self._wtPrestigeButton)
  end
  if self.curReddotProxy ~= nil then
    Module.ReddotTrie:UnRegisterStaticReddotDot(self.curReddotProxy)
    self.curReddotProxy = nil
  end
  if self.curReddotProxy == nil then
    local key = string.format("TakeAndReward_QuestLine%s", self._lineInfo.questLineId)
    local data = Module.ReddotTrie:GetReddotData(EReddotTrieObserverType.Quest, key)
    if data == nil then
      return
    end
    self.curReddotProxy = Module.ReddotTrie:RegisterStaticReddotDot(self._wtRedDotTipsWidget, {
      {reddotData = data}
    })
  end
end

-- Original source @QuestChapterItem.lua, lines 119-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:SetFactOpenInfo]
QuestChapterItem.SetFactOpenInfo = function(self, name, img)
  if not string.isempty(img) then
    self._wtMerchantImage:AsyncSetImagePath(img, true)
  end
  self._wtTraderCenterType:SetText(Module.Quest.Config.Loc.QuestSeasonContract)
  self._wtChapterNameTxt:SetText(name)
  self._wtChapterNameTxt:PlayAnim_ComputeTextBlock()
  self._wtTraderCenterType:SelfHitTestInvisible()
end

-- Original source @QuestChapterItem.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:SetPrestigeButtonHide]
QuestChapterItem.SetPrestigeButtonHide = function(self)
  self._wtPrestigeButton:Collapsed()
  self._bInLineOpenPanel = true
end

-- Original source @QuestChapterItem.lua, lines 134-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:SetSystemOpenState]
QuestChapterItem.SetSystemOpenState = function(self)
  self:SetType(4)
  self._wtRedDotTipsWidget:Collapsed()
end

-- Original source @QuestChapterItem.lua, lines 140-156.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:PlayShowAni]
QuestChapterItem.PlayShowAni = function(self, time)
  self:StopWidgetAnim(self.WBP_TaskChapter_Item_out)
  self:StopWidgetAnim(self.WBP_TaskChapter_Item_in)
  self:Collapsed()
  self:SetRenderOpacity(0)
  Timer.DelayCall(time, function(self)
    self:SetRenderOpacity(1)
    self:SelfHitTestInvisible()
    self:StopAllAnimations()
    self:PlayWidgetAnimAt(self.WBP_TaskChapter_Item_in, 0, 1, EUMGSequencePlayMode.Forward, 1)
  end, self)
end

-- Original source @QuestChapterItem.lua, lines 158-191.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_InitChapterInfo]
QuestChapterItem.InitChapterInfo = function(self)
  if self._lineInfo == nil then
    return
  end
  if not string.isempty(self._lineInfo.lineCover) then
    self._wtMerchantImage.usingImagePath = nil
    self._wtMerchantImage:AsyncSetImagePath(self._lineInfo.lineCover)
  end
  self._wtTraderCenterType:SelfHitTestInvisible()
  self._wtPrestigeLV:SelfHitTestInvisible()
  local merchantStruct = Server.ShopServer:GetMerchantStructById(self._lineInfo.merchantId)
  if merchantStruct then
    local prestigeConfig = merchantStruct:GetPrestigeConfig()
    self._wtPrestigeIcon:AsyncSetImagePath(prestigeConfig.sprite_path)
    self._wtTraderCenterType:SetText(merchantStruct.traderConfig.TraderCenterType)
    self._wtTraderCenterType:PlayAnim_ComputeTextBlock()
    self._wtTraderCenterPrestige:SetText(merchantStruct.traderConfig.TraderCenterType)
    self._wtPrestigeLV:SetText(string.format(Module.Quest.Config.Loc.levelText, merchantStruct:GetPrestigeData().level or 1))
  end
  self._wtChapterNameTxt:SetText(self._lineInfo.lineName)
  self._wtChapterNameTxt:PlayAnim_ComputeTextBlock()
  self._wtQuestChapButton:Visible()
  self:SetDownBtnType(0)
end

-- Original source @QuestChapterItem.lua, lines 194-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_OnQuestChapBtnClicked]
QuestChapterItem.OnQuestChapBtnClicked = function(self)
  if self.IsReward then
    return
  end
  Module.Quest.Config.evtQuestChapterBtnClicked:Invoke()
  if self._chapterIdx == 1 then
    LogAnalysisTool.SignButtonClicked(10080024)
  elseif self._chapterIdx == 2 then
    LogAnalysisTool.SignButtonClicked(10080025)
  elseif self._chapterIdx == 3 then
    LogAnalysisTool.SignButtonClicked(10080026)
  elseif self._chapterIdx == 4 then
    LogAnalysisTool.SignButtonClicked(10080027)
  elseif self._chapterIdx == 5 then
    LogAnalysisTool.SignButtonClicked(10080028)
  elseif self._chapterIdx == 6 then
    LogAnalysisTool.SignButtonClicked(10080040)
  end
  Module.Quest:SetToDetailFromSource(Module.Quest.Config.EEnterToDetailType.Chapter)
  Module.Quest:OpenSOLQuestDetailView(self._lineInfo, nil)
end

-- Original source @QuestChapterItem.lua, lines 218-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_OnTipsBtnClicked]
QuestChapterItem.OnTipsBtnClicked = function(self)
  if self._lineInfo:IsLineOpend() == false then
    Module.CommonTips:ShowSimpleTip(Module.Quest.Config.Loc.questLineLocked2)
  end
end

-- Original source @QuestChapterItem.lua, lines 224-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_OnPrestigeBtnClicked]
QuestChapterItem.OnPrestigeBtnClicked = function(self)
  LogAnalysisTool.SignButtonClicked(10080029)
  if self._lineInfo.merchantId <= 0 or self._bInLineOpenPanel then
    return
  end
  Module.Shop:ShowPrestigeUsagePanel(self._lineInfo.merchantId)
end

-- Original source @QuestChapterItem.lua, lines 232-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_OnHoverBtn]
QuestChapterItem.OnHoverBtn = function(self)
  if self._lineInfo.merchantId <= 0 or self._bInLineOpenPanel then
    return
  end
  self:SetDownBtnType(1)
end

-- Original source @QuestChapterItem.lua, lines 239-245.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_OnUnHoverBtn]
QuestChapterItem.OnUnHoverBtn = function(self)
  if self._bInLineOpenPanel then
    return
  end
  self:SetDownBtnType(0)
end

-- Original source @QuestChapterItem.lua, lines 247-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_OnUnlockQuestChapter]
QuestChapterItem.OnUnlockQuestChapter = function(self, ...)
  if not self._bChapterOpened and self._lineInfo and self._lineInfo:IsLineOpend() then
    self._bChapterOpened = self._lineInfo:IsLineOpend()
    self:_OpenQuestLine()
  end
end

-- Original source @QuestChapterItem.lua, lines 258-262.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_AddEventListener]
QuestChapterItem.AddEventListener = function(self)
  self:AddLuaEvent(Server.QuestServer.Events.evtUpdateQuestState, self._OnUnlockQuestChapter, self)
  self:AddLuaEvent(Server.QuestServer.Events.evtUpdateSeasonLevel, self._OnUnlockQuestChapter, self)
  self:AddLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded, self._OnPrestigeLvUpgraded, self)
end

-- Original source @QuestChapterItem.lua, lines 264-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_RemoveEventListener]
QuestChapterItem.RemoveEventListener = function(self)
  self:RemoveLuaEvent(Server.QuestServer.Events.evtUpdateQuestState)
  self:RemoveLuaEvent(Server.QuestServer.Events.evtUpdateSeasonLevel)
  self:RemoveLuaEvent(Server.RoleInfoServer.Events.evtPrestigeLvUpgraded)
end

-- Original source @QuestChapterItem.lua, lines 270-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_RefreshReddotTips]
QuestChapterItem.RefreshReddotTips = function(self)
  if self._lineInfo and self._lineInfo:IsLineOpend() then
    local notifyQuestInfo = Server.QuestServer:GetNotifyQuestInQuestLine(self._lineInfo)
    if 0 < #notifyQuestInfo then
      self._wtRedDotTipsWidget:SelfHitTestInvisible()
      self._wtRedDotTipsWidget:BpSetReddotType(0)
    else
      self._wtRedDotTipsWidget:Collapsed()
    end
  end
end

-- Original source @QuestChapterItem.lua, lines 282-285.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_SetClickable]
QuestChapterItem.SetClickable = function(self, bClickable)
  self:SetCppValue("bSwallowClick", bClickable)
  self:SetCppValue("bHandleClick", bClickable)
end

-- Original source @QuestChapterItem.lua, lines 287-297.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_OnPrestigeLvUpgraded]
QuestChapterItem.OnPrestigeLvUpgraded = function(self)
  if self._lineInfo == nil then
    return
  end
  self._wtPrestigeLV:SetText(string.format(Module.Quest.Config.Loc.levelText, Server.ShopServer:GetMerchantStructById(self._lineInfo.merchantId):GetPrestigeData().level or 1))
end

-- Original source @QuestChapterItem.lua, lines 299-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_UpdateQuestChapterState]
QuestChapterItem.UpdateQuestChapterState = function(self)
  if self._lineInfo == nil then
    return
  end
  self._bChapterOpened = self._lineInfo:IsLineOpend()
  if self._bChapterOpened then
    self:_OpenQuestLine()
  else
    self:_LockQuestLine()
  end
end

-- Original source @QuestChapterItem.lua, lines 312-321.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_OpenQuestLine]
QuestChapterItem.OpenQuestLine = function(self)
  self:_SetClickable(true)
  self:SetType(0)
  if IsHD() then
    Module.Quest.Config.evtQuestItemClickable:Invoke(self._wtQuestChapButton)
  end
end

-- Original source @QuestChapterItem.lua, lines 324-353.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestChapterItem][string:_LockQuestLine]
QuestChapterItem.LockQuestLine = function(self)
  self:_SetClickable(false)
  self:SetType(1)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtUnlockVertical)
  for _, id in ipairs(self._lineInfo.openLimits) do
    if id then
      local itemIns = Facade.UIManager:AddSubUI(self, UIName2ID.QuestLockStateItem, self._wtUnlockVertical, nil, id, true)
      itemIns = getfromweak(itemIns)
      itemIns.Slot:SetPadding(FMargin(0, 0, 0, 10))
    end
  end
  if self._lineInfo.openLevel ~= 0 then
    local itemIns = Facade.UIManager:AddSubUI(self, UIName2ID.QuestLockStateItem, self._wtUnlockVertical, nil, self._lineInfo.openLevel, false)
    itemIns = getfromweak(itemIns)
    itemIns.Slot:SetPadding(FMargin(0, 0, 0, 10))
  end
end

return QuestChapterItem
