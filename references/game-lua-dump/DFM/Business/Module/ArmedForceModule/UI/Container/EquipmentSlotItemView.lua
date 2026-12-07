-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Container.EquipmentSlotItemView
-- Debug source: @EquipmentSlotItemView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Container/EquipmentSlotItemView.lua
-- Native chunk: module_bytecode/000217_EquipmentSlotItemView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local BaseItemView = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView")
local ItemDurabilityComponent = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemDurabilityComponent")
local BaseItemView = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local ItemMarkStatusComponent = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemMarkStatusComponent")
local RuntimeIconTool = require("DFM.StandaloneLua.BusinessTool.RuntimeIconTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local EquipmentSlotItemView = ui("EquipmentSlotItemView", BaseItemView)
require("DFM.Business.DataStruct.InventoryStruct.ItemLocationDefine")
local ArmedForceConfig = Module.ArmedForce.Config
local HandleEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.HandleEquipLogic")
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
EquipmentSlotItemView._SelectedSlot = nil

function EquipmentSlotItemView.SetSelectSlotStyle(slotView)
  local oldSlotView = getfromweak(EquipmentSlotItemView._SelectedSlot)
  if oldSlotView and not hasdestroy(oldSlotView) then
    oldSlotView:SetSelected(false)
  end
  if slotView then
    slotView:SetSelected(true)
  else
  end
  EquipmentSlotItemView._SelectedSlot = makeweak(slotView)
end

function EquipmentSlotItemView:Ctor()
  self.slotType = self.Bp_SlotType
  self.bInLeft = self.Bp_bInLeft
  self.bAnimLeft = self.Bp_bAnimLeft
  self._bEquipped = false
  self._bFirstRefresh = true
  self._bWaitingSelect = false
  self._triggerDragScale = FVector2D(1.2, 1.2)
  self.itemSlot = Server.InventoryServer:GetSlot(self.slotType, self.SlotGroup)
  self.item = self.itemSlot:GetEquipItem()
  self.highlightMode = ArmedForceConfig.EHighlightMode.None
  self._wtEquipSwitcher = self:Wnd("wtEquipSwitcher", UIWidgetSwitcher)
  self._wtTbItemName = self:Wnd("wtItemName", UITextBlock)
  self._wtItemIcon = self:Wnd("ItemView_Image", UIWidgetBase):Wnd("ItemIcon", UIImage)
  self._wtHbText = self:Wnd("wtHbText", UIWidgetBase)
  self._wtTbRightBottom = self:Wnd("wtRightBottomText", UITextBlock)
  self._wtTbRightBottom2 = self:Wnd("wtRightBottomText2", UITextBlock)
  self._wtImgQuality = self:Wnd("wtItemView_Quality_Rectangle", UIWidgetBase):Wnd("LeftBottomAngle", UIImage)
  self._wtDurabilityComponent = self:Wnd("wtItemView_Stamina", ItemDurabilityComponent)
  self._wtNeedToBuyTip = self:Wnd("wtNeedToBuyTip", UIWidgetBase)
  self._wtImgSelected = self:Wnd("wtSelectedIcon", UIWidgetBase)
  self._wtMediIcon = self:Wnd("Image_medi", UIWidgetBase)
  self._wtCanvasMask = self:Wnd("wtCanvasMask", UIWidgetBase)
  self._wtClickToReplaceRoot = self:Wnd("wtClickToReplaceRoot", UIWidgetBase)
  self._wtCanvasPanelCantBuy = self:Wnd("wtCanvasPanelCantBuy", UIWidgetBase)
  self._wtEquipmentRandomView = self:Wnd("wtEquipmentRandomView", UIWidgetBase)
  self._wtTbCantBuy = self:Wnd("wtTextBlock_cantBuy", UITextBlock)
  self._wtOverlayUnequip = self:Wnd("wtOverlay_Unequip", UIWidgetBase)
  self._wtTbUnEquipItemName = self:Wnd("wtUnEquipItemName", UITextBlock)
  self._wtTbUnEquipItemNum = self:Wnd("wtUnEquipItemNum", UITextBlock)
  self._wtOverlayUnequip:Collapsed()
  self._wtEquipOnAnim = self:Wnd("wtEquipOnAnim", UIWidgetBase)
  self._wtHighlightTarget = self:Wnd("wtHighlightTarget", UIWidgetBase)
  self._wtHighlightValid = self:Wnd("wtHighlightValid", UIWidgetBase)
  self._wtHighlightInvalid = self:Wnd("wtHighlightInvalid", UIWidgetBase)
  self._wtLabelMark = self:Wnd("wtLabelMark", UIImage)
  self._markStatusComponent = ItemMarkStatusComponent:New(self._wtLabelMark)
  self._perkSubView = nil
  self:SetCppValue("bHandleDoubleClick", true)
  self._wtEquipSwitcher:SetActiveWidgetIndex(0)
end

function EquipmentSlotItemView:AddListeners()
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self.OnItemMove, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragStart, self._OnDragStart, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDrop, self._OnDragEnd, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtGlobalItemDragCancelled, self._OnDragEnd, self)
  self:AddLuaEvent(Server.ScavServer.Events.evtScavEquipmentChanged, self.OnScavEquipmentChanged, self)
