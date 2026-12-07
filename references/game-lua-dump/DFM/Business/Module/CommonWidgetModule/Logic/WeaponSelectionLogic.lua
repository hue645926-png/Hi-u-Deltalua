-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.WeaponSelectionLogic
-- Debug sources: @WeaponSelectionLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponSelectionLogic = {}

-- Original source @WeaponSelectionLogic.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.WeaponSelectionLogic][string:RegisterWeaponSelection]
WeaponSelectionLogic.RegisterWeaponSelection = function(leftWeaponView, rightWeaponView)
  left = leftWeaponView
  right = rightWeaponView
end

-- Original source @WeaponSelectionLogic.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.WeaponSelectionLogic][string:UnregisterWeaponSelection]
WeaponSelectionLogic.UnregisterWeaponSelection = function()
  left, right = nil, nil
end

-- Original source @WeaponSelectionLogic.lua, lines 34-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.WeaponSelectionLogic][string:CheckRunWeaponSelection]
WeaponSelectionLogic.CheckRunWeaponSelection = function(targetItem)
  if not WeaponSelectionLogic.TOGGLE_WEAPON_SELECTION then
    return false
  end
  local leftWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft)
  local rightWeaponSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight)
  local bRunWeaponSelection = leftWeaponSlot:GetEquipItem() ~= nil and rightWeaponSlot:GetEquipItem() ~= nil and left ~= nil and right ~= nil and targetItem and targetItem:GetFeatureType() == EFeatureType.Weapon and not targetItem:IsEquippedByPlayer()
  if bRunWeaponSelection then
    WeaponSelectionLogic.EnterWeaponSelection(targetItem)
  end
  return bRunWeaponSelection
end

-- Original source @WeaponSelectionLogic.lua, lines 53-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.WeaponSelectionLogic][string:EnterWeaponSelection]
WeaponSelectionLogic.EnterWeaponSelection = function(targetItem)
  item = targetItem
  local gameInst = GetGameInstance()
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Add(WeaponSelectionLogic.OnMouseButtonDownEvent)
  if left then
    left:PlayClick2ExchangeAnim()
  end
  if right then
    right:PlayClick2ExchangeAnim()
  end
  Module.Inventory.Config.Events.evtJumpToEquipPanel:Invoke()
  Module.CommonWidget:SingleSelectItem(targetItem, true)
end

-- Original source @WeaponSelectionLogic.lua, lines 72-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.WeaponSelectionLogic][string:LeaveWeaponSelection]
WeaponSelectionLogic.LeaveWeaponSelection = function()
  local gameInst = GetGameInstance()
  UDFMGameHudDelegates.Get(gameInst).OnHandleMouseButtonDownEvent:Remove(WeaponSelectionLogic.OnMouseButtonDownEvent)
  if left then
    left:StopHighlightItem()
  end
  if right then
    right:StopHighlightItem()
  end
  Module.CommonWidget:CancelItemSingleSelect()
end

-- Original source @WeaponSelectionLogic.lua, lines 86-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.WeaponSelectionLogic][string:OnMouseButtonDownEvent].<upvalue:blockInputForThisFrame>
WeaponSelectionLogic.OnMouseButtonDownEvent = function()
  Facade.UIManager:DisableInput(EInputChangeReason.BusinessPending)
  Timer.DelayCall(LuaGlobalConst.TIMER_DURACTION_FOR_ONE_FLAME, function()
    Facade.UIManager:EnableInput(EInputChangeReason.BusinessPending)
  end)
end

-- Original source @WeaponSelectionLogic.lua, lines 93-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.WeaponSelectionLogic][string:OnMouseButtonDownEvent]
WeaponSelectionLogic.OnMouseButtonDownEvent__L93_112 = function(mouseEvent)
  local absolutePoint = UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(mouseEvent)
  if UIUtil.CheckAbsolutePointInsideWidget(left, absolutePoint) then
    local targetSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponLeft)
    blockInputForThisFrame()
    if ItemOperaTool.DoPlaceItem(item, targetSlot, true) then
    end
  else
    if UIUtil.CheckAbsolutePointInsideWidget(right, absolutePoint) then
      local targetSlot = Server.InventoryServer:GetSlot(ESlotType.MainWeaponRight)
      blockInputForThisFrame()
      if not ItemOperaTool.DoPlaceItem(item, targetSlot, true) then
        goto lbl_50
      end
    else
    end
  end
  ::lbl_50::
  WeaponSelectionLogic.LeaveWeaponSelection()
end

return WeaponSelectionLogic
