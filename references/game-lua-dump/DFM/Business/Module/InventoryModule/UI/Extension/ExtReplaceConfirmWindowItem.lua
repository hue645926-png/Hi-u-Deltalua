-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindowItem
-- Debug sources: @ExtReplaceConfirmWindowItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ExtReplaceConfirmWindowItem = {}

-- Original source @ExtReplaceConfirmWindowItem.lua, lines 27-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindowItem][string:Ctor]
ExtReplaceConfirmWindowItem.Ctor = function(self)
  self._wtExtIconBp = self:Wnd("wtExtIconBp", UIWidgetBase)
  self._wtExtIcon = self._wtExtIconBp:Wnd("wtItemIcon", UIImage)
  self._wtQualityIcon = self._wtExtIconBp:Wnd("DFImage_Num", UIImage)
  self._wtStoreItemsBox = self:Wnd("wtStoreItemsBox", UIScrollBox)
  self._wtStoreItem2 = self:Wnd("wtStoreItem2", UIWidgetBase)
  self._wtStoreItem1 = self:Wnd("wtStoreItem1", UIWidgetBase)
  self._wtCapacity = self:Wnd("wtCapacity", UITextBlock)
end

-- Original source @ExtReplaceConfirmWindowItem.lua, lines 50-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindowItem][string:OnHide]
ExtReplaceConfirmWindowItem.OnHide = function(self)
end

-- Original source @ExtReplaceConfirmWindowItem.lua, lines 64-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.ExtReplaceConfirmWindowItem][string:InitByExtItem]
ExtReplaceConfirmWindowItem.InitByExtItem = function(self, extItem)
  local extSelectedIconPath = ItemConfig.WarehouseIconPath_Selected
  local extItemCfg = ItemConfigTool.GetExtentionBoxDescRowById(extItem.id)
  if extItemCfg then
    extSelectedIconPath = FLuaHelper.SoftObjectPtrToString(extItemCfg.BoxTabIcon)
  end
  if extSelectedIconPath then
    self._wtExtIcon:AsyncSetImagePath(extSelectedIconPath)
  end
  local qualityType = ItemHelperTool.GetQualityTypeById(extItem.id)
  self._wtExtIconBp:SetCppValue("BpColorIndex", qualityType - 1)
  self._wtExtIconBp:SetCppValue("BpSelected", false)
  self._wtExtIconBp:BP_SetStyle()
  local quality = extItem and extItem.quality
  local bGTIExtItem = false
  local GTIExtIDPrefix = DFMGlobalConst.GetGlobalConst("GTICaseIconGivenList")
  local prefixArray = string.split(GTIExtIDPrefix, ",")
  for _, prefix in pairs(prefixArray) do
    if extItem and tostring(extItem.id) == prefix then
      bGTIExtItem = true
      break
    end
  end
  if bGTIExtItem then
    self._wtQualityIcon:AsyncSetImagePath("PaperSprite'/Game/UI/UIAtlas/System/Warehouse/BakedSprite/Warehouse_GTI.Warehouse_GTI'")
    self._wtQualityIcon:SelfHitTestInvisible()
  else
    self._wtQualityIcon:AsyncSetImagePath(ExtReplaceConfirmWindowItem.EExtItemQualityIconPath[quality - 1])
    self._wtQualityIcon:SelfHitTestInvisible()
  end
  local extDesRow = ItemConfigTool.GetExtentionBoxDescRowById(extItem.id)
  if extDesRow then
    local length = extDesRow.GainPosLength
    local width = extDesRow.GainPosWidth
    local txt = string.format("%d(%dx%d)", length * width, length, width)
    self._wtCapacity:SetText(txt)
  end
end

return ExtReplaceConfirmWindowItem