end

function EquipmentSlotItemView:OnInitExtraData()
end

function EquipmentSlotItemView:OnOpen()
  self:AddListeners()
end

function EquipmentSlotItemView:InitSlot(slotType, slotGroup)
  self.itemSlot = Server.InventoryServer:GetSlot(slotType, slotGroup)
  self:SetSlotGroup(slotGroup)
end

function EquipmentSlotItemView:SetEquipped(item, bShowEquipAnim)
  if bShowEquipAnim then
    self:ShowEquipAnim()
  end
  if self._bFirstRefresh then
    self._bFirstRefresh = false
  end
  self.item = item
  self._wtEquipmentRandomView:Collapsed()
  if item then
    self._wtTbItemName:SetText(item.name)
    RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
    ItemBaseTool.SetQualityColor(self._wtImgQuality, item)
    self._wtTbItemName:Collapsed()
    self._wtDurabilityComponent:SetItem(self.item)
    self._wtMediIcon:Collapsed()
    local healthFeature = item:GetFeature(EFeatureType.Health)
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    if equipmentFeature and equipmentFeature:IsPlayerEquipment() then
      if equipmentFeature:IsContainerItem() then
        local containerSlotType = self.item.InSlot:GetContainerSlotType()
        if containerSlotType and containerSlotType ~= ESlotType.KeyChainContainer then
          local groupId = self.item.InSlot:GetSlotGroup()
          local containerSlot = Server.InventoryServer:GetSlot(containerSlotType, groupId)
          local totalCapacity = equipmentFeature:GetContainerSize() or 0
          local usedCapacity = containerSlot:GetUsedCapacity()
          self._wtTbRightBottom:SetText(usedCapacity .. "/" .. totalCapacity)
          if totalCapacity == usedCapacity then
            if self.BP_FullCapacityColor then
              self._wtTbRightBottom:SetColorAndOpacity(self.BP_FullCapacityColor)
            end
          elseif self.BP_NormalCapacityColor then
            self._wtTbRightBottom:SetColorAndOpacity(self.BP_NormalCapacityColor)
          end
          self._wtTbRightBottom:SelfHitTestInvisible()
        else
          self._wtTbRightBottom:Collapsed()
        end
      else
        self._wtTbRightBottom:Collapsed()
      end
      self._wtTbRightBottom2:Collapsed()
    elseif healthFeature and healthFeature:IsMedicine() then
      local durText = ""
      local maxStackNum = ItemConfigTool.GetMaxStacksNumById(item.id)
      local healthFeature = item:GetFeature(EFeatureType.Health)
      if healthFeature and healthFeature.isDurabilityItem then
        durText = tostring(healthFeature.curDurability)
        self._wtMediIcon:SelfHitTestInvisible()
      else
        durText = tostring(item.num)
        self._wtMediIcon:Collapsed()
      end
      self._wtTbRightBottom:SetText(durText)
      self._wtTbRightBottom:SelfHitTestInvisible()
    elseif weaponFeature and weaponFeature:IsAmmoWeapon() then
      local ammoTypeStr = string.format("%d/%d", weaponFeature:GetWeaponClipSize(), weaponFeature:GetWeaponMaxAmmoNum())
      self._wtTbRightBottom:SetText(ammoTypeStr)
      self._wtTbRightBottom:HitTestInvisible()
      self._wtTbItemName:SelfHitTestInvisible()
    else
      self._wtTbRightBottom:Collapsed()
    end
    self._bEquipped = true
    self:SetCppValue("bHandleDrag", true)
    self._wtEquipSwitcher:SetActiveWidgetIndex(1)
    if self.SlotGroup == ESlotGroup.Scav then
      function self.OnClicked()
        self:OnScavItemClick()
      end
    end
  else
    self._bEquipped = false
    self:SetCppValue("bHandleDrag", false)
    self._wtEquipSwitcher:SetActiveWidgetIndex(0)
    if self.SlotGroup == ESlotGroup.Scav then
      self._wtEquipmentRandomView:SelfHitTestInvisible()
      
      function self.OnClicked()
        self:OnScavSlotClick()
      end
    end
  end
  self:SetSelected(false)
  self._markStatusComponent:SetItemInfo(item and item.id or nil)
  self:_RefreshPerkView()
