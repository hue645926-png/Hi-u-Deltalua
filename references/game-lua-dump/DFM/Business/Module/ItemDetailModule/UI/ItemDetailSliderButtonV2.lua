-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2
-- Debug sources: @ItemDetailSliderButtonV2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailSliderButtonV2 = {}

-- Original source @ItemDetailSliderButtonV2.lua, lines 14-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:Ctor]
ItemDetailSliderButtonV2.Ctor = function(self)
  self._wtDFCommonAddDecSliderV1 = self:Wnd("wtDFCommonAddDecSliderV1", DFCommonAddDecSlider)
  self._wtDFBtn = self:Wnd("_wtDFCommonBtn", DFCommonButtonOnly)
  self._wtDFBtn:Event("OnClicked", self._OnConformBtnClicked, self)
  self._wtDFBtn:Event("OnDeClicked", self._OnConformBtnClicked, self)
  self._wtSliderTitleTxt = self:Wnd("wtSliderTitleTxt", UITextBlock)
  self._wtBtn2Panel = self:Wnd("DFCanvasPanel_0", UIPanel)
  self._wtBtn2 = self:Wnd("WBP_DFCommonButtonV1S2", DFCommonButtonOnly)
  self._wtBtn2:Event("OnClicked", self._OnBtn2Clicked, self)
  self._wtBtn2:Event("OnDeClicked", self._OnBtn2DeClicked, self)
  self._wtDFBtn:SetCanbeFocusable(false)
  self._customCallbackIns = nil
  self._curSliderNum = 1
  self._moduleData = {}
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 33-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:OnInitExtraData]
ItemDetailSliderButtonV2.OnInitExtraData = function(self, itemStruct, btnTypeList, addtionPanelSlot, defaultValue, defaultStepValue, defaultMaxValue, defaultMinValue)
  self._itemStruct = itemStruct
  self._btnType = btnTypeList[1]
  local bEnable = true
  if self._btnType.bEnable == false or type(self._btnType.bEnable) == GlobalStr.FUNCTION and not self._btnType.bEnable(self._itemStruct) then
    bEnable = false
  end
  self._wtDFBtn:SetIsEnabled(bEnable)
  if self._btnType.bBtnGrey ~= nil and type(self._btnType.bBtnGrey) == "boolean" then
    self._wtDFBtn:SetIsEnabledStyle(not self._btnType.bBtnGrey)
  end
  local btnText = self:_InitBtnText()
  if self._btnType.fOnClick then
    self._customCallbackIns = SafeCallBack(self._btnType.fOnClick)
  end
  if self._btnType.styleIndex then
    if self._wtDFBtn.DFCommonButton then
      self._wtDFBtn.DFCommonButton:SetIsEnabledStyle(self._btnType.styleIndex == 0)
    elseif self._wtDFBtn.SetBtnStyle then
      self._wtDFBtn:SetBtnStyle(self._btnType.styleIndex)
    end
  elseif self._wtDFBtn.SetBtnStyle then
    self._wtDFBtn:SetBtnStyle(0)
  end
  self._curSliderNum = defaultValue or 1
  self._sliderStepNum = defaultStepValue or 1
  self._sliderMinNum = defaultMinValue or 1
  self._sliderMaxNum = defaultMaxValue or self._itemStruct.num
  self._wtNumText:SetText(StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.SliderNum, {
    CurSliderNum = tostring(self._curSliderNum),
    MaxSliderNum = tostring(self._sliderMaxNum)
  }))
  if self._btnType.moduleID then
    self._moduleData = {
      moduleID = self._btnType.moduleID,
      fOnClickCallback = self._OnConformBtnClicked,
      caller = self,
      bGrey = self._btnType.bGrey,
      bShowUnlockTips = self._btnType.bShowUnlockTips,
      bShowUnlockBtnTxt = self._btnType.bShowUnlockBtnTxt,
      bIntercept = self._btnType.bIntercept,
      originalEnable = bEnable,
      originalBtnTxt = btnText
    }
    Module.ModuleUnlock:SetButtonModuleUnlock(self, self._moduleData)
  else
    self._wtDFCommonAddDecSliderV1:Event("OnAddDecSliderCurNumChanged", self._OnValueChanged, self)
  end
  Timer.DelayCall(0, function()
    if self._btnType.PressedSoundNameAudioRes and self._wtDFBtn.SetPressedSoundName then
      self._wtDFBtn:SetPressedSoundName(self._btnType.PressedSoundNameAudioRes)
    end
    if self._btnType.HoveredSoundNameAudioRes and self._wtDFBtn.SetHoveredSoundName then
      self._wtDFBtn:SetHoveredSoundName(self._btnType.HoveredSoundNameAudioRes)
    end
  end, self)
  if not self._btnType.moduleID then
    self._wtDFCommonAddDecSliderV1:InitNum(self._curSliderNum, self._sliderStepNum, self._sliderMinNum, self._sliderMaxNum)
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 111-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:OnShow]
ItemDetailSliderButtonV2.OnShow = function(self)
  if not self._btnType.moduleID then
    self._wtDFCommonAddDecSliderV1:InitNum(self._curSliderNum, self._sliderStepNum, self._sliderMinNum, self._sliderMaxNum)
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:SetText]
ItemDetailSliderButtonV2.SetText = function(self, btnText)
  self._wtDFBtn:SetMainTitle(btnText)
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 123-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:SetBtnStyle]
ItemDetailSliderButtonV2.SetBtnStyle = function(self, idx)
  if idx == 0 then
    self._wtDFBtn:SetIsEnabledStyle(true)
  else
    self._wtDFBtn:SetIsEnabledStyle(false)
  end
  if self._moduleData then
    self._wtDFCommonAddDecSliderV1:SetModuleUnlock(self._moduleData, self._OnValueChanged, self, 1, self._sliderMaxNum, self._curSliderNum)
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 134-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:SetBtnVisible]
ItemDetailSliderButtonV2.SetBtnVisible = function(self, bVisible)
  if self._wtDFBtn then
    if bVisible then
      self._wtDFBtn:Visible()
    else
      self._wtDFBtn:Collapsed()
    end
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 144-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:SetSliderTitleText]
ItemDetailSliderButtonV2.SetSliderTitleText = function(self, titleTxt)
  self._wtSliderTitleTxt:SetText(titleTxt)
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 148-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:InitSliderNum]
ItemDetailSliderButtonV2.InitSliderNum = function(self, curSliderNum, sliderStepNum, sliderMinNum, sliderMaxNum)
  self._curSliderNum = curSliderNum or 1
  self._sliderStepNum = sliderStepNum or 1
  self._sliderMinNum = sliderMinNum or 1
  self._sliderMaxNum = sliderMaxNum or 1
  self._wtNumText:SetText(StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.SliderNum, {
    CurSliderNum = tostring(self._curSliderNum),
    MaxSliderNum = tostring(self._sliderMaxNum)
  }))
  self._wtDFCommonAddDecSliderV1:InitNum(self._curSliderNum, self._sliderStepNum, self._sliderMinNum, self._sliderMaxNum)
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 162-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:Event]
ItemDetailSliderButtonV2.Event = function(self, delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self._customCallbackIns = SafeCallBack(fCallback, ...)
  elseif delegateName == "OnAddDecSliderCurNumChanged" then
    self._wtDFCommonAddDecSliderV1:Event("OnAddDecSliderCurNumChanged", fCallback, ...)
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 170-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:InitBtn2Content]
ItemDetailSliderButtonV2.InitBtn2Content = function(self, bShow, bEnableStyle, btnText, clickedCallback, deClickedCallback)
  if isvalid(self._wtBtn2Panel) then
    if bShow then
      self._wtBtn2Panel:SelfHitTestInvisible()
    else
      self._wtBtn2Panel:Collapsed()
    end
  end
  if isvalid(self._wtBtn2) then
    self._wtBtn2:SetIsEnabledStyle(bEnableStyle)
    if btnText then
      self._wtBtn2:SetMainTitle(btnText)
    end
  end
  self._btn2ClickedCallback = clickedCallback
  self._btn2DeClickedCallback = deClickedCallback
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 188-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:_OnBtn2Clicked]
ItemDetailSliderButtonV2.OnBtn2Clicked = function(self)
  if self._btn2ClickedCallback then
    self._btn2ClickedCallback()
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 194-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:_OnBtn2DeClicked]
ItemDetailSliderButtonV2.OnBtn2DeClicked = function(self)
  if self._btn2DeClickedCallback then
    self._btn2DeClickedCallback()
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 200-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:_OnValueChanged]
ItemDetailSliderButtonV2.OnValueChanged = function(self, curNum, changeNum)
  if self._curSliderNum ~= curNum then
    self._curSliderNum = curNum
    self._wtNumText:SetText(StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.SliderNum, {
      CurSliderNum = tostring(self._curSliderNum),
      MaxSliderNum = tostring(self._sliderMaxNum)
    }))
    Module.ItemDetail.Config.evtItemDetailSilderValueChanged:Invoke(curNum, 1, self._sliderMaxNum, self)
    self:_InitBtnText()
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 212-217.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:_OnConformBtnClicked]
ItemDetailSliderButtonV2.OnConformBtnClicked = function(self)
  if self._customCallbackIns then
    self._customCallbackIns(self._itemStruct, self._curSliderNum)
  end
  Module.ItemDetail.Config.evtItemDetailSliderBtnClicked:Invoke()
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 219-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:_OnConformBtnClicked_Gamepad]
ItemDetailSliderButtonV2.OnConformBtnClicked_Gamepad = function(self)
  self:_OnConformBtnClicked()
  Facade.SoundManager:PlayUIAudioEvent(self._btnType.PressedSoundNameAudioRes)
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 224-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:_InitBtnText]
ItemDetailSliderButtonV2.InitBtnText = function(self)
  local btnText = ""
  if type(self._btnType.txt) == GlobalStr.FUNCTION then
    btnText = self._btnType.txt(self._itemStruct, self._curSliderNum)
    if self._btnType.txtStyle then
      btnText = string.format(self._btnType.txtStyle, btnText)
    end
    self._wtDFBtn:SetMainTitle(btnText)
  elseif self._btnType.txt and self._btnType.txt ~= "" then
    btnText = string.format(self._btnType.txt, self._curSliderNum)
    if self._btnType.txtStyle then
      btnText = string.format(self._btnType.txtStyle, btnText)
    end
    self._wtDFBtn:SetMainTitle(btnText)
  end
  return btnText
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 242-254.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:SetPricePanel]
ItemDetailSliderButtonV2.SetPricePanel = function(self, desText, moneyText)
  if self._wtDescText_1 and self._wtMoneyText then
    if desText and moneyText then
      self._wtDescText_1:Visible()
      self._wtMoneyText:Visible()
      self._wtDescText_1:SetText(desText)
      self._wtMoneyText:SetText(moneyText)
    else
      self._wtDescText_1:Collapsed()
      self._wtMoneyText:Collapsed()
    end
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 257-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:InitShortcuts]
ItemDetailSliderButtonV2.InitShortcuts = function(self, ...)
  local args = {
    ...
  }
  local InActionName = args[1]
  local InfCallback = args[2]
  local InOwner = args[3]
  local InButton = args[4]
  if InActionName and InfCallback and InOwner and InButton then
    local ActionHandler = self:AddInputActionBinding(InActionName, EInputEvent.IE_Pressed, InCallbackFunc, InIns, EDisplayInputActionPriority.UI_Pop)
    InButton:SetDisplayInputActionWithLongPress(ActionHandler, self, InActionName, true, nil, true)
  else
    local ActionHandler = self:AddInputActionBinding("ArmedForce_Purchase_Gamepad", EInputEvent.IE_Pressed, self._OnConformBtnClicked_Gamepad, self, EDisplayInputActionPriority.UI_Pop)
    self._wtDFBtn:SetDisplayInputActionWithLongPress(ActionHandler, self, "ArmedForce_Purchase_Gamepad", true, nil, true)
  end
  return ActionHandler
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 273-277.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:RemoveShortcuts]
ItemDetailSliderButtonV2.RemoveShortcuts = function(self, InActionHandler)
  if InActionHandler then
    self:RemoveInputActionBinding(InActionHandler)
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 279-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:SetBtn2DisplayInputAction]
ItemDetailSliderButtonV2.SetBtn2DisplayInputAction = function(self, ...)
  if not IsHD() then
    return
  end
  if self._wtBtn2 then
    self._wtBtn2:SetDisplayInputAction(...)
  end
end

-- Original source @ItemDetailSliderButtonV2.lua, lines 288-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButtonV2][string:InitDecAddInputActionName]
ItemDetailSliderButtonV2.InitDecAddInputActionName = function(self, ...)
  if not IsHD() then
    return
  end
  if self._wtDFCommonAddDecSliderV1 then
    self._wtDFCommonAddDecSliderV1:InitDecAddInputActionName(...)
  end
end

return ItemDetailSliderButtonV2
