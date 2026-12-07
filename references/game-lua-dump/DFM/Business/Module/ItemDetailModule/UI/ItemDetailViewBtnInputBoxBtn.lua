-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn
-- Debug sources: @ItemDetailViewBtnInputBoxBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailViewBtnInputBoxBtn = {}

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 14-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:Ctor]
ItemDetailViewBtnInputBoxBtn.Ctor = function(self)
  self._wtDFCommonAddDecInputBox = self:Wnd("wtDFCommonAddDecInputBox", DFCommonAddDecInputBox)
  self._wtDFNamedSlot = self:Wnd("DFNamedSlot_Button", UINamedSlot)
  self._wtDFBtn = self:Wnd("_wtDFCommonBtn", DFCommonButtonOnly)
  self._wtDFBtn:Event("OnClicked", self._OnConformBtnClicked, self)
  self._wtDFBtn:Event("OnDeClicked", self._OnConformBtnClicked, self)
  self._wtAnchorRoot = self:Wnd("DFCanvasPanel_3", UIWidgetBase)
  self._wtGroupDesTipCheckBox = self:Wnd("WBP_DFCommonCheckInstruction", DFCheckBoxOnly)
  self._wtDesTipAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowDesTips, self._OnHideDesTips)
  if DFHD_LUA == 1 then
    self._wtGroupDesTipCheckBox:ClearSound()
  else
    self._wtGroupDesTipCheckBox:SetCallback(self._OnCheckStateChanged, self)
  end
  if IsHD() then
    self._wtDFBtn:SetCanbeFocusable(false)
  end
  self._minNum = 1
  self._customCallbackIns = nil
  self._curInputNum = 1
  self._moduleData = {}
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:OnInitExtraData]
ItemDetailViewBtnInputBoxBtn.OnInitExtraData = function(self, itemStruct, btnTypeList, addtionPanelSlot, defaultValue, defaultStepValue, defaultMinValue)
  self:InitInputData(itemStruct, btnTypeList, addtionPanelSlot, defaultValue, defaultStepValue, defaultMinValue)
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 46-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:InitInputData]
ItemDetailViewBtnInputBoxBtn.InitInputData = function(self, itemStruct, btnTypeList, addtionPanelSlot, defaultValue, defaultStepValue, defaultMinValue)
  self._itemStruct = itemStruct
  self._btnType = btnTypeList[1]
  self._curInputNum = defaultValue or 1
  self._firstInitInputNum = defaultValue or 1
  self._inputStepNum = defaultStepValue or 1
  self._minNum = defaultMinValue or 1
  if self._btnType and not self._btnType.moduleID then
    self._wtDFCommonAddDecInputBox:InitNum(self._firstInitInputNum, self._inputStepNum, self._minNum, self._itemStruct.num)
  end
  local bEnable = true
  if self._btnType.bEnable == false or type(self._btnType.bEnable) == GlobalStr.FUNCTION and not self._btnType.bEnable(self._itemStruct) then
    bEnable = false
  end
  self._wtDFBtn:SetIsEnabled(bEnable)
  local btnText = self:_InitBtnText()
  if self._btnType.fOnClick then
    self._customCallbackIns = SafeCallBack(self._btnType.fOnClick)
  end
  if self._btnType.styleIndex then
    if self._wtDFBtn.SetIsEnabledStyle then
      self._wtDFBtn:SetIsEnabledStyle(self._btnType.styleIndex == 0)
    elseif self._wtDFBtn.DFCommonButton then
      self._wtDFBtn.DFCommonButton:SetIsEnabledStyle(self._btnType.styleIndex == 0)
    elseif self._wtDFBtn.SetBtnStyle then
      self._wtDFBtn:SetBtnStyle(self._btnType.styleIndex)
    end
  elseif self._wtDFBtn.SetBtnStyle then
    self._wtDFBtn:SetBtnStyle(0)
  end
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
    self._wtDFCommonAddDecInputBox:Event("OnAddDecInputBoxCurNumChanged", self._OnAddDecInputBoxCurNumChanged, self)
    self._wtDFCommonAddDecInputBox:Event("OnAddDecInputBoxCurNumCommitted", self._OnAddDecInputBoxCurNumCommitted, self)
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 109-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:OnShowBegin]
ItemDetailViewBtnInputBoxBtn.OnShowBegin = function(self)
  if IsHD() then
    self:_InitGamepadInputs()
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 115-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:OnHideBegin]
ItemDetailViewBtnInputBoxBtn.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadInputs()
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 122-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:OnOpen]
ItemDetailViewBtnInputBoxBtn.OnOpen = function(self)
  if self._btnType and not self._btnType.moduleID then
    self._wtDFCommonAddDecInputBox:InitNum(self._firstInitInputNum, self._inputStepNum, self._minNum, self._itemStruct.num)
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 128-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_OnAddDecInputBoxCurNumChanged]
ItemDetailViewBtnInputBoxBtn.OnAddDecInputBoxCurNumChanged = function(self, curNum, changeNum)
  logframe("ItemDetailViewBtnInputBoxBtn:_OnAddDecInputBoxCurNumChanged(curNum, changeNum)", curNum, changeNum)
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 132-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_OnAddDecInputBoxCurNumCommitted]
ItemDetailViewBtnInputBoxBtn.OnAddDecInputBoxCurNumCommitted = function(self, curNum, changeNum)
  logframe("ItemDetailViewBtnInputBoxBtn:_OnAddDecInputBoxCurNumCommitted(curNum, changeNum)", curNum, changeNum)
  if self._curInputNum ~= curNum then
    self._curInputNum = curNum
    Module.ItemDetail.Config.evtItemDetailInputBoxValueChanged:Invoke(curNum, self._minNum, self._itemStruct.num, self)
    self:_InitBtnText()
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 142-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:SetText]
ItemDetailViewBtnInputBoxBtn.SetText = function(self, btnText)
  self._wtDFBtn:SetMainTitle(btnText)
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 148-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:SetBtnStyle]
ItemDetailViewBtnInputBoxBtn.SetBtnStyle = function(self, idx)
  if idx == 0 then
    self._wtDFBtn:SetIsEnabledStyle(true)
  else
    self._wtDFBtn:SetIsEnabledStyle(false)
  end
  if self._moduleData then
    self._wtDFCommonAddDecInputBox:SetModuleUnlock(self._moduleData, self._OnValueChanged, self, self._minNum, self._itemStruct.num, self._curInputNum)
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 161-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:Event]
ItemDetailViewBtnInputBoxBtn.Event = function(self, delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self._customCallbackIns = SafeCallBack(fCallback, ...)
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 167-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_OnConformBtnClicked]
ItemDetailViewBtnInputBoxBtn.OnConformBtnClicked = function(self)
  if self._customCallbackIns then
    self._customCallbackIns(self._itemStruct, self._curInputNum)
  end
  Module.ItemDetail.Config.evtItemDetailInputBoxBtnClicked:Invoke()
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 174-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_InitBtnText]
ItemDetailViewBtnInputBoxBtn.InitBtnText = function(self)
  local btnText = ""
  if type(self._btnType.txt) == GlobalStr.FUNCTION then
    btnText = self._btnType.txt(self._itemStruct, self._curInputNum)
    if self._btnType.txtStyle then
      btnText = string.format(self._btnType.txtStyle, btnText)
    end
    self._wtDFBtn:SetMainTitle(btnText)
  elseif self._btnType.txt and self._btnType.txt ~= "" then
    btnText = string.format(self._btnType.txt, self._curInputNum)
    if self._btnType.txtStyle then
      btnText = string.format(self._btnType.txtStyle, btnText)
    end
    self._wtDFBtn:SetMainTitle(btnText)
  end
  return btnText
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 193-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_InitGamepadInputs]
ItemDetailViewBtnInputBoxBtn.InitGamepadInputs = function(self)
  if self._btnType and self._btnType.bDisabledBtnGamepad then
    return
  end
  if not self._gamepadHandle then
    self._gamepadHandle = self:AddInputActionBinding("Comfirm_LongPressLeft_Gamepad", EInputEvent.IE_Pressed, self._wtDFBtn.ButtonClick, self._wtDFBtn, EDisplayInputActionPriority.UI_Pop)
    self._wtDFBtn:SetDisplayInputActionWithLongPress(self._gamepadHandle, self, "Comfirm_LongPressLeft_Gamepad", true, nil, true)
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 205-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_DisableGamepadInputs]
ItemDetailViewBtnInputBoxBtn.DisableGamepadInputs = function(self)
  if self._gamepadHandle then
    self:RemoveInputActionBinding(self._gamepadHandle)
    self._gamepadHandle = nil
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 213-215.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:SetDesText]
ItemDetailViewBtnInputBoxBtn.SetDesText = function(self, desTxt)
  self.groupDescription = desTxt
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 217-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_OnShowDesTips]
ItemDetailViewBtnInputBoxBtn.OnShowDesTips = function(self)
  self:_OnHideDesTips()
  self._desTipHandle = Module.CommonTips:ShowCommonMessageWithAnchor(self.groupDescription, self._wtDesTipAnchor)
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 222-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_OnHideDesTips]
ItemDetailViewBtnInputBoxBtn.OnHideDesTips = function(self)
  if self._desTipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._desTipHandle, self._wtDesTipAnchor)
    self._desTipHandle = nil
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 230-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:_OnCheckStateChanged]
ItemDetailViewBtnInputBoxBtn.OnCheckStateChanged = function(self, bChecked)
  if bChecked then
    self:_OnShowDesTips()
  else
    self:_OnHideDesTips()
  end
end

-- Original source @ItemDetailViewBtnInputBoxBtn.lua, lines 238-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailViewBtnInputBoxBtn][string:VisibleTipsAnchor]
ItemDetailViewBtnInputBoxBtn.VisibleTipsAnchor = function(self, bVisible, txt)
  self.groupDescription = txt
  self._wtAnchorRoot:SetVisibility(bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
end

return ItemDetailViewBtnInputBoxBtn
