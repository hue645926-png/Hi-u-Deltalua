-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitItem
-- Debug sources: @ItemsSubmitItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemsSubmitItem = {}

-- Original source @ItemsSubmitItem.lua, lines 16-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitItem][string:Ctor]
ItemsSubmitItem.Ctor = function(self)
  self._wtNumText = self:Wnd("wNumText", UITextBlock)
  self._wtBindTypeText = self:Wnd("wBindTypeText", UITextBlock)
  self._wtPropDemandName = self:Wnd("wPropDemandName", UITextBlock)
  self._wtItemView = self:Wnd("wWBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtCompoCanvasPanel = self:Wnd("wCompoCanvasPanel", UIWidgetBase)
  self._wtComponentBox = self:Wnd("wComponentBox", UIScrollBox)
  self._wtScaleBox = self:Wnd("wtScaleBox", UIWidgetBase)
  self._wtComplexObjIcon = self:Wnd("wComplexObjIcon", UIImage)
  self._wtComplexWeaponDataItem = self:Wnd("wComplexWeaponDataItem", UIWidgetBase)
  self._wtName = self:Wnd("DFTextBlock_Name", UITextBlock)
end

-- Original source @ItemsSubmitItem.lua, lines 31-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitItem][string:OnInitExtraData]
ItemsSubmitItem.OnInitExtraData = function(self, itemData)
  logerror(" ItemsSubmitItem:OnInitExtraData 01")
  self._requiredItemData = itemData
  self:_UpdateSubmitNum()
  if not self._requiredItemData.submitItemStruct then
    self._wtItemView:Collapsed()
    self._wtScaleBox:SelfHitTestInvisible()
    local questInfo = Server.QuestServer:GetQuestInfoById(Module.Quest:GetCurrentSubmitQuestId())
    if questInfo then
      for _, submitObjectiveInfo in ipairs(questInfo:GetSubmitObjectives()) do
        if submitObjectiveInfo.id == self._requiredItemData.submitObjId then
          logerror(" ItemsSubmitItem:OnInitExtraData 02")
          local objectSoftPath = FSoftObjectPath()
          objectSoftPath:SetPath(submitObjectiveInfo.complexPropRequirment.objectiveIcon)
          RuntimeIconTool.SetStaticIcon(objectSoftPath, self._wtComplexObjIcon)
          logerror(" ItemsSubmitItem:OnInitExtraData 03")
          self._wtPropDemandName:SetText(submitObjectiveInfo.complexPropRequirment.complexPropName)
          if self._requiredItemData.bindType == PropBindingType.BindingBinded then
            self._wtBindTypeText:SetText(Module.Inventory.Config.Loc.SubmitItemBinded)
          elseif self._requiredItemData.bindType == PropBindingType.BindingNotBind then
            self._wtBindTypeText:SetText(Module.Inventory.Config.Loc.SubmitItemUnBinded)
          else
            self._wtBindTypeText:Collapsed()
          end
          return
        end
      end
    end
  end
  logerror(" ItemsSubmitItem:OnInitExtraData 04")
  self._wtItemView:InitItem(self._requiredItemData.submitItemStruct)
  local weaponFeature = self._requiredItemData.submitItemStruct:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsWeapon() then
    self._wtName:SetText(self._requiredItemData.submitItemStruct.name)
    local questInfo = Server.QuestServer:GetQuestInfoById(Module.Quest:GetCurrentSubmitQuestId())
    for _, submitObjectiveInfo in ipairs(questInfo:GetSubmitObjectives()) do
      if submitObjectiveInfo.id == self._requiredItemData.submitObjId then
        self._wtComplexWeaponDataItem:SetSubAttributeFormType(4)
        self._wtComplexWeaponDataItem:SetWeaponDataTerm(submitObjectiveInfo)
        break
      end
    end
  else
    self._wtPropDemandName:SetText(self._requiredItemData.submitItemStruct.name)
    if self._requiredItemData.bindType == PropBindingType.BindingBinded then
      self._wtBindTypeText:SetText(Module.Inventory.Config.Loc.SubmitItemBinded)
    elseif self._requiredItemData.bindType == PropBindingType.BindingNotBind then
      self._wtBindTypeText:SetText(Module.Inventory.Config.Loc.SubmitItemUnBinded)
    else
      self._wtBindTypeText:Collapsed()
    end
  end
  logerror(" ItemsSubmitItem:OnInitExtraData 05")
end

-- Original source @ItemsSubmitItem.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitItem][string:OnOpen]
ItemsSubmitItem.OnOpen = function(self)
  self:_AddEventListener()
end

-- Original source @ItemsSubmitItem.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitItem][string:OnClose]
ItemsSubmitItem.OnClose = function(self)
  self:_RemoveEventListener()
end

-- Original source @ItemsSubmitItem.lua, lines 128-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitItem][string:_AddEventListener]
ItemsSubmitItem.AddEventListener = function(self)
end

-- Original source @ItemsSubmitItem.lua, lines 134-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.ItemsSubmitItem][string:_UpdateSubmitNum]
ItemsSubmitItem.UpdateSubmitNum = function(self)
  if self._requiredItemData.numSubmited == self._requiredItemData.numNeeded then
    self._wtNumText:SetText(self._requiredItemData.numSubmited .. "/" .. self._requiredItemData.numNeeded)
  else
    local numParam = {
      Num1 = self._requiredItemData.numSubmited,
      Num2 = self._requiredItemData.numNeeded
    }
    self._wtNumText:SetText(StringUtil.Key2StrFormat(Module.Inventory.Config.Loc.SubmitItemDemandCount, numParam))
  end
end

return ItemsSubmitItem
