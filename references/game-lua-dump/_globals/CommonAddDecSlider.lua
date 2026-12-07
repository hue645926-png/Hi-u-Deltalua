-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonAddDecSlider.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonAddDecSlider = {}

-- Original source @CommonAddDecSlider.lua, lines 14-32.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:Ctor]
CommonAddDecSlider.CommonAddDecSlider_Ctor = function(self)
  self._minSplitNum = 0
  self._curSplitNum = 0
  self._maxSplitNum = 0
  self._minSelectNum = 0
  self._maxSelectNum = 0
  self._wtMinusBtn = self:Wnd("MinusBtn", UIButton)
  self._wtMinusBtn:Event("OnClicked", self.OnMinusBtnClick, self)
  self._wtPlusBtn = self:Wnd("PlusBtn", UIButton)
  self._wtPlusBtn:Event("OnClicked", self.OnAddBtnClick, self)
  self._wtSliderBar = self:Wnd("SliderBar", UIProgressBar)
  self._wtSliderHandle = self:Wnd("SliderHandle", UIWidgetBase)
  self._wtSliderHandle:Event("OnValueChanged", self.OnSliderValueChanged, self)
  self._wtSliderHandle:Event("OnMouseCaptureEnd", self._MouseCaptureEnd, self)
  self.OnNumChangeEvent = LuaEvent:NewIns("CommonAddDecSlider.OnNumChange")
end

-- Original source @CommonAddDecSlider.lua, lines 34-36.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:OnClose]
CommonAddDecSlider.CommonAddDecSlider_OnClose = function(self)
  self.OnNumChangeEvent:RemoveAllListener()
end

-- Original source @CommonAddDecSlider.lua, lines 38-58.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:InitWidget]
CommonAddDecSlider.CommonAddDecSlider_InitWidget = function(self, fCallback, callerIns, minNum, maxNum, curNum, minCanSelectNum, maxCanSelectNum, isRunCallBack)
  minNum = setdefault(minNum, 1)
  maxNum = setdefault(maxNum, 1)
  isRunCallBack = setdefault(isRunCallBack, true)
  if fCallback then
    self.OnNumChangeEvent:AddListener(fCallback, callerIns)
  end
  self._minSplitNum = minNum
  self._maxSplitNum = maxNum
  minCanSelectNum = setdefault(minCanSelectNum, minNum)
  maxCanSelectNum = setdefault(maxCanSelectNum, maxNum)
  self._minSelectNum = minCanSelectNum
  self._maxSelectNum = maxCanSelectNum
  self._curSplitNum = math.clamp(curNum, self._minSelectNum, self._maxSelectNum)
  if self.SetRange then
    self:SetRange(minNum, maxNum, self._curSplitNum)
  end
  self:RefreshView(isRunCallBack)
end

-- Original source @CommonAddDecSlider.lua, lines 60-62.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:GetCurNum]
CommonAddDecSlider.CommonAddDecSlider_GetCurNum = function(self)
  return self._curSplitNum
end

-- Original source @CommonAddDecSlider.lua, lines 64-68.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:SetCurNum]
CommonAddDecSlider.CommonAddDecSlider_SetCurNum = function(self, curNum, isRun)
  isRun = setdefault(isRun, false)
  self._curSplitNum = curNum
  self:RefreshView(isRun)
end

-- Original source @CommonAddDecSlider.lua, lines 70-73.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:SetMaxNum]
CommonAddDecSlider.CommonAddDecSlider_SetMaxNum = function(self, num)
  self._maxSplitNum = num
  self._wtSliderHandle:SetMaxValue(self._maxSplitNum)
end

-- Original source @CommonAddDecSlider.lua, lines 75-78.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:SetMinNum]
CommonAddDecSlider.CommonAddDecSlider_SetMinNum = function(self, num)
  self._minSplitNum = num
  self._wtSliderHandle:SetMinValue(self._minSplitNum)
end

-- Original source @CommonAddDecSlider.lua, lines 80-115.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:RefreshView]
CommonAddDecSlider.CommonAddDecSlider_RefreshView = function(self, runCallBack)
  runCallBack = setdefault(runCallBack, true)
  self._wtSliderHandle:SetMinValue(self._minSplitNum)
  self._wtSliderHandle:SetMaxValue(self._maxSplitNum)
  if self._curSplitNum <= self._minSelectNum then
    self._wtMinusBtn:SetIsEnabled(false)
  else
    self._wtMinusBtn:SetIsEnabled(true)
  end
  if self._curSplitNum < self._maxSelectNum then
    self._wtPlusBtn:SetIsEnabled(true)
  else
    self._wtPlusBtn:SetIsEnabled(false)
  end
  self._wtSliderHandle:SetValue(self._curSplitNum)
  local sliderPercent = 0
  if self._maxSplitNum == 1 then
    sliderPercent = 1
  else
    local rangeSplitNum = self._maxSplitNum - self._minSplitNum
    if rangeSplitNum ~= 0 then
      sliderPercent = (self._curSplitNum - self._minSplitNum) / rangeSplitNum
    end
  end
  self._wtSliderBar:SetPercent(sliderPercent)
  if runCallBack then
    self:ExecuteCallback()
  end
