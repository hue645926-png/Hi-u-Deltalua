-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel
-- Debug sources: @ItemsSubmitPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemsSubmitPanel = {}

-- Original source @ItemsSubmitPanel.lua, lines 19-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:Ctor]
ItemsSubmitPanel.Ctor = function(self)
  self._wtCommonPopWin = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWin:BindCloseCallBack(fCallbackIns)
  self._wtRequiredItemBox = self:Wnd("wRequiredItemScrollBox", UIScrollBox)
  self._wtAvailableItemBox = self:Wnd("wAvailableItemScrollBox", UIScrollBox)
  self._availableItemList = {}
  self._submitDataList = {}
  self._zeroStoredItemStructList = {}
  self._canSubmitItemList = {}
  self._bIsWeaponPop = false
end

-- Original source @ItemsSubmitPanel.lua, lines 38-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:OnInitExtraData]
ItemsSubmitPanel.OnInitExtraData = function(self, canSubmitItemList, submitDataList, zeroStoredItemStructList, fSubmitFunc)
  self._fSubmitFunc = fSubmitFunc
  self:SetDecoration(false)
  self._canSubmitItemList = canSubmitItemList
  self._submitDataList = submitDataList
  self._zeroStoredItemStructList = zeroStoredItemStructList
end

-- Original source @ItemsSubmitPanel.lua, lines 47-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:OnOpen]
ItemsSubmitPanel.OnOpen = function(self)
  self._wtCommonPopWin:SetTitle(Module.Inventory.Config.Loc.SubmitItemTitle)
  self:_AddEventListener()
  LogAnalysisTool.DoSendOpenUILog(LogAnalysisTool.EItemDetailFromUIType.SubmitTaskItem)
end

-- Original source @ItemsSubmitPanel.lua, lines 53-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:OnShowBegin]
ItemsSubmitPanel.OnShowBegin = function(self)
  self:_RefreshItemSubmitPanel(self._canSubmitItemList, self._submitDataList, self._zeroStoredItemStructList)
  if IsHD() and self._bIsWeaponPop == false then
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoDpadLR_NoA, self)
  end
end

-- Original source @ItemsSubmitPanel.lua, lines 66-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:OnHideBegin]
ItemsSubmitPanel.OnHideBegin = function(self)
  if IsHD() then
    if self._wtAvailableNavGroup then
      WidgetUtil.RemoveNavigationGroup(self)
      self._wtAvailableNavGrou = nil
    end
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
  end
  Module.ItemDetail:CloseAllPopUI()
end

-- Original source @ItemsSubmitPanel.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:OnPlayAnimation]
ItemsSubmitPanel.OnPlayAnimation = function(self)
  self._wtCommonPopWin:PlayAnimation(self._wtCommonPopWin.WBP_CommonPopWindowsV2_largein_overall, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @ItemsSubmitPanel.lua, lines 90-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:_AddEventListener]
ItemsSubmitPanel.AddEventListener = function(self)
  self:AddLuaEvent(InventoryConfig.Events.evtItemSubmitPanelNavigationUpdate, self._UpdateNavGroup, self)
  Facade.ProtoManager.Events.evtOnRelayConnected:AddListener(self._OnRelayConnected, self)
end

-- Original source @ItemsSubmitPanel.lua, lines 96-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:_RemoveEventListener]
ItemsSubmitPanel.RemoveEventListener = function(self)
  self:RemoveAllLuaEvent()
  Module.Inventory.Field:ResetSubmitPropNum()
  Facade.ProtoManager.Events.evtOnRelayConnected:RemoveListener(self._OnRelayConnected, self)
end

-- Original source @ItemsSubmitPanel.lua, lines 102-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:_OnCloseBtnClicked]
ItemsSubmitPanel.OnCloseBtnClicked = function(self)
  self:_RemoveEventListener()
  Facade.UIManager:ClearSubUIByParent(self, self._wtRequiredItemBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtAvailableItemBox)
  Module.Inventory:CloseItemSubmitPanel()
end

-- Original source @ItemsSubmitPanel.lua, lines 109-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:_UpdateRequiredItems]
ItemsSubmitPanel.UpdateRequiredItems = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtRequiredItemBox)
  self._id2submitData = {}
  self._sufficientRequiredItemCnt = 0
  for _, data in ipairs(self._submitDataList) do
    self._id2submitData[data.submitObjId] = data
    if data.numSubmited == data.numNeeded then
      self._sufficientRequiredItemCnt = self._sufficientRequiredItemCnt + 1
    end
    local navId
    if data.submitItemStruct then
      if data.submitItemStruct:GetFeature(EFeatureType.Weapon) then
        navId = UIName2ID.WeaponSubmitItem
        self:SetDecoration(true)
      else
        navId = UIName2ID.PropSubmitItem
      end
    else
      navId = UIName2ID.PropSubmitItem
    end
    local weakItemUIIns, instanceId = Facade.UIManager:AddSubUI(self, navId, self._wtRequiredItemBox, nil, data)
  end
end

