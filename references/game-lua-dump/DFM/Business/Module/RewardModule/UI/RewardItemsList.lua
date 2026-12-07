-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RewardModule.UI.RewardItemsList
-- Debug sources: @RewardItemsList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RewardItemsList = {}

-- Original source @RewardItemsList.lua, lines 10-12.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:Ctor]
RewardItemsList.Ctor = function(self)
  self._wtContainer = self:Wnd("wtBox", UIWidgetBase)
end

-- Original source @RewardItemsList.lua, lines 14-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:OnInitExtraData]
RewardItemsList.OnInitExtraData = function(self, items, showItemInterval, fCreateItemCallback, fFinishedCallback)
  self._items = items or {}
  self._showItemInterval = showItemInterval or 0
  self._fCreateItemCallback = fCreateItemCallback
  self._fFinishedCallback = fFinishedCallback
end

-- Original source @RewardItemsList.lua, lines 21-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:OnOpen]
RewardItemsList.OnOpen = function(self)
  self._doOnce = true
  Facade.UIManager:RemoveSubUIByParent(self, self._wtContainer)
  local firearmCount = 0
  for index, item in ipairs(self._items) do
    if item.itemMainType == EItemType.Receiver or item.itemMainType == EItemType.Weapon or item.itemMainType == EItemType.WeaponSkin then
      firearmCount = firearmCount + 1
    end
  end
  self:SetSize(DFHD_LUA == 1 and 332 or 256, 0, #self._items)
  self._itemMinSize = DFHD_LUA == 1 and {x = 332, y = 332} or {x = 256, y = 256}
  self._itemMaxSize = DFHD_LUA == 1 and {x = 332, y = 332} or {x = 256, y = 256}
  self:_CreateItemWidgets()
end

-- Original source @RewardItemsList.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:OnClose]
RewardItemsList.OnClose = function(self)
  logerror("[v_dzhanshen] RewardItemsList:OnClose CancelAnim")
  self._bShouldCancel = true
  self._items = nil
  self:CancelAnim()
  Facade.UIManager:ClearSubUIByParent(self, self._wtContainer)
end

-- Original source @RewardItemsList.lua, lines 48-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:_CreateItemWidgets]
RewardItemsList.CreateItemWidgets = function(self)
  if self._bShouldCancel == true or hasdestroy(self._wtContainer) then
    return
  end
  local itemUICreatedNum = self._wtContainer:GetChildrenCount()
  if itemUICreatedNum < table.nums(self._items) then
    local index, item = next(self._items, 0 < itemUICreatedNum and itemUICreatedNum or nil)
    if index ~= nil then
      if 0 < self._showItemInterval then
        self._delayTimerHandle = Timer.DelayCall(self._showItemInterval, self._CreateItemWidget, self, item)
      else
        self:_CreateItemWidget(item)
      end
    end
  elseif self._fFinishedCallback ~= nil then
    self._fFinishedCallback()
  end
end

-- Original source @RewardItemsList.lua, lines 70-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:_CreateItemWidget]
RewardItemsList.CreateItemWidget = function(self, item)
  if self._bShouldCancel == true or hasdestroy(self._wtContainer) then
    return
  end
  local weakItemUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.RewardItemBox, self._wtContainer)
  local itemWidget = getfromweak(weakItemUIIns)
  if not hasdestroy(itemWidget) then
    if item.itemMainType == EItemType.Receiver or item.itemMainType == EItemType.Weapon or item.itemMainType == EItemType.WeaponSkin then
      itemWidget._wtCommonItemTemplate:SetRootSize(self._itemMinSize.x, self._itemMinSize.y)
    else
      itemWidget._wtCommonItemTemplate:SetRootSize(self._itemMaxSize.x, self._itemMaxSize.y)
    end
    if item.itemMainType == EItemType.WeaponSkin then
    end
    itemWidget._wtCommonItemTemplate:SetItemDetailFromUIID(LogAnalysisTool.EItemDetailFromUIType.TaskReward)
    itemWidget._wtCommonItemTemplate:SetItemDetailSwallowTouchesState(true)
    itemWidget:SetInfo(item)
    itemWidget:SelfHitTestInvisible()
    itemWidget:PlayAnim()
  end
  if self._fCreateItemCallback then
    self._fCreateItemCallback()
  end
  self:_CreateItemWidgets()
end

-- Original source @RewardItemsList.lua, lines 99-105.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:StopAnim]
RewardItemsList.StopAnim = function(self)
  self._showItemInterval = 0
  if isvalid(self._delayTimerHandle) then
    Timer.CancelDelay(self._delayTimerHandle)
  end
  self:_CreateItemWidgets()
end

-- Original source @RewardItemsList.lua, lines 107-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:CancelAnim]
RewardItemsList.CancelAnim = function(self)
  self._bShouldCancel = true
  self._showItemInterval = 0
  if isvalid(self._delayTimerHandle) then
    Timer.CancelDelay(self._delayTimerHandle)
  end
end

-- Original source @RewardItemsList.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:GetShowItemInterval]
RewardItemsList.GetShowItemInterval = function(self)
  return self._showItemInterval or 0
end

-- Original source @RewardItemsList.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RewardModule.UI.RewardItemsList][string:_OnWeaponSkinItemClick]
RewardItemsList.OnWeaponSkinItemClick = function(self, item)
  Facade.UIManager:AsyncShowUI(UIName2ID.WeaponSkinGainPop, nil, nil, item, true)
end

return RewardItemsList