end

function EquipmentSlotItemView:SetSelected(bSelected)
  if self._wtImgSelected and self._wtImgSelected.SetVisibility then
    if bSelected then
      self._wtImgSelected:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self._wtImgSelected:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  self._bSelected = bSelected
end

function EquipmentSlotItemView:ShowEquipAnim()
  self._wtEquipOnAnim:PlayWidgetAnim(self._wtEquipOnAnim.Equip_Anim)
end

function EquipmentSlotItemView:OnRefreshSlot(slot)
  if not slot or self.itemSlot == slot or self.itemSlot == Server.InventoryServer:GetRefContainerItemSlot(slot) then
    local equippedItem = self.itemSlot:GetEquipItem()
    local bShowEquipAnim = not self._bFirstRefresh and slot ~= nil and (self.item ~= equippedItem or self.itemSlot == Server.InventoryServer:GetRefContainerItemSlot(slot))
    self:SetEquipped(equippedItem, bShowEquipAnim)
  end
end

function EquipmentSlotItemView:RefreshView()
  self:OnRefreshSlot()
end

function EquipmentSlotItemView:OnScavEquipmentChanged()
  self:RefreshView()
end

function EquipmentSlotItemView:OnItemMove(moveItemInfo)
  if not moveItemInfo or not moveItemInfo.item then
    return
  end
  local oldLoc = moveItemInfo.OldLoc
  local newLoc = moveItemInfo.NewLoc
  local itemSlot = moveItemInfo.item.InSlot
  if oldLoc and (self.itemSlot == oldLoc.ItemSlot or self.itemSlot == Server.InventoryServer:GetRefContainerItemSlot(oldLoc.ItemSlot)) or newLoc and (self.itemSlot == newLoc.ItemSlot or self.itemSlot == Server.InventoryServer:GetRefContainerItemSlot(newLoc.ItemSlot)) or self.itemSlot == itemSlot then
    self:OnRefreshSlot(self.itemSlot)
  end
  self:CheckIfSupplyFreshWeapon(moveItemInfo.item)
end

function EquipmentSlotItemView:CheckIfSupplyFreshWeapon(item)
  if not self.item then
    return
  end
  local adapterFeature = item:GetFeature(EFeatureType.Adapter)
  local weaponFeature = item:GetFeature(EFeatureType.Weapon)
  local weaponFeature1 = self.item:GetFeature(EFeatureType.Weapon)
  if (weaponFeature and weaponFeature:IsWeapon() or adapterFeature and adapterFeature:IsAmmo()) and self.item and weaponFeature1 and weaponFeature1:IsWeapon() then
    self:OnRefreshSlot(self.itemSlot)
  end
