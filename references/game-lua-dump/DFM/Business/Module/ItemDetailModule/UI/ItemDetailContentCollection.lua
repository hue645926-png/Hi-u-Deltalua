-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollection
-- Debug sources: @ItemDetailContentCollection.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentCollection = {}

-- Original source @ItemDetailContentCollection.lua, lines 11-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollection][string:Ctor]
ItemDetailContentCollection.Ctor = function(self)
  self._itemInfo = nil
  self._wtGiftMustRewardTitleBox = self:Wnd("wGiftMustRewardTitleBox", UIWidgetBase)
  self._wtGiftMustRewardTitleBox:SelfHitTestInvisible()
  self._wtCollectionNum = self._wtGiftMustRewardTitleBox:Wnd("TextBlock_328", UITextBlock)
  self._wtOptionalRewardTitleBox = self:Wnd("wGiftRandomRewardTitleBox", UIWidgetBase)
  self._wtOptionalRewardWrapBox = self:Wnd("wGiftRandomRewardWrapBox", UIScrollBox)
end

-- Original source @ItemDetailContentCollection.lua, lines 24-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollection][string:OnHide]
ItemDetailContentCollection.OnHide = function(self)
end

-- Original source @ItemDetailContentCollection.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollection][string:SetFromItemView]
ItemDetailContentCollection.SetFromItemView = function(self, bFromItemDetailView)
  self._bFromItemDetailView = bFromItemDetailView
end

-- Original source @ItemDetailContentCollection.lua, lines 32-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollection][string:SetItem]
ItemDetailContentCollection.SetItem = function(self, item, exArgs)
  self._itemInfo = item
  local num = 0
  local itemData = Server.CollectionServer:GetCollectionItemById(tonumber(self._itemInfo.id))
  if itemData ~= nil then
    num = itemData.num
  end
  if num > Module.CommonWidget.Config.CollectItemMaxShowNum then
    local realNum = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.curHaveCollectionNum, Module.CommonWidget.Config.Loc.CollectItemMaxShowNum)
    self._wtGiftMustRewardTitleBox.BpTitle = realNum
    self._wtCollectionNum:SetText(realNum)
  else
    local realNum = StringUtil.SequentialFormat(Module.ItemDetail.Config.Loc.curHaveCollectionNum, num)
    self._wtGiftMustRewardTitleBox.BpTitle = realNum
    self._wtCollectionNum:SetText(realNum)
  end
  local boxId = 0
  local itemInfo = ItemConfigTool.GetItemConfigById(self._itemInfo.id)
  if itemInfo then
    boxId = itemInfo.ConnectedPool or 0
  end
  if boxId == 0 then
    self._wtOptionalRewardTitleBox:Collapsed()
    logerror(" ItemDetailContentCollection:_SetCollectionDetail : boxId == 0, item id :", self._itemInfo.id)
    return
  else
    self._wtOptionalRewardTitleBox:Visible()
  end

  local function SetCollectionDetail(data, itemId)
    if not self._wtOptionalRewardWrapBox then
      logerror(" ItemDetailContentCollection:_SetCollectionDetail : self._wtOptionalRewardWrapBox is nil")
      return
    end
    if data == nil then
      logerror(" ItemDetailContentCollection:_SetCollectionDetail : GetGiftInfoByItemId is nil, item id :", self._itemInfo.id)
      return
    end
    if data.group_list then
      Facade.UIManager:RemoveSubUIByParent(self, self._wtOptionalRewardWrapBox)
      local prizeGroupsMap = {}
      for id, giftGroupInfo in ipairs(data.group_list) do
        for _, giftInfo in ipairs(giftGroupInfo.prop_list) do
          local itembase = ItemBase:NewIns(giftInfo.prop_id, giftInfo.num)
          itembase:SetRawPropInfo(giftInfo.prop_info)
          local weakUiIns = self:_CreateCommonItemViewByItem(itembase, self, self._wtOptionalRewardWrapBox)
          if weakUiIns and getfromweak(weakUiIns) then
            local widget = getfromweak(weakUiIns)
            if widget then
              widget:InitItem(itembase)
              if Server.ArmedForceServer:GetCurArmedForceMode() ~= EArmedForceMode.MP then
                widget:ShowBindingComp(itembase.bindType ~= PropBindingType.BindingNotBind)
              else
                widget:ShowBindingComp(false)
              end
              
              local function clickedItemView()
                local curLayerLevel = math.min(Module.ItemDetail.Field:GetPanelHandleNum() + 1, self._bFromItemDetailView and Module.ItemDetail.Config.ETipsLayerLevel.Main or Module.ItemDetail.Config.ETipsLayerLevel.Second)
                local alignParent = self
                if not self._bFromItemDetailView then
                  local parentPanel = Module.ItemDetail:GetItemDetailPanelUIInsByLevel(Module.ItemDetail.Config.ETipsLayerLevel.Main)
                  if parentPanel and parentPanel.GetWidget then
                    alignParent = parentPanel:GetWidget()
                  end
                end
                Module.ItemDetail:OpenItemDetailPanel(itembase, alignParent, nil, nil, nil, nil, nil, curLayerLevel)
              end
              
              widget:BindCustomOnClicked(clickedItemView)
            end
          else
            logerror("ItemDetailContentCollection:_SetCollectionDetail:UIManager:AddSubUI: weakUiIns is nil!")
          end
        end
      end
    else
      self._wtOptionalRewardTitleBox:Collapsed()
      self._wtOptionalRewardWrapBox:Collapsed()
    end
  end

  Server.StoreServer:GetStoreBoxItemWithCallback(self._itemInfo.id, SetCollectionDetail)
end

-- Original source @ItemDetailContentCollection.lua, lines 146-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollection][string:_CreateCommonItemViewByItem]
ItemDetailContentCollection.CreateCommonItemViewByItem = function(self, itembase, owner, parent)
  local itemFeature = itembase:GetFeature()
  if itemFeature == EFeatureType.Weapon then
    return Module.CommonWidget:CreateIVCommonItemTemplateBySize(owner, parent, nil, 272, 136)
  else
    return Module.CommonWidget:CreateIVCommonItemTemplateBySize(owner, parent, nil, 136, 136)
  end
end

-- Original source @ItemDetailContentCollection.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailContentCollection][string:OnClose]
ItemDetailContentCollection.OnClose = function(self)
  Facade.UIManager:ClearSubUIByParent(self, self._wtOptionalRewardWrapBox)
end

return ItemDetailContentCollection
