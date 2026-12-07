-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItemSimple
-- Debug sources: @ItemDetailAdapterItemSimple.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailAdapterItemSimple = {}

-- Original source @ItemDetailAdapterItemSimple.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItemSimple][string:Ctor]
ItemDetailAdapterItemSimple.Ctor = function(self)
  self._wtItemImage = self:Wnd("wItemIcon", UIImage)
end

-- Original source @ItemDetailAdapterItemSimple.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItemSimple][string:ReInit]
ItemDetailAdapterItemSimple.ReInit = function(self, partSocket)
  self:OnInitExtraData(partSocket)
end

-- Original source @ItemDetailAdapterItemSimple.lua, lines 32-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailAdapterItemSimple][string:OnInitExtraData]
ItemDetailAdapterItemSimple.OnInitExtraData = function(self, partSocket)
  if not partSocket then
    logerror("ItemDetailAdapterItemSimple:OnInitExtraData partSocket is nil!")
    return
  end
  local IsShowPart = partSocket:IsShowPart()
  if IsShowPart then
    local aiid = partSocket:GetAttachItemId()
    local Desc = WeaponAssemblyTool.ItemId_To_NewDesc(aiid)
    self._wtItemImage.Brush.ImageSize = FVector2D(64, 64)
    RuntimeIconTool.SetIconByDesc(Desc, self._wtItemImage)
  else
    self._wtItemImage.Brush.ImageSize = FVector2D(140, 140)
    RuntimeIconTool.SetStaticIcon(partSocket:GetIconPath(), self._wtItemImage)
  end
  self:SetCppValue("BpIsEquip", IsShowPart)
  if partSocket:GetSocketPartType() == ItemConfig.EAdapterItemType.Attacker then
    self:SetCppValue("BpStyle", 1)
  else
    self:SetCppValue("BpStyle", 0)
  end
  self:SetStyle()
end

return ItemDetailAdapterItemSimple
