-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain
-- Debug sources: @KeyChainManagerMain.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local KeyChainManagerMain = {}

-- Original source @KeyChainManagerMain.lua, lines 13-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:Ctor]
KeyChainManagerMain.Ctor = function(self)
  self._wtMainWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtMainWindow:BindCloseCallBack(fCallbackIns)
  self._wtKeySubSlotView = self:Wnd("wtKeySubSlotView", InvSlotView)
  self._wtKeySubSlotView:InitServerSlot(ESlotType.KeyChainContainer)
  self._wtKeySubSlotView.bIsInKeyChainManager = true
  self._wtKeyItemWaterScrollView = UIUtil.WndWaterfallScrollBox(self, "wtKeyItemWaterScrollView", self._OnGetCabinetCount, self._OnProcessCabinetWidget)
  self._wtKeyMapMainTabList = self:Wnd("wtDFCommonMainTabList", DFCommonMainTabList)
  self._wtKeySubViewTitle = self:Wnd("wtKeySubViewTitle", UITextBlock)
  self._wtEmptySlot = self:Wnd("EmptySlot", UIWidgetBase)
  self._UsefulKeys = {}
  self._tabWidget = {}
  self._curBindSubIndex = 0
  self._curSelectedTabIndex = 0
end

-- Original source @KeyChainManagerMain.lua, lines 46-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:OnShow]
KeyChainManagerMain.OnShow = function(self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMoved, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
  self._itemUnitLength = ItemConfig.DefaultItemViewSize
  if not IsHD() then
    ItemConfig.DefaultItemViewSize = 128
  end
  self:_RefreshWidget(0)
  Module.CommonWidget:SetAutoSnapEnabled(false)
  if IsHD() then
    self:_RegisterKeyChainManagerNavGroup()
  end
  Module.Inventory.Field:SetIsInKeyChainManagement(true)
end

-- Original source @KeyChainManagerMain.lua, lines 64-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:OnHide]
KeyChainManagerMain.OnHide = function(self)
  Module.Inventory.Field:SetIsInKeyChainManagement(false)
  if IsHD() then
    self:_RemoveNavGroup()
    Module.CommonWidget:SetGamepadSwapItem(false)
  else
    Module.Inventory:UpdateItemUnitSize(self._itemUnitLength)
  end
  Module.CommonWidget:SetAutoSnapEnabled(true)
  self:RemoveAllLuaEvent()
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
  self._tabWidget = {}
end

-- Original source @KeyChainManagerMain.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_OnCloseBtnClick]
KeyChainManagerMain.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @KeyChainManagerMain.lua, lines 92-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:OnNavBack]
KeyChainManagerMain.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

-- Original source @KeyChainManagerMain.lua, lines 97-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_RefreshWidget]
KeyChainManagerMain.RefreshWidget = function(self, idx)
  self:_CreateMainTabList()
  self._curBindSubIndex = self._mainTabDataList and self._mainTabDataList[idx + 1] and self._mainTabDataList[idx + 1].subIndex
  self:_RefreshKeySlotView(idx)
  self:_RefreshUsefulKeyPanel(idx)
end

-- Original source @KeyChainManagerMain.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_RefreshTabList]
KeyChainManagerMain.RefreshTabList = function(self)
end

-- Original source @KeyChainManagerMain.lua, lines 108-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_RefreshKeySlotView]
KeyChainManagerMain.RefreshKeySlotView = function(self, idx)
  local index = idx + 1
  if not self._mainTabDataList[index] then
    return
  end
  local mainTabData = self._mainTabDataList[index]
  local subViewTitle = string.format("%s: %d/%d", mainTabData.mapName, mainTabData.keyNum, mainTabData.maxKeyNum)
  self._wtKeySubViewTitle:SetText(subViewTitle)
  self._bindIndex = keySubViewIndex
  self._wtKeySubSlotView:SetSubSlotId(mainTabData.subIndex, true)
end

