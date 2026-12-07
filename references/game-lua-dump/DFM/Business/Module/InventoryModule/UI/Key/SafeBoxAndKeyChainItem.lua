-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem
-- Debug sources: @SafeBoxAndKeyChainItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeBoxAndKeyChainItem = {}

-- Original source @SafeBoxAndKeyChainItem.lua, lines 30-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:Ctor]
SafeBoxAndKeyChainItem.Ctor = function(self)
  self.wtItemBtn = self:Wnd("wtItemBtn", DFCommonButtonOnly)
  self.wtItemBtn:Event("OnClicked", self._OnItemBtnClicked, self)
  self._wtItemTitle = self:Wnd("wtItemTitle", UITextBlock)
  self._wtItemCapacity = self:Wnd("wtItemCapacity", UITextBlock)
  self._wtItemState = self:Wnd("wtItemState", UITextBlock)
  self._wtItemPrice = self:Wnd("wtItemPrice", UITextBlock)
  self._wtMainIcon = self:Wnd("DFImage_Bg", UIImage)
  self._wtGreyMask = self:Wnd("wtGreyMask", UIWidgetBase)
  self._wtUsingState = self:Wnd("wtUsingComp", UIWidgetBase)
  self._wtSelectedComp = self:Wnd("wtSelectedComp", UIWidgetBase)
  self._wtItemId = self:Wnd("wtItemID", UITextBlock)
  self._wtItemPrice:Collapsed()
  self._wtSelectedComp:Collapsed()
  self._wtUsingState:Collapsed()
  self._itemType = nil
  self._bUsing = false
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 57-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:OnInitExtraData]
SafeBoxAndKeyChainItem.OnInitExtraData = function(self, item)
  self.item = item
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:OnOpen]
SafeBoxAndKeyChainItem.OnOpen = function(self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtHideSAKSelected, self._SetSelectedState, self)
  self:CreateRefreshTimer()
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 66-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:OnShow]
SafeBoxAndKeyChainItem.OnShow = function(self)
  self:_SetUsingState()
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 70-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:OnHide]
SafeBoxAndKeyChainItem.OnHide = function(self)
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 80-91.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:SetItem]
SafeBoxAndKeyChainItem.SetItem = function(self, itemStruct, equippedMantissa)
  if not itemStruct then
    self:_SetGreyMask()
    self._wtItemTitle:SetText("INFO_NOT_FOUND")
    return
  end
  self.item = itemStruct
  self.isExpired = itemStruct.id % 10 == equippedMantissa
  self:_SetUsingState()
  self:_InitWidget()
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:InitItemType]
SafeBoxAndKeyChainItem.InitItemType = function(self, itemType)
  self._itemType = itemType
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 103-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:_SetSelectedState]
SafeBoxAndKeyChainItem.SetSelectedState = function(self, bSelected)
  if bSelected then
    self._wtSelectedComp:SelfHitTestInvisible()
  else
    self._wtSelectedComp:Collapsed()
  end
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 111-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:_SetUsingCompState]
SafeBoxAndKeyChainItem.SetUsingCompState = function(self, bUsing)
  if bUsing then
    self._wtUsingState:SelfHitTestInvisible()
    self._bUsing = true
  else
    self._wtUsingState:Collapsed()
    self._bUsing = false
  end
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:_SetGreyMask]
SafeBoxAndKeyChainItem.SetGreyMask = function(self, bCanUse)
  self:SetCppValue("Type", bCanUse and 0 or 1)
  self:SetType()
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 126-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:_SetUsingState]
SafeBoxAndKeyChainItem.SetUsingState = function(self)
  if not self.item then
    return
  end
  local curItems = Server.InventoryServer:GetItemsById(self.item.id)
  local curItem = curItems[1]
  if curItem and curItem.InSlot and curItem.InSlot.SlotType == self._itemType then
    self:_SetUsingCompState(true)
    self:_SetSelectedState(true)
    self:_OnItemBtnClicked()
  end
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 139-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:_InitWidget]
SafeBoxAndKeyChainItem.InitWidget = function(self)
  if self.item then
    local itemFeature = self.item:GetFeature(EFeatureType.Equipment)
    local itemTitle = itemFeature and itemFeature._permissionName or "INFO_NOT_FOUND"
    self._wtItemTitle:SetText(itemTitle)
    if itemFeature:IsSafeBox() then
      self._wtItemCapacity:SetText(string.format(Module.Inventory.Config.Loc.SafeBoxCapacity, itemFeature._horizontalLength * itemFeature._vertialLength, itemFeature._horizontalLength, itemFeature._vertialLength))
    elseif itemFeature:IsKeyChain() then
      self._wtItemCapacity:SetText(string.format(Module.Inventory.Config.Loc.KeyChainCapacityText, itemFeature._totalLength))
    end
    if not itemFeature._expireTimes or itemFeature:GetExpiredStatus() then
      if self.isExpired then
        self._wtItemState:SetText(Module.Inventory.Config.Loc.ExpiredText)
      else
        self._wtItemState:SetText(Module.Inventory.Config.Loc.InactivatedText)
      end
      self:_SetGreyMask(false)
    else
      if itemFeature._expireTimes < 0 then
        self._wtItemState:SetText(Module.Inventory.Config.Loc.PermanentText)
      else
        local endTime = InventoryLogic.GetRemainTime(itemFeature._expireTimes)
        self._wtItemState:SetText(endTime)
      end
      self:_SetGreyMask(true)
    end
    if itemFeature._type == 1 then
      self._wtMainIcon:AsyncSetImagePath(SafeBoxAndKeyChainItem.SafeBoxItemIcon[itemFeature._slot], false)
    else
      self._wtMainIcon:AsyncSetImagePath(SafeBoxAndKeyChainItem.KeyChainItemIcon[itemFeature._slot], false)
    end
    if not VersionUtil.IsShipping() then
      self._wtItemId:Visible()
      self._wtItemId:SetText(string.format("%s", self.item.id))
    else
      self._wtItemId:Collapsed()
    end
  end
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 186-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:CreateRefreshTimer]
SafeBoxAndKeyChainItem.CreateRefreshTimer = function(self)
  self._timer = Timer:NewIns(1, 0)
  self._timer:AddListener(self._UpdateStatus, self)
  self._timer:Start()
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 195-200.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:_OnItemBtnClicked]
SafeBoxAndKeyChainItem.OnItemBtnClicked = function(self)
  logerror("[SafeBoxAndKeyChainItem:_OnItemBtnClicked] --- itemid:" .. self.item.id)
  Module.Inventory.Config.Events.evtHideSAKSelected:Invoke(false)
  Module.Inventory.Config.Events.evtChangeSeletItem:Invoke(self.item, self._bUsing)
  self:_SetSelectedState(true)
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 202-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:_UpdateStatus]
SafeBoxAndKeyChainItem.UpdateStatus = function(self)
  local itemFeature = self.item:GetFeature(EFeatureType.Equipment)
  if not itemFeature:GetExpiredStatus() and itemFeature._expireTimes and itemFeature._expireTimes > 0 then
    self:_InitWidget()
  else
    self:_InitWidget()
    self:ReleaseTimer()
  end
end

-- Original source @SafeBoxAndKeyChainItem.lua, lines 213-218.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainItem][string:ReleaseTimer]
SafeBoxAndKeyChainItem.ReleaseTimer = function(self)
  if self._timer then
    self._timer:Release()
    self._timer = nil
  end
end

return SafeBoxAndKeyChainItem