end

-- Original source @CommonAddDecSlider.lua, lines 117-127.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:OnSliderValueChanged]
CommonAddDecSlider.CommonAddDecSlider_OnSliderValueChanged = function(self, Value)
  if Value > self._maxSplitNum then
    return
  end
  if Value < self._minSplitNum then
    return
  end
  self._curSplitNum = math.clamp(math.round(Value), self._minSelectNum, self._maxSelectNum)
  self:RefreshView()
end

-- Original source @CommonAddDecSlider.lua, lines 129-140.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:OnMinusBtnClick]
CommonAddDecSlider.CommonAddDecSlider_OnMinusBtnClick = function(self)
  if self._Unavailable then
    Module.CommonTips:ShowSimpleTip(self._errorTips)
    return
  end
  if self._curSplitNum <= self._minSelectNum then
    return
  end
  self._curSplitNum = self._curSplitNum - 1
  self:RefreshView()
end

-- Original source @CommonAddDecSlider.lua, lines 142-153.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:OnAddBtnClick]
CommonAddDecSlider.CommonAddDecSlider_OnAddBtnClick = function(self)
  if self._Unavailable then
    Module.CommonTips:ShowSimpleTip(self._errorTips)
    return
  end
  if self._curSplitNum >= self._maxSelectNum then
    return
  end
  self._curSplitNum = self._curSplitNum + 1
  self:RefreshView()
end

-- Original source @CommonAddDecSlider.lua, lines 155-157.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:ExecuteCallback]
CommonAddDecSlider.CommonAddDecSlider_ExecuteCallback = function(self)
  self.OnNumChangeEvent:Invoke(self._curSplitNum, self._minSplitNum, self._maxSplitNum)
end

-- Original source @CommonAddDecSlider.lua, lines 159-169.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:InitUnavailableWidget]
CommonAddDecSlider.CommonAddDecSlider_InitUnavailableWidget = function(self, tips)
  self._Unavailable = true
  self._errorTips = tips
  self._wtSliderHandle:SetMinValue(0)
  self._wtSliderHandle:SetMaxValue(1)
  self._wtSliderHandle:SetValue(0)
  self._wtSliderBar:SetPercent(0)
  self._wtMinusBtn:SetBackgroundColor(Facade.ColorManager:GetLinerColor("Basic_White(30%)"))
  self._wtPlusBtn:SetBackgroundColor(Facade.ColorManager:GetLinerColor("Basic_White(30%)"))
  self._wtSliderHandle:SetIsEnabled(false)
end

-- Original source @CommonAddDecSlider.lua, lines 171-185.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:SetModuleUnlock]
CommonAddDecSlider.CommonAddDecSlider_SetModuleUnlock = function(self, moduleData, fCallback, callerIns, minNum, maxNum, curNum, minCanSelectNum, maxCanSelectNum)
  if not moduleData.moduleID then
    return
  end
  if not moduleData.bIsUnlocked then
    self:InitUnavailableWidget(moduleData.unlocktips)
  else
    self._Unavailable = false
    self._wtSliderHandle:SetIsEnabled(true)
    self._wtMinusBtn:SetBackgroundColor(Facade.ColorManager:GetLinerColor("Basic_White"))
    self._wtPlusBtn:SetBackgroundColor(Facade.ColorManager:GetLinerColor("Basic_White"))
    self:InitWidget(fCallback, callerIns, minNum, maxNum, curNum, minCanSelectNum, maxCanSelectNum)
  end
end

-- Original source @CommonAddDecSlider.lua, lines 187-191.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:_MouseCaptureEnd]
CommonAddDecSlider.CommonAddDecSlider_MouseCaptureEnd = function(self)
  if self._endCallback then
    self._endCallback()
  end
end

-- Original source @CommonAddDecSlider.lua, lines 193-195.
-- First live path: PRIMARY._G[string:CommonAddDecSlider][string:BindMouseEndCallBack]
CommonAddDecSlider.CommonAddDecSlider_BindMouseEndCallBack = function(self, callerIns, caller)
  self._endCallback = SafeCallBack(callerIns, caller)
end

return CommonAddDecSlider
