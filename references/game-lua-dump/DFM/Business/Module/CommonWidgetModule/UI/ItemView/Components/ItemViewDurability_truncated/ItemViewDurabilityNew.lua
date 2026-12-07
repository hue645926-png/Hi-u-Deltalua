-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>
-- Debug sources: @ItemViewDurabilityNew.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemViewDurability_truncated = {}

-- Original source @ItemViewDurabilityNew.lua, lines 15-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:Ctor]
ItemViewDurability_truncated.Ctor = function(self)
  self._wtCurText = self:Wnd("TextBlock_373", UITextBlock)
  self._wtMaxText = self:Wnd("TextBlock", UITextBlock)
  self._wtSettlementFittingsSB = self:Wnd("WBP_SettlementFittings", UIWidgetBase)
  self._wtDurabilityItem = self._wtSettlementFittingsSB:Wnd("DurabilityItem", UIWidgetBase)
  self._wtTxtSB = self:Wnd("CanvasPanel_1", UIWidgetBase)
  self.cur = -1
  self.max = -1
  self.level = -1
  self.beforeLevel = -1
end

-- Original source @ItemViewDurabilityNew.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:EnableComponent]
ItemViewDurability_truncated.EnableComponent = function(self, bEnable)
  IVComponentBase.EnableComponent(self, bEnable)
end

-- Original source @ItemViewDurabilityNew.lua, lines 35-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:RefreshComponent]
ItemViewDurability_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  if not Module.CommonWidget.Field._bShowDurability then
    self:Collapsed()
    return
  end
  self:Collapsed()
  local equipmentFeature = self._item:GetFeature(EFeatureType.Equipment)
  local adapterFeature = self._item:GetFeature(EFeatureType.Adapter)
  local weawponFeature = self._item:GetFeature(EFeatureType.Weapon)
  if equipmentFeature and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) then
    self.cur = equipmentFeature.curDurability
    self.max = equipmentFeature.maxDurability
    self:SetText(1)
  elseif weawponFeature then
    weawponFeature:ForEachPropInfo(function(propInfo)
      local itemBase = ItemBase:New(propInfo.id)
      itemBase:SetRawPropInfo(propInfo)
      local adapterFeature = itemBase:GetFeature(EFeatureType.Adapter)
      if adapterFeature then
        local beforeAttackInfo = adapterFeature:GetBeforAttackerInfo()
        if beforeAttackInfo then
          self.beforeLevel = beforeAttackInfo.level
        end
        local nowAttackInfo = adapterFeature:GetAttackerInfo()
        if nowAttackInfo and beforeAttackInfo then
          self.cur = nowAttackInfo.durabilty
          self.max = nowAttackInfo.maxDurabilty
          self.level = nowAttackInfo.level
          self.weaponAdapterItem = itemBase
          self:SetText(3)
        end
      end
    end)
  end
end

-- Original source @ItemViewDurabilityNew.lua, lines 90-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:SetText]
ItemViewDurability_truncated.SetText = function(self, bIsAdapter)
  self._wtCurText:Visible()
  self._wtMaxText:Visible()
  self:Visible()
  if bIsAdapter == 1 then
    self._wtSettlementFittingsSB:Collapsed()
    if self.PlayAnimationForward then
      self:PlayAnimationForward(self.WBP_Itemview_Durability_in, 1.0, false)
    end
    self:_SetHelmetAndBreastPlateText()
    self:PlayWidgetAnim(self.WBP_Itemview_Durability_loop, 0)
    Timer.DelayCall(5, function()
      if self.PlayAnimationForward then
        self:PlayAnimationForward(self.WBP_Itemview_Durability_out, 1.0, false)
      end
      Timer.DelayCall(self.WBP_Itemview_Durability_out:GetEndTime(), function()
        self:Collapsed()
        Module.CommonWidget.Field._bShowDurability = false
      end, self)
    end, self)
  elseif bIsAdapter == 2 then
    self._wtSettlementFittingsSB:Collapsed()
    if self.PlayAnimationForward then
      self:PlayAnimationForward(self.WBP_Itemview_Durability_in, 1.0, false)
    end
    if self.beforeLevel > self.level then
      self._wtAdapterLevelSB:Visible()
      if self._wtCurText then
        self._wtCurText:SetText("Lv" .. self.level)
      end
      self._wtMaxText:Collapsed()
    else
      self._wtCurText:SetText(self.cur)
      self._wtMaxText:SetText("/" .. self.max)
    end
    Timer.DelayCall(5, function()
      if self.PlayAnimationForward then
        self:PlayAnimationForward(self.WBP_Itemview_Durability_out, 1.0, false)
      end
      Timer.DelayCall(self.WBP_Itemview_Durability_out:GetEndTime(), function()
        self:Collapsed()
        Module.CommonWidget.Field._bShowDurability = false
      end, self)
    end, self)
  elseif bIsAdapter == 3 then
    self._wtSettlementFittingsSB:Visible()
    self._wtTxtSB:Collapsed()
    self._wtDurabilityItem:RefreshView(self.weaponAdapterItem, self.cur, self.max, self.level, self.beforeLevel)
    Timer.DelayCall(5, function()
      if self.PlayAnimationForward then
        self:PlayAnimationForward(self._wtSettlementFittingsSB.WBP_SettlementFittings_out, 1.0, false)
      end
      Timer.DelayCall(self._wtSettlementFittingsSB.WBP_SettlementFittings_out:GetEndTime(), function()
        self:Collapsed()
        Module.CommonWidget.Field._bShowDurability = false
      end, self)
    end, self)
  end
end

-- Original source @ItemViewDurabilityNew.lua, lines 153-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:_SetHelmetAndBreastPlateText]
ItemViewDurability_truncated.SetHelmetAndBreastPlateText = function(self)
  local equipmentFeature = self._item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature:IsDamaged() then
    self._wtCurText:SetText(self.cur)
    self._wtMaxText:SetText("/" .. self.max)
    self._wtCurText:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
    self._wtMaxText:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
  elseif equipmentFeature:IsCantRepair() then
    self._wtCurText:SetText(self.cur)
    self._wtMaxText:SetText("/" .. self.max)
    self._wtCurText:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
    self._wtMaxText:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("LightNegative"))
  else
    self._wtCurText:SetText(self.cur)
    self._wtMaxText:SetText("/" .. self.max)
    self._wtCurText:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
    self._wtMaxText:SetColorAndOpacity(Facade.ColorManager:GetLinerColor("Basic_White"))
  end
end

-- Original source @ItemViewDurabilityNew.lua, lines 173-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.ItemViewDurability<truncated>][string:OnClose]
ItemViewDurability_truncated.OnClose = function(self)
  self:RemoveAllLuaEvent()
end

return ItemViewDurability_truncated