end

function EquipmentSlotItemView:SetSlotGroup(slotGroup)
  slotGroup = setdefault(slotGroup, ESlotGroup.Player)
  self.SlotGroup = slotGroup
  self.itemSlot = Server.InventoryServer:GetSlot(self.slotType, self.SlotGroup)
  if slotGroup == ESlotGroup.Player then
    self._wtCanvasPanelCantBuy:Collapsed()
    self:Visible()
    
    function self.OnClicked()
      self:OnPlayerGroupClicked()
    end
  elseif slotGroup == ESlotGroup.Scav then
    self._wtCanvasPanelCantBuy:Collapsed()
    self:Visible()
    if not self.itemSlot:GetEquipItem() then
      function self.OnClicked()
        self:OnScavSlotClick()
      end
    else
      function self.OnClicked()
        self:OnScavItemClick()
      end
    end
  elseif slotGroup == ESlotGroup.Preset then
    self:Visible()
    if self.itemSlot:GetEquipItem() then
      local item = self.itemSlot:GetEquipItem()
      if Server.InventoryServer:FindMatchPresetItem(item) == nil then
        self:_FreshUnlockMaskWhenNeedBuy(item)
      else
        self._wtCanvasPanelCantBuy:Collapsed()
        self._wtNeedToBuyTip:Collapsed()
      end
    else
      self._wtCanvasPanelCantBuy:Collapsed()
      self._wtNeedToBuyTip:Collapsed()
    end
    
    function self.OnClicked()
      self:OnPresetGroupClicked()
    end
  else
    self:Visible()
    if self.itemSlot:GetEquipItem() then
      local item = self.itemSlot:GetEquipItem()
      if Server.InventoryServer:FindMatchPresetItem(item) == nil then
        self:_FreshUnlockMaskWhenNeedBuy(item)
      else
        self._wtCanvasPanelCantBuy:Collapsed()
        self._wtNeedToBuyTip:Collapsed()
      end
    else
    end
    
    function self.OnClicked()
      self:OnPresetGroupClicked()
    end
  end
  self:RefreshView()
end

function EquipmentSlotItemView:_FreshUnlockMaskWhenNeedBuy(item)
  self._wtNeedToBuyTip:SelfHitTestInvisible()
  local shopItem = Server.ShopServer:GetPurchaseShopItemById(item.id)
  local bIsLaunched = Server.ShopServer:CheckItemIdIsOnSell(item.id)
  if bIsLaunched and shopItem then
    self._wtNeedToBuyTip:HitTestInvisible()
    local bUnlock = shopItem:GetIsUnlock()
    if bUnlock then
      self._wtCanvasPanelCantBuy:Collapsed()
    else
      self._wtCanvasPanelCantBuy:SelfHitTestInvisible()
      self._wtTbCantBuy:SetText(ArmedForceConfig.Loc.PresetLockedText)
    end
  else
    self._wtNeedToBuyTip:Collapsed()
    if item.id == ItemConfig.DEFAULT_CONTAINER_ID then
      self._wtCanvasPanelCantBuy:Collapsed()
    else
      self._wtCanvasPanelCantBuy:SelfHitTestInvisible()
      self._wtTbCantBuy:SetText(ArmedForceConfig.Loc.PreseNotLaunchedText)
      logwarning("this prop is not in mall csv:", item.id)
    end
  end
end

function EquipmentSlotItemView:ToggleItemWaitingSelect(bWaitingSelect)
  self._bWaitingSelect = bWaitingSelect
  if bWaitingSelect == false then
    self._wtClickToReplaceRoot:Collapsed()
  else
    self._wtClickToReplaceRoot:SelfHitTestInvisible()
    self:PlayWidgetAnim(self.Anim_ClickToReplaceHint, 1, EUMGSequencePlayMode.Forward)
  end