-- Original source @KeyChainManagerMain.lua, lines 122-159.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_RefreshUsefulKeyPanel]
KeyChainManagerMain.RefreshUsefulKeyPanel = function(self, idx)
  local subIndex = self._mainTabDataList[idx + 1].subIndex

  local function fIsKey(item)
    local itemFeature = item:GetFeature(EFeatureType.Key)
    if itemFeature then
      return ItemOperaTool.CheckKeyMatchIndex(item, subIndex)
    end
  end

  local slotGroup = ItemOperaTool.CheckRunSolChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  self._UsefulKeys = Server.InventoryServer:GetItemsByCondition(fIsKey, slotGroup)
  table.sort(self._UsefulKeys, function(lhs, rhs)
    if lhs.id ~= rhs.id then
      return lhs.id < rhs.id
    end
    return lhs.gid < rhs.gid
  end)
  if table.isempty(self._UsefulKeys) then
    self._wtEmptySlot:SelfHitTestInvisible()
    self._wtKeyItemWaterScrollView:Collapsed()
    Facade.UIManager:RemoveSubUIByParent(self, self._wtEmptyslot)
    local weakUIIns, instanceID = Facade.UIManager:AddSubUI(self, UIName2ID.CommonEmptyContent, self._wtEmptySlot)
    local emptyBg = getfromweak(weakUIIns)
    if emptyBg then
      emptyBg:Visible()
      emptyBg:BP_SetText(Module.Inventory.Config.Loc.NoKeyCanPutIn)
      emptyBg:BP_SetTypeWithParam(1)
      emptyBg:PlayWidgetAnimAt(emptyBg.WBP_Common_NoAnything_in, emptyBg.WBP_Common_NoAnything_in:GetEndTime())
    end
  else
    self._wtEmptySlot:Collapsed()
    self._wtKeyItemWaterScrollView:Visible()
    self._wtKeyItemWaterScrollView:RefreshAllItems()
  end
end

-- Original source @KeyChainManagerMain.lua, lines 161-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_OnItemMoved]
KeyChainManagerMain.OnItemMoved = function(self, itemMoveInfo)
  local oldLoc = itemMoveInfo.OldLoc
  local newLoc = itemMoveInfo.NewLoc
  if oldLoc and oldLoc.ItemSlot.SlotType == ESlotType.KeyChainContainer and oldLoc.SubIndex == self._curBindSubIndex or newLoc and newLoc.ItemSlot.SlotType == ESlotType.KeyChainContainer and newLoc.SubIndex == self._curBindSubIndex or newLoc and newLoc.ItemSlot.SlotType == ESlotType.KeyChain then
    self:_CreateMainTabList()
    self:_RefreshKeySlotView(self._curSelectedTabIndex)
  end
end

-- Original source @KeyChainManagerMain.lua, lines 180-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_CreateMainTabList]
KeyChainManagerMain.CreateMainTabList = function(self)
  self:_OnGetMainTabData()
  self._wtKeyMapMainTabList:FreshMainTabByDataList(self._mainTabDataList, CreateCallBack(self._OnProcessTypeListWidget, self))
  self._wtKeyMapMainTabList:SetCallback(self._OnCheckedTopTabIndexChanged, self)
end

-- Original source @KeyChainManagerMain.lua, lines 186-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_OnGetMainTabData]
KeyChainManagerMain.OnGetMainTabData = function(self)
  self._mainTabDataList = {}
  local keyChainSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChain)
  local keyChain = keyChainSlot and keyChainSlot:GetEquipItem()
  if not keyChain then
    logerror("keyChainSlot not keyChainItem")
    return
  end
  local keyChainContainer = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
  if keyChainContainer:GetSpacesNum() == 0 then
    logerror("_CheckInitKeyChainSlots fail to create KeyContainerViewItem because keyChainContainer has no space")
    return
  end
  local allSpaces = keyChainContainer:GetAllSpaces()
  local allSpaceIndexs = table.keys(allSpaces)
  local keyChainID = keyChain.id
  table.sort(allSpaceIndexs, function(lhs, rhs)
    local lOrder = ItemConfigTool.GetKeyBoxSpaceOrder(keyChainID, lhs)
    local rOrder = ItemConfigTool.GetKeyBoxSpaceOrder(keyChainID, rhs)
    if lhs ~= rhs and lOrder and rOrder then
      return lOrder < rOrder
    else
      return lhs < rhs
    end
  end)
  for _, index in ipairs(allSpaceIndexs) do
    local rawMapTable = Facade.TableManager:GetTable("MapConfig")
    local mapConfig = rawMapTable and rawMapTable[index]
    if mapConfig then
      local targetContSlot = Server.InventoryServer:GetSlot(ESlotType.KeyChainContainer)
      local allRefKeys = targetContSlot:GetContaineItemsByIndex(index)
      local refSlotSpace = targetContSlot:GetSpaceByIndex(index)
      if refSlotSpace then
        local mapName = mapConfig.DisplayName
        local equippedKeyNum = #allRefKeys
        local maxKeyNum = refSlotSpace.validNum
        table.insert(self._mainTabDataList, {
          keyText = string.format("%s (%s/%s)", mapName, equippedKeyNum, maxKeyNum),
          subIndex = index,
          mapName = mapName,
          keyNum = equippedKeyNum,
          maxKeyNum = maxKeyNum
        })
      else
        logerror("refSlotSpace Data Error, please check it!")
      end
    else
      error(string.format("No map config found for map id: %d", index))
    end
  end
