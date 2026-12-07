-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView
-- Debug sources: @CommonReplayPurchaseView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonReplayPurchaseView = {}

-- Original source @CommonReplayPurchaseView.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:StartCountDown].<upvalue:log>
CommonReplayPurchaseView.StartCountDown = function(...)
  loginfo("[CommonReplayPurchaseView]", ...)
end

-- Original source @CommonReplayPurchaseView.lua, lines 18-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:Ctor]
CommonReplayPurchaseView.Ctor = function(self)
  log("Ctor")
  self.evtGiveupReplayPurchase = LuaEvent:NewIns("CommonReplayPurchaseView.evtGiveupReplayPurchase")
  self.evtConfirmReplayPurchase = LuaEvent:NewIns("CommonReplayPurchaseView.evtConfirmReplayPurchase")
  self.localPS = Facade.GameFlowManager:GetPlayerState()
  self.teamNum = self.localPS.MemberInfoList:Num()
  self._wtBtnPurchase = self:Wnd("Button_Buy_AllDied", UIButton)
  self._wtBtnPurchase:Event("OnClicked", self.OnClickedPurchase, self)
  self._wtGiveUpItem = self:Wnd("WBP_TipsPro_Raid_Btn", UIWidgetBase)
  self._wtBtnGiveUp = self._wtGiveUpItem:Wnd("Button_Common", UIButton)
  self._wtBtnGiveUp:Event("OnClicked", self.OnClickedGiveUp, self)
  self._wtTextGiveUp = self:Wnd("DFTextBlock_98", UITextBlock)
  self._wtTextFailedDesc = self:Wnd("Text_FailedDescription", UITextBlock)
  self._wtTextCountDown = self:Wnd("Text_PurchaseCountDown", UITextBlock)
  self._wtRichTextResurretionDesc = self._wtBtnPurchase:Wnd("RichTextBlock_Common", UITextBlock)
  self.ConfirmPurchaseTips = {
    title = "",
    desc = "",
    confirmText = "",
    cancelText = ""
  }
  self.ConfirmExitTips = {
    title = "",
    desc = "",
    confirmText = "",
    cancelText = ""
  }
  if DFHD_LUA == 1 then
    Module.CommonBar:RegStackUIHideBar(self)
  end
end

-- Original source @CommonReplayPurchaseView.lua, lines 62-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:OnOpen]
CommonReplayPurchaseView.OnOpen = function(self)
  log("OnOpen")
  self.TimeLeft = 20
  self._wtTextCountDown:SetText(tostring(self.TimeLeft))
  self.giveUp = false
  local text = string.format(Module.CommonTips.Config.Loc.WaitingForOtherTeamate, 0, self.teamNum)
  self._wtTextGiveUp:SetText(text)
  local text2 = Module.CommonTips.Config.Loc.GiveUp
  self._wtGiveUpItem:BPSetText(text2)
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:AddHudOrState("GHS_CutScene", nil, false)
  else
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if hudStateManager then
      hudStateManager:AddState(UE.GameHUDSate.GHS_CutScene, true)
    end
  end
  self._callbackHandler = UIrisWorldGameplayDelegates.Get(GetWorld()).ClientOnRaidVoteGiveUpInfoChanged:Add(CreateCPlusCallBack(self.OnVoteGiveUpInfoChanged, self))
end

-- Original source @CommonReplayPurchaseView.lua, lines 90-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:OnClose]
CommonReplayPurchaseView.OnClose = function(self)
  local baseHud = ABaseHUD.GetHUD(GetWorld(), 0)
  if baseHud and baseHud:IsUseNewHudFramework() then
    baseHud:RemoveHudOrState("GHS_CutScene", false, false)
  else
    local hudStateManager = UE.HUDStateManager.Get(GetWorld())
    if hudStateManager then
      hudStateManager:RemoveState(UE.GameHUDSate.GHS_CutScene, true)
    end
  end
  self.evtGiveupReplayPurchase:RemoveAllListener()
  self.evtConfirmReplayPurchase:RemoveAllListener()
  self._purchaseTimer:Stop()
  UIrisWorldGameplayDelegates.Get(GetWorld()).ClientOnRaidVoteGiveUpInfoChanged:Remove(self._callbackHandler)
end

