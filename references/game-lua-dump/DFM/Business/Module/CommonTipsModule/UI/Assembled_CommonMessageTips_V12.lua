-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V12
-- Debug sources: @Assembled_CommonMessageTips_V12.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Assembled_CommonMessageTips_V12 = {}

-- Original source @Assembled_CommonMessageTips_V12.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V12][string:Ctor]
Assembled_CommonMessageTips_V12.Ctor = function(self)
  self._wtTitle = self:Wnd("_wtTextContent", UITextBlock)
  self._wtTime = self:Wnd("DFTextBlock", UITextBlock)
  self._wtLine = self:Wnd("DFImage_26", UIImage)
  self._wtTime:Collapsed()
end

-- Original source @Assembled_CommonMessageTips_V12.lua, lines 16-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V12][string:OnInitExtraData]
Assembled_CommonMessageTips_V12.OnInitExtraData = function(self, data)
  Assembled_CommonTipsItem.OnInitExtraData(self, data)
  if data then
    self._wtTitle:SetText(data.textContent or "")
    if data.isLineIcon then
      self._wtLine:SelfHitTestInvisible()
    else
      self._wtLine:Collapsed()
    end
    self._tiem = data.time
    self._formatName = data.formatName
    Timer.CancelDelay(self._timer)
    self._timer = Timer.DelayCallSomeTimes(0.2, 0, self._OnCallBack, self)
  end
end

-- Original source @Assembled_CommonMessageTips_V12.lua, lines 34-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V12][string:_OnCallBack]
Assembled_CommonMessageTips_V12.OnCallBack = function(self)
  if self._tiem == nil then
    self._wtTime:Collapsed()
    Timer.CancelDelay(self._timer)
    return
  end
  local time = self._tiem - Facade.ClockManager:GetLocalTimestamp()
  if 0 < time then
    self._wtTime:SetText(TimeUtil.TransSeconds2Str(time))
    self._wtTime:SelfHitTestInvisible()
  else
    self._wtTime:Collapsed()
    Timer.CancelDelay(self._timer)
  end
end

-- Original source @Assembled_CommonMessageTips_V12.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.Assembled_CommonMessageTips_V12][string:OnShowBegin]
Assembled_CommonMessageTips_V12.OnShowBegin = function(self)
  Assembled_CommonTipsItem.OnShowBegin(self)
end

return Assembled_CommonMessageTips_V12
