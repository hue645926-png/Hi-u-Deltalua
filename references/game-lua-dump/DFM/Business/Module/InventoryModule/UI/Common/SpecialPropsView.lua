-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView
-- Debug sources: @SpecialPropsView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SpecialPropsView = {}

-- Original source @SpecialPropsView.lua, lines 13-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:Ctor]
SpecialPropsView.Ctor = function(self)
  self._wtEquipSlotViewList = self:MultiWnd("EquipSlotView", WarehouseEquipSlotView)
  self._wtKeysNum = self:Wnd("wtKeysNum", UITextBlock)
  self._wtCheckInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  if IsHD() then
    self._wtCheckInstruction:Event("OnUnCheckedHovered", self._OnShowDescriptionTip, self)
    self._wtCheckInstruction:Event("OnCheckedHovered", self._OnShowDescriptionTip, self)
    self._wtCheckInstruction:Event("OnUnCheckedUnhovered", self._OnHideDescriptionTip, self)
    self._wtCheckInstruction:Event("OnCheckedUnhovered", self._OnHideDescriptionTip, self)
  else
    self._wtCheckInstruction:Event("OnUnCheckedClicked", self._OnShowDescriptionTip, self)
    self._wtCheckInstruction:Event("OnCheckedClicked", self._OnHideDescriptionTip, self)
  end
  self._cellsContainer = self:Wnd("CellContainer", UIWidgetBase)
  self._multiTilingImgs = {}
  self._multilOutlineImgs = {}
  self._multiMaskImgs = {}
  self:InitEquipSlot()
end

-- Original source @SpecialPropsView.lua, lines 34-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:Destroy]
SpecialPropsView.Destroy = function(self)
  self._multiTilingImgs = nil
  self._multilOutlineImgs = nil
  self._multiMaskImgs = nil
end

-- Original source @SpecialPropsView.lua, lines 40-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:InitEquipSlot]
SpecialPropsView.InitEquipSlot = function(self)
  local selfSlotGroup = Server.LootingServer:GetSelfSlotGroup()
  if Module.Looting:IsCreatingUIForCollectionRoom() then
    selfSlotGroup = ESlotGroup.CollectionRoom
  end
  for index, slotView in ipairs(self._wtEquipSlotViewList) do
    slotView:InitServerSlot(ESlotType["Special_Item_" .. index], selfSlotGroup)
  end
end

-- Original source @SpecialPropsView.lua, lines 50-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:OnShowBegin]
SpecialPropsView.OnShowBegin = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self.OnItemMove, self)
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self.OnItemMove, self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtUpdateItemUnitSize, self._OnUpdateItemUnitSize, self)
  self:RefreshView()
end

-- Original source @SpecialPropsView.lua, lines 57-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:OnHide]
SpecialPropsView.OnHide = function(self)
  self:RemoveAllLuaEvent()
  self:_OnHideDescriptionTip()
end

-- Original source @SpecialPropsView.lua, lines 62-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:RefreshView]
SpecialPropsView.RefreshView = function(self)
  for index, slotView in ipairs(self._wtEquipSlotViewList) do
    slotView:RefreshSize()
  end
  self:RefreshCapacity()
  self:_UpdateBgTexData()
  self:SetMaskImgs()
end

-- Original source @SpecialPropsView.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_OnUpdateItemUnitSize]
SpecialPropsView.OnUpdateItemUnitSize = function(self)
  self:RefreshView()
end

-- Original source @SpecialPropsView.lua, lines 75-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:OnItemMove]
SpecialPropsView.OnItemMove = function(self)
  self:RefreshCapacity()
  self:SetMaskImgs()
end

-- Original source @SpecialPropsView.lua, lines 80-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:RefreshCapacity]
SpecialPropsView.RefreshCapacity = function(self)
  local usedCapacity = 0
  for _, slotType in ipairs(SpecialPropsSlots) do
    local itemSlot = Server.InventoryServer:GetSlot(slotType, Server.LootingServer:GetSelfSlotGroup())
    if itemSlot and itemSlot:GetEquipItem() then
      usedCapacity = usedCapacity + 1
    end
  end
  self._wtKeysNum:SetText(string.format("%d/%d", usedCapacity, #SpecialPropsSlots))
end

-- Original source @SpecialPropsView.lua, lines 91-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_OnShowDescriptionTip]
SpecialPropsView.OnShowDescriptionTip = function(self)
  self:_OnHideDescriptionTip()
  local contents = {
    {
      id = UIName2ID.Assembled_CommonMessageTips_V2,
      data = {
        textContent = Module.Inventory.Config.Loc.SpecialPropSlotTip
      }
    }
  }
  self.hoverHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtDFTipsAnchor)
end

-- Original source @SpecialPropsView.lua, lines 104-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_OnHideDescriptionTip]
SpecialPropsView.OnHideDescriptionTip = function(self)
  if self.hoverHandle then
    self._wtCheckInstruction:SetIsChecked(false, false)
    Module.CommonTips:RemoveAssembledTips(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @SpecialPropsView.lua, lines 112-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_UpdateBgTexData]
