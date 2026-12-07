-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard
-- Debug sources: @InGameInviteCard.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InGameInviteCard = {}

-- Original source @InGameInviteCard.lua, lines 12-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:Ctor]
InGameInviteCard.Ctor = function(self)
  self._wtNoReceiveInviteChecbox = self:Wnd("wtDFCommonCheckBoxWithText", DFCheckBoxWithText)
  self._wtNoReceiveInviteChecbox:Event("OnCheckStateChanged", self.OnNoReceiveCheckboxStateChanged, self)
  self._wtTitleTxt = self:Wnd("DFTextBlock_67", UITextBlock)
  self._wtInviteContent = self:Wnd("DFRichTextBlock_0", UITextBlock)
  if IsHD() then
    self._wtInputSummaryAgree = self:Wnd("WBP_TopBarHD_InputSummary", InputSummaryItemHD)
    self._wtInputSummaryRefuse = self:Wnd("WBP_TopBarHD_InputSummary_1", InputSummaryItemHD)
    self._wtInputSummaryAgree:Visible()
    self._wtInputSummaryRefuse:Visible()
  else
    self._wtRefuseBtn = self:Wnd("WBP_CommonButtonV2S2_37", DFCommonButtonOnly)
    self._wtRefuseBtn:Event("OnClicked", self.OnRefuseBtnClick, self)
    self._wtAgressBtn = self:Wnd("WBP_CommonButtonV2S1", DFCommonButtonOnly)
    self._wtAgressBtn:Event("OnClicked", self.OnAgreeBtnClick, self)
  end
  self._wtProgressBar = self:Wnd("DFProgressBar_56", UIProgressBar)
end

-- Original source @InGameInviteCard.lua, lines 34-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:OnOpen]
InGameInviteCard.OnOpen = function(self)
  self:UpdateAllContent()
  self:AddLuaEvent(Module.Chat.Config.evtInGamePreBookCardUpdate, self.SomethingChange, self)
  if IsHD() then
    local acceptEventProxyAgree = SafeCallBack(self.OnAgreeBtnClick, self)
    self._wtInputSummaryAgree.bUseActionNameOverride = false
    self._wtInputSummaryAgree:SetDataByActionOrAxisName("QuickResYes", acceptEventProxyAgree)
    self._wtInputSummaryAgree.eventProxy = acceptEventProxyAgree
    local acceptEventProxyRefuse = SafeCallBack(self.OnRefuseBtnClick, self)
    self._wtInputSummaryRefuse.bUseActionNameOverride = false
    self._wtInputSummaryRefuse:SetDataByActionOrAxisName("QuickResNo", acceptEventProxyRefuse)
    self._wtInputSummaryRefuse.eventProxy = acceptEventProxyRefuse
  end
end

-- Original source @InGameInviteCard.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:OnClose]
InGameInviteCard.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @InGameInviteCard.lua, lines 55-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:OnShow]
InGameInviteCard.OnShow = function(self)
  if IsHD() then
    self._wtInputSummaryAgree:Visible()
    self._wtInputSummaryRefuse:Visible()
  end
end

-- Original source @InGameInviteCard.lua, lines 62-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:OnHide]
InGameInviteCard.OnHide = function(self)
  self:ClearTween()
end

-- Original source @InGameInviteCard.lua, lines 66-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:OnNoReceiveCheckboxStateChanged]
InGameInviteCard.OnNoReceiveCheckboxStateChanged = function(self, bChecked)
  if bChecked then
    Module.Chat.Config.evtNoReceiveIngameInvite:Invoke()
  else
    Module.Chat.Config.evtNoReceiveIngameInvite:Invoke()
  end
end

-- Original source @InGameInviteCard.lua, lines 75-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:OnRefuseBtnClick]
InGameInviteCard.OnRefuseBtnClick = function(self)
  local dataValue, index = Module.Team.Field.GameTeamInviteViewModel:GetTheOldestPendingReq()
  if dataValue and index then
    Module.Team.Field.GameTeamInviteViewModel:RejectInviteByIndex(index)
  end
end

-- Original source @InGameInviteCard.lua, lines 82-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:OnAgreeBtnClick]
InGameInviteCard.OnAgreeBtnClick = function(self)
  local dataValue, index = Module.Team.Field.GameTeamInviteViewModel:GetTheOldestPendingReq()
  if dataValue and index then
    Module.Team.Field.GameTeamInviteViewModel:AgreeInviteByIndex(index)
  end
