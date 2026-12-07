-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.InventoryEvtLogic
-- Debug sources: @InventoryEvtLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local InventoryEvtLogic = {}

-- Original source @InventoryEvtLogic.lua, lines 17-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:BindLuaEvents]
InventoryEvtLogic.BindLuaEvents = function()
  if not bEvtBinded then
    bEvtBinded = true
    CommonWidgetConfig.Events.evtItemClicked:AddListener(InventoryEvtLogic._OnItemClicked)
    CommonWidgetConfig.Events.evtItemClickedRight:AddListener(InventoryEvtLogic._OnItemClickedRight)
    InventoryConfig.Events.evtListItemClicked:AddListener(InventoryEvtLogic._OnListItemClicked)
    InventoryConfig.Events.evtEquipSlotViewClicked:AddListener(InventoryEvtLogic._OnSlotClicked)
    CommonWidgetConfig.Events.evtItemSingleSelected:AddListener(InventoryEvtLogic._OnItemSingleSelected)
    CommonWidgetConfig.Events.evtItemDoubleClicked:AddListener(InventoryEvtLogic._OnDoubleClicked)
    InventoryConfig.Events.evtListItemDoubleClicked:AddListener(InventoryEvtLogic._OnDoubleClicked)
    InventoryConfig.Events.evtEquipSlotViewDoubleClicked:AddListener(InventoryEvtLogic._OnDoubleClicked)
    Server.InventoryServer.Events.evtItemMove:AddListener(InventoryEvtLogic._OnItemMove)
  end
end

-- Original source @InventoryEvtLogic.lua, lines 33-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:UnBindLuaEvents]
InventoryEvtLogic.UnBindLuaEvents = function()
  if bEvtBinded then
    bEvtBinded = false
    CommonWidgetConfig.Events.evtItemClicked:RemoveListener(InventoryEvtLogic._OnItemClicked)
    CommonWidgetConfig.Events.evtItemClickedRight:RemoveListener(InventoryEvtLogic._OnItemClickedRight)
    InventoryConfig.Events.evtListItemClicked:RemoveListener(InventoryEvtLogic._OnListItemClicked)
    InventoryConfig.Events.evtEquipSlotViewClicked:RemoveListener(InventoryEvtLogic._OnSlotClicked)
    CommonWidgetConfig.Events.evtItemSingleSelected:RemoveListener(InventoryEvtLogic._OnItemSingleSelected)
    CommonWidgetConfig.Events.evtItemDoubleClicked:RemoveListener(InventoryEvtLogic._OnDoubleClicked)
    InventoryConfig.Events.evtListItemDoubleClicked:RemoveListener(InventoryEvtLogic._OnDoubleClicked)
    InventoryConfig.Events.evtEquipSlotViewDoubleClicked:RemoveListener(InventoryEvtLogic._OnDoubleClicked)
    Server.InventoryServer.Events.evtItemMove:RemoveListener(InventoryEvtLogic._OnItemMove)
  end
end

-- Original source @InventoryEvtLogic.lua, lines 49-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:AddBlackSiteListeners]
InventoryEvtLogic.AddBlackSiteListeners = function()
  Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Warehouse:AddListener(InventoryEvtLogic._OnFetchMidRepairLockInfo)
end

-- Original source @InventoryEvtLogic.lua, lines 53-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:RemoveBlackSiteListeners]
InventoryEvtLogic.RemoveBlackSiteListeners = function()
  Server.BlackSiteServer.Events.evtBlackSiteUpgradeSuccess2Warehouse:RemoveListener(InventoryEvtLogic._OnFetchMidRepairLockInfo)
end

-- Original source @InventoryEvtLogic.lua, lines 57-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnDoubleClicked]
InventoryEvtLogic.OnDoubleClicked = function(view)
  local bInMultiMode = Module.CommonWidget:IsInMultiSelectedMode()
  if not bInMultiMode then
    InventoryEvtLogic.SetSelected(view, false)
  end
end

-- Original source @InventoryEvtLogic.lua, lines 64-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnItemMove]
InventoryEvtLogic.OnItemMove = function(itemMoveInfo)
  local item = itemMoveInfo.item
  local singleSelectedItem = Module.CommonWidget:GetItemSelected()
  if item == singleSelectedItem or singleSelectedItem and singleSelectedItem:IsCollectionCabinetItem() then
    Module.CommonWidget:SingleSelectItem(item, false)
    if Module.ItemDetail:GetItemDetailPanelType() ~= EFeatureType.Weapon then
      InventoryLogic.CloseDetailPanelInWH()
    end
  end
end

-- Original source @InventoryEvtLogic.lua, lines 76-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnItemClicked]
InventoryEvtLogic.OnItemClicked = function(itemView, bShowItemDetialBtn)
  bShowItemDetialBtn = setdefault(bShowItemDetialBtn, true)
  local item = itemView.item
  local bInMultiMode = Module.CommonWidget:IsInMultiSelectedMode()
  if not bInMultiMode then
    InventoryEvtLogic.SetSelected(itemView, nil, false, nil, bShowItemDetialBtn)
  end
end

