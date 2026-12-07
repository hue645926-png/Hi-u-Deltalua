-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Main.EquipmentDrugItem
-- Debug source: @EquipmentDrugItem.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Main/EquipmentDrugItem.lua
-- Native chunk: module_bytecode/000229_EquipmentDrugItem.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ItemViewQualitySubView = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewQualitySubView")
local EquipmentDrugItem = ui("EquipmentDrugItem")

local function log(...)
  loginfo("[EquipmentDrugItem]", ...)
end

function EquipmentDrugItem:Ctor()
  self._wtQuality = self:Wnd("WBP_Itemview_QualityRectangle", ItemViewQualitySubView)
  self._wtItemIcon = self:Wnd("Image_25", UIImage)
  self._wtNeedToBuyTip = self:Wnd("Image_114", UIImage)
  self._wtNumText = self:Wnd("TextBlock_45", UITextBlock)
  self.item = nil
end

function EquipmentDrugItem:OnOpen()
end

function EquipmentDrugItem:OnClose()
end

function EquipmentDrugItem:OnShow()
end

function EquipmentDrugItem:OnHide()
end

function EquipmentDrugItem:OnInitExtraData()
end

function EquipmentDrugItem:Init(info)
  self.item = info.item
  self._wtQuality:RefreshByItem(self.item)
  RuntimeIconTool.SetItemIcon(self.item, self._wtItemIcon)
  if info.bBuy then
    self._wtNeedToBuyTip:SelfHitTestInvisible()
  else
    self._wtNeedToBuyTip:Collapsed()
  end
  self._wtNumText:SetText(self.item.num)
end

function EquipmentDrugItem:OnClicked()
  if self.item then
    Module.ItemDetail:OpenItemDetailPanel(self.item, self)
  end
end

return EquipmentDrugItem
