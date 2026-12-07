-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC
-- Debug sources: @RouletteText_PC.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RouletteText_PC = {}

-- Original source @RouletteText_PC.lua, lines 31-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:Ctor]
RouletteText_PC.Ctor = function(self)
  self._itemWrap = nil
  self._bSelected = false
  self._wtIcon = self:Wnd("wtIcon", UIImage)
  self._wtText_1 = self:Wnd("wtText_1", UITextBlock)
  self._wtText_2 = self:Wnd("wtText_2", UITextBlock)
  self._wtRadialProgress = self:Wnd("DFRadialImage_67", URadialImage)
  self._wtLockText = self:Wnd("wtText_Block", UITextBlock)
  self._lockTimerHandle = nil
  self._lockDuration = 0
  self._lockElapsed = 0
end

-- Original source @RouletteText_PC.lua, lines 58-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:OnHide]
RouletteText_PC.OnHide = function(self)
end

-- Original source @RouletteText_PC.lua, lines 71-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:InitByItemWrap]
RouletteText_PC.InitByItemWrap = function(self, itemWrap)
  self._itemWrap = itemWrap
  local item = itemWrap:GetNormalItem()
  self:_Reset()
  if itemWrap:IsNormalItem() and item then
    local item = itemWrap:GetNormalItem()
    self:_InitByNormalItem(item)
  elseif itemWrap:IsBatchItem() then
    self:_InitByBatchItem(itemWrap)
  else
    self:Collapsed()
  end
end

-- Original source @RouletteText_PC.lua, lines 86-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:SetSelected]
RouletteText_PC.SetSelected = function(self, bSelected)
  self._bSelected = bSelected
  if bSelected then
    self._wtText_1:SetColorAndOpacity(RouletteText_PC.SELECTED_COLOR_SLATE)
    self._wtText_2:SetColorAndOpacity(RouletteText_PC.SELECTED_COLOR_SLATE)
    self._wtIcon:SetColorAndOpacity(RouletteText_PC.SELECTED_COLOR_LINEAR)
    ULuaExtension.ChangeTextBlockOutlineSize(self._wtText_1, 0)
    ULuaExtension.ChangeTextBlockOutlineSize(self._wtText_2, 0)
  else
    self:_Reset()
  end
  self:BPSetSelect(bSelect)
end

-- Original source @RouletteText_PC.lua, lines 111-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:_Reset]
RouletteText_PC.Reset = function(self)
  self._wtText_1:SetColorAndOpacity(RouletteText_PC.DEFAULT_COLOR_SLATE)
  self._wtText_2:SetColorAndOpacity(RouletteText_PC.DEFAULT_COLOR_SLATE)
  self._wtIcon:SetColorAndOpacity(RouletteText_PC.DEFAULT_COLOR_LINEAR)
  ULuaExtension.ChangeTextBlockOutlineSize(self._wtText_1, 1)
  ULuaExtension.ChangeTextBlockOutlineSize(self._wtText_2, 1)
end

-- Original source @RouletteText_PC.lua, lines 121-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:_InitByNormalItem]
RouletteText_PC.InitByNormalItem = function(self, item)
  local featureType = item:GetFeatureType()
  local num = item.num
  local bIsDurabilityItem = false
  local curDurability, maxDurability = 0, 0
  if featureType == EFeatureType.Health then
    local helathFeature = item:GetFeature(EFeatureType.Health)
    if helathFeature then
      curDurability = helathFeature:GetDurabilityCurValue()
      maxDurability = helathFeature:GetDurabilityMaxValue()
      bIsDurabilityItem = 0 < maxDurability
    end
  end
  if bIsDurabilityItem then
    self:SelfHitTestInvisible()
    self._wtIcon:Collapsed()
    self._wtText_2:SelfHitTestInvisible()
    self._wtText_1:SetText(tostring(curDurability))
    self._wtText_2:SetText("/" .. tostring(maxDurability))
  elseif 0 < num then
    self:SelfHitTestInvisible()
    self._wtIcon:Collapsed()
    self._wtText_2:Collapsed()
    self._wtText_1:SetText(tostring(num))
  else
    self:Collapsed()
  end