end

function EquipmentSlotItemView:OnPlayerGroupClicked()
  if self._bWaitingSelect then
    self:ToggleItemWaitingSelect(false)
  else
    Module.ArmedForce.Field:SetCurSelectedSlot(self.itemSlot)
    EquipmentSlotItemView.SetSelectSlotStyle(self)
  end
  Module.ArmedForce.Config.evtSlotItemClicked:Invoke(self)
end

function EquipmentSlotItemView:OnPresetGroupClicked()
  if self._bWaitingSelect then
    self:ToggleItemWaitingSelect(false)
  else
    Module.ArmedForce.Field:SetCurSelectedSlot(self.itemSlot)
    EquipmentSlotItemView.SetSelectSlotStyle(self)
  end
  Module.ArmedForce.Config.evtSlotItemClicked:Invoke(self)
  if self.itemSlot:GetEquipItem() then
    Module.ArmedForce:ShowPresetItemDetail(self.itemSlot:GetEquipItem(), self)
  else
    loginfo("Preset slot is not interactive")
  end
end

function EquipmentSlotItemView:OnScavSlotClick()
  Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ScavEquipReadOnly)
end

function EquipmentSlotItemView:OnScavItemClick()
  if self.itemSlot:GetEquipItem() then
    EquipmentSlotItemView.SetSelectSlotStyle(self)
    Module.ArmedForce:ShowScavItemDetail(self.itemSlot:GetEquipItem(), self)
  else
    loginfo("Scav slot is not interactive")
  end
end

function EquipmentSlotItemView:FreshScavItemDetail(followSlotItem)
  local itemGeometry = followSlotItem:GetCachedGeometry()
  local itemSize = USlateBlueprintLibrary.GetAbsoluteSize(itemGeometry)
  local viewSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.m_ScavItemDetailViewRoot)
  viewSlot:SetAlignment(FVector2D(0, 0))
  local widgetGeometry = self.m_ScavItemDetailViewRoot:GetCachedGeometry()
  local widgetSize = USlateBlueprintLibrary.GetAbsoluteSize(widgetGeometry)
  loginfo(widgetSize)
  local fixOffset = 25
  local targetPos
  local srcTargetPos = itemGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  targetPos = itemGeometry:GetAbsolutePositionAtCoordinates(FVector2D(0, 0))
  targetPos.X = srcTargetPos.X - widgetSize.X - fixOffset
  local lr, ud = UIUtil.CheckPositionIsOutOfScreen(self.m_ScavItemDetailViewRoot, targetPos)
  if lr == EUIPlaceDirection.Right then
    targetPos.X = srcTargetPos.X + fixOffset + itemSize.X
  end
  if ud == EUIPlaceDirection.Up then
    targetPos.Y = srcTargetPos.Y - widgetSize.Y + itemSize.Y
  end
  local detailGeometry = self:GetCachedGeometry()
  targetPos = USlateBlueprintLibrary.AbsoluteToLocal(detailGeometry, targetPos)
  viewSlot:SetPosition(targetPos)
end

function EquipmentSlotItemView:OnDoubleClicked()
  if self._bWaitingSelect then
    return
  end
  if self.item then
    CommonWidgetConfig.Events.evtItemDoubleClicked:Invoke(self)
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.NoEquipCanTakeOff)
  end
end

function EquipmentSlotItemView:OnSelfSelected(slot)
  if slot then
    if self.itemSlot == slot then
      self:SetSelected(true)
    else
      self:SetSelected(false)
    end
  else
    self:SetSelected(false)
  end
end

