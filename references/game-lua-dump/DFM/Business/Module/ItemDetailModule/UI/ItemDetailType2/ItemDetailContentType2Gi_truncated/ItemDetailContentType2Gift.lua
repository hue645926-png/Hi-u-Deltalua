-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Gi<truncated>
-- Debug sources: @ItemDetailContentType2Gift.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentType2Gi_truncated = {}

-- Original source @ItemDetailContentType2Gift.lua, lines 12-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Gi<truncated>][string:Ctor]
ItemDetailContentType2Gi_truncated.Ctor = function(self)
  self._itemInfo = nil
  self._wtGiftRandomRewardTitleBox = self:Wnd("wGiftRandomRewardTitleBox", UIWidgetBase)
  self._wtGiftRandomRewardWrapBox = self:Wnd("wGiftRandomRewardWrapBox", UIScrollBox)
  self._wtMoreGiftPanel = self:Wnd("wMoreGiftPanel", UIWidgetBase)
  self._wtGiftDetailBtn = self:Wnd("WBP_CommonButtonV3S1", DFCommonButtonOnly)
  self._wtGiftDetailBtn:Event("OnClicked", self._OnGiftRandomDetailClick, self)
  self._wtUnableDecipherText = self:Wnd("wUnableDecipherText", UITextBlock)
  self._wDesc = self:Wnd("_wDesc", UITextBlock)
end

-- Original source @ItemDetailContentType2Gift.lua, lines 33-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Gi<truncated>][string:OnHide]
ItemDetailContentType2Gi_truncated.OnHide = function(self)
end

-- Original source @ItemDetailContentType2Gift.lua, lines 36-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Gi<truncated>][string:Reset]
ItemDetailContentType2Gi_truncated.Reset = function(self)
  self._wtGiftRandomRewardTitleBox:Collapsed()
  self._wtMoreGiftPanel:Collapsed()
  self._wtUnableDecipherText:Collapsed()
  self._wDesc:Collapsed()
end

-- Original source @ItemDetailContentType2Gift.lua, lines 44-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Gi<truncated>][string:SetItem]
ItemDetailContentType2Gi_truncated.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  self:Reset()
  local itemFeature = self._itemInfo:GetFeature(EFeatureType.Reward)
  if itemFeature:IsDecipheredBrick() then
    local function SetNewGiftDetail(data, itemId)
      if data == nil then
        logerror(" ItemDetailContent _SetGiftDetail : GetGiftInfoByItemId is nil, item id :", self._itemInfo.id)
        
        return
      end
      local groupProbTotal = 0
      local groupItemsProbTotal = {}
      for id, giftGroupInfo in ipairs(data.group_list) do
        groupProbTotal = groupProbTotal + giftGroupInfo.prob
        declare_if_nil(groupItemsProbTotal, giftGroupInfo.group_id, {prob = 0})
        for _, propInfo in ipairs(giftGroupInfo.prop_list) do
          groupItemsProbTotal[giftGroupInfo.group_id].prob = groupItemsProbTotal[giftGroupInfo.group_id].prob + propInfo.prob
        end
      end
      if data.group_list then
        Facade.UIManager:RemoveSubUIByParent(self, self._wtGiftRandomRewardWrapBox)
        local prizeGroupsMap = {}
        for id, giftGroupInfo in ipairs(data.group_list) do
          for _, giftInfo in ipairs(giftGroupInfo.prop_list) do
            local itembase = ItemBase:NewIns(giftInfo.prop_id)
            itembase.prob = giftInfo.prob / groupItemsProbTotal[giftGroupInfo.group_id].prob * (giftGroupInfo.prob / groupProbTotal) * 100
            local weakUIIns = self:_CreateCommonItemViewByItem(itembase)
            if weakUIIns then
              local widget = getfromweak(weakUIIns)
              if widget then
                widget:InitItem(itembase)
              end
            end
            declare_if_nil(prizeGroupsMap, giftGroupInfo.group_id, {})
            declare_if_nil(prizeGroupsMap[giftGroupInfo.group_id], "items", {})
            table.insert(prizeGroupsMap[giftGroupInfo.group_id].items, itembase)
          end
        end
        self._prizeGroups = {}
        for key in pairs(prizeGroupsMap) do
          table.insert(self._prizeGroups, prizeGroupsMap[key])
        end
      else
        self._wtGiftRandomRewardTitleBox:Collapsed()
        self._wtGiftRandomRewardWrapBox:Collapsed()
      end
    end
    
    Server.StoreServer:GetStoreBoxItemWithCallback(self._itemInfo.id, SetNewGiftDetail)
  elseif itemFeature:IsUnableDecipherBrick() then
    self._wtUnableDecipherPanel:SelfHitTestInvisible()
  else
    self._wDesc:SetText(self._itmeInfo.description)
  end
end

-- Original source @ItemDetailContentType2Gift.lua, lines 103-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Gi<truncated>][string:_OnGiftRandomDetailClick]
ItemDetailContentType2Gi_truncated.OnGiftRandomDetailClick = function(self)
  if not self._itemInfo then
    return
  end
  Module.Store.OpenStorePrizePopPanel(nil, nil, self._itemInfo.id, true)
end

-- Original source @ItemDetailContentType2Gift.lua, lines 112-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Gi<truncated>][string:_CreateCommonItemViewByItem]
ItemDetailContentType2Gi_truncated.CreateCommonItemViewByItem = function(self, itembase)
  local itemFeature = itembase:GetFeature()
  if itemFeature == EFeatureType.Weapon then
    return Module.CommonWidget:CreateIVCommonItemTemplateBySize(self, self._wtGiftRandomRewardWrapBox, nil, 280, 140)
  else
    return Module.CommonWidget:CreateIVCommonItemTemplateBySize(self, self._wtGiftRandomRewardWrapBox, nil, 140, 140)
  end
end

-- Original source @ItemDetailContentType2Gift.lua, lines 121-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailType2.ItemDetailContentType2Gi<truncated>][string:OnClose]
ItemDetailContentType2Gi_truncated.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtGiftRandomRewardWrapBox)
end

return ItemDetailContentType2Gi_truncated
