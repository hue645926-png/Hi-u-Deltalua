-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @NumSliderComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local NumSliderComponent = {}

-- Original source @NumSliderComponent.lua, lines 26-42.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:Ctor]
NumSliderComponent.NumSliderComponent_Ctor = function(self)
  self._bEnabled = true
  self.minSplitNum = nil
  self.curSplitNum = nil
  self.maxSplitNum = nil
  self._fOnNumChangeCallback = nil
  self._wtIns = nil
  self._wtAddBtn = nil
  self._wtMinusBtn = nil
  self._wtSliderBar = nil
  self.bHasBtn = false
  self.bHasSlider = false
end

-- Original source @NumSliderComponent.lua, lines 44-55.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:Destroy]
NumSliderComponent.NumSliderComponent_Destroy = function(self)
  self._bEnabled = false
  self._fOnNumChangeCallback = nil
  self._wtIns = nil
  self._wtAddBtn = nil
  self._wtMinusBtn = nil
  self._wtSliderBar = nil
  self._wtSliderHandle = nil
  self._wtCustomUpInvalidCallback = nil
  self._wtCustomDownInvalidCallback = nil
end

-- Original source @NumSliderComponent.lua, lines 58-86.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:InitComponent]
NumSliderComponent.NumSliderComponent_InitComponent = function(self, params)
  if not self._bEnabled then
    return
  end
  self.minSplitNum = params.MinNum
  self.maxSplitNum = params.MaxNum
  self.curSplitNum = params.CurNum
  self._fOnNumChangeCallback = params.Callback
  self._wtIns = params.Ins
  if params.AddBtn and params.MinusBtn then
    self.bHasBtn = true
    self._wtAddBtn = params.AddBtn
    self._wtAddBtn:Event("OnClicked", self.OnAddBtnClick, self)
    self._wtMinusBtn = params.MinusBtn
    self._wtMinusBtn:Event("OnClicked", self.OnMinusBtnClick, self)
  end
  if params.ProgressBar and params.Slider then
    self.bHasSlider = true
    self._wtSliderBar = params.ProgressBar
    self._wtSliderHandle = params.Slider
    self._wtSliderHandle:Event("OnValueChanged", self.OnSliderValueChanged, self)
  end
  self._wtCustomUpInvalidCallback = params.CustomUpInvalidCallback
  self._wtCustomDownInvalidCallback = params.CustomDownInvalidCallback
end

-- Original source @NumSliderComponent.lua, lines 88-97.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:SetData]
NumSliderComponent.NumSliderComponent_SetData = function(self, Min, Max, Cur)
  if not self._bEnabled then
    return
  end
  self.minSplitNum = Min
  self.curSplitNum = Cur
  self.maxSplitNum = Max
  self:RefreshView()
end

-- Original source @NumSliderComponent.lua, lines 99-101.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:GetCurNum]
NumSliderComponent.NumSliderComponent_GetCurNum = function(self)
  return self.curSplitNum
end

-- Original source @NumSliderComponent.lua, lines 103-110.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:OnSliderValueChanged]
NumSliderComponent.NumSliderComponent_OnSliderValueChanged = function(self, Value)
  if not self._bEnabled then
    return
  end
  self.curSplitNum = math.round(Value)
  self:RefreshView()
end

-- Original source @NumSliderComponent.lua, lines 112-126.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:OnMinusBtnClick]
NumSliderComponent.NumSliderComponent_OnMinusBtnClick = function(self)
  if not self._bEnabled then
    return
  end
  if self.curSplitNum <= self.minSplitNum then
    if self._wtCustomDownInvalidCallback then
      self._wtCustomDownInvalidCallback(self._wtIns)
    end
    return
  end
  self.curSplitNum = self.curSplitNum - 1
  self:RefreshView()
end

-- Original source @NumSliderComponent.lua, lines 128-142.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:OnAddBtnClick]
NumSliderComponent.NumSliderComponent_OnAddBtnClick = function(self)
  if not self._bEnabled then
    return
  end
  if self.curSplitNum >= self.maxSplitNum then
    if self._wtCustomUpInvalidCallback then
      self._wtCustomUpInvalidCallback(self._wtIns)
    end
    return
  end
  self.curSplitNum = self.curSplitNum + 1
  self:RefreshView()
end

-- Original source @NumSliderComponent.lua, lines 144-193.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:RefreshView]
NumSliderComponent.NumSliderComponent_RefreshView = function(self)
  if not self._bEnabled then
    return
  end
  if self.curSplitNum == nil then
    return
  end
  if self.bHasSlider then
    self._wtSliderHandle:SetMinValue(self.minSplitNum)
    if self.minSplitNum == self.maxSplitNum then
      local tolerance = 0.01
      self._wtSliderHandle:SetMaxValue(self.minSplitNum + tolerance)
    else
      self._wtSliderHandle:SetMaxValue(self.maxSplitNum)
    end
    self._wtSliderHandle:SetValue(self.curSplitNum)
    local numerator = self.curSplitNum - self.minSplitNum
    local denominator = self.maxSplitNum - self.minSplitNum
    local percent
    if 0 < denominator then
      percent = numerator / denominator
    else
      percent = 0
    end
    self._wtSliderBar:SetPercent(percent)
  end
  if self.bHasBtn then
    if not self._wtCustomDownInvalidCallback then
      if self.curSplitNum <= self.minSplitNum then
        self._wtMinusBtn:SetIsEnabled(false)
      else
        self._wtMinusBtn:SetIsEnabled(true)
      end
    end
    if not self._wtCustomUpInvalidCallback then
      if self.curSplitNum < self.maxSplitNum then
        self._wtAddBtn:SetIsEnabled(true)
      else
        self._wtAddBtn:SetIsEnabled(false)
      end
    end
  end
  self:ExecuteCallback()
end

-- Original source @NumSliderComponent.lua, lines 195-202.
-- First live path: PRIMARY._G[string:NumSliderComponent][string:ExecuteCallback]
NumSliderComponent.NumSliderComponent_ExecuteCallback = function(self)
  if not self._bEnabled then
    return
  end
  if self._fOnNumChangeCallback and self._wtIns then
    self._fOnNumChangeCallback(self._wtIns, self.curSplitNum, self.minSplitNum, self.maxSplitNum)
  end
end

return NumSliderComponent
