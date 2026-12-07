-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem
-- Debug sources: @KeyChainManagerItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyChainManagerItem = {}

-- Original source @KeyChainManagerItem.lua, lines 10-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:Ctor]
KeyChainManagerItem.Ctor = function(self)
  self._wtKeyItem = self:Wnd("wtKeyItem", IVCommonItemTemplate)
  self._wtKeyName = self:Wnd("wtKeyName", UITextBlock)
  self._wtKeyDurability = self:Wnd("wtKeyDurability", UITextBlock)
  self._wtSelectBtn = self:Wnd("wtSelectBtn", DFCheckBoxWithText)
  self._wtSelectBtn:Event("OnCheckStateChanged", self.OnSelectBtnClicked, self)
  self._wtCommonHover = self:Wnd("WBP_CommonHoverBg_V2", UIWidgetBase)
  self._wtCommonHover:SetCppValue("FocusEffectType", 0)
  self:SetCppValue("bPreciseClick", true)
end

-- Original source @KeyChainManagerItem.lua, lines 24-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:OnShow]
KeyChainManagerItem.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMoved, self)
end

-- Original source @KeyChainManagerItem.lua, lines 28-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:OnHide]
KeyChainManagerItem.OnHide = function(self)
end

-- Original source @KeyChainManagerItem.lua, lines 48-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:InitWidget]
KeyChainManagerItem.InitWidget = function(self, keyItem, manageType)
  self._manageType = setdefault(manageType, Module.Inventory.Config.EManageItemType.KeyChain)
  self._keyItem = keyItem
  self._wtKeyItem:InitItem(keyItem)
  self._wtKeyName:SetText(keyItem.name)
  self:SetCppValue("bHandleClick", true)
  self:WidgetIsChecked(keyItem)
  self:InitKeyDurability(keyItem)
end

-- Original source @KeyChainManagerItem.lua, lines 60-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:OnClicked]
KeyChainManagerItem.OnClicked = function(self)
  if self._wtSelectBtn:GetIsChecked() then
    Module.Inventory:CommonItemDoubleClickedInWH2Slot(self._keyItem)
  else
    local EManageItemType = Module.Inventory.Config.EManageItemType
    if self._manageType == EManageItemType.SpecialProps then
      local targetSlot
      for _, specialSlotType in ipairs(SpecialPropsSlots) do
        local specialSlot = Server.InventoryServer:GetSlot(specialSlotType)
        if specialSlot and not specialSlot:GetEquipItem() and specialSlot:CheckItemFitSlot(self._keyItem) then
          targetSlot = specialSlot
          break
        end
      end
      if targetSlot then
        ItemOperaTool.DoCarryItem(self._keyItem, targetSlot)
      else
        Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.PackageSpaceLacking)
      end
    else
      local targetSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
      ItemOperaTool.DoCarryItem(self._keyItem, targetSlot)
    end
  end
end

-- Original source @KeyChainManagerItem.lua, lines 89-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:OnSelectBtnClicked]
KeyChainManagerItem.OnSelectBtnClicked = function(self, bChecked)
  self._wtSelectBtn:SetIsChecked(not bChecked, false)
  self:OnClicked()
end

-- Original source @KeyChainManagerItem.lua, lines 100-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:WidgetIsChecked]
KeyChainManagerItem.WidgetIsChecked = function(self, item)
  local itemSlot = item and item.InSlot
  local bChecked = false
  if itemSlot then
    local EManageItemType = Module.Inventory.Config.EManageItemType
    if self._manageType == EManageItemType.SpecialProps then
      for _, specialSlotType in ipairs(SpecialPropsSlots) do
        if itemSlot.SlotType == specialSlotType then
          bChecked = true
          break
        end
      end
    else
      bChecked = itemSlot.SlotType == ESlotType.KeyChainContainer
    end
  end
  self._wtSelectBtn:SetIsChecked(bChecked, false)
end

-- Original source @KeyChainManagerItem.lua, lines 121-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:InitKeyDurability]
KeyChainManagerItem.InitKeyDurability = function(self, item)
  local itemFeature = item:GetFeature()
  local curDurability, maxDurability
  if itemFeature and itemFeature.GetDurabilityCurValue then
    curDurability, maxDurability = itemFeature:GetDurabilityValue()
    self._wtKeyDurability:SetText(string.format("%s/%s", curDurability, maxDurability))
  else
    self._wtKeyDurability:Collapsed()
  end
end

-- Original source @KeyChainManagerItem.lua, lines 132-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerItem][string:_OnItemMoved]
KeyChainManagerItem.OnItemMoved = function(self, itemMoveInfo)
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  local moveItem = itemMoveInfo.item
  if moveItem == self._keyItem then
    self:WidgetIsChecked(self._keyItem)
  end
end

return KeyChainManagerItem
