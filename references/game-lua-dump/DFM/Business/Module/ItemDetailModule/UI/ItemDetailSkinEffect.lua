-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailSkinEffect
-- Debug sources: @ItemDetailSkinEffect.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailSkinEffect = {}

-- Original source @ItemDetailSkinEffect.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSkinEffect][string:Ctor]
ItemDetailSkinEffect.Ctor = function(self)
  self._wtDescriptionText = self:Wnd("wBuffNameText", UITextBlock)
  self._descriptiontext = nil
end

-- Original source @ItemDetailSkinEffect.lua, lines 19-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSkinEffect][string:SetBluePrintEffect]
ItemDetailSkinEffect.SetBluePrintEffect = function(self, effectDes)
  if effectDes then
    self._descriptiontext = effectDes.descText
    self:SetItemText()
  else
    logerror("ItemDetailSkinEffect:OnInitExtraData: effectDes is nil!")
  end
end

-- Original source @ItemDetailSkinEffect.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSkinEffect][string:SetItemText]
ItemDetailSkinEffect.SetItemText = function(self)
  self._wtDescriptionText:SetText(self._descriptiontext)
end

-- Original source @ItemDetailSkinEffect.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailSkinEffect][string:PlayRefreshAnimation]
ItemDetailSkinEffect.PlayRefreshAnimation = function(self)
  self:PlayAnimation(self.WBP_ItemDetailContent_MedicineEffect_suaxin, 0, 1, EUMGSequencePlayMode.Forward, 1, true)
end

return ItemDetailSkinEffect
