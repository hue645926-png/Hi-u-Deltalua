-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask
-- Debug sources: @ShopActivityMask.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ShopActivityMask = {}

-- Original source @ShopActivityMask.lua, lines 10-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:Ctor]
ShopActivityMask.Ctor = function(self)
  self.mysteryMask = self:Wnd("CanvasPanel_42", UIWidgetBase)
  self.mysteryMask:Collapsed()
  self.tipWidegt = self:Wnd("WBP_DFCommonCheckInstruction", DFCheckBoxOnly)
  self.tipWidegt:Collapsed()
  self.cdText = self:Wnd("DFTextBlock_CountDown", UITextBlock)
  self._wtGreatEarnText = self:Wnd("DFTextBlock_CountDown_1", UIWidgetBase)
  self._wtGapImage = self:Wnd("DFImage_427", UIWidgetBase)
  self._wtRusultRoot = self:Wnd("DFCanvasPanel_422", UIWidgetBase)
  self._wtFlagImage = self:Wnd("DFImage_7", UIWidgetBase)
  self._wtRusultRoot:SetVisibility(ESlateVisibility.Collapsed)
  self._wtFlagImage:SetVisibility(ESlateVisibility.Collapsed)
  self._wtGreatEarnText:SetVisibility(ESlateVisibility.Collapsed)
  self._wtGapImage:SetVisibility(ESlateVisibility.Collapsed)
  self.cdTimeStemp = 0
end

-- Original source @ShopActivityMask.lua, lines 31-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:OnInitExtraData]
ShopActivityMask.OnInitExtraData = function(self, labelNo1, refreshTimeStemp)
  if labelNo1 and refreshTimeStemp then
    self.labelNo1 = labelNo1
    local curTimeStemp = Facade.ClockManager:GetLocalTimestamp()
    self.cdTimeStemp = refreshTimeStemp - curTimeStemp
    self:SetCDText(self.cdTimeStemp)
    self:AddCDTimer()
  else
    logerror("ShopActivityMask:OnInitExtraData 参数错误labelNo1=", labelNo1, "refreshTimeStemp=", refreshTimeStemp)
  end
end

-- Original source @ShopActivityMask.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:OnClose]
ShopActivityMask.OnClose = function(self)
  self:RemoveCDTimer()
end

-- Original source @ShopActivityMask.lua, lines 47-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:AddCDTimer]
ShopActivityMask.AddCDTimer = function(self)
  self:RemoveCDTimer()
  self.timerHandler = Timer:NewIns(1, 0)
  self.timerHandler:AddListener(self.CountTime, self)
  self.timerHandler:Start()
end

-- Original source @ShopActivityMask.lua, lines 54-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:CountTime]
ShopActivityMask.CountTime = function(self)
  self.cdTimeStemp = self.cdTimeStemp - 1
  self:SetCDText(self.cdTimeStemp)
  if self.cdTimeStemp <= 0 then
    self:RemoveCDTimer()
  end
end

-- Original source @ShopActivityMask.lua, lines 62-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:RemoveCDTimer]
ShopActivityMask.RemoveCDTimer = function(self)
  if self.timerHandler then
    self.timerHandler:Release()
    self.timerHandler = nil
  end
end

-- Original source @ShopActivityMask.lua, lines 69-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:OnLabelNo1CDUp]
ShopActivityMask.OnLabelNo1CDUp = function(self, labelNo1List)
  if table.keyof(labelNo1List, self.labelNo1) ~= 0 then
    ShopViewLogic.PopShopMainPanel()
    Module.CommonTips:ShowSimpleTip(Module.Shop.Config.Loc.ActivityFinished)
  end
end

-- Original source @ShopActivityMask.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:AddCountDownTimer]
ShopActivityMask.AddCountDownTimer = function(self)
end

-- Original source @ShopActivityMask.lua, lines 81-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:SetCDText]
ShopActivityMask.SetCDText = function(self, timeSpan)
  local showStr = ""
  local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(timeSpan)
  if 1 <= day then
    showStr = StringUtil.Key2StrFormat(Module.Shop.Config.Loc.ShopActivityDDHHStr, {day = day, hour = hour})
  elseif day == 0 and 1 <= hour then
    showStr = StringUtil.Key2StrFormat(Module.Shop.Config.Loc.ShopActivityHHMMStr, {hour = hour, min = min})
  else
    showStr = StringUtil.Key2StrFormat(Module.Shop.Config.Loc.ShopActivityMMSSStr, {min = min, sec = sec})
  end
  self.cdText:SetText(showStr)
end

-- Original source @ShopActivityMask.lua, lines 94-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:OnShowBegin]
ShopActivityMask.OnShowBegin = function(self)
  if IsHD() and not self._gamepadSummaryList then
    self._gamepadSummaryList = {
      {
        actionName = "ShopDetail",
        func = nil,
        caller = nil,
        bUIOnly = true
      },
      {
        actionName = "ShopDepartmentLevel",
        func = function()
          Module.Shop:ShowPrestigeUsagePanel(Module.Shop.Field:GetCurTargetMerchantId())
        end,
        caller = nil,
        bUIOnly = false
      }
    }
    Module.CommonBar:SetBottomBarTempInputSummaryList(self._gamepadSummaryList, false, false)
  end
end

-- Original source @ShopActivityMask.lua, lines 109-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ShopModule.UI.MainV2.ShopActivityMask][string:OnHideBegin]
ShopActivityMask.OnHideBegin = function(self)
  if IsHD() and self._gamepadSummaryList then
    Module.CommonBar:RecoverBottomBarInputSummaryList()
    self._gamepadSummaryList = nil
  end
end

return ShopActivityMask
