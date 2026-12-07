-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow
-- Debug sources: @SafeBoxAndKeyChainPopWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SafeBoxAndKeyChainPopWindow = {}

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_OnUseButtonClick].<upvalue:log>
SafeBoxAndKeyChainPopWindow.OnUseButtonClick = function(...)
  loginfo("[SafeBoxAndKeyChainPopWindow]", ...)
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 27-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:Ctor]
SafeBoxAndKeyChainPopWindow.Ctor = function(self)
  self._groupItems = {}
  self._allItemWidgets = {}
  self._type = nil
  self._wtMainWindow = self:Wnd("wtMainWindow", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtMainWindow:BindCloseCallBack(fCallbackIns)
  if IsHD() then
    self._wtMainWindow:OverrideGamepadSetting(nil, "Common_ButtonTop", nil)
  end
  local dfCommonButtons = self._wtMainWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.Inventory.Config.Loc.ItemUsedText,
      fClickCallback = self._OnUseButtonClick,
      caller = self
    }
  })
  self._wtCenterBtn = dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm]
  self._wtCenterBtn:SetBtnEnable(false)
  self._wtItemWidgetScroll = self:Wnd("wtItemWidgetScroll", UIScrollBox)
  self._subUIInst2ID = {}
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 56-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:OnInitExtraData]
SafeBoxAndKeyChainPopWindow.OnInitExtraData = function(self, type, item)
  self._type = type
  self._alreadySelectedItem = item
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 61-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:OnOpen]
SafeBoxAndKeyChainPopWindow.OnOpen = function(self)
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 65-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:OnShowBegin]
SafeBoxAndKeyChainPopWindow.OnShowBegin = function(self)
  if self._type == ESlotType.KeyChain then
    self._wtMainWindow:SetTitle(Module.Inventory.Config.Loc.KeyChainPermissions)
  elseif self._type == ESlotType.SafeBox then
    self._wtMainWindow:SetTitle(Module.Inventory.Config.Loc.SafeBoxPermissions)
  end
  self:SwitchButtonStyle(self._alreadySelectedItem)
  self:ItemWidgetClicked(self._alreadySelectedItem, true)
  self:_GetSafeBoxAndKeyChainInfo()
  if IsHD() then
    self:_RegisterNavGroup()
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 83-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:OnShow]
SafeBoxAndKeyChainPopWindow.OnShow = function(self)
  self:AddLuaEvent(Module.Inventory.Config.Events.evtChangeSeletItem, self.ItemWidgetClicked, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtRenewalSuccess, self.RefreshWidget, self)
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 88-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:OnHide]
SafeBoxAndKeyChainPopWindow.OnHide = function(self)
  self:RemoveAllLuaEvent()
  Facade.UIManager:RemoveSubUIByParent(self, self._wtItemWidgetScroll)
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 94-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:OnClose]
SafeBoxAndKeyChainPopWindow.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtItemWidgetScroll)
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 99-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:OnHideBegin]
SafeBoxAndKeyChainPopWindow.OnHideBegin = function(self)
  if IsHD() then
    self:_RemoveNavGroup()
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 113-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_SetWindowPanel]
SafeBoxAndKeyChainPopWindow.SetWindowPanel = function(self)
  self._allItemWidgets = self:MultiWnd("WBP_WarehouseSafetyBoxItem", SafeBoxAndKeyChainItem)
  for _, widget in ipairs(self._allItemWidgets) do
    widget:InitItemType(self._type)
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 120-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_GetSafeBoxAndKeyChainInfo]
SafeBoxAndKeyChainPopWindow.GetSafeBoxAndKeyChainInfo = function(self)
  if self._type == ESlotType.KeyChain then
    local ownGroup = Server.InventoryServer:GetKeyChainItems()
    local allItemsGroup = ItemHelperTool.FindPermissonArray(2)
    self._groupItems = self:_AddNoPermissionInfo(ownGroup, allItemsGroup)
  elseif self._type == ESlotType.SafeBox then
    local ownGroup = Server.InventoryServer:GetSafeBoxItems()
    local allItemsGroup = ItemHelperTool.FindPermissonArray(1)
    self._groupItems = self:_AddNoPermissionInfo(ownGroup, allItemsGroup)
  end
  self:_AddWidgetIntoPanel()
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 135-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_SetItemWidgetsInfo]
SafeBoxAndKeyChainPopWindow.SetItemWidgetsInfo = function(self)
  local equippedMantissa = self._alreadySelectedItem.id % 10
  for key, itemWidget in ipairs(self._allItemWidgets) do
    itemWidget:SetItem(self._groupItems[key] and self._groupItems[key] or nil, equippedMantissa)
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 142-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_AddWidgetIntoPanel]
SafeBoxAndKeyChainPopWindow.AddWidgetIntoPanel = function(self)
  local equippedMantissa = self._alreadySelectedItem.id % 10
  if self._wtItemWidgetScroll and self._wtItemWidgetScroll.ClearChildren then
    self._wtItemWidgetScroll:ClearChildren()
  end
  for key, item in ipairs(self._groupItems) do
    local widgetWeakIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.SafeBoxAndKeyChainItem, self._wtItemWidgetScroll)
    local uiIns = getfromweak(widgetWeakIns)
    if uiIns then
      uiIns:InitItemType(self._type)
      uiIns:SetItem(self._groupItems[key] and self._groupItems[key] or nil, equippedMantissa)
    end
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 159-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_RemoveAllSubUI]
SafeBoxAndKeyChainPopWindow.RemoveAllSubUI = function(self)
  for _, instanceID in ipairs(self._subUIInst2ID) do
    Facade.UIManager:RemoveSubUI(self, UIName2ID.SafeBoxAndKeyChainItem, instanceID)
  end
  self._subUIInst2ID = {}
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 167-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_OnUseButtonClick]
SafeBoxAndKeyChainPopWindow.OnUseButtonClick__L167_171 = function(self)
  log("_OnUseButtonClick")
  ItemOperaTool.DoPlacePermissionItem(self._alreadySelectedItem, self._type)
  self:_OnCloseBtnClick()
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 174-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_OnRenewalBtnClick]
SafeBoxAndKeyChainPopWindow.OnRenewalBtnClick = function(self)
  log("_OnUseButtonClick")
  local equipmentFeature = self._alreadySelectedItem:GetFeature(EFeatureType.Equipment)
  local isSafeBox = equipmentFeature and equipmentFeature:IsSafeBox()
  local isKeyChain = equipmentFeature and equipmentFeature:IsKeyChain()
  local itemIdLast = tonumber(self._alreadySelectedItem.id) % 10
  if isKeyChain then
    if itemIdLast == 2 then
      if IsHD() then
        Module.Quest:Jump()
      else
        Module.Shop:OpenChooseDepartmentView(EDepartmentType.Quest)
      end
    elseif itemIdLast == 3 or itemIdLast == 4 then
      Module.Shop:ShowChooseMerchantPanel()
    elseif itemIdLast == 5 then
    end
  elseif isSafeBox then
    if itemIdLast == 4 then
      if IsHD() then
        Module.Quest:Jump()
      else
        Module.Shop:OpenChooseDepartmentView(EDepartmentType.Quest)
      end
    elseif Module.ModuleUnlock:IsModuleUnlock(SwitchModuleID.ModuleBattlePass) then
      Module.BattlePass:ShowBattleProcess(UIName2ID.BattlePassMain)
    else
      Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.BPLockTxt)
    end
  end
  if itemIdLast ~= 5 then
    self:_OnCloseBtnClick()
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 224-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_OnUseActivateCardFunc]
SafeBoxAndKeyChainPopWindow.OnUseActivateCardFunc = function(self)
  local function afterUseActivateCardFunc()
    self:RefreshWidget()
    
    if IsHD() and self._NavGroup then
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  end

  if self.activateCard then
    Server.CollectionServer:DoUseMultiItems({
      self.activateCard
    }, {1}, {}, {}, afterUseActivateCardFunc)
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 251-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_OnCloseBtnClick]
SafeBoxAndKeyChainPopWindow.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 255-291.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_AddNoPermissionInfo]
SafeBoxAndKeyChainPopWindow.AddNoPermissionInfo = function(self, ownGroup, allItemsGroup)
  table.sort(ownGroup, function(a, b)
    return a.id > b.id
  end)
  local actTable = {}
  for key, itemInfo in ipairs(ownGroup) do
    if allItemsGroup[tostring(itemInfo.id)] then
      allItemsGroup[tostring(itemInfo.id)] = nil
    end
    local subStr = itemInfo.id % 10
    if not actTable[subStr] then
      local equipFeature = itemInfo:GetFeature(EFeatureType.Equipment)
      if equipFeature and equipFeature:PermissionCanUse() then
        actTable[subStr] = itemInfo
      end
    end
  end
  for key, itemInfo in pairs(allItemsGroup) do
    local type = tonumber(itemInfo.VirtualItemID) % 10
    if itemInfo and not actTable[type] then
      local newItem = ItemBase:New(tonumber(itemInfo.VirtualItemID))
      actTable[type] = newItem
    end
  end

  local function fsortfunc(a, b)
    local id_a = a.id % 10
    local id_b = b.id % 10
    return id_a < id_b
  end

  table.sort(actTable, fsortfunc)
  return actTable
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 299-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:SwitchButtonStyle]
SafeBoxAndKeyChainPopWindow.SwitchButtonStyle = function(self, item)
  local itemFeature = item and item:GetFeature(EFeatureType.Equipment)
  local canRenewal = itemFeature and itemFeature:CanRenewal()
  local cardsTable = ItemConfigTool.FindPermissionActivateCard(item.id)
  for _, cardID in ipairs(cardsTable) do
    self.activateCard = Server.CollectionServer:GetCollectionItemById(cardID)
    if self.activateCard then
      break
    end
  end
  if self.activateCard and not itemFeature:PermissionCanUse() then
    local dfCommonButtons = self._wtMainWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterCancelConfirm, {
      {
        btnText = Module.Inventory.Config.Loc.GotoGetText,
        fClickCallback = self._OnRenewalBtnClick,
        caller = self
      },
      {
        btnText = Module.Inventory.Config.Loc.UseActivateCardTxt,
        fClickCallback = self._OnUseActivateCardFunc,
        caller = self
      }
    })
    self._wtCenterBtn:Visible()
    self._wtCenterBtn = dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm]
    self._wtRenewalBtn = dfCommonButtons[CommonPopWindows.EHandleBtnType.Cancel]
  else
    local centerClickCallBack = itemFeature:PermissionCanUse() and self._OnUseButtonClick or self._OnRenewalBtnClick
    local dfCommonButtons = self._wtMainWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
      {
        btnText = Module.Inventory.Config.Loc.ItemUsedText,
        fClickCallback = centerClickCallBack,
        caller = self
      }
    })
    self._wtCenterBtn = dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm]
    if itemFeature and itemFeature:IsKeyChain() and tonumber(item.id) % 10 == 5 then
      self._wtCenterBtn:Collapsed()
    else
      self._wtCenterBtn:Visible()
    end
  end
  self._wtCenterBtn:SetBtnEnable(false)
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 346-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:RefreshWidget]
SafeBoxAndKeyChainPopWindow.RefreshWidget = function(self)
  self:_GetSafeBoxAndKeyChainInfo()
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 350-381.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:ItemWidgetClicked]
SafeBoxAndKeyChainPopWindow.ItemWidgetClicked = function(self, item, bUsing)
  if self._alreadySelectedItem == item then
    return
  end
  self._alreadySelectedItem = item
  self:SwitchButtonStyle(item)
  local itemFeature = item:GetFeature(EFeatureType.Equipment)
  self._wtCenterBtn:RemoveEvent("OnClicked")
  if itemFeature:PermissionCanUse() then
    self._wtCenterBtn:SetBtnEnable(not bUsing)
    self._wtCenterBtn:SetMainTitle(bUsing and InventoryConfig.Loc.ItemUsedText or InventoryConfig.Loc.UseContainerText)
    self._wtCenterBtn:Event("OnClicked", self._OnUseButtonClick, self)
  elseif not self.activateCard and not itemFeature:PermissionCanUse() then
    self._wtCenterBtn:SetBtnEnable(true)
    self._wtCenterBtn:SetMainTitle(InventoryConfig.Loc.GotoGetText)
    self._wtCenterBtn:Event("OnClicked", self._OnRenewalBtnClick, self)
  else
    self._wtCenterBtn:SetBtnEnable(true)
    self._wtRenewalBtn:SetBtnEnable(true)
    self._wtCenterBtn:SetMainTitle(InventoryConfig.Loc.UseActivateCardTxt)
    self._wtCenterBtn:Event("OnClicked", self._OnUseActivateCardFunc, self)
    if self._wtRenewalBtn then
      self._wtRenewalBtn:RemoveEvent("OnClicked")
      self._wtRenewalBtn:Event("OnClicked", self._OnRenewalBtnClick, self)
    end
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 383-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:OnNavBack]
SafeBoxAndKeyChainPopWindow.OnNavBack = function(self)
  self:_OnCloseBtnClick()
  return true
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 389-409.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_RegisterNavGroup]
SafeBoxAndKeyChainPopWindow.RegisterNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._wtItemWidgetScroll and not self._NavGroup then
    self._NavGroup = WidgetUtil.RegisterNavigationGroup(self._wtItemWidgetScroll, self, "Hittest")
    if self._NavGroup then
      self._NavGroup:AddNavWidgetToArray(self._wtItemWidgetScroll)
      self._NavGroup:SetWidgetFocusedAction(EGPUINavWidgetFocusedAction.Click)
      self._NavGroup:SetScrollRecipient(self._wtItemWidgetScroll)
      if self._wtMainWindow and self._wtMainWindow._wtCanvasPanel then
        WidgetUtil.BuildGroupTree(self._wtMainWindow._wtCanvasPanel)
      end
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._NavGroup)
    end
  end
end

-- Original source @SafeBoxAndKeyChainPopWindow.lua, lines 411-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.SafeBoxAndKeyChainPopWindow][string:_RemoveNavGroup]
SafeBoxAndKeyChainPopWindow.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  if self._NavGroup then
    self._NavGroup = nil
  end
  WidgetUtil.RemoveNavigationGroup(self)
end

return SafeBoxAndKeyChainPopWindow
