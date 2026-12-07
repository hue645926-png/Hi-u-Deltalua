-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell
-- Debug sources: @WarehouseExtSubCell.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WarehouseExtSubCell = {}

-- Original source @WarehouseExtSubCell.lua, lines 27-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:Ctor]
WarehouseExtSubCell.Ctor = function(self)
  self._tabIndex = 0
  self._bindDepositSlot = nil
  self._bSelected = false
  self._bDragSelected = false
  self._bHover = false
  self._wtItemPanel = self:Wnd("wtItemPanel", UIWidgetBase)
  self._wtExtItemCell = self:Wnd("wtExtItemCell", UIWidgetBase)
  self._wtExtAvailableCell = self:Wnd("wtExtAvailableCell", UIWidgetBase)
  self._wtExtLockCell = self:Wnd("wtExtLockCell", UIWidgetBase)
  self._wtLockIcon = self:Wnd("DFImage_70", UIImage)
  self._wtMainBtn = self:Wnd("wtMainBtn", UIWidgetBase)
  self._wtMainBtn:Event("OnClicked", self._OnMainBtnClicked, self)
  self._wtItemName = self:Wnd("wtItemName", UITextBlock)
  self._wtQualityBp = self:Wnd("wtQualityBp", IVQualityComponent)
  self._wtItemIconBP = self:Wnd("wtItemIconBP", UIWidgetBase)
  self._wtItemIcon = self._wtItemIconBP:Wnd("wtItemIcon", UIImage)
  self._wtItemIcon = self._wtItemIconBP:Wnd("wtItemIcon", UIImage)
  self._wtLvlUpIcon = self:Wnd("wtLvlUpIcon", UIImage)
  self._wtUnEquipBtn = self:Wnd("wtUnEquipBtn", IVDecBtnComponent)
  self._wtUnEquipBtn:BindDecBtnClickedCallback(CreateCallBack(self._UnEquipExtSubCell, self))
  local dragAreaCls = Module.CommonWidget:GetDragAreaClass()
  self._wtDragArea = self:Wnd("wtDragArea", dragAreaCls)
  self._wtHighlight = self:Wnd("wtHighlight", CommonItemHighlight)
end

-- Original source @WarehouseExtSubCell.lua, lines 82-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:OnHide]
WarehouseExtSubCell.OnHide = function(self)
end

-- Original source @WarehouseExtSubCell.lua, lines 97-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:OnClicked]
WarehouseExtSubCell.OnClicked = function(self)
  self:_OnMainBtnClicked()
end

-- Original source @WarehouseExtSubCell.lua, lines 101-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:InitExtSubCellByIndex]
WarehouseExtSubCell.InitExtSubCellByIndex = function(self, index, bRefreshView)
  bRefreshView = setdefault(bRefreshView, true)
  self._tabIndex = index
  local depositId = Server.InventoryServer:GetDepositIdByIndex(index)
  self._bindDepositSlot = Server.InventoryServer:GetSlot(depositId)
  if not bRefreshView then
    return
  end
  local maxDepositNum = Server.InventoryServer:GetMaxDepositSlotNum()
  local availableDepositNum = Server.InventoryServer:GetItemAvaiableDepositSlotNum()
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  local allExtNum = curDepositNum - 1
  if allExtNum == 1 then
    self._wtDragArea:Collapsed()
  else
    self._wtDragArea:Visible()
  end
  if index == 1 then
    self:SetCppValue("BpType", 1)
    self._wtUnEquipBtn:Collapsed()
  else
    self:SetCppValue("BpType", 0)
  end
  self:BP_SetStyle()
  if index <= 0 or index > maxDepositNum then
    return
  end
  if index <= curDepositNum then
    local extSelectedIconPath, extNonSelectedIconPath
    if index == 1 then
      self:_SetAsMainWarehouseCell()
    elseif self._bindDepositSlot and self._bindDepositSlot.SlotType == ESlotType.VipDepositContainer then
      self:_SetAsVipExtItemCell()
    else
      self:_SetAsExtItemCell(index)
    end
  elseif index <= curDepositNum + availableDepositNum then
    self:_SetAsAvailableCell()
  elseif index == curDepositNum + availableDepositNum + 1 then
    self:_SetAsVipExtItemCell()
  else
    self:_SetAsLockCell()
  end
  self:SetSelected(false)
end

-- Original source @WarehouseExtSubCell.lua, lines 161-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:SetSelected]
WarehouseExtSubCell.SetSelected = function(self, bSelected)
  self._bSelected = bSelected
  self:_RefreshExtIcon()
  self:_AddSelectState(bSelected)
end