-- Original source @InventoryEvtLogic.lua, lines 88-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnItemClickedRight]
InventoryEvtLogic.OnItemClickedRight = function(itemView, globalPosition)
  local item = itemView.item
  local inSlot = item and item.InSlot
  if item:IsCollectionCabinetItem() then
    InventoryEvtLogic.SetSelected(itemView, nil, true, globalPosition)
  end
  if not inSlot then
    loginfo("item.InSlot is nil!")
    return
  end
  local bInMultiMode = Module.CommonWidget:IsInMultiSelectedMode()
  local bIsResponse = not bInMultiMode and not Module.Inventory.Config.SlotsNotResponseR[inSlot.SlotType]
  if bIsResponse then
    InventoryEvtLogic.SetSelected(itemView, nil, true, globalPosition)
  end
end

-- Original source @InventoryEvtLogic.lua, lines 107-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnListItemClicked]
InventoryEvtLogic.OnListItemClicked = function(listItemView)
  local item = listItemView.item
  local bInMultiMode = Module.CommonWidget:IsInMultiSelectedMode()
  if not bInMultiMode then
    InventoryEvtLogic.SetSelected(listItemView, nil, false)
  end
end

-- Original source @InventoryEvtLogic.lua, lines 117-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnSlotClicked]
InventoryEvtLogic.OnSlotClicked = function(slotView)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
  local slotType = slotView:GetSlotType()
  local slot = Server.InventoryServer:GetSlot(slotType)
  local equipItem = slot:GetEquipItem()
  local bInMultiMode = Module.CommonWidget:IsInMultiSelectedMode()
  if bInMultiMode then
  elseif equipItem then
    InventoryEvtLogic.SetSelected(slotView, nil, false)
  else
    Module.CommonTips:ShowSimpleTip(InventoryConfig.Loc.WarehouseEmptyEquipSlotClickTip)
  end
end

-- Original source @InventoryEvtLogic.lua, lines 135-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnItemDetailPanelClosed]
InventoryEvtLogic.OnItemDetailPanelClosed = function(item)
  local curSelectedItem = Module.CommonWidget:GetItemSelected()
  if item == curSelectedItem then
    Module.CommonWidget:CancelItemSingleSelect()
  end
end

-- Original source @InventoryEvtLogic.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnItemSingleSelected]
InventoryEvtLogic.OnItemSingleSelected = function(selectedView)
  InventoryEvtLogic.SetSelected(selectedView, nil, false, nil, nil, true)
end

-- Original source @InventoryEvtLogic.lua, lines 147-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:SetSelected].<upvalue:internalSetSelected>
InventoryEvtLogic.SetSelected = function(selectedView, bRightClick, clickGlobalPosition, bShowItemDetialBtn, bOnlySelected)
  bShowItemDetialBtn = setdefault(bShowItemDetialBtn, true)
  local item = selectedView and selectedView.item or nil
  if item then
    Module.CommonWidget:SingleSelectItem(item, true)
    if bOnlySelected == true then
      return
    end
    if bRightClick == true then
      if ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
        InventoryLogic.OpenSimpleListPanelInCollectionRoom(selectedView, clickGlobalPosition)
      else
        InventoryLogic.OpenSimpleBtnListPanelInWH(selectedView, clickGlobalPosition)
      end
    elseif ItemOperaTool.CheckIsLootingOrDepositoryOrSettlement() and Facade.UIManager:GetInputMonitor():IsKeyPressedByName("LeftShift") then
      InventoryLogic.OpenItemSplitPanel(item, selectedView)
    elseif ItemOperaTool.CheckIsDIYCabinetPanel() or ItemOperaTool.CheckIsWeaponRackPanel() then
      InventoryLogic.OpenDetailPanelInCollectionRoom(selectedView.item, selectedView, bShowItemDetialBtn)
    else
      InventoryLogic.OpenDetailPanelInWH(selectedView.item, selectedView, bShowItemDetialBtn)
    end
  end
end

-- Original source @InventoryEvtLogic.lua, lines 175-179.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:SetSelected].<upvalue:internalCancelSelected>
InventoryEvtLogic.SetSelected__L175_179 = function(bOnlyTop)
  Module.CommonWidget:CancelItemSingleSelect()
  InventoryLogic.CloseDetailPanelInWH(bOnlyTop, false)
end

-- Original source @InventoryEvtLogic.lua, lines 181-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:SetSelected]
InventoryEvtLogic.SetSelected__L181_200 = function(selectedView, bForceSelected, bRightClick, clickGlobalPosition, bShowItemDetialBtn, bOnlySelected, bOnlyTop)
  bShowItemDetialBtn = setdefault(bShowItemDetialBtn, true)
  local item = selectedView and selectedView.item or nil
  local oldSelectedItem = Module.CommonWidget:GetItemSelected()
  if bForceSelected == true then
    internalSetSelected(selectedView, bRightClick, clickGlobalPosition, bShowItemDetialBtn, bOnlySelected)
    return
  elseif bForceSelected == false then
    internalCancelSelected(bOnlyTop)
    return
  end
  if oldSelectedItem ~= item then
    internalSetSelected(selectedView, bRightClick, clickGlobalPosition, bShowItemDetialBtn, bOnlySelected)
  else
    internalCancelSelected(bOnlyTop)
  end
end

-- Original source @InventoryEvtLogic.lua, lines 202-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.InventoryEvtLogic][string:_OnFetchMidRepairLockInfo]
InventoryEvtLogic.OnFetchMidRepairLockInfo = function()
  Server.InventoryServer:FetchRapairTypeInfo()
end

return InventoryEvtLogic