end

-- Original source @InGameInviteCard.lua, lines 89-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:SomethingChange]
InGameInviteCard.SomethingChange = function(self, reason)
  self:UpdateAllContent()
end

-- Original source @InGameInviteCard.lua, lines 93-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:UpdateAllContent]
InGameInviteCard.UpdateAllContent = function(self)
  if Module.Team.Field.GameTeamInviteViewModel:GetPendingSum() > 0 then
    local dataValue, index = Module.Team.Field.GameTeamInviteViewModel:GetTheOldestPendingReq()
    if dataValue then
      self:UpdateTopContent(dataValue)
      self:UpdateMiddleContent(dataValue)
      self:UpdateBottomContent(dataValue)
    end
  end
end

-- Original source @InGameInviteCard.lua, lines 104-127.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:UpdateTopContent]
InGameInviteCard.UpdateTopContent = function(self, dataValue)
  local titleText = ""
  if REGION_CN then
    titleText = Module.Preparation.Config.Tips.InviteTeam
    if dataValue.inviteType == "TeamApply" then
      titleText = Module.Preparation.Config.Tips.ApplicateTeam
    end
  else
    local targetTxt = "[" .. tostring(Module.Team.Field.GameTeamInviteViewModel:GetPendingSum()) .. "]"
    self._wtTitleTxt:SetText(targetTxt)
    return
  end
  local targetTxt = StringUtil.Key2StrFormat(Module.Chat.Config.Loc.InGamePreBookPendingNum, {
    stableText = titleText,
    numText = Module.Team.Field.GameTeamInviteViewModel:GetPendingSum()
  })
  self._wtTitleTxt:SetText(targetTxt)
end

-- Original source @InGameInviteCard.lua, lines 129-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:UpdateMiddleContent]
InGameInviteCard.UpdateMiddleContent = function(self, dataValue)
  local modeName = Module.Team.Field.GameTeamInviteViewModel:GetTargetModeStr(dataValue) or ""
  local targetLocText = Module.Chat.Config.Loc.InGamePreBookInvite
  local displayContent = ChatLogic.InGameInviteContentMake(targetLocText, modeName, dataValue.custom_invitestate)
  local showTxt = string.format("<customstyle color=\"Color_Chat_Friend\">%s：</>%s", ChatLogic.GetInGameInviteOrApplyNickName(dataValue), displayContent)
  self._wtInviteContent:SetText(showTxt)
end

-- Original source @InGameInviteCard.lua, lines 138-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:UpdateBottomContent]
InGameInviteCard.UpdateBottomContent = function(self, dataValue)
  local curTime = TimeUtil:GetCurrentTime()
  local costTime = math.max(0, curTime - dataValue.custom_arrive_time)
  if costTime <= 0 then
    self._wtProgressBar:SetPercent(0.0)
  else
    local targetNum = math.max(0, 1 - costTime * 1.0 / Module.Social.Config.DEFAULT_APPOINT_COLD_TIME)
    self._wtProgressBar:SetPercent(targetNum)
  end
  if 0 < Module.Social.Config.DEFAULT_APPOINT_COLD_TIME - costTime then
    self:StartTween(Module.Social.Config.DEFAULT_APPOINT_COLD_TIME - costTime)
  end
end

-- Original source @InGameInviteCard.lua, lines 155-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:ClearTween]
InGameInviteCard.ClearTween = function(self)
  if self._tween then
    self._tween:cancel()
    self._tween = nil
  end
end

-- Original source @InGameInviteCard.lua, lines 162-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:StartTween]
InGameInviteCard.StartTween = function(self, remainTime)
  self:ClearTween()
  self._tween = Facade.TweenManager:CreateTweener(remainTime, {X = remainTime}, {X = 0}, "linear")
  self._tween:OnUpdate(self, self.OnCountdown)
end

-- Original source @InGameInviteCard.lua, lines 168-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Children.InGameInviteCard][string:OnCountdown]
InGameInviteCard.OnCountdown = function(self, tween)
  self._wtProgressBar:SetPercent(tonumber(tween.subject.X) / tonumber(Module.Social.Config.DEFAULT_APPOINT_COLD_TIME))
  if tween:IsFinish() then
    self._tween = nil
  end
end

return InGameInviteCard
