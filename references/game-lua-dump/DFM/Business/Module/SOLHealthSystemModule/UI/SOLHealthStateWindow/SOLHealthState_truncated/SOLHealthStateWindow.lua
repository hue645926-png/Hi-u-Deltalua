-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>
-- Debug sources: @SOLHealthStateWindow.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthState_truncated = {}

-- Original source @SOLHealthStateWindow.lua, lines 15-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:Ctor]
SOLHealthState_truncated.Ctor = function(self, cppIns, OnClickClose)
  self._cppIns = cppIns
  self.updateRate = 0.1
  self._wtButton_Back = cppIns.wtCommonButtonBack.DFButton_Icon
  self._wtButton_Back.OnClicked:Add(CreateCPlusCallBack(self.OnClickClose, self))
  self._wtHpStateWidget = cppIns.wtHealthState
  self._wtArmorStateWidget = cppIns.wtArmorState
  self._wtBuffStateWidget = SOLHelathBuffRowItem:NewIns(cppIns.wtBuffState)
  self._wtAvaliableHealthItems = SOLHealthItemList:NewIns(cppIns.WBP_Healthy_TipsS1)
  self._wtAllBuffScrollGrid = cppIns.wtDFScrollBoxBuff
  self._wtHpStateWidget:SetVisibility(ESlateVisibility.Collapsed)
  self._wtArmorStateWidget:SetVisibility(ESlateVisibility.Collapsed)
  self._wtHpStateWidget:SetVisibility(ESlateVisibility.Collapsed)
  self._wtAllBuffScrollGrid:SetVisibility(ESlateVisibility.Collapsed)
  self._allCharacterBuff = {}
  self._allBuffWidetMap = {}
  self.OnWindowClose = OnClickClose

  function self._ClearFun()
  end

  self._bAllBuffList = false
end

-- Original source @SOLHealthStateWindow.lua, lines 46-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:OnHide]
SOLHealthState_truncated.OnHide = function(self)
  self._ClearFun()
end

-- Original source @SOLHealthStateWindow.lua, lines 50-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:Destroy]
SOLHealthState_truncated.Destroy = function(self)
  self._OnArmorChangedHandle = nil
  self._onHealthChangeDeleagteHandle = nil
end

-- Original source @SOLHealthStateWindow.lua, lines 56-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:ShowAsAllBuffList]
SOLHealthState_truncated.ShowAsAllBuffList = function(self)
  self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._cppIns:PlayAnimation(self._cppIns.Anima_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self._ClearFun()
  self._bAllBuffList = true
  self._wtAllBuffScrollGrid:SetVisibility(ESlateVisibility.Visible)
  self._allCharacterBuff = SOLHealthSystemLogic.GetAllBuffExcludeHealthBuff(Module.SOLHealthSystem.Field.character)
  Timer.FastAddObjTimer(self, self.updateRate, 0, self.Update)
  self:RefreshAllItems()

  function self._ClearFun()
    self._bAllBuffList = false
    Timer.FastRemoveObjTimer(self)
    self._wtAllBuffScrollGrid:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 75-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:Update]
SOLHealthState_truncated.Update = function(self)
  for key, widget in pairs(self._allBuffWidetMap) do
    widget:Update(self.updateRate)
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 81-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:ShowAsSingleBuff]
SOLHealthState_truncated.ShowAsSingleBuff = function(self, buffDatas, healthPart)
  self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._cppIns:PlayAnimation(self._cppIns.Anima_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self._ClearFun()
  self._ListenhealthPart = healthPart
  self._allCharacterBuff = buffDatas
  self._wtAllBuffScrollGrid:SetVisibility(ESlateVisibility.Visible)
  self:RefreshAllItems()
  Timer.FastAddObjTimer(self, self.updateRate, 0, self.Update)
  self._wtAvaliableHealthItems:InitData(SOLHealthItemList.ERefreshDataType.Health)
  self._wtAvaliableHealthItems:Show()

  function self._ClearFun()
    self._ListenhealthPart = nil
    self._wtAvaliableHealthItems:Hide()
    Timer.FastRemoveObjTimer(self)
    self._wtAllBuffScrollGrid:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 106-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:ShowAsHp]
