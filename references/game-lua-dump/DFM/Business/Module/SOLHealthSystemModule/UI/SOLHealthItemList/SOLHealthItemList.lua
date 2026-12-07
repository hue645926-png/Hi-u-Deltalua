-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList
-- Debug sources: @SOLHealthItemList.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthItemList = {}

-- Original source @SOLHealthItemList.lua, lines 21-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:Ctor]
SOLHealthItemList.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  self._wtEmptyItemState = cppIns.WBP_Common_NoAnything
  self._allUseItemWidgets = {}
  self._wtScrollGridBox = cppIns.wtScrollGridBox
  self._wtScrollGridBox.OnGetItemCount:Bind(CreateCPlusCallBack(self.OnGetItemCount, self))
  self._wtScrollGridBox.OnProcessItemWidget:Bind(CreateCPlusCallBack(self.OnProcessItemWidget, self))
  self._widgetToLuaWidgetMap = {}
  self._widgetDynamicWidgets = {}
  self._healthMainView = nil
end

-- Original source @SOLHealthItemList.lua, lines 37-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:Destroy]
SOLHealthItemList.Destroy = function(self)
  if self._onRepUseItemInfoHandle then
    UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnRepUseItemInfo:Remove(self._onRepUseItemInfoHandle)
    self._onRepUseItemInfoHandle = nil
  end
  self:RemoveAllLuaEvent()
end

-- Original source @SOLHealthItemList.lua, lines 45-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:Show]
SOLHealthItemList.Show = function(self)
  self._cppIns:SetVisibility(ESlateVisibility.Visible)
  self:RemoveAllLuaEvent()
  self:AddLuaEvent(Server.LootingServer.Events.evtLootingItemMove, self._OnInventoryChanged, self)
  self._onRepUseItemInfoHandle = UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnRepUseItemInfo:Add(CreateCPlusCallBack(self._OnRepUseItemInfo, self))
  self:RefreshDataList()
  self._cppIns:PlayAnimation(self._cppIns.Anima_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self._curWantUsePart = Module.SOLHealthSystem.Field.curWantUsePart
end

-- Original source @SOLHealthItemList.lua, lines 55-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:Hide]
SOLHealthItemList.Hide = function(self)
  self._cppIns:SetVisibility(ESlateVisibility.Collapsed)
  if self._onRepUseItemInfoHandle then
    UDFMGameplayGlobalDelegates.Get(GetGameInstance()).OnRepUseItemInfo:Remove(self._onRepUseItemInfoHandle)
    self._onRepUseItemInfoHandle = nil
  end
  self._cppIns:PlayAnimation(self._cppIns.Anima_Out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:RemoveAllLuaEvent()
end

-- Original source @SOLHealthItemList.lua, lines 65-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:InitData]
SOLHealthItemList.InitData = function(self, dataType)
  self.dataType = dataType
end

-- Original source @SOLHealthItemList.lua, lines 70-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:RefreshDataList]
SOLHealthItemList.RefreshDataList = function(self)
  local FilterFun
  if self.dataType == SOLHealthItemList.ERefreshDataType.AllHealthItem then
    function FilterFun(item)
      local healthFeature = item:GetFeature(EFeatureType.Health)
      
      if healthFeature then
        return true
      end
      return false
    end
  elseif self.dataType == SOLHealthItemList.ERefreshDataType.HP then
    function FilterFun(item)
      local healthFeature = item:GetFeature(EFeatureType.Health)
      
      if healthFeature and table.contains(healthFeature.functionTags, EUseItemFunctionType.HP) then
        return true
      end
      return false
    end
  elseif self.dataType == SOLHealthItemList.ERefreshDataType.Armor then
    function FilterFun(item)
      local healthFeature = item:GetFeature(EFeatureType.Health)
      
      if healthFeature and (table.contains(healthFeature.functionTags, EUseItemFunctionType.BodyArmor) or table.contains(healthFeature.functionTags, EUseItemFunctionType.HelmetArmor)) then
        return true
      end
      return false
    end
  elseif self.dataType == SOLHealthItemList.ERefreshDataType.Buff then
    function FilterFun(item)
      local healthFeature = item:GetFeature(EFeatureType.Health)
      
      if healthFeature and table.contains(healthFeature.functionTags, EUseItemFunctionType.BUFF) then
        return true
      end
      return false
    end
  elseif self.dataType == SOLHealthItemList.ERefreshDataType.Health then
    function FilterFun(item)
      local healthFeature = item:GetFeature(EFeatureType.Health)
      
      if healthFeature and table.contains(healthFeature.functionTags, EUseItemFunctionType.PartHealth) then
        return true
      end
      return false
    end
  end
  local allHealthItems = Server.InventoryServer:GetItemsByCondition(FilterFun)
  self.allHealthItems = allHealthItems
  if #self.allHealthItems == 0 then
    self._wtEmptyItemState:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtEmptyItemState:SetVisibility(ESlateVisibility.Collapsed)
  end
  self._wtScrollGridBox:RefreshAllItems()
