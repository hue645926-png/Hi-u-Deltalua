-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.Main.ArmedForceNormalSlotView
-- Debug source: @ArmedForceNormalSlotView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/Main/ArmedForceNormalSlotView.lua
-- Native chunk: module_bytecode/000227_ArmedForceNormalSlotView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local ArmedForceViewLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceViewLogic")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local BaseItemView = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.BaseItemView")
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
local HandleEquipLogic = require("DFM.Business.Module.ArmedForceModule.Logic.Equipment.HandleEquipLogic")
local ItemDetailPerkSubView = require("DFM.Business.Module.ItemDetailModule.UI.ItemDetailPerkSubView")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ArmedForcePresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic")
local CommonItemHighlight = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighlight")
local ArmedForceField = Module.ArmedForce.Field
local ArmedForceConfig = Module.ArmedForce.Config
local ArmedForceNormalSlotView = ui("ArmedForceNormalSlotView", BaseItemView)

function ArmedForceNormalSlotView:Ctor()
  self._containerPreviewUnitLength = 16
  self._slotType = self.Bp_SlotType
  self._wtItemIcon = self:Wnd("ItemIcon_1", UIImage)
  self._wtComp = self:Wnd("WBP_Itemview_Image_161", UIWidgetBase)
  self._wtCompIcon = self._wtComp:Wnd("ItemIcon", UIImage)
  self._wtImgQuality1 = self:Wnd("WBP_Itemview_QualityRectangle", UIWidgetBase):Wnd("LeftBottomAngle", UIImage)
  self._wtImgQuality2 = self:Wnd("WBP_Itemview_QualityRectangle", UIWidgetBase):Wnd("wtArrowIcon", UIImage)
  self._wtCompImgQuality = self:Wnd("WBP_Itemview_QualityRectangle_152", UIWidgetBase):Wnd("LeftBottomAngle", UIImage)
  self._wtNeedToBuyTip = self:Wnd("Image_609", UIWidgetBase)
  self._wtSlotIcon = self:Wnd("Image_338", UIWidgetBase)
  self._wtSlotIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Button_Black"))
  self._wtBottomRightText = self:Wnd("wtBullets", UITextBlock)
  self._wtWeight = self:Wnd("wtWeight", UITextBlock)
  self._wtWeightBgImg = self:Wnd("wtWeightBgImg", UIWidgetBase)
  self._wtPerkView = self:Wnd("WBP_ItemDetailView_Perk", ItemDetailPerkSubView)
  self._wtEquipOnAnim = self:Wnd("wtEquipOnAnim", UIWidgetBase)
  self._wtSelectedBg = self:Wnd("wtSelectedBg", UIImage)
  self._wtHighlight = self:Wnd("wtHighlight", CommonItemHighlight)
  self._wtErrorIcon = self:Wnd("Image_172", UIImage)
  self._wtItemViewWeight = self:Wnd("WBP_Itemview_Weight", UIWidgetBase)
  self._wtItemViewWeight:Collapsed()
  self._wtItemViewWeightText = self._wtItemViewWeight:Wnd("TextBlock_76", UITextBlock)
  self._mat = UKismetMaterialLibrary.CreateDynamicMaterialInstance(self, self._wtItemIcon:GetOverrideMaterial(), "None")
  self._wtItemIcon:SetOverrideMaterial(self._mat)
  self:SetCppValue("bHandleDoubleClick", true)
  
  function self.OnClicked()
    self:OnSlotViewClicked()
  end
  
  self._slotGroup = ESlotGroup.Player
end

function ArmedForceNormalSlotView:ShowEquipAnim()
  self._wtEquipOnAnim:PlayWidgetAnim(self._wtEquipOnAnim.Equip_Anim)
end

function ArmedForceNormalSlotView:OnOpen()
  Module.CommonWidget:RegisterCommonDragDrop(self)
  Module.CommonWidget:InitCommonDragConfig(self, self._slotType)
  self:AddListeners()
  self:UpdateSlotView()
end

function ArmedForceNormalSlotView:OnClose()
  Module.CommonWidget:UnregisterCommonDragDrop(self)
  self:RemoveAllLuaEvent()
end