SpecialPropsView.UpdateBgTexData = function(self)
  for _, tilingImg in ipairs(self._multiTilingImgs) do
    tilingImg:Collapsed()
  end
  for _, outlineImg in ipairs(self._multilOutlineImgs) do
    outlineImg:Collapsed()
  end
  local startX, startY = 0, 0
  for index, slotType in ipairs(SpecialPropsSlots) do
    loginfo("SpecialPropsView:_UpdateBgTexData", index, startX, startY, slotType)
    local tilingImg = self._multiTilingImgs[index]
    tilingImg = tilingImg or self:_CreateTilingImg()
    self:_SetTilingImg(tilingImg, startX, startY, 1, 1)
    local outlineImg = self._multilOutlineImgs[index]
    outlineImg = outlineImg or self:_CreateOutlineImg()
    self:_SetOutlineImg(outlineImg, startX, startY, 1, 1)
    startX = startX + ItemConfig.DefaultItemViewSize + ItemConfig.DefaultSlotSpaceHalfPadding * 2
  end
end

-- Original source @SpecialPropsView.lua, lines 139-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_CreateTilingImg]
SpecialPropsView.CreateTilingImg = function(self)
  local tilingImg = UDFImage()
  tilingImg:SetBrushFromMaterial(self.TilingMaterial, false)
  self._cellsContainer:AddChild(tilingImg)
  self._multiTilingImgs[#self._multiTilingImgs + 1] = tilingImg
  return tilingImg
end

-- Original source @SpecialPropsView.lua, lines 148-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_SetTilingImg]
SpecialPropsView.SetTilingImg = function(self, tilingImg, absX, absY, length, height)
  tilingImg:SelfHitTestInvisible()
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(tilingImg)
  canvasSlot:SetZOrder(InvSlotView.BackgroundZOrder)
  canvasSlot:SetPosition(FVector2D(absX, absY))
  canvasSlot:SetSize(FVector2D(length, height) * ItemConfig.DefaultItemViewSize)
  local tilingMaterial = tilingImg:GetDynamicMaterial()
  local margin = 0.01
  tilingMaterial:SetScalarParameterValue("MultiplierX", length + margin)
  tilingMaterial:SetScalarParameterValue("MultiplierY", height + margin)
end

-- Original source @SpecialPropsView.lua, lines 162-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_CreateOutlineImg]
SpecialPropsView.CreateOutlineImg = function(self)
  local outlineImg = USplineAreaWidget()
  self._cellsContainer:AddChild(outlineImg)
  self._multilOutlineImgs[#self._multilOutlineImgs + 1] = outlineImg
  return outlineImg
end

-- Original source @SpecialPropsView.lua, lines 170-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_SetOutlineImg]
SpecialPropsView.SetOutlineImg = function(self, outlineImg, absX, absY, length, height)
  outlineImg:SelfHitTestInvisible()
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(outlineImg)
  canvasSlot:SetZOrder(InvSlotView.OutlineZOrder)
  canvasSlot:SetPosition(FVector2D(absX, absY))
  canvasSlot:SetSize(FVector2D(length, height) * ItemConfig.DefaultItemViewSize)
  ULuaExtension.InitSplineAreaWidgetForSlotView(outlineImg, InvSlotView.SPLINE_THICKNESS, InvSlotView.SPLINE_COLOR)
end

-- Original source @SpecialPropsView.lua, lines 181-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:SetMaskImgs]
SpecialPropsView.SetMaskImgs = function(self)
  if ItemOperaTool.CheckRunWarehouseLogic() then
    return
  end
  for _, maskImg in ipairs(self._multiMaskImgs) do
    maskImg:Collapsed()
  end
  local i = 1
  local startX, startY = 0, 0
  local padding = ItemConfig.DefaultSlotSpaceHalfPadding * 2
  for index, slotType in ipairs(SpecialPropsSlots) do
    local itemSlot = Server.InventoryServer:GetSlot(slotType, Server.LootingServer:GetSelfSlotGroup())
    if itemSlot then
      local equipItem = itemSlot:GetEquipItem()
      if not equipItem then
        local maskImg = self._multiMaskImgs[i]
        maskImg = maskImg or self:_CreateMaskImg()
        self:_SetMaskImg(maskImg, startX, startY)
        i = i + 1
      end
    end
    startX = startX + ItemConfig.DefaultItemViewSize + padding
  end
end

-- Original source @SpecialPropsView.lua, lines 208-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_CreateMaskImg]
SpecialPropsView.CreateMaskImg = function(self)
  local maskImg = UDFImage()
  maskImg:SetBrushFromTexture(self.MaskMaterial, false)
  maskImg:SetBrushTiling(3)
  self._cellsContainer:AddChild(maskImg)
  self._multiMaskImgs[#self._multiMaskImgs + 1] = maskImg
  return maskImg
end

-- Original source @SpecialPropsView.lua, lines 218-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Common.SpecialPropsView][string:_SetMaskImg]
SpecialPropsView.SetMaskImg = function(self, maskImg, absX, absY)
  maskImg:SelfHitTestInvisible()
  local length, height = ItemConfig.DefaultItemViewSize, ItemConfig.DefaultItemViewSize
  local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(maskImg)
  canvasSlot:SetZOrder(InvSlotView.MaskZOrder)
  canvasSlot:SetPosition(FVector2D(absX, absY))
  canvasSlot:SetSize(FVector2D(length, height))
end

return SpecialPropsView
