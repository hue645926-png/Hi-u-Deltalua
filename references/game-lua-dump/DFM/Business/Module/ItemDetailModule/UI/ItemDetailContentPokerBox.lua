-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentPokerBox
-- Debug sources: @ItemDetailContentPokerBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentPokerBox = {}

-- Original source @ItemDetailContentPokerBox.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentPokerBox][string:Ctor]
ItemDetailContentPokerBox.Ctor = function(self)
  self._itemInfo = nil
  self._wtCardBoxText = self:Wnd("wCardBox", UITextBlock)
  self._wtCardBoxContent = self:Wnd("CardBox", UIWidgetBase)
  self._wtProgressBar = self._wtCardBoxContent:Wnd("wProgressBar", UIProgressBar)
end

-- Original source @ItemDetailContentPokerBox.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentPokerBox][string:SetItem]
ItemDetailContentPokerBox.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetPokerBoxDetail()
end

-- Original source @ItemDetailContentPokerBox.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentPokerBox][string:_QueryCapacity]
ItemDetailContentPokerBox.QueryCapacity = function(self)
  return self._itemInfo:GetPokerCountInPokerBox()
end

-- Original source @ItemDetailContentPokerBox.lua, lines 32-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentPokerBox][string:_SetPokerBoxDetail]
ItemDetailContentPokerBox.SetPokerBoxDetail = function(self)
  if not self._itemInfo then
    logerror("ItemDetailContentPokerBox:_SetPokerBoxDetail: itemInfo is nil")
    return
  end
  local curCount, maxCapacity = self:_QueryCapacity()
  if self._wtCardBoxText then
    self._wtCardBoxText:SetText(StringUtil.SequentialFormat("{0}/{1}", tostring(curCount), tostring(maxCapacity)))
  end
  if self._wtProgressBar then
    local percent = 0 < maxCapacity and curCount / maxCapacity or 0
    self._wtProgressBar:SetPercent(percent)
  end
end

return ItemDetailContentPokerBox