function ArmedForceNormalSlotView:AddListeners()
  self:AddLuaEvent(Module.ArmedForce.Config.evtPos2NeedBuyItemChanged, self.OnPos2NeedBuyItemChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtPos2NeedBuyItemCleared, self.OnPos2NeedBuyItemCleared, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self.OnItemMove, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged, self._OnCurSlotGroupIdChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtPos2FitSampleItemChanged, self._OnPos2FitSampleItemChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtPresetFitSampleItem, self._OnPresetFitSampleItem, self)
  self:AddLuaEvent(CommonWidgetConfig.Events.evtItemSetSelected, self._OnItemSetSelected, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtAbnormalSlotAmiPlay, self.OnAbnormalSlotAmiPlay, self)
  self:AddLuaEvent(Module.CommonWidget.Config.Events.evtItemOperaModeChanged, self._OnShowWeight, self)
  self:AddLuaEvent(Server.HeroServer.Events.evtSOLUsedHeroIdChanged, self._OnHeroUsed, self)
end

function ArmedForceNormalSlotView:_OnPlaySlotApplyAnimForEquip(slotType)
  if self._slotType == slotType then
    self._bPlaySlotApplyAnimForEquip = true
  end
end

function ArmedForceNormalSlotView:_OnPlaySlotApplyAnimForBuy(slotType)
  if self._slotType == slotType then
    self._bPlaySlotApplyAnimForBuy = true
  end
end

function ArmedForceNormalSlotView:_OnShowWeight()
  if Module.CommonWidget:GetIsItemShowWeight() and self.item then
    local weight = self.item.weight
    self._wtItemViewWeight:SelfHitTestInvisible()
    self._wtItemViewWeightText:SetText(string.format("%.1f", weight))
    self._wtBottomRightText:Collapsed()
  else
    self._wtItemViewWeight:Collapsed()
    if self._bShowBottomRightText then
      self._wtBottomRightText:SelfHitTestInvisible()
    else
      self._wtBottomRightText:Collapsed()
    end
  end
end

function ArmedForceNormalSlotView:_TryPlaySwitchAnim()
  if self._bPlaySlotApplyAnimForBuy or self._bPlaySlotApplyAnimForEquip then
    local iconUV = UKismetMathLibrary.Normal2D(self._wtItemIcon.Brush.ImageSize)
    self._mat:SetScalarParameterValue("U", iconUV.X)
    self._mat:SetScalarParameterValue("V", iconUV.Y)
    self:PlayWidgetAnim(self.SiwtchAnim)
    self._bPlaySlotApplyAnimForBuy = nil
    self._bPlaySlotApplyAnimForEquip = nil
  end
end

function ArmedForceNormalSlotView:_OnPresetFitSampleItem(slotType)
  if ItemHelperTool.IsSOLArmedForceSlotType(self._slotType) then
    return
  end
  if self._slotType == slotType then
    self:UpdateSlotView()
  end
end

function ArmedForceNormalSlotView:_OnCurSlotGroupIdChanged(newSlotGroupId)
  self._bNeedBuy = false
  self._slotGroup = newSlotGroupId
  if self._slotGroup == ESlotGroup.OutFit then
    local info = Module.ArmedForce.Field:GetMapPos2FitSampleItem(self._slotGroup)
    if info and info.bNeedBuy then
      self._bNeedBuy = true
    end
  end
  self:UpdateSlotView()
  self:_TryPlaySwitchAnim()
end

function ArmedForceNormalSlotView:_OnPos2FitSampleItemChanged(slotType)
end

function ArmedForceNormalSlotView:OnSlotViewClicked()
  ArmedForceConfig.evtSlotViewClicked:Invoke(self.Bp_SlotType, Server.ArmedForceServer:GetCurSlotGroupId())
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  Module.Guide.Config.EGuideEvent.evtGuideClick:Invoke()
end

function ArmedForceNormalSlotView:OnPos2NeedBuyItemCleared()
  if ItemHelperTool.IsSOLArmedForceSlotType(self._slotType) then
    return
  end
  if self._slotType == ESlotType.Medicine then
    self:UpdateSlotView()
  end
end

function ArmedForceNormalSlotView:OnPos2NeedBuyItemChanged(slotType, fitSampleItem)
  if ItemHelperTool.IsSOLArmedForceSlotType(self._slotType) then
    return
  end
  if slotType == self._slotType then
    self:UpdateSlotView()
  end
end

function ArmedForceNormalSlotView:_OnHeroUsed()
  self:UpdateSlotView()
end

