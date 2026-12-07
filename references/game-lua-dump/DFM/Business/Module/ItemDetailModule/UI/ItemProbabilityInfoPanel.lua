-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel
-- Debug sources: @ItemProbabilityInfoPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemProbabilityInfoPanel = {}

-- Original source @ItemProbabilityInfoPanel.lua, lines 11-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:Ctor]
ItemProbabilityInfoPanel.Ctor = function(self)
  self._wtDescText = self:Wnd("TextBlock_166", UITextBlock)
  self._wtDescText:SetVisibility(ESlateVisibility.Collapsed)
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", UIWidgetBase)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClick, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  self._wtScrollGridBox = UIUtil.WndScrollGridBox(self, "ScrollGridBox_364", self._OnGetItemCount, self._OnProcessItemWidget)
  self.allRewardItems = {}
  self.totalWidget = 0
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 22-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:OnOpen]
ItemProbabilityInfoPanel.OnOpen = function(self)
  Server.StoreServer:GetStoreBoxItem(self._itemInfo.id)
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 26-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:_SetGiftDetail]
ItemProbabilityInfoPanel.SetGiftDetail = function(self, data)
  if data == nil then
    logerror(" ItemDetailContent _SetGiftDetail : GetGiftInfoByItemId is nil, item id :", self._itemInfo.id)
    return
  end
  if data.group_list then
    self.allRewardItems = {}
    local hasNormalGift = data.type == 1
    local hasDefaultOrder = true
    if hasNormalGift then
      local groupTotalWeight = 0
      local groupItemTotalWeight = {}
      for id, giftGroupInfo in ipairs(data.group_list) do
        if 0 >= giftGroupInfo.prob then
          logerror(" ItemDetailContent _SetGiftDetail : group Weight not configured, item id :", self._itemInfo.id)
          return
        end
        groupTotalWeight = groupTotalWeight + giftGroupInfo.prob
        groupItemTotalWeight[id] = 0
        for _, giftInfo in ipairs(giftGroupInfo.prop_list) do
          if 0 >= giftGroupInfo.prob then
            logerror(" ItemDetailContent _SetGiftDetail : item Weight not configured, item id :", self._itemInfo.id)
            return
          end
          groupItemTotalWeight[id] = groupItemTotalWeight[id] + giftInfo.prob
          if giftInfo.pos ~= 0 then
            hasDefaultOrder = false
          end
        end
      end
      for id, giftGroupInfo in ipairs(data.group_list) do
        local groupWeight = giftGroupInfo.prob / groupTotalWeight
        for _, giftInfo in ipairs(giftGroupInfo.prop_list) do
          local itemWeight = groupWeight * giftInfo.prob / groupItemTotalWeight[id]
          table.insert(self.allRewardItems, {
            itemId = giftInfo.prop_id,
            weight = itemWeight,
            pos = giftInfo.pos
          })
        end
      end
    else
      for _, giftGroupInfo in ipairs(data.group_list) do
        if 0 >= giftGroupInfo.indep_prob then
          logerror(" ItemDetailContent _SetGiftDetail : group probability not configured, item id :", self._itemInfo.id)
          return
        end
        local groupProbability = giftGroupInfo.indep_prob / 100
        for _, giftInfo in ipairs(giftGroupInfo.prop_list) do
          if 0 >= giftInfo.indep_prob then
            logerror(" ItemDetailContent _SetGiftDetail : item probability not configured, item id :", self._itemInfo.id)
            return
          end
          if giftInfo.pos ~= 0 then
            hasDefaultOrder = false
          end
          local itemWeight = math.min(groupProbability * giftInfo.indep_prob, 100)
          if itemWeight < 100 then
            table.insert(self.allRewardItems, {
              itemId = giftInfo.prop_id,
              weight = itemWeight,
              pos = giftInfo.pos
            })
          end
        end
      end
    end
    if not hasDefaultOrder then
      local rewardFeature = self._itemInfo:GetFeature(EFeatureType.Reward)
      if rewardFeature and rewardFeature:IsBlindBox() then
        table.sort(self.allRewardItems, function(item1, item2)
          return item1.pos < item2.pos
        end)
      end
    end
    self._wtScrollGridBox:RefreshAllItems()
  end
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 105-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:OnInitExtraData]
ItemProbabilityInfoPanel.OnInitExtraData = function(self, itemInfo)
  self._itemInfo = itemInfo
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 109-112.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:OnShow]
ItemProbabilityInfoPanel.OnShow = function(self)
  self._wtScrollGridBox:RefreshAllItems()
  self:AddLuaEvent(Server.StoreServer.Events.evtStoreBoxItem, self._SetGiftDetail, self)
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 114-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:OnHide]
ItemProbabilityInfoPanel.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 118-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:_OnGetItemCount]
ItemProbabilityInfoPanel.OnGetItemCount = function(self)
  local count = #self.allRewardItems or 0
  return count
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 123-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:_OnProcessItemWidget]
ItemProbabilityInfoPanel.OnProcessItemWidget = function(self, position, itemWidget)
  logerror("OnProcessItemWidget", position, itemWidget)
  local info = self.allRewardItems[position + 1]
  if info then
    itemWidget:SetInfo(info)
  end
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:_OnCloseBtnClick]
ItemProbabilityInfoPanel.OnCloseBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @ItemProbabilityInfoPanel.lua, lines 135-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemProbabilityInfoPanel][string:OnNavBack]
ItemProbabilityInfoPanel.OnNavBack = function(self)
  Facade.UIManager:CloseUI(self)
  return true
end

return ItemProbabilityInfoPanel
