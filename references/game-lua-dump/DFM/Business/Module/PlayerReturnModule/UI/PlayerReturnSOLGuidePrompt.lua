-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt
-- Debug sources: @PlayerReturnSOLGuidePrompt.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PlayerReturnSOLGuidePrompt = {}

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 16-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:Ctor]
PlayerReturnSOLGuidePrompt.Ctor = function(self)
  self._wtCancelBtn = self:Wnd("wtCommonButtonV1S2", DFCommonButtonOnly)
  self._wtConfirmBtn = self:Wnd("wtCommonButtonV1S1", DFCommonButtonOnly)
  self._wtPromptText = self:Wnd("DFRichTextBlock_61", UITextBlock)
  self._wtRewardBox = self:Wnd("DFScrollBox_170", UIWidgetBase)
  self._wtPromptText:SetText(self.Loc.Prompt)
  self._wtConfirmBtn:Event("OnClicked", self._OnConfirmClicked, self)
  self._wtCancelBtn:Event("OnClicked", self._OnCancelClicked, self)
  self._wtCommonPopFrame = self:Wnd("wtCommonPopWin", CommonPopWindows)
  self._wtCommonPopFrame:BindCloseCallBack(CreateCallBack(self._OnCloseBtnClicked, self))
  if IsHD() then
    self._inputMgr = InputBindingAgent.New(self)
    self._wtConfirmBtn:SetDisplayInputAction("Common_ButtonLeft_Gamepad", nil, nil, true)
    self._inputMgr:AddBinding("Confirm", {
      actionName = "Common_ButtonLeft_Gamepad",
      callback = self._OnConfirmClicked,
      caller = self,
      displayPriority = EDisplayInputActionPriority.UI_Pop
    }, true)
    self._wtCancelBtn:SetDisplayInputAction("Common_ButtonTop_Gamepad", nil, nil, true)
    self._inputMgr:AddBinding("Cancel", {
      actionName = "Common_ButtonTop_Gamepad",
      callback = self._OnCancelClicked,
      caller = self,
      displayPriority = EDisplayInputActionPriority.UI_Pop
    }, true)
  end
  self._reply = false
  self._hasReply = false
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 55-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:OnOpen]
PlayerReturnSOLGuidePrompt.OnOpen = function(self)
  self._wtConfirmBtn:SetMainTitle(self.Loc.Confirm)
  self._wtCancelBtn:SetMainTitle(self.Loc.Cancel)
  local itemInfo = Facade.TableManager:GetRowColumnsByKey("GuideGlobalConst", "ReturnTutorialReward", "Value")
  itemInfo = string.split(itemInfo, ",")
  local item = ItemBase:NewIns(tonumber(itemInfo[1] or 0), tonumber(itemInfo[2] or 1))
  local weakWidget = Facade.UIManager:AddSubUI(self, UIName2ID.IVCommonItemTemplate, self._wtRewardBox)
  local itemIcon = getfromweak(weakWidget)
  if not itemIcon then
    return
  end
  itemIcon:InitItem(item)
  itemIcon:SetRootSize(168, 168)
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 72-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:_ProcessReply]
PlayerReturnSOLGuidePrompt.ProcessReply = function(self, choice)
  if self._hasReply then
    return
  end
  self._hasReply = true
  local statID = PlayerReturnStatistics:GetRestartSOLGuideChoiceStatID(choice)
  LogAnalysisTool.SignButtonClicked(statID)
  self._reply = choice == "accept"
  logwarning("PlayerReturnSOLGuidePrompt:Reply", choice)
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 82-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:_OnConfirmClicked]
PlayerReturnSOLGuidePrompt.OnConfirmClicked = function(self)
  self:_ProcessReply("accept")
  Facade.UIManager:CloseUI(self)
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 87-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:_OnCancelClicked]
PlayerReturnSOLGuidePrompt.OnCancelClicked = function(self)
  self:_ProcessReply("decline")
  Facade.UIManager:CloseUI(self)
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:_OnCloseBtnClicked]
PlayerReturnSOLGuidePrompt.OnCloseBtnClicked = function(self)
  self:_ProcessReply("ignore")
  Facade.UIManager:CloseUI(self)
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 97-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:OnClose]
PlayerReturnSOLGuidePrompt.OnClose = function(self)
  if not self._hasReply then
    self:_ProcessReply("ignore")
  end
  Facade.UIManager:ClearAllSubUI(self)
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 104-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:OnShowBegin]
PlayerReturnSOLGuidePrompt.OnShowBegin = function(self)
  if IsHD() then
    self._inputMgr:Activate("Confirm")
    self._inputMgr:Activate("Cancel")
  end
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 111-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:OnHideBegin]
PlayerReturnSOLGuidePrompt.OnHideBegin = function(self)
  if IsHD() then
    self._inputMgr:DeactivateAll()
  end
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:GetReply]
PlayerReturnSOLGuidePrompt.GetReply = function(self)
  return self._reply
end

-- Original source @PlayerReturnSOLGuidePrompt.lua, lines 122-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PlayerReturnModule.UI.PlayerReturnSOLGuidePrompt][string:DoPrompt]
PlayerReturnSOLGuidePrompt.DoPrompt = function()
  local p = Promise.New()
  OnceListener.AsyncShowUIAndWait(UIName2ID.PlayerReturnSOLGuidePrompt):Then(function(uiIns)
    return uiIns:GetReply()
  end, function()
    return false
  end):PassThrough(p)
  return p
end

return PlayerReturnSOLGuidePrompt