SOLHealthState_truncated.ShowAsHp = function(self)
  self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._cppIns:PlayAnimation(self._cppIns.Anima_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self._ClearFun()
  self._wtHpStateWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._wtHpStateWidget:PlayAnimation(self._wtHpStateWidget.Anima_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  if Module.SOLHealthSystem.Field.healthComponent then
    local healthCom = Module.SOLHealthSystem.Field.healthComponent
    
    local function UpdateHealth()
      local healthCom = Module.SOLHealthSystem.Field.healthComponent
      if isvalid(healthCom) then
        local displayHealth = math.floor(healthCom:GetHealth())
        self._wtHpStateWidget.wtValueTxt:SetText(displayHealth)
        local material = self._wtHpStateWidget.wtProgressBar_Front:GetDynamicMaterial()
        local Progress = healthCom:GetHealth() / healthCom:GetHealthMax()
        material:SetScalarParameterValue("Progress", Progress)
        material:SetScalarParameterValue("Progress_Down", Progress)
      end
    end
    
    UpdateHealth()
    self._onHealthChangeDeleagteHandle = healthCom.OnHealthChanged:Add(UpdateHealth)
    self._wtAvaliableHealthItems:InitData(SOLHealthItemList.ERefreshDataType.HP)
    self._wtAvaliableHealthItems:Show()
    
    function self._ClearFun()
      local healthCom = Module.SOLHealthSystem.Field.healthComponent
      if isvalid(healthCom) and self._onHealthChangeDeleagteHandle then
        healthCom.OnHealthChanged:Remove(self._onHealthChangeDeleagteHandle)
        self._onHealthChangeDeleagteHandle = nil
      end
      self._wtAvaliableHealthItems:Hide()
      self._wtHpStateWidget:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 144-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:OnCharaterHealthChange]
SOLHealthState_truncated.OnCharaterHealthChange = function(self)
  local healthCom = Module.SOLHealthSystem.Field.healthComponent
  if isvalid(healthCom) then
    local displayHealth = math.floor(healthCom:GetHealth())
    self._wtHpStateWidget.wtValueTxt:SetText(displayHealth)
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 153-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:ShowAsArmor]
SOLHealthState_truncated.ShowAsArmor = function(self)
  self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._cppIns:PlayAnimation(self._cppIns.Anima_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self._ClearFun()
  self._wtArmorStateWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if Module.SOLHealthSystem.Field.healthComponent then
    local healthCom = Module.SOLHealthSystem.Field.healthComponent
    self:UpdateAmorValue(true)
    self._wtAvaliableHealthItems:InitData(SOLHealthItemList.ERefreshDataType.Armor)
    self._wtAvaliableHealthItems:Show()
    self._OnArmorChangedHandle = healthCom.OwnerArmorChanged:Add(CreateCPlusCallBack(self.UpdateAmorValue, self, false))
    
    function self._ClearFun()
      local healthCom = Module.SOLHealthSystem.Field.healthComponent
      if isvalid(healthCom) and self._OnArmorChangedHandle then
        healthCom.OwnerArmorChanged:Remove(self._OnArmorChangedHandle)
        self._OnArmorChangedHandle = nil
      end
      self._wtAvaliableHealthItems:Hide()
      self._wtArmorStateWidget:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 178-230.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:UpdateAmorValue]
