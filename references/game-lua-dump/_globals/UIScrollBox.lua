-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIScrollBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIScrollBox = {}

-- Original source @UIScrollBox.lua, lines 11-28.
-- First live path: PRIMARY._G[string:UIScrollBox][string:Ctor]
UIScrollBox.UIScrollBox_Ctor = function(self)
  self._scrollTimer = nil
  self._scrollOffset = 0
  self._fCallbackIns = nil
  self._scrollbylua = true
  self._deviation = 10
  if type(self.__cppinst) == "userdata" then
    local delegate = self.__cppinst.OnUserScrolled
    if delegate ~= nil then
      delegate:Add(CreateCPlusCallBack(self._OnUserScrolled, self))
    end
  end
end

-- Original source @UIScrollBox.lua, lines 30-37.
-- First live path: PRIMARY._G[string:UIScrollBox][string:_OnUserScrolled]
UIScrollBox.UIScrollBox_OnUserScrolled = function(self, currOffset)
  self:_ReleaseScrollTimer()
  if self._fCallbackIns then
    self._fCallbackIns(currOffset)
  end
  self._scrollOffset = currOffset
  self._scrollbylua = true
end

-- Original source @UIScrollBox.lua, lines 39-44.
-- First live path: PRIMARY._G[string:UIScrollBox][string:_ReleaseScrollTimer]
UIScrollBox.UIScrollBox_ReleaseScrollTimer = function(self)
  if self._scrollTimer then
    self._scrollTimer:Release()
    self._scrollTimer = nil
  end
end

-- Original source @UIScrollBox.lua, lines 46-48.
-- First live path: PRIMARY._G[string:UIScrollBox][string:Destroy]
UIScrollBox.UIScrollBox_Destroy = function(self)
  self:_ReleaseScrollTimer()
end

-- Original source @UIScrollBox.lua, lines 53-57.
-- First live path: PRIMARY._G[string:UIScrollBox][string:OnUserScrolled]
UIScrollBox.UIScrollBox_OnUserScrolled__L53_57 = function(self, fCallback, callerInst)
  if fCallback then
    self._fCallbackIns = SafeCallBack(fCallback, callerInst)
  end
end

-- Original source @UIScrollBox.lua, lines 59-63.
-- First live path: PRIMARY._G[string:UIScrollBox][string:Event]
UIScrollBox.UIScrollBox_Event = function(self, delegateName, fCallback, callerInst, ...)
  if delegateName == "OnUserScrolled" then
    self:OnUserScrolled(fCallback, callerInst)
  end
end

-- Original source @UIScrollBox.lua, lines 67-97.
-- First live path: PRIMARY._G[string:UIScrollBox][string:ScrollToOffset]
UIScrollBox.UIScrollBox_ScrollToOffset = function(self, targetOffset, speed, interval, fPerScrollCallback)
  speed = setdefault(speed, 1)
  interval = setdefault(interval, 0.1)
  self:_ReleaseScrollTimer()
  if speed < 1 then
    self._scrollTimer = Timer:NewIns(interval, 0)
    local scrollTimerCallCount = 0
    self._scrollTimer:AddListener(function(self)
      scrollTimerCallCount = scrollTimerCallCount + 1
      local nextOffset = math.interpto(self._scrollOffset, targetOffset, scrollTimerCallCount, speed)
      self:SetScrollOffset(nextOffset)
      if fPerScrollCallback then
        fPerScrollCallback(nextOffset)
      end
      if math.abs(targetOffset - self._scrollOffset) < self._deviation then
        self:_ReleaseScrollTimer()
      end
    end, self)
    self._scrollTimer:Start()
  else
    self:SetScrollOffset(targetOffset)
  end
end

-- Original source @UIScrollBox.lua, lines 100-104.
-- First live path: PRIMARY._G[string:UIScrollBox][string:SetScrollOffset]
UIScrollBox.UIScrollBox_SetScrollOffset = function(self, offset)
  self._scrollbylua = true
  self._scrollOffset = offset
  self.__cppinst:SetScrollOffset(offset)
end

-- Original source @UIScrollBox.lua, lines 108-110.
-- First live path: PRIMARY._G[string:UIScrollBox][string:SetDeviation]
UIScrollBox.UIScrollBox_SetDeviation = function(self, deviation)
  self._deviation = deviation
end

-- Original source @UIScrollBox.lua, lines 114-119.
-- First live path: PRIMARY._G[string:UIScrollBox][string:GetScrollOffset]
UIScrollBox.UIScrollBox_GetScrollOffset = function(self)
  if not self._scrollbylua then
    self._scrollOffset = self.__cppinst:GetScrollOffset()
  end
  return self._scrollOffset
end

-- Original source @UIScrollBox.lua, lines 122-125.
-- First live path: PRIMARY._G[string:UIScrollBox][string:ScrollToEnd]
UIScrollBox.UIScrollBox_ScrollToEnd = function(self)
  self._scrollbylua = false
  self.__cppinst:ScrollToEnd()
end

-- Original source @UIScrollBox.lua, lines 128-131.
-- First live path: PRIMARY._G[string:UIScrollBox][string:ScrollToStart]
UIScrollBox.UIScrollBox_ScrollToStart = function(self)
  self._scrollbylua = false
  self.__cppinst:ScrollToStart()
end

-- Original source @UIScrollBox.lua, lines 138-150.
-- First live path: PRIMARY._G[string:UIScrollBox][string:SetVerticalScrollOffsetByIndex]
UIScrollBox.UIScrollBox_SetVerticalScrollOffsetByIndex = function(self, index, SubUISizeBox, scroll, totalCount)
  local sizeBoxHeight = SubUISizeBox.HeightOverride
  local scrollSizeY = scroll.Slot:GetSize().Y
  local calcOffset = (index - 1) * sizeBoxHeight
  local scrollBoxSizeY = totalCount * sizeBoxHeight
  local onePageCount = math.floor(scrollSizeY / sizeBoxHeight)
  local totalPageCount = totalCount / onePageCount
  if calcOffset < scrollBoxSizeY / totalPageCount * (totalPageCount - 1) then
    self:ScrollToOffset(calcOffset)
  else
    self:ScrollToEnd()
  end
end

return UIScrollBox
