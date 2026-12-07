-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_ProtectionLevel
-- Debug sources: @ItemDetailContent_ProtectionLevel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContent_ProtectionLevel = {}

-- Original source @ItemDetailContent_ProtectionLevel.lua, lines 10-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_ProtectionLevel][string:Ctor]
ItemDetailContent_ProtectionLevel.Ctor = function(self)
  self._wtProtectionLevellist = {}
  self._wtBgImage = self:Wnd("wBgImage", UIImage)
  self._wtProtectionLevel1 = self:Wnd("WBP_ItemDetailContent_ProtectionLevel_Item", UIWidgetBase)
  self._wtProtectionLevel2 = self:Wnd("WBP_ItemDetailContent_ProtectionLevel_Item_513", UIWidgetBase)
  self._wtProtectionLevel3 = self:Wnd("WBP_ItemDetailContent_ProtectionLevel_Item_577", UIWidgetBase)
  self._wtProtectionLevel4 = self:Wnd("WBP_ItemDetailContent_ProtectionLevel_Item_639", UIWidgetBase)
  self._wtProtectionLevel5 = self:Wnd("WBP_ItemDetailContent_ProtectionLevel_Item_678", UIWidgetBase)
  self._wtProtectionLevel6 = self:Wnd("WBP_ItemDetailContent_ProtectionLevel_Item_716", UIWidgetBase)
  self._wtProtectionLevellist = {
    self._wtProtectionLevel1,
    self._wtProtectionLevel2,
    self._wtProtectionLevel3,
    self._wtProtectionLevel4,
    self._wtProtectionLevel5,
    self._wtProtectionLevel6
  }
  self._ProtectionLevel = 0
  self:SetBgVisible(false)
end

-- Original source @ItemDetailContent_ProtectionLevel.lua, lines 36-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_ProtectionLevel][string:OnInitExtraData]
ItemDetailContent_ProtectionLevel.OnInitExtraData = function(self)
end

-- Original source @ItemDetailContent_ProtectionLevel.lua, lines 39-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_ProtectionLevel][string:SetProtectionLevel]
ItemDetailContent_ProtectionLevel.SetProtectionLevel = function(self, protection)
  if protection ~= 6 then
    self:SetType(protection)
  else
    self:SetType(protection - 1)
  end
  self._ProtectionLevel = protection
  for level, widget in ipairs(self._wtProtectionLevellist) do
    if protection ~= 6 then
      if protection <= level + 1 then
        widget:SetType(0, tostring(level))
      else
        widget:SetType(1, tostring(level))
      end
    elseif protection <= level then
      widget:SetType(0, tostring(level))
    else
      widget:SetType(1, tostring(level))
    end
  end
end

-- Original source @ItemDetailContent_ProtectionLevel.lua, lines 64-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContent_ProtectionLevel][string:SetBgVisible]
ItemDetailContent_ProtectionLevel.SetBgVisible = function(self, bShow)
  if bShow then
    self._wtBgImage:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtBgImage:SetVisibility(ESlateVisibility.Collapsed)
  end
end

return ItemDetailContent_ProtectionLevel