function ArmedForceNormalSlotView:OnItemMove(moveItemInfo)
  if ItemHelperTool.IsSOLArmedForceSlotType(self._slotType) then
    return
  end
  if not moveItemInfo or not moveItemInfo.item then
    return
  end
  local oldLoc = moveItemInfo.OldLoc
  local newLoc = moveItemInfo.NewLoc
  local itemSlot = moveItemInfo.item.InSlot
  local selfSlot = Server.InventoryServer:GetSlot(self._slotType)
  local bSelfUpdate = selfSlot == itemSlot
  local bPutIn = newLoc and (selfSlot == newLoc.ItemSlot or selfSlot == Server.InventoryServer:GetRefContainerItemSlot(newLoc.ItemSlot))
  local bPutOut = oldLoc and (selfSlot == oldLoc.ItemSlot or selfSlot == Server.InventoryServer:GetRefContainerItemSlot(oldLoc.ItemSlot))
  if bSelfUpdate or bPutIn or bPutOut then
    ArmedForceConfig.evtUIRootVisible:Invoke(ESlateVisibility.SelfHitTestInvisible)
    self:UpdateSlotView()
    if not ItemHelperTool.IsSOLArmedForceSlotType(self._slotType) then
      if bSelfUpdate then
        self._wtHighlight:PlayHighlightAnim(true)
      elseif bPutIn then
        self._wtHighlight:PlayPutInValidAnim(true)
      end
      self:_TryPlaySwitchAnim()
    end
  end
end

function ArmedForceNormalSlotView:UpdateSlotView()
  if ItemHelperTool.IsSOLArmedForceSlotType(self._slotType) then
    local armPropItem = Server.ArmedForceServer:TryGetNewItemByArmSlotType(self._slotType)
    self._bNeedBuy = false
    self.item = armPropItem
    self:OnRefreshSlot(self.item, self._bNeedBuy)
  else
    local selfSlot = Server.InventoryServer:GetSlot(self._slotType, self._slotGroup)
    local info = Module.ArmedForce.Field:GetMapPos2FitSampleItem(self._slotType)
    self._bNeedBuy = info and Server.ArmedForceServer:GetCurSlotGroupId() == ESlotGroup.OutFit and info.bNeedBuy or false
    self.item = selfSlot:GetEquipItem()
    self:OnRefreshSlot(self.item, self._bNeedBuy)
  end
end

function ArmedForceNormalSlotView:OnAbnormalSlotChanged(equipAbnormalList)
  equipAbnormalList = equipAbnormalList or {}
  local confirmationTimes = Module.ArmedForce.Field:GetOutFitConfirmationTimes()
  self:StopAnimation(self.DetermineTipAnim)
  self._wtErrorIcon:Collapsed()
  if confirmationTimes and confirmationTimes == 1 and equipAbnormalList and equipAbnormalList[1] and equipAbnormalList[1].slotType == self._slotType then
    self:PlayWidgetAnim(self.DetermineTipAnim, 1, EUMGSequencePlayMode.Forward)
  end
  for _, abnorma in ipairs(equipAbnormalList) do
    if not self._wtErrorIcon:IsVisible() and abnorma.slotType == self._slotType then
      if confirmationTimes == 0 then
        self:PlayWidgetAnim(self.DetermineTipAnim, 1, EUMGSequencePlayMode.Forward)
      end
      self._wtErrorIcon:HitTestInvisible()
      return
    end
  end
end

function ArmedForceNormalSlotView:OnAbnormalSlotAmiPlay(slotType)
  if slotType == self._slotType then
    self._wtErrorIcon:HitTestInvisible()
    self:PlayWidgetAnim(self.DetermineTipAnim, 1, EUMGSequencePlayMode.Forward)
  end
end

