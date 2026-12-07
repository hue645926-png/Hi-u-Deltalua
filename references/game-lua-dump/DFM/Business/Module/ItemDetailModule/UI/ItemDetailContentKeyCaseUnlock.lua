-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCaseUnlock
-- Debug sources: @ItemDetailContentKeyCaseUnlock.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentKeyCaseUnlock = {}

-- Original source @ItemDetailContentKeyCaseUnlock.lua, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCaseUnlock][string:Ctor]
ItemDetailContentKeyCaseUnlock.Ctor = function(self)
  self._itemInfo = nil
  self._wtKeyCaseLevelText = self:Wnd("wKyeCaseLevelText", UITextBlock)
  self._wtKeyCaseOpenMapText = self:Wnd("wKyeCaseOpenText", UITextBlock)
end

-- Original source @ItemDetailContentKeyCaseUnlock.lua, lines 22-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCaseUnlock][string:SetItem]
ItemDetailContentKeyCaseUnlock.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:_SetKeyCaseUnlockDetail()
end

-- Original source @ItemDetailContentKeyCaseUnlock.lua, lines 27-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentKeyCaseUnlock][string:_SetKeyCaseUnlockDetail]
ItemDetailContentKeyCaseUnlock.SetKeyCaseUnlockDetail = function(self)
  local unlockFeature = self._itemInfo:GetFeature(EFeatureType.KeyBoxUnlockItem)
  if unlockFeature then
    self._wtKeyCaseLevelText:SetText(string.format("Lv%d", unlockFeature.unlockSlotLvl))
    self._wtKeyCaseOpenMapText:SetText(unlockFeature:GetUnlockMapName())
  end
end

return ItemDetailContentKeyCaseUnlock
