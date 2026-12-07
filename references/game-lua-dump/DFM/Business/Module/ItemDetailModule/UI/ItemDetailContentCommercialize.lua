-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCommercialize
-- Debug sources: @ItemDetailContentCommercialize.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentCommercialize = {}

-- Original source @ItemDetailContentCommercialize.lua, lines 11-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCommercialize][string:Ctor]
ItemDetailContentCommercialize.Ctor = function(self)
  self._itemInfo = nil
  self._typeText = nil
  self._levelText = nil
  self._wtCommercialize = self:Wnd("wCommercialize", ItemDetailContent_Item)
  self._wtTypeText = self:Wnd("Text", UITextBlock)
  self._wtCommercializeLevel = self:Wnd("wCommercialize_level", ItemDetailContent_Item)
  self._wtLevelText = self:Wnd("Text_1", UITextBlock)
end

-- Original source @ItemDetailContentCommercialize.lua, lines 23-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCommercialize][string:SetItem]
ItemDetailContentCommercialize.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self._typeText = nil
  self._levelText = nil
  if exArgs then
    if exArgs.typeText then
      self._typeText = exArgs.typeText
    end
    self._levelText = exArgs.levelText
  end
  loginfo("Commercialize:SetItem itemId =", self._itemInfo and self._itemInfo.id, "typeText =", self._typeText, "levelText =", self._levelText)
  self:_SetCommercializeDetail()
end

-- Original source @ItemDetailContentCommercialize.lua, lines 38-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCommercialize][string:_SetCommercializeDetail]
ItemDetailContentCommercialize.SetCommercializeDetail = function(self)
  if self._wtCommercialize then
    self._wtCommercialize:SelfHitTestInvisible()
  else
    logwarning("Commercialize:_SetCommercializeDetail commercialize widget is nil, itemId =", self._itemInfo and self._itemInfo.id)
  end
  if self._wtTypeText then
    self._wtTypeText:SetText(self._typeText or "")
  else
    logwarning("Commercialize:_SetCommercializeDetail type text widget is nil, itemId =", self._itemInfo and self._itemInfo.id)
  end
  if self._levelText and self._levelText ~= "" then
    if self._wtCommercializeLevel then
      self._wtCommercializeLevel:SelfHitTestInvisible()
    else
      logwarning("Commercialize:_SetCommercializeDetail level row widget is nil, itemId =", self._itemInfo and self._itemInfo.id)
    end
    if self._wtLevelText then
      self._wtLevelText:SetText(self._levelText)
    else
      logwarning("Commercialize:_SetCommercializeDetail level text widget is nil, itemId =", self._itemInfo and self._itemInfo.id)
    end
  elseif self._wtCommercializeLevel then
    self._wtCommercializeLevel:Collapsed()
  end
end

return ItemDetailContentCommercialize
