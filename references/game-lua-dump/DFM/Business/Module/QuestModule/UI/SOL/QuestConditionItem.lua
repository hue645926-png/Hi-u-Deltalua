-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem
-- Debug sources: @QuestConditionItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestConditionItem = {}

-- Original source @QuestConditionItem.lua, lines 8-11.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:Ctor]
QuestConditionItem.Ctor = function(self)
  self._wtWidget_Help = self:Wnd("Widget_Help", UIImage)
  self.DFRichTextBlock_Des = self:Wnd("DFRichTextBlock_Des", UITextBlock)
end

-- Original source @QuestConditionItem.lua, lines 14-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:OnInitExtraData]
QuestConditionItem.OnInitExtraData = function(self, conditionInfo, idx, isInQuest)
  if conditionInfo == nil then
    logerror(" QuestConditionItem OnInitExtraData : questInfo is nil ")
    return
  end
  self._conditionInfo = conditionInfo
  self._isInQuest = isInQuest
end

-- Original source @QuestConditionItem.lua, lines 23-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:OnOpen]
QuestConditionItem.OnOpen = function(self)
  if self._conditionInfo then
    self:_UpdateQuestConditionInfo()
  end
end

-- Original source @QuestConditionItem.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:OnClose]
QuestConditionItem.OnClose = function(self)
end

-- Original source @QuestConditionItem.lua, lines 34-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:OnShow]
QuestConditionItem.OnShow = function(self)
  if isvalid(self.DFRichTextBlock_Des) and self.BpTextBlockDecorator then
    local decoratorIns = self.DFRichTextBlock_Des:GetDecoratorByClass(self.BpTextBlockDecorator)
    if decoratorIns then
      decoratorIns.OnClicked:Add(self._OnRichTextClicked, self)
    end
  end
end

-- Original source @QuestConditionItem.lua, lines 43-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:OnHide]
QuestConditionItem.OnHide = function(self)
  if isvalid(self.DFRichTextBlock_Des) and self.BpTextBlockDecorator then
    local decoratorIns = self.DFRichTextBlock_Des:GetDecoratorByClass(self.BpTextBlockDecorator)
    if decoratorIns then
      decoratorIns.OnClicked:Clear()
    end
  end
end

-- Original source @QuestConditionItem.lua, lines 52-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:_OnRichTextClicked]
QuestConditionItem.OnRichTextClicked = function(self, metadataStruct)
  for key, value in pairs(metadataStruct.Metadata) do
    if key == "itemid" then
      local itemId = tonumber(value)
      local item = ItemBase:New(itemId, 1, nil, false)
      local weaponFeature = item:GetFeature(EFeatureType.Weapon)
      if weaponFeature and weaponFeature:IsWeapon() then
        local gun = WeaponAssemblyTool.GetPresetPreviewGunFromRecId(itemId)
        if gun then
          item:SetRawDescObj(gun:GetModularDesc())
          item:SetRawPropInfo(gun:GetPropInfo())
        end
      end
      Module.ItemDetail:OpenItemDetailPanel(item, self.DFRichTextBlock_Des)
    end
    if key == "bindtype" then
      Module.ItemDetail:CloseAllPopUI()
      Module.ItemDetail:OpenItemBindTips(tonumber(value), nil, self.DFRichTextBlock_Des)
    end
  end
end

-- Original source @QuestConditionItem.lua, lines 74-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestConditionItem][string:_UpdateQuestConditionInfo]
QuestConditionItem.UpdateQuestConditionInfo = function(self)
  if self._conditionInfo.id == -1 then
    self.DFRichTextBlock_Des:SetText(Module.Quest.Config.Loc.ResetAllWhenSettlementFailed)
  elseif self._conditionInfo.id == -2 then
    self.DFRichTextBlock_Des:SetText(Module.Quest.Config.Loc.ResetAllWhenFailed)
  else
    self.DFRichTextBlock_Des:SetText(self._conditionInfo:GetQuestConditionDesc() or "Condition")
  end
  if self._isInQuest then
    self:SetType(true)
  else
    self:SetType(false)
  end
end

return QuestConditionItem