end

-- Original source @KeyChainManagerMain.lua, lines 239-241.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_OnProcessTypeListWidget]
KeyChainManagerMain.OnProcessTypeListWidget = function(self, position, itemWidget)
  self._tabWidget[position] = itemWidget
end

-- Original source @KeyChainManagerMain.lua, lines 243-253.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_OnCheckedTopTabIndexChanged]
KeyChainManagerMain.OnCheckedTopTabIndexChanged = function(self, idx)
  if self._curSelectedTabIndex ~= idx then
    self._curBindSubIndex = self._mainTabDataList[idx + 1].subIndex
    self._curSelectedTabIndex = idx
    self:_RefreshKeySlotView(idx)
    self:_RefreshUsefulKeyPanel(idx)
    self._curSelectTab = self._tabWidget[self._curSelectedTabIndex]
  end
end

-- Original source @KeyChainManagerMain.lua, lines 255-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_OnRelayConnected]
KeyChainManagerMain.OnRelayConnected = function(self)
  self:_OnCloseBtnClick()
end

-- Original source @KeyChainManagerMain.lua, lines 266-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_OnGetCabinetCount]
KeyChainManagerMain.OnGetCabinetCount = function(self)
  return #self._UsefulKeys
end

-- Original source @KeyChainManagerMain.lua, lines 270-275.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_OnProcessCabinetWidget]
KeyChainManagerMain.OnProcessCabinetWidget = function(self, position, itemWidget)
  itemWidget:InitWidget(self._UsefulKeys[position])
  if self._keysPanelNavGroup then
    self._keysPanelNavGroup:AddNavWidgetToArray(itemWidget)
  end
end

-- Original source @KeyChainManagerMain.lua, lines 293-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_RegisterKeyChainManagerNavGroup]
KeyChainManagerMain.RegisterKeyChainManagerNavGroup = function(self)
  self._keySlotViewNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtKeySubSlotView, self, "Hittest")
  if self._keySlotViewNavGroup then
    self._keySlotViewNavGroup:AddNavWidgetToArray(self._wtKeySubSlotView)
    WidgetUtil.BindCustomBoundaryNavRule(self._keySlotViewNavGroup, self._KeySlotViewBoundaryRule, self)
  end
  local equipBoxNavStrategy = self._keySlotViewNavGroup:GetOwnerNavStrategy()
  if equipBoxNavStrategy then
    equipBoxNavStrategy:SetHitPadding(5.0)
  end
  self._keysPanelNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtKeyItemWaterScrollView, self, "Hittest")
  if self._keysPanelNavGroup then
    self._keysPanelNavGroup:SetScrollRecipient(self._wtKeyItemWaterScrollView)
  end
end

-- Original source @KeyChainManagerMain.lua, lines 318-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_RemoveNavGroup]
KeyChainManagerMain.RemoveNavGroup = function(self)
  if not IsHD() then
    return
  end
  WidgetUtil.RemoveNavigationGroup(self)
  self._mapListNavGroup = nil
  self._keySlotViewNavGroup = nil
  self._keysPanelNavGroup = nil
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

-- Original source @KeyChainManagerMain.lua, lines 332-342.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.Key.KeyChainManagerMain][string:_KeySlotViewBoundaryRule]
KeyChainManagerMain.KeySlotViewBoundaryRule = function(self, direction)
  if direction == EUINavigation.Left then
    if not self._curSelectTab then
      self._curSelectTab = self._tabWidget[0]
    end
    return self._curSelectTab
  else
    return nil
  end
end

return KeyChainManagerMain
