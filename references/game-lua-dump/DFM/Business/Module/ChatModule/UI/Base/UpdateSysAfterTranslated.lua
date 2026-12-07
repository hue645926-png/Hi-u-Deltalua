-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ChatModule.UI.Base.UpdateSysAfterTranslated
-- Debug sources: @UpdateSysAfterTranslated.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UpdateSysAfterTranslated = {}

-- Original source @UpdateSysAfterTranslated.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.UpdateSysAfterTranslated][string:Ctor]
UpdateSysAfterTranslated.Ctor = function(self)
end

-- Original source @UpdateSysAfterTranslated.lua, lines 12-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.UpdateSysAfterTranslated][string:AddListeners]
UpdateSysAfterTranslated.AddListeners = function(self, owner, scrollList, channel)
  loginfo(string.format("UpdateSysAfterTranslated:AddListeners"))
  self:AddLuaEvent(Module.Chat.Config.evtTextTranslateSucceed, self.OnTextTranslateSucceed, self)
  self:AddLuaEvent(Module.Chat.Config.evtTextTranslateFailed, self.OnTextTranslateFailed, self)
  self:AddLuaEvent(Module.Chat.Config.evtRefreshItem, self.RepositionScrollViewOffset, self)
  self._owner = owner
  self._scrollList = scrollList
  if channel ~= nil then
    self:SetChannel(channel)
  end
end

-- Original source @UpdateSysAfterTranslated.lua, lines 24-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.UpdateSysAfterTranslated][string:CleanListeners]
UpdateSysAfterTranslated.CleanListeners = function(self)
  if self._RefreshItemHandler then
    Timer.CancelDelay(self._RefreshItemHandler)
    self._RefreshItemHandler = nil
  end
  self._owner = nil
  self._scrollList = nil
  self:RemoveAllLuaEvent()
end

-- Original source @UpdateSysAfterTranslated.lua, lines 34-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.UpdateSysAfterTranslated][string:SetChannel]
UpdateSysAfterTranslated.SetChannel = function(self, channel)
  self._channel = channel
end

-- Original source @UpdateSysAfterTranslated.lua, lines 39-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.UpdateSysAfterTranslated][string:OnTextTranslateSucceed]
UpdateSysAfterTranslated.OnTextTranslateSucceed = function(self, srcText, translatedText)
  loginfo(string.format("UpdateSysAfterTranslated:OnTextTranslateSucceed, srcText:%s translatedText:%s", srcText, translatedText))
  if not self._scrollList or not isvalid(self._scrollList) then
    loginfo("UpdateSysAfterTranslated:OnTextTranslateSucceed self._scrollList is not valid")
    return
  end
  if self._channel == Module.Chat.Field:GetChannel() then
    local itemCount = self._scrollList:GetItemCount()
    local isChanged = false
    for index = 1, itemCount do
      local widget = self._scrollList:GetItemByIndex(index)
      if widget and widget:GetShowText() == srcText then
        widget:SetTranslatedText(translatedText)
        isChanged = true
      end
    end
    if isChanged then
      self:RepositionScrollViewOffset()
    end
  end
end

-- Original source @UpdateSysAfterTranslated.lua, lines 67-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.UpdateSysAfterTranslated][string:OnTextTranslateFailed]
UpdateSysAfterTranslated.OnTextTranslateFailed = function(self, srcText)
  loginfo(string.format("UpdateSysAfterTranslated:OnTextTranslateFailed, srcText:%s", srcText))
  if not self._scrollList or not isvalid(self._scrollList) then
    loginfo("UpdateSysAfterTranslated:OnTextTranslateFailed self._scrollList is not valid")
    return
  end
  if self._channel == Module.Chat.Field:GetChannel() then
    local itemCount = self._scrollList:GetItemCount()
    local isChanged = false
    for index = 1, itemCount do
      local widget = self._scrollList:GetItemByIndex(index)
      if widget and widget:GetShowText() == srcText then
        widget:SetUntranslatedState()
        isChanged = true
      end
    end
    if isChanged then
      self:RepositionScrollViewOffset()
    end
  end
end

-- Original source @UpdateSysAfterTranslated.lua, lines 92-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ChatModule.UI.Base.UpdateSysAfterTranslated][string:RepositionScrollViewOffset]
UpdateSysAfterTranslated.RepositionScrollViewOffset = function(self)
  if self._RefreshItemHandler then
    Timer.CancelDelay(self._RefreshItemHandler)
    self._RefreshItemHandler = nil
  end
  if not self._scrollList or not isvalid(self._scrollList) then
    loginfo("UpdateSysAfterTranslated:RepositionScrollViewOffset self._scrollList is not valid")
    return
  end
  self._preOffset = self._scrollList:GetScrollOffset()
  self._preOffsetofEnd = self._scrollList:GetScrollOffsetOfEnd()
  loginfo("UpdateSysAfterTranslated:SetTranslatedText, self._preOffset:", self._preOffset)
  loginfo("UpdateSysAfterTranslated:SetTranslatedText, self._preOffsetofEnd:", self._preOffsetofEnd)

  local function f()
    self._scrollList:RefreshVisibleItemSizeAndPos()
    local offsetDif = self._scrollList:GetScrollOffsetOfEnd() - self._preOffsetofEnd
    local newOffset = self._preOffset + offsetDif
    loginfo("UpdateSysAfterTranslated:SetTranslatedText, newOffsetofEnd:", self._scrollList:GetScrollOffsetOfEnd())
    loginfo("UpdateSysAfterTranslated:SetTranslatedText, offsetDif:", offsetDif)
    loginfo("UpdateSysAfterTranslated:SetTranslatedText, newOffset:", newOffset)
    self._scrollList:SetScrollOffset(newOffset)
  end

  self._RefreshItemHandler = Timer.DelayCall(0.1, f, self)
end

return UpdateSysAfterTranslated
