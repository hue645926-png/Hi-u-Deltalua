-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Key.EquipKeySlotView
-- Debug source: @EquipKeySlotView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Key/EquipKeySlotView.lua
-- Native chunk: module_bytecode/000226_EquipKeySlotView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local BaseItemView = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView")
local EquipKeySlotView = ui("EquipKeySlotView", BaseItemView)
EquipKeySlotView.BgImgPath = {
  Locked = "PaperSprite'/Game/UI/UIAtlas/System/Equipment/BakedSprite/Equimpent_Container_bg_03.Equimpent_Container_bg_03'",
  Normal = "PaperSprite'/Game/UI/UIAtlas/System/Equipment/BakedSprite/Equimpent_Container_bg_02.Equimpent_Container_bg_02'",
  Selected = "PaperSprite'/Game/UI/UIAtlas/System/Equipment/BakedSprite/Equimpent_Container_bg_01.Equimpent_Container_bg_01'"
}

function EquipKeySlotView:Ctor()
  self._wtBgImg = self:Wnd("Image_41", UIImage)
  self._wtKeyImg = self:Wnd("WBP_Itemview_Image", UIWidgetBase):Wnd("ItemIcon", UIImage)
  
  function self.OnClicked()
    if self.item then
      Module.ArmedForce.Config.evtSlotItemClicked:Invoke(self)
    end
  end
end

function EquipKeySlotView:GetItem()
  return self.item or self.itemSlot:GetEquipItem()
end

function EquipKeySlotView:SetHighlight()
end

function EquipKeySlotView:InitKeySlot()
  self._wtBgImg:AsyncSetImagePath(EquipKeySlotView.BgImgPath.Normal, true)
  self.itemSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain, ESlotGroup.Player)
  self.item = self.itemSlot:GetEquipItem()
  if self.item then
    self._wtKeyImg:Visible()
    RuntimeIconTool.SetItemIcon(self.item, self._wtKeyImg)
  else
    self._wtKeyImg:Collapsed()
  end
end

function EquipKeySlotView:SetSelected(bIsSelected)
  local imgPath = bIsSelected and EquipKeySlotView.BgImgPath.Selected or EquipKeySlotView.BgImgPath.Normal
  self._wtBgImg:AsyncSetImagePath(imgPath, true)
end

function EquipKeySlotView:SetLocked(bIsLocked)
  if bIsLocked then
    self._wtKeyImg:Collapsed()
  end
  local imgPath = bIsLocked and EquipKeySlotView.BgImgPath.Locked or EquipKeySlotView.BgImgPath.Normal
  self._wtBgImg:AsyncSetImagePath(imgPath, true)
end

function EquipKeySlotView:OnDragDetected(inGeometry, inDragDropEvent, operation)
  if self.item then
    self._triggerDragScale = FVector2D(1.2, 1.2)
    local previewItem, _ = Module.CommonWidget:GetOrCreateDragItemView()
    local geometry = self:GetCachedGeometry()
    local viewSize = geometry:GetLocalSize()
    viewSize.X = viewSize.X * self._triggerDragScale.X
    viewSize.Y = viewSize.Y * self._triggerDragScale.Y
    previewItem:SetItem(self.item, viewSize.X, viewSize.Y)
    operation.WidgetReference = self
    operation.DefaultDragVisual = previewItem
  end
end

return EquipKeySlotView