function EquipmentSlotItemView:OnDragEnter(inGeometry, inDragDropEvent, operation)
  if not self._bSelected then
    local dragItemView = operation.DefaultDragVisual
    local item = dragItemView.item
    local equippedItem = self.itemSlot:GetEquipItem()
    if equippedItem ~= item then
      local equipmentFeature
      if self.item then
        equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
      end
      if self.item and equipmentFeature and equipmentFeature:IsContainerItem() and self.item.InSlot then
        local containerSlotType = self.item.InSlot:GetContainerSlotType()
        local containerSlot = Server.InventoryServer:GetSlot(containerSlotType, self.item.InSlot:GetSlotGroup())
        if not HandleEquipLogic.CheckItemCanDragToSlot(item, containerSlot) then
          self:SetHighlight(ArmedForceConfig.EHighlightMode.InValid)
        end
      else
        if not HandleEquipLogic.CheckItemCanDragToSlot(item, self.itemSlot) then
          self:SetHighlight(ArmedForceConfig.EHighlightMode.InValid)
        else
        end
      end
    end
  end
end

function EquipmentSlotItemView:OnDragLeave(inDragDropEvent, operation)
  local dragItemView = operation.DefaultDragVisual
  local item = dragItemView.item
  local equippedItem = self.itemSlot:GetEquipItem()
  if equippedItem ~= item then
    if self.item and self.item:GetFeature(EFeatureType.Equipment) and self.item:GetFeature(EFeatureType.Equipment):IsContainerItem() and self.item.InSlot then
      local containerSlotType = self.item.InSlot:GetContainerSlotType()
      local containerSlot = Server.InventoryServer:GetSlot(containerSlotType, self.item.InSlot:GetSlotGroup())
      if not HandleEquipLogic.CheckItemCanDragToSlot(item, containerSlot) then
        self:SetHighlight(ArmedForceConfig.EHighlightMode.None)
      end
    else
      if not HandleEquipLogic.CheckItemCanDragToSlot(item, self.itemSlot) then
        self:SetHighlight(ArmedForceConfig.EHighlightMode.None)
      else
      end
    end
  end
end

function EquipmentSlotItemView:_OnDragStart(dragDropInfo)
  local item = dragDropInfo.item
  local equippedItem = self.itemSlot:GetEquipItem()
  if equippedItem == item then
    self:SetHighlight(ArmedForceConfig.EHighlightMode.Target)
  elseif self.item and self.item:GetFeature(EFeatureType.Equipment) and self.item:GetFeature(EFeatureType.Equipment):IsContainerItem() and self.item.InSlot then
    local containerSlotType = self.item.InSlot:GetContainerSlotType()
    local containerSlot = Server.InventoryServer:GetSlot(containerSlotType, self.item.InSlot:GetSlotGroup())
    if HandleEquipLogic.CheckItemCanDragToSlot(item, containerSlot) then
      self:SetHighlight(ArmedForceConfig.EHighlightMode.Valid)
    else
    end
  else
    if HandleEquipLogic.CheckItemCanDragToSlot(item, self.itemSlot) then
      self:SetHighlight(ArmedForceConfig.EHighlightMode.Valid)
    else
    end
  end
end

function EquipmentSlotItemView:_OnDragEnd(dragDropInfo)
  self:SetHighlight(ArmedForceConfig.EHighlightMode.None)
end

function EquipmentSlotItemView:OnDrop(inGeometry, inDragDropEvent, operation)
  local dragItemView = operation.DefaultDragVisual
  local item = dragItemView.item
  local targetLoc = ItemLocation:NewIns()
  targetLoc:InitEquipLoc(self.itemSlot)
  if Module.Inventory:CommonOnDropForPerk(item, self.itemSlot) then
    return
  end
  if self.item then
    local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
    if equipmentFeature and equipmentFeature:IsContainerItem() then
      local containerSlotType = self.item.InSlot:GetContainerSlotType()
      local containerSlot = Server.InventoryServer:GetSlot(containerSlotType, self.item.InSlot:GetSlotGroup())
      if HandleEquipLogic.CheckItemCanDragToSlot(item, containerSlot) then
        targetLoc:InitContainerLoc(containerSlot)
        ItemOperaTool.DoMoveItem(item, targetLoc)
      elseif containerSlot:CheckItemFitSlot(item) then
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ContainerIsFull)
      else
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ItemCouldNotBePlaced)
      end
    elseif self.item ~= item then
      local weaponFeature = self.item:GetFeature(EFeatureType.Weapon)
      local adapterFeature = item:GetFeature(EFeatureType.Adapter)
      if adapterFeature and adapterFeature:IsAdapter() and weaponFeature and weaponFeature:IsWeapon() then
        if Module.FastEquip:CheckFastEquip(item, self.item, true) then
          Module.FastEquip:FastEquip(item, self.item)
          return
        else
          ItemOperaTool.DoMoveItem(item, targetLoc)
        end
      else
        ItemOperaTool.DoMoveItem(item, targetLoc)
      end
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ItemCouldNotSwapWithSelf)
    end
  else
    ItemOperaTool.DoMoveItem(item, targetLoc)
  end
  self:SetHighlight(ArmedForceConfig.EHighlightMode.None)
  Module.ArmedForce.Config.evtEquipmentResetLightTargetSlot:Invoke(item)
