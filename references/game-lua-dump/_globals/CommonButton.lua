-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonButton = {}

-- Original source @CommonButton.lua, lines 13-29.
-- First live path: PRIMARY._G[string:CommonButton][string:Ctor]
CommonButton.CommonButton_Ctor = function(self)
  self._wtBtn = self:Wnd("Button_Common", UIButton)
  if self._wtBtn then
    self._wtBtn:OverLoadSound(DFMAudioRes.UIConfirm)
    self._wtBtn:Event("OnClicked", self._OnBtnClicked, self)
    self._wtBtn:Event("OnPressed", self._OnBtnPressed, self)
    self._wtBtn:Event("OnReleased", self._OnBtnReleased, self)
  end
  self._wtStyleSwitcher = self:Wnd("WidgetSwitcher_BG", UIWidgetSwitcher)
  self._wtNameText = self:Wnd("RichTextBlock_Common", UITextBlock)
  self._wtSizeBox = self:Wnd("SizeBox_0", UIWidgetBase)
  self._btnText = ""
  self._callBackIns = nil
  self._btnStyle = 0
  self.bPlayOptionalAnim = setdefault(self.bPlayLifeAnimBP, true)
end

-- Original source @CommonButton.lua, lines 34-40.
-- First live path: PRIMARY._G[string:CommonButton][string:OnInitExtraData]
CommonButton.CommonButton_OnInitExtraData = function(self, bNameSetByCode, btnText, fCallBack, caller, ...)
  self:SetNameByCode(bNameSetByCode)
  self:SetText(btnText)
  if fCallBack then
    self._callBackIns = SafeCallBack(fCallBack, caller, ...)
  end
end

-- Original source @CommonButton.lua, lines 42-46.
-- First live path: PRIMARY._G[string:CommonButton][string:OnOpen]
CommonButton.CommonButton_OnOpen = function(self)
  if self.bPlayOptionalAnim and self.WBP_CommonButtonV1S1_in then
    self:PlayWidgetAnim(self.WBP_CommonButtonV1S1_in, 1, EUMGSequencePlayMode.Forward, 1, true)
  end
end

-- Original source @CommonButton.lua, lines 48-54.
-- First live path: PRIMARY._G[string:CommonButton][string:OnClose]
CommonButton.CommonButton_OnClose = function(self)
  self:StopAllAnimations()
  if self.bPlayOptionalAnim and self.WBP_CommonButtonV1S1_out then
    self:PlayWidgetAnim(self.WBP_CommonButtonV1S1_out)
  end
  self._callBackIns = nil
end

-- Original source @CommonButton.lua, lines 56-58.
-- First live path: PRIMARY._G[string:CommonButton][string:OnAnimStarted]
CommonButton.CommonButton_OnAnimStarted = function(self, anim)
  loginfo("CommonButton:OnAnimStarted(anim)", anim)
end

-- Original source @CommonButton.lua, lines 60-65.
-- First live path: PRIMARY._G[string:CommonButton][string:OnAnimFinished]
CommonButton.CommonButton_OnAnimFinished = function(self, anim)
  loginfo("CommonButton:OnAnimFinished(anim)", anim)
  if self.bPlayOptionalAnim and self.WBP_CommonButtonV1S1_in and anim == self.WBP_CommonButtonV1S1_in then
    self:PlayLoopAni()
  end
end

-- Original source @CommonButton.lua, lines 68-70.
-- First live path: PRIMARY._G[string:CommonButton][string:PlayLoopAni]
CommonButton.CommonButton_PlayLoopAni = function(self)
  self:PlayWidgetAnim(self.WBP_CommonButtonV1S1_loop, 0, EUMGSequencePlayMode.Forward, 1)
end

-- Original source @CommonButton.lua, lines 72-78.
-- First live path: PRIMARY._G[string:CommonButton][string:_OnBtnClicked]
CommonButton.CommonButton_OnBtnClicked = function(self)
  if self._callBackIns then
    self._callBackIns()
  end
  UIAnimationUtil.PlayDefaultButtonClickAnimation(self)
end

-- Original source @CommonButton.lua, lines 80-84.
-- First live path: PRIMARY._G[string:CommonButton][string:_OnBtnPressed]
CommonButton.CommonButton_OnBtnPressed = function(self)
  if self._btnStyle == 0 and self.SetPressedStyle then
    self:SetPressedStyle()
  end
end

-- Original source @CommonButton.lua, lines 86-90.
-- First live path: PRIMARY._G[string:CommonButton][string:_OnBtnReleased]
CommonButton.CommonButton_OnBtnReleased = function(self)
  if self._btnStyle == 0 and self.SetNormalStyle then
    self:SetNormalStyle()
  end
end

