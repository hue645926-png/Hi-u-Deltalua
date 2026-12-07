-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton
-- Debug sources: @ItemDetailSliderButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailSliderButton = {}

-- Original source @ItemDetailSliderButton.lua, lines 14-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton][string:Ctor]
ItemDetailSliderButton.Ctor = function(self)
  self._wtAddMinusWidget = self:Wnd("wtAddMinusWidget", CommonAddDecSlider)
  self._curSliderNum = 1
  self._moduleData = {}
end

-- Original source @ItemDetailSliderButton.lua, lines 20-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton][string:OnInitExtraData]
ItemDetailSliderButton.OnInitExtraData = function(self, itemStruct, btnTypeList, addtionPanelSlot, defaultValue)
  self._itemStruct = itemStruct
  self._btnType = btnTypeList[1]
  local bEnable = true
  if self._btnType.bEnable == false or type(self._btnType.bEnable) == GlobalStr.FUNCTION and not self._btnType.bEnable(self._itemStruct) then
    bEnable = false
  end
  self._wtBtn:SetBtnEnable(bEnable)
  local btnText = self:_InitBtnText()
  if self._btnType.fOnClick then
    self._wtBtn:BindClickEvent(self._OnConformBtnClicked, self)
  end
  if self._btnType.styleIndex then
    if self._wtBtn.DFCommonButton then
      self._wtBtn.DFCommonButton:SetIsEnabledStyle(self._btnType.styleIndex == 0)
    elseif self._wtBtn.SetBtnStyle then
      self._wtBtn:SetBtnStyle(self._btnType.styleIndex)
    end
  elseif self._wtBtn.SetBtnStyle then
    self._wtBtn:SetBtnStyle(0)
  end
  self._curSliderNum = defaultValue or 1
  self._wtNumText:SetText(string.format("%d/%d", self._curSliderNum, self._itemStruct.num))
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
    self._wtAddMinusWidget:InitWidget(self._OnValueChanged, self, 1, self._itemStruct.num, self._curSliderNum)
  end
end

-- Original source @ItemDetailSliderButton.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton][string:SetText]
ItemDetailSliderButton.SetText = function(self, btnText)
  self._wtBtn:SetText(btnText)
end

-- Original source @ItemDetailSliderButton.lua, lines 77-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton][string:SetBtnStyle]
ItemDetailSliderButton.SetBtnStyle = function(self, idx)
  self._wtBtn:SetBtnStyle(idx)
  if self._moduleData then
    self._wtAddMinusWidget:SetModuleUnlock(self._moduleData, self._OnValueChanged, self, 1, self._itemStruct.num, self._curSliderNum)
  end
end

-- Original source @ItemDetailSliderButton.lua, lines 86-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton][string:Event]
ItemDetailSliderButton.Event = function(self, delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self._wtBtn:BindClickEvent(fCallback, ...)
  end
end

-- Original source @ItemDetailSliderButton.lua, lines 92-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton][string:_OnValueChanged]
ItemDetailSliderButton.OnValueChanged = function(self, curValue, minValue, maxValue)
  if self._curSliderNum ~= curValue then
    self._curSliderNum = curValue
    self._wtNumText:SetText(string.format("%d/%d", curValue, maxValue))
    Module.ItemDetail.Config.evtItemDetailSilderValueChanged:Invoke(curValue, minValue, maxValue, self)
    self:_InitBtnText()
  end
end

-- Original source @ItemDetailSliderButton.lua, lines 101-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton][string:_OnConformBtnClicked]
ItemDetailSliderButton.OnConformBtnClicked = function(self)
  self._btnType.fOnClick(self._itemStruct, self._curSliderNum)
  Module.ItemDetail.Config.evtItemDetailSliderBtnClicked:Invoke()
end

-- Original source @ItemDetailSliderButton.lua, lines 106-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSliderButton][string:_InitBtnText]
ItemDetailSliderButton.InitBtnText = function(self)
  local btnText = ""
  if type(self._btnType.txt) == GlobalStr.FUNCTION then
    btnText = self._btnType.txt(self._itemStruct, self._curSliderNum)
    if self._btnType.txtStyle then
      btnText = string.format(self._btnType.txtStyle, btnText)
    end
    self._wtBtn:SetText(btnText)
  elseif self._btnType.txt and self._btnType.txt ~= "" then
    btnText = string.format(self._btnType.txt, self._curSliderNum)
    if self._btnType.txtStyle then
      btnText = string.format(self._btnType.txtStyle, btnText)
    end
    self._wtBtn:SetText(btnText)
  end
  return btnText
end

return ItemDetailSliderButton