end

function EquipmentSlotItemView:OnDragDetected(inGeometry, inDragDropEvent, operation)
  if self._bWaitingSelect then
    return
  end
  local previewItem, _ = Module.CommonWidget:GetOrCreateDragItemView()
  local geometry = self:GetCachedGeometry()
  local viewSize = geometry:GetLocalSize()
  viewSize.X = viewSize.X * self._triggerDragScale.X
  viewSize.Y = viewSize.Y * self._triggerDragScale.Y
  if Module.CommonWidget:IsInMultiSelectedMode() then
    previewItem:SetMultipleItems(#Module.CommonWidget:GetSelectedItems(), viewSize.X, viewSize.Y)
  else
    previewItem:SetItem(self.item, viewSize.X, viewSize.Y)
  end
  operation.WidgetReference = self
  operation.DefaultDragVisual = previewItem
end

function EquipmentSlotItemView:SetHighlight(highlightMode)
  if self.highlightMode ~= highlightMode then
    self.highlightMode = highlightMode
    self._wtHighlightTarget:Collapsed()
    self._wtHighlightValid:Collapsed()
    self._wtHighlightInvalid:Collapsed()
    if highlightMode == ArmedForceConfig.EHighlightMode.Target then
      self._wtHighlightTarget:SelfHitTestInvisible()
    elseif highlightMode == ArmedForceConfig.EHighlightMode.Valid then
      self._wtHighlightValid:SelfHitTestInvisible()
    elseif highlightMode == ArmedForceConfig.EHighlightMode.InValid then
      self._wtHighlightInvalid:SelfHitTestInvisible()
    end
  end
end

function EquipmentSlotItemView:OnClose()
  self:RemoveAllLuaEvent()
end

function EquipmentSlotItemView:OnAnimFinished(anim)
end

function EquipmentSlotItemView:GetItem()
  return self.item or self.itemSlot:GetEquipItem()
end

function EquipmentSlotItemView:SetPreviewSetting()
  if not self.item then
    self._wtTbItemName:Collapsed()
    self._wtTbRightBottom:Collapsed()
    self._wtTbRightBottom2:Collapsed()
  end
  self:SetCppValue("bHandleDrag", false)
  self:SetCppValue("bHandleDrop", false)
  self:SetCppValue("bHandleDoubleClick", false)
  self:HitTestInvisible()
end

function EquipmentSlotItemView:BindPerkView(perkSubView)
  self._perkSubView = perkSubView
end

function EquipmentSlotItemView:_RefreshPerkView()
  if not self._perkSubView then
    return
  end
  if not self.itemSlot:IsMainWeaponSlot() or not self.item then
    self._perkSubView:Collapsed()
    return
  end
  local weaponFeature = self.item:GetFeature(EFeatureType.Weapon)
  if not weaponFeature or not weaponFeature:CanEquipPerk() then
    self._perkSubView:Collapsed()
    return
  end
  self._perkSubView:SelfHitTestInvisible()
  self._perkSubView:SetPerkViewByWeapon(self.item)
end

return EquipmentSlotItemView