-- Original source @CommonButton.lua, lines 94-97.
-- First live path: PRIMARY._G[string:CommonButton][string:SetNameByCode]
CommonButton.CommonButton_SetNameByCode = function(self, bNameSetByCode)
  bNameSetByCode = setdefault(bNameSetByCode, false)
  self:SetCppValue("IsNameSetByCode", bNameSetByCode)
end

-- Original source @CommonButton.lua, lines 99-108.
-- First live path: PRIMARY._G[string:CommonButton][string:SetSize]
CommonButton.CommonButton_SetSize = function(self, width, height)
  if self._wtSizeBox then
    if width then
      self._wtSizeBox:SetWidthOverride(width)
    end
    if height then
      self._wtSizeBox:SetHeightOverride(height)
    end
  end
end

-- Original source @CommonButton.lua, lines 112-139.
-- First live path: PRIMARY._G[string:CommonButton][string:SetBtnStyle]
CommonButton.CommonButton_SetBtnStyle = function(self, idx)
  if type(idx) == "number" then
    if self._wtStyleSwitcher then
      self._wtStyleSwitcher:SetActiveWidgetIndex(idx)
    else
      self._btnStyle = idx
      if self.BP_SetIsEnabledStyle then
        self:BP_SetIsEnabledStyle(idx == 0)
      elseif self.SetNormalStyle and idx == 0 then
        self:SetNormalStyle()
      elseif self.SetDisabledStyle and idx == 1 then
        self:SetDisabledStyle()
      end
    end
  end
  if idx == 1 then
    self:StopAllAnimations()
    self.bPlayOptionalAnim = false
  else
    self.bPlayOptionalAnim = setdefault(self.bPlayLifeAnimBP, true)
    if self.bPlayOptionalAnim then
      self:PlayLoopAni()
    end
  end
end

-- Original source @CommonButton.lua, lines 142-146.
-- First live path: PRIMARY._G[string:CommonButton][string:SetBtnEnable]
CommonButton.CommonButton_SetBtnEnable = function(self, bEnable)
  if self._wtBtn then
    self._wtBtn:SetIsEnabled(bEnable)
  end
end

-- Original source @CommonButton.lua, lines 148-153.
-- First live path: PRIMARY._G[string:CommonButton][string:SetText]
CommonButton.CommonButton_SetText = function(self, btnText)
  if self._wtNameText and btnText then
    self._btnText = btnText
    self._wtNameText:SetText(btnText)
  end
end

-- Original source @CommonButton.lua, lines 155-160.
-- First live path: PRIMARY._G[string:CommonButton][string:GetText]
CommonButton.CommonButton_GetText = function(self)
  if self._btnText == "" and self._wtNameText then
    self._btnText = self._wtNameText:GetText()
  end
  return self._btnText
end

-- Original source @CommonButton.lua, lines 162-164.
-- First live path: PRIMARY._G[string:CommonButton][string:BindClickEvent]
CommonButton.CommonButton_BindClickEvent = function(self, fCallBack, caller, ...)
  self._callBackIns = SafeCallBack(fCallBack, caller, ...)
end

-- Original source @CommonButton.lua, lines 168-172.
-- First live path: PRIMARY._G[string:CommonButton][string:Event]
CommonButton.CommonButton_Event = function(self, delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self:BindClickEvent(fCallback, ...)
  end
end

-- Original source @CommonButton.lua, lines 174-178.
-- First live path: PRIMARY._G[string:CommonButton][string:PlayShowAnimation]
CommonButton.CommonButton_PlayShowAnimation = function(self)
  if self.A_WBP_CommonButtonV2S1_In then
    self:PlayWidgetAnim(self.A_WBP_CommonButtonV2S1_In)
  end
end

-- Original source @CommonButton.lua, lines 180-184.
-- First live path: PRIMARY._G[string:CommonButton][string:OverLoadSound]
CommonButton.CommonButton_OverLoadSound = function(self, sound)
  if self._wtBtn then
    self._wtBtn:OverLoadSound(sound)
  end
end

-- Original source @CommonButton.lua, lines 187-191.
-- First live path: PRIMARY._G[string:CommonButton][string:SetGuideEventOnClick]
CommonButton.CommonButton_SetGuideEventOnClick = function(self, event)
  if self._wtBtn and self._wtBtn.SetGuideEventOnClick then
    self._wtBtn:SetGuideEventOnClick(event)
  end
end

-- Original source @CommonButton.lua, lines 194-198.
-- First live path: PRIMARY._G[string:CommonButton][string:SetIsTriggerGuideEvent]
CommonButton.CommonButton_SetIsTriggerGuideEvent = function(self, bTrigger)
  if self._wtBtn and self._wtBtn.SetGuideEventOnClick then
    self._wtBtn:SetIsTriggerGuideEvent(bTrigger)
  end
end

return CommonButton
