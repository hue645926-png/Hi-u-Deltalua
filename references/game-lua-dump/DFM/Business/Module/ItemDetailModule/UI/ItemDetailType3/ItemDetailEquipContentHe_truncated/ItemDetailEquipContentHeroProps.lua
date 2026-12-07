-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentHe<truncated>
-- Debug sources: @ItemDetailEquipContentHeroProps.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailEquipContentHe_truncated = {}

-- Original source @ItemDetailEquipContentHeroProps.lua, lines 18-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentHe<truncated>][string:Ctor]
ItemDetailEquipContentHe_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtQualityParent = self:Wnd("Wear", ItemDetailContent_Item)
  self._wtQualityPanel = self:Wnd("WBP_ItemDetailContent_SkinItem_2", ItemDetailContent_SkinItem)
  self._wtQualityDesc = self._wtQualityPanel:Wnd("wRicochetText_3", UITextBlock)
  self._wtQualityDesc:SetText("")
  self._wtBluePrintEffectTextWrap = self:Wnd("wBuffWrapVerticalBox", UIWidgetBase)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBluePrintEffectTextWrap)
end

-- Original source @ItemDetailEquipContentHeroProps.lua, lines 30-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentHe<truncated>][string:SetItem]
ItemDetailEquipContentHe_truncated.SetItem = function(self, item)
  self._itemInfo = item
end

-- Original source @ItemDetailEquipContentHeroProps.lua, lines 74-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentHe<truncated>][string:SetQualityStyle]
ItemDetailEquipContentHe_truncated.SetQualityStyle = function(self, styleList)
  if styleList then
    self._wtQualityDesc:SetText(styleList.qualityText)
    if styleList.bPlayRefeshAnim then
      self:_PlayQualityRefreshAnimation()
    end
    if styleList.tipsData then
      self._wtQualityPanel:EnableTips(styleList.tipsData)
    end
  else
    logerror("ItemDetailEquipContentHeroProps:SetQualityStyle: styleList is nil!")
  end
end

-- Original source @ItemDetailEquipContentHeroProps.lua, lines 97-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentHe<truncated>][string:SetBluePrintEffect]
ItemDetailEquipContentHe_truncated.SetBluePrintEffect = function(self, skinEffectList)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtBluePrintEffectTextWrap)
  if skinEffectList and 0 < #skinEffectList then
    local count = 0
    local iv = 0.17
    for index, effectDes in ipairs(skinEffectList) do
      local weakIns = Facade.UIManager:AddSubUI(self, UIName2ID.ItemDetailSkinEffect, self._wtBluePrintEffectTextWrap, nil)
      local uiIns = getfromweak(weakIns)
      if uiIns then
        uiIns:SelfHitTestInvisible()
        uiIns:SetBluePrintEffect(effectDes)
        if effectDes.bPlayRefeshAnim then
          Timer.DelayCall(iv * count, function()
            uiIns:PlayRefreshAnimation()
          end, uiIns)
          count = count + 1
        end
      end
    end
  end
end

-- Original source @ItemDetailEquipContentHeroProps.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentHe<truncated>][string:_PlayQualityRefreshAnimation]
ItemDetailEquipContentHe_truncated.PlayQualityRefreshAnimation = function(self)
  self._wtQualityParent:PlayRefreshAnimation()
end

-- Original source @ItemDetailEquipContentHeroProps.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType3.ItemDetailEquipContentHe<truncated>][string:OnClose]
ItemDetailEquipContentHe_truncated.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBluePrintEffectTextWrap)
end

return ItemDetailEquipContentHe_truncated