function ArmedForceNormalSlotView:OnRefreshSlot(item, bNeedBuy)
  self._wtComp:Collapsed()
  self:ShowBottomRightText(false)
  self._wtNeedToBuyTip:Collapsed()
  self._wtItemIcon:Collapsed()
  self._wtSlotIcon:HitTestInvisible()
  self._wtPerkView:Collapsed()
  self._wtImgQuality1:Collapsed()
  self._wtImgQuality2:Collapsed()
  self._wtErrorIcon:Collapsed()
  self:SetCppValue("bHandleDrag", false)
  local selectedItem = Module.CommonWidget:GetItemSelected()
  self:SetSelected(item and item == selectedItem)
  if item then
    self:SetCppValue("bHandleDrag", true)
    local itemFeature = item:GetFeature()
    local healthFeature = item:GetFeature(EFeatureType.Health)
    local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
    local weaponFeature = item:GetFeature(EFeatureType.Weapon)
    self._wtSlotIcon:Collapsed()
    self._wtItemIcon:SelfHitTestInvisible()
    RuntimeIconTool.SetItemIcon(item, self._wtItemIcon)
    local bIsOutfit = Server.ArmedForceServer:GetCurSlotGroupId() == ESlotGroup.OutFit
    if bIsOutfit and not table.contains({
      ESlotType.SafeBox,
      ESlotType.ChestHanging
    }, self._slotType) then
      self._wtItemIcon:SetRenderOpacity(0.3)
    else
      self._wtItemIcon:SetRenderOpacity(1.0)
    end
    if not weaponFeature then
      ItemBaseTool.SetQualityColor(self._wtImgQuality1, item)
      ItemBaseTool.SetQualityColor(self._wtImgQuality2, item)
      self._wtImgQuality1:SelfHitTestInvisible()
      self._wtImgQuality2:SelfHitTestInvisible()
    end
    if equipmentFeature then
      if equipmentFeature:IsContainerItem() then
        local containerSlotType = item.InSlot:GetContainerSlotType()
      elseif equipmentFeature:IsHelmet() then
        self:ShowBottomRightText(true, string.format("%d%%", equipmentFeature.headDamagesReduction))
      elseif equipmentFeature:IsBreastPlate() then
        self:ShowBottomRightText(true, string.format("%d", equipmentFeature.maxArmorValue))
      end
    elseif weaponFeature and weaponFeature:IsAmmoWeapon() then
      local ammoTypeStr = string.format("%d/%d", weaponFeature:GetWeaponClipSize(), weaponFeature:GetWeaponMaxAmmoNum())
      self:ShowBottomRightText(true, ammoTypeStr)
      if weaponFeature:CanEquipPerk() then
        self._wtPerkView:Collapsed()
      end
    elseif healthFeature and healthFeature:IsMedicine() then
      local durText = ""
      if healthFeature and healthFeature.isDurabilityItem then
        durText = string.format("%d/%d", healthFeature.curDurability, healthFeature.maxDurability)
      else
        durText = tostring(item.num)
      end
      self:ShowBottomRightText(true, durText)
    end
    if bNeedBuy then
      self._wtNeedToBuyTip:SelfHitTestInvisible()
    end
  else
  end
  self:_OnShowWeight()
end

function ArmedForceNormalSlotView:ShowBottomRightText(bShow, txt)
  self._bShowBottomRightText = bShow
  if bShow then
    self._wtBottomRightText:SelfHitTestInvisible()
    self._wtBottomRightText:SetText(txt)
  else
    self._wtBottomRightText:Collapsed()
  end
end

function ArmedForceNormalSlotView:OnDoubleClicked()
  loginfo("ArmedForceNormalSlotView:OnDoubleClicked")
  self:UnEquipItem()
end

function ArmedForceNormalSlotView:UnEquipItem()
  if self.item and self.item.InSlot then
    if self.item.InSlot.SlotType == ESlotType.SafeBox then
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.UnEquipSafeBoxNotAllow)
      return
    end
    local defaultChestHangingId = Server.ArmedForceServer:GetDefaultChestHangingId()
    if self.item.InSlot.SlotType == ESlotType.ChestHanging and self.item.id == defaultChestHangingId then
      Module.CommonTips:ShowSimpleTip(string.format(Module.Inventory.Config.Loc.UnEquipSomethingNotAllow, self.item.name))
      return
    end
    if self._slotGroup == ESlotGroup.OutFit then
      ArmedForceField:SetMapPos2FitSampleItem(self._slotType, nil)
      ArmedForcePresetLogic.PresetMapPos2FitSampleItem(self._slotType)
    else
      ItemOperaTool.DoUnEquipItem(self.item)
    end
  end
end

function ArmedForceNormalSlotView:MoveItem(item, srcSlotType, targetLoc)
  if self._slotGroup == ESlotGroup.OutFit then
    local destInfo = ArmedForceField:GetMapPos2FitSampleItem(self._slotType)
    local srcInfo = ArmedForceField:GetMapPos2FitSampleItem(srcSlotType)
    ArmedForceField:SetMapPos2FitSampleItem(self._slotType, srcInfo)
    ArmedForceField:SetMapPos2FitSampleItem(srcSlotType, destInfo)
    ArmedForcePresetLogic.PresetMapPos2FitSampleItem(self._slotType)
    ArmedForcePresetLogic.PresetMapPos2FitSampleItem(srcSlotType)
  else
    ItemOperaTool.DoMoveItem(item, targetLoc)
  end
end

function ArmedForceNormalSlotView:OnDragDetected(inGeometry, inDragDropEvent, operation)
  loginfo("ArmedForceNormalSlotView:OnDragDetected")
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
    ArmedForceConfig.evtUIRootVisible:Invoke(ESlateVisibility.Visible)
  end
end