-- Original source @WarehouseExtSubCell.lua, lines 169-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:SetCellEnabled]
WarehouseExtSubCell.SetCellEnabled = function(self, bEnabled)
  if bEnabled then
    if self._tabIndex == 1 then
      self:SetRenderOpacity(WarehouseExtSubCell.CELL_DISABLED_OPACITY)
    else
      self:SetRenderOpacity(1)
    end
  else
    self:SetRenderOpacity(WarehouseExtSubCell.CELL_DISABLED_OPACITY)
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 181-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:SetDragSelected]
WarehouseExtSubCell.SetDragSelected = function(self, bDragSelected)
  self._bDragSelected = bDragSelected
  if bDragSelected then
    self:PlayWidgetAnim(self.WBP_WarehouseExpansionManagerItemDrag_in)
  else
    self:PlayWidgetAnim(self.WBP_WarehouseExpansionManagerItemDrag_Out)
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 195-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:BindMainBtnCallback]
WarehouseExtSubCell.BindMainBtnCallback = function(self, callback, caller)
  self._mainBtnCallback = callback
  self._mainBtnCaller = caller
end

-- Original source @WarehouseExtSubCell.lua, lines 208-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:ShowDragArea]
WarehouseExtSubCell.ShowDragArea = function(self, bShow)
  if bShow then
    self._wtDragArea:SelfHitTestInvisible()
  else
    self._wtDragArea:Collapsed()
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 216-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:ShowQualityTab]
WarehouseExtSubCell.ShowQualityTab = function(self, bShow)
  if bShow then
    self._wtQualityBp:SelfHitTestInvisible()
  else
    self._wtQualityBp:Collapsed()
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 224-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:ShowValidHighlight]
WarehouseExtSubCell.ShowValidHighlight = function(self)
  self._wtHighlight:SelfHitTestInvisible()
  self._wtHighlight:PlayDropValidAnim()
end

-- Original source @WarehouseExtSubCell.lua, lines 229-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:ShowInvalidHighlight]
WarehouseExtSubCell.ShowInvalidHighlight = function(self)
  self._wtHighlight:SelfHitTestInvisible()
  self._wtHighlight:PlayDropInvalidAnim()
end

-- Original source @WarehouseExtSubCell.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:HideHighlight]
WarehouseExtSubCell.HideHighlight = function(self)
  self._wtHighlight:Collapsed()
end

-- Original source @WarehouseExtSubCell.lua, lines 238-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:SetHoverInteraction]
WarehouseExtSubCell.SetHoverInteraction = function(self, bHover)
  self._bHover = bHover
end

-- Original source @WarehouseExtSubCell.lua, lines 249-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_SetAsMainWarehouseCell]
WarehouseExtSubCell.SetAsMainWarehouseCell = function(self)
  self._wtExtItemCell:SelfHitTestInvisible()
  self._wtExtAvailableCell:Collapsed()
  self._wtExtLockCell:Collapsed()
  self._wtLvlUpIcon:Collapsed()
  self._wtDragArea:Collapsed()
  self._wtItemIcon:AsyncSetImagePath(ItemConfig.WarehouseIconPath_Selected)
  self._wtItemName:SetText(InventoryConfig.Loc.WarehouseDepositoryTitle)
end

-- Original source @WarehouseExtSubCell.lua, lines 263-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_SetAsExtItemCell]
WarehouseExtSubCell.SetAsExtItemCell = function(self, index)
  self._wtExtItemCell:SelfHitTestInvisible()
  self._wtExtAvailableCell:Collapsed()
  self._wtExtLockCell:Collapsed()
  self._wtUnEquipBtn:Visible()
  self:_RefreshExtIcon()
  local refExtItem = Server.InventoryServer:GetExtItemByIndex(index)
  if refExtItem then
    local bCanLvlUp = Server.InventoryServer:CheckExtItemCanLvlUp(refExtItem.id)
    if bCanLvlUp then
      self._wtLvlUpIcon:SelfHitTestInvisible()
    else
      self._wtLvlUpIcon:Collapsed()
    end
    local qualityType = refExtItem.quality
    self._wtQualityBp:SetCppValue("BpType", qualityType - 1)
    self._wtQualityBp:BP_SetType()
    self._wtItemName:SetText(refExtItem.name)
  else
    self._wtLvlUpIcon:Collapsed()
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 288-293.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_SetAsAvailableCell]
WarehouseExtSubCell.SetAsAvailableCell = function(self)
  self._wtExtItemCell:Collapsed()
  self._wtExtAvailableCell:SelfHitTestInvisible()
  self._wtExtLockCell:Collapsed()
  self._wtDragArea:Collapsed()
end

-- Original source @WarehouseExtSubCell.lua, lines 295-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_SetAsLockCell]
WarehouseExtSubCell.SetAsLockCell = function(self)
  self._wtExtItemCell:Collapsed()
  self._wtExtAvailableCell:Collapsed()
  self._wtExtLockCell:SelfHitTestInvisible()
  self._wtLockIcon:SelfHitTestInvisible()
  self._wtDragArea:Collapsed()
