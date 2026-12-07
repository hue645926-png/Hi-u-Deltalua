-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.LongPressButton
-- Debug sources: @LongPressButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LongPressButton = {}

-- Original source @LongPressButton.lua, lines 13-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.LongPressButton][string:Ctor]
LongPressButton.Ctor = function(self)
  self:Event("OnPressed", self._OnPress, self)
  self:Event("OnReleased", self._OnRelease, self)
  self._bPressed = false
  self._bIsLongPress = false
  self._longPressDelta = 1.0
  self._lastPressTime = nil
  self._timeHandle = nil
end

-- Original source @LongPressButton.lua, lines 30-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.LongPressButton][string:_OnPress]
LongPressButton.OnPress = function(self)
  self._bPressed = true
  self._lastPressTime = UKismetSystemLibrary.GetGameTimeInSeconds()
  self._timerHandle = Timer:NewIns(self._longPressDelta, 1)
  self._timerHandle:AddListener(self._LongPressHandler, self)
  self._timerHandle:Start(false)
end

-- Original source @LongPressButton.lua, lines 38-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.LongPressButton][string:_LongPressHandler]
LongPressButton.LongPressHandler = function(self)
  self._bIsLongPress = true
  trycall(self.OnLongPress, self)
end

-- Original source @LongPressButton.lua, lines 43-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.LongPressButton][string:_OnRelease]
LongPressButton.OnRelease = function(self)
  if self._timerHandle then
    self._timerHandle:Release()
    self._timerHandle = nil
  end
  trycall(self.OnReleasePress, self, self._bIsLongPress)
  self._bPressed = false
  self._bIsLongPress = false
end

-- Original source @LongPressButton.lua, lines 54-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.LongPressButton][string:OnLongPress]
LongPressButton.OnLongPress = function(self)
end

-- Original source @LongPressButton.lua, lines 57-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.LongPressButton][string:OnReleasePress]
LongPressButton.OnReleasePress = function(self, bIsLongPressed)
end

return LongPressButton