-- Original source @ItemsSubmitPanel.lua, lines 134-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:_RefreshItemSubmitPanel]
ItemsSubmitPanel.RefreshItemSubmitPanel = function(self, canSubmitItemList, submitDataList, zeroStoredItemStructList)
  if type(submitDataList) == GlobalStr.TABLE then
    self._submitDataList = submitDataList
    self:_UpdateRequiredItems()
  end
  if self._sufficientRequiredItemCnt == #self._submitDataList then
    self._wtAvailableItemBox:Collapsed()
    self:_OnCloseBtnClicked()
    return
  end
  if type(canSubmitItemList) == GlobalStr.TABLE and not table.isempty(canSubmitItemList) then
    self._wtAvailableItemBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self._availableItemList = canSubmitItemList
    self._zeroStoredItemList = zeroStoredItemStructList
    self._sortedItemStructList = {}
    
    local function fIsAllConditionsMet(itemStruct)
      local matchSubmitItemData = self._id2submitData[self._availableItemList[itemStruct].matchSubmitObjId]
      local itemFeature = itemStruct:GetFeature()
      local featureType = itemFeature:GetFeatureType()
      if featureType == EFeatureType.Weapon and itemFeature:IsWeapon() then
        local questInfo = Server.QuestServer:GetQuestInfoById(Module.Quest:GetCurrentSubmitQuestId())
        local requiredCompoList = {}
        for _, submitObjectiveInfo in ipairs(questInfo:GetSubmitObjectives()) do
          if submitObjectiveInfo.id == matchSubmitItemData.submitObjId then
            requiredCompoList = submitObjectiveInfo.listParam
            break
          end
        end
        local _, unequippedCompos = Module.Gunsmith:GetWeaponEquippedPartListAndUnequipPartList(requiredCompoList, itemStruct.id, itemStruct.gid)
        if table.isempty(unequippedCompos) then
          return true
        else
          return false
        end
      elseif matchSubmitItemData.bindType == -1 or matchSubmitItemData.bindType == itemStruct.bindType then
        return true
      else
        return true
      end
    end
    
    local function fCustomSort(sortedList, toBeInsertedOne)
      if #sortedList == 0 then
        sortedList[1] = toBeInsertedOne
        return
      end
      local j = #sortedList
      if not fIsAllConditionsMet(toBeInsertedOne) then
        while 0 < j and not fIsAllConditionsMet(sortedList[j]) and sortedList[j].id < toBeInsertedOne.id do
          sortedList[j + 1] = sortedList[j]
          j = j - 1
        end
      else
        while not (not (0 < j) or fIsAllConditionsMet(sortedList[j])) or 0 < j and fIsAllConditionsMet(sortedList[j]) and sortedList[j].id < toBeInsertedOne.id do
          sortedList[j + 1] = sortedList[j]
          j = j - 1
        end
      end
      sortedList[j + 1] = toBeInsertedOne
    end
    
    for key, data in pairs(canSubmitItemList) do
      fCustomSort(self._sortedItemStructList, data.itemStruct)
    end
    self:UpdateAvailableItems()
  else
    self._wtAvailableItemBox:Collapsed()
  end
end

-- Original source @ItemsSubmitPanel.lua, lines 207-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:ItemSubmitedSuccessUpdate]
ItemsSubmitPanel.ItemSubmitedSuccessUpdate = function(self, itemList, submitDataList, zeroStoredItemStructList)
  self:_RefreshItemSubmitPanel(itemList, submitDataList, zeroStoredItemStructList)
  Module.CommonTips:ShowSimpleTip(Module.Inventory.Config.Loc.SubmitItemSuccess)
end

-- Original source @ItemsSubmitPanel.lua, lines 212-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:UpdateAvailableItems]
ItemsSubmitPanel.UpdateAvailableItems = function(self)
  Facade.UIManager:RemoveSubUIByParent(self, self._wtAvailableItemBox)
  if IsHD() then
    if self._wtAvailableNavGroup then
      WidgetUtil.RemoveNavigationGroup(self)
      self._wtAvailableNavGroup = nil
    end
    self._wtAvailableNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtAvailableItemBox, self, "Grid1D")
    if self._wtAvailableNavGroup then
      self._wtAvailableNavGroup:SetScrollRecipient(self._wtAvailableItemBox)
      self._wtAvailableNavGroup:MarkIsStackControlGroup()
    end
    WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtAvailableNavGroup)
  end
  for _, itemData in ipairs(self._sortedItemStructList) do
    local navId
    if itemData:GetFeature(EFeatureType.Weapon) then
      navId = UIName2ID.WeaponAvailableItem
      self._bIsWeaponPop = true
    else
      navId = UIName2ID.PropAvailableItem
    end
    local weakItemUIIns, instanceId = Facade.UIManager:AddSubUI(self, navId, self._wtAvailableItemBox, nil, itemData, self._id2submitData[self._availableItemList[itemData].matchSubmitObjId], self._fSubmitFunc)
  end
  if #self._zeroStoredItemList == 0 then
    return
  end
  for _, itemData in ipairs(self._zeroStoredItemList) do
    local navId
    if itemData:GetFeature(EFeatureType.Weapon) then
      navId = UIName2ID.WeaponAvailableItem
      self._bIsWeaponPop = true
    else
      navId = UIName2ID.PropAvailableItem
    end
    local weakItemUIIns, instanceId = Facade.UIManager:AddSubUI(self, navId, self._wtAvailableItemBox, nil, itemData)
  end
end

-- Original source @ItemsSubmitPanel.lua, lines 258-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:OnNavBack]
ItemsSubmitPanel.OnNavBack = function(self)
  self:_OnCloseBtnClicked()
  return true
end

-- Original source @ItemsSubmitPanel.lua, lines 263-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:_UpdateNavGroup]
ItemsSubmitPanel.UpdateNavGroup = function(self, widget)
  if self._wtAvailableNavGroup then
    self._wtAvailableNavGroup:AddNavWidgetToArray(widget)
  end
end

-- Original source @ItemsSubmitPanel.lua, lines 269-271.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitPanel][string:_OnRelayConnected]
ItemsSubmitPanel.OnRelayConnected = function(self)
  self:_OnCloseBtnClicked()
end

return ItemsSubmitPanel