end

-- Original source @WarehouseExtSubCell.lua, lines 303-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_OnMainBtnClicked]
WarehouseExtSubCell.OnMainBtnClicked = function(self)
  self._wtLvlUpIcon:Collapsed()
  if self._mainBtnCallback then
    self._mainBtnCallback(self._mainBtnCaller, self._tabIndex)
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 310-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_GetIconPathById]
WarehouseExtSubCell.GetIconPathById = function(self, id)
  return ItemHelperTool.GetIconByExtItemId_Selected(id)
end

-- Original source @WarehouseExtSubCell.lua, lines 319-337.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_RefreshExtIcon]
WarehouseExtSubCell.RefreshExtIcon = function(self)
  local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
  if refExtItem then
    local extSelectedIconPath
    local extItemCfg = ItemConfigTool.GetExtentionBoxDescRowById(refExtItem.id)
    if extItemCfg then
      extSelectedIconPath = FLuaHelper.SoftObjectPtrToString(extItemCfg.BoxTabIcon)
    end
    if extSelectedIconPath then
      self._wtItemIcon:AsyncSetImagePath(extSelectedIconPath)
    end
    if self._bSelected then
      local quality = refExtItem.quality
    else
      self._wtItemIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
    end
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 339-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_UnEquipExtSubCell]
WarehouseExtSubCell.UnEquipExtSubCell = function(self)
  local refExtItem = Server.InventoryServer:GetExtItemByIndex(self._tabIndex)
  ItemOperaTool.DoUnEquipItem(refExtItem)
end

-- Original source @WarehouseExtSubCell.lua, lines 345-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_ChangeInteractive]
WarehouseExtSubCell.ChangeInteractive = function(self, state)
  if self._tabIndex == 1 then
    return
  end
  if state then
    self._wtUnEquipBtn:SelfHitTestInvisible()
  else
    self._wtUnEquipBtn:SetVisibility(IsHD() and ESlateVisibility.Collapsed or ESlateVisibility.HitTestInvisible)
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 357-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_AddSelectState]
WarehouseExtSubCell.AddSelectState = function(self, bSelected)
  if bSelected then
    if self._selectComp then
      self._selectComp:SelfHitTestInvisible()
    else
      local selectCompWeakIns = Facade.UIManager:AddSubUI(self, UIName2ID.IVItemSelectedComponent, self._wtItemPanel)
      local selectComp = getfromweak(selectCompWeakIns)
      if selectComp then
        self._selectComp = selectComp
        UIUtil.SetWidgetToParent_Full(self._selectComp, self._wtItemPanel)
      end
    end
  elseif self._selectComp then
    self._selectComp:Collapsed()
  end
end

-- Original source @WarehouseExtSubCell.lua, lines 379-406.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:_SetAsVipExtItemCell]
WarehouseExtSubCell.SetAsVipExtItemCell = function(self)
  self._wtExtItemCell:SelfHitTestInvisible()
  self._wtExtAvailableCell:Collapsed()
  self._wtDragArea:Collapsed()
  self._wtUnEquipBtn:Collapsed()
  local extSlot = Server.InventoryServer:GetSlot(ESlotType.ExtensionVIP)
  local refExtItem = extSlot:GetEquipItem()
  if refExtItem then
    local extSelectedIconPath
    local extItemCfg = ItemConfigTool.GetExtentionBoxDescRowById(refExtItem.id)
    if extItemCfg then
      extSelectedIconPath = FLuaHelper.SoftObjectPtrToString(extItemCfg.BoxTabIcon)
    end
    if extSelectedIconPath then
      self._wtItemIcon:AsyncSetImagePath(extSelectedIconPath)
    end
    self._wtItemName:SetText(refExtItem.name)
    local qualityType = refExtItem.quality
    self:SetCppValue("BpType", 1)
    self:BP_SetStyle()
    self:SetDepositTabState(refExtItem)
  end
  self:Collapsed()
end

-- Original source @WarehouseExtSubCell.lua, lines 409-428.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Extension.WarehouseExtSubCell][string:SetDepositTabState]
WarehouseExtSubCell.SetDepositTabState = function(self, extItem)
  local expiration = extItem and extItem.expireTimesTamp > 0
  local curDepositNum = Server.InventoryServer:GetCurDepositSlotNum()
  if not expiration or ItemBaseTool.GetItemExpiredState(extItem) then
    if curDepositNum >= self._tabIndex then
      self:Collapsed()
    else
      self:Visible()
      self._wtExtLockCell:SelfHitTestInvisible()
      self._wtLockIcon:Collapsed()
    end
  elseif curDepositNum >= self._tabIndex then
    self:Visible()
    self._wtExtLockCell:Collapsed()
  else
    self:Collapsed()
  end
end

return WarehouseExtSubCell
