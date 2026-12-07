-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetail_ProtectivePart_Tip
-- Debug sources: @ItemDetail_ProtectivePart_Tip.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetail_ProtectivePart_Tip = {}

-- Original source @ItemDetail_ProtectivePart_Tip.lua, lines 11-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_ProtectivePart_Tip][string:Ctor]
ItemDetail_ProtectivePart_Tip.Ctor = function(self)
  self._wtProtectionPartlist = {}
  self._wtBgImage = self:Wnd("DFImage_138", UIImage)
  self._wtBgImage2 = self:Wnd("DFImage_71", UIImage)
  self._chest = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_2", UIWidgetBase)
  self._abdomen = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_1", UIWidgetBase)
  self._bigArm = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C", UIWidgetBase)
  self._smallArm = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_4", UIWidgetBase)
  self._lowerLeg = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_5", UIWidgetBase)
  self._leg = self:Wnd("WBP_ItemDetail_SecondWeaponDetaill_Injure_C_3", UIWidgetBase)
  self._wtProtectionPartlist = {
    [ItemDetailConfig.EProtectionPartType.Chest] = self._chest,
    [ItemDetailConfig.EProtectionPartType.Abdomen] = self._abdomen,
    [ItemDetailConfig.EProtectionPartType.BigArm] = self._bigArm,
    [ItemDetailConfig.EProtectionPartType.SmallArm] = self._smallArm,
    [ItemDetailConfig.EProtectionPartType.LowerLeg] = self._lowerLeg,
    [ItemDetailConfig.EProtectionPartType.Leg] = self._leg
  }
  self._protectionPart = ItemDetailConfig.EProtectionPartType.Chest
  self:SetBgVisible(false)
end

-- Original source @ItemDetail_ProtectivePart_Tip.lua, lines 38-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_ProtectivePart_Tip][string:OnInitExtraData]
ItemDetail_ProtectivePart_Tip.OnInitExtraData = function(self)
end

-- Original source @ItemDetail_ProtectivePart_Tip.lua, lines 41-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_ProtectivePart_Tip][string:SetProtectionPart]
ItemDetail_ProtectivePart_Tip.SetProtectionPart = function(self, protectionPart)
  self._protectionPart = protectionPart
  for index, widget in pairs(self._wtProtectionPartlist) do
    local bShow = index & protectionPart ~= 0
    widget:SetVisibility(bShow and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetail_ProtectivePart_Tip.lua, lines 49-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetail_ProtectivePart_Tip][string:SetBgVisible]
ItemDetail_ProtectivePart_Tip.SetBgVisible = function(self, bShow)
  if self._wtBgImage and self._wtBgImage2 then
    if bShow then
      self._wtBgImage:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtBgImage2:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtBgImage:SetVisibility(ESlateVisibility.Collapsed)
      self._wtBgImage2:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

return ItemDetail_ProtectivePart_Tip