-- Original source @CommonReplayPurchaseView.lua, lines 110-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:StartCountDown]
CommonReplayPurchaseView.StartCountDown__L110_136 = function(self, Desc, StartTimestamp, TimeLimit)
  log("StartCountDown", TimeLimit)
  local UIrisWorldGameplayBlueprintHelper = import("IrisWorldGameplayBlueprintHelper")
  local ResurrectionCom = UIrisWorldGameplayBlueprintHelper.GetFirstPlayerResurrectCom(GetWorld())
  if ResurrectionCom then
    local temp_text
    if not ResurrectionCom:IsTempCoinEnough() then
      temp_text = Module.CommonTips.Config.Loc.LackGoldToBuySurvive
      self._wtBtnPurchase:SetIsEnabled(false)
    else
      temp_text = Module.CommonTips.Config.Loc.TeamBackToBattlefield
    end
    local RichText = string.format("<dfmrichtext type=\"img\" id=\"bankNote\"/>%d       %s", ResurrectionCom:GetResurrectionTempCoin(), temp_text)
    self._wtRichTextResurretionDesc:SetText(RichText)
  end
  local CurTimestamp = UGameplayStatics.GetRealTimeSeconds(GetWorld())
  self.TimeLeft = math.ceil(TimeLimit - (CurTimestamp - StartTimestamp))
  self._wtTextFailedDesc:SetText(tostring(Desc))
  self._wtTextCountDown:SetText(self.TimeLeft)
  self._purchaseTimer = Timer:NewIns(1, 0)
  self._purchaseTimer:AddListener(self._PurchaseCountDown, self)
  self._purchaseTimer:Start(false)
end

-- Original source @CommonReplayPurchaseView.lua, lines 138-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:_PurchaseCountDown]
CommonReplayPurchaseView.PurchaseCountDown = function(self)
  self.TimeLeft = self.TimeLeft - 1
  self._wtTextCountDown:SetText(self.TimeLeft)
  if self.TimeLeft <= 0 then
    log("_PurchaseCountDown end")
    self._purchaseTimer:Stop()
    self:Giveup()
  end
end

-- Original source @CommonReplayPurchaseView.lua, lines 149-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:OnClickedPurchase]
CommonReplayPurchaseView.OnClickedPurchase = function(self)
  log("OnClickedPurchase")
  local fOnConfirmCallbackIns = CreateCallBack(function(self)
    self:Purchase()
  end, self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIRaidQuit)
  local title = self.ConfirmPurchaseTips.title
  local des = self.ConfirmPurchaseTips.desc
  local confirmTxt = self.ConfirmPurchaseTips.confirmText
  local cancelTxt = self.ConfirmPurchaseTips.cancelText
  self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(title, fOnConfirmCallbackIns, nil, cancelTxt, confirmTxt)
end

-- Original source @CommonReplayPurchaseView.lua, lines 164-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:OnClickedGiveUp]
CommonReplayPurchaseView.OnClickedGiveUp = function(self)
  log("OnClickedGiveUp")
  self.giveUp = not self.giveUp
  if self.giveUp then
    self._wtGiveUpItem:BPSetText(Module.CommonTips.Config.Loc.GiveUpCancel)
    self._wtBtnPurchase:SetIsEnabled(false)
  else
    self._wtGiveUpItem:BPSetText(Module.CommonTips.Config.Loc.GiveUp)
    self._wtBtnPurchase:SetIsEnabled(true)
  end
  IrisRaidLogic.VoteGiveUp(self.giveUp)
end

-- Original source @CommonReplayPurchaseView.lua, lines 178-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:OnClickedExit]
CommonReplayPurchaseView.OnClickedExit = function(self)
  log("OnClickedExit")
  local fOnConfirmCallbackIns = CreateCallBack(function(self)
    self:Giveup()
  end, self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIRaidQuit)
  local title = self.ConfirmExitTips.title
  local des = self.ConfirmExitTips.desc
  local confirmTxt = self.ConfirmExitTips.confirmText
  local cancelTxt = self.ConfirmExitTips.cancelText
  self.confirmWindowHandle = Module.CommonTips:ShowConfirmWindow(title, fOnConfirmCallbackIns, nil, cancelTxt, confirmTxt)
end

-- Original source @CommonReplayPurchaseView.lua, lines 192-195.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:Purchase]
CommonReplayPurchaseView.Purchase = function(self)
  self.evtConfirmReplayPurchase:Invoke()
  self:CloseView()
end

-- Original source @CommonReplayPurchaseView.lua, lines 197-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:Giveup]
CommonReplayPurchaseView.Giveup = function(self)
  self.evtGiveupReplayPurchase:Invoke()
  self:CloseView()
end

-- Original source @CommonReplayPurchaseView.lua, lines 202-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:CloseView]
CommonReplayPurchaseView.CloseView = function(self)
  log("CommonReplayPurchaseView:CloseView")
  self._purchaseTimer:Stop()
  Module.CommonTips.Field.purchaseReplayView = nil
  Facade.UIManager:CloseUIByHandle(self.confirmWindowHandle)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonReplayPurchaseView.lua, lines 210-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonReplayPurchaseView][string:OnVoteGiveUpInfoChanged]
CommonReplayPurchaseView.OnVoteGiveUpInfoChanged = function(self, GiveUpVotePlayers)
  log("OnVoteGiveUpInfoChanged")
  local giveUpNum = GiveUpVotePlayers:Num()
  local text = string.format(Module.CommonTips.Config.Loc.WaitingForOtherTeamate, giveUpNum, self.teamNum)
  self._wtTextGiveUp:SetText(text)
  if giveUpNum == self.teamNum then
    self:Giveup()
  end
end

return CommonReplayPurchaseView