end

-- Original source @RouletteText_PC.lua, lines 161-166.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:_InitByBatchItem]
RouletteText_PC.InitByBatchItem = function(self, itemWrap)
  self:SelfHitTestInvisible()
  self._wtText_1:SetText(tostring(itemWrap.num))
  self._wtIcon:Collapsed()
  self._wtText_2:Collapsed()
end

-- Original source @RouletteText_PC.lua, lines 169-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:_InitByCarryItem]
RouletteText_PC.InitByCarryItem = function(self, itemWrap)
  local carryitem = itemWrap:GetCarryItemInfo()
  local item = itemWrap:GetNormalItem()
  local num = 0
  local maxNum = carryitem.CurrentNum
  if item and itemWrap:HasItemInfo() then
    local featureType = item:GetFeatureType()
    num = item.num
    if featureType == EFeatureType.Health then
      local helathFeature = item:GetFeature(EFeatureType.Health)
      if helathFeature and helathFeature.isDurabilityItem then
        num = helathFeature:GetDurabilityCurValue()
        maxNum = helathFeature:GetDurabilityMaxValue()
      end
    end
    self:SelfHitTestInvisible()
    self._wtIcon:Collapsed()
    self._wtText_1:SetText(tostring(num))
    self._wtText_2:SetText("/" .. tostring(maxNum))
  elseif itemWrap.num ~= 0 then
    self:SelfHitTestInvisible()
    self._wtIcon:Collapsed()
    self._wtText_2:Collapsed()
    if 0 < itemWrap.num then
      self._wtText_1:SetText(tostring(itemWrap.num))
    else
      self._wtText_1:SetText("∞")
    end
  else
    self:Collapsed()
  end
end

-- Original source @RouletteText_PC.lua, lines 206-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:SetSelect]
RouletteText_PC.SetSelect = function(self, bSelect)
  self:BPSetSelect(bSelect)
end

-- Original source @RouletteText_PC.lua, lines 212-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:StartLockCountdown]
RouletteText_PC.StartLockCountdown = function(self, duration)
  self:StopLockCountdown()
  if not duration or duration <= 0 then
    return
  end
  self._lockDuration = duration
  self._lockElapsed = 0
  if self._wtRadialProgress then
    self._wtRadialProgress:SetPercent(1.0)
  end
  if self._wtLockText then
    self._wtLockText:SetText(CountDownText.GetTimeText(math.ceil(duration)))
  end
  self._lockTimerHandle = Timer.DelayCallSomeTimes(LOCK_PROGRESS_TICK, 0, function()
    self._lockElapsed = self._lockElapsed + LOCK_PROGRESS_TICK
    local progress = 1.0 - math.min(self._lockElapsed / self._lockDuration, 1.0)
    local remaining = math.max(self._lockDuration - self._lockElapsed, 0)
    if self._wtRadialProgress then
      self._wtRadialProgress:SetPercent(progress)
    end
    if self._wtLockText then
      self._wtLockText:SetText(CountDownText.GetTimeText(math.ceil(remaining)))
    end
    if self._lockElapsed >= self._lockDuration then
      Timer.CancelDelay(self._lockTimerHandle)
      self._lockTimerHandle = nil
    end
  end, self)
end

-- Original source @RouletteText_PC.lua, lines 245-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText_PC][string:StopLockCountdown]
RouletteText_PC.StopLockCountdown = function(self)
  if self._lockTimerHandle then
    Timer.CancelDelay(self._lockTimerHandle)
    self._lockTimerHandle = nil
  end
  self._lockDuration = 0
  self._lockElapsed = 0
end

return RouletteText_PC