end

-- Original source @SOLHealthItemList.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:OnGetItemCount]
SOLHealthItemList.OnGetItemCount = function(self)
  return #self.allHealthItems
end

-- Original source @SOLHealthItemList.lua, lines 139-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:OnProcessItemWidget]
SOLHealthItemList.OnProcessItemWidget = function(self, dataIndex, useWidet)
  if Module.SOLHealthSystem.Field.useItemMgr == nil then
    return
  end
  local data = self.allHealthItems[dataIndex + 1]
  local preUseItemInfo = Module.SOLHealthSystem.Field.useItemMgr.PreUseItemInfo
  if self._widgetToLuaWidgetMap[useWidet] == nil then
    self._widgetToLuaWidgetMap[useWidet] = SOLHealthUseItemRow:NewIns(useWidet)
    self._widgetToLuaWidgetMap[useWidet]._healthMainView = self._healthMainView
  end
  local bShowImageLine = true
  if dataIndex == #self.allHealthItems - 1 then
    bShowImageLine = false
  end
  if self._widgetDynamicWidgets[useWidet] == nil then
    self._widgetDynamicWidgets[useWidet] = {}
  end
  self._widgetToLuaWidgetMap[useWidet]:UpdateWidget(data, preUseItemInfo, bShowImageLine, self._widgetDynamicWidgets[useWidet])
  self._widgetToLuaWidgetMap[useWidet]:BindDelegate(function()
    self:OnClickUseItem(data, self._widgetToLuaWidgetMap[useWidet])
  end)
end

-- Original source @SOLHealthItemList.lua, lines 162-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:OnClickUseItem]
SOLHealthItemList.OnClickUseItem = function(self, itemBase, useWidet)
  if Module.SOLHealthSystem.Field.useItemMgr == nil then
    return
  end
  local preUseItemInfo = Module.SOLHealthSystem.Field.useItemMgr.PreUseItemInfo
  local character = Module.SOLHealthSystem.Field.character
  if preUseItemInfo.PreUseItemGID == itemBase.gid then
    SOLHealthSystemLogic.CancelItem(character)
  else
    SOLHealthSystemLogic.UseItem(itemBase, self._curWantUsePart)
  end
end

-- Original source @SOLHealthItemList.lua, lines 175-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:_OnInventoryChanged]
SOLHealthItemList.OnInventoryChanged = function(self, itemMoveInfo)
  if not isvalid(self._cppIns) then
    return
  end
  if self._cppIns.IsVisible == nil or not self._cppIns:IsVisible() then
    return
  end
  local item = itemMoveInfo.item
  local reason = itemMoveInfo.Reason
  if reason == PropChangeType.Add or reason == PropChangeType.Del then
    self:RefreshDataList()
    self.buffNeedCheckHealth = true
  else
    self._wtScrollGridBox:RefreshVisibleItems()
  end
end

-- Original source @SOLHealthItemList.lua, lines 197-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthItemList.SOLHealthItemList][string:_OnRepUseItemInfo]
SOLHealthItemList.OnRepUseItemInfo = function(self, preUseItemInfo, character)
  local curCharacter = Module.SOLHealthSystem.Field.character
  if curCharacter ~= character then
    return
  end
  local gid = preUseItemInfo.PreUseItemGID
  if gid ~= 0 or self._lastUsingItemGid ~= 0 then
  else
  end
  self._lastUsingItemGid = gid
end

return SOLHealthItemList