function ArmedForceNormalSlotView:OnDrop(inGeometry, inDragDropEvent, operation)
  loginfo("ArmedForceNormalSlotView:OnDrop")
  local bIsOutfit = Server.ArmedForceServer:GetCurSlotGroupId() == ESlotGroup.OutFit
  local dragItemView = operation.WidgetReference
  local item = dragItemView.item
  local dragItemInfo = ArmedForceField:GetMapPos2FitSampleItem(dragItemView._slotType)
  local bDragItemIsNeedBuy = false
  local selfItemInfo = ArmedForceField:GetMapPos2FitSampleItem(self._slotType)
  local bSelfItemIsNeedBuy = bIsOutfit and selfItemInfo and selfItemInfo.bNeedBuy or false
  local slotType = dragItemView._slotType
  local itemSlot = Server.InventoryServer:GetSlot(self._slotType, self._slotGroup)
  local targetLoc = ItemLocation:NewIns()
  targetLoc:InitEquipLoc(itemSlot)
  ArmedForceConfig.evtUIRootVisible:Invoke(ESlateVisibility.SelfHitTestInvisible)
  if Module.Inventory:CommonOnDropForPerk(item, itemSlot) then
    return
  end
  
  local function fCheckNotMatch()
    if not itemSlot:CheckItemFitSlot(item) then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.NotMatchSlot)
      return true
    end
    return false
  end
  
  local function fHandleDrag()
    if self.item then
      local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
      if equipmentFeature and equipmentFeature:IsContainerItem() then
        if bSelfItemIsNeedBuy then
          Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.CantPutInContainer)
          return
        end
        local containerSlotType = self.item.InSlot:GetContainerSlotType()
        local containerSlot = Server.InventoryServer:GetSlot(containerSlotType, self._slotGroup)
        if HandleEquipLogic.CheckItemCanDragToSlot(item, containerSlot) then
          targetLoc:InitContainerLoc(containerSlot)
          if bIsOutfit then
            if bDragItemIsNeedBuy then
              Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.CantPut)
              return
            else
              Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.CantOpOnPreset)
              return
            end
          else
            self:MoveItem(item, slotType, targetLoc)
          end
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
            if bDragItemIsNeedBuy then
              Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.CantExchange)
              return
            end
            self:MoveItem(item, slotType, targetLoc)
          end
        else
          if fCheckNotMatch() then
            return
          end
          if bDragItemIsNeedBuy then
            Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.CantExchange)
            return
          end
          self:MoveItem(item, slotType, targetLoc)
        end
      else
        Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.ItemCouldNotSwapWithSelf)
      end
    else
      if fCheckNotMatch() then
        return
      end
      self:MoveItem(item, slotType, targetLoc)
    end
  end
  
  fHandleDrag()
end

function ArmedForceNormalSlotView:GetSlotType()
  return self._slotType
end

function ArmedForceNormalSlotView:SetSelected(bSelected)
  if bSelected then
    self._wtSelectedBg:SelfHitTestInvisible()
    self._wtBottomRightText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Basic_White"))
  else
    self._wtSelectedBg:Collapsed()
    self._wtBottomRightText:SetColorAndOpacity(Facade.ColorManager:GetSlateColor("Button_Black"))
  end
end

function ArmedForceNormalSlotView:SetContainerPreviewUnitLength(unitLength)
  self._containerPreviewUnitLength = unitLength
end

function ArmedForceNormalSlotView:_OnItemSetSelected(item, bSelected)
  local slot = Server.InventoryServer:GetSlot(self._slotType)
  local equipItem = slot:GetEquipItem()
  if not equipItem then
    self:SetSelected(false)
  elseif equipItem == item then
    self:SetSelected(bSelected)
  else
    self:SetSelected(false)
  end
end

function ArmedForceNormalSlotView:RefreshDragHint(dragDropInfo, bIsDragEnter)
  local slot = Server.InventoryServer:GetSlot(self._slotType)
  self._wtHighlight:RefreshDragHintStatus(dragDropInfo, slot, bIsDragEnter)
end

function ArmedForceNormalSlotView:HideDragHint()
  self._wtHighlight:Collapsed()
end

function ArmedForceNormalSlotView:CDDL_GetSlot()
  return Server.InventoryServer:GetSlot(self._slotType)
end

function ArmedForceNormalSlotView:ConditionalUpdateWhenItemDrag(item, bDragStart)
  if ItemHelperTool.IsSOLArmedForceSlotType(self._slotType) then
    return
  end
  local slot = Server.InventoryServer:GetSlot(self._slotType)
  if slot and item then
    local equipItem = slot:GetEquipItem()
    if item == equipItem then
      if bDragStart then
        self:OnRefreshSlot(nil)
      else
        self:UpdateSlotView()
      end
    end
  end
end

return ArmedForceNormalSlotView
