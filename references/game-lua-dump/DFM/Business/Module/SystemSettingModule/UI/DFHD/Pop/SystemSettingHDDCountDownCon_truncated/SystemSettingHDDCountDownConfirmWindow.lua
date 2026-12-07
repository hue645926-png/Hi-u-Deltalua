-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDDCountDownCon<truncated>
-- Debug sources: @SystemSettingHDDCountDownConfirmWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDDCountDownCon_truncated = {}

-- Original source @SystemSettingHDDCountDownConfirmWindow.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDDCountDownCon<truncated>][string:OnInitExtraData].<upvalue:_FormatNotice>
SystemSettingHDDCountDownCon_truncated.OnInitExtraData = function(fmt, time)
  return string.format(fmt, time)
end

-- Original source @SystemSettingHDDCountDownConfirmWindow.lua, lines 16-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDDCountDownCon<truncated>][string:OnInitExtraData]
SystemSettingHDDCountDownCon_truncated.OnInitExtraData__L16_26 = function(self, text, noticeText, onConfirm, onCancel, cancelText, confirmText, duration)
  self._timeRemaining = math.max(1, math.floor(duration))
  self._rawNoticeText = noticeText
  local newNoticeText = _FormatNotice(self._rawNoticeText, self._timeRemaining)
  ConfirmWindows.OnInitExtraData(self, text, newNoticeText, onConfirm, onCancel, cancelText, confirmText)
  self:_StartCountDown()
end

-- Original source @SystemSettingHDDCountDownConfirmWindow.lua, lines 28-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDDCountDownCon<truncated>][string:_StartCountDown]
SystemSettingHDDCountDownCon_truncated.StartCountDown = function(self)
  self._countDownTimer = Timer:NewIns(1, self._timeRemaining)
  self._countDownTimer:AddListener(self._OnCountDown, self)
  self._countDownTimer:Start()
end

-- Original source @SystemSettingHDDCountDownConfirmWindow.lua, lines 34-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDDCountDownCon<truncated>][string:_StopCountDown]
SystemSettingHDDCountDownCon_truncated.StopCountDown = function(self)
  if self._countDownTimer then
    self._countDownTimer:Stop()
    self._countDownTimer = nil
  end
end

-- Original source @SystemSettingHDDCountDownConfirmWindow.lua, lines 41-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDDCountDownCon<truncated>][string:_OnCountDown]
SystemSettingHDDCountDownCon_truncated.OnCountDown = function(self)
  self._timeRemaining = self._timeRemaining - 1
  self._wtNoticeTxt:SetText(_FormatNotice(self._rawNoticeText, self._timeRemaining))
  if self._timeRemaining <= 0 then
    self:_StopCountDown()
    self:_OnCancelBtnClicked()
  end
end

-- Original source @SystemSettingHDDCountDownConfirmWindow.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDDCountDownCon<truncated>][string:OnHideBegin]
SystemSettingHDDCountDownCon_truncated.OnHideBegin = function(self)
  self:_StopCountDown()
end

-- Original source @SystemSettingHDDCountDownConfirmWindow.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingHDDCountDownCon<truncated>][string:OnClose]
SystemSettingHDDCountDownCon_truncated.OnClose = function(self)
  ConfirmWindows.OnClose(self)
end

return SystemSettingHDDCountDownCon_truncated