SOLHealthState_truncated.UpdateAmorValue = function(self, bInit)
  local healthCom = Module.SOLHealthSystem.Field.healthComponent
  local equipCom = Module.SOLHealthSystem.Field.equipCom
  if isvalid(healthCom) and isvalid(equipCom) then
    local BreastPlate = equipCom:GetArmorInfoByType(EEquipmentType.BreastPlate)
    if BreastPlate.ItemId > 0 then
      local CurrentArmorValue = math.floor(healthCom:GetArmorHealth())
      local BodyArmorMax = BreastPlate.SrcMaxDurability
      local CurBodyArmorMax = BreastPlate.MaxDurability
      self._wtArmorStateWidget.wtBodyArmorValueTxt:SetText(CurrentArmorValue)
      self._wtArmorStateWidget.wtBodyArmorMaxValueTxt:SetText("/" .. tostring(math.floor(CurBodyArmorMax)))
      local BrokenPercent = 1 - BreastPlate.MaxDurability / BreastPlate.SrcMaxDurability
      self._wtArmorStateWidget.BodyBrokenArmorImg:SetPercent(BrokenPercent)
      local material = self._wtArmorStateWidget.ProgressBar_Fore:GetDynamicMaterial()
      local Progress = CurrentArmorValue / BodyArmorMax
      material:SetScalarParameterValue("Progress", Progress)
      material:SetScalarParameterValue("Progress_Down", Progress)
      if 0 < CurrentArmorValue then
        self._wtArmorStateWidget:SetCppValue("ArmorType", 0)
      else
        self._wtArmorStateWidget:SetCppValue("ArmorType", 1)
      end
    else
      self._wtArmorStateWidget:SetCppValue("ArmorType", 2)
    end
    local HelmetInfo = equipCom:GetArmorInfoByType(EEquipmentType.Helmet)
    if HelmetInfo.ItemId > 0 then
      local CurrentHelmetArmor = math.floor(healthCom:GetHelmetArmorHealth())
      local HelmetArmorMax = healthCom:GetHelmetArmorHealthMax()
      self._wtArmorStateWidget.wtHelmetArmorValueTxt:SetText(CurrentHelmetArmor)
      self._wtArmorStateWidget.wtHelmetArmorMaxValueTxt:SetText("/" .. tostring(math.floor(HelmetArmorMax)))
      local BrokenPercent = 1 - HelmetInfo.MaxDurability / HelmetInfo.SrcMaxDurability
      self._wtArmorStateWidget.HelmetBrokenArmorImg:SetPercent(BrokenPercent)
      local material = self._wtArmorStateWidget.ProgressBar_Fore_Helmet:GetDynamicMaterial()
      local Progress = CurrentHelmetArmor / HelmetArmorMax
      material:SetScalarParameterValue("Progress", Progress)
      material:SetScalarParameterValue("Progress_Down", Progress)
      if 0 < CurrentHelmetArmor then
        self._wtArmorStateWidget:SetCppValue("HelmetType", 0)
      else
        self._wtArmorStateWidget:SetCppValue("HelmetType", 1)
      end
    else
      self._wtArmorStateWidget:SetCppValue("HelmetType", 2)
    end
    self._wtArmorStateWidget:BPSetStyle()
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 232-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:Hide]
SOLHealthState_truncated.Hide = function(self)
  self._cppIns:PlayAnimation(self._cppIns.Anima_Out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self._cppIns:SetVisibility(ESlateVisibility.Collapsed)
  self:OnHide()
end

-- Original source @SOLHealthStateWindow.lua, lines 238-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:OnClickClose]
SOLHealthState_truncated.OnClickClose = function(self)
  self:Hide()
  if self.OnWindowClose then
    self.OnWindowClose()
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 247-249.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:OnBuffScrollGridGetItemCount]
SOLHealthState_truncated.OnBuffScrollGridGetItemCount = function(self)
  return #self._allCharacterBuff
end

-- Original source @SOLHealthStateWindow.lua, lines 251-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:OnBuffScrollGridProcessItemWidget]
SOLHealthState_truncated.OnBuffScrollGridProcessItemWidget = function(self, dataIndex, uiWidget)
  local buffData = self._allCharacterBuff[dataIndex + 1]
  if not self._allBuffWidetMap[uiWidget] then
    self._allBuffWidetMap[uiWidget] = SOLHelathBuffRowItem:NewIns(uiWidget)
  end
  local widgetTable = self._allBuffWidetMap[uiWidget]
  widgetTable:RefreshData(buffData.data, buffData.num)
end

-- Original source @SOLHealthStateWindow.lua, lines 262-268.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:OnHealthStateChange]
SOLHealthState_truncated.OnHealthStateChange = function(self, target, characterPart, oldState, newState)
  if self._ListenhealthPart == characterPart and newState == ECharacterPartHealthState.Fine then
    self:OnClickClose()
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 276-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:OnCharacterBuffRemove]
SOLHealthState_truncated.OnCharacterBuffRemove = function(self)
  if self._bAllBuffList then
    self:RefreshBuffList()
  end
end

-- Original source @SOLHealthStateWindow.lua, lines 282-286.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:RefreshBuffList]
SOLHealthState_truncated.RefreshBuffList = function(self)
  self._allCharacterBuff = SOLHealthSystemLogic.GetAllBuffExcludeHealthBuff(Module.SOLHealthSystem.Field.character)
  self:RefreshAllItems()
end

-- Original source @SOLHealthStateWindow.lua, lines 288-309.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHealthState<truncated>][string:RefreshAllItems]
SOLHealthState_truncated.RefreshAllItems = function(self)
  self._wtAllBuffScrollGrid:ClearChildren()
  self._allBuffWidetMap = {}
  if self._allCharacterBuff then
    for key, buffData in pairs(self._allCharacterBuff) do
      if isvalid(self._cppIns) then
        local newBuffItem = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.SOLBuffItem)
        local slot = self._wtAllBuffScrollGrid:AddChild(newBuffItem)
        local widgetTable = SOLHelathBuffRowItem:NewIns(newBuffItem)
        if isvalid(widgetTable) then
          widgetTable:RefreshData(buffData.data, buffData.num)
          if not self._allBuffWidetMap[newBuffItem] then
            self._allBuffWidetMap[newBuffItem] = widgetTable
          end
        end
      end
    end
  end
end

return SOLHealthState_truncated
