-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText
-- Debug sources: @RouletteText.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RouletteText = {}

-- Original source @RouletteText.lua, lines 32-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:Ctor]
RouletteText.Ctor = function(self)
  self._itemWrap = nil
  self._bSelected = false
  if self.__cppinst.WBP_Itemview_Image then
    self._wtItemIcon = UIImage:NewOn(self.__cppinst.WBP_Itemview_Image.ItemIcon)
  end
  self.wtWBP_Itemview_Image = self.__cppinst.WBP_Itemview_Image
  if self.__cppinst.wtMainText1 then
    self._wtMainText = UITextBlock:NewOn(self.__cppinst.wtMainText1)
  end
  self._wtRadialProgress = self.__cppinst.DFRadialImage_67
  local lockTextNode = self.__cppinst.wtText_Block
  self._wtLockText = lockTextNode and UITextBlock:NewOn(lockTextNode) or nil
  self._lockTimerHandle = nil
  self._lockDuration = 0
  self._lockElapsed = 0
end

-- Original source @RouletteText.lua, lines 69-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:OnHide]
RouletteText.OnHide = function(self)
end

-- Original source @RouletteText.lua, lines 83-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:InitByItemWrap]
RouletteText.InitByItemWrap = function(self, itemWrap)
  self._itemWrap = itemWrap
  local styleIndex = 0
  if not itemWrap:CheckIsValid() or itemWrap:IsEmpty() then
    styleIndex = 3
  elseif itemWrap:IsNormalItem() then
    styleIndex = 0
    local item = itemWrap:GetNormalItem()
    self:_InitByNormalItem(item)
  elseif itemWrap:IsBatchItem() then
    styleIndex = 0
    self:_InitByBatchItem(itemWrap)
  elseif itemWrap.type == RouleteeItemWrap.Type.MedicineListEntry then
    if itemWrap.num == 0 then
      styleIndex = 2
    else
      styleIndex = 1
    end
    self:_InitAsMedList()
  else
    styleIndex = 3
  end
  self:SetCppValue("BpType", styleIndex)
  if self.__cppinst.BpSetStyle then
    self.__cppinst:BpSetStyle()
  end
end

-- Original source @RouletteText.lua, lines 118-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:SetTranslation]
RouletteText.SetTranslation = function(self, translation)
  self:SetCppValue("Translation", translation)
  if self.__cppinst.BP_SetTranslation then
    self.__cppinst:BP_SetTranslation()
  end
end

-- Original source @RouletteText.lua, lines 133-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:_InitByNormalItem]
RouletteText.InitByNormalItem = function(self, item)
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
    self.__cppinst:SelfHitTestInvisible()
    self._wtMainText:SetText(string.format("%d/%d", curDurability, maxDurability))
  else
    if 1 <= num then
      self.__cppinst:SelfHitTestInvisible()
      self._wtMainText:SetText(tostring(num))
    else
    end
  end
  RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
end

-- Original source @RouletteText.lua, lines 165-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:_InitByBatchItem]
RouletteText.InitByBatchItem = function(self, itemWrap)
  self.__cppinst:SelfHitTestInvisible()
  self._wtMainText:SetText(string.format("x%d", itemWrap.num))
  local allMatchItems = itemWrap:GetAllMatchItems()
  local item = allMatchItems[1]
  RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
end

-- Original source @RouletteText.lua, lines 175-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:_InitAsMedList]
RouletteText.InitAsMedList = function(self)
  self.__cppinst:SelfHitTestInvisible()
  self._wtMainText:SetText(HUDToolBarConfig.Loc.RouletteMedListTitle)
end

-- Original source @RouletteText.lua, lines 181-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:SetSelect]
RouletteText.SetSelect = function(self, bSelect)
  if bSelect then
    self.wtWBP_Itemview_Image:SetRenderScale(FVector2D(1, 1))
  else
    self.wtWBP_Itemview_Image:SetRenderScale(FVector2D(0.8, 0.8))
  end
end

-- Original source @RouletteText.lua, lines 190-192.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:SetDisable]
RouletteText.SetDisable = function(self, bDisable)
  self.__cppinst:SetDisable(bDisable)
end

-- Original source @RouletteText.lua, lines 196-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:StartLockCountdown]
RouletteText.StartLockCountdown = function(self, duration)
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

-- Original source @RouletteText.lua, lines 229-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDToolBarModule.NewUI.RouletteText][string:StopLockCountdown]
RouletteText.StopLockCountdown = function(self)
  if self._lockTimerHandle then
    Timer.CancelDelay(self._lockTimerHandle)
    self._lockTimerHandle = nil
  end
  self._lockDuration = 0
  self._lockElapsed = 0
end

return RouletteText
